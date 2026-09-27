import { logDiagnosticEvent } from "../src/services/diagnosticsService.js";
import { desktopBridge } from "../src/services/desktopBridge.js";
import { normalizeLocalPath } from "../src/utils/localMediaPath.js";
import { requester } from "./requester.js";
const TERMINAL_STATUSES = new Set(["complete", "failed", "cancelled"]);
// The desktop bridge is absent when EZ Canvas is opened in a normal browser.
// Voice Studio edits and replacement shot exports have V12 HTTP handlers.
const WEB_MEDIA_TASK_KINDS = new Set(["audioVoiceAnalyze", "audioCut", "audioCompose", "audioVoiceCompose", "mediaClipExport", "videoReverse"]);
const WEB_MEDIA_TASK_ENDPOINT = "/api/v2/desktop/media-task";
const WEB_MEDIA_TASK_POLL_INTERVAL_MS = 500;
const webMediaTaskIds = new Set();
const DIAGNOSTIC_SRC_TAIL_LENGTH = 96;
const SOURCE_REQUIRED_KINDS = new Set(["audioCut", "audioWaveform", "audioVoiceAnalyze", "audioVoiceCompose", "videoAudioSeparate", "videoAudioMux", "videoCut", "mediaClipExport", "videoFirstFrame", "videoPoster", "videoReverse", "videoToGif"]);
const MULTI_SOURCE_KINDS = new Set(["videoCompose", "audioCompose"]);
function toMessage(_0x27e713, _0x2b0538 = "Media task failed") {
  if (typeof _0x27e713 === "string") {
    return _0x27e713;
  }
  if (_0x27e713?.message) {
    return String(_0x27e713.message);
  }
  return String(_0x27e713 || _0x2b0538);
}
function normalizeDiagnosticSrc(_0x592c6e) {
  const _0x5544b2 = String(_0x592c6e || "").trim();
  return _0x5544b2;
}
function digestDiagnosticSrc(_0x457e3b) {
  const diagnosticSrc = normalizeDiagnosticSrc(_0x457e3b);
  if (!diagnosticSrc) {
    return "";
  }
  let _0x4a29b7 = 2166136261;
  for (let _0x538a70 = 0; _0x538a70 < diagnosticSrc.length; _0x538a70 += 1) {
    _0x4a29b7 ^= diagnosticSrc.charCodeAt(_0x538a70);
    _0x4a29b7 = Math.imul(_0x4a29b7, 16777619) >>> 0;
  }
  return _0x4a29b7.toString(16).padStart(8, "0");
}
function summarizeDiagnosticSrc(_0x5ccf04) {
  const diagnosticSrc = normalizeDiagnosticSrc(_0x5ccf04);
  const _0x144c89 = diagnosticSrc.replace(/\\/g, "/");
  const _0x20b0a9 = _0x144c89.split("/").filter(Boolean);
  const _0x4c06a0 = _0x20b0a9.length > 2 ? _0x20b0a9.slice(-2).join("/") : _0x20b0a9.join("/") || _0x144c89;
  return {
    srcDigest: digestDiagnosticSrc(diagnosticSrc),
    srcTail: _0x4c06a0 ? _0x4c06a0.slice(-DIAGNOSTIC_SRC_TAIL_LENGTH) : "",
    srcLength: diagnosticSrc.length
  };
}
function firstDefined(..._0x2c24e0) {
  for (const _0x375b77 of _0x2c24e0) {
    if (_0x375b77 !== undefined && _0x375b77 !== null) {
      return _0x375b77;
    }
  }
  return "";
}
function normalizePayloadSrcs(_0x11e9ec = {}) {
  if (Array.isArray(_0x11e9ec?.srcs)) {
    return _0x11e9ec.srcs;
  } else if (Array.isArray(_0x11e9ec?.args?.srcs)) {
    return _0x11e9ec.args.srcs;
  } else {
    return [];
  }
}
function normalizePayloadAudioClipSources(_0x455f53 = {}) {
  const _0x44b556 = Array.isArray(_0x455f53?.args?.audioClips) ? _0x455f53.args.audioClips : Array.isArray(_0x455f53?.audioClips) ? _0x455f53.audioClips : [];
  return _0x44b556.map(_0x3aba95 => firstDefined(_0x3aba95?.src, _0x3aba95?.sourceKey, _0x3aba95?.localPath, _0x3aba95?.path));
}
function normalizePayloadAudioVoiceClipSources(_0x40f101 = {}) {
  const _0x3ee6f4 = Array.isArray(_0x40f101?.args?.clips) ? _0x40f101.args.clips : Array.isArray(_0x40f101?.clips) ? _0x40f101.clips : [];
  return _0x3ee6f4.map(_0x38f2c0 => firstDefined(_0x38f2c0?.src, _0x38f2c0?.localPath, _0x38f2c0?.path, _0x38f2c0?.audioUrl));
}
function normalizeVirtualMediaSource(_0x24abea) {
  return normalizeLocalPath(_0x24abea);
}
function isValidMediaTaskSource(_0x115d91) {
  return !!normalizeVirtualMediaSource(_0x115d91);
}
function getPayloadSources(_0x4d743a = {}, _0x59ae24 = undefined) {
  const payloadSrcs = normalizePayloadSrcs(_0x4d743a);
  const _0x52afba = _0x59ae24 !== undefined ? _0x59ae24 : firstDefined(_0x4d743a?.src, _0x4d743a?.originalLocalPath, _0x4d743a?.localPath, payloadSrcs[0]);
  return {
    ...summarizeDiagnosticSrc(_0x52afba),
    srcsCount: payloadSrcs.length
  };
}
function validateMediaTaskSources(_0x42e020 = {}) {
  const _0x1c4cd2 = String(_0x42e020?.kind || "").trim();
  const payloadSrcs = normalizePayloadSrcs(_0x42e020);
  const _0x1ac017 = MULTI_SOURCE_KINDS.has(_0x1c4cd2) || payloadSrcs.length > 0;
  if (_0x1ac017) {
    const _0x2c6946 = _0x1c4cd2 === "videoCompose" && _0x42e020?.args?.includeAudio === false ? 1 : MULTI_SOURCE_KINDS.has(_0x1c4cd2) ? 2 : 1;
    if (payloadSrcs.length < _0x2c6946) {
      return {
        index: 0,
        value: "",
        reason: "missing"
      };
    }
    for (let _0x17debf = 0; _0x17debf < payloadSrcs.length; _0x17debf += 1) {
      if (!isValidMediaTaskSource(payloadSrcs[_0x17debf])) {
        return {
          index: _0x17debf,
          value: payloadSrcs[_0x17debf],
          reason: "invalid"
        };
      }
    }
    return null;
  }
  const _0x2ddde5 = firstDefined(_0x42e020?.src, _0x42e020?.originalLocalPath, _0x42e020?.localPath);
  const _0x1599ec = _0x42e020?.src !== undefined || _0x42e020?.originalLocalPath !== undefined || _0x42e020?.localPath !== undefined;
  if (!SOURCE_REQUIRED_KINDS.has(_0x1c4cd2) && !_0x1599ec) {
    return null;
  }
  if (!isValidMediaTaskSource(_0x2ddde5)) {
    return {
      index: 0,
      value: _0x2ddde5,
      reason: normalizeDiagnosticSrc(_0x2ddde5) ? "invalid" : "missing"
    };
  }
  if (_0x1c4cd2 === "mediaClipExport") {
    const _0x587ca0 = firstDefined(_0x42e020?.args?.audioSrc, _0x42e020?.audioSrc);
    const _0x31e534 = _0x42e020?.args?.audioSrc !== undefined || _0x42e020?.audioSrc !== undefined;
    if (_0x31e534 && !isValidMediaTaskSource(_0x587ca0)) {
      return {
        index: 1,
        value: _0x587ca0,
        reason: normalizeDiagnosticSrc(_0x587ca0) ? "invalid" : "missing"
      };
    }
    const payloadAudioClipSources = normalizePayloadAudioClipSources(_0x42e020);
    for (let _0x275c23 = 0; _0x275c23 < payloadAudioClipSources.length; _0x275c23 += 1) {
      if (!isValidMediaTaskSource(payloadAudioClipSources[_0x275c23])) {
        return {
          index: _0x275c23 + 1,
          value: payloadAudioClipSources[_0x275c23],
          reason: normalizeDiagnosticSrc(payloadAudioClipSources[_0x275c23]) ? "invalid" : "missing"
        };
      }
    }
  }
  if (_0x1c4cd2 === "videoAudioMux") {
    const _0x2b7441 = firstDefined(_0x42e020?.args?.audioSrc, _0x42e020?.audioSrc);
    if (!isValidMediaTaskSource(_0x2b7441)) {
      return {
        index: 1,
        value: _0x2b7441,
        reason: normalizeDiagnosticSrc(_0x2b7441) ? "invalid" : "missing"
      };
    }
  }
  if (_0x1c4cd2 === "audioVoiceCompose") {
    const payloadAudioVoiceClipSources = normalizePayloadAudioVoiceClipSources(_0x42e020);
    if (payloadAudioVoiceClipSources.length <= 0) {
      return {
        index: 1,
        value: "",
        reason: "missing"
      };
    }
    for (let _0x283e97 = 0; _0x283e97 < payloadAudioVoiceClipSources.length; _0x283e97 += 1) {
      if (!isValidMediaTaskSource(payloadAudioVoiceClipSources[_0x283e97])) {
        return {
          index: _0x283e97 + 1,
          value: payloadAudioVoiceClipSources[_0x283e97],
          reason: normalizeDiagnosticSrc(payloadAudioVoiceClipSources[_0x283e97]) ? "invalid" : "missing"
        };
      }
    }
  }
  return null;
}
function buildDiagnosticContext(_0x888d78 = {}, response_1432a0 = {}) {
  const payloadSources = getPayloadSources(_0x888d78, response_1432a0.sourceValue);
  const _0xd77a2c = {
    taskId: String(response_1432a0.taskId || _0x888d78?.taskId || ""),
    kind: String(response_1432a0.kind || _0x888d78?.kind || ""),
    nodeId: String(response_1432a0.nodeId || _0x888d78?.nodeId || ""),
    assetId: String(response_1432a0.assetId || _0x888d78?.assetId || ""),
    srcDigest: payloadSources.srcDigest,
    srcTail: payloadSources.srcTail,
    srcLength: payloadSources.srcLength,
    srcsCount: payloadSources.srcsCount,
    status: String(response_1432a0.status || ""),
    error: toMessage(response_1432a0.error || "")
  };
  const _0x65d768 = Number(response_1432a0.invalidSourceIndex);
  if (Number.isFinite(_0x65d768)) {
    _0xd77a2c.invalidSourceIndex = _0x65d768;
  }
  return _0xd77a2c;
}
function logMediaTaskFailure(_0x2c3700, _0x162d95 = {}, response_13e844 = {}) {
  logDiagnosticEvent({
    type: _0x2c3700,
    level: "error",
    source: "renderer",
    message: toMessage(response_13e844.error || response_13e844.status || _0x2c3700),
    context: buildDiagnosticContext(_0x162d95, response_13e844)
  });
}
function getMediaTaskBridge() {
  if (desktopBridge.mediaTask.isAvailable()) {
    return desktopBridge.mediaTask;
  } else {
    return null;
  }
}
function canUseWebMediaTask(_0x2e83f5 = {}) {
  return WEB_MEDIA_TASK_KINDS.has(String(_0x2e83f5?.kind || "").trim());
}
async function requestWebMediaTask(_0x29fd22, _0x4b7675 = {}) {
  return await requester({
    url: WEB_MEDIA_TASK_ENDPOINT + _0x29fd22,
    method: "POST",
    provider: "local",
    headers: {
      "Content-Type": "application/json"
    },
    body: JSON.stringify(_0x4b7675),
    timeout: 30000
  });
}
async function enqueueWebMediaTask(_0x4df988 = {}) {
  const _0x58ba28 = await requestWebMediaTask("/enqueue", _0x4df988);
  const _0x39ca8d = String(_0x58ba28?.taskId || _0x58ba28?.id || "").trim();
  if (!_0x58ba28?.success || !_0x39ca8d) {
    throw new Error(_0x58ba28?.error || "Web media task could not be started");
  }
  webMediaTaskIds.add(_0x39ca8d);
  return _0x58ba28;
}
async function listWebMediaTasks(_0x213f5b = {}) {
  return await requestWebMediaTask("/list", _0x213f5b);
}
function taskItemsFromResponse(_0x46be7a = {}) {
  return Array.isArray(_0x46be7a?.tasks) ? _0x46be7a.tasks : Array.isArray(_0x46be7a?.items) ? _0x46be7a.items : [];
}
function waitForWebMediaTask(_0x4637df, {
  timeout = 0,
  diagnosticPayload = {}
} = {}) {
  const _0x279c29 = String(_0x4637df || "").trim();
  return new Promise((_0x20aee2, _0x28a347) => {
    let _0x5c3cee = false;
    const _0x2b27e3 = Date.now();
    const _0x553ba0 = async () => {
      if (_0x5c3cee) {
        return;
      }
      try {
        const _0x1fda6c = await listWebMediaTasks({
          limit: 120
        });
        const _0x3115c4 = taskItemsFromResponse(_0x1fda6c).find(_0x21bb6b => String(_0x21bb6b?.taskId || _0x21bb6b?.id || "") === _0x279c29);
        const _0x498a98 = String(_0x3115c4?.status || "");
        if (TERMINAL_STATUSES.has(_0x498a98)) {
          _0x5c3cee = true;
          webMediaTaskIds.delete(_0x279c29);
          if (_0x498a98 === "complete") {
            _0x20aee2(_0x3115c4?.result || {});
          } else {
            const error = new Error(_0x3115c4?.error || (_0x498a98 === "cancelled" ? "Media task cancelled" : "Media task failed"));
            logMediaTaskFailure("media_task.wait_failed", diagnosticPayload, {
              ..._0x3115c4,
              taskId: _0x279c29,
              status: _0x498a98,
              error: error
            });
            _0x28a347(error);
          }
          return;
        }
      } catch (error_1d55a5) {
        _0x5c3cee = true;
        webMediaTaskIds.delete(_0x279c29);
        logMediaTaskFailure("media_task.wait_failed", diagnosticPayload, {
          taskId: _0x279c29,
          status: "poll_failed",
          error: error_1d55a5
        });
        _0x28a347(error_1d55a5);
        return;
      }
      if (timeout > 0 && Date.now() - _0x2b27e3 >= timeout) {
        _0x5c3cee = true;
        const error = new Error("Media task timeout");
        logMediaTaskFailure("media_task.wait_failed", diagnosticPayload, {
          taskId: _0x279c29,
          status: "timeout",
          error: error
        });
        _0x28a347(error);
        return;
      }
      setTimeout(_0x553ba0, WEB_MEDIA_TASK_POLL_INTERVAL_MS);
    };
    _0x553ba0();
  });
}
export function canUseElectronMediaTask(kind = "") {
  return !!getMediaTaskBridge() || canUseWebMediaTask({ kind });
}
export function waitForElectronMediaTask(_0x2d4395, {
  timeout = 0,
  diagnosticPayload = {}
} = {}) {
  const mediaTaskBridge = getMediaTaskBridge();
  const _0x6299c0 = String(_0x2d4395 || "").trim();
  if (!mediaTaskBridge && webMediaTaskIds.has(_0x6299c0)) {
    return waitForWebMediaTask(_0x6299c0, {
      timeout: timeout,
      diagnosticPayload: diagnosticPayload
    });
  }
  if (!mediaTaskBridge || !_0x6299c0) {
    const error = new Error("Electron media task API unavailable");
    logMediaTaskFailure("media_task.wait_failed", diagnosticPayload, {
      taskId: _0x6299c0,
      status: !mediaTaskBridge ? "bridge_unavailable" : "missing_task_id",
      error: error
    });
    return Promise.reject(error);
  }
  return new Promise((_0x25174b, _0x3d14ce) => {
    let _0x370ada = false;
    let _0xed6b1a = null;
    const _0x3182c7 = mediaTaskBridge.onUpdate(_0x6922b1 => {
      if (String(_0x6922b1?.taskId || "") !== _0x6299c0) {
        return;
      }
      const _0x245651 = String(_0x6922b1?.status || "");
      if (!TERMINAL_STATUSES.has(_0x245651)) {
        return;
      }
      if (_0x370ada) {
        return;
      }
      _0x370ada = true;
      _0x3182c7?.();
      if (_0xed6b1a) {
        clearTimeout(_0xed6b1a);
      }
      if (_0x245651 === "complete") {
        _0x25174b(_0x6922b1?.result || {});
      } else if (_0x245651 === "cancelled") {
        const error = new Error("Media task cancelled");
        logMediaTaskFailure("media_task.wait_failed", diagnosticPayload, {
          ..._0x6922b1,
          taskId: _0x6299c0,
          status: _0x245651,
          error: error
        });
        _0x3d14ce(error);
      } else {
        const error = new Error(_0x6922b1?.error || "Media task failed");
        logMediaTaskFailure("media_task.wait_failed", diagnosticPayload, {
          ..._0x6922b1,
          taskId: _0x6299c0,
          status: _0x245651,
          error: error
        });
        _0x3d14ce(error);
      }
    });
    if (timeout > 0) {
      _0xed6b1a = setTimeout(() => {
        if (_0x370ada) {
          return;
        }
        _0x370ada = true;
        _0x3182c7?.();
        const error = new Error("Media task timeout");
        logMediaTaskFailure("media_task.wait_failed", diagnosticPayload, {
          taskId: _0x6299c0,
          status: "timeout",
          error: error
        });
        _0x3d14ce(error);
      }, timeout);
    }
  });
}
export async function enqueueElectronMediaTask(_0x3b4ccb = {}, _0x341521 = {}) {
  const mediaTaskBridge = getMediaTaskBridge();
  if (!mediaTaskBridge && !canUseWebMediaTask(_0x3b4ccb)) {
    return null;
  }
  const _0x27fba6 = validateMediaTaskSources(_0x3b4ccb);
  if (_0x27fba6) {
    const error = new Error(_0x27fba6.reason === "missing" ? "Missing media source path" : "Invalid media source path");
    logMediaTaskFailure("media_task.enqueue_invalid_source", _0x3b4ccb, {
      status: "invalid_source",
      error: error,
      invalidSourceIndex: _0x27fba6.index,
      sourceValue: _0x27fba6.value
    });
    throw error;
  }
  let _0x54dd34;
  try {
    _0x54dd34 = mediaTaskBridge ? await mediaTaskBridge.enqueue(_0x3b4ccb) : await enqueueWebMediaTask(_0x3b4ccb);
  } catch (error_2beef3) {
    logMediaTaskFailure("media_task.enqueue_failed", _0x3b4ccb, {
      status: "enqueue_failed",
      error: error_2beef3
    });
    throw error_2beef3;
  }
  if (_0x341521.wait === true) {
    const taskId = _0x54dd34?.taskId || _0x3b4ccb?.taskId || "";
    return await waitForElectronMediaTask(taskId, {
      ..._0x341521,
      diagnosticPayload: {
        ..._0x3b4ccb,
        taskId: taskId
      }
    });
  }
  return _0x54dd34;
}
export async function cancelElectronMediaTask(_0x29da22) {
  const mediaTaskBridge = getMediaTaskBridge();
  if (!mediaTaskBridge) {
    const _0x33a2b4 = String(_0x29da22 || "").trim();
    if (webMediaTaskIds.has(_0x33a2b4)) {
      const result = await requestWebMediaTask("/cancel", {
        taskId: _0x33a2b4
      });
      webMediaTaskIds.delete(_0x33a2b4);
      return result;
    }
    return {
      ok: false,
      error: "Electron media task API unavailable"
    };
  }
  return await mediaTaskBridge.cancel({
    taskId: _0x29da22
  });
}
export async function listElectronMediaTasks(_0x4da2c2 = {}) {
  const mediaTaskBridge = getMediaTaskBridge();
  if (!mediaTaskBridge) {
    if (webMediaTaskIds.size > 0) {
      return await listWebMediaTasks(_0x4da2c2);
    }
    return {
      tasks: []
    };
  }
  return await mediaTaskBridge.list(_0x4da2c2);
}
function buildBackendBodyFromElectronPayload(_0x22c9b1 = {}) {
  const _0x4e523c = String(_0x22c9b1?.kind || "").trim();
  const args = _0x22c9b1?.args || {};
  if (_0x4e523c === "audioCut") {
    return {
      src: _0x22c9b1.src,
      start: args.start ?? _0x22c9b1.start,
      end: args.end ?? _0x22c9b1.end
    };
  }
  return {
    src: _0x22c9b1.src,
    start: args.videoStart ?? args.start ?? _0x22c9b1.videoStart ?? _0x22c9b1.start,
    end: args.videoEnd ?? args.end ?? _0x22c9b1.videoEnd ?? _0x22c9b1.end,
    audioSrc: args.audioSrc ?? _0x22c9b1.audioSrc,
    audioStart: args.audioStart ?? _0x22c9b1.audioStart,
    audioEnd: args.audioEnd ?? _0x22c9b1.audioEnd,
    fps: args.fps ?? _0x22c9b1.fps
  };
}
export async function runLocalMediaClipExport(_0x280fb8 = {}, _0x5ef79e = {}) {
  const electronPayload = _0x280fb8?.electronPayload || _0x280fb8;
  const _0x25568e = _0x280fb8?.outputType === "audio" || electronPayload?.kind === "audioCut" ? "audio" : "video";
  const _0x3bdb22 = Number(_0x5ef79e.timeout || 0) || 600000;
  if (canUseElectronMediaTask()) {
    return await enqueueElectronMediaTask(electronPayload, {
      wait: true,
      timeout: _0x3bdb22
    });
  }
  const backendBody = _0x280fb8?.backendBody || buildBackendBodyFromElectronPayload(electronPayload);
  const _0x2d3bc9 = await requester({
    url: _0x25568e === "audio" ? "/api/v2/audio/cut" : "/api/v2/video/clip_export",
    method: "POST",
    provider: "local",
    headers: {
      "Content-Type": "application/json"
    },
    body: JSON.stringify(backendBody),
    timeout: _0x3bdb22,
    allow404Null: true,
    returnMeta: true
  });
  if (!_0x2d3bc9?.data) {
    throw new Error("Local media clip export API unavailable");
  }
  return _0x2d3bc9.data;
}
