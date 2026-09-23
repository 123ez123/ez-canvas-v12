import { createWorkspaceMenuController } from "../workspaceMenuController.js";
import { MATERIAL_TREE_CHEVRON_ICON_SVG } from "../../components/sharedIconMarkup.js";
export function bindStoryReplicationSelects(element_405579) {
  const ownerDocument = element_405579.ownerDocument;
  const defaultView = ownerDocument.defaultView;
  const _0xa5773a = [...element_405579.querySelectorAll("select")].map(_0x4c4243 => {
    const attribute = _0x4c4243.getAttribute("aria-label") || [...(_0x4c4243.labels?.[0]?.childNodes || [])].filter(_0x4492ac => _0x4492ac.nodeType === 3).map(_0x7df124 => _0x7df124.textContent).join("").trim();
    const element = ownerDocument.createElement("span");
    element.className = "story-replication-select";
    const element2 = ownerDocument.createElement("button");
    element2.type = "button";
    element2.className = "story-replication-select-trigger";
    element2.setAttribute("aria-label", attribute);
    element2.setAttribute("aria-haspopup", "listbox");
    element2.setAttribute("aria-expanded", "false");
    const element3 = ownerDocument.createElement("span");
    const element4 = ownerDocument.createElement("span");
    element4.innerHTML = MATERIAL_TREE_CHEVRON_ICON_SVG;
    element4.setAttribute("aria-hidden", "true");
    element2.append(element3, element4);
    const element5 = ownerDocument.createElement("span");
    element5.className = "story-replication-select-menu";
    element5.setAttribute("popover", "manual");
    element5.setAttribute("role", "listbox");
    element5.setAttribute("aria-label", attribute);
    element5.setAttribute("aria-hidden", "true");
    element5.id = "replication-select-" + defaultView.crypto.randomUUID();
    element2.setAttribute("aria-controls", element5.id);
    for (const _0x123e06 of _0x4c4243.options) {
      const element6 = ownerDocument.createElement("button");
      element6.type = "button";
      element6.className = "story-replication-select-option";
      element6.setAttribute("role", "option");
      element6.dataset.value = _0x123e06.value;
      element6.textContent = _0x123e06.textContent;
      element6.disabled = _0x123e06.disabled;
      element6.tabIndex = -1;
      element5.append(element6);
    }
    const hidden = _0x4c4243.hidden;
    _0x4c4243.before(element);
    _0x4c4243.hidden = true;
    element.append(_0x4c4243, element2, element5);
    return {
      select: _0x4c4243,
      root: element,
      trigger: element2,
      text: element3,
      menu: element5,
      hidden: hidden
    };
  });
  const workspaceMenuController = createWorkspaceMenuController({
    root: element_405579,
    wrapperSelector: ".story-replication-select",
    triggerSelector: ".story-replication-select-trigger",
    menuSelector: ".story-replication-select-menu",
    optionSelector: ".story-replication-select-option"
  });
  let _0x2b6f27 = null;
  let _0x4c535d = 0;
  function _0x284fc5(_0x3f7c61 = false) {
    const _0x277fca = _0x2b6f27;
    _0x2b6f27 = null;
    defaultView.cancelAnimationFrame(_0x4c535d);
    workspaceMenuController.close();
    _0x277fca?.menu.hidePopover();
    ownerDocument.removeEventListener("pointerdown", _0x3a448a, true);
    if (_0x3f7c61 && _0x277fca?.trigger.isConnected) {
      _0x277fca.trigger.focus({
        preventScroll: true
      });
    }
  }
  function _0x3a448a(_0xee1128) {
    if (!_0x2b6f27?.root.contains(_0xee1128.target)) {
      _0x284fc5();
    }
  }
  function _0x22017b() {
    for (const _0x61498 of _0xa5773a) {
      const {
        select: select,
        trigger: trigger,
        text: text,
        menu: menu
      } = _0x61498;
      trigger.disabled = select.matches(":disabled");
      text.textContent = select.selectedOptions[0]?.textContent || "请选择";
      trigger.title = text.textContent;
      for (const element_23c8ca of menu.children) {
        element_23c8ca.setAttribute("aria-selected", String(element_23c8ca.dataset.value === select.value));
      }
      if (_0x2b6f27 === _0x61498 && trigger.disabled) {
        _0x284fc5();
      }
    }
  }
  function _0x437aa6() {
    if (!_0x2b6f27) {
      return;
    }
    const {
      trigger: trigger,
      menu: menu
    } = _0x2b6f27;
    if (!trigger.isConnected || !trigger.checkVisibility() || trigger.matches(":disabled")) {
      _0x284fc5();
      return;
    }
    const boundingClientRect = trigger.getBoundingClientRect();
    const _0x4a6619 = Math.min(Math.max(boundingClientRect.width, 160), defaultView.innerWidth - 24);
    const _0x135ffc = defaultView.innerHeight - boundingClientRect.bottom - 16;
    const _0x23e214 = boundingClientRect.top - 16;
    const _0x258f1b = _0x135ffc < 160 && _0x23e214 > _0x135ffc;
    menu.style.width = _0x4a6619 + "px";
    menu.style.left = Math.max(12, Math.min(boundingClientRect.left, defaultView.innerWidth - _0x4a6619 - 12)) + "px";
    menu.style.maxHeight = Math.max(40, Math.min(280, _0x258f1b ? _0x23e214 : _0x135ffc)) + "px";
    menu.style.top = _0x258f1b ? "auto" : boundingClientRect.bottom + 4 + "px";
    menu.style.bottom = _0x258f1b ? defaultView.innerHeight - boundingClientRect.top + 4 + "px" : "auto";
    _0x4c535d = defaultView.requestAnimationFrame(_0x437aa6);
  }
  function _0x230a7a(_0x720a4a) {
    _0x284fc5();
    _0x22017b();
    if (!workspaceMenuController.open(_0x720a4a.root, _0x720a4a.trigger)) {
      return false;
    }
    _0x2b6f27 = _0x720a4a;
    _0x720a4a.menu.showPopover();
    _0x437aa6();
    ownerDocument.addEventListener("pointerdown", _0x3a448a, true);
    return true;
  }
  function _0x336d09(_0x32ca7b) {
    const _0x15030f = _0xa5773a.find(_0x3b6501 => _0x3b6501.root.contains(_0x32ca7b.target));
    if (!_0x15030f || _0x15030f.select.matches(":disabled")) {
      return;
    }
    if (_0x32ca7b.target.closest(".story-replication-select-trigger")) {
      if (_0x2b6f27 === _0x15030f) {
        _0x284fc5(true);
      } else if (_0x230a7a(_0x15030f)) {
        const _0x5b7b0f = _0x15030f.menu.querySelector("[aria-selected=\"true\"]:not(:disabled)") || _0x15030f.menu.querySelector("button:not(:disabled)");
        _0x5b7b0f?.focus({
          preventScroll: true
        });
        _0x5b7b0f?.scrollIntoView({
          block: "nearest"
        });
      }
    }
    const _0xda23f6 = _0x32ca7b.target.closest(".story-replication-select-option");
    if (!_0xda23f6 || _0xda23f6.disabled) {
      return;
    }
    _0x15030f.select.value = _0xda23f6.dataset.value;
    _0x22017b();
    _0x284fc5(true);
    _0x15030f.select.dispatchEvent(new defaultView.Event("change", {
      bubbles: true
    }));
  }
  function _0x362e56(event) {
    const _0x427a6d = _0xa5773a.find(_0x4d5471 => _0x4d5471.root.contains(event.target));
    if (!_0x427a6d || _0x427a6d.select.matches(":disabled")) {
      return;
    }
    if (event.target === _0x427a6d.trigger && ["ArrowDown", "ArrowUp"].includes(event.key) && _0x2b6f27 !== _0x427a6d) {
      if (!_0x230a7a(_0x427a6d)) {
        return;
      }
    }
    if (event.key === "Tab" && _0x2b6f27) {
      _0x284fc5(true);
      return;
    }
    if (workspaceMenuController.handleKeyDown(event)) {
      if (!_0x427a6d.root.classList.contains("is-open")) {
        _0x284fc5();
      } else if (_0x427a6d.menu.contains(ownerDocument.activeElement)) {
        ownerDocument.activeElement.scrollIntoView({
          block: "nearest"
        });
      }
    }
  }
  element_405579.addEventListener("click", _0x336d09);
  element_405579.addEventListener("keydown", _0x362e56);
  element_405579.addEventListener("change", _0x22017b);
  _0x22017b();
  return {
    sync: _0x22017b,
    close: _0x284fc5,
    destroy() {
      _0x284fc5();
      element_405579.removeEventListener("click", _0x336d09);
      element_405579.removeEventListener("keydown", _0x362e56);
      element_405579.removeEventListener("change", _0x22017b);
      for (const {
        select: select,
        root: root,
        hidden: hidden
      } of _0xa5773a) {
        root.before(select);
        select.hidden = hidden;
        root.remove();
      }
    }
  };
}
