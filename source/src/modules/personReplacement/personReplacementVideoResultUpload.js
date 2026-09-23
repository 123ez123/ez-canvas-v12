import { pickResultLocalPath } from "../../utils/localMediaPath.js";
import { createPersonReplacementVideoGenerationRevision } from "./personReplacementVideoTaskRuntime.js";
import { isPersonReplacementVideoFile } from "./personReplacementWorkspaceInput.js";
function normalizeText(_0x1aee83) {
  return String(_0x1aee83 ?? "").trim();
}
function resolveOriginalRef(_0x3cb44c = {}) {
  return normalizeText(_0x3cb44c.originalLocalPath || _0x3cb44c.localPath || _0x3cb44c.originalUrl || _0x3cb44c.url);
}
function resolvePlaybackRef(_0x1af66f = {}) {
  return normalizeText(_0x1af66f.displayLocalPath || _0x1af66f.displayUrl || pickResultLocalPath(_0x1af66f) || _0x1af66f.videoUrl || _0x1af66f.url);
}
function resolvePosterRef(_0x43c278 = {}) {
  return normalizeText(_0x43c278.posterLocalPath || _0x43c278.thumbLocalPath || _0x43c278.posterUrl || _0x43c278.thumbUrl);
}
export async function uploadPersonReplacementVideoResult({
  file: _0x5808db,
  context = {},
  project: _0x4f781e,
  uploadFile: _0x24c411,
  prepareUploadedVideoAsset: _0xb44762,
  videoTaskRuntime: _0x527368,
  now = () => new Date().toISOString(),
  showToast = () => {}
} = {}) {
  if (!_0x5808db || typeof _0x24c411 !== "function") {
    return null;
  }
  if (!isPersonReplacementVideoFile(_0x5808db)) {
    throw new Error("请选择视频文件");
  }
  const text = normalizeText(context.shotId);
  const _0x49836a = _0x4f781e?.shots?.find(_0x7666a7 => _0x7666a7.id === text);
  if (!_0x49836a) {
    throw new Error("当前片段不可用");
  }
  const id = _0x4f781e.id;
  const personReplacementVideoGenerationRevision = createPersonReplacementVideoGenerationRevision({
    project: _0x4f781e,
    shot: _0x49836a
  });
  const response_537a1d = await _0xb44762(await _0x24c411(_0x5808db, id));
  const originalRef = resolveOriginalRef(response_537a1d);
  const playbackRef = resolvePlaybackRef(response_537a1d);
  if (!originalRef || !playbackRef) {
    throw new Error("替换视频保存结果缺少可播放地址");
  }
  const _0x39af81 = _0x527368.acceptUploadedResult({
    shotId: text,
    videoRef: originalRef,
    playbackVideoRef: playbackRef,
    posterRef: resolvePosterRef(response_537a1d),
    assetId: normalizeText(response_537a1d.assetId),
    derivativeStatus: normalizeText(response_537a1d.derivativeStatus || response_537a1d.status),
    videoProxyStatus: normalizeText(response_537a1d.videoProxyStatus),
    fileName: normalizeText(_0x5808db.name),
    createdAt: now(),
    expectedProjectId: id,
    expectedShotRevision: personReplacementVideoGenerationRevision
  });
  if (!_0x39af81) {
    return null;
  }
  showToast("替换视频已加入当前片段。", "success");
  return {
    project: _0x39af81
  };
}
