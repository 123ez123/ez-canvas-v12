import { sanitizePromptHtml } from "../../utils/dom.js";
import { clearVirtualizedPromptCommit, isVirtualizedPromptEditorCurrent } from "../../modules/promptPasteVirtualization.js";
import { createReferenceInputThumbnailHtml, resolveReferenceVideoThumbnail } from "../../modules/referenceInputThumbnail.js";
import { createReferenceMaskBadgeHtml } from "../../modules/refThumbMaskBadge.js";
import { getAssetInputRefsFromPromptAndNode, isRunningHubWorkflowNode } from "../../modules/nodePromptShared.js";
import { getFixedInputSlotConfigFromManifest } from "../../modules/fixedInputAssetRefs.js";
import { stopPreviewNodeLoading } from "../../modules/previewMode.js";
import { resolveCanvasImageDisplayUrl } from "../../services/canvasMediaLocalService.js";
import { shouldShowGenerationBusyUi } from "../../core/generationTaskUiState.js";
import { getTargetInputPolicy, isRhPersonReplaceWorkflowModel, isInputKindAllowed, resolveEffectiveInputKind } from "../../modules/modelInputPolicy.js";
import { collectRefThumbIds, resolveRefImageCandidateUrls, resolveVersionedRefImageRenderSources } from "./referenceImageSources.js";
import { isDreaminaTerminalGenerationState, isFailureGenerationUiState, isTerminalGenerationUiState, resetGenerateButtonIdleUi } from "./generationUiState.js";
import { bindRefThumbFixedSlotDrag } from "../../modules/refThumbDragController.js";
import { createPromptAttachmentButtonHTML } from "../refAttachmentButton.js";
import { syncAdaptiveImageInputRatio } from "./adaptiveImageInputRatio.js";
import { t } from "../../i18n/index.js";
import { getImageInputGateUploadedUrl, getImageNodeInputGate, getImageNodeRootClass, shouldAlwaysShowImageRefBar } from "./imageNodeManifestPolicies.js";
import { renderManifestFixedImageRefBar } from "./fixedImageRefBar.js";
import { bindImageRefThumbOrderDrag, escapeRefBarHtml, formatRefUploadLabel, syncImageRefBarButtonIcon } from "./refBarUiHelpers.js";
import { syncImageModelTriggerIcon } from "./uiModuleModelHelpers.js";
import { scheduleCurrentRefThumbObjectUrl, syncRefThumbObjectUrlScope } from "./refThumbObjectUrlScope.js";
export { resolveRefImageCandidateUrls, resolveRefImageRenderSources } from "./referenceImageSources.js";
export function createAIGenerateNodeStateSyncModule(_0x4bbc54) {
  const {
    store: store,
    api: api,
    getDisplayModelName: getDisplayModelName,
    _handlePillHover: _handlePillHover,
    _handlePillOut: _handlePillOut,
    _syncEdgesOrderFromPills: _syncEdgesOrderFromPills,
    _syncPillLabels: _syncPillLabels,
    _checkAtTrigger: _checkAtTrigger,
    _populateMentionMenu: _populateMentionMenu,
    _insertMentionPill: _insertMentionPill,
    _handlePillKeyboard: _handlePillKeyboard,
    _rehydratePromptPills: _rehydratePromptPills,
    _handleMentionMenuKeyboard: _handleMentionMenuKeyboard,
    TEXT_TOOLBAR_HTML: TEXT_TOOLBAR_HTML,
    bindTextToolbarEvents: bindTextToolbarEvents,
    IMAGE_TOOLBAR_HTML: IMAGE_TOOLBAR_HTML,
    bindImageToolbarEvents: bindImageToolbarEvents,
    showDevToast: showDevToast,
    getImage: getImage,
    openNodeImagePreview: openNodeImagePreview,
    getPromptPresets: getPromptPresets,
    openCustomPresetsManager: openCustomPresetsManager,
    startLoading: startLoading,
    stopLoading: stopLoading,
    bindRefThumbHoverPreview: bindRefThumbHoverPreview,
    ensureThumbDecoded: ensureThumbDecoded,
    revealRefThumbMedia: revealRefThumbMedia,
    getRefKindByNodeType: getRefKindByNodeType,
    uploadFile: uploadFile,
    ensureConfig: ensureConfig,
    getProviderConfig: getProviderConfig,
    generateId: generateId,
    checkSlashTrigger: checkSlashTrigger,
    handleSlashKeyboardNavigation: handleSlashKeyboardNavigation,
    closeSlashMenu: closeSlashMenu,
    activateMenuKeyboard: activateMenuKeyboard,
    ImageFreeAngleController: ImageFreeAngleController
  } = _0x4bbc54;
  class _0x28b92e {
    _getStoreStateForRead() {
      if (typeof store.getStateRaw === "function") {
        return store.getStateRaw();
      } else {
        return store.getState();
      }
    }
    _syncRefThumbObjectUrlScope(_0x14a400, _0x9134a8) {
      return syncRefThumbObjectUrlScope(this, _0x14a400, _0x9134a8, collectRefThumbIds);
    }
    _scheduleRefThumbObjectUrl(_0x3a73a7) {
      return scheduleCurrentRefThumbObjectUrl(this, _0x3a73a7, {
        store: store,
        getImage: getImage,
        collectRefThumbIds: collectRefThumbIds
      });
    }
    _shouldRenderRefBarNow(_0x3da3c6, _0x818333) {
      const _0xee53ec = Array.isArray(_0x3da3c6?.selectedNodeIds) ? _0x3da3c6.selectedNodeIds : [];
      if (_0xee53ec.includes(this.nodeId)) {
        return true;
      }
      if (_0x818333?.active && _0x818333?.sourceNodeId === this.nodeId) {
        return true;
      }
      return shouldAlwaysShowImageRefBar(this._data?.model);
    }
    update(payload) {
      const _0x19f1e0 = Number(payload?._bizRev);
      const _0x330f86 = Number(this._data?._bizRev);
      if (Number.isFinite(_0x19f1e0) && Number.isFinite(_0x330f86) && _0x19f1e0 < _0x330f86) {
        return;
      }
      const _0x29738c = this._normalizeDreaminaNodeData(payload);
      const model = this._data?.model;
      const rhAnimeRealRefUrl = this._data?.rhAnimeRealRefUrl;
      payload = _0x29738c;
      this._data = payload;
      const _0x16db17 = model !== payload?.model;
      const _0x14039f = rhAnimeRealRefUrl !== payload?.rhAnimeRealRefUrl;
      const shouldShowGenerationBusyUi2 = shouldShowGenerationBusyUi(payload);
      const isTerminalGenerationUiState2 = isTerminalGenerationUiState(payload);
      const isFailureGenerationUiState2 = isFailureGenerationUiState(payload);
      if (shouldShowGenerationBusyUi2) {
        this._isGenerating = true;
        if (this.previewEl && typeof startLoading === "function") {
          startLoading(this.previewEl);
        }
      } else if (isTerminalGenerationUiState2) {
        this._isGenerating = false;
        if (isDreaminaTerminalGenerationState(payload)) {
          this._dreaminaActiveSubmitId = "";
        }
        stopPreviewNodeLoading(this.nodeId);
        if (this.previewEl) {
          stopLoading(this.previewEl);
        }
        resetGenerateButtonIdleUi(this.btnEl);
      }
      if (this._rendererMediaDeferred !== true) {
        this._loadAndDisplayImage();
        this._applyMaskPreview(payload.maskPreviewUrl || payload.maskPreview);
      }
      const _0x33e654 = this._getStoreStateForRead();
      const pickConnectMode = _0x33e654.pickConnectMode || {};
      if (this._placeholderEl) {
        const element_df4e3f = this._placeholderEl.querySelector(".placeholder-icon-svg");
        if (element_df4e3f) {
          if (pickConnectMode.active && pickConnectMode.sourceNodeId === this.nodeId) {
            element_df4e3f.classList.add("is-pick-connecting");
          } else {
            element_df4e3f.classList.remove("is-pick-connecting");
          }
        }
      }
      const _attachBtnIcon = this._attachBtnIcon;
      if (_attachBtnIcon) {
        const active = pickConnectMode.active && pickConnectMode.sourceNodeId === this.nodeId;
        _attachBtnIcon.style.transition = "opacity 0.2s ease, transform 0.2s ease";
        _attachBtnIcon.style.opacity = active ? "0" : "";
        _attachBtnIcon.style.transform = active ? "scale(0.4)" : "";
        _attachBtnIcon.style.pointerEvents = active ? "none" : "";
      }
      if (document.activeElement !== this.promptEl && payload.prompt !== undefined) {
        if (!isVirtualizedPromptEditorCurrent(this, payload.prompt)) {
          const _0x409c4d = sanitizePromptHtml(payload.prompt || "");
          if (this.promptEl.innerHTML !== _0x409c4d) {
            clearVirtualizedPromptCommit(this);
            this.promptEl.innerHTML = _0x409c4d;
            _rehydratePromptPills(this);
          }
        }
      }
      this._syncPromptPlaceholder?.(payload);
      this._syncPromptInputVisibility?.(payload);
      this._syncPromptBoxSizeFromData?.(payload);
      this._generationNodeHelpTip?.sync();
      this._modelProviderProfileControl?.sync();
      const _0x2d5579 = this.modelWrap?.querySelector(".img-model-label");
      if (_0x2d5579 && payload.model) {
        _0x2d5579.textContent = getDisplayModelName(payload.model);
      }
      syncImageModelTriggerIcon(this.modelWrap?.querySelector(".img-model-btn-trigger"), payload);
      this._applyModelParamVisibility(payload);
      const imageNodeRootClass = getImageNodeRootClass(payload.model);
      const isRhPersonReplaceWorkflowModel2 = isRhPersonReplaceWorkflowModel(payload.model);
      if (this._root) {
        this._root.classList.toggle("rh-anime-real-node", imageNodeRootClass === "rh-anime-real-node");
        if (imageNodeRootClass && imageNodeRootClass !== "rh-anime-real-node") {
          this._root.classList.add(imageNodeRootClass);
        }
        if (isRhPersonReplaceWorkflowModel2) {
          this._root.classList.add("rh-person-replace-v3-node");
        } else {
          this._root.classList.remove("rh-person-replace-v3-node");
        }
      }
      const _0x2ce2d8 = this._shouldRenderRefBarNow(_0x33e654, pickConnectMode);
      const incomingEdges = store.getIncomingEdges(this.nodeId);
      const nodes = _0x33e654.nodes || {};
      this._syncRefThumbObjectUrlScope(incomingEdges, nodes);
      syncAdaptiveImageInputRatio(this, {
        store: store,
        nodeId: this.nodeId,
        inEdges: incomingEdges,
        nodes: nodes,
        targetNodeData: nodes?.[this.nodeId] || payload || {}
      });
      if (this._rendererMediaDeferred === true || !_0x2ce2d8) {
        this._renderRefBarPendingWhenVisible = true;
      } else {
        const _0x581836 = [...incomingEdges];
        const _0x21a1b3 = _0x581836.map(_0x45dc13 => {
          const _0x3348cb = nodes[_0x45dc13.sourceId] || null;
          const _0x4048a3 = _0x3348cb && (typeof _0x3348cb._bizRev === "number" || typeof _0x3348cb._bizRev === "string") ? String(_0x3348cb._bizRev) : "";
          const _0x243b54 = _0x3348cb?.thumbId ? String(_0x3348cb.thumbId) : "";
          const _0x664c33 = String(_0x3348cb?.mask || "").trim() ? "m1" : "m0";
          const _0x430e7f = String(_0x45dc13?.refSlot || "");
          const _0x534e2f = String(_0x45dc13?.sourceMediaKey || "");
          return _0x45dc13.id + ":" + _0x45dc13.sourceId + ":" + _0x430e7f + ":" + _0x534e2f + ":" + _0x4048a3 + ":" + _0x243b54 + ":" + _0x664c33;
        }).join("|");
        if (_0x16db17 || _0x14039f || this._renderRefBarPendingWhenVisible || _0x21a1b3 !== this._lastEdgeSig) {
          this._renderRefBarPendingWhenVisible = false;
          this._lastEdgeSig = _0x21a1b3;
          this._renderRefBar();
        }
      }
      if (!isFailureGenerationUiState2) {
        this.resumeGeneration?.();
      }
      this._updateSubmitButtonState();
    }
    async _renderRefBar() {
      if (!this.refBarEl) {
        return;
      }
      if (this._rendererMediaDeferred === true) {
        this._renderRefBarPendingWhenVisible = true;
        return;
      }
      const _0x583f51 = this._getStoreStateForRead();
      const pickConnectMode = _0x583f51?.pickConnectMode || {};
      if (!this._shouldRenderRefBarNow(_0x583f51, pickConnectMode)) {
        this._renderRefBarPendingWhenVisible = true;
        return;
      }
      if (this._renderRefBarLock) {
        this._renderRefBarPending = true;
        return;
      }
      this._renderRefBarLock = true;
      this._renderRefBarPending = false;
      try {
        await this._renderRefBarImpl();
      } finally {
        this._renderRefBarLock = false;
        if (this._renderRefBarPending) {
          this._renderRefBarPending = false;
          this._renderRefBar();
        }
      }
    }
    async _renderRefBarImpl() {
      if (!this.refBarEl) {
        return;
      }
      const _0xc55fb3 = this._getStoreStateForRead();
      const _0x565c2e = Object.values(_0xc55fb3.edges || {});
      const nodes = _0xc55fb3.nodes || {};
      const incomingEdges = store.getIncomingEdges(this.nodeId);
      this._syncRefThumbObjectUrlScope(incomingEdges, nodes);
      const imageNodeInputGate = getImageNodeInputGate(this._data?.model);
      const _0x4384ad = String(imageNodeInputGate.kind || "").trim();
      const _0x122b09 = Number(imageNodeInputGate.max);
      const isRhPersonReplaceWorkflowModel2 = isRhPersonReplaceWorkflowModel(this._data?.model);
      const imageInputGateUploadedUrl = getImageInputGateUploadedUrl(this._data, imageNodeInputGate);
      const _data = nodes?.[this.nodeId] || this._data || {};
      const targetInputPolicy = getTargetInputPolicy(_data);
      const fixedInputSlotConfigFromManifest = getFixedInputSlotConfigFromManifest(_data);
      syncAdaptiveImageInputRatio(this, {
        store: store,
        nodeId: this.nodeId,
        inEdges: incomingEdges,
        nodes: nodes,
        targetNodeData: _data
      });
      const promptAttachmentButtonHTML = createPromptAttachmentButtonHTML({
        stroke: "var(--white-80)"
      });
      const _0xf560ef = () => {
        let element_50d44c = this.refBarEl.querySelector(".prompt-attachment-btn");
        let _0x1a7a16 = this.refBarEl.querySelector(".ref-thumb-container");
        if (!element_50d44c || !_0x1a7a16) {
          this.refBarEl.innerHTML = promptAttachmentButtonHTML + " <div class=\"ref-thumb-container\"></div>";
          element_50d44c = this.refBarEl.querySelector(".prompt-attachment-btn");
          _0x1a7a16 = this.refBarEl.querySelector(".ref-thumb-container");
          this._attachBtnIcon = element_50d44c ? element_50d44c.querySelector(".btn-icon") : null;
        }
        return {
          attachBtn: element_50d44c,
          thumbContainer: _0x1a7a16
        };
      };
      let _0x4f68b1 = [];
      const _0x26c8a5 = {
        text: 0,
        image: 0,
        video: 0,
        audio: 0
      };
      const _0x5a5164 = {};
      for (const _0x4c0815 of incomingEdges) {
        const _0x56cdca = nodes[_0x4c0815.sourceId];
        if (!_0x56cdca) {
          continue;
        }
        const effectiveInputKind = resolveEffectiveInputKind(_0x56cdca, _0x4c0815);
        if (!effectiveInputKind) {
          continue;
        }
        if (!isInputKindAllowed(targetInputPolicy, effectiveInputKind)) {
          continue;
        }
        if (_0x4384ad && effectiveInputKind !== _0x4384ad) {
          continue;
        }
        if (_0x4384ad && Number.isFinite(_0x122b09) && _0x26c8a5[_0x4384ad] >= _0x122b09) {
          continue;
        }
        if (isRhPersonReplaceWorkflowModel2 && effectiveInputKind !== "image") {
          continue;
        }
        if (isRhPersonReplaceWorkflowModel2 && _0x26c8a5.image >= 2) {
          continue;
        }
        _0x26c8a5[effectiveInputKind]++;
        const _0x342148 = {
          text: t("aigenImage.refs.types.text"),
          image: t("aigenImage.refs.types.image"),
          video: t("aigenImage.refs.types.video"),
          audio: t("aigenImage.refs.types.audio")
        };
        const _0x54325d = "@" + _0x342148[effectiveInputKind] + _0x26c8a5[effectiveInputKind];
        _0x5a5164[_0x4c0815.sourceId] = _0x54325d;
        let _0x1f5646 = "";
        let _0x6c29be = "";
        let _0x3ad904 = "";
        let _0x3525de = "";
        if (effectiveInputKind === "image") {
          let _0x4004c7 = "";
          for (const _0x5ed884 of collectRefThumbIds(_0x56cdca)) {
            _0x4004c7 = this._refThumbObjectUrls.get(_0x5ed884) || "";
            if (!_0x4004c7) {
              this._scheduleRefThumbObjectUrl(_0x5ed884);
            }
            if (_0x4004c7) {
              break;
            }
          }
          ({
            thumbSrc: _0x6c29be,
            previewSrc: _0x3ad904,
            mediaIdentityKey: _0x3525de
          } = resolveVersionedRefImageRenderSources(_0x56cdca, _0x4c0815, {
            thumbBlobUrl: _0x4004c7
          }));
        }
        let canvasImageDisplayUrl = resolveCanvasImageDisplayUrl(_0x56cdca);
        if (!canvasImageDisplayUrl && _0x56cdca.thumbId) {
          if (this._refThumbObjectUrls.has(_0x56cdca.thumbId)) {
            canvasImageDisplayUrl = this._refThumbObjectUrls.get(_0x56cdca.thumbId);
          } else {
            this._scheduleRefThumbObjectUrl(_0x56cdca.thumbId);
          }
        }
        if (!canvasImageDisplayUrl) {
          const refImageCandidateUrls = resolveRefImageCandidateUrls(_0x56cdca);
          canvasImageDisplayUrl = refImageCandidateUrls[0] || "";
        }
        if (effectiveInputKind === "image") {
          canvasImageDisplayUrl = _0x6c29be || canvasImageDisplayUrl;
        }
        if (effectiveInputKind === "image" && canvasImageDisplayUrl) {
          ensureThumbDecoded(canvasImageDisplayUrl);
          if (_0x3ad904 && _0x3ad904 !== canvasImageDisplayUrl) {
            ensureThumbDecoded(_0x3ad904);
          }
          _0x1f5646 = createReferenceInputThumbnailHtml({
            kind: "image",
            thumbnailUrl: canvasImageDisplayUrl,
            extraHtml: createReferenceMaskBadgeHtml(_0x56cdca)
          });
        } else if (effectiveInputKind === "text") {
          const _0x2e9b60 = _0x56cdca.type === "ai-text";
          if (_0x2e9b60 && !_0x56cdca.outputText) {
            continue;
          }
          _0x1f5646 = createReferenceInputThumbnailHtml({
            kind: "text"
          });
        } else if (effectiveInputKind === "video") {
          canvasImageDisplayUrl = resolveReferenceVideoThumbnail(_0x56cdca, _0x4c0815).thumbUrl;
          if (canvasImageDisplayUrl) {
            ensureThumbDecoded(canvasImageDisplayUrl);
          }
          _0x1f5646 = createReferenceInputThumbnailHtml({
            kind: "video",
            thumbnailUrl: canvasImageDisplayUrl
          });
        } else if (effectiveInputKind === "audio") {
          _0x1f5646 = createReferenceInputThumbnailHtml({
            kind: "audio"
          });
        }
        if (_0x1f5646) {
          const _0x357c9e = String(_0x56cdca.mask || "").trim() ? "m1" : "m0";
          const _0x164837 = effectiveInputKind + "|" + _0x4c0815.id + "|" + _0x4c0815.sourceId + "|" + (canvasImageDisplayUrl || "") + "|" + (_0x3ad904 || "") + "|" + _0x3525de + "|" + _0x357c9e;
          _0x4f68b1.push({
            key: "edge:" + _0x4c0815.id,
            edgeId: _0x4c0815.id,
            sourceId: _0x4c0815.sourceId,
            refSlot: _0x4c0815.refSlot || "",
            type: effectiveInputKind,
            label: _0x54325d,
            sig: _0x164837,
            thumbHTML: _0x1f5646,
            thumbSrc: _0x6c29be || canvasImageDisplayUrl || "",
            previewSrc: _0x3ad904 || canvasImageDisplayUrl || ""
          });
        }
      }
      if (isInputKindAllowed(targetInputPolicy, "image")) {
        getAssetInputRefsFromPromptAndNode(this.promptEl, {
          nodeData: _data,
          allowedTypes: ["image"],
          dedupe: !isRunningHubWorkflowNode(_data) && !fixedInputSlotConfigFromManifest
        }).forEach((_0x5cb79d, _0x56c102) => {
          const effectiveInputKind = resolveEffectiveInputKind(_0x5cb79d);
          if (effectiveInputKind !== "image" || !isInputKindAllowed(targetInputPolicy, effectiveInputKind)) {
            return;
          }
          const _0x1a80e2 = String(_0x5cb79d.thumbUrl || _0x5cb79d.url || "").trim();
          if (!_0x1a80e2) {
            return;
          }
          ensureThumbDecoded(_0x1a80e2);
          const _0x4cd90d = String(_0x5cb79d.assetId || "");
          const _0x5a03ae = String(_0x5cb79d.itemIndex ?? "");
          const _0x2237c1 = String(_0x5cb79d.assetMentionOccurrence ?? "");
          const _0x365f50 = String(_0x5cb79d.assetRefSource || "prompt");
          const _0x19849e = "asset:" + _0x4cd90d + ":" + _0x5a03ae;
          const _0x136f26 = "asset:" + _0x365f50 + ":" + _0x4cd90d + ":" + _0x5a03ae + ":image:" + _0x56c102;
          _0x4f68b1.push({
            key: _0x136f26,
            edgeId: "",
            sourceId: _0x19849e,
            refSlot: "",
            type: "image",
            label: _0x5cb79d.label || _0x5cb79d.name || t("aigenImage.refs.referenceImage"),
            sig: _0x136f26 + "|" + String(_0x5cb79d.url || "") + "|" + _0x1a80e2,
            thumbHTML: createReferenceInputThumbnailHtml({
              kind: "image",
              thumbnailUrl: _0x1a80e2
            }),
            thumbSrc: _0x1a80e2,
            previewSrc: String(_0x5cb79d.url || _0x1a80e2),
            virtual: true,
            assetId: _0x4cd90d,
            assetIndex: _0x5a03ae,
            assetOccurrence: _0x2237c1,
            assetRefSource: _0x365f50,
            refType: "image"
          });
        });
      }
      if (isRhPersonReplaceWorkflowModel2) {
        const _0x414175 = ["replaceTarget", "replacedImage"];
        const _0x39ada0 = () => {
          const _0x122391 = !!this.refBarEl.querySelector("[data-ref-slot=\"replaceTarget\"]");
          const _0x288bc7 = !!this.refBarEl.querySelector("[data-ref-slot=\"replacedImage\"]");
          let element_2979e2 = this.refBarEl.querySelector(".prompt-attachment-btn");
          let _0x10f396 = this.refBarEl.querySelector(".ref-thumb-container");
          if (!element_2979e2 || !_0x10f396 || !_0x122391 || !_0x288bc7) {
            const _0x56a7fd = t("aigenImage.refs.replaceTarget");
            const _0x549c28 = t("aigenImage.refs.replacedImage");
            this.refBarEl.innerHTML = promptAttachmentButtonHTML + " <div class=\"ref-thumb-container\"><div class=\"ref-thumb-wrap ref-upload-slot\" data-ref-slot=\"replaceTarget\" data-slot=\"replaceTarget\" data-kind=\"image\" draggable=\"false\" title=\"" + escapeRefBarHtml(_0x56a7fd) + "\"><span class=\"ref-upload-label\">" + formatRefUploadLabel(_0x56a7fd) + "</span></div><div class=\"ref-thumb-wrap ref-upload-slot\" data-ref-slot=\"replacedImage\" data-slot=\"replacedImage\" data-kind=\"image\" draggable=\"false\" title=\"" + escapeRefBarHtml(_0x549c28) + "\"><span class=\"ref-upload-label\">" + formatRefUploadLabel(_0x549c28) + "</span></div></div>";
            element_2979e2 = this.refBarEl.querySelector(".prompt-attachment-btn");
            _0x10f396 = this.refBarEl.querySelector(".ref-thumb-container");
            this._attachBtnIcon = element_2979e2 ? element_2979e2.querySelector(".btn-icon") : null;
          }
          const _0xb3b3f5 = this.refBarEl.querySelector("[data-ref-slot=\"replaceTarget\"]");
          const _0x1c4132 = this.refBarEl.querySelector("[data-ref-slot=\"replacedImage\"]");
          return {
            targetEl: _0xb3b3f5,
            sourceEl: _0x1c4132,
            container: _0x10f396
          };
        };
        const {
          targetEl: targetEl,
          sourceEl: sourceEl,
          container: container
        } = _0x39ada0();
        targetEl.style.order = String(fixedInputSlotConfigFromManifest.slotById.replaceTarget.displayOrder);
        sourceEl.style.order = String(fixedInputSlotConfigFromManifest.slotById.replacedImage.displayOrder);
        this._lastRefHTML = "__rh-person-replace-v3__";
        this.refBarEl.classList.add("active");
        const _0x2d83ec = _0x306878 => String(_0x306878?.key || _0x306878?.edgeId || "");
        const set = new Set();
        const map = new Map();
        const _0x5e1f41 = [{
          key: _0x414175[0],
          el: targetEl,
          title: t("aigenImage.refs.replaceTarget"),
          emptyHtml: formatRefUploadLabel(t("aigenImage.refs.replaceTarget"))
        }, {
          key: _0x414175[1],
          el: sourceEl,
          title: t("aigenImage.refs.replacedImage"),
          emptyHtml: formatRefUploadLabel(t("aigenImage.refs.replacedImage"))
        }];
        for (const _0x48e6dc of _0x4f68b1) {
          const _0x405008 = _0x2d83ec(_0x48e6dc);
          if (!_0x405008 || set.has(_0x405008)) {
            continue;
          }
          const _0x2784d4 = String(_0x48e6dc.refSlot || "");
          if (!_0x414175.includes(_0x2784d4)) {
            continue;
          }
          if (map.has(_0x2784d4)) {
            continue;
          }
          map.set(_0x2784d4, _0x48e6dc);
          set.add(_0x405008);
        }
        for (const _0x3d77f6 of _0x4f68b1) {
          const _0x3a8f91 = _0x2d83ec(_0x3d77f6);
          if (!_0x3a8f91 || set.has(_0x3a8f91)) {
            continue;
          }
          for (const _0x56c495 of _0x414175) {
            if (!map.has(_0x56c495)) {
              map.set(_0x56c495, _0x3d77f6);
              set.add(_0x3a8f91);
              break;
            }
          }
        }
        const _0x2a98a1 = (_0x1a2fe6, _0x3a497c, _0x4df237) => {
          const element = document.createElement("div");
          element.className = "ref-thumb-wrap ref-upload-slot";
          element.dataset.refSlot = _0x1a2fe6;
          element.dataset.slot = _0x1a2fe6;
          element.dataset.kind = "image";
          element.title = _0x3a497c;
          element.setAttribute("draggable", "false");
          element.innerHTML = "<span class=\"ref-upload-label\">" + _0x4df237 + "</span>";
          return element;
        };
        const _0x431a21 = (_0x5cb3e3, _0x505da9, _0x47238f) => {
          const element = document.createElement("div");
          element.className = "ref-thumb-wrap" + (_0x47238f.virtual ? " ref-thumb-wrap--asset" : "");
          element.dataset.refSlot = _0x5cb3e3;
          element.dataset.slot = _0x5cb3e3;
          element.dataset.kind = "image";
          element.title = _0x505da9;
          element.setAttribute("draggable", _0x47238f.virtual ? "false" : "true");
          return element;
        };
        for (const _0x452df6 of _0x5e1f41) {
          const _0x402233 = map.get(_0x452df6.key) || null;
          let el = _0x452df6.el;
          if (!el) {
            continue;
          }
          if (_0x402233 && el.classList?.contains?.("ref-upload-slot")) {
            const _0x4e3d38 = _0x431a21(_0x452df6.key, _0x452df6.title, _0x402233);
            el.replaceWith(_0x4e3d38);
            el = _0x4e3d38;
            _0x452df6.el = _0x4e3d38;
          } else if (!_0x402233 && !el.classList?.contains?.("ref-upload-slot")) {
            const _0x193b4f = _0x2a98a1(_0x452df6.key, _0x452df6.title, _0x452df6.emptyHtml);
            el.replaceWith(_0x193b4f);
            el = _0x193b4f;
            _0x452df6.el = _0x193b4f;
          }
          el.dataset.refSlot = _0x452df6.key;
          el.dataset.slot = _0x452df6.key;
          el.dataset.kind = "image";
          el.title = _0x452df6.title;
          if (_0x402233) {
            el.className = "ref-thumb-wrap" + (_0x402233.virtual ? " ref-thumb-wrap--asset" : "");
            el.classList?.remove?.("ref-upload-slot");
            el.setAttribute("draggable", _0x402233.virtual ? "false" : "true");
            el.dataset.refKey = _0x2d83ec(_0x402233);
            el.dataset.edgeId = _0x402233.edgeId || "";
            el.dataset.sourceId = _0x402233.sourceId || "";
            el.dataset.refOrigin = _0x402233.virtual ? "asset" : "node";
            if (_0x402233.virtual) {
              el.dataset.assetId = _0x402233.assetId || "";
              el.dataset.assetIndex = _0x402233.assetIndex || "";
              el.dataset.assetOccurrence = _0x402233.assetOccurrence || "";
              el.dataset.assetRefSource = _0x402233.assetRefSource || "prompt";
              el.dataset.refType = _0x402233.refType || _0x402233.type || "";
            } else {
              delete el.dataset.assetId;
              delete el.dataset.assetIndex;
              delete el.dataset.assetOccurrence;
              delete el.dataset.assetRefSource;
              delete el.dataset.refType;
            }
            if (el.dataset.sig !== _0x402233.sig) {
              el.innerHTML = _0x402233.thumbHTML + "<button type=\"button\" class=\"ref-thumb-delete\" title=\"" + t("aigenImage.refs.removeReference") + "\">&times;</button>";
              el.dataset.sig = _0x402233.sig;
              revealRefThumbMedia(el, _0x402233.sig);
            }
            if (_0x402233.thumbSrc) {
              el.dataset.thumbSrc = _0x402233.thumbSrc;
            } else {
              delete el.dataset.thumbSrc;
            }
            if (_0x402233.previewSrc) {
              el.dataset.previewSrc = _0x402233.previewSrc;
            } else {
              delete el.dataset.previewSrc;
            }
          } else {
            el.className = "ref-thumb-wrap ref-upload-slot";
            el.setAttribute("draggable", "false");
            if (el.dataset.refKey) {
              delete el.dataset.refKey;
            }
            if (el.dataset.edgeId) {
              delete el.dataset.edgeId;
            }
            if (el.dataset.sourceId) {
              delete el.dataset.sourceId;
            }
            if (el.dataset.refOrigin) {
              delete el.dataset.refOrigin;
            }
            if (el.dataset.assetId) {
              delete el.dataset.assetId;
            }
            if (el.dataset.assetIndex) {
              delete el.dataset.assetIndex;
            }
            if (el.dataset.assetOccurrence) {
              delete el.dataset.assetOccurrence;
            }
            if (el.dataset.assetRefSource) {
              delete el.dataset.assetRefSource;
            }
            if (el.dataset.refType) {
              delete el.dataset.refType;
            }
            if (el.dataset.sig) {
              delete el.dataset.sig;
            }
            if (el.dataset.thumbSrc) {
              delete el.dataset.thumbSrc;
            }
            if (el.dataset.previewSrc) {
              delete el.dataset.previewSrc;
            }
            const _0x9b2a18 = "<span class=\"ref-upload-label\">" + _0x452df6.emptyHtml + "</span>";
            if (el.innerHTML !== _0x9b2a18) {
              el.innerHTML = _0x9b2a18;
            }
          }
        }
        bindRefThumbFixedSlotDrag({
          owner: this,
          container: container,
          store: store,
          nodeId: this.nodeId,
          acceptMap: {
            replaceTarget: "image",
            replacedImage: "image"
          }
        });
        this._syncBtnIconState();
        _syncPillLabels(this, {});
        return;
      }
      if (fixedInputSlotConfigFromManifest && renderManifestFixedImageRefBar({
        owner: this,
        refBarEl: this.refBarEl,
        promptEl: this.promptEl,
        attachBtnHTML: promptAttachmentButtonHTML,
        fixedInputConfig: fixedInputSlotConfigFromManifest,
        items: _0x4f68b1,
        targetNodeData: _data,
        sourceIdToLabel: _0x5a5164,
        store: store,
        nodeId: this.nodeId,
        ensureThumbDecoded: ensureThumbDecoded,
        revealRefThumbMedia: revealRefThumbMedia,
        syncPillLabels: _syncPillLabels
      })) {
        return;
      }
      if (this._isDraggingSorting) {
        this._syncBtnIconState();
        _syncPillLabels(this, _0x5a5164);
        return;
      }
      if (_0x4f68b1.length > 0) {
        this.refBarEl.classList.add("active");
        this.refBarEl.classList.remove("rh-v5-refbar");
        const _lastRefHTML = this._lastRefHTML;
        this._lastRefHTML = "__has-items__";
        const {
          thumbContainer: thumbContainer
        } = _0xf560ef();
        if (String(_lastRefHTML || "").startsWith("__rh-")) {
          thumbContainer.querySelectorAll(".ref-thumb-wrap").forEach(_0x128def => _0x128def.remove());
        }
        thumbContainer.querySelectorAll(".ref-upload-slot").forEach(_0x3a0bf0 => _0x3a0bf0.remove());
        thumbContainer.querySelectorAll(".ref-thumb-wrap").forEach(_0x31a967 => {
          const _0x5bc665 = String(_0x31a967?.dataset?.refKey || "").trim() || (String(_0x31a967?.dataset?.edgeId || "").trim() ? "edge:" + String(_0x31a967.dataset.edgeId).trim() : "");
          if (!_0x5bc665) {
            _0x31a967.remove();
          }
        });
        const map = new Map();
        thumbContainer.querySelectorAll(".ref-thumb-wrap").forEach(_0xc7878d => {
          const _0x224e01 = String(_0xc7878d?.dataset?.edgeId || "").trim();
          const _0x1a9d7f = String(_0xc7878d?.dataset?.refKey || "").trim() || (_0x224e01 ? "edge:" + _0x224e01 : "");
          if (!_0x1a9d7f) {
            return;
          }
          map.set(_0x1a9d7f, _0xc7878d);
        });
        const set = new Set();
        for (let _0x1506fd = 0; _0x1506fd < _0x4f68b1.length; _0x1506fd++) {
          const _0x423f70 = _0x4f68b1[_0x1506fd];
          const _0x30b63d = String(_0x423f70.key || _0x423f70.edgeId || "");
          if (!_0x30b63d) {
            continue;
          }
          let element_363214 = map.get(_0x30b63d);
          if (!element_363214) {
            element_363214 = document.createElement("div");
            element_363214.className = "ref-thumb-wrap" + (_0x423f70.virtual ? " ref-thumb-wrap--asset" : "");
          }
          element_363214.setAttribute("draggable", _0x423f70.virtual ? "false" : "true");
          if (element_363214.dataset.sig !== _0x423f70.sig) {
            element_363214.innerHTML = _0x423f70.thumbHTML + "<button type=\"button\" class=\"ref-thumb-delete\" title=\"" + t("aigenImage.refs.removeReference") + "\">&times;</button>";
            element_363214.dataset.sig = _0x423f70.sig;
            revealRefThumbMedia(element_363214, _0x423f70.sig);
          }
          element_363214.dataset.refKey = _0x30b63d;
          element_363214.dataset.edgeId = _0x423f70.edgeId || "";
          element_363214.dataset.sourceId = _0x423f70.sourceId;
          element_363214.dataset.refOrigin = _0x423f70.virtual ? "asset" : "node";
          if (_0x423f70.virtual) {
            element_363214.dataset.assetId = _0x423f70.assetId || "";
            element_363214.dataset.assetIndex = _0x423f70.assetIndex || "";
            element_363214.dataset.assetOccurrence = _0x423f70.assetOccurrence || "";
            element_363214.dataset.assetRefSource = _0x423f70.assetRefSource || "prompt";
            element_363214.dataset.refType = _0x423f70.refType || _0x423f70.type || "";
          } else {
            delete element_363214.dataset.assetId;
            delete element_363214.dataset.assetIndex;
            delete element_363214.dataset.assetOccurrence;
            delete element_363214.dataset.assetRefSource;
            delete element_363214.dataset.refType;
          }
          element_363214.dataset.type = _0x423f70.type;
          element_363214.dataset.label = _0x423f70.label;
          element_363214.dataset.index = String(_0x1506fd);
          if (_0x423f70.thumbSrc) {
            element_363214.dataset.thumbSrc = _0x423f70.thumbSrc;
          } else {
            delete element_363214.dataset.thumbSrc;
          }
          if (_0x423f70.previewSrc) {
            element_363214.dataset.previewSrc = _0x423f70.previewSrc;
          } else {
            delete element_363214.dataset.previewSrc;
          }
          thumbContainer.appendChild(element_363214);
          set.add(_0x30b63d);
        }
        for (const [_0x14bf2c, _0x2805f8] of map.entries()) {
          if (!set.has(_0x14bf2c)) {
            _0x2805f8.remove();
          }
        }
        this._bindDragSort(this.refBarEl);
      } else if (_0x4384ad === "image") {
        this.refBarEl.classList.remove("rh-v5-refbar");
        const _0x452647 = t("aigenImage.refs.uploadReference");
        const _0x32f17e = promptAttachmentButtonHTML + " <div class=\"ref-thumb-container\">" + (imageInputGateUploadedUrl ? "<div class=\"ref-thumb-wrap ref-upload-slot\" data-ref-src=\"upload\">" + createReferenceInputThumbnailHtml({
          kind: "image",
          thumbnailUrl: imageInputGateUploadedUrl
        }) + "<button type=\"button\" class=\"ref-upload-delete\" title=\"" + t("aigenImage.refs.removeReference") + "\">&times;</button></div>" : "<button type=\"button\" class=\"ref-thumb-wrap ref-upload-slot\" title=\"" + escapeRefBarHtml(_0x452647) + "\"><span class=\"ref-upload-label\">" + formatRefUploadLabel(_0x452647) + "</span></button>") + "</div>";
        if (this._lastRefHTML !== _0x32f17e) {
          this._lastRefHTML = _0x32f17e;
          this.refBarEl.classList.add("active");
          this.refBarEl.innerHTML = _0x32f17e;
          const element_188193 = this.refBarEl.querySelector(".prompt-attachment-btn");
          this._attachBtnIcon = element_188193 ? element_188193.querySelector(".btn-icon") : null;
        }
      } else {
        this.refBarEl.classList.remove("active");
        this.refBarEl.classList.remove("rh-v5-refbar");
        this._lastRefHTML = "__empty__";
        const {
          thumbContainer: thumbContainer
        } = _0xf560ef();
        thumbContainer.querySelectorAll(".ref-thumb-wrap").forEach(_0x4844b1 => _0x4844b1.remove());
      }
      this._syncBtnIconState();
      _syncPillLabels(this, _0x5a5164);
    }
    _syncBtnIconState() {
      syncImageRefBarButtonIcon({
        refBarEl: this.refBarEl,
        pickMode: this._getStoreStateForRead().pickConnectMode,
        nodeId: this.nodeId
      });
    }
    _bindDragSort(_0x5cdfa9) {
      bindImageRefThumbOrderDrag({
        owner: this,
        refBar: _0x5cdfa9,
        store: store,
        nodeId: this.nodeId
      });
    }
  }
  return _0x28b92e.prototype;
}
