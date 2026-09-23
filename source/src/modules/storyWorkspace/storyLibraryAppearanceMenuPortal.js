function normalizeText(_0x179228) {
  return String(_0x179228 || "").trim();
}
export function createStoryLibraryAssignmentMenuPortal({
  storyRoot: element_d3ae50,
  windowObject = globalThis.window
} = {}) {
  let element_4669b3 = null;
  let element_6e61de = null;
  let _0x1e8a0e = null;
  let element_2c6844 = null;
  let element_2233cb = null;
  let element_1b4496 = null;
  let _0x1d8bfc = 0;
  function _0x2ea58b() {
    const documentElement = element_d3ae50?.ownerDocument?.documentElement;
    return {
      width: Number(windowObject?.innerWidth) || documentElement?.clientWidth || 0,
      height: Number(windowObject?.innerHeight) || documentElement?.clientHeight || 0
    };
  }
  function _0x2e90ef() {
    const element_3de826 = element_2c6844;
    const element_2702bb = element_2233cb;
    element_2c6844 = null;
    element_2233cb = null;
    element_1b4496 = null;
    if (!element_3de826) {
      return;
    }
    element_3de826.classList.remove("is-portaled");
    element_3de826.style.removeProperty("top");
    element_3de826.style.removeProperty("left");
    if (element_2702bb?.isConnected) {
      element_2702bb.appendChild(element_3de826);
    } else {
      element_3de826.remove();
    }
  }
  function _0x105fd1() {
    const element_a3ee80 = element_4669b3;
    const element_2a92e1 = element_6e61de;
    element_4669b3 = null;
    element_6e61de = null;
    _0x1e8a0e = null;
    if (!element_a3ee80) {
      return;
    }
    element_a3ee80.classList.remove("is-portaled");
    element_a3ee80.style.removeProperty("top");
    element_a3ee80.style.removeProperty("left");
    if (element_2a92e1?.isConnected) {
      element_2a92e1.appendChild(element_a3ee80);
    } else {
      element_a3ee80.remove();
    }
  }
  function _0x3f5d23() {
    if (!element_4669b3?.isConnected || !element_6e61de?.isConnected || !_0x1e8a0e?.isConnected) {
      return;
    }
    const boundingClientRect = element_6e61de.getBoundingClientRect();
    const boundingClientRect2 = element_4669b3.getBoundingClientRect();
    const _0x208301 = _0x2ea58b();
    const _0x4b6a19 = boundingClientRect.bottom + 10;
    const _0x52ef8a = boundingClientRect.top - boundingClientRect2.height - 10;
    const _0x104946 = _0x4b6a19 + boundingClientRect2.height <= _0x208301.height - 16 ? _0x4b6a19 : _0x52ef8a;
    const _0x18d23d = boundingClientRect.right - boundingClientRect2.width;
    const _0x2cfb45 = _0x208301.width - 16 - boundingClientRect2.width;
    const _0x210d0c = _0x208301.height - 16 - boundingClientRect2.height;
    element_4669b3.style.left = Math.max(16, Math.min(_0x2cfb45, _0x18d23d)) + "px";
    element_4669b3.style.top = Math.max(16, Math.min(_0x210d0c, _0x104946)) + "px";
  }
  function _0x1c6ca6() {
    if (!element_2c6844?.isConnected || !element_2233cb?.isConnected || !element_1b4496?.isConnected) {
      return;
    }
    const boundingClientRect = element_2233cb.getBoundingClientRect();
    const boundingClientRect2 = element_1b4496.getBoundingClientRect();
    const boundingClientRect3 = element_2c6844.getBoundingClientRect();
    const _0x2f6039 = _0x2ea58b();
    const _0x29b36f = boundingClientRect.right + 10;
    const _0x126924 = boundingClientRect.left - boundingClientRect3.width - 10;
    const _0xac2ae4 = _0x29b36f + boundingClientRect3.width <= _0x2f6039.width - 16 ? _0x29b36f : _0x126924;
    const _0x8edc6d = _0x2f6039.width - 16 - boundingClientRect3.width;
    const _0x17e6d2 = _0x2f6039.height - 16 - boundingClientRect3.height;
    element_2c6844.style.left = Math.max(16, Math.min(_0x8edc6d, _0xac2ae4)) + "px";
    element_2c6844.style.top = Math.max(16, Math.min(_0x17e6d2, boundingClientRect2.top)) + "px";
  }
  function _0x15faee() {
    _0x3f5d23();
    _0x1c6ca6();
  }
  function _0x46996f() {
    _0x15faee();
    if (!windowObject?.requestAnimationFrame) {
      return;
    }
    if (_0x1d8bfc) {
      windowObject.cancelAnimationFrame?.(_0x1d8bfc);
    }
    _0x1d8bfc = windowObject.requestAnimationFrame(() => {
      _0x1d8bfc = 0;
      _0x15faee();
    });
  }
  function _0x4a4129(_0x2eb564 = element_d3ae50) {
    if (element_2c6844 && (_0x2eb564 === element_d3ae50 || _0x2eb564?.contains?.(element_2233cb))) {
      _0x2e90ef();
    }
    _0x2eb564?.querySelectorAll?.("[data-story-library-appearance-target]")?.forEach(element_2030ba => {
      element_2030ba.classList.remove("is-active");
      element_2030ba.setAttribute("aria-expanded", "false");
    });
    _0x2eb564?.querySelectorAll?.("[data-story-library-appearance-menu]")?.forEach(element_4cfd5c => {
      element_4cfd5c.classList.remove("is-open");
      element_4cfd5c.setAttribute("aria-hidden", "true");
      element_4cfd5c.style.removeProperty("top");
      element_4cfd5c.style.removeProperty("left");
    });
  }
  function _0x75afab(element_3d0d34) {
    const _0xbe84dc = element_3d0d34?.closest?.("[data-story-library-target-menu]");
    const text = normalizeText(element_3d0d34?.dataset?.storyLibraryAppearanceTarget);
    const element_53a709 = [...(element_d3ae50?.querySelectorAll?.("[data-story-library-appearance-menu]") || [])].find(_0x1ab89e => normalizeText(_0x1ab89e.dataset.storyLibraryAppearanceMenu) === text);
    if (!_0xbe84dc || !text || !element_53a709) {
      return false;
    }
    _0x4a4129(_0xbe84dc);
    element_3d0d34.classList.add("is-active");
    element_3d0d34.setAttribute("aria-expanded", "true");
    element_2c6844 = element_53a709;
    element_2233cb = _0xbe84dc;
    element_1b4496 = element_3d0d34;
    element_d3ae50.appendChild(element_53a709);
    element_53a709.classList.add("is-portaled", "is-open");
    element_53a709.setAttribute("aria-hidden", "false");
    _0x1c6ca6();
    return true;
  }
  function _0x5b4210(element_b01ea4 = element_d3ae50) {
    _0x4a4129(element_d3ae50);
    if (element_4669b3 && (element_b01ea4 === element_d3ae50 || element_b01ea4?.contains?.(element_6e61de))) {
      _0x105fd1();
    }
    element_b01ea4?.querySelectorAll?.("[data-story-library-target-kind]")?.forEach(element_2419c4 => {
      element_2419c4.classList.remove("is-active");
      element_2419c4.setAttribute("aria-expanded", "false");
    });
    element_b01ea4?.querySelectorAll?.("[data-story-library-target-menu]")?.forEach(element_5aeaf3 => {
      element_5aeaf3.classList.remove("is-open");
      element_5aeaf3.setAttribute("aria-hidden", "true");
      element_5aeaf3.style.removeProperty("top");
      element_5aeaf3.style.removeProperty("left");
    });
    if (element_b01ea4?.matches?.(".story-library-add-menu-wrap")) {
      element_b01ea4.classList.remove("has-target-menu-open");
    }
    element_b01ea4?.querySelectorAll?.(".story-library-add-menu-wrap.has-target-menu-open")?.forEach(element_291d77 => element_291d77.classList.remove("has-target-menu-open"));
  }
  function _0x3671be(element_6f67e4) {
    const element_4bc4a8 = element_6f67e4?.closest?.(".story-library-add-menu-wrap");
    const text = normalizeText(element_6f67e4?.dataset?.storyLibraryTargetKind);
    const element_5f0f6f = [...(element_d3ae50?.querySelectorAll?.("[data-story-library-target-menu]") || [])].find(_0x55e13d => normalizeText(_0x55e13d.dataset.storyLibraryTargetMenu) === text);
    if (!element_4bc4a8 || !text || !element_5f0f6f) {
      return false;
    }
    const _0x5e8f51 = !element_5f0f6f.classList.contains("is-open");
    _0x5b4210(element_4bc4a8);
    if (!_0x5e8f51) {
      return false;
    }
    element_4bc4a8.classList.add("has-target-menu-open");
    element_6f67e4.classList.add("is-active");
    element_6f67e4.setAttribute("aria-expanded", "true");
    element_4669b3 = element_5f0f6f;
    element_6e61de = element_4bc4a8;
    _0x1e8a0e = element_6f67e4;
    element_d3ae50.appendChild(element_5f0f6f);
    element_5f0f6f.classList.add("is-portaled", "is-open");
    element_5f0f6f.setAttribute("aria-hidden", "false");
    _0x3f5d23();
    return true;
  }
  windowObject?.addEventListener?.("resize", _0x46996f);
  element_d3ae50?.addEventListener?.("scroll", _0x15faee, true);
  return Object.freeze({
    closeAppearance: _0x4a4129,
    openAppearance: _0x75afab,
    closeTarget: _0x5b4210,
    toggleTarget: _0x3671be,
    reposition: _0x15faee,
    destroy() {
      _0x5b4210();
      windowObject?.removeEventListener?.("resize", _0x46996f);
      if (_0x1d8bfc) {
        windowObject?.cancelAnimationFrame?.(_0x1d8bfc);
      }
      element_d3ae50?.removeEventListener?.("scroll", _0x15faee, true);
    }
  });
}
