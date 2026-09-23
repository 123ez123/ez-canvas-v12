import { MATERIAL_TREE_CHEVRON_ICON_SVG } from "../../components/sharedIconMarkup.js";
export function createCollaborationSelect(element_45081c, _0x4620a8) {
  element_45081c.hidden = true;
  element_45081c.removeAttribute("aria-label");
  const element = document.createElement("div");
  element.className = "collaboration-select";
  const element2 = document.createElement("button");
  element2.type = "button";
  element2.className = "collaboration-button collaboration-select-trigger";
  element2.setAttribute("aria-label", _0x4620a8);
  element2.setAttribute("aria-haspopup", "listbox");
  const element3 = document.createElement("span");
  const element4 = document.createElement("span");
  element4.innerHTML = MATERIAL_TREE_CHEVRON_ICON_SVG;
  element2.append(element3, element4);
  const element5 = document.createElement("div");
  element5.className = "collaboration-select-menu";
  element5.setAttribute("popover", "manual");
  element5.setAttribute("role", "listbox");
  element5.setAttribute("aria-label", _0x4620a8);
  element5.id = "collaboration-select-" + crypto.randomUUID();
  element2.setAttribute("aria-controls", element5.id);
  element_45081c.before(element);
  element.append(element_45081c, element2, element5);
  let _0x253a98 = false;
  let _0x2c8562 = 0;
  let _0x1fa07c = "";
  function _0x5500a7(_0x5a8a2d = false) {
    if (!_0x253a98) {
      return;
    }
    _0x253a98 = false;
    cancelAnimationFrame(_0x2c8562);
    element5.hidePopover();
    element2.setAttribute("aria-expanded", "false");
    document.removeEventListener("pointerdown", _0x475a8a, true);
    if (_0x5a8a2d && element2.isConnected) {
      element2.focus();
    }
  }
  function _0x475a8a(_0x1cbefa) {
    if (!element.contains(_0x1cbefa.target)) {
      _0x5500a7();
    }
  }
  function _0x22521() {
    if (!_0x253a98) {
      return;
    }
    if (!element2.isConnected || !element2.checkVisibility()) {
      _0x5500a7();
      return;
    }
    const boundingClientRect = element2.getBoundingClientRect();
    const _0x56275c = Math.min(Math.max(boundingClientRect.width, 130), innerWidth - 24);
    element5.style.width = _0x56275c + "px";
    element5.style.left = Math.max(12, Math.min(boundingClientRect.right - _0x56275c, innerWidth - _0x56275c - 12)) + "px";
    const _0x1ffa48 = innerHeight - boundingClientRect.bottom - 16;
    const _0x30e68c = boundingClientRect.top - 16;
    const _0xd36853 = _0x1ffa48 < 120 && _0x30e68c > _0x1ffa48;
    element5.style.maxHeight = Math.max(40, Math.min(280, _0xd36853 ? _0x30e68c : _0x1ffa48)) + "px";
    element5.style.top = _0xd36853 ? "auto" : boundingClientRect.bottom + 4 + "px";
    element5.style.bottom = _0xd36853 ? innerHeight - boundingClientRect.top + 4 + "px" : "auto";
    _0x2c8562 = requestAnimationFrame(_0x22521);
  }
  function _0x12693b() {
    element2.disabled = element_45081c.disabled;
    element3.textContent = element_45081c.selectedOptions[0]?.textContent || "请选择";
    element2.title = element3.textContent;
    const _0x4b9979 = JSON.stringify([...element_45081c.options].map(_0x2cbc4f => [_0x2cbc4f.value, _0x2cbc4f.textContent, _0x2cbc4f.disabled, _0x2cbc4f.hidden]));
    if (_0x4b9979 !== _0x1fa07c) {
      _0x1fa07c = _0x4b9979;
      element5.replaceChildren();
      for (const _0x469c94 of element_45081c.options) {
        if (_0x469c94.hidden) {
          continue;
        }
        const element6 = document.createElement("button");
        element6.type = "button";
        element6.className = "collaboration-select-option";
        element6.setAttribute("role", "option");
        element6.textContent = _0x469c94.textContent;
        element6.dataset.value = _0x469c94.value;
        element6.disabled = _0x469c94.disabled;
        element6.addEventListener("click", () => {
          element_45081c.value = _0x469c94.value;
          _0x12693b();
          _0x5500a7(true);
          element_45081c.dispatchEvent(new Event("change", {
            bubbles: true
          }));
        });
        element5.append(element6);
      }
    }
    for (const element_2023ce of element5.children) {
      const _0x442078 = element_2023ce.dataset.value === element_45081c.value;
      element_2023ce.setAttribute("aria-selected", String(_0x442078));
      element_2023ce.tabIndex = _0x442078 ? 0 : -1;
    }
  }
  function _0x1c5e82() {
    if (element2.disabled) {
      return;
    }
    _0x12693b();
    _0x253a98 = true;
    element5.showPopover();
    element2.setAttribute("aria-expanded", "true");
    _0x22521();
    document.addEventListener("pointerdown", _0x475a8a, true);
    (element5.querySelector("[aria-selected=\"true\"]") || element5.firstElementChild)?.focus();
  }
  element2.addEventListener("click", () => _0x253a98 ? _0x5500a7(true) : _0x1c5e82());
  element2.addEventListener("keydown", event => {
    if (["ArrowDown", "ArrowUp"].includes(event.key)) {
      event.preventDefault();
      _0x1c5e82();
    }
  });
  element5.addEventListener("keydown", event => {
    if (event.key === "Escape") {
      event.preventDefault();
      event.stopPropagation();
      _0x5500a7(true);
    }
    if (event.key === "Tab") {
      _0x5500a7();
    }
    if (!["ArrowDown", "ArrowUp", "Home", "End"].includes(event.key)) {
      return;
    }
    event.preventDefault();
    const _0x436c0 = [...element5.children].filter(_0x3b0121 => !_0x3b0121.disabled);
    const _0x17f519 = _0x436c0.indexOf(document.activeElement);
    const _0x3c0854 = event.key === "Home" ? 0 : event.key === "End" ? _0x436c0.length - 1 : (_0x17f519 + (event.key === "ArrowDown" ? 1 : -1) + _0x436c0.length) % _0x436c0.length;
    _0x436c0[_0x3c0854]?.focus();
  });
  element2.setAttribute("aria-expanded", "false");
  _0x12693b();
  return {
    sync: _0x12693b,
    open: _0x1c5e82,
    close: _0x5500a7,
    trigger: element2,
    destroy() {
      _0x5500a7();
      element.remove();
    }
  };
}
