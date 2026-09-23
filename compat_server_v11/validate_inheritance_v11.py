from __future__ import annotations
import hashlib,json,zipfile
from pathlib import Path
ROOT=Path(__file__).resolve().parents[1]
V9ZIP=ROOT.parent/'SHUO_Canvas_Source_Recovery_V9.zip'

def actual_tree(sub):
 base=ROOT/sub; h=hashlib.sha256();count=0;size=0
 items=sorted((x.relative_to(base).as_posix(),x) for x in base.rglob('*') if x.is_file() and '__pycache__' not in x.parts and '.pytest_cache' not in x.parts)
 for rel,p in items:
  b=p.read_bytes();h.update(rel.encode()+b'\0'+hashlib.sha256(b).digest()+b'\n');count+=1;size+=len(b)
 return {'files':count,'bytes':size,'treeSha256':h.hexdigest()}

def zip_tree(sub):
 prefix=f'SHUO_Canvas_Source_Recovery_V9/{sub}/';h=hashlib.sha256();count=0;size=0
 with zipfile.ZipFile(V9ZIP) as z:
  names=sorted(n for n in z.namelist() if n.startswith(prefix) and not n.endswith('/') and '/__pycache__/' not in n and '/.pytest_cache/' not in n)
  for n in names:
   rel=n[len(prefix):];b=z.read(n);h.update(rel.encode()+b'\0'+hashlib.sha256(b).digest()+b'\n');count+=1;size+=len(b)
 return {'files':count,'bytes':size,'treeSha256':h.hexdigest()}
out={'version':'V11','sourceV11':actual_tree(Path('source')),'sourceV9Zip':zip_tree('source'),'runtimeV11':actual_tree(Path('runtime')),'runtimeV9Zip':zip_tree('runtime')}
out['sourceIdentical']=out['sourceV11']==out['sourceV9Zip'];out['runtimeIdentical']=out['runtimeV11']==out['runtimeV9Zip']
(ROOT/'docs'/'V11_INHERITANCE_VALIDATION.json').write_text(json.dumps(out,indent=2),encoding='utf-8');print(json.dumps(out,indent=2))
