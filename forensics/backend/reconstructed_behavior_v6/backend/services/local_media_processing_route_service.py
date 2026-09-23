"""V6 behavior reconstruction of deterministic local-media helpers and route command construction.
Not original source; external process execution is injectable.
"""
from __future__ import annotations
import hashlib,json,math,os,random,re,subprocess,time
VIDEO_CLIP_FPS_OPTIONS=(24,25,30,50,60)
STORYBOARD_FRAME_DEFAULT_COUNT=8
STORYBOARD_FRAME_MAX_COUNT=24

def _parse_ratio(value):
    text=str(value or '').strip()
    if not text or text=='0/0': return 0.0
    if '/' in text:
        a,b=text.split('/',1)
        try: return float(a)/float(b) if float(b) else 0.0
        except ValueError: return 0.0
    try:return float(text)
    except ValueError:return 0.0

def _normalize_fps_int(value):
    fps=_parse_ratio(value) if isinstance(value,str) else float(value or 0)
    if fps<=0:return 0
    return int(round(fps))

def _normalize_requested_clip_fps(value):
    fps=_normalize_fps_int(value)
    if fps<=0:return 0
    return min(VIDEO_CLIP_FPS_OPTIONS,key=lambda x:abs(x-fps))

def _normalize_storyboard_frame_count(value):
    try:n=int(value)
    except Exception:n=STORYBOARD_FRAME_DEFAULT_COUNT
    return max(1,min(STORYBOARD_FRAME_MAX_COUNT,n))

def _format_storyboard_frame_time(value): return f'{max(0.0,float(value or 0)):.3f}'

def _build_equal_storyboard_segments(duration_sec,count):
    duration=max(0.0,float(duration_sec or 0)); count=_normalize_storyboard_frame_count(count)
    if duration<=0:return []
    step=duration/count
    return [{'start':i*step,'end':duration if i==count-1 else (i+1)*step,'duration':(duration if i==count-1 else (i+1)*step)-i*step} for i in range(count)]

def _merge_storyboard_segments_to_limit(segments,limit):
    items=[dict(x) for x in (segments or []) if float(x.get('end',0))>float(x.get('start',0))]
    limit=max(1,int(limit or 1))
    while len(items)>limit:
        shortest=min(range(len(items)),key=lambda i:float(items[i].get('end',0))-float(items[i].get('start',0)))
        if shortest==0: neighbor=1
        elif shortest==len(items)-1: neighbor=shortest-1
        else:
            left_d=float(items[shortest-1]['end'])-float(items[shortest-1]['start'])
            right_d=float(items[shortest+1]['end'])-float(items[shortest+1]['start'])
            neighbor=shortest-1 if left_d<=right_d else shortest+1
        a,b=sorted((shortest,neighbor)); merged={'start':items[a]['start'],'end':items[b]['end']}; merged['duration']=float(merged['end'])-float(merged['start'])
        items[a:b+1]=[merged]
    return items

def _resolve_storyboard_frame_segments(duration_sec,detected,count,exact_count=False):
    count=_normalize_storyboard_frame_count(count)
    segments=_merge_storyboard_segments_to_limit(detected,count) if detected else []
    if exact_count and len(segments)!=count: return _build_equal_storyboard_segments(duration_sec,count)
    return segments or _build_equal_storyboard_segments(duration_sec,count)

def _parse_json_object(body):
    if isinstance(body,(bytes,bytearray)):body=bytes(body).decode('utf-8')
    data=json.loads(body or '{}')
    if not isinstance(data,dict):raise ValueError('Invalid JSON')
    return data

def _new_filename(prefix,ext): return f'{prefix}_{int(time.time()*1000)}_{random.randint(1000,9999)}.{str(ext).lstrip(".")}'

def _poster_signature(path):
    st=os.stat(path); raw=f'{os.path.abspath(path)}|{getattr(st,"st_mtime_ns",int(st.st_mtime*1e9))}|{st.st_size}'.encode()
    return hashlib.sha1(raw).hexdigest()

def build_video_cut_command(ffmpeg,src,out,start_sec,end_sec,fps=0):
    duration=max(0,float(end_sec)-float(start_sec)); cmd=[ffmpeg,'-y','-ss',str(float(start_sec)),'-i',src,'-t',str(duration),'-c:v','libx264','-preset','fast','-c:a','aac']
    fps=_normalize_requested_clip_fps(fps)
    if fps:cmd += ['-r',str(fps)]
    cmd += [out]; return cmd

def build_audio_cut_command(ffmpeg,src,out,start_sec,end_sec):
    return [ffmpeg,'-y','-ss',str(float(start_sec)),'-i',src,'-t',str(max(0,float(end_sec)-float(start_sec))),'-vn','-c:a','libmp3lame','-b:a','192k',out]

def build_reverse_command(ffmpeg,src,out,has_audio=True):
    filt='[0:v]reverse,setpts=PTS-STARTPTS,format=yuv420p[v]'
    if has_audio:filt += ';[0:a]areverse,asetpts=PTS-STARTPTS[a]'
    cmd=[ffmpeg,'-y','-i',src,'-filter_complex',filt,'-map','[v]']
    if has_audio:cmd += ['-map','[a]']
    return cmd+[out]

def build_first_frame_command(ffmpeg,src,out): return [ffmpeg,'-y','-ss','0','-i',src,'-frames:v','1','-vf','scale=240:-2','-q:v','8','-an',out]

def build_storyboard_frame_command(ffmpeg,src,out,capture_time): return [ffmpeg,'-y','-ss',_format_storyboard_frame_time(capture_time),'-i',src,'-frames:v','1','-vf','scale=480:-2','-q:v','5','-an',out]

class LocalMediaProcessingRouteService:
    def __init__(self, output_dir_getter, resolve_local_virtual_path, read_body=None, path_exists=os.path.exists, ffmpeg_getter=lambda:'ffmpeg', ffprobe_getter=lambda:'ffprobe'):
        self._get_output_dir=output_dir_getter; self._resolve_local_virtual_path=resolve_local_virtual_path; self._read_body=read_body; self._path_exists=path_exists; self._get_ffmpeg=ffmpeg_getter; self._get_ffprobe=ffprobe_getter
    @staticmethod
    def _json_ok(data):return {'kind':'json_ok','data':data}
    @staticmethod
    def _json_err(code,message):return {'kind':'json_err','code':int(code),'message':str(message)}
    @staticmethod
    def _parse_json_object(body):return _parse_json_object(body)
    @staticmethod
    def _parse_ratio(value):return _parse_ratio(value)
    @staticmethod
    def _normalize_fps_int(value):return _normalize_fps_int(value)
    @staticmethod
    def _normalize_requested_clip_fps(value):return _normalize_requested_clip_fps(value)
    def _output_dir(self):return self._get_output_dir()
    def _ffmpeg(self):return self._get_ffmpeg()
    def _ffprobe(self):return self._get_ffprobe()
    def _validate_src_path(self,src,missing_message='Source video not found'):
        text=str(src or '').strip()
        if not text:raise ValueError('Missing src')
        if text.startswith('../') or text.startswith('..\\') or '/..' in text.replace('\\','/'):raise ValueError('Invalid src path')
        local=self._resolve_local_virtual_path(text)
        if not local or not self._path_exists(local):raise FileNotFoundError(missing_message)
        return local
    @staticmethod
    def _run_process(cmd,timeout=120,startupinfo=None):
        proc=subprocess.Popen(cmd,stdout=subprocess.PIPE,stderr=subprocess.PIPE,startupinfo=startupinfo)
        try:stdout,stderr=proc.communicate(timeout=timeout)
        except subprocess.TimeoutExpired:proc.kill();proc.communicate();raise TimeoutError('FFmpeg process timeout')
        return proc.returncode,stdout.decode('utf-8','ignore'),stderr.decode('utf-8','ignore')
    @staticmethod
    def _ffprobe_video_fps_int(meta):
        streams=(meta or {}).get('streams') or []
        video=next((s for s in streams if s.get('codec_type') in (None,'video')),streams[0] if streams else {})
        return _normalize_fps_int(video.get('avg_frame_rate') or video.get('r_frame_rate'))
    @staticmethod
    def _ffprobe_has_audio(meta): return any(s.get('codec_type')=='audio' for s in ((meta or {}).get('streams') or []))
    @staticmethod
    def _ffprobe_video_wh(meta):
        for s in ((meta or {}).get('streams') or []):
            if s.get('width') and s.get('height'):return int(s['width']),int(s['height'])
        raise ValueError('FFprobe failed: missing width/height')
    @staticmethod
    def _normalize_storyboard_frame_count(value):return _normalize_storyboard_frame_count(value)
    @staticmethod
    def _format_storyboard_frame_time(value):return _format_storyboard_frame_time(value)
    @staticmethod
    def _merge_storyboard_segments_to_limit(segments,limit):return _merge_storyboard_segments_to_limit(segments,limit)
    @staticmethod
    def _build_equal_storyboard_segments(duration,count):return _build_equal_storyboard_segments(duration,count)
    @staticmethod
    def _resolve_storyboard_frame_segments(duration,detected,count,exact_count=False):return _resolve_storyboard_frame_segments(duration,detected,count,exact_count)
    def handle_post(self,path,body):
        payload=self._parse_json_object(body)
        routes={'/api/v2/video/cut':'video_cut','/api/v2/audio/cut':'audio_cut','/api/v2/video/clip_export':'video_clip_export','/api/v2/audio/compose':'audio_compose','/api/v2/video/reverse':'video_reverse','/api/v2/video/separate_audio_video':'video_separate_audio_video','/api/v2/video/compose':'video_compose','/api/v2/video/meta':'video_meta','/api/v2/video/first_frame':'video_first_frame','/api/v2/video/storyboard_frames':'video_storyboard_frames'}
        return {'kind':'forensic_route','handler':routes.get(path),'payload':payload} if path in routes else None
