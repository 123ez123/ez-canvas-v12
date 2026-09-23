import { fetchLocalMediaPlaybackBlob } from "../../api/localMediaPlaybackApi.js";
import { createTrackedMediaObjectUrl, revokeTrackedMediaObjectUrl } from "./mediaObjectUrlRegistry.js";
const LOCAL_VIDEO_PLAYBACK_MAX_BYTES = 67108864;
const LOCAL_VIDEO_PLAYBACK_TOTAL_BYTES = 268435456;
const LOCAL_VIDEO_PLAYBACK_MAX_REQUEST_BYTES = 134217728;
const LOCAL_VIDEO_WARMUP_MAX_BYTES = 8388608;
const LOCAL_VIDEO_WARMUP_TOTAL_BYTES = 25165824;
const LOCAL_VIDEO_WARMUP_TTL_MS = 15000;
const LOCAL_VIDEO_PLAYBACK_TIMEOUT_MS = 1500;
const LOCAL_VIDEO_PLAYBACK_MAX_REQUEST_TIMEOUT_MS = 15000;
const LOCAL_VIDEO_PLAYBACK_CONCURRENCY = 2;
const LOCAL_VIDEO_PATH_RE = /^\/(?:output|data\/assets|data\/uploads)\//i;
const entriesBySource = new Map();
const sourceByOwner = new Map();
const sourcesByWarmupScope = new Map();
const warmupBypassUntilBySource = new Map();
let queuedEntries = [];
let activeFetchCount = 0;
function resolveCanonicalLocalSource(_0x4ead17) {
  const _0x253d35 = String(_0x4ead17 || "").trim();
  const location = globalThis.location || globalThis.window?.location;
  const _0x17eba7 = String(location?.href || "").trim();
  const _0x69c436 = String(location?.origin || "").trim();
  if (!_0x253d35 || !_0x17eba7 || !_0x69c436 || _0x69c436 === "null") {
    return "";
  }
  try {
    const uRL = new URL(_0x253d35, _0x17eba7);
    if (uRL.origin !== _0x69c436 || uRL.username || uRL.password || !LOCAL_VIDEO_PATH_RE.test(uRL.pathname)) {
      return "";
    }
    uRL.hash = "";
    return uRL.href;
  } catch {
    return "";
  }
}
function isWarmupBypassed(_0xc7f31f) {
  const _0x47fdc9 = Number(warmupBypassUntilBySource.get(_0xc7f31f) || 0);
  if (!(_0x47fdc9 > Date.now())) {
    warmupBypassUntilBySource.delete(_0xc7f31f);
    return false;
  }
  return true;
}
function hasReferences(_0x1bbf98) {
  return _0x1bbf98.ownerRefs.size > 0 || _0x1bbf98.warmupRefs.size > 0 || _0x1bbf98.handoffRetained === true;
}
function clearWarmupExpiry(_0x1a6f1d) {
  if (_0x1a6f1d?.warmupExpiryTimer == null) {
    return;
  }
  clearTimeout(_0x1a6f1d.warmupExpiryTimer);
  _0x1a6f1d.warmupExpiryTimer = null;
}
function getWarmupBlobBytes(_0x3d720a = null) {
  let _0x5077d7 = 0;
  for (const response_40a828 of entriesBySource.values()) {
    if (response_40a828 === _0x3d720a || !response_40a828.blob || response_40a828.ownerRefs.size > 0) {
      continue;
    }
    _0x5077d7 += Number(response_40a828.blob.size || 0);
  }
  return _0x5077d7;
}
function expireWarmupEntry(_0x4c6de8) {
  clearWarmupExpiry(_0x4c6de8);
  if (!_0x4c6de8 || _0x4c6de8.ownerRefs.size > 0) {
    return;
  }
  for (const _0x118581 of _0x4c6de8.warmupRefs) {
    const _0x443726 = sourcesByWarmupScope.get(_0x118581);
    _0x443726?.delete(_0x4c6de8.sourceUrl);
    if (_0x443726?.size === 0) {
      sourcesByWarmupScope.delete(_0x118581);
    }
  }
  _0x4c6de8.warmupRefs.clear();
  _0x4c6de8.handoffRetained = false;
  removeEntryIfUnreferenced(_0x4c6de8);
}
function scheduleWarmupExpiry(_0x4a1125) {
  clearWarmupExpiry(_0x4a1125);
  if (!_0x4a1125 || _0x4a1125.ownerRefs.size > 0) {
    return;
  }
  _0x4a1125.warmupExpiryTimer = setTimeout(() => expireWarmupEntry(_0x4a1125), LOCAL_VIDEO_WARMUP_TTL_MS);
  _0x4a1125.warmupExpiryTimer?.unref?.();
}
function evictWarmupBlobsForBudget(_0x6dd77e, _0x214d8c = null) {
  let warmupBlobBytes = getWarmupBlobBytes(_0x214d8c);
  if (warmupBlobBytes + _0x6dd77e <= LOCAL_VIDEO_WARMUP_TOTAL_BYTES) {
    return true;
  }
  const _0x2ded7f = Array.from(entriesBySource.values()).filter(response_2c6118 => response_2c6118 !== _0x214d8c && response_2c6118.blob && response_2c6118.ownerRefs.size === 0).sort((_0x41a84e, _0x117d00) => Number(_0x41a84e.blobReadyAt || 0) - Number(_0x117d00.blobReadyAt || 0));
  for (const response_1dc0a of _0x2ded7f) {
    const _0x87824e = Number(response_1dc0a.blob?.size || 0);
    expireWarmupEntry(response_1dc0a);
    warmupBlobBytes = Math.max(0, warmupBlobBytes - _0x87824e);
    if (warmupBlobBytes + _0x6dd77e <= LOCAL_VIDEO_WARMUP_TOTAL_BYTES) {
      return true;
    }
  }
  return warmupBlobBytes + _0x6dd77e <= LOCAL_VIDEO_WARMUP_TOTAL_BYTES;
}
function settleEntry(_0x5cfe8f, _0x4c8c2f = "") {
  if (_0x5cfe8f.settled) {
    return;
  }
  _0x5cfe8f.settled = true;
  _0x5cfe8f.resolvePromise(_0x4c8c2f);
}
function createPlaybackResult(_0x556b24, _0x1e76aa = "", _0x21c7bc = 0) {
  return {
    status: String(_0x556b24 || "failed"),
    playbackUrl: String(_0x1e76aa || ""),
    httpStatus: Number(_0x21c7bc || 0)
  };
}
function disposeEntry(response_39db9f) {
  if (!response_39db9f || response_39db9f.disposed) {
    return;
  }
  response_39db9f.disposed = true;
  clearWarmupExpiry(response_39db9f);
  response_39db9f.controller.abort();
  response_39db9f.queued = false;
  if (response_39db9f.objectUrl) {
    revokeTrackedMediaObjectUrl(response_39db9f.objectUrl);
    response_39db9f.objectUrl = "";
  }
  response_39db9f.blob = null;
  settleEntry(response_39db9f, "");
}
function syncEntryObjectUrl(response_23fb95) {
  if (!response_23fb95 || response_23fb95.disposed) {
    return "";
  }
  if (response_23fb95.ownerRefs.size === 0) {
    if (response_23fb95.objectUrl) {
      revokeTrackedMediaObjectUrl(response_23fb95.objectUrl);
      response_23fb95.objectUrl = "";
    }
    if (response_23fb95.blob && (response_23fb95.blob.size > LOCAL_VIDEO_WARMUP_MAX_BYTES || !evictWarmupBlobsForBudget(response_23fb95.blob.size, response_23fb95))) {
      expireWarmupEntry(response_23fb95);
      return "";
    }
    scheduleWarmupExpiry(response_23fb95);
    return "";
  }
  response_23fb95.handoffRetained = false;
  clearWarmupExpiry(response_23fb95);
  if (!response_23fb95.objectUrl && response_23fb95.blob) {
    response_23fb95.objectUrl = createTrackedMediaObjectUrl(response_23fb95.blob, {
      kind: "video",
      ownerId: response_23fb95.firstOwnerId,
      sourceUrl: response_23fb95.sourceUrl
    });
  }
  return response_23fb95.objectUrl;
}
function removeEntryIfUnreferenced(_0x411b17) {
  if (!_0x411b17 || hasReferences(_0x411b17)) {
    return false;
  }
  if (entriesBySource.get(_0x411b17.sourceUrl) === _0x411b17) {
    entriesBySource.delete(_0x411b17.sourceUrl);
  }
  disposeEntry(_0x411b17);
  return true;
}
function createEntry(_0xacebb2, _0x156aea = "") {
  let _0x229d78;
  const promise = new Promise(_0x1564dd => {
    _0x229d78 = _0x1564dd;
  });
  const _0x236e1a = {
    sourceUrl: _0xacebb2,
    firstOwnerId: String(_0x156aea || ""),
    playbackMaxBytes: LOCAL_VIDEO_PLAYBACK_MAX_BYTES,
    playbackTimeoutMs: LOCAL_VIDEO_PLAYBACK_TIMEOUT_MS,
    ownerRefs: new Set(),
    warmupRefs: new Set(),
    handoffRetained: false,
    controller: new AbortController(),
    blob: null,
    blobReadyAt: 0,
    objectUrl: "",
    status: "pending",
    httpStatus: 0,
    promise: promise,
    resolvePromise: _0x229d78,
    settled: false,
    disposed: false,
    queued: false,
    active: false,
    bypassConcurrencyLimitRequested: false,
    warmupExpiryTimer: null
  };
  entriesBySource.set(_0xacebb2, _0x236e1a);
  return _0x236e1a;
}
function getOrCreateEntry(_0x3e0d80, _0x1bf67c = "") {
  return entriesBySource.get(_0x3e0d80) || createEntry(_0x3e0d80, _0x1bf67c);
}
function removeOwnerReference(_0x534ed5) {
  const _0x2cf027 = String(_0x534ed5 || "").trim();
  const _0x2c01e2 = sourceByOwner.get(_0x2cf027);
  if (!_0x2cf027 || !_0x2c01e2) {
    return false;
  }
  sourceByOwner.delete(_0x2cf027);
  const _0x1c22b6 = entriesBySource.get(_0x2c01e2);
  if (!_0x1c22b6) {
    return false;
  }
  _0x1c22b6.ownerRefs.delete(_0x2cf027);
  syncEntryObjectUrl(_0x1c22b6);
  removeEntryIfUnreferenced(_0x1c22b6);
  return true;
}
async function startEntryFetch(response_37a074) {
  response_37a074.active = true;
  activeFetchCount += 1;
  const _0x214130 = response_37a074.ownerRefs.size === 0;
  let _0x3b1cf3 = false;
  const _0x344865 = () => _0x214130 && response_37a074.ownerRefs.size > 0 && !response_37a074.disposed && !response_37a074.controller.signal.aborted && entriesBySource.get(response_37a074.sourceUrl) === response_37a074;
  try {
    const _0x487fb0 = _0x214130 ? LOCAL_VIDEO_WARMUP_MAX_BYTES : response_37a074.playbackMaxBytes;
    const _0x149686 = Array.from(entriesBySource.values()).reduce((_0x1b1dc8, response_e6d2e) => _0x1b1dc8 + Number(response_e6d2e.blob?.size || response_e6d2e.reservedBytes || 0), 0);
    if (_0x149686 + _0x487fb0 > LOCAL_VIDEO_PLAYBACK_TOTAL_BYTES) {
      response_37a074.status = "budget-exceeded";
      settleEntry(response_37a074, "");
      return;
    }
    response_37a074.reservedBytes = _0x487fb0;
    const localMediaPlaybackBlob = await fetchLocalMediaPlaybackBlob(response_37a074.sourceUrl, {
      signal: response_37a074.controller.signal,
      timeout: _0x214130 ? LOCAL_VIDEO_PLAYBACK_TIMEOUT_MS : response_37a074.playbackTimeoutMs,
      maxBytes: _0x487fb0,
      resultMode: "typed"
    });
    const blob = localMediaPlaybackBlob?.blob || null;
    response_37a074.status = String(localMediaPlaybackBlob?.status || (blob ? "ready" : "failed"));
    response_37a074.httpStatus = Number(localMediaPlaybackBlob?.httpStatus || 0);
    if (!blob || response_37a074.disposed || response_37a074.controller.signal.aborted || entriesBySource.get(response_37a074.sourceUrl) !== response_37a074 || !hasReferences(response_37a074)) {
      if (_0x344865()) {
        _0x3b1cf3 = true;
        return;
      }
      if (_0x214130 && !response_37a074.disposed && !response_37a074.controller.signal.aborted) {
        warmupBypassUntilBySource.set(response_37a074.sourceUrl, Date.now() + LOCAL_VIDEO_WARMUP_TTL_MS);
      }
      settleEntry(response_37a074, "");
      return;
    }
    const _0x2c4efb = Number(blob.size || 0);
    if (response_37a074.ownerRefs.size === 0 && (_0x2c4efb > LOCAL_VIDEO_WARMUP_MAX_BYTES || !evictWarmupBlobsForBudget(_0x2c4efb, response_37a074))) {
      settleEntry(response_37a074, "");
      return;
    }
    response_37a074.blob = blob;
    response_37a074.blobReadyAt = Date.now();
    response_37a074.status = "ready";
    response_37a074.httpStatus = 0;
    const _0xcabd40 = syncEntryObjectUrl(response_37a074);
    settleEntry(response_37a074, _0xcabd40);
  } catch {
    response_37a074.status = response_37a074.controller.signal.aborted ? "aborted" : "failed";
    response_37a074.httpStatus = 0;
    if (_0x344865()) {
      _0x3b1cf3 = true;
    } else {
      settleEntry(response_37a074, "");
    }
  } finally {
    response_37a074.reservedBytes = 0;
    response_37a074.active = false;
    activeFetchCount = Math.max(0, activeFetchCount - 1);
    if (_0x3b1cf3) {
      response_37a074.controller = new AbortController();
      response_37a074.status = "pending";
      response_37a074.httpStatus = 0;
      enqueueEntry(response_37a074, {
        urgent: true,
        bypassConcurrencyLimit: response_37a074.bypassConcurrencyLimitRequested
      });
    } else if (!response_37a074.blob && !response_37a074.objectUrl && entriesBySource.get(response_37a074.sourceUrl) === response_37a074) {
      entriesBySource.delete(response_37a074.sourceUrl);
      for (const _0x1a9b3a of response_37a074.ownerRefs) {
        if (sourceByOwner.get(_0x1a9b3a) === response_37a074.sourceUrl) {
          sourceByOwner.delete(_0x1a9b3a);
        }
      }
      response_37a074.ownerRefs.clear();
      response_37a074.warmupRefs.clear();
    }
    drainQueue();
  }
}
function drainQueue() {
  while (activeFetchCount < LOCAL_VIDEO_PLAYBACK_CONCURRENCY && queuedEntries.length > 0) {
    const _0x52b9cb = queuedEntries.shift();
    if (!_0x52b9cb) {
      continue;
    }
    _0x52b9cb.queued = false;
    if (_0x52b9cb.disposed || _0x52b9cb.active || _0x52b9cb.objectUrl || entriesBySource.get(_0x52b9cb.sourceUrl) !== _0x52b9cb || !hasReferences(_0x52b9cb)) {
      continue;
    }
    startEntryFetch(_0x52b9cb);
  }
}
function enqueueEntry(response_2fc4e4, {
  urgent = false,
  bypassConcurrencyLimit = false
} = {}) {
  if (!response_2fc4e4 || response_2fc4e4.disposed || response_2fc4e4.active || response_2fc4e4.blob || response_2fc4e4.objectUrl) {
    return;
  }
  if (bypassConcurrencyLimit) {
    if (response_2fc4e4.queued) {
      queuedEntries = queuedEntries.filter(_0x3abe7e => _0x3abe7e !== response_2fc4e4);
      response_2fc4e4.queued = false;
    }
    startEntryFetch(response_2fc4e4);
    return;
  }
  if (response_2fc4e4.queued) {
    if (urgent) {
      queuedEntries = [response_2fc4e4, ...queuedEntries.filter(_0x1d3bbd => _0x1d3bbd !== response_2fc4e4)];
    }
    return;
  }
  response_2fc4e4.queued = true;
  if (urgent) {
    queuedEntries.unshift(response_2fc4e4);
  } else {
    queuedEntries.push(response_2fc4e4);
  }
  drainQueue();
}
function removeOwnerReferenceForSource(_0x96681e, _0x58c3a5) {
  const _0x590cf3 = String(_0x96681e || "").trim();
  const _0x52eb8e = String(_0x58c3a5 || "").trim();
  if (!_0x590cf3 || !_0x52eb8e || sourceByOwner.get(_0x590cf3) !== _0x52eb8e) {
    return false;
  }
  return removeOwnerReference(_0x590cf3);
}
function waitForPlaybackEntry(_0x5ab66c, _0x13a006, _0x3e2646, {
  signal: element_21d92d,
  timeout: _0x4e898a
} = {}) {
  if (_0x5ab66c.settled) {
    return Promise.resolve("settled");
  }
  const _0x591853 = Number.isFinite(Number(_0x4e898a)) ? Math.max(0, Number(_0x4e898a)) : LOCAL_VIDEO_PLAYBACK_TIMEOUT_MS;
  return new Promise(_0x337140 => {
    let _0xef6138 = false;
    let _0x2d64a1 = null;
    let _0x40f8ea = null;
    const _0x479ff3 = _0x30075b => {
      if (_0xef6138) {
        return;
      }
      _0xef6138 = true;
      if (_0x2d64a1 !== null) {
        clearTimeout(_0x2d64a1);
      }
      if (element_21d92d && _0x40f8ea) {
        element_21d92d.removeEventListener?.("abort", _0x40f8ea);
      }
      _0x337140(_0x30075b);
    };
    if (element_21d92d?.aborted) {
      _0x479ff3("aborted");
      return;
    }
    if (element_21d92d) {
      _0x40f8ea = () => _0x479ff3("aborted");
      element_21d92d.addEventListener?.("abort", _0x40f8ea, {
        once: true
      });
    }
    if (_0x591853 > 0) {
      _0x2d64a1 = setTimeout(() => _0x479ff3("timeout"), _0x591853);
      _0x2d64a1?.unref?.();
    }
    _0x5ab66c.promise.then(() => _0x479ff3("settled"), () => _0x479ff3("settled"));
  }).then(_0x475934 => {
    if (_0x475934 !== "settled") {
      removeOwnerReferenceForSource(_0x13a006, _0x3e2646);
    }
    return _0x475934;
  });
}
export async function acquireLocalVideoPlaybackObjectUrlResult(_0x165807, _0x4e8e5a, {
  bypassConcurrencyLimit = false,
  maxBytes = LOCAL_VIDEO_PLAYBACK_MAX_BYTES,
  timeout = LOCAL_VIDEO_PLAYBACK_TIMEOUT_MS,
  signal = null,
  playbackStrategy = "blob"
} = {}) {
  const canonicalLocalSource = resolveCanonicalLocalSource(_0x165807);
  const _0x5e300d = String(_0x4e8e5a || "").trim();
  if (!_0x5e300d) {
    return createPlaybackResult("missing-owner");
  }
  const _0x457518 = sourceByOwner.get(_0x5e300d) || "";
  if (!canonicalLocalSource) {
    removeOwnerReference(_0x5e300d);
    return createPlaybackResult("not-local");
  }
  if (_0x457518 && _0x457518 !== canonicalLocalSource) {
    removeOwnerReference(_0x5e300d);
  }
  if (signal?.aborted) {
    return createPlaybackResult("aborted");
  }
  if (playbackStrategy === "range" && !_0x457518 && !entriesBySource.has(canonicalLocalSource)) {
    return createPlaybackResult("ready", canonicalLocalSource);
  }
  warmupBypassUntilBySource.delete(canonicalLocalSource);
  const orCreateEntry = getOrCreateEntry(canonicalLocalSource, _0x5e300d);
  orCreateEntry.playbackMaxBytes = Math.max(orCreateEntry.playbackMaxBytes, Math.min(LOCAL_VIDEO_PLAYBACK_MAX_REQUEST_BYTES, Math.max(LOCAL_VIDEO_PLAYBACK_MAX_BYTES, Math.trunc(Number(maxBytes) || 0))));
  orCreateEntry.playbackTimeoutMs = Math.max(orCreateEntry.playbackTimeoutMs, Math.min(LOCAL_VIDEO_PLAYBACK_MAX_REQUEST_TIMEOUT_MS, Math.max(LOCAL_VIDEO_PLAYBACK_TIMEOUT_MS, Math.trunc(Number(timeout) || 0))));
  if (!orCreateEntry.firstOwnerId || orCreateEntry.firstOwnerId.startsWith("warmup:")) {
    orCreateEntry.firstOwnerId = _0x5e300d;
  }
  orCreateEntry.ownerRefs.add(_0x5e300d);
  sourceByOwner.set(_0x5e300d, canonicalLocalSource);
  if (bypassConcurrencyLimit) {
    orCreateEntry.bypassConcurrencyLimitRequested = true;
  }
  const _0x44963f = syncEntryObjectUrl(orCreateEntry);
  if (_0x44963f) {
    return createPlaybackResult("ready", _0x44963f);
  }
  enqueueEntry(orCreateEntry, {
    urgent: true,
    bypassConcurrencyLimit: bypassConcurrencyLimit
  });
  const _0x3fee7e = await waitForPlaybackEntry(orCreateEntry, _0x5e300d, canonicalLocalSource, {
    signal: signal,
    timeout: timeout
  });
  if (_0x3fee7e === "timeout") {
    return createPlaybackResult("timeout");
  }
  if (_0x3fee7e === "aborted") {
    return createPlaybackResult("aborted");
  }
  const _0x803d2e = syncEntryObjectUrl(orCreateEntry);
  if (sourceByOwner.get(_0x5e300d) === canonicalLocalSource && orCreateEntry.ownerRefs.has(_0x5e300d) && _0x803d2e) {
    return createPlaybackResult("ready", _0x803d2e);
  }
  return createPlaybackResult(orCreateEntry.status, "", orCreateEntry.httpStatus);
}
export async function acquireLocalVideoPlaybackObjectUrl(_0x4a4c4e, _0x2a0a4a, _0x3a42a9 = {}) {
  const _0x350761 = await acquireLocalVideoPlaybackObjectUrlResult(_0x4a4c4e, _0x2a0a4a, _0x3a42a9);
  return _0x350761.playbackUrl;
}
export function releaseLocalVideoPlaybackObjectUrlOwner(_0x166518) {
  return removeOwnerReference(_0x166518);
}
export function releaseLocalVideoPlaybackObjectUrlOwnerScope(_0x36c40a) {
  const _0x423ddb = String(_0x36c40a || "").trim();
  if (!_0x423ddb) {
    return 0;
  }
  let _0x50bd0c = 0;
  for (const _0x44a9ae of Array.from(sourceByOwner.keys())) {
    if (_0x44a9ae === _0x423ddb || _0x44a9ae.startsWith(_0x423ddb + ":")) {
      _0x50bd0c += removeOwnerReference(_0x44a9ae) ? 1 : 0;
    }
  }
  return _0x50bd0c;
}
export function syncLocalVideoPlaybackWarmupSources(_0x37766a, {
  scope = "canvas-low-zoom",
  maxSources = 3
} = {}) {
  const _0x109b36 = String(scope || "").trim();
  if (!_0x109b36) {
    return {
      sources: [],
      scheduledCount: 0
    };
  }
  const _0xf737ed = Math.max(0, Math.min(3, Math.trunc(Number(maxSources) || 0)));
  const _0x38fcf2 = [];
  const set = new Set();
  for (const _0x1efc88 of _0x37766a || []) {
    const canonicalLocalSource = resolveCanonicalLocalSource(_0x1efc88);
    if (!canonicalLocalSource || set.has(canonicalLocalSource)) {
      continue;
    }
    set.add(canonicalLocalSource);
    _0x38fcf2.push(canonicalLocalSource);
    if (_0x38fcf2.length >= _0xf737ed) {
      break;
    }
  }
  const set3 = sourcesByWarmupScope.get(_0x109b36) || new Set();
  const set2 = new Set(_0x38fcf2);
  for (const _0x3afca8 of set3) {
    if (set2.has(_0x3afca8)) {
      continue;
    }
    const response_3c2fd4 = entriesBySource.get(_0x3afca8);
    response_3c2fd4?.warmupRefs.delete(_0x109b36);
    if (response_3c2fd4 && response_3c2fd4.ownerRefs.size === 0 && response_3c2fd4.warmupRefs.size === 0 && (response_3c2fd4.blob || response_3c2fd4.active || response_3c2fd4.queued)) {
      response_3c2fd4.handoffRetained = true;
      scheduleWarmupExpiry(response_3c2fd4);
    } else {
      removeEntryIfUnreferenced(response_3c2fd4);
    }
  }
  if (set2.size > 0) {
    sourcesByWarmupScope.set(_0x109b36, set2);
  } else {
    sourcesByWarmupScope.delete(_0x109b36);
  }
  for (const _0x397d1c of _0x38fcf2) {
    if (isWarmupBypassed(_0x397d1c)) {
      continue;
    }
    const orCreateEntry = getOrCreateEntry(_0x397d1c, "warmup:" + _0x109b36);
    orCreateEntry.handoffRetained = false;
    orCreateEntry.warmupRefs.add(_0x109b36);
    scheduleWarmupExpiry(orCreateEntry);
    enqueueEntry(orCreateEntry);
  }
  return {
    sources: _0x38fcf2,
    scheduledCount: _0x38fcf2.length
  };
}
export function clearLocalVideoPlaybackWarmupScope(_0xe195a8 = "canvas-low-zoom") {
  const _0x48ea31 = String(_0xe195a8 || "").trim();
  const size = sourcesByWarmupScope.get(_0x48ea31)?.size || 0;
  syncLocalVideoPlaybackWarmupSources([], {
    scope: _0x48ea31,
    maxSources: 0
  });
  return size;
}
export const __localVideoPlaybackObjectUrlServiceForTest = {
  clear() {
    for (const _0x23c465 of entriesBySource.values()) {
      disposeEntry(_0x23c465);
    }
    entriesBySource.clear();
    sourceByOwner.clear();
    sourcesByWarmupScope.clear();
    warmupBypassUntilBySource.clear();
    queuedEntries = [];
    activeFetchCount = 0;
  },
  snapshot() {
    return {
      activeFetchCount: activeFetchCount,
      queuedCount: queuedEntries.filter(_0x586016 => _0x586016.queued).length,
      warmupBlobBytes: getWarmupBlobBytes(),
      warmupBypassedSources: Array.from(warmupBypassUntilBySource.keys()),
      entries: Array.from(entriesBySource.values()).map(response_29da42 => ({
        sourceUrl: response_29da42.sourceUrl,
        blobSize: Number(response_29da42.blob?.size || 0),
        objectUrl: response_29da42.objectUrl,
        status: response_29da42.status,
        httpStatus: response_29da42.httpStatus,
        ownerRefs: Array.from(response_29da42.ownerRefs),
        warmupRefs: Array.from(response_29da42.warmupRefs),
        handoffRetained: response_29da42.handoffRetained === true,
        queued: response_29da42.queued,
        active: response_29da42.active,
        aborted: response_29da42.controller.signal.aborted
      }))
    };
  }
};
