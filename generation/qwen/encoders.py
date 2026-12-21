"""Round-zero encoders. All token counts use the actual reader tokenizer."""
import random
import re
import torch
from transformers import AutoConfig, AutoModel, AutoTokenizer
from wordfreq import zipf_frequency

BERT_ID = "prajjwal1/bert-tiny"
BERT_REV = "6f75de8b60a9f8a2fdf7b69cbd86d9e64bcb3837"
QUERY = "Which clauses are needed to reconstruct the mathematical statement exactly?"
ARMS = ["D","E","TC_ordered","SCH_state","EffComp_retrained","Frequency"]
ALL_ARMS = ARMS + ["Prose","Hypotheses","Empty","Lean"]


def facts(s):
    return s['facts']


def wrapped(body):
    return "Memory:\n"+body


def ordered_pack(parts,rank,budget,count,notice):
    selected=[]
    def render(ids):
        body = " ".join(parts[i] for i in sorted(ids))
        return wrapped((body + (" "+notice if len(ids)<len(parts) else "")).strip())
    if count(render(list(range(len(parts)))))<=budget:
        return render(list(range(len(parts)))),list(range(len(parts)))
    for i in rank:
        if count(render(selected+[i]))<=budget:
            selected.append(i)
    return render(selected),sorted(selected)


class SentenceSelector(torch.nn.Module):
    """Single-document EffComp adaptation with a joint [SEN] selector and hybrid training."""
    def __init__(self,base,local):
        super().__init__()
        kwargs = {} if local else {"revision": BERT_REV}
        self.tok = AutoTokenizer.from_pretrained(base,**kwargs)
        self.bert = AutoModel.from_config(AutoConfig.from_pretrained(base,**kwargs))
        self.tok.add_special_tokens({"additional_special_tokens":["[SEN]"]})
        self.bert.resize_token_embeddings(len(self.tok),mean_resizing=False)
        self.head = torch.nn.Linear(self.bert.config.hidden_size,1)
        self.marker = self.tok.convert_tokens_to_ids("[SEN]")

    def forward(self,clauses):
        text = QUERY+" [SEP] "+" ".join("[SEN] "+c for c in clauses)
        inputs = self.tok(text,return_tensors="pt",truncation=False).to(self.head.weight.device)
        if inputs.input_ids.shape[1]>self.bert.config.max_position_embeddings:
            raise ValueError("Selector document exceeds its positional limit")
        hidden = self.bert(**inputs).last_hidden_state[0,inputs.input_ids[0]==self.marker]
        if len(hidden)!=len(clauses):
            raise RuntimeError("Sentence markers misaligned")
        return self.head(hidden).squeeze(-1)


def encode(arm,s,B,count,writer,selector):
    items=facts(s)
    ids,compact,clauses=map(list,zip(*items))
    meta={"all_ids":ids}
    if arm in ("D","E"):
        for k in range(len(ids),-1,-1):
            end=["[Some facts omitted.]"] if k<len(ids) else []
            pair=[wrapped(" ".join(p[:k]+end)) for p in (compact,clauses)]
            if max(map(count,pair))<=B:
                return pair[arm=="E"],dict(meta,kept=ids[:k],omitted=ids[k:])
        raise ValueError("Cap is too small for the common omission marker")
    if arm in ("SCH_state","Prose","Hypotheses"):
        task={"SCH_state":"Write a compact state record with fields Constraints, Facts and Hypotheses.",
              "Prose":"Write a concise ordinary English summary.",
              "Hypotheses":"List the objects, hypotheses and conclusion concisely."}[arm]
        ans=writer(task+f" Fit the record in {B} tokens. Use one line per complete fact.", "\n".join(clauses))
        lines=[l.strip() for l in re.split(r"\n+|(?<=[.!?])\s+",ans) if l.strip()]
        body,kept=ordered_pack(lines,range(len(lines)),B,count,"[Omitted.]")
        return body,dict(meta,writer_lines=len(lines),kept_lines=kept,writer_text=ans)
    if arm in ("TC_ordered","EffComp_retrained"):
        if arm=="TC_ordered":
            # Ordered verbatim prefix plus explicit compaction guidance.
            for k in range(len(clauses),-1,-1):
                body=wrapped(" ".join(clauses[:k]+(["[Later clauses omitted.]"] if k<len(clauses) else [])))
                if count(body)<=B:
                    return body,dict(meta,kept=ids[:k])
            raise ValueError("Cap too small")
        with torch.inference_mode():
            scores=selector(clauses).float().cpu().tolist()
        ranking=sorted(range(len(scores)),key=lambda i:(-scores[i],i))
        body,kept=ordered_pack(clauses,ranking,B,count,"[Omitted.]")
        return body,dict(meta,kept=[ids[i] for i in kept],scores=scores)
    if arm=="Frequency":
        words=" ".join(clauses).split()
        ranking=sorted(range(len(words)),key=lambda i:(-zipf_frequency(words[i].strip(".,;:").lower(),"en"),i))
        keep=set(range(len(words)))
        body=wrapped(" ".join(words))
        for pos in ranking:
            if count(body)<=B: break
            keep.remove(pos)
            body=wrapped(" ".join(w for j,w in enumerate(words) if j in keep))
        return body,dict(meta,original_words=len(words),kept_word_positions=sorted(keep))
    if arm=="Empty":
        return "",{}
    if arm=="Lean":
        chunks=s["gold"].split(", ")
        for k in range(len(chunks),-1,-1):
            body=wrapped(", ".join(chunks[:k]) + (" […]" if k<len(chunks) else ""))
            if count(body)<=B:
                return body,{"literal_fit":k==len(chunks),"prefix_units":k}
    raise ValueError(arm)
