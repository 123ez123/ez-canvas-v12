import { openDebugRequestWindow } from "../modules/debugRequestWindow.js";
import { buildGenerateTextRequest } from "../../api/aiTextApi.js";
import AppStoreDefault from "../core/stores/appStore.js";
import { getDisplayModelName } from "../modules/providers.js";
import { bindRefThumbHoverPreview } from "../modules/refThumbHoverPreview.js";
import { checkSlashTrigger, handleSlashKeyboardNavigation } from "../modules/slashMenu.js";
import { activateMenuKeyboard } from "../modules/floatingMenuKeyboard.js";
import { _checkAtTrigger, _handleMentionMenuKeyboard, _handlePillHover, _handlePillKeyboard, _handlePillOut, _rehydratePromptPills, _syncEdgesOrderFromPills, flushPromptHtmlCommit, handlePromptPaste, handlePromptSelectAll, handleRefThumbDeleteClick, schedulePromptHtmlCommit, shouldSubmitPromptByKeyboard } from "../modules/nodePromptShared.js";
import { sanitizePromptHtml } from "../utils/dom.js";
import { DEBUG_WRENCH_ICON_HTML, buildFinalApiDebugPreview } from "../utils/debugRequestPreview.js";
import { getNodeDefaultSize } from "../services/fileService.js";
import { buildTextModelSmallIconHTML, buildTextProviderMenuGroupsHTML } from "./aigenText/apimartTextModelMenu.js";
import { getCustomTextModels, saveCustomTextModels } from "./aigenText/customTextModels.js";
import { setupPromptBoxResize, syncPromptBoxSizeFromData } from "./aigenText/promptBoxResizeUi.js";
import { createPromptAttachmentButtonHTML } from "./refAttachmentButton.js";
import { createPromptPresetTriggerController } from "./promptPresetTrigger.js";
import { bindNodeFooterController, bindNodeModelMenuTrigger, closeNodeFooterMenus } from "./shared/nodeFooterControls.js";
import { t } from "../i18n/index.js";
function sharedPromptPanelText(_0x5057d0, _0x18a72d = {}) {
  return t("sharedPromptPanel." + _0x5057d0, _0x18a72d);
}
function escapeSharedPromptPanelHtml(_0x4594c3) {
  return String(_0x4594c3 ?? "").replace(/&/g, "&amp;").replace(/</g, "&lt;").replace(/>/g, "&gt;").replace(/"/g, "&quot;");
}
export function buildSharedPromptPanel(_0x5ce019, _0x5272a1 = {}) {
  const element = document.createElement("div");
  element.className = "text-prompt-panel";
  _0x5ce019._promptPanel = element;
  const _0x4af114 = () => typeof AppStoreDefault.getStateRaw === "function" ? AppStoreDefault.getStateRaw() : AppStoreDefault.getState();
  element.addEventListener("pointerdown", event_1c2fcb => {
    event_1c2fcb.stopPropagation();
  });
  element.addEventListener("dblclick", event => {
    if (!event.target.closest(".prompt-textarea")) {
      event.preventDefault();
      event.stopPropagation();
    }
  });
  _0x5ce019.refBarEl = document.createElement("div");
  _0x5ce019.refBarEl.className = "node-ref-bar";
  element.appendChild(_0x5ce019.refBarEl);
  _0x5ce019.refBarEl.addEventListener("click", event => {
    if (handleRefThumbDeleteClick(_0x5ce019, event)) {
      return;
    }
    const _0x102412 = event.target.closest(".prompt-attachment-btn");
    if (!_0x102412) {
      return;
    }
    if (event._pickConnectHandled) {
      return;
    }
    event.stopPropagation();
    event.preventDefault();
    const pickConnectMode = AppStoreDefault.getState().pickConnectMode;
    if (pickConnectMode && pickConnectMode.active && pickConnectMode.sourceNodeId === _0x5ce019.nodeId) {
      AppStoreDefault.setPickConnectMode({
        active: false
      });
    } else {
      AppStoreDefault.setPickConnectMode({
        active: true,
        sourceNodeId: _0x5ce019.nodeId,
        handleDirection: "left"
      });
    }
  });
  _0x5ce019.refBarEl.addEventListener("pointerdown", event_5ddd9b => {
    if (event_5ddd9b.target.closest(".prompt-attachment-btn, .ref-thumb-delete")) {
      event_5ddd9b.stopPropagation();
    }
  });
  _0x5ce019._unbindRefThumbHoverPreview?.();
  _0x5ce019._unbindRefThumbHoverPreview = bindRefThumbHoverPreview(_0x5ce019.refBarEl);
  const element2 = document.createElement("div");
  element2.className = "prompt-input-wrapper";
  element2.classList.add("is-resizable");
  _0x5ce019._promptInputWrap = element2;
  _0x5ce019.promptEl = document.createElement("div");
  _0x5ce019.promptEl.className = "prompt-textarea custom-textarea";
  _0x5ce019.promptEl.dataset.nodeId = _0x5ce019.nodeId;
  _0x5ce019.promptEl.contentEditable = "true";
  _0x5ce019.promptEl.spellcheck = false;
  _0x5ce019.promptEl.dataset.placeholder = _0x5272a1.placeholder || sharedPromptPanelText("promptPlaceholder");
  _0x5ce019._flushPromptHtmlCommit = () => flushPromptHtmlCommit(_0x5ce019);
  _0x5ce019.promptEl.addEventListener("input", _0x4d1d19 => {
    schedulePromptHtmlCommit(_0x5ce019);
    _checkAtTrigger(_0x5ce019, _0x4d1d19);
    checkSlashTrigger(_0x4d1d19, {
      promptEl: _0x5ce019.promptEl,
      nodeType: _0x5ce019._data?.type,
      nodeId: _0x5ce019.nodeId,
      onGenerate: (_0x5e53c6, _0x2fe14f) => _0x5ce019._onGenerate?.(_0x5e53c6, _0x2fe14f)
    });
    _syncEdgesOrderFromPills(_0x5ce019);
    _0x5ce019._updateSubmitButtonState?.();
  });
  _0x5ce019.promptEl.addEventListener("blur", () => {
    flushPromptHtmlCommit(_0x5ce019);
  });
  _0x5ce019.promptEl.addEventListener("mouseover", _0x15212f => _handlePillHover(_0x15212f, _0x5ce019));
  _0x5ce019.promptEl.addEventListener("mouseout", _0x4ccdc9 => _handlePillOut(_0x4ccdc9, _0x5ce019));
  _0x5ce019.promptEl.addEventListener("keydown", event_36c5f8 => {
    if (handlePromptSelectAll(_0x5ce019, event_36c5f8)) {
      return;
    }
    if (_handleMentionMenuKeyboard(event_36c5f8)) {
      return;
    }
    if (handleSlashKeyboardNavigation(event_36c5f8)) {
      return;
    }
    if (shouldSubmitPromptByKeyboard(event_36c5f8)) {
      event_36c5f8.preventDefault();
      flushPromptHtmlCommit(_0x5ce019);
      _0x5ce019.btnEl?.click();
      return;
    }
    _handlePillKeyboard(_0x5ce019, event_36c5f8);
  });
  _0x5ce019.promptEl.addEventListener("paste", _0x2edec3 => {
    handlePromptPaste(_0x5ce019, _0x2edec3);
  });
  if (_0x5ce019._data.prompt) {
    _0x5ce019.promptEl.innerHTML = sanitizePromptHtml(_0x5ce019._data.prompt);
    _rehydratePromptPills(_0x5ce019);
  }
  element2.appendChild(_0x5ce019.promptEl);
  _0x5ce019._syncPromptBoxSizeFromData = (_0x30f512 = _0x5ce019._data) => syncPromptBoxSizeFromData(_0x5ce019, _0x30f512);
  _0x5ce019._syncPromptBoxSizeFromData(_0x5ce019._data);
  setupPromptBoxResize(_0x5ce019, {
    store: AppStoreDefault,
    getStateSnapshot: _0x4af114
  });
  element.appendChild(element2);
  const element3 = document.createElement("div");
  element3.className = "prompt-panel-footer text-prompt-actions";
  const _0x50f141 = [];
  _0x5ce019._promptPresetTrigger?.remove?.();
  _0x5ce019._promptPresetTrigger = createPromptPresetTriggerController({
    panel: element,
    getPromptEl: () => _0x5ce019.promptEl,
    getNodeType: () => _0x5ce019._data?.type,
    getNodeId: () => _0x5ce019.nodeId,
    onGenerate: (_0x4f5fca, _0x22a718) => _0x5ce019._onGenerate?.(_0x4f5fca, _0x22a718)
  });
  _0x50f141.push(() => {
    _0x5ce019._promptPresetTrigger?.remove();
    _0x5ce019._promptPresetTrigger = null;
  });
  if (_0x5272a1?.modelMenu) {
    const modelMenu = _0x5272a1.modelMenu;
    const _0x8c80a6 = String(modelMenu.provider || "volcengine").trim();
    const _0x431821 = Array.isArray(modelMenu.providers) ? modelMenu.providers.map(_0x12c002 => String(_0x12c002).toLowerCase()) : null;
    const _0x1ead51 = modelMenu.allowCustomModels !== false;
    const _0x2ee50f = String(modelMenu.model || _0x5ce019._data?.model || _0x5ce019._data?.storyboardScript?.model || modelMenu.defaultModel || "").trim();
    const _0x37bf2b = () => {
      const textModelSmallIconHTML = buildTextModelSmallIconHTML(_0x2ee50f);
      if (textModelSmallIconHTML) {
        return textModelSmallIconHTML;
      }
      if (_0x8c80a6 === "custom" || _0x8c80a6 === "openai") {
        return "<div class=\"text-model-icon-small text-model-icon-badge\">OA</div>";
      }
      return "<div class=\"text-model-icon-small text-model-icon-badge\">AI</div>";
    };
    const element4 = document.createElement("div");
    element4.className = "img-model-pills";
    element4.innerHTML = "\n      <div class=\"img-model-wrap\">\n        <button type=\"button\" class=\"img-pill-btn img-model-btn-trigger\">\n          " + _0x37bf2b() + "\n          <span class=\"img-model-label\">" + getDisplayModelName(_0x2ee50f) + "</span>\n          <svg width=\"10\" height=\"10\" viewBox=\"0 0 24 24\" fill=\"none\" stroke=\"currentColor\" stroke-width=\"2\" class=\"node-menu-caret\"><polyline points=\"6 9 12 15 18 9\"></polyline></svg>\n        </button>\n        <div class=\"floating-menu img-model-menu node-model-menu\">\n          " + (_0x1ead51 ? "<div class=\"custom-group-header floating-menu-item node-menu-group-header\" data-custom-toggle data-node-menu-submenu=\".custom-submenu\">\n            <div class=\"text-model-icon text-model-icon-badge\">OA</div>\n            <div class=\"fmi-content\">\n              <div class=\"fmi-title\">" + escapeSharedPromptPanelHtml(sharedPromptPanelText("customModelTitle")) + "</div>\n              <div class=\"fmi-sub\">" + escapeSharedPromptPanelHtml(sharedPromptPanelText("customModelSubtitle")) + "</div>\n            </div>\n            <svg width=\"10\" height=\"10\" viewBox=\"0 0 24 24\" fill=\"none\" stroke=\"currentColor\" stroke-width=\"2.5\" class=\"node-menu-caret\"><polyline points=\"9 18 15 12 9 6\"></polyline></svg>\n          </div>\n          <div class=\"custom-submenu node-model-submenu node-menu-submenu\"></div>" : "") + "\n          " + buildTextProviderMenuGroupsHTML(_0x2ee50f, {
      providers: _0x431821,
      allowedModelIds: modelMenu.allowedModelIds
    }) + "\n        </div>\n      </div>";
    element3.appendChild(element4);
    const _0x141087 = element4.querySelector(".img-model-wrap");
    const _0xd14291 = element4.querySelector(".img-model-btn-trigger");
    const element_5c3881 = element4.querySelector(".img-model-menu");
    const _0x44596c = element4.querySelector(".img-model-label");
    const _0xc27c95 = Object.freeze({
      grsai: element_5c3881?.querySelector(".grsai-submenu"),
      ppio: element_5c3881?.querySelector(".ppio-submenu"),
      apimart: element_5c3881?.querySelector(".apimart-submenu"),
      agnes: element_5c3881?.querySelector(".agnes-submenu"),
      runninghub: element_5c3881?.querySelector(".runninghub-submenu"),
      volcengine: element_5c3881?.querySelector(".volcengine-submenu")
    });
    const _0x3846a1 = _0x9437f4 => {
      const element_18f0da = _0x9437f4?.querySelector("img, svg, div");
      const firstElementChild = _0xd14291?.firstElementChild;
      if (!firstElementChild || !element_18f0da || element_18f0da.classList?.contains("fmi-content")) {
        return;
      }
      const element_507916 = element_18f0da.cloneNode(true);
      element_507916.removeAttribute?.("style");
      element_507916.classList?.remove("text-model-icon", "node-menu-icon");
      element_507916.classList?.add("text-model-icon-small");
      if (element_507916.tagName?.toLowerCase() === "svg") {
        element_507916.setAttribute("width", "12");
        element_507916.setAttribute("height", "12");
        element_507916.classList.add("node-menu-icon-small");
      }
      firstElementChild.replaceWith(element_507916);
    };
    const _0x478d6e = (element_5713e2, _0xb00e9c, _0x2f38a5) => {
      const _0x4f5b10 = String(element_5713e2?.dataset?.value || "").trim();
      if (!_0x4f5b10) {
        return;
      }
      const _0x5b84d9 = String(element_5713e2.dataset.provider || _0xb00e9c || _0x8c80a6).trim();
      const _0x4f8c06 = element_5713e2.querySelector(".fmi-title") || element_5713e2.querySelector(".floating-menu-label") || element_5713e2.querySelector(".custom-model-label");
      if (_0x44596c) {
        _0x44596c.textContent = _0x4f8c06?.textContent || _0x4f5b10;
      }
      element_5c3881?.querySelectorAll(".floating-menu-item").forEach(element_353bf3 => element_353bf3.classList.remove("active"));
      element_5713e2.classList.add("active");
      element_5c3881?.classList.remove("show");
      if (_0x2f38a5) {
        _0x2f38a5.style.display = "none";
      }
      _0x3846a1(element_5713e2);
      if (typeof modelMenu.onSelect === "function") {
        modelMenu.onSelect({
          modelId: _0x4f5b10,
          provider: _0x5b84d9,
          item: element_5713e2,
          self: _0x5ce019
        });
      } else {
        AppStoreDefault.updateNodeData(_0x5ce019.nodeId, {
          model: _0x4f5b10,
          provider: _0x5b84d9
        });
      }
    };
    element_5c3881?.addEventListener("click", event_30aa1f => {
      const _0x3cc339 = event_30aa1f.target?.closest?.(".floating-menu-item");
      if (!_0x3cc339 || !element_5c3881.contains(_0x3cc339)) {
        return;
      }
      if (!_0x3cc339.dataset.value) {
        return;
      }
      const _0x4f89a1 = Object.entries(_0xc27c95).find(([, _0x1d75ec]) => _0x1d75ec?.contains(_0x3cc339));
      if (_0x4f89a1) {
        event_30aa1f.stopPropagation();
        _0x478d6e(_0x3cc339, _0x4f89a1[0], _0x4f89a1[1]);
        return;
      }
      if (!_0x1ead51) {
        return;
      }
      const _0x443a5e = element_5c3881.querySelector(".custom-submenu");
      if (_0x443a5e?.contains(_0x3cc339)) {
        event_30aa1f.stopPropagation();
        _0x478d6e(_0x3cc339, "custom", _0x443a5e);
      }
    });
    const element_34d93d = element_5c3881?.querySelector(".custom-submenu");
    if (_0x1ead51) {
      element_34d93d?.addEventListener("pointerdown", event_529870 => {
        event_529870.stopPropagation();
      });
    }
    const _0x2cc822 = () => {
      if (!_0x1ead51 || !element_34d93d) {
        return;
      }
      const customTextModels = getCustomTextModels();
      const model = _0x5ce019._data?.model || "";
      element_34d93d.replaceChildren();
      customTextModels.forEach((_0x2fb7d8, _0x4a14da) => {
        const element5 = document.createElement("div");
        element5.className = "floating-menu-item custom-model-item" + (model === _0x2fb7d8 ? " active" : "");
        element5.dataset.value = _0x2fb7d8;
        const element6 = document.createElement("div");
        element6.className = "text-model-icon text-model-icon-badge custom-model-icon";
        element6.textContent = "OA";
        const element7 = document.createElement("span");
        element7.className = "custom-model-label";
        element7.textContent = _0x2fb7d8;
        const element8 = document.createElement("span");
        element8.className = "custom-model-del";
        element8.textContent = "×";
        element5.appendChild(element6);
        element5.appendChild(element7);
        element5.appendChild(element8);
        element5.addEventListener("mouseenter", () => {
          element8.classList.add("show");
        });
        element5.addEventListener("mouseleave", () => {
          element8.classList.remove("show");
        });
        element8.addEventListener("click", event_4a5a78 => {
          event_4a5a78.stopPropagation();
          saveCustomTextModels(getCustomTextModels().filter((_0x54981f, _0x43b2a6) => _0x43b2a6 !== _0x4a14da));
          _0x2cc822();
        });
        element_34d93d.appendChild(element5);
      });
      if (customTextModels.length > 0) {
        const element5 = document.createElement("div");
        element5.className = "custom-model-separator";
        element_34d93d.appendChild(element5);
      }
      const element5 = document.createElement("div");
      element5.className = "floating-menu-item custom-model-add";
      element5.innerHTML = "\n        <svg class=\"custom-model-add-icon\" width=\"14\" height=\"14\" viewBox=\"0 0 24 24\" fill=\"none\" stroke=\"currentColor\" stroke-width=\"2\"><line x1=\"12\" y1=\"5\" x2=\"12\" y2=\"19\"/><line x1=\"5\" y1=\"12\" x2=\"19\" y2=\"12\"/></svg>\n        <span class=\"custom-model-add-label\">" + escapeSharedPromptPanelHtml(sharedPromptPanelText("addModel")) + "</span>";
      element5.addEventListener("click", event_27d5fd => {
        event_27d5fd.stopPropagation();
        element5.replaceChildren();
        element5.classList.add("editing");
        const element6 = document.createElement("input");
        element6.type = "text";
        element6.placeholder = sharedPromptPanelText("modelNamePlaceholder");
        element6.className = "custom-model-input";
        const element7 = document.createElement("button");
        element7.type = "button";
        element7.textContent = sharedPromptPanelText("confirm");
        element7.className = "custom-model-confirm";
        const _0x51289b = () => {
          const _0x8a9723 = element6.value.trim();
          if (!_0x8a9723) {
            return;
          }
          const customTextModels2 = getCustomTextModels();
          if (!customTextModels2.includes(_0x8a9723)) {
            customTextModels2.push(_0x8a9723);
            saveCustomTextModels(customTextModels2);
          }
          _0x2cc822();
        };
        element6.addEventListener("keydown", event_12c799 => {
          event_12c799.stopPropagation();
          if (event_12c799.key === "Enter") {
            _0x51289b();
          }
        });
        element6.addEventListener("keyup", event_49ffce => event_49ffce.stopPropagation());
        element6.addEventListener("keypress", event_494ac => event_494ac.stopPropagation());
        element6.addEventListener("click", event_394972 => event_394972.stopPropagation());
        element7.addEventListener("click", event_3e9604 => {
          event_3e9604.stopPropagation();
          _0x51289b();
        });
        element5.appendChild(element6);
        element5.appendChild(element7);
        element6.focus();
      });
      element_34d93d.appendChild(element5);
    };
    if (_0x1ead51) {
      _0x2cc822();
    }
    const _0x2e38df = bindNodeModelMenuTrigger({
      root: element3,
      trigger: _0xd14291,
      menu: element_5c3881,
      closeOthers: () => closeNodeFooterMenus(element3, element_5c3881),
      activateMenuKeyboard: activateMenuKeyboard
    });
    const _0x13d415 = bindNodeFooterController(element3);
    _0x50f141.push(_0x2e38df, _0x13d415);
    _0x5ce019.modelWrap = _0x141087;
  }
  const element4 = document.createElement("div");
  element4.className = "prompt-actions";
  const element5 = document.createElement("button");
  element5.type = "button";
  element5.className = "prompt-submit debug-wrench-btn";
  element5.title = sharedPromptPanelText("debugApiParams");
  element5.innerHTML = DEBUG_WRENCH_ICON_HTML;
  element5.addEventListener("click", event_58cdca => {
    event_58cdca.stopPropagation();
    if (globalThis.window?.DEV_MODE !== true) {
      return;
    }
    flushPromptHtmlCommit(_0x5ce019);
    openDebugRequestWindow({
      prepare: async () => {
        const _0x26f91d = typeof _0x5ce019._buildPayload === "function" ? await _0x5ce019._buildPayload() : {
          prompt: _0x5ce019.promptEl?.innerText?.trim() || "",
          nodeType: _0x5ce019._data.type
        };
        if (!_0x26f91d) {
          throw new Error("请先填写提示词或连接参考素材。");
        }
        return buildFinalApiDebugPreview(await buildGenerateTextRequest(_0x26f91d));
      }
    });
  });
  _0x5ce019.btnEl = document.createElement("button");
  _0x5ce019.btnEl.type = "button";
  _0x5ce019.btnEl.className = "prompt-submit img-gen-btn";
  _0x5ce019.btnEl.title = _0x5272a1.btnTitle || sharedPromptPanelText("generate");
  _0x5ce019.btnEl.innerHTML = "<svg width=\"14\" height=\"14\" viewBox=\"0 0 24 24\" fill=\"none\" stroke=\"currentColor\" stroke-width=\"2\"><line x1=\"12\" y1=\"19\" x2=\"12\" y2=\"5\"/><polyline points=\"5 12 12 5 19 12\"/></svg>";
  _0x5ce019.btnEl.addEventListener("click", event_12c50a => {
    event_12c50a.stopPropagation();
    flushPromptHtmlCommit(_0x5ce019);
    _0x5ce019._onGenerate?.();
  });
  element4.appendChild(element5);
  element4.appendChild(_0x5ce019.btnEl);
  element3.appendChild(element4);
  element.appendChild(element3);
  _0x5ce019._sharedPanelCleanup = () => {
    _0x50f141.forEach(_0x3892c0 => _0x3892c0?.());
  };
  _0x5ce019._updateSubmitButtonState?.();
  return element;
}
