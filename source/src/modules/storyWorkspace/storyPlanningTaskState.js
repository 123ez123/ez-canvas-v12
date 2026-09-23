import { getStoryVideoEpisodes } from "./storyWorkspaceNavigationTransaction.js";
function normalizeText(_0x4bc989) {
  return String(_0x4bc989 || "").trim();
}
export async function runStoryEpisodeSplitBatchTasks(_0x451f9e = [], _0x36dbfc = null, {
  onSettled = null
} = {}) {
  if (typeof _0x36dbfc !== "function") {
    throw new TypeError("分集批量拆分需要可执行的任务函数。");
  }
  return Promise.all((Array.isArray(_0x451f9e) ? _0x451f9e : []).map(async (_0x19b2aa, _0xe6cd71) => {
    let _0x32adaa;
    try {
      _0x32adaa = {
        status: "fulfilled",
        value: await _0x36dbfc(_0x19b2aa, _0xe6cd71),
        target: _0x19b2aa,
        index: _0xe6cd71
      };
    } catch (error_4ee4bd) {
      _0x32adaa = {
        status: "rejected",
        reason: error_4ee4bd,
        target: _0x19b2aa,
        index: _0xe6cd71
      };
    }
    if (typeof onSettled === "function") {
      await onSettled(_0x32adaa);
    }
    return _0x32adaa;
  }));
}
export function getStoryEpisodeBatchTargets(_0x1e9a07 = [], _0x64b5af = [], _0x31ab6b = false) {
  const storyVideoEpisodes = getStoryVideoEpisodes(_0x1e9a07);
  if (!_0x31ab6b) {
    return [...storyVideoEpisodes];
  }
  const set = new Set((Array.isArray(_0x64b5af) ? _0x64b5af : []).map(normalizeText).filter(Boolean));
  return storyVideoEpisodes.filter(_0x169ef1 => set.has(normalizeText(_0x169ef1?.id)));
}
export function getStoryEpisodeCardAction(_0x18d6f1 = {}) {
  const _0x4b5f0a = Math.max(Number(_0x18d6f1?.clipCount) || 0, Array.isArray(_0x18d6f1?.clips) ? _0x18d6f1.clips.length : 0);
  if (_0x4b5f0a > 0) {
    return {
      kind: "edit",
      label: "进入编辑"
    };
  } else {
    return {
      kind: "generate",
      label: "生成分镜脚本"
    };
  }
}
export function setStoryEpisodeSplitRunning(_0x55e1e6, _0x4e5512, _0x509dac = true) {
  if (!_0x55e1e6 || typeof _0x55e1e6 !== "object") {
    return [];
  }
  const text = normalizeText(_0x4e5512);
  const set = new Set((Array.isArray(_0x55e1e6.splittingEpisodeIds) ? _0x55e1e6.splittingEpisodeIds : []).map(_0x16d85d => normalizeText(_0x16d85d)).filter(Boolean));
  if (text) {
    if (_0x509dac) {
      set.add(text);
    } else {
      set.delete(text);
    }
  }
  _0x55e1e6.splittingEpisodeIds = [...set];
  return [..._0x55e1e6.splittingEpisodeIds];
}
export function isStoryAssetExtractionOperation(_0x2137ce = "") {
  return normalizeText(_0x2137ce).startsWith("extracting-assets");
}
export function getStoryEpisodeBatchControlState(_0x1ce2f3 = {}) {
  const text = normalizeText(_0x1ce2f3.storyPlanningOperation);
  const text2 = normalizeText(_0x1ce2f3.episodeBatchSplitOperation);
  const _0x4acd75 = Boolean(text && text !== "splitting-episode");
  return {
    isGenerating: Boolean(text2),
    disabled: Boolean(text2 || _0x4acd75),
    operation: text2,
    label: normalizeText(_0x1ce2f3.episodeBatchSplitStatus),
    ...(text2 ? {
      batchId: normalizeText(_0x1ce2f3.episodeBatchSplitId),
      cancelRequested: _0x1ce2f3.episodeBatchSplitCancelRequested === true
    } : {})
  };
}
