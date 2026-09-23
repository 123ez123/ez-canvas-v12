import { clampRectGroupTranslation } from "../../core/math.js";
import { applyManualBoxPreview, createPersonReplacementBoxDragPreview, getPersonReplacementBoxDragDistance } from "./personReplacementBoxDragPreview.js";
import { normalizePersonReplacementManualBoxEdit, normalizePersonReplacementManualSelection } from "./personReplacementManualBox.js";
const MANUAL_SELECTION_DRAG_THRESHOLD_PX = 4;
const DETECTION_BOX_SELECTOR = "[data-person-replacement-person-drop]";
const EDITABLE_DETECTION_BOX_SELECTOR = ".person-replacement-detection-box[data-person-id]";
const KEYBOARD_SELECTED_CLASS = "is-keyboard-selected";
const BATCH_SELECTED_CLASS = "is-batch-selected";
const FRONTMOST_CLASS = "is-frontmost";
function normalizeText(_0x5ff2e9, _0x4875e3 = "") {
  const _0x19f374 = String(_0x5ff2e9 ?? "").trim();
  return _0x19f374 || _0x4875e3;
}
function clamp(_0x8c413f, _0x2e0a1e, _0x5351fb, _0x34506f = _0x2e0a1e) {
  const _0xf7791 = Number(_0x8c413f);
  if (Number.isFinite(_0xf7791)) {
    return Math.min(_0x5351fb, Math.max(_0x2e0a1e, _0xf7791));
  } else {
    return _0x34506f;
  }
}
function requireFunction(_0x66e3c2, _0x36b2de, _0x532f91) {
  if (typeof _0x532f91 !== "function") {
    throw new TypeError(_0x66e3c2 + " requires " + _0x36b2de + ".");
  }
}
export function createPersonReplacementPersonBoxInteractionController({
  getRoot: _0xfc6ce6,
  getProject: _0x36a270,
  requestRender: _0xf9464f,
  runRequest: _0x45ae6d,
  updateStageA11y: _0x58d345,
  onDeletePeopleRequested: _0x1b7544,
  onManualPersonSelected: _0x4f9e78,
  onUpdatePeopleRequested: _0x6fed09,
  documentObject = globalThis.document,
  windowObject = globalThis.window || globalThis
} = {}) {
  const _0x5ac5e8 = "Person replacement person-box interaction";
  requireFunction(_0x5ac5e8, "getRoot", _0xfc6ce6);
  requireFunction(_0x5ac5e8, "getProject", _0x36a270);
  requireFunction(_0x5ac5e8, "requestRender", _0xf9464f);
  requireFunction(_0x5ac5e8, "runRequest", _0x45ae6d);
  requireFunction(_0x5ac5e8, "updateStageA11y", _0x58d345);
  let _0x5e68fa = false;
  let _0x4225b5 = null;
  let _0x1c9cb0 = null;
  let _0x488444 = "";
  let _0x25a8a4 = "";
  let set = new Set();
  let _0x175cdb = "";
  const _0x1a6216 = () => _0xfc6ce6() || null;
  const _0x4efd94 = () => _0x36a270() || {};
  function _0x13257a(_0x1c2bf3) {
    const text = normalizeText(_0x1c2bf3?.dataset?.shotId);
    const text2 = normalizeText(_0x1c2bf3?.dataset?.personId);
    if (text && text2) {
      return text + "" + text2;
    } else {
      return "";
    }
  }
  function _0x355880(event, _0x234735) {
    const _0x1f95e6 = _0x234735?.getBoundingClientRect?.();
    const _0x385812 = Math.max(1, Number(_0x1f95e6?.width) || Number(_0x234735?.clientWidth) || 1);
    const _0x334426 = Math.max(1, Number(_0x1f95e6?.height) || Number(_0x234735?.clientHeight) || 1);
    return {
      x: clamp((Number(event?.clientX) - Number(_0x1f95e6?.left || 0)) / _0x385812, 0, 1, 0),
      y: clamp((Number(event?.clientY) - Number(_0x1f95e6?.top || 0)) / _0x334426, 0, 1, 0)
    };
  }
  function _0x268129() {
    const _0xcbdc5a = Boolean(_0x488444 && _0x25a8a4);
    _0x488444 = "";
    _0x25a8a4 = "";
    _0x1a6216()?.querySelectorAll?.(".person-replacement-detection-box." + KEYBOARD_SELECTED_CLASS)?.forEach?.(element_472e4d => {
      element_472e4d.classList?.remove?.(KEYBOARD_SELECTED_CLASS);
    });
    return _0xcbdc5a;
  }
  function _0x1093ae(element_245f47, {
    focus = true
  } = {}) {
    const _0xcc1f55 = _0x4efd94();
    const text = normalizeText(element_245f47?.dataset?.shotId || _0xcc1f55.workspace?.selectedShotId);
    const text2 = normalizeText(element_245f47?.dataset?.personId);
    if (!text || !text2) {
      return false;
    }
    _0x488444 = text;
    _0x25a8a4 = text2;
    _0x1a6216()?.querySelectorAll?.(".person-replacement-detection-box." + KEYBOARD_SELECTED_CLASS)?.forEach?.(element_d5344f => {
      if (element_d5344f === element_245f47) {
        return;
      }
      element_d5344f.classList?.remove?.(KEYBOARD_SELECTED_CLASS);
    });
    element_245f47.classList?.add?.(KEYBOARD_SELECTED_CLASS);
    if (focus) {
      try {
        element_245f47.focus?.({
          preventScroll: true
        });
      } catch {
        element_245f47.focus?.();
      }
    }
    return true;
  }
  function _0x530185() {
    const _0x293fe2 = Array.from(_0x1a6216()?.querySelectorAll?.(DETECTION_BOX_SELECTOR) || []);
    _0x293fe2.forEach(element_5deb97 => {
      element_5deb97.classList?.remove?.(FRONTMOST_CLASS);
    });
    if (!_0x175cdb) {
      return;
    }
    const element_249a46 = _0x293fe2.find(_0x2d8797 => _0x13257a(_0x2d8797) === _0x175cdb);
    if (!element_249a46) {
      _0x175cdb = "";
      return;
    }
    element_249a46.classList?.add?.(FRONTMOST_CLASS);
  }
  function _0x58966f(_0x5e42b2) {
    const _0x14e423 = _0x13257a(_0x5e42b2);
    if (!_0x14e423) {
      return false;
    }
    _0x175cdb = _0x14e423;
    _0x530185();
    return true;
  }
  function _0x1be93a() {
    const _0xaf1f68 = Array.from(_0x1a6216()?.querySelectorAll?.(DETECTION_BOX_SELECTOR) || []);
    const set2 = new Set(_0xaf1f68.map(_0x13257a).filter(Boolean));
    set = new Set([...set].filter(_0x493642 => set2.has(_0x493642)));
    _0xaf1f68.forEach(element_5e3f16 => {
      element_5e3f16.classList?.toggle?.(BATCH_SELECTED_CLASS, set.has(_0x13257a(element_5e3f16)));
    });
  }
  function _0x113114() {
    if (!set.size) {
      return false;
    }
    set = new Set();
    _0x1be93a();
    return true;
  }
  function _0x15bf17(_0x5251b8, _0x570459 = []) {
    const text = normalizeText(_0x5251b8);
    set = new Set((Array.isArray(_0x570459) ? _0x570459 : []).map(normalizeText).filter(Boolean).map(_0x3750d1 => text + "" + _0x3750d1));
    _0x268129();
    _0x1be93a();
    return set.size > 0;
  }
  function _0x1ed7ef() {
    const _0x279e9f = [];
    const _0xc90331 = _0x4efd94();
    (Array.isArray(_0xc90331.shots) ? _0xc90331.shots : []).forEach(_0x5d1987 => {
      (Array.isArray(_0x5d1987.people) ? _0x5d1987.people : []).forEach(_0x579ac6 => {
        const _0x5c49ba = _0x5d1987.id + "" + _0x579ac6.id;
        if (set.has(_0x5c49ba)) {
          _0x279e9f.push({
            shotId: _0x5d1987.id,
            person: _0x579ac6
          });
        }
      });
    });
    return _0x279e9f;
  }
  function _0x4c327f() {
    const _0x288dcb = _0x1a6216()?.querySelector?.("[data-story-marquee-surface=\"people\"]");
    try {
      _0x288dcb?.focus?.({
        preventScroll: true
      });
    } catch {
      _0x288dcb?.focus?.();
    }
  }
  function _0x24cb54(_0x557f38) {
    const _0xd2b0cc = _0x1c9cb0;
    if (!_0xd2b0cc) {
      return null;
    }
    const personReplacementBoxDragDistance = getPersonReplacementBoxDragDistance(_0x557f38, _0xd2b0cc);
    if (!_0xd2b0cc.hasDragged && personReplacementBoxDragDistance < MANUAL_SELECTION_DRAG_THRESHOLD_PX) {
      return _0xd2b0cc.items.map(_0x4bce8d => _0x4bce8d.originalBox);
    }
    _0xd2b0cc.hasDragged = true;
    const _0xec4f17 = _0x355880(_0x557f38, _0xd2b0cc.stage);
    const _0x270cba = {
      x: _0xec4f17.x - _0xd2b0cc.start.x,
      y: _0xec4f17.y - _0xd2b0cc.start.y
    };
    const _0x5e3ad7 = _0xd2b0cc.isBatchMove ? clampRectGroupTranslation(_0xd2b0cc.items.map(_0x283e86 => _0x283e86.originalBox), _0x270cba.x, _0x270cba.y) : _0x270cba;
    _0xd2b0cc.items.forEach(_0x4338dd => {
      _0x4338dd.currentBox = normalizePersonReplacementManualBoxEdit(_0x4338dd.originalBox, _0x5e3ad7, _0xd2b0cc.mode);
      applyManualBoxPreview(_0x4338dd.element, _0x4338dd.currentBox);
    });
    return _0xd2b0cc.items.map(_0x47cc96 => _0x47cc96.currentBox);
  }
  function _0x4741a4(_0x136fd3, {
    cancelled = false
  } = {}) {
    const _0x1fa6b5 = _0x1c9cb0;
    if (!_0x1fa6b5) {
      return false;
    }
    if (!cancelled && _0x136fd3) {
      _0x24cb54(_0x136fd3);
    }
    _0x1c9cb0 = null;
    _0x1fa6b5.cleanup?.();
    if (cancelled) {
      _0x1fa6b5.items.forEach(_0x51f363 => {
        applyManualBoxPreview(_0x51f363.element, _0x51f363.originalBox);
      });
      return true;
    }
    if (!_0x1fa6b5.hasDragged) {
      return true;
    }
    _0x6fed09({
      shotId: _0x1fa6b5.shotId,
      updates: _0x1fa6b5.items.map(_0x2ac56f => ({
        personId: _0x2ac56f.personId,
        bbox: _0x2ac56f.currentBox
      }))
    });
    if (_0x1fa6b5.isBatchMove) {
      _0x4c327f();
    }
    return true;
  }
  function _0x54957e(event, element_bd5695, {
    batch = false
  } = {}) {
    if (_0x1c9cb0 || Number(event?.button) > 0 || !element_bd5695) {
      return false;
    }
    const _0xcadf82 = _0x4efd94();
    const text = normalizeText(element_bd5695.dataset?.shotId || _0xcadf82.workspace?.selectedShotId);
    const text2 = normalizeText(element_bd5695.dataset?.personId);
    const _0x59378a = (Array.isArray(_0xcadf82.shots) ? _0xcadf82.shots : []).find(_0x313afc => _0x313afc.id === text);
    const _0x3660dc = _0x59378a?.people?.find(_0x3814bd => _0x3814bd.id === text2);
    const bbox = _0x3660dc?.locator?.bbox || _0x3660dc?.bbox;
    const element_52c77f = element_bd5695.closest?.("[data-person-replacement-keyframe-stage]");
    const _0x4bd27b = batch && set.has(_0x13257a(element_bd5695));
    if (!element_52c77f || !bbox) {
      return false;
    }
    if (!_0x4bd27b) {
      _0x1093ae(element_bd5695);
    }
    const _0x435f16 = _0x355880(event, element_52c77f);
    const _0x293958 = _0x4bd27b ? "move" : normalizeText(event.target?.closest?.("[data-person-replacement-manual-resize]")?.dataset?.personReplacementManualResize, "move");
    const _0x58908f = _0x4bd27b ? Array.from(element_52c77f.querySelectorAll?.(".person-replacement-detection-box.is-batch-selected[data-person-id]") || []).map(_0x111775 => {
      const text3 = normalizeText(_0x111775.dataset?.personId);
      const _0x1f9505 = _0x59378a?.people?.find(_0x58f831 => _0x58f831.id === text3);
      const bbox2 = _0x1f9505?.locator?.bbox || _0x1f9505?.bbox;
      if (bbox2) {
        return {
          personId: text3,
          element: _0x111775,
          originalBox: {
            ...bbox2
          },
          currentBox: {
            ...bbox2
          }
        };
      } else {
        return null;
      }
    }).filter(Boolean) : [{
      personId: text2,
      element: element_bd5695,
      originalBox: {
        ...bbox
      },
      currentBox: {
        ...bbox
      }
    }];
    if (!_0x58908f.length) {
      return false;
    }
    const personReplacementBoxDragPreview = createPersonReplacementBoxDragPreview({
      getSession: () => _0x1c9cb0,
      applyPreview: _0x24cb54,
      threshold: MANUAL_SELECTION_DRAG_THRESHOLD_PX,
      windowObject: windowObject
    });
    const schedule = personReplacementBoxDragPreview.schedule;
    const _0x471471 = _0x50805c => _0x4741a4(_0x50805c);
    const _0x4c4ec4 = () => _0x4741a4(null, {
      cancelled: true
    });
    windowObject?.addEventListener?.("pointermove", schedule);
    windowObject?.addEventListener?.("pointerup", _0x471471, {
      once: true
    });
    windowObject?.addEventListener?.("pointercancel", _0x4c4ec4, {
      once: true
    });
    _0x1c9cb0 = {
      shotId: text,
      stage: element_52c77f,
      mode: _0x293958,
      isBatchMove: _0x4bd27b,
      start: _0x435f16,
      startClientX: Number.isFinite(Number(event?.clientX)) ? Number(event.clientX) : 0,
      startClientY: Number.isFinite(Number(event?.clientY)) ? Number(event.clientY) : 0,
      hasDragged: false,
      items: _0x58908f,
      cleanup: () => {
        personReplacementBoxDragPreview.cancel();
        windowObject?.removeEventListener?.("pointermove", schedule);
        windowObject?.removeEventListener?.("pointerup", _0x471471);
        windowObject?.removeEventListener?.("pointercancel", _0x4c4ec4);
      }
    };
    event.preventDefault?.();
    event.stopPropagation?.();
    return true;
  }
  function _0xb91c07(_0x5e4428) {
    const _0x347781 = _0x4225b5;
    if (!_0x347781?.preview) {
      return;
    }
    const personReplacementManualSelection = normalizePersonReplacementManualSelection(_0x347781.start, _0x5e4428);
    if (!personReplacementManualSelection) {
      return;
    }
    _0x347781.preview.style?.setProperty?.("--selection-x", personReplacementManualSelection.x * 100 + "%");
    _0x347781.preview.style?.setProperty?.("--selection-y", personReplacementManualSelection.y * 100 + "%");
    _0x347781.preview.style?.setProperty?.("--selection-width", personReplacementManualSelection.width * 100 + "%");
    _0x347781.preview.style?.setProperty?.("--selection-height", personReplacementManualSelection.height * 100 + "%");
  }
  function _0x1e2219(event, {
    cancelled = false
  } = {}) {
    const _0x40c3e1 = _0x4225b5;
    if (!_0x40c3e1) {
      return false;
    }
    _0x4225b5 = null;
    _0x40c3e1.cleanup?.();
    _0x5e68fa = false;
    const _0x2cbd2e = event ? Math.hypot(Number(event.clientX) - _0x40c3e1.startClientX, Number(event.clientY) - _0x40c3e1.startClientY) : 0;
    const hasDragged = _0x40c3e1.hasDragged || _0x2cbd2e >= MANUAL_SELECTION_DRAG_THRESHOLD_PX;
    if (!cancelled && !hasDragged) {
      _0xf9464f();
      return true;
    }
    const _0x375680 = _0x355880(event, _0x40c3e1.stage);
    const _0x113815 = cancelled ? null : normalizePersonReplacementManualSelection(_0x40c3e1.start, _0x375680);
    if (_0x113815) {
      _0x45ae6d(_0x4f9e78, {
        shotId: _0x40c3e1.shotId,
        bbox: _0x113815
      });
    } else if (!cancelled) {
      windowObject?.showToast?.("框选范围太小，请完整框住需要替换的主体。", "info");
    }
    _0xf9464f();
    return true;
  }
  function _0x280fbd(event, element_2b19e6) {
    if (!_0x5e68fa || _0x4225b5 || !element_2b19e6) {
      return false;
    }
    const _0x5cdc1d = _0x4efd94();
    const _0x4ca60e = _0x355880(event, element_2b19e6);
    const _0x297406 = documentObject?.createElement?.("div") || null;
    if (_0x297406) {
      _0x297406.className = "person-replacement-manual-selection-preview";
      element_2b19e6.appendChild?.(_0x297406);
    }
    const _0x2b7efa = event2 => {
      if (Math.hypot(Number(event2.clientX) - Number(event.clientX), Number(event2.clientY) - Number(event.clientY)) >= MANUAL_SELECTION_DRAG_THRESHOLD_PX) {
        if (_0x4225b5) {
          _0x4225b5.hasDragged = true;
        }
      }
      _0xb91c07(_0x355880(event2, element_2b19e6));
    };
    const _0x2ce144 = _0x4b07a1 => _0x1e2219(_0x4b07a1);
    const _0x4bead3 = () => _0x1e2219(event, {
      cancelled: true
    });
    windowObject?.addEventListener?.("pointermove", _0x2b7efa);
    windowObject?.addEventListener?.("pointerup", _0x2ce144, {
      once: true
    });
    windowObject?.addEventListener?.("pointercancel", _0x4bead3, {
      once: true
    });
    _0x4225b5 = {
      shotId: normalizeText(element_2b19e6.dataset?.shotId || _0x5cdc1d.workspace?.selectedShotId),
      stage: element_2b19e6,
      start: _0x4ca60e,
      startClientX: Number(event.clientX),
      startClientY: Number(event.clientY),
      hasDragged: false,
      preview: _0x297406,
      cleanup: () => {
        windowObject?.removeEventListener?.("pointermove", _0x2b7efa);
        windowObject?.removeEventListener?.("pointerup", _0x2ce144);
        windowObject?.removeEventListener?.("pointercancel", _0x4bead3);
        _0x297406?.remove?.();
      }
    };
    _0xb91c07(_0x4ca60e);
    event.preventDefault?.();
    event.stopPropagation?.();
    return true;
  }
  function _0x3fa2fe() {
    if (_0x4225b5) {
      return _0x1e2219(null, {
        cancelled: true
      });
    }
    if (!_0x5e68fa) {
      return false;
    }
    _0x5e68fa = false;
    _0xf9464f();
    return true;
  }
  function _0x4d348c(_0x3d4ae5) {
    _0x5e68fa = _0x3d4ae5 === true;
    return _0x5e68fa;
  }
  function _0x1ffdfa() {
    if (!_0x488444 || !_0x25a8a4) {
      return false;
    }
    const _0x41d976 = _0x4efd94();
    const _0x4a49b6 = (Array.isArray(_0x41d976.shots) ? _0x41d976.shots : []).some(_0x24ba66 => _0x24ba66.id === _0x488444 && _0x24ba66.people?.some(_0x1efcc5 => _0x1efcc5.id === _0x25a8a4));
    const _0x286fd4 = _0x4a49b6 ? Array.from(_0x1a6216()?.querySelectorAll?.(EDITABLE_DETECTION_BOX_SELECTOR) || []).find(_0x3a31df => _0x3a31df.dataset?.shotId === _0x488444 && _0x3a31df.dataset?.personId === _0x25a8a4) : null;
    if (_0x286fd4) {
      return _0x1093ae(_0x286fd4);
    }
    _0x268129();
    return false;
  }
  function _0x1c9f03() {
    _0x530185();
    _0x1be93a();
  }
  function _0x555c8f({
    manualSelectionSurfaceActive: _0x373a2f
  } = {}) {
    if (typeof _0x373a2f === "boolean") {
      _0x4d348c(_0x373a2f);
    }
    _0x1c9f03();
    if (_0x5e68fa) {
      const _0x33a049 = _0x1a6216()?.querySelector?.("[data-person-replacement-keyframe-stage]");
      _0x33a049?.classList?.add?.("is-manual-selecting");
      _0x58d345(_0x33a049);
    }
    _0x1ffdfa();
  }
  function _0x410c48(_0x5c8440) {
    return _0x5c8440?.key === "Delete" || _0x5c8440?.key === "Del" || _0x5c8440?.code === "Delete" || normalizeText(_0x5c8440?.key).toLowerCase() === "d" || _0x5c8440?.code === "KeyD";
  }
  function _0x2e307c() {
    const _0x1c82f9 = _0x4efd94();
    const _0x509eca = (Array.isArray(_0x1c82f9.shots) ? _0x1c82f9.shots : []).find(_0x565dc7 => _0x565dc7.id === _0x488444);
    const _0x34e2ef = _0x509eca?.people?.find(_0x100bff => _0x100bff.id === _0x25a8a4);
    if (_0x34e2ef) {
      return {
        shot: _0x509eca,
        person: _0x34e2ef
      };
    } else {
      return null;
    }
  }
  function _0xf2a253(event, {
    deletionEnabled = false,
    isEditableTarget = false
  } = {}) {
    const _0x57d266 = _0x1ed7ef();
    const set2 = new Set(_0x57d266.map(_0x4910f5 => _0x4910f5.shotId));
    if (_0x57d266.length && set2.size === 1 && deletionEnabled && !isEditableTarget && !event?.repeat && !event?.ctrlKey && !event?.metaKey && !event?.altKey && _0x410c48(event)) {
      const [_0x41c395] = set2;
      const _0x5633ae = _0x57d266.map(_0x2d47ff => _0x2d47ff.person.id);
      event.preventDefault?.();
      event.stopPropagation?.();
      _0x113114();
      _0x45ae6d(_0x1b7544, {
        shotId: _0x41c395,
        personIds: _0x5633ae
      });
      return true;
    }
    if (_0x57d266.length && !isEditableTarget && event?.key === "Escape") {
      event.preventDefault?.();
      event.stopPropagation?.();
      _0x113114();
      return true;
    }
    const _0x2b2a27 = _0x2e307c();
    if (_0x2b2a27 && deletionEnabled && !isEditableTarget && !event?.repeat && !event?.ctrlKey && !event?.metaKey && !event?.altKey && _0x410c48(event)) {
      event.preventDefault?.();
      event.stopPropagation?.();
      _0x268129();
      _0x45ae6d(_0x1b7544, {
        shotId: _0x2b2a27.shot.id,
        personIds: [_0x2b2a27.person.id]
      });
      return true;
    }
    return false;
  }
  function _0x594cde(_0x1354b4) {
    if (_0x1c9cb0) {
      _0x1354b4?.preventDefault?.();
      _0x1354b4?.stopPropagation?.();
      _0x4741a4(null, {
        cancelled: true
      });
      return true;
    }
    if (_0x5e68fa || _0x4225b5) {
      _0x1354b4?.preventDefault?.();
      _0x1354b4?.stopPropagation?.();
      _0x3fa2fe();
      return true;
    }
    return false;
  }
  function _0x2c27a0() {
    if (_0x1c9cb0) {
      _0x4741a4(null, {
        cancelled: true
      });
    }
    if (_0x4225b5) {
      const _0xc5c1ff = _0x4225b5;
      _0x4225b5 = null;
      _0xc5c1ff.cleanup?.();
    }
    _0x5e68fa = false;
    set = new Set();
    _0x488444 = "";
    _0x25a8a4 = "";
    _0x175cdb = "";
  }
  return Object.freeze({
    beginBoxEdit: _0x54957e,
    beginManualSelection: _0x280fbd,
    bringBoxToFront: _0x58966f,
    cancelManualSelection: _0x3fa2fe,
    clearBatchSelection: _0x113114,
    clearKeyboardSelection: _0x268129,
    destroy: _0x2c27a0,
    focusBatchSelectionStage: _0x4c327f,
    handleEscape: _0x594cde,
    handleSelectionKeyDown: _0xf2a253,
    isManualSelectionActive: () => _0x5e68fa,
    restoreLayerState: _0x1c9f03,
    selectBatch: _0x15bf17,
    selectBox: _0x1093ae,
    setManualSelectionActive: _0x4d348c,
    syncAfterRender: _0x555c8f
  });
}
