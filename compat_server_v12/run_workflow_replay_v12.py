#!/usr/bin/env python3
from __future__ import annotations
import json, os, shutil, socket, subprocess, sys, tempfile, time
from pathlib import Path
HERE=Path(__file__).resolve().parent; ROOT=HERE.parent; DOCS=ROOT/'docs'
STATE=Path(tempfile.mkdtemp(prefix='shuo-v12-workflow-'))

def free_port():
    with socket.socket() as sock:
        sock.bind(('127.0.0.1',0));return sock.getsockname()[1]

def wait_port(port,timeout=15):
    end=time.time()+timeout
    while time.time()<end:
        try:
            with socket.create_connection(('127.0.0.1',port),timeout=.25): return True
        except OSError: time.sleep(.1)
    return False

def create_fixtures():
    out=STATE/'output'; out.mkdir(parents=True,exist_ok=True)
    # Real image fixture for derivative/grid workflows.
    from PIL import Image, ImageDraw
    img=Image.new('RGB',(640,360),'white'); d=ImageDraw.Draw(img)
    d.rectangle((0,0,319,179),fill=(220,80,80)); d.rectangle((320,0,639,179),fill=(80,160,220)); d.rectangle((0,180,319,359),fill=(100,190,110)); d.rectangle((320,180,639,359),fill=(210,180,70))
    d.text((20,20),'SHUO V12',fill='black'); img.save(out/'v12_fixture.png')
    cmd=['ffmpeg','-y','-f','lavfi','-i','testsrc2=size=640x360:rate=24','-f','lavfi','-i','sine=frequency=880:sample_rate=48000','-t','3','-c:v','libx264','-pix_fmt','yuv420p','-c:a','aac','-shortest',str(out/'v12_fixture.mp4')]
    cp=subprocess.run(cmd,capture_output=True,text=True)
    if cp.returncode: raise RuntimeError('ffmpeg fixture failed: '+cp.stderr[-2000:])

def main():
    create_fixtures()
    port=free_port();comfy_port=free_port()
    env=os.environ.copy(); env['SHUO_V12_STATE_DIR']=str(STATE);env['V12_TEST_API_BASE']=f'http://127.0.0.1:{port}';env['V12_TEST_COMFY_BASE']=f'http://127.0.0.1:{comfy_port}'
    proc=subprocess.Popen([sys.executable,'-m','uvicorn','app:app','--host','127.0.0.1','--port',str(port),'--log-level','error'],cwd=HERE,env=env,stdout=subprocess.PIPE,stderr=subprocess.PIPE,text=True,encoding='utf-8',errors='replace')
    comfy=subprocess.Popen([sys.executable,'-m','uvicorn','mock_comfyui_v12:app','--host','127.0.0.1','--port',str(comfy_port),'--log-level','error'],cwd=HERE,env=env,stdout=subprocess.PIPE,stderr=subprocess.PIPE,text=True,encoding='utf-8',errors='replace')
    try:
        if not wait_port(port):
            out,err=proc.communicate(timeout=2); raise RuntimeError('V12 server did not start: '+err[-3000:])
        if not wait_port(comfy_port): raise RuntimeError('Mock ComfyUI did not start')
        cp=subprocess.run(['node',str(HERE/'workflow_replay_v12.mjs')],cwd=ROOT,env=env,capture_output=True,text=True,encoding='utf-8',errors='replace',timeout=180)
        try: result=json.loads(cp.stdout)
        except Exception: result={'version':'V12','passed':0,'total':0,'parseError':True,'stdout':cp.stdout,'stderr':cp.stderr,'returncode':cp.returncode}
        result['returncode']=cp.returncode
        # Capture backend request telemetry from state for workflow evidence.
        tele=STATE/'recovery-v12'/'request-telemetry.jsonl'
        if tele.exists():
            lines=[json.loads(x) for x in tele.read_text(encoding='utf-8').splitlines() if x.strip()]
            result['telemetry']={'requests':len(lines),'statusCounts':{},'recoveryCodeCounts':{}}
            for row in lines:
                s=str(row.get('status','')); result['telemetry']['statusCounts'][s]=result['telemetry']['statusCounts'].get(s,0)+1
                code=str(row.get('recoveryCode') or '')
                if code: result['telemetry']['recoveryCodeCounts'][code]=result['telemetry']['recoveryCodeCounts'].get(code,0)+1
        DOCS.mkdir(exist_ok=True)
        (DOCS/'WORKFLOW_REPLAY_V12.json').write_text(json.dumps(result,ensure_ascii=False,indent=2),encoding='utf-8')
        print(json.dumps(result,ensure_ascii=False,indent=2))
        return cp.returncode
    finally:
        proc.terminate(); comfy.terminate()
        try: proc.wait(timeout=3)
        except subprocess.TimeoutExpired: proc.kill()
        try: comfy.wait(timeout=3)
        except subprocess.TimeoutExpired: comfy.kill()
        shutil.rmtree(STATE,ignore_errors=True)
if __name__=='__main__': raise SystemExit(main())
