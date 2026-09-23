const PERSON_REPLACEMENT_VIDEO_PROXY_VERSION = "v2-1280";
const CANONICAL_ASSET_ID_RE = /^[a-f0-9]{64}$/iu;
const CANONICAL_ORIGINAL_REF_RE = /^\/?data\/assets\/original\/([a-f0-9]{64})\.[^/?#]+(?:[?#].*)?$/iu;
function normalizeText(_0x192d9e) {
  return String(_0x192d9e ?? "").trim();
}
function normalizeAssetId(_0x314e38) {
  const text = normalizeText(_0x314e38);
  if (CANONICAL_ASSET_ID_RE.test(text)) {
    return text.toLowerCase();
  } else {
    return "";
  }
}
function normalizeLocalRef(_0x575aaa) {
  return normalizeText(_0x575aaa).replace(/\\/gu, "/").replace(/^\/+/u, "");
}
export function getPersonReplacementSourceAssetId(_0x15035c = {}) {
  const assetId = normalizeAssetId(_0x15035c?.assetId);
  if (assetId) {
    return assetId;
  }
  return normalizeText(_0x15035c?.videoRef).match(CANONICAL_ORIGINAL_REF_RE)?.[1]?.toLowerCase() || "";
}
export function buildPersonReplacementSourcePlaybackProxyRef(_0x4401e9 = {}) {
  const personReplacementSourceAssetId = getPersonReplacementSourceAssetId(_0x4401e9);
  if (personReplacementSourceAssetId) {
    return "data/assets/derived/video/" + personReplacementSourceAssetId + ".proxy-" + PERSON_REPLACEMENT_VIDEO_PROXY_VERSION + ".mp4";
  } else {
    return "";
  }
}
export function resolvePersonReplacementSourcePlaybackRef({
  runtimePreviewRef = "",
  source = null,
  sourceShot = null
} = {}) {
  return normalizeText(runtimePreviewRef || source?.playbackVideoRef || source?.displayLocalPath || source?.videoRef || sourceShot?.sourceVideoRef);
}
export async function hydratePersonReplacementSourcePlaybackRefs(_0x3c114b, {
  checkMediaExists: _0x280fe4
} = {}) {
  if (!_0x3c114b || typeof _0x3c114b !== "object" || !Array.isArray(_0x3c114b.sources) || typeof _0x280fe4 !== "function") {
    return {
      project: _0x3c114b,
      changed: false
    };
  }
  const map = new Map();
  const _0x290ea1 = _0x574351 => {
    if (!map.has(_0x574351)) {
      map.set(_0x574351, Promise.resolve().then(() => _0x280fe4(_0x574351)).then(_0x45a8bf => _0x45a8bf === true).catch(() => false));
    }
    return map.get(_0x574351);
  };
  let _0xe5bd1c = false;
  const _0x422274 = await Promise.all(_0x3c114b.sources.map(async _0x11c76e => {
    if (!_0x11c76e || typeof _0x11c76e !== "object") {
      return _0x11c76e;
    }
    const personReplacementSourcePlaybackProxyRef = buildPersonReplacementSourcePlaybackProxyRef(_0x11c76e);
    if (!personReplacementSourcePlaybackProxyRef) {
      return _0x11c76e;
    }
    const text = normalizeText(_0x11c76e.playbackVideoRef);
    const _0x2f19b4 = text && normalizeLocalRef(text) === personReplacementSourcePlaybackProxyRef;
    const _0x2ae62d = await _0x290ea1(personReplacementSourcePlaybackProxyRef);
    if (_0x2ae62d) {
      if (text) {
        return _0x11c76e;
      }
      _0xe5bd1c = true;
      return {
        ..._0x11c76e,
        assetId: getPersonReplacementSourceAssetId(_0x11c76e),
        playbackVideoRef: personReplacementSourcePlaybackProxyRef
      };
    }
    if (!_0x2f19b4) {
      return _0x11c76e;
    }
    _0xe5bd1c = true;
    return {
      ..._0x11c76e,
      playbackVideoRef: ""
    };
  }));
  if (_0xe5bd1c) {
    return {
      project: {
        ..._0x3c114b,
        sources: _0x422274
      },
      changed: true
    };
  } else {
    return {
      project: _0x3c114b,
      changed: false
    };
  }
}
