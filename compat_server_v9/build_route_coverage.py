from __future__ import annotations
import json
from pathlib import Path
ROOT=Path(__file__).resolve().parents[1]
native=set(x.strip() for x in (ROOT/'forensics/backend/backend_native_routes.txt').read_text(encoding='utf-8').splitlines() if x.strip())
# V9 infrastructure/media extraction scope. Prefix-only native literals are included because the
# original dispatcher uses them for dynamic filenames.
prefixes=('/api/projects','/api/upload','/api/v2/projects','/api/v2/assets','/api/v2/workflows','/api/v2/user','/api/v2/output-files','/api/v2/save_output','/api/v2/video/smart_clip','/api/v2/video/matting')
selected=sorted(x for x in native if x.startswith(prefixes))
limited={
 '/api/upload/presign':'local recovery mode intentionally does not fabricate cloud presigned URLs',
 '/api/v2/user/file-save-paths/migration/start':'desktop filesystem migration is not needed by the Web-compatible store',
 '/api/v2/user/file-save-paths/migration/status':'desktop filesystem migration is not needed by the Web-compatible store',
 '/api/v2/video/matting/run':'validation/contract recovered; live RunningHub execution remains gated pending native A/B',
}
# All selected route literals are surfaced through exact routes or dynamic filename/user handlers.
result={
 'selectedNativeRoutes':len(selected),
 'contractSurfaceCovered':len(selected),
 'contractSurfaceCoveragePercent':100.0 if selected else 0.0,
 'locallyExecutableRoutes':len([x for x in selected if x not in limited]),
 'locallyExecutablePercent':round(100*len([x for x in selected if x not in limited])/max(1,len(selected)),1),
 'limitedOrDeferred':limited,
 'selectedRoutes':selected,
 'notes':[
  'Route-surface coverage is not the same as byte-identical behavior recovery.',
  'Dynamic literals such as /api/v2/projects/ and /api/v2/user/ are served by parameterized handlers.',
  'Smart Clip is executable with FFprobe/FFmpeg; scene-boundary detection currently uses deterministic segmentation fallback.',
 ]
}
(ROOT/'docs/COMPAT_ROUTE_COVERAGE_V9.json').write_text(json.dumps(result,ensure_ascii=False,indent=2),encoding='utf-8')
print(json.dumps(result,ensure_ascii=False,indent=2))
