#!/usr/bin/env python3
from __future__ import annotations
import json,os,shutil,socket,subprocess,sys,tempfile,time
from pathlib import Path
HERE=Path(__file__).resolve().parent;ROOT=HERE.parent;STATE=Path(tempfile.mkdtemp(prefix='shuo-v12-frontend-'))
def free_port():
 with socket.socket() as sock:
  sock.bind(('127.0.0.1',0));return sock.getsockname()[1]
def wait_port(port,timeout=12):
 end=time.time()+timeout
 while time.time()<end:
  try:
   with socket.create_connection(('127.0.0.1',port),timeout=.25):return True
  except OSError:time.sleep(.1)
 return False
def main():
 port=free_port();env=os.environ.copy();env['SHUO_V12_STATE_DIR']=str(STATE);env['V12_TEST_API_BASE']=f'http://127.0.0.1:{port}'
 proc=subprocess.Popen([sys.executable,'-m','uvicorn','app:app','--host','127.0.0.1','--port',str(port),'--log-level','error'],cwd=HERE,env=env,stdout=subprocess.PIPE,stderr=subprocess.PIPE,text=True,encoding='utf-8',errors='replace')
 try:
  if not wait_port(port):
   out,err=proc.communicate(timeout=2);raise RuntimeError('V12 server did not start: '+err[-2000:])
  cp=subprocess.run(['node',str(HERE/'frontend_integration_v12.mjs')],cwd=ROOT,env=env,capture_output=True,text=True,encoding='utf-8',errors='replace',timeout=90)
  try:result=json.loads(cp.stdout)
  except Exception:result={'passed':0,'total':0,'parseError':True,'stdout':cp.stdout,'stderr':cp.stderr,'returncode':cp.returncode}
  result['returncode']=cp.returncode;(ROOT/'docs'/'FRONTEND_INTEGRATION_V12.json').write_text(json.dumps(result,ensure_ascii=False,indent=2),encoding='utf-8');print(json.dumps(result,ensure_ascii=False,indent=2));return cp.returncode
 finally:
  proc.terminate()
  try:proc.wait(timeout=3)
  except subprocess.TimeoutExpired:proc.kill()
  shutil.rmtree(STATE,ignore_errors=True)
if __name__=='__main__':raise SystemExit(main())
