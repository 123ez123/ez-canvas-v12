import { getHardRequiredStoryAssetNamesForScene, getHardRequiredStorySceneRefs } from "./storyAssetRequirementEvidence.js";
import { createStoryAssetPromptContracts } from "./storyAssetExtractionRequest.js";
import { stripStoryAssetInternalEvidenceMetadata } from "../utils/storyAssetPublicText.js";
export const STORY_ASSET_EVIDENCE_BODY_MAX_CHARACTERS = 12000;
export const STORY_ASSET_CANDIDATE_MAX_ITEMS_PER_KIND = 64;
export const STORY_ASSET_CANDIDATE_MAX_CHARACTERS_PER_KIND = 8000;
export const STORY_ASSET_FOCUSED_MAX_OUTPUT_TOKENS = 16384;
const STORY_ASSET_OUTPUT_BASE_TOKENS = 768;
const STORY_ASSET_OUTPUT_TOKENS_PER_REQUIRED = Object.freeze({
  character: 720,
  scene: 480,
  prop: 420
});
const STORY_ASSET_VERBOSE_OUTPUT_SAFE_RATIO = 0.8;
const STORY_ASSET_VERBOSE_MAX_ITEMS_PER_KIND = 16;
const STORY_ASSET_COMPACT_OUTPUT_SAFE_RATIO = 0.8;
const STORY_ASSET_COMPACT_OUTPUT_BASE_TOKENS = 128;
const STORY_ASSET_COMPACT_OUTPUT_TOKENS_PER_ASSET = Object.freeze({
  character: 768,
  scene: 576,
  prop: 512
});
function cloneValue(_0x4da190) {
  if (!_0x4da190 || typeof _0x4da190 !== "object") {
    return _0x4da190;
  }
  try {
    return JSON.parse(JSON.stringify(_0x4da190));
  } catch {
    return _0x4da190;
  }
}
function normalizeText(_0x5d578a) {
  if (typeof _0x5d578a === "string") {
    return _0x5d578a.trim();
  } else {
    return "";
  }
}
function selectFairStoryAssetCandidateSubset(_0xc6e26f = [], _0x3ba1ce = 0) {
  const _0x45574f = Array.isArray(_0xc6e26f) ? _0xc6e26f : [];
  const _0x1f8b84 = Math.max(0, Math.trunc(Number(_0x3ba1ce) || 0));
  if (_0x45574f.length <= _0x1f8b84) {
    return _0x45574f;
  }
  if (!_0x1f8b84) {
    return [];
  }
  const _0x189d2e = [];
  const set = new Set();
  const _0x498371 = _0x1bd07d => {
    const _0x1df75a = Math.max(0, Math.min(_0x45574f.length - 1, Math.trunc(_0x1bd07d)));
    if (set.has(_0x1df75a) || _0x189d2e.length >= _0x1f8b84) {
      return;
    }
    set.add(_0x1df75a);
    _0x189d2e.push(_0x1df75a);
  };
  _0x498371(0);
  _0x498371(Math.floor((_0x45574f.length - 1) / 2));
  _0x498371(_0x45574f.length - 1);
  while (_0x189d2e.length < _0x1f8b84) {
    let _0x28bb8f = -1;
    let _0x5dcbcd = -1;
    for (let _0x4705e0 = 0; _0x4705e0 < _0x45574f.length; _0x4705e0 += 1) {
      if (set.has(_0x4705e0)) {
        continue;
      }
      const _0x15f4bc = Math.min(..._0x189d2e.map(_0x3cb855 => Math.abs(_0x3cb855 - _0x4705e0)));
      if (_0x15f4bc > _0x5dcbcd) {
        _0x28bb8f = _0x4705e0;
        _0x5dcbcd = _0x15f4bc;
      }
    }
    _0x498371(_0x28bb8f);
  }
  return _0x189d2e.map(_0x83cab9 => _0x45574f[_0x83cab9]);
}
function selectFairCompactCandidatesWithinSerializedBudget(_0x2bf0cb, _0x570215 = [], _0x4409d5 = Number.POSITIVE_INFINITY, _0x5282f3 = STORY_ASSET_CANDIDATE_MAX_CHARACTERS_PER_KIND) {
  const _0x25f513 = Array.isArray(_0x570215) ? _0x570215 : [];
  const _0x1f487f = Number.isFinite(Number(_0x4409d5)) ? Math.max(0, Math.min(_0x25f513.length, Math.trunc(Number(_0x4409d5) || 0))) : _0x25f513.length;
  const _0x3e8a1f = Math.max(0, Math.trunc(Number(_0x5282f3) || 0));
  for (let _0x453786 = _0x1f487f; _0x453786 >= 0; _0x453786 -= 1) {
    const fairStoryAssetCandidateSubset = selectFairStoryAssetCandidateSubset(_0x25f513, _0x453786);
    const payload = createStoryAssetPromptContracts([_0x2bf0cb], null, {
      [_0x2bf0cb]: fairStoryAssetCandidateSubset
    }, null, {
      includeClientKeys: true
    }).payload;
    if (JSON.stringify(payload.candidateAssets || []).length <= _0x3e8a1f) {
      return fairStoryAssetCandidateSubset;
    }
  }
  return [];
}
function sampleTextAcrossValue(_0x162b5e = "", _0x44d2cc = 0) {
  const text = normalizeText(_0x162b5e);
  const _0x23a7f1 = Math.max(0, Math.trunc(Number(_0x44d2cc) || 0));
  if (!_0x23a7f1 || !text) {
    return "";
  }
  if (text.length <= _0x23a7f1) {
    return text;
  }
  if (_0x23a7f1 < 12) {
    return text.slice(0, _0x23a7f1);
  }
  const _0x1e5308 = "\n…\n";
  const _0x26627d = _0x23a7f1 - _0x1e5308.length * 2;
  const _0x1108ee = Math.ceil(_0x26627d / 3);
  const _0x365f63 = Math.floor(_0x26627d / 3);
  const _0xd30d2e = Math.max(1, _0x26627d - _0x1108ee - _0x365f63);
  const _0x470268 = Math.max(_0x1108ee, Math.floor((text.length - _0x365f63) / 2));
  return [text.slice(0, _0x1108ee), text.slice(_0x470268, _0x470268 + _0x365f63), text.slice(-_0xd30d2e)].join(_0x1e5308).slice(0, _0x23a7f1);
}
function allocateFairStoryEvidenceCharacters(_0x4e6489 = [], _0x4130ca = 0) {
  const _0x5bf589 = _0x4e6489.map(_0x529c00 => normalizeText(_0x529c00).length);
  const _0x87229c = _0x5bf589.map(() => 0);
  let _0x2f6c32 = Math.max(0, Math.trunc(Number(_0x4130ca) || 0));
  let _0x2da0be = _0x5bf589.map((_0x40a784, _0x8fb7bb) => ({
    index: _0x8fb7bb,
    length: _0x40a784
  })).filter(({
    length: _0x509514
  }) => _0x509514 > 0);
  while (_0x2f6c32 > 0 && _0x2da0be.length) {
    const _0xf3067c = Math.max(1, Math.floor(_0x2f6c32 / _0x2da0be.length));
    const _0xe3599e = [];
    for (const _0x3bb3f9 of _0x2da0be) {
      if (_0x2f6c32 <= 0) {
        break;
      }
      const _0xdad6fc = _0x3bb3f9.length - _0x87229c[_0x3bb3f9.index];
      const _0x52eee1 = Math.min(_0xdad6fc, _0xf3067c, _0x2f6c32);
      _0x87229c[_0x3bb3f9.index] += _0x52eee1;
      _0x2f6c32 -= _0x52eee1;
      if (_0x87229c[_0x3bb3f9.index] < _0x3bb3f9.length) {
        _0xe3599e.push(_0x3bb3f9);
      }
    }
    _0x2da0be = _0xe3599e;
  }
  return _0x87229c;
}
export function createBudgetedStoryAssetEvidenceProject(_0x10b5d2 = {}, _0x3a265a = [], {
  requirementEvidence = null,
  includeAllSceneHeadings = false,
  includeAllSceneCharacters = false,
  bodyCharacterBudget = STORY_ASSET_EVIDENCE_BODY_MAX_CHARACTERS
} = {}) {
  const _0x779a19 = Array.isArray(_0x3a265a) ? _0x3a265a : [];
  const set = new Set(getHardRequiredStorySceneRefs(requirementEvidence || {}));
  const _0x3111e8 = _0x779a19.map(_0x322104 => stripStoryAssetInternalEvidenceMetadata(_0x322104?.body));
  const _0x21d085 = allocateFairStoryEvidenceCharacters(_0x3111e8, bodyCharacterBudget);
  const map = new Map();
  _0x779a19.forEach((_0x5b5314, _0x227128) => {
    map.set(normalizeText(_0x5b5314?.ref), sampleTextAcrossValue(_0x3111e8[_0x227128], _0x21d085[_0x227128]));
  });
  const map2 = new Map();
  _0x779a19.forEach(_0x44851a => {
    const text = normalizeText(_0x44851a?.episodeRef);
    if (!text) {
      return;
    }
    const _0x5063a6 = map2.get(text) || [];
    _0x5063a6.push(_0x44851a);
    map2.set(text, _0x5063a6);
  });
  return {
    ...cloneValue(_0x10b5d2),
    chapters: (Array.isArray(_0x10b5d2?.chapters) ? _0x10b5d2.chapters : []).map(_0x4fc6b5 => {
      const _0x3fec0d = map2.get(normalizeText(_0x4fc6b5?.id)) || [];
      return {
        ..._0x4fc6b5,
        content: _0x3fec0d.map(_0x5a5a7a => {
          const text = normalizeText(_0x5a5a7a?.ref);
          const _0x59ed5a = includeAllSceneCharacters ? Array.isArray(_0x5a5a7a?.characters) ? _0x5a5a7a.characters : [] : getHardRequiredStoryAssetNamesForScene(requirementEvidence || {}, "character", text);
          return [includeAllSceneHeadings || set.has(text) ? "场景：" + normalizeText(_0x5a5a7a?.heading) : "", _0x59ed5a.length ? "已知出场角色：" + _0x59ed5a.join("、") : "", map.get(text) || ""].filter(Boolean).join("\n");
        }).join("\n\n")
      };
    })
  };
}
function updateFingerprint(_0x2eaccf, _0x2f6431) {
  const _0x43cde8 = String(_0x2f6431 ?? "");
  let _0x4d9208 = _0x2eaccf >>> 0;
  for (let _0x13e2ad = 0; _0x13e2ad < _0x43cde8.length; _0x13e2ad += 1) {
    _0x4d9208 ^= _0x43cde8.charCodeAt(_0x13e2ad);
    _0x4d9208 = Math.imul(_0x4d9208, 16777619);
  }
  return _0x4d9208 >>> 0;
}
export function createStoryAssetAuthoritativeSourceFingerprint(_0x2d7be3 = []) {
  const _0x2fe2d9 = Array.isArray(_0x2d7be3) ? _0x2d7be3 : [];
  let _0x4c4e39 = 2166136261;
  let _0x298ad5 = 0;
  _0x2fe2d9.forEach(_0x347b25 => {
    [_0x347b25?.ref, _0x347b25?.episodeRef, _0x347b25?.source, _0x347b25?.heading, ...(Array.isArray(_0x347b25?.characters) ? _0x347b25.characters : []), _0x347b25?.body].forEach(_0x78d957 => {
      const _0x5d2573 = String(_0x78d957 ?? "");
      _0x298ad5 += _0x5d2573.length;
      _0x4c4e39 = updateFingerprint(_0x4c4e39, _0x5d2573);
      _0x4c4e39 = updateFingerprint(_0x4c4e39, "\0");
    });
  });
  return "source-v1-" + _0x2fe2d9.length + "-" + _0x298ad5 + "-" + _0x4c4e39.toString(16);
}
export function estimateStoryAssetFocusedOutputTokens({
  kind = "",
  requiredAssetCount = 0,
  candidateAssetCount = 0
} = {}) {
  const scene = STORY_ASSET_OUTPUT_TOKENS_PER_REQUIRED[kind] || STORY_ASSET_OUTPUT_TOKENS_PER_REQUIRED.scene;
  return STORY_ASSET_OUTPUT_BASE_TOKENS + Math.max(0, Math.trunc(Number(requiredAssetCount) || 0)) * scene + Math.max(0, Math.trunc(Number(candidateAssetCount) || 0)) * scene;
}
export function estimateStoryAssetCompactOutputTokens({
  kind = "",
  requiredAssetCount = 0,
  candidateAssetCount = 0
} = {}) {
  const scene = STORY_ASSET_COMPACT_OUTPUT_TOKENS_PER_ASSET[kind] || STORY_ASSET_COMPACT_OUTPUT_TOKENS_PER_ASSET.scene;
  return STORY_ASSET_COMPACT_OUTPUT_BASE_TOKENS + (Math.max(0, Math.trunc(Number(requiredAssetCount) || 0)) + Math.max(0, Math.trunc(Number(candidateAssetCount) || 0))) * scene;
}
export function resolveStoryAssetFocusedOutputMode({
  requiredAssetNamesByKind = {},
  candidateAssetsByKind = {},
  maxOutputTokens = STORY_ASSET_FOCUSED_MAX_OUTPUT_TOKENS
} = {}) {
  const _0x3c8f83 = Math.max(1, Math.trunc(Number(maxOutputTokens) || 0));
  const _0x183ca6 = Math.max(1, Math.floor(_0x3c8f83 * STORY_ASSET_VERBOSE_OUTPUT_SAFE_RATIO));
  const _0x31318e = Math.max(1, Math.floor(_0x3c8f83 * STORY_ASSET_COMPACT_OUTPUT_SAFE_RATIO));
  const _0x2d862b = Object.fromEntries(["character", "scene", "prop"].map(_0x1a8584 => {
    const _0x1378d1 = _0x543b38 => normalizeText(_0x543b38).normalize("NFKC").replace(/[^\p{L}\p{N}]+/gu, "").toLowerCase();
    const set = new Set((Array.isArray(requiredAssetNamesByKind?.[_0x1a8584]) ? requiredAssetNamesByKind[_0x1a8584] : []).map(_0x1378d1).filter(Boolean));
    const set2 = new Set();
    const _0x199350 = (Array.isArray(candidateAssetsByKind?.[_0x1a8584]) ? candidateAssetsByKind[_0x1a8584] : []).filter(_0x5cc5dc => {
      const _0x1b3516 = _0x1378d1(_0x5cc5dc && typeof _0x5cc5dc === "object" ? _0x5cc5dc.name : _0x5cc5dc);
      if (!_0x1b3516 || set.has(_0x1b3516) || set2.has(_0x1b3516)) {
        return false;
      }
      set2.add(_0x1b3516);
      return true;
    });
    return [_0x1a8584, _0x199350];
  }));
  const _0x599b9b = ["character", "scene", "prop"].map(_0x16e6d1 => {
    const _0x23ea18 = Array.isArray(requiredAssetNamesByKind?.[_0x16e6d1]) ? requiredAssetNamesByKind[_0x16e6d1].length : 0;
    const _0x40cfa4 = Array.isArray(_0x2d862b?.[_0x16e6d1]) ? _0x2d862b[_0x16e6d1].length : 0;
    return {
      kind: _0x16e6d1,
      requiredAssetCount: _0x23ea18,
      candidateAssetCount: _0x40cfa4,
      verboseOutputTokens: estimateStoryAssetFocusedOutputTokens({
        kind: _0x16e6d1,
        requiredAssetCount: _0x23ea18,
        candidateAssetCount: _0x40cfa4
      }),
      compactOutputTokens: estimateStoryAssetCompactOutputTokens({
        kind: _0x16e6d1,
        requiredAssetCount: _0x23ea18,
        candidateAssetCount: _0x40cfa4
      })
    };
  });
  const _0x4a8e2d = {};
  const _0x89d686 = {};
  const _0x46f0d4 = _0x599b9b.map(_0x1e5483 => {
    const _0xbc1389 = _0x1e5483.requiredAssetCount + _0x1e5483.candidateAssetCount;
    if (_0xbc1389 <= STORY_ASSET_VERBOSE_MAX_ITEMS_PER_KIND && _0x1e5483.verboseOutputTokens <= _0x183ca6) {
      _0x89d686[_0x1e5483.kind] = "verbose";
      _0x4a8e2d[_0x1e5483.kind] = _0x2d862b[_0x1e5483.kind];
      return {
        ..._0x1e5483,
        mode: "verbose",
        selectedCandidateAssetCount: _0x1e5483.candidateAssetCount
      };
    }
    const _0x1aa7a1 = STORY_ASSET_COMPACT_OUTPUT_TOKENS_PER_ASSET[_0x1e5483.kind];
    const _0x21e675 = Math.max(0, Math.floor((_0x31318e - STORY_ASSET_COMPACT_OUTPUT_BASE_TOKENS) / _0x1aa7a1));
    const _0x23d346 = Math.max(0, _0x21e675 - _0x1e5483.requiredAssetCount);
    _0x4a8e2d[_0x1e5483.kind] = selectFairCompactCandidatesWithinSerializedBudget(_0x1e5483.kind, Array.isArray(_0x2d862b?.[_0x1e5483.kind]) ? _0x2d862b[_0x1e5483.kind] : [], _0x23d346);
    const _0x1c9c35 = _0x4a8e2d[_0x1e5483.kind].length;
    const _0x1ce7ed = estimateStoryAssetCompactOutputTokens({
      kind: _0x1e5483.kind,
      requiredAssetCount: _0x1e5483.requiredAssetCount,
      candidateAssetCount: _0x1c9c35
    });
    _0x89d686[_0x1e5483.kind] = "compact";
    return {
      ..._0x1e5483,
      mode: "compact",
      selectedCandidateAssetCount: _0x1c9c35,
      compactOutputTokens: _0x1ce7ed
    };
  });
  const _0x166891 = _0x46f0d4.find(_0x1f1381 => _0x1f1381.mode === "compact" && _0x1f1381.compactOutputTokens > _0x31318e);
  if (!_0x166891) {
    const set = new Set(Object.values(_0x89d686));
    return {
      mode: set.size === 1 ? [...set][0] : "mixed",
      modeByKind: _0x89d686,
      candidateAssetsByKind: _0x4a8e2d,
      laneDetails: _0x46f0d4,
      maxOutputTokens: _0x3c8f83,
      verboseSafeMaximum: _0x183ca6,
      verboseMaxItemsPerKind: STORY_ASSET_VERBOSE_MAX_ITEMS_PER_KIND,
      compactSafeMaximum: _0x31318e
    };
  }
  const error = new Error(_0x166891.kind + " 资产即使使用紧凑输出仍预计需要 " + (_0x166891.compactOutputTokens + " tokens，超过单次输出容量 ") + (_0x31318e + " 的安全预算；已在调用 API 前安全停止。"));
  error.type = "ASSET_OUTPUT_CAPACITY";
  error.capacityDetails = {
    kind: _0x166891.kind,
    requiredAssetCount: _0x166891.requiredAssetCount,
    candidateAssetCount: _0x166891.candidateAssetCount,
    estimatedOutputTokens: _0x166891.compactOutputTokens,
    verboseEstimatedOutputTokens: _0x166891.verboseOutputTokens,
    maxOutputTokens: _0x3c8f83,
    compactSafeMaximum: _0x31318e,
    attemptedMode: "compact"
  };
  throw error;
}
export function assertStoryAssetFocusedOutputCapacity({
  requiredAssetNamesByKind = {},
  candidateAssetsByKind = {},
  maxOutputTokens = STORY_ASSET_FOCUSED_MAX_OUTPUT_TOKENS
} = {}) {
  const _0x2f28ab = Math.max(1, Math.trunc(Number(maxOutputTokens) || 0));
  for (const _0x550609 of ["character", "scene", "prop"]) {
    const _0x2c575f = Array.isArray(requiredAssetNamesByKind?.[_0x550609]) ? requiredAssetNamesByKind[_0x550609].length : 0;
    const _0x228833 = Array.isArray(candidateAssetsByKind?.[_0x550609]) ? candidateAssetsByKind[_0x550609].length : 0;
    const _0x24ea73 = estimateStoryAssetFocusedOutputTokens({
      kind: _0x550609,
      requiredAssetCount: _0x2c575f,
      candidateAssetCount: _0x228833
    });
    if (_0x24ea73 <= _0x2f28ab) {
      continue;
    }
    const error = new Error(_0x550609 + " 资产预计输出 " + _0x24ea73 + " tokens，超过单次输出容量 " + _0x2f28ab + "；已在调用 API 前安全停止。");
    error.type = "ASSET_OUTPUT_CAPACITY";
    error.capacityDetails = {
      kind: _0x550609,
      requiredAssetCount: _0x2c575f,
      candidateAssetCount: _0x228833,
      estimatedOutputTokens: _0x24ea73,
      maxOutputTokens: _0x2f28ab
    };
    throw error;
  }
}
