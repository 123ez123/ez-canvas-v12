import { onLocaleChange, t } from "../i18n/index.js";
import { hostPromptFloatingSurfaces } from "./promptExpansionFloatingSurfaces.js";
import { beginModalInteraction } from "../services/modalInteractionScope.js";
import { createPromptExpansionMotion } from "./promptExpansionMotion.js";
const EXPAND_ICON = "<svg viewBox=\"0 0 24 24\" fill=\"none\" stroke=\"currentColor\" stroke-width=\"1.7\" stroke-linecap=\"round\" stroke-linejoin=\"round\" aria-hidden=\"true\"><path d=\"M8 3H3v5m13-5h5v5M3 16v5h5m13-5v5h-5\"/></svg>";
const COLLAPSE_ICON = "<svg viewBox=\"0 0 24 24\" fill=\"none\" stroke=\"currentColor\" stroke-width=\"1.7\" stroke-linecap=\"round\" stroke-linejoin=\"round\" aria-hidden=\"true\"><path d=\"M3 8h5V3m8 0v5h5M8 21v-5H3m18 0h-5v5\"/></svg>";
let activeController = null;
export function createPromptExpansionController({
  panel: element_1136bd,
  promptEl: element_329eed,
  mountRoot: element_17ffb6,
  floatingSurfaceSelector: _0x2e283a,
  externalDialogSelector: _0x281cf4,
  getTitle: _0xa70524,
  flush: _0x164bd5,
  closeMenus: _0x4587ce,
  consumeEscape: _0x7c3ea6,
  onOpen: _0x1cc2e2,
  onClose: _0x6ab89a
}) {
  const ownerDocument = element_1136bd.ownerDocument;
  const defaultView = ownerDocument.defaultView;
  const element = ownerDocument.createElement("button");
  element.type = "button";
  element.className = "prompt-expand-trigger";
  element.setAttribute("aria-haspopup", "dialog");
  element_1136bd.classList.add("has-prompt-expand");
  element_1136bd.appendChild(element);
  let element_b12b15 = null;
  let _0x40d758 = null;
  let _0x207f0c = null;
  let _0x11bdb9 = null;
  let _0x4857f0 = 0;
  let _0x579d85 = 0;
  let element_29cbea = null;
  let _0x1add2f = false;
  let _0x6dfbcd = false;
  let _0x14f175 = false;
  let _0x361ef5 = null;
  const promptExpansionMotion = createPromptExpansionMotion(element_1136bd);
  function _0x509db6() {
    const _0x433d4f = t(element_b12b15 ? "promptExpansion.collapse" : "promptExpansion.expand");
    element.title = _0x433d4f;
    element.setAttribute("aria-label", _0x433d4f);
    element.setAttribute("aria-expanded", String(!!element_b12b15));
    if (element.dataset.expanded !== String(!!element_b12b15)) {
      element.innerHTML = element_b12b15 ? COLLAPSE_ICON : EXPAND_ICON;
      element.dataset.expanded = String(!!element_b12b15);
    }
    if (_0x11bdb9) {
      _0x11bdb9.textContent = _0xa70524?.() || t("promptExpansion.title");
    }
  }
  function _0x2a048b() {
    const selection = defaultView.getSelection();
    if (!selection?.rangeCount || !element_329eed.contains(selection.anchorNode) || !element_329eed.contains(selection.focusNode)) {
      return;
    }
    element_29cbea = {
      anchor: selection.anchorNode,
      anchorOffset: selection.anchorOffset,
      focus: selection.focusNode,
      focusOffset: selection.focusOffset
    };
  }
  function _0x14bd79(_0x227e87) {
    element_329eed.focus({
      preventScroll: true
    });
    if (element_29cbea && element_329eed.contains(element_29cbea.anchor) && element_329eed.contains(element_29cbea.focus)) {
      const {
        anchor: anchor,
        anchorOffset: anchorOffset,
        focus: focus,
        focusOffset: focusOffset
      } = element_29cbea;
      defaultView.getSelection().setBaseAndExtent(anchor, anchorOffset, focus, focusOffset);
    }
    element_329eed.scrollTop = _0x227e87;
  }
  function _0x11a6a9() {
    promptExpansionMotion.cancel();
    element_1136bd.classList.add("is-prompt-measuring");
    element_1136bd.hidePopover();
    element_1136bd.removeAttribute("popover");
    element_1136bd.classList.remove("is-prompt-expanded");
    _0x11bdb9.hidden = true;
    const boundingClientRect = element_1136bd.getBoundingClientRect();
    _0x11bdb9.hidden = false;
    element_1136bd.classList.add("is-prompt-expanded");
    element_1136bd.setAttribute("popover", "manual");
    element_1136bd.showPopover();
    element_1136bd.classList.remove("is-prompt-measuring");
    _0x14bd79(_0x579d85);
    return boundingClientRect;
  }
  function _0xfa5fd3({
    commit = true,
    restoreFocus = true,
    animate = true
  } = {}) {
    if (!element_b12b15) {
      return;
    }
    if (_0x14f175 && animate && commit && restoreFocus) {
      return;
    }
    _0x2a048b();
    _0x579d85 = element_329eed.scrollTop;
    if (commit) {
      _0x164bd5?.();
    }
    _0x4587ce?.();
    if (animate && commit && restoreFocus && element_1136bd.isConnected && element_1136bd.matches(":popover-open")) {
      const boundingClientRect = element_1136bd.getBoundingClientRect();
      const _0x76ea06 = _0x11a6a9();
      _0x14f175 = true;
      promptExpansionMotion.play(boundingClientRect, _0x76ea06, {
        overlay: element_b12b15,
        closing: true,
        onFinish: () => _0xfa5fd3({
          commit: commit,
          restoreFocus: restoreFocus,
          animate: false
        })
      });
      return;
    }
    _0x14f175 = false;
    promptExpansionMotion.cancel();
    _0x207f0c?.({
      restoreFocus: false
    });
    _0x207f0c = null;
    _0x4587ce?.();
    _0x40d758?.();
    _0x40d758 = null;
    const _0x5edae3 = element_b12b15;
    element_b12b15 = null;
    if (activeController === _0x41cd92) {
      activeController = null;
    }
    _0x11bdb9?.remove();
    _0x11bdb9 = null;
    element_1136bd.classList.add("is-prompt-measuring");
    if (element_1136bd.matches(":popover-open")) {
      element_1136bd.hidePopover();
    }
    element_1136bd.removeAttribute("popover");
    element_1136bd.removeAttribute("role");
    element_1136bd.removeAttribute("aria-modal");
    element_1136bd.removeAttribute("aria-label");
    element_1136bd.classList.remove("is-prompt-expanded", "is-resize-hover");
    element_1136bd.offsetWidth;
    element_1136bd.classList.remove("is-prompt-measuring");
    _0x5edae3.remove();
    _0x509db6();
    if (restoreFocus && element_1136bd.isConnected) {
      _0x14bd79(_0x4857f0);
    }
    _0x6ab89a?.();
  }
  function _0x19417e() {
    if (_0x6dfbcd || !element_1136bd.isConnected || !element_329eed.isContentEditable) {
      return;
    }
    if (element_b12b15) {
      if (_0x14f175) {
        _0x14f175 = false;
        promptExpansionMotion.play(element_1136bd.getBoundingClientRect(), null, {
          overlay: element_b12b15
        });
      }
      return;
    }
    if (!element_329eed.getClientRects().length) {
      return;
    }
    activeController?.close({
      animate: false
    });
    _0x2a048b();
    _0x4857f0 = element_329eed.scrollTop;
    _0x164bd5?.();
    _0x4587ce?.();
    _0x361ef5 = element_1136bd.getBoundingClientRect();
    element_b12b15 = ownerDocument.createElement("div");
    element_b12b15.className = "prompt-expansion-overlay";
    element_b12b15.addEventListener("pointerdown", event => {
      event.stopPropagation();
      if (event.target === element_b12b15) {
        event.preventDefault();
      }
    });
    element_b12b15.addEventListener("click", event_2ff1da => event_2ff1da.stopPropagation());
    element_b12b15.addEventListener("wheel", event_315cbf => event_315cbf.stopPropagation(), {
      passive: true
    });
    element_17ffb6.appendChild(element_b12b15);
    element_1136bd.classList.remove("is-resize-hover");
    element_1136bd.classList.add("is-prompt-expanded");
    element_1136bd.setAttribute("popover", "manual");
    element_1136bd.setAttribute("role", "dialog");
    element_1136bd.setAttribute("aria-modal", "true");
    element_1136bd.setAttribute("aria-label", t("promptExpansion.title"));
    element_1136bd.showPopover();
    _0x40d758 = hostPromptFloatingSurfaces(element_1136bd, _0x2e283a, {
      externalDialogSelector: _0x281cf4,
      onExternalDialog: () => _0xfa5fd3({
        restoreFocus: false
      })
    });
    _0x11bdb9 = ownerDocument.createElement("div");
    _0x11bdb9.className = "prompt-expansion-title";
    element_1136bd.prepend(_0x11bdb9);
    activeController = _0x41cd92;
    _0x509db6();
    _0x207f0c = beginModalInteraction({
      root: element_1136bd,
      onClose: _0xfa5fd3,
      onSuspend: () => _0xfa5fd3({
        restoreFocus: false
      }),
      preferredSelector: ".prompt-textarea"
    });
    _0x14bd79(_0x579d85 || _0x4857f0);
    promptExpansionMotion.play(_0x361ef5, null, {
      overlay: element_b12b15
    });
    _0x1cc2e2?.();
  }
  function _0xa18507(event_517b65) {
    _0x2a048b();
    event_517b65.preventDefault();
    event_517b65.stopPropagation();
  }
  function _0x1e425e(event_40539d) {
    event_40539d.preventDefault();
    event_40539d.stopPropagation();
    if (_0x1add2f) {
      return;
    }
    if (_0x14f175) {
      _0x19417e();
    } else if (element_b12b15) {
      _0xfa5fd3();
    } else {
      _0x19417e();
    }
  }
  function _0x13cea2(event) {
    if (!element_b12b15) {
      return;
    }
    event.stopPropagation();
    if (_0x1add2f || event.isComposing || event.keyCode === 229) {
      if (event.key === "Escape") {
        event.preventDefault();
      }
      return;
    }
    if (event.defaultPrevented) {
      return;
    }
    if (event.key === "Escape") {
      event.preventDefault();
      if (_0x7c3ea6?.(event)) {
        return;
      }
      _0xfa5fd3();
    }
  }
  const _0x1388fb = () => {
    _0x1add2f = true;
  };
  const _0x421d05 = () => {
    _0x1add2f = false;
  };
  const _0x544964 = () => {
    if (element_b12b15 && !element_1136bd.matches(":popover-open")) {
      _0xfa5fd3({
        restoreFocus: false
      });
    }
  };
  element.addEventListener("pointerdown", _0xa18507);
  element.addEventListener("mousedown", _0xa18507);
  element.addEventListener("click", _0x1e425e);
  element_1136bd.addEventListener("keydown", _0x13cea2);
  element_1136bd.addEventListener("toggle", _0x544964);
  element_329eed.addEventListener("compositionstart", _0x1388fb);
  element_329eed.addEventListener("compositionend", _0x421d05);
  const _0x2e0de1 = onLocaleChange(_0x509db6);
  const _0x41cd92 = {
    open: _0x19417e,
    close: _0xfa5fd3,
    sync: _0x509db6,
    get expanded() {
      return !!element_b12b15;
    },
    remove() {
      _0x6dfbcd = true;
      _0xfa5fd3({
        commit: false,
        restoreFocus: false
      });
      _0x2e0de1?.();
      element.remove();
      element_1136bd.classList.remove("has-prompt-expand");
      element_1136bd.removeEventListener("keydown", _0x13cea2);
      element_1136bd.removeEventListener("toggle", _0x544964);
      element_329eed.removeEventListener("compositionstart", _0x1388fb);
      element_329eed.removeEventListener("compositionend", _0x421d05);
    }
  };
  _0x509db6();
  return _0x41cd92;
}
