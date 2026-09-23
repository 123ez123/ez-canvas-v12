function normalizeProgressNumber(_0x5632bf) {
  const _0x4c98f0 = Number(_0x5632bf);
  if (Number.isFinite(_0x4c98f0)) {
    return Math.max(0, Math.trunc(_0x4c98f0));
  } else {
    return 0;
  }
}
function normalizeProgressText(_0x5e49cf) {
  return String(_0x5e49cf || "").trim();
}
function collectStableBatchProgress(_0x15db49 = []) {
  if (!Array.isArray(_0x15db49)) {
    return [];
  }
  return _0x15db49.map(_0x12a9ad => ({
    id: normalizeProgressText(_0x12a9ad?.id || _0x12a9ad?.batchId),
    status: normalizeProgressText(_0x12a9ad?.status),
    sourceSceneRefs: Array.isArray(_0x12a9ad?.sourceSceneRefs) ? _0x12a9ad.sourceSceneRefs.map(normalizeProgressText).filter(Boolean).sort() : [],
    assetRefs: Array.isArray(_0x12a9ad?.completedAssetRefs) ? _0x12a9ad.completedAssetRefs.map(normalizeProgressText).filter(Boolean).sort() : []
  }));
}
function createStoryAssetExtractionProgressKey(response_52eed1) {
  if (!response_52eed1 || typeof response_52eed1 !== "object" || Array.isArray(response_52eed1)) {
    return "";
  }
  return JSON.stringify({
    strategy: normalizeProgressText(response_52eed1.strategy),
    status: normalizeProgressText(response_52eed1.status),
    phase: normalizeProgressText(response_52eed1.phase),
    progress: {
      stage: normalizeProgressText(response_52eed1.progress?.stage),
      current: normalizeProgressNumber(response_52eed1.progress?.current),
      total: normalizeProgressNumber(response_52eed1.progress?.total)
    },
    inventoryBatches: collectStableBatchProgress(response_52eed1.inventoryBatches),
    completedAssetRefs: Array.isArray(response_52eed1.completedAssets) ? response_52eed1.completedAssets.map(_0x41f94e => normalizeProgressText(_0x41f94e?.ref || _0x41f94e?.id)).filter(Boolean).sort() : [],
    detailBatches: collectStableBatchProgress(response_52eed1.detailBatches)
  });
}
function createExtractionRunnerError(_0x881adb, _0xff8739, _0x14a106) {
  const error = new Error(_0xff8739);
  error.type = _0x881adb;
  if (_0x14a106) {
    error.cause = _0x14a106;
  }
  return error;
}
export async function runStoryAssetExtractionToCompletion({
  execute: _0x20e8b4,
  initialResumeDraft = null,
  onContinuation = null,
  isActive = () => true
} = {}) {
  if (typeof _0x20e8b4 !== "function") {
    throw new TypeError("素材提取自动续跑缺少 execute 函数。");
  }
  let _0xd82b23 = initialResumeDraft;
  let storyAssetExtractionProgressKey = createStoryAssetExtractionProgressKey(_0xd82b23);
  while (true) {
    if (!isActive()) {
      throw createExtractionRunnerError("ASSET_EXTRACTION_ABORTED", "素材提取所属项目已切换或任务已结束。");
    }
    try {
      return await _0x20e8b4(_0xd82b23);
    } catch (error_46c155) {
      if (error_46c155?.type !== "ASSET_EXTRACTION_CONTINUE_REQUIRED" || error_46c155?.isContinuation !== true) {
        throw error_46c155;
      }
      const assetExtractionDraft = error_46c155?.assetExtractionDraft;
      const storyAssetExtractionProgressKey2 = createStoryAssetExtractionProgressKey(assetExtractionDraft);
      if (!storyAssetExtractionProgressKey2) {
        throw createExtractionRunnerError("ASSET_EXTRACTION_CONTINUATION_DRAFT_MISSING", "素材提取要求继续，但没有返回可恢复的检查点。", error_46c155);
      }
      if (storyAssetExtractionProgressKey2 === storyAssetExtractionProgressKey) {
        throw createExtractionRunnerError("ASSET_EXTRACTION_CONTINUATION_STALLED", "素材提取连续两轮没有产生新进度，已停止自动续跑以避免重复计费。", error_46c155);
      }
      storyAssetExtractionProgressKey = storyAssetExtractionProgressKey2;
      _0xd82b23 = assetExtractionDraft;
      if (typeof onContinuation === "function") {
        await onContinuation(assetExtractionDraft, error_46c155);
      }
    }
  }
}
