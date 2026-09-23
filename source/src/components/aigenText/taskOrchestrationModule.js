import { appendAssetMentionToPrompt, getPromptInputSubmitLabelFromPillNode, insertPresetPromptIntoEditor, previewPresetPromptInEditor, resolveTextReferenceContent, shouldUsePromptPreviewForPreset } from "../../modules/nodePromptShared.js";
import { resolvePromptPresetTemplate } from "../../modules/promptPresetTemplate.js";
import { isPreviewModeEnabled, isPreviewNodeLoading, startPreviewNodeLoading } from "../../modules/previewMode.js";
import { createPreviewGenerateButtonCallbacks } from "../../modules/previewGenerateButtonUi.js";
import { resolveGenerationInputImageUrl } from "../../services/imageReferenceUrlService.js";
import { submitTask } from "../../core/generationTaskRuntime.js";
import { localPathToUrl } from "../../utils/localMediaPath.js";
import { isModelApiModel, resolveModelExecution, resolveModelProvider } from "../../manifests/index.js";
import { showProviderApiKeyMissingToastForError } from "../../modules/providerApiKeyMissingToast.js";
import { guardModelGenerationCredentials } from "../../modules/modelCredentialUi.js";
import { buildTextGenerationFailurePatch, buildTextGenerationResultPatch, isTextGenerationTimeoutError } from "./textGenerationResultRenderer.js";
import { t } from "../../i18n/index.js";
import { resolveModelGenerationProviderProfileId } from "../../modules/modelProviderProfileSelection.js";
function toLocalPathUrl(_0x1cc787) {
  return localPathToUrl(_0x1cc787);
}
function pickResultItem(_0x44664a, _0x3de24d) {
  if (!Array.isArray(_0x44664a) || _0x44664a.length === 0) {
    return null;
  }
  const _0x3a4ea6 = Number(_0x3de24d);
  const _0x2497cc = Number.isFinite(_0x3a4ea6) ? Math.max(0, Math.trunc(_0x3a4ea6)) : 0;
  return _0x44664a[Math.min(_0x2497cc, _0x44664a.length - 1)] || null;
}
function resolveImageRefUrl(_0x4289f0) {
  return resolveGenerationInputImageUrl(_0x4289f0);
}
function resolveVideoRefUrl(_0xacc06e) {
  const resultItem = pickResultItem(_0xacc06e?.videos, _0xacc06e?.mainVideoIndex);
  return [String(resultItem?.videoUrl || "").trim(), String(resultItem?.url || "").trim(), String(resultItem?.src || "").trim(), toLocalPathUrl(resultItem?.localPath), String(_0xacc06e?.videoUrl || "").trim(), String(_0xacc06e?.src || "").trim(), toLocalPathUrl(_0xacc06e?.localPath), String(_0xacc06e?.thumbUrl || "").trim(), String(_0xacc06e?.imageUrl || "").trim(), String(resultItem?.thumbUrl || "").trim(), toLocalPathUrl(resultItem?.thumbLocalPath), String(resultItem?.poster || "").trim()].find(Boolean) || "";
}
function resolveAudioRefUrl(_0x83c5cb) {
  const resultItem = pickResultItem(_0x83c5cb?.audios, _0x83c5cb?.mainAudioIndex);
  return [String(resultItem?.audioUrl || "").trim(), String(resultItem?.url || "").trim(), String(resultItem?.src || "").trim(), toLocalPathUrl(resultItem?.localPath), String(_0x83c5cb?.audioUrl || "").trim(), String(_0x83c5cb?.src || "").trim(), toLocalPathUrl(_0x83c5cb?.localPath)].find(Boolean) || "";
}
const REFERENCE_LABEL_ALIASES = Object.freeze({
  text: Object.freeze(["文本", "Text"]),
  image: Object.freeze(["图片", "Image"]),
  video: Object.freeze(["视频", "Video"]),
  audio: Object.freeze(["音频", "Audio"]),
  other: Object.freeze(["节点", "Node"])
});
function getReferenceTypeLabel(_0x28dc33) {
  const _0xc1984c = {
    text: t("aigenText.refs.types.text"),
    image: t("aigenText.refs.types.image"),
    video: t("aigenText.refs.types.video"),
    audio: t("aigenText.refs.types.audio"),
    other: t("aigenText.refs.types.other")
  };
  return _0xc1984c[_0x28dc33] || _0xc1984c.other;
}
function buildReferenceLabelAliases(_0x41136f, _0x3b08f5) {
  const _0x5e30ff = ["@" + getReferenceTypeLabel(_0x41136f) + _0x3b08f5, ...(REFERENCE_LABEL_ALIASES[_0x41136f] || []).map(_0x1ff43a => "@" + _0x1ff43a + _0x3b08f5)];
  return Array.from(new Set(_0x5e30ff));
}
function isRunningHubImageToTextModel(_0x2546bb, _0x3b52a4) {
  return _0x3b52a4 === "runninghub" && isModelApiModel(_0x2546bb, _0x3b52a4) && String(_0x2546bb || "").endsWith("/image-to-text");
}
export function createAIGenTextNodeTaskOrchestrationModule(_0x554ecd) {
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
  } = _0x554ecd;
  class _0x3df77b {
    async _buildPayload(_0x16848d = null) {
      const state = store.getState();
      const incomingEdges = store.getIncomingEdges(this.nodeId);
      const nodes = state.nodes || {};
      const _0x2a5052 = {
        text: [],
        image: [],
        video: [],
        audio: []
      };
      const _0x84d1d1 = {
        text: 0,
        image: 0,
        video: 0,
        audio: 0
      };
      incomingEdges.forEach(_0x557b72 => {
        const _0x1c81cf = nodes[_0x557b72.sourceId];
        if (!_0x1c81cf) {
          return;
        }
        let _0x47609b = "";
        const type = _0x1c81cf.type || "";
        if (type === "text" || type === "source-text" || type === "ai-text") {
          _0x47609b = "text";
        } else if (type === "source-image" || type === "ai-image") {
          _0x47609b = "image";
        } else if (type === "source-video" || type === "video" || type === "ai-video") {
          _0x47609b = "video";
        } else if (type === "source-audio" || type === "audio" || type === "ai-audio") {
          _0x47609b = "audio";
        } else {
          _0x47609b = "other";
        }
        let _0x2911cc = "";
        let _0x45fb62 = "";
        if (_0x47609b === "text") {
          _0x2911cc = resolveTextReferenceContent(_0x1c81cf);
        } else if (_0x47609b === "image") {
          _0x45fb62 = resolveImageRefUrl(_0x1c81cf);
          if (!_0x45fb62) {
            return;
          }
        } else if (_0x47609b === "video") {
          _0x45fb62 = resolveVideoRefUrl(_0x1c81cf);
          if (!_0x45fb62) {
            return;
          }
        } else if (_0x47609b === "audio") {
          _0x45fb62 = resolveAudioRefUrl(_0x1c81cf);
          if (!_0x45fb62) {
            return;
          }
        } else {
          _0x45fb62 = String(_0x1c81cf.src || _0x1c81cf.imageUrl || "").trim();
          if (!_0x45fb62) {
            return;
          }
        }
        _0x84d1d1[_0x47609b]++;
        const referenceLabelAliases = buildReferenceLabelAliases(_0x47609b, _0x84d1d1[_0x47609b]);
        const _0x17de3b = referenceLabelAliases[0];
        _0x2a5052[_0x47609b].push({
          label: _0x17de3b,
          labels: referenceLabelAliases,
          content: _0x2911cc,
          url: _0x45fb62,
          used: false,
          type: _0x47609b,
          sourceId: String(_0x557b72.sourceId || "")
        });
      });
      const _0x55cd15 = [..._0x2a5052.text, ..._0x2a5052.image, ..._0x2a5052.video, ..._0x2a5052.audio];
      const _0x45514a = {};
      const _0x5a398a = {};
      _0x55cd15.forEach(_0x3596a4 => {
        (_0x3596a4.labels || [_0x3596a4.label]).forEach(_0x4c1f14 => {
          _0x45514a[_0x4c1f14.replace(/\s+/g, "")] = _0x3596a4;
        });
        if (_0x3596a4.sourceId) {
          _0x5a398a[_0x3596a4.sourceId] = _0x3596a4;
        }
      });
      let _0xfdb8be = [];
      let _0x56caa3 = [];
      let _0x936391 = [];
      let _0x193807 = [];
      const _0x5b6827 = [];
      const _0x41b440 = {
        image: 0,
        video: 0,
        audio: 0
      };
      const _0x138eca = _0x54f0b9 => {
        if (!_0x54f0b9?.url) {
          return;
        }
        if (!_0xfdb8be.includes(_0x54f0b9.url)) {
          _0xfdb8be.push(_0x54f0b9.url);
        }
        if (_0x54f0b9.type === "image" && !_0x56caa3.includes(_0x54f0b9.url)) {
          _0x56caa3.push(_0x54f0b9.url);
        }
        if (_0x54f0b9.type === "video" && !_0x936391.includes(_0x54f0b9.url)) {
          _0x936391.push(_0x54f0b9.url);
        }
        if (_0x54f0b9.type === "audio" && !_0x193807.includes(_0x54f0b9.url)) {
          _0x193807.push(_0x54f0b9.url);
        }
      };
      const _0x478909 = _0x453715 => {
        let _0x429a1a = "";
        const _0x3d603b = _0x15e209 => {
          for (const element_348277 of _0x15e209.childNodes) {
            if (element_348277.nodeType === Node.TEXT_NODE) {
              _0x429a1a += element_348277.textContent;
            } else if (element_348277.nodeType === Node.ELEMENT_NODE) {
              if (element_348277.classList.contains("ref-pill")) {
                const nodeId = element_348277.dataset.nodeId || "";
                const label = element_348277.dataset.label || element_348277.textContent.trim();
                const _0x52968e = [];
                if (appendAssetMentionToPrompt({
                  domNode: element_348277,
                  rawLabel: label,
                  promptParts: _0x52968e,
                  inputRefs: _0x5b6827,
                  mediaCounts: _0x41b440
                })) {
                  _0x429a1a += _0x52968e.join("");
                  _0x5b6827.forEach(_0x138eca);
                  continue;
                }
                const promptInputSubmitLabelFromPillNode = getPromptInputSubmitLabelFromPillNode(element_348277, label) || label;
                const _0x1e0417 = promptInputSubmitLabelFromPillNode.replace(/\s+/g, "");
                const _0xf5cfda = nodeId && _0x5a398a[nodeId] || _0x45514a[_0x1e0417];
                const promptInputSubmitLabelFromPillNode2 = getPromptInputSubmitLabelFromPillNode(element_348277, _0xf5cfda?.label || promptInputSubmitLabelFromPillNode) || promptInputSubmitLabelFromPillNode;
                if (_0xf5cfda) {
                  _0xf5cfda.used = true;
                  if (_0xf5cfda.content) {
                    _0x429a1a += " " + _0xf5cfda.content + " ";
                  } else if (_0xf5cfda.url) {
                    _0x429a1a += " " + promptInputSubmitLabelFromPillNode2 + " ";
                    _0x138eca(_0xf5cfda);
                  }
                } else {
                  _0x429a1a += " " + promptInputSubmitLabelFromPillNode2 + " ";
                }
              } else if (element_348277.tagName === "BR") {
                _0x429a1a += "\n";
              } else {
                _0x3d603b(element_348277);
              }
            }
          }
        };
        if (!_0x453715) {
          return "";
        }
        _0x3d603b(_0x453715);
        let _0x39d849 = _0x429a1a.replace(/[\s\u00A0]+/g, " ").trim();
        if (_0x16848d) {
          _0x39d849 = resolvePromptPresetTemplate(_0x16848d, _0x39d849);
        } else {
          _0x39d849 = _0x39d849 || "";
        }
        return _0x39d849;
      };
      let _0xf1281f = _0x478909(this.promptEl);
      const _0x5c0a43 = _0x55cd15.flatMap(_0x4afd33 => (_0x4afd33.labels || [_0x4afd33.label]).map(_0x3c21cb => ({
        ref: _0x4afd33,
        label: _0x3c21cb
      }))).sort((_0x12c9f0, _0x5c66f5) => _0x5c66f5.label.length - _0x12c9f0.label.length);
      _0x5c0a43.forEach(({
        ref: _0xc6c572,
        label: _0x5997ee
      }) => {
        if (!_0xc6c572.used) {
          const regExp = new RegExp(_0x5997ee.replace(/[.*+?^${}()|[\]\\]/g, "\\$&").replace(/\s+/g, "[\\s\\u00A0]*"), "g");
          if (regExp.test(_0xf1281f)) {
            _0xc6c572.used = true;
            if (_0xc6c572.content) {
              _0xf1281f = _0xf1281f.replace(regExp, " " + _0xc6c572.content + " ");
            } else if (_0xc6c572.url) {
              _0xf1281f = _0xf1281f.replace(regExp, " " + _0x5997ee.trim() + " ");
              _0x138eca(_0xc6c572);
            }
          }
        }
      });
      let _0x370c7f = "";
      _0x2a5052.text.forEach(_0x20e695 => {
        if (!_0x20e695.used && _0x20e695.content) {
          _0x370c7f += _0x20e695.content + "\n";
          _0x20e695.used = true;
        }
      });
      if (_0x370c7f) {
        _0xf1281f = _0x370c7f + _0xf1281f;
      }
      _0x55cd15.forEach(_0x1d1f70 => {
        if (!_0x1d1f70.used && _0x1d1f70.url && !_0xfdb8be.includes(_0x1d1f70.url)) {
          _0x138eca(_0x1d1f70);
        }
      });
      if (!_0xf1281f) {
        window.showToast?.(t("aigenText.task.promptRequired"), "warn");
        return null;
      }
      const customTextModels = getCustomTextModels();
      const model = this._data.model || "apimart/kimi-k2-instruct";
      const modelProvider = resolveModelProvider(model, "", {
        allowProviderHint: false
      });
      let provider = this._data.provider;
      if (customTextModels.includes(model)) {
        provider = "custom";
      } else if (modelProvider) {
        provider = modelProvider;
      } else if (!provider) {
        provider = (model.startsWith("gemini") || model.startsWith("gpt") || model.startsWith("claude")) && !model.includes("/") ? "grsai" : "openai";
      }
      if (isRunningHubImageToTextModel(model, provider) && _0x56caa3.length === 0) {
        window.showToast?.(t("aigenText.task.imageReferenceRequired"), "warn");
        return null;
      }
      const _data = nodes?.[this.nodeId] || this._data || {};
      const providerProfileId = _data?.providerProfileId || this._data?.providerProfileId;
      const modelGenerationProviderProfileId = resolveModelGenerationProviderProfileId(model, provider, providerProfileId);
      return {
        prompt: _0xf1281f,
        inputUrls: _0xfdb8be,
        inputImageUrls: _0x56caa3,
        inputVideoUrls: _0x936391,
        inputAudioUrls: _0x193807,
        model: model,
        provider: provider,
        ...(modelGenerationProviderProfileId ? {
          providerProfileId: modelGenerationProviderProfileId
        } : {}),
        generationParams: _data?.generationParams && typeof _data.generationParams === "object" && !Array.isArray(_data.generationParams) ? {
          ..._data.generationParams
        } : {},
        nodeId: this.nodeId
      };
    }
    _getPreviewGenerateButtonLoadingOptions() {
      return createPreviewGenerateButtonCallbacks(this, t("aigenText.generate"));
    }
    async runGeneration(_0xfc5d50 = {}) {
      return this._onGenerate(null, _0xfc5d50);
    }
    cancelGeneration() {
      return {
        ok: false,
        status: "not-cancellable",
        message: "Text generation is not cancellable yet."
      };
    }
    getGenerationStatus() {
      const _data = store.getState?.()?.nodes?.[this.nodeId] || this._data || {};
      const _0x475ab4 = String(_data.jobStatus || _data.textJobStatus || (this._isGenerating ? "running" : "idle"));
      return {
        nodeId: this.nodeId,
        jobStatus: _0x475ab4,
        isGenerating: this._isGenerating === true || _0x475ab4 === "running" || _0x475ab4 === "pending",
        taskId: String(_data.taskId || _data.asyncTaskId || ""),
        cancellable: false,
        resumable: false
      };
    }
    async _onGenerate(_0x4ec5cb = null, _0x2500af = {}) {
      if (this._isGenerating) {
        return;
      }
      if (_0x2500af?.insertPrompt === true) {
        insertPresetPromptIntoEditor({
          storeApi: store,
          nodeId: this.nodeId,
          promptEl: this.promptEl,
          template: _0x4ec5cb,
          inEdges: store.getIncomingEdges(this.nodeId),
          nodes: store.getState().nodes || {},
          allowedAssetTypes: ["text", "image", "video", "audio"]
        });
        this._updateSubmitButtonState?.();
        return;
      }
      if (shouldUsePromptPreviewForPreset(_0x4ec5cb)) {
        const _0x5f174c = await this._buildPayload(_0x4ec5cb);
        if (!_0x5f174c) {
          return;
        }
        previewPresetPromptInEditor({
          storeApi: store,
          nodeId: this.nodeId,
          promptEl: this.promptEl,
          promptText: _0x5f174c.prompt
        });
        return;
      }
      if (isPreviewModeEnabled()) {
        if (!isPreviewNodeLoading(this.nodeId)) {
          startPreviewNodeLoading(this.nodeId, this.previewEl, this._getPreviewGenerateButtonLoadingOptions());
        }
        return;
      }
      const _data = store.getState?.()?.nodes?.[this.nodeId] || this._data || {};
      const _0x36f5be = guardModelGenerationCredentials({
        modelId: _data?.model,
        provider: _data?.provider,
        providerProfileId: _data?.providerProfileId || _data?.rhProviderProfileId
      });
      if (!_0x36f5be.ready) {
        return;
      }
      const _0x4e1d8d = await this._buildPayload(_0x4ec5cb);
      if (!_0x4e1d8d) {
        return;
      }
      const modelExecution = resolveModelExecution(_0x4e1d8d.model, {
        providerHint: _0x4e1d8d.provider
      }) || resolveModelExecution(_0x4e1d8d.model);
      const adapterType = modelExecution?.executionManifest?.adapterType || "modelApi";
      const id = modelExecution?.executionManifest?.id || "text." + (_0x4e1d8d.provider || this._data.provider || "modelApi") + "." + (_0x4e1d8d.model || this._data.model || "default");
      this._isGenerating = true;
      startLoading(this.previewEl);
      const _0x20911d = Date.now();
      this._updateSubmitButtonState?.();
      let response_5bf93e = null;
      try {
        response_5bf93e = await submitTask({
          sourceNodeId: this.nodeId,
          targetNodeId: this.nodeId,
          trigger: "node",
          taskType: "text-generation",
          provider: _0x4e1d8d.provider || this._data.provider || "",
          adapterType: adapterType,
          modelId: _0x4e1d8d.model || this._data.model || "",
          executionId: id,
          payload: _0x4e1d8d,
          cancellable: false,
          resumable: false,
          async: false,
          submit: () => api.generateText(_0x4e1d8d),
          resultBuilder: async (_0x4ec03d, _0x51948d) => {
            const textGenerationResultPatch = buildTextGenerationResultPatch(_0x4ec03d, {
              startedAt: _0x51948d.startedAt
            });
            return textGenerationResultPatch;
          },
          failureBuilder: (_0x1a5fe2, _0xe24b46) => {
            const textGenerationFailurePatch = buildTextGenerationFailurePatch({
              error: _0x1a5fe2 || t("aigenText.task.generationFailed"),
              startedAt: _0xe24b46.startedAt
            });
            return textGenerationFailurePatch;
          },
          parseError: _0x28e0c7 => _0x28e0c7?.message || t("aigenText.task.generationFailed")
        }, {
          store: store,
          startedAt: _0x20911d
        });
        if (response_5bf93e.status === "failed") {
          const error = response_5bf93e.error;
          console.error("[AIGenTextNode] 生成失败:", error);
          const _0x5e6292 = showProviderApiKeyMissingToastForError(error, {
            providerId: _0x4e1d8d?.providerProfileId || _0x4e1d8d?.provider,
            model: _0x4e1d8d?.model,
            adapterType: adapterType
          });
          if (!_0x5e6292 && !isTextGenerationTimeoutError(error)) {
            window.showToast?.(t("aigenText.task.generationFailedWithError", {
              error: error?.message || error
            }), "error");
          }
        }
        return response_5bf93e;
      } finally {
        this._isGenerating = false;
        this._updateSubmitButtonState?.();
        stopLoading(this.previewEl);
      }
    }
  }
  return _0x3df77b.prototype;
}
