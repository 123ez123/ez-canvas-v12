export const WORKSPACE_MARQUEE_DRAG_THRESHOLD = 5;
function normalizeCoordinate(_0x49cf2a) {
  const _0x185906 = Number(_0x49cf2a);
  if (Number.isFinite(_0x185906)) {
    return _0x185906;
  } else {
    return 0;
  }
}
function normalizeSelector(_0x46ada4) {
  return String(_0x46ada4 || "").trim();
}
function clamp(_0x155c8e, _0x29a303, _0x2edc09) {
  return Math.max(_0x29a303, Math.min(_0x2edc09, _0x155c8e));
}
export function hasWorkspaceMarqueeDrag(_0x1234e2, _0x345eed, _0xbe6d9c, _0x1cc108, _0x1bd911 = WORKSPACE_MARQUEE_DRAG_THRESHOLD) {
  const _0x3dd6f3 = normalizeCoordinate(_0xbe6d9c) - normalizeCoordinate(_0x1234e2);
  const _0x503543 = normalizeCoordinate(_0x1cc108) - normalizeCoordinate(_0x345eed);
  return Math.hypot(_0x3dd6f3, _0x503543) >= Math.max(0, normalizeCoordinate(_0x1bd911));
}
export function createWorkspaceMarqueeRect(_0x588ba9, _0x3ed6cc, _0x551970, _0x5790ee, _0x5b1b06 = null) {
  let coordinate = normalizeCoordinate(_0x588ba9);
  let coordinate2 = normalizeCoordinate(_0x3ed6cc);
  let coordinate3 = normalizeCoordinate(_0x551970);
  let coordinate4 = normalizeCoordinate(_0x5790ee);
  if (_0x5b1b06) {
    const coordinate5 = normalizeCoordinate(_0x5b1b06.left);
    const coordinate6 = normalizeCoordinate(_0x5b1b06.top);
    const _0x2f0bcd = Math.max(coordinate5, normalizeCoordinate(_0x5b1b06.right));
    const _0x1d1c5a = Math.max(coordinate6, normalizeCoordinate(_0x5b1b06.bottom));
    coordinate = clamp(coordinate, coordinate5, _0x2f0bcd);
    coordinate3 = clamp(coordinate3, coordinate5, _0x2f0bcd);
    coordinate2 = clamp(coordinate2, coordinate6, _0x1d1c5a);
    coordinate4 = clamp(coordinate4, coordinate6, _0x1d1c5a);
  }
  const _0x5350c6 = Math.min(coordinate, coordinate3);
  const _0x4c4bfe = Math.min(coordinate2, coordinate4);
  const _0x5c2749 = Math.max(coordinate, coordinate3);
  const _0x5effb3 = Math.max(coordinate2, coordinate4);
  return {
    left: _0x5350c6,
    top: _0x4c4bfe,
    right: _0x5c2749,
    bottom: _0x5effb3,
    width: _0x5c2749 - _0x5350c6,
    height: _0x5effb3 - _0x4c4bfe
  };
}
export function doesWorkspaceMarqueeIntersect(_0x5080df, _0x408482) {
  if (!_0x5080df || !_0x408482) {
    return false;
  }
  return !(normalizeCoordinate(_0x408482.right) < normalizeCoordinate(_0x5080df.left)) && !(normalizeCoordinate(_0x408482.left) > normalizeCoordinate(_0x5080df.right)) && !(normalizeCoordinate(_0x408482.bottom) < normalizeCoordinate(_0x5080df.top)) && !(normalizeCoordinate(_0x408482.top) > normalizeCoordinate(_0x5080df.bottom));
}
export function resolveWorkspaceMarqueeSelection(_0x43229a = [], _0x339438 = [], {
  additive = false
} = {}) {
  const set = new Set(additive && Array.isArray(_0x339438) ? _0x339438.map(_0xea97f1 => String(_0xea97f1 ?? "").trim()).filter(Boolean) : []);
  (Array.isArray(_0x43229a) ? _0x43229a : []).map(_0x343b1f => String(_0x343b1f ?? "").trim()).filter(Boolean).forEach(_0x2aa2a4 => set.add(_0x2aa2a4));
  return [...set];
}
export function createWorkspaceMarqueeSelectionController({
  root: element_5f45c9,
  documentObject: _0x150fcc,
  windowObject: element_154619,
  getConfig: _0x41c86a,
  surfaceSelector: _0x28f24e,
  blockedControlSelector = "",
  overlayClassName = "",
  itemSelector: _0x713919,
  getItemId: _0x29386e,
  hitClassName = "is-marquee-hit",
  rootClassName = "is-marquee-selecting",
  dragThreshold = WORKSPACE_MARQUEE_DRAG_THRESHOLD,
  onActivate = null,
  onCommit = null
} = {}) {
  if (!element_5f45c9 || !_0x150fcc || !element_154619 || typeof _0x41c86a !== "function") {
    throw new Error("workspace marquee selection controller dependencies are incomplete");
  }
  const selector = normalizeSelector(_0x28f24e);
  const selector2 = normalizeSelector(blockedControlSelector);
  const selector3 = normalizeSelector(overlayClassName);
  const selector4 = normalizeSelector(_0x713919);
  const selector5 = normalizeSelector(hitClassName);
  const selector6 = normalizeSelector(rootClassName);
  const _0xae91e1 = typeof _0x29386e === "function" ? _0x29386e : null;
  if (!selector) {
    throw new Error("workspace marquee selection surfaceSelector is required");
  }
  if (!selector4 || !_0xae91e1) {
    throw new Error("workspace marquee selection itemSelector and getItemId are required");
  }
  let _0x519d52 = null;
  let _0x14fedd = false;
  const _0x25f2a1 = () => {
    const _0x152399 = typeof element_5f45c9.querySelectorAll === "function" ? element_5f45c9 : _0x519d52?.surface;
    const itemSelector = _0x519d52?.itemSelector || selector4;
    const hitClassName2 = _0x519d52?.hitClassName || selector5;
    if (itemSelector && hitClassName2) {
      _0x152399?.querySelectorAll?.(itemSelector).forEach(element_558db7 => element_558db7.classList.remove(hitClassName2));
    }
    _0x519d52?.overlay?.remove?.();
    const rootClassName2 = _0x519d52?.rootClassName || selector6;
    if (rootClassName2) {
      element_5f45c9.classList.remove(rootClassName2);
    }
  };
  const _0x195ef3 = event => {
    const event_3f97e8 = _0x519d52;
    if (!event_3f97e8 || event_3f97e8.pointerId !== event.pointerId) {
      return false;
    }
    if (!event_3f97e8.active && !hasWorkspaceMarqueeDrag(event_3f97e8.startX, event_3f97e8.startY, event.clientX, event.clientY, event_3f97e8.dragThreshold)) {
      return false;
    }
    if (!event_3f97e8.active) {
      event_3f97e8.active = true;
      event_3f97e8.overlay = _0x150fcc.createElement("div");
      event_3f97e8.overlay.className = [event_3f97e8.baseOverlayClassName, event_3f97e8.overlayClassName].filter(Boolean).join(" ");
      event_3f97e8.overlay.setAttribute("aria-hidden", "true");
      element_5f45c9.appendChild(event_3f97e8.overlay);
      if (event_3f97e8.rootClassName) {
        element_5f45c9.classList.add(event_3f97e8.rootClassName);
      }
      onActivate?.();
      try {
        element_5f45c9.setPointerCapture?.(event.pointerId);
      } catch {}
    }
    event.preventDefault();
    event.stopPropagation();
    const workspaceMarqueeRect = createWorkspaceMarqueeRect(event_3f97e8.startX, event_3f97e8.startY, event.clientX, event.clientY, event_3f97e8.surface.getBoundingClientRect());
    Object.assign(event_3f97e8.overlay.style, {
      left: workspaceMarqueeRect.left + "px",
      top: workspaceMarqueeRect.top + "px",
      width: workspaceMarqueeRect.width + "px",
      height: workspaceMarqueeRect.height + "px"
    });
    const _0x2cfd98 = [];
    event_3f97e8.surface.querySelectorAll(event_3f97e8.itemSelector).forEach(element_28c0f2 => {
      const _0x309f29 = doesWorkspaceMarqueeIntersect(workspaceMarqueeRect, element_28c0f2.getBoundingClientRect());
      if (event_3f97e8.hitClassName) {
        element_28c0f2.classList.toggle(event_3f97e8.hitClassName, _0x309f29);
      }
      if (_0x309f29) {
        _0x2cfd98.push(String(event_3f97e8.getItemId(element_28c0f2) || "").trim());
      }
    });
    event_3f97e8.hitIds = _0x2cfd98.filter(Boolean);
    return true;
  };
  const _0x2020fd = (event_5106d6, {
    cancelled = false
  } = {}) => {
    const event_4f9822 = _0x519d52;
    if (!event_4f9822 || event_4f9822.pointerId !== event_5106d6.pointerId) {
      return false;
    }
    if (event_4f9822.active && !cancelled) {
      _0x195ef3(event_5106d6);
    }
    const active = event_4f9822.active && !cancelled;
    const _0x3d70f5 = active ? resolveWorkspaceMarqueeSelection(event_4f9822.hitIds, event_4f9822.initialSelectedIds, {
      additive: event_4f9822.additive
    }) : [];
    _0x25f2a1();
    _0x519d52 = null;
    try {
      if (element_5f45c9.hasPointerCapture?.(event_5106d6.pointerId)) {
        element_5f45c9.releasePointerCapture(event_5106d6.pointerId);
      }
    } catch {}
    if (!active) {
      return false;
    }
    event_5106d6.preventDefault();
    event_5106d6.stopPropagation();
    _0x14fedd = true;
    element_154619.setTimeout(() => {
      _0x14fedd = false;
    }, 0);
    event_4f9822.commit(_0x3d70f5);
    onCommit?.(_0x3d70f5);
    return true;
  };
  const _0x5621bf = () => {
    const event_10c67f = _0x519d52;
    _0x25f2a1();
    _0x519d52 = null;
    if (!event_10c67f) {
      return false;
    }
    try {
      if (element_5f45c9.hasPointerCapture?.(event_10c67f.pointerId)) {
        element_5f45c9.releasePointerCapture(event_10c67f.pointerId);
      }
    } catch {}
    return true;
  };
  const _0xe37106 = _0x30455a => _0x195ef3(_0x30455a);
  const _0x4d9ce8 = _0x3d0e1a => _0x2020fd(_0x3d0e1a);
  const _0x377dbb = _0x1d35b3 => _0x2020fd(_0x1d35b3, {
    cancelled: true
  });
  element_154619.addEventListener?.("pointermove", _0xe37106, true);
  element_154619.addEventListener?.("pointerup", _0x4d9ce8, true);
  element_154619.addEventListener?.("pointercancel", _0x377dbb, true);
  return {
    begin(event) {
      if (event.button !== 0 || event.isPrimary === false || event.pointerType && event.pointerType !== "mouse") {
        return false;
      }
      const _0x1dd30c = event.target.closest?.(selector);
      if (!_0x1dd30c || !element_5f45c9.contains(_0x1dd30c)) {
        return false;
      }
      const _0x4535f4 = _0x41c86a(_0x1dd30c);
      if (!_0x4535f4?.enabled || typeof _0x4535f4.commit !== "function" || _0x4535f4.canBegin?.(event) === false) {
        return false;
      }
      const selector7 = normalizeSelector(_0x4535f4.blockedControlSelector ?? selector2);
      const selector8 = normalizeSelector(_0x4535f4.itemSelector || selector4);
      const _0x5bdd13 = typeof _0x4535f4.getItemId === "function" ? _0x4535f4.getItemId : _0xae91e1;
      const element_484dc5 = selector7 ? event.target.closest?.(selector7) : null;
      if (element_484dc5 && !element_484dc5.matches?.(selector8)) {
        return false;
      }
      _0x5621bf();
      _0x519d52 = {
        pointerId: event.pointerId,
        startX: Number(event.clientX) || 0,
        startY: Number(event.clientY) || 0,
        additive: typeof _0x4535f4.additive === "boolean" ? _0x4535f4.additive : event.shiftKey === true || event.ctrlKey === true || event.metaKey === true,
        initialSelectedIds: Array.isArray(_0x4535f4.selectedIds) ? [..._0x4535f4.selectedIds] : [],
        hitIds: [],
        active: false,
        overlay: null,
        baseOverlayClassName: selector3,
        overlayClassName: normalizeSelector(_0x4535f4.overlayClassName),
        itemSelector: selector8,
        hitClassName: normalizeSelector(_0x4535f4.hitClassName ?? selector5),
        rootClassName: normalizeSelector(_0x4535f4.rootClassName ?? selector6),
        getItemId: _0x5bdd13,
        dragThreshold: Math.max(0, normalizeCoordinate(_0x4535f4.dragThreshold ?? dragThreshold)),
        surface: _0x1dd30c,
        commit: _0x4535f4.commit
      };
      return true;
    },
    update: _0x195ef3,
    finish: _0x2020fd,
    cancel: _0x5621bf,
    consumeClick(event_456f0c) {
      if (!_0x14fedd) {
        return false;
      }
      _0x14fedd = false;
      event_456f0c.preventDefault();
      event_456f0c.stopPropagation();
      return true;
    },
    destroy() {
      _0x5621bf();
      element_154619.removeEventListener?.("pointermove", _0xe37106, true);
      element_154619.removeEventListener?.("pointerup", _0x4d9ce8, true);
      element_154619.removeEventListener?.("pointercancel", _0x377dbb, true);
    }
  };
}
