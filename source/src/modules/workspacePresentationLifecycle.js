export function createWorkspacePresentationLifecycle({
  getRoot: _0x2112f2,
  getContentKey = null,
  initiallyActive = false
} = {}) {
  let _0x7079b5 = initiallyActive;
  let _0xf479b5 = false;
  let _0x52d628 = null;
  let _0x101324 = null;
  let _0x460a5f = true;
  const set = new Set();
  const _0x4bf510 = _0x5b9e81 => {
    if (!["VIDEO", "AUDIO"].includes(_0x5b9e81?.tagName)) {
      return;
    }
    try {
      _0x5b9e81.pause();
    } catch {}
  };
  const _0x4381a9 = _0x4336cb => {
    if (!_0x7079b5) {
      _0x4bf510(_0x4336cb.target);
    }
  };
  const _0x3a47e9 = () => {
    const _0x23a05e = _0x2112f2?.() || null;
    if (_0x23a05e !== _0x52d628) {
      _0x52d628?.removeEventListener?.("play", _0x4381a9, true);
      _0x52d628 = _0x23a05e;
      _0x23a05e?.addEventListener?.("play", _0x4381a9, true);
    }
    return _0x23a05e;
  };
  const _0x2d13cc = () => {
    try {
      return getContentKey?.() ?? null;
    } catch {
      return null;
    }
  };
  return {
    isActive: () => _0x7079b5 && !_0xf479b5,
    invalidate: () => {
      _0x460a5f = true;
    },
    activate() {
      if (_0xf479b5) {
        return false;
      }
      const _0x36adb0 = _0x2d13cc();
      const _0x37b2cc = _0x460a5f || _0x36adb0 === null || _0x36adb0 !== _0x101324;
      _0x7079b5 = true;
      _0x460a5f = false;
      const element_3e9f44 = _0x3a47e9();
      if (element_3e9f44) {
        element_3e9f44.hidden = false;
        element_3e9f44.setAttribute?.("aria-hidden", "false");
      }
      for (const _0x338533 of set) {
        if (_0x338533.effect?.target?.isConnected && _0x338533.playState === "paused") {
          try {
            _0x338533.play();
          } catch {}
        }
      }
      set.clear();
      return _0x37b2cc;
    },
    deactivate() {
      if (_0xf479b5) {
        return;
      }
      if (_0x7079b5) {
        _0x101324 = _0x2d13cc();
      }
      _0x7079b5 = false;
      const element_3d073d = _0x3a47e9();
      element_3d073d?.querySelectorAll?.("video, audio").forEach(_0x4bf510);
      for (const _0x55a58d of element_3d073d?.getAnimations?.({
        subtree: true
      }) || []) {
        if (_0x55a58d.playState !== "running") {
          continue;
        }
        try {
          _0x55a58d.pause();
          set.add(_0x55a58d);
        } catch {}
      }
      if (element_3d073d) {
        element_3d073d.hidden = true;
        element_3d073d.setAttribute?.("aria-hidden", "true");
      }
    },
    dispose() {
      this.deactivate();
      _0xf479b5 = true;
      _0x52d628?.removeEventListener?.("play", _0x4381a9, true);
      _0x52d628 = null;
      _0x101324 = null;
      set.clear();
    }
  };
}
