export function createPromptExpansionMotion(element_2a31f9) {
  const defaultView = element_2a31f9.ownerDocument.defaultView;
  let _0xaf0b64 = null;
  let _0x58e367 = null;
  function _0x225114() {
    const _0x52ccac = _0xaf0b64;
    _0xaf0b64 = null;
    _0x52ccac?.cancel();
    _0x58e367?.cancel();
    _0x58e367 = null;
  }
  function _0x1f92d7(_0x5a8c77, _0x3fd019, {
    overlay: _0x34c6f4,
    closing = false,
    onFinish: _0x50fad0
  } = {}) {
    const _0x172298 = _0x34c6f4 ? defaultView.getComputedStyle(_0x34c6f4).opacity : "1";
    _0x225114();
    if (defaultView.matchMedia("(prefers-reduced-motion: reduce)").matches) {
      _0x50fad0?.();
      return;
    }
    const boundingClientRect = element_2a31f9.getBoundingClientRect();
    const _0x5c738b = _0x3fd019 || boundingClientRect;
    if (!boundingClientRect.width || !boundingClientRect.height || !_0x5a8c77?.width || !_0x5c738b.width) {
      _0x50fad0?.();
      return;
    }
    const _0x1b6cef = node => "translate(" + (node.x - boundingClientRect.x) + "px, " + (node.y - boundingClientRect.y) + "px) scale(" + node.width / boundingClientRect.width + ", " + node.height / boundingClientRect.height + ")";
    const _0x50bfe7 = {
      duration: closing ? 240 : 320,
      easing: "cubic-bezier(0.22, 1, 0.36, 1)",
      fill: "both"
    };
    const _0x1f7ec9 = element_2a31f9.animate([{
      transform: _0x1b6cef(_0x5a8c77),
      transformOrigin: "0 0",
      filter: "blur(0px)"
    }, {
      offset: 0.35,
      filter: "blur(1.5px)"
    }, {
      transform: _0x1b6cef(_0x5c738b),
      transformOrigin: "0 0",
      filter: "blur(0px)"
    }], _0x50bfe7);
    _0x1f7ec9.id = "prompt-expansion";
    _0xaf0b64 = _0x1f7ec9;
    if (_0x34c6f4) {
      _0x58e367 = _0x34c6f4.animate({
        opacity: closing ? [_0x172298, 0] : [0, 1]
      }, _0x50bfe7);
    }
    _0x1f7ec9.finished.then(() => {
      if (_0xaf0b64 !== _0x1f7ec9) {
        return;
      }
      _0x225114();
      _0x50fad0?.();
    }).catch(() => {});
  }
  return {
    play: _0x1f92d7,
    cancel: _0x225114
  };
}
