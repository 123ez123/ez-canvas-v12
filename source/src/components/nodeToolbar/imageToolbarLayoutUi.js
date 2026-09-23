import { t } from "../../i18n/index.js";
import { positionAnchoredSubmenu } from "../../utils/submenuPosition.js";
function imageToolbarText(_0x40a324) {
  return t("nodeToolbar.image." + _0x40a324);
}
const IMAGE_TOOLBAR_ZONE_MAP = Object.freeze({
  "outside-primary": "outsidePrimary",
  "outside-secondary": "outsideSecondary",
  more: "more"
});
function getToolbarZones(element_25a181) {
  return {
    outsidePrimary: element_25a181.querySelector("[data-zone=\"outside-primary\"]"),
    outsideSecondary: element_25a181.querySelector("[data-zone=\"outside-secondary\"]"),
    more: element_25a181.querySelector("[data-zone=\"more\"]")
  };
}
function collectToolbarActionButtons(element_48d472, _0x53830f) {
  const map = new Map();
  element_48d472.querySelectorAll(".ftb-btn").forEach(_0x2511f2 => {
    if (_0x2511f2.dataset.fixedToolbarButton === "1") {
      return;
    }
    const _0x39631d = _0x53830f(_0x2511f2);
    if (!_0x39631d || map.has(_0x39631d)) {
      return;
    }
    map.set(_0x39631d, _0x2511f2);
  });
  return map;
}
function applyToolbarLayoutToDom({
  toolbarEl: element_54c7ed,
  layoutInput: _0x5f0400,
  imageToolbarActions: _0x51cd33,
  normalizeImageToolbarLayout: _0x4a4ade,
  getToolbarActionFromButton: _0x1b7564
}) {
  const toolbarZones = getToolbarZones(element_54c7ed);
  if (!toolbarZones.outsidePrimary || !toolbarZones.outsideSecondary || !toolbarZones.more) {
    return;
  }
  const _0x2ec3d8 = _0x4a4ade(_0x5f0400);
  const toolbarActionButtons = collectToolbarActionButtons(element_54c7ed, _0x1b7564);
  const set = new Set();
  for (const [_0x347fd1, _0x14f785] of Object.entries(_0x2ec3d8)) {
    const element_5e6302 = toolbarZones[_0x347fd1];
    if (!element_5e6302) {
      continue;
    }
    _0x14f785.forEach(_0x55abdc => {
      const _0x12ca72 = toolbarActionButtons.get(_0x55abdc);
      if (!_0x12ca72) {
        return;
      }
      element_5e6302.appendChild(_0x12ca72);
      set.add(_0x55abdc);
    });
  }
  for (const _0x1e4df0 of _0x51cd33) {
    if (set.has(_0x1e4df0)) {
      continue;
    }
    const _0xccbee9 = toolbarActionButtons.get(_0x1e4df0);
    if (!_0xccbee9) {
      continue;
    }
    toolbarZones.more.appendChild(_0xccbee9);
  }
  const _0x4e7117 = element_54c7ed.querySelector(".v2-img-toolbar-main-divider");
  if (_0x4e7117) {
    const _0x43ede1 = toolbarZones.outsideSecondary.querySelectorAll(".ftb-btn").length > 0;
    _0x4e7117.hidden = !_0x43ede1;
  }
}
function readToolbarLayoutFromDom(element_38b2e8, _0x214178, _0x1a714d, _0x2c7726 = null) {
  const _0x43be1c = {
    outsidePrimary: [],
    outsideSecondary: [],
    more: []
  };
  const _0x19522a = _0x2c7726 && typeof _0x2c7726 === "object" ? Object.entries(_0x2c7726) : [];
  if (_0x19522a.length > 0) {
    _0x19522a.forEach(([_0x3c9885, element_20e952]) => {
      if (!_0x43be1c[_0x3c9885] || !element_20e952) {
        return;
      }
      element_20e952.querySelectorAll(".ftb-btn").forEach(_0x54a3bf => {
        const _0x59e45e = _0x214178(_0x54a3bf);
        if (!_0x59e45e) {
          return;
        }
        _0x43be1c[_0x3c9885].push(_0x59e45e);
      });
    });
    return _0x1a714d(_0x43be1c);
  }
  element_38b2e8.querySelectorAll("[data-zone]").forEach(element_364fc2 => {
    const _0x366b54 = String(element_364fc2.getAttribute("data-zone") || "").trim();
    const _0x46ed9f = IMAGE_TOOLBAR_ZONE_MAP[_0x366b54];
    if (!_0x46ed9f) {
      return;
    }
    element_364fc2.querySelectorAll(".ftb-btn").forEach(_0x35b226 => {
      const _0x5eb46e = _0x214178(_0x35b226);
      if (!_0x5eb46e) {
        return;
      }
      _0x43be1c[_0x46ed9f].push(_0x5eb46e);
    });
  });
  return _0x1a714d(_0x43be1c);
}
export function bindImageToolbarLayoutUi(element_3540e1, _0x4c3e11 = {}) {
  const {
    store: store,
    getStateSnapshot: getStateSnapshot,
    getToolbarActionFromButton: getToolbarActionFromButton
  } = _0x4c3e11;
  const toolbarActions = _0x4c3e11.toolbarActions || _0x4c3e11.imageToolbarActions || [];
  const normalizeToolbarLayout = _0x4c3e11.normalizeToolbarLayout || _0x4c3e11.normalizeImageToolbarLayout;
  const serializeToolbarLayout = _0x4c3e11.serializeToolbarLayout || _0x4c3e11.serializeImageToolbarLayout;
  const _0x599779 = typeof _0x4c3e11.getToolbarLayout === "function" ? _0x4c3e11.getToolbarLayout : _0x52f17c => _0x52f17c?.ui?.imageToolbarLayout;
  const _0x28605f = typeof _0x4c3e11.setToolbarLayout === "function" ? _0x4c3e11.setToolbarLayout : _0x157cb5 => store?.setImageToolbarLayout?.(_0x157cb5);
  const set = new Set(Array.isArray(_0x4c3e11.moreMenuStickyActions) ? _0x4c3e11.moreMenuStickyActions : ["auto-subject", "multigrid"]);
  const toolbarZones = getToolbarZones(element_3540e1);
  const element_2a7fa0 = element_3540e1.querySelector(".act-more-tools");
  const element_c5cbfd = element_3540e1.querySelector("[data-role=\"more-menu\"]");
  const element_1edc56 = element_3540e1.querySelector(".act-customize-tools");
  if (!toolbarZones.outsidePrimary || !toolbarZones.outsideSecondary || !toolbarZones.more || !element_2a7fa0 || !element_c5cbfd || !element_1edc56) {
    return {
      closeMoreMenu() {}
    };
  }
  applyToolbarLayoutToDom({
    toolbarEl: element_3540e1,
    layoutInput: _0x599779(getStateSnapshot()),
    imageToolbarActions: toolbarActions,
    normalizeImageToolbarLayout: normalizeToolbarLayout,
    getToolbarActionFromButton: getToolbarActionFromButton
  });
  let _0x548eb4 = false;
  let _0x2538ac = false;
  let _0x5c7bec = false;
  let _0x23319f = null;
  let _0x3272f7 = null;
  let _0x22aec7 = null;
  let _0xcae6ad = 0;
  const parentNode = element_c5cbfd.parentNode;
  const nextSibling = element_c5cbfd.nextSibling;
  const _0x4aded9 = () => {
    if (_0xcae6ad) {
      cancelAnimationFrame(_0xcae6ad);
    }
    _0xcae6ad = 0;
    element_c5cbfd.classList.remove("is-portaled");
    element_c5cbfd.removeAttribute("style");
    if (parentNode && element_c5cbfd.parentNode !== parentNode) {
      const _0x44dd6e = nextSibling && nextSibling.parentNode === parentNode ? nextSibling : null;
      parentNode.insertBefore(element_c5cbfd, _0x44dd6e);
    }
  };
  const _0x416ceb = () => {
    if (!_0x548eb4 || element_c5cbfd.hidden || !element_3540e1.isConnected) {
      _0x4aded9();
      return;
    }
    const boundingClientRect = element_3540e1.getBoundingClientRect();
    if (boundingClientRect.width > 0 && boundingClientRect.height > 0) {
      const _0x7798c3 = Number(document.querySelector?.(".v2-canvas-stage")?.getBoundingClientRect?.()?.top);
      const _0x390b98 = Number.isFinite(_0x7798c3) ? Math.max(0, _0x7798c3) : 0;
      const _0x41a2d7 = element_c5cbfd.getBoundingClientRect?.() || {};
      const _0x53184c = Number(element_c5cbfd.offsetHeight) || Number(_0x41a2d7.height) || 0;
      element_c5cbfd.style.transform = "translate(0, 0)";
      positionAnchoredSubmenu({
        submenu: element_c5cbfd,
        anchorRect: boundingClientRect,
        horizontalPlacement: "center",
        verticalPlacement: boundingClientRect.top - _0x390b98 >= _0x53184c + 18 ? "above" : "below",
        verticalGap: 10,
        position: "fixed",
        viewportMargin: 8,
        viewportTop: _0x390b98,
        viewportWidth: globalThis.window?.innerWidth,
        viewportHeight: globalThis.window?.innerHeight
      });
    }
    _0xcae6ad = requestAnimationFrame(_0x416ceb);
  };
  const _0x2a6041 = () => {
    if (element_c5cbfd.parentNode !== document.body) {
      document.body.appendChild(element_c5cbfd);
    }
    element_c5cbfd.classList.add("is-portaled");
    element_c5cbfd.style.transform = "translate(0, 0)";
    if (_0xcae6ad) {
      cancelAnimationFrame(_0xcae6ad);
    }
    _0xcae6ad = 0;
  };
  const _0x37cb37 = () => {
    const toolbarActionButtons = collectToolbarActionButtons(element_3540e1, getToolbarActionFromButton);
    collectToolbarActionButtons(element_c5cbfd, getToolbarActionFromButton).forEach((_0x5ccf0e, _0x3c92e1) => toolbarActionButtons.set(_0x3c92e1, _0x5ccf0e));
    return toolbarActionButtons;
  };
  const _0x565377 = (element_4cc190, _0x9864f2) => {
    element_4cc190.classList.toggle("is-drop-target", !!_0x9864f2);
  };
  const _0x53871e = _0x3796e0 => {
    if (_0x3272f7 === _0x3796e0) {
      return;
    }
    if (_0x3272f7) {
      _0x565377(_0x3272f7, false);
    }
    _0x3272f7 = _0x3796e0 || null;
    if (_0x3272f7) {
      _0x565377(_0x3272f7, true);
    }
  };
  const _0x389c48 = () => {
    _0x53871e(null);
    Object.values(toolbarZones).forEach(_0x37c522 => _0x565377(_0x37c522, false));
  };
  const _0x168cdd = _0x38a135 => {
    element_3540e1.classList.toggle("is-toolbar-drag-active", !!_0x38a135);
    element_c5cbfd.classList.toggle("is-toolbar-drag-active", !!_0x38a135);
  };
  const _0x15fc1e = () => Object.values(toolbarZones).flatMap(_0x415a19 => Array.from(_0x415a19?.querySelectorAll?.(".ftb-btn") || []).filter(_0x31bf7d => getToolbarActionFromButton(_0x31bf7d)));
  const _0xe70056 = _0x2f435e => {
    const _0x54fb29 = _0x15fc1e();
    const map = new Map(_0x54fb29.map(element_142765 => [element_142765, element_142765.getBoundingClientRect?.() || {}]));
    const _0x1cf8f0 = _0x2f435e();
    if (!_0x1cf8f0) {
      return false;
    }
    _0x15fc1e().forEach(element_50c5d9 => {
      const _0x3aef2b = map.get(element_50c5d9);
      if (!_0x3aef2b) {
        return;
      }
      const _0x71549f = element_50c5d9.getBoundingClientRect?.() || {};
      const _0x42fe5f = Number(_0x3aef2b.left || 0) - Number(_0x71549f.left || 0);
      const _0x4930da = Number(_0x3aef2b.top || 0) - Number(_0x71549f.top || 0);
      if (_0x42fe5f === 0 && _0x4930da === 0) {
        return;
      }
      element_50c5d9.style.transform = "translate(" + _0x42fe5f + "px, " + _0x4930da + "px)";
      element_50c5d9.style.transition = "none";
      const _0x315982 = typeof requestAnimationFrame === "function" ? requestAnimationFrame : _0x130618 => setTimeout(_0x130618, 0);
      _0x315982(() => {
        element_50c5d9.style.transform = "";
        element_50c5d9.style.transition = "transform 0.2s cubic-bezier(0.2, 0.8, 0.2, 1)";
      });
    });
    return true;
  };
  const _0x21afaa = () => {
    const toolbarLayoutFromDom = readToolbarLayoutFromDom(element_3540e1, getToolbarActionFromButton, normalizeToolbarLayout, toolbarZones);
    const _0x5ef17c = serializeToolbarLayout(_0x599779(getStateSnapshot()));
    const _0x19a637 = serializeToolbarLayout(toolbarLayoutFromDom);
    if (_0x5ef17c === _0x19a637) {
      return;
    }
    _0x28605f(toolbarLayoutFromDom);
  };
  const _0x39d78c = (element_1bbb9d, _0x5c7cdb) => {
    const _0x27545c = Array.from(element_1bbb9d.querySelectorAll(".ftb-btn")).filter(_0x2fcdd9 => _0x2fcdd9 !== _0x23319f);
    for (const element_12a62e of _0x27545c) {
      const boundingClientRect = element_12a62e.getBoundingClientRect();
      const _0x1142dd = boundingClientRect.left + boundingClientRect.width / 2;
      if (_0x5c7cdb < _0x1142dd) {
        return element_12a62e;
      }
    }
    return null;
  };
  const _0x413f3b = (_0x119145, event) => {
    const element_218c1e = event.target?.closest?.(".ftb-btn");
    if (element_218c1e === _0x23319f) {
      return _0x23319f;
    }
    if (element_218c1e && _0x119145.contains(element_218c1e) && getToolbarActionFromButton(element_218c1e)) {
      const boundingClientRect = element_218c1e.getBoundingClientRect();
      const _0x28bb99 = boundingClientRect.left + boundingClientRect.width / 2;
      if (Number(event.clientX || 0) < _0x28bb99) {
        return element_218c1e;
      } else {
        return element_218c1e.nextElementSibling;
      }
    }
    return _0x39d78c(_0x119145, event.clientX);
  };
  const _0x1d4eb1 = (element_219724, _0xcc7795) => {
    if (!_0x23319f || !element_219724) {
      return false;
    }
    if (_0xcc7795 === _0x23319f) {
      return false;
    }
    const _0x583f08 = _0xcc7795 || null;
    if (_0x23319f.parentNode === element_219724) {
      const nextElementSibling = _0x23319f.nextElementSibling;
      if (_0x583f08 && nextElementSibling === _0x583f08) {
        return false;
      }
      if (!_0x583f08 && _0x23319f === element_219724.lastElementChild) {
        return false;
      }
    }
    return _0xe70056(() => {
      if (_0x583f08) {
        element_219724.insertBefore(_0x23319f, _0x583f08);
      } else {
        element_219724.appendChild(_0x23319f);
      }
      return true;
    });
  };
  const _0x47bdd8 = _0x3f4e36 => {
    _0x5c7bec = !!_0x3f4e36;
    element_1edc56.classList.toggle("is-tooltip-pinned", _0x5c7bec);
  };
  const _0x278a81 = _0x25cf4b => {
    _0x2538ac = !!_0x25cf4b;
    element_3540e1.classList.toggle("is-toolbar-customizing", _0x2538ac);
    element_c5cbfd.classList.toggle("is-toolbar-customizing", _0x2538ac);
    _0x47bdd8(_0x2538ac);
    element_1edc56.hidden = false;
    element_1edc56.classList.toggle("is-active", _0x2538ac);
    element_1edc56.textContent = _0x2538ac ? imageToolbarText("done") : imageToolbarText("customize");
    element_1edc56.setAttribute("aria-label", _0x2538ac ? imageToolbarText("doneCustomize") : imageToolbarText("customize"));
    _0x37cb37().forEach(element_2fe63d => {
      element_2fe63d.draggable = _0x2538ac;
      element_2fe63d.classList.toggle("is-toolbar-draggable", _0x2538ac);
    });
    if (!_0x2538ac) {
      _0x23319f = null;
      _0x168cdd(false);
      _0x389c48();
      _0x37cb37().forEach(element_4a5256 => {
        element_4a5256.classList.remove("is-toolbar-dragging");
        element_4a5256.classList.remove("is-toolbar-dragging-capture");
      });
    }
  };
  const _0x4fe2f0 = () => {
    if (!_0x548eb4) {
      return;
    }
    _0x548eb4 = false;
    if (_0x2538ac) {
      _0x4aded9();
      _0x21afaa();
    }
    _0x278a81(false);
    element_2a7fa0.classList.remove("is-active");
    element_c5cbfd.hidden = true;
    _0x4aded9();
    if (_0x22aec7) {
      document.removeEventListener("pointerdown", _0x22aec7, true);
      _0x22aec7 = null;
    }
  };
  const _0x290cd6 = () => {
    if (_0x548eb4) {
      return;
    }
    _0x548eb4 = true;
    element_2a7fa0.classList.add("is-active");
    _0x2a6041();
    element_c5cbfd.hidden = false;
    _0x416ceb();
    if (!_0x22aec7) {
      _0x22aec7 = _0x316612 => {
        if (!element_3540e1.contains(_0x316612.target) && !element_c5cbfd.contains(_0x316612.target)) {
          _0x4fe2f0();
        }
      };
      document.addEventListener("pointerdown", _0x22aec7, true);
    }
  };
  element_2a7fa0.addEventListener("click", event_382c0f => {
    event_382c0f.preventDefault();
    event_382c0f.stopPropagation();
    if (_0x548eb4) {
      _0x4fe2f0();
    } else {
      _0x290cd6();
    }
  });
  element_1edc56.addEventListener("click", event_55ba4e => {
    event_55ba4e.preventDefault();
    event_55ba4e.stopPropagation();
    _0x290cd6();
    if (_0x2538ac) {
      _0x278a81(false);
      _0x21afaa();
      return;
    }
    _0x278a81(true);
  });
  const _0x12dc68 = event => {
    const _0x221612 = event.target?.closest?.(".ftb-btn");
    if (!_0x221612) {
      return;
    }
    const toolbarActionFromButton = getToolbarActionFromButton(_0x221612);
    if (!toolbarActionFromButton) {
      return;
    }
    if (_0x2538ac) {
      event.preventDefault();
      event.stopPropagation();
      return;
    }
    if (toolbarZones.more.contains(_0x221612)) {
      if (set.has(toolbarActionFromButton)) {
        return;
      }
      queueMicrotask(() => {
        if (!element_3540e1.isConnected) {
          return;
        }
        if (_0x2538ac) {
          return;
        }
        _0x4fe2f0();
      });
    }
  };
  element_3540e1.addEventListener("click", _0x12dc68, true);
  element_c5cbfd.addEventListener("click", _0x12dc68, true);
  collectToolbarActionButtons(element_3540e1, getToolbarActionFromButton).forEach(element_5b77ec => {
    if (element_5b77ec.dataset.toolbarDnDBound === "1") {
      return;
    }
    element_5b77ec.dataset.toolbarDnDBound = "1";
    element_5b77ec.addEventListener("dragstart", event_363813 => {
      if (!_0x2538ac) {
        event_363813.preventDefault();
        return;
      }
      _0x23319f = element_5b77ec;
      _0x168cdd(true);
      element_5b77ec.classList.add("is-toolbar-dragging-capture");
      setTimeout(() => {
        if (_0x23319f === element_5b77ec) {
          element_5b77ec.classList.add("is-toolbar-dragging");
        }
      }, 0);
      if (event_363813.dataTransfer) {
        event_363813.dataTransfer.effectAllowed = "move";
        event_363813.dataTransfer.setData("text/plain", "image-toolbar-button");
      }
    });
    element_5b77ec.addEventListener("dragend", () => {
      element_5b77ec.classList.remove("is-toolbar-dragging-capture");
      element_5b77ec.classList.remove("is-toolbar-dragging");
      _0x23319f = null;
      _0x168cdd(false);
      _0x389c48();
    });
  });
  Object.values(toolbarZones).forEach(element_479576 => {
    if (element_479576.dataset.toolbarDropBound === "1") {
      return;
    }
    element_479576.dataset.toolbarDropBound = "1";
    element_479576.addEventListener("dragover", event_45eac7 => {
      if (!_0x2538ac || !_0x23319f) {
        return;
      }
      event_45eac7.preventDefault();
      _0x53871e(element_479576);
      const _0x7f4ac4 = _0x413f3b(element_479576, event_45eac7);
      _0x1d4eb1(element_479576, _0x7f4ac4);
    });
    element_479576.addEventListener("dragleave", _0x3246e6 => {
      if (_0x23319f) {
        const relatedTarget = _0x3246e6.relatedTarget || null;
        if (!relatedTarget || element_479576.contains(relatedTarget)) {
          return;
        }
      }
      if (_0x3272f7 === element_479576) {
        _0x53871e(null);
      }
    });
    element_479576.addEventListener("drop", event_1d6d21 => {
      if (!_0x2538ac || !_0x23319f) {
        return;
      }
      event_1d6d21.preventDefault();
      _0x53871e(null);
      _0x21afaa();
    });
  });
  return {
    closeMoreMenu: _0x4fe2f0
  };
}
