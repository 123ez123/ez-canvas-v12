from __future__ import annotations
import json, math, os, subprocess, threading, time, uuid
from pathlib import Path
from typing import Any

SMART_CLIP_MIN_SEGMENTS=2
SMART_CLIP_MAX_SEGMENTS=25
SMART_CLIP_DEFAULT_SEGMENTS=20
SMART_CLIP_FPS_OPTIONS=(16,24,30)
SMART_CLIP_DEFAULT_FPS=24
SMART_CLIP_MAX_SEGMENT_DURATION_SECONDS=600
MODES={'videoSegments','keyframes','analysis'}


def _norm_options(value:Any)->dict[str,Any]:
    v=value if isinstance(value,dict) else {}
    try:count=round(float(v.get('maxSegments',SMART_CLIP_DEFAULT_SEGMENTS)))
    except:count=SMART_CLIP_DEFAULT_SEGMENTS
    count=max(SMART_CLIP_MIN_SEGMENTS,min(SMART_CLIP_MAX_SEGMENTS,count))
    try:fps=round(float(v.get('fps',SMART_CLIP_DEFAULT_FPS)))
    except:fps=SMART_CLIP_DEFAULT_FPS
    if fps not in SMART_CLIP_FPS_OPTIONS:fps=SMART_CLIP_DEFAULT_FPS
    output=str(v.get('outputMode') or 'videoSegments').strip()
    if output not in MODES:output='videoSegments'
    try:maxdur=float(v.get('maxSegmentDurationSec') or 0)
    except:maxdur=0
    maxdur=max(0,min(SMART_CLIP_MAX_SEGMENT_DURATION_SECONDS,maxdur))
    return {'mode':str(v.get('mode') or 'stable'),'maxSegments':count,'unlimitedSegments':v.get('unlimitedSegments') is True,'fps':fps,'outputMode':output,'keyframeSelectionPolicy':str(v.get('keyframeSelectionPolicy') or ''),'preserveWholeVideo':v.get('preserveWholeVideo') is True,'maxSegmentDurationSec':maxdur}


def _duration(path:Path)->float:
    try:
        cp=subprocess.run(['ffprobe','-v','error','-show_entries','format=duration','-of','json',str(path)],capture_output=True,text=True,timeout=15)
        if cp.returncode==0:
            return max(0.0,float(json.loads(cp.stdout or '{}').get('format',{}).get('duration') or 0))
    except Exception:pass
    return 0.0


class SmartClipCompatV9:
    """Deterministic compatibility reconstruction.

    The original native module uses scene detection/FFmpeg. In V9 we preserve the job/status
    contract and option normalization, and use duration-aware equal segmentation when the
    original scene detector is unavailable. This is intentionally marked in response metadata.
    """
    def __init__(self,state_dir:Path,resolver):
        self.state_dir=Path(state_dir);self.resolver=resolver;self.jobs={};self.lock=threading.Lock()
    def start(self,payload:dict[str,Any])->dict[str,Any]:
        src=str(payload.get('src') or '').strip()
        if not src:return {'status_code':400,'body':{'success':False,'error':'Missing smart clip source'}}
        options=_norm_options(payload.get('options'))
        job_id='smartclip_'+uuid.uuid4().hex
        job={'success':True,'jobId':job_id,'status':'processing','stage':'prepare','progress':0,'outputMode':options['outputMode'],'segments':[],'recoveryApproximation':True}
        with self.lock:self.jobs[job_id]=job
        self._run(job_id,src,options)
        return {'status_code':200,'body':{'success':True,'jobId':job_id,'status':'processing','outputMode':options['outputMode']}}
    def status(self,job_id:str)->dict[str,Any]:
        with self.lock:job=self.jobs.get(str(job_id or '').strip())
        if not job:return {'status_code':404,'body':{'success':False,'error':'Smart clip job not found'}}
        return {'status_code':200,'body':dict(job)}
    def _run(self,job_id:str,src:str,opt:dict[str,Any])->None:
        try:
            path=Path(self.resolver(src))
            if not path.exists():raise FileNotFoundError('Smart clip source not found')
            dur=_duration(path)
            if dur<=0:dur=1.0
            count=1 if opt['preserveWholeVideo'] else (opt['maxSegments'] if not opt['unlimitedSegments'] else max(2,min(25,int(math.ceil(dur/5.0)))))
            if opt['maxSegmentDurationSec']>0:count=max(count,int(math.ceil(dur/opt['maxSegmentDurationSec'])))
            count=max(1,min(100,count));step=dur/count
            segments=[]
            job_dir=self.state_dir/'output'/'smartclip'/job_id
            job_dir.mkdir(parents=True,exist_ok=True)
            for i in range(count):
                start=i*step;end=dur if i==count-1 else min(dur,(i+1)*step);segdur=max(0,end-start);mid=start+segdur/2
                file_name='';local_path=''
                if opt['outputMode']=='keyframes':
                    file_name=f'smartclip_{i+1:03d}.jpg';target=job_dir/file_name
                    cp=subprocess.run(['ffmpeg','-hide_banner','-loglevel','error','-ss',f'{mid:.6f}','-i',str(path),'-frames:v','1','-q:v','2',str(target),'-y'],capture_output=True,text=True,timeout=60)
                    if cp.returncode==0 and target.exists(): local_path=target.relative_to(self.state_dir).as_posix()
                elif opt['outputMode']=='videoSegments':
                    file_name=f'smartclip_{i+1:03d}.mp4';target=job_dir/file_name
                    cp=subprocess.run(['ffmpeg','-hide_banner','-loglevel','error','-ss',f'{start:.6f}','-i',str(path),'-t',f'{segdur:.6f}','-c:v','libx264','-pix_fmt','yuv420p','-c:a','aac','-movflags','+faststart',str(target),'-y'],capture_output=True,text=True,timeout=120)
                    if cp.returncode==0 and target.exists(): local_path=target.relative_to(self.state_dir).as_posix()
                segments.append({'index':i+1,'start':round(start,6),'end':round(end,6),'duration':round(segdur,6),'fps':opt['fps'],'keyframeIndex':max(0,round(mid*opt['fps'])),'keyframeTimeSec':round(mid,6),'keyframeSelectionPolicy':opt['keyframeSelectionPolicy'],'personFound':False,'fileName':file_name,'localPath':local_path,'url':'/'+local_path if local_path else '', 'recoveryApproximation':True})
            with self.lock:self.jobs[job_id].update({'status':'done','stage':'complete','progress':1,'segments':segments,'durationSec':dur,'outputMode':opt['outputMode']})
        except Exception as exc:
            with self.lock:self.jobs[job_id].update({'status':'error','stage':'processing','error':str(exc),'progress':1})

# Native symbol-compatible forensic alias.
SmartClipRouteService = SmartClipCompatV9
