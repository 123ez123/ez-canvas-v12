export function createRhAiAppPreviewDragController({
  readState = () => ({}),
  actions = {},
  primitives = {},
  runtime = {}
} = {}) {
  const {
    PREVIEW_DROP_ZONES = Object.freeze(["input", "prompt", "params", "advanced"]),
    PREVIEW_CUSTOM_COMPONENT_LIMIT = 4,
    PREVIEW_DRAG_START_THRESHOLD_PX = 10,
    PREVIEW_RENAME_CLICK_TOLERANCE_PX = 3,
    PREVIEW_MOVE_ANIMATION_MS = 260,
    assignSequentialOrder: assignSequentialOrder,
    buildComponentByIndex: buildComponentByIndex,
    canPreviewComponentBecomePrompt: canPreviewComponentBecomePrompt,
    canPreviewPromptBecomeParam: canPreviewPromptBecomeParam,
    getComponentByIndex: getComponentByIndex,
    getPreviewAdvancedParamComponents: getPreviewAdvancedParamComponents,
    getPreviewHomeParamComponents: getPreviewHomeParamComponents,
    getPreviewInputComponents: getPreviewInputComponents,
    getPreviewParamText: getPreviewParamText,
    getPreviewPromptReturnControlType: getPreviewPromptReturnControlType,
    isParamComponent: isParamComponent,
    moveComponentToOrder: moveComponentToOrder,
    shouldReduceMotion: shouldReduceMotion
  } = primitives;
  const document = runtime.document || globalThis.document;
  const window = runtime.window || globalThis.window;
  class _0x3d53e6 {
    constructor() {
      this.previewDrag = null;
      this.suppressPreviewRenameClick = false;
      this.suppressPreviewRenameClickTimer = 0;
    }
    get panel() {
      return readState()?.panel || null;
    }
    get nodePreviewEl() {
      return readState()?.nodePreviewEl || null;
    }
    get componentDrafts() {
      const componentDrafts = readState()?.componentDrafts;
      if (Array.isArray(componentDrafts)) {
        return componentDrafts;
      } else {
        return [];
      }
    }
    handlePointerDown(_0x5409b1) {
      return this._handlePreviewPointerDown(_0x5409b1);
    }
    handlePointerMove(_0x5bc7e1) {
      return this._handlePreviewPointerMove(_0x5bc7e1);
    }
    handlePointerEnd(_0x34ed9b) {
      return this._handlePreviewPointerEnd(_0x34ed9b);
    }
    consumeSuppressedRenameClickForTarget(_0x2fcd2f) {
      if (this.suppressPreviewRenameClick && _0x2fcd2f.target?.closest?.(".rh-ai-app-preview-draggable")) {
        this._consumeSuppressedPreviewRenameClick(_0x2fcd2f);
        return true;
      }
      return false;
    }
    captureComponentRect(_0x33a57c) {
      return this._capturePreviewComponentRect(_0x33a57c);
    }
    animateComponentFromRect(_0x303b51, _0x3af1fa) {
      return this._animatePreviewComponentFromRect(_0x303b51, _0x3af1fa);
    }
    placeParamDraft(_0x12dce6, _0x5523d3, _0x9d7aac = {}) {
      return this._placePreviewParamDraft(_0x12dce6, _0x5523d3, _0x9d7aac);
    }
    destroy() {
      const previewDrag = this.previewDrag;
      if (previewDrag?.didLiveOrder && previewDrag.layoutSnapshot) {
        this._restorePreviewLayoutSnapshot(previewDrag.layoutSnapshot);
      }
      this._clearPreviewDragState();
      window?.clearTimeout?.(this.suppressPreviewRenameClickTimer);
      this.suppressPreviewRenameClick = false;
      this.suppressPreviewRenameClickTimer = 0;
    }
    _isPreviewControlTarget(_0x15fbfa) {
      return actions.isPreviewControlTarget?.(_0x15fbfa) === true;
    }
    _startPreviewInlineRename(_0x3380e6, _0x2b5dab) {
      return actions.startPreviewInlineRename?.(_0x3380e6, _0x2b5dab);
    }
    _refreshBundleFromComponents(_0x264614) {
      return actions.refreshBundleFromComponents?.(_0x264614) || null;
    }
    _patchPreviewWithoutRebuild(_0x1c3047, _0x4882e3) {
      return actions.patchPreviewWithoutRebuild?.(_0x1c3047, _0x4882e3);
    }
    _getPreviewZoneElement(_0x47ffef) {
      return actions.getPreviewZoneElement?.(_0x47ffef) || null;
    }
    _getPreviewDropZone(_0x459677, _0xb9b45f) {
      for (const _0x4dd87f of PREVIEW_DROP_ZONES) {
        const element_57f1c7 = this._getPreviewZoneElement(_0x4dd87f);
        if (!element_57f1c7) {
          continue;
        }
        const boundingClientRect = element_57f1c7.getBoundingClientRect();
        if (_0x459677 >= boundingClientRect.left && _0x459677 <= boundingClientRect.right && _0xb9b45f >= boundingClientRect.top && _0xb9b45f <= boundingClientRect.bottom) {
          return _0x4dd87f;
        }
      }
      return "";
    }
    _getPreviewMotionTarget(_0x221dea) {
      const _0x4cc7f7 = Number(_0x221dea);
      if (!Number.isInteger(_0x4cc7f7)) {
        return null;
      }
      const _0x5aebc6 = [".rh-ai-app-preview-prompt-target", ".rh-ai-app-preview-param-chip", ".rh-ai-app-preview-advanced-param", ".rh-ai-app-preview-input-slot"].map(_0x4f594e => _0x4f594e + "[data-preview-component-index=\"" + _0x4cc7f7 + "\"]").join(", ");
      return this.nodePreviewEl?.querySelector?.(_0x5aebc6) || null;
    }
    _snapshotPreviewRect(_0x4c6246) {
      const _0x28132a = _0x4c6246?.getBoundingClientRect?.();
      if (!_0x28132a) {
        return null;
      }
      return {
        left: _0x28132a.left,
        top: _0x28132a.top,
        width: _0x28132a.width,
        height: _0x28132a.height
      };
    }
    _capturePreviewComponentRect(_0x5982c6) {
      return this._snapshotPreviewRect(this._getPreviewMotionTarget(_0x5982c6));
    }
    _animatePreviewComponentFromRect(_0x378266, _0x3ede01) {
      if (shouldReduceMotion() || !_0x3ede01) {
        return false;
      }
      const element_3c6edf = this._getPreviewMotionTarget(_0x378266);
      if (!element_3c6edf?.animate) {
        return false;
      }
      const _0x4cc677 = element_3c6edf.getBoundingClientRect?.();
      if (!_0x4cc677) {
        return false;
      }
      const _0x5cacf5 = Math.round(Number(_0x3ede01.left) - _0x4cc677.left);
      const _0x3f151d = Math.round(Number(_0x3ede01.top) - _0x4cc677.top);
      if (Math.abs(_0x5cacf5) < 1 && Math.abs(_0x3f151d) < 1) {
        return false;
      }
      element_3c6edf.animate([{
        transform: "translate(" + _0x5cacf5 + "px, " + _0x3f151d + "px)",
        opacity: 0.72
      }, {
        transform: "translate(0, 0)",
        opacity: 1
      }], {
        duration: PREVIEW_MOVE_ANIMATION_MS,
        easing: "cubic-bezier(0.2, 0, 0.2, 1)"
      });
      return true;
    }
    _setPreviewDragTransform(_0x3b77ee, _0xa26c93, _0x26fc39) {
      if (!_0x3b77ee?.target) {
        return;
      }
      _0x3b77ee.currentClientX = _0xa26c93;
      _0x3b77ee.currentClientY = _0x26fc39;
      if (_0x3b77ee.ghost?.element) {
        _0x3b77ee.ghost.element.style.setProperty("--rh-ghost-x", Math.round(_0xa26c93 - _0x3b77ee.ghost.offsetX) + "px");
        _0x3b77ee.ghost.element.style.setProperty("--rh-ghost-y", Math.round(_0x26fc39 - _0x3b77ee.ghost.offsetY) + "px");
        return;
      }
      const _0x2e0af7 = Math.round(_0xa26c93 - _0x3b77ee.startClientX);
      const _0x504cf8 = Math.round(_0x26fc39 - _0x3b77ee.startClientY);
      _0x3b77ee.target.style.setProperty("--rh-drag-x", _0x2e0af7 + "px");
      _0x3b77ee.target.style.setProperty("--rh-drag-y", _0x504cf8 + "px");
    }
    _clearPreviewDragState() {
      const previewDrag = this.previewDrag;
      if (!previewDrag) {
        return;
      }
      try {
        previewDrag.target?.releasePointerCapture?.(previewDrag.pointerId);
      } catch {}
      previewDrag.target?.classList?.remove("is-dragging");
      previewDrag.target?.classList?.remove("is-drag-placeholder");
      previewDrag.target?.style?.removeProperty("--rh-drag-x");
      previewDrag.target?.style?.removeProperty("--rh-drag-y");
      this._clearPreviewHomeParamDropPlaceholder(previewDrag);
      this._clearPreviewAdvancedParamDropPlaceholder(previewDrag);
      previewDrag.ghost?.element?.remove?.();
      this.panel?.classList.remove("is-preview-dragging");
      this.nodePreviewEl?.querySelectorAll("[data-preview-zone]").forEach(element_1e0c7d => element_1e0c7d.classList.remove("is-drop-target", "is-param-drop-target", "is-prompt-drop-target"));
      this.previewDrag = null;
    }
    _suppressNextPreviewRenameClick() {
      window.clearTimeout(this.suppressPreviewRenameClickTimer);
      this.suppressPreviewRenameClick = true;
      this.suppressPreviewRenameClickTimer = window.setTimeout(() => {
        this.suppressPreviewRenameClick = false;
        this.suppressPreviewRenameClickTimer = 0;
      }, 160);
    }
    _consumeSuppressedPreviewRenameClick(_0xad148c) {
      if (!this.suppressPreviewRenameClick) {
        return false;
      }
      this.suppressPreviewRenameClick = false;
      window.clearTimeout(this.suppressPreviewRenameClickTimer);
      this.suppressPreviewRenameClickTimer = 0;
      _0xad148c?.preventDefault?.();
      _0xad148c?.stopPropagation?.();
      return true;
    }
    _updatePreviewDropTarget(_0x3bd5bc, _0x118df4) {
      const _0x1226be = this._getPreviewDropZone(_0x3bd5bc, _0x118df4);
      this.nodePreviewEl?.querySelectorAll("[data-preview-zone]").forEach(element_14ce93 => {
        const _0x1c3901 = _0x1226be && element_14ce93.dataset.previewZone === _0x1226be;
        element_14ce93.classList.toggle("is-drop-target", !!_0x1c3901);
      });
      return _0x1226be;
    }
    _activatePreviewDrag(_0x52a528, event) {
      if (!_0x52a528?.target || _0x52a528.isActive) {
        return false;
      }
      const _0xadb89f = this._createPreviewDragGhost(_0x52a528.target, event);
      _0x52a528.ghost = _0xadb89f;
      _0x52a528.isActive = true;
      _0x52a528.moved = true;
      _0x52a528.layoutSnapshot = this._capturePreviewLayoutSnapshot();
      _0x52a528.target.classList.add("is-dragging");
      if (_0xadb89f) {
        _0x52a528.target.classList.add("is-drag-placeholder");
      }
      this.panel?.classList.add("is-preview-dragging");
      this._setPreviewDragTransform(_0x52a528, event.clientX, event.clientY);
      return true;
    }
    _capturePreviewLayoutSnapshot() {
      return this.componentDrafts.map(_0x57405d => ({
        index: Number(_0x57405d?.index),
        inputOrder: _0x57405d?.inputOrder,
        homeParamOrder: _0x57405d?.homeParamOrder,
        advancedParamOrder: _0x57405d?.advancedParamOrder,
        previewPlacement: _0x57405d?.previewPlacement,
        hasInputOrder: Object.hasOwn(_0x57405d || {}, "inputOrder"),
        hasHomeParamOrder: Object.hasOwn(_0x57405d || {}, "homeParamOrder"),
        hasAdvancedParamOrder: Object.hasOwn(_0x57405d || {}, "advancedParamOrder"),
        hasPreviewPlacement: Object.hasOwn(_0x57405d || {}, "previewPlacement")
      }));
    }
    _restorePreviewLayoutSnapshot(_0x4d9b83 = []) {
      const componentByIndex = buildComponentByIndex(this.componentDrafts);
      _0x4d9b83.forEach(_0x17f11 => {
        const _0xc5ab64 = componentByIndex.get(Number(_0x17f11?.index));
        if (!_0xc5ab64) {
          return;
        }
        if (_0x17f11.hasInputOrder) {
          _0xc5ab64.inputOrder = _0x17f11.inputOrder;
        } else {
          delete _0xc5ab64.inputOrder;
        }
        if (_0x17f11.hasHomeParamOrder) {
          _0xc5ab64.homeParamOrder = _0x17f11.homeParamOrder;
        } else {
          delete _0xc5ab64.homeParamOrder;
        }
        if (_0x17f11.hasAdvancedParamOrder) {
          _0xc5ab64.advancedParamOrder = _0x17f11.advancedParamOrder;
        } else {
          delete _0xc5ab64.advancedParamOrder;
        }
        if (_0x17f11.hasPreviewPlacement) {
          _0xc5ab64.previewPlacement = _0x17f11.previewPlacement;
        } else {
          delete _0xc5ab64.previewPlacement;
        }
      });
    }
    _getPreviewDropOrder(_0x564a3f, _0x2ad64b, _0x1edfe0, _0x18e53f = null) {
      const element_5f07f = this._getPreviewZoneElement(_0x564a3f);
      if (!element_5f07f) {
        return 0;
      }
      const _0x56b9fe = Array.from(element_5f07f.querySelectorAll(_0x1edfe0)).filter(element_3865eb => !element_3865eb.classList.contains("is-dragging"));
      const isFinite = _0x564a3f === "advanced" && Number.isFinite(Number(_0x18e53f));
      let _0x2d5d72 = 0;
      _0x56b9fe.forEach(element_16a8aa => {
        const boundingClientRect = element_16a8aa.getBoundingClientRect();
        if (isFinite) {
          if (_0x18e53f > boundingClientRect.top + boundingClientRect.height / 2) {
            _0x2d5d72 += 1;
          }
          return;
        }
        if (_0x2ad64b > boundingClientRect.left + boundingClientRect.width / 2) {
          _0x2d5d72 += 1;
        }
      });
      return _0x2d5d72;
    }
    _getPreviewOrderedIndexesDuringDrag(_0x282c30, _0x15f85c, _0x2d5262) {
      const _0x2045aa = Number(_0x282c30?.index);
      if (!Number.isInteger(_0x2045aa)) {
        return [];
      }
      const _0x49c93a = _0x15f85c === "input" ? getPreviewInputComponents(this.componentDrafts) : _0x15f85c === "params" ? getPreviewHomeParamComponents(this.componentDrafts) : _0x15f85c === "advanced" ? getPreviewAdvancedParamComponents(this.componentDrafts) : [];
      const _0x4abeec = _0x49c93a.map(_0x5389c5 => Number(_0x5389c5.index));
      const _0x526204 = _0x4abeec.includes(_0x2045aa);
      if (_0x15f85c === "input" && !_0x526204) {
        return _0x4abeec;
      }
      if ((_0x15f85c === "params" || _0x15f85c === "advanced") && !_0x526204) {
        const componentByIndex = getComponentByIndex(this.componentDrafts, _0x2045aa);
        if (!componentByIndex || !isParamComponent(componentByIndex)) {
          return _0x4abeec;
        }
        if (_0x15f85c === "params" && _0x4abeec.length >= PREVIEW_CUSTOM_COMPONENT_LIMIT) {
          return _0x4abeec;
        }
      }
      const _0x3346ea = _0x4abeec.filter(_0x2c72c1 => _0x2c72c1 !== _0x2045aa);
      const _0x9da287 = Math.max(0, Math.min(_0x3346ea.length, Number(_0x2d5262) || 0));
      _0x3346ea.splice(_0x9da287, 0, _0x2045aa);
      if (_0x15f85c === "params") {
        return _0x3346ea.slice(0, PREVIEW_CUSTOM_COMPONENT_LIMIT);
      } else {
        return _0x3346ea;
      }
    }
    _animatePreviewZoneOrder(_0x243df0, _0x3d9deb, _0x165f5b = []) {
      const element_228c93 = this._getPreviewZoneElement(_0x243df0);
      if (!element_228c93) {
        return false;
      }
      const _0x5a503a = Array.from(element_228c93.querySelectorAll(_0x3d9deb));
      const map = new Map(_0x5a503a.map(_0x48b38a => [Number(_0x48b38a.dataset.previewComponentIndex), _0x48b38a]));
      const map2 = new Map(_0x5a503a.map(element_30a905 => [element_30a905, element_30a905.getBoundingClientRect()]));
      _0x165f5b.forEach(_0xe0587d => {
        const _0x22bcdd = map.get(Number(_0xe0587d));
        if (_0x22bcdd) {
          element_228c93.appendChild(_0x22bcdd);
        }
      });
      _0x5a503a.forEach(element_32e0ef => {
        if (element_32e0ef.classList.contains("is-dragging")) {
          return;
        }
        const _0x16380c = map2.get(element_32e0ef);
        const boundingClientRect = element_32e0ef.getBoundingClientRect();
        if (!_0x16380c || !boundingClientRect) {
          return;
        }
        const _0x2e8608 = _0x16380c.left - boundingClientRect.left;
        const _0x14ff78 = _0x16380c.top - boundingClientRect.top;
        if (Math.abs(_0x2e8608) < 1 && Math.abs(_0x14ff78) < 1) {
          return;
        }
        element_32e0ef.animate?.([{
          transform: "translate(" + _0x2e8608 + "px, " + _0x14ff78 + "px)"
        }, {
          transform: "translate(0, 0)"
        }], {
          duration: 210,
          easing: "cubic-bezier(0.2, 0, 0.2, 1)"
        });
      });
      return true;
    }
    _createPreviewDragGhost(element_5a200e, event) {
      const _0xcf7d04 = element_5a200e?.getBoundingClientRect?.();
      if (!_0xcf7d04) {
        return null;
      }
      const _0x1b0416 = element_5a200e.classList?.contains("rh-ai-app-preview-prompt-draggable");
      const element_3e457f = _0x1b0416 ? document.createElement("div") : element_5a200e.cloneNode(true);
      if (_0x1b0416) {
        const _0x5f350b = Number(element_5a200e.dataset.previewComponentIndex);
        const componentByIndex = getComponentByIndex(this.componentDrafts, _0x5f350b);
        element_3e457f.textContent = String(componentByIndex?.label || componentByIndex?.fieldName || "提示词").trim() || "提示词";
        element_3e457f.className = "rh-ai-app-preview-drag-ghost rh-ai-app-preview-prompt-ghost";
      } else {
        element_3e457f.classList.add("rh-ai-app-preview-drag-ghost");
        element_3e457f.classList.remove("is-dragging", "is-drag-placeholder");
        element_3e457f.removeAttribute("data-preview-component-index");
        element_3e457f.querySelectorAll?.(".rh-ai-app-preview-typebar").forEach(_0x4e74fb => {
          _0x4e74fb.remove();
        });
        element_3e457f.querySelectorAll?.("[data-preview-component-index]").forEach(element_22b7ee => {
          element_22b7ee.removeAttribute("data-preview-component-index");
        });
      }
      const _0x5e9d3f = _0x1b0416 ? Math.min(Math.max(120, Math.round(_0xcf7d04.width * 0.46)), 260) : Math.round(_0xcf7d04.width);
      const _0x1dd84b = _0x1b0416 ? 40 : Math.round(_0xcf7d04.height);
      const _0x53c870 = _0x1b0416 ? Math.max(18, Math.min(_0x5e9d3f - 18, event.clientX - _0xcf7d04.left)) : event.clientX - _0xcf7d04.left;
      const _0x33cb81 = _0x1b0416 ? Math.max(12, Math.min(_0x1dd84b - 12, event.clientY - _0xcf7d04.top)) : event.clientY - _0xcf7d04.top;
      element_3e457f.style.setProperty("--rh-ghost-width", _0x5e9d3f + "px");
      element_3e457f.style.setProperty("--rh-ghost-height", _0x1dd84b + "px");
      document.body.appendChild(element_3e457f);
      return {
        element: element_3e457f,
        offsetX: _0x53c870,
        offsetY: _0x33cb81
      };
    }
    _createPreviewHomeParamDropPlaceholder(_0x136c8f) {
      if (!_0x136c8f || _0x136c8f.homePlaceholder?.isConnected) {
        return _0x136c8f?.homePlaceholder || null;
      }
      const element_4f9338 = this._getPreviewZoneElement("params");
      const componentByIndex = getComponentByIndex(this.componentDrafts, _0x136c8f.index);
      if (!element_4f9338 || !componentByIndex || !isParamComponent(componentByIndex)) {
        return null;
      }
      const element = document.createElement("div");
      element.className = "img-pill-btn ui-schema-menu-trigger rh-ai-app-preview-component rh-ai-app-preview-draggable rh-ai-app-preview-param-chip rh-ai-app-preview-drop-placeholder is-dragging is-drag-placeholder";
      element.dataset.previewDragKind = "param";
      element.dataset.previewComponentIndex = String(_0x136c8f.index);
      element.setAttribute("aria-hidden", "true");
      const element2 = document.createElement("span");
      element2.className = "rh-ai-app-preview-param-label";
      element2.textContent = getPreviewParamText(componentByIndex);
      element.appendChild(element2);
      const element3 = document.createElement("span");
      element3.className = "rh-ai-app-preview-drag-pad";
      element3.setAttribute("aria-hidden", "true");
      element.appendChild(element3);
      element_4f9338.appendChild(element);
      _0x136c8f.homePlaceholder = element;
      return element;
    }
    _clearPreviewHomeParamDropPlaceholder(_0x39c512, {
      animate = false
    } = {}) {
      const homePlaceholder = _0x39c512?.homePlaceholder;
      if (!homePlaceholder) {
        return;
      }
      if (!homePlaceholder.isConnected) {
        _0x39c512.homePlaceholder = null;
        return;
      }
      const element_b71076 = homePlaceholder.closest?.("[data-preview-zone]");
      const _0x2d565e = animate && element_b71076 ? Array.from(element_b71076.querySelectorAll(".rh-ai-app-preview-param-chip")).filter(_0x348cef => _0x348cef !== homePlaceholder) : [];
      const map = new Map(_0x2d565e.map(element_4c7989 => [element_4c7989, element_4c7989.getBoundingClientRect()]));
      homePlaceholder.remove();
      _0x2d565e.forEach(element_1a5517 => {
        const _0x2e4426 = map.get(element_1a5517);
        const boundingClientRect = element_1a5517.getBoundingClientRect();
        if (!_0x2e4426 || !boundingClientRect) {
          return;
        }
        const _0x1aab27 = _0x2e4426.left - boundingClientRect.left;
        const _0x82a90 = _0x2e4426.top - boundingClientRect.top;
        if (Math.abs(_0x1aab27) < 1 && Math.abs(_0x82a90) < 1) {
          return;
        }
        element_1a5517.animate?.([{
          transform: "translate(" + _0x1aab27 + "px, " + _0x82a90 + "px)"
        }, {
          transform: "translate(0, 0)"
        }], {
          duration: 210,
          easing: "cubic-bezier(0.2, 0, 0.2, 1)"
        });
      });
      _0x39c512.homePlaceholder = null;
    }
    _createPreviewAdvancedParamDropPlaceholder(_0x42a2cc) {
      if (!_0x42a2cc || _0x42a2cc.advancedPlaceholder?.isConnected) {
        return _0x42a2cc?.advancedPlaceholder || null;
      }
      const element_f0afad = this._getPreviewZoneElement("advanced");
      const componentByIndex = getComponentByIndex(this.componentDrafts, _0x42a2cc.index);
      if (!element_f0afad || !componentByIndex || !isParamComponent(componentByIndex)) {
        return null;
      }
      const element = document.createElement("div");
      element.className = "ui-schema-field rh-vram-adv-row rh-ai-app-preview-draggable rh-ai-app-preview-advanced-param rh-ai-app-preview-drop-placeholder is-dragging is-drag-placeholder";
      element.dataset.previewDragKind = "advanced-param";
      element.dataset.previewComponentIndex = String(_0x42a2cc.index);
      element.setAttribute("aria-hidden", "true");
      const element2 = document.createElement("div");
      element2.className = "rh-vram-adv-label";
      const element3 = document.createElement("span");
      element3.className = "rh-adv-title ui-schema-field-label";
      element3.textContent = getPreviewParamText(componentByIndex);
      element2.appendChild(element3);
      element.appendChild(element2);
      const element4 = document.createElement("span");
      element4.className = "rh-ai-app-preview-drag-pad";
      element4.setAttribute("aria-hidden", "true");
      element.appendChild(element4);
      const element5 = document.createElement("div");
      element5.className = "ui-schema-field-control rh-ai-app-preview-placeholder-control";
      element.appendChild(element5);
      element_f0afad.appendChild(element);
      _0x42a2cc.advancedPlaceholder = element;
      return element;
    }
    _clearPreviewAdvancedParamDropPlaceholder(_0x3f2bc6, {
      animate = false
    } = {}) {
      const advancedPlaceholder = _0x3f2bc6?.advancedPlaceholder;
      if (!advancedPlaceholder) {
        return;
      }
      if (!advancedPlaceholder.isConnected) {
        _0x3f2bc6.advancedPlaceholder = null;
        return;
      }
      const element_12b3f0 = advancedPlaceholder.closest?.("[data-preview-zone]");
      const _0x3e4d31 = animate && element_12b3f0 ? Array.from(element_12b3f0.querySelectorAll(".rh-ai-app-preview-advanced-param")).filter(_0x3ccab5 => _0x3ccab5 !== advancedPlaceholder) : [];
      const map = new Map(_0x3e4d31.map(element_3ff0e4 => [element_3ff0e4, element_3ff0e4.getBoundingClientRect()]));
      advancedPlaceholder.remove();
      _0x3e4d31.forEach(element_246c5f => {
        const _0x5545c4 = map.get(element_246c5f);
        const boundingClientRect = element_246c5f.getBoundingClientRect();
        if (!_0x5545c4 || !boundingClientRect) {
          return;
        }
        const _0x2c9f87 = _0x5545c4.left - boundingClientRect.left;
        const _0x227e17 = _0x5545c4.top - boundingClientRect.top;
        if (Math.abs(_0x2c9f87) < 1 && Math.abs(_0x227e17) < 1) {
          return;
        }
        element_246c5f.animate?.([{
          transform: "translate(" + _0x2c9f87 + "px, " + _0x227e17 + "px)"
        }, {
          transform: "translate(0, 0)"
        }], {
          duration: 210,
          easing: "cubic-bezier(0.2, 0, 0.2, 1)"
        });
      });
      _0x3f2bc6.advancedPlaceholder = null;
    }
    _reorderPreviewInputsDuringDrag(_0x28243d) {
      if (!_0x28243d || _0x28243d.dragKind !== "input") {
        return;
      }
      const previewInputComponents = getPreviewInputComponents(this.componentDrafts);
      if (previewInputComponents.length <= 1) {
        return;
      }
      const _0x4d0d9e = this._getPreviewDropOrder("input", _0x28243d.currentClientX, ".rh-ai-app-preview-input-slot");
      moveComponentToOrder(previewInputComponents, _0x28243d.index, "inputOrder", _0x4d0d9e);
      const _0x4cea64 = getPreviewInputComponents(this.componentDrafts).map(_0x524e11 => Number(_0x524e11.index));
      const _0x4e5646 = "input:" + _0x4cea64.join(",");
      if (_0x28243d.lastPreviewOrderKey === _0x4e5646) {
        return;
      }
      this._animatePreviewZoneOrder("input", ".rh-ai-app-preview-input-slot", _0x4cea64);
      _0x28243d.lastPreviewOrderKey = _0x4e5646;
      _0x28243d.didLiveOrder = true;
    }
    _placePreviewParamDraft(_0x540418, _0x58cdfa, {
      clientX = null,
      clientY = null
    } = {}) {
      if (!_0x540418 || !isParamComponent(_0x540418)) {
        return false;
      }
      const _0x2891e0 = _0x58cdfa === "home" ? "home" : "advanced";
      if (_0x2891e0 === "home") {
        const _0x5e08ac = _0x540418.previewPlacement === "home";
        if (!_0x5e08ac && getPreviewHomeParamComponents(this.componentDrafts).length >= PREVIEW_CUSTOM_COMPONENT_LIMIT) {
          return false;
        }
        _0x540418.previewPlacement = "home";
        delete _0x540418.advancedParamOrder;
        const previewHomeParamComponents = getPreviewHomeParamComponents(this.componentDrafts);
        const _0x43d98d = clientX !== null && Number.isFinite(Number(clientX)) ? this._getPreviewDropOrder("params", clientX, ".rh-ai-app-preview-param-chip") : previewHomeParamComponents.length;
        moveComponentToOrder(previewHomeParamComponents, _0x540418.index, "homeParamOrder", _0x43d98d);
        return true;
      }
      _0x540418.previewPlacement = "advanced";
      delete _0x540418.homeParamOrder;
      assignSequentialOrder(getPreviewHomeParamComponents(this.componentDrafts), "homeParamOrder");
      const previewAdvancedParamComponents = getPreviewAdvancedParamComponents(this.componentDrafts);
      const isFinite = clientX !== null && Number.isFinite(Number(clientX));
      const isFinite2 = clientY !== null && Number.isFinite(Number(clientY));
      const _0x3d2014 = isFinite || isFinite2 ? this._getPreviewDropOrder("advanced", clientX, ".rh-ai-app-preview-advanced-param", clientY) : previewAdvancedParamComponents.length;
      moveComponentToOrder(previewAdvancedParamComponents, _0x540418.index, "advancedParamOrder", _0x3d2014);
      return true;
    }
    _movePreviewTextParamToPrompt(_0x450d21) {
      const componentByIndex = getComponentByIndex(this.componentDrafts, _0x450d21?.index);
      if (!componentByIndex || !isParamComponent(componentByIndex) || !canPreviewComponentBecomePrompt(componentByIndex)) {
        return false;
      }
      componentByIndex.componentKind = "prompt";
      componentByIndex.controlType = "prompt";
      delete componentByIndex.homeParamOrder;
      delete componentByIndex.advancedParamOrder;
      delete componentByIndex.previewPlacement;
      assignSequentialOrder(getPreviewHomeParamComponents(this.componentDrafts), "homeParamOrder");
      return true;
    }
    _movePreviewPromptToParam(_0xc1b166, _0x13382b, _0x1b7633 = "") {
      const componentByIndex = getComponentByIndex(this.componentDrafts, _0xc1b166?.index);
      if (!componentByIndex || !canPreviewPromptBecomeParam(componentByIndex)) {
        return false;
      }
      const previewPromptReturnControlType = getPreviewPromptReturnControlType(componentByIndex, _0x1b7633);
      if (!previewPromptReturnControlType) {
        return false;
      }
      componentByIndex.componentKind = "param";
      componentByIndex.controlType = previewPromptReturnControlType;
      const _0x370bfc = this._placePreviewParamDraft(componentByIndex, _0x13382b, {
        clientX: _0xc1b166?.currentClientX,
        clientY: _0xc1b166?.currentClientY
      });
      if (!_0x370bfc) {
        componentByIndex.componentKind = "prompt";
        componentByIndex.controlType = "prompt";
        delete componentByIndex.homeParamOrder;
        delete componentByIndex.advancedParamOrder;
        delete componentByIndex.previewPlacement;
      }
      return _0x370bfc;
    }
    _movePreviewParamToHome(_0x533f60) {
      const componentByIndex = getComponentByIndex(this.componentDrafts, _0x533f60.index);
      if (!componentByIndex || !isParamComponent(componentByIndex)) {
        return false;
      }
      const _0x94102f = getPreviewHomeParamComponents(this.componentDrafts).map(_0x35d531 => Number(_0x35d531.index)).join(",");
      const _0x48f04a = componentByIndex.previewPlacement === "home";
      if (!_0x48f04a && getPreviewHomeParamComponents(this.componentDrafts).length >= PREVIEW_CUSTOM_COMPONENT_LIMIT) {
        return false;
      }
      componentByIndex.previewPlacement = "home";
      delete componentByIndex.advancedParamOrder;
      const previewHomeParamComponents = getPreviewHomeParamComponents(this.componentDrafts);
      const _0x2250f6 = this._getPreviewDropOrder("params", _0x533f60.currentClientX, ".rh-ai-app-preview-param-chip");
      moveComponentToOrder(previewHomeParamComponents, _0x533f60.index, "homeParamOrder", _0x2250f6);
      const _0x40493e = getPreviewHomeParamComponents(this.componentDrafts).map(_0x914534 => Number(_0x914534.index)).join(",");
      return _0x94102f !== _0x40493e;
    }
    _movePreviewParamToAdvanced(_0x216c79) {
      const componentByIndex = getComponentByIndex(this.componentDrafts, _0x216c79.index);
      if (!componentByIndex || !isParamComponent(componentByIndex)) {
        return false;
      }
      const _0x3bd31f = getPreviewAdvancedParamComponents(this.componentDrafts).map(_0x1f61a2 => Number(_0x1f61a2.index)).join(",");
      const _0x2be42c = componentByIndex.previewPlacement === "advanced";
      const hasOwn = Object.hasOwn(componentByIndex, "homeParamOrder");
      componentByIndex.previewPlacement = "advanced";
      delete componentByIndex.homeParamOrder;
      assignSequentialOrder(getPreviewHomeParamComponents(this.componentDrafts), "homeParamOrder");
      const previewAdvancedParamComponents = getPreviewAdvancedParamComponents(this.componentDrafts);
      const _0x451fca = this._getPreviewDropOrder("advanced", _0x216c79.currentClientX, ".rh-ai-app-preview-advanced-param", _0x216c79.currentClientY);
      moveComponentToOrder(previewAdvancedParamComponents, _0x216c79.index, "advancedParamOrder", _0x451fca);
      const _0x309330 = getPreviewAdvancedParamComponents(this.componentDrafts).map(_0xc38396 => Number(_0xc38396.index)).join(",");
      return !_0x2be42c || hasOwn || _0x3bd31f !== _0x309330;
    }
    _reorderPreviewHomeParamsDuringDrag(_0x2a8c42) {
      if (!_0x2a8c42 || _0x2a8c42.dragKind !== "param" && _0x2a8c42.dragKind !== "advanced-param") {
        return;
      }
      const _0x52cb17 = this._getPreviewDropOrder("params", _0x2a8c42.currentClientX, ".rh-ai-app-preview-param-chip");
      const _0x4340f2 = this._getPreviewOrderedIndexesDuringDrag(_0x2a8c42, "params", _0x52cb17);
      if (!_0x4340f2.includes(Number(_0x2a8c42.index))) {
        this._clearPreviewHomeParamDropPlaceholder(_0x2a8c42, {
          animate: true
        });
        return;
      }
      if (_0x2a8c42.dragKind === "advanced-param") {
        this._createPreviewHomeParamDropPlaceholder(_0x2a8c42);
      } else {
        const previewHomeParamComponents = getPreviewHomeParamComponents(this.componentDrafts);
        moveComponentToOrder(previewHomeParamComponents, _0x2a8c42.index, "homeParamOrder", _0x52cb17);
      }
      const _0x5374b1 = _0x2a8c42.dragKind === "advanced-param" ? _0x4340f2 : getPreviewHomeParamComponents(this.componentDrafts).map(_0x5c084e => Number(_0x5c084e.index));
      const _0x3c8401 = "params:" + _0x5374b1.join(",");
      if (_0x2a8c42.lastPreviewOrderKey === _0x3c8401) {
        return;
      }
      this._animatePreviewZoneOrder("params", ".rh-ai-app-preview-param-chip", _0x5374b1);
      _0x2a8c42.lastPreviewOrderKey = _0x3c8401;
      if (_0x2a8c42.dragKind === "param") {
        _0x2a8c42.didLiveOrder = true;
      }
    }
    _reorderPreviewAdvancedParamsDuringDrag(_0x1a6f0c) {
      if (!_0x1a6f0c || _0x1a6f0c.dragKind !== "param" && _0x1a6f0c.dragKind !== "advanced-param") {
        return;
      }
      const _0xd9b3f7 = this._getPreviewDropOrder("advanced", _0x1a6f0c.currentClientX, ".rh-ai-app-preview-advanced-param", _0x1a6f0c.currentClientY);
      const _0x19cf84 = this._getPreviewOrderedIndexesDuringDrag(_0x1a6f0c, "advanced", _0xd9b3f7);
      if (!_0x19cf84.includes(Number(_0x1a6f0c.index))) {
        this._clearPreviewAdvancedParamDropPlaceholder(_0x1a6f0c, {
          animate: true
        });
        return;
      }
      if (_0x1a6f0c.dragKind === "param") {
        this._createPreviewAdvancedParamDropPlaceholder(_0x1a6f0c);
      } else {
        const previewAdvancedParamComponents = getPreviewAdvancedParamComponents(this.componentDrafts);
        moveComponentToOrder(previewAdvancedParamComponents, _0x1a6f0c.index, "advancedParamOrder", _0xd9b3f7);
      }
      const _0x22b5c7 = _0x1a6f0c.dragKind === "param" ? _0x19cf84 : getPreviewAdvancedParamComponents(this.componentDrafts).map(_0x5a684f => Number(_0x5a684f.index));
      const _0x36932e = "advanced:" + _0x22b5c7.join(",");
      if (_0x1a6f0c.lastPreviewOrderKey === _0x36932e) {
        return;
      }
      this._animatePreviewZoneOrder("advanced", ".rh-ai-app-preview-advanced-param", _0x22b5c7);
      _0x1a6f0c.lastPreviewOrderKey = _0x36932e;
      if (_0x1a6f0c.dragKind === "advanced-param") {
        _0x1a6f0c.didLiveOrder = true;
      }
    }
    _handlePreviewPointerDown(event) {
      if (event.button !== 0) {
        return;
      }
      if (this._isPreviewControlTarget(event.target)) {
        return;
      }
      const _0x10dad1 = event.target?.closest?.(".rh-ai-app-preview-draggable");
      if (!_0x10dad1 || !this.panel?.contains(_0x10dad1)) {
        return;
      }
      const _0x1f029c = Number(_0x10dad1.dataset.previewComponentIndex);
      if (!Number.isInteger(_0x1f029c)) {
        return;
      }
      const _0x4de6b3 = String(_0x10dad1.dataset.previewDragKind || "param");
      const _0x50d919 = event.target?.closest?.(".rh-ai-app-preview-rename-target") || null;
      const _0x3a167b = _0x50d919 && _0x10dad1.contains(_0x50d919) ? _0x50d919 : null;
      this.previewDrag = {
        index: _0x1f029c,
        target: _0x10dad1,
        renameTarget: _0x3a167b,
        ghost: null,
        pointerId: event.pointerId,
        dragKind: _0x4de6b3,
        startClientX: event.clientX,
        startClientY: event.clientY,
        currentClientX: event.clientX,
        currentClientY: event.clientY,
        moved: false,
        isActive: false,
        lastPreviewOrderKey: "",
        didLiveOrder: false,
        homePlaceholder: null,
        advancedPlaceholder: null,
        layoutSnapshot: null
      };
      _0x10dad1.setPointerCapture?.(event.pointerId);
    }
    _handlePreviewPointerMove(event) {
      const previewDrag = this.previewDrag;
      if (!previewDrag) {
        return;
      }
      const _0x3966f6 = Math.abs(event.clientX - previewDrag.startClientX) >= PREVIEW_DRAG_START_THRESHOLD_PX || Math.abs(event.clientY - previewDrag.startClientY) >= PREVIEW_DRAG_START_THRESHOLD_PX;
      if (!previewDrag.isActive && !_0x3966f6) {
        previewDrag.currentClientX = event.clientX;
        previewDrag.currentClientY = event.clientY;
        return;
      }
      if (!previewDrag.isActive && !this._activatePreviewDrag(previewDrag, event)) {
        return;
      }
      previewDrag.moved = true;
      this._setPreviewDragTransform(previewDrag, event.clientX, event.clientY);
      const _0x2a4818 = this._updatePreviewDropTarget(event.clientX, event.clientY);
      const componentByIndex = getComponentByIndex(this.componentDrafts, previewDrag.index);
      const canPreviewComponentBecomePrompt2 = (previewDrag.dragKind === "param" || previewDrag.dragKind === "advanced-param") && canPreviewComponentBecomePrompt(componentByIndex);
      const canPreviewPromptBecomeParam2 = previewDrag.dragKind === "prompt" && canPreviewPromptBecomeParam(componentByIndex);
      if (_0x2a4818 === "params" && previewDrag.moved && (previewDrag.dragKind === "param" || previewDrag.dragKind === "advanced-param" || canPreviewPromptBecomeParam2)) {
        this._getPreviewZoneElement("params")?.classList.add("is-param-drop-target");
      } else {
        this._getPreviewZoneElement("params")?.classList.remove("is-param-drop-target");
      }
      this._getPreviewZoneElement("prompt")?.classList.toggle("is-prompt-drop-target", _0x2a4818 === "prompt" && canPreviewComponentBecomePrompt2);
      if (previewDrag.moved && previewDrag.dragKind === "input" && _0x2a4818 === "input") {
        this._reorderPreviewInputsDuringDrag(previewDrag);
      }
      if (previewDrag.moved && (previewDrag.dragKind === "param" || previewDrag.dragKind === "advanced-param")) {
        if (_0x2a4818 === "params") {
          if (previewDrag.advancedPlaceholder) {
            this._clearPreviewAdvancedParamDropPlaceholder(previewDrag, {
              animate: true
            });
          }
          this._reorderPreviewHomeParamsDuringDrag(previewDrag);
        } else if (_0x2a4818 === "advanced") {
          if (previewDrag.homePlaceholder) {
            this._clearPreviewHomeParamDropPlaceholder(previewDrag, {
              animate: true
            });
          }
          this._reorderPreviewAdvancedParamsDuringDrag(previewDrag);
        } else if (previewDrag.homePlaceholder) {
          this._clearPreviewHomeParamDropPlaceholder(previewDrag, {
            animate: true
          });
          previewDrag.lastPreviewOrderKey = "";
        } else if (previewDrag.advancedPlaceholder) {
          this._clearPreviewAdvancedParamDropPlaceholder(previewDrag, {
            animate: true
          });
          previewDrag.lastPreviewOrderKey = "";
        }
      }
      event.preventDefault();
    }
    _handlePreviewPointerEnd(event) {
      const previewDrag = this.previewDrag;
      if (!previewDrag) {
        return;
      }
      if (!previewDrag.isActive) {
        const renameTarget = previewDrag.renameTarget;
        const _0x1306f1 = Number(renameTarget?.dataset?.previewComponentIndex);
        const _0x341ad8 = Math.abs(event.clientX - previewDrag.startClientX) > PREVIEW_RENAME_CLICK_TOLERANCE_PX || Math.abs(event.clientY - previewDrag.startClientY) > PREVIEW_RENAME_CLICK_TOLERANCE_PX;
        const isInteger = event.type === "pointerup" && renameTarget && this.panel?.contains(renameTarget) && Number.isInteger(_0x1306f1) && !_0x341ad8;
        this._clearPreviewDragState();
        if (_0x341ad8) {
          this._suppressNextPreviewRenameClick();
          event.preventDefault();
          event.stopPropagation();
          return;
        }
        if (isInteger) {
          this._suppressNextPreviewRenameClick();
          event.preventDefault();
          event.stopPropagation();
          this._startPreviewInlineRename(renameTarget, _0x1306f1);
        }
        return;
      }
      this._suppressNextPreviewRenameClick();
      this._setPreviewDragTransform(previewDrag, event.clientX, event.clientY);
      const _0x143739 = this._getPreviewDropZone(previewDrag.currentClientX, previewDrag.currentClientY);
      const _0x1e74d1 = this._snapshotPreviewRect(previewDrag.ghost?.element || previewDrag.target);
      const componentByIndex = getComponentByIndex(this.componentDrafts, previewDrag.index);
      const canPreviewComponentBecomePrompt2 = (previewDrag.dragKind === "param" || previewDrag.dragKind === "advanced-param") && canPreviewComponentBecomePrompt(componentByIndex);
      const canPreviewPromptBecomeParam2 = previewDrag.dragKind === "prompt" && canPreviewPromptBecomeParam(componentByIndex);
      const _0xbec849 = canPreviewPromptBecomeParam2 && _0x143739 === "params" && getPreviewHomeParamComponents(this.componentDrafts).length < PREVIEW_CUSTOM_COMPONENT_LIMIT;
      const _0x3c802b = canPreviewPromptBecomeParam2 && _0x143739 === "advanced";
      let _0x4a0914 = false;
      let _0xf94fb1 = false;
      let _0x2e89b5 = false;
      let _0x34798d = false;
      let _0x35ae2c = false;
      const _0x3a45e8 = previewDrag.dragKind === "input" && _0x143739 === "input";
      const _0x5e4944 = (previewDrag.dragKind === "param" || previewDrag.dragKind === "advanced-param") && (_0x143739 === "params" || _0x143739 === "advanced");
      const _0x5a5c15 = canPreviewComponentBecomePrompt2 && _0x143739 === "prompt" || _0xbec849 || _0x3c802b;
      if (previewDrag.moved && previewDrag.didLiveOrder && !_0x3a45e8 && !_0x5e4944 && !_0x5a5c15) {
        this._restorePreviewLayoutSnapshot(previewDrag.layoutSnapshot);
        _0x4a0914 = true;
        _0xf94fb1 = previewDrag.dragKind === "input";
        _0x2e89b5 = previewDrag.dragKind === "param" || previewDrag.dragKind === "advanced-param";
        _0x34798d = previewDrag.dragKind === "advanced-param";
      }
      if (previewDrag.moved && (previewDrag.dragKind === "param" || previewDrag.dragKind === "advanced-param")) {
        if (_0x143739 === "params" && previewDrag.dragKind === "advanced-param") {
          const _0x29725a = this._movePreviewParamToHome(previewDrag);
          _0x4a0914 = _0x29725a || _0x4a0914;
          _0x2e89b5 = _0x29725a || _0x2e89b5;
          _0x34798d = _0x29725a || _0x34798d;
        } else if (_0x143739 === "advanced" && previewDrag.dragKind === "param") {
          const _0x23a3b1 = this._movePreviewParamToAdvanced(previewDrag);
          _0x4a0914 = _0x23a3b1 || _0x4a0914;
          _0x2e89b5 = _0x23a3b1 || _0x2e89b5;
          _0x34798d = _0x23a3b1 || _0x34798d;
        }
      }
      if (previewDrag.moved && canPreviewComponentBecomePrompt2 && _0x143739 === "prompt") {
        const _0x4d8c0a = this._movePreviewTextParamToPrompt(previewDrag);
        _0x4a0914 = _0x4d8c0a || _0x4a0914;
        _0x35ae2c = _0x4d8c0a || _0x35ae2c;
        _0x2e89b5 = previewDrag.dragKind === "param" || _0x2e89b5;
        _0x34798d = previewDrag.dragKind === "advanced-param" || _0x34798d;
      } else if (previewDrag.moved && canPreviewPromptBecomeParam2) {
        if (_0xbec849) {
          const _0x5500fd = this._movePreviewPromptToParam(previewDrag, "home");
          _0x4a0914 = _0x5500fd || _0x4a0914;
          _0x35ae2c = _0x5500fd || _0x35ae2c;
          _0x2e89b5 = _0x5500fd || _0x2e89b5;
        } else if (_0x3c802b) {
          const _0x40b1a3 = this._movePreviewPromptToParam(previewDrag, "advanced");
          _0x4a0914 = _0x40b1a3 || _0x4a0914;
          _0x35ae2c = _0x40b1a3 || _0x35ae2c;
          _0x34798d = _0x40b1a3 || _0x34798d;
        }
      }
      this._clearPreviewDragState();
      const _0x4377f4 = this._refreshBundleFromComponents({
        renderPreview: false
      });
      if (_0x4a0914 || _0x35ae2c) {
        this._patchPreviewWithoutRebuild(_0x4377f4, {
          renderInputs: _0xf94fb1,
          renderParams: _0x2e89b5,
          renderAdvanced: _0x34798d,
          renderPrompt: _0x35ae2c
        });
        if (_0x1e74d1) {
          this._animatePreviewComponentFromRect(previewDrag.index, _0x1e74d1);
        }
      }
    }
  }
  return new _0x3d53e6();
}
