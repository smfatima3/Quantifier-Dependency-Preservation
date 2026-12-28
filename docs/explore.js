"use strict";
const byId = id => document.getElementById(id);
const put = (id,val) => { byId(id).textContent = val; };
const node = (type,text) => {
  const result = document.createElement(type);
  result.textContent = text;
  return result;
};
const names = {qwen:'Qwen',deepseek:'DeepSeek',rho:'Rho',internlm:'InternLM'};
const checkboxes = Array.from(document.querySelectorAll('.demo input'));
function demo() {
  const visible = checkboxes.filter(x => x.checked).map(x => x.value);
  const hidden = checkboxes.filter(x => !x.checked).map(x => x.value);
  const forall = xs => xs.length ? '∀ ' + xs.join(' ') : '';
  put('prefix',[forall(visible),'∃ b',forall(hidden)].filter(Boolean).join('  '));
  document.querySelector('.demotop span').textContent = '0' + visible.length + ' / 03';
  byId('word').replaceChildren(...checkboxes.map(x => {
    const bit = node('span', x.checked ? '1' : '0');
    if (x.checked) bit.className = 'yes';
    return bit;
  }));
  let why = 'Each test asks if b can copy one input for every assignment. ';
  if (!visible.length) why += 'A single fixed bit cannot copy any varying input.';
  else if (!hidden.length) why += 'Every input is visible when b is chosen.';
  else why += 'It can copy ' + visible[0] + ', but ' + hidden[0] + ' is chosen too late.';
  put('why',why);
}
checkboxes.forEach(x => x.addEventListener('change',demo));
demo();
const nf = new Intl.NumberFormat('en-US');
function showResults() {
  const records = study.summary[byId('task').value], r = records.pooled;
  byId('numbers').replaceChildren(...[
    [r.scheduled,'Scheduled checkpoints'], [r.typed,'Typed checkpoints'],
    [r.distinct_different,'Distinct differences'],[r.distinct_missed,'Missed by coordinates']
  ].map(([n,label]) => {
    const div = document.createElement('div');
    div.append(node('strong',nf.format(n)),node('small',label));
    return div;
  }));
  byId('models').replaceChildren(...Object.entries({...names, pooled:'Pooled'}).map(([id,name]) => {
    const row = document.createElement('tr'), entry = records[id];
    const th = node('th',name);
    th.scope='row';
    row.append(th,...['typed','cp_equivalent','distinct_different','distinct_missed']
      .map(k => node('td',nf.format(entry[k]))));
    return row;
  }));
}
byId('task').addEventListener('change',showResults);
showResults();
const cats = new Map(study.cases.map(r => [r.code,r.primary_edit]));
for (const [key,val] of cats) byId('category').add(new Option(val,key));
for (const [key,val] of Object.entries(names)) byId('model').add(new Option(val,key));
const cases = [...study.cases].sort((a,b) => (a.item === '100' ? -1 : b.item === '100' ? 1 : +a.item - +b.item));
let index = 0, chosen = [];
function filterCases() {
  const accepts = (id,value) => byId(id).value==='all' || byId(id).value===value;
  chosen = cases.filter(r => accepts('category',r.code) && accepts('model',r.models) && accepts('extra',r.separated));
  index = 0;
  displayCase();
}
function displayCase() {
  const r = chosen[index];
  byId('case').hidden = !r;
  put('count',r ? 'Case ' + (index+1) + ' of ' + chosen.length : 'No cases match. Try another filter.');
  byId('prev').disabled = byId('next').disabled = chosen.length < 2;
  if (!r) return;
  put('caseid', ['Item '+r.item, names[r.models], r.source, [Number(r.round_trip_checkpoints) ? 'round trip' : '', Number(r.reconstruction_checkpoints) ? 'reconstruction' : ''].filter(Boolean).join(' + ')].join('  /  '));
  put('edit',r.primary_edit);
  put('reason',[r.rationale,r.other_observations].filter(Boolean).join(' '));
  put('source',r.gold);
  put('answer',r.candidate);
  put('coordinate','Both coordinate strings  ·  ' + r.signature);
  put('constant','Extra bits  ·  ' + r.gold_bits + ' → ' + r.candidate_bits_extra);
  put('detected',r.separated==='1' ? 'Detected by the extra tests' : 'Still missed by the extra tests');
  byId('detected').className = r.separated==='1' ? '' : 'missed';
  put('separate',r.separating_arguments);
  put('declaration','Lean declaration  ·  '+r.difference_declaration);
  byId('case').querySelector('details').open = false;
  byId('proof').href = 'https://github.com/smfatima3/Quantifier-Dependency-Preservation/blob/main/proofs/' + r.difference_file;
}
for (const id of ['category','model','extra']) byId(id).addEventListener('change',filterCases);
byId('reset').onclick = () => {
  for (const id of ['category','model','extra']) byId(id).value = 'all';
  filterCases();
};
for (const [id,step] of [['prev',-1],['next',1]]) byId(id).onclick = () => {
  if (chosen.length) { index = (index + step + chosen.length) % chosen.length; displayCase(); }
};
filterCases();

// The witness interpretation in each explanation is the one in the archived
// proof. Slot numbers follow the predicate argument order, starting at one.
const edits = {
  v016: ['A witness trades places with a universal input',
    'Let R return its second argument. The source must handle g = false. The return can choose e = true for every g.'],
  v122: ['The guard moves outside the existential',
    'Set R to false and let S hold only on true. The source can choose a false witness. The return must handle a true guard before choosing its witness.'],
  v032: ['The witness moves from the final slot to the first',
    'Let R hold exactly when its last five arguments are all true. A false witness keeps R false in the source. In the return, the five universal inputs can all be true.'],
  v052: ['A negation disappears',
    'Set R to false. The source asks for its negation and succeeds. The return requires R itself and fails.'],
  v095: ['The required conjunction becomes a premise',
    'Set R and S to false. The source requires the conjunction to hold. The return is true because the premise of its implication is always false.'],
  v009: ['An implication weakens the claim',
    'Set R to false. The source cannot find a witness. The return adds a false premise, making the implication true.'],
  v120: ['A guard becomes a conjunction',
    'Set R and S to false. A false guard makes the source implication true. The return requires both predicates to hold.']
};
const examples = new Map(validation.cases.map(x => [x.id,x]));
const controls = new Map();
function wordLine(id,label,bits,reference) {
  const tiles = [...bits].map((bit,j) => {
    const tile = node('span',bit);
    if (reference[j] !== bit) tile.className='changed';
    return tile;
  });
  byId(id).replaceChildren(node('b',label),...tiles);
}
function choose(id) {
  const r = examples.get(id);
  for (const [key,button] of controls) button.setAttribute('aria-pressed', String(id===key));
  byId('selected').hidden = false;
  put('trial',[names[r.model],id,r.form].join('  /  '));
  put('change',edits[id][0]);
  put('original',r.gold);
  put('returned',r.candidate);
  put('translation',r.english);
  const p = r.pairProbability;
  const chance = p < 0.0001 ? 'less than 0.01%' : p > 0.9999 ? 'over 99.99%' : (100*p).toFixed(2)+'%';
  put('extra-tests','Two uniform random truth tables have '+chance+
      ' probability of exposing this change. Of the 24 pairs that test an argument and its complement, '+
      r.projectionCount+' caught it.');
  wordLine('before','Source',r.target,r.target);
  wordLine('after','Return',r.observed,r.target);
  const same = r.target===r.observed;
  put('outcome',same ? 'All seven tests missed this change' : 'The constants caught this change');
  byId('outcome').className = same ? 'missed' : '';
  put('separation',edits[id][1]);
  const flag = bit => bit==='1' ? 'true' : 'false';
  put('truth','Source = ' + flag(r.gold_truth) + '    ·    Return = ' + flag(r.candidate_truth));
  byId('selected').querySelector('details').open = false;
  const proof = node('a','Download the Lean proof for ' + names[r.model] + ' ' + id + ' ↓');
  proof.id = 'certificate';
  proof.href = 'probes/' + r.file;
  proof.download = r.file;
  byId('certificate').replaceWith(proof);
}
for (const id of Object.keys(edits)) {
  const r = examples.get(id);
  const control = node('button',names[r.model] + ' ' + id);
  control.setAttribute('aria-controls','selected');
  control.onclick = () => choose(id);
  controls.set(id,control);
  byId('buttons').append(control);
}
choose('v016');
