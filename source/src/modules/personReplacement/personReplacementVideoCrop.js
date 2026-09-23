import { localPathToUrl } from "../../utils/localMediaPath.js";
import { resolvePersonReplacementVideoSourceRef } from "./personReplacementProject.js";
function normalizeText(_0x30e754) {
  return String(_0x30e754 ?? "").trim();
}
function normalizeMediaUrl(_0x454a85) {
  const text = normalizeText(_0x454a85);
  if (text) {
    return localPathToUrl(text) || text;
  } else {
    return "";
  }
}
function findShot(_0xc48eb8 = {}, _0x4100af = "") {
  const text = normalizeText(_0x4100af);
  return (Array.isArray(_0xc48eb8?.shots) ? _0xc48eb8.shots : []).find(_0x1a2f7e => normalizeText(_0x1a2f7e?.id) === text) || null;
}
function resolveCropReverseState(_0x150bde = {}) {
  const _0x33f321 = Boolean(_0x150bde.videoIterationReferenceRef);
  return {
    isReversed: _0x33f321 ? _0x150bde.videoIterationInputIsReversed === true : _0x150bde.isReversed === true,
    materializedIsReversed: _0x33f321 ? _0x150bde.videoIterationInputIsReversed === true : _0x150bde.materializedIsReversed === true
  };
}
export function isPersonReplacementVideoCropReverseRunning(_0x4166a5 = {}) {
  return !_0x4166a5.videoIterationReferenceRef && normalizeText(_0x4166a5.materializationStatus) === "running" && Boolean(_0x4166a5.isReversed) !== Boolean(_0x4166a5.materializedIsReversed);
}
export function assertPersonReplacementVideoCropSourceCurrent({
  project = {},
  projectId = "",
  shotId = "",
  result = {}
} = {}) {
  const text = normalizeText(projectId);
  const shot = findShot(project, shotId);
  const text2 = normalizeText(result?.sourceLocalPath);
  const {
    isReversed: isReversed,
    materializedIsReversed: materializedIsReversed
  } = resolveCropReverseState(shot || {});
  const _0x25ecac = typeof result?.isReversed === "boolean" ? result.isReversed : isReversed;
  if (text && normalizeText(project?.id) !== text) {
    throw new Error("当前项目已切换，请重新打开裁剪。");
  }
  if (!shot || text2 && resolvePersonReplacementVideoSourceRef(shot) !== text2 || isReversed !== _0x25ecac || materializedIsReversed !== _0x25ecac) {
    throw new Error("当前片段的倒放状态已变化，请重新打开裁剪。");
  }
  return shot;
}
function createReverseControl({
  selectedShot: _0x19aa2c,
  getProject: _0x1e54d0,
  acceptProject: _0x25aff3,
  requestReverseChange: _0x14766d
}) {
  const text = normalizeText(_0x19aa2c.videoIterationReferenceRef);
  const _0x3c0910 = Boolean(text);
  return {
    ...resolveCropReverseState(_0x19aa2c),
    async onChange(_0x58ed00) {
      const _0x3f1222 = _0x14766d(_0x19aa2c.id, _0x58ed00, _0x3c0910 ? {
        iterationReferenceRef: text,
        sourceRef: resolvePersonReplacementVideoSourceRef(findShot(_0x1e54d0(), _0x19aa2c.id))
      } : {});
      const _0x3e53e2 = _0x3f1222?.then ? await _0x3f1222 : _0x3f1222;
      if (!_0x3e53e2) {
        throw new Error("视频倒放服务不可用");
      }
      const _0x2ad925 = _0x3e53e2.completion ? await _0x3e53e2.completion : _0x3e53e2;
      const _0x569fc1 = _0x2ad925?.stale === true;
      const project = _0x2ad925?.project || _0x3e53e2.project || _0x1e54d0();
      const _0x4e4828 = _0x569fc1 ? _0x1e54d0() : _0x25aff3(project);
      const shot = findShot(_0x4e4828, _0x19aa2c.id);
      if (!shot) {
        throw new Error("倒放完成后未找到当前片段");
      }
      return {
        ok: _0x2ad925?.ok !== false && !_0x569fc1,
        ...resolveCropReverseState(shot),
        sourceLocalPath: resolvePersonReplacementVideoSourceRef(shot),
        sourceUrl: normalizeMediaUrl(resolvePersonReplacementVideoSourceRef(shot)),
        posterUrl: normalizeMediaUrl(shot.keyframeRef),
        error: _0x2ad925?.error || shot.error || "",
        suppressToast: true
      };
    }
  };
}
export function createPersonReplacementVideoCropOptions({
  projectId = "",
  selectedShot: _0x4a4020,
  stage: _0x246954,
  videoEl: _0x461696,
  durationSec = 0,
  getProject = () => ({}),
  acceptProject = _0x56ac34 => _0x56ac34,
  requestReverseChange = () => null,
  onConfirm = () => {},
  onExit = () => {}
} = {}) {
  const personReplacementVideoSourceRef = resolvePersonReplacementVideoSourceRef(_0x4a4020);
  return {
    anchorId: "person-replacement-video:" + normalizeText(projectId) + ":" + normalizeText(_0x4a4020?.id),
    wrapperEl: _0x246954,
    videoEl: _0x461696,
    sourceUrl: normalizeMediaUrl(personReplacementVideoSourceRef),
    sourceLocalPath: personReplacementVideoSourceRef,
    sourceData: {
      videoDuration: durationSec,
      videoFps: _0x4a4020?.outputFps,
      videoWidth: Number(_0x461696?.videoWidth) || Number(_0x4a4020?.frame?.width) || 0,
      videoHeight: Number(_0x461696?.videoHeight) || Number(_0x4a4020?.frame?.height) || 0
    },
    posterUrl: normalizeMediaUrl(_0x4a4020?.keyframeRef),
    durationSec: durationSec,
    videoWidth: Number(_0x461696?.videoWidth) || Number(_0x4a4020?.frame?.width) || 0,
    videoHeight: Number(_0x461696?.videoHeight) || Number(_0x4a4020?.frame?.height) || 0,
    initialStartSec: 0,
    initialEndSec: durationSec,
    dimMode: false,
    reverseControl: createReverseControl({
      selectedShot: _0x4a4020,
      getProject: getProject,
      acceptProject: acceptProject,
      requestReverseChange: requestReverseChange
    }),
    onConfirm: _0x20df06 => {
      assertPersonReplacementVideoCropSourceCurrent({
        project: getProject(),
        projectId: projectId,
        shotId: _0x4a4020?.id,
        result: _0x20df06
      });
      return onConfirm(_0x20df06);
    },
    onExit: onExit
  };
}
