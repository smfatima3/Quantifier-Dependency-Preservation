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
