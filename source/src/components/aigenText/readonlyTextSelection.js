function getCaretRangeFromPoint(_0x31cee2, _0xc503a3, _0x56e2d7) {
  if (typeof _0x31cee2?.caretRangeFromPoint === "function") {
    return _0x31cee2.caretRangeFromPoint(_0xc503a3, _0x56e2d7);
  }
  const _0xc32fb9 = _0x31cee2?.caretPositionFromPoint?.(_0xc503a3, _0x56e2d7);
  if (!_0xc32fb9 || typeof _0x31cee2?.createRange !== "function") {
    return null;
  }
  const range = _0x31cee2.createRange();
  range.setStart(_0xc32fb9.offsetNode, _0xc32fb9.offset);
  return range;
}
function setSelection(_0x3a0245, _0x539b2c, _0x12c063) {
  const _0xf5ed44 = _0x3a0245?.getSelection?.();
  if (!_0xf5ed44 || !_0x539b2c || !_0x12c063) {
    return;
  }
  _0xf5ed44.removeAllRanges();
  if (typeof _0xf5ed44.setBaseAndExtent === "function") {
    _0xf5ed44.setBaseAndExtent(_0x539b2c.startContainer, _0x539b2c.startOffset, _0x12c063.startContainer, _0x12c063.startOffset);
    return;
  }
  const range = _0x539b2c.startContainer.ownerDocument.createRange();
  range.setStart(_0x539b2c.startContainer, _0x539b2c.startOffset);
  range.setEnd(_0x12c063.startContainer, _0x12c063.startOffset);
  _0xf5ed44.addRange(range);
}
function findActiveReadonlyTextRoot(_0x25b8e9) {
  if (!_0x25b8e9) {
    return null;
  }
  const element_15228 = _0x25b8e9.nodeType === 1 ? _0x25b8e9 : _0x25b8e9.parentElement;
  if (!element_15228) {
    return null;
  }
  if (typeof element_15228.closest === "function") {
    return element_15228.closest(".aigen-text-output.is-text-selection-active") || element_15228.closest("[data-readonly-text-selection-root=\"true\"]");
  }
  let element_2b800b = element_15228;
  while (element_2b800b) {
    if (element_2b800b.classList?.contains?.("aigen-text-output") && element_2b800b.classList?.contains?.("is-text-selection-active")) {
      return element_2b800b;
    }
    if (element_2b800b.dataset?.readonlyTextSelectionRoot === "true") {
      return element_2b800b;
    }
    element_2b800b = element_2b800b.parentElement;
  }
  return null;
}
function rangeTouchesActiveReadonlyText(_0x36460f, _0x2f20c9) {
  if (!_0x36460f) {
    return false;
  }
  if (findActiveReadonlyTextRoot(_0x36460f.commonAncestorContainer) || findActiveReadonlyTextRoot(_0x36460f.startContainer) || findActiveReadonlyTextRoot(_0x36460f.endContainer)) {
    return true;
  }
  const _0x544fae = Array.from(_0x2f20c9?.querySelectorAll?.(".aigen-text-output.is-text-selection-active, [data-readonly-text-selection-root=\"true\"]") || []);
  return _0x544fae.some(_0x38e0f6 => {
    try {
      if (typeof _0x36460f.intersectsNode === "function") {
        return _0x36460f.intersectsNode(_0x38e0f6);
      }
    } catch (error_1e8655) {
      return false;
    }
    return _0x38e0f6.contains?.(_0x36460f.startContainer) || _0x38e0f6.contains?.(_0x36460f.endContainer);
  });
}
export function hasActiveReadonlyTextSelection(_0x58bf60 = document) {
  const _0x10a45d = _0x58bf60?.getSelection?.();
  if (!_0x10a45d || _0x10a45d.isCollapsed || !String(_0x10a45d.toString?.() || "").trim()) {
    return false;
  }
  const _0x1b6c8b = Number(_0x10a45d.rangeCount) || 0;
  for (let _0x394603 = 0; _0x394603 < _0x1b6c8b; _0x394603 += 1) {
    if (rangeTouchesActiveReadonlyText(_0x10a45d.getRangeAt(_0x394603), _0x58bf60)) {
      return true;
    }
  }
  return false;
}
export function bindReadonlyTextSelection(element_21a7fe, _0x259cff = {}) {
  if (!element_21a7fe?.addEventListener) {
    return () => {};
  }
  const ownerDocument = element_21a7fe.ownerDocument || document;
  const defaultView = ownerDocument.defaultView || window;
  let _0x5a9802 = false;
  const _0x5509b9 = () => {
    if (_0x5a9802) {
      return;
    }
    _0x5a9802 = true;
    element_21a7fe.classList?.add("is-text-selection-active");
    _0x259cff.onActivate?.();
  };
  const _0x4df6ac = () => {
    if (!_0x5a9802) {
      return;
    }
    _0x5a9802 = false;
    _0x259cff.onDeactivate?.();
    element_21a7fe.classList?.remove("is-text-selection-active");
    ownerDocument.body?.classList.remove("is-aigen-text-selecting");
  };
  const _0x418480 = event => {
    if (event.button !== 0) {
      return;
    }
    if (event.target?.closest?.("a, button")) {
      return;
    }
    if (!_0x5a9802) {
      return;
    }
    event.preventDefault();
    event.stopPropagation();
    ownerDocument.body?.classList.add("is-aigen-text-selecting");
    const caretRangeFromPoint = getCaretRangeFromPoint(ownerDocument, event.clientX, event.clientY);
    const _0x4e0287 = event2 => {
      const caretRangeFromPoint2 = getCaretRangeFromPoint(ownerDocument, event2.clientX, event2.clientY);
      if (caretRangeFromPoint && caretRangeFromPoint2 && element_21a7fe.contains(caretRangeFromPoint.startContainer) && element_21a7fe.contains(caretRangeFromPoint2.startContainer)) {
        setSelection(defaultView, caretRangeFromPoint, caretRangeFromPoint2);
      }
      event2.preventDefault();
      event2.stopPropagation();
    };
    const _0x33301a = _0xbe3d55 => {
      _0x4e0287(_0xbe3d55);
      ownerDocument.body?.classList.remove("is-aigen-text-selecting");
      ownerDocument.removeEventListener("pointermove", _0x4e0287, true);
      ownerDocument.removeEventListener("pointerup", _0x33301a, true);
      ownerDocument.removeEventListener("pointercancel", _0x33301a, true);
    };
    ownerDocument.addEventListener("pointermove", _0x4e0287, true);
    ownerDocument.addEventListener("pointerup", _0x33301a, true);
    ownerDocument.addEventListener("pointercancel", _0x33301a, true);
  };
  const _0x5052c7 = event_58f59b => {
    event_58f59b.preventDefault();
    event_58f59b.stopPropagation();
    _0x5509b9();
  };
  const _0x30df17 = _0x1ab291 => {
    if (!_0x5a9802 || element_21a7fe.contains(_0x1ab291.target)) {
      return;
    }
    _0x4df6ac();
  };
  const _0x554072 = _0x6654b => {
    if (_0x6654b.key === "Escape") {
      _0x4df6ac();
    }
  };
  element_21a7fe.addEventListener("pointerdown", _0x418480, true);
  element_21a7fe.addEventListener("dblclick", _0x5052c7);
  ownerDocument.addEventListener("pointerdown", _0x30df17, true);
  ownerDocument.addEventListener("keydown", _0x554072, true);
  return () => {
    _0x4df6ac();
    element_21a7fe.removeEventListener("pointerdown", _0x418480, true);
    element_21a7fe.removeEventListener("dblclick", _0x5052c7);
    ownerDocument.removeEventListener("pointerdown", _0x30df17, true);
    ownerDocument.removeEventListener("keydown", _0x554072, true);
  };
}
