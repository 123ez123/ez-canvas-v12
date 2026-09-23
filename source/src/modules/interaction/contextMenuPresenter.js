import { positionAnchoredSubmenu } from "../../utils/submenuPosition.js";
import { createFocusNavigation } from "../../utils/focusNavigation.js";
import { createContextMenuIcon } from "./contextMenuIcons.js";
import { getShortcutLabel, resolveShortcutActionForEvent } from "../shortcuts.js";
let activeContextMenuSession = null;
export function removeContextMenus({
  includeNodePicker = true
} = {}) {
  const _0x3818f9 = activeContextMenuSession;
  activeContextMenuSession = null;
  _0x3818f9?.close?.({
    restoreFocus: false
  });
  Array.from(document.querySelectorAll?.(".v2-canvas-ctx-menu") || []).forEach(_0x19518c => _0x19518c.remove());
  if (includeNodePicker) {
    document.querySelector?.(".v2-node-picker")?.remove();
  }
}
function placeMenu(_0x453669, _0x38fa65, _0x5edc7a, _0x5acb09 = 0, _0x433ebd = "auto") {
  document.body.appendChild(_0x453669);
  const _0x4c77cc = Math.max(0, Number(_0x5acb09) || 0) + 8;
  const _0x42a585 = _0x433ebd === "top" ? Math.max(0, Math.min(_0x5edc7a, window.innerHeight - 8) - _0x4c77cc) : Math.max(120, window.innerHeight - _0x4c77cc - 8);
  _0x453669.style.maxHeight = _0x42a585 + "px";
  _0x453669.style.overflowY = "auto";
  _0x453669.style.overscrollBehavior = "contain";
  const offsetWidth = _0x453669.offsetWidth || 240;
  const _0xcb3c88 = Math.min(_0x453669.offsetHeight || 200, _0x42a585);
  const _0x35aaaf = _0x38fa65 + offsetWidth > window.innerWidth ? _0x38fa65 - offsetWidth : _0x38fa65;
  const _0x5174ca = Math.min(Math.max(8, _0x35aaaf), Math.max(8, window.innerWidth - offsetWidth - 8));
  const _0x2f4ab3 = _0x433ebd === "top" || _0x5edc7a + _0xcb3c88 > window.innerHeight ? _0x5edc7a - _0xcb3c88 : _0x5edc7a;
  const _0x440cd3 = Math.max(_0x4c77cc, window.innerHeight - _0xcb3c88 - 8);
  const _0x554b00 = Math.min(Math.max(_0x2f4ab3, _0x4c77cc), _0x440cd3);
  _0x453669.style.left = _0x5174ca + "px";
  _0x453669.style.top = _0x554b00 + "px";
}
function placeSubmenu(_0x5b5306, element_3cef08, _0x5e73f3 = 0) {
  const boundingClientRect = element_3cef08.getBoundingClientRect();
  positionAnchoredSubmenu({
    submenu: _0x5b5306,
    anchorRect: boundingClientRect,
    preferredSide: "right",
    position: "fixed",
    gap: 4,
    viewportMargin: 8,
    viewportWidth: window.innerWidth,
    viewportHeight: window.innerHeight,
    viewportTop: Math.max(0, Number(_0x5e73f3) || 0),
    submenuWidth: _0x5b5306.offsetWidth || 214
  });
}
function installMenuWheelContainment(element_1975cc) {
  element_1975cc.addEventListener("wheel", event_139995 => {
    const _0x1a7f31 = Math.max(0, Number(element_1975cc.clientHeight) || 0);
    const _0x27ac31 = Math.max(0, (Number(element_1975cc.scrollHeight) || 0) - _0x1a7f31);
    if (_0x27ac31 <= 0) {
      return;
    }
    const _0xc02892 = event_139995.deltaMode === 1 ? 16 : event_139995.deltaMode === 2 ? Math.max(1, _0x1a7f31) : 1;
    const _0x221721 = (Number(event_139995.deltaY) || 0) * _0xc02892;
    if (!_0x221721) {
      return;
    }
    element_1975cc.scrollTop = Math.min(_0x27ac31, Math.max(0, (Number(element_1975cc.scrollTop) || 0) + _0x221721));
    event_139995.preventDefault?.();
    event_139995.stopPropagation?.();
  }, {
    passive: false
  });
}
function installMenuContextBoundary(element_3c5270) {
  element_3c5270.addEventListener("contextmenu", event_58efd4 => {
    event_58efd4.preventDefault?.();
    event_58efd4.stopPropagation?.();
  });
}
function createSeparator(_0x2e4541) {
  const element = document.createElement("div");
  element.className = "v2-menu-sep";
  element.setAttribute("role", "separator");
  element.addEventListener("mouseenter", _0x2e4541);
  return element;
}
function createMenuRow(_0x31bdaa, {
  onActivate: _0x43f164,
  onEnter: _0x5a421b,
  onKeyDown: _0x432fb4,
  ensureItemIcons = false
}) {
  const isArray = Array.isArray(_0x31bdaa.subItems) && _0x31bdaa.subItems.length > 0;
  const _0x479c0d = String(_0x31bdaa.shortcutActionId || "").trim();
  const _0x209c9d = _0x479c0d ? getShortcutLabel(_0x479c0d) : String(_0x31bdaa.kbd || "").trim();
  const _0xfb157e = !!_0x209c9d;
  const _0x493f4d = _0x31bdaa.disabled === true;
  const _0x5a87b2 = typeof _0x31bdaa.checked === "boolean";
  const _0x4fbc39 = String(_0x31bdaa.desc || _0x31bdaa.subtitle || "").trim();
  const element = document.createElement("div");
  element.className = ["v2-menu-row", _0xfb157e || isArray ? "v2-menu-row-split" : "", _0x4fbc39 ? "has-desc" : "", _0x493f4d ? "is-disabled" : "", _0x31bdaa.danger === true ? "is-danger" : "", _0x5a87b2 && _0x31bdaa.checked ? "is-checked" : ""].filter(Boolean).join(" ");
  element.dataset.menuItem = "1";
  if (_0x479c0d) {
    element.dataset.shortcutAction = _0x479c0d;
  }
  element.tabIndex = -1;
  element.setAttribute("role", _0x5a87b2 ? "menuitemcheckbox" : "menuitem");
  element.setAttribute("aria-disabled", _0x493f4d ? "true" : "false");
  if (_0x5a87b2) {
    element.setAttribute("aria-checked", _0x31bdaa.checked ? "true" : "false");
  }
  if (isArray) {
    element.setAttribute("aria-haspopup", "menu");
    element.setAttribute("aria-expanded", "false");
  }
  const element2 = document.createElement("span");
  element2.className = [isArray ? "v2-menu-rowlabel" : "", _0x4fbc39 ? "v2-menu-lbl" : ""].filter(Boolean).join(" ");
  element2.textContent = _0x31bdaa.label || "";
  if (_0x5a87b2) {
    const element3 = document.createElement("span");
    element3.className = "v2-menu-checkmark";
    element3.setAttribute("aria-hidden", "true");
    element3.textContent = _0x31bdaa.checked ? "✓" : "";
    element.appendChild(element3);
  }
  let _0x137908 = _0x31bdaa.iconEl?.cloneNode ? _0x31bdaa.iconEl.cloneNode(true) : createContextMenuIcon(_0x31bdaa.icon);
  if (!_0x137908 && ensureItemIcons) {
    _0x137908 = createContextMenuIcon("action");
  }
  if (_0x137908) {
    const element3 = document.createElement("span");
    element3.className = "v2-menu-leading-icon";
    element3.setAttribute("aria-hidden", "true");
    element3.appendChild(_0x137908);
    element.appendChild(element3);
  }
  if (_0x31bdaa.badge) {
    const element3 = document.createElement("span");
    element3.textContent = _0x31bdaa.badge;
    element3.className = "v2-badge-beta";
    element2.appendChild(element3);
  }
  if (_0x4fbc39) {
    const element3 = document.createElement("span");
    element3.className = "v2-menu-txt-wrap";
    const element4 = document.createElement("span");
    element4.className = "v2-menu-sub";
    element4.textContent = _0x4fbc39;
    element3.appendChild(element2);
    element3.appendChild(element4);
    element.appendChild(element3);
  } else {
    element.appendChild(element2);
  }
  if (isArray) {
    if (_0xfb157e) {
      const element3 = document.createElement("span");
      element3.className = "v2-menu-kbd";
      element3.textContent = _0x209c9d;
      element.appendChild(element3);
    }
    const element3 = document.createElement("span");
    element3.textContent = "▶";
    element3.className = "v2-menu-arrow v2-menu-arrow-ml8";
    element.appendChild(element3);
  } else if (_0xfb157e) {
    const element3 = document.createElement("span");
    element3.className = "v2-menu-kbd";
    element3.textContent = _0x209c9d;
    element.appendChild(element3);
  }
  element.addEventListener("mouseenter", () => _0x5a421b(element, _0x31bdaa));
  element.addEventListener("keydown", _0x5ed52f => _0x432fb4(element, _0x31bdaa, _0x5ed52f));
  if (!isArray) {
    element.addEventListener("pointerdown", event_20c319 => {
      event_20c319.preventDefault?.();
      event_20c319.stopPropagation();
      if (event_20c319.button !== undefined && event_20c319.button !== 0) {
        return;
      }
      if (_0x493f4d) {
        return;
      }
      _0x43f164(_0x31bdaa, event_20c319);
    });
  }
  return element;
}
function markSidebarSubmenuOwner(_0x24f31c, _0x5cb36d) {
  const _0x244869 = String(_0x5cb36d || "").trim();
  if (_0x244869) {
    _0x24f31c.dataset.sidebarSubmenuOwner = _0x244869;
  }
}
export function showContextMenu(_0x314e65, _0x5e0972, _0x1f5d11, _0x275815 = {}) {
  const restoreTarget = _0x275815.restoreTarget || activeContextMenuSession?.restoreTarget || document.activeElement || null;
  removeContextMenus({
    includeNodePicker: _0x275815.includeNodePicker !== false
  });
  const element = document.createElement("div");
  const ownerElement = _0x275815.ownerElement;
  element.className = _0x275815.className || "v2-canvas-ctx-menu";
  element.setAttribute("role", "menu");
  const focusNavigation = createFocusNavigation();
  focusNavigation.addRoot(element);
  if (_0x275815.ariaLabel) {
    element.setAttribute("aria-label", _0x275815.ariaLabel);
  }
  markSidebarSubmenuOwner(element, _0x275815.sidebarSubmenuOwner);
  const _0xaffa53 = [];
  const _0x429063 = Math.max(0, Number(_0x275815.viewportTop) || 0);
  const _0x52d580 = _0x275815.ensureItemIcons === true;
  const _0x513ef1 = 180;
  let _0x1fc387 = null;
  let _0x51434e = false;
  let _0x53d04a = null;
  let _0x12915d = false;
  let _0x36daee = false;
  const weakMap = new WeakMap();
  const _0x1d994b = () => {
    if (_0x1fc387 === null) {
      return;
    }
    clearTimeout(_0x1fc387);
    _0x1fc387 = null;
  };
  const _0x3289b9 = (_0xbef96f = 0) => {
    _0x1d994b();
    for (let _0x3cd41a = _0xaffa53.length - 1; _0x3cd41a >= _0xbef96f; _0x3cd41a--) {
      focusNavigation.removeRoot(_0xaffa53[_0x3cd41a]);
      _0xaffa53[_0x3cd41a]?.__contextMenuAnchor?.setAttribute?.("aria-expanded", "false");
      _0xaffa53[_0x3cd41a]?.remove();
    }
    _0xaffa53.splice(_0xbef96f);
  };
  const _0x1c774d = (_0x105f7f = 0) => {
    _0x1d994b();
    _0x1fc387 = setTimeout(() => {
      _0x1fc387 = null;
      _0x3289b9(_0x105f7f);
    }, _0x513ef1);
  };
  const _0x36d738 = _0x55a0ce => !!_0x55a0ce && (element.contains(_0x55a0ce) || _0xaffa53.some(_0x1ca48e => _0x1ca48e?.contains(_0x55a0ce)));
  const _0x3ba2e8 = ({
    restoreFocus = true
  } = {}) => {
    if (_0x36daee) {
      return;
    }
    _0x36daee = true;
    _0x1d994b();
    _0x3289b9(0);
    focusNavigation.destroy();
    element.remove();
    _0x53d04a?.disconnect?.();
    _0x53d04a = null;
    if (_0x51434e) {
      document.removeEventListener("pointerdown", _0x9c08a1, true);
      _0x51434e = false;
    }
    if (_0x12915d) {
      document.removeEventListener("keydown", _0x52628d, true);
      _0x12915d = false;
    }
    if (activeContextMenuSession === _0x598915) {
      activeContextMenuSession = null;
    }
    if (restoreFocus && restoreTarget?.focus && restoreTarget?.isConnected !== false) {
      restoreTarget.focus();
    }
    _0x275815.onClose?.();
  };
  const _0xd7b00a = _0x43754b => Array.from(_0x43754b?.children || []).filter(_0x2d639e => _0x2d639e?.dataset?.menuItem === "1" && _0x2d639e.getAttribute?.("aria-disabled") !== "true");
  const _0x244623 = _0x225946 => _0xd7b00a(_0x225946)[0]?.focus?.();
  const _0x5504ec = () => [element, ..._0xaffa53].flatMap(_0x512642 => _0xd7b00a(_0x512642)).filter(_0xc4d879 => String(_0xc4d879?.dataset?.shortcutAction || "").trim());
  const _0x52628d = event_5e6e74 => {
    if (_0x36daee || event_5e6e74?.repeat === true) {
      return;
    }
    const _0x37c588 = _0x5504ec();
    const shortcutActionForEvent = resolveShortcutActionForEvent(event_5e6e74, _0x37c588.map(_0x5570b7 => _0x5570b7.dataset.shortcutAction));
    if (!shortcutActionForEvent) {
      return;
    }
    const _0x25c1ac = _0x37c588.find(_0x52ae99 => _0x52ae99.dataset.shortcutAction === shortcutActionForEvent);
    const _0x1b6447 = _0x25c1ac ? weakMap.get(_0x25c1ac) : null;
    if (typeof _0x1b6447 !== "function") {
      return;
    }
    event_5e6e74.preventDefault?.();
    event_5e6e74.stopPropagation?.();
    event_5e6e74.stopImmediatePropagation?.();
    _0x1b6447(event_5e6e74);
  };
  const _0x2a1c83 = (_0x34a922, _0x1fb457, _0x51bc56) => {
    const _0x5d0f4c = _0xd7b00a(_0x34a922);
    if (_0x5d0f4c.length === 0) {
      return;
    }
    const _0x43cb72 = Math.max(0, _0x5d0f4c.indexOf(_0x1fb457));
    const _0x1b5e4f = (_0x43cb72 + _0x51bc56 + _0x5d0f4c.length) % _0x5d0f4c.length;
    _0x5d0f4c[_0x1b5e4f]?.focus?.();
  };
  const _0x494c86 = (_0x4ab4ba, _0x1824f6) => {
    if (_0x36daee || _0x4ab4ba?.disabled === true) {
      return;
    }
    _0x3ba2e8();
    _0x4ab4ba?.action?.(_0x1824f6);
  };
  const _0x2e0d7b = ({
    panel: _0xda2ec2,
    parentRow = null,
    level = null,
    row: _0xb85a47,
    item: _0x160b8e,
    event: event_376727,
    openSubmenu: _0x292f17
  }) => {
    const _0x3f8d70 = String(event_376727.key || "");
    if (_0x3f8d70 === "ArrowDown" || _0x3f8d70 === "ArrowUp") {
      event_376727.preventDefault?.();
      _0x2a1c83(_0xda2ec2, _0xb85a47, _0x3f8d70 === "ArrowDown" ? 1 : -1);
      return;
    }
    if (_0x3f8d70 === "Home" || _0x3f8d70 === "End") {
      event_376727.preventDefault?.();
      const _0x3678ab = _0xd7b00a(_0xda2ec2);
      _0x3678ab[_0x3f8d70 === "Home" ? 0 : _0x3678ab.length - 1]?.focus?.();
      return;
    }
    if (_0x3f8d70 === "Escape") {
      event_376727.preventDefault?.();
      event_376727.stopPropagation?.();
      _0x3ba2e8();
      return;
    }
    if (_0x3f8d70 === "ArrowLeft" && parentRow && level !== null) {
      event_376727.preventDefault?.();
      _0x3289b9(level);
      parentRow.focus?.();
      return;
    }
    const isArray = Array.isArray(_0x160b8e?.subItems) && _0x160b8e.subItems.length > 0;
    if (_0x3f8d70 === "ArrowRight" && isArray && _0x160b8e.disabled !== true) {
      event_376727.preventDefault?.();
      const _0x133b65 = _0x292f17?.();
      _0x244623(_0x133b65);
      return;
    }
    if ((_0x3f8d70 === "Enter" || _0x3f8d70 === " ") && _0x160b8e.disabled !== true) {
      event_376727.preventDefault?.();
      event_376727.stopPropagation?.();
      if (isArray) {
        const _0x5385c9 = _0x292f17?.();
        _0x244623(_0x5385c9);
      } else {
        _0x494c86(_0x160b8e, event_376727);
      }
    }
  };
  const _0x1c4493 = (_0x17b9b0, _0x3d5e36, _0x52a702) => {
    _0x3289b9(_0x52a702);
    const element2 = document.createElement("div");
    element2.className = "v2-canvas-ctx-menu v2-submenu";
    element2.setAttribute("role", "menu");
    focusNavigation.addRoot(element2);
    installMenuContextBoundary(element2);
    installMenuWheelContainment(element2);
    element2.__contextMenuAnchor = _0x3d5e36;
    _0x3d5e36?.setAttribute?.("aria-expanded", "true");
    markSidebarSubmenuOwner(element2, _0x275815.sidebarSubmenuOwner);
    element2.addEventListener("mouseenter", _0x1d994b);
    _0x17b9b0.forEach(_0x382201 => {
      if (_0x382201 === "sep" || _0x382201?.type === "separator") {
        element2.appendChild(createSeparator(() => _0x3289b9(_0x52a702 + 1)));
        return;
      }
      const _0xcfafa = () => _0x1c4493(_0x382201.subItems, menuRow, _0x52a702 + 1);
      const menuRow = createMenuRow(_0x382201, {
        ensureItemIcons: _0x52d580,
        onEnter: (_0x558293, _0x2c61cc) => {
          if (_0x2c61cc.disabled !== true && Array.isArray(_0x2c61cc.subItems) && _0x2c61cc.subItems.length > 0) {
            _0x1c4493(_0x2c61cc.subItems, _0x558293, _0x52a702 + 1);
          } else {
            _0x3289b9(_0x52a702 + 1);
          }
        },
        onActivate: _0x494c86,
        onKeyDown: (_0x66bd37, _0x192d6e, _0x1a4920) => _0x2e0d7b({
          panel: element2,
          parentRow: _0x3d5e36,
          level: _0x52a702,
          row: _0x66bd37,
          item: _0x192d6e,
          event: _0x1a4920,
          openSubmenu: () => _0x1c4493(_0x192d6e.subItems, _0x66bd37, _0x52a702 + 1)
        })
      });
      if (menuRow.dataset.shortcutAction && _0x382201.disabled !== true) {
        weakMap.set(menuRow, _0x28b523 => {
          if (Array.isArray(_0x382201.subItems) && _0x382201.subItems.length > 0) {
            const _0x3b68da = _0xcfafa();
            _0x244623(_0x3b68da);
          } else {
            _0x494c86(_0x382201, _0x28b523);
          }
        });
      }
      element2.appendChild(menuRow);
    });
    document.body.appendChild(element2);
    _0xaffa53[_0x52a702] = element2;
    placeSubmenu(element2, _0x3d5e36, _0x429063);
    return element2;
  };
  _0x1f5d11.forEach(_0x5c2685 => {
    if (_0x5c2685 === "sep" || _0x5c2685?.type === "separator") {
      element.appendChild(createSeparator(() => _0x3289b9(0)));
      return;
    }
    let _0x294cde = null;
    const _0x41b4a1 = () => _0x1c4493(_0x5c2685.subItems, _0x294cde, 0);
    _0x294cde = createMenuRow(_0x5c2685, {
      ensureItemIcons: _0x52d580,
      onEnter: (_0x540a4e, _0x5e48fb) => {
        if (_0x5e48fb.disabled !== true && Array.isArray(_0x5e48fb.subItems) && _0x5e48fb.subItems.length > 0) {
          _0x1c4493(_0x5e48fb.subItems, _0x540a4e, 0);
        } else {
          _0x3289b9(0);
        }
      },
      onActivate: _0x494c86,
      onKeyDown: (_0x2d9eb1, _0x4b98bc, _0x32f2b4) => _0x2e0d7b({
        panel: element,
        row: _0x2d9eb1,
        item: _0x4b98bc,
        event: _0x32f2b4,
        openSubmenu: () => _0x1c4493(_0x4b98bc.subItems, _0x2d9eb1, 0)
      })
    });
    if (_0x294cde.dataset.shortcutAction && _0x5c2685.disabled !== true) {
      weakMap.set(_0x294cde, _0x1b50b1 => {
        if (Array.isArray(_0x5c2685.subItems) && _0x5c2685.subItems.length > 0) {
          const _0x56cffb = _0x41b4a1();
          _0x244623(_0x56cffb);
        } else {
          _0x494c86(_0x5c2685, _0x1b50b1);
        }
      });
    }
    element.appendChild(_0x294cde);
  });
  element.addEventListener("mouseenter", _0x1d994b);
  installMenuContextBoundary(element);
  installMenuWheelContainment(element);
  element.addEventListener("mouseleave", _0x70ed78 => {
    if (!_0x36d738(_0x70ed78.relatedTarget)) {
      _0x1c774d(0);
    }
  });
  placeMenu(element, _0x314e65, _0x5e0972, _0x429063, _0x275815.preferredPlacement);
  const _0x9c08a1 = _0x223805 => {
    const _0x2f94b7 = element.contains(_0x223805.target) || _0xaffa53.some(_0xfeded9 => _0xfeded9?.contains(_0x223805.target));
    const _0xd82ed3 = _0x275815.dismissOnOwnerPointerDown === false && (_0x223805.target === ownerElement || ownerElement?.contains?.(_0x223805.target));
    if (!_0x2f94b7 && !_0xd82ed3) {
      _0x3ba2e8();
    }
  };
  const _0x598915 = {
    menu: element,
    restoreTarget: restoreTarget,
    close: _0x3ba2e8
  };
  activeContextMenuSession = _0x598915;
  const ownerRoot = _0x275815.ownerRoot;
  const mutationObserver = _0x275815.mutationObserver || ownerRoot?.ownerDocument?.defaultView?.MutationObserver || globalThis.MutationObserver;
  if (ownerRoot && ownerElement && typeof mutationObserver === "function") {
    _0x53d04a = new mutationObserver(() => {
      if (ownerElement.isConnected === false || ownerRoot.contains?.(ownerElement) === false) {
        _0x3ba2e8({
          restoreFocus: false
        });
      }
    });
    _0x53d04a.observe(ownerRoot, {
      childList: true,
      subtree: true
    });
  }
  requestAnimationFrame(() => {
    if (_0x36daee) {
      return;
    }
    document.addEventListener("pointerdown", _0x9c08a1, true);
    _0x51434e = true;
    document.addEventListener("keydown", _0x52628d, true);
    _0x12915d = true;
    if (_0x275815.autoFocus !== false) {
      _0x244623(element);
    }
  });
  return {
    menu: element,
    close: _0x4dc5d5 => _0x3ba2e8(_0x4dc5d5)
  };
}
