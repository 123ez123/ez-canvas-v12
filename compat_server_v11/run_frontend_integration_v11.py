#!/usr/bin/env python3
from __future__ import annotations
import json,os,shutil,socket,subprocess,sys,tempfile,time
from pathlib import Path
HERE=Path(__file__).resolve().parent;ROOT=HERE.parent;STATE=Path(tempfile.mkdtemp(prefix='shuo-v11-frontend-'))
def wait_port(port=8777,timeout=12):
 end=time.time()+timeout
 while time.time()<end:
  try:
   with socket.create_connection(('127.0.0.1',port),timeout=.25):return True
  except OSError:time.sleep(.1)
 return False
def main():
 env=os.environ.copy();env['SHUO_V11_STATE_DIR']=str(STATE)
 proc=subprocess.Popen([sys.executable,'-m','uvicorn','app:app','--host','127.0.0.1','--port','8777','--log-level','error'],cwd=HERE,env=env,stdout=subprocess.PIPE,stderr=subprocess.PIPE,text=True)
 try:
  if not wait_port():
   out,err=proc.communicate(timeout=2);raise RuntimeError('V11 server did not start: '+err[-2000:])
  cp=subprocess.run(['node',str(HERE/'frontend_integration_v11.mjs')],cwd=ROOT,capture_output=True,text=True,timeout=90)
  try:result=json.loads(cp.stdout)
  except Exception:result={'passed':0,'total':0,'parseError':True,'stdout':cp.stdout,'stderr':cp.stderr,'returncode':cp.returncode}
  result['returncode']=cp.returncode;(ROOT/'docs'/'FRONTEND_INTEGRATION_V11.json').write_text(json.dumps(result,ensure_ascii=False,indent=2),encoding='utf-8');print(json.dumps(result,ensure_ascii=False,indent=2));return cp.returncode
 finally:
  proc.terminate()
  try:proc.wait(timeout=3)
  except subprocess.TimeoutExpired:proc.kill()
  shutil.rmtree(STATE,ignore_errors=True)
if __name__=='__main__':raise SystemExit(main())
