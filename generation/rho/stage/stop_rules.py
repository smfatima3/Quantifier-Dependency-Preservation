"""Boundaries apply only to newly generated text, never to the prompt."""
import re
HEADER = re.compile(r'(?m)^[ \t]*(Question|Answer|Memory|Public Lean parameters|Current input):')
def split_reply(text):
    m=HEADER.search(text)
    if m:
        return text[:m.start()].strip(),m.group(1)
    return text.strip(),None

def decode_row(tok,seq,limit):
    ids=list(seq)
    eos=tok.eos_token_id
    if eos in ids:ids=ids[:ids.index(eos)+1]
    content=tok.decode(ids,skip_special_tokens=True,clean_up_tokenization_spaces=False)
    clean,boundary=split_reply(content)
    # Hugging Face fills rows already stopped by this criterion with EOS padding.
    if boundary and ids and ids[-1]==eos:ids.pop()
    raw=tok.decode(ids,skip_special_tokens=False,clean_up_tokenization_spaces=False)
    capped=bool(len(ids)==limit and ids[-1]!=eos and not boundary)
    reason=('header/'+boundary) if boundary else ('eos' if eos in ids else ('limit' if capped else 'other'))
    return raw,clean,reason,len(ids),int(capped)

class StopAtHeader:
    """HF StoppingCriteriaList combines a Boolean vector, one flag for each sequence."""
    def __init__(self,tok,prompt_width):
        self.tok=tok
        self.start=prompt_width
        self.colon_ids={i for piece,i in tok.get_vocab().items() if ':' in piece or piece=='<0x3A>'}
    def __call__(self,input_ids,scores,**kwargs):
        import torch
        found=[False]*len(input_ids)
        for i,t in enumerate(input_ids[:,-1].tolist()):
            if t not in self.colon_ids:continue
            v=self.tok.decode(input_ids[i,self.start:].tolist(),skip_special_tokens=True,clean_up_tokenization_spaces=False)
            found[i]=HEADER.search(v) is not None
        return torch.tensor(found,dtype=torch.bool,device=input_ids.device)

def generate_rows(model,tok,prompts,cap,device):
    import torch
    from transformers import StoppingCriteriaList
    batch=tok(prompts,padding=True,add_special_tokens=False,return_tensors='pt').to(device)
    width=batch.input_ids.shape[1]
    assert width+cap<=model.config.max_position_embeddings
    assert ((batch.input_ids==tok.bos_token_id)&batch.attention_mask.bool()).sum(1).eq(1).all()
    with torch.inference_mode():
        y=model.generate(**batch,max_new_tokens=cap,do_sample=False,use_cache=True,
            pad_token_id=tok.pad_token_id,eos_token_id=tok.eos_token_id,
            stopping_criteria=StoppingCriteriaList([StopAtHeader(tok,width)]))
    return y[:,width:].tolist(),batch.attention_mask.sum(1).tolist()
