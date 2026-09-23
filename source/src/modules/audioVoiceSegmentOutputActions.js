import { resolveAudioDownloadTarget } from "../components/nodeToolbar/audioActions/downloadAction.js";
import { showMediaSaveSuccessToast } from "../components/nodeToolbar/mediaDownloadFeedback.js";
import { generateId } from "../core/math.js";
import { pickAudioDurationSec } from "../services/audioMetadataService.js";
import { saveMediaDownload } from "../services/downloadSaveService.js";
import { buildSourceAudioNodePayload, getNodeDefaultSize } from "../services/fileService.js";
import { localPathToUrl, normalizeLocalPath } from "../utils/localMediaPath.js";
import { commit } from "./history.js";
import { calcSafeSpawnPosNearNode } from "./nodeSpawn.js";
import { resolveSegmentLocalAudioUrl } from "./audioVoicePanelSegmentState.js";
function isConvertedAudioKind(_0xd756d9) {
  return String(_0xd756d9 || "").trim() === "converted";
}
function getText(_0x35df15, _0x3641b9, _0x1db623, _0x441098) {
  if (typeof _0x35df15 !== "function") {
    return _0x441098;
  }
  const _0x5a1511 = String(_0x35df15(_0x3641b9, _0x1db623) || "").trim();
  return _0x5a1511 || _0x441098;
}
function buildSegmentOutputName({
  segment: _0x2c06f5,
  kind: _0x13da4c,
  sourceName: _0x1f554f,
  text: _0x4151d3
}) {
  const isConvertedAudioKind2 = isConvertedAudioKind(_0x13da4c);
  const text = getText(_0x4151d3, isConvertedAudioKind2 ? "menu.convertedAudio" : "menu.sourceAudio", {}, isConvertedAudioKind2 ? "converted" : "source");
  return [String(_0x1f554f || "audio").trim() || "audio", String(_0x2c06f5?.id || "segment").trim() || "segment", text].join("-");
}
export function resolveAudioVoiceSegmentOutput(_0x310f0b = {}, _0x5eb998 = "source") {
  const isConvertedAudioKind2 = isConvertedAudioKind(_0x5eb998);
  const localPath = normalizeLocalPath(isConvertedAudioKind2 ? _0x310f0b.convertedAudioLocalPath : _0x310f0b.sourceAudioLocalPath);
  const segmentLocalAudioUrl = resolveSegmentLocalAudioUrl(isConvertedAudioKind2 ? _0x310f0b.convertedAudioUrl : _0x310f0b.sourceAudioUrl, localPath);
  const _0x2c9a79 = Math.max(0, (Number(_0x310f0b.endMs || 0) - Number(_0x310f0b.startMs || 0)) / 1000);
  const audioDurationSec = isConvertedAudioKind2 ? pickAudioDurationSec(_0x310f0b.convertedAudioDuration, _0x310f0b.audioDuration, _0x2c9a79) : pickAudioDurationSec(_0x2c9a79, _0x310f0b.sourceAudioDuration, _0x310f0b.audioDuration);
  return {
    kind: isConvertedAudioKind2 ? "converted" : "source",
    localPath: localPath,
    url: segmentLocalAudioUrl,
    audioDuration: audioDurationSec
  };
}
export async function saveAudioVoiceSegmentDownload({
  segment = {},
  kind = "source",
  sourceName = "",
  text: _0x4e4f0b,
  showToast = globalThis.window?.showToast,
  saveMediaFile = saveMediaDownload
} = {}) {
  const audioVoiceSegmentOutput = resolveAudioVoiceSegmentOutput(segment, kind);
  const segmentOutputName = buildSegmentOutputName({
    segment: segment,
    kind: kind,
    sourceName: sourceName,
    text: _0x4e4f0b
  });
  const audioDownloadTarget = resolveAudioDownloadTarget({
    nodeData: {
      name: segmentOutputName,
      localPath: audioVoiceSegmentOutput.localPath,
      audioUrl: audioVoiceSegmentOutput.url
    }
  });
  if (!audioDownloadTarget) {
    showToast?.(getText(_0x4e4f0b, "toasts.audioMissing", {}, "Audio is unavailable"), "warn");
    return {
      success: false,
      canceled: false,
      reason: "missing-audio"
    };
  }
  try {
    const _0x2fabc7 = await saveMediaFile({
      kind: "audio",
      localPath: audioVoiceSegmentOutput.localPath,
      url: audioDownloadTarget.url,
      filename: audioDownloadTarget.filename,
      title: getText(_0x4e4f0b, "menu.download", {}, "Download")
    });
    if (_0x2fabc7?.canceled) {
      return _0x2fabc7;
    }
    if (_0x2fabc7?.success === false) {
      throw new Error(_0x2fabc7.error || "Audio save failed");
    }
    showMediaSaveSuccessToast({
      result: _0x2fabc7,
      kind: "audio",
      showToast: showToast
    });
    return _0x2fabc7 || {
      success: true,
      canceled: false
    };
  } catch (error_5207d1) {
    const _0x4e595b = String(error_5207d1?.message || error_5207d1 || "Audio save failed");
    showToast?.(getText(_0x4e4f0b, "toasts.downloadFailed", {
      message: _0x4e595b
    }, "Audio save failed: " + _0x4e595b), "error");
    return {
      success: false,
      canceled: false,
      error: _0x4e595b
    };
  }
}
export function addAudioVoiceSegmentAudioToCanvas({
  store: _0x495f3d,
  segment = {},
  kind = "source",
  anchorNode = null,
  sourceName = "",
  text: _0x2f4093,
  showToast = globalThis.window?.showToast,
  commitHistory = commit,
  windowObject = globalThis.window
} = {}) {
  const audioVoiceSegmentOutput = resolveAudioVoiceSegmentOutput(segment, kind);
  if (!audioVoiceSegmentOutput.localPath) {
    showToast?.(getText(_0x2f4093, "toasts.audioMissing", {}, "Audio is unavailable"), "warn");
    return {
      success: false,
      reason: "missing-local-audio"
    };
  }
  try {
    if (typeof _0x495f3d?.addNode !== "function") {
      throw new Error("Canvas store is unavailable");
    }
    const _0x276987 = _0x495f3d.getState?.() || {};
    const nodes = _0x276987.nodes || {};
    const _0x47d182 = nodes[anchorNode?.id] || anchorNode || {};
    const {
      width: width,
      height: height
    } = getNodeDefaultSize("source-audio");
    const _0x1a2905 = calcSafeSpawnPosNearNode(nodes, _0x47d182, width, height);
    const id = generateId("source-audio-voice-segment");
    const segmentOutputName = buildSegmentOutputName({
      segment: segment,
      kind: kind,
      sourceName: sourceName,
      text: _0x2f4093
    });
    const _0x58d8b7 = localPathToUrl(audioVoiceSegmentOutput.localPath);
    const sourceAudioNodePayload = buildSourceAudioNodePayload({
      id: id,
      x: _0x1a2905.x,
      y: _0x1a2905.y,
      width: width,
      height: height,
      name: segmentOutputName,
      src: _0x58d8b7,
      audioUrl: _0x58d8b7,
      localPath: audioVoiceSegmentOutput.localPath,
      audioDuration: audioVoiceSegmentOutput.audioDuration
    });
    _0x495f3d.addNode(sourceAudioNodePayload);
    _0x495f3d.setSelectedNodes?.([id]);
    commitHistory?.();
    windowObject?._triggerLocalCacheSave?.();
    const text = getText(_0x2f4093, audioVoiceSegmentOutput.kind === "converted" ? "menu.convertedAudio" : "menu.sourceAudio", {}, audioVoiceSegmentOutput.kind === "converted" ? "Converted audio" : "Original audio");
    showToast?.(getText(_0x2f4093, "toasts.addedToCanvas", {
      label: text
    }, text + " added to canvas"), "success");
    return {
      success: true,
      nodeId: id,
      node: sourceAudioNodePayload
    };
  } catch (error_328111) {
    const _0xfbfd03 = String(error_328111?.message || error_328111 || "Add to canvas failed");
    showToast?.(getText(_0x2f4093, "toasts.addToCanvasFailed", {
      message: _0xfbfd03
    }, "Add to canvas failed: " + _0xfbfd03), "error");
    return {
      success: false,
      error: _0xfbfd03
    };
  }
}
