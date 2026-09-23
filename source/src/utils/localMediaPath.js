const SAFE_LOCAL_PATH_PREFIXES = Object.freeze(["data/uploads/", "data/assets/", "output/"]);
const BLOCKED_SCHEME_RE = /^(?:blob|data|file|javascript):/i;
const HTTP_SCHEME_RE = /^https?:/i;
const ANY_SCHEME_RE = /^[a-z][a-z0-9+.-]*:/i;
const WINDOWS_ABSOLUTE_RE = /^[a-zA-Z]:\//;
const NORMALIZED_LOCAL_PATH_CACHE_LIMIT = 1024;
const normalizedLocalPathCache = new Map();
function normalizeText(_0x255bcc) {
  return String(_0x255bcc || "").trim();
}
function safeDecode(_0x49ec5e) {
  try {
    return decodeURIComponent(_0x49ec5e);
  } catch {
    return _0x49ec5e;
  }
}
function isLocalHttpUrl(_0x4dca9a) {
  const _0x5a00fd = String(_0x4dca9a?.hostname || "").toLowerCase();
  if (!_0x5a00fd) {
    return false;
  }
  if (_0x5a00fd === "localhost" || _0x5a00fd === "127.0.0.1" || _0x5a00fd === "0.0.0.0" || _0x5a00fd === "::1" || _0x5a00fd === "[::1]") {
    return true;
  }
  const text = normalizeText(globalThis.location?.origin);
  return !!text && _0x4dca9a.origin === text;
}
function extractPathCandidate(_0x46e187) {
  if (!_0x46e187 || typeof _0x46e187 !== "object" || Array.isArray(_0x46e187)) {
    return _0x46e187;
  }
  const _0x2c45db = _0x46e187.result && typeof _0x46e187.result === "object" ? _0x46e187.result : null;
  const _0x45f29b = _0x46e187.video && typeof _0x46e187.video === "object" ? _0x46e187.video : null;
  const _0x24268d = _0x46e187.audio && typeof _0x46e187.audio === "object" ? _0x46e187.audio : null;
  return _0x46e187.localPath ?? _0x46e187.path ?? _0x46e187.url ?? _0x46e187.posterLocalPath ?? _0x46e187.coverLocalPath ?? _0x46e187.thumbLocalPath ?? _0x46e187.displayLocalPath ?? _0x46e187.originalLocalPath ?? _0x46e187.waveformLocalPath ?? _0x45f29b?.localPath ?? _0x45f29b?.path ?? _0x45f29b?.url ?? _0x24268d?.localPath ?? _0x24268d?.path ?? _0x24268d?.url ?? _0x2c45db?.localPath ?? _0x2c45db?.path ?? _0x2c45db?.url ?? _0x2c45db?.posterLocalPath ?? _0x2c45db?.coverLocalPath ?? _0x2c45db?.thumbLocalPath ?? _0x2c45db?.displayLocalPath ?? _0x2c45db?.originalLocalPath ?? _0x2c45db?.waveformLocalPath ?? "";
}
function hasSafeLocalPathPrefix(_0x38df3b) {
  const _0xce63c1 = normalizeText(_0x38df3b).replace(/\\/g, "/");
  return SAFE_LOCAL_PATH_PREFIXES.some(_0x5d8275 => _0xce63c1.startsWith(_0x5d8275));
}
function getNormalizedLocalPathCacheKey(_0x1f39b8) {
  if (typeof _0x1f39b8 !== "string" || _0x1f39b8.length > 2048) {
    return null;
  }
  const _0x307afd = _0x1f39b8.trim();
  if (!_0x307afd || ANY_SCHEME_RE.test(_0x307afd)) {
    return null;
  }
  return _0x1f39b8;
}
function rememberNormalizedLocalPath(_0x2aaba9, _0x11afef) {
  if (_0x2aaba9 === null) {
    return _0x11afef;
  }
  if (normalizedLocalPathCache.size >= NORMALIZED_LOCAL_PATH_CACHE_LIMIT) {
    const value = normalizedLocalPathCache.keys().next().value;
    if (value !== undefined) {
      normalizedLocalPathCache.delete(value);
    }
  }
  normalizedLocalPathCache.set(_0x2aaba9, _0x11afef);
  return _0x11afef;
}
export function isSafeVirtualLocalPath(_0x4f8d6d) {
  const _0x35391a = normalizeText(_0x4f8d6d).replace(/\\/g, "/");
  if (!_0x35391a || BLOCKED_SCHEME_RE.test(_0x35391a) || HTTP_SCHEME_RE.test(_0x35391a)) {
    return false;
  }
  if (ANY_SCHEME_RE.test(_0x35391a) || WINDOWS_ABSOLUTE_RE.test(_0x35391a) || _0x35391a.startsWith("//")) {
    return false;
  }
  const _0x1f9119 = safeDecode(_0x35391a.split(/[?#]/, 1)[0]).replace(/^\/+/, "");
  const _0x5d5833 = _0x1f9119.split("/").filter(Boolean);
  if (_0x5d5833.some(_0x418f6f => _0x418f6f === "." || _0x418f6f === "..")) {
    return false;
  }
  return hasSafeLocalPathPrefix(_0x5d5833.join("/"));
}
export function normalizeLocalPath(_0xa6b30d) {
  const normalizedLocalPathCacheKey = getNormalizedLocalPathCacheKey(_0xa6b30d);
  if (normalizedLocalPathCacheKey !== null) {
    const _0x20b3f0 = normalizedLocalPathCache.get(normalizedLocalPathCacheKey);
    if (_0x20b3f0 !== undefined) {
      return _0x20b3f0;
    }
  }
  const pathCandidate = extractPathCandidate(_0xa6b30d);
  const text = normalizeText(pathCandidate);
  if (!text || BLOCKED_SCHEME_RE.test(text)) {
    return rememberNormalizedLocalPath(normalizedLocalPathCacheKey, "");
  }
  if (HTTP_SCHEME_RE.test(text)) {
    return urlToLocalPath(text);
  }
  if (ANY_SCHEME_RE.test(text)) {
    return rememberNormalizedLocalPath(normalizedLocalPathCacheKey, "");
  }
  let _0x5d71bb = text.replace(/\\/g, "/");
  if (WINDOWS_ABSOLUTE_RE.test(_0x5d71bb) || _0x5d71bb.startsWith("//")) {
    return rememberNormalizedLocalPath(normalizedLocalPathCacheKey, "");
  }
  _0x5d71bb = safeDecode(_0x5d71bb.split(/[?#]/, 1)[0]).replace(/^\/+/, "");
  const _0x130cc2 = [];
  for (const _0x50675b of _0x5d71bb.split("/")) {
    const _0x5646b7 = _0x50675b.trim();
    if (!_0x5646b7 || _0x5646b7 === ".") {
      continue;
    }
    if (_0x5646b7 === "..") {
      return rememberNormalizedLocalPath(normalizedLocalPathCacheKey, "");
    }
    _0x130cc2.push(_0x5646b7);
  }
  const _0x165e47 = _0x130cc2.join("/");
  return rememberNormalizedLocalPath(normalizedLocalPathCacheKey, hasSafeLocalPathPrefix(_0x165e47) ? _0x165e47 : "");
}
export function localPathToUrl(_0x37113a) {
  const localPath = normalizeLocalPath(_0x37113a);
  if (localPath) {
    return "/" + localPath;
  } else {
    return "";
  }
}
export function urlToLocalPath(_0x26b41c) {
  const text = normalizeText(_0x26b41c);
  if (!text || BLOCKED_SCHEME_RE.test(text)) {
    return "";
  }
  if (HTTP_SCHEME_RE.test(text)) {
    try {
      const uRL = new URL(text);
      if (!isLocalHttpUrl(uRL)) {
        return "";
      }
      return normalizeLocalPath(uRL.pathname);
    } catch {
      return "";
    }
  }
  return normalizeLocalPath(text);
}
export function pickResultLocalPath(_0x1b1e56) {
  return normalizeLocalPath(_0x1b1e56);
}
