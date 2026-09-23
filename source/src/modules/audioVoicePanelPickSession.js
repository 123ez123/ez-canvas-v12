import { createLinkCursor, getCursorSize } from "./cursorUtils.js";
const VIDEO_NODE_TYPES = new Set(["source-video", "ai-video", "video"]);
const AUDIO_NODE_TYPES = new Set(["source-audio", "ai-audio", "audio"]);
const SOURCE_NODE_TYPES = new Set([...VIDEO_NODE_TYPES, ...AUDIO_NODE_TYPES]);
const CANVAS_NODE_SELECTOR = ".v2-node, .v2-fast-preview-node";
export const AUDIO_VOICE_BATCH_AUDIO_PICK_ID = "__audioVoiceSelectedSegments__";
export function isAudioVoiceVideoNode(_0x524483 = {}) {
  return VIDEO_NODE_TYPES.has(String(_0x524483?.type || "").trim());
}
export function isAudioVoiceAudioNode(_0x4acaea = {}) {
  return AUDIO_NODE_TYPES.has(String(_0x4acaea?.type || "").trim());
}
export function isAudioVoiceSourceNode(_0x59fc29 = {}) {
  return SOURCE_NODE_TYPES.has(String(_0x59fc29?.type || "").trim());
}
export function resolveAudioVoiceSelectionTargetIds(_0x758fa7 = "", _0x2cc355 = [], _0x5bfea6 = [], _0xd1e9f7 = {}) {
  const _0x355cde = String(_0x758fa7 || "").trim();
  if (!_0x355cde) {
    return [];
  }
  const _0x2abe54 = String(_0xd1e9f7.batchId || AUDIO_VOICE_BATCH_AUDIO_PICK_ID);
  const set = new Set((Array.isArray(_0x5bfea6) ? _0x5bfea6 : []).map(_0x80cb43 => String(_0x80cb43?.id || "").trim()).filter(Boolean));
  const _0x54317e = _0x2cc355 instanceof Set ? _0x2cc355 : new Set(Array.isArray(_0x2cc355) ? _0x2cc355 : []);
  const _0x253df8 = [...set].filter(_0x544419 => _0x54317e.has(_0x544419));
  if (_0x355cde === _0x2abe54) {
    return _0x253df8;
  }
  if (_0x54317e.has(_0x355cde) && _0x253df8.length > 1) {
    return _0x253df8;
  }
  if (set.has(_0x355cde)) {
    return [_0x355cde];
  } else {
    return [];
  }
}
function getStateSnapshot(_0x27a10c) {
  return _0x27a10c?.getStateRaw?.() || _0x27a10c?.getState?.() || {};
}
function createConnectCursor() {
  try {
    return createLinkCursor({
      size: getCursorSize()
    });
  } catch {
    return createLinkCursor({
      size: "small"
    });
  }
}
export function createAudioVoicePanelPickSession({
  panel: _0x448505,
  noticeElement = null,
  store = null,
  documentObject = globalThis.document,
  windowObject = globalThis.window,
  getSegments = () => [],
  getSelectedSegmentIds = () => new Set(),
  doesSegmentSupportAudioReference = () => true,
  loadSourceNode = () => {},
  applyAudioReference = () => ({
    applied: false,
    appliedIds: [],
    reason: "no-target"
  }),
  syncSourceUi = () => {},
  syncAudioTargetUi = () => {},
  onAudioPickStateChange = null,
  text = _0x2e8512 => _0x2e8512,
  getConnectCursor = createConnectCursor
} = {}) {
  let _0x44b3ea = false;
  let element_5a0382 = null;
  let _0xa4de3f = "";
  let set = new Set();
  let element_44688e = null;
  let _0x19bff9 = null;
  let _0x62b544 = false;
  function _0x400fff() {
    return documentObject?.getElementById?.("v2-wrap") || null;
  }
  function _0x42e79d() {
    return Array.from(_0x400fff()?.querySelectorAll?.(CANVAS_NODE_SELECTOR) || []);
  }
  function _0x2aea1c() {
    return documentObject?.documentElement || globalThis.document?.documentElement || null;
  }
  function _0x51143f() {
    return getStateSnapshot(store).nodes || {};
  }
  function _0x2794cf(_0x511845, _0x54fb67) {
    windowObject?.showToast?.(_0x511845, _0x54fb67);
  }
  function _0x2e9a3a(_0x2d6a5d) {
    if (!noticeElement) {
      return;
    }
    noticeElement.textContent = text("source.pickNotice");
    noticeElement.hidden = _0x2d6a5d !== true;
  }
  function _0x58eb69() {
    const pickConnectMode = getStateSnapshot(store).pickConnectMode || null;
    if (pickConnectMode?.active) {
      store?.setPickConnectMode?.({
        active: false
      });
    }
  }
  function _0x4cd5d5() {
    element_5a0382?.classList?.remove?.("audio-voice-video-pick-hover");
    element_5a0382 = null;
  }
  function _0x1ea239() {
    element_44688e?.classList?.remove?.("audio-voice-audio-pick-hover");
    element_44688e = null;
  }
  function _0x9db293(_0x59761f) {
    if (element_5a0382 === _0x59761f) {
      return;
    }
    _0x4cd5d5();
    if (!_0x59761f) {
      return;
    }
    element_5a0382 = _0x59761f;
    element_5a0382.classList?.add?.("audio-voice-video-pick-hover");
  }
  function _0x194c93(_0x2ead9d) {
    if (element_44688e === _0x2ead9d) {
      return;
    }
    _0x1ea239();
    if (!_0x2ead9d) {
      return;
    }
    element_44688e = _0x2ead9d;
    element_44688e.classList?.add?.("audio-voice-audio-pick-hover");
  }
  function _0x2d04c4() {
    _0x42e79d().forEach(element_4ba69e => {
      element_4ba69e.classList?.remove?.("audio-voice-video-pick-accepted", "audio-voice-video-pick-disabled");
    });
  }
  function _0x458237() {
    _0x42e79d().forEach(element_a2dc06 => {
      element_a2dc06.classList?.remove?.("audio-voice-audio-pick-accepted", "audio-voice-audio-pick-disabled");
    });
  }
  function _0x195bbf() {
    const _0x5d1e9d = _0x51143f();
    _0x42e79d().forEach(element_33330f => {
      const _0x204be0 = String(element_33330f.id || element_33330f.dataset?.nodeId || "").trim();
      const isAudioVoiceSourceNode2 = isAudioVoiceSourceNode(_0x5d1e9d[_0x204be0]);
      element_33330f.classList?.toggle?.("audio-voice-video-pick-accepted", isAudioVoiceSourceNode2);
      element_33330f.classList?.toggle?.("audio-voice-video-pick-disabled", !isAudioVoiceSourceNode2);
    });
  }
  function _0x1ac5a6() {
    const _0x16481c = _0x51143f();
    _0x42e79d().forEach(element_1841a8 => {
      const _0x1cb666 = String(element_1841a8.id || element_1841a8.dataset?.nodeId || "").trim();
      const isAudioVoiceAudioNode2 = isAudioVoiceAudioNode(_0x16481c[_0x1cb666]);
      element_1841a8.classList?.toggle?.("audio-voice-audio-pick-accepted", isAudioVoiceAudioNode2);
      element_1841a8.classList?.toggle?.("audio-voice-audio-pick-disabled", !isAudioVoiceAudioNode2);
    });
  }
  function _0x7a687b() {
    if (_0x44b3ea) {
      _0x195bbf();
    }
    if (_0xa4de3f) {
      _0x1ac5a6();
    }
  }
  function _0x46fb95() {
    if (!_0x44b3ea && !_0xa4de3f) {
      return;
    }
    if (_0x62b544) {
      return;
    }
    _0x62b544 = true;
    const _0x24c981 = () => {
      _0x62b544 = false;
      if (!_0x44b3ea && !_0xa4de3f) {
        return;
      }
      _0x7a687b();
    };
    if (typeof windowObject?.requestAnimationFrame === "function") {
      windowObject.requestAnimationFrame(_0x24c981);
      return;
    }
    if (typeof windowObject?.setTimeout === "function") {
      windowObject.setTimeout(_0x24c981, 0);
      return;
    }
    _0x24c981();
  }
  function _0x404cf4(_0x1350cb) {
    return !!_0x1350cb?.classList?.contains?.("v2-node") || !!_0x1350cb?.classList?.contains?.("v2-fast-preview-node") || !!_0x1350cb?.querySelector?.(CANVAS_NODE_SELECTOR);
  }
  function _0xc83923(_0xf26537 = []) {
    return _0xf26537.some(_0x52c9eb => {
      if (_0x52c9eb?.type === "attributes") {
        return _0x404cf4(_0x52c9eb.target);
      }
      if (_0x52c9eb?.type !== "childList") {
        return false;
      }
      return Array.from(_0x52c9eb.addedNodes || []).some(_0x404cf4) || Array.from(_0x52c9eb.removedNodes || []).some(_0x404cf4);
    });
  }
  function _0x401ecb() {
    if (_0x19bff9) {
      return;
    }
    const _0x3cd466 = _0x400fff();
    const MutationObserver = windowObject?.MutationObserver || globalThis.MutationObserver;
    if (!_0x3cd466 || typeof MutationObserver !== "function") {
      return;
    }
    _0x19bff9 = new MutationObserver(_0x3fa02b => {
      if (_0xc83923(_0x3fa02b)) {
        _0x46fb95();
      }
    });
    _0x19bff9.observe(_0x3cd466, {
      attributeFilter: ["class"],
      attributes: true,
      childList: true,
      subtree: true
    });
  }
  function _0x4df82f() {
    _0x19bff9?.disconnect?.();
    _0x19bff9 = null;
    _0x62b544 = false;
  }
  function _0x35a495() {
    if (_0x44b3ea || _0xa4de3f) {
      return;
    }
    _0x4df82f();
  }
  function _0x7e07b4(_0x57665f, _0x573343) {
    const _0x472553 = _0x57665f?.closest?.(CANVAS_NODE_SELECTOR) || null;
    const _0xef109b = String(_0x472553?.id || _0x472553?.dataset?.nodeId || "").trim();
    if (!_0xef109b) {
      return {
        nodeElement: null,
        node: null,
        accepted: false
      };
    }
    const _0x563911 = _0x51143f()[_0xef109b] || null;
    return {
      nodeElement: _0x472553,
      node: _0x563911,
      accepted: _0x573343(_0x563911)
    };
  }
  function _0x516090(_0x584413) {
    if (!_0x44b3ea || _0x448505?.contains?.(_0x584413.target)) {
      return;
    }
    const {
      nodeElement: nodeElement,
      accepted: accepted
    } = _0x7e07b4(_0x584413.target, isAudioVoiceSourceNode);
    _0x9db293(accepted ? nodeElement : null);
  }
  function _0x4afe75(event) {
    if (!_0x44b3ea || _0x448505?.contains?.(event.target)) {
      return;
    }
    const {
      node: node,
      accepted: accepted
    } = _0x7e07b4(event.target, isAudioVoiceSourceNode);
    if (!node) {
      return;
    }
    event.preventDefault?.();
    event.stopPropagation?.();
    event.stopImmediatePropagation?.();
    if (!accepted) {
      _0x2794cf(text("toasts.sourcePickUnsupported"), "warn");
      return;
    }
    loadSourceNode(node, {
      markLastUsed: true
    });
    _0x53099f();
  }
  function _0x4e7114(event) {
    if (!_0x44b3ea || event.key !== "Escape") {
      return;
    }
    event.preventDefault?.();
    event.stopPropagation?.();
    _0x53099f({
      toastText: text("toasts.sourcePickCancelled")
    });
  }
  function _0x5a8387(_0x8d6734) {
    if (!_0xa4de3f || _0x448505?.contains?.(_0x8d6734.target)) {
      return;
    }
    const {
      nodeElement: nodeElement,
      accepted: accepted
    } = _0x7e07b4(_0x8d6734.target, isAudioVoiceAudioNode);
    _0x194c93(accepted ? nodeElement : null);
  }
  function _0x5b34fa(event) {
    if (!_0xa4de3f || _0x448505?.contains?.(event.target)) {
      return;
    }
    const {
      node: node,
      accepted: accepted
    } = _0x7e07b4(event.target, isAudioVoiceAudioNode);
    if (!node) {
      return;
    }
    event.preventDefault?.();
    event.stopPropagation?.();
    event.stopImmediatePropagation?.();
    if (!accepted) {
      _0x2794cf(text("toasts.audioPickUnsupported"), "warn");
      return;
    }
    const _0x3a1a31 = _0x1debf0(node);
    if (!_0x3a1a31.applied && _0x3a1a31.reason === "invalid") {
      _0x2794cf(text("toasts.audioPickInvalid"), "warn");
    }
  }
  function _0x35553b(event) {
    if (!_0xa4de3f || event.key !== "Escape") {
      return;
    }
    event.preventDefault?.();
    event.stopPropagation?.();
    _0x53bbc1({
      toastText: text("toasts.audioPickCancelled")
    });
  }
  function _0x53099f({
    toastText = ""
  } = {}) {
    documentObject?.body?.classList?.remove?.("audio-voice-video-pick-active");
    _0x2e9a3a(false);
    if (!_0x44b3ea) {
      return;
    }
    _0x44b3ea = false;
    _0x4cd5d5();
    _0x2d04c4();
    _0x448505?.classList?.remove?.("is-video-picking");
    _0x400fff()?.classList?.remove?.("is-connecting", "audio-voice-video-pick-mode");
    _0x35a495();
    const _0x240dc0 = _0x2aea1c();
    _0x240dc0?.classList?.remove?.("is-connecting-mode");
    _0x240dc0?.style?.removeProperty?.("--connect-cursor");
    documentObject?.removeEventListener?.("click", _0x4afe75, true);
    documentObject?.removeEventListener?.("pointermove", _0x516090, true);
    documentObject?.removeEventListener?.("keydown", _0x4e7114, true);
    syncSourceUi();
    if (toastText) {
      _0x2794cf(toastText, "info");
    }
  }
  function _0x5a2080({
    toggle = true
  } = {}) {
    if (_0x44b3ea) {
      if (toggle) {
        _0x53099f({
          toastText: text("toasts.sourcePickCancelled")
        });
      }
      return;
    }
    _0x58eb69();
    _0x53bbc1();
    _0x44b3ea = true;
    _0x448505?.classList?.add?.("is-video-picking");
    documentObject?.body?.classList?.add?.("audio-voice-video-pick-active");
    _0x2e9a3a(true);
    _0x400fff()?.classList?.add?.("is-connecting", "audio-voice-video-pick-mode");
    _0x401ecb();
    _0x195bbf();
    const _0x2ec642 = _0x2aea1c();
    _0x2ec642?.classList?.add?.("is-connecting-mode");
    _0x2ec642?.style?.setProperty?.("--connect-cursor", getConnectCursor());
    documentObject?.addEventListener?.("click", _0x4afe75, true);
    documentObject?.addEventListener?.("pointermove", _0x516090, true);
    documentObject?.addEventListener?.("keydown", _0x4e7114, true);
    syncSourceUi();
    _0x2794cf(text("toasts.sourcePickStarted"), "info");
  }
  function _0x279e58(_0x55d721) {
    const _0x5f17ce = String(_0x55d721 || "").trim();
    const segments = getSegments();
    const _0x2e2a37 = (Array.isArray(segments) ? segments : []).filter(_0x1d9921 => _0x1d9921?.status !== "removed");
    const audioVoiceSelectionTargetIds = resolveAudioVoiceSelectionTargetIds(_0x5f17ce, getSelectedSegmentIds(), _0x2e2a37);
    if (audioVoiceSelectionTargetIds.length <= 0) {
      return {
        eligible: false,
        reason: "no-target",
        targetIds: audioVoiceSelectionTargetIds
      };
    }
    const _0x467aaf = audioVoiceSelectionTargetIds.some(_0x506d4d => {
      const _0x3dcf48 = _0x2e2a37.find(_0x433084 => _0x433084?.id === _0x506d4d);
      return _0x3dcf48 && !doesSegmentSupportAudioReference(_0x3dcf48);
    });
    return {
      eligible: !_0x467aaf,
      reason: _0x467aaf ? "unsupported" : "",
      targetIds: audioVoiceSelectionTargetIds
    };
  }
  function _0x51d066({
    segmentId = ""
  } = {}) {
    return _0x279e58(segmentId).eligible;
  }
  function _0x53bbc1({
    toastText = ""
  } = {}) {
    if (!_0xa4de3f) {
      return;
    }
    const _0x3e702f = [...set];
    _0xa4de3f = "";
    set = new Set();
    _0x1ea239();
    _0x458237();
    _0x448505?.classList?.remove?.("is-audio-picking");
    _0x400fff()?.classList?.remove?.("is-connecting", "audio-voice-audio-pick-mode");
    _0x35a495();
    const _0x437c25 = _0x2aea1c();
    _0x437c25?.classList?.remove?.("is-connecting-mode");
    _0x437c25?.style?.removeProperty?.("--connect-cursor");
    documentObject?.removeEventListener?.("click", _0x5b34fa, true);
    documentObject?.removeEventListener?.("pointermove", _0x5a8387, true);
    documentObject?.removeEventListener?.("keydown", _0x35553b, true);
    syncAudioTargetUi(_0x3e702f);
    onAudioPickStateChange?.({
      active: false,
      segmentId: "",
      targetSegmentIds: []
    });
    if (toastText) {
      _0x2794cf(toastText, "info");
    }
  }
  function _0x2dc69c(_0x3d2243, {
    announce = true
  } = {}) {
    const _0xf5b660 = String(_0x3d2243 || "").trim();
    if (!_0xf5b660) {
      return;
    }
    const _0x51f72b = _0x279e58(_0xf5b660);
    const {
      targetIds: targetIds
    } = _0x51f72b;
    if (_0x51f72b.reason === "no-target") {
      _0x2794cf(text("toasts.selectSentenceForVoice"), "warn");
      return;
    }
    if (_0x51f72b.reason === "unsupported") {
      _0x2794cf(text("toasts.voiceCloneUnsupported"), "warn");
      return;
    }
    if (_0xa4de3f === _0xf5b660) {
      _0x53bbc1({
        toastText: text("toasts.audioPickCancelled")
      });
      return;
    }
    _0x58eb69();
    _0x53099f();
    _0x53bbc1();
    _0xa4de3f = _0xf5b660;
    set = new Set(targetIds);
    _0x448505?.classList?.add?.("is-audio-picking");
    _0x400fff()?.classList?.add?.("is-connecting", "audio-voice-audio-pick-mode");
    _0x401ecb();
    _0x1ac5a6();
    const _0x4ff933 = _0x2aea1c();
    _0x4ff933?.classList?.add?.("is-connecting-mode");
    _0x4ff933?.style?.setProperty?.("--connect-cursor", getConnectCursor());
    documentObject?.addEventListener?.("click", _0x5b34fa, true);
    documentObject?.addEventListener?.("pointermove", _0x5a8387, true);
    documentObject?.addEventListener?.("keydown", _0x35553b, true);
    syncAudioTargetUi(targetIds);
    onAudioPickStateChange?.({
      active: true,
      segmentId: _0xf5b660,
      targetSegmentIds: [...targetIds]
    });
    if (announce) {
      _0x2794cf(text("toasts.audioPickStarted"), "info");
    }
  }
  function _0x1debf0(_0x5690e6 = {}, {
    segmentId = ""
  } = {}) {
    const _0x15271f = String(segmentId || "").trim();
    if (_0x15271f && _0x15271f !== _0xa4de3f) {
      _0x2dc69c(_0x15271f, {
        announce: false
      });
      if (_0xa4de3f !== _0x15271f) {
        return {
          applied: false,
          reason: "no-target",
          appliedIds: []
        };
      }
    }
    if (!_0xa4de3f) {
      return {
        applied: false,
        reason: "not-picking",
        appliedIds: []
      };
    }
    const audioReference = applyAudioReference(_0x5690e6, [...set]);
    if (!audioReference?.appliedIds?.length) {
      return {
        applied: false,
        reason: audioReference?.reason || "invalid",
        appliedIds: []
      };
    }
    _0x53bbc1();
    _0x2794cf(audioReference.appliedIds.length > 1 ? text("toasts.audioPickBatchSelected", {
      count: audioReference.appliedIds.length
    }) : text("toasts.audioPickSelected"), "success");
    return {
      applied: true,
      reason: "",
      appliedIds: audioReference.appliedIds
    };
  }
  function _0x3a1ee8() {
    _0x53099f();
    _0x53bbc1();
  }
  function _0x359f5c() {
    return {
      sourceActive: _0x44b3ea,
      audioSegmentId: _0xa4de3f,
      audioTargetSegmentIds: [...set]
    };
  }
  function _0x2b512b() {
    _0x3a1ee8();
    _0x4df82f();
  }
  return {
    canSelectAudioReference: _0x51d066,
    destroy: _0x2b512b,
    getSnapshot: _0x359f5c,
    selectAudioReference: _0x1debf0,
    startAudioPick: _0x2dc69c,
    startSourcePick: _0x5a2080,
    stopAll: _0x3a1ee8
  };
}
