export function createProviderStatusTooltipController() {
  let element_4be229 = null;
  let _0x11c4f8 = null;
  function _0x4c70f6() {
    if (element_4be229) {
      return element_4be229;
    }
    const document = globalThis.document;
    if (!document?.body) {
      return null;
    }
    element_4be229 = document.createElement("div");
    element_4be229.className = "settings-provider-test-tooltip";
    element_4be229.setAttribute("role", "tooltip");
    element_4be229.hidden = true;
    document.body.appendChild(element_4be229);
    return element_4be229;
  }
  function _0x54bc07(_0x1305d) {
    return String(_0x1305d?.getAttribute("data-provider-test-tooltip") || "").trim();
  }
  function _0x25157e(element_d4c7c4) {
    if (!element_4be229 || !element_d4c7c4) {
      return;
    }
    const window = globalThis.window;
    if (!window) {
      return;
    }
    const element_5945cd = element_4be229;
    const boundingClientRect = element_d4c7c4.getBoundingClientRect();
    const boundingClientRect2 = element_5945cd.getBoundingClientRect();
    const _0x1a0a62 = 24;
    const top = element_d4c7c4.closest(".settings-modal")?.getBoundingClientRect().top ?? 0;
    const _0x520a55 = Math.max(_0x1a0a62, top + 10);
    const _0x1194fb = Math.max(_0x1a0a62, window.innerWidth - boundingClientRect2.width - _0x1a0a62);
    const _0x412693 = Math.min(_0x1194fb, Math.max(_0x1a0a62, boundingClientRect.left + boundingClientRect.width / 2 - boundingClientRect2.width / 2));
    const _0x2b1cbc = Math.max(_0x520a55, boundingClientRect.top - boundingClientRect2.height - 12);
    const _0x3e4e4a = Math.min(boundingClientRect2.width - 14, Math.max(14, boundingClientRect.left + boundingClientRect.width / 2 - _0x412693));
    element_5945cd.style.left = _0x412693 + "px";
    element_5945cd.style.top = _0x2b1cbc + "px";
    element_5945cd.style.setProperty("--settings-provider-test-tooltip-arrow-left", _0x3e4e4a + "px");
  }
  function _0x452a7d(_0x1143f0) {
    const _0x479530 = _0x54bc07(_0x1143f0);
    if (!_0x479530) {
      return;
    }
    const element_146f22 = _0x4c70f6();
    if (!element_146f22) {
      return;
    }
    _0x11c4f8 = _0x1143f0;
    element_146f22.textContent = _0x479530;
    element_146f22.hidden = false;
    _0x25157e(_0x1143f0);
    element_146f22.classList.add("is-visible");
  }
  function _0x47012c(_0x3a49fe = null) {
    if (_0x3a49fe && _0x11c4f8 !== _0x3a49fe) {
      return;
    }
    _0x11c4f8 = null;
    if (!element_4be229) {
      return;
    }
    element_4be229.classList.remove("is-visible");
    element_4be229.hidden = true;
  }
  function _0x12bc5c(element_4eb80b) {
    if (!element_4eb80b || element_4eb80b.dataset.providerTestTooltipBound === "1") {
      return;
    }
    element_4eb80b.dataset.providerTestTooltipBound = "1";
    element_4eb80b.addEventListener("pointerenter", () => _0x452a7d(element_4eb80b));
    element_4eb80b.addEventListener("pointerleave", () => _0x47012c(element_4eb80b));
    element_4eb80b.addEventListener("focus", () => _0x452a7d(element_4eb80b));
    element_4eb80b.addEventListener("blur", () => _0x47012c(element_4eb80b));
  }
  return {
    bind: _0x12bc5c,
    hide: _0x47012c
  };
}
