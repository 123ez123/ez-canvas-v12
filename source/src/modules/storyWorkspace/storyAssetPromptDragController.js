import { activateStoryPromptDropSelection, getStoryPromptDropRange, resolveStoryAssetDragPreview, STORY_ASSET_DRAG_PREVIEW_POINTER_GAP } from "./storyAssetDrag.js";
function normalizeText(_0x91bb) {
  return String(_0x91bb || "").trim();
}
export function createStoryAssetPromptDragController({
  root: _0x423661,
  documentObject = globalThis.document,
  windowObject = globalThis.window,
  insertMention = () => false,
  hideHoverPreview = () => {}
} = {}) {
  let _0x10f9c3 = null;
  let element_2afcaf = null;
  let element_20cef7 = null;
  let _0x97a97f = null;
  function _0xbb54d8(_0x2a7ba2) {
    const storyAssetDragPreview = resolveStoryAssetDragPreview(_0x2a7ba2);
    const element = storyAssetDragPreview.element;
    if (!element || !documentObject?.createElement) {
      return null;
    }
    const _0x466aef = element.getBoundingClientRect?.() || _0x2a7ba2?.getBoundingClientRect?.() || {};
    const _0x320b81 = Math.max(1, Number(_0x466aef.width) || 128);
    const _0x4543c6 = Math.max(1, Number(_0x466aef.height) || _0x320b81);
    const _0x2cde06 = Math.min(160, Math.max(96, _0x320b81));
    const _0x40fd40 = Math.max(54, Math.round(_0x2cde06 * _0x4543c6 / _0x320b81));
    const element2 = documentObject.createElement("div");
    element2.className = "story-asset-drag-preview";
    element2.dataset.storyAssetDragMediaType = storyAssetDragPreview.mediaType;
    element2.setAttribute("aria-hidden", "true");
    element2.style.width = Math.round(_0x2cde06) + "px";
    element2.style.height = Math.round(_0x40fd40) + "px";
    let element_487c5a = null;
    if (storyAssetDragPreview.url) {
      element_487c5a = documentObject.createElement("img");
      element_487c5a.src = storyAssetDragPreview.url;
      element_487c5a.alt = "";
      element_487c5a.draggable = false;
    } else if (storyAssetDragPreview.mediaType === "video") {
      const element3 = documentObject.createElement("canvas");
      const _0x29a05a = Math.max(1, Math.trunc(Number(element.videoWidth) || _0x320b81));
      const _0x15bd18 = Math.max(1, Math.trunc(Number(element.videoHeight) || _0x4543c6));
      element3.width = _0x29a05a;
      element3.height = _0x15bd18;
      try {
        const _0x553fd0 = element3.getContext?.("2d");
        _0x553fd0?.drawImage?.(element, 0, 0, _0x29a05a, _0x15bd18);
        if (_0x553fd0) {
          element_487c5a = element3;
        }
      } catch {
        element_487c5a = null;
      }
      if (!element_487c5a && typeof element.cloneNode === "function") {
        element_487c5a = element.cloneNode(true);
        element_487c5a.muted = true;
        element_487c5a.removeAttribute?.("controls");
        try {
          element_487c5a.currentTime = Number(element.currentTime) || 0;
        } catch {}
      }
    } else if (typeof element.cloneNode === "function") {
      element_487c5a = element.cloneNode(true);
    }
    if (!element_487c5a) {
      return null;
    }
    element2.appendChild(element_487c5a);
    documentObject.body?.appendChild?.(element2);
    element_2afcaf = element2;
    return element2;
  }
  function _0x4e52a9(event) {
    if (!element_2afcaf) {
      return;
    }
    const _0x49b320 = Number(event?.clientX) || 0;
    const _0x5406a8 = Number(event?.clientY) || 0;
    const _0x51ace7 = element_2afcaf.getBoundingClientRect?.() || {};
    const _0x1cab22 = Math.max(1, Number(_0x51ace7.width) || Number.parseFloat(element_2afcaf.style.width) || 1);
    const _0x599e9e = Math.max(1, Number(_0x51ace7.height) || Number.parseFloat(element_2afcaf.style.height) || 1);
    const POSITIVE_INFINITY = Number(windowObject?.innerWidth) || Number.POSITIVE_INFINITY;
    const POSITIVE_INFINITY2 = Number(windowObject?.innerHeight) || Number.POSITIVE_INFINITY;
    const _0x72a89a = 8;
    let _0x504752 = _0x49b320 + STORY_ASSET_DRAG_PREVIEW_POINTER_GAP;
    let _0x5428c6 = _0x5406a8 + STORY_ASSET_DRAG_PREVIEW_POINTER_GAP;
    if (_0x504752 + _0x1cab22 > POSITIVE_INFINITY - _0x72a89a) {
      _0x504752 = _0x49b320 - _0x1cab22 - STORY_ASSET_DRAG_PREVIEW_POINTER_GAP;
    }
    if (_0x5428c6 + _0x599e9e > POSITIVE_INFINITY2 - _0x72a89a) {
      _0x5428c6 = _0x5406a8 - _0x599e9e - STORY_ASSET_DRAG_PREVIEW_POINTER_GAP;
    }
    _0x504752 = Math.max(_0x72a89a, _0x504752);
    _0x5428c6 = Math.max(_0x72a89a, _0x5428c6);
    element_2afcaf.style.transform = "translate3d(" + _0x504752 + "px, " + _0x5428c6 + "px, 0)";
  }
  function _0x55664f() {
    _0x97a97f?.classList?.remove("is-story-asset-drop-caret-active");
    _0x97a97f = null;
    if (element_20cef7) {
      element_20cef7.hidden = true;
    }
  }
  function _0x35e976() {
    _0x10f9c3 = null;
    element_2afcaf?.remove?.();
    element_2afcaf = null;
    _0x55664f();
    _0x423661?.querySelectorAll?.(".is-story-asset-dragging")?.forEach?.(element_20c1e5 => {
      element_20c1e5.classList.remove("is-story-asset-dragging");
    });
    _0x423661?.querySelectorAll?.(".is-story-asset-drop-target")?.forEach?.(element_23fda6 => {
      element_23fda6.classList.remove("is-story-asset-drop-target");
    });
  }
  function _0x2854ba(event) {
    const _0x38e449 = event.target?.closest?.("[data-story-clip-prompt-surface]");
    if (_0x38e449) {
      return _0x38e449;
    }
    return documentObject.elementFromPoint?.(Number(event.clientX) || 0, Number(event.clientY) || 0)?.closest?.("[data-story-clip-prompt-surface]") || null;
  }
  function _0x4507cd(element_2cd96a, event) {
    const storyPromptDropRange = getStoryPromptDropRange(documentObject, element_2cd96a, event.clientX, event.clientY);
    if (!storyPromptDropRange) {
      _0x55664f();
      return null;
    }
    activateStoryPromptDropSelection(windowObject, element_2cd96a, storyPromptDropRange);
    _0x97a97f?.classList?.remove("is-story-asset-drop-caret-active");
    _0x97a97f = element_2cd96a;
    element_2cd96a.classList?.add("is-story-asset-drop-caret-active");
    const _0x16afd3 = storyPromptDropRange.getBoundingClientRect?.();
    const _0x3903ff = element_2cd96a.getBoundingClientRect?.();
    const _0x2efcc7 = windowObject?.getComputedStyle?.(element_2cd96a);
    const float = Number.parseFloat(_0x2efcc7?.lineHeight) || (Number.parseFloat(_0x2efcc7?.fontSize) || 14) * 1.5;
    const _0x5692b2 = Math.max(16, Math.min(36, Number(_0x16afd3?.height) || float));
    const _0x1f3afe = Number.isFinite(Number(_0x16afd3?.left)) ? Number(_0x16afd3.left) : Number(event.clientX) || 0;
    const _0x26d98b = Number(_0x16afd3?.height) > 0 ? Number(_0x16afd3.top) : (Number(event.clientY) || 0) - _0x5692b2 / 2;
    const _0x2b1b35 = Number(_0x3903ff?.top) + 4;
    const _0x201dc0 = Number(_0x3903ff?.bottom) - _0x5692b2 - 4;
    const _0xd8105b = Number.isFinite(_0x2b1b35) && Number.isFinite(_0x201dc0) && _0x201dc0 >= _0x2b1b35 ? Math.max(_0x2b1b35, Math.min(_0x201dc0, _0x26d98b)) : _0x26d98b;
    if (!element_20cef7) {
      element_20cef7 = documentObject.createElement("span");
      element_20cef7.className = "story-asset-drop-caret";
      element_20cef7.setAttribute("aria-hidden", "true");
      _0x423661?.appendChild?.(element_20cef7);
    }
    element_20cef7.style.left = Math.round(_0x1f3afe) + "px";
    element_20cef7.style.top = Math.round(_0xd8105b) + "px";
    element_20cef7.style.height = Math.round(_0x5692b2) + "px";
    element_20cef7.hidden = false;
    return storyPromptDropRange;
  }
  function _0x8a8067(event) {
    const _0x3a7cfb = event.target?.closest?.("[data-story-reference-asset]");
    const text = normalizeText(_0x3a7cfb?.dataset?.storyReferenceAsset);
    const _0x23b6b1 = Math.max(0, Math.trunc(Number(_0x3a7cfb?.dataset?.storyReferenceAssetIndex) || 0));
    if (!_0x3a7cfb || !text || event.button !== 0) {
      _0x10f9c3 = null;
      return false;
    }
    _0x10f9c3 = {
      assetId: text,
      assetIndex: _0x23b6b1,
      element: _0x3a7cfb,
      pointerId: event.pointerId,
      startX: Number(event.clientX) || 0,
      startY: Number(event.clientY) || 0,
      active: false
    };
    _0x3a7cfb.draggable = false;
    _0x3a7cfb.setPointerCapture?.(event.pointerId);
    return true;
  }
  function _0x1c9b59(event) {
    const event_c3e942 = _0x10f9c3;
    if (!event_c3e942 || event_c3e942.pointerId !== event.pointerId) {
      return false;
    }
    if (!event_c3e942.active) {
      const _0x1822f1 = (Number(event.clientX) || 0) - event_c3e942.startX;
      const _0x2c2650 = (Number(event.clientY) || 0) - event_c3e942.startY;
      if (Math.hypot(_0x1822f1, _0x2c2650) < 8) {
        return false;
      }
      event_c3e942.active = true;
      event_c3e942.element?.classList.add("is-story-asset-dragging");
      hideHoverPreview();
      _0xbb54d8(event_c3e942.element);
    }
    _0x4e52a9(event);
    _0x423661?.querySelectorAll?.(".is-story-asset-drop-target")?.forEach?.(element_25b612 => {
      element_25b612.classList.remove("is-story-asset-drop-target");
    });
    const _0x324ec6 = _0x2854ba(event);
    _0x324ec6?.classList.add("is-story-asset-drop-target");
    const _0x184971 = _0x324ec6?.querySelector?.("[data-story-clip-prompt]");
    event_c3e942.triggerRange = _0x184971 ? _0x4507cd(_0x184971, event) : null;
    if (!_0x324ec6) {
      _0x55664f();
    }
    event.preventDefault?.();
    return true;
  }
  function _0x3d3de1(event_3754a6, {
    cancelled = false
  } = {}) {
    const event_5be490 = _0x10f9c3;
    if (!event_5be490 || event_5be490.pointerId !== event_3754a6.pointerId) {
      return false;
    }
    const element_195f5d = cancelled ? null : _0x2854ba(event_3754a6);
    const active = event_5be490.active && Boolean(element_195f5d);
    _0x10f9c3 = null;
    event_5be490.element.draggable = true;
    if (event_5be490.element.hasPointerCapture?.(event_3754a6.pointerId)) {
      event_5be490.element.releasePointerCapture(event_3754a6.pointerId);
    }
    if (!event_5be490.active) {
      return false;
    }
    event_3754a6.preventDefault?.();
    event_3754a6.stopPropagation?.();
    const _0x3630e1 = active ? element_195f5d.querySelector?.("[data-story-clip-prompt]") : null;
    const _0x226c98 = active ? _0x4507cd(_0x3630e1, event_3754a6) || event_5be490.triggerRange : null;
    _0x35e976();
    if (active) {
      insertMention(event_5be490.assetId, {
        assetIndex: event_5be490.assetIndex,
        triggerRange: _0x226c98
      });
    }
    return true;
  }
  function _0x1226dc(event_174365) {
    if (!_0x1c9b59(event_174365)) {
      return;
    }
    event_174365.stopPropagation?.();
  }
  function _0xc80937(_0x308350) {
    _0x3d3de1(_0x308350);
  }
  function _0x57a14f(event_4f183d) {
    if (_0x3d3de1(event_4f183d, {
      cancelled: true
    })) {
      return;
    }
    if (_0x10f9c3?.pointerId === event_4f183d.pointerId) {
      _0x10f9c3 = null;
    }
  }
  return Object.freeze({
    begin: _0x8a8067,
    cancelSession: () => {
      _0x10f9c3 = null;
    },
    clear: _0x35e976,
    finish: _0x3d3de1,
    handleWindowPointerCancel: _0x57a14f,
    handleWindowPointerMove: _0x1226dc,
    handleWindowPointerUp: _0xc80937,
    hasSession: () => Boolean(_0x10f9c3),
    hideCaret: _0x55664f,
    isActive: () => _0x10f9c3?.active === true,
    showCaret: _0x4507cd
  });
}
