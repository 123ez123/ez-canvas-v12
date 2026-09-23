export const RENDERER_MEDIA_SLOT_VISIBILITY_TIERS = Object.freeze(["far", "near", "visible", "focused"]);
export const RENDERER_MEDIA_SLOT_RESIDENCIES = Object.freeze(["unmounted", "parked", "mounted"]);
export const RENDERER_MEDIA_SLOT_READINESS_STATES = Object.freeze(["idle", "requesting", "frameReady", "error"]);
export const RENDERER_MEDIA_SLOT_SURFACES = Object.freeze(["poster", "media"]);
const ACTIVE_VISIBILITY_TIERS = new Set(["near", "visible", "focused"]);
const VALID_VISIBILITY_TIERS = new Set(RENDERER_MEDIA_SLOT_VISIBILITY_TIERS);
const VALID_RESIDENCIES = new Set(RENDERER_MEDIA_SLOT_RESIDENCIES);
function createInitialState() {
  return {
    visibilityTier: "far",
    residency: "unmounted",
    readiness: "idle",
    surface: "poster",
    sourceKey: "",
    sourceEpoch: 0
  };
}
function normalizeSlotKey(_0x56b786) {
  const _0x279b9a = String(_0x56b786 || "").trim();
  if (!_0x279b9a) {
    throw new TypeError("renderer media slot requires a slotKey");
  }
  return _0x279b9a;
}
function normalizeSourceKey(_0x49ae49) {
  return String(_0x49ae49 || "").trim();
}
function snapshotState(_0x263ac6) {
  return Object.freeze({
    ..._0x263ac6
  });
}
function isStableState(_0x53a1c5) {
  return _0x53a1c5.readiness === "frameReady" && _0x53a1c5.surface === "media";
}
function isActivePresentedSurface(_0x2d991a) {
  return ACTIVE_VISIBILITY_TIERS.has(_0x2d991a.visibilityTier) && _0x2d991a.surface === "media";
}
function hasCurrentSourceToken(_0x44aaa7, _0x2419cc) {
  return !!_0x44aaa7.sourceKey && normalizeSourceKey(_0x2419cc?.sourceKey) === _0x44aaa7.sourceKey && !!Number.isInteger(_0x2419cc?.sourceEpoch) && _0x2419cc.sourceEpoch === _0x44aaa7.sourceEpoch;
}
function hasStrictPresentedFrameFacts(_0x46c537 = {}) {
  return _0x46c537.domConnected === true && !!(Number(_0x46c537.readyState || 0) >= 2) && !!(Number(_0x46c537.videoWidth || 0) > 0) && !!(Number(_0x46c537.videoHeight || 0) > 0) && !_0x46c537.error && _0x46c537.rvfcObserved === true && _0x46c537.cssDisplayVisible === true && _0x46c537.cssVisibilityVisible === true && _0x46c537.cssOpacityVisible === true && _0x46c537.overlayClear === true;
}
function freezeIntent(_0x534071) {
  return Object.freeze(_0x534071);
}
function buildResult(_0x2a0f13, {
  accepted = true,
  changed = false,
  intents = [],
  reason = ""
} = {}) {
  return Object.freeze({
    accepted: accepted,
    changed: changed,
    intents: Object.freeze(intents.map(freezeIntent)),
    reason: reason,
    state: snapshotState(_0x2a0f13)
  });
}
export function createRendererMediaSlotLifecycle() {
  const map = new Map();
  function _0xfa08e0(_0x4a1aa2) {
    const slotKey = normalizeSlotKey(_0x4a1aa2);
    let _0x3016cf = map.get(slotKey);
    if (!_0x3016cf) {
      _0x3016cf = createInitialState();
      map.set(slotKey, _0x3016cf);
    }
    return {
      key: slotKey,
      state: _0x3016cf
    };
  }
  function _0x5536c2(_0x547cd6) {
    return buildResult(_0x547cd6, {
      accepted: false,
      reason: "stale-source-token"
    });
  }
  function _0xd40c34(_0x537d22, _0x17fbc2 = {}) {
    const {
      key: key,
      state: state
    } = _0xfa08e0(_0x537d22);
    switch (_0x17fbc2.type) {
      case "visibility":
        {
          const _0x40029b = String(_0x17fbc2.visibilityTier || "");
          if (!VALID_VISIBILITY_TIERS.has(_0x40029b)) {
            throw new TypeError("invalid renderer media visibility tier: " + _0x40029b);
          }
          if (state.visibilityTier === _0x40029b) {
            return buildResult(state);
          }
          state.visibilityTier = _0x40029b;
          const _0x2ae059 = [];
          if (_0x40029b === "far" && state.residency === "mounted") {
            _0x2ae059.push({
              type: "park",
              slotKey: key,
              sourceKey: state.sourceKey,
              sourceEpoch: state.sourceEpoch
            });
          }
          return buildResult(state, {
            changed: true,
            intents: _0x2ae059
          });
        }
      case "residency":
        {
          const _0x3b422c = String(_0x17fbc2.residency || "");
          if (!VALID_RESIDENCIES.has(_0x3b422c)) {
            throw new TypeError("invalid renderer media residency: " + _0x3b422c);
          }
          if (state.residency === _0x3b422c) {
            return buildResult(state);
          }
          if (_0x3b422c !== "mounted" && isActivePresentedSurface(state)) {
            return buildResult(state, {
              accepted: false,
              reason: "active-presented-slot-cannot-park"
            });
          }
          state.residency = _0x3b422c;
          if (_0x3b422c !== "mounted") {
            state.readiness = "idle";
            state.surface = "poster";
          }
          return buildResult(state, {
            changed: true
          });
        }
      case "source-intent":
        {
          const sourceKey = normalizeSourceKey(_0x17fbc2.sourceKey);
          const _0x3cdc54 = _0x17fbc2.rebind === true;
          if (state.sourceKey === sourceKey && !_0x3cdc54) {
            return buildResult(state);
          }
          state.sourceKey = sourceKey;
          state.sourceEpoch += 1;
          state.readiness = "idle";
          state.surface = "poster";
          return buildResult(state, {
            changed: true,
            intents: [{
              type: "bind-source",
              slotKey: key,
              sourceKey: state.sourceKey,
              sourceEpoch: state.sourceEpoch
            }]
          });
        }
      case "request-started":
        {
          if (!hasCurrentSourceToken(state, _0x17fbc2)) {
            return _0x5536c2(state);
          }
          if (isStableState(state)) {
            return buildResult(state);
          }
          const _0xc32cd9 = state.surface === "media";
          const _0x52ffc7 = state.readiness !== "requesting";
          state.readiness = "requesting";
          if (!_0xc32cd9) {
            state.surface = "poster";
          }
          return buildResult(state, {
            changed: _0x52ffc7
          });
        }
      case "frame-observed":
        {
          if (!hasCurrentSourceToken(state, _0x17fbc2)) {
            return _0x5536c2(state);
          }
          if (state.residency !== "mounted") {
            return buildResult(state, {
              accepted: false,
              reason: "slot-not-mounted"
            });
          }
          if (!hasStrictPresentedFrameFacts(_0x17fbc2.facts)) {
            return buildResult(state, {
              accepted: false,
              reason: "presentation-facts-incomplete"
            });
          }
          const _0x447e4b = !isStableState(state);
          state.readiness = "frameReady";
          state.surface = "media";
          return buildResult(state, {
            changed: _0x447e4b
          });
        }
      case "error":
        {
          if (!hasCurrentSourceToken(state, _0x17fbc2)) {
            return _0x5536c2(state);
          }
          const isActivePresentedSurface2 = isActivePresentedSurface(state);
          const _0x39ea40 = state.readiness !== "error" || !isActivePresentedSurface2 && state.surface !== "poster";
          state.readiness = "error";
          if (!isActivePresentedSurface2) {
            state.surface = "poster";
          }
          return buildResult(state, {
            changed: _0x39ea40
          });
        }
      case "poster-requested":
        {
          if (isActivePresentedSurface(state)) {
            return buildResult(state, {
              accepted: false,
              reason: "active-presented-slot-cannot-return-to-poster"
            });
          }
          if (state.surface === "poster") {
            return buildResult(state);
          }
          state.surface = "poster";
          return buildResult(state, {
            changed: true
          });
        }
      default:
        throw new TypeError("unknown renderer media slot event: " + (_0x17fbc2.type || ""));
    }
  }
  function _0xd1b77f(_0x5bf512) {
    const slotKey = normalizeSlotKey(_0x5bf512);
    return snapshotState(map.get(slotKey) || createInitialState());
  }
  function _0x148bfd(_0x5469e2) {
    return map.delete(normalizeSlotKey(_0x5469e2));
  }
  return Object.freeze({
    forget: _0x148bfd,
    read: _0xd1b77f,
    transition: _0xd40c34
  });
}
export function isRendererMediaSlotStable(_0x4d5ad4) {
  return isStableState(_0x4d5ad4 || {});
}
export const __rendererMediaSlotLifecycleForTest = Object.freeze({
  hasStrictPresentedFrameFacts: hasStrictPresentedFrameFacts
});
