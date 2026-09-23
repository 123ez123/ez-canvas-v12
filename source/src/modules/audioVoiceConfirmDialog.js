let audioVoiceConfirmSequence = 0;
function createElement(_0x5e2f85, _0x3814f6, _0x3902a0 = "", _0x527c27 = "") {
  const element = _0x5e2f85.createElement(_0x3814f6);
  if (_0x3902a0) {
    element.className = _0x3902a0;
  }
  if (_0x527c27) {
    element.textContent = _0x527c27;
  }
  return element;
}
export function createAudioVoiceConfirmDialog({
  root: _0x415314,
  documentObject = globalThis.document,
  windowObject = globalThis.window
} = {}) {
  let _0x4e6c91 = null;
  const _0x32b187 = (_0x102aaa = false) => {
    const _0x39fdf3 = _0x4e6c91;
    if (!_0x39fdf3) {
      return;
    }
    _0x4e6c91 = null;
    documentObject?.removeEventListener?.("keydown", _0x39fdf3.handleKeydown, true);
    _0x39fdf3.overlay?.remove?.();
    _0x39fdf3.resolve?.(_0x102aaa === true);
    _0x39fdf3.returnFocus?.focus?.();
  };
  const _0x2b90dc = ({
    className = "",
    title = "",
    message = "",
    cancelLabel = "取消",
    confirmLabel = "确定",
    returnFocus: _0x2494aa
  } = {}) => {
    _0x32b187(false);
    const body = documentObject?.body || _0x415314;
    if (!body || typeof documentObject?.createElement !== "function") {
      return Promise.resolve(false);
    }
    return new Promise(_0x936eae => {
      const element = createElement(documentObject, "div", ("custom-confirm-overlay " + className).trim());
      const element2 = createElement(documentObject, "div", "custom-confirm-box");
      const _0x72d6bb = ++audioVoiceConfirmSequence;
      const _0x25d4b8 = "audio-voice-action-confirm-title-" + _0x72d6bb;
      const _0x300753 = "audio-voice-action-confirm-message-" + _0x72d6bb;
      element2.setAttribute("role", "dialog");
      element2.setAttribute("aria-modal", "true");
      element2.setAttribute("aria-labelledby", _0x25d4b8);
      element2.setAttribute("aria-describedby", _0x300753);
      const element3 = createElement(documentObject, "div", "confirm-title", title);
      element3.id = _0x25d4b8;
      const element4 = createElement(documentObject, "div", "confirm-msg", message);
      element4.id = _0x300753;
      const element5 = createElement(documentObject, "div", "confirm-btns");
      const element6 = createElement(documentObject, "button", "confirm-btn confirm-cancel", cancelLabel);
      element6.type = "button";
      const element7 = createElement(documentObject, "button", "confirm-btn confirm-ok", confirmLabel);
      element7.type = "button";
      element5.append(element6, element7);
      element2.append(element3, element4, element5);
      element.appendChild(element2);
      const _0x3bc07b = _0x204d3e => {
        if (_0x4e6c91?.overlay !== element) {
          return;
        }
        _0x32b187(_0x204d3e);
      };
      const _0x10643c = event => {
        if (event.key === "Escape") {
          event.preventDefault?.();
          _0x3bc07b(false);
        } else if (event.key === "Enter") {
          event.preventDefault?.();
          _0x3bc07b(true);
        }
      };
      _0x4e6c91 = {
        overlay: element,
        resolve: _0x936eae,
        returnFocus: _0x2494aa,
        handleKeydown: _0x10643c
      };
      element6.addEventListener("click", () => _0x3bc07b(false));
      element7.addEventListener("click", () => _0x3bc07b(true));
      element.addEventListener("click", _0x2a51a7 => {
        if (_0x2a51a7.target === element) {
          _0x3bc07b(false);
        }
      });
      documentObject?.addEventListener?.("keydown", _0x10643c, true);
      body.appendChild(element);
      windowObject?.setTimeout?.(() => element6.focus?.(), 0);
    });
  };
  return Object.freeze({
    confirm: _0x2b90dc,
    close: _0x32b187,
    destroy: () => _0x32b187(false)
  });
}
