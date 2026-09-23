import { getStoryBackgroundTasks, isStoryBackgroundTaskActive } from "./storyBackgroundTasks.js";
import { runStoryAssetAppearanceGenerationTasks, shouldGenerateStoryAssetBaseAppearanceFirst } from "./storyAssetAppearances.js";
import { buildStoryAssetBatchCancellationUpdate, buildStoryAssetBatchGenerationPlan, runStoryAssetBatchGenerationPhases, settleStoryAssetBatchLoading } from "./storyAssetGenerationState.js";
import { createStoryCharacterVoiceEditorDraft, getStoryCharacterVoiceWorkflow, replaceStoryCharacterVoiceReference } from "./storyCharacterVoice.js";
import { getStoryAssetAppearanceGenerationKey } from "./storyProjectTaskState.js";
function normalizeText(_0x363c1d) {
  return String(_0x363c1d ?? "").trim();
}
export function createStoryAssetBatchGenerationController({
  state: _0x51162e,
  windowObject = globalThis,
  cancellationRegistry: _0x560d8c,
  hasImageGenerator = () => false,
  createProjectToken: _0x416dbc,
  isProjectTaskLive: _0x51bce5,
  isProjectTaskCurrent: _0x3b35ca,
  createTaskBatch: _0x246263,
  syncTaskBatch: _0x196432,
  updateBackgroundTaskBatch: _0xdd6491,
  requestAppearanceImage: _0x4bda4a,
  requestVoiceGeneration: _0x37b18b,
  stopVoicePreview = () => {},
  render = () => {},
  refreshBatchLabel = () => {},
  refreshAssetCard = () => {},
  refreshSelectedAsset = () => {},
  schedulePersistence = () => {},
  showToast = () => {},
  showAssetGenerationError = () => false,
  showTaskApiKeyError = () => false,
  notifyTaskResult = () => {},
  showNavigableTaskResultToast = () => {},
  notifyNavigableGenerationComplete = () => {}
} = {}) {
  if (!_0x51162e || !_0x560d8c) {
    throw new TypeError("Story asset batch generation requires state and cancellation owners.");
  }
  if (typeof _0x416dbc !== "function" || typeof _0x51bce5 !== "function" || typeof _0x3b35ca !== "function" || typeof _0x246263 !== "function" || typeof _0x196432 !== "function" || typeof _0xdd6491 !== "function" || typeof _0x4bda4a !== "function" || typeof _0x37b18b !== "function") {
    throw new TypeError("Story asset batch generation requires task adapters.");
  }
  const _0x1795d4 = (_0x4222a9, _0xa9347b) => {
    const text = normalizeText(_0xa9347b);
    const _0x29115b = getStoryBackgroundTasks(_0x4222a9).filter(_0x29bd1c => isStoryBackgroundTaskActive(_0x29bd1c) && normalizeText(_0x29bd1c.batch?.id) === text);
    const _0x4eebdf = _0x29115b.filter(_0x4d6c47 => _0x4d6c47.type === "asset-image").map(_0x324591 => getStoryAssetAppearanceGenerationKey(_0x324591.scope?.assetId, _0x324591.scope?.appearanceId)).filter(Boolean);
    const _0x4e10df = _0x29115b.filter(_0x5aca26 => _0x5aca26.type === "asset-voice").map(_0x10932f => normalizeText(_0x10932f.scope?.assetId)).filter(Boolean);
    return {
      tasks: _0x29115b,
      appearanceKeys: [...new Set(_0x4eebdf)],
      voiceAssetIds: [...new Set(_0x4e10df)],
      assetIds: [...new Set(_0x29115b.filter(_0x466f66 => _0x466f66.type === "asset-image").map(_0x44ba1b => normalizeText(_0x44ba1b.scope?.assetId)).filter(Boolean))]
    };
  };
  const _0x11689e = () => {
    if (!_0x51162e.isBatchGenerating || _0x51162e.assetBatchCancelRequested) {
      return false;
    }
    const _0x5039e3 = getStoryBackgroundTasks(_0x51162e.data).find(_0x556617 => isStoryBackgroundTaskActive(_0x556617) && _0x556617.batch?.type === "asset-generation");
    const text = normalizeText(_0x51162e.assetBatchId || _0x5039e3?.batch?.id);
    const batch = _0x5039e3?.batch;
    if (!text || !batch) {
      return false;
    }
    const _0xa94b64 = _0x1795d4(_0x51162e.data, text);
    const storyAssetBatchCancellationUpdate = buildStoryAssetBatchCancellationUpdate(batch, _0xa94b64);
    if (!storyAssetBatchCancellationUpdate.canCancel) {
      showToast("当前任务正在生成，暂无可取消的后续任务。", "info");
      return false;
    }
    if (!_0x560d8c.request(text)) {
      return false;
    }
    _0xdd6491(_0x416dbc(), text, {
      cancelRequested: true,
      cancelledAppearanceKeys: storyAssetBatchCancellationUpdate.cancelledAppearanceKeys,
      cancelledVoiceAssetIds: storyAssetBatchCancellationUpdate.cancelledVoiceAssetIds,
      pendingAssetIds: storyAssetBatchCancellationUpdate.pendingAssetIds,
      pendingAppearanceKeys: storyAssetBatchCancellationUpdate.pendingAppearanceKeys,
      pendingVoiceAssetIds: storyAssetBatchCancellationUpdate.pendingVoiceAssetIds,
      label: storyAssetBatchCancellationUpdate.label
    });
    _0x51162e.assetBatchId = text;
    _0x51162e.assetBatchCancelRequested = true;
    _0x51162e.batchGeneratingAssetIds = storyAssetBatchCancellationUpdate.pendingAssetIds;
    _0x51162e.batchGeneratingAppearanceKeys = storyAssetBatchCancellationUpdate.pendingAppearanceKeys;
    _0x51162e.batchGeneratingVoiceAssetIds = storyAssetBatchCancellationUpdate.pendingVoiceAssetIds;
    _0x51162e.batchGenerationLabel = storyAssetBatchCancellationUpdate.label;
    render();
    showToast("已取消后续 " + storyAssetBatchCancellationUpdate.cancelledCount + " 项生成；当前任务会继续完成。", "info");
    return true;
  };
  const _0x4eaa2e = async (_0x18e732 = "all") => {
    if (_0x51162e.isBatchGenerating) {
      return;
    }
    const _0x40012f = _0x51162e.data.assets.filter(_0x3b7add => _0x51162e.selectedAssetIds.includes(_0x3b7add.id) && !_0x3b7add.isLibraryAsset);
    const storyAssetBatchGenerationPlan = buildStoryAssetBatchGenerationPlan(_0x40012f, _0x18e732);
    if (storyAssetBatchGenerationPlan.imageTasks.length && !hasImageGenerator()) {
      showToast("图像生成服务尚未初始化。", "error");
      return;
    }
    if (!storyAssetBatchGenerationPlan.totalTasks) {
      showToast(storyAssetBatchGenerationPlan.mode === "image" ? "所选项目没有待生成形象。" : storyAssetBatchGenerationPlan.mode === "voice" ? "所选项目没有待生成语音。" : "所选项目没有待生成内容。", "info");
      return;
    }
    const set = new Set(Array.isArray(_0x51162e.generatingAppearanceKeys) ? _0x51162e.generatingAppearanceKeys : []);
    const _0x4f7d1c = storyAssetBatchGenerationPlan.imageTasks.map(({
      asset: _0x528b7e,
      appearance: _0x48ce4a
    }) => getStoryAssetAppearanceGenerationKey(_0x528b7e.id, _0x48ce4a.id)).filter(Boolean);
    const _0x4d083f = [...new Set(storyAssetBatchGenerationPlan.voiceAssets.map(_0x191cad => normalizeText(_0x191cad?.id)).filter(Boolean))];
    const set2 = new Set((Array.isArray(_0x51162e.generatingVoiceAssetIds) ? _0x51162e.generatingVoiceAssetIds : []).map(normalizeText).filter(Boolean));
    const _0x380f5e = _0x4f7d1c.some(_0x27d7b1 => set.has(_0x27d7b1)) || _0x4d083f.some(_0xfb87a9 => set2.has(_0xfb87a9));
    if (_0x380f5e) {
      showToast("所选素材已有生成任务正在运行。", "info");
      return;
    }
    const _0x434af6 = _0x416dbc();
    _0x51162e.isBatchGenerating = true;
    _0x51162e.batchGeneratingAssetIds = [...new Set(storyAssetBatchGenerationPlan.imageTasks.map(({
      asset: _0x6c69b2
    }) => _0x6c69b2.id))];
    _0x51162e.batchGeneratingAppearanceKeys = [..._0x4f7d1c];
    _0x51162e.batchGeneratingVoiceAssetIds = [..._0x4d083f];
    _0x51162e.assetBatchCancelRequested = false;
    _0x51162e.batchGenerationLabel = "批量生成 0/" + storyAssetBatchGenerationPlan.totalTasks;
    const set3 = new Set(_0x4f7d1c);
    const set4 = new Set(_0x4d083f);
    const _0x1eb456 = () => [...new Set(storyAssetBatchGenerationPlan.imageTasks.filter(({
      asset: _0x3a4634,
      appearance: _0x115547
    }) => set3.has(getStoryAssetAppearanceGenerationKey(_0x3a4634.id, _0x115547.id))).map(({
      asset: _0x563556
    }) => normalizeText(_0x563556.id)).filter(Boolean))];
    const _0x336e96 = _0x246263("asset-generation", {
      total: storyAssetBatchGenerationPlan.totalTasks,
      completed: 0,
      pendingAssetIds: _0x1eb456(),
      pendingAppearanceKeys: [...set3],
      pendingVoiceAssetIds: [...set4],
      cancelRequested: false,
      label: _0x51162e.batchGenerationLabel
    });
    _0x51162e.assetBatchId = _0x336e96.id;
    const _0x11b99b = {
      projectToken: _0x434af6,
      batch: _0x336e96,
      modelId: _0x51162e.models.image,
      provider: _0x51162e.imageProvider,
      generationParams: {
        ..._0x51162e.imageGenerationParams
      },
      promptPresetId: _0x51162e.assetPromptPresetId,
      scenePromptPresetId: _0x51162e.sceneAssetPromptPresetId
    };
    let _0x164830 = 0;
    let _0x1d8799 = 0;
    let _0x51cb3c = 0;
    let _0x29c0f1 = 0;
    let _0xd3e224 = false;
    let _0x33d1dc = false;
    let _0xb3d7b9 = false;
    let _0x21f402 = false;
    const _0x40ac92 = () => {
      const isRequested = _0x560d8c.isRequested(_0x336e96.id);
      const _0x3d084a = isRequested ? _0x1795d4(_0x434af6.data, _0x336e96.id) : null;
      const assetIds = _0x3d084a?.assetIds || _0x1eb456();
      const appearanceKeys = _0x3d084a?.appearanceKeys || [...set3];
      const voiceAssetIds = _0x3d084a?.voiceAssetIds || [...set4];
      const _0x359332 = appearanceKeys.length + voiceAssetIds.length;
      const _0x118a86 = isRequested ? _0x359332 ? "已取消后续生成 · 正在完成 " + _0x359332 + " 项" : "已取消后续生成" : "批量生成 " + _0x29c0f1 + "/" + storyAssetBatchGenerationPlan.totalTasks;
      _0x196432(_0x434af6, _0x336e96, {
        completed: _0x29c0f1,
        cancelRequested: isRequested,
        pendingAssetIds: assetIds,
        pendingAppearanceKeys: appearanceKeys,
        pendingVoiceAssetIds: voiceAssetIds,
        label: _0x118a86
      });
      if (!_0x3b35ca(_0x434af6)) {
        return;
      }
      _0x51162e.batchGenerationLabel = _0x118a86;
      refreshBatchLabel();
    };
    render();
    await runStoryAssetBatchGenerationPhases(async () => {
      await runStoryAssetAppearanceGenerationTasks(storyAssetBatchGenerationPlan.imageTasks, async ({
        asset: _0x4a2673,
        appearance: _0x5cb74f
      }, {
        remainingTasks: _0x2f0292
      }) => {
        if (!_0x51bce5(_0x434af6)) {
          return;
        }
        const storyAssetAppearanceGenerationKey = getStoryAssetAppearanceGenerationKey(_0x4a2673.id, _0x5cb74f.id);
        if (_0xd3e224) {
          _0x51cb3c += 1;
          _0x29c0f1 += 1;
          set3.delete(storyAssetAppearanceGenerationKey);
          _0x5cb74f.error = "缺少 API Key，已跳过当前形象。";
          if (_0x3b35ca(_0x434af6)) {
            _0x51162e.batchGeneratingAppearanceKeys = _0x51162e.batchGeneratingAppearanceKeys.filter(_0x385473 => _0x385473 !== storyAssetAppearanceGenerationKey);
            settleStoryAssetBatchLoading(_0x51162e, _0x4a2673, _0x2f0292, {
              failed: true
            });
            refreshAssetCard(_0x4a2673.id);
          }
          _0x40ac92();
          return;
        }
        _0x5cb74f.error = "";
        if (_0x3b35ca(_0x434af6) && _0x51162e.selectedAssetId === _0x4a2673.id) {
          refreshSelectedAsset();
        }
        let _0x215731 = false;
        try {
          if (shouldGenerateStoryAssetBaseAppearanceFirst(_0x4a2673, _0x5cb74f)) {
            throw new Error("基础形象尚未生成，已跳过当前形象。");
          }
          await _0x4bda4a(_0x4a2673, _0x5cb74f, _0x11b99b);
          if (!_0x51bce5(_0x434af6)) {
            return;
          }
          _0x164830 += 1;
        } catch (error_492331) {
          if (!_0x51bce5(_0x434af6)) {
            return;
          }
          _0x215731 = true;
          _0x51cb3c += 1;
          _0x5cb74f.error = error_492331?.getUserMessage?.() || error_492331?.message || "生成失败";
          _0xd3e224 = _0xd3e224 || showAssetGenerationError(error_492331, {
            showFallbackToast: false
          });
          _0xb3d7b9 = _0xb3d7b9 || _0xd3e224;
        }
        _0x29c0f1 += 1;
        set3.delete(storyAssetAppearanceGenerationKey);
        if (_0x3b35ca(_0x434af6)) {
          _0x51162e.batchGeneratingAppearanceKeys = _0x51162e.batchGeneratingAppearanceKeys.filter(_0x2123b0 => _0x2123b0 !== storyAssetAppearanceGenerationKey);
          settleStoryAssetBatchLoading(_0x51162e, _0x4a2673, _0x560d8c.isRequested(_0x336e96.id) ? [] : _0x2f0292, {
            failed: _0x215731
          });
          refreshAssetCard(_0x4a2673.id);
          if (_0x51162e.selectedAssetId === _0x4a2673.id) {
            refreshSelectedAsset();
          }
        }
        _0x40ac92();
        schedulePersistence({
          immediate: true
        });
      }, {
        shouldStop: () => _0x560d8c.isRequested(_0x336e96.id)
      });
      if (_0x3b35ca(_0x434af6)) {
        _0x51162e.batchGeneratingAssetIds = [];
        _0x51162e.batchGeneratingAppearanceKeys = [];
      }
    }, async () => {
      for (const _0x3ca27b of storyAssetBatchGenerationPlan.voiceAssets) {
        if (!_0x51bce5(_0x434af6)) {
          return;
        }
        if (_0x560d8c.isRequested(_0x336e96.id)) {
          break;
        }
        if (_0x33d1dc) {
          _0x51cb3c += 1;
          _0x29c0f1 += 1;
          set4.delete(normalizeText(_0x3ca27b.id));
          if (_0x3b35ca(_0x434af6)) {
            _0x51162e.batchGeneratingVoiceAssetIds = _0x51162e.batchGeneratingVoiceAssetIds.filter(_0x2990d7 => normalizeText(_0x2990d7) !== normalizeText(_0x3ca27b.id));
          }
          _0x40ac92();
          continue;
        }
        let _0x2dac81 = null;
        const _0x26f8b7 = _0x3b35ca(_0x434af6) && _0x51162e.characterVoiceEditor?.assetId === _0x3ca27b.id;
        if (_0x26f8b7) {
          _0x51162e.characterVoiceEditor.isGenerating = true;
          render();
        }
        try {
          const _0x1237b3 = _0x26f8b7 ? _0x51162e.characterVoiceEditor : createStoryCharacterVoiceEditorDraft({
            asset: _0x3ca27b,
            data: _0x434af6.data
          });
          _0x2dac81 = getStoryCharacterVoiceWorkflow(_0x1237b3.nodeData?.model);
          if (!_0x2dac81) {
            throw new Error("当前没有可用的音频模型。");
          }
          if (_0x2dac81.vip === true) {
            const isModelAllowedBySubscription = windowObject?.isModelAllowedBySubscription;
            const _0x417f07 = typeof isModelAllowedBySubscription === "function" ? isModelAllowedBySubscription(_0x2dac81.key, _0x2dac81.provider) : true;
            if (!_0x417f07) {
              if (!_0x21f402 && _0x3b35ca(_0x434af6)) {
                windowObject?.openSubscriptionDialog?.({
                  modelId: _0x2dac81.key,
                  provider: _0x2dac81.provider
                });
                _0x21f402 = true;
              }
              throw new Error("当前声音模型需要高级会员。已停止批量语音生成。");
            }
          }
          const _0x2ec1d5 = _0x2dac81.vip === true && typeof windowObject?.ensureSubscriptionInstallId === "function" ? await windowObject.ensureSubscriptionInstallId() : windowObject?.__aicInstallId || "";
          if (!_0x51bce5(_0x434af6)) {
            return;
          }
          const _0xd63de9 = await _0x37b18b({
            asset: _0x3ca27b,
            editor: _0x1237b3,
            installId: _0x2ec1d5,
            projectToken: _0x434af6,
            batch: _0x336e96
          });
          if (!_0x51bce5(_0x434af6)) {
            return;
          }
          if (!_0xd63de9) {
            throw new Error("音频模型没有返回可用的声音结果。");
          }
          if (_0x3b35ca(_0x434af6)) {
            stopVoicePreview();
          }
          replaceStoryCharacterVoiceReference(_0x3ca27b, _0xd63de9);
          if (_0x26f8b7) {
            _0x51162e.characterVoiceEditor.error = "";
          }
          _0x1d8799 += 1;
        } catch (error_141b50) {
          if (!_0x51bce5(_0x434af6)) {
            return;
          }
          _0x51cb3c += 1;
          _0x33d1dc = showTaskApiKeyError(error_141b50, {
            provider: _0x2dac81?.provider,
            modelId: _0x2dac81?.key
          });
          _0xb3d7b9 = _0xb3d7b9 || _0x33d1dc;
          if (!_0x33d1dc) {
            notifyTaskResult(null, error_141b50?.message || "角色“" + (normalizeText(_0x3ca27b.name) || _0x3ca27b.id) + "”声音生成失败。", "error", {
              details: {
                assetId: _0x3ca27b.id,
                error: error_141b50
              }
            });
          }
        }
        if (_0x26f8b7) {
          _0x51162e.characterVoiceEditor.isGenerating = false;
        }
        set4.delete(normalizeText(_0x3ca27b.id));
        if (_0x3b35ca(_0x434af6)) {
          _0x51162e.batchGeneratingVoiceAssetIds = _0x51162e.batchGeneratingVoiceAssetIds.filter(_0x577871 => normalizeText(_0x577871) !== normalizeText(_0x3ca27b.id));
        }
        _0x29c0f1 += 1;
        _0x40ac92();
        if (_0x26f8b7) {
          render();
        } else if (_0x3b35ca(_0x434af6)) {
          refreshAssetCard(_0x3ca27b.id);
          if (_0x51162e.selectedAssetId === _0x3ca27b.id) {
            refreshSelectedAsset();
          }
        }
        schedulePersistence({
          immediate: true
        });
        if (_0x21f402) {
          break;
        }
      }
    });
    const isRequested = _0x560d8c.isRequested(_0x336e96.id);
    const _0x38f8c8 = isRequested ? set3.size + set4.size : 0;
    if (isRequested) {
      _0x196432(_0x434af6, _0x336e96, {
        completed: _0x29c0f1,
        cancelRequested: true,
        cancelledAppearanceKeys: [...set3],
        cancelledVoiceAssetIds: [...set4],
        pendingAssetIds: [],
        pendingAppearanceKeys: [],
        pendingVoiceAssetIds: [],
        label: "已取消后续 " + _0x38f8c8 + " 项生成"
      });
    }
    _0x560d8c.clear(_0x336e96.id);
    if (!_0x51bce5(_0x434af6)) {
      return false;
    }
    if (_0x3b35ca(_0x434af6)) {
      _0x51162e.isBatchGenerating = false;
      _0x51162e.batchGeneratingAssetIds = [];
      _0x51162e.batchGeneratingAppearanceKeys = [];
      _0x51162e.batchGeneratingVoiceAssetIds = [];
      _0x51162e.assetBatchId = "";
      _0x51162e.assetBatchCancelRequested = false;
      _0x51162e.batchGenerationLabel = "";
      render();
    }
    schedulePersistence({
      immediate: true
    });
    const _0x5aed13 = [storyAssetBatchGenerationPlan.mode !== "voice" ? "图片 " + _0x164830 : "", storyAssetBatchGenerationPlan.mode !== "image" ? "语音 " + _0x1d8799 : ""].filter(Boolean).join("，");
    if (isRequested) {
      showNavigableTaskResultToast(_0x51cb3c ? "已取消后续 " + _0x38f8c8 + " 项生成；" + _0x5aed13 + "，失败 " + _0x51cb3c + "。" : "已取消后续 " + _0x38f8c8 + " 项生成；" + _0x5aed13 + "。", _0x51cb3c ? "warn" : "info", _0x434af6, {
        step: 2,
        assetId: _0x40012f[0]?.id
      });
      return true;
    }
    notifyNavigableGenerationComplete(_0x51cb3c ? "批量生成完成：" + _0x5aed13 + "，失败 " + _0x51cb3c + "。" : "批量生成完成：" + _0x5aed13 + "。", _0x434af6, {
      step: 2,
      assetId: _0x40012f[0]?.id
    }, {
      tone: _0x51cb3c ? "warn" : "success",
      showResultToast: !_0xb3d7b9
    });
    return true;
  };
  return Object.freeze({
    cancel: _0x11689e,
    generate: _0x4eaa2e,
    getActiveTargets: _0x1795d4
  });
}
