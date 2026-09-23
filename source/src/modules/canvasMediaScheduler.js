import { localPathToUrl, urlToLocalPath } from "../utils/localMediaPath.js";
const DEFAULT_IMAGE_PRELOAD_CONCURRENCY = 6;
const DEFAULT_PAUSED_BYPASS_PRIORITY = 95;
const DEFAULT_IMAGE_PRELOAD_TIMEOUT_MS = 5000;
const DEFAULT_IMAGE_PRELOAD_CACHE_TTL_MS = 30000;
const DEFAULT_IMAGE_PRELOAD_REJECT_TTL_MS = 12000;
const MAX_IMAGE_PRELOAD_CACHE_ENTRIES = 512;
const MAX_IMAGE_PRELOAD_DRAWABLE_BYTES = 134217728;
const HIGH_PRIORITY_OVERFLOW_THRESHOLD = 100;
const HIGH_PRIORITY_OVERFLOW_EXTRA_SLOTS = 1;
const imagePreloadQueue = [];
const imagePreloadInflight = new Map();
const imagePreloadQueuedJobs = new Map();
const imagePreloadActiveJobs = new Map();
const imagePreloadResolvedCache = new Map();
let resolvedCacheTimer = null;
let imagePreloadDrawableEvictions = 0;
function drawableBytes(_0x2da575) {
  if (_0x2da575?.image) {
    return Math.max(0, Number(_0x2da575.naturalWidth) || 0) * Math.max(0, Number(_0x2da575.naturalHeight) || 0) * 4;
  } else {
    return 0;
  }
}
const imagePreloadRejectedCache = new Map();
const imageDisplayLoadsByKey = new Map();
const imageDisplayLoadByElement = new WeakMap();
let sharedCanvasImageElements = new WeakSet();
let imagePreloadActive = 0;
let imagePreloadSequence = 0;
let imagePreloadStarted = 0;
let imagePreloadResolved = 0;
let imagePreloadRejected = 0;
let imagePreloadDeduped = 0;
let imagePreloadCacheHits = 0;
let imagePreloadRejectCacheHits = 0;
let imagePreloadPromoted = 0;
let imagePreloadPeakActive = 0;
let imagePreloadCanceled = 0;
let imagePreloadResolvedCachePrimes = 0;
let imagePreloadPaused = false;
let imagePreloadPausedBypassPriority = DEFAULT_PAUSED_BYPASS_PRIORITY;
const imagePreloadPauseSources = new Set();
function normalizeUrl(_0x5f2cc8) {
  return String(_0x5f2cc8 || "").trim();
}
function normalizeImagePreloadKey(_0x3c281e) {
  const url = normalizeUrl(_0x3c281e);
  if (!url) {
    return "";
  }
  const _0x4dcd42 = urlToLocalPath(url);
  if (_0x4dcd42) {
    return localPathToUrl(_0x4dcd42) || url;
  } else {
    return url;
  }
}
function nowMs() {
  return Date.now();
}
function isLikelyVideoUrl(_0xa89aa7) {
  return /\.(?:mp4|mov|webm|m4v|avi|mkv)(?:[?#].*)?$/i.test(String(_0xa89aa7 || "").trim());
}
function isLikelyAudioUrl(_0x51de24) {
  return /\.(?:mp3|wav|m4a|aac|flac|ogg|opus|wma)(?:[?#].*)?$/i.test(String(_0x51de24 || "").trim());
}
function isLikelyNonImageMediaUrl(_0x31015f) {
  const _0x53224a = String(_0x31015f || "").trim();
  return isLikelyVideoUrl(_0x53224a) || isLikelyAudioUrl(_0x53224a);
}
function configureImage(_0x1de2ed, {
  fetchPriority = "auto"
} = {}) {
  if (!_0x1de2ed) {
    return;
  }
  try {
    _0x1de2ed.decoding = "async";
  } catch {}
  try {
    if ("fetchPriority" in _0x1de2ed) {
      _0x1de2ed.fetchPriority = fetchPriority;
    }
  } catch {}
}
function normalizePriority(_0x59f252) {
  const _0x116637 = Number(_0x59f252);
  if (Number.isFinite(_0x116637)) {
    return _0x116637;
  } else {
    return 0;
  }
}
function getImagePreloadConcurrency() {
  const _0x138a66 = Number(globalThis.__AIC_CANVAS_IMAGE_PRELOAD_CONCURRENCY__);
  if (Number.isFinite(_0x138a66) && _0x138a66 > 0) {
    return Math.max(1, Math.floor(_0x138a66));
  }
  return DEFAULT_IMAGE_PRELOAD_CONCURRENCY;
}
function isImagePreloadJobEligible(_0x3f1fad) {
  if (!imagePreloadPaused) {
    return true;
  }
  if (_0x3f1fad?.allowWhenPaused === true) {
    return true;
  }
  if (_0x3f1fad?.deferWhenPaused === true) {
    return false;
  }
  return normalizePriority(_0x3f1fad?.priority) >= imagePreloadPausedBypassPriority;
}
function isImagePreloadOverflowEligible(_0x22892c) {
  return _0x22892c?.allowWhenPaused === true && _0x22892c?.deferWhenPaused !== true && normalizePriority(_0x22892c?.priority) >= HIGH_PRIORITY_OVERFLOW_THRESHOLD;
}
function pickNextImagePreloadJob({
  overflowOnly = false
} = {}) {
  let _0x481f41 = -1;
  let _0x38c53f = null;
  for (let _0x1bef3f = 0; _0x1bef3f < imagePreloadQueue.length; _0x1bef3f += 1) {
    const _0x1dca37 = imagePreloadQueue[_0x1bef3f];
    if (!isImagePreloadJobEligible(_0x1dca37)) {
      continue;
    }
    if (overflowOnly && !isImagePreloadOverflowEligible(_0x1dca37)) {
      continue;
    }
    if (!_0x38c53f || _0x1dca37.priority > _0x38c53f.priority || _0x1dca37.priority === _0x38c53f.priority && _0x1dca37.sequence < _0x38c53f.sequence) {
      _0x38c53f = _0x1dca37;
      _0x481f41 = _0x1bef3f;
    }
  }
  if (_0x481f41 < 0) {
    return null;
  }
  imagePreloadQueue.splice(_0x481f41, 1);
  imagePreloadQueuedJobs.delete(jobCacheKey(_0x38c53f));
  return _0x38c53f;
}
function jobCacheKey(_0x51a5c1) {
  return _0x51a5c1?.cacheKey || _0x51a5c1?.url || "";
}
function summarizeImagePreloadJob(_0x4bff05) {
  if (!_0x4bff05) {
    return null;
  }
  return {
    url: String(_0x4bff05.url || ""),
    cacheKey: String(_0x4bff05.cacheKey || ""),
    scope: String(_0x4bff05.scope || ""),
    priority: normalizePriority(_0x4bff05.priority),
    fetchPriority: String(_0x4bff05.fetchPriority || "auto"),
    allowWhenPaused: _0x4bff05.allowWhenPaused === true,
    deferWhenPaused: _0x4bff05.deferWhenPaused === true,
    decode: _0x4bff05.decode === true,
    sequence: Number(_0x4bff05.sequence || 0)
  };
}
function cancelQueuedImagePreloadJob(_0x5ce45f, _0x1c724a = "canceled") {
  const _0x554698 = jobCacheKey(_0x5ce45f);
  if (!_0x5ce45f || !imagePreloadQueuedJobs.has(_0x554698)) {
    return false;
  }
  imagePreloadQueuedJobs.delete(_0x554698);
  if (imagePreloadInflight.get(_0x554698) === _0x5ce45f.promise) {
    imagePreloadInflight.delete(_0x554698);
  }
  imagePreloadCanceled += 1;
  try {
    _0x5ce45f.reject(new Error("Image preload " + _0x1c724a));
  } catch {}
  return true;
}
function shouldCancelImagePreloadJob(_0x5cfc8e, {
  scope: _0x437efa,
  hasPriorityLimit: _0x2f56e3,
  priorityLimit: _0x4e90fa
}) {
  if (!_0x5cfc8e) {
    return false;
  }
  if (_0x437efa && _0x5cfc8e.scope !== _0x437efa) {
    return false;
  }
  if (_0x2f56e3 && normalizePriority(_0x5cfc8e.priority) >= _0x4e90fa) {
    return false;
  }
  return true;
}
export function cancelQueuedCanvasImagePreloads({
  scope = "",
  belowPriority = null,
  reason = "canceled",
  includeActive = false
} = {}) {
  const _0x1312a5 = String(scope || "").trim();
  const _0x51267e = Number(belowPriority);
  const isFinite = belowPriority !== null && belowPriority !== undefined && Number.isFinite(_0x51267e);
  let _0x25fa10 = 0;
  for (let _0x29ff49 = imagePreloadQueue.length - 1; _0x29ff49 >= 0; _0x29ff49 -= 1) {
    const _0x22b92c = imagePreloadQueue[_0x29ff49];
    if (!shouldCancelImagePreloadJob(_0x22b92c, {
      scope: _0x1312a5,
      hasPriorityLimit: isFinite,
      priorityLimit: _0x51267e
    })) {
      continue;
    }
    imagePreloadQueue.splice(_0x29ff49, 1);
    if (cancelQueuedImagePreloadJob(_0x22b92c, reason)) {
      _0x25fa10 += 1;
    }
  }
  if (includeActive === true) {
    const _0x15c3d9 = Array.from(imagePreloadActiveJobs.values());
    for (const _0x2b06ce of _0x15c3d9) {
      if (!shouldCancelImagePreloadJob(_0x2b06ce, {
        scope: _0x1312a5,
        hasPriorityLimit: isFinite,
        priorityLimit: _0x51267e
      })) {
        continue;
      }
      if (typeof _0x2b06ce.cancelActive === "function" && _0x2b06ce.cancelActive(reason)) {
        _0x25fa10 += 1;
      }
    }
  }
  return _0x25fa10;
}
export function setCanvasMediaSchedulerPaused(_0x4fe64a, _0x3ef234 = {}) {
  const _0x52ae0b = _0x4fe64a === true;
  const _0x26ae59 = String(_0x3ef234.source || "default").trim() || "default";
  if (_0x52ae0b) {
    imagePreloadPauseSources.add(_0x26ae59);
  } else {
    imagePreloadPauseSources.delete(_0x26ae59);
  }
  imagePreloadPaused = imagePreloadPauseSources.size > 0;
  if (Number.isFinite(Number(_0x3ef234.bypassPriority))) {
    imagePreloadPausedBypassPriority = Number(_0x3ef234.bypassPriority);
  }
  if (!imagePreloadPaused) {
    pumpImagePreloadQueue();
  }
}
function promoteQueuedImagePreloadJob(_0x1fa450, _0x23cdf8 = {}) {
  const _0x555bfb = imagePreloadQueuedJobs.get(normalizeImagePreloadKey(_0x1fa450));
  if (!_0x555bfb) {
    return false;
  }
  const priority = normalizePriority(_0x23cdf8.priority);
  let _0x101c65 = false;
  if (priority > _0x555bfb.priority) {
    _0x555bfb.priority = priority;
    _0x101c65 = true;
  }
  if (_0x23cdf8.fetchPriority === "high" && _0x555bfb.fetchPriority !== "high") {
    _0x555bfb.fetchPriority = "high";
    _0x101c65 = true;
  }
  if (_0x101c65) {
    imagePreloadPromoted += 1;
  }
  return _0x101c65;
}
function pruneResolvedImagePreloadCache(_0x3b9d67 = nowMs()) {
  clearTimeout(resolvedCacheTimer);
  resolvedCacheTimer = null;
  for (const [_0x29af17, _0x623189] of imagePreloadResolvedCache) {
    if (!_0x623189 || Number(_0x623189.expiresAt || 0) <= _0x3b9d67) {
      imagePreloadResolvedCache.delete(_0x29af17);
    }
  }
  while (imagePreloadResolvedCache.size > MAX_IMAGE_PRELOAD_CACHE_ENTRIES) {
    const value = imagePreloadResolvedCache.keys().next().value;
    if (!value) {
      break;
    }
    imagePreloadResolvedCache.delete(value);
  }
  let _0x85bbb3 = Array.from(imagePreloadResolvedCache.values()).reduce((_0x5e706d, _0x5c0e04) => _0x5e706d + drawableBytes(_0x5c0e04.value), 0);
  for (const _0x45a51d of imagePreloadResolvedCache.values()) {
    if (_0x85bbb3 <= MAX_IMAGE_PRELOAD_DRAWABLE_BYTES) {
      break;
    }
    const _0x1da7c0 = drawableBytes(_0x45a51d.value);
    if (!_0x1da7c0) {
      continue;
    }
    _0x85bbb3 -= _0x1da7c0;
    _0x45a51d.value = {
      ..._0x45a51d.value,
      image: null
    };
    imagePreloadDrawableEvictions++;
  }
  if (imagePreloadResolvedCache.size) {
    const _0x599f09 = Math.min(...Array.from(imagePreloadResolvedCache.values(), _0x20d103 => _0x20d103.expiresAt));
    resolvedCacheTimer = setTimeout(() => pruneResolvedImagePreloadCache(), Math.max(1, _0x599f09 - _0x3b9d67));
    resolvedCacheTimer?.unref?.();
  }
}
function pruneRejectedImagePreloadCache(_0x1b4eb7 = nowMs()) {
  for (const [_0x16ec56, _0x4099f5] of imagePreloadRejectedCache) {
    if (!_0x4099f5 || Number(_0x4099f5.expiresAt || 0) <= _0x1b4eb7) {
      imagePreloadRejectedCache.delete(_0x16ec56);
    }
  }
  while (imagePreloadRejectedCache.size > MAX_IMAGE_PRELOAD_CACHE_ENTRIES) {
    const value = imagePreloadRejectedCache.keys().next().value;
    if (!value) {
      break;
    }
    imagePreloadRejectedCache.delete(value);
  }
}
function getResolvedImagePreloadCacheHit(_0x3b25c4, _0x316a30 = {}) {
  const imagePreloadKey = normalizeImagePreloadKey(_0x3b25c4);
  if (!imagePreloadKey) {
    return null;
  }
  const _0x4ea9bf = Number.isFinite(Number(_0x316a30.ttlMs)) ? Math.max(0, Number(_0x316a30.ttlMs)) : DEFAULT_IMAGE_PRELOAD_CACHE_TTL_MS;
  if (_0x4ea9bf <= 0) {
    return null;
  }
  const _0x10d47a = imagePreloadResolvedCache.get(imagePreloadKey);
  if (!_0x10d47a) {
    return null;
  }
  const _0x3a6e7f = nowMs();
  if (Number(_0x10d47a.expiresAt || 0) <= _0x3a6e7f) {
    imagePreloadResolvedCache.delete(imagePreloadKey);
    return null;
  }
  imagePreloadResolvedCache.delete(imagePreloadKey);
  imagePreloadResolvedCache.set(imagePreloadKey, _0x10d47a);
  return _0x10d47a.value || null;
}
function getRejectedImagePreloadCacheHit(_0x1a247b, _0x16d666 = {}) {
  const imagePreloadKey = normalizeImagePreloadKey(_0x1a247b);
  if (!imagePreloadKey) {
    return null;
  }
  const _0x350bff = Number.isFinite(Number(_0x16d666.rejectTtlMs)) ? Math.max(0, Number(_0x16d666.rejectTtlMs)) : DEFAULT_IMAGE_PRELOAD_REJECT_TTL_MS;
  if (_0x350bff <= 0) {
    return null;
  }
  const _0x451fd3 = imagePreloadRejectedCache.get(imagePreloadKey);
  if (!_0x451fd3) {
    return null;
  }
  const _0x501b2b = nowMs();
  if (Number(_0x451fd3.expiresAt || 0) <= _0x501b2b) {
    imagePreloadRejectedCache.delete(imagePreloadKey);
    return null;
  }
  return _0x451fd3.error || new Error("Image preload recently failed");
}
function rememberResolvedImagePreload(_0x2368e7, _0x370ade, _0x2a27a9 = {}) {
  const imagePreloadKey = normalizeImagePreloadKey(_0x2368e7);
  if (!imagePreloadKey || !_0x370ade) {
    return;
  }
  const _0x3477a1 = Number.isFinite(Number(_0x2a27a9.cacheTtlMs)) ? Math.max(0, Number(_0x2a27a9.cacheTtlMs)) : DEFAULT_IMAGE_PRELOAD_CACHE_TTL_MS;
  if (_0x3477a1 <= 0) {
    return;
  }
  const _0x12d32a = nowMs();
  imagePreloadRejectedCache.delete(imagePreloadKey);
  imagePreloadResolvedCache.delete(imagePreloadKey);
  imagePreloadResolvedCache.set(imagePreloadKey, {
    expiresAt: _0x12d32a + _0x3477a1,
    value: _0x370ade
  });
  pruneResolvedImagePreloadCache(_0x12d32a);
}
function rememberRejectedImagePreload(_0x253d6a, _0x8a0bd1, _0x4160c2 = {}) {
  const imagePreloadKey = normalizeImagePreloadKey(_0x253d6a);
  if (!imagePreloadKey) {
    return;
  }
  const _0x1d381b = Number.isFinite(Number(_0x4160c2.rejectTtlMs)) ? Math.max(0, Number(_0x4160c2.rejectTtlMs)) : DEFAULT_IMAGE_PRELOAD_REJECT_TTL_MS;
  if (_0x1d381b <= 0) {
    return;
  }
  const _0x31bc35 = nowMs();
  imagePreloadRejectedCache.delete(imagePreloadKey);
  imagePreloadRejectedCache.set(imagePreloadKey, {
    expiresAt: _0x31bc35 + _0x1d381b,
    error: _0x8a0bd1 instanceof Error ? _0x8a0bd1 : new Error("Image preload failed")
  });
  pruneRejectedImagePreloadCache(_0x31bc35);
}
function pumpImagePreloadQueue() {
  const imagePreloadConcurrency = getImagePreloadConcurrency();
  const _0x5f4164 = imagePreloadConcurrency + HIGH_PRIORITY_OVERFLOW_EXTRA_SLOTS;
  while (imagePreloadActive < _0x5f4164 && imagePreloadQueue.length > 0) {
    const _0x10d3f4 = imagePreloadActive >= imagePreloadConcurrency;
    const nextImagePreloadJob = pickNextImagePreloadJob({
      overflowOnly: _0x10d3f4
    });
    if (!nextImagePreloadJob) {
      return;
    }
    imagePreloadActive += 1;
    imagePreloadStarted += 1;
    imagePreloadPeakActive = Math.max(imagePreloadPeakActive, imagePreloadActive);
    const _0x91b748 = jobCacheKey(nextImagePreloadJob);
    imagePreloadActiveJobs.set(_0x91b748, nextImagePreloadJob);
    let _0x2f4496 = false;
    let _0x5dedc8 = null;
    const _0x4de3ff = () => {
      if (_0x5dedc8 === null || typeof clearTimeout !== "function") {
        return;
      }
      clearTimeout(_0x5dedc8);
      _0x5dedc8 = null;
    };
    const _0xb174 = (_0x2bc13c, _0x38c39c) => {
      if (_0x2f4496) {
        return;
      }
      _0x2f4496 = true;
      _0x4de3ff();
      if (imagePreloadActiveJobs.get(_0x91b748) === nextImagePreloadJob) {
        imagePreloadActiveJobs.delete(_0x91b748);
      }
      imagePreloadActive = Math.max(0, imagePreloadActive - 1);
      _0x2bc13c(_0x38c39c);
      pumpImagePreloadQueue();
    };
    const _0xa7dad6 = _0x115a4f => {
      if (_0x2f4496) {
        return;
      }
      imagePreloadResolved += 1;
      rememberResolvedImagePreload(nextImagePreloadJob.url, _0x115a4f, nextImagePreloadJob);
      _0xb174(nextImagePreloadJob.resolve, _0x115a4f);
    };
    const _0x1a5be9 = _0x477af2 => {
      if (_0x2f4496) {
        return;
      }
      imagePreloadRejected += 1;
      rememberRejectedImagePreload(nextImagePreloadJob.url, _0x477af2, nextImagePreloadJob);
      _0xb174(nextImagePreloadJob.reject, _0x477af2);
    };
    try {
      const image = new Image();
      const _0x44504b = () => {
        try {
          image.onload = null;
          image.onerror = null;
          image.src = "";
        } catch {}
      };
      if (typeof setTimeout === "function") {
        _0x5dedc8 = setTimeout(() => {
          _0x44504b();
          _0x1a5be9(new Error("Image preload timed out"));
        }, DEFAULT_IMAGE_PRELOAD_TIMEOUT_MS);
      }
      configureImage(image, {
        fetchPriority: nextImagePreloadJob.fetchPriority
      });
      nextImagePreloadJob.cancelActive = (_0x3fd2c8 = "canceled") => {
        if (_0x2f4496) {
          return false;
        }
        imagePreloadCanceled += 1;
        _0x44504b();
        if (imagePreloadInflight.get(_0x91b748) === nextImagePreloadJob.promise) {
          imagePreloadInflight.delete(_0x91b748);
        }
        _0xb174(nextImagePreloadJob.reject, new Error("Image preload " + _0x3fd2c8));
        return true;
      };
      image.onload = () => {
        if (nextImagePreloadJob.decode === true && typeof image.decode === "function") {
          return;
        }
        _0xa7dad6({
          image: image,
          naturalWidth: image.naturalWidth || 0,
          naturalHeight: image.naturalHeight || 0,
          decoded: false
        });
      };
      image.onerror = () => {
        _0x1a5be9(new Error("Image preload failed"));
      };
      image.src = nextImagePreloadJob.url;
      if (nextImagePreloadJob.decode === true && typeof image.decode === "function") {
        image.decode().then(() => {
          _0xa7dad6({
            image: image,
            naturalWidth: image.naturalWidth || 0,
            naturalHeight: image.naturalHeight || 0,
            decoded: true
          });
        }, _0x31435f => {
          _0x1a5be9(_0x31435f || new Error("Image decode failed"));
        });
      }
    } catch (error_4ee80d) {
      _0x1a5be9(error_4ee80d);
    }
  }
}
export function preloadCanvasImage(_0x322054, _0x98e6cb = {}) {
  const url = normalizeUrl(_0x322054);
  if (!url) {
    return Promise.reject(new Error("Image source is empty"));
  }
  if (isLikelyNonImageMediaUrl(url)) {
    return Promise.reject(new Error("Image preload skipped non-image media source"));
  }
  if (_0x98e6cb.revalidate !== true) {
    const resolvedImagePreloadCacheHit = getResolvedImagePreloadCacheHit(url, {
      ttlMs: _0x98e6cb.cacheTtlMs
    });
    if (resolvedImagePreloadCacheHit && (_0x98e6cb.requireImage !== true || resolvedImagePreloadCacheHit.image)) {
      if (_0x98e6cb.decode !== true || resolvedImagePreloadCacheHit.decoded === true) {
        imagePreloadCacheHits += 1;
        return Promise.resolve(resolvedImagePreloadCacheHit);
      }
      if (typeof resolvedImagePreloadCacheHit.image?.decode === "function") {
        imagePreloadCacheHits += 1;
        return resolvedImagePreloadCacheHit.image.decode().then(() => {
          const _0x28a655 = {
            ...resolvedImagePreloadCacheHit,
            decoded: true
          };
          rememberResolvedImagePreload(url, _0x28a655, _0x98e6cb);
          return _0x28a655;
        });
      }
      if (resolvedImagePreloadCacheHit.image) {
        imagePreloadCacheHits += 1;
        return Promise.resolve(resolvedImagePreloadCacheHit);
      }
    }
    const rejectedImagePreloadCacheHit = getRejectedImagePreloadCacheHit(url, {
      rejectTtlMs: _0x98e6cb.rejectTtlMs
    });
    if (rejectedImagePreloadCacheHit) {
      imagePreloadRejectCacheHits += 1;
      return Promise.reject(rejectedImagePreloadCacheHit);
    }
  }
  const imagePreloadKey = normalizeImagePreloadKey(url);
  const _0x33b205 = imagePreloadInflight.get(imagePreloadKey);
  if (_0x33b205) {
    imagePreloadDeduped += 1;
    if (promoteQueuedImagePreloadJob(url, _0x98e6cb)) {
      pumpImagePreloadQueue();
    }
    if (_0x98e6cb.decode === true) {
      return _0x33b205.then(_0x242628 => {
        if (_0x242628?.decoded === true) {
          return _0x242628;
        }
        if (typeof _0x242628?.image?.decode === "function") {
          return _0x242628.image.decode().then(() => {
            const _0x350005 = {
              ..._0x242628,
              decoded: true
            };
            rememberResolvedImagePreload(url, _0x350005, _0x98e6cb);
            return _0x350005;
          });
        }
        if (_0x242628?.image) {
          return _0x242628;
        }
        return preloadCanvasImage(url, {
          ..._0x98e6cb,
          revalidate: true
        });
      });
    }
    return _0x33b205;
  }
  let _0x26719c = null;
  const promise = new Promise((_0x1e123c, _0x41077d) => {
    _0x26719c = {
      url: url,
      cacheKey: imagePreloadKey,
      resolve: _0x1e123c,
      reject: _0x41077d,
      promise: null,
      priority: normalizePriority(_0x98e6cb.priority),
      fetchPriority: _0x98e6cb.fetchPriority === "high" ? "high" : "auto",
      scope: String(_0x98e6cb.scope || "").trim(),
      allowWhenPaused: _0x98e6cb.allowWhenPaused === true,
      deferWhenPaused: _0x98e6cb.deferWhenPaused === true,
      cacheTtlMs: Number.isFinite(Number(_0x98e6cb.cacheTtlMs)) ? Number(_0x98e6cb.cacheTtlMs) : DEFAULT_IMAGE_PRELOAD_CACHE_TTL_MS,
      rejectTtlMs: Number.isFinite(Number(_0x98e6cb.rejectTtlMs)) ? Number(_0x98e6cb.rejectTtlMs) : DEFAULT_IMAGE_PRELOAD_REJECT_TTL_MS,
      decode: _0x98e6cb.decode === true,
      sequence: imagePreloadSequence++
    };
  });
  const _0x66b6c8 = promise.finally(() => {
    if (imagePreloadInflight.get(imagePreloadKey) === _0x66b6c8) {
      imagePreloadInflight.delete(imagePreloadKey);
    }
  });
  _0x26719c.promise = _0x66b6c8;
  imagePreloadQueue.push(_0x26719c);
  imagePreloadQueuedJobs.set(imagePreloadKey, _0x26719c);
  imagePreloadInflight.set(imagePreloadKey, _0x66b6c8);
  pumpImagePreloadQueue();
  return _0x66b6c8;
}
export function rememberCanvasImagePreloadResolved(_0x427c66, _0x4f2945 = {}, _0x29e862 = {}) {
  const url = normalizeUrl(_0x427c66);
  if (!url || isLikelyNonImageMediaUrl(url)) {
    return false;
  }
  const _0x479700 = _0x29e862.retainImage === true ? _0x4f2945?.image || null : null;
  if (_0x479700) {
    sharedCanvasImageElements.add(_0x479700);
  }
  const _0xa6e92e = Math.max(0, Math.round(Number(_0x4f2945?.naturalWidth || _0x479700?.naturalWidth || _0x479700?.width || 0) || 0));
  const _0x34000b = Math.max(0, Math.round(Number(_0x4f2945?.naturalHeight || _0x479700?.naturalHeight || _0x479700?.height || 0) || 0));
  rememberResolvedImagePreload(url, {
    image: _0x479700,
    naturalWidth: _0xa6e92e,
    naturalHeight: _0x34000b,
    decoded: _0x4f2945?.decoded === true || _0x29e862.decoded === true
  }, _0x29e862);
  imagePreloadResolvedCachePrimes += 1;
  return true;
}
function finishTrackedCanvasImageDisplayLoad(element_aa6cb9) {
  const _0x25d05c = imageDisplayLoadByElement.get(element_aa6cb9);
  if (!_0x25d05c) {
    return false;
  }
  imageDisplayLoadByElement.delete(element_aa6cb9);
  _0x25d05c.images.delete(element_aa6cb9);
  if (_0x25d05c.images.size === 0) {
    imageDisplayLoadsByKey.delete(_0x25d05c.cacheKey);
  }
  element_aa6cb9.removeEventListener?.("load", _0x25d05c.onLoad);
  element_aa6cb9.removeEventListener?.("error", _0x25d05c.onError);
  return true;
}
export function trackCanvasImageDisplayLoad(_0x478ae9, element_4ef789) {
  const imagePreloadKey = normalizeImagePreloadKey(_0x478ae9);
  if (!imagePreloadKey || !element_4ef789) {
    return false;
  }
  const _0x4919cf = imageDisplayLoadByElement.get(element_4ef789);
  if (_0x4919cf?.cacheKey === imagePreloadKey) {
    return true;
  }
  if (_0x4919cf) {
    finishTrackedCanvasImageDisplayLoad(element_4ef789);
  }
  let _0x3556a8 = imageDisplayLoadsByKey.get(imagePreloadKey);
  if (!_0x3556a8) {
    _0x3556a8 = new Set();
    imageDisplayLoadsByKey.set(imagePreloadKey, _0x3556a8);
  }
  const _0x33f868 = {
    cacheKey: imagePreloadKey,
    images: _0x3556a8,
    onLoad: () => finishTrackedCanvasImageDisplayLoad(element_4ef789),
    onError: () => finishTrackedCanvasImageDisplayLoad(element_4ef789)
  };
  _0x3556a8.add(element_4ef789);
  imageDisplayLoadByElement.set(element_4ef789, _0x33f868);
  element_4ef789.addEventListener?.("load", _0x33f868.onLoad, {
    once: true
  });
  element_4ef789.addEventListener?.("error", _0x33f868.onError, {
    once: true
  });
  return true;
}
export function forgetCanvasImageDisplayLoad(_0x2c2c63) {
  return finishTrackedCanvasImageDisplayLoad(_0x2c2c63);
}
export function isCanvasImageDisplayLoadPending(_0x18ce38) {
  const imagePreloadKey = normalizeImagePreloadKey(_0x18ce38);
  return !!imagePreloadKey && (imageDisplayLoadsByKey.get(imagePreloadKey)?.size || 0) > 0;
}
export function isCanvasImageDisplayLoadTracked(_0x5b21c3) {
  return !!_0x5b21c3 && imageDisplayLoadByElement.has(_0x5b21c3);
}
export function isCanvasImagePreloadSharedImage(_0x1b018f) {
  return !!_0x1b018f && sharedCanvasImageElements.has(_0x1b018f);
}
export function isCanvasImagePreloadRecentlyResolved(_0x437800, _0x58fcea = {}) {
  const resolvedImagePreloadCacheHit = getResolvedImagePreloadCacheHit(_0x437800, _0x58fcea);
  return !!resolvedImagePreloadCacheHit && (_0x58fcea.requireImage !== true || !!resolvedImagePreloadCacheHit.image);
}
export function isCanvasImagePreloadPending(_0xda3ebc) {
  const imagePreloadKey = normalizeImagePreloadKey(_0xda3ebc);
  if (!imagePreloadKey) {
    return false;
  }
  return imagePreloadActiveJobs.has(imagePreloadKey) || imagePreloadQueuedJobs.has(imagePreloadKey);
}
export function isCanvasImagePreloadCoolingDown(_0x5a3ce9, _0x5c9a83 = {}) {
  return !!getRejectedImagePreloadCacheHit(_0x5a3ce9, {
    rejectTtlMs: _0x5c9a83.rejectTtlMs
  });
}
export function getCanvasMediaSchedulerStats() {
  const _0x552518 = Array.from(imagePreloadActiveJobs.values()).map(summarizeImagePreloadJob).filter(Boolean).slice(0, 24);
  const _0x27f56e = imagePreloadQueue.map(summarizeImagePreloadJob).filter(Boolean).slice(0, 24);
  return {
    imagePreloadActive: imagePreloadActive,
    imagePreloadQueued: imagePreloadQueue.length,
    imagePreloadInflight: imagePreloadInflight.size,
    imagePreloadConcurrency: getImagePreloadConcurrency(),
    imagePreloadStarted: imagePreloadStarted,
    imagePreloadResolved: imagePreloadResolved,
    imagePreloadRejected: imagePreloadRejected,
    imagePreloadDeduped: imagePreloadDeduped,
    imagePreloadCacheHits: imagePreloadCacheHits,
    imagePreloadRejectCacheHits: imagePreloadRejectCacheHits,
    imagePreloadResolvedCacheSize: imagePreloadResolvedCache.size,
    imagePreloadDrawableEstimatedBytes: Array.from(imagePreloadResolvedCache.values()).reduce((_0x15e107, _0x2d7e71) => _0x15e107 + drawableBytes(_0x2d7e71.value), 0),
    imagePreloadDrawableEvictions: imagePreloadDrawableEvictions,
    imagePreloadRejectedCacheSize: imagePreloadRejectedCache.size,
    imagePreloadPromoted: imagePreloadPromoted,
    imagePreloadPeakActive: imagePreloadPeakActive,
    imagePreloadCanceled: imagePreloadCanceled,
    imagePreloadResolvedCachePrimes: imagePreloadResolvedCachePrimes,
    imagePreloadPaused: imagePreloadPaused,
    imagePreloadPausedBypassPriority: imagePreloadPausedBypassPriority,
    imagePreloadPauseSourceCount: imagePreloadPauseSources.size,
    imageDisplayLoadPending: Array.from(imageDisplayLoadsByKey.values()).reduce((_0x5ca8dd, _0x3a0046) => _0x5ca8dd + _0x3a0046.size, 0),
    imagePreloadActiveJobSamples: _0x552518,
    imagePreloadQueuedJobSamples: _0x27f56e
  };
}
export function resetCanvasMediaSchedulerForTests() {
  clearTimeout(resolvedCacheTimer);
  resolvedCacheTimer = null;
  imagePreloadDrawableEvictions = 0;
  imagePreloadQueue.length = 0;
  imagePreloadInflight.clear();
  imagePreloadQueuedJobs.clear();
  imagePreloadActiveJobs.clear();
  imagePreloadResolvedCache.clear();
  imagePreloadRejectedCache.clear();
  imageDisplayLoadsByKey.clear();
  sharedCanvasImageElements = new WeakSet();
  imagePreloadActive = 0;
  imagePreloadSequence = 0;
  imagePreloadStarted = 0;
  imagePreloadResolved = 0;
  imagePreloadRejected = 0;
  imagePreloadDeduped = 0;
  imagePreloadCacheHits = 0;
  imagePreloadRejectCacheHits = 0;
  imagePreloadPromoted = 0;
  imagePreloadPeakActive = 0;
  imagePreloadCanceled = 0;
  imagePreloadResolvedCachePrimes = 0;
  imagePreloadPaused = false;
  imagePreloadPauseSources.clear();
  imagePreloadPausedBypassPriority = DEFAULT_PAUSED_BYPASS_PRIORITY;
}
