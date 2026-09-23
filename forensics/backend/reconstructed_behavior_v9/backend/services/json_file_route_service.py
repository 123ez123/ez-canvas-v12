from __future__ import annotations

import base64
import hashlib
import json
import mimetypes
import os
import re
import shutil
import time
import uuid
from pathlib import Path
from typing import Any

PROJECT_EXTENSIONS = ('.aicanvas', '.json')
PROJECT_BACKUP_LIMIT = 5
STAGED_UPLOAD_RE = re.compile(r'^[a-f0-9]{32}$')


def _atomic_write_json(path: Path, value: Any) -> None:
    path.parent.mkdir(parents=True, exist_ok=True)
    tmp = path.with_name(path.name + '.tmp-' + uuid.uuid4().hex)
    tmp.write_text(json.dumps(value, ensure_ascii=False, indent=2), encoding='utf-8')
    os.replace(tmp, path)


def _safe_flat_filename(value: str, *, allowed_exts: tuple[str, ...] | None = None) -> str:
    name = str(value or '').strip()
    if not name or name in {'.', '..'} or '/' in name or '\\' in name or '\x00' in name:
        raise ValueError('Invalid filename')
    if Path(name).name != name:
        raise ValueError('Invalid filename')
    if allowed_exts and not name.lower().endswith(tuple(x.lower() for x in allowed_exts)):
        raise ValueError('Invalid filename')
    return name


def _project_filename(value: str) -> str:
    name = str(value or '').strip() or 'default_v2_project.aicanvas'
    if not name.lower().endswith(PROJECT_EXTENSIONS):
        name += '.aicanvas'
    return _safe_flat_filename(name, allowed_exts=PROJECT_EXTENSIONS)


def _safe_json_filename(value: str) -> str:
    name = str(value or '').strip()
    if not name.lower().endswith('.json'):
        name += '.json'
    return _safe_flat_filename(name, allowed_exts=('.json',))


def _safe_user_relpath(value: str) -> Path:
    raw = str(value or '').strip().lstrip('/')
    parts = [p for p in raw.split('/') if p and p not in {'.', '..'}]
    if not parts or any(('\\' in p or '\x00' in p) for p in parts):
        raise ValueError('Invalid filename')
    if not parts[-1].lower().endswith('.json'):
        raise ValueError('Invalid filename')
    return Path(*parts)


def _meaningful_project(data: Any) -> bool:
    if not isinstance(data, dict):
        return False
    canvases = data.get('canvases')
    if isinstance(canvases, list) and canvases:
        for canvas in canvases:
            if not isinstance(canvas, dict):
                continue
            if canvas.get('nodes') or canvas.get('edges'):
                return True
            # A named/non-default canvas is also meaningful.
            if str(canvas.get('name') or '').strip():
                return True
    for key in ('nodes', 'edges', 'assets', 'storyboard3dProjects'):
        value = data.get(key)
        if isinstance(value, (list, dict)) and len(value) > 0:
            return True
    return False


def _validate_project(data: Any) -> dict[str, Any]:
    if not isinstance(data, dict):
        raise ValueError('Project JSON must be an object')
    if 'canvases' in data and not isinstance(data.get('canvases'), list):
        raise ValueError('Project canvases must be an array')
    return data


def _data_url_to_bytes(data_url: str) -> tuple[bytes, str]:
    value = str(data_url or '')
    m = re.match(r'^data:([^;,]+)?(;base64)?,(.*)$', value, re.S)
    if not m:
        raise ValueError('Invalid data URL')
    mime = m.group(1) or 'application/octet-stream'
    payload = m.group(3)
    if m.group(2):
        return base64.b64decode(payload), mime
    from urllib.parse import unquote_to_bytes
    return unquote_to_bytes(payload), mime


class CompatPersistenceV9:
    """High-confidence reconstruction of JsonFileRouteService + selected MediaFileRouteService persistence.

    The native constants preserve the route family, validation messages, project extensions,
    backup depth and JSON/user-file behavior. Response metadata is reconstructed from the
    recovered original frontend's expectations.
    """

    def __init__(self, state_dir: Path):
        self.state_dir = Path(state_dir)
        self.projects_dir = self.state_dir / 'projects'
        self.assets_dir = self.state_dir / 'data' / 'assets'
        self.asset_meta_dir = self.state_dir / 'asset-meta'
        self.workflows_dir = self.state_dir / 'workflows'
        self.user_dir = self.state_dir / 'user'
        self.output_dir = self.state_dir / 'output'
        self.stage_dir = self.assets_dir / '_deferred'
        self.thumb_dir = self.state_dir / 'thumbs'
        for p in (self.projects_dir, self.assets_dir, self.asset_meta_dir, self.workflows_dir,
                  self.user_dir, self.output_dir, self.stage_dir, self.thumb_dir):
            p.mkdir(parents=True, exist_ok=True)

    # ---- projects ----
    def list_projects(self) -> list[dict[str, Any]]:
        out: list[dict[str, Any]] = []
        for path in list(self.projects_dir.glob('*.aicanvas')) + list(self.projects_dir.glob('*.json')):
            try:
                stat = path.stat()
                data = json.loads(path.read_text(encoding='utf-8'))
            except Exception:
                continue
            name = str(data.get('projectName') or path.stem) if isinstance(data, dict) else path.stem
            out.append({
                'id': path.stem,
                'name': name,
                'projectName': name,
                'filename': path.name,
                'lastModified': int(stat.st_mtime * 1000),
                'sizeBytes': stat.st_size,
            })
        out.sort(key=lambda x: (-int(x.get('lastModified') or 0), str(x.get('filename') or '').lower()))
        return out

    def load_project(self, filename: str) -> dict[str, Any] | None:
        path = self.projects_dir / _project_filename(filename)
        if not path.exists():
            return None
        try:
            data = json.loads(path.read_text(encoding='utf-8'))
            return _validate_project(data)
        except Exception:
            # Native evidence shows a five-deep backup chain and recovery from valid backup.
            for i in range(1, PROJECT_BACKUP_LIMIT + 1):
                backup = path.with_name(path.name + f'.bak{i}')
                try:
                    if backup.exists():
                        return _validate_project(json.loads(backup.read_text(encoding='utf-8')))
                except Exception:
                    continue
            raise ValueError('Project data file is unavailable or corrupted')

    def save_project(self, payload: dict[str, Any]) -> dict[str, Any]:
        payload = _validate_project(payload)
        project_id = str(payload.get('projectId') or payload.get('projectName') or payload.get('name') or '').strip()
        filename = _project_filename(str(payload.get('filename') or project_id or 'default_v2_project.aicanvas'))
        path = self.projects_dir / filename
        allow_empty = payload.get('allowEmptyOverwrite') is True
        data = payload.get('data') if isinstance(payload.get('data'), dict) else payload.get('project') if isinstance(payload.get('project'), dict) else payload
        data = _validate_project(data)
        if path.exists() and not allow_empty:
            try:
                old = _validate_project(json.loads(path.read_text(encoding='utf-8')))
                if _meaningful_project(old) and not _meaningful_project(data):
                    raise RuntimeError('Refusing to replace a non-empty project with an empty snapshot')
            except RuntimeError:
                raise
            except Exception:
                corrupt = path.with_name(path.name + '.corrupt-' + str(int(time.time())))
                shutil.copy2(path, corrupt)
        if path.exists():
            for i in range(PROJECT_BACKUP_LIMIT, 1, -1):
                prev = path.with_name(path.name + f'.bak{i-1}')
                cur = path.with_name(path.name + f'.bak{i}')
                if prev.exists():
                    shutil.copy2(prev, cur)
            shutil.copy2(path, path.with_name(path.name + '.bak1'))
        _atomic_write_json(path, data)
        return {'success': True, 'filename': filename, 'projectId': path.stem, 'projectName': str(data.get('projectName') or path.stem)}

    def delete_project(self, filename: str) -> bool:
        path = self.projects_dir / _project_filename(filename)
        if not path.exists():
            return False
        path.unlink()
        for i in range(1, PROJECT_BACKUP_LIMIT + 1):
            path.with_name(path.name + f'.bak{i}').unlink(missing_ok=True)
        return True

    def rename_project(self, filename: str, new_name: str) -> dict[str, Any]:
        old = self.projects_dir / _project_filename(filename)
        if not old.exists():
            raise FileNotFoundError('Project not found')
        clean = str(new_name or '').strip()
        if not clean:
            raise ValueError('Name required')
        target = self.projects_dir / _project_filename(clean)
        if target.exists() and os.path.normcase(str(target)) != os.path.normcase(str(old)):
            raise FileExistsError('Project already exists')
        os.replace(old, target)
        for i in range(1, PROJECT_BACKUP_LIMIT + 1):
            b_old = old.with_name(old.name + f'.bak{i}')
            if b_old.exists():
                os.replace(b_old, target.with_name(target.name + f'.bak{i}'))
        try:
            data = json.loads(target.read_text(encoding='utf-8'))
            if isinstance(data, dict):
                data['projectName'] = Path(clean).stem
                _atomic_write_json(target, data)
        except Exception:
            pass
        return {'success': True, 'filename': target.name, 'name': Path(clean).stem, 'projectName': Path(clean).stem}

    # ---- generic JSON / assets / workflows / user ----
    def _list_json_objects(self, directory: Path, *, id_from_filename: bool = False) -> list[dict[str, Any]]:
        out=[]
        for path in directory.glob('*.json'):
            try:
                value=json.loads(path.read_text(encoding='utf-8'))
            except Exception:
                continue
            if not isinstance(value, dict):
                continue
            if id_from_filename and not str(value.get('id') or '').strip():
                value=dict(value); value['id']=path.stem
            value.setdefault('filename', path.name)
            out.append(value)
        return out

    def list_assets(self, query: dict[str, str]) -> Any:
        items=self._list_json_objects(self.asset_meta_dir, id_from_filename=True)
        category=str(query.get('category') or '').strip()
        kind=str(query.get('kind') or query.get('type') or '').strip()
        project_id=str(query.get('projectId') or '').strip()
        q=str(query.get('q') or query.get('query') or query.get('search') or '').strip().lower()
        if category: items=[x for x in items if str(x.get('category') or '')==category]
        if kind: items=[x for x in items if str(x.get('kind') or x.get('type') or '')==kind]
        if project_id: items=[x for x in items if str(x.get('projectId') or '')==project_id]
        if q:
            items=[x for x in items if q in json.dumps(x,ensure_ascii=False).lower()]
        items.sort(key=lambda x: -float(x.get('updatedAt') or x.get('createdAt') or 0))
        paged = any(k in query for k in ('limit','offset','q','query','search','category','kind','type','projectId'))
        if not paged:
            return items
        try: offset=max(0,int(query.get('offset') or 0))
        except Exception: offset=0
        try: limit=max(1,min(500,int(query.get('limit') or 100)))
        except Exception: limit=100
        page=items[offset:offset+limit]
        nxt=offset+len(page)
        return {'items':page,'total':len(items),'nextOffset':nxt if nxt<len(items) else None,'hasMore':nxt<len(items)}

    def save_asset(self, payload: dict[str, Any]) -> dict[str, Any]:
        asset_id=str(payload.get('id') or payload.get('assetId') or '').strip()
        if not asset_id:
            raise ValueError('Asset ID required')
        filename=_safe_json_filename(asset_id)
        data=dict(payload); data['id']=asset_id
        data.setdefault('updatedAt', int(time.time()*1000))
        _atomic_write_json(self.asset_meta_dir/filename,data)
        return {'success':True,'id':asset_id,'filename':filename}

    def delete_asset(self, filename: str) -> bool:
        name=_safe_json_filename(filename)
        path=self.asset_meta_dir/name
        if not path.exists(): return False
        path.unlink(); return True

    def list_workflows(self) -> list[dict[str, Any]]:
        return self._list_json_objects(self.workflows_dir, id_from_filename=True)

    def save_workflow(self,payload:dict[str,Any])->dict[str,Any]:
        wid=str(payload.get('id') or payload.get('workflowId') or '').strip()
        if not wid: raise ValueError('Workflow ID required')
        _atomic_write_json(self.workflows_dir/_safe_json_filename(wid),payload)
        return {'success':True,'id':wid}

    def delete_workflow(self,filename:str)->bool:
        path=self.workflows_dir/_safe_json_filename(filename)
        if not path.exists(): return False
        path.unlink();return True

    def load_user_json(self, rel: str) -> Any:
        path=self.user_dir/_safe_user_relpath(rel)
        if not path.exists(): return None
        try:return json.loads(path.read_text(encoding='utf-8'))
        except Exception: raise ValueError('User data file is unavailable or corrupted')

    def save_user_json(self, rel: str, value: Any) -> dict[str, Any]:
        path=self.user_dir/_safe_user_relpath(rel)
        _atomic_write_json(path,value)
        return {'success':True}

    # ---- staged uploads / thumbs ----
    def stage_asset(self, body: bytes, filename: str) -> dict[str, Any]:
        stage_id=uuid.uuid4().hex
        safe=_safe_flat_filename(filename or 'file')
        stored=f'{stage_id}-{safe}'
        path=self.stage_dir/stored
        path.write_bytes(body)
        mime=mimetypes.guess_type(safe)[0] or 'application/octet-stream'
        return {'success':True,'stageId':stage_id,'filename':safe,'storedFilename':stored,'sizeBytes':len(body),'contentType':mime,'localPath':f'data/assets/_deferred/{stored}'}

    def discard_stage(self, stage_id: str) -> dict[str, Any]:
        sid=str(stage_id or '').strip().lower()
        if not STAGED_UPLOAD_RE.fullmatch(sid): return {'success':False,'removed':False}
        removed=False
        for path in self.stage_dir.glob(sid+'-*'):
            path.unlink(missing_ok=True);removed=True
        return {'success':True,'removed':removed}

    def save_thumb(self, kind: str, object_id: str, data_url: str) -> dict[str, Any]:
        blob,mime=_data_url_to_bytes(data_url)
        ext=mimetypes.guess_extension(mime) or '.png'
        sub=self.thumb_dir/kind;sub.mkdir(parents=True,exist_ok=True)
        filename=_safe_flat_filename(str(object_id or '').strip())+ext
        path=sub/filename;path.write_bytes(blob)
        return {'success':True,'url':f'/thumbs/{kind}/{filename}','localPath':str(path),'filename':filename}

    # ---- output files ----
    def list_output_files(self, query: dict[str,str]) -> dict[str,Any]:
        subdir=str(query.get('subDir') or query.get('dir') or '').strip().strip('/\\')
        root=(self.output_dir/subdir).resolve()
        if self.output_dir.resolve() not in (root,*root.parents):
            raise ValueError('Invalid output directory')
        if not root.exists(): return {'items':[],'total':0,'nextOffset':None,'hasMore':False}
        files=[]
        for p in root.iterdir():
            if not p.is_file() or p.name.startswith('.') or p.name.endswith('.json'): continue
            st=p.stat();mime=mimetypes.guess_type(p.name)[0] or 'application/octet-stream'
            rel=p.relative_to(self.state_dir).as_posix()
            files.append({'fileName':p.name,'filename':p.name,'localPath':rel,'url':'/'+rel,'sizeBytes':st.st_size,'updatedAt':int(st.st_mtime*1000),'contentType':mime,'kind':mime.split('/',1)[0] if '/' in mime else 'file'})
        files.sort(key=lambda x:-x['updatedAt'])
        try:offset=max(0,int(query.get('offset') or 0))
        except:offset=0
        try:limit=max(1,min(500,int(query.get('limit') or 100)))
        except:limit=100
        page=files[offset:offset+limit];nxt=offset+len(page)
        return {'items':page,'total':len(files),'nextOffset':nxt if nxt<len(files) else None,'hasMore':nxt<len(files)}

    def delete_output_files(self, payload: dict[str,Any]) -> dict[str,Any]:
        raw=[]
        for key in ('localPaths','paths','files'):
            value=payload.get(key)
            if isinstance(value,list): raw.extend(value)
        if payload.get('localPath'): raw.append(payload.get('localPath'))
        deleted=[];missing=[]
        root=self.output_dir.resolve()
        for value in raw:
            s=str(value or '').strip().lstrip('/')
            if s.startswith('output/'): s=s[len('output/'):]
            target=(self.output_dir/s).resolve()
            if root not in (target,*target.parents):
                continue
            if target.exists() and target.is_file(): target.unlink();deleted.append('output/'+s.replace('\\','/'))
            else: missing.append('output/'+s.replace('\\','/'))
        return {'success':True,'deleted':deleted,'deletedDerivatives':[],'missing':missing}

    def save_video_thumbnail(self,payload:dict[str,Any])->dict[str,Any]:
        local=str(payload.get('localPath') or payload.get('path') or '').strip()
        data_url=str(payload.get('dataUrl') or '').strip()
        if not local: raise ValueError('Invalid output thumbnail path')
        if not data_url: raise ValueError('Output thumbnail not found')
        blob,mime=_data_url_to_bytes(data_url); ext=mimetypes.guess_extension(mime) or '.jpg'
        key=hashlib.sha256(local.encode()).hexdigest()[:24]
        path=self.thumb_dir/'output';path.mkdir(parents=True,exist_ok=True);file=path/(key+ext);file.write_bytes(blob)
        return {'success':True,'localPath':str(file),'url':'/thumbs/output/'+file.name,'filename':file.name}

    def resolve_files(self,payload:dict[str,Any])->dict[str,Any]:
        refs=payload.get('paths') or payload.get('localPaths') or payload.get('items') or []
        if not isinstance(refs,list):refs=[]
        items=[]
        for ref in refs:
            raw=str(ref.get('localPath') if isinstance(ref,dict) else ref or '').strip().lstrip('/')
            candidates=[self.state_dir/raw]
            if raw.startswith('data/assets/'): candidates.append(self.assets_dir/raw[len('data/assets/'):])
            found=next((p for p in candidates if p.exists() and p.is_file()),None)
            items.append({'localPath':raw,'exists':bool(found),'sizeBytes':found.stat().st_size if found else 0,'contentType':mimetypes.guess_type(found.name)[0] if found else ''})
        return {'items':items}

# Source-like alias used by the V9 forensic reconstruction. The original native class name is
# preserved in Nuitka symbols as backend.services.json_file_route_service.JsonFileRouteService.
JsonFileRouteService = CompatPersistenceV9
