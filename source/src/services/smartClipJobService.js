import { requester } from "../../api/requester.js";
export const SMART_CLIP_MIN_SEGMENTS = 2;
export const SMART_CLIP_MAX_SEGMENTS = 25;
export const SMART_CLIP_DEFAULT_SEGMENTS = 20;
export const SMART_CLIP_FPS_OPTIONS = Object.freeze([16, 24, 30]);
export const SMART_CLIP_DEFAULT_FPS = 24;
export const SMART_CLIP_MAX_SEGMENT_DURATION_SECONDS = 600;
export const SMART_CLIP_OUTPUT_MODE_SEGMENTS = "videoSegments";
export const SMART_CLIP_OUTPUT_MODE_KEYFRAMES = "keyframes";
export const SMART_CLIP_OUTPUT_MODE_ANALYSIS = "analysis";
export const SMART_CLIP_DEFAULT_OUTPUT_MODE = SMART_CLIP_OUTPUT_MODE_SEGMENTS;
export const SMART_CLIP_KEYFRAME_SELECTION_POLICY_PERSON = "person";
const SMART_CLIP_MODE_OPTIONS = Object.freeze(["stable", "balanced", "sensitive"]);
const SMART_CLIP_STATUS_POLL_INTERVAL_MS = 800;
function toErrorMessage(_0x4b11bc, _0x5145ef) {
  return String(_0x4b11bc?.message || _0x4b11bc || _0x5145ef || "Smart clip failed");
}
export class SmartClipJobError extends Error {
  constructor(_0x936b1e, {
    code = "smart_clip_failed",
    stage = "unknown",
    jobId = ""
  } = {}) {
    super(String(_0x936b1e || "Smart clip failed"));
    this.name = "SmartClipJobError";
    this.code = code;
    this.stage = stage;
    this.jobId = String(jobId || "");
  }
}
export function normalizeSmartClipMaxSegments(_0x6ed87b) {
  const _0x1a630e = Number(_0x6ed87b);
  const _0xaa5af6 = Number.isFinite(_0x1a630e) ? Math.round(_0x1a630e) : SMART_CLIP_DEFAULT_SEGMENTS;
  return Math.max(SMART_CLIP_MIN_SEGMENTS, Math.min(SMART_CLIP_MAX_SEGMENTS, _0xaa5af6));
}
export function normalizeSmartClipFps(_0x2d0418) {
  const _0x4398c5 = Number(_0x2d0418);
  const _0x10e674 = Number.isFinite(_0x4398c5) ? Math.round(_0x4398c5) : SMART_CLIP_DEFAULT_FPS;
  if (SMART_CLIP_FPS_OPTIONS.includes(_0x10e674)) {
    return _0x10e674;
  } else {
    return SMART_CLIP_DEFAULT_FPS;
  }
}
export function normalizeSmartClipMaxSegmentDuration(_0x514823) {
  if (_0x514823 === undefined || _0x514823 === null || _0x514823 === "") {
    return 0;
  }
  const _0x326d11 = Number(_0x514823);
  if (!Number.isFinite(_0x326d11) || _0x326d11 <= 0) {
    return 0;
  }
  return Math.max(1, Math.min(SMART_CLIP_MAX_SEGMENT_DURATION_SECONDS, _0x326d11));
}
export function normalizeSmartClipOutputMode(_0x41068a) {
  const _0x5e0ca2 = String(_0x41068a || "").trim();
  if (_0x5e0ca2 === SMART_CLIP_OUTPUT_MODE_ANALYSIS) {
    return SMART_CLIP_OUTPUT_MODE_ANALYSIS;
  }
  if (_0x5e0ca2 === SMART_CLIP_OUTPUT_MODE_KEYFRAMES) {
    return SMART_CLIP_OUTPUT_MODE_KEYFRAMES;
  } else {
    return SMART_CLIP_DEFAULT_OUTPUT_MODE;
  }
}
export function normalizeSmartClipMode(_0xed7da3) {
  const _0x4fb7f0 = String(_0xed7da3 || "").trim().toLowerCase();
  if (SMART_CLIP_MODE_OPTIONS.includes(_0x4fb7f0)) {
    return _0x4fb7f0;
  } else {
    return "stable";
  }
}
export function normalizeSmartClipRunOptions(_0x1d5571 = {}) {
  const _0x3e493f = _0x1d5571 && typeof _0x1d5571 === "object" ? _0x1d5571 : {};
  return {
    mode: normalizeSmartClipMode(_0x3e493f.mode),
    ...(_0x3e493f.unlimitedSegments === true ? {
      unlimitedSegments: true
    } : {
      maxSegments: normalizeSmartClipMaxSegments(_0x3e493f.maxSegments)
    }),
    fps: normalizeSmartClipFps(_0x3e493f.fps),
    outputMode: normalizeSmartClipOutputMode(_0x3e493f.outputMode),
    ...(String(_0x3e493f.keyframeSelectionPolicy || "").trim().toLowerCase() === SMART_CLIP_KEYFRAME_SELECTION_POLICY_PERSON ? {
      keyframeSelectionPolicy: SMART_CLIP_KEYFRAME_SELECTION_POLICY_PERSON
    } : {}),
    ...(_0x3e493f.preserveWholeVideo === true ? {
      preserveWholeVideo: true
    } : {}),
    ...(normalizeSmartClipMaxSegmentDuration(_0x3e493f.maxSegmentDurationSec) > 0 ? {
      maxSegmentDurationSec: normalizeSmartClipMaxSegmentDuration(_0x3e493f.maxSegmentDurationSec)
    } : {})
  };
}
function emitProgress(_0x1aa1e3, _0x32f0ec) {
  if (typeof _0x1aa1e3 !== "function") {
    return;
  }
  try {
    _0x1aa1e3(_0x32f0ec);
  } catch {}
}
function isCancelled(_0x351d21, _0x3679b8) {
  return _0x351d21?.aborted === true || typeof _0x3679b8 === "function" && _0x3679b8() === false;
}
function throwIfCancelled(_0x15ee80, _0x152a3a, _0xa50e93 = "") {
  if (!isCancelled(_0x15ee80, _0x152a3a)) {
    return;
  }
  throw new SmartClipJobError("Smart clip cancelled", {
    code: "cancelled",
    stage: "cancelled",
    jobId: _0xa50e93
  });
}
function waitForNextPoll(_0x2c9397, _0x454fdf) {
  const _0x4e12ff = Math.max(0, Number(_0x2c9397) || 0);
  if (_0x4e12ff <= 0) {
    return Promise.resolve();
  }
  return new Promise((_0x4b7698, _0x2f51e3) => {
    let _0x177023 = false;
    const _0x19c337 = _0x2392e5 => {
      if (_0x177023) {
        return;
      }
      _0x177023 = true;
      _0x454fdf?.removeEventListener?.("abort", _0x2a62f0);
      _0x2392e5();
    };
    const _0x3abe53 = setTimeout(() => _0x19c337(_0x4b7698), _0x4e12ff);
    const _0x2a62f0 = () => {
      clearTimeout(_0x3abe53);
      _0x19c337(() => _0x2f51e3(new SmartClipJobError("Smart clip cancelled", {
        code: "cancelled",
        stage: "cancelled"
      })));
    };
    if (_0x454fdf?.aborted) {
      _0x2a62f0();
    } else {
      _0x454fdf?.addEventListener?.("abort", _0x2a62f0, {
        once: true
      });
    }
  });
}
function readResponseData(_0x55d3bf) {
  if (_0x55d3bf && typeof _0x55d3bf === "object" && Object.prototype.hasOwnProperty.call(_0x55d3bf, "data")) {
    return _0x55d3bf.data;
  }
  return _0x55d3bf;
}
export async function runSmartClipJob({
  src: _0x7738fa,
  options: _0x1d1609,
  onProgress: _0x37dd9f,
  shouldContinue: _0x167e17,
  signal: _0x32cadd,
  request = requester,
  pollIntervalMs = SMART_CLIP_STATUS_POLL_INTERVAL_MS,
  wait = waitForNextPoll
} = {}) {
  const _0x11d554 = String(_0x7738fa || "").trim();
  if (!_0x11d554) {
    throw new SmartClipJobError("Missing smart clip source", {
      code: "invalid_source",
      stage: "prepare"
    });
  }
  if (typeof request !== "function") {
    throw new TypeError("Smart clip request function is required");
  }
  const smartClipRunOptions = normalizeSmartClipRunOptions(_0x1d1609);
  throwIfCancelled(_0x32cadd, _0x167e17);
  let _0x4e0913;
  try {
    _0x4e0913 = await request({
      url: "/api/v2/video/smart_clip",
      method: "POST",
      provider: "local",
      headers: {
        "Content-Type": "application/json"
      },
      body: JSON.stringify({
        src: _0x11d554,
        options: smartClipRunOptions
      }),
      allow404Null: true,
      returnMeta: true,
      signal: _0x32cadd
    });
  } catch (error_d6dccf) {
    if (_0x32cadd?.aborted || error_d6dccf?.code === "cancelled") {
      throw new SmartClipJobError("Smart clip cancelled", {
        code: "cancelled",
        stage: "cancelled"
      });
    }
    throw new SmartClipJobError(toErrorMessage(error_d6dccf, "Smart clip start failed"), {
      code: "start_failed",
      stage: "start"
    });
  }
  if (_0x4e0913?.status === 404 || readResponseData(_0x4e0913) == null) {
    throw new SmartClipJobError("Smart clip endpoint unavailable", {
      code: "endpoint_unavailable",
      stage: "start"
    });
  }
  const responseData = readResponseData(_0x4e0913) || {};
  if (!responseData.success) {
    throw new SmartClipJobError(responseData.error || "Smart clip start failed", {
      code: "start_failed",
      stage: "start"
    });
  }
  const _0x51ba99 = String(responseData.jobId || "").trim();
  if (!_0x51ba99) {
    throw new SmartClipJobError("Smart clip start response is missing jobId", {
      code: "missing_job_id",
      stage: "start"
    });
  }
  while (true) {
    throwIfCancelled(_0x32cadd, _0x167e17, _0x51ba99);
    let _0x5cf457;
    try {
      _0x5cf457 = await request({
        url: "/api/v2/video/smart_clip/status?jobId=" + encodeURIComponent(_0x51ba99),
        method: "GET",
        provider: "local",
        timeout: 20000,
        returnMeta: true,
        signal: _0x32cadd
      });
    } catch (error_eaaa21) {
      if (_0x32cadd?.aborted || error_eaaa21?.code === "cancelled") {
        throw new SmartClipJobError("Smart clip cancelled", {
          code: "cancelled",
          stage: "cancelled",
          jobId: _0x51ba99
        });
      }
      throw new SmartClipJobError(toErrorMessage(error_eaaa21, "Smart clip status failed"), {
        code: "status_failed",
        stage: "status",
        jobId: _0x51ba99
      });
    }
    const responseData2 = readResponseData(_0x5cf457) || {};
    emitProgress(_0x37dd9f, {
      ...responseData2,
      jobId: _0x51ba99,
      outputMode: normalizeSmartClipOutputMode(responseData2.outputMode || smartClipRunOptions.outputMode)
    });
    if (responseData2.status === "error" || responseData2.status === "failed") {
      throw new SmartClipJobError(responseData2.error || "Smart clip job failed", {
        code: "job_failed",
        stage: String(responseData2.stage || "processing"),
        jobId: _0x51ba99
      });
    }
    if (responseData2.status === "cancelled") {
      throw new SmartClipJobError(responseData2.error || "Smart clip cancelled", {
        code: "cancelled",
        stage: String(responseData2.stage || "cancelled"),
        jobId: _0x51ba99
      });
    }
    if (responseData2.status === "done" || responseData2.status === "complete") {
      return {
        jobId: _0x51ba99,
        outputMode: normalizeSmartClipOutputMode(responseData2.outputMode || smartClipRunOptions.outputMode),
        segments: Array.isArray(responseData2.segments) ? responseData2.segments : [],
        job: responseData2
      };
    }
    try {
      await wait(pollIntervalMs, _0x32cadd);
    } catch (error_5c8ed8) {
      if (_0x32cadd?.aborted || error_5c8ed8?.code === "cancelled") {
        throw new SmartClipJobError("Smart clip cancelled", {
          code: "cancelled",
          stage: "cancelled",
          jobId: _0x51ba99
        });
      }
      throw error_5c8ed8;
    }
  }
}
