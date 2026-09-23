"""V9 source-like reconstruction of backend.services.smart_clip_segment_planner.

Evidence sources:
- native Nuitka symbols/constants for this exact module,
- recovered renderer smartClipJobService.js constants,
- V5/V6 ARM64 CFG evidence.

SceneDetector-specific calls are not claimed byte-equivalent.  The normalization, equal split,
merge and duration-limit semantics are reconstructed for maintainable replacement code.
"""
from __future__ import annotations
import math
from typing import Any

SMART_CLIP_MIN_SEGMENTS = 2
SMART_CLIP_MAX_SEGMENTS = 25
SMART_CLIP_DEFAULT_SEGMENTS = 20
SMART_CLIP_FPS_OPTIONS = (16, 24, 30)
SMART_CLIP_DEFAULT_FPS = 24
SMART_CLIP_MAX_SEGMENT_DURATION_SECONDS = 600.0
SMART_CLIP_OUTPUT_MODE_SEGMENTS = "videoSegments"
SMART_CLIP_OUTPUT_MODE_KEYFRAMES = "keyframes"
SMART_CLIP_OUTPUT_MODE_ANALYSIS = "analysis"
SMART_CLIP_DEFAULT_OUTPUT_MODE = SMART_CLIP_OUTPUT_MODE_SEGMENTS


def normalize_smart_clip_max_segments(value: Any) -> int:
    try: n = round(float(value))
    except Exception: n = SMART_CLIP_DEFAULT_SEGMENTS
    return max(SMART_CLIP_MIN_SEGMENTS, min(SMART_CLIP_MAX_SEGMENTS, n))


def normalize_smart_clip_fps(value: Any) -> int:
    try: n = round(float(value))
    except Exception: n = SMART_CLIP_DEFAULT_FPS
    return n if n in SMART_CLIP_FPS_OPTIONS else SMART_CLIP_DEFAULT_FPS


def normalize_smart_clip_max_segment_duration(value: Any) -> float:
    if value in (None, ""): return 0.0
    try: n=float(value)
    except Exception: return 0.0
    if n <= 0: return 0.0
    return max(1.0, min(SMART_CLIP_MAX_SEGMENT_DURATION_SECONDS, n))


def normalize_smart_clip_output_mode(value: Any) -> str:
    text=str(value or '').strip()
    return text if text in {SMART_CLIP_OUTPUT_MODE_ANALYSIS, SMART_CLIP_OUTPUT_MODE_KEYFRAMES, SMART_CLIP_OUTPUT_MODE_SEGMENTS} else SMART_CLIP_DEFAULT_OUTPUT_MODE


class SmartClipSegmentPlanner:
    @staticmethod
    def _timecode_seconds(value: Any) -> float:
        if hasattr(value, 'get_seconds'):
            try:return max(0.0,float(value.get_seconds()))
            except Exception:return 0.0
        try:return max(0.0,float(value))
        except Exception:return 0.0

    @classmethod
    def equal_split(cls, duration_sec: float, max_segments: int = SMART_CLIP_DEFAULT_SEGMENTS) -> list[dict[str,float]]:
        duration=max(0.0,float(duration_sec or 0.0))
        if duration <= 0:return []
        count=max(1,min(normalize_smart_clip_max_segments(max_segments), max(1,int(math.ceil(duration / 0.05)))))
        step=duration/count
        return [{'start':i*step,'end':duration if i==count-1 else (i+1)*step} for i in range(count)]

    @staticmethod
    def merge_segments_to_limit(segments: list[dict[str,Any]], max_segments: int) -> list[dict[str,float]]:
        items=[{'start':float(x.get('start',0)),'end':float(x.get('end',0))} for x in (segments or []) if float(x.get('end',0))>float(x.get('start',0))]
        limit=max(1,int(max_segments or 1))
        while len(items)>limit:
            # Merge the adjacent pair with the smallest combined duration; deterministic and
            # consistent with the native helper's stated purpose.
            idx=min(range(len(items)-1), key=lambda i: items[i+1]['end']-items[i]['start'])
            items[idx:idx+2]=[{'start':items[idx]['start'],'end':items[idx+1]['end']}]
        return items

    @staticmethod
    def split_segments_to_duration_limit(segments: list[dict[str,Any]], max_segment_duration_sec: float) -> list[dict[str,float]]:
        limit=normalize_smart_clip_max_segment_duration(max_segment_duration_sec)
        if not limit:return [{'start':float(x['start']),'end':float(x['end'])} for x in segments]
        out=[]
        for seg in segments:
            start=float(seg['start']);end=float(seg['end'])
            while end-start>limit:
                out.append({'start':start,'end':start+limit});start+=limit
            if end>start:out.append({'start':start,'end':end})
        return out

    @classmethod
    def postprocess_segments(cls, raw_segments, max_segments=SMART_CLIP_DEFAULT_SEGMENTS, max_segment_duration_sec=0, black_intervals=None):
        segs=[]
        for item in raw_segments or []:
            if isinstance(item,dict):start=cls._timecode_seconds(item.get('start'));end=cls._timecode_seconds(item.get('end'))
            elif isinstance(item,(tuple,list)) and len(item)>=2:start=cls._timecode_seconds(item[0]);end=cls._timecode_seconds(item[1])
            else:continue
            if end>start:segs.append({'start':start,'end':end})
        segs.sort(key=lambda x:(x['start'],x['end']))
        # Drop segments fully inside a detected black interval.
        blacks=[(cls._timecode_seconds(x[0]),cls._timecode_seconds(x[1])) for x in (black_intervals or []) if isinstance(x,(tuple,list)) and len(x)>=2]
        segs=[s for s in segs if not any(s['start']>=a and s['end']<=b for a,b in blacks)]
        segs=cls.split_segments_to_duration_limit(segs,max_segment_duration_sec)
        return cls.merge_segments_to_limit(segs,normalize_smart_clip_max_segments(max_segments))

    def run_detect_content_boundaries(self, *args, **kwargs):
        raise NotImplementedError('PySceneDetect detector call remains native/third-party dependent in V9')

    def run_detect_adaptive_boundaries(self, *args, **kwargs):
        raise NotImplementedError('PySceneDetect adaptive detector call remains native/third-party dependent in V9')

    def detect_black_intervals(self, *args, **kwargs):
        return []
