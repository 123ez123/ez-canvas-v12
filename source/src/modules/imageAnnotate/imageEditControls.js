import { t } from "../../i18n/index.js";
import { normalizeRotationDegrees, getImageRotationLayout, worldToScreen } from "../../core/math.js";
import { positionCanvasEditorToolbar } from "../../components/shared/canvasEditorSurface.js";
import { bindRotationDrag } from "./rotationDrag.js";
import { bindEditPopover } from "./editPopover.js";
import { scrollElementHorizontallyWithWheel } from "../workspaceHorizontalWheel.js";
const text = _0x5438f3 => t("imageAnnotate.edit." + _0x5438f3);
const layoutKeys = new WeakMap();
export function getImageRotation(_0x122ffc = []) {
  return normalizeRotationDegrees(_0x122ffc.reduce((_0xc70398, _0x16ca74) => {
    if (_0x16ca74?.type === "rotate-image") {
      return _0xc70398 + (Number(_0x16ca74.degrees) || 0);
    }
    if (_0x16ca74?.type === "flip-horizontal" || _0x16ca74?.type === "flip-vertical") {
      return -_0xc70398;
    }
    return _0xc70398;
  }, 0));
}
export const getEditorRotation = _0x50dc40 => _0x50dc40._rotationPreview ?? getImageRotation(_0x50dc40._commands);
export const getKeepImageRatio = (_0x2889c9 = []) => _0x2889c9.findLast(_0x1ca174 => _0x1ca174?.type === "keep-image-ratio")?.enabled === true;
export function setImageRotation(_0x3d1bf3, _0x5ddd00) {
  if (!_0x3d1bf3.active || !_0x3d1bf3._isAnnotateScene() || _0x3d1bf3._draft || !Number.isFinite(Number(_0x5ddd00))) {
    return;
  }
  const rotationDegrees = normalizeRotationDegrees(_0x5ddd00);
  const imageRotation = getImageRotation(_0x3d1bf3._commands);
  if (rotationDegrees === imageRotation) {
    return;
  }
  _0x3d1bf3._removeTextInput(true);
  _0x3d1bf3._commands.push({
    type: "rotate-image",
    degrees: rotationDegrees - imageRotation
  });
  _0x3d1bf3._redoStack = [];
  _0x3d1bf3._dirty = true;
  _0x3d1bf3._render();
}
export function syncImageEditControls(_0x2ecf32) {
  if (!_0x2ecf32._isAnnotateScene()) {
    return;
  }
  const editorRotation = getEditorRotation(_0x2ecf32);
  const keepImageRatio = getKeepImageRatio(_0x2ecf32._commands);
  const _imageEditControls = _0x2ecf32._imageEditControls;
  const input = _imageEditControls?.input;
  if (input && (_0x2ecf32._rotationPreview != null || input.ownerDocument.activeElement !== input)) {
    input.value = String(editorRotation);
  }
  _imageEditControls?.keepButton.classList.toggle("active", keepImageRatio);
  _imageEditControls?.keepButton.setAttribute("aria-pressed", String(keepImageRatio));
  _0x2ecf32.containerEl?.classList.toggle("is-ratio-locked", keepImageRatio);
  const node = _0x2ecf32._view?.node;
  const viewport = _0x2ecf32._view?.viewport;
  if (!node || !viewport || !_0x2ecf32.toolbarEl) {
    return;
  }
  const _0xde2ed4 = _imageEditControls && !_imageEditControls.menu.panel.hidden;
  const _0x32c6f5 = _0xde2ed4 ? _imageEditControls.anchorDegrees : editorRotation;
  const _0x5d249c = _0xde2ed4 ? _imageEditControls.anchorRatio : keepImageRatio;
  const _0x2a01a4 = [_0x32c6f5, _0x5d249c, node.x, node.y, node.width, node.height, viewport.x, viewport.y, viewport.zoom, viewport._screenOriginX, viewport._screenOriginY, window.innerWidth, window.innerHeight].join(":");
  if (layoutKeys.get(_0x2ecf32.toolbarEl) === _0x2a01a4) {
    return;
  }
  layoutKeys.set(_0x2ecf32.toolbarEl, _0x2a01a4);
  const imageRotationLayout = getImageRotationLayout(node.width, node.height, _0x32c6f5, _0x5d249c);
  const _0x25c663 = worldToScreen(node.x + node.width / 2, node.y + node.height / 2, viewport);
  positionCanvasEditorToolbar(_0x2ecf32.toolbarEl, {
    center: _0x25c663.x,
    top: _0x25c663.y - imageRotationLayout.height * viewport.zoom / 2 - _0x2ecf32.toolbarEl.offsetHeight - 12
  });
  _imageEditControls?.colorMenu.position();
  _imageEditControls?.menu.position();
}
export function mountImageEditControls(_0x232328) {
  const toolbarEl = _0x232328.toolbarEl;
  toolbarEl.classList.add("v2-image-edit-toolbar");
  toolbarEl.setAttribute("aria-label", text("title"));
  const _0x3cc01f = _0xfdcbed => scrollElementHorizontallyWithWheel(_0xfdcbed, toolbarEl, {
    stopPropagation: true
  });
  toolbarEl.addEventListener("wheel", _0x3cc01f, {
    passive: false
  });
  _0x232328.containerEl.classList.add("v2-image-edit-surface");
  _0x232328._rotationPreview = null;
  const ownerDocument = toolbarEl.ownerDocument;
  const element = ownerDocument.createElement("button");
  element.type = "button";
  element.className = "v2-annotate-btn icon-only act-image-edit";
  element.setAttribute("aria-label", text("title"));
  element.setAttribute("data-tooltip", text("title"));
  element.innerHTML = "<svg viewBox=\"0 0 24 24\" fill=\"none\" stroke=\"currentColor\" stroke-width=\"2\" width=\"18\" height=\"18\" aria-hidden=\"true\"><rect x=\"3\" y=\"3\" width=\"14\" height=\"14\" rx=\"2\"/><path d=\"m3 13 4-4 4 4 3-3 3 3M20 8v10a2 2 0 0 1-2 2H8m0-3-3 3 3 3\"/></svg>";
  toolbarEl.insertBefore(element, toolbarEl.querySelector(".tool-btn"));
  const element2 = ownerDocument.createElement("div");
  element2.className = "v2-image-edit-menu";
  element2.setAttribute("role", "dialog");
  element2.setAttribute("aria-label", text("title"));
  const _0x30d518 = (_0x4161b3, _0x418493) => {
    const element3 = ownerDocument.createElement("button");
    element3.type = "button";
    element3.className = "v2-annotate-btn";
    element3.textContent = _0x4161b3;
    element3.addEventListener("click", _0x418493);
    element2.append(element3);
    return element3;
  };
  for (const _0x18a46c of [".act-flip-horizontal", ".act-flip-vertical"]) {
    const element_560489 = toolbarEl.querySelector(_0x18a46c);
    const attribute = element_560489.getAttribute("data-tooltip");
    element_560489.classList.remove("icon-only");
    element_560489.removeAttribute("data-tooltip");
    const element3 = ownerDocument.createElement("span");
    element3.textContent = attribute;
    element_560489.append(element3);
    element_560489.addEventListener("click", () => _0x18a46c === ".act-flip-horizontal" ? _0x232328._flipHorizontal() : _0x232328._flipVertical());
    element2.append(element_560489);
  }
  const element3 = ownerDocument.createElement("label");
  element3.className = "v2-annotate-btn v2-image-edit-angle-wrap";
  element3.append(text("rotation"));
  const element4 = ownerDocument.createElement("input");
  element4.type = "number";
  element4.step = "0.1";
  element4.value = "0";
  element4.className = "v2-image-edit-angle";
  element4.setAttribute("aria-label", text("angle"));
  element4.setAttribute("data-tooltip", text("dragHint"));
  const _0x1a2869 = () => {
    if (element4.value.trim() && element4.validity.valid) {
      setImageRotation(_0x232328, Number(element4.value));
    }
    element4.value = String(getImageRotation(_0x232328._commands));
  };
  element4.addEventListener("change", _0x1a2869);
  element4.addEventListener("keydown", event => {
    event.stopPropagation();
    if (event.key === "Enter") {
      event.preventDefault();
      _0x1a2869();
      element2.focus();
    }
    if (event.key === "Escape") {
      element4.value = String(getImageRotation(_0x232328._commands));
      element2.focus();
    }
  });
  element3.append(element4, "°");
  element2.append(element3);
  const element_14b8d5 = _0x30d518(text("keepRatio"), () => {
    _0x232328._commands.push({
      type: "keep-image-ratio",
      enabled: !getKeepImageRatio(_0x232328._commands)
    });
    _0x232328._redoStack = [];
    _0x232328._dirty = true;
    _0x232328._render();
  });
  element_14b8d5.setAttribute("aria-pressed", "false");
  _0x30d518(text("reset"), () => setImageRotation(_0x232328, 0));
  const _0x341097 = () => {
    _0x232328._rotationPreview = null;
    _0x232328._render();
  };
  const _0x459e25 = bindRotationDrag(element4, {
    read: () => getImageRotation(_0x232328._commands),
    preview: _0xeadc78 => {
      _0x232328._rotationPreview = normalizeRotationDegrees(_0xeadc78);
      _0x232328._render();
    },
    commit: _0x20d79e => {
      _0x232328._rotationPreview = null;
      setImageRotation(_0x232328, _0x20d79e);
      _0x232328._render();
    },
    cancel: _0x341097
  });
  const _0x458962 = bindEditPopover(element, element2, {
    onOpen: () => {
      _0x5ee5c9.close();
      _0x232328._imageEditControls.anchorDegrees = getEditorRotation(_0x232328);
      _0x232328._imageEditControls.anchorRatio = getKeepImageRatio(_0x232328._commands);
    },
    onClose: _0x3b5ff => {
      if (!_0x3b5ff || !toolbarEl.contains(_0x3b5ff.target)) {
        syncImageEditControls(_0x232328);
      }
    }
  });
  const colorMenuEl = _0x232328.colorMenuEl;
  colorMenuEl.classList.add("v2-image-edit-color-menu");
  const _0x5ee5c9 = bindEditPopover(_0x232328.colorWrapEl.querySelector("button"), colorMenuEl, {
    onOpen: () => _0x458962.close()
  });
  _0x232328._imageEditControls = {
    input: element4,
    keepButton: element_14b8d5,
    menu: _0x458962,
    colorMenu: _0x5ee5c9,
    closeColorMenu: () => _0x5ee5c9.close(),
    destroy() {
      _0x459e25();
      _0x458962.destroy();
      _0x5ee5c9.destroy();
      toolbarEl.removeEventListener("wheel", _0x3cc01f);
      _0x232328._rotationPreview = null;
    }
  };
}
