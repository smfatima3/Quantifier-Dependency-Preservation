"""Reproducible controller. The Hugging Face and tokenizer clients stay separate."""
import sys,os,subprocess,json
from pathlib import Path
root=Path(__file__).resolve().parent
os.chdir(root)
state=root/'state'
env=os.environ.copy()
env.update(PYTHONUTF8='1',USE_TF='0',USE_FLAX='0',USE_TORCH='0',LEAN_NUM_THREADS='1',
           HF_HUB_DISABLE_TELEMETRY='1',QM_CLIENT_LIB=str(root/'.hf-client'),QM_STATE=str(state))
def run(client,*args):
    e=dict(env,PYTHONPATH=str(root/('.hf-client' if client else '.text')))
    subprocess.run([sys.executable,'-u','-B',*args],check=True,env=e)
def deploy(kind):
    run(True,'deploy.py',kind,'--space','space','--dir',str(state),'--wait')
def main(action):
    if action=='login':
        run(True,'-c','from huggingface_hub import get_token;from huggingface_hub._login import _device_code_login;get_token() or _device_code_login()')
        return
    if action=='status':
        run(True,'deploy.py','status','--space','space','--dir',str(state))
        return
    if action not in ('cpu','gpu','check'):raise ValueError('Choose check, login, cpu, gpu or status')
    run(False,'stage/run_study.py','check')
    if action=='check':return
    deploy(action)
    run(False,'stage/run_study.py',action)
if __name__=='__main__':main(sys.argv[1])
