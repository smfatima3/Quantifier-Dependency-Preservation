"""Apply and verify the published, item-level retrospective taxonomy.

No network, external packages, GPU, model access or execution of archive code.
Run with Python 3.10+ and the unmodified quantifier-memory revision ZIP.
A separate Lean replay is provided in that ZIP. This script cross-checks the
expressions and certificate references and recomputes all descriptive counts.
"""
import argparse
import collections
import csv
import hashlib
import io
import json
import re
import zipfile
from pathlib import Path

EXPECTED = '98a8ebc52fd004955a761ef8b4372324642408b95d5324ad0859d2221e25150a'
MODELS = ('qwen', 'deepseek', 'rho', 'internlm')
BLOCK = {'budget':'round_trip', 'robustness':'round_trip',
         'direct':'reconstruction', 'scaffold':'reconstruction'}
# Ordered decision rules, applied by inspection. Earlier rules take precedence.
LABELS = {
    'P': 'Public predicate lost or rebound',
    'W': 'Witness lost or reassigned',
    'N': 'Negation dropped',
    'C': 'Conditional altered',
    'V': 'Value constraint added',
}
# Item number : (primary code, directly observable edit, other edits or caveats).
# This is an explicit coding ledger for one pinned archive, not a parser.
CODES = {
    42: ('W', 'The first argument b is universal. No existential binder remains.',
         'A conditional closure property adds two more universal variables, inequalities and multiple relation calls.'),
    43: ('P', 'A local universal R shadows the supplied relation.',
         'The witness b is also universal. The closed formula must hold for every relation.'),
    52: ('V', 'Each extra conjunct forbids Boolean equivalence between b and an input.',
         'The fixed witness must now disagree in value with each universally quantified input.'),
    53: ('V', 'Adds the negations of b = k, b = h and b = y.',
         'The witness remains outside all three universal binders.'),
    54: ('V', 'Adds b ≠ k, b ≠ h and b ≠ y.',
         'The witness remains outside all three universal binders.'),
    60: ('V', 'A disjunction requires v and the three inputs to be either all true or all false.',
         'The existential also moves after the inputs. Mixed input values make the new condition impossible.'),
    65: ('P', 'A local universal R shadows the supplied relation.',
         'A single universal block includes the intended witness b.'),
    81: ('P', 'A local universal R replaces the public relation in the antecedent.',
         'The first argument of R is universal. An unrelated existential c in the consequent shadows it.'),
    100: ('N', 'The required negation of R disappears.',
          'The quantifier order and relation argument roles are retained.'),
    101: ('N', 'The required negation of R disappears.',
          'The final universals are reversed. That permutation alone preserves meaning.'),
    121: ('V', 'A new conjunct coerces the Boolean witness d to a proposition and forces d to be true.',
          'The negated relation is retained.'),
    122: ('V', 'Adds d = true as a conjunct.',
          'The negated relation is retained.'),
    123: ('W', 'An inner universal d shadows the original existential d at the witness argument.',
          'The outer existential binder is vacuous.'),
    128: ('P', 'The relation R is absent. Equalities between d and four inputs replace the relation.',
          'These value constraints are incompatible on mixed inputs.'),
    130: ('N', 'The required negation of R disappears.',
          'The terminal universal binders are grouped. Grouping alone preserves meaning.'),
    142: ('W', 'The final argument d is universally quantified. No existential binder remains.',
          'The negated relation is retained.'),
    149: ('W', 'The final argument l is universal and the fourth input u is now existential.',
          'The S predicate still applies to l. The probe l = u can be satisfied in either direction.'),
    224: ('W', 'The final argument u is universal. No existential binder remains.',
          'Both R and S remain in the conjunction.'),
    236: ('V', 'Adds u ≠ c, u ≠ k and u ≠ v.',
          'The R and S conditions and the original prefix are retained.'),
    237: ('V', 'Adds u ≠ c, u ≠ k and u ≠ v.',
          'A distinct rendering of item 236 includes additional parentheses.'),
    238: ('V', 'Adds u ≠ c, u ≠ k and u ≠ v.',
          'The k binder also moves before the existential u.'),
    259: ('C', 'Replaces the implication from S c to R by their conjunction.',
          'The same rendering occurs in both round trips and direct reconstruction.'),
    260: ('C', 'The guard S is tested on the input e instead of the witness c.',
          'The existential moves into the consequent of the new implication.'),
    273: ('C', 'Reverses the implication from S c → R to R → S c.',
          'An additional universal p also shadows the second input after c is chosen.'),
    275: ('C', 'Replaces the implication from S c to R by their conjunction.',
          'All universal binders are separately typed.'),
    276: ('C', 'Replaces the implication from S c to R by their conjunction.',
          'The binder types are inferred.'),
    277: ('C', 'Replaces the implication from S c to R by their conjunction.',
          'A distinct rendering of item 276 parenthesizes the conjunction.'),
    280: ('V', 'Adds a second implication requiring c to equal an input whenever S c holds.',
          'The original implication is preserved as the first conjunct.'),
    281: ('C', 'Replaces the implication from S c to R by their conjunction.',
          'Spacing differs from item 276. The original deduplication retains both renderings.'),
    301: ('P', 'Local universal R and S shadow both supplied predicates.',
          'The witness y becomes universal. Four implications are conjoined.'),
    302: ('P', 'Local universal R and S shadow both supplied predicates.',
          'The witness y becomes universal. Guarded inequalities are added.'),
    308: ('W', 'The witness y is universally quantified. No existential binder remains.',
          'The consequent also demands an implication for all replacements of q.'),
}


def check(test, msg):
    if not test:
        raise ValueError(msg)


def read(z, filename):
    return list(csv.DictReader(io.StringIO(z.read(filename).decode('utf-8-sig'))))


def write(path, rows):
    with path.open('w', newline='', encoding='utf-8') as f:
        w = csv.DictWriter(f, list(rows[0]), lineterminator='\n')
        w.writeheader()
        w.writerows(rows)


def key(row):
    return (row['key'], row['round'])


def signature_group(bits):
    return 'none' if set(bits) == {'0'} else 'all' if set(bits) == {'1'} else 'mixed'


def verify_defs(text, names):
    for name, expr in names:
        lines = [s for s in text.splitlines() if s.startswith('def '+name+' ')]
        check(len(lines) == 1 and lines[0].endswith(' : Prop := ('+expr+')'), 'Definition '+name)


def verify_signature(z, item):
    p = 'probes/'+item['file']
    txt = z.read(p).decode()
    n = item['item']
    verify_defs(txt, [('item'+n, item['expression'])])
    for j, bit in enumerate(item['signature']):
        code = 'p'+n+'c'+str(j)
        line = 'theorem result_'+code+' : '+('¬ ' if bit == '0' else '')+code+' := by'
        check(line in txt, f'{p}, {line}')
    return p


def verify_difference(z, cp, gold, result):
    h = cp['cert']
    n = result['item']
    if h:
        path = 'certificates/'+h+'.lean'
        src = z.read(path)
        check(hashlib.sha256(src).hexdigest() == h, path)
        text = src.decode()
        a, b, theorem = 'gold', 'candidate', 'example'
        check(cp['whole'] == 'W' and not cp['proof'], 'Conflicting proofs')
    else:
        path = 'probes/Supplement.lean'
        text = z.read(path).decode()
        a, b, theorem = 'item'+gold['item'], 'item'+n, 'theorem checked'+n
        check(cp['whole'] == 'U' and cp['proof'] == 'checked'+n, 'Missing supplementary proof')
    verify_defs(text, [(a, gold['expression']), (b, result['expression'])])
    lines = [s for s in text.splitlines() if s.startswith(theorem+' : ¬ ('+a+' ')]
    check(len(lines)==1, 'Counterexample '+n)
    left, right = lines[0].split(' ↔ ')
    args = left.split(' : ¬ ('+a+' ',1)[1]
    check(right == b+' '+args+') := by', 'Counterinterpretation mismatch '+n)
    return path, theorem, args


def run(z, dest):
    probes = read(z, 'probes/probes.csv')
    cp = {key(r):r for r in read(z, 'evidence/all_checkpoints.csv')}
    items = {r['item']:r for r in read(z, 'probes/items.csv')}
    check(len(cp)==5872 and len(probes)==5056 and len(items)==331, 'Archive sizes')
    check({key(r) for r in probes} == {k for k,v in cp.items() if v['block'] in BLOCK}, 'Block join')
    by_item = collections.defaultdict(list)
    observed = {}
    for r in probes:
        c = cp[key(r)]
        check(r['whole']==c['whole'] and r['probe']==c['coordinate'], 'Inconsistent ledger')
        n = r['item']
        if not n:
            check(c['validity']!='typed', 'Missing typed candidate')
            continue
        check(c['validity']=='typed' and c['proofs_only'] in ('F','W'), 'Unresolved typed record')
        g = items[r['gold']]
        check(items[n]['source']==g['source']==c['sid'] and items[n]['variant']==g['variant'], 'Source mismatch')
        check((c['variant']=='names')==(g['variant']=='names'), 'Naming variant')
        check(r['target']==g['signature'] and r['observed']==items[n]['signature'], 'Signature mismatch')
        check((r['target']==r['observed'])==(r['probe']=='F'), 'Coordinate mismatch')
        check(c['proofs_only']!='F' or r['probe']=='F', 'Untyped discrepancy')
        definition = (r['gold'], r['target'], r['probe'], c['proofs_only'])
        check(observed.setdefault(int(n), definition)==definition, 'Inconsistent repeated item')
        by_item[int(n)].append(c)
    check(len(observed)==311 and sum(map(len,by_item.values()))==2879, 'Expected typed sample')
    different = {i for i in observed if observed[i][3]=='W'}
    selected = {i for i in different if observed[i][2]=='F'}
    check(len(different)==203 and selected==set(CODES), 'Codebook does not cover the selected set')
    decisions, occurrences = [], []
    for i in sorted(selected):
        g, target, _, _ = observed[i]
        gold, result = items[g], items[str(i)]
        group = by_item[i]
        files = {verify_difference(z, c, gold, result) for c in group}
        check(len(files)==1, 'Multiple different certificates')
        path, theorem, args = files.pop()
        gold_file, result_file = verify_signature(z,gold), verify_signature(z,result)
        code, edit, notes = CODES[i]
        phases = collections.Counter(BLOCK[c['block']] for c in group)
        cases = {m for m in MODELS if any(c['model']==m for c in group)}
        decisions.append(dict(
            item=i, source=gold['source'], source_variant=gold['variant'], gold_item=g,
            code=code, primary_edit=LABELS[code], rationale=edit, other_observations=notes,
            signature=target, signature_group=signature_group(target),
            models=' '.join(sorted(cases)), blocks=' '.join(sorted({c['block'] for c in group})),
            n_checkpoints=len(group), round_trip_checkpoints=phases['round_trip'],
            reconstruction_checkpoints=phases['reconstruction'], gold=gold['expression'],
            candidate=result['expression'], separating_arguments=args,
            difference_file=path, difference_declaration=theorem,
            gold_probes=gold_file, candidate_probes=result_file))
        for c in group:
            occurrences.append(dict(item=i, code=code, model=c['model'], task=BLOCK[c['block']],
                                    block=c['block'], arm=c['arm'], budget=c['b'], variant=c['variant'],
                                    condition=c['condition'], key=c['key'], round=c['round'],
                                    original_whole=c['whole'], proofs_only=c['proofs_only'],
                                    certificate=c['cert'] or c['proof']))
    check(len(occurrences)==138, 'Expected 138 occurrences')
    def seen(i, task, model):
        return any((task=='combined' or BLOCK[c['block']]==task) and
                   (model=='pooled' or c['model']==model) for c in by_item[i])
    def denominator(i, task, model):
        return sum((task=='combined' or BLOCK[c['block']]==task) and
                   (model=='pooled' or c['model']==model) for c in by_item[i])
    counts, signature = [], []
    for task in ('combined','round_trip','reconstruction'):
        for model in ('pooled',)+MODELS:
            typed = {i for i in observed if seen(i,task,model)}
            diff = typed & different
            missed = typed & selected
            for code in list(LABELS)+['total']:
                group = [i for i in sorted(missed) if code=='total' or CODES[i][0]==code]
                sources = {items[str(i)]['source'] for i in group}
                counts.append(dict(task=task, model=model, code=code, category=LABELS.get(code,'All edits'),
                                   typed_distinct=len(typed), different_distinct=len(diff),
                                   misses_distinct=len(missed), category_distinct=len(group),
                                   category_checkpoints=sum(denominator(i,task,model) for i in group),
                                   source_ids=' '.join(sorted(sources)), items=' '.join(map(str,group))))
            for kind in ('none','all','mixed'):
                ids = {i for i in typed if signature_group(observed[i][1])==kind}
                signature.append(dict(task=task,model=model,permitted_inputs=kind,typed_distinct=len(ids),
                                      different_distinct=len(diff & ids),matching_differences_distinct=len(missed & ids),
                                      different_checkpoints=sum(denominator(i,task,model) for i in diff & ids),
                                      matching_differences_checkpoints=sum(denominator(i,task,model) for i in missed & ids),
                                      source_ids=' '.join(sorted({items[str(i)]['source'] for i in ids}))))
    check({i for i in selected if seen(i,'round_trip','pooled') and seen(i,'reconstruction','pooled')}=={259},
          'Unexpected task overlap')
    dest.mkdir(exist_ok=True,parents=True)
    write(dest/'coded_cases.csv',decisions)
    write(dest/'occurrences.csv',occurrences)
    write(dest/'by_category.csv',counts)
    write(dest/'by_signature.csv',signature)
    print('Verified all 32 coding decisions, 138 occurrences, coordinate declarations and separating certificates.')
    for group in counts:
        if group['model']=='pooled' and group['task']=='combined':
            print(group['category'],group['category_distinct'],group['category_checkpoints'])


if __name__ == '__main__':
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument('archive',type=Path,help='Quantifier_memory_revision.zip')
    parser.add_argument('--out',type=Path,default=Path(__file__).resolve().parent)
    args = parser.parse_args()
    check(hashlib.sha256(args.archive.read_bytes()).hexdigest()==EXPECTED, 'Unexpected revision archive SHA-256')
    with zipfile.ZipFile(args.archive) as archive:
        run(archive,args.out)
