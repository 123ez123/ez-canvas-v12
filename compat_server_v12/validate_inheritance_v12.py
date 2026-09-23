from __future__ import annotations
import hashlib,json
from pathlib import Path
ROOT=Path(__file__).resolve().parents[1]
BASE=ROOT.parent/'SHUO_Canvas_Source_Recovery_V11'
DOCS=ROOT/'docs'
INTENTIONAL_SOURCE_CHANGES={
    'server.py', 'package.json',
    'src/modules/canvasProjectOperations.js',
    'src/modules/app/projectLifecycle.js',
}

def file_hash(p): return hashlib.sha256(p.read_bytes()).hexdigest()
def inventory(base,sub):
    root=base/sub
    return {p.relative_to(root).as_posix():file_hash(p) for p in root.rglob('*') if p.is_file() and '__pycache__' not in p.parts and '.pytest_cache' not in p.parts}

v11s=inventory(BASE,'source'); v12s=inventory(ROOT,'source')
common=set(v11s)&set(v12s)
unexpected_changed=sorted(x for x in common if v11s[x]!=v12s[x] and x not in INTENTIONAL_SOURCE_CHANGES)
missing=sorted(set(v11s)-set(v12s)); added=sorted(set(v12s)-set(v11s))
v11r=inventory(BASE,'runtime'); v12r=inventory(ROOT,'runtime')
out={
 'version':'V12','baseline':'V11',
 'sourceFilesV11':len(v11s),'sourceFilesV12':len(v12s),
 'intentionalSourceChanges':sorted(INTENTIONAL_SOURCE_CHANGES),
 'unexpectedChangedSourceFiles':unexpected_changed,'missingSourceFiles':missing,'addedSourceFiles':added,
 'preservedSourceExceptIntentional':not unexpected_changed and not missing and not added,
 'runtimeIdentical':v11r==v12r,'runtimeFiles':len(v12r),
}
(DOCS/'V12_INHERITANCE_VALIDATION.json').write_text(json.dumps(out,ensure_ascii=False,indent=2),encoding='utf-8')
print(json.dumps(out,ensure_ascii=False,indent=2))
raise SystemExit(0 if out['preservedSourceExceptIntentional'] and out['runtimeIdentical'] else 1)
