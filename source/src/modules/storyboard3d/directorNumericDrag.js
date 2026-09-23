export class DirectorNumericDrag {
  constructor(_0x4ebc0c) {
    this.timeline = _0x4ebc0c;
    this.onDown = _0x28bb41 => this.down(_0x28bb41);
  }
  bind(_0x56b506) {
    if (_0x56b506 === this.root) {
      return;
    }
    this.destroy();
    this.root = _0x56b506;
    _0x56b506?.addEventListener("pointerdown", this.onDown, true);
  }
  down(event) {
    const _0x443a76 = event.target.closest?.("[data-storyboard-3d-shot-timeline] label");
    const _0x155b44 = _0x443a76?.querySelector("input[type=\"number\"]");
    if (event.button !== 0 || !_0x155b44 || _0x155b44.disabled || event.target.closest("input,select,button")) {
      return;
    }
    const defaultView = _0x155b44.ownerDocument.defaultView;
    const value = _0x155b44.value;
    const _0x5f5681 = Number(_0x155b44.step) || 1;
    const _0x3ceba2 = Number(value);
    if (!Number.isFinite(_0x3ceba2)) {
      return;
    }
    const abortController = new defaultView.AbortController();
    let _0x3f228f = false;
    this.cancel?.();
    const _0x5a556a = _0x229881 => {
      abortController.abort();
      this.cancel = null;
      if (!_0x155b44.isConnected) {
        return;
      }
      if (_0x229881) {
        _0x155b44.value = value;
      } else if (_0x3f228f && _0x155b44.value !== value) {
        _0x155b44.dispatchEvent(new defaultView.Event("change", {
          bubbles: true
        }));
      }
    };
    this.cancel = () => _0x5a556a(true);
    defaultView.addEventListener("pointermove", event2 => {
      if (event2.pointerId !== event.pointerId || Math.abs(event2.clientX - event.clientX) < 4 && !_0x3f228f) {
        return;
      }
      _0x3f228f = true;
      event2.preventDefault();
      const _0x5dcf2f = _0x155b44.hasAttribute("min") ? Number(_0x155b44.min) : -Infinity;
      const _0x3a1468 = _0x155b44.hasAttribute("max") ? Number(_0x155b44.max) : Infinity;
      _0x155b44.value = String(Number(Math.max(_0x5dcf2f, Math.min(_0x3a1468, _0x3ceba2 + Math.round((event2.clientX - event.clientX) / (event2.shiftKey ? 20 : 4)) * _0x5f5681)).toFixed(6)));
    }, {
      signal: abortController.signal
    });
    defaultView.addEventListener("pointerup", event_313c57 => {
      if (event_313c57.pointerId === event.pointerId) {
        _0x5a556a(false);
      }
    }, {
      signal: abortController.signal
    });
    defaultView.addEventListener("pointercancel", this.cancel, {
      signal: abortController.signal
    });
  }
  destroy() {
    this.cancel?.();
    this.root?.removeEventListener("pointerdown", this.onDown, true);
    this.root = null;
  }
}
