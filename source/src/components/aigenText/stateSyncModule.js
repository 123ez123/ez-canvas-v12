import { sanitizePromptHtml } from "../../utils/dom.js";
import { clearVirtualizedPromptCommit, isVirtualizedPromptEditorCurrent } from "../../modules/promptPasteVirtualization.js";
import { createReferenceMaskBadgeHtml, getReferenceMaskSignaturePart, hasReferenceMask } from "../../modules/refThumbMaskBadge.js";
import { createReferenceInputThumbnailHtml, resolveReferenceVideoThumbnail } from "../../modules/referenceInputThumbnail.js";
import { resolveEffectiveInputKind } from "../../modules/modelInputPolicy.js";
import { createPromptAttachmentButtonHTML } from "../refAttachmentButton.js";
import { bindRefThumbOrderDrag } from "../../modules/refThumbDragController.js";
import { resolvePromptTextWithTextRefs, resolveTextReferenceContent } from "../../modules/nodePromptShared.js";
import { isTaskTerminal, resolveGenerationButtonMode, shouldShowGenerationBusyUi } from "../../core/generationTaskUiState.js";
import { resetGenerateButtonIdleUi, setGenerateButtonLoadingUi } from "../../modules/previewGenerateButtonUi.js";
import { t } from "../../i18n/index.js";
import { syncTextResultSources } from "./textResultSources.js";
import { applyModelCredentialButtonState, resetModelCredentialButtonState } from "../../modules/modelCredentialUi.js";
export function createAIGenTextNodeStateSyncModule(_0xed943d) {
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
  } = _0xed943d;
  class _0x5239b2 {
    _getStoreStateForRead() {
      if (typeof store.getStateRaw === "function") {
        return store.getStateRaw();
      }
      if (typeof store.getState === "function") {
        return store.getState();
      }
      return {};
    }
    _getEffectiveSubmitPromptText() {
      const _0x377f2f = this._getStoreStateForRead();
      return resolvePromptTextWithTextRefs({
        promptEl: this.promptEl,
        inEdges: typeof store.getIncomingEdges === "function" ? store.getIncomingEdges(this.nodeId) : [],
        nodes: _0x377f2f?.nodes || {}
      });
    }
    _updateSubmitButtonState() {
      if (!this.btnEl) {
        return;
      }
      const _0x10eb63 = this._getEffectiveSubmitPromptText();
      const _data = this._getStoreStateForRead().nodes?.[this.nodeId] || this._data || {};
      const generationButtonMode = resolveGenerationButtonMode(this._isGenerating && _data?.jobStatus !== "error" ? {
        ..._data,
        isGenerating: true,
        jobStatus: _data.jobStatus || "running"
      } : _data, {
        cancellable: _data?.taskCancellable === true
      });
      if (generationButtonMode.busy) {
        setGenerateButtonLoadingUi(this.btnEl, {
          title: t("aigenText.generate"),
          disabled: generationButtonMode.disabled,
          ariaLabel: t("aigenText.generate")
        });
        this.btnEl.disabled = generationButtonMode.disabled;
        this.btnEl.style.cursor = generationButtonMode.cursor;
        return;
      }
      resetGenerateButtonIdleUi(this.btnEl, t("aigenText.generate"));
      resetModelCredentialButtonState(this.btnEl);
      if (!_0x10eb63) {
        this.btnEl.disabled = true;
        this.btnEl.style.cursor = "var(--unavailable-cursor)";
      } else {
        this.btnEl.disabled = false;
        this.btnEl.style.cursor = "";
        applyModelCredentialButtonState(this.btnEl, {
          modelId: _data?.model,
          provider: _data?.provider,
          providerProfileId: _data?.providerProfileId || _data?.rhProviderProfileId
        });
      }
    }
    update(payload) {
      this._data = payload;
      if (shouldShowGenerationBusyUi(payload)) {
        this._isGenerating = true;
        if (this.previewEl && typeof startLoading === "function") {
          startLoading(this.previewEl);
        }
      } else if (isTaskTerminal(payload)) {
        this._isGenerating = false;
        if (this.previewEl && typeof stopLoading === "function") {
          stopLoading(this.previewEl);
        }
      }
      const _0x32c26d = this.outputEl?.classList?.contains?.("is-text-selection-active") === true;
      const _0x5f2237 = this._outputScrollTopDirty === true;
      const _0x4eae9a = String(payload.outputText || "");
      const _0x31c213 = _0x4eae9a !== this._lastRenderedOutputText || JSON.stringify(payload.outputImages || []) !== this._lastRenderedOutputImagesSignature;
      if (!_0x32c26d && !_0x5f2237 && Number.isFinite(payload.outputScrollTop)) {
        this._outputScrollTop = Math.max(0, payload.outputScrollTop);
      }
      const outputEl = this.outputEl && document.activeElement === this.outputEl && this.outputEl.getAttribute?.("contenteditable") === "true";
      if (!outputEl && !_0x32c26d && _0x31c213 && this.outputEl) {
        this._renderOutputText?.(_0x4eae9a);
      }
      if (!_0x32c26d && !outputEl) {
        syncTextResultSources(this);
      }
      if (this.outputEl && document.activeElement !== this.outputEl && !_0x32c26d && !_0x5f2237) {
        this.outputEl.scrollTop = this._outputScrollTop;
      }
      const pickConnectMode = this._getStoreStateForRead().pickConnectMode;
      if (this._placeholderEl) {
        const element_1d4a30 = this._placeholderEl.querySelector(".placeholder-icon-svg");
        if (element_1d4a30) {
          if (pickConnectMode.active && pickConnectMode.sourceNodeId === this.nodeId) {
            element_1d4a30.classList.add("is-pick-connecting");
          } else {
            element_1d4a30.classList.remove("is-pick-connecting");
          }
        }
      }
      const element_8f35db = this.refBarEl?.querySelector(".prompt-attachment-btn");
      if (element_8f35db) {
        const _0x3e4870 = element_8f35db.querySelector(".btn-icon");
        if (_0x3e4870) {
          const active = pickConnectMode.active && pickConnectMode.sourceNodeId === this.nodeId;
          _0x3e4870.style.transition = "opacity 0.2s ease, transform 0.2s ease";
          _0x3e4870.style.opacity = active ? "0" : "";
          _0x3e4870.style.transform = active ? "scale(0.4)" : "";
        }
      }
      if (document.activeElement !== this.promptEl && payload.prompt !== undefined) {
        if (!isVirtualizedPromptEditorCurrent(this, payload.prompt)) {
          const _0x33fbd2 = sanitizePromptHtml(payload.prompt || "");
          if (this.promptEl?.innerHTML !== _0x33fbd2) {
            clearVirtualizedPromptCommit(this);
            this.promptEl.innerHTML = _0x33fbd2;
            _rehydratePromptPills(this);
          }
        }
      }
      this._syncPromptBoxSizeFromData?.(payload);
      this._modelProviderProfileControl?.sync();
      this._runtimeParameterController?.sync?.(payload);
      const _0x268c72 = this.modelWrap?.querySelector(".img-model-label");
      if (_0x268c72 && payload.model) {
        _0x268c72.textContent = getDisplayModelName(payload.model);
      }
      const _0x4ab637 = this._getStoreStateForRead();
      const nodes = _0x4ab637.nodes || {};
      const incomingEdges = store.getIncomingEdges(this.nodeId);
      const _0xb70c25 = (_0x585cd4, _0x37b538) => {
        if (!_0x585cd4) {
          return "0";
        }
        const effectiveInputKind = resolveEffectiveInputKind(_0x585cd4, _0x37b538);
        const _bizRev = _0x585cd4._bizRev ?? "";
        const hasReferenceMask2 = hasReferenceMask(_0x585cd4);
        const _0x2590a5 = !!resolveTextReferenceContent(_0x585cd4);
        const _0x1e0885 = !!_0x585cd4.thumbId || !!_0x585cd4.thumbUrl || !!_0x585cd4.imageUrl || !!_0x585cd4.src || !!_0x585cd4.localPath;
        const isArray = Array.isArray(_0x585cd4.videos) && _0x585cd4.videos.length > 0 || !!_0x585cd4.thumbId || !!_0x585cd4.thumbUrl || !!_0x585cd4.videoUrl || !!_0x585cd4.src || !!_0x585cd4.localPath;
        const _0xece221 = !!_0x585cd4.audioUrl || !!_0x585cd4.src || !!_0x585cd4.localPath;
        if (effectiveInputKind === "text") {
          return "t:" + _bizRev + ":" + (_0x2590a5 ? 1 : 0);
        }
        if (effectiveInputKind === "video") {
          const thumbUrl = resolveReferenceVideoThumbnail(_0x585cd4, _0x37b538).thumbUrl;
          return "v:" + _bizRev + ":" + (isArray ? 1 : 0) + ":" + thumbUrl;
        }
        if (effectiveInputKind === "audio") {
          return "a:" + _bizRev + ":" + (_0xece221 ? 1 : 0);
        }
        return "i:" + _bizRev + ":" + (_0x1e0885 ? 1 : 0) + ":" + (hasReferenceMask2 ? 1 : 0);
      };
      const _0x5a6f3a = [...incomingEdges];
      const _0x52ecb3 = _0x5a6f3a.map(_0x3a2cc1 => _0x3a2cc1.id + ":" + _0x3a2cc1.sourceId + ":" + String(_0x3a2cc1?.refSlot || "") + ":" + String(_0x3a2cc1?.sourceMediaKey || "") + ":" + _0xb70c25(nodes[_0x3a2cc1.sourceId], _0x3a2cc1)).join("|");
      if (_0x52ecb3 !== this._lastEdgeSig) {
        this._lastEdgeSig = _0x52ecb3;
        this._renderRefBar();
      }
      this._updateSubmitButtonState();
    }
    _renderRefBar() {
      if (!this.refBarEl) {
        return;
      }
      const state = store.getState();
      const nodes = state.nodes || {};
      const incomingEdges = store.getIncomingEdges(this.nodeId);
      this._lastInEdgeCount = incomingEdges.length;
      const promptAttachmentButtonHTML = createPromptAttachmentButtonHTML();
      if (incomingEdges.length === 0) {
        const _0x4e5d0f = promptAttachmentButtonHTML;
        if (this._lastRefHTML !== _0x4e5d0f) {
          this._lastRefHTML = _0x4e5d0f;
          this.refBarEl.classList.remove("active");
          this.refBarEl.innerHTML = _0x4e5d0f;
        }
        this._syncBtnIconState();
        return;
      }
      const _0x2c8c12 = {
        text: 0,
        image: 0,
        video: 0,
        audio: 0
      };
      const _0x3f429d = [];
      const _0x15d024 = {};
      incomingEdges.forEach(_0x59826f => {
        const _0x40da84 = nodes[_0x59826f.sourceId];
        if (!_0x40da84) {
          return;
        }
        const effectiveInputKind = resolveEffectiveInputKind(_0x40da84, _0x59826f) || "other";
        _0x2c8c12[effectiveInputKind] = (_0x2c8c12[effectiveInputKind] || 0) + 1;
        const _0x4b6638 = {
          text: t("aigenText.refs.types.text"),
          image: t("aigenText.refs.types.image"),
          video: t("aigenText.refs.types.video"),
          audio: t("aigenText.refs.types.audio"),
          group: t("aigenText.refs.types.group"),
          other: t("aigenText.refs.types.other")
        };
        const _0x1cbad2 = "@" + _0x4b6638[effectiveInputKind] + _0x2c8c12[effectiveInputKind];
        _0x15d024[_0x59826f.sourceId] = _0x1cbad2;
        let _0x59bf74 = "";
        const _0x43373a = String(_0x40da84.src || _0x40da84.imageUrl || _0x40da84.thumbUrl || "").trim();
        if (effectiveInputKind === "image" && _0x43373a) {
          ensureThumbDecoded(_0x43373a);
          _0x59bf74 = createReferenceInputThumbnailHtml({
            kind: "image",
            thumbnailUrl: _0x43373a,
            extraHtml: createReferenceMaskBadgeHtml(_0x40da84)
          });
        } else if (effectiveInputKind === "text") {
          const textReferenceContent = resolveTextReferenceContent(_0x40da84);
          if (!textReferenceContent) {
            return;
          }
          _0x59bf74 = createReferenceInputThumbnailHtml({
            kind: "text"
          });
        } else if (effectiveInputKind === "video") {
          const isArray = Array.isArray(_0x40da84.videos) && _0x40da84.videos.length > 0 || !!_0x40da84.thumbId || !!_0x40da84.thumbUrl || !!_0x40da84.videoUrl || !!_0x40da84.src || !!_0x40da84.localPath;
          if (!isArray) {
            return;
          }
          const thumbUrl = resolveReferenceVideoThumbnail(_0x40da84, _0x59826f).thumbUrl;
          if (thumbUrl) {
            ensureThumbDecoded(thumbUrl);
          }
          _0x59bf74 = createReferenceInputThumbnailHtml({
            kind: "video",
            thumbnailUrl: thumbUrl
          });
        } else if (effectiveInputKind === "audio") {
          const _0x1b1f70 = !!_0x40da84.audioUrl || !!_0x40da84.src || !!_0x40da84.localPath;
          if (!_0x1b1f70) {
            return;
          }
          _0x59bf74 = createReferenceInputThumbnailHtml({
            kind: "audio"
          });
        } else if (effectiveInputKind === "group" || effectiveInputKind === "other") {
          const _0x3965a7 = effectiveInputKind === "group";
          const _0x5eaaf5 = _0x3965a7 ? _0x40da84.color || "var(--indigo)" : "var(--text-muted)";
          const _0x19f359 = (_0x40da84.name || (_0x3965a7 ? t("aigenText.refs.groupShortName") : t("aigenText.refs.nodeShortName"))).substring(0, 2).toUpperCase();
          _0x59bf74 = "<div class=\"ref-thumb-media\" style=\"display:flex;align-items:center;justify-content:center;background:" + _0x5eaaf5 + "33;border:1px solid " + _0x5eaaf5 + "80;box-sizing:border-box;\">\n                    <span style=\"color:" + _0x5eaaf5 + ";font-size:12px;font-weight:bold;letter-spacing:1px;user-select:none;\">" + _0x19f359 + "</span>\n                </div>";
        }
        if (_0x59bf74) {
          _0x3f429d.push({
            edgeId: _0x59826f.id,
            sourceId: _0x59826f.sourceId,
            type: effectiveInputKind,
            label: _0x1cbad2,
            index: _0x3f429d.length,
            sig: effectiveInputKind + "|" + _0x59826f.id + "|" + _0x59826f.sourceId + "|" + _0x59bf74 + "|" + getReferenceMaskSignaturePart(_0x40da84),
            thumbHTML: _0x59bf74
          });
        }
      });
      if (_0x3f429d.length === 0) {
        const _0x4af1ab = promptAttachmentButtonHTML;
        if (this._lastRefHTML !== _0x4af1ab) {
          this._lastRefHTML = _0x4af1ab;
          this.refBarEl.classList.remove("active");
          this.refBarEl.innerHTML = _0x4af1ab;
        }
        this._syncBtnIconState();
        _syncPillLabels(this, _0x15d024);
        return;
      }
      if (this._isDraggingSorting) {
        this._syncBtnIconState();
        _syncPillLabels(this, _0x15d024);
        return;
      }
      this._lastRefHTML = "__has-items__";
      this.refBarEl.classList.add("active");
      let _0x5cb133 = this.refBarEl.querySelector(".prompt-attachment-btn");
      let element_5ecc4b = this.refBarEl.querySelector(".ref-thumb-container");
      if (!_0x5cb133 || !element_5ecc4b) {
        this.refBarEl.innerHTML = promptAttachmentButtonHTML + " <div class=\"ref-thumb-container\"></div>";
        _0x5cb133 = this.refBarEl.querySelector(".prompt-attachment-btn");
        element_5ecc4b = this.refBarEl.querySelector(".ref-thumb-container");
      }
      const map = new Map();
      element_5ecc4b.querySelectorAll(".ref-thumb-wrap").forEach(_0x111ef0 => map.set(String(_0x111ef0?.dataset?.edgeId || ""), _0x111ef0));
      const set = new Set();
      for (const _0x520d66 of _0x3f429d) {
        const _0x2a8768 = String(_0x520d66.edgeId || "");
        if (!_0x2a8768) {
          continue;
        }
        let element_307ec0 = map.get(_0x2a8768);
        if (!element_307ec0) {
          element_307ec0 = document.createElement("div");
          element_307ec0.className = "ref-thumb-wrap";
        }
        element_307ec0.setAttribute("draggable", "true");
        if (element_307ec0.dataset.sig !== _0x520d66.sig) {
          element_307ec0.innerHTML = _0x520d66.thumbHTML + "<button type=\"button\" class=\"ref-thumb-delete\" title=\"" + t("aigenText.refs.removeReference") + "\">&times;</button>";
          element_307ec0.dataset.sig = _0x520d66.sig;
          revealRefThumbMedia(element_307ec0, _0x520d66.sig);
        }
        element_307ec0.dataset.edgeId = _0x2a8768;
        element_307ec0.dataset.sourceId = _0x520d66.sourceId || "";
        element_307ec0.dataset.type = _0x520d66.type || "";
        element_307ec0.dataset.label = _0x520d66.label || "";
        element_307ec0.dataset.index = String(_0x520d66.index ?? "");
        element_5ecc4b.appendChild(element_307ec0);
        set.add(_0x2a8768);
      }
      for (const [_0x1e84ca, _0x50195d] of map.entries()) {
        if (!set.has(_0x1e84ca)) {
          _0x50195d.remove();
        }
      }
      this._bindDragSort(this.refBarEl);
      this._syncBtnIconState();
      _syncPillLabels(this, _0x15d024);
    }
    _syncBtnIconState() {
      const pickConnectMode = store.getState().pickConnectMode;
      const _0x1350de = this.refBarEl?.querySelector(".btn-icon");
      if (!_0x1350de) {
        return;
      }
      if (pickConnectMode && pickConnectMode.active && pickConnectMode.sourceNodeId === this.nodeId) {
        _0x1350de.style.opacity = "0";
        _0x1350de.style.transform = "scale(0.4)";
        _0x1350de.style.transition = "opacity 0.2s ease, transform 0.2s ease";
      } else {
        _0x1350de.style.opacity = "";
        _0x1350de.style.transform = "";
      }
    }
    _bindDragSort(_0x16a427) {
      bindRefThumbOrderDrag({
        owner: this,
        container: _0x16a427,
        store: store,
        nodeId: this.nodeId
      });
    }
  }
  return _0x5239b2.prototype;
}
