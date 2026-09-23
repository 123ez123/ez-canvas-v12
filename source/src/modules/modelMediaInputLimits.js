const MEDIA_KINDS = Object.freeze(["image", "video", "audio"]);
export const SEEDANCE2_INPUT_MAX_BY_KIND = Object.freeze({
  image: 9,
  video: 3,
  audio: 3
});
export const SEEDANCE25_INPUT_MAX_BY_KIND = Object.freeze({
  image: 30,
  video: 10,
  audio: 10
});
export const SEEDANCE2_MAX_TOTAL_DURATION_SECONDS_BY_KIND = Object.freeze({
  video: 15.09,
  audio: 15
});
export const SEEDANCE25_MAX_TOTAL_DURATION_SECONDS_BY_KIND = Object.freeze({
  video: 30,
  audio: 30
});
function normalizeUrl(_0x3475b3) {
  return String(_0x3475b3 || "").trim();
}
function normalizeDurationSeconds(..._0x9adf67) {
  for (const _0x34bb9c of _0x9adf67) {
    const _0x3b6fca = Number(_0x34bb9c);
    if (Number.isFinite(_0x3b6fca) && _0x3b6fca > 0) {
      return _0x3b6fca;
    }
  }
  return 0;
}
function normalizeSizeBytes(..._0x46c1dc) {
  for (const _0x380a54 of _0x46c1dc) {
    const _0x5e9d7c = Number(_0x380a54);
    if (Number.isFinite(_0x5e9d7c) && _0x5e9d7c > 0) {
      return _0x5e9d7c;
    }
  }
  return 0;
}
function collectUniqueUrls(_0x1e37f2 = []) {
  return Array.from(new Set((Array.isArray(_0x1e37f2) ? _0x1e37f2 : []).map(normalizeUrl).filter(Boolean)));
}
function collectMediaStats(_0x40cc0a = [], _0xf97dd3 = []) {
  const map = new Map(collectUniqueUrls(_0x40cc0a).map(_0x3cf32b => [_0x3cf32b, {
    url: _0x3cf32b,
    duration: 0,
    sizeBytes: 0
  }]));
  for (const _0x3477f5 of Array.isArray(_0xf97dd3) ? _0xf97dd3 : []) {
    const url = normalizeUrl(_0x3477f5?.url);
    if (!url) {
      continue;
    }
    const durationSeconds = normalizeDurationSeconds(_0x3477f5?.duration, _0x3477f5?.durationSeconds, _0x3477f5?.videoDuration, _0x3477f5?.audioDuration);
    const sizeBytes = normalizeSizeBytes(_0x3477f5?.sizeBytes, _0x3477f5?.fileSize, _0x3477f5?.byteSize);
    const _0x325cf8 = map.get(url) || {
      url: url,
      duration: 0,
      sizeBytes: 0
    };
    map.set(url, {
      url: url,
      duration: Math.max(_0x325cf8.duration, durationSeconds),
      sizeBytes: Math.max(_0x325cf8.sizeBytes, sizeBytes)
    });
  }
  const _0x2c672d = Array.from(map.values()).map(Object.freeze);
  return Object.freeze({
    count: _0x2c672d.length,
    totalDurationSeconds: _0x2c672d.reduce((_0x4e135a, _0x68063e) => _0x4e135a + _0x68063e.duration, 0),
    entries: Object.freeze(_0x2c672d)
  });
}
function readPositiveLimit(_0x2e5f2a, _0x2dc67e) {
  const _0x162514 = Number(_0x2e5f2a?.[_0x2dc67e]);
  if (Number.isFinite(_0x162514) && _0x162514 > 0) {
    return _0x162514;
  } else {
    return null;
  }
}
function getMediaExtension(_0x20d754) {
  const url = normalizeUrl(_0x20d754);
  if (!url || url.startsWith("data:")) {
    return "";
  }
  const _0x31583a = [url.split(/[?#]/, 1)[0]];
  try {
    const uRL = new URL(url, "https://local.invalid");
    for (const _0x4d8d9d of uRL.searchParams.values()) {
      _0x31583a.push(_0x4d8d9d);
    }
  } catch {}
  for (const _0x5086b1 of _0x31583a) {
    let _0x2cea1b = String(_0x5086b1 || "");
    try {
      _0x2cea1b = decodeURIComponent(_0x2cea1b);
    } catch {}
    const _0x43abc1 = _0x2cea1b.toLowerCase().match(/\.([a-z0-9]+)(?:$|[?#])/);
    if (_0x43abc1?.[1]) {
      return _0x43abc1[1];
    }
  }
  return "";
}
function capitalizeKind(_0x380b8e) {
  return "" + _0x380b8e[0].toUpperCase() + _0x380b8e.slice(1);
}
export function validateModelMediaInputLimits({
  inputSlots = null,
  images = [],
  videos = [],
  audios = [],
  imageEntries = [],
  videoEntries = [],
  audioEntries = [],
  outputDurationSeconds = 0
} = {}) {
  const _0x5d3f7a = {
    image: collectMediaStats(images, imageEntries),
    video: collectMediaStats(videos, videoEntries),
    audio: collectMediaStats(audios, audioEntries)
  };
  const maxByKind = inputSlots?.maxByKind;
  for (const _0x2ff84f of MEDIA_KINDS) {
    const positiveLimit = readPositiveLimit(maxByKind, _0x2ff84f);
    const count = _0x5d3f7a[_0x2ff84f].count;
    if (positiveLimit !== null && count > positiveLimit) {
      return Object.freeze({
        ok: false,
        code: "max" + _0x2ff84f[0].toUpperCase() + _0x2ff84f.slice(1) + "s",
        kind: _0x2ff84f,
        max: positiveLimit,
        actual: count
      });
    }
  }
  const mediaConstraintsByKind = inputSlots?.mediaConstraintsByKind || {};
  for (const _0x5e4177 of MEDIA_KINDS) {
    const _0x565aa2 = mediaConstraintsByKind?.[_0x5e4177];
    if (!_0x565aa2 || typeof _0x565aa2 !== "object") {
      continue;
    }
    const set = new Set((Array.isArray(_0x565aa2.allowedExtensions) ? _0x565aa2.allowedExtensions : []).map(_0x4470e3 => String(_0x4470e3 || "").trim().toLowerCase().replace(/^\./, "")).filter(Boolean));
    const _0xd3e122 = Number(_0x565aa2.minDurationSeconds);
    const _0x47d828 = Number(_0x565aa2.maxDurationSeconds);
    const _0x1212bc = Number(_0x565aa2.maxBytes);
    for (const _0x3387bf of _0x5d3f7a[_0x5e4177].entries) {
      if (Number.isFinite(_0xd3e122) && _0xd3e122 > 0 && _0x3387bf.duration > 0 && _0x3387bf.duration < _0xd3e122) {
        return Object.freeze({
          ok: false,
          code: "min" + capitalizeKind(_0x5e4177) + "Seconds",
          kind: _0x5e4177,
          min: _0xd3e122,
          actual: _0x3387bf.duration,
          url: _0x3387bf.url
        });
      }
      if (Number.isFinite(_0x47d828) && _0x47d828 > 0 && _0x3387bf.duration > _0x47d828) {
        return Object.freeze({
          ok: false,
          code: "max" + capitalizeKind(_0x5e4177) + "Seconds",
          kind: _0x5e4177,
          max: _0x47d828,
          actual: _0x3387bf.duration,
          url: _0x3387bf.url
        });
      }
      const mediaExtension = getMediaExtension(_0x3387bf.url);
      if (set.size > 0 && mediaExtension && !set.has(mediaExtension)) {
        return Object.freeze({
          ok: false,
          code: "invalid" + capitalizeKind(_0x5e4177) + "Extension",
          kind: _0x5e4177,
          actual: mediaExtension,
          allowed: Array.from(set).join(", "),
          url: _0x3387bf.url
        });
      }
      if (Number.isFinite(_0x1212bc) && _0x1212bc > 0 && _0x3387bf.sizeBytes > _0x1212bc) {
        return Object.freeze({
          ok: false,
          code: "max" + capitalizeKind(_0x5e4177) + "Megabytes",
          kind: _0x5e4177,
          max: _0x1212bc / 1048576,
          actual: _0x3387bf.sizeBytes / 1048576,
          url: _0x3387bf.url
        });
      }
    }
  }
  const maxTotalDurationSecondsByKind = inputSlots?.maxTotalDurationSecondsByKind;
  for (const _0xe99888 of ["video", "audio"]) {
    const positiveLimit = readPositiveLimit(maxTotalDurationSecondsByKind, _0xe99888);
    const totalDurationSeconds = _0x5d3f7a[_0xe99888].totalDurationSeconds;
    if (positiveLimit !== null && totalDurationSeconds > positiveLimit) {
      return Object.freeze({
        ok: false,
        code: "maxTotal" + _0xe99888[0].toUpperCase() + _0xe99888.slice(1) + "Seconds",
        kind: _0xe99888,
        max: positiveLimit,
        actual: totalDurationSeconds
      });
    }
  }
  const _0x33990e = Number(inputSlots?.maxVideoInputAndOutputDurationSeconds);
  const _0x27a5ec = Number(outputDurationSeconds);
  const _0x4f285c = _0x5d3f7a.video.totalDurationSeconds + Math.max(0, _0x27a5ec || 0);
  if (_0x33990e > 0 && _0x27a5ec > 0 && _0x4f285c > _0x33990e) {
    return Object.freeze({
      ok: false,
      code: "maxVideoInputAndOutputSeconds",
      kind: "video",
      max: _0x33990e,
      actual: _0x4f285c
    });
  }
  return Object.freeze({
    ok: true,
    statsByKind: Object.freeze(_0x5d3f7a)
  });
}
