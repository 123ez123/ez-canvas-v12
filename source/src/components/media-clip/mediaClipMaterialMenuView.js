import { t } from "../../i18n/index.js";
import { createContextMenuIcon } from "../../modules/interaction/contextMenuIcons.js";
import { getShortcutLabel } from "../../modules/shortcuts.js";
import { stopPointer, toNumber } from "./mediaClipUtils.js";
function mediaClipText(_0xbdfaf9, _0xb3cbcc = {}) {
  return t("mediaClip." + _0xbdfaf9, _0xb3cbcc);
}
function createMaterialMenuRow(_0x3977ad, _0x309787, _0x53ca14, _0x6d9b85) {
  const element = document.createElement("div");
  element.className = "v2-menu-row";
  element.setAttribute("role", "menuitem");
  element.tabIndex = -1;
  element.dataset.shortcutAction = _0x53ca14;
  const element2 = document.createElement("span");
  element2.className = "v2-menu-leading-icon";
  element2.setAttribute("aria-hidden", "true");
  const contextMenuIcon = createContextMenuIcon(_0x309787);
  if (contextMenuIcon) {
    element2.appendChild(contextMenuIcon);
  }
  const element3 = document.createElement("span");
  element3.textContent = _0x3977ad;
  element.appendChild(element2);
  element.appendChild(element3);
  const shortcutLabel = getShortcutLabel(_0x53ca14);
  if (shortcutLabel) {
    const element4 = document.createElement("span");
    element4.className = "v2-menu-kbd";
    element4.textContent = shortcutLabel;
    element.appendChild(element4);
  }
  element.__contextMenuShortcutActivate = _0x6d9b85;
  element.addEventListener("pointerdown", _0x3eccec => {
    if (_0x3eccec.button !== 0) {
      return;
    }
    stopPointer(_0x3eccec);
    _0x6d9b85(_0x3eccec);
  });
  return element;
}
export function renderMediaClipMaterialMenu(_0x1e97a5) {
  const _materialMenu = _0x1e97a5._materialMenu || {};
  const element = document.createElement("div");
  element.className = "v2-canvas-ctx-menu media-clip-material-menu";
  element.setAttribute("role", "menu");
  element.dataset.uiStop = "true";
  element.appendChild(createMaterialMenuRow(mediaClipText("materialMenu.exportToCanvas"), "add-to-canvas", "context-media-clip-export-to-canvas", async () => {
    if (_0x1e97a5._exporting === true) {
      return;
    }
    const {
      kind: kind,
      clipIndex: clipIndex
    } = _0x1e97a5._materialMenu || _materialMenu;
    _0x1e97a5._closeMaterialMenu({
      render: false
    });
    await _0x1e97a5._exportMaterialToCanvas(kind, clipIndex);
  }));
  const _0x4336f7 = _materialMenu.kind === "audio" ? _0x1e97a5._audioTimelineClips(_0x1e97a5._mediaClip.tracks?.audio)[Math.max(0, Math.trunc(toNumber(_materialMenu.clipIndex, 0)))] || null : null;
  if (_0x4336f7) {
    element.appendChild(createMaterialMenuRow(mediaClipText(_0x4336f7.disabled === true ? "materialMenu.enable" : "materialMenu.disable"), _0x4336f7.disabled === true ? "enable" : "disable", _0x4336f7.disabled === true ? "context-media-clip-enable-audio" : "context-media-clip-disable-audio", () => {
      const {
        clipIndex: clipIndex
      } = _0x1e97a5._materialMenu || _materialMenu;
      _0x1e97a5._closeMaterialMenu({
        render: false
      });
      _0x1e97a5._toggleAudioClipDisabled(clipIndex);
    }));
  }
  element.appendChild(createMaterialMenuRow(mediaClipText("materialMenu.delete"), "delete", "context-media-clip-delete", () => {
    const {
      kind: kind,
      clipIndex: clipIndex
    } = _0x1e97a5._materialMenu || _materialMenu;
    _0x1e97a5._closeMaterialMenu({
      render: false
    });
    _0x1e97a5._deleteMaterial(kind, clipIndex);
  }));
  return element;
}
