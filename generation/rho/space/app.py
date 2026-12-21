"""Private, stateless inference. No study database, credentials or labels in the Space."""
import os
os.environ.update(USE_TF="0",USE_FLAX="0",TOKENIZERS_PARALLELISM="false",GRADIO_ANALYTICS_ENABLED="False")
import spaces
from spaces.config import Settings
import hashlib,json,time,sys
from pathlib import Path
import torch,transformers,tokenizers
from transformers.utils import import_utils
for attr in ('_torchvision_available','_librosa_available','_torchaudio_available'):
    setattr(import_utils,attr,False)
from transformers import AutoModelForCausalLM,AutoTokenizer
from huggingface_hub import snapshot_download
import gradio as gr
from stop_rules import generate_rows

spec=json.loads(Path('frozen.json').read_bytes())
assert __debug__ and transformers.__version__=='4.52.4' and tokenizers.__version__=='0.21.4'
use_gpu=Settings().zero_gpu
mode='gpu' if use_gpu else 'cpu'
torch.set_num_threads(2)
if not use_gpu and torch.cuda.is_available():raise RuntimeError('Paid GPUs are excluded')
directory=Path(snapshot_download(repo_id=spec['repo'],revision=spec['revision'],allow_patterns=list(spec['files']),max_workers=2,token=False))
for name,expected in spec['files'].items():
    with (directory/name).open('rb') as f:
        if hashlib.file_digest(f,'sha256').hexdigest()!=expected:raise ValueError('Unexpected '+name)
print('Frozen tokenizer and 3 weight shards verified',flush=True)
tok=AutoTokenizer.from_pretrained(directory,local_files_only=True,trust_remote_code=False,use_fast=True,padding_side='left')
assert tok.is_fast and tok.bos_token_id==1 and tok.eos_token_id==2
tok.pad_token=tok.eos_token
model,info=AutoModelForCausalLM.from_pretrained(directory,local_files_only=True,trust_remote_code=False,
    torch_dtype=torch.bfloat16,low_cpu_mem_usage=True,attn_implementation='sdpa',weights_only=True,
    use_safetensors=True,output_loading_info=True)
assert not any(info.get(k) for k in ('missing_keys','mismatched_keys','error_msgs'))
assert all(k.endswith('.rotary_emb.inv_freq') for k in info.get('unexpected_keys',[]))
model.eval()
if use_gpu:model.to('cuda')
print('Ready on',mode,flush=True)

@spaces.GPU(duration=55,size="large")
def infer(payload:str)->str:
    start=time.monotonic()
    task=json.loads(payload)
    assert task['kit']==spec['kit'] and task['mode']==mode
    prompts=task['prompts']
    cap=task['cap']
    assert isinstance(prompts,list) and 1<=len(prompts)<=(32 if use_gpu else 2)
    assert type(cap) is int and 1<=cap<=160
    assert all(isinstance(p,str) and len(p)<10000 and p.startswith('<s>Question: ') and p.endswith('\n\nAnswer:') for p in prompts)
    device='cuda' if use_gpu else 'cpu'
    assert all(p.device.type==device and p.dtype==torch.bfloat16 for p in model.parameters())
    if use_gpu:assert torch.cuda.is_available() and torch.cuda.is_bf16_supported()
    rows,lens=generate_rows(model,tok,prompts,cap,device)
    meta=dict(model=spec['repo'],revision=spec['revision'],torch=str(torch.__version__),transformers=transformers.__version__,
        tokenizers=tokenizers.__version__,python=sys.version,mode=mode,device=device,dtype='BF16',
        gpu=torch.cuda.get_device_name(0) if use_gpu else None,cuda=torch.version.cuda if use_gpu else None,
        gpu_bytes=torch.cuda.get_device_properties(0).total_memory if use_gpu else 0,
        elapsed_s=round(time.monotonic()-start,3),batch=len(rows),weights_sha_verified=True)
    return json.dumps(dict(kit=spec['kit'],tokens=rows,lengths=lens,meta=meta))
with gr.Blocks(analytics_enabled=False) as demo:
    gr.Markdown('# Quantifier memory\nPrivate Rho-Math inference on '+mode.upper()+'. Use the paired local runner to enforce the CPU check and quota.')
    payload=gr.Textbox(label='Study input')
    answer=gr.Textbox(label='Token IDs')
    gr.Button('Infer').click(infer,inputs=payload,outputs=answer,api_name='infer',concurrency_limit=1)
demo.queue(max_size=2).launch(show_error=True)
