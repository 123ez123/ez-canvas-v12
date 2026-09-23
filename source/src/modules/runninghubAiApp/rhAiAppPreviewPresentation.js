export function createRhAiAppPreviewPresentation({
  readState = () => ({}),
  writeState = () => {},
  actions = {},
  primitives = {},
  windowObject = globalThis.window || globalThis,
  documentObject = globalThis.document
} = {}) {
  const {
    OUTPUT_KIND_LABELS: OUTPUT_KIND_LABELS,
    RH_AI_APP_EXIT_MOTION_MS: RH_AI_APP_EXIT_MOTION_MS,
    bindUiSchemaFieldControls: bindUiSchemaFieldControls,
    buildPreviewUiSchemaNodeData: buildPreviewUiSchemaNodeData,
    canPreviewPromptBecomeParam: canPreviewPromptBecomeParam,
    getBundleParamFields: getBundleParamFields,
    getComponentByIndex: getComponentByIndex,
    getCustomAiAppComponentIndex: getCustomAiAppComponentIndex,
    getPreviewComponentDescription: getPreviewComponentDescription,
    getPreviewInstanceText: getPreviewInstanceText,
    getPreviewPromptHelpComponent: getPreviewPromptHelpComponent,
    normalizeAppName: normalizeAppName,
    normalizeComponentKind: normalizeComponentKind,
    normalizeKind: normalizeKind,
    renderPreviewAdvancedPanelHtml: renderPreviewAdvancedPanelHtml,
    renderPreviewAppMenuHtml: renderPreviewAppMenuHtml,
    renderPreviewBatchControlsHtml: renderPreviewBatchControlsHtml,
    renderPreviewHomeParamsHtml: renderPreviewHomeParamsHtml,
    renderPreviewInputComponentsHtml: renderPreviewInputComponentsHtml,
    renderPreviewPromptHelpTipHtml: renderPreviewPromptHelpTipHtml,
    renderPreviewTypeBarHtml: renderPreviewTypeBarHtml,
    renderRhAiAppNodePreviewHtml: renderRhAiAppNodePreviewHtml,
    renderSaveConfigOverwriteMenuHtml: renderSaveConfigOverwriteMenuHtml,
    shouldReduceMotion: shouldReduceMotion
  } = primitives;
  const _0x20b091 = windowObject;
  const _0x174a64 = documentObject;
  class _0x2cb779 {
    constructor() {
      this.previewUiSchemaCleanup = null;
    }
    get nodePreviewEl() {
      return readState().nodePreviewEl || null;
    }
    get componentDrafts() {
      return readState().componentDrafts || [];
    }
    get kind() {
      return readState().kind || "image";
    }
    get currentBundle() {
      return readState().currentBundle || null;
    }
    get appName() {
      return readState().appName || "";
    }
    get previewAppMenuOpen() {
      return readState().previewAppMenuOpen === true;
    }
    get pendingDeleteSavedAppId() {
      return readState().pendingDeleteSavedAppId || "";
    }
    get pendingOverwriteSavedAppId() {
      return readState().pendingOverwriteSavedAppId || "";
    }
    get pendingOverwriteIntent() {
      return readState().pendingOverwriteIntent || "";
    }
    get componentDraftKey() {
      return readState().componentDraftKey || "";
    }
    get comfyCandidatePickerOpen() {
      return readState().comfyCandidatePickerOpen === true;
    }
    get comfyCandidateSearchText() {
      return readState().comfyCandidateSearchText || "";
    }
    get saveConfigMenuEl() {
      return readState().saveConfigMenuEl || null;
    }
    get createConfigMenuEl() {
      return readState().createConfigMenuEl || null;
    }
    set componentPickerEl(_0x438f9f) {
      writeState({
        componentPickerEl: _0x438f9f
      });
    }
    _getSavedAppsForKind() {
      return actions.getSavedAppsForKind?.() || [];
    }
    _getSourceMeta() {
      return actions.getSourceMeta?.() || null;
    }
    _shouldShowManualComponentPicker() {
      return actions.shouldShowManualComponentPicker?.() === true;
    }
    _canRemovePreviewParams() {
      return actions.canRemovePreviewParams?.() !== false;
    }
    _canRemovePreviewInputs() {
      return actions.canRemovePreviewInputs?.() !== false;
    }
    _renderComfyCandidatePicker(_0x5d53a5 = {}) {
      return actions.renderComfyCandidatePicker?.(_0x5d53a5);
    }
    _findSavedApp(_0x636527) {
      return actions.findSavedApp?.(_0x636527) || null;
    }
    _commitPreviewUiSchemaValue(_0xc7bcd, _0x5b968e) {
      return actions.commitPreviewUiSchemaValue?.(_0xc7bcd, _0x5b968e);
    }
    _renderNodePreview(_0x285f23 = this.currentBundle) {
      if (!this.nodePreviewEl) {
        return;
      }
      this.clearUiSchemaBinding();
      this.nodePreviewEl.innerHTML = renderRhAiAppNodePreviewHtml({
        components: this.componentDrafts,
        kind: this.kind,
        bundle: _0x285f23,
        appName: this.appName,
        savedApps: this._getSavedAppsForKind(),
        isAppMenuOpen: this.previewAppMenuOpen,
        pendingDeleteSavedAppId: this.pendingDeleteSavedAppId,
        pendingOverwriteSavedAppId: this.pendingOverwriteSavedAppId,
        pendingOverwriteIntent: this.pendingOverwriteIntent,
        sourceLabel: this._getSourceMeta()?.label || "RH AI应用",
        runningHubProfileLabel: readState().runningHubProfileLabel || "",
        showComfyAddPanel: this._shouldShowManualComponentPicker(),
        canAddComfyComponents: Boolean(this.componentDraftKey),
        comfyCandidatePickerOpen: this.comfyCandidatePickerOpen,
        comfyCandidateSearchText: this.comfyCandidateSearchText,
        comfyCandidateEmptyText: "点击添加组件，逐行选择要暴露到节点上的工作流输入。",
        canRemovePreviewParams: this._canRemovePreviewParams(),
        canRemovePreviewInputs: this._canRemovePreviewInputs()
      });
      this.componentPickerEl = this.nodePreviewEl?.querySelector?.("[data-role='comfyui-candidate-menu']");
      this._renderComfyCandidatePicker({
        open: this.comfyCandidatePickerOpen
      });
      this._decoratePreviewAdvancedFields(_0x285f23);
      this._bindPreviewUiSchemaControls();
    }
    _closePreviewAppMenuElement(element_1aa6da) {
      if (!element_1aa6da) {
        return;
      }
      if (shouldReduceMotion()) {
        element_1aa6da.remove();
        return;
      }
      element_1aa6da.classList.add("is-closing");
      element_1aa6da.setAttribute("aria-hidden", "true");
      _0x20b091.setTimeout(() => {
        if (element_1aa6da.classList?.contains("is-closing")) {
          element_1aa6da.remove();
        }
      }, RH_AI_APP_EXIT_MOTION_MS);
    }
    _patchPreviewAppChrome() {
      this._patchSaveConfigMenu();
      this._patchCreateConfigMenu();
      const element_53ec10 = this.nodePreviewEl?.querySelector?.(".rh-ai-app-preview-node .img-model-wrap");
      if (!element_53ec10) {
        return false;
      }
      const element_61f4e3 = element_53ec10.querySelector(".rh-ai-app-preview-model-trigger");
      const _0xd1f321 = element_53ec10.querySelector(".img-model-label");
      if (_0xd1f321) {
        _0xd1f321.textContent = normalizeAppName(this.appName);
      }
      actions.syncRunningHubProfileBadge?.(element_53ec10);
      if (element_61f4e3) {
        element_61f4e3.setAttribute("aria-expanded", this.previewAppMenuOpen ? "true" : "false");
      }
      const _0x76ba08 = element_53ec10.querySelector("[data-role='saved-app-menu']");
      if (!this.previewAppMenuOpen) {
        this._closePreviewAppMenuElement(_0x76ba08);
        return true;
      }
      _0x76ba08?.remove();
      const _0x3f812d = renderPreviewAppMenuHtml({
        appName: this.appName,
        savedApps: this._getSavedAppsForKind(),
        isOpen: this.previewAppMenuOpen,
        pendingDeleteSavedAppId: this.pendingDeleteSavedAppId,
        pendingOverwriteSavedAppId: this.pendingOverwriteSavedAppId,
        pendingOverwriteIntent: this.pendingOverwriteIntent,
        sourceLabel: this._getSourceMeta()?.label || "RH AI应用"
      });
      if (_0x3f812d && element_61f4e3) {
        element_61f4e3.insertAdjacentHTML("afterend", _0x3f812d);
      }
      return true;
    }
    _patchSaveConfigMenu() {
      return this._patchFooterOverwriteMenu(this.saveConfigMenuEl, "save");
    }
    _patchCreateConfigMenu() {
      return this._patchFooterOverwriteMenu(this.createConfigMenuEl, "create");
    }
    _patchFooterOverwriteMenu(element_459d4f, _0x23df1f) {
      if (!element_459d4f) {
        return false;
      }
      const _0x478ad2 = this.pendingOverwriteIntent === _0x23df1f && Boolean(this.pendingOverwriteSavedAppId);
      const _0x1dc171 = _0x478ad2 ? this._findSavedApp(this.pendingOverwriteSavedAppId) : null;
      if (!_0x1dc171) {
        element_459d4f.hidden = true;
        element_459d4f.setAttribute("aria-hidden", "true");
        element_459d4f.innerHTML = "";
        return true;
      }
      element_459d4f.hidden = false;
      element_459d4f.setAttribute("aria-hidden", "false");
      element_459d4f.innerHTML = renderSaveConfigOverwriteMenuHtml({
        savedApp: _0x1dc171,
        intent: _0x23df1f
      });
      return true;
    }
    _patchPreviewPromptArea() {
      const element_1c97df = this.nodePreviewEl?.querySelector?.(".rh-ai-app-preview-input");
      const element_511074 = element_1c97df?.querySelector?.(".rh-ai-app-preview-prompt");
      const element_481821 = element_1c97df?.closest?.(".rh-ai-app-real-preview-panel");
      if (!element_1c97df || !element_511074) {
        return false;
      }
      const _0x4b0e6b = this.componentDrafts.find(_0x52c8ef => normalizeComponentKind(_0x52c8ef?.componentKind) === "prompt");
      const previewPromptHelpComponent = getPreviewPromptHelpComponent(this.componentDrafts);
      const _0x530249 = (_0x4b0e6b || previewPromptHelpComponent)?.label ? "填写" + (_0x4b0e6b || previewPromptHelpComponent).label + "，按 @ 引用素材，/呼出指令..." : "描述" + (OUTPUT_KIND_LABELS[this.kind] || "生成") + "内容，按 @ 引用素材，/呼出指令...";
      const _0x32faa5 = Number(_0x4b0e6b?.index);
      const isInteger = Number.isInteger(_0x32faa5);
      const canPreviewPromptBecomeParam2 = isInteger && canPreviewPromptBecomeParam(_0x4b0e6b);
      element_1c97df.classList.add("rh-ai-app-preview-prompt-zone");
      element_1c97df.classList.toggle("rh-ai-app-preview-prompt-target", isInteger);
      element_1c97df.classList.toggle("rh-ai-app-preview-draggable", canPreviewPromptBecomeParam2);
      element_1c97df.classList.toggle("rh-ai-app-preview-prompt-draggable", canPreviewPromptBecomeParam2);
      element_1c97df.dataset.previewZone = "prompt";
      if (isInteger) {
        element_1c97df.dataset.previewComponentIndex = String(_0x32faa5);
      } else {
        delete element_1c97df.dataset.previewComponentIndex;
      }
      if (canPreviewPromptBecomeParam2) {
        element_1c97df.dataset.previewDragKind = "prompt";
      } else {
        delete element_1c97df.dataset.previewDragKind;
      }
      const _0x34b5f1 = ".rh-ai-app-preview-prompt-help-tip, .rh-ai-app-preview-description-input--prompt";
      this.nodePreviewEl?.querySelectorAll?.(_0x34b5f1).forEach(_0x1d8623 => {
        _0x1d8623.remove();
      });
      Array.from(element_1c97df.children).filter(element_2226ac => element_2226ac.classList?.contains("rh-ai-app-preview-typebar")).forEach(_0x5632fb => _0x5632fb.remove());
      const _0x8a90d5 = _0x4b0e6b ? renderPreviewTypeBarHtml(_0x4b0e6b, {
        canRemove: this._canRemovePreviewParams()
      }) : "";
      if (_0x8a90d5) {
        element_511074.insertAdjacentHTML("beforebegin", _0x8a90d5);
      }
      const _0x21406a = renderPreviewPromptHelpTipHtml(previewPromptHelpComponent, {
        bundle: this.currentBundle
      });
      if (_0x21406a && element_481821) {
        element_481821.insertAdjacentHTML("afterbegin", _0x21406a);
      }
      element_511074.dataset.placeholder = _0x530249;
      return true;
    }
    _patchPreviewActionControls(_0x40512c = this.currentBundle) {
      const element_9bbb80 = this.nodePreviewEl?.querySelector?.(".rh-ai-app-preview-node");
      if (!element_9bbb80) {
        return false;
      }
      const previewInstanceText = getPreviewInstanceText(_0x40512c);
      const element_4fd039 = element_9bbb80.querySelector(".ui-schema-instance-slot");
      if (element_4fd039) {
        element_4fd039.hidden = !previewInstanceText;
        const _0x932e0a = element_4fd039.querySelector(".rh-vram-label");
        if (_0x932e0a) {
          _0x932e0a.textContent = previewInstanceText;
        }
      }
      const _0x42198b = renderPreviewBatchControlsHtml(_0x40512c);
      const _0x29a09b = element_9bbb80.querySelector(".ui-schema-batch-slot");
      if (_0x29a09b) {
        _0x29a09b.hidden = !_0x42198b;
        if (_0x29a09b.innerHTML !== _0x42198b) {
          _0x29a09b.innerHTML = _0x42198b;
        }
      }
      return true;
    }
    _patchPreviewWithoutRebuild(_0x586b2c = this.currentBundle, {
      renderInputs = false,
      renderParams = false,
      renderAdvanced = false,
      renderPrompt = false,
      renderAppChrome = false,
      renderActionControls = false
    } = {}) {
      const _0x155869 = this.nodePreviewEl?.querySelector?.(".rh-ai-app-preview-node");
      if (!_0x155869) {
        this._renderNodePreview(_0x586b2c);
        return false;
      }
      _0x155869.dataset.previewNodeKind = normalizeKind(this.kind);
      if (renderAppChrome) {
        this._patchPreviewAppChrome();
      }
      if (renderPrompt) {
        this._patchPreviewPromptArea();
      }
      if (renderActionControls) {
        this._patchPreviewActionControls(_0x586b2c);
      }
      if (renderInputs || renderParams || renderAdvanced) {
        this._renderPreviewMutableZones(_0x586b2c, {
          renderInputs: renderInputs,
          renderParams: renderParams,
          renderAdvanced: renderAdvanced
        });
      }
      return true;
    }
    _renderPreviewMutableZones(_0x5e025f = this.currentBundle, {
      renderInputs = false,
      renderParams = true,
      renderAdvanced = true
    } = {}) {
      if (!this.nodePreviewEl) {
        return;
      }
      const _0x96e1da = this._getPreviewZoneElement("input");
      if (renderInputs && _0x96e1da) {
        _0x96e1da.innerHTML = renderPreviewInputComponentsHtml(this.componentDrafts, {
          canRemovePreviewInputs: this._canRemovePreviewInputs()
        });
      }
      const _0x5e5c2e = this._getPreviewZoneElement("params");
      if (renderParams && _0x5e5c2e) {
        _0x5e5c2e.innerHTML = renderPreviewHomeParamsHtml(this.componentDrafts, _0x5e025f, {
          canRemovePreviewParams: this._canRemovePreviewParams()
        });
      }
      if (renderAdvanced) {
        const _0x2c3387 = renderPreviewAdvancedPanelHtml({
          components: this.componentDrafts,
          bundle: _0x5e025f
        });
        const element_58ad57 = this.nodePreviewEl.querySelector(".rh-ai-app-real-preview-panel");
        const _0x72371b = this._getPreviewZoneElement("advanced");
        this.clearUiSchemaBinding();
        if (_0x72371b) {
          if (_0x2c3387) {
            _0x72371b.outerHTML = _0x2c3387;
          } else {
            _0x72371b.remove();
          }
        } else if (_0x2c3387 && element_58ad57) {
          element_58ad57.insertAdjacentHTML("beforeend", _0x2c3387);
        }
        this._decoratePreviewAdvancedFields(_0x5e025f);
        this._bindPreviewUiSchemaControls();
      } else if (renderParams) {
        this._bindPreviewUiSchemaControls();
      }
    }
    _bindPreviewUiSchemaControls() {
      const _0x3c61a6 = this.nodePreviewEl?.querySelector?.(".rh-ai-app-preview-node");
      if (!_0x3c61a6) {
        return;
      }
      this.clearUiSchemaBinding();
      this.previewUiSchemaCleanup = bindUiSchemaFieldControls(_0x3c61a6, {
        getNodeData: () => buildPreviewUiSchemaNodeData(this.currentBundle),
        commitFieldValue: (_0x25d2ee, _0x375e64) => this._commitPreviewUiSchemaValue(_0x25d2ee, _0x375e64)
      });
    }
    _decoratePreviewAdvancedFields(_0x14e6ab = this.currentBundle) {
      const bundleParamFields = getBundleParamFields(_0x14e6ab);
      if (!bundleParamFields.length || !this.nodePreviewEl) {
        return;
      }
      bundleParamFields.forEach(_0x8e2f13 => {
        const customAiAppComponentIndex = getCustomAiAppComponentIndex(_0x8e2f13);
        if (!Number.isInteger(customAiAppComponentIndex)) {
          return;
        }
        const _0x39cd92 = String(_0x8e2f13?.id || "").trim();
        if (!_0x39cd92) {
          return;
        }
        const element_123f55 = Array.from(this.nodePreviewEl.querySelectorAll("[data-ui-schema-field]")).find(_0x57e8e0 => String(_0x57e8e0?.dataset?.uiSchemaField || "") === _0x39cd92);
        if (!element_123f55) {
          return;
        }
        element_123f55.classList.add("rh-ai-app-preview-draggable", "rh-ai-app-preview-advanced-param");
        element_123f55.dataset.previewDragKind = "advanced-param";
        element_123f55.dataset.previewComponentIndex = String(customAiAppComponentIndex);
        element_123f55.removeAttribute("title");
        if (!element_123f55.querySelector(".rh-ai-app-preview-typebar")) {
          const _0x4ca952 = renderPreviewTypeBarHtml(getComponentByIndex(this.componentDrafts, customAiAppComponentIndex), {
            canRemove: this._canRemovePreviewParams()
          });
          if (_0x4ca952) {
            element_123f55.insertAdjacentHTML("afterbegin", _0x4ca952);
          }
        }
        const componentByIndex = getComponentByIndex(this.componentDrafts, customAiAppComponentIndex);
        const _0xa8cacf = element_123f55.querySelector(".ui-schema-field-label");
        const _0x2edbec = _0xa8cacf?.closest?.(".rh-vram-adv-label") || element_123f55.querySelector(".rh-vram-adv-label");
        const element_16301d = _0xa8cacf || _0x2edbec?.querySelector?.(".rh-adv-title, .ui-schema-field-label, span:not(.rh-tip):not(.ui-schema-info-tip)");
        if (element_16301d) {
          element_16301d.classList.add("rh-ai-app-preview-rename-target");
          element_16301d.dataset.previewComponentIndex = String(customAiAppComponentIndex);
          element_16301d.removeAttribute("title");
        }
        const previewComponentDescription = getPreviewComponentDescription(componentByIndex || _0x8e2f13, "参数说明");
        const element_2b3c9f = _0x2edbec || element_123f55;
        let _0x1444a5 = Array.from(element_2b3c9f.querySelectorAll?.(".rh-tip, .ui-schema-info-tip") || []);
        if (!_0x1444a5.length && element_2b3c9f) {
          const element = _0x174a64.createElement("span");
          element.className = "rh-tip ui-schema-info-tip";
          element.textContent = "!";
          if (element_16301d) {
            element_16301d.insertAdjacentElement("afterend", element);
          } else {
            element_2b3c9f.appendChild(element);
          }
          _0x1444a5 = [element];
        }
        _0x1444a5.forEach(element_572ee3 => {
          element_572ee3.classList.add("rh-ai-app-preview-description-target", "rh-ai-app-preview-param-description-tip");
          element_572ee3.dataset.previewComponentIndex = String(customAiAppComponentIndex);
          element_572ee3.setAttribute("role", "button");
          element_572ee3.setAttribute("tabindex", "0");
          element_572ee3.setAttribute("aria-label", "编辑参数说明");
          element_572ee3.setAttribute("data-tooltip", previewComponentDescription);
          element_572ee3.setAttribute("title", previewComponentDescription);
        });
        const _0x4f071a = element_123f55.querySelector(".rh-adv-control-line, .ui-schema-field-control");
        if (!element_123f55.querySelector(".rh-ai-app-preview-drag-pad")) {
          const element = _0x174a64.createElement("span");
          element.className = "rh-ai-app-preview-drag-pad";
          element.dataset.previewComponentIndex = String(customAiAppComponentIndex);
          element.setAttribute("aria-hidden", "true");
          element_123f55.insertBefore(element, _0x4f071a || null);
        }
      });
    }
    _getPreviewZoneElement(_0x36138d) {
      const _0x1f10b3 = String(_0x36138d || "").trim();
      if (!["input", "prompt", "params", "advanced"].includes(_0x1f10b3)) {
        return null;
      }
      return this.nodePreviewEl?.querySelector?.("[data-preview-zone=\"" + _0x1f10b3 + "\"]") || null;
    }
    clearUiSchemaBinding() {
      this.previewUiSchemaCleanup?.();
      this.previewUiSchemaCleanup = null;
    }
    destroy() {
      this.clearUiSchemaBinding();
    }
  }
  return new _0x2cb779();
}
