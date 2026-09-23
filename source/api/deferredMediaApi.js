import { requester } from "./requester.js";
import { normalizeLocalPath } from "../src/utils/localMediaPath.js";
import { buildApiUrl } from "./apiUrl.js";
export function deferredMediaPreview(_0x6c5bc) {
  const localPath = normalizeLocalPath(_0x6c5bc?.localPath);
  if (localPath && /^data\/assets\/_(?:deferred|hosted)\//.test(localPath)) {
    return {
      localPath: localPath,
      url: buildApiUrl(localPath)
    };
  } else {
    return null;
  }
}
export function withDeferredMediaFiles(_0xecd8b8, _0xf119cc, _0x206320 = _0x3bb3ba => requester({
  url: "/api/v2/assets/resolve-files",
  provider: "local",
  method: "POST",
  headers: {
    "Content-Type": "application/json"
  },
  body: JSON.stringify({
    paths: _0x3bb3ba
  }),
  timeout: 1800000
})) {
  const set = new Set();
  const weakSet = new WeakSet();
  function _0x101744(_0x1634e1) {
    if (typeof _0x1634e1 === "string") {
      const localPath = normalizeLocalPath(_0x1634e1);
      if (localPath && /^data\/assets\/_(?:deferred|hosted)\//.test(localPath)) {
        set.add(localPath);
      }
    } else if (_0x1634e1 && typeof _0x1634e1 === "object" && (Array.isArray(_0x1634e1) || Object.getPrototypeOf(_0x1634e1) === Object.prototype) && !weakSet.has(_0x1634e1)) {
      weakSet.add(_0x1634e1);
      for (const _0x3fd9ef of Object.values(_0x1634e1)) {
        _0x101744(_0x3fd9ef);
      }
    }
  }
  _0x101744(_0xecd8b8);
  if (!set.size) {
    return _0xf119cc();
  }
  return _0x206320([...set]).then(_0x21bdb8 => {
    if (_0x21bdb8?.success === false) {
      throw new Error(_0x21bdb8.message || "读取所选素材失败，请确认房主仍在线");
    }
    return _0xf119cc();
  });
}
