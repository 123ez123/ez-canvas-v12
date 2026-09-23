import { stopLoading } from "../../modules/loadingOverlay.js";
import { resetVideoFramePresentation } from "../../services/videoFramePresentation.js";
const pendingCommits = new Map();
let reportedFrames = new WeakMap();
let frameScheduled = false;
function isCurrentCommit({
  node: _0x401cbf,
  sourceKey: _0x5db0e8,
  mediaSlotToken: _0xd62bad
}) {
  return !!_0x401cbf && _0x401cbf._currentSrc === _0x5db0e8 && !!_0x401cbf._isCurrentRendererMediaSlotToken(_0x5db0e8, _0xd62bad);
}
function prepareCommit(_0xd09f7f) {
  if (!isCurrentCommit(_0xd09f7f)) {
    return false;
  }
  const {
    node: node,
    sourceKey: sourceKey,
    mediaSlotToken: mediaSlotToken
  } = _0xd09f7f;
  if (node._restorePausedFirstFrameNudge(sourceKey)) {
    resetVideoFramePresentation(node._video);
    node._syncPosterFrameVisibility({
      force: true
    });
    node._armFirstVideoFramePresentation(sourceKey, mediaSlotToken);
    return false;
  }
  node._syncPosterFrameVisibility();
  stopLoading(node._card);
  return true;
}
function flushPendingCommits() {
  frameScheduled = false;
  const _0x1bc286 = Array.from(pendingCommits.values());
  pendingCommits.clear();
  const _0x28417d = _0x1bc286.filter(prepareCommit);
  for (const _0x545b99 of _0x28417d) {
    if (isCurrentCommit(_0x545b99)) {
      _0x545b99.facts = _0x545b99.node._getRendererVideoPresentationFacts();
    }
  }
  for (const _0x25b675 of _0x28417d) {
    if (!_0x25b675.facts || !isCurrentCommit(_0x25b675)) {
      continue;
    }
    const {
      node: node,
      sourceKey: sourceKey,
      mediaSlotToken: mediaSlotToken,
      facts: facts
    } = _0x25b675;
    node._removeNativePosterForPresentedSource(sourceKey, mediaSlotToken, facts);
    node._releaseFastPreviewForPlaybackIfReady(mediaSlotToken, facts);
    node._syncRendererPlaybackPin();
  }
}
export function scheduleSourceVideoFramePresentationCommit(_0x41d87f, _0x26eb93, _0x40d74b) {
  if (!_0x41d87f || !_0x26eb93) {
    return false;
  }
  pendingCommits.set(_0x41d87f, {
    node: _0x41d87f,
    sourceKey: _0x26eb93,
    mediaSlotToken: _0x40d74b,
    facts: null
  });
  if (frameScheduled) {
    return true;
  }
  const requestAnimationFrame = globalThis.requestAnimationFrame;
  if (typeof requestAnimationFrame !== "function") {
    flushPendingCommits();
    return true;
  }
  frameScheduled = true;
  requestAnimationFrame(flushPendingCommits);
  return true;
}
export function reportSourceVideoMediaSlotFrameOnce(_0x56bc93, {
  sourceKey: _0x21dfbb,
  mediaSlotToken: _0x3d183a,
  presentationFacts = null
} = {}) {
  const _video = _0x56bc93?._video;
  const _0xe3491c = String(_0x21dfbb || "").trim();
  const sourceEpoch = _0x3d183a?.sourceEpoch;
  if (!_video || !_0xe3491c || !Number.isInteger(sourceEpoch)) {
    return false;
  }
  if (hasReportedSourceVideoMediaSlotFrame(_0x56bc93, {
    sourceKey: _0xe3491c,
    mediaSlotToken: _0x3d183a
  })) {
    return true;
  }
  const _0x3b77ca = globalThis.window?.v2Renderer?.reportMediaSlotFrame?.(_0x56bc93.id, {
    slotIndex: 0,
    sourceKey: _0xe3491c,
    sourceEpoch: sourceEpoch,
    facts: presentationFacts || _0x56bc93._getRendererVideoPresentationFacts()
  }) === true;
  if (_0x3b77ca) {
    reportedFrames.set(_0x56bc93, {
      videoEl: _video,
      sourceKey: _0xe3491c,
      sourceEpoch: sourceEpoch
    });
  }
  return _0x3b77ca;
}
export function hasReportedSourceVideoMediaSlotFrame(_0x37cd2f, {
  sourceKey: _0x3c6d09,
  mediaSlotToken: _0x56dcba
} = {}) {
  const _video = _0x37cd2f?._video;
  const _0x3c764d = String(_0x3c6d09 || "").trim();
  const sourceEpoch = _0x56dcba?.sourceEpoch;
  if (!_video || !_0x3c764d || !Number.isInteger(sourceEpoch)) {
    return false;
  }
  const _0x4278ed = reportedFrames.get(_0x37cd2f);
  return _0x4278ed?.videoEl === _video && _0x4278ed.sourceKey === _0x3c764d && _0x4278ed.sourceEpoch === sourceEpoch;
}
export const __sourceVideoFramePresentationBatchForTest = {
  reset() {
    pendingCommits.clear();
    reportedFrames = new WeakMap();
    frameScheduled = false;
  }
};
