let _activeMenuState = {
  menu: null,
  items: [],
  activeIndex: -1,
  submenu: null,
  parentItem: null,
  isSubmenu: false
};
function _resetState() {
  _activeMenuState = {
    menu: null,
    items: [],
    activeIndex: -1,
    submenu: null,
    parentItem: null,
    isSubmenu: false
  };
}
function _isActiveMenuUsable(element_21ec1d) {
  return !!element_21ec1d && element_21ec1d.isConnected !== false && !!element_21ec1d.classList?.contains?.("show");
}
function _isEditableEventTarget(_0x2d52a0) {
  let element_53f8a4 = _0x2d52a0;
  while (element_53f8a4) {
    const _0x2250a3 = String(element_53f8a4.tagName || element_53f8a4.nodeName || "").toLowerCase();
    if (_0x2250a3 === "input" || _0x2250a3 === "textarea" || _0x2250a3 === "select") {
      return true;
    }
    if (element_53f8a4.isContentEditable === true) {
      return true;
    }
    const _0x2449c2 = typeof element_53f8a4.getAttribute === "function" ? element_53f8a4.getAttribute("contenteditable") : null;
    if (_0x2449c2 !== null && _0x2449c2 !== undefined) {
      const _0x133f26 = String(_0x2449c2).trim().toLowerCase();
      if (_0x133f26 === "" || _0x133f26 === "true" || _0x133f26 === "plaintext-only") {
        return true;
      }
    }
    if (typeof element_53f8a4.closest === "function") {
      const _0x34662a = element_53f8a4.closest("input, textarea, select, [data-ui-schema-input], .rh-stepper-input, [contenteditable]:not([contenteditable=\"false\"])");
      if (_0x34662a) {
        return true;
      }
    }
    element_53f8a4 = element_53f8a4.parentElement || element_53f8a4.parentNode;
  }
  return false;
}
function _getSelectableItems(element_103257) {
  if (!element_103257) {
    return [];
  }
  return Array.from(element_103257.querySelectorAll(".floating-menu-item, [data-value], [data-grsai-toggle], [data-ppio-toggle], [data-apimart-toggle], [data-agnes-toggle], [data-custom-toggle]")).filter(element_568fb3 => {
    if (element_568fb3.classList.contains("grsai-submenu") || element_568fb3.classList.contains("ppio-submenu") || element_568fb3.classList.contains("apimart-submenu") || element_568fb3.classList.contains("agnes-submenu") || element_568fb3.classList.contains("custom-submenu")) {
      return false;
    }
    if (element_568fb3.offsetParent === null) {
      return false;
    }
    return true;
  });
}
function _updateActiveIndex(_0x9a8be3) {
  const {
    items: items
  } = _activeMenuState;
  if (items.length === 0) {
    return;
  }
  if (_0x9a8be3 < 0) {
    _0x9a8be3 = items.length - 1;
  }
  if (_0x9a8be3 >= items.length) {
    _0x9a8be3 = 0;
  }
  _activeMenuState.activeIndex = _0x9a8be3;
  items.forEach((element_39a442, _0x5bb59e) => {
    element_39a442.classList.toggle("active", _0x5bb59e === _0x9a8be3);
  });
  if (items[_0x9a8be3]) {
    items[_0x9a8be3].scrollIntoView({
      block: "nearest",
      behavior: "smooth"
    });
  }
}
function _openSubmenu(element_4452b2) {
  if (!element_4452b2) {
    return false;
  }
  let _0x23de05 = null;
  const _0x242613 = element_4452b2.closest(".floating-menu, .img-model-menu");
  if (element_4452b2.classList.contains("custom-group-header") || element_4452b2.hasAttribute("data-custom-toggle")) {
    _0x23de05 = _0x242613?.querySelector(".custom-submenu");
  } else if (element_4452b2.classList.contains("grsai-group-header") || element_4452b2.hasAttribute("data-grsai-toggle")) {
    _0x23de05 = _0x242613?.querySelector(".grsai-submenu");
  } else if (element_4452b2.classList.contains("ppio-group-header") || element_4452b2.hasAttribute("data-ppio-toggle")) {
    _0x23de05 = _0x242613?.querySelector(".ppio-submenu");
  } else if (element_4452b2.classList.contains("apimart-group-header") || element_4452b2.hasAttribute("data-apimart-toggle")) {
    _0x23de05 = _0x242613?.querySelector(".apimart-submenu");
  } else if (element_4452b2.classList.contains("agnes-group-header") || element_4452b2.hasAttribute("data-agnes-toggle")) {
    _0x23de05 = _0x242613?.querySelector(".agnes-submenu");
  }
  if (!_0x23de05 || _0x23de05.style.display === "flex") {
    return false;
  }
  _0x23de05.style.display = "flex";
  const _0x1c24f0 = _getSelectableItems(_0x23de05);
  if (_0x1c24f0.length === 0) {
    _0x23de05.style.display = "none";
    return false;
  }
  _activeMenuState.parentItem = element_4452b2;
  _activeMenuState.submenu = _0x23de05;
  _activeMenuState.isSubmenu = true;
  _activeMenuState.items = _0x1c24f0;
  _activeMenuState.activeIndex = 0;
  _0x1c24f0.forEach((element_1ff562, _0x3602ff) => element_1ff562.classList.toggle("active", _0x3602ff === 0));
  return true;
}
function _closeSubmenu() {
  const {
    submenu: submenu,
    parentItem: parentItem,
    menu: menu
  } = _activeMenuState;
  if (!submenu) {
    return false;
  }
  submenu.style.display = "none";
  _activeMenuState.isSubmenu = false;
  _activeMenuState.submenu = null;
  _activeMenuState.items = _getSelectableItems(menu);
  if (parentItem) {
    _activeMenuState.activeIndex = _activeMenuState.items.indexOf(parentItem);
    _activeMenuState.items.forEach((element_442e5e, _0x1eb458) => {
      element_442e5e.classList.toggle("active", _0x1eb458 === _activeMenuState.activeIndex);
    });
  }
  _activeMenuState.parentItem = null;
  return true;
}
function _selectActiveItem() {
  const {
    items: items,
    activeIndex: activeIndex,
    isSubmenu: isSubmenu
  } = _activeMenuState;
  if (activeIndex < 0 || activeIndex >= items.length) {
    return false;
  }
  const element_4fb5a2 = items[activeIndex];
  const hasAttribute = element_4fb5a2.classList.contains("custom-group-header") || element_4fb5a2.classList.contains("grsai-group-header") || element_4fb5a2.classList.contains("ppio-group-header") || element_4fb5a2.classList.contains("apimart-group-header") || element_4fb5a2.classList.contains("agnes-group-header") || element_4fb5a2.hasAttribute("data-custom-toggle") || element_4fb5a2.hasAttribute("data-grsai-toggle") || element_4fb5a2.hasAttribute("data-ppio-toggle") || element_4fb5a2.hasAttribute("data-apimart-toggle") || element_4fb5a2.hasAttribute("data-agnes-toggle");
  if (hasAttribute && !isSubmenu) {
    return _openSubmenu(element_4fb5a2);
  } else {
    element_4fb5a2.click();
    return true;
  }
}
function _closeMenu() {
  const {
    menu: menu
  } = _activeMenuState;
  if (menu) {
    menu.classList.remove("show");
    menu.querySelectorAll(".custom-submenu, .grsai-submenu, .ppio-submenu, .apimart-submenu, .agnes-submenu").forEach(_0x1a0c26 => {
      _0x1a0c26.style.display = "none";
    });
  }
  _resetState();
}
export function activateMenuKeyboard(_0x106624) {
  if (!_0x106624) {
    return;
  }
  _resetState();
  _activeMenuState.menu = _0x106624;
  _activeMenuState.items = _getSelectableItems(_0x106624);
  _activeMenuState.activeIndex = _activeMenuState.items.findIndex(element_268f8d => element_268f8d.classList.contains("active"));
  if (_activeMenuState.activeIndex < 0 && _activeMenuState.items.length > 0) {
    _activeMenuState.activeIndex = 0;
    _activeMenuState.items[0].classList.add("active");
  }
}
function _getVisibleSubmenu(element_1168a5) {
  if (!element_1168a5) {
    return null;
  }
  const _0x3a5918 = element_1168a5.querySelectorAll(".custom-submenu, .grsai-submenu, .ppio-submenu, .apimart-submenu, .agnes-submenu");
  for (const _0x293bb1 of _0x3a5918) {
    if (_0x293bb1.style.display === "flex" || _0x293bb1.style.display === "block") {
      return _0x293bb1;
    }
  }
  return null;
}
export function handleFloatingMenuKeyboard(event) {
  const {
    menu: menu,
    items: items,
    activeIndex: activeIndex
  } = _activeMenuState;
  if (!_isActiveMenuUsable(menu)) {
    _resetState();
    return false;
  }
  if (_isEditableEventTarget(event?.target)) {
    return false;
  }
  const _0x32d678 = _getVisibleSubmenu(menu);
  const _0x1bd804 = !!_0x32d678;
  if (_0x1bd804 && _0x32d678 !== _activeMenuState.submenu) {
    _activeMenuState.submenu = _0x32d678;
    _activeMenuState.isSubmenu = true;
    _activeMenuState.items = _getSelectableItems(_0x32d678);
    _activeMenuState.activeIndex = 0;
    _activeMenuState.items.forEach((element_59dd50, _0x15288f) => {
      element_59dd50.classList.toggle("active", _0x15288f === 0);
    });
  }
  switch (event.key) {
    case "ArrowDown":
      event.preventDefault();
      _updateActiveIndex(_activeMenuState.activeIndex + 1);
      return true;
    case "ArrowUp":
      event.preventDefault();
      _updateActiveIndex(_activeMenuState.activeIndex - 1);
      return true;
    case "ArrowRight":
      event.preventDefault();
      if (!_activeMenuState.isSubmenu && _activeMenuState.activeIndex >= 0) {
        _openSubmenu(_activeMenuState.items[_activeMenuState.activeIndex]);
      }
      return true;
    case "ArrowLeft":
      event.preventDefault();
      if (_activeMenuState.isSubmenu) {
        _closeSubmenu();
      } else {
        _closeMenu();
      }
      return true;
    case "Enter":
      event.preventDefault();
      _selectActiveItem();
      return true;
    case "Escape":
      event.preventDefault();
      if (isSubmenu) {
        _closeSubmenu();
      } else {
        _closeMenu();
      }
      return true;
    default:
      return false;
  }
}
export function hasActiveFloatingMenu() {
  if (!_isActiveMenuUsable(_activeMenuState.menu)) {
    _resetState();
    return false;
  }
  return true;
}
export function initFloatingMenuKeyboard() {
  document.addEventListener("keydown", _0x51f314 => {
    if (hasActiveFloatingMenu()) {
      handleFloatingMenuKeyboard(_0x51f314);
    }
  }, true);
}
