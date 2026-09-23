import { isNodeType } from "../modules/registry.js";
import { resolveRendererLowZoomMountLimit } from "./rendererVirtualization.js";
export const RENDERER_DEFER_MEDIA_ON_MOUNT_FLAG = "__rendererDeferMediaOnMount";
export const RENDERER_DEFER_DETAILS_ON_MOUNT_FLAG = "__rendererDeferDetailsOnMount";
export const RENDERER_EAGER_VIDEO_PREVIEW_ON_MOUNT_FLAG = "__rendererEagerVideoPreviewOnMount";
export const RENDERER_PREBUILD_OFFSCREEN_FLAG = "__rendererPrebuildOffscreen";
const MAX_VISIBLE_AUDIO_WARMUP_COUNT = 4;
export function shouldDeferRendererMediaOnMount(_0x258b52 = {}) {
  return _0x258b52?.[RENDERER_DEFER_MEDIA_ON_MOUNT_FLAG] === true;
}
export function shouldDeferRendererDetailsOnMount(_0x44c2b1 = {}) {
  return _0x44c2b1?.[RENDERER_DEFER_DETAILS_ON_MOUNT_FLAG] === true;
}
export function shouldUseRendererEagerVideoPreviewOnMount(_0x323a80 = {}) {
  return _0x323a80?.[RENDERER_EAGER_VIDEO_PREVIEW_ON_MOUNT_FLAG] === true;
}
export function shouldPrebuildRendererRuntimeOffscreen(_0x947d1b = {}) {
  return _0x947d1b?.[RENDERER_PREBUILD_OFFSCREEN_FLAG] === true;
}
export function shouldActivateRendererMediaHoverPlayback({
  viewport: _0x26178e,
  nodeCount = 0,
  isSelected = false
} = {}) {
  if (isSelected === true) {
    return true;
  }
  return resolveRendererLowZoomMountLimit({
    viewport: _0x26178e,
    nodeCount: nodeCount
  }) <= 0;
}
export function withRendererDeferredMountHints(_0x4d6f46 = {}, {
  deferMedia = false,
  deferDetails = false,
  eagerVideoPreview = false,
  prebuildOffscreen = false
} = {}) {
  if (!deferMedia && !deferDetails && !eagerVideoPreview && !prebuildOffscreen) {
    return _0x4d6f46;
  }
  return {
    ...(_0x4d6f46 || {}),
    ...(deferMedia ? {
      [RENDERER_DEFER_MEDIA_ON_MOUNT_FLAG]: true
    } : {}),
    ...(deferDetails ? {
      [RENDERER_DEFER_DETAILS_ON_MOUNT_FLAG]: true
    } : {}),
    ...(eagerVideoPreview ? {
      [RENDERER_EAGER_VIDEO_PREVIEW_ON_MOUNT_FLAG]: true
    } : {}),
    ...(prebuildOffscreen ? {
      [RENDERER_PREBUILD_OFFSCREEN_FLAG]: true
    } : {})
  };
}
export function withRendererDeferredMediaHint(_0x10eb23 = {}, _0x7c2b56 = false) {
  return withRendererDeferredMountHints(_0x10eb23, {
    deferMedia: _0x7c2b56
  });
}
export function scheduleRendererVisibleAudioSurfaceHydration({
  node: _0x317480,
  nodeId: _0x47bd07,
  isVisible: _0x4dff28,
  isSelected: _0x1728e8,
  viewport: _0x4bd8fb,
  nodeCount: _0x49bfa,
  visibleAudioRank = 1,
  component: _0x415c0a,
  deferredMedia: _0x138f42
} = {}) {
  if (!_0x47bd07) {
    return false;
  }
  if (!isNodeType(_0x317480, ["source-audio", "ai-audio", "audio"])) {
    return false;
  }
  _0x415c0a?.setRendererAudioSurfaceVisible?.(_0x4dff28 === true);
  if (_0x4dff28 !== true) {
    return false;
  }
  if (_0x1728e8 !== true && (resolveRendererLowZoomMountLimit({
    viewport: _0x4bd8fb,
    nodeCount: _0x49bfa
  }) > 0 || Number(visibleAudioRank) > MAX_VISIBLE_AUDIO_WARMUP_COUNT)) {
    return false;
  }
  if (_0x415c0a?.prepareRendererVisibleAudioSurface?.() !== true) {
    return false;
  }
  if (_0x1728e8) {
    _0x138f42?.hydrateNow?.(_0x47bd07);
  } else {
    _0x138f42?.enqueue?.(_0x47bd07, {
      urgent: true
    });
  }
  return true;
}
export function createRendererVisibleAudioSurfaceHydrationPass({
  viewport: _0x59b5be,
  nodeCount: _0x191476,
  deferredMedia: _0x2b28bb
} = {}) {
  let _0x3f18f5 = 0;
  return ({
    node: _0x547ebb,
    nodeId: _0x41aa33,
    isVisible: _0x51797c,
    isSelected: _0x577997,
    component: _0x3baf01
  } = {}) => {
    const _0x571b7b = _0x577997 !== true && _0x51797c === true && isNodeType(_0x547ebb, ["source-audio", "ai-audio", "audio"]) ? _0x3f18f5 += 1 : 1;
    return scheduleRendererVisibleAudioSurfaceHydration({
      node: _0x547ebb,
      nodeId: _0x41aa33,
      isVisible: _0x51797c,
      isSelected: _0x577997,
      viewport: _0x59b5be,
      nodeCount: _0x191476,
      visibleAudioRank: _0x571b7b,
      component: _0x3baf01,
      deferredMedia: _0x2b28bb
    });
  };
}
const DEFAULT_MEDIA_HYDRATION_BATCH_SIZE = 3;
const DEFAULT_MEDIA_HYDRATION_RETRY_MS = 120;
const DEFAULT_MEDIA_HYDRATION_FALLBACK_MS = 24;
const DEFAULT_MEDIA_HYDRATION_IDLE_TIMEOUT_MS = 180;
const DEFAULT_VIDEO_HYDRATION_BATCH_SIZE = 1;
const VIDEO_MEDIA_NODE_TYPES = new Set(["source-video", "ai-video", "video"]);
function getWindowLike() {
  if (typeof window !== "undefined") {
    return window;
  } else {
    return globalThis;
  }
}
function getDeferredMediaComponentType(_0xd4883) {
  return String(_0xd4883?._data?.type || _0xd4883?.nodeData?.type || _0xd4883?.data?.type || "").trim().toLowerCase();
}
function isDeferredVideoMediaComponent(_0x4b5ea1) {
  return VIDEO_MEDIA_NODE_TYPES.has(getDeferredMediaComponentType(_0x4b5ea1));
}
export function createRendererDeferredMediaController({
  getComponent: _0x2c97f2,
  getNodeType: _0x3d5629,
  isInteractionBusy: _0x4012a1,
  onHydrateMedia: _0x4a22fc,
  onHydrateDiagnostic: _0x23fb4f,
  canHydrateMedia: _0x37476e,
  canHydrateVideo: _0x34101e,
  batchSize = DEFAULT_MEDIA_HYDRATION_BATCH_SIZE,
  videoBatchSize = DEFAULT_VIDEO_HYDRATION_BATCH_SIZE
} = {}) {
  let _0x1bed1f = [];
  let set = new Set();
  let set2 = new Set();
  let _0x45ecfa = null;
  let _0x328529 = "";
  let _0x55fdf3 = false;
  const _0x513882 = Math.max(1, Math.trunc(Number(batchSize) || 1));
  const _0x306196 = Math.max(1, Math.min(_0x513882, Math.trunc(Number(videoBatchSize) || 1)));
  const _0x508964 = (_0x57e267, _0x6b5995) => typeof _0x3d5629 === "function" ? VIDEO_MEDIA_NODE_TYPES.has(_0x3d5629(_0x57e267)) : isDeferredVideoMediaComponent(_0x6b5995);
  function _0x18b4b4(_0x579b63) {
    const _0x471279 = _0x1bed1f.filter(_0x3d4a49 => _0x3d4a49 !== _0x579b63);
    const index = _0x471279.findIndex(_0x3339ce => !set2.has(_0x3339ce));
    if (index < 0) {
      _0x471279.push(_0x579b63);
    } else {
      _0x471279.splice(index, 0, _0x579b63);
    }
    _0x1bed1f = _0x471279;
  }
  function _0x46ec46() {
    if (_0x45ecfa === null) {
      return;
    }
    const windowLike = getWindowLike();
    if (_0x328529 === "idle" && typeof windowLike.cancelIdleCallback === "function") {
      windowLike.cancelIdleCallback(_0x45ecfa);
    } else if (_0x328529 === "timeout") {
      clearTimeout(_0x45ecfa);
    }
    _0x45ecfa = null;
    _0x328529 = "";
  }
  function _0x358946(_0x2a48ba = DEFAULT_MEDIA_HYDRATION_FALLBACK_MS, _0x257fad = false) {
    if (_0x55fdf3 || _0x1bed1f.length === 0) {
      return;
    }
    if (_0x45ecfa !== null) {
      if (!_0x257fad) {
        return;
      }
      _0x46ec46();
    }
    const windowLike = getWindowLike();
    if (!_0x257fad && _0x4012a1?.()) {
      _0x328529 = "timeout";
      _0x45ecfa = setTimeout(_0x13a628, DEFAULT_MEDIA_HYDRATION_RETRY_MS);
      return;
    }
    if (_0x257fad || _0x1bed1f.length >= _0x513882 * 4) {
      _0x328529 = "timeout";
      _0x45ecfa = setTimeout(_0x13a628, Math.max(0, Number(_0x2a48ba) || 0));
      return;
    }
    if (typeof windowLike.requestIdleCallback === "function") {
      _0x328529 = "idle";
      _0x45ecfa = windowLike.requestIdleCallback(_0x13a628, {
        timeout: DEFAULT_MEDIA_HYDRATION_IDLE_TIMEOUT_MS
      });
      return;
    }
    _0x328529 = "timeout";
    _0x45ecfa = setTimeout(_0x13a628, Math.max(0, Number(_0x2a48ba) || 0));
  }
  function _0x59cdcd(_0x253418) {
    set.delete(_0x253418);
    set2.delete(_0x253418);
    const _0xded2f3 = _0x2c97f2?.(_0x253418);
    if (typeof _0x37476e === "function" && _0x37476e(_0x253418, _0xded2f3) !== true) {
      return {
        isVideoMedia: _0x508964(_0x253418, _0xded2f3),
        hydrated: false
      };
    }
    const _0x26e7eb = _0x508964(_0x253418, _0xded2f3);
    const _0x1c6096 = typeof _0x23fb4f === "function" && typeof performance !== "undefined" && typeof performance.now === "function" ? performance.now() : 0;
    _0xded2f3?.hydrateDeferredMedia?.();
    _0x4a22fc?.(_0x253418);
    if (typeof _0x23fb4f === "function") {
      const _0x57afef = typeof performance !== "undefined" && typeof performance.now === "function" ? performance.now() : _0x1c6096;
      _0x23fb4f({
        nodeId: _0x253418,
        isVideoMedia: _0x26e7eb,
        durationMs: Math.max(0, _0x57afef - _0x1c6096)
      });
    }
    return {
      isVideoMedia: _0x26e7eb,
      hydrated: true
    };
  }
  function _0x1d04fb() {
    if (typeof _0x37476e !== "function" || _0x1bed1f.length === 0) {
      return;
    }
    _0x1bed1f = _0x1bed1f.filter(_0x337e3b => {
      if (!set.has(_0x337e3b)) {
        return false;
      }
      const _0xb403f9 = _0x2c97f2?.(_0x337e3b);
      if (_0x37476e(_0x337e3b, _0xb403f9) === true) {
        return true;
      }
      set.delete(_0x337e3b);
      set2.delete(_0x337e3b);
      return false;
    });
  }
  function _0x13a628(_0x63625c = null) {
    _0x45ecfa = null;
    _0x328529 = "";
    if (_0x55fdf3) {
      return;
    }
    _0x1d04fb();
    if (_0x1bed1f.length === 0) {
      return;
    }
    const _0x467072 = _0x4012a1?.() === true;
    if (_0x467072 && !_0x1bed1f.some(_0x1c2cd5 => set2.has(_0x1c2cd5))) {
      _0x358946(DEFAULT_MEDIA_HYDRATION_RETRY_MS);
      return;
    }
    const _0x6f7eb2 = () => {
      if (!_0x63625c || _0x63625c.didTimeout) {
        return true;
      }
      if (typeof _0x63625c.timeRemaining !== "function") {
        return true;
      }
      return _0x63625c.timeRemaining() > 8;
    };
    let _0x47ca6c = 0;
    let _0xdd9f1c = 0;
    while (_0x1bed1f.length > 0 && _0x47ca6c < _0x513882 && _0x6f7eb2()) {
      const index = _0x1bed1f.findIndex(_0x39e92f => {
        if (!set.has(_0x39e92f)) {
          return true;
        }
        if (_0x467072 && !set2.has(_0x39e92f)) {
          return false;
        }
        const _0x1756e3 = _0x2c97f2?.(_0x39e92f);
        return !_0x508964(_0x39e92f, _0x1756e3) || typeof _0x34101e !== "function" || _0x34101e(_0x39e92f, _0x1756e3) === true;
      });
      if (index < 0) {
        break;
      }
      const [_0x38190c] = _0x1bed1f.splice(index, 1);
      if (!set.has(_0x38190c)) {
        continue;
      }
      const {
        isVideoMedia: isVideoMedia,
        hydrated: hydrated
      } = _0x59cdcd(_0x38190c);
      if (!hydrated) {
        continue;
      }
      _0x47ca6c += 1;
      if (isVideoMedia) {
        _0xdd9f1c += 1;
        if (_0xdd9f1c >= _0x306196) {
          break;
        }
      }
    }
    if (_0x1bed1f.length > 0) {
      const _0x1d1b7e = _0x1bed1f.some(_0x1c8a89 => set2.has(_0x1c8a89));
      _0x358946(_0x1d1b7e ? 0 : undefined, _0x1d1b7e);
    }
  }
  function _0x5b9fd9(_0x2156d6, _0x4fc1c9 = {}) {
    if (!_0x2156d6) {
      return;
    }
    const _0x362b24 = _0x2c97f2?.(_0x2156d6);
    if (typeof _0x37476e === "function" && _0x37476e(_0x2156d6, _0x362b24) !== true) {
      _0x37ff8f(_0x2156d6);
      return;
    }
    const _0xac3895 = _0x4fc1c9?.urgent === true;
    if (set.has(_0x2156d6)) {
      if (_0xac3895 && !set2.has(_0x2156d6)) {
        set2.add(_0x2156d6);
        _0x18b4b4(_0x2156d6);
        _0x358946(0, true);
      }
      return;
    }
    set.add(_0x2156d6);
    if (_0xac3895) {
      set2.add(_0x2156d6);
      _0x18b4b4(_0x2156d6);
    } else {
      _0x1bed1f.push(_0x2156d6);
    }
    _0x358946(_0xac3895 ? 0 : undefined, _0xac3895);
  }
  function _0x37ff8f(_0x5075b6) {
    if (!_0x5075b6) {
      return;
    }
    set.delete(_0x5075b6);
    set2.delete(_0x5075b6);
  }
  function _0x37fe9d(_0x2635b9) {
    if (!_0x2635b9 || _0x55fdf3) {
      return null;
    }
    set.delete(_0x2635b9);
    set2.delete(_0x2635b9);
    _0x1bed1f = _0x1bed1f.filter(_0x44d709 => _0x44d709 !== _0x2635b9);
    const _0x6c5ab0 = _0x2c97f2?.(_0x2635b9);
    if (typeof _0x37476e === "function" && _0x37476e(_0x2635b9, _0x6c5ab0) !== true) {
      return null;
    }
    return _0x59cdcd(_0x2635b9);
  }
  function _0x9002d6() {
    _0x46ec46();
    _0x1bed1f = [];
    set = new Set();
    set2 = new Set();
  }
  return {
    clear: _0x9002d6,
    enqueue: _0x5b9fd9,
    flush: _0x13a628,
    forget: _0x37ff8f,
    hydrateNow: _0x37fe9d,
    pause: () => {
      _0x55fdf3 = true;
      _0x46ec46();
    },
    resume: () => {
      _0x55fdf3 = false;
      _0x358946();
    },
    getQueuedCount: () => set.size
  };
}
