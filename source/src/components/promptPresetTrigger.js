import { onLocaleChange, t } from "../i18n/index.js";
import { isPromptPresetNodeTypeSupported } from "../modules/promptPresets.js";
import { closeSlashMenu, openPromptPresetMenu } from "../modules/slashMenu.js";
const PROMPT_PRESET_BOOK_ICON_HTML = "<span class=\"prompt-preset-trigger-icon\" aria-hidden=\"true\"></span>";
export function createPromptPresetTriggerController({
  panel: element_4c93f8,
  getPromptEl: _0x31ea29,
  getNodeType: _0x4c1655,
  getNodeId: _0x349245,
  onGenerate: _0x4a31f8,
  openMenu = openPromptPresetMenu,
  closeMenu = closeSlashMenu
} = {}) {
  if (!element_4c93f8) {
    return {
      sync() {},
      remove() {}
    };
  }
  const ownerDocument = element_4c93f8.ownerDocument || globalThis.document;
  let element_16bdb9 = element_4c93f8.querySelector?.(".prompt-preset-trigger") || null;
  if (!element_16bdb9) {
    element_16bdb9 = ownerDocument?.createElement?.("button") || null;
    if (!element_16bdb9) {
      return {
        sync() {},
        remove() {}
      };
    }
    element_16bdb9.type = "button";
    element_16bdb9.className = "prompt-preset-trigger";
    element_16bdb9.innerHTML = PROMPT_PRESET_BOOK_ICON_HTML;
    element_16bdb9.setAttribute("aria-haspopup", "menu");
    element_16bdb9.setAttribute("aria-expanded", "false");
    element_4c93f8.appendChild(element_16bdb9);
  }
  element_4c93f8.classList?.add("has-prompt-preset-trigger");
  const _0x3a01d9 = _0x2c1d28 => {
    const _0x5e0f4e = _0x2c1d28 === true;
    const _0x440f1a = element_4c93f8.classList?.contains?.("is-prompt-expanded") === true;
    element_16bdb9?.setAttribute("aria-expanded", String(_0x5e0f4e));
    element_16bdb9?.classList?.toggle?.("is-open", _0x5e0f4e);
    element_4c93f8.classList?.toggle?.("has-prompt-preset-drawer", _0x5e0f4e && _0x440f1a);
  };
  const _0x36257c = () => {
    const _0x34274a = t("promptPresets.triggerLabel");
    element_16bdb9.title = _0x34274a;
    element_16bdb9.setAttribute("aria-label", _0x34274a);
    const isPromptPresetNodeTypeSupported2 = isPromptPresetNodeTypeSupported(_0x4c1655?.());
    element_16bdb9.hidden = !isPromptPresetNodeTypeSupported2;
    if (!isPromptPresetNodeTypeSupported2) {
      _0x3a01d9(false);
    }
  };
  const _0x1f7090 = event_4ba681 => {
    event_4ba681.preventDefault();
    event_4ba681.stopPropagation();
  };
  const _0x589cfd = event_45379f => {
    event_45379f.preventDefault();
    event_45379f.stopPropagation();
    if (element_16bdb9.getAttribute("aria-expanded") === "true") {
      closeMenu();
      return;
    }
    const element_525d1b = _0x31ea29?.();
    const _0x490a8e = _0x4c1655?.();
    if (!element_525d1b || !isPromptPresetNodeTypeSupported(_0x490a8e)) {
      return;
    }
    const _0x126e65 = element_4c93f8.classList?.contains?.("is-prompt-expanded") === true;
    openMenu({
      promptEl: element_525d1b,
      nodeType: _0x490a8e,
      nodeId: _0x349245?.(),
      onGenerate: _0x4a31f8,
      anchorEl: element_16bdb9,
      placement: _0x126e65 ? "expanded-panel" : "above-end",
      containerEl: _0x126e65 ? element_4c93f8 : null,
      onOpenChange: _0x3a01d9
    });
    element_525d1b.focus?.({
      preventScroll: true
    });
  };
  element_16bdb9.addEventListener("pointerdown", _0x1f7090);
  element_16bdb9.addEventListener("mousedown", _0x1f7090);
  element_16bdb9.addEventListener("click", _0x589cfd);
  _0x36257c();
  const _0x283e05 = onLocaleChange(_0x36257c);
  const _0x291a48 = () => {
    _0x283e05?.();
    if (element_16bdb9?.getAttribute("aria-expanded") === "true") {
      closeMenu();
    }
    element_16bdb9?.remove?.();
    element_16bdb9 = null;
    element_4c93f8.classList?.remove("has-prompt-preset-trigger", "has-prompt-preset-drawer");
  };
  return {
    sync: _0x36257c,
    remove: _0x291a48
  };
}
