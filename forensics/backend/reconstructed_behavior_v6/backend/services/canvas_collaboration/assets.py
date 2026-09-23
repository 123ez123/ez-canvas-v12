"""Forensic V5 reconstruction of high-confidence helpers. Not original source."""
from __future__ import annotations
import hashlib, mimetypes, os
CHUNK_BYTES=262144
MAX_ASSET_BYTES=2147483648
MAX_ROOM_BYTES=5368709120
MIMES={
'image/png':'png','image/jpeg':'jpg','image/webp':'webp','image/gif':'gif','image/avif':'avif',
'video/mp4':'mp4','video/webm':'webm','video/quicktime':'mov','audio/mpeg':'mp3','audio/wav':'wav',
'audio/x-wav':'wav','audio/vnd.wave':'wav','audio/x-pn-wav':'wav','audio/ogg':'ogg','audio/mp4':'m4a',
'audio/x-m4a':'m4a','audio/webm':'webm','audio/aac':'aac','audio/vnd.dlna.adts':'aac','audio/flac':'flac',
'audio/x-flac':'flac','image/bmp':'bmp','image/x-ms-bmp':'bmp','image/svg+xml':'svg','video/x-msvideo':'avi',
'video/avi':'avi','video/x-matroska':'mkv','video/x-m4v':'m4v'}
EXTENSIONS={'.jpeg':'image/jpeg','.bmp':'image/bmp','.avi':'video/x-msvideo','.m4v':'video/mp4','.wav':'audio/wav',
'.m4a':'audio/mp4','.aac':'audio/aac','.flac':'audio/flac','.webm':'video/webm'}
LOCAL_MIMES={'.'+ext:mime for mime,ext in MIMES.items()}
LOCAL_MIMES.update(EXTENSIONS)

def source_mime(path):
    ext=os.path.splitext(path)[1].lower()
    return LOCAL_MIMES.get(ext) or mimetypes.guess_type(path)[0]

def validate_media(size, mime):
    if not isinstance(size, int) or size <= 0:
        raise ValueError(("ASSET_EMPTY","素材文件为空或大小无效，请等待文件写入完成后重试"))
    if size > MAX_ASSET_BYTES:
        raise ValueError(("ASSET_LIMIT","协作素材单文件不能超过 2 GiB"))
    if mime not in MIMES:
        raise ValueError(("ASSET_TYPE","无法识别协作素材类型，请使用支持的图片、视频或音频"))

def file_hash(path):
    hasher=hashlib.sha256()
    with open(path,'rb') as source:
        for block in iter(lambda: source.read(CHUNK_BYTES), b''):
            hasher.update(block)
    return hasher.hexdigest()

def describe_source(path):
    stat=os.stat(path)
    mime=source_mime(path)
    validate_media(stat.st_size,mime)
    return {'size':stat.st_size,'mime':mime,'hash':file_hash(path)}
