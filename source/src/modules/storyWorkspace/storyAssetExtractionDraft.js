const STORY_ASSET_KINDS = Object.freeze(["character", "scene", "prop"]);
const STORY_ASSET_KIND_LABELS = Object.freeze({
  character: "角色",
  scene: "场景",
  prop: "道具"
});
const STORY_ASSET_PAID_RERUN_BLOCK_REASONS = Object.freeze({
  "blocked-paid-response": "付费结果未通过本地校验",
  "blocked-quality-rerun": "付费结果未通过公开质量校验，需调用 API 重新提取",
  "blocked-incompatible": "付费结果与当前合同不兼容",
  "blocked-ambiguous-submission": "请求已提交，但计费状态不明确",
  "blocked-source-changed": "权威剧本正文已变化，旧付费结果不能安全复用"
});
const STORY_ASSET_EMPTY_PAID_RESPONSE_REASON = "已收到付费响应，但本地没有可复验的完整原始结果";
const STORY_ASSET_KIND_DISPLAY = Object.freeze([{
  kind: "character",
  label: "角色"
}, {
  kind: "scene",
  label: "场景"
}, {
  kind: "prop",
  label: "道具"
}]);
function normalizeText(_0x4fde29) {
  if (typeof _0x4fde29 === "string") {
    return _0x4fde29.trim();
  } else {
    return "";
  }
}
function normalizeStoryAssetPaidRerunBlockStatus(_0x413cb7 = {}) {
  const text = normalizeText(_0x413cb7?.status);
  if (STORY_ASSET_PAID_RERUN_BLOCK_REASONS[text]) {
    return text;
  }
  if (text === "ambiguous-submission" || normalizeText(_0x413cb7?.errorType) === "ambiguous-submission") {
    return "blocked-ambiguous-submission";
  }
  if (text === "authoritative-source-changed" || normalizeText(_0x413cb7?.errorType) === "authoritative-source-changed") {
    return "blocked-source-changed";
  }
  return "";
}
function getStoryAssetQualityPaidRerunKinds(_0x294271 = {}) {
  const qualityReview = _0x294271?.qualityReview;
  if (!qualityReview || typeof qualityReview !== "object" || normalizeText(qualityReview.recoveryMode) !== "paid-rerun-required") {
    return new Set();
  }
  return new Set((Array.isArray(qualityReview.kinds) ? qualityReview.kinds : []).map(normalizeText).filter(_0x117961 => STORY_ASSET_KINDS.includes(_0x117961)));
}
export function getStoryAssetPaidRerunBlockedLanes(_0x57f474 = {}) {
  const _0x33addf = _0x57f474?.kindStates && typeof _0x57f474.kindStates === "object" ? _0x57f474.kindStates : {};
  const storyAssetQualityPaidRerunKinds = getStoryAssetQualityPaidRerunKinds(_0x57f474);
  return STORY_ASSET_KINDS.flatMap(_0x16b5f8 => {
    const storyAssetPaidRerunBlockStatus = normalizeStoryAssetPaidRerunBlockStatus(_0x33addf[_0x16b5f8]) || (storyAssetQualityPaidRerunKinds.has(_0x16b5f8) ? "blocked-quality-rerun" : "");
    if (!storyAssetPaidRerunBlockStatus) {
      return [];
    }
    return [{
      kind: _0x16b5f8,
      label: STORY_ASSET_KIND_LABELS[_0x16b5f8],
      status: storyAssetPaidRerunBlockStatus,
      reason: STORY_ASSET_PAID_RERUN_BLOCK_REASONS[storyAssetPaidRerunBlockStatus]
    }];
  });
}
export function getStoryAssetModelChangeRerunKinds(_0x128dac = {}) {
  const _0x591bd7 = _0x128dac?.kindStates && typeof _0x128dac.kindStates === "object" ? _0x128dac.kindStates : {};
  return STORY_ASSET_KINDS.filter(_0x41a58f => {
    const _0x422292 = _0x591bd7[_0x41a58f] || {};
    return normalizeStoryAssetPaidRerunBlockStatus(_0x422292) === "blocked-paid-response" && Math.max(0, Math.trunc(Number(_0x422292.repairCount) || 0)) > 0;
  });
}
function normalizeStoryAssetPaidBatchBlockStatus(_0xad7308 = {}) {
  const text = normalizeText(_0xad7308?.status);
  if (["blocked-paid-response", "blocked-incompatible", "blocked-source-changed"].includes(text)) {
    return text;
  }
  if (["submitted", "ambiguous", "blocked-ambiguous", "blocked-ambiguous-submission"].includes(text)) {
    return "blocked-ambiguous-submission";
  }
  if (text === "response-received" && !normalizeText(_0xad7308?.rawResponse)) {
    return "blocked-paid-response";
  }
  return "";
}
function getStoryAssetBatchStageLabel(_0x3e544c = "") {
  if (_0x3e544c === "inventory") {
    return "清单批次";
  }
  if (_0x3e544c === "detail") {
    return "提示词批次";
  }
  if (_0x3e544c === "repair") {
    return "归并批次";
  }
  return "素材批次";
}
export function getStoryAssetPaidRerunBlockedBatches(_0x55f768 = {}) {
  const _0x4203b0 = _0x55f768?.batchSubmissionRecords && typeof _0x55f768.batchSubmissionRecords === "object" && !Array.isArray(_0x55f768.batchSubmissionRecords) ? _0x55f768.batchSubmissionRecords : {};
  return Object.entries(_0x4203b0).sort(([_0x36f553], [_0xac0cae]) => _0x36f553.localeCompare(_0xac0cae)).flatMap(([_0x318f83, _0x172ec4]) => {
    const text2 = normalizeText(_0x318f83) || normalizeText(_0x172ec4?.batchKey);
    const storyAssetPaidBatchBlockStatus = normalizeStoryAssetPaidBatchBlockStatus(_0x172ec4);
    if (!text2 || !storyAssetPaidBatchBlockStatus) {
      return [];
    }
    const text = normalizeText(_0x172ec4?.stage);
    const text3 = normalizeText(_0x172ec4?.batchId) || text2;
    return [{
      batchKey: text2,
      batchId: text3,
      stage: text,
      kinds: Array.isArray(_0x172ec4?.kinds) ? [...new Set(_0x172ec4.kinds.map(normalizeText).filter(Boolean))] : [],
      status: storyAssetPaidBatchBlockStatus,
      label: getStoryAssetBatchStageLabel(text) + " " + text3,
      reason: normalizeText(_0x172ec4?.status) === "response-received" ? STORY_ASSET_EMPTY_PAID_RESPONSE_REASON : STORY_ASSET_PAID_RERUN_BLOCK_REASONS[storyAssetPaidBatchBlockStatus]
    }];
  });
}
function canLocallyRevalidateStoryAssetLane(_0xbec7d2, _0x433de3) {
  return Boolean(_0x433de3?.status === "blocked-paid-response" && normalizeText(_0xbec7d2?.rawResponsesByKind?.[_0x433de3.kind]));
}
function canLocallyRevalidateStoryAssetBatch(_0x382068, _0x233acd) {
  const _0x38eb6b = _0x382068?.batchSubmissionRecords?.[_0x233acd?.batchKey];
  return Boolean(_0x233acd?.status === "blocked-paid-response" && normalizeText(_0x38eb6b?.rawResponse));
}
function canLocallyRevalidateEveryStoryAssetBlocker(_0x4a98c5, _0x583520, _0x57fe3a) {
  const _0x83c3dd = _0x583520.length + _0x57fe3a.length;
  return Boolean(_0x83c3dd && _0x583520.every(_0x20f714 => canLocallyRevalidateStoryAssetLane(_0x4a98c5, _0x20f714)) && _0x57fe3a.every(_0x122c0f => canLocallyRevalidateStoryAssetBatch(_0x4a98c5, _0x122c0f)));
}
export function createStoryAssetPaidRerunChoiceDescriptor(_0x2f216f = [], _0x326411 = [], {
  allowLocalRevalidate = false
} = {}) {
  const _0x281c4b = Array.isArray(_0x2f216f) ? _0x2f216f : [];
  const _0x168595 = Array.isArray(_0x326411) ? _0x326411 : [];
  const _0x5b55ce = _0x281c4b.map(_0xd37323 => normalizeText(_0xd37323?.label) + "：" + normalizeText(_0xd37323?.reason)).filter(_0x51f72d => _0x51f72d !== "：").join("；");
  const _0x20094e = _0x168595.map(_0x484cab => normalizeText(_0x484cab?.label) + "：" + normalizeText(_0x484cab?.reason)).filter(_0x2c4ec6 => _0x2c4ec6 !== "：").join("；");
  const _0x5f23a2 = _0x281c4b.length + _0x168595.length;
  const _0x243ddd = _0x168595.length ? _0x5f23a2 + " 项" : _0x281c4b.length + " 路";
  return {
    title: _0x168595.length ? "处理已阻断的素材批次" : "处理已阻断的素材线路",
    message: [_0x5b55ce, _0x20094e, allowLocalRevalidate ? "免费本地重校验不会调用 API" : "以上阻断项没有可安全复验的完整本地结果", "确认重跑将仅重新调用以上 " + _0x243ddd + " API，可能再次计费；" + (_0x168595.length ? "成功线路和批次" : "成功线路") + "会直接复用，原始结果会保留"].filter(Boolean).join("。"),
    choices: [{
      label: "取消",
      value: null,
      autofocus: true
    }, ...(allowLocalRevalidate ? [{
      label: "免费本地重校验",
      value: "local-revalidate"
    }] : []), {
      label: "确认仅重跑 " + _0x243ddd,
      value: "paid-rerun",
      primary: true
    }]
  };
}
export function createStoryAssetPaidRerunChoiceGate() {
  let _0x5284f9 = false;
  return async function _0x1ba520({
    draft = {},
    requestChoice: _0x2c8f13,
    isCurrent = () => true
  } = {}) {
    const storyAssetPaidRerunBlockedLanes = getStoryAssetPaidRerunBlockedLanes(draft);
    const storyAssetPaidRerunBlockedBatches = getStoryAssetPaidRerunBlockedBatches(draft);
    if (!storyAssetPaidRerunBlockedLanes.length && !storyAssetPaidRerunBlockedBatches.length) {
      return {
        action: "not-blocked",
        blockedLanes: storyAssetPaidRerunBlockedLanes,
        blockedBatches: storyAssetPaidRerunBlockedBatches,
        paidRerunAuthorization: null
      };
    }
    if (_0x5284f9) {
      return {
        action: "busy",
        blockedLanes: storyAssetPaidRerunBlockedLanes,
        blockedBatches: storyAssetPaidRerunBlockedBatches,
        paidRerunAuthorization: null
      };
    }
    _0x5284f9 = true;
    try {
      const canLocallyRevalidateEveryStoryAssetBlocker2 = canLocallyRevalidateEveryStoryAssetBlocker(draft, storyAssetPaidRerunBlockedLanes, storyAssetPaidRerunBlockedBatches);
      const _0x240134 = typeof _0x2c8f13 === "function" ? await _0x2c8f13(createStoryAssetPaidRerunChoiceDescriptor(storyAssetPaidRerunBlockedLanes, storyAssetPaidRerunBlockedBatches, {
        allowLocalRevalidate: canLocallyRevalidateEveryStoryAssetBlocker2
      })) : null;
      if (typeof isCurrent === "function" && !isCurrent()) {
        return {
          action: "stale",
          blockedLanes: storyAssetPaidRerunBlockedLanes,
          blockedBatches: storyAssetPaidRerunBlockedBatches,
          paidRerunAuthorization: null
        };
      }
      if (_0x240134 === "local-revalidate" && canLocallyRevalidateEveryStoryAssetBlocker2) {
        return {
          action: _0x240134,
          blockedLanes: storyAssetPaidRerunBlockedLanes,
          blockedBatches: storyAssetPaidRerunBlockedBatches,
          paidRerunAuthorization: null
        };
      }
      if (_0x240134 === "paid-rerun") {
        return {
          action: _0x240134,
          blockedLanes: storyAssetPaidRerunBlockedLanes,
          blockedBatches: storyAssetPaidRerunBlockedBatches,
          paidRerunAuthorization: {
            confirmed: true,
            ...(storyAssetPaidRerunBlockedLanes.length ? {
              authorizedKinds: storyAssetPaidRerunBlockedLanes.map(_0x3b8a32 => _0x3b8a32.kind)
            } : {}),
            ...(storyAssetPaidRerunBlockedBatches.length ? {
              authorizedBatchIds: storyAssetPaidRerunBlockedBatches.map(_0x227ad7 => _0x227ad7.batchKey)
            } : {})
          }
        };
      }
      return {
        action: "cancelled",
        blockedLanes: storyAssetPaidRerunBlockedLanes,
        blockedBatches: storyAssetPaidRerunBlockedBatches,
        paidRerunAuthorization: null
      };
    } finally {
      _0x5284f9 = false;
    }
  };
}
function getStoryAssetEvidenceProgress(_0x3af851 = {}) {
  const text = normalizeText(_0x3af851?.progress?.stage || _0x3af851?.phase);
  const _0xa6d2ad = Math.max(0, Math.trunc(Number(_0x3af851?.progress?.current) || 0));
  const _0x44e6ce = Math.max(0, Math.trunc(Number(_0x3af851?.progress?.total) || 0));
  const _0x1cee6f = Array.isArray(_0x3af851?.inventory?.assets) ? _0x3af851.inventory.assets : [];
  const _0x2d416a = Array.isArray(_0x3af851?.completedAssets) ? _0x3af851.completedAssets : [];
  const _0x446140 = ["inventory", "repair"].includes(text);
  const _0x4dad76 = _0x446140 && _0x44e6ce ? _0x44e6ce : _0x1cee6f.length || _0x44e6ce;
  const _0x5b0b09 = Math.min(_0x4dad76, _0x446140 ? _0xa6d2ad : Math.max(_0x2d416a.length, _0xa6d2ad));
  return {
    stage: _0x446140 ? "inventory" : "detail",
    completed: _0x5b0b09,
    total: _0x4dad76,
    remaining: Math.max(0, _0x4dad76 - _0x5b0b09)
  };
}
export function isStoryAssetPlannedContinuationDraft(_0x5a2b9b = {}) {
  if (!/^evidence-batched-api-v\d+$/u.test(normalizeText(_0x5a2b9b?.strategy))) {
    return false;
  }
  if (normalizeText(_0x5a2b9b?.status) !== "partial") {
    return false;
  }
  if (Array.isArray(_0x5a2b9b?.failures) && _0x5a2b9b.failures.length) {
    return false;
  }
  if (getStoryAssetPaidRerunBlockedLanes(_0x5a2b9b).length || getStoryAssetPaidRerunBlockedBatches(_0x5a2b9b).length) {
    return false;
  }
  return getStoryAssetEvidenceProgress(_0x5a2b9b).remaining > 0;
}
function getStoryAssetExtractionErrorLabel(_0x42e4b4 = "") {
  if (_0x42e4b4 === "auth") {
    return "认证失败";
  }
  if (_0x42e4b4 === "timeout") {
    return "超时";
  }
  if (_0x42e4b4 === "rate-limit") {
    return "限流";
  }
  if (_0x42e4b4 === "length") {
    return "输出截断";
  }
  if (_0x42e4b4 === "call-limit") {
    return "达到调用上限";
  }
  if (_0x42e4b4 === "validation") {
    return "结果校验失败";
  }
  if (_0x42e4b4 === "invalid-json") {
    return "格式错误";
  }
  if (_0x42e4b4 === "local-model") {
    return "本地模型不可用";
  }
  return "请求失败";
}
export function getStoryAssetExperimentalDraftDisplay(_0x2e6122 = {}) {
  if (_0x2e6122?.strategy === "local-pp-uie-v1") {
    const _0x29d94c = Array.isArray(_0x2e6122?.failures) ? _0x2e6122.failures : [];
    const text = normalizeText(_0x2e6122?.progress?.message);
    const _0x27a4d7 = _0x29d94c.slice(0, 3).map(_0x4f08b5 => {
      const text2 = normalizeText(_0x4f08b5?.batchId);
      return "本地扫描" + (text2 ? " " + text2 : "") + "：" + getStoryAssetExtractionErrorLabel(normalizeText(_0x4f08b5?.errorType));
    }).join(" · ");
    const text2 = normalizeText(_0x2e6122?.status);
    const _0x571745 = Boolean(text || _0x27a4d7 || ["in-progress", "failed"].includes(text2));
    return {
      hasProgress: _0x571745,
      failureCount: _0x29d94c.length,
      retryCount: text2 === "completed" ? 0 : 1,
      summary: [text, _0x27a4d7].filter(Boolean).join(" · "),
      actionLabel: text2 === "completed" ? "开发测试" : "继续开发测试"
    };
  }
  if (_0x2e6122?.strategy === "inventory-only-v4") {
    const _0x495b12 = Array.isArray(_0x2e6122?.failures) ? _0x2e6122.failures : [];
    const set = new Set(_0x495b12.map(_0x92af78 => normalizeText(_0x92af78?.batchId) || JSON.stringify(_0x92af78?.assetRefs || [])));
    const text = normalizeText(_0x2e6122?.progress?.message);
    const _0x2520a2 = _0x495b12.slice(0, 3).map(_0x3252ff => {
      const _0x33b301 = _0x3252ff?.stage === "repair" ? "归并校验" : "清单";
      const text2 = normalizeText(_0x3252ff?.batchLabel || _0x3252ff?.batchId);
      return "" + _0x33b301 + (text2 ? " " + text2 : "") + "：" + getStoryAssetExtractionErrorLabel(normalizeText(_0x3252ff?.errorType));
    }).join(" · ");
    const size = set.size;
    const text2 = normalizeText(_0x2e6122?.status);
    const _0xdd7c4f = Boolean(text || _0x2520a2 || ["in-progress", "partial", "failed"].includes(text2));
    return {
      hasProgress: _0xdd7c4f,
      failureCount: size,
      retryCount: size || (text2 === "completed" ? 0 : 1),
      summary: _0x2520a2 || text,
      actionLabel: size ? "重试未完成窗口（" + size + "）" : text2 === "completed" ? "提取角色、场景与道具" : "继续素材提取"
    };
  }
  if (/^evidence-batched-api-v\d+$/u.test(normalizeText(_0x2e6122?.strategy))) {
    const {
      stage: stage,
      completed: completed,
      total: total,
      remaining: remaining
    } = getStoryAssetEvidenceProgress(_0x2e6122);
    const _0x209dec = Array.isArray(_0x2e6122?.failures) ? _0x2e6122.failures : [];
    const _0x46760a = getStoryAssetPaidRerunBlockedLanes(_0x2e6122).length + getStoryAssetPaidRerunBlockedBatches(_0x2e6122).length;
    const _0x45c2af = _0x209dec[0];
    const _0x4d8127 = normalizeText(_0x45c2af?.errorType) === "incomplete-output" || /资产细化结果必须与当前批次资产数量完全一致|缺少\s*\d+\s*个资产结果/u.test(normalizeText(_0x45c2af?.errorMessage));
    const _0x3c8da3 = /角色 role 只能是主角、配角、反派或路人/u.test(normalizeText(_0x45c2af?.errorMessage));
    const text = normalizeText(_0x2e6122?.progress?.message);
    const _0x4725e8 = total ? (stage === "inventory" ? "清单：已覆盖" : "素材：已完成") + " " + completed + "/" + total + " " + (stage === "inventory" ? "场" : "个") + (remaining ? " · 剩余 " + remaining + " " + (stage === "inventory" ? "场" : "个") + "待继续" : "") + (_0x4d8127 ? " · 上批输出不完整，未自动重试" : _0x3c8da3 ? " · 上批被旧角色分类规则拦截，现已修复" : normalizeText(_0x45c2af?.errorType) === "validation" ? " · 上批结果校验未通过，未自动重试" : "") : text;
    return {
      hasProgress: Boolean(_0x46760a || _0x4725e8 || text),
      failureCount: _0x209dec.length,
      retryCount: _0x46760a || remaining,
      summary: _0x4725e8 || text,
      actionLabel: _0x46760a ? "处理已阻断（" + _0x46760a + "）" : remaining ? "继续剩余 " + remaining + " " + (stage === "inventory" ? "场" : "个") : normalizeText(_0x2e6122?.status) === "completed" ? "提取角色、场景与道具" : "继续素材提取"
    };
  }
  const _0x2c0529 = _0x2e6122?.kindStates && typeof _0x2e6122.kindStates === "object" ? _0x2e6122.kindStates : {};
  const storyAssetPaidRerunBlockedLanes = getStoryAssetPaidRerunBlockedLanes(_0x2e6122);
  const map = new Map(storyAssetPaidRerunBlockedLanes.map(_0xa8820d => [_0xa8820d.kind, _0xa8820d]));
  const _0x1ea773 = STORY_ASSET_KIND_DISPLAY.map(({
    kind: _0x3abefa,
    label: _0xf6b4b1
  }) => {
    const response_e68aa6 = _0x2c0529[_0x3abefa] || {};
    const text = normalizeText(response_e68aa6.status);
    const response_d63090 = map.get(_0x3abefa);
    if (response_d63090) {
      return {
        kind: _0x3abefa,
        status: response_d63090.status,
        text: _0xf6b4b1 + "：" + response_d63090.reason
      };
    }
    if (text === "succeeded") {
      return {
        kind: _0x3abefa,
        status: text,
        text: _0xf6b4b1 + "：成功 " + Math.max(0, Number(response_e68aa6.assetCount) || 0) + " 个"
      };
    }
    if (text === "failed") {
      return {
        kind: _0x3abefa,
        status: text,
        text: _0xf6b4b1 + "：" + getStoryAssetExtractionErrorLabel(normalizeText(response_e68aa6.errorType))
      };
    }
    if (text === "running") {
      return {
        kind: _0x3abefa,
        status: text,
        text: _0xf6b4b1 + "：处理中"
      };
    }
    if (text === "pending") {
      return {
        kind: _0x3abefa,
        status: text,
        text: _0xf6b4b1 + "：待处理"
      };
    }
    return {
      kind: _0x3abefa,
      status: "",
      text: ""
    };
  });
  const _0x4abf98 = _0x1ea773.filter(_0x41a6ba => _0x41a6ba.text);
  const _0xc28ac3 = _0x1ea773.filter(response_33b1f0 => response_33b1f0.status === "failed").length;
  const _0x17646e = _0x1ea773.filter(response_eab6ab => response_eab6ab.status && response_eab6ab.status !== "succeeded").length;
  const _0x56f9e2 = storyAssetPaidRerunBlockedLanes.length;
  const storyAssetModelChangeRerunKinds = getStoryAssetModelChangeRerunKinds(_0x2e6122);
  const _0x1fe91c = storyAssetModelChangeRerunKinds.length > 0;
  const _0x16c6a5 = STORY_ASSET_KIND_DISPLAY.filter(({
    kind: _0x2c8b78
  }) => storyAssetModelChangeRerunKinds.includes(_0x2c8b78)).map(({
    label: _0x5588a9
  }) => _0x5588a9).join("、");
  const _0x450725 = STORY_ASSET_KIND_DISPLAY.filter(({
    kind: _0x228b21
  }) => normalizeText(_0x2c0529[_0x228b21]?.status) === "succeeded").map(({
    label: _0x18ce51
  }) => _0x18ce51).join("、");
  const _0x5df2d8 = _0x1fe91c ? _0x16c6a5 + "自动纠错后仍未返回合格结果；建议切换文本模型后仅重试" + _0x16c6a5 + (_0x450725 ? "，" + _0x450725 + "结果已保留" : "") : "";
  const isStoryAssetLocalQualityRevalidationDraft2 = isStoryAssetLocalQualityRevalidationDraft(_0x2e6122);
  const _0x1b0aa8 = isStoryAssetLocalQualityRevalidationDraft2 ? "付费提取结果已保留，待按最新规则本地复验" : "";
  return {
    hasProgress: Boolean(_0x1b0aa8 || _0x4abf98.length),
    failureCount: _0xc28ac3,
    retryCount: _0x17646e,
    summary: [_0x1b0aa8, ..._0x4abf98.map(_0x1684a3 => _0x1684a3.text), _0x5df2d8].filter(Boolean).join(" · "),
    actionLabel: _0x1fe91c && _0x56f9e2 === storyAssetModelChangeRerunKinds.length ? "换模型后仅重试" + _0x16c6a5 : _0x56f9e2 ? "处理已阻断（" + _0x56f9e2 + "）" : isStoryAssetLocalQualityRevalidationDraft2 ? "重新校验（不调用 API）" : _0xc28ac3 ? "重试失败项（" + _0xc28ac3 + "）" : _0x17646e ? "继续提取（" + _0x17646e + "）" : "提取角色、场景与道具",
    ...(_0x1fe91c ? {
      needsModelChange: true,
      modelChangeKinds: storyAssetModelChangeRerunKinds
    } : {})
  };
}
export function isStoryAssetLocalQualityRevalidationDraft(_0x4f868d = {}) {
  if (!_0x4f868d || typeof _0x4f868d !== "object") {
    return false;
  }
  if (_0x4f868d.qualityReview && typeof _0x4f868d.qualityReview === "object") {
    return normalizeText(_0x4f868d.qualityReview.recoveryMode) !== "paid-rerun-required";
  }
  const _0x2d03ab = _0x4f868d.kindStates && typeof _0x4f868d.kindStates === "object" ? _0x4f868d.kindStates : {};
  const _0x2247a9 = _0x4f868d.assetsByKind && typeof _0x4f868d.assetsByKind === "object" ? _0x4f868d.assetsByKind : {};
  let _0x7e6343 = false;
  const _0x53c349 = STORY_ASSET_KINDS.every(_0x252072 => {
    const response_37fcc6 = _0x2d03ab[_0x252072] || {};
    if (normalizeText(response_37fcc6.status) === "succeeded") {
      return true;
    }
    const isArray = normalizeText(response_37fcc6.status) === "failed" && normalizeText(response_37fcc6.errorType) === "validation" && Array.isArray(_0x2247a9[_0x252072]);
    if (isArray) {
      _0x7e6343 = true;
    }
    return isArray;
  });
  return _0x7e6343 && _0x53c349;
}
