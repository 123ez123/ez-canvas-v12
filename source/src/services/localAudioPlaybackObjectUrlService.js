import { fetchLocalMediaPlaybackBlob } from "../../api/localMediaPlaybackApi.js";
import { createTrackedMediaObjectUrl, revokeTrackedMediaObjectUrl } from "./mediaObjectUrlRegistry.js";
const LOCAL_AUDIO_PLAYBACK_MAX_BYTES = 33554432;
const ALLOWED_LOCAL_AUDIO_PATH = /^\/(?:output|data\/assets|data\/uploads)\//i;
const entriesBySource = new Map();
function resolveCanonicalLocalSource(_0x448ef3) {
  const _0x26b98d = String(_0x448ef3 || "").trim();
  const location = globalThis.location || globalThis.window?.location;
  const _0x59d0b4 = String(location?.href || "").trim();
  const _0xc83440 = String(location?.origin || "").trim();
  if (!_0x26b98d || !_0x59d0b4 || !_0xc83440 || _0xc83440 === "null") {
    return "";
  }
  try {
    const uRL = new URL(_0x26b98d, _0x59d0b4);
    if (uRL.origin !== _0xc83440 || uRL.username || uRL.password || !ALLOWED_LOCAL_AUDIO_PATH.test(uRL.pathname)) {
      return "";
    }
    uRL.hash = "";
    return uRL.href;
  } catch {
    return "";
  }
}
function countOwnerRefs(_0x1727e9) {
  return _0x1727e9.ownerRefs.size;
}
function disposeEntry(_0xd5fb64) {
  _0xd5fb64.controller.abort();
  if (_0xd5fb64.objectUrl) {
    revokeTrackedMediaObjectUrl(_0xd5fb64.objectUrl);
    _0xd5fb64.objectUrl = "";
  }
}
function startSharedFetch(_0x382880, _0x37dd24) {
  return (async () => {
    try {
      const localMediaPlaybackBlob = await fetchLocalMediaPlaybackBlob(_0x382880.sourceUrl, {
        signal: _0x382880.controller.signal,
        timeout: _0x37dd24,
        maxBytes: LOCAL_AUDIO_PLAYBACK_MAX_BYTES
      });
      if (!localMediaPlaybackBlob || _0x382880.controller.signal.aborted || entriesBySource.get(_0x382880.sourceUrl) !== _0x382880 || countOwnerRefs(_0x382880) === 0) {
        return "";
      }
      _0x382880.objectUrl = createTrackedMediaObjectUrl(localMediaPlaybackBlob, {
        kind: "audio",
        ownerId: _0x382880.firstOwnerId,
        sourceUrl: _0x382880.sourceUrl
      });
      return _0x382880.objectUrl;
    } catch {
      return "";
    } finally {
      if (!_0x382880.objectUrl && entriesBySource.get(_0x382880.sourceUrl) === _0x382880) {
        entriesBySource.delete(_0x382880.sourceUrl);
        _0x382880.ownerRefs.clear();
      }
    }
  })();
}
export async function acquireLocalAudioPlaybackObjectUrl(_0x18aff4, _0x16b581, {
  timeout: _0x5d9030
} = {}) {
  const canonicalLocalSource = resolveCanonicalLocalSource(_0x18aff4);
  const _0x1fd4d3 = String(_0x16b581 || "").trim();
  if (!canonicalLocalSource || !_0x1fd4d3) {
    return "";
  }
  let _0x4cdb90 = entriesBySource.get(canonicalLocalSource);
  if (!_0x4cdb90) {
    _0x4cdb90 = {
      sourceUrl: canonicalLocalSource,
      firstOwnerId: _0x1fd4d3,
      ownerRefs: new Set(),
      controller: new AbortController(),
      objectUrl: "",
      promise: null
    };
    entriesBySource.set(canonicalLocalSource, _0x4cdb90);
    _0x4cdb90.promise = startSharedFetch(_0x4cdb90, _0x5d9030);
  }
  _0x4cdb90.ownerRefs.add(_0x1fd4d3);
  const promise = await _0x4cdb90.promise;
  if (_0x4cdb90.ownerRefs.has(_0x1fd4d3)) {
    return promise;
  } else {
    return "";
  }
}
export function releaseLocalAudioPlaybackObjectUrl(_0x11207d, _0x5ebdf6) {
  const canonicalLocalSource = resolveCanonicalLocalSource(_0x11207d);
  const _0x2f265c = String(_0x5ebdf6 || "").trim();
  const _0x50bb05 = canonicalLocalSource ? entriesBySource.get(canonicalLocalSource) : null;
  if (!_0x50bb05 || !_0x2f265c || !_0x50bb05.ownerRefs.has(_0x2f265c)) {
    return false;
  }
  _0x50bb05.ownerRefs.delete(_0x2f265c);
  if (countOwnerRefs(_0x50bb05) === 0) {
    entriesBySource.delete(canonicalLocalSource);
    disposeEntry(_0x50bb05);
  }
  return true;
}
export const __localAudioPlaybackObjectUrlServiceForTest = {
  clear() {
    for (const _0x4bfb94 of entriesBySource.values()) {
      disposeEntry(_0x4bfb94);
    }
    entriesBySource.clear();
  },
  snapshot() {
    return Array.from(entriesBySource.values()).map(_0x2e2480 => ({
      sourceUrl: _0x2e2480.sourceUrl,
      objectUrl: _0x2e2480.objectUrl,
      totalRefs: countOwnerRefs(_0x2e2480),
      ownerRefs: Object.fromEntries(Array.from(_0x2e2480.ownerRefs, _0x172487 => [_0x172487, 1])),
      aborted: _0x2e2480.controller.signal.aborted
    }));
  }
};
