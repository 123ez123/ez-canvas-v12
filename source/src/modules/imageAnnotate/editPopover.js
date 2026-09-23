import { positionAnchoredSubmenu } from "../../utils/submenuPosition.js";
import { beginModalInteraction } from "../../services/modalInteractionScope.js";
export function bindEditPopover(element_13fcff, _0xe32281, {
  onOpen: _0x3e83c0,
  onClose: _0x26ba27
} = {}) {
  const ownerDocument = element_13fcff.ownerDocument;
  const defaultView = ownerDocument.defaultView;
  let _0x194dcb = null;
  _0xe32281.tabIndex = -1;
  _0xe32281.hidden = true;
  ownerDocument.body.append(_0xe32281);
  element_13fcff.setAttribute("aria-expanded", "false");
  element_13fcff.setAttribute("aria-haspopup", "dialog");
  const _0x490925 = () => {
    if (_0xe32281.hidden) {
      return;
    }
    const boundingClientRect = element_13fcff.getBoundingClientRect();
    positionAnchoredSubmenu({
      submenu: _0xe32281,
      anchorRect: boundingClientRect,
      position: "fixed",
      horizontalPlacement: "center",
      verticalPlacement: boundingClientRect.top > _0xe32281.offsetHeight + 20 ? "above" : "below",
      verticalGap: 8,
      viewportWidth: defaultView.innerWidth,
      viewportHeight: defaultView.innerHeight
    });
  };
  const _0x26e4dc = (_0x4743d6 = false, _0xd40658 = null) => {
    if (_0xe32281.hidden) {
      return;
    }
    _0xe32281.hidden = true;
    element_13fcff.setAttribute("aria-expanded", "false");
    element_13fcff.classList.remove("active");
    _0x194dcb?.({
      restoreFocus: false
    });
    _0x194dcb = null;
    _0x26ba27?.(_0xd40658);
    if (_0x4743d6) {
      element_13fcff.focus();
    }
  };
  const _0x2966f9 = event_b18560 => {
    event_b18560.stopPropagation();
    if (!_0xe32281.hidden) {
      _0x26e4dc();
      return;
    }
    _0x3e83c0?.();
    _0xe32281.hidden = false;
    element_13fcff.setAttribute("aria-expanded", "true");
    element_13fcff.classList.add("active");
    _0x490925();
    _0x194dcb = beginModalInteraction({
      root: _0xe32281,
      returnFocus: element_13fcff,
      onClose: () => _0x26e4dc(true)
    });
  };
  const _0x5cfa24 = _0x11ff2f => {
    if (!element_13fcff.contains(_0x11ff2f.target) && !_0xe32281.contains(_0x11ff2f.target)) {
      _0x26e4dc(false, _0x11ff2f);
    }
  };
  const _0x133e70 = _0x1fccb0 => {
    if (!_0xe32281.contains(_0x1fccb0.target)) {
      _0x490925();
    }
  };
  element_13fcff.addEventListener("click", _0x2966f9);
  ownerDocument.addEventListener("pointerdown", _0x5cfa24, true);
  ownerDocument.addEventListener("scroll", _0x133e70, true);
  defaultView.addEventListener("resize", _0x490925);
  return {
    panel: _0xe32281,
    position: _0x490925,
    close: _0x26e4dc,
    destroy() {
      _0x26e4dc();
      element_13fcff.removeEventListener("click", _0x2966f9);
      ownerDocument.removeEventListener("pointerdown", _0x5cfa24, true);
      ownerDocument.removeEventListener("scroll", _0x133e70, true);
      defaultView.removeEventListener("resize", _0x490925);
      _0xe32281.remove();
    }
  };
}
