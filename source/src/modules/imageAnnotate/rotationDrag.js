import { startMediaProgressDragSession } from "../../components/shared/mediaProgressDragSession.js";
export function getRotationDragValue(_0x29f7d8, _0x20c728, _0x13b899 = {}) {
  const _0x16c4a1 = _0x13b899.ctrlKey ? 0.1 : _0x13b899.shiftKey ? 5 : 1;
  return Math.round((_0x29f7d8 + Math.trunc(_0x20c728 / 6) * _0x16c4a1) * 10) / 10;
}
export function bindRotationDrag(element_102072, {
  read: _0x2b0033,
  preview: _0x5d395f,
  commit: _0x3f640e,
  cancel: _0xa04551
}) {
  const ownerDocument = element_102072.ownerDocument;
  const defaultView = ownerDocument.defaultView;
  let _0x2e8af8 = null;
  let _0x153d6d = null;
  let _0x544c92 = false;
  const _0x5637e3 = (_0xbf067e = false) => {
    if (!_0x2e8af8) {
      return;
    }
    const _0x43f7bf = _0x2e8af8;
    _0x2e8af8 = null;
    _0x153d6d?.dispose();
    _0x153d6d = null;
    ownerDocument.removeEventListener("keydown", _0x109e4b, true);
    if (element_102072.hasPointerCapture?.(_0x43f7bf.id)) {
      element_102072.releasePointerCapture(_0x43f7bf.id);
    }
    element_102072.classList.remove("is-dragging");
    _0x544c92 = _0x43f7bf.dragged;
    if (_0xbf067e) {
      _0xa04551();
    } else if (_0x43f7bf.dragged) {
      _0x3f640e(_0x43f7bf.last);
    } else {
      element_102072.focus();
      element_102072.select();
    }
  };
  const _0x49ed56 = event => {
    if (!_0x2e8af8 || event.pointerId !== _0x2e8af8.id) {
      return;
    }
    const _0x129f2c = event.clientX - _0x2e8af8.x;
    if (Math.abs(_0x129f2c) < 2 && !_0x2e8af8.dragged) {
      return;
    }
    event.preventDefault();
    _0x2e8af8.dragged = true;
    element_102072.classList.add("is-dragging");
    const _0x4f638b = event.ctrlKey ? "fine" : event.shiftKey ? "snap" : "normal";
    if (_0x4f638b !== _0x2e8af8.modifier) {
      _0x2e8af8.base = _0x2e8af8.last;
      _0x2e8af8.x = event.clientX;
      _0x2e8af8.modifier = _0x4f638b;
    }
    const rotationDragValue = getRotationDragValue(_0x2e8af8.base, event.clientX - _0x2e8af8.x, event);
    if (rotationDragValue === _0x2e8af8.last) {
      return;
    }
    _0x2e8af8.last = rotationDragValue;
    _0x5d395f(rotationDragValue);
  };
  const _0xa00a71 = () => _0x5637e3(true);
  const _0x109e4b = event => {
    if (event.key !== "Escape") {
      return;
    }
    event.preventDefault();
    event.stopImmediatePropagation();
    _0x5637e3(true);
  };
  const _0xb83b73 = event => {
    if (event.button !== 0 || element_102072.disabled) {
      return;
    }
    event.preventDefault();
    event.stopPropagation();
    _0x5637e3(true);
    _0x544c92 = false;
    const _0x4714fa = _0x2b0033();
    _0x2e8af8 = {
      id: event.pointerId,
      x: event.clientX,
      base: _0x4714fa,
      last: _0x4714fa,
      dragged: false,
      modifier: event.ctrlKey ? "fine" : event.shiftKey ? "snap" : "normal"
    };
    element_102072.setPointerCapture?.(event.pointerId);
    _0x153d6d = startMediaProgressDragSession({
      target: defaultView,
      pointerId: event.pointerId,
      onMove: _0x49ed56,
      onEnd: () => _0x5637e3(),
      onCancel: _0xa00a71
    });
    ownerDocument.addEventListener("keydown", _0x109e4b, true);
  };
  const _0x31a2b0 = event_3d5d51 => {
    if (!_0x544c92) {
      return;
    }
    _0x544c92 = false;
    event_3d5d51.preventDefault();
    event_3d5d51.stopImmediatePropagation();
  };
  element_102072.addEventListener("pointerdown", _0xb83b73);
  element_102072.addEventListener("click", _0x31a2b0, true);
  return () => {
    _0x5637e3(true);
    element_102072.removeEventListener("pointerdown", _0xb83b73);
    element_102072.removeEventListener("click", _0x31a2b0, true);
  };
}
