const TOOLTIP_ATTRS = ["data-tooltip", "data-tooltip-right"];
const OVERFLOW_TOOLTIP_ATTR = "data-tooltip-overflow";
const NATIVE_TITLE_BACKUP_ATTR = "data-native-title";
const GENERATED_TOOLTIP_ATTR = "data-tooltip-source";
const GENERATED_TOOLTIP_VALUE = "native-title";
const TOOLTIP_PORTAL_CLASS = "global-tooltip";
const TOOLTIP_PORTAL_READY_CLASS = "has-global-tooltip-portal";
const TOOLTIP_ARROW_CLASS = "global-tooltip-arrow";
const DEFAULT_TOOLTIP_PLACEMENT = "top";
const RIGHT_TOOLTIP_PLACEMENT = "right";
const TOOLTIP_GAP_PX = 12;
const TOOLTIP_VIEWPORT_PADDING_PX = 8;
const TOOLTIP_ARROW_PADDING_PX = 12;
const TOOLTIP_INTERACTION_SUPPRESS_MS = 420;
const GLOBAL_TOOLTIP_EXCLUDE_SELECTOR = ".generation-node-help-tip";
let installed = null;
function isElementNode(_0x2b3266) {
  return _0x2b3266 && _0x2b3266.nodeType === 1;
}
function clamp(_0x35ca17, _0x3d431b, _0x607856) {
  const _0x174508 = Number.isFinite(_0x3d431b) ? _0x3d431b : 0;
  const _0x6d9a46 = Number.isFinite(_0x607856) ? Math.max(_0x174508, _0x607856) : _0x174508;
  return Math.min(Math.max(_0x35ca17, _0x174508), _0x6d9a46);
}
function normalizeRect(node = {}) {
  const _0x530926 = Number(node.left) || 0;
  const _0x3e5027 = Number(node.top) || 0;
  const _0x1588ed = Number(node.width) || Math.max(0, (Number(node.right) || _0x530926) - _0x530926);
  const _0x473e5a = Number(node.height) || Math.max(0, (Number(node.bottom) || _0x3e5027) - _0x3e5027);
  return {
    left: _0x530926,
    top: _0x3e5027,
    right: Number(node.right) || _0x530926 + _0x1588ed,
    bottom: Number(node.bottom) || _0x3e5027 + _0x473e5a,
    width: _0x1588ed,
    height: _0x473e5a
  };
}
function normalizeViewport(node = {}) {
  return {
    width: Number(node.width) || Number(node.innerWidth) || Number(globalThis.innerWidth) || 0,
    height: Number(node.height) || Number(node.innerHeight) || Number(globalThis.innerHeight) || 0,
    padding: Number(node.padding) >= 0 ? Number(node.padding) : TOOLTIP_VIEWPORT_PADDING_PX,
    gap: Number(node.gap) >= 0 ? Number(node.gap) : TOOLTIP_GAP_PX,
    arrowPadding: Number(node.arrowPadding) >= 0 ? Number(node.arrowPadding) : TOOLTIP_ARROW_PADDING_PX
  };
}
function getTooltipNow(_0x5433b4) {
  const defaultView = _0x5433b4?.defaultView || globalThis;
  const performance = defaultView.performance || globalThis.performance;
  if (typeof performance?.now === "function") {
    return performance.now();
  }
  return Date.now();
}
export function computeTooltipPosition(_0x55dddb, _0x36b563, _0x376454, _0x49eaf0 = DEFAULT_TOOLTIP_PLACEMENT) {
  const rect = normalizeRect(_0x55dddb);
  const rect2 = normalizeRect(_0x36b563);
  const viewport = normalizeViewport(_0x376454);
  const _0x11cd98 = viewport.width - viewport.padding - rect2.width;
  const _0x1903af = viewport.height - viewport.padding - rect2.height;
  const _0x5cc983 = rect.left + rect.width / 2;
  const _0x499a28 = rect.top + rect.height / 2;
  let _0x926816 = _0x49eaf0 === RIGHT_TOOLTIP_PLACEMENT ? RIGHT_TOOLTIP_PLACEMENT : "top";
  let _0x4b5240 = _0x5cc983 - rect2.width / 2;
  let _0x662067 = rect.top - rect2.height - viewport.gap;
  if (_0x926816 === "top") {
    const _0x352a79 = rect.bottom + viewport.gap;
    if (_0x662067 < viewport.padding && _0x352a79 + rect2.height <= viewport.height - viewport.padding) {
      _0x926816 = "bottom";
      _0x662067 = _0x352a79;
    }
    _0x4b5240 = clamp(_0x4b5240, viewport.padding, _0x11cd98);
    _0x662067 = clamp(_0x662067, viewport.padding, _0x1903af);
    return {
      left: _0x4b5240,
      top: _0x662067,
      placement: _0x926816,
      arrowLeft: clamp(_0x5cc983 - _0x4b5240, viewport.arrowPadding, rect2.width - viewport.arrowPadding),
      arrowTop: null
    };
  }
  _0x4b5240 = rect.right + viewport.gap;
  _0x662067 = _0x499a28 - rect2.height / 2;
  if (_0x4b5240 + rect2.width > viewport.width - viewport.padding && rect.left - viewport.gap - rect2.width >= viewport.padding) {
    _0x926816 = "left";
    _0x4b5240 = rect.left - viewport.gap - rect2.width;
  }
  _0x4b5240 = clamp(_0x4b5240, viewport.padding, _0x11cd98);
  _0x662067 = clamp(_0x662067, viewport.padding, _0x1903af);
  return {
    left: _0x4b5240,
    top: _0x662067,
    placement: _0x926816,
    arrowLeft: null,
    arrowTop: clamp(_0x499a28 - _0x662067, viewport.arrowPadding, rect2.height - viewport.arrowPadding)
  };
}
function hasUnifiedTooltip(_0x16d736) {
  return TOOLTIP_ATTRS.some(_0x325bb8 => {
    const attribute = _0x16d736.getAttribute(_0x325bb8);
    return typeof attribute === "string" && attribute.trim();
  });
}
function shouldMirrorToAriaLabel(_0x4f99a3) {
  if (_0x4f99a3.hasAttribute("aria-label")) {
    return false;
  }
  const _0x4963f5 = String(_0x4f99a3.tagName || "").toLowerCase();
  if (_0x4963f5 === "button" || _0x4963f5 === "input" || _0x4963f5 === "select") {
    return true;
  }
  return _0x4f99a3.hasAttribute("role") || _0x4f99a3.hasAttribute("tabindex");
}
export function unifyNativeTooltipElement(element_57628d) {
  if (!isElementNode(element_57628d) || !element_57628d.hasAttribute("title")) {
    return false;
  }
  const _0x15c84b = String(element_57628d.getAttribute("title") || "").trim();
  const _0x5065ed = element_57628d.getAttribute(GENERATED_TOOLTIP_ATTR) === GENERATED_TOOLTIP_VALUE;
  if (_0x15c84b) {
    if (_0x5065ed || !hasUnifiedTooltip(element_57628d)) {
      element_57628d.setAttribute("data-tooltip", _0x15c84b);
      element_57628d.setAttribute(GENERATED_TOOLTIP_ATTR, GENERATED_TOOLTIP_VALUE);
    }
    element_57628d.setAttribute(NATIVE_TITLE_BACKUP_ATTR, _0x15c84b);
    if (shouldMirrorToAriaLabel(element_57628d)) {
      element_57628d.setAttribute("aria-label", _0x15c84b);
    }
  } else if (_0x5065ed) {
    element_57628d.removeAttribute("data-tooltip");
    element_57628d.removeAttribute(GENERATED_TOOLTIP_ATTR);
    element_57628d.removeAttribute(NATIVE_TITLE_BACKUP_ATTR);
  }
  element_57628d.removeAttribute("title");
  return true;
}
export function unifyNativeTooltips(element_4e0ed4 = globalThis.document) {
  if (!element_4e0ed4) {
    return 0;
  }
  let _0x2f1785 = 0;
  if (isElementNode(element_4e0ed4) && unifyNativeTooltipElement(element_4e0ed4)) {
    _0x2f1785 += 1;
  }
  const _0x5e109a = element_4e0ed4.querySelectorAll?.("[title]");
  if (!_0x5e109a) {
    return _0x2f1785;
  }
  _0x5e109a.forEach(_0x597f8e => {
    if (unifyNativeTooltipElement(_0x597f8e)) {
      _0x2f1785 += 1;
    }
  });
  return _0x2f1785;
}
function normalizeMutationRecord(_0x386956) {
  if (_0x386956.type === "attributes") {
    unifyNativeTooltipElement(_0x386956.target);
  }
}
function getTooltipDescriptor(element_2d2b41) {
  if (!isElementNode(element_2d2b41)) {
    return null;
  }
  if (element_2d2b41.closest?.(GLOBAL_TOOLTIP_EXCLUDE_SELECTOR)) {
    return null;
  }
  if (element_2d2b41.hasAttribute?.(OVERFLOW_TOOLTIP_ATTR) && !(Number(element_2d2b41.scrollWidth) > Number(element_2d2b41.clientWidth) + 1) && !(Number(element_2d2b41.scrollHeight) > Number(element_2d2b41.clientHeight) + 1)) {
    return null;
  }
  const _0x134be2 = String(element_2d2b41.closest?.("[data-tooltip-placement]")?.getAttribute?.("data-tooltip-placement") || "").trim();
  const _0x32b0d4 = _0x134be2 === DEFAULT_TOOLTIP_PLACEMENT || _0x134be2 === RIGHT_TOOLTIP_PLACEMENT ? _0x134be2 : null;
  const _0x5ae135 = String(element_2d2b41.getAttribute("data-tooltip-right") || "").trim();
  if (_0x5ae135) {
    if (element_2d2b41.getAttribute("aria-expanded") === "true") {
      return null;
    }
    return {
      text: _0x5ae135,
      placement: _0x32b0d4 || RIGHT_TOOLTIP_PLACEMENT
    };
  }
  const _0x4827dd = String(element_2d2b41.getAttribute("data-tooltip") || "").trim();
  if (_0x4827dd) {
    return {
      text: _0x4827dd,
      placement: _0x32b0d4 || DEFAULT_TOOLTIP_PLACEMENT
    };
  }
  return null;
}
function findTooltipTarget(_0x4b2ede) {
  let _0x566080 = isElementNode(_0x4b2ede) ? _0x4b2ede : _0x4b2ede?.parentElement;
  while (isElementNode(_0x566080)) {
    if (getTooltipDescriptor(_0x566080)) {
      return _0x566080;
    }
    _0x566080 = _0x566080.parentElement;
  }
  return null;
}
function createTooltipPortal(_0x525a37) {
  const element = _0x525a37.createElement("div");
  element.className = TOOLTIP_PORTAL_CLASS;
  element.setAttribute("role", "tooltip");
  element.hidden = true;
  const element2 = _0x525a37.createElement("div");
  element2.className = TOOLTIP_ARROW_CLASS;
  element.appendChild(element2);
  _0x525a37.body?.appendChild(element);
  return {
    portal: element,
    arrow: element2
  };
}
export function installTooltipUnifier(element_45bf0d = globalThis.document) {
  if (!element_45bf0d?.documentElement) {
    return () => {};
  }
  if (installed) {
    return installed.cleanup;
  }
  unifyNativeTooltips(element_45bf0d);
  element_45bf0d.documentElement.classList?.add(TOOLTIP_PORTAL_READY_CLASS);
  let element_446d6d = null;
  let element_54aa68 = null;
  let _0x3c8cdb = null;
  let _0x189304 = 0;
  let _0x2c1453 = null;
  let _0x3322d4 = null;
  let _0x387661 = false;
  const set = new Set();
  const _0x1c5eff = () => {
    if (element_54aa68 && element_54aa68.isConnected !== false) {
      return element_54aa68;
    }
    if (!element_45bf0d.body || typeof element_45bf0d.createElement !== "function") {
      return null;
    }
    const tooltipPortal = createTooltipPortal(element_45bf0d);
    element_54aa68 = tooltipPortal.portal;
    _0x3c8cdb = tooltipPortal.arrow;
    return element_54aa68;
  };
  const _0x551a34 = (_0x205698 = null) => {
    if (_0x205698 && element_446d6d !== _0x205698) {
      return;
    }
    element_446d6d = null;
    if (!element_54aa68) {
      return;
    }
    element_54aa68.classList?.remove("is-visible");
    element_54aa68.hidden = true;
  };
  const _0x3b18ff = _0x57ada7 => {
    if (getTooltipNow(element_45bf0d) >= _0x189304) {
      _0x2c1453 = null;
      return false;
    }
    if (!_0x2c1453) {
      return true;
    }
    return _0x57ada7 === _0x2c1453 || _0x57ada7?.contains?.(_0x2c1453) || _0x2c1453?.contains?.(_0x57ada7);
  };
  const _0xc86fd6 = _0x4be9d3 => {
    _0x2c1453 = isElementNode(_0x4be9d3) ? _0x4be9d3 : null;
    _0x189304 = Math.max(_0x189304, getTooltipNow(element_45bf0d) + TOOLTIP_INTERACTION_SUPPRESS_MS);
  };
  const _0x225ecb = () => {
    if (!element_446d6d || !element_54aa68 || element_54aa68.hidden) {
      return;
    }
    if (!element_45bf0d.documentElement.contains?.(element_446d6d)) {
      _0x551a34();
      return;
    }
    const tooltipDescriptor = getTooltipDescriptor(element_446d6d);
    if (!tooltipDescriptor) {
      _0x551a34();
      return;
    }
    const _0x1d7268 = element_446d6d.getBoundingClientRect?.();
    const _0x13448a = element_54aa68.getBoundingClientRect?.();
    if (!_0x1d7268 || !_0x13448a) {
      return;
    }
    const defaultView = element_45bf0d.defaultView || globalThis;
    const tooltipPosition = computeTooltipPosition(_0x1d7268, _0x13448a, {
      width: defaultView.innerWidth,
      height: defaultView.innerHeight
    }, tooltipDescriptor.placement);
    element_54aa68.style.left = tooltipPosition.left + "px";
    element_54aa68.style.top = tooltipPosition.top + "px";
    element_54aa68.dataset.placement = tooltipPosition.placement;
    element_54aa68.classList?.toggle("is-placement-right", tooltipPosition.placement === "right");
    element_54aa68.classList?.toggle("is-placement-left", tooltipPosition.placement === "left");
    element_54aa68.classList?.toggle("is-placement-bottom", tooltipPosition.placement === "bottom");
    element_54aa68.classList?.toggle("is-placement-top", tooltipPosition.placement === "top");
    if (_0x3c8cdb) {
      if (tooltipPosition.arrowLeft != null) {
        _0x3c8cdb.style.left = tooltipPosition.arrowLeft + "px";
        _0x3c8cdb.style.top = "";
      }
      if (tooltipPosition.arrowTop != null) {
        _0x3c8cdb.style.top = tooltipPosition.arrowTop + "px";
        _0x3c8cdb.style.left = "";
      }
    }
  };
  const _0x595cc9 = (_0x1da3d4, {
    force = false
  } = {}) => {
    if (!force && _0x3b18ff(_0x1da3d4)) {
      _0x551a34(_0x1da3d4);
      return;
    }
    const tooltipDescriptor = getTooltipDescriptor(_0x1da3d4);
    if (!tooltipDescriptor) {
      _0x551a34(_0x1da3d4);
      return;
    }
    const element_21ca93 = _0x1c5eff();
    if (!element_21ca93) {
      return;
    }
    element_446d6d = _0x1da3d4;
    element_21ca93.textContent = tooltipDescriptor.text;
    if (_0x3c8cdb) {
      element_21ca93.appendChild(_0x3c8cdb);
    }
    element_21ca93.hidden = false;
    element_21ca93.classList?.remove("is-visible");
    element_21ca93.style.left = "0px";
    element_21ca93.style.top = "0px";
    _0x225ecb();
    element_21ca93.classList?.add("is-visible");
  };
  const _0x26304d = element_3eb15f => {
    if (!isElementNode(element_3eb15f)) {
      return;
    }
    const _0x1f4bf3 = element_3eb15f.classList?.contains("is-tooltip-pinned");
    if (_0x1f4bf3 && getTooltipDescriptor(element_3eb15f)) {
      _0x595cc9(element_3eb15f, {
        force: true
      });
      return;
    }
    if (element_446d6d === element_3eb15f) {
      const tooltipDescriptor = getTooltipDescriptor(element_3eb15f);
      if (tooltipDescriptor) {
        _0x595cc9(element_3eb15f);
      } else {
        _0x551a34(element_3eb15f);
      }
    }
  };
  const _0x47e7e3 = () => {
    _0x3322d4 = null;
    _0x387661 = false;
    const set2 = new Set(set);
    set.clear();
    const _0xa80816 = Array.from(set2).filter(_0x120fdd => {
      let parentElement = _0x120fdd?.parentElement;
      while (isElementNode(parentElement)) {
        if (set2.has(parentElement)) {
          return false;
        }
        parentElement = parentElement.parentElement;
      }
      return true;
    });
    _0xa80816.forEach(_0x5ba433 => {
      if (_0x5ba433?.isConnected === false || !element_45bf0d.documentElement.contains?.(_0x5ba433)) {
        return;
      }
      unifyNativeTooltips(_0x5ba433);
    });
  };
  const _0x9acfb7 = () => {
    if (_0x3322d4 != null || _0x387661) {
      return;
    }
    const defaultView = element_45bf0d.defaultView || globalThis;
    if (typeof defaultView.requestAnimationFrame === "function") {
      _0x3322d4 = defaultView.requestAnimationFrame(_0x47e7e3);
      return;
    }
    _0x387661 = true;
    queueMicrotask(_0x47e7e3);
  };
  const _0x4ca777 = _0x170aeb => {
    if (!isElementNode(_0x170aeb)) {
      return;
    }
    set.add(_0x170aeb);
    _0x9acfb7();
  };
  const MutationObserver = element_45bf0d.defaultView?.MutationObserver || globalThis.MutationObserver;
  const _0x2b1153 = MutationObserver ? new MutationObserver(_0x5ca600 => {
    _0x5ca600.forEach(_0x5c890e => {
      if (_0x5c890e.type === "childList") {
        _0x5c890e.addedNodes?.forEach?.(_0x4ca777);
      } else {
        normalizeMutationRecord(_0x5c890e);
      }
      if (_0x5c890e.type === "attributes" && ["class", "data-tooltip", "data-tooltip-right", OVERFLOW_TOOLTIP_ATTR, "aria-expanded"].includes(_0x5c890e.attributeName)) {
        _0x26304d(_0x5c890e.target);
      }
    });
    if (element_446d6d && !element_45bf0d.documentElement.contains?.(element_446d6d)) {
      _0x551a34();
    }
  }) : null;
  _0x2b1153?.observe(element_45bf0d.documentElement, {
    subtree: true,
    childList: true,
    attributes: true,
    attributeFilter: ["title", "class", "data-tooltip", "data-tooltip-right", OVERFLOW_TOOLTIP_ATTR, "aria-expanded"]
  });
  const _0x3f2284 = _0x2dccaa => {
    const target = _0x2dccaa.target?.closest?.("[title]") || _0x2dccaa.target;
    unifyNativeTooltipElement(target);
    const tooltipTarget = findTooltipTarget(_0x2dccaa.target);
    if (tooltipTarget) {
      _0x595cc9(tooltipTarget);
    }
  };
  const _0x433a03 = _0x44b82f => {
    if (!element_446d6d) {
      return;
    }
    if (element_446d6d.contains?.(_0x44b82f.relatedTarget)) {
      return;
    }
    _0x551a34(element_446d6d);
  };
  const _0x3c53f0 = _0x1c1125 => {
    const target = _0x1c1125.target?.closest?.("[title]") || _0x1c1125.target;
    unifyNativeTooltipElement(target);
    const tooltipTarget = findTooltipTarget(_0x1c1125.target);
    if (tooltipTarget) {
      _0x595cc9(tooltipTarget);
    }
  };
  const _0x2dc0f4 = _0x41d23e => {
    if (!element_446d6d) {
      return;
    }
    if (element_446d6d.contains?.(_0x41d23e.relatedTarget)) {
      return;
    }
    _0x551a34(element_446d6d);
  };
  const _0x3234c0 = () => {
    _0x551a34();
  };
  const _0x3bc368 = _0x2d1a5c => {
    _0xc86fd6(_0x2d1a5c.target);
    _0x551a34();
  };
  const _0xfd6cac = _0x1ac9ec => {
    _0xc86fd6(_0x1ac9ec.target);
    _0x551a34();
  };
  element_45bf0d.addEventListener?.("pointerover", _0x3f2284, true);
  element_45bf0d.addEventListener?.("pointerout", _0x433a03, true);
  element_45bf0d.addEventListener?.("focusin", _0x3c53f0, true);
  element_45bf0d.addEventListener?.("focusout", _0x2dc0f4, true);
  element_45bf0d.addEventListener?.("pointerdown", _0x3bc368, true);
  element_45bf0d.addEventListener?.("click", _0xfd6cac, true);
  element_45bf0d.addEventListener?.("scroll", _0x3234c0, true);
  element_45bf0d.defaultView?.addEventListener?.("scroll", _0x3234c0, true);
  element_45bf0d.defaultView?.addEventListener?.("resize", _0x3234c0);
  const _0x1c468a = () => {
    _0x2b1153?.disconnect();
    const defaultView = element_45bf0d.defaultView || globalThis;
    if (_0x3322d4 != null && typeof defaultView.cancelAnimationFrame === "function") {
      defaultView.cancelAnimationFrame(_0x3322d4);
    }
    _0x3322d4 = null;
    _0x387661 = false;
    set.clear();
    element_45bf0d.removeEventListener?.("pointerover", _0x3f2284, true);
    element_45bf0d.removeEventListener?.("pointerout", _0x433a03, true);
    element_45bf0d.removeEventListener?.("focusin", _0x3c53f0, true);
    element_45bf0d.removeEventListener?.("focusout", _0x2dc0f4, true);
    element_45bf0d.removeEventListener?.("pointerdown", _0x3bc368, true);
    element_45bf0d.removeEventListener?.("click", _0xfd6cac, true);
    element_45bf0d.removeEventListener?.("scroll", _0x3234c0, true);
    element_45bf0d.defaultView?.removeEventListener?.("scroll", _0x3234c0, true);
    element_45bf0d.defaultView?.removeEventListener?.("resize", _0x3234c0);
    element_45bf0d.documentElement.classList?.remove(TOOLTIP_PORTAL_READY_CLASS);
    element_54aa68?.remove?.();
    element_446d6d = null;
    element_54aa68 = null;
    _0x3c8cdb = null;
    _0x2c1453 = null;
    installed = null;
  };
  installed = {
    cleanup: _0x1c468a
  };
  return _0x1c468a;
}
