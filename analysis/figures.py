"""Rebuild the vector figures from CSVs. Requires ReportLab, which includes the Vera fonts."""
from pathlib import Path
from reportlab.pdfgen import canvas
from reportlab.pdfbase import pdfmetrics
from reportlab.pdfbase.ttfonts import TTFont
from reportlab.lib.colors import HexColor
import reportlab, csv,os
root=Path(__file__).resolve().parent
dest=root/'paper';dest.mkdir(exist_ok=True)
rd=lambda p:list(csv.DictReader((root/p).open(encoding='utf8')))
fonts=Path(reportlab.__file__).parent/'fonts'
for nm in ('Vera','VeraBd'):pdfmetrics.registerFont(TTFont(nm,str(fonts/(nm+'.ttf'))))
navy='#152D42';teal='#00685F';gray='#445B6C';gold='#943E14';light='#E9F4F2';rule='#ABBDC2'
def setup(n,h):
    global c
    c=canvas.Canvas(str(dest/(n+'.pdf')),pagesize=(396,h),invariant=1,initialFontName='Vera')
    c.setAuthor('Anonymous');c.setTitle(n);c.setCreator("ReportLab")
def label(x,y,t,s=8,b=False,col=navy,align='L'):
    face='VeraBd' if b else 'Vera';c.setFont(face,s);c.setFillColor(HexColor(col))
    {'L':c.drawString,'C':c.drawCentredString,'R':c.drawRightString}[align](x,y,str(t))
def line(x,y,x2,y2,col=rule,w=.6):
    c.setStrokeColor(HexColor(col));c.setLineWidth(w);c.line(x,y,x2,y2)
def bar(x,y,w,h,col):
    c.setFillColor(HexColor(col));c.rect(x,y,w,h,fill=1,stroke=0)
def arrow(x,y,x2):
    line(x,y,x2-1,y,gray,.9);line(x2-4,y-2.5,x2-1,y,gray,.9);line(x2-4,y+2.5,x2-1,y,gray,.9)
def finish():c.showPage();c.save()
J=rd('model_analysis/results/distinct_items.csv');extra=rd('model_analysis/results/constant_tests.csv')
assert len(J)==311 and len(extra)==32 and sum(int(r['separated']) for r in extra)==20
setup('semantic_checks',119)
# A readable count tree. Each split is an arithmetic partition of the preceding node.
for x,txt in [(0,'LEAN CERTIFICATES'),(141,'COORDINATE TESTS'),(278,'TWO CONSTANT TESTS')]:
    label(x,110,txt,7.3,True,gray)
for x in (0,141,278):line(x,104,x+118,104,rule,.65)
def block(x,y,n,line1,line2,col):
    bar(x,y,118,37,'#F0F4F6' if col==navy else light if col==teal else '#FBF0E9')
    bar(x,y,2,37,col);label(x+8,y+14,n,12.4,True,col)
    label(x+41,y+20,line1,7.5,False,col);label(x+41,y+10,line2,7.5,False,col)
block(0,57,311,'distinct typed','combinations',navy)
block(0,3,108,'equivalent to','the source',teal)
block(141,57,203,'different from','the source',navy)
block(141,3,171,'detected by a','coordinate',teal)
block(278,57,32,'matched all','coordinates',navy)
block(278,3,20,'detected here','12 still missed',teal)
for x,xx in [(118,141),(259,278)]:arrow(x+2,75.5,xx-1)
for x in [59,200,337]:
    line(x,57,x,41,gray,.8);line(x-2.5,45,x,41,gray,.8);line(x+2.5,45,x,41,gray,.8)
finish()
setup("paired_effects",244)
main=rd('statistics/results/main20.csv')
mods={'qwen':'Qwen','deepseek':'DeepSeek','rho':'Rho','internlm':'InternLM'}
x0=204;scale=.83
val=lambda x:x0+scale*float(x)
label(1,234,"Model",8,True);label(87,234,'D / E',8,True,align='C')
label(204,234,'Difference (pp)',8,True,align='C');label(392,234,'Estimate   [95% CI]',8,True,align='R')
line(0,229,396,229,navy,.85)
for i,k in enumerate([-100,-50,0,50,100]):
    x=val(k);line(x,17,x,225, ('#6B7D86' if k==0 else '#D5DFE2'),.9 if k==0 else .4)
    label(x,5,('+' if k>0 else '')+str(k),7,False,gray,'C')
for i,(block,axis,title) in enumerate([('budget','dependency','Scope, 8 sources'),('budget','whole','Whole, 8 sources'),('transfer','whole','Transfer, 12 sources')]):
    y=217-70*i
    label(1,y,title,7.7,True,teal)
    if i>0:line(0,y+10,396,y+10,rule,.5)
    for j,(model,name) in enumerate(mods.items()):
        r=next(r for r in main if r['model']==model and r['block']==block and r['axis']==axis and r['condition'] in ('natural','fixed'))
        v,l,h=[float(r[k]) for k in ('delta_pp','ci95_low_pp','ci95_high_pp')]
        yy=y-12.5*(j+1);yc=yy+2.5
        label(1,yy,name,7.65);label(87,yy,r['D']+' / '+r['E'],7.6,False,navy,'C')
        line(val(l),yc,val(h),yc,navy,.93)
        for e in (l,h):line(val(e),yc-2,val(e),yc+2,navy,.85)
        bar(val(v)-2.4,yc-2.4,4.8,4.8,teal)
        label(326,yy,(f'{v:+.1f}' if v!=0 else '0.0'),7.5,True,navy,'R')
        label(393,yy,f'[{l:.1f}, {h:.1f}]',7.35,False,navy,'R')
finish()
