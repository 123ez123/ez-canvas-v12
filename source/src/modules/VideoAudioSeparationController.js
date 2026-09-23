import { separateVideoAudio } from "../../api/videoAudioSeparationApi.js";
import { findAvailablePosition, generateId } from "../core/math.js";
import { t } from "../i18n/index.js";
import AppStoreDefault from "../core/stores/appStore.js";
import { resolveCanvasVideoLocalPath, resolveCanvasVideoPosterUrl } from "../services/canvasMediaLocalService.js";
import { buildSourceAudioNodePayload, buildSourceMediaNodePayload, getAutoMediaSizeByShortSide, getNodeDefaultSize } from "../services/fileService.js";
import { localPathToUrl, normalizeLocalPath, pickResultLocalPath } from "../utils/localMediaPath.js";
import { buildGenerationStartPatch } from "../core/generationTaskLifecycle.js";
import { buildLocalAudioGenerationResultPatch } from "../components/audio-node/audioGenerationResultRenderer.js";
import { buildVideoGenerationFailurePatch, buildVideoGenerationResultPatch } from "../components/video-node/videoGenerationResultRenderer.js";
import { commit } from "./history.js";
import { getNodeSpawnPrefs } from "./nodeSpawn.js";
import { addToolbarPendingResultNodes, persistToolbarResultNodes, updateToolbarResultNodes } from "./toolbarPendingResultNodes.js";
let _separateVideoAudioImpl = separateVideoAudio;
function videoAudioSeparationText(_0x37b766, _0x167333 = {}) {
  return t("mediaProcessing.videoAudioSeparation." + _0x37b766, _0x167333);
}
function _getState() {
  if (typeof AppStoreDefault.getStateRaw === "function") {
    return AppStoreDefault.getStateRaw();
  } else {
    return AppStoreDefault.getState();
  }
}
function _getNode(_0x43ddea) {
  return _getState().nodes?.[_0x43ddea] || null;
}
function _isVideoNodeType(_0x2cdd5f) {
  const _0x1c0e3f = String(_0x2cdd5f || "").trim().toLowerCase();
  return _0x1c0e3f === "source-video" || _0x1c0e3f === "ai-video" || _0x1c0e3f === "video";
}
function _cleanLocalPath(_0x3e21ad) {
  return normalizeLocalPath(_0x3e21ad);
}
function _resolveSourcePath(_0x4d8843) {
  return _cleanLocalPath(resolveCanvasVideoLocalPath(_0x4d8843));
}
function _getResultLocalPath(_0x4b227b) {
  return pickResultLocalPath(_0x4b227b);
}
function _fileNameFromPath(_0x10e96e) {
  const _0xce1038 = _cleanLocalPath(_0x10e96e);
  if (!_0xce1038) {
    return "";
  }
  const _0x1186b8 = _0xce1038.split("/");
  return String(_0x1186b8[_0x1186b8.length - 1] || "").trim();
}
function _getSpawnLayout(node) {
  const {
    spacing: spacing,
    direction: direction,
    avoidOverlap: avoidOverlap
  } = getNodeSpawnPrefs();
  const _0x545313 = direction === "down" ? "down" : "right";
  const _0x571218 = Math.max(24, Math.min(80, Math.round(Number(spacing || 0) / 2)));
  const autoMediaSizeByShortSide = getAutoMediaSizeByShortSide(Number(node?.width) || 512, Number(node?.height) || 288);
  const nodeDefaultSize = getNodeDefaultSize("source-audio");
  const _0x393dc5 = Number(node?.x) || 0;
  const _0x1f8ce5 = Number(node?.y) || 0;
  const _0x16fec1 = Number(node?.width) || 512;
  const _0x2e8d5c = Number(node?.height) || 288;
  let _0x3e7432 = _0x545313 === "right" ? _0x393dc5 + _0x16fec1 + spacing : _0x393dc5 + Math.round((_0x16fec1 - Math.max(autoMediaSizeByShortSide.width, nodeDefaultSize.width)) / 2);
  let _0x44318e = _0x545313 === "down" ? _0x1f8ce5 + _0x2e8d5c + spacing : _0x1f8ce5 + Math.round((_0x2e8d5c - Math.max(autoMediaSizeByShortSide.height, nodeDefaultSize.height)) / 2);
  const _0x583764 = _0x545313 === "right" ? autoMediaSizeByShortSide.width + nodeDefaultSize.width + _0x571218 : Math.max(autoMediaSizeByShortSide.width, nodeDefaultSize.width);
  const _0x4f787d = _0x545313 === "down" ? autoMediaSizeByShortSide.height + nodeDefaultSize.height + _0x571218 : Math.max(autoMediaSizeByShortSide.height, nodeDefaultSize.height);
  if (avoidOverlap) {
    const availablePosition = findAvailablePosition(_getState().nodes || {}, _0x3e7432, _0x44318e, _0x583764, _0x4f787d, spacing, _0x545313);
    _0x3e7432 = availablePosition.x;
    _0x44318e = availablePosition.y;
  }
  return {
    video: {
      x: _0x3e7432,
      y: _0x44318e,
      width: autoMediaSizeByShortSide.width,
      height: autoMediaSizeByShortSide.height
    },
    audio: _0x545313 === "right" ? {
      x: _0x3e7432 + autoMediaSizeByShortSide.width + _0x571218,
      y: _0x44318e + Math.round((autoMediaSizeByShortSide.height - nodeDefaultSize.height) / 2),
      width: nodeDefaultSize.width,
      height: nodeDefaultSize.height
    } : {
      x: _0x3e7432 + Math.round((autoMediaSizeByShortSide.width - nodeDefaultSize.width) / 2),
      y: _0x44318e + autoMediaSizeByShortSide.height + _0x571218,
      width: nodeDefaultSize.width,
      height: nodeDefaultSize.height
    }
  };
}
function _createPendingResultNodes(_0x359455, {
  startedAt = Date.now()
} = {}) {
  const _0x1bab13 = _getSpawnLayout(_0x359455);
  const _0x2be548 = String(_0x359455?.name || "").trim() || videoAudioSeparationText("videoFallback");
  const id = generateId("source-video-separate-av");
  const id2 = generateId("source-audio-separate-av");
  const sourceMediaNodePayload = buildSourceMediaNodePayload({
    id: id,
    type: "source-video",
    x: _0x1bab13.video.x,
    y: _0x1bab13.video.y,
    width: _0x1bab13.video.width,
    height: _0x1bab13.video.height,
    name: videoAudioSeparationText("videoNodeName", {
      name: _0x2be548
    }),
    src: "",
    posterUrl: resolveCanvasVideoPosterUrl(_0x359455),
    outputText: videoAudioSeparationText("progress"),
    ...buildGenerationStartPatch({
      startedAt: startedAt
    }),
    needsAutoResize: false,
    fixedSize: true
  });
  const sourceAudioNodePayload = buildSourceAudioNodePayload({
    id: id2,
    x: _0x1bab13.audio.x,
    y: _0x1bab13.audio.y,
    width: _0x1bab13.audio.width,
    height: _0x1bab13.audio.height,
    name: videoAudioSeparationText("audioNodeName", {
      name: _0x2be548
    }),
    src: "",
    outputText: videoAudioSeparationText("progress"),
    ...buildGenerationStartPatch({
      startedAt: startedAt
    }),
    needsAutoResize: false,
    fixedSize: true
  });
  addToolbarPendingResultNodes({
    nodes: [sourceMediaNodePayload, sourceAudioNodePayload]
  });
  return {
    videoId: id,
    audioId: id2
  };
}
function _buildSuccessPatches(_0x4f26a0, _0x3e38e2, {
  startedAt = 0
} = {}) {
  const _0x5f2052 = _getResultLocalPath(_0x3e38e2?.video);
  const _0x568c20 = _getResultLocalPath(_0x3e38e2?.audio);
  if (!_0x5f2052 || !_0x568c20) {
    throw new Error(videoAudioSeparationText("incompleteResult"));
  }
  const _0x513a3f = String(_0x4f26a0?.name || "").trim() || videoAudioSeparationText("videoFallback");
  const filename = _0x3e38e2?.video?.filename || _fileNameFromPath(_0x5f2052);
  const filename2 = _0x3e38e2?.audio?.filename || _fileNameFromPath(_0x568c20);
  const videoGenerationResultPatch = buildVideoGenerationResultPatch({
    localPath: _0x5f2052,
    videoUrl: _0x3e38e2?.video?.url,
    fileName: filename
  }, {
    startedAt: startedAt
  }) || {};
  const localAudioGenerationResultPatch = buildLocalAudioGenerationResultPatch({
    localPath: _0x568c20,
    audioUrl: _0x3e38e2?.audio?.url,
    fileName: filename2
  }, {
    startedAt: startedAt
  }) || {};
  return {
    videoPatch: {
      name: videoAudioSeparationText("videoNodeName", {
        name: _0x513a3f
      }),
      ...videoGenerationResultPatch,
      src: localPathToUrl(videoGenerationResultPatch.localPath) || videoGenerationResultPatch.videoUrl || "",
      fileName: filename,
      needsAutoResize: false,
      fixedSize: true
    },
    audioPatch: {
      name: videoAudioSeparationText("audioNodeName", {
        name: _0x513a3f
      }),
      ...localAudioGenerationResultPatch,
      fileName: filename2
    }
  };
}
function _applyFailureResult({
  videoId: _0x33eb73,
  audioId: _0x3b6530,
  startedAt = 0,
  message = ""
} = {}) {
  const _0xeef69a = String(message || videoAudioSeparationText("fallback")).trim() || videoAudioSeparationText("fallback");
  updateToolbarResultNodes([{
    nodeId: _0x33eb73,
    patch: buildVideoGenerationFailurePatch({
      error: _0xeef69a,
      startedAt: startedAt
    }) || {}
  }, {
    nodeId: _0x3b6530,
    patch: buildLocalAudioGenerationResultPatch({
      error: _0xeef69a
    }, {
      startedAt: startedAt
    }) || {}
  }]);
  persistToolbarResultNodes();
}
export async function runVideoAudioSeparationFromNode(_0x137815) {
  const _0x5b805a = _getNode(_0x137815);
  if (!_0x5b805a || !_isVideoNodeType(_0x5b805a.type)) {
    window.showToast?.(videoAudioSeparationText("unsupportedNode"), "warn");
    return null;
  }
  if (_0x5b805a.isGenerating) {
    window.showToast?.(videoAudioSeparationText("busy"), "info");
    return null;
  }
  const _0xcfc308 = _resolveSourcePath(_0x5b805a);
  if (!_0xcfc308) {
    window.showToast?.(videoAudioSeparationText("notLocalFile"), "warn");
    return null;
  }
  window.showToast?.(videoAudioSeparationText("progress"), "info");
  const _0x14bcc6 = Date.now();
  const {
    videoId: videoId,
    audioId: audioId
  } = _createPendingResultNodes(_0x5b805a, {
    startedAt: _0x14bcc6
  });
  try {
    const _0x59598b = await _separateVideoAudioImpl({
      src: _0xcfc308
    });
    const {
      videoPatch: videoPatch,
      audioPatch: audioPatch
    } = _buildSuccessPatches(_0x5b805a, _0x59598b, {
      startedAt: _0x14bcc6
    });
    updateToolbarResultNodes([{
      nodeId: videoId,
      patch: videoPatch
    }, {
      nodeId: audioId,
      patch: audioPatch
    }]);
    commit();
    persistToolbarResultNodes();
    window.showToast?.(videoAudioSeparationText("success"), "success");
    return {
      videoId: videoId,
      audioId: audioId
    };
  } catch (error_a02aa9) {
    const _0x107d82 = error_a02aa9 instanceof Error ? error_a02aa9.message : String(error_a02aa9 || videoAudioSeparationText("fallback"));
    _applyFailureResult({
      videoId: videoId,
      audioId: audioId,
      startedAt: _0x14bcc6,
      message: _0x107d82
    });
    commit();
    window.showToast?.(videoAudioSeparationText("failedWithMessage", {
      message: _0x107d82
    }), "error");
    return null;
  }
}
export function __setVideoAudioSeparationDepsForTest({
  separateVideoAudioImpl: _0x34ec6e
} = {}) {
  _separateVideoAudioImpl = typeof _0x34ec6e === "function" ? _0x34ec6e : separateVideoAudio;
}
export function __resetVideoAudioSeparationDepsForTest() {
  _separateVideoAudioImpl = separateVideoAudio;
}
