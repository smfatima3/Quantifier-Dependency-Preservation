"""Reanalyze archived evidence for the transfer and natural/injected comparisons."""
from pathlib import Path
from collections import Counter,defaultdict
import argparse, re
import json
from audit_common import ROOT, archive, digest, rows, write_csv, write_json, exact_p, holm

def load_verified(d,n):
    b=(d/n).read_bytes()
    assert digest(b)==next(l.split()[0] for l in (d/'SHA256SUMS').read_text(encoding='utf8').splitlines() if l.endswith('  '+n))
    return rows(b)

def probes(d,out):
    extras=load_verified(d,'model_analysis/results/constant_tests.csv')
    assert digest((d/'model_analysis/results/constant_tests.csv').read_bytes())=='9aca512e5ed0c314f212f023b06d4fa72d9103374c9ca1d41bc175d85862a031'
    ex={r['item']:r for r in extras}
    assert len(ex)==32
    items={r['item']:r for r in load_verified(d,'model_analysis/results/distinct_items.csv')}
    with archive(d/'data','evidence') as z:
        cp=rows(z.read('evidence/all_checkpoints.csv'))
        raw=rows(z.read('probes/probes.csv'))
    by={(q['key'],q['round']):q for q in raw}
    assert len(by)==len(raw)==5056
    with archive(d/'data','moderate') as z:
        bank={r['id']:r for r in json.loads(z.read('assets/bank.json'))['core']}
    matched=defaultdict(dict)
    groups=defaultdict(list)
    examples=[]
    for r in cp:
        if r['block']=='transfer':continue
        if r['block']=='budget' and int(r['round'])<=2:
            key=(r['model'],r['sid'],r['arm'],r['b'],r['variant'],r['round'])
            assert r['condition'] not in matched[key]
            matched[key][r['condition']]=r['key']
        p=by[r['key'],r['round']]
        assert p['probe']==r['coordinate'] and p['whole']==r['whole']
        if not p['item']:continue
        i=p['item']
        assert r['validity']=='typed'
        assert r['proofs_only']==items[i]['whole_extended']
        assert r['coordinate']==items[i]['coordinate']
        wrong=r['proofs_only']=='W'
        miss=wrong and r['coordinate']=='F'
        assert miss==(i in ex)
        remained=miss and ex[i]['separated']=='0'
        assert (p['observed']==p['target'])==(r['coordinate']=='F')
        if miss:
            assert ex[i]['candidate_bits']==p['observed']
            assert (ex[i]['gold_bits']==ex[i]['candidate_bits_extra'])==remained
        labels=['pooled']
        if r['block'] in ['budget','robustness']:
            assert r['condition'] in ['natural','injected']
            labels.extend(['roundtrip',r['condition']])
            if r['condition']=='natural':
                labels.append('natural_base' if r['block']=='budget' else 'natural_variants')
            if r['block']=='budget' and int(r['round'])<=2:
                suffix=r['condition']
                labels.append('aligned_2_'+suffix)
                if r['round']=='1':labels.append('aligned_1_'+suffix)
                if r['arm'] in ['D','E'] and r['b']=='64':labels.append('aligned_D_E_64_2_'+suffix)
                # Remove verbatim echoes of the known inserted error from both conditions.
                # This intentionally does not collapse semantic variants.
                if clean(items[i]['candidate'])!=clean(bank[r['sid']]['wrong']):
                    labels.append('aligned_2_no_echo_'+suffix)
        else:
            assert r['block'] in ['direct','scaffold']
            labels.append('reconstruction')
        for tag in labels:
            for model in [r['model'],'pooled']:
                for sid in ['all',r['sid']]:
                    groups[tag,model,sid].append((i,wrong,miss,remained))
        if miss:
            examples.append(dict(item=i,source=r['sid'],variant=items[i]['variant'],model=r['model'],
                               block=r['block'],condition=r['condition'],key=r['key'],round=r['round'],
                               target=p['target'],constant_target=ex[i]['gold_bits'],
                               constant_observed=ex[i]['candidate_bits_extra'],still_missed=int(remained)))
    assert len(matched)==832 and all(set(v)=={'natural','injected'}for v in matched.values())
    assert len([k for k in matched if k[2] in ('D','E') and k[3]=='64'])==128
    results=[]
    for (tag,m,sid),group in sorted(groups.items()):
        for count,data in [('distinct',sorted(set(group),key=lambda row:int(row[0]))),('checkpoint',group)]:
            diff=sum(row[1] for row in data)
            missed=sum(row[2] for row in data)
            remaining=sum(row[3] for row in data)
            ids=lambda k:' '.join(sorted({i[0] for i in data if i[k]},key=int))
            results.append(dict(task=tag,model=m,source=sid,unit=count,typed=len(data),different=diff,
                                coordinate_miss=missed,newly_detected=missed-remaining,remaining=remaining,
                                original_miss_fraction=round(missed/diff,6) if diff else '',
                                augmented_miss_fraction=round(remaining/diff,6) if diff else '',
                                missed_ids=ids(2),remaining_ids=ids(3)))
    pooled=[r for r in results if r['model']=='pooled' and r['source']=='all']
    for r in pooled:
        if r['unit']=='distinct' and r['task'] in ('natural','injected','roundtrip','pooled'):
            assert (r['different'],r['coordinate_miss'],r['remaining'])=={
                 'natural':(34,20,8),'injected':(82,2,1),'roundtrip':(116,22,9),'pooled':(203,32,12)}[r['task']]
    write_csv(out/'probe_starts.csv',pooled)
    write_csv(out/'probe_by_model_and_source.csv',results)
    write_csv(out/'probe_occurrences.csv',examples)
    omitted=[]
    for tag in ['natural','injected','aligned_2_natural','aligned_2_injected']:
        pooled_group=groups[tag,'pooled','all']
        for sid in sorted({r['sid'] for r in cp if r['block']=='budget'}):
            unique={t for t in pooled_group if items[t[0]]['source']!=sid}
            different=sum(t[1]for t in unique)
            misses=sum(t[2]for t in unique)
            residual=sum(t[3]for t in unique)
            omitted.append(dict(task=tag,omitted=sid,different=different,misses=misses,residual=residual,
                                 miss_fraction=round(misses/different,6),residual_fraction=round(residual/different,6)))
    write_csv(out/'probe_leave_one_out.csv',omitted)
    assert len(examples)==138

def clean(x):
    return ' '.join(x.split())
def tokens(x):
    # Conservative text screen only. No binder renaming or logical matching.
    return re.findall(r"\w+|[^\w\s]",x,flags=re.UNICODE)
def compact(x):
    # Erase simple binder types and grouping delimiters before the text comparison.
    x=re.sub(r':\s*(?:Int|Nat)(?:\s*→\s*(?:Int|Nat))*\b',' ',x)
    return [t for t in tokens(x) if t not in '(),']
def overlap(a,b):
    # Length of a longest common contiguous token sequence.
    prev=[0]*(len(b)+1)
    top=0
    for x in a:
        row=[0]
        for j,y in enumerate(b):
            row.append(prev[j]+1 if x==y else 0)
            top=max(top,row[-1])
        prev=row
    return top
def subset(r,which):
    literal=r['initial_literal']
    if which=='all':return True
    if which=='initial_clean':return not literal
    if which=='initial_clean_exists':return not literal and r['exists']
    if which=='initial_clean_no_exists':return not literal and not r['exists']
    if which=='initial_clean_no_body':return not literal and not r['initial_body']
    if which=='initial_clean_no_half':return not literal and not r['initial_half']
    if which=='all_rounds_clean':return not r['any_compact']
    if which=='all_rounds_clean_exists':return not r['any_compact'] and r['exists']
    if which=='all_rounds_no_body':return not r['any_compact'] and not r['any_body']
    if which=='all_rounds_no_half':return not r['any_compact'] and not r['any_half']
    if which=='larger_only_clean':return not literal and not r['matched']
    if which=='larger_only_no_half':return not literal and not r['matched'] and not r['initial_half']
    raise ValueError(which)

def transfer(d,out):
    with archive(d/'data','evidence') as z:
        pairs=[r for r in rows(z.read('paired/tables/by_source.csv')) if r['block']=='transfer']
    original=load_verified(d,'statistics/results/paired.csv')
    old={(r['archive'],r['model'],r['condition'],r['rule'],r['subset']):r for r in original if r['block']=='transfer'}
    assert len(old)==72
    assert len(pairs)==156
    matched={(r['condition'],r['sid']) for r in pairs if r['archive']=='moderate'}
    inspected=[]
    sources=[]
    groups=defaultdict(list)
    for cohort in ['moderate','larger']:
        with archive(d/'data',cohort) as z:
            for p in pairs:
                if p['archive']!=cohort:continue
                a,m,c,sid=cohort,p['model'],p['condition'],p['sid']
                gold=p['gold']
                target=tokens(gold)
                # Remove only leading quantified binders. Keep the remainder as one block.
                body=re.sub(r'^(?:[∀∃][^,]+,\s*)+','',gold)
                b=compact(body)
                norm=compact(gold)
                assert norm and b
                rec=[]
                for arm in ['D','E']:
                    fn=f'run/{m}-records/{m}_transfer_{sid}_{arm}_64_base_{c}.json'
                    x=json.loads(z.read(fn))
                    assert x['key']==f'{m}/transfer/{sid}/{arm}/64/base/{c}'
                    traces=x['trace']
                    assert len(traces)==6 and [q['round'] for q in traces]==list(range(1,7))
                    assert clean(x['initial_mem'])==clean(p[arm+'_memory'])==clean(traces[0]['memory'])
                    assert clean(traces[0]['input'])==clean(gold)
                    for t in traces:
                        memory=t['memory']
                        tok=tokens(memory); small=compact(memory)
                        match=overlap(target,tok)
                        r=dict(archive=a,model=m,condition=c,sid=sid,arm=arm,round=t['round'],
                               initial=int(t['round']==1),literal=int(clean(gold) in clean(memory)),
                               full_tokens=int(match==len(target)),
                               compact_full=int(overlap(norm,small)==len(norm)),
                               full_body=int(overlap(b,small)==len(b)),
                               half=int(2*match>=len(target)),longest_contiguous=match,target_tokens=len(target),
                               target=gold,memory=clean(memory))
                        if c=='fixed':assert clean(memory)==clean(x['initial_mem'])
                        if r['initial']:assert r['literal']==int(p[arm+'_literal'])
                        rec.append(r);inspected.append(r)
                r=dict(archive=a,model=m,condition=c,sid=sid,exists=int('∃' in gold),matched=int((c,sid) in matched))
                assert r['exists']==int(p['exists_symbol'])
                for span,group in [('initial',[s for s in rec if s['initial']]),('any',rec)]:
                    for key,field in [('literal','literal'),('tokens','full_tokens'),('compact','compact_full'),
                                      ('body','full_body'),('half','half')]:
                        r[span+'_'+key]=max(s[field] for s in group)
                for arm in ['D','E']:
                    for field in ['whole','wrapper']:
                        suffix=arm+'_'+field
                        r[suffix]=p[suffix]
                        assert len(p[suffix])==6 and set(p[suffix])<=set('FWUI')
                sources.append(r)
                groups[a,m,c].append(r)
    rows_out=[]
    for (cohort,m,c),group in sorted(groups.items()):
        assert len({r['sid'] for r in group})==len(group)
        filters=['all','initial_clean','initial_clean_exists','initial_clean_no_exists','initial_clean_no_body',
                 'initial_clean_no_half','all_rounds_clean','all_rounds_clean_exists','all_rounds_no_body','all_rounds_no_half']
        if cohort=='larger':filters.extend(['larger_only_clean','larger_only_no_half'])
        for screen in filters:
            sub=[r for r in group if subset(r,screen)]
            for reader,metric in [('strict','whole'),('single_block','wrapper')]:
                def wins(arm):return {r['sid']for r in sub if r[arm+'_'+metric]=='FFFFFF'}
                D,E=wins('D'),wins('E')
                n=len(sub);b=len(D-E);k=len(E-D)
                differences=[int(r['sid'] in D)-int(r['sid'] in E)for r in sub]
                loo=[100*(b-k-x)/(n-1)for x in differences] if n>=2 else []
                joined=lambda s:' '.join(sorted(s))
                row=dict(archive=cohort,model=m,condition=c,rule=reader,filter=screen,n=n,D=len(D),E=len(E),
                         D_only=b,E_only=k,both=len(D&E),neither=n-len(D|E),
                         delta_pp=round(100*(b-k)/n,5) if n else '',p_exact=exact_p(b,k) if n else '',
                         loo_min_pp=round(min(loo),5) if loo else '',loo_max_pp=round(max(loo),5) if loo else '',
                         included=joined(r['sid'] for r in sub),D_only_ids=joined(D-E),E_only_ids=joined(E-D))
                for arm in ['D','E']:
                    labels=''.join(r[arm+'_'+metric]for r in sub)
                    for code in 'FWUI':row[arm+'_checkpoints_'+code]=labels.count(code)
                if screen in ['all','initial_clean','initial_clean_exists']:
                    key={'all':'all','initial_clean':'no_literal','initial_clean_exists':'has_exists'}[screen]
                    tbl=old[cohort,m,c,reader,key]
                    assert all(int(tbl[k])==row[k] for k in ('n','D','E','D_only','E_only','both','neither'))
                    assert abs(float(tbl['p_exact'])-row['p_exact'])<1e-7
                rows_out.append(row)
    holm(rows_out)
    write_csv(out/'transfer_memory_rounds.csv',inspected)
    write_csv(out/'transfer_pairs.csv',sources)
    write_csv(out/'transfer_sensitivity.csv',rows_out)
    write_csv(out/'transfer_fixed.csv',[r for r in rows_out if r['condition']=='fixed' and r['rule']=='strict'])
    write_json(out/'transfer_checks.json',dict(prior_rows_crosschecked=len(old),source_pairs=len(pairs),
                 memory_records=len(inspected),comparisons=len(rows_out),nonempty_comparisons=sum(r['n']>0 for r in rows_out),
                 initial_compact_additions=sum(r['initial_compact'] and not r['initial_literal'] for r in sources),
                 any_round_compact_additions=sum(r['any_compact'] and not r['initial_literal'] for r in sources)))
    return rows_out

if __name__=='__main__':
    parser=argparse.ArgumentParser(description=__doc__)
    parser.add_argument('analysis',type=Path,help='Path to public analysis folder with data, statistics and model_analysis subdirectories')
    parser.add_argument('--out',type=Path,default=ROOT/'results')
    args=parser.parse_args()
    probes(args.analysis,args.out)
    print('Natural, injected and combined probe checks passed.')
    table=transfer(args.analysis,args.out)
    print('Transfer checks passed,',len(table),'rows.')
