function defaultNormalizeKey(_0x586690) {
  const _0x317343 = String(_0x586690 || "").trim();
  if (!_0x317343) {
    throw new TypeError("operation key must be a non-empty string");
  }
  return _0x317343;
}
export function createKeyedOperationQueue({
  normalizeKey = defaultNormalizeKey
} = {}) {
  if (typeof normalizeKey !== "function") {
    throw new TypeError("normalizeKey must be a function");
  }
  const map = new Map();
  async function _0x3a8418(_0x18a821, _0x78286d) {
    if (typeof _0x78286d !== "function") {
      throw new TypeError("operation must be a function");
    }
    const key = normalizeKey(_0x18a821);
    const _0x1e465e = map.get(key) || Promise.resolve();
    let _0x23de3c;
    const promise = new Promise(_0x36bc11 => {
      _0x23de3c = _0x36bc11;
    });
    const _0x5349df = _0x1e465e.catch(() => undefined).then(() => promise);
    map.set(key, _0x5349df);
    await _0x1e465e.catch(() => undefined);
    try {
      return await _0x78286d();
    } finally {
      _0x23de3c();
      if (map.get(key) === _0x5349df) {
        map.delete(key);
      }
    }
  }
  return {
    run: _0x3a8418,
    get pendingKeyCount() {
      return map.size;
    }
  };
}
export function createCaseInsensitivePathKey(_0x1d92b0) {
  const _0x5388f4 = defaultNormalizeKey(_0x1d92b0);
  if (process.platform === "win32" || process.platform === "darwin") {
    return _0x5388f4.toLowerCase();
  } else {
    return _0x5388f4;
  }
}
