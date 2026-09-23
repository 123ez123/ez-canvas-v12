import { createTrackedMediaObjectUrl, revokeTrackedMediaObjectUrl } from "./mediaObjectUrlRegistry.js";
const urlsByPayload = new WeakMap();
function releaseUrls(_0xc2c6de) {
  let _0x5927c2 = 0;
  for (const _0x1f74b6 of _0xc2c6de || []) {
    if (revokeTrackedMediaObjectUrl(_0x1f74b6)) {
      _0x5927c2 += 1;
    }
  }
  _0xc2c6de?.clear?.();
  return _0x5927c2;
}
export function createPayloadObjectUrlLease({
  ownerId = "",
  kind = "image"
} = {}) {
  let set = new Set();
  return {
    create(_0xfec12b, {
      sourceUrl = "",
      kind: _0x10c7e1 = kind
    } = {}) {
      const trackedMediaObjectUrl = createTrackedMediaObjectUrl(_0xfec12b, {
        kind: _0x10c7e1,
        ownerId: ownerId,
        sourceUrl: sourceUrl
      });
      if (trackedMediaObjectUrl) {
        set.add(trackedMediaObjectUrl);
      }
      return trackedMediaObjectUrl;
    },
    bind(_0x3a7849) {
      if (!_0x3a7849 || typeof _0x3a7849 !== "object" || set.size === 0) {
        return _0x3a7849;
      }
      const set2 = urlsByPayload.get(_0x3a7849) || new Set();
      for (const _0x2ff346 of set) {
        set2.add(_0x2ff346);
      }
      urlsByPayload.set(_0x3a7849, set2);
      set = new Set();
      return _0x3a7849;
    },
    release() {
      return releaseUrls(set);
    }
  };
}
export function releasePayloadObjectUrlLease(_0x586917) {
  if (!_0x586917 || typeof _0x586917 !== "object") {
    return 0;
  }
  const _0x51a8b1 = urlsByPayload.get(_0x586917);
  if (!_0x51a8b1) {
    return 0;
  }
  urlsByPayload.delete(_0x586917);
  return releaseUrls(_0x51a8b1);
}
