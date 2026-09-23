export function createRendererStartupState() {
  let _0x48a869 = "entry";
  let _0x4d4ce1 = "";
  const set = new Set();
  const set2 = new Set();
  let _0x545830;
  const promise = new Promise(_0x16168a => {
    _0x545830 = _0x16168a;
  });
  const _0x5234bd = () => ({
    phase: _0x48a869,
    failure: _0x4d4ce1,
    ready: _0x48a869 === "ready"
  });
  const _0x43907f = () => {
    const _0x10b812 = _0x5234bd();
    for (const _0xa749af of set2) {
      _0xa749af(_0x10b812);
    }
    if (_0x10b812.ready || _0x4d4ce1) {
      _0x545830(_0x10b812);
    }
    return _0x10b812;
  };
  return {
    snapshot: _0x5234bd,
    settled: promise,
    subscribe(_0x3e5f53) {
      set2.add(_0x3e5f53);
      _0x3e5f53(_0x5234bd());
      return () => set2.delete(_0x3e5f53);
    },
    setPhase(_0x4bf57e) {
      if (_0x4d4ce1 || _0x48a869 === "ready") {
        return;
      }
      _0x48a869 = _0x4bf57e;
      _0x43907f();
    },
    complete(_0x49bb5c) {
      if (_0x4d4ce1 || _0x48a869 === "ready") {
        return;
      }
      set.add(_0x49bb5c);
      if (set.has("entry") && set.has("project")) {
        _0x48a869 = "ready";
      }
      _0x43907f();
    },
    fail(_0x29bf92 = "initialization") {
      if (_0x4d4ce1 || _0x48a869 === "ready") {
        return false;
      }
      _0x4d4ce1 = _0x29bf92;
      _0x43907f();
      return true;
    }
  };
}
export const rendererStartupState = createRendererStartupState();
