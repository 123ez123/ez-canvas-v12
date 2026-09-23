import { openDebugRequestWindow } from "../../modules/debugRequestWindow.js";
import { sanitizePromptHtml } from "../../utils/dom.js";
import { isPreviewModeEnabled, syncPreviewNodeLoading } from "../../modules/previewMode.js";
import { setupPromptBoxResize, syncPromptBoxSizeFromData } from "./promptBoxResizeUi.js";
import { createNodeResizeHandle } from "./nodeResizeUi.js";
import { DEBUG_WRENCH_ICON_HTML, buildFinalApiDebugPreview } from "../../utils/debugRequestPreview.js";
import { getNodeDefaultSize } from "../../services/fileService.js";
import { bindNodeFooterController, bindNodeModelMenuTrigger, closeNodeFooterMenus } from "../shared/nodeFooterControls.js";
import { onLocaleChange, t } from "../../i18n/index.js";
import { flushPromptHtmlCommit, handlePromptPaste, handlePromptSelectAll, schedulePromptHtmlCommit, shouldSubmitPromptByKeyboard } from "../../modules/nodePromptShared.js";
import { shouldSkipPromptTriggerForBulkInput } from "../../modules/promptTriggerComposition.js";
import { renderAIGenTextModelSelectorMarkup } from "./modelSelector.js";
import { bindAIGenTextRuntimeParameterControls } from "./runtimeModelParameterControls.js";
import { renderMarkdownToHtml } from "./markdownRenderer.js";
import { syncTextResultSources } from "./textResultSources.js";
import { textResultImagePresentationText } from "../../utils/textResultImages.js";
import { bindReadonlyTextSelection } from "./readonlyTextSelection.js";
import { createPromptPresetTriggerController } from "../promptPresetTrigger.js";
import { attachNodePromptExpansion } from "../nodePromptExpansion.js";
import { createModelProviderProfileControl } from "../shared/modelProviderProfileControl.js";
import { buildModelProviderProfileSelectionPatch } from "../../modules/modelProviderProfileSelection.js";
import { buildModelGenerationParamsSelectionPatch } from "../../modules/modelGenerationParamMemory.js";
import { bindModelCredentialMenu, syncModelCredentialMenu } from "../../modules/modelCredentialUi.js";
import { bindGenerationNodeCredentialLifecycle } from "../shared/generationNodeCredentialLifecycle.js";
export function createAIGenTextNodeUiModule(_0x46c75c) {
  const {
    store: store,
    api: api,
    getDisplayModelName: getDisplayModelName,
    ensureThumbDecoded: ensureThumbDecoded,
    revealRefThumbMedia: revealRefThumbMedia,
    commit: commit,
    TEXT_TOOLBAR_HTML: TEXT_TOOLBAR_HTML,
    bindTextToolbarEvents: bindTextToolbarEvents,
    getPromptPresets: getPromptPresets,
    openCustomPresetsManager: openCustomPresetsManager,
    startLoading: startLoading,
    stopLoading: stopLoading,
    bindRefThumbHoverPreview: bindRefThumbHoverPreview,
    checkSlashTrigger: checkSlashTrigger,
    handleSlashKeyboardNavigation: handleSlashKeyboardNavigation,
    closeSlashMenu: closeSlashMenu,
    activateMenuKeyboard: activateMenuKeyboard,
    _checkAtTrigger: _checkAtTrigger,
    _populateMentionMenu: _populateMentionMenu,
    _handleMentionMenuKeyboard: _handleMentionMenuKeyboard,
    _handlePillKeyboard: _handlePillKeyboard,
    _rehydratePromptPills: _rehydratePromptPills,
    _handlePillHover: _handlePillHover,
    _handlePillOut: _handlePillOut,
    _syncEdgesOrderFromPills: _syncEdgesOrderFromPills,
    _syncPillLabels: _syncPillLabels,
    getCustomTextModels: getCustomTextModels,
    saveCustomTextModels: saveCustomTextModels
  } = _0x46c75c;
  const _0x2a0e0d = () => typeof store.getStateRaw === "function" ? store.getStateRaw() : store.getState();
  const _0xe70354 = 120;
  class _0x3aeb6f {
    mount() {
      const element = document.createElement("div");
      element.className = "aigen-node-root aigen-text-node-root";
      this._root = element;
      element.innerHTML = TEXT_TOOLBAR_HTML;
      this.previewEl = document.createElement("div");
      this.previewEl.className = "img-node-preview aigen-node-preview-fill aigen-text-preview";
      this.outputEl = document.createElement("div");
      this.outputEl.className = "text-output-content aigen-text-output";
      this.outputEl.setAttribute("contenteditable", "false");
      const element2 = document.createElement("div");
      element2.className = "img-node-placeholder aigen-media-placeholder aigen-text-placeholder";
      element2.textContent = t("aigenText.previewPlaceholder");
      this._placeholderEl = element2;
      this.previewEl.appendChild(this.outputEl);
      this.previewEl.appendChild(element2);
      syncPreviewNodeLoading(this.nodeId, this.previewEl, this._getPreviewGenerateButtonLoadingOptions?.());
      this._unbindOutputTextSelection = bindReadonlyTextSelection(this.outputEl, {
        onActivate: () => this._enterOutputEditMode(),
        onDeactivate: () => this._commitOutputScrollTop()
      });
      this.outputEl.addEventListener("blur", () => {
        this.outputEl.setAttribute("contenteditable", "false");
        this.outputEl.style.cursor = "";
        this._commitOutputScrollTop();
      });
      this.outputEl.addEventListener("wheel", event_1650bc => {
        event_1650bc.stopPropagation();
      }, {
        passive: false
      });
      this.outputEl.addEventListener("scroll", () => {
        this._markOutputScrollTopDirty();
      });
      if (this._data.outputText) {
        this._renderOutputText(this._data.outputText);
      }
      this.outputEl.scrollTop = this._outputScrollTop;
      element.appendChild(this.previewEl);
      const element3 = document.createElement("div");
      element3.className = "text-prompt-panel";
      this._promptPanel = element3;
      this._modelProviderProfileControl?.remove?.();
      this._modelProviderProfileControl = createModelProviderProfileControl({
        panel: element3,
        getNodeData: () => _0x2a0e0d().nodes?.[this.nodeId] || this._data || {},
        onChange: _0x99a0c6 => store.updateNodeData(this.nodeId, _0x99a0c6)
      });
      element3.addEventListener("pointerdown", event_3f8507 => {
        event_3f8507.stopPropagation();
      });
      element3.addEventListener("dblclick", event => {
        if (!event.target.closest(".prompt-textarea") && !event.target.closest(".text-output-content")) {
          event.preventDefault();
          event.stopPropagation();
        }
      });
      this.refBarEl = document.createElement("div");
      this.refBarEl.className = "node-ref-bar";
      element3.appendChild(this.refBarEl);
      this.refBarEl.addEventListener("click", event => {
        const element_45ea76 = event.target.closest(".ref-thumb-delete");
        if (element_45ea76) {
          event.stopPropagation();
          event.preventDefault();
          const edgeId = element_45ea76.closest(".ref-thumb-wrap")?.dataset.edgeId;
          if (edgeId) {
            store.removeEdge(edgeId);
          }
          return;
        }
        const _0x36fd41 = event.target.closest(".prompt-attachment-btn");
        if (!_0x36fd41) {
          return;
        }
        if (event._pickConnectHandled) {
          return;
        }
        event.stopPropagation();
        event.preventDefault();
        const pickConnectMode = store.getState().pickConnectMode;
        if (pickConnectMode && pickConnectMode.active && pickConnectMode.sourceNodeId === this.nodeId) {
          store.setPickConnectMode({
            active: false
          });
        } else {
          store.setPickConnectMode({
            active: true,
            sourceNodeId: this.nodeId,
            handleDirection: "left"
          });
        }
      });
      this.refBarEl.addEventListener("pointerdown", event_5018ac => {
        if (event_5018ac.target.closest(".prompt-attachment-btn, .ref-thumb-delete")) {
          event_5018ac.stopPropagation();
        }
      });
      this._unbindRefThumbHoverPreview = bindRefThumbHoverPreview(this.refBarEl);
      const element4 = document.createElement("div");
      element4.className = "prompt-input-wrapper";
      element4.classList.add("is-resizable");
      this._promptInputWrap = element4;
      this.promptEl = document.createElement("div");
      this.promptEl.className = "prompt-textarea custom-textarea";
      this.promptEl.contentEditable = "true";
      this.promptEl.spellcheck = false;
      this.promptEl.dataset.placeholder = t("aigenText.promptPlaceholder");
      document.documentElement.classList.add("node-prompt-styles-ready");
      this._flushPromptHtmlCommit = () => flushPromptHtmlCommit(this);
      this.promptEl.addEventListener("input", _0x22e2c0 => {
        schedulePromptHtmlCommit(this);
        this._checkAtTrigger(_0x22e2c0);
        checkSlashTrigger(_0x22e2c0, {
          promptEl: this.promptEl,
          nodeType: this._data.type,
          nodeId: this.nodeId,
          onGenerate: (_0x11d523, _0x2d785e) => this._onGenerate(_0x11d523, _0x2d785e)
        });
        if (shouldSkipPromptTriggerForBulkInput(_0x22e2c0)) {
          return;
        }
        _syncEdgesOrderFromPills(this);
        this._updateSubmitButtonState();
      });
      this.promptEl.addEventListener("blur", () => {
        flushPromptHtmlCommit(this);
      });
      this.promptEl.addEventListener("mouseover", _0x22ec1a => _handlePillHover(_0x22ec1a, this));
      this.promptEl.addEventListener("mouseout", _0x139562 => _handlePillOut(_0x139562, this));
      this.promptEl.addEventListener("keydown", event_dc29bc => {
        if (handlePromptSelectAll(this, event_dc29bc)) {
          return;
        }
        if (_handleMentionMenuKeyboard(event_dc29bc)) {
          return;
        }
        if (handleSlashKeyboardNavigation(event_dc29bc)) {
          return;
        }
        if (shouldSubmitPromptByKeyboard(event_dc29bc)) {
          event_dc29bc.preventDefault();
          flushPromptHtmlCommit(this);
          this.btnEl?.click();
          return;
        }
        _handlePillKeyboard(this, event_dc29bc);
      });
      this.promptEl.addEventListener("paste", _0x53fba1 => {
        handlePromptPaste(this, _0x53fba1);
      });
      if (this._data.prompt) {
        this.promptEl.innerHTML = sanitizePromptHtml(this._data.prompt);
        _rehydratePromptPills(this);
      }
      element4.appendChild(this.promptEl);
      this._syncPromptBoxSizeFromData(this._data);
      this._setupPromptBoxResize();
      element3.appendChild(element4);
      this._promptPresetTrigger?.remove?.();
      this._promptPresetTrigger = createPromptPresetTriggerController({
        panel: element3,
        getPromptEl: () => this.promptEl,
        getNodeType: () => this._data?.type,
        getNodeId: () => this.nodeId,
        onGenerate: (_0x308a4b, _0x3e0416) => this._onGenerate(_0x308a4b, _0x3e0416)
      });
      const element5 = document.createElement("div");
      element5.className = "prompt-panel-footer";
      const _0x2e4166 = String(this._data.provider || "").trim().toLowerCase();
      const model = this._data.model || "apimart/kimi-k2-instruct";
      element5.innerHTML = "\n          " + renderAIGenTextModelSelectorMarkup({
        modelId: model,
        provider: _0x2e4166,
        providerProfileId: this._data.providerProfileId,
        getDisplayModelName: getDisplayModelName
      }) + "\n          <div class=\"prompt-actions\">\n            <button type=\"button\" class=\"prompt-submit debug-wrench-btn\" title=\"" + t("aigenText.debugApiParams") + "\" data-aigen-text-title=\"debugApiParams\">\n              " + DEBUG_WRENCH_ICON_HTML + "\n            </button>\n            <button type=\"button\" class=\"prompt-submit img-gen-btn\" title=\"" + t("aigenText.generate") + "\" data-aigen-text-title=\"generate\">\n              <svg width=\"14\" height=\"14\" viewBox=\"0 0 24 24\" fill=\"none\" stroke=\"currentColor\" stroke-width=\"2\"><line x1=\"12\" y1=\"19\" x2=\"12\" y2=\"5\"/><polyline points=\"5 12 12 5 19 12\"/></svg>\n            </button>\n          </div>";
      this.modelWrap = element5.querySelector(".img-model-wrap");
      this.btnEl = element5.querySelector(".img-gen-btn");
      this._runtimeParameterController?.destroy?.();
      this._runtimeParameterController = bindAIGenTextRuntimeParameterControls(element5, {
        modelId: model,
        nodeId: this.nodeId,
        store: store
      });
      const _0xd31c5d = element5.querySelector(".debug-wrench-btn");
      this._syncAigenTextLocale = () => {
        if (this._placeholderEl) {
          this._placeholderEl.textContent = t("aigenText.previewPlaceholder");
        }
        if (this.promptEl) {
          this.promptEl.dataset.placeholder = t("aigenText.promptPlaceholder");
        }
        element5.querySelector("[data-aigen-text-locale=\"customModelTitle\"]")?.replaceChildren(document.createTextNode(t("aigenText.customModelTitle")));
        element5.querySelector("[data-aigen-text-locale=\"customModelSubtitle\"]")?.replaceChildren(document.createTextNode(t("aigenText.customModelSubtitle")));
        _0xd31c5d?.setAttribute("title", t("aigenText.debugApiParams"));
        this.btnEl?.setAttribute("title", t("aigenText.generate"));
        this._lastRefHTML = "";
        this._renderRefBar?.();
        this._updateSubmitButtonState?.();
        this._renderCustomTextModelSubmenu?.();
        syncTextResultSources(this);
      };
      this._unbindLocaleChange?.();
      this._unbindLocaleChange = onLocaleChange(() => this._syncAigenTextLocale?.());
      this._syncAigenTextLocale();
      const _0x53c814 = element5.querySelector(".img-model-btn-trigger");
      const element_432095 = element5.querySelector(".img-model-menu");
      const _0x139be4 = element5.querySelector(".img-model-label");
      const _0x3a4021 = element_432095?.querySelector(".grsai-submenu");
      const _0x5badb7 = element_432095?.querySelector(".ppio-submenu");
      const _0x314098 = element_432095?.querySelector(".apimart-submenu");
      const _0x1fea2f = element_432095?.querySelector(".agnes-submenu");
      const _0x257b12 = element_432095?.querySelector(".runninghub-submenu");
      const _0x5c2044 = element_432095?.querySelector(".volcengine-submenu");
      const _0x5b2a46 = Object.freeze({
        grsai: _0x3a4021,
        ppio: _0x5badb7,
        apimart: _0x314098,
        agnes: _0x1fea2f,
        runninghub: _0x257b12,
        volcengine: _0x5c2044
      });
      const _0x40efe9 = _0x5cba5d => {
        const element_397ee0 = _0x5cba5d?.querySelector("img, svg, div");
        const firstElementChild = _0x53c814?.firstElementChild;
        if (!firstElementChild || !element_397ee0 || element_397ee0.classList.contains("fmi-content")) {
          return;
        }
        const element_e20bfc = element_397ee0.cloneNode(true);
        element_e20bfc.removeAttribute?.("style");
        element_e20bfc.classList?.remove("text-model-icon", "node-menu-icon");
        element_e20bfc.classList?.add("text-model-icon-small");
        if (element_e20bfc.tagName?.toLowerCase() === "svg") {
          element_e20bfc.setAttribute("width", "12");
          element_e20bfc.setAttribute("height", "12");
          element_e20bfc.classList.add("node-menu-icon-small");
        }
        firstElementChild.replaceWith(element_e20bfc);
      };
      const _0x2d3fa5 = (element_40df86, _0xcdeac5, _0xbd7803) => {
        const value = element_40df86?.dataset?.value;
        if (!value) {
          return;
        }
        const provider = element_40df86.dataset.provider || _0xcdeac5;
        const _data = store.getState().nodes?.[this.nodeId] || this._data || {};
        const modelProviderProfileSelectionPatch = buildModelProviderProfileSelectionPatch(_data, value, element_40df86?.dataset?.credentialResolvedProviderProfileId);
        const _0x53cf53 = element_40df86.querySelector(".fmi-title") || element_40df86.querySelector(".floating-menu-label");
        _0x139be4.textContent = _0x53cf53 ? _0x53cf53.textContent : value;
        element_432095.querySelectorAll(".floating-menu-item").forEach(element_4c5d04 => element_4c5d04.classList.remove("active"));
        element_40df86.classList.add("active");
        element_432095.classList.remove("show");
        if (_0xbd7803) {
          _0xbd7803.style.display = "none";
        }
        const modelGenerationParamsSelectionPatch = buildModelGenerationParamsSelectionPatch(_data, value);
        store.updateNodeData(this.nodeId, {
          model: value,
          provider: provider,
          ...modelProviderProfileSelectionPatch,
          ...modelGenerationParamsSelectionPatch
        });
        this._runtimeParameterController?.setModel?.(value);
        _0x40efe9(element_40df86);
      };
      element_432095?.addEventListener("click", event_25ff76 => {
        const element_5da5b5 = event_25ff76.target?.closest?.(".floating-menu-item");
        if (!element_5da5b5 || !element_432095.contains(element_5da5b5)) {
          return;
        }
        const _0x5a29c4 = Object.entries(_0x5b2a46);
        const _0x10d1cc = _0x5a29c4.find(([, _0x317adf]) => _0x317adf?.contains(element_5da5b5)) || (element_5da5b5.dataset.provider ? [String(element_5da5b5.dataset.provider || ""), element_5da5b5.closest(".node-model-submenu")] : null);
        if (!_0x10d1cc) {
          return;
        }
        event_25ff76.stopPropagation();
        _0x2d3fa5(element_5da5b5, _0x10d1cc[0], _0x10d1cc[1]);
      });
      _0xd31c5d?.addEventListener("click", event_1f3ea5 => {
        event_1f3ea5.stopPropagation();
        if (globalThis.window?.DEV_MODE !== true) {
          return;
        }
        flushPromptHtmlCommit(this);
        openDebugRequestWindow({
          prepare: async () => {
            const _0x5b0506 = typeof this._buildPayload === "function" ? await this._buildPayload() : {
              prompt: this.promptEl?.innerText?.trim() || "",
              nodeType: this._data.type
            };
            if (!_0x5b0506) {
              throw new Error("请先填写提示词或连接参考素材。");
            }
            return buildFinalApiDebugPreview(await api.buildGenerateTextRequest(_0x5b0506));
          }
        });
      });
      this._footerControllerCleanup?.();
      this._footerControllerCleanup = bindGenerationNodeCredentialLifecycle(this, bindNodeFooterController(element5));
      bindNodeModelMenuTrigger({
        root: element5,
        trigger: _0x53c814,
        menu: element_432095,
        closeOthers: () => closeNodeFooterMenus(element5, element_432095),
        activateMenuKeyboard: activateMenuKeyboard
      });
      const _0x1f5509 = {
        listenConfigChanges: false,
        getProviderProfileId: () => {
          const _data = store.getState?.()?.nodes?.[this.nodeId] || this._data || {};
          return _data.providerProfileId || _data.rhProviderProfileId || "";
        }
      };
      this._modelCredentialMenuCleanup?.();
      this._modelCredentialMenuCleanup = bindModelCredentialMenu(element_432095, _0x1f5509);
      _0x53c814?.addEventListener("click", () => {
        syncModelCredentialMenu(element_432095, _0x1f5509);
      });
      const element_51c272 = element_432095.querySelector("[data-custom-toggle]");
      const element_5a194a = element_432095.querySelector(".custom-submenu");
      let _0x42a07e = null;
      const _0x3d7b46 = () => {
        clearTimeout(_0x42a07e);
        if (element_5a194a) {
          element_5a194a.style.display = "flex";
        }
      };
      const _0x24300a = (_0x233fa2 = 120) => {
        _0x42a07e = setTimeout(() => {
          if (element_5a194a && element_5a194a.querySelector("input:focus")) {
            return;
          }
          if (element_5a194a) {
            element_5a194a.style.display = "none";
          }
        }, _0x233fa2);
      };
      if (element_51c272) {
        element_51c272.addEventListener("mouseenter", _0x3d7b46);
        element_51c272.addEventListener("mouseleave", () => _0x24300a());
      }
      if (element_5a194a) {
        element_5a194a.addEventListener("mouseenter", _0x3d7b46);
        element_5a194a.addEventListener("mouseleave", () => _0x24300a());
        element_5a194a.addEventListener("click", event_2202b6 => event_2202b6.stopPropagation());
        element_5a194a.addEventListener("pointerdown", event_37e6c0 => event_37e6c0.stopPropagation());
      }
      const _0x3bcf4a = () => {
        if (!element_5a194a) {
          return;
        }
        const customTextModels = getCustomTextModels();
        const model2 = this._data.model || "";
        element_5a194a.innerHTML = "";
        customTextModels.forEach((_0x2a0381, _0x50493a) => {
          const element6 = document.createElement("div");
          element6.className = "floating-menu-item custom-model-item" + (model2 === _0x2a0381 ? " active" : "");
          element6.dataset.value = _0x2a0381;
          element6.innerHTML = "\n                    <div class=\"text-model-icon text-model-icon-badge custom-model-icon\">OA</div>\n                    <span class=\"custom-model-label\">" + _0x2a0381 + "</span>\n                    <span class=\"custom-model-del\">×</span>\n                ";
          const element_1606d9 = element6.querySelector(".custom-model-del");
          element6.addEventListener("mouseenter", () => {
            if (element_1606d9) {
              element_1606d9.classList.add("show");
            }
          });
          element6.addEventListener("mouseleave", () => {
            if (element_1606d9) {
              element_1606d9.classList.remove("show");
            }
          });
          element6.addEventListener("click", _0x590b87 => {
            if (_0x590b87.target.closest(".custom-model-del")) {
              return;
            }
            _0x139be4.textContent = _0x2a0381;
            element_432095.querySelectorAll(".floating-menu-item").forEach(element_57a539 => element_57a539.classList.remove("active"));
            _0x3a4021?.querySelectorAll(".floating-menu-item").forEach(element_47e565 => element_47e565.classList.remove("active"));
            _0x5badb7?.querySelectorAll(".floating-menu-item").forEach(element_57e1fb => element_57e1fb.classList.remove("active"));
            element_5a194a.querySelectorAll(".floating-menu-item").forEach(element_e90af9 => element_e90af9.classList.remove("active"));
            element6.classList.add("active");
            element_432095.classList.remove("show");
            element_5a194a.style.display = "none";
            const _data = store.getState().nodes?.[this.nodeId] || this._data || {};
            store.updateNodeData(this.nodeId, {
              model: _0x2a0381,
              provider: "custom",
              ...buildModelGenerationParamsSelectionPatch(_data, _0x2a0381)
            });
            this._runtimeParameterController?.setModel?.(_0x2a0381);
            const firstElementChild = _0x53c814.firstElementChild;
            if (firstElementChild) {
              const elementNS = document.createElementNS("http://www.w3.org/2000/svg", "svg");
              elementNS.setAttribute("width", "12");
              elementNS.setAttribute("height", "12");
              elementNS.setAttribute("viewBox", "0 0 24 24");
              elementNS.setAttribute("fill", "none");
              elementNS.setAttribute("stroke", "currentColor");
              elementNS.setAttribute("stroke-width", "2");
              elementNS.innerHTML = "<rect x=\"4\" y=\"4\" width=\"16\" height=\"16\" rx=\"2\" ry=\"2\"/><rect x=\"9\" y=\"9\" width=\"6\" height=\"6\"/><line x1=\"9\" y1=\"1\" x2=\"9\" y2=\"4\"/><line x1=\"15\" y1=\"1\" x2=\"15\" y2=\"4\"/><line x1=\"9\" y1=\"20\" x2=\"9\" y2=\"23\"/><line x1=\"15\" y1=\"20\" x2=\"15\" y2=\"23\"/><line x1=\"20\" y1=\"9\" x2=\"23\" y2=\"9\"/><line x1=\"20\" y1=\"14\" x2=\"23\" y2=\"14\"/><line x1=\"1\" y1=\"9\" x2=\"4\" y2=\"9\"/><line x1=\"1\" y1=\"14\" x2=\"4\" y2=\"14\"/>";
              firstElementChild.replaceWith(elementNS);
            }
          });
          element_1606d9?.addEventListener("click", event_59659d => {
            event_59659d.stopPropagation();
            const _0x5ce566 = getCustomTextModels().filter((_0x3a5421, _0x3671e8) => _0x3671e8 !== _0x50493a);
            saveCustomTextModels(_0x5ce566);
            _0x3bcf4a();
          });
          element_5a194a.appendChild(element6);
        });
        if (customTextModels.length > 0) {
          const element6 = document.createElement("div");
          element6.className = "custom-model-separator";
          element_5a194a.appendChild(element6);
        }
        const element6 = document.createElement("div");
        element6.className = "floating-menu-item custom-model-add";
        element6.innerHTML = "\n                <svg class=\"custom-model-add-icon\" width=\"14\" height=\"14\" viewBox=\"0 0 24 24\" fill=\"none\" stroke=\"currentColor\" stroke-width=\"2\"><line x1=\"12\" y1=\"5\" x2=\"12\" y2=\"19\"/><line x1=\"5\" y1=\"12\" x2=\"19\" y2=\"12\"/></svg>\n                <span class=\"custom-model-add-label\">" + t("aigenText.customModel.addModel") + "</span>\n            ";
        element6.addEventListener("click", event_4e8272 => {
          event_4e8272.stopPropagation();
          element6.innerHTML = "";
          element6.classList.add("editing");
          const element7 = document.createElement("input");
          element7.type = "text";
          element7.placeholder = t("aigenText.customModel.namePlaceholder");
          element7.className = "custom-model-input";
          const element8 = document.createElement("button");
          element8.type = "button";
          element8.textContent = t("aigenText.customModel.confirm");
          element8.className = "custom-model-confirm";
          const _0x16b546 = () => {
            const _0x249153 = element7.value.trim();
            if (!_0x249153) {
              return;
            }
            const customTextModels2 = getCustomTextModels();
            if (!customTextModels2.includes(_0x249153)) {
              customTextModels2.push(_0x249153);
              saveCustomTextModels(customTextModels2);
            }
            _0x3bcf4a();
          };
          element7.addEventListener("keydown", event_5a8482 => {
            event_5a8482.stopPropagation();
            if (event_5a8482.key === "Enter") {
              _0x16b546();
            }
          });
          element7.addEventListener("keyup", event_163c79 => event_163c79.stopPropagation());
          element7.addEventListener("keypress", event_2876ca => event_2876ca.stopPropagation());
          element7.addEventListener("click", event_37b230 => event_37b230.stopPropagation());
          element8.addEventListener("click", event_2384a1 => {
            event_2384a1.stopPropagation();
            _0x16b546();
          });
          element6.appendChild(element7);
          element6.appendChild(element8);
          element7.focus();
        });
        element_5a194a.appendChild(element6);
      };
      this._renderCustomTextModelSubmenu = _0x3bcf4a;
      _0x3bcf4a();
      this.btnEl.addEventListener("click", () => {
        flushPromptHtmlCommit(this);
        this._onGenerate();
      });
      element3.appendChild(element5);
      element.appendChild(element3);
      attachNodePromptExpansion(this, {
        panel: element3
      });
      this._renderRefBar();
      const _0x49bd87 = element.querySelector(".node-floating-toolbar");
      bindTextToolbarEvents(_0x49bd87, this._data, () => this._getOutputRawText?.() || "");
      const nodeResizeHandle = createNodeResizeHandle(this, {
        store: store,
        getStateSnapshot: _0x2a0e0d,
        commit: commit
      });
      element.appendChild(nodeResizeHandle);
      this._updateSubmitButtonState();
      return element;
    }
    _enterOutputEditMode() {
      if (this.outputEl) {
        this.outputEl.setAttribute("contenteditable", "false");
      }
      this._commitOutputScrollTop();
      const selectedNodeIds = store.getState().selectedNodeIds;
      if (!selectedNodeIds.includes(this.nodeId)) {
        store.setSelectedNodes([this.nodeId]);
      }
    }
    _captureOutputScrollTop() {
      this._outputScrollTop = Math.max(0, Number(this.outputEl?.scrollTop || 0));
      return this._outputScrollTop;
    }
    _markOutputScrollTopDirty() {
      this._captureOutputScrollTop();
      this._outputScrollTopDirty = true;
      this._scheduleOutputScrollTopCommit();
    }
    _scheduleOutputScrollTopCommit() {
      if (this._outputScrollTopCommitTimer) {
        clearTimeout(this._outputScrollTopCommitTimer);
      }
      this._outputScrollTopCommitTimer = setTimeout(() => {
        this._outputScrollTopCommitTimer = null;
        this._commitOutputScrollTop();
      }, _0xe70354);
    }
    _commitOutputScrollTop() {
      if (!this.outputEl || !this.nodeId) {
        return 0;
      }
      if (this._outputScrollTopCommitTimer) {
        clearTimeout(this._outputScrollTopCommitTimer);
        this._outputScrollTopCommitTimer = null;
      }
      const _0x38b5d7 = this._captureOutputScrollTop();
      this._outputScrollTopDirty = false;
      const _0x4010e7 = typeof store.getStateRaw === "function" ? store.getStateRaw()?.nodes?.[this.nodeId] : store.getState?.()?.nodes?.[this.nodeId];
      if (Number(_0x4010e7?.outputScrollTop) === _0x38b5d7) {
        return _0x38b5d7;
      }
      if (typeof store.updateNodeData === "function") {
        store.updateNodeData(this.nodeId, {
          outputScrollTop: _0x38b5d7
        });
      }
      return _0x38b5d7;
    }
    _getOutputRawText(_0x525b38 = this._data) {
      const _0x3b1044 = typeof this.nodeId === "string" ? this.nodeId : "";
      const _0x4b24a0 = _0x3b1044 && typeof store.getStateRaw === "function" ? store.getStateRaw()?.nodes?.[_0x3b1044] : null;
      return String(_0x4b24a0?.outputText ?? _0x525b38?.outputText ?? "");
    }
    _renderOutputText(_0x3dee85 = this._getOutputRawText()) {
      if (!this.outputEl) {
        return;
      }
      const _0x290ef6 = String(_0x3dee85 ?? "");
      this._lastRenderedOutputText = _0x290ef6;
      this._lastRenderedOutputImagesSignature = JSON.stringify(this._data.outputImages || []);
      if (!_0x290ef6) {
        this.outputEl.replaceChildren();
        this.outputEl.style.display = "none";
        if (this._placeholderEl) {
          this._placeholderEl.style.display = "flex";
        }
        return;
      }
      this.outputEl.innerHTML = renderMarkdownToHtml(textResultImagePresentationText(_0x290ef6, this._data.outputImages));
      syncTextResultSources(this);
      this.outputEl.style.display = "block";
      if (this._placeholderEl) {
        this._placeholderEl.style.display = "none";
      }
    }
    _handlePreviewDblclick(_0x57cd64) {
      if (!isPreviewModeEnabled()) {
        return;
      }
      _0x57cd64?.stopPropagation?.();
    }
    _syncPromptBoxSizeFromData(_0x160e69 = this._data) {
      syncPromptBoxSizeFromData(this, _0x160e69);
    }
    _setupPromptBoxResize() {
      setupPromptBoxResize(this, {
        store: store,
        getStateSnapshot: _0x2a0e0d
      });
    }
  }
  return _0x3aeb6f.prototype;
}
