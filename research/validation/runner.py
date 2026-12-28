"""Hash-locked model adapters, resumable real runs and tokenizer-only CPU checks."""
import os,sys,shutil,time,platform,subprocess
from design import *
from ledger import save,read_call,expected_request,protocol_hash,paths
os.environ.update(TOKENIZERS_PARALLELISM='false',HF_HUB_DISABLE_TELEMETRY='1',HF_HUB_DISABLE_XET='1',HF_HUB_DISABLE_IMPLICIT_TOKEN='1')
import torch,transformers as tf,tokenizers
from packaging.version import Version
if Version(torch.__version__.split('+')[0])<Version("2.6.0"):raise RuntimeError("PyTorch 2.6 or later is required.")
from transformers.utils import import_utils
for key in ('_torchvision_available','_librosa_available','_torchaudio_available'):
    setattr(import_utils,key,False)
from transformers import AutoTokenizer, AutoConfig, AutoModelForCausalLM, GenerationConfig
from huggingface_hub import hf_hub_download
from stop_rules import StopAtHeader,split_reply
PINS=json.loads((ROOT/'pins.json').read_bytes())
def digest(f):
    with f.open('rb') as h: return hashlib.file_digest(h,'sha256').hexdigest()
def fetch(m,root,weights):
    repo,rev=PINS['models'][m]
    dst=root/m
    dst.mkdir(exist_ok=True,parents=True)
    files=PINS['weights'][m] if weights else PINS['metadata'][m]
    for n,v in files.items():
        want=v['sha256'] if weights else v
        p=dst/n
        if p.exists() and digest(p)==want:continue
        if os.getenv('V_OFFLINE')=='1':raise FileNotFoundError(p)
        if weights and shutil.disk_usage(root).free < v.get('size',5_000_000_000)+900_000_000:
            raise OSError('Insufficient space for a verified model shard. Resume on a fresh runtime.')
        for attempt in range(4):
            try:
                print('Fetching',m,n,flush=True)
                hf_hub_download(repo_id=repo,revision=rev,filename=n,token=False,local_dir=dst,force_download=p.is_file())
                if digest(p)!=want:raise ValueError('Model file hash mismatch: '+n)
                break
            except Exception:
                if attempt==3:raise
                time.sleep(2**attempt)
    return dst
def setup(m,cache):
    assert tf.__version__==('4.48.3' if m=='internlm' else '4.52.4'),tf.__version__
    assert tokenizers.__version__=='0.21.4'
    d=fetch(m,cache,False)
    if m=='internlm':
        # Only source files explicitly listed in the original checkpoint manifest.
        sys.path.insert(0,str(cache.resolve()))
        from internlm.tokenization_internlm2 import InternLM2Tokenizer
        from internlm.modeling_internlm2 import InternLM2ForCausalLM,InternLM2Config
        cls=InternLM2ForCausalLM
        cfg=InternLM2Config.from_pretrained(d,local_files_only=True)
        tok=InternLM2Tokenizer.from_pretrained(d,padding_side='left',local_files_only=True)
        assert tok.encode('<|im_end|>',add_special_tokens=False)==[92542]
        assert (tok.bos_token_id,tok.pad_token_id,tok.eos_token_id)==(1,2,2)
    else:
        cls=AutoModelForCausalLM
        cfg=AutoConfig.from_pretrained(d,local_files_only=True,trust_remote_code=False)
        assert cfg.model_type=={'deepseek':'llama','rho':'mistral','qwen':'qwen2'}[m]
        tok=AutoTokenizer.from_pretrained(d,local_files_only=True,use_fast=True,trust_remote_code=False,padding_side='left')
        assert tok.is_fast
    if tok.pad_token_id is None:tok.pad_token=tok.eos_token
    assert tok.padding_side=='left'
    return tok,cfg,cls
def render(tok,m,body):
    content=SYSTEM+'\n\n'+body
    if m=='rho':return tok.bos_token+'Question: '+content+'\n\nAnswer:'
    messages=([dict(role='user',content=content)] if m=='deepseek' else
              [dict(role='system',content=SYSTEM),dict(role='user',content=body)])
    return tok.apply_chat_template(messages,tokenize=False,add_generation_prompt=True)
def stops(m): return {'internlm':[2,92542],'qwen':[151645,151643],'rho':[2],'deepseek':[100001]}[m]
def check(m,tok,cfg):
    prompts=[]
    for s in load():
        for ph,v in [('english',s['gold']),('lean','There is a Boolean witness.')]:
            text=render(tok,m,prompt(s,ph,v))
            ids=tok.encode(text,add_special_tokens=False)
            assert len(ids)+CAP[ph]<=min(4096,cfg.max_position_embeddings)
            if m!='qwen':assert ids[0]==tok.bos_token_id and ids.count(tok.bos_token_id)==1
            assert text.count(SYSTEM)==1 and text.count('Current input:')==1
            assert text.rstrip().endswith({'qwen':'<|im_start|>assistant','internlm':'<|im_start|>assistant','deepseek':'Assistant:','rho':'Answer:'}[m]),repr(text[-60:])
            prompts.append(ids)
    assert tok.eos_token_id in stops(m)
    if m=='rho':
        rows=tok(['Question: abc\nAnswer:\nYes\nQuestion:', 'Question: abc\nAnswer:\nYes a value:'],
            add_special_tokens=False,return_tensors='pt',padding=True).input_ids
        prefix=len(tok.encode('Question: abc\nAnswer:',add_special_tokens=False))
        assert StopAtHeader(tok,prefix)(rows,None).tolist()==[True,False]
        assert decode(m,tok,tok.encode('Yes\nQuestion: q',add_special_tokens=False),160)['answer']=='Yes'
    print(m,'256 prompt checks, max input',max(map(len,prompts)),'token hash',sha(canonical(prompts)),flush=True)
    return sha(canonical(prompts))
def load_weights(cls,cfg,d,m):
    if m=='internlm':cfg.attn_implementation='sdpa'
    model,info=cls.from_pretrained(str(d),config=cfg,local_files_only=True,low_cpu_mem_usage=True,device_map={'':0},
        torch_dtype=torch.bfloat16,attn_implementation='sdpa',use_safetensors=m!='deepseek',weights_only=True,output_loading_info=True)
    for k in ['missing_keys','mismatched_keys','error_msgs','unexpected_keys']:
        issues=[x for x in info.get(k,[]) if not (k=='unexpected_keys' and str(x).endswith('rotary_emb.inv_freq'))]
        if issues:raise RuntimeError((k,issues[:3]))
    assert next(model.parameters()).dtype==torch.bfloat16 and next(model.parameters()).is_cuda
    return model.eval()
def infer(tok,m,model,texts,cap):
    inputs=tok(texts,padding=True,add_special_tokens=False,return_tensors='pt').to('cuda:0')
    width=inputs['input_ids'].shape[1]
    assert width+cap<=min(4096,model.config.max_position_embeddings)
    cfg=GenerationConfig(max_new_tokens=cap,do_sample=False,num_beams=1,use_cache=True,
        bos_token_id=tok.bos_token_id,eos_token_id=stops(m),pad_token_id=tok.pad_token_id,repetition_penalty=1.)
    extra={}
    if m=='rho':extra['stopping_criteria']=tf.StoppingCriteriaList([StopAtHeader(tok,width)])
    with torch.inference_mode():
        result=model.generate(**inputs,generation_config=cfg,**extra)
    return result[:,width:].tolist(),inputs['attention_mask'].sum(1).tolist()
def decode(m,tok,ids,cap):
    j=next((i for i,x in enumerate(ids) if x in stops(m)),len(ids))
    terminal=ids[j] if j<len(ids) else None
    ids=ids[:j+1]
    raw=tok.decode(ids,skip_special_tokens=False,clean_up_tokenization_spaces=False)
    txt=tok.decode(ids[:j],skip_special_tokens=True,clean_up_tokenization_spaces=False).strip()
    boundary=None
    if m=='rho':txt,boundary=split_reply(txt)
    reason='header/'+boundary if boundary else 'eos' if terminal is not None else 'limit' if len(ids)==cap else 'other'
    return dict(ids=ids,raw=raw,answer=txt,reason=reason)
def main(m,cache,run,op):
    pin=protocol_hash()
    if op=='run' and os.environ.get('VALIDATION_GENERATE')!='YES':raise SystemExit('Generation disabled.')
    tok,cfg,cls=setup(m,cache)
    token_hash=check(m,tok,cfg)
    if (ROOT/'token_hashes.json').exists():
        assert token_hash==json.loads((ROOT/'token_hashes.json').read_bytes())[m]
    if op=='check':
        from accelerate import init_empty_weights
        if m=='internlm':cfg.attn_implementation='sdpa'
        with init_empty_weights():
            net=cls(cfg) if m=='internlm' else cls.from_config(cfg,attn_implementation='sdpa')
        idx=json.loads(next((cache/m).glob('*.index.json')).read_bytes())['weight_map']
        assert set(net.state_dict())<=set(idx) and net.can_generate()
        assert all(n.endswith('rotary_emb.inv_freq') for n in set(idx)-set(net.state_dict()))
        assert set(idx.values())==set(PINS['weights'][m])
        print(m,len(idx),'checkpoint parameters matched without weights',flush=True)
        return
    assert op=='run' and torch.cuda.is_available() and torch.cuda.is_bf16_supported(),'Use an L4 or A100 with BF16 support.'
    assert int(torch.__version__.split('.')[0])>=2
    batch=int(os.getenv('VALIDATION_BATCH','4'))
    assert batch in [1,2,4,8,16,32]
    rows=load()
    model=None
    runtime=dict(torch=str(torch.__version__),transformers=tf.__version__,tokenizers=tokenizers.__version__,
                 gpu=torch.cuda.get_device_name(),platform=platform.system(),python=platform.python_version(),
                 prompt_hash=token_hash,model_id=PINS['models'][m],batch_requested=batch,created=int(time.time()))
    for ph in CAP:
        pending=[]
        for s in rows:
            path=paths(run,m,s['id'],ph)
            request=expected_request(run,s,m,ph,pin)
            if path.exists():read_call(path,request)
            elif ph=='lean' and not request['body']:
                save(path,dict(request=request,ids=[],raw='',answer='',reason='empty_english',input_tokens=0))
            else:pending.append((path,request,render(tok,m,request['body'])))
        while pending:
            if model is None:
                if torch.cuda.mem_get_info()[0]<(16<<30):raise RuntimeError('Free at least 16 GiB of GPU memory.')
                d=fetch(m,cache,True)
                model=load_weights(cls,cfg,d,m)
            todo=pending[:batch]
            try:
                outputs,lengths=infer(tok,m,model,[t[2] for t in todo],CAP[ph])
            except torch.cuda.OutOfMemoryError:
                if batch==1:raise
                batch//=2
                torch.cuda.empty_cache()
                print('OOM. Resuming uncommitted requests at batch',batch,flush=True)
                continue
            assert len(outputs)==len(todo)==len(lengths)
            for (path,req,txt),ids,length in zip(todo,outputs,lengths):
                res=decode(m,tok,ids,CAP[ph])
                save(path,dict(request=req,prompt=txt,input_tokens=length,runtime=runtime,batch=len(todo),**res))
            del pending[:len(todo)]
            print(m,ph,128-len(pending),'/128 saved',flush=True)
    print(m,'all scheduled records saved.',flush=True)
if __name__=='__main__':
    if not __debug__:raise RuntimeError('Assertions required.')
    mode,key,base,run=sys.argv[1:]
    assert key in MODELS
    main(key,Path(base),Path(run),mode)
