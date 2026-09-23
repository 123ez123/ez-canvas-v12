const videoFramePresentationState = new WeakMap();
function normalizeSource(_0x2b9cd5) {
  const _0x518fbe = String(_0x2b9cd5 || "").trim();
  if (!_0x518fbe) {
    return "";
  }
  try {
    return new URL(_0x518fbe, globalThis.location?.href || globalThis.window?.location?.href).href;
  } catch {
    return _0x518fbe;
  }
}
export function getVideoPresentationSource(_0x24dbcb) {
  return normalizeSource(_0x24dbcb?.dataset?.desktopMediaSourceUrl || _0x24dbcb?.currentSrc || _0x24dbcb?.getAttribute?.("src") || _0x24dbcb?.src);
}
function getDeclaredVideoSource(_0x46cfd9) {
  return normalizeSource(_0x46cfd9?.getAttribute?.("src") || _0x46cfd9?.src || _0x46cfd9?.currentSrc);
}
function cancelPendingFrameCallback(_0x559c02, _0x43224b) {
  if (!_0x43224b || _0x43224b.callbackId == null) {
    return;
  }
  try {
    _0x559c02?.cancelVideoFrameCallback?.(_0x43224b.callbackId);
  } catch {}
  _0x43224b.callbackId = null;
}
function clearPresentedDataset(_0x4d47f5) {
  if (!_0x4d47f5?.dataset) {
    return;
  }
  delete _0x4d47f5.dataset.firstFramePresented;
  delete _0x4d47f5.dataset.firstFramePresentedAt;
  delete _0x4d47f5.dataset.firstFramePresentedSource;
}
function createSourceState(element_26dccc, _0x4fcd07) {
  const _0x310788 = videoFramePresentationState.get(element_26dccc);
  cancelPendingFrameCallback(element_26dccc, _0x310788);
  _0x310788?.cleanup?.();
  clearPresentedDataset(element_26dccc);
  const _0x45f7dd = {
    source: _0x4fcd07,
    declaredSource: getDeclaredVideoSource(element_26dccc),
    callbackId: null,
    frameCallbackObserved: false,
    frameCallbackAt: 0,
    presented: false,
    presentedAt: 0,
    metadata: null,
    listeners: new Set()
  };
  videoFramePresentationState.set(element_26dccc, _0x45f7dd);
  const _0x39daca = () => resetVideoFramePresentation(element_26dccc);
  element_26dccc.addEventListener?.("emptied", _0x39daca);
  _0x45f7dd.cleanup = () => element_26dccc.removeEventListener?.("emptied", _0x39daca);
  return _0x45f7dd;
}
function readSourceState(_0x50c956) {
  const videoPresentationSource = getVideoPresentationSource(_0x50c956);
  const _0x46f87b = videoFramePresentationState.get(_0x50c956);
  if (!videoPresentationSource) {
    if (_0x46f87b) {
      createSourceState(_0x50c956, "");
    }
    return {
      source: "",
      state: videoFramePresentationState.get(_0x50c956) || null
    };
  }
  if (!_0x46f87b || _0x46f87b.source !== videoPresentationSource || _0x46f87b.declaredSource !== getDeclaredVideoSource(_0x50c956)) {
    return {
      source: videoPresentationSource,
      state: createSourceState(_0x50c956, videoPresentationSource)
    };
  }
  return {
    source: videoPresentationSource,
    state: _0x46f87b
  };
}
function isCurrentPresentedFrameValid(_0x503122, _0x39a453, _0x3278bc = 2) {
  return !!_0x503122 && !!_0x39a453 && _0x503122.isConnected !== false && getVideoPresentationSource(_0x503122) === _0x39a453 && videoFramePresentationState.get(_0x503122)?.declaredSource === getDeclaredVideoSource(_0x503122) && !!(Number(_0x503122.readyState || 0) >= _0x3278bc) && !!(Number(_0x503122.videoWidth || 0) > 0) && !!(Number(_0x503122.videoHeight || 0) > 0) && !_0x503122.error;
}
export function resetVideoFramePresentation(_0x4f780c) {
  if (!_0x4f780c) {
    return;
  }
  const _0x3fc189 = videoFramePresentationState.get(_0x4f780c);
  cancelPendingFrameCallback(_0x4f780c, _0x3fc189);
  _0x3fc189?.cleanup?.();
  videoFramePresentationState.delete(_0x4f780c);
  clearPresentedDataset(_0x4f780c);
}
export function hasPresentedVideoFrame(_0x5dd21e, _0x212ba2 = "") {
  if (!_0x5dd21e) {
    return false;
  }
  const videoPresentationSource = getVideoPresentationSource(_0x5dd21e);
  const source = normalizeSource(_0x212ba2);
  if (!videoPresentationSource || source && videoPresentationSource !== source) {
    return false;
  }
  const _0x20393d = videoFramePresentationState.get(_0x5dd21e);
  return _0x20393d?.presented === true && _0x20393d.source === videoPresentationSource && !!isCurrentPresentedFrameValid(_0x5dd21e, videoPresentationSource, 1);
}
export function watchVideoFramePresentation(_0x1b421f, _0x11ee61) {
  if (!_0x1b421f) {
    return false;
  }
  const {
    source: source,
    state: state
  } = readSourceState(_0x1b421f);
  if (!source || !state) {
    return false;
  }
  if (!state.presented && state.frameCallbackObserved && isCurrentPresentedFrameValid(_0x1b421f, source)) {
    state.presented = true;
    state.presentedAt = state.frameCallbackAt;
    if (_0x1b421f.dataset) {
      _0x1b421f.dataset.firstFramePresented = "1";
      _0x1b421f.dataset.firstFramePresentedAt = String(state.presentedAt);
      _0x1b421f.dataset.firstFramePresentedSource = source;
    }
    globalThis.window?.__runtimeCompareMark?.("video-frame-presentation:ready", {
      source: source,
      readyState: Number(_0x1b421f.readyState || 0),
      videoWidth: Number(_0x1b421f.videoWidth || 0),
      videoHeight: Number(_0x1b421f.videoHeight || 0)
    });
    const _0x2e1dd3 = Array.from(state.listeners);
    state.listeners.clear();
    const _0x414e0f = {
      source: source,
      presentedAt: state.presentedAt,
      metadata: state.metadata
    };
    for (const _0x387160 of _0x2e1dd3) {
      if (videoFramePresentationState.get(_0x1b421f) !== state) {
        break;
      }
      _0x387160(_0x414e0f);
    }
  }
  if (state.presented && isCurrentPresentedFrameValid(_0x1b421f, source)) {
    _0x11ee61?.({
      source: source,
      presentedAt: state.presentedAt,
      metadata: state.metadata
    });
    return true;
  }
  if (typeof _0x11ee61 === "function") {
    state.listeners.add(_0x11ee61);
  }
  if (state.callbackId != null) {
    return true;
  }
  if (typeof _0x1b421f.requestVideoFrameCallback !== "function") {
    return false;
  }
  state.callbackId = _0x1b421f.requestVideoFrameCallback((_0x794c49, node = {}) => {
    const _0x39f35c = videoFramePresentationState.get(_0x1b421f);
    if (_0x39f35c !== state) {
      return;
    }
    state.callbackId = null;
    const _0x40d82b = _0x1b421f?.isConnected !== false && getVideoPresentationSource(_0x1b421f) === source && !!(Number(_0x1b421f?.videoWidth || node.width || 0) > 0) && !!(Number(_0x1b421f?.videoHeight || node.height || 0) > 0) && !_0x1b421f?.error;
    if (_0x40d82b) {
      state.frameCallbackObserved = true;
      state.frameCallbackAt = Number(_0x794c49 || 0);
      state.metadata = {
        mediaTime: Number(node.mediaTime || 0),
        presentedFrames: Number(node.presentedFrames || 0),
        width: Number(node.width || _0x1b421f.videoWidth || 0),
        height: Number(node.height || _0x1b421f.videoHeight || 0)
      };
    }
    if (!isCurrentPresentedFrameValid(_0x1b421f, source)) {
      globalThis.window?.__runtimeCompareMark?.("video-frame-presentation:invalid", {
        source: source,
        currentSource: getVideoPresentationSource(_0x1b421f),
        readyState: Number(_0x1b421f?.readyState || 0),
        videoWidth: Number(_0x1b421f?.videoWidth || 0),
        videoHeight: Number(_0x1b421f?.videoHeight || 0)
      });
      return;
    }
    state.presented = true;
    state.presentedAt = state.frameCallbackAt;
    if (_0x1b421f.dataset) {
      _0x1b421f.dataset.firstFramePresented = "1";
      _0x1b421f.dataset.firstFramePresentedAt = String(state.presentedAt);
      _0x1b421f.dataset.firstFramePresentedSource = source;
    }
    globalThis.window?.__runtimeCompareMark?.("video-frame-presentation:ready", {
      source: source,
      readyState: Number(_0x1b421f.readyState || 0),
      videoWidth: Number(_0x1b421f.videoWidth || 0),
      videoHeight: Number(_0x1b421f.videoHeight || 0)
    });
    const _0xa48175 = Array.from(state.listeners);
    state.listeners.clear();
    const _0x1f40f3 = {
      source: source,
      presentedAt: state.presentedAt,
      metadata: state.metadata
    };
    for (const _0x31c3cc of _0xa48175) {
      if (videoFramePresentationState.get(_0x1b421f) !== state) {
        break;
      }
      _0x31c3cc(_0x1f40f3);
    }
  });
  return true;
}
export const __videoFramePresentationForTest = {
  getState(_0x33a769) {
    return videoFramePresentationState.get(_0x33a769) || null;
  }
};
