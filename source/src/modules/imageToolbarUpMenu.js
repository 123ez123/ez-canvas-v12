function escapeHtmlAttr(_0x1a8e88) {
  return String(_0x1a8e88 ?? "").replace(/&/g, "&amp;").replace(/"/g, "&quot;").replace(/</g, "&lt;").replace(/>/g, "&gt;");
}
function escapeHtmlText(_0x5c9a53) {
  return String(_0x5c9a53 ?? "").replace(/&/g, "&amp;").replace(/</g, "&lt;").replace(/>/g, "&gt;");
}
function normalizeOptions(_0x1fb544) {
  return (Array.isArray(_0x1fb544) ? _0x1fb544 : []).map(_0x230cad => {
    if (_0x230cad && typeof _0x230cad === "object" && !Array.isArray(_0x230cad)) {
      const _0x317eb5 = String(_0x230cad.value ?? "");
      return {
        value: _0x317eb5,
        label: String(_0x230cad.label ?? _0x317eb5),
        selectedLabel: String(_0x230cad.selectedLabel ?? _0x230cad.displayLabel ?? _0x230cad.label ?? _0x317eb5),
        tooltip: String(_0x230cad.tooltip || "").trim(),
        disabled: _0x230cad.disabled === true,
        attrs: _0x230cad.attrs && typeof _0x230cad.attrs === "object" ? _0x230cad.attrs : {}
      };
    }
    const _0x2c87ad = String(_0x230cad ?? "");
    return {
      value: _0x2c87ad,
      label: _0x2c87ad,
      selectedLabel: _0x2c87ad,
      tooltip: "",
      disabled: false,
      attrs: {}
    };
  });
}
function getSelectedOption(_0x31342e, _0x31890b) {
  const _0xc2fb07 = String(_0x31890b ?? "");
  return _0x31342e.find(_0xc8ad0 => _0xc8ad0.value === _0xc2fb07) || _0x31342e[0] || null;
}
function renderExtraAttrs(_0x41a346 = {}) {
  return Object.entries(_0x41a346).map(([_0xe3fb61, _0xf224fc]) => {
    const _0x186116 = String(_0xe3fb61 || "").trim();
    if (!_0x186116) {
      return "";
    }
    if (_0xf224fc === false || _0xf224fc === null || _0xf224fc === undefined) {
      return "";
    }
    if (_0xf224fc === true) {
      return " " + escapeHtmlAttr(_0x186116);
    }
    return " " + escapeHtmlAttr(_0x186116) + "=\"" + escapeHtmlAttr(_0xf224fc) + "\"";
  }).join("");
}
function renderCaret() {
  return "<svg class=\"image-toolbar-up-menu-caret\" width=\"10\" height=\"10\" viewBox=\"0 0 24 24\" fill=\"none\" stroke=\"currentColor\" stroke-width=\"2\" aria-hidden=\"true\"><polyline points=\"6 9 12 15 18 9\"></polyline></svg>";
}
export function renderToolbarUpMenu({
  fieldId = "",
  value = "",
  options = [],
  wrapClass = "v2-expand-wrap",
  buttonClass = "v2-expand-toolbar-btn",
  triggerClass = "",
  labelClass = "",
  menuClass = "v2-expand-menu",
  itemClass = "v2-expand-menu-item",
  openClass = "open",
  title = "",
  menuTitle = "",
  iconHtml = "",
  selectedLabel = "",
  disabled = false,
  itemsOnly = false,
  itemValueAttrs = []
} = {}) {
  const _0x5e1d5a = String(fieldId || "").trim();
  const options2 = normalizeOptions(options);
  const selectedOption = getSelectedOption(options2, value);
  const _0x55b949 = String(selectedLabel || selectedOption?.selectedLabel || selectedOption?.label || value || "");
  const _0x54fa42 = Array.isArray(itemValueAttrs) ? itemValueAttrs : [];
  const _0x3a0921 = options2.map(_0xd36e74 => {
    const _0x302aef = _0xd36e74.value === String(value ?? "");
    const disabled2 = disabled || _0xd36e74.disabled;
    const _0x30c7e1 = _0xd36e74.tooltip ? " title=\"" + escapeHtmlAttr(_0xd36e74.tooltip) + "\" data-tooltip=\"" + escapeHtmlAttr(_0xd36e74.tooltip) + "\"" : "";
    const _0x71c669 = _0x54fa42.map(_0x3bed38 => {
      const _0x203d2a = String(_0x3bed38 || "").trim();
      if (_0x203d2a) {
        return " " + escapeHtmlAttr(_0x203d2a) + "=\"" + escapeHtmlAttr(_0xd36e74.value) + "\"";
      } else {
        return "";
      }
    }).join("");
    return "<div class=\"floating-menu-item image-toolbar-up-menu-item " + escapeHtmlAttr(itemClass) + " " + (_0x302aef ? "active" : "") + " " + (disabled2 ? "disabled" : "") + "\" data-toolbar-up-menu-item data-toolbar-up-menu-field=\"" + escapeHtmlAttr(_0x5e1d5a) + "\" data-toolbar-up-menu-value=\"" + escapeHtmlAttr(_0xd36e74.value) + "\" data-toolbar-up-menu-label=\"" + escapeHtmlAttr(_0xd36e74.selectedLabel) + "\" data-disabled=\"" + (disabled2 ? "true" : "false") + "\"" + _0x71c669 + _0x30c7e1 + renderExtraAttrs(_0xd36e74.attrs) + "><span class=\"floating-menu-label\">" + escapeHtmlText(_0xd36e74.label) + "</span></div>";
  }).join("");
  const _0x17c691 = String(menuTitle || "").trim();
  const _0x216036 = _0x17c691 ? "<div class=\"floating-menu-title ui-schema-floating-menu-title image-toolbar-up-menu-title\">" + escapeHtmlText(_0x17c691) + "</div>" : "";
  if (itemsOnly) {
    return "" + _0x216036 + _0x3a0921;
  }
  const _0x375ddb = disabled ? " disabled aria-disabled=\"true\"" : "";
  const _0x495390 = title ? " title=\"" + escapeHtmlAttr(title) + "\"" : "";
  return "\n    <div class=\"" + escapeHtmlAttr(wrapClass) + " image-toolbar-up-menu\" data-toolbar-up-menu=\"" + escapeHtmlAttr(_0x5e1d5a) + "\">\n      <button type=\"button\" class=\"" + escapeHtmlAttr(buttonClass) + " " + escapeHtmlAttr(triggerClass) + " image-toolbar-up-menu-toggle " + (disabled ? "is-disabled" : "") + "\" data-toolbar-up-menu-toggle=\"" + escapeHtmlAttr(_0x5e1d5a) + "\"" + _0x495390 + _0x375ddb + ">\n        " + iconHtml + "\n        <span class=\"" + escapeHtmlAttr(labelClass) + " image-toolbar-up-menu-label\" data-toolbar-up-menu-label>" + escapeHtmlText(_0x55b949) + "</span>\n        " + renderCaret() + "\n      </button>\n      <div class=\"floating-menu image-toolbar-up-menu-menu " + escapeHtmlAttr(menuClass) + "\" data-toolbar-up-menu-menu=\"" + escapeHtmlAttr(_0x5e1d5a) + "\" data-toolbar-up-menu-open-class=\"" + escapeHtmlAttr(openClass) + "\">\n        " + _0x216036 + "\n        " + _0x3a0921 + "\n      </div>\n    </div>";
}
function getMenuOpenClass(_0x4eea56) {
  return String(_0x4eea56?.dataset?.toolbarUpMenuOpenClass || "open").trim() || "open";
}
function closeMenu(element_85bb04) {
  if (!element_85bb04?.classList) {
    return;
  }
  element_85bb04.classList.remove(getMenuOpenClass(element_85bb04));
  element_85bb04.classList.remove("open");
  element_85bb04.classList.remove("show");
}
function closeSiblingMenus(_0x4f9174, _0xe3e3a1 = null) {
  _0x4f9174?.querySelectorAll?.("[data-toolbar-up-menu-menu]")?.forEach(_0x8071c6 => {
    if (_0x8071c6 !== _0xe3e3a1) {
      closeMenu(_0x8071c6);
    }
  });
}
function syncMenuSelection({
  menu: element_184f7b,
  item: element_902bcc,
  value: _0x668a7e
}) {
  if (!element_184f7b || !element_902bcc) {
    return;
  }
  element_184f7b.querySelectorAll?.("[data-toolbar-up-menu-item]")?.forEach(element_4f4e4b => {
    element_4f4e4b.classList?.toggle?.("active", String(element_4f4e4b.dataset?.toolbarUpMenuValue ?? "") === String(_0x668a7e ?? ""));
  });
  const _0x5c32c0 = element_902bcc.closest?.("[data-toolbar-up-menu]");
  const _0x250afd = _0x5c32c0?.querySelector?.("[data-toolbar-up-menu-label]");
  if (_0x250afd) {
    _0x250afd.textContent = String(element_902bcc.dataset?.toolbarUpMenuLabel || element_902bcc.textContent || _0x668a7e || "").trim();
  }
}
export function bindToolbarUpMenus(element_1a1d6b, {
  onSelect: _0x204745,
  onBeforeOpen: _0x16358f
} = {}) {
  if (!element_1a1d6b?.addEventListener) {
    return () => {};
  }
  const _0x3c124e = event_c9bf80 => {
    const element_45200a = event_c9bf80.target?.closest?.("[data-toolbar-up-menu-toggle]");
    if (element_45200a && element_1a1d6b.contains?.(element_45200a)) {
      if (element_45200a.disabled === true) {
        return;
      }
      event_c9bf80.stopPropagation?.();
      const _0x458dd3 = element_45200a.closest?.("[data-toolbar-up-menu]");
      const element_5a8ac1 = _0x458dd3?.querySelector?.("[data-toolbar-up-menu-menu]");
      if (!element_5a8ac1) {
        return;
      }
      const menuOpenClass = getMenuOpenClass(element_5a8ac1);
      const _0x2c2755 = !element_5a8ac1.classList?.contains?.(menuOpenClass);
      _0x16358f?.({
        fieldId: element_45200a.dataset?.toolbarUpMenuToggle || "",
        trigger: element_45200a,
        menu: element_5a8ac1,
        shouldOpen: _0x2c2755
      });
      closeSiblingMenus(element_1a1d6b, element_5a8ac1);
      element_5a8ac1.classList?.toggle?.(menuOpenClass, _0x2c2755);
      return;
    }
    const element_c329de = event_c9bf80.target?.closest?.("[data-toolbar-up-menu-item]");
    if (!element_c329de || !element_1a1d6b.contains?.(element_c329de)) {
      return;
    }
    if (element_c329de.dataset?.disabled === "true") {
      return;
    }
    event_c9bf80.stopPropagation?.();
    const _0x19bcb2 = element_c329de.closest?.("[data-toolbar-up-menu-menu]");
    const toolbarUpMenuValue = element_c329de.dataset?.toolbarUpMenuValue || "";
    syncMenuSelection({
      menu: _0x19bcb2,
      item: element_c329de,
      value: toolbarUpMenuValue
    });
    closeMenu(_0x19bcb2);
    _0x204745?.({
      fieldId: element_c329de.dataset?.toolbarUpMenuField || "",
      value: toolbarUpMenuValue,
      item: element_c329de,
      menu: _0x19bcb2,
      event: event_c9bf80
    });
  };
  element_1a1d6b.addEventListener("click", _0x3c124e);
  return () => element_1a1d6b.removeEventListener("click", _0x3c124e);
}
