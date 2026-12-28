"""Draw the paper's binary outcomes from the verified case records."""
from pathlib import Path
from reportlab.pdfgen import canvas
from reportlab.lib.colors import HexColor
from reportlab import __file__ as reportlab_file
from reportlab.pdfbase import pdfmetrics
from reportlab.pdfbase.ttfonts import TTFont
import zipfile,io,csv
root=Path(__file__).resolve().parent
with zipfile.ZipFile(root/'QDP128_Results_and_Evidence.zip') as z:
    records=list(csv.DictReader(io.StringIO(z.read('run/analysis/cases.csv').decode('utf8'))))
misses=[r for r in records if r['reader']=='strict' and r['label']=='different' and r['miss5']=='1']
assert len(misses)==7 and sum(int(r['miss7']) for r in misses)==3
misses.sort(key=lambda r:(r['miss7'],r['model'],r['id']))
fonts = Path(reportlab_file).resolve().parent/'fonts'
for name, path in [('Vera', 'Vera.ttf'), ('VeraBold', 'VeraBd.ttf')]:
    pdfmetrics.registerFont(TTFont(name, str(fonts/path)))
c=canvas.Canvas(str(root.parent/'paper'/'probe_outcomes.pdf'), pagesize=(395,118),invariant=1,initialFontName='Vera')
c.setTitle('Verified changes that agree on all five coordinates')
c.setAuthor('')
ink='#202935'
def text(x,y,s,font='Vera',size=8,col=ink):
    c.setFillColor(HexColor(col))
    c.setFont(font,size)
    c.drawString(x,y,s)
def rule(y,w=0.45,col='#506176'):
    c.setStrokeColor(HexColor(col))
    c.setLineWidth(w)
    c.line(0,y,395,y)
rule(117)
for x,word in zip([3,45,104,172,239,282,323],['Case','Model','Matrix','Shared bits','Source','Return','Outcome']):
    text(x,106,word,'VeraBold')
rule(102)
for k,r in enumerate(misses):
    detected=r['miss7']=='0'
    y=90-k*13-(3 if k>3 else 0)
    if k==4:rule(y+10.5,.4)
    for x,v in [(3,r['id']),(45,{'internlm':'InternLM','qwen':'Qwen','deepseek':'DeepSeek'}[r['model']]),(104,r['form'].capitalize())]:
        text(x,y,v)
    for x,word,which in [(172,r['target'][:5],'bits'),(239,r['target'][5:],'expected'),(282,r['observed'][5:],'actual')]:
        for i,b in enumerate(word):
            changed=which=='actual' and b!=r['target'][i+5]
            color='#185F60' if changed else '#E7EDF0'
            c.setFillColor(HexColor(color))
            c.roundRect(x+10*i,y-2,9,10,1,stroke=0,fill=1)
            font='VeraBold' if changed else 'Vera'
            left=x+10*i+(9-pdfmetrics.stringWidth(b,font,8))/2
            text(left,y,b,font,8,'#FFFFFF' if changed else ink)
    text(323,y,'Detected' if detected else 'Missed','VeraBold',8,'#185F60' if detected else '#8E4121')
rule(2)
c.showPage()
c.save()
