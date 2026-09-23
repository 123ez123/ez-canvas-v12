import { createDefaultShortcutCatalog, getAvailableShortcutTemplates, resolveShortcutCategory } from "./shortcutCatalog.js";
import { createShortcutCard } from "./shortcutPresentation.js";
import { showContextMenu } from "../interaction/contextMenuPresenter.js";
export function createShortcutLibraryView(element_40d8ff, {
  onActivate: _0x24712b
}) {
  const element_48b1a9 = element_40d8ff.querySelector(".canvas-shortcuts-rail");
  element_48b1a9.classList.add("v2-node-menu-compact");
  const items = createDefaultShortcutCatalog().items;
  let _0x4d4818;
  let _0xb416d0 = false;
  let _0x31c9e8 = null;
  let _0x3b2b24 = null;
  function _0x2ec9f9() {
    _0x31c9e8?.close({
      restoreFocus: false
    });
  }
  function _0x461a0b(element_2e3b07, _0x2c8507 = false) {
    if (_0x3b2b24 === element_2e3b07) {
      _0x2ec9f9();
      return;
    }
    _0x2ec9f9();
    const shortcutCategory = element_2e3b07.dataset.shortcutCategory;
    const _0x419fd7 = items.find(_0xffd416 => _0xffd416.icon === shortcutCategory);
    const _0x128c88 = [{
      ..._0x419fd7,
      name: _0x419fd7.name + "节点"
    }, ...getAvailableShortcutTemplates(_0x4d4818).filter(_0x792f81 => resolveShortcutCategory(_0x792f81) === shortcutCategory)];
    const boundingClientRect = element_2e3b07.getBoundingClientRect();
    _0x3b2b24 = element_2e3b07;
    element_2e3b07.setAttribute("aria-expanded", "true");
    _0x31c9e8 = showContextMenu(boundingClientRect.left, boundingClientRect.top - 8, _0x128c88.map(_0x39d1d4 => {
      const shortcutCard = createShortcutCard(_0x39d1d4, {
        preview: true
      });
      return {
        label: _0x39d1d4.name,
        desc: shortcutCard.querySelector(".canvas-shortcut-description").textContent,
        iconEl: shortcutCard.querySelector(".canvas-shortcut-icon").firstElementChild,
        badge: _0x39d1d4.badge,
        action: () => _0x24712b(_0x39d1d4, element_2e3b07)
      };
    }), {
      className: "v2-canvas-ctx-menu v2-node-menu-compact canvas-shortcuts-menu",
      ariaLabel: _0x419fd7.name + "模板",
      preferredPlacement: "top",
      restoreTarget: element_2e3b07,
      ownerElement: element_48b1a9,
      ownerRoot: element_40d8ff,
      dismissOnOwnerPointerDown: false,
      autoFocus: _0x2c8507,
      onClose: () => {
        element_2e3b07.setAttribute("aria-expanded", "false");
        _0x3b2b24 = null;
        _0x31c9e8 = null;
      }
    });
  }
  element_48b1a9.addEventListener("click", event_38999d => {
    const _0x57bece = event_38999d.target.closest("[data-shortcut-category]");
    if (!_0x57bece) {
      return;
    }
    event_38999d.stopPropagation();
    _0x461a0b(_0x57bece, event_38999d.detail === 0);
  });
  element_48b1a9.addEventListener("keydown", event => {
    const _0x4685da = event.target.closest("[data-shortcut-category]");
    if (!_0x4685da) {
      return;
    }
    if (event.key === "Escape") {
      event.preventDefault();
      event.stopPropagation();
      _0x2ec9f9();
    } else if (event.key === "ArrowUp" || event.key === "ArrowDown") {
      event.preventDefault();
      event.stopPropagation();
      if (_0x3b2b24 === _0x4685da) {
        _0x31c9e8?.menu.querySelector("[role=\"menuitem\"]")?.focus();
      } else {
        _0x461a0b(_0x4685da, true);
      }
    }
  });
  window.addEventListener("resize", _0x2ec9f9);
  return {
    close: _0x2ec9f9,
    render(_0x54e32f) {
      _0x2ec9f9();
      _0x4d4818 = _0x54e32f;
      const _0x370024 = getAvailableShortcutTemplates(_0x4d4818).length > 0;
      element_40d8ff.classList.toggle("has-template-library", _0x370024);
      if (_0x370024) {
        if (!_0xb416d0) {
          element_48b1a9.setAttribute("aria-label", "模板分类");
          element_48b1a9.replaceChildren(...items.map(_0xb8279d => {
            const shortcutCard = createShortcutCard({
              ..._0xb8279d,
              subtitle: "查看" + _0xb8279d.name + "模板"
            });
            delete shortcutCard.dataset.shortcutId;
            shortcutCard.dataset.shortcutCategory = _0xb8279d.icon;
            shortcutCard.setAttribute("aria-haspopup", "menu");
            shortcutCard.setAttribute("aria-expanded", "false");
            return shortcutCard;
          }));
        }
      } else {
        element_48b1a9.setAttribute("aria-label", "快捷方式");
        element_48b1a9.replaceChildren(..._0x4d4818.items.filter(_0x3d5283 => _0x3d5283.enabled).map(_0x55b3aa => createShortcutCard(_0x55b3aa)));
      }
      _0xb416d0 = _0x370024;
    },
    resolveItem(_0x4b3cbb) {
      return _0x4d4818.items.find(_0x56d47f => _0x56d47f.enabled && _0x56d47f.id === _0x4b3cbb.dataset.shortcutId);
    }
  };
}
