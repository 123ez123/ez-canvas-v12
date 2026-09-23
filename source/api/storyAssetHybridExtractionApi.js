import { extractStoryAssetsEvidenceBatched, normalizeStoryAssetExtractionSources, splitDeterministicStorySceneAssetNames } from "./storyAssetExperimentalApi.js";
import { extractStoryAssetsParallel } from "./storyGenerationApi.js";
import { getStorySceneIdentityKey, normalizeStorySceneHeadingIdentity } from "./utils/storySceneIdentity.js";
import { createStoryAssetActionPropCandidates, createStoryAssetOptionalCandidatesByKind, createStoryAssetRequirementEvidencePlan, getHardRequiredStoryAssetNames, getHardRequiredStoryAssetNamesForScene, getHardRequiredStorySceneRefs, getUntrustedUploadFallbackStoryCharacterNames, isNarrativeStoryCharacterFragment } from "./story-generation/storyAssetRequirementEvidence.js";
import { createStoryAssetLocalEvidenceScenes, extractStoryAssetMentionsLocal } from "./storyAssetLocalExtractionApi.js";
import { STORY_ASSET_CANDIDATE_MAX_CHARACTERS_PER_KIND, STORY_ASSET_CANDIDATE_MAX_ITEMS_PER_KIND, STORY_ASSET_EVIDENCE_BODY_MAX_CHARACTERS, STORY_ASSET_FOCUSED_MAX_OUTPUT_TOKENS, createBudgetedStoryAssetEvidenceProject, createStoryAssetAuthoritativeSourceFingerprint, resolveStoryAssetFocusedOutputMode } from "./story-generation/storyAssetHybridBudget.js";
import { createStoryAssetRequiredContractsByKind, lockStoryAssetRequiredSourceChapterIds } from "./story-generation/storyAssetRequiredContracts.js";
import { STORY_ASSET_COMPACT_RESPONSE_SCHEMA_VERSION, createStoryAssetPromptContracts } from "./story-generation/storyAssetExtractionRequest.js";
export { STORY_ASSET_CANDIDATE_MAX_CHARACTERS_PER_KIND, STORY_ASSET_CANDIDATE_MAX_ITEMS_PER_KIND, STORY_ASSET_EVIDENCE_BODY_MAX_CHARACTERS, STORY_ASSET_FOCUSED_MAX_OUTPUT_TOKENS };
export const STORY_ASSET_DIRECT_API_MAX_SOURCE_CHARACTERS = 32000;
const STORY_ASSET_CANDIDATE_INVENTORY_SCHEMA_VERSION = 1;
const STORY_ASSET_PUBLIC_PROMPT_MAX_CHARACTERS = 1200;
const STORY_ASSET_SOURCE_COPY_WINDOW_CHARACTERS = 64;
const STORY_ASSET_HYBRID_QUALITY_POLICY_VERSION = 7;
const STORY_ASSET_QUALITY_REVIEW_SCHEMA_VERSION = 2;
const STORY_ASSET_QUALITY_RECOVERY_PAID_RERUN = "paid-rerun-required";
const STORY_ASSET_PARALLEL_DRAFT_STRATEGY = "kind-detailed-parallel-v1";
const STORY_ASSET_EVIDENCE_BATCHED_DRAFT_STRATEGY = "evidence-batched-api-v2";
function cloneValue(_0x2e4d3d) {
  if (!_0x2e4d3d || typeof _0x2e4d3d !== "object") {
    return _0x2e4d3d;
  }
  return JSON.parse(JSON.stringify(_0x2e4d3d));
}
function hasSameStoryAssetAuthoritativeContent(_0x2bc3ba, _0xb3267f) {
  if (!Array.isArray(_0x2bc3ba) || !Array.isArray(_0xb3267f)) {
    return false;
  }
  if (_0x2bc3ba.length !== _0xb3267f.length) {
    return false;
  }
  const _0x33cba4 = ["ref", "episodeRef", "source", "heading", "body"];
  return _0x2bc3ba.every((_0x17a7b8, _0x205af2) => {
    const _0x233ea8 = _0xb3267f[_0x205af2];
    return _0x33cba4.every(_0x5b5af8 => String(_0x17a7b8?.[_0x5b5af8] ?? "") === String(_0x233ea8?.[_0x5b5af8] ?? ""));
  });
}
function createStoryAssetFocusedContractSnapshot(_0x5d110e, {
  requiredAssetNamesByKind: _0x4c8ae8,
  requiredAssetsByKind: _0x3889d5,
  candidateAssetsByKind: _0x467f2e,
  responseModeByKind: _0xbaa802
}) {
  const _0x1ac5c8 = _0xbaa802?.[_0x5d110e] === "compact" ? "compact" : "verbose";
  const payload = createStoryAssetPromptContracts([_0x5d110e], _0x4c8ae8, _0x467f2e, _0x3889d5, {
    includeClientKeys: _0x1ac5c8 === "compact"
  }).payload;
  return {
    kind: _0x5d110e,
    responseMode: _0x1ac5c8,
    responseSchemaVersion: _0x1ac5c8 === "compact" ? STORY_ASSET_COMPACT_RESPONSE_SCHEMA_VERSION : 1,
    requiredAssets: cloneValue(payload.requiredAssets || []),
    candidateAssets: cloneValue(payload.candidateAssets || [])
  };
}
function compareStoryAssetSceneHeadingContractRows(_0x26728c, _0x38e611) {
  if (!Array.isArray(_0x26728c) || !Array.isArray(_0x38e611)) {
    return {
      compatible: false,
      changed: false
    };
  }
  if (_0x26728c.length !== _0x38e611.length) {
    return {
      compatible: false,
      changed: false
    };
  }
  let _0x571bbb = false;
  for (let _0x34bd84 = 0; _0x34bd84 < _0x26728c.length; _0x34bd84 += 1) {
    const _0x27a834 = _0x26728c[_0x34bd84];
    const _0x3456b0 = _0x38e611[_0x34bd84];
    if (JSON.stringify(_0x27a834) === JSON.stringify(_0x3456b0)) {
      continue;
    }
    const _0xbcf035 = String(_0x27a834?.name || "").trim();
    const _0x124804 = String(_0x3456b0?.name || "").trim();
    if (!_0xbcf035 || !_0x124804 || _0xbcf035 === _0x124804 || normalizeStorySceneHeadingIdentity(_0xbcf035) !== _0x124804) {
      return {
        compatible: false,
        changed: false
      };
    }
    const _0x19759d = cloneValue(_0x27a834);
    const _0x3ffe01 = cloneValue(_0x3456b0);
    delete _0x19759d.name;
    delete _0x19759d.clientKey;
    delete _0x3ffe01.name;
    delete _0x3ffe01.clientKey;
    if (JSON.stringify(_0x19759d) !== JSON.stringify(_0x3ffe01)) {
      return {
        compatible: false,
        changed: false
      };
    }
    _0x571bbb = true;
  }
  return {
    compatible: true,
    changed: _0x571bbb
  };
}
function areStoryAssetSceneHeadingContractSnapshotsCompatible(_0x5775cf, _0x3205fa) {
  const _0x1c79fc = cloneValue(_0x5775cf);
  const _0x4d72a3 = cloneValue(_0x3205fa);
  delete _0x1c79fc.requiredAssets;
  delete _0x1c79fc.candidateAssets;
  delete _0x4d72a3.requiredAssets;
  delete _0x4d72a3.candidateAssets;
  if (JSON.stringify(_0x1c79fc) !== JSON.stringify(_0x4d72a3)) {
    return false;
  }
  const _0x81889d = compareStoryAssetSceneHeadingContractRows(_0x5775cf?.requiredAssets, _0x3205fa?.requiredAssets);
  if (!_0x81889d.compatible) {
    return false;
  }
  const _0x3bdd8c = compareStoryAssetSceneHeadingContractRows(_0x5775cf?.candidateAssets, _0x3205fa?.candidateAssets);
  return _0x3bdd8c.compatible && (_0x81889d.changed || _0x3bdd8c.changed);
}
function getSavedStoryAssetRequiredNamesByKind(_0x1ba4b0) {
  const rawResponseContractSnapshotsByKind = _0x1ba4b0?.rawResponseContractSnapshotsByKind || {};
  return Object.fromEntries(["character", "scene", "prop"].map(_0x1075f7 => [_0x1075f7, (Array.isArray(rawResponseContractSnapshotsByKind?.[_0x1075f7]?.requiredAssets) ? rawResponseContractSnapshotsByKind[_0x1075f7].requiredAssets : []).map(_0x3e6863 => String(_0x3e6863?.name || "").trim()).filter(Boolean)]));
}
function isStoryAssetSceneHeadingContractMigration({
  resumeDraft: _0x12bb92,
  requiredAssetNamesByKind: _0x3e44f7,
  requiredAssetsByKind: _0x224735,
  candidateAssetsByKind: _0x43651d,
  responseModeByKind: _0x357cfe
} = {}) {
  if (Number(_0x12bb92?.hybridQualityPolicyVersion) !== 6 || _0x12bb92?.strategy !== STORY_ASSET_PARALLEL_DRAFT_STRATEGY || _0x12bb92?.status !== "completed" || _0x12bb92?.qualityReview) {
    return false;
  }
  const rawResponseContractSnapshotsByKind = _0x12bb92?.rawResponseContractSnapshotsByKind;
  if (!rawResponseContractSnapshotsByKind || typeof rawResponseContractSnapshotsByKind !== "object") {
    return false;
  }
  const _0x239abd = Object.fromEntries(["character", "scene", "prop"].map(_0xeee750 => [_0xeee750, createStoryAssetFocusedContractSnapshot(_0xeee750, {
    requiredAssetNamesByKind: _0x3e44f7,
    requiredAssetsByKind: _0x224735,
    candidateAssetsByKind: _0x43651d,
    responseModeByKind: _0x357cfe
  })]));
  if (JSON.stringify(rawResponseContractSnapshotsByKind.character) !== JSON.stringify(_0x239abd.character) || JSON.stringify(rawResponseContractSnapshotsByKind.prop) !== JSON.stringify(_0x239abd.prop)) {
    return false;
  }
  if (JSON.stringify(rawResponseContractSnapshotsByKind.scene) === JSON.stringify(_0x239abd.scene)) {
    return false;
  }
  return areStoryAssetSceneHeadingContractSnapshotsCompatible(rawResponseContractSnapshotsByKind.scene, _0x239abd.scene);
}
function getStoryAssetPaidDraftKinds(_0x8193fe) {
  return ["character", "scene", "prop"].filter(_0x45c986 => {
    const _0x34ebd1 = _0x8193fe?.kindStates?.[_0x45c986];
    return Boolean(_0x8193fe?.paidResponseReceivedByKind?.[_0x45c986] || Object.hasOwn(_0x8193fe?.rawResponsesByKind || {}, _0x45c986) || Array.isArray(_0x8193fe?.assetsByKind?.[_0x45c986]) && _0x8193fe.assetsByKind[_0x45c986].length || Math.max(0, Math.trunc(Number(_0x34ebd1?.requestCount) || 0)) > 0 || ["running", "succeeded", "blocked-paid-response", "blocked-quality-rerun", "blocked-ambiguous-submission", "blocked-incompatible"].includes(String(_0x34ebd1?.status || "")));
  });
}
function isStoryAssetPaidLaneRerunAuthorized(_0x3751f1, _0x23eea1) {
  return Boolean(_0x3751f1?.confirmed === true && Array.isArray(_0x3751f1?.authorizedKinds) && _0x3751f1.authorizedKinds.includes(_0x23eea1));
}
function getStoryAssetProtectedPaidBatchKeys(_0x5bd97c) {
  const _0x50e8cf = _0x5bd97c?.batchSubmissionRecords && typeof _0x5bd97c.batchSubmissionRecords === "object" ? _0x5bd97c.batchSubmissionRecords : {};
  return Object.entries(_0x50e8cf).flatMap(([_0x48bc16, _0x79d782]) => {
    const _0x71d8e2 = String(_0x79d782?.status || "").trim();
    const hasOwn = _0x71d8e2 !== "rejected-confirmed" && (Math.max(0, Math.trunc(Number(_0x79d782?.requestCount) || 0)) > 0 || Object.hasOwn(_0x79d782 || {}, "rawResponse") || ["submitted", "ambiguous", "blocked-ambiguous-submission", "response-received", "blocked-paid-response", "blocked-quality-rerun", "blocked-incompatible", "validated"].includes(_0x71d8e2));
    if (hasOwn) {
      return [_0x48bc16];
    } else {
      return [];
    }
  });
}
function isStoryAssetPaidBatchRerunAuthorized(_0x59a132, _0x2ece90) {
  return Boolean(_0x59a132?.confirmed === true && Array.isArray(_0x59a132?.authorizedBatchIds) && _0x59a132.authorizedBatchIds.includes(_0x2ece90));
}
function createStoryAssetSourceChangePaidHistoryEntry(_0x71ce9, _0x5d1aa9, _0x14d750, _0x15abb2) {
  return {
    archivedAt: Date.now(),
    reason: "authorized-authoritative-source-change-rerun",
    previousSourceFingerprint: _0x14d750,
    nextSourceFingerprint: _0x15abb2,
    lanes: Object.fromEntries(_0x5d1aa9.map(_0x21da69 => [_0x21da69, {
      rawResponse: Object.hasOwn(_0x71ce9?.rawResponsesByKind || {}, _0x21da69) ? _0x71ce9.rawResponsesByKind[_0x21da69] : "",
      responseMode: _0x71ce9?.rawResponseModesByKind?.[_0x21da69] || "",
      contractSnapshot: cloneValue(_0x71ce9?.rawResponseContractSnapshotsByKind?.[_0x21da69]),
      decisions: cloneValue(_0x71ce9?.decisionsByKind?.[_0x21da69]),
      assets: cloneValue(_0x71ce9?.assetsByKind?.[_0x21da69] || []),
      submissionState: cloneValue(_0x71ce9?.submissionStatesByKind?.[_0x21da69]),
      kindState: cloneValue(_0x71ce9?.kindStates?.[_0x21da69])
    }]))
  };
}
function createEmptyStoryAssetCandidatesByKind() {
  return {
    character: [],
    scene: [],
    prop: []
  };
}
function mergeStoryAssetContractCandidates(_0x4861ca = [], _0x3661cf = []) {
  const map = new Map();
  [..._0x4861ca, ..._0x3661cf].forEach(_0x4c541f => {
    const _0x140e06 = String(_0x4c541f?.name || "").trim();
    const storyAssetQualityName = normalizeStoryAssetQualityName(_0x140e06);
    if (!storyAssetQualityName) {
      return;
    }
    const _0x5502bf = map.get(storyAssetQualityName);
    if (!_0x5502bf) {
      map.set(storyAssetQualityName, cloneValue(_0x4c541f));
      return;
    }
    map.set(storyAssetQualityName, {
      ..._0x5502bf,
      sourceSceneRefs: [...new Set([...(Array.isArray(_0x5502bf?.sourceSceneRefs) ? _0x5502bf.sourceSceneRefs : []), ...(Array.isArray(_0x4c541f?.sourceSceneRefs) ? _0x4c541f.sourceSceneRefs : [])].map(_0x383e61 => String(_0x383e61 || "").trim()).filter(Boolean))],
      sourceChapterIds: [...new Set([...(Array.isArray(_0x5502bf?.sourceChapterIds) ? _0x5502bf.sourceChapterIds : []), ...(Array.isArray(_0x4c541f?.sourceChapterIds) ? _0x4c541f.sourceChapterIds : [])].map(_0x29be64 => String(_0x29be64 || "").trim()).filter(Boolean))],
      evidence: String(_0x5502bf?.evidence || _0x4c541f?.evidence || "").trim()
    });
  });
  return [...map.values()];
}
function mergeStoryAssetActionPropCandidates(_0x16addb = createEmptyStoryAssetCandidatesByKind(), _0x4b60ee = []) {
  return {
    ..._0x16addb,
    prop: mergeStoryAssetContractCandidates(_0x16addb?.prop, createStoryAssetActionPropCandidates(_0x4b60ee))
  };
}
function createStoryAssetCandidateInventory({
  status: _0x16cdd8,
  evidenceScenes = [],
  localRuntime = null,
  sourceFingerprint: _0x54042a
} = {}) {
  return {
    schemaVersion: STORY_ASSET_CANDIDATE_INVENTORY_SCHEMA_VERSION,
    status: _0x16cdd8,
    evidenceScenes: cloneValue(Array.isArray(evidenceScenes) ? evidenceScenes : []),
    localRuntime: localRuntime ? cloneValue(localRuntime) : null,
    sourceFingerprint: String(_0x54042a || "")
  };
}
function getReusableStoryAssetCandidateInventory(_0x3903bd, _0x571436, _0x54d4dc = []) {
  const hybridCandidateInventory = _0x3903bd?.hybridCandidateInventory;
  const set = new Set([String(_0x571436 || ""), ...(Array.isArray(_0x54d4dc) ? _0x54d4dc.map(_0x229439 => String(_0x229439 || "")) : [])]);
  if (Number(hybridCandidateInventory?.schemaVersion) !== STORY_ASSET_CANDIDATE_INVENTORY_SCHEMA_VERSION || !["ready", "unavailable", "disabled"].includes(hybridCandidateInventory?.status) || !Array.isArray(hybridCandidateInventory?.evidenceScenes) || !set.has(String(hybridCandidateInventory?.sourceFingerprint || ""))) {
    return null;
  }
  return {
    ...cloneValue(hybridCandidateInventory),
    sourceFingerprint: String(_0x571436 || "")
  };
}
function reportDiagnostics(_0x374ae3, _0x4253be, _0x1b2f87 = {}) {
  try {
    const _0x1b0f30 = typeof _0x374ae3?.info === "function" ? _0x374ae3.info(_0x4253be, _0x1b2f87) : _0x374ae3?.logEvent?.({
      type: "story_asset." + String(_0x4253be || "hybrid").replace(/^story-asset-?/iu, "").replace(/[^a-z0-9]+/giu, "_"),
      level: _0x1b2f87?.status === "fallback" ? "warn" : "info",
      source: "renderer",
      message: String(_0x4253be || "Story asset hybrid extraction event"),
      context: _0x1b2f87
    });
    if (_0x1b0f30 && typeof _0x1b0f30.then === "function") {
      Promise.resolve(_0x1b0f30).catch(() => undefined);
    }
  } catch {}
}
function getStoryProjectChapterCharacters(_0xc8c8ff = {}) {
  return (Array.isArray(_0xc8c8ff?.chapters) ? _0xc8c8ff.chapters : []).reduce((_0x772f23, _0x3e4c23) => _0x772f23 + String(_0x3e4c23?.content || "").length, 0);
}
function shouldUseDirectStoryAssetApi(_0xc9451 = {}, _0x541f49 = []) {
  const _0x344745 = _0x541f49.filter(_0x40255c => _0x40255c?.source === "upload-fallback");
  if (_0x344745.length) {
    const _0x40e56e = _0x344745.flatMap(_0x523d48 => Array.isArray(_0x523d48?.characters) ? _0x523d48.characters : []);
    if (!_0x40e56e.some(_0x50591c => !isNarrativeStoryCharacterFragment(_0x50591c))) {
      return false;
    }
  }
  const _0x56aeab = _0x541f49.reduce((_0x5cded6, _0x2e3620) => _0x5cded6 + String(_0x2e3620?.body || "").length, 0);
  return _0x56aeab > 0 && _0x56aeab <= STORY_ASSET_DIRECT_API_MAX_SOURCE_CHARACTERS;
}
function hasCompleteStructuredStorySceneEvidence(_0x3126cf = [], _0xe802de = {}) {
  const _0x33afe4 = Array.isArray(_0x3126cf) ? _0x3126cf : [];
  if (!_0x33afe4.length) {
    return false;
  }
  const set = new Set(getHardRequiredStorySceneRefs(_0xe802de));
  return _0x33afe4.every(_0x3b3172 => _0x3b3172?.source !== "upload-fallback" && set.has(String(_0x3b3172?.ref || "").trim()));
}
function createMissingLocalStoryAssetEvidenceError(_0x438847 = null) {
  return Object.assign(new Error("本地实体检索没有得到可验证证据，已在调用远程 API 前安全停止；请检查或重新下载 PP-UIE 组件后再试。"), {
    type: "LOCAL_ASSET_EVIDENCE_REQUIRED",
    cause: _0x438847 || undefined
  });
}
function compactStoryAssetQualityText(_0x97d18d = "") {
  return String(_0x97d18d || "").replace(/\s+/gu, "");
}
function normalizeStoryAssetQualityName(_0x1373c4 = "") {
  return String(_0x1373c4 || "").normalize("NFKC").replace(/[（(][^（）()]{0,30}[）)]/gu, "").replace(/[^\p{L}\p{N}]+/gu, "").toLowerCase();
}
function createStoryCharacterQualityAliases(_0x74b1be = "") {
  const storyAssetQualityName = normalizeStoryAssetQualityName(_0x74b1be);
  if (!storyAssetQualityName) {
    return [];
  }
  const _0x17b7c3 = storyAssetQualityName.replace(/^(?:房东|编辑|医生|护士|警察|老师|老板|经理|店员|保安|司机|队长|主任|主管)/u, "");
  return [...new Set([storyAssetQualityName, _0x17b7c3].filter(Boolean))];
}
function storyCharacterQualityNamesMatch(_0x4d8201 = "", _0x258421 = "") {
  const storyCharacterQualityAliases = createStoryCharacterQualityAliases(_0x4d8201);
  const storyCharacterQualityAliases2 = createStoryCharacterQualityAliases(_0x258421);
  return storyCharacterQualityAliases.some(_0x300b53 => storyCharacterQualityAliases2.includes(_0x300b53));
}
function collectLegacyRequiredStoryCharacterNames(_0x5bd1a9 = []) {
  const _0x4624ea = [];
  (Array.isArray(_0x5bd1a9) ? _0x5bd1a9 : []).forEach(_0xd6b74d => {
    (Array.isArray(_0xd6b74d?.characters) ? _0xd6b74d.characters : []).forEach(_0x158ced => {
      if (!_0x4624ea.some(_0x15f487 => storyCharacterQualityNamesMatch(_0x15f487, _0x158ced))) {
        _0x4624ea.push(String(_0x158ced || "").trim());
      }
    });
  });
  return _0x4624ea.filter(Boolean);
}
function collectStorySceneNamesFromHeadings(_0x1d3e39 = []) {
  const _0x141b82 = [];
  (Array.isArray(_0x1d3e39) ? _0x1d3e39 : []).forEach(_0xf62cbb => {
    splitDeterministicStorySceneAssetNames(_0xf62cbb).filter(_0x378a03 => _0x378a03 && !/^(?:(?:两个|多个|若干)?房间|室内|室外|同地|原地)$/u.test(_0x378a03)).forEach(_0x4a84e4 => {
      const storySceneIdentityKey = getStorySceneIdentityKey(_0x4a84e4);
      if (storySceneIdentityKey && !_0x141b82.some(_0x48a250 => getStorySceneIdentityKey(_0x48a250) === storySceneIdentityKey)) {
        _0x141b82.push(_0x4a84e4);
      }
    });
  });
  return _0x141b82;
}
function collectRequiredStorySceneNames(_0x5a7468 = {}) {
  return collectStorySceneNamesFromHeadings(getHardRequiredStoryAssetNames(_0x5a7468, "scene"));
}
function collectLegacyRequiredStorySceneNames(_0x6062d = []) {
  return collectStorySceneNamesFromHeadings((Array.isArray(_0x6062d) ? _0x6062d : []).map(_0x3231a6 => _0x3231a6?.assetHeading || _0x3231a6?.heading));
}
function storySceneQualityNamesMatch(_0x54d334 = "", _0x112dfe = "") {
  const storySceneIdentityKey = getStorySceneIdentityKey(_0x54d334);
  const storySceneIdentityKey2 = getStorySceneIdentityKey(_0x112dfe);
  return Boolean(storySceneIdentityKey && storySceneIdentityKey2 && (storySceneIdentityKey === storySceneIdentityKey2 || storySceneIdentityKey.includes(storySceneIdentityKey2) || storySceneIdentityKey2.includes(storySceneIdentityKey)));
}
function getStorySceneQualitySourceRefs(_0x47626f = "", _0x41d280 = []) {
  return new Set((Array.isArray(_0x41d280) ? _0x41d280 : []).filter(_0x453b0e => splitDeterministicStorySceneAssetNames(_0x453b0e?.assetHeading || _0x453b0e?.heading).some(_0x576084 => storySceneQualityNamesMatch(_0x576084, _0x47626f))).map(_0x3b41e3 => String(_0x3b41e3?.ref || "").trim()).filter(Boolean));
}
function storyPropQualityRequirementMatches(_0x1521f9 = {}, _0x51d3dd = "") {
  const storyAssetQualityName = normalizeStoryAssetQualityName(_0x51d3dd);
  if (!storyAssetQualityName) {
    return false;
  }
  if (normalizeStoryAssetQualityName(_0x1521f9?.name) === storyAssetQualityName) {
    return true;
  }
  if ([...storyAssetQualityName].length < 3) {
    return false;
  }
  const storyAssetQualityName2 = normalizeStoryAssetQualityName([_0x1521f9?.scriptFacts, _0x1521f9?.description, ...(Array.isArray(_0x1521f9?.appearances) ? _0x1521f9.appearances.flatMap(_0x1c309c => [_0x1c309c?.scriptFacts, _0x1c309c?.description]) : [])].filter(Boolean).join(" "));
  return storyAssetQualityName2.includes(storyAssetQualityName);
}
function mergeStoryAssetCoverageText(_0x3d98af = []) {
  return [...new Set(_0x3d98af.flatMap(_0x33c956 => String(_0x33c956 || "").split(/[、,，；;]+/u)).map(_0x1847d4 => _0x1847d4.trim()).filter(Boolean))].join("、");
}
function getStoryAssetVisualCompletenessScore(_0x649081 = {}) {
  const _0x1e963e = Array.isArray(_0x649081?.appearances) ? _0x649081.appearances : [];
  return _0x1e963e.reduce((_0x52a70c, payload) => _0x52a70c + String(payload?.prompt || "").trim().length + String(payload?.description || "").trim().length, String(_0x649081?.description || "").trim().length);
}
export function consolidateDirectStorySceneAssets(_0x2a74df = {}, _0x557288 = []) {
  const _0x70696d = Array.isArray(_0x2a74df?.assets) ? _0x2a74df.assets : [];
  const map = new Map();
  const _0x5046db = [];
  _0x70696d.forEach(_0x1d4ac8 => {
    if (_0x1d4ac8?.kind !== "scene") {
      _0x5046db.push({
        type: "asset",
        asset: _0x1d4ac8
      });
      return;
    }
    const _0x45172c = _0x557288.filter(_0x49aa2c => storySceneQualityNamesMatch(_0x1d4ac8?.name, _0x49aa2c));
    const _0x30bbb1 = _0x45172c.find(_0x52589e => getStorySceneIdentityKey(_0x52589e) === getStorySceneIdentityKey(_0x1d4ac8?.name));
    const _0x4c5c0d = _0x30bbb1 || (_0x45172c.length === 1 ? _0x45172c[0] : String(_0x1d4ac8?.name || "").trim());
    const storySceneIdentityKey = getStorySceneIdentityKey(_0x4c5c0d);
    if (!map.has(storySceneIdentityKey)) {
      map.set(storySceneIdentityKey, []);
      _0x5046db.push({
        type: "scene",
        key: storySceneIdentityKey
      });
    }
    map.get(storySceneIdentityKey).push({
      asset: _0x1d4ac8,
      canonicalName: _0x4c5c0d
    });
  });
  const _0x4524b3 = _0x5046db.flatMap(_0x7992ea => {
    if (_0x7992ea.type === "asset") {
      return [_0x7992ea.asset];
    }
    const _0x5954e8 = map.get(_0x7992ea.key) || [];
    const _0x52eebf = [..._0x5954e8].sort((_0x4f7efa, _0x17a972) => getStoryAssetVisualCompletenessScore(_0x17a972.asset) - getStoryAssetVisualCompletenessScore(_0x4f7efa.asset))[0];
    if (!_0x52eebf) {
      return [];
    }
    const _0x52d75a = [...new Set(_0x5954e8.flatMap(({
      asset: _0x5bee23
    }) => Array.isArray(_0x5bee23?.sourceChapterIds) ? _0x5bee23.sourceChapterIds : []))];
    const map2 = new Map();
    const _0x53d6b4 = [];
    _0x5954e8.forEach(({
      asset: _0x41b347
    }) => {
      (Array.isArray(_0x41b347?.appearances) ? _0x41b347.appearances : []).forEach(_0x3c8568 => {
        const _0x2b9d35 = String(_0x3c8568?.name || "").trim().toLowerCase();
        const _0x23d2f4 = _0x2b9d35 || "appearance-" + (_0x53d6b4.length + 1);
        if (!map2.has(_0x23d2f4)) {
          map2.set(_0x23d2f4, []);
          _0x53d6b4.push(_0x23d2f4);
        }
        map2.get(_0x23d2f4).push(_0x3c8568);
      });
    });
    const _0x12fafe = _0x53d6b4.map(_0x18908f => {
      const _0x457ac4 = map2.get(_0x18908f) || [];
      const _0x2b8dcd = [..._0x457ac4].sort((payload, payload2) => String(payload2?.prompt || "").trim().length + String(payload2?.description || "").trim().length - String(payload?.prompt || "").trim().length - String(payload?.description || "").trim().length)[0];
      return {
        ..._0x2b8dcd,
        occurrences: mergeStoryAssetCoverageText(_0x457ac4.map(_0x355f55 => _0x355f55?.occurrences)),
        sourceChapterIds: [...new Set(_0x457ac4.flatMap(_0xb2adfc => Array.isArray(_0xb2adfc?.sourceChapterIds) ? _0xb2adfc.sourceChapterIds : []))]
      };
    });
    return [{
      ..._0x52eebf.asset,
      name: _0x52eebf.canonicalName,
      occurrences: mergeStoryAssetCoverageText(_0x5954e8.map(({
        asset: _0x508574
      }) => _0x508574?.occurrences)),
      sourceChapterIds: _0x52d75a,
      appearances: _0x12fafe
    }];
  });
  return {
    ..._0x2a74df,
    assets: _0x4524b3
  };
}
function collectLegacyQuotedStoryProps(_0x5e2c2c = [], {
  includeEpisodeTitles = false
} = {}) {
  const _0x776fbf = [];
  (Array.isArray(_0x5e2c2c) ? _0x5e2c2c : []).forEach(_0x514dd0 => {
    const _0x58faf6 = String(_0x514dd0?.body || "");
    for (const _0x5927d5 of _0x58faf6.matchAll(/《([^》\r\n]{1,24})》/gu)) {
      const _0x3cc679 = _0x58faf6.slice(Math.max(0, (_0x5927d5.index || 0) - 40), _0x5927d5.index || 0);
      if (!includeEpisodeTitles && /(?:第\s*(?:\d+|[零〇一二三四五六七八九十百千万两廿卅]+)\s*集|(?:episode|ep)\s*\d+)\s*[：:—\-·丨|】\]）)]*\s*$/iu.test(_0x3cc679)) {
        continue;
      }
      const _0x19800d = String(_0x5927d5[1] || "").trim();
      if (_0x19800d && !_0x776fbf.includes(_0x19800d)) {
        _0x776fbf.push(_0x19800d);
      }
    }
  });
  return _0x776fbf;
}
function createStoryAssetQualityResumeRequirementAliases(_0x3749f0, _0x7fb8c7, _0x104e2d) {
  if (!_0x3749f0) {
    return [];
  }
  const _0x234c62 = Number(_0x3749f0.hybridQualityPolicyVersion) || 0;
  if (_0x234c62 >= STORY_ASSET_HYBRID_QUALITY_POLICY_VERSION) {
    return [];
  }
  const legacyRequiredStoryCharacterNames = collectLegacyRequiredStoryCharacterNames(_0x104e2d);
  const _0xda879b = {
    ..._0x7fb8c7,
    character: legacyRequiredStoryCharacterNames
  };
  const _0x29ca5b = {
    ..._0xda879b,
    scene: collectLegacyRequiredStorySceneNames(_0x104e2d),
    prop: collectLegacyQuotedStoryProps(_0x104e2d)
  };
  const _0x1b7355 = {
    ..._0x29ca5b,
    prop: collectLegacyQuotedStoryProps(_0x104e2d, {
      includeEpisodeTitles: true
    })
  };
  const _0x137623 = JSON.stringify(_0x7fb8c7);
  const map = new Map();
  (_0x234c62 >= 3 ? [_0xda879b] : _0x234c62 >= 2 ? [_0x29ca5b] : [_0x29ca5b, _0x1b7355]).forEach(_0x4aecfe => {
    const _0x431a23 = JSON.stringify(_0x4aecfe);
    if (_0x431a23 !== _0x137623 && !map.has(_0x431a23)) {
      map.set(_0x431a23, _0x4aecfe);
    }
  });
  return [...map.values()];
}
function promptCopiesStorySource(_0x10ffeb = "", _0x261eb0 = []) {
  const _0x7b951e = compactStoryAssetQualityText(_0x10ffeb);
  if (_0x7b951e.length < STORY_ASSET_SOURCE_COPY_WINDOW_CHARACTERS) {
    return false;
  }
  return _0x261eb0.some(_0x404a98 => {
    const _0x4fe12e = compactStoryAssetQualityText(_0x404a98?.body);
    if (_0x4fe12e.length < STORY_ASSET_SOURCE_COPY_WINDOW_CHARACTERS) {
      return false;
    }
    for (let _0x2b5a19 = 0; _0x2b5a19 <= _0x4fe12e.length - STORY_ASSET_SOURCE_COPY_WINDOW_CHARACTERS; _0x2b5a19 += Math.floor(STORY_ASSET_SOURCE_COPY_WINDOW_CHARACTERS / 2)) {
      const _0x430583 = _0x4fe12e.slice(_0x2b5a19, _0x2b5a19 + STORY_ASSET_SOURCE_COPY_WINDOW_CHARACTERS);
      if (_0x7b951e.includes(_0x430583)) {
        return true;
      }
    }
    return false;
  });
}
function removeNarrativeUploadFallbackCharacterAssets(_0x5e57a2 = {}, _0x107d2b = {}, _0x4c1d08 = [], _0x17846c = _0x4c1d08, {
  requireVerifiedFallbackCharacters = false
} = {}) {
  const _0x283759 = [...(Array.isArray(_0x107d2b?.hardRequired) ? _0x107d2b.hardRequired : []), ...(Array.isArray(_0x107d2b?.optionalCandidates) ? _0x107d2b.optionalCandidates : [])].filter(_0x3e7268 => _0x3e7268?.kind === "character" && _0x3e7268?.reasonCodes?.includes("upload-fallback-imported-character"));
  const _0x2351bc = requireVerifiedFallbackCharacters ? getUntrustedUploadFallbackStoryCharacterNames(_0x107d2b, _0x4c1d08, _0x17846c) : _0x283759.filter(_0x5648a5 => isNarrativeStoryCharacterFragment(_0x5648a5?.name)).map(_0x314b7b => _0x314b7b?.name);
  const set = new Set(_0x2351bc.map(normalizeStoryAssetQualityName).filter(Boolean));
  if (!set.size) {
    return _0x5e57a2;
  }
  return {
    ..._0x5e57a2,
    assets: (Array.isArray(_0x5e57a2?.assets) ? _0x5e57a2.assets : []).filter(_0xf0d9f1 => _0xf0d9f1?.kind !== "character" || !set.has(normalizeStoryAssetQualityName(_0xf0d9f1?.name)))
  };
}
function createHardAuthoritativeSourceScenes(_0x233a29 = [], _0x3bcaec = {}) {
  return (Array.isArray(_0x233a29) ? _0x233a29 : []).map(_0x54e403 => ({
    ..._0x54e403,
    characters: getHardRequiredStoryAssetNamesForScene(_0x3bcaec, "character", _0x54e403?.ref)
  }));
}
export function assertStoryAssetPublicResultQuality(_0x248e10 = {}, _0x1611ee = [], _0x2656e0 = {}) {
  const _0x166bb0 = Array.isArray(_0x248e10?.assets) ? _0x248e10.assets : [];
  if (!_0x166bb0.length) {
    throw Object.assign(new Error("API 没有返回可用资产；旧资产已保留，未进入下一步。"), {
      type: "ASSET_VISUAL_RESULT_INCOMPLETE",
      validationDetails: {
        problems: ["API 没有返回可用资产"],
        kinds: ["character", "scene", "prop"]
      }
    });
  }
  const _0x1dcf8f = [];
  const set = new Set();
  const _0x41a8ea = (_0x656862, _0x3eda5e) => {
    _0x1dcf8f.push(_0x3eda5e);
    if (_0x656862) {
      set.add(_0x656862);
    }
  };
  const _0x25a18f = _0x166bb0.filter(_0x12f4ed => _0x12f4ed?.kind === "character");
  const _0x3629bd = _0x166bb0.filter(_0x2a36ff => _0x2a36ff?.kind === "scene");
  const _0x41dd50 = _0x166bb0.filter(_0x38de28 => _0x38de28?.kind === "prop");
  const _0x28d1f2 = /客户端|PP-UIE|证据原文|模型细化|统一添加|candidateAssets|本地候选|候选资产|召回候选|召回线索/iu;
  const _0x2745e8 = /^(?:(?:时间|时长|地点|目的地|状态|场景|镜头|画面|动作|音效|音乐|字幕|备注|人物|角色|台词|环境|转场)|(?:然后|随后|接着|紧接着|这时|此时)(?:他|她|它)?.*|.*(?:若干|数人|多人|等人))$/u;
  const set2 = new Set();
  _0x25a18f.forEach(_0x4adf4f => {
    const _0x56c1b7 = String(_0x4adf4f?.name || "").trim();
    const storyAssetQualityName = normalizeStoryAssetQualityName(_0x56c1b7);
    if (storyAssetQualityName && set2.has(storyAssetQualityName)) {
      _0x41a8ea("character", "重复角色“" + (_0x56c1b7 || "未命名角色") + "”");
    }
    if (storyAssetQualityName) {
      set2.add(storyAssetQualityName);
    }
    if (isNarrativeStoryCharacterFragment(_0x56c1b7) || _0x2745e8.test(_0x56c1b7)) {
      _0x41a8ea("character", "明显非人物角色“" + (_0x56c1b7 || "未命名角色") + "”");
    }
  });
  const set3 = new Set();
  _0x41dd50.forEach(_0x5f2f3e => {
    const _0x12deb1 = String(_0x5f2f3e?.name || "").trim();
    const storyAssetQualityName = normalizeStoryAssetQualityName(_0x12deb1);
    if (storyAssetQualityName && set3.has(storyAssetQualityName)) {
      _0x41a8ea("prop", "重复道具“" + (_0x12deb1 || "未命名道具") + "”");
    }
    if (storyAssetQualityName) {
      set3.add(storyAssetQualityName);
    }
  });
  const set4 = new Set();
  _0x3629bd.forEach(_0x1ed93b => {
    const storySceneIdentityKey = getStorySceneIdentityKey(_0x1ed93b?.name);
    if (storySceneIdentityKey && set4.has(storySceneIdentityKey)) {
      _0x41a8ea("scene", "重复场景“" + (_0x1ed93b?.name || "未命名场景") + "”");
    }
    if (storySceneIdentityKey) {
      set4.add(storySceneIdentityKey);
    }
  });
  (_0x2656e0?.character || []).forEach(_0x46bac6 => {
    if (!_0x25a18f.some(_0x107403 => storyCharacterQualityNamesMatch(_0x107403?.name, _0x46bac6))) {
      _0x41a8ea("character", "缺少原文角色“" + _0x46bac6 + "”");
    }
  });
  const map = new Map();
  const scene = _0x2656e0?.scene || [];
  const _0x56afbf = (_0x1ae31a, _0xf246a2) => {
    const _0x2acea4 = scene[_0x1ae31a];
    const storySceneQualitySourceRefs = getStorySceneQualitySourceRefs(_0x2acea4, _0x1611ee);
    const _0x48c9c9 = _0x3629bd.map((_0x2eaf96, _0x5f1ddd) => ({
      asset: _0x2eaf96,
      assetIndex: _0x5f1ddd
    })).filter(({
      asset: _0x108618
    }) => storySceneQualityNamesMatch(_0x108618?.name, _0x2acea4) || Array.isArray(_0x108618?.sourceSceneRefs) && _0x108618.sourceSceneRefs.some(_0x595691 => storySceneQualitySourceRefs.has(_0x595691))).sort((_0x550da0, _0x41135c) => {
      const _0x5e54df = getStorySceneIdentityKey(_0x550da0.asset?.name) === getStorySceneIdentityKey(_0x2acea4);
      const _0x594c49 = getStorySceneIdentityKey(_0x41135c.asset?.name) === getStorySceneIdentityKey(_0x2acea4);
      return Number(_0x594c49) - Number(_0x5e54df);
    }).map(({
      assetIndex: _0x34dbae
    }) => _0x34dbae);
    for (const _0xec4ebb of _0x48c9c9) {
      if (_0xf246a2.has(_0xec4ebb)) {
        continue;
      }
      _0xf246a2.add(_0xec4ebb);
      const _0x2266af = map.get(_0xec4ebb);
      if (_0x2266af === undefined || _0x56afbf(_0x2266af, _0xf246a2)) {
        map.set(_0xec4ebb, _0x1ae31a);
        return true;
      }
    }
    return false;
  };
  scene.forEach((_0x1fdc99, _0x37e235) => {
    if (!_0x56afbf(_0x37e235, new Set())) {
      _0x41a8ea("scene", "缺少原子场景“" + _0x1fdc99 + "”");
    }
  });
  (_0x2656e0?.prop || []).forEach(_0x6451ef => {
    if (!_0x41dd50.some(_0x102b66 => storyPropQualityRequirementMatches(_0x102b66, _0x6451ef))) {
      _0x41a8ea("prop", "缺少原文关键道具“" + _0x6451ef + "”");
    }
  });
  _0x166bb0.forEach(_0x1e851f => {
    [_0x1e851f?.name, _0x1e851f?.description, _0x1e851f?.voiceDescription, _0x1e851f?.occurrences].forEach(_0x18b6f2 => {
      if (_0x28d1f2.test(String(_0x18b6f2 || ""))) {
        _0x41a8ea(_0x1e851f?.kind, (_0x1e851f?.name || "未命名资产") + "描述泄露了内部处理规则");
      }
    });
    if (_0x1e851f?.designStatus === "baseline") {
      _0x41a8ea(_0x1e851f?.kind, (_0x1e851f?.name || "未命名资产") + "缺少 API 视觉反推");
    }
    if (_0x1e851f?.kind === "scene" && /[/／|｜]/u.test(String(_0x1e851f?.name || ""))) {
      _0x41a8ea("scene", _0x1e851f.name + "仍是复合场景名");
    }
    const _0x594723 = Array.isArray(_0x1e851f?.appearances) ? _0x1e851f.appearances : [];
    if (!_0x594723.length) {
      _0x41a8ea(_0x1e851f?.kind, (_0x1e851f?.name || "未命名资产") + "缺少形象");
    }
    _0x594723.forEach(payload => {
      [payload?.name, payload?.description, payload?.occurrences].forEach(_0x57df0c => {
        if (_0x28d1f2.test(String(_0x57df0c || ""))) {
          _0x41a8ea(_0x1e851f?.kind, (_0x1e851f?.name || "未命名资产") + "形象描述泄露了内部处理规则");
        }
      });
      const _0x2b12b2 = String(payload?.prompt || "").trim();
      if (!_0x2b12b2) {
        _0x41a8ea(_0x1e851f?.kind, (_0x1e851f?.name || "未命名资产") + "缺少图片提示词");
      } else if (_0x2b12b2.length > STORY_ASSET_PUBLIC_PROMPT_MAX_CHARACTERS) {
        _0x41a8ea(_0x1e851f?.kind, (_0x1e851f?.name || "未命名资产") + "提示词异常过长");
      } else if (promptCopiesStorySource(_0x2b12b2, _0x1611ee)) {
        _0x41a8ea(_0x1e851f?.kind, (_0x1e851f?.name || "未命名资产") + "提示词复制了大段剧情原文");
      } else if (_0x28d1f2.test(_0x2b12b2)) {
        _0x41a8ea(_0x1e851f?.kind, (_0x1e851f?.name || "未命名资产") + "提示词泄露了内部处理规则");
      }
    });
  });
  if (!_0x1dcf8f.length) {
    return;
  }
  const error = new Error("API 视觉反推质量校验未通过：" + _0x1dcf8f.slice(0, 3).join("；") + "。旧资产已保留，未进入下一步。");
  error.type = "ASSET_VISUAL_QUALITY";
  error.validationDetails = {
    problems: _0x1dcf8f,
    kinds: [...set]
  };
  throw error;
}
async function checkpointStoryAssetQualityFailure(_0x477f13, _0x2284f1, _0x2c6dc5) {
  if (!_0x2284f1 || typeof _0x2284f1 !== "object") {
    return;
  }
  const response_aed5ac = cloneValue(_0x2284f1);
  response_aed5ac.hybridQualityPolicyVersion = STORY_ASSET_HYBRID_QUALITY_POLICY_VERSION;
  const _0x155742 = Array.isArray(_0x477f13?.validationDetails?.kinds) ? _0x477f13.validationDetails.kinds : [];
  const _0x3aaf5f = _0x155742.length ? _0x155742 : ["character", "scene", "prop"];
  const _0x29df6d = response_aed5ac.strategy === STORY_ASSET_EVIDENCE_BATCHED_DRAFT_STRATEGY ? getStoryAssetProtectedPaidBatchKeys(response_aed5ac) : [];
  response_aed5ac.qualityReview = {
    schemaVersion: STORY_ASSET_QUALITY_REVIEW_SCHEMA_VERSION,
    status: "blocked",
    policyVersion: STORY_ASSET_HYBRID_QUALITY_POLICY_VERSION,
    recoveryMode: STORY_ASSET_QUALITY_RECOVERY_PAID_RERUN,
    kinds: _0x3aaf5f,
    ...(_0x29df6d.length ? {
      batchIds: _0x29df6d
    } : {}),
    problems: Array.isArray(_0x477f13?.validationDetails?.problems) ? [..._0x477f13.validationDetails.problems] : [],
    message: String(_0x477f13?.message || "结果校验失败"),
    reviewedAt: Date.now()
  };
  response_aed5ac.status = "blocked";
  response_aed5ac.kindStates = response_aed5ac.kindStates && typeof response_aed5ac.kindStates === "object" ? response_aed5ac.kindStates : {};
  _0x3aaf5f.forEach(_0x340b26 => {
    response_aed5ac.kindStates[_0x340b26] = {
      ...(response_aed5ac.kindStates[_0x340b26] || {}),
      kind: _0x340b26,
      status: "blocked-quality-rerun",
      errorType: "quality-rerun-required",
      errorMessage: "已付费结果未通过当前视觉质量合同；需要用户明确授权后重新请求该通道。",
      finishedAt: Date.now()
    };
  });
  _0x29df6d.forEach(_0x1ebaf9 => {
    const response_13c5ef = response_aed5ac.batchSubmissionRecords?.[_0x1ebaf9];
    if (!response_13c5ef) {
      return;
    }
    response_13c5ef.qualityPreviousStatus = response_13c5ef.status;
    response_13c5ef.status = "blocked-quality-rerun";
    response_13c5ef.errorType = "quality-rerun-required";
    response_13c5ef.errorMessage = "已付费结果未通过当前视觉质量合同；需要用户逐批明确授权后重新请求。";
    response_13c5ef.blockedAt = Date.now();
  });
  response_aed5ac.completedKinds = ["character", "scene", "prop"].filter(_0x916c1c => response_aed5ac.kindStates?.[_0x916c1c]?.status === "succeeded");
  response_aed5ac.failures = _0x3aaf5f.map(_0x11040f => ({
    stage: "quality",
    kind: _0x11040f,
    errorType: "quality-rerun-required",
    errorMessage: "已付费结果未通过当前视觉质量合同；需要用户明确授权后重新请求。"
  }));
  response_aed5ac.updatedAt = Date.now();
  _0x477f13.assetExtractionDraft = cloneValue(response_aed5ac);
  await _0x2c6dc5?.(response_aed5ac);
}
function prepareLegacyStoryAssetQualityRevalidationDraft(_0x346742) {
  const response_41d737 = cloneValue(_0x346742);
  if (!response_41d737) {
    return _0x346742;
  }
  let _0x4fd4df = false;
  if (response_41d737.qualityReview) {
    delete response_41d737.qualityReview;
    _0x4fd4df = true;
  }
  let _0xe17550 = 0;
  ["character", "scene", "prop"].forEach(_0x6d8687 => {
    const _0x1a36e4 = response_41d737?.kindStates?.[_0x6d8687];
    const _0x1b7804 = response_41d737?.assetsByKind?.[_0x6d8687];
    const _0x54c838 = Array.isArray(response_41d737?.completedAssets) ? response_41d737.completedAssets.filter(_0x1b8ad4 => _0x1b8ad4?.kind === _0x6d8687) : [];
    if (response_41d737?.strategy === STORY_ASSET_EVIDENCE_BATCHED_DRAFT_STRATEGY && _0x1a36e4?.status === "blocked-quality-rerun" && _0x54c838.length) {
      response_41d737.kindStates[_0x6d8687] = {
        ..._0x1a36e4,
        status: "succeeded",
        assetCount: _0x54c838.length,
        totalAssetCount: _0x54c838.length,
        errorType: "",
        errorMessage: ""
      };
      _0xe17550 += 1;
      return;
    }
    if (_0x1a36e4?.status !== "failed" || _0x1a36e4?.errorType !== "validation" || !Array.isArray(_0x1b7804)) {
      return;
    }
    response_41d737.kindStates[_0x6d8687] = {
      ..._0x1a36e4,
      status: "succeeded",
      assetCount: _0x1b7804.length,
      errorType: "",
      errorMessage: ""
    };
    _0xe17550 += 1;
  });
  if (!_0xe17550 && !_0x4fd4df) {
    return _0x346742;
  }
  response_41d737.hybridQualityPolicyVersion = STORY_ASSET_HYBRID_QUALITY_POLICY_VERSION;
  response_41d737.completedKinds = ["character", "scene", "prop"].filter(_0x1801bb => response_41d737.kindStates?.[_0x1801bb]?.status === "succeeded");
  if (response_41d737?.strategy === STORY_ASSET_EVIDENCE_BATCHED_DRAFT_STRATEGY) {
    Object.values(response_41d737.batchSubmissionRecords || {}).forEach(response_432245 => {
      if (response_432245?.status === "blocked-quality-rerun" && String(response_432245?.qualityPreviousStatus || "").trim()) {
        response_432245.status = response_432245.qualityPreviousStatus;
        delete response_432245.qualityPreviousStatus;
        delete response_432245.errorType;
        delete response_432245.errorMessage;
        delete response_432245.blockedAt;
      }
    });
  } else {
    response_41d737.completedAssets = ["character", "scene", "prop"].flatMap(_0x23aea3 => response_41d737.assetsByKind?.[_0x23aea3] || []);
  }
  response_41d737.failures = [];
  response_41d737.status = response_41d737.completedKinds.length === 3 ? "completed" : "partial";
  return response_41d737;
}
function isCurrentStoryAssetPaidQualityReview(_0x1a758e) {
  return Boolean(Number(_0x1a758e?.qualityReview?.schemaVersion) >= STORY_ASSET_QUALITY_REVIEW_SCHEMA_VERSION && Number(_0x1a758e?.qualityReview?.policyVersion) === STORY_ASSET_HYBRID_QUALITY_POLICY_VERSION && _0x1a758e?.qualityReview?.recoveryMode === STORY_ASSET_QUALITY_RECOVERY_PAID_RERUN);
}
function archiveAndResetStoryAssetQualityLane(_0x3d1518, _0x49079e) {
  _0x3d1518.paidResponseHistoryByKind = _0x3d1518.paidResponseHistoryByKind && typeof _0x3d1518.paidResponseHistoryByKind === "object" ? _0x3d1518.paidResponseHistoryByKind : {};
  const _0x56b684 = Array.isArray(_0x3d1518.paidResponseHistoryByKind[_0x49079e]) ? _0x3d1518.paidResponseHistoryByKind[_0x49079e] : [];
  _0x56b684.push({
    archivedAt: Date.now(),
    reason: "authorized-quality-rerun",
    rawResponse: Object.hasOwn(_0x3d1518?.rawResponsesByKind || {}, _0x49079e) ? _0x3d1518.rawResponsesByKind[_0x49079e] : "",
    responseMode: _0x3d1518?.rawResponseModesByKind?.[_0x49079e] || "",
    contractSnapshot: cloneValue(_0x3d1518?.rawResponseContractSnapshotsByKind?.[_0x49079e]),
    decisions: cloneValue(_0x3d1518?.decisionsByKind?.[_0x49079e]),
    assets: cloneValue(_0x3d1518?.assetsByKind?.[_0x49079e] || []),
    submissionState: cloneValue(_0x3d1518?.submissionStatesByKind?.[_0x49079e]),
    kindState: cloneValue(_0x3d1518?.kindStates?.[_0x49079e])
  });
  _0x3d1518.paidResponseHistoryByKind[_0x49079e] = _0x56b684;
  _0x3d1518.assetsByKind[_0x49079e] = [];
  delete _0x3d1518.rawResponsesByKind[_0x49079e];
  delete _0x3d1518.rawResponseModesByKind[_0x49079e];
  delete _0x3d1518.rawResponseContractSnapshotsByKind[_0x49079e];
  delete _0x3d1518.paidResponseReceivedByKind[_0x49079e];
  delete _0x3d1518.decisionsByKind[_0x49079e];
  delete _0x3d1518.submissionStatesByKind[_0x49079e];
  _0x3d1518.kindStates[_0x49079e] = {
    ...(_0x3d1518.kindStates[_0x49079e] || {}),
    kind: _0x49079e,
    status: "pending",
    assetCount: 0,
    errorType: "",
    errorMessage: "",
    finishedAt: 0
  };
}
function archiveAndResetStoryAssetQualityBatches(response_33e995, _0x588966) {
  response_33e995.paidBatchHistory = response_33e995.paidBatchHistory && typeof response_33e995.paidBatchHistory === "object" ? response_33e995.paidBatchHistory : {};
  _0x588966.forEach(_0x1205bc => {
    const _0x391e66 = response_33e995.batchSubmissionRecords?.[_0x1205bc];
    if (!_0x391e66) {
      return;
    }
    const _0x23acd4 = Array.isArray(response_33e995.paidBatchHistory[_0x1205bc]) ? response_33e995.paidBatchHistory[_0x1205bc] : [];
    _0x23acd4.push({
      ...cloneValue(_0x391e66),
      archivedAt: Date.now(),
      archiveReason: "authorized-quality-rerun"
    });
    response_33e995.paidBatchHistory[_0x1205bc] = _0x23acd4;
  });
  response_33e995.status = "pending";
  response_33e995.phase = "inventory";
  response_33e995.inventoryBatches = [];
  response_33e995.inventory = null;
  response_33e995.completedAssets = [];
  response_33e995.detailBatches = [];
  response_33e995.batchSubmissionRecords = {};
  response_33e995.failures = [];
  response_33e995.runRequestCount = 0;
  delete response_33e995.kindStates;
  delete response_33e995.progress;
}
function createStoryAssetQualityRerunRequiredError(_0x4382ac, _0x58b298, _0x1e5ed7) {
  const error = new Error("已付费结果未通过视觉质量合同；未获得精确授权，未自动重新请求。");
  error.type = "ASSET_VISUAL_QUALITY_RERUN_REQUIRED";
  error.blockedKinds = [..._0x58b298];
  error.blockedBatchIds = [..._0x1e5ed7];
  error.assetExtractionDraft = cloneValue(_0x4382ac);
  return error;
}
async function prepareStoryAssetQualityRecoveryDraft(_0x4fa73e, _0x19f63e, _0x4a14cf) {
  if (!_0x4fa73e?.qualityReview) {
    return _0x4fa73e;
  }
  if (!isCurrentStoryAssetPaidQualityReview(_0x4fa73e)) {
    return prepareLegacyStoryAssetQualityRevalidationDraft(_0x4fa73e);
  }
  const _0x5a9fe3 = cloneValue(_0x4fa73e);
  const _0x4e6436 = Array.isArray(_0x5a9fe3.qualityReview?.kinds) && _0x5a9fe3.qualityReview.kinds.length ? _0x5a9fe3.qualityReview.kinds : ["character", "scene", "prop"];
  const _0x4c8102 = _0x5a9fe3.strategy === STORY_ASSET_EVIDENCE_BATCHED_DRAFT_STRATEGY ? Array.isArray(_0x5a9fe3.qualityReview?.batchIds) ? _0x5a9fe3.qualityReview.batchIds : getStoryAssetProtectedPaidBatchKeys(_0x5a9fe3) : [];
  const _0x5d610d = _0x5a9fe3.strategy === STORY_ASSET_PARALLEL_DRAFT_STRATEGY ? _0x4e6436.filter(_0x1317fc => !isStoryAssetPaidLaneRerunAuthorized(_0x19f63e, _0x1317fc)) : [];
  const _0x205be7 = _0x5a9fe3.strategy === STORY_ASSET_EVIDENCE_BATCHED_DRAFT_STRATEGY ? _0x4c8102.filter(_0x2d80ef => !isStoryAssetPaidBatchRerunAuthorized(_0x19f63e, _0x2d80ef)) : [];
  if (_0x5d610d.length || _0x205be7.length) {
    throw createStoryAssetQualityRerunRequiredError(_0x5a9fe3, _0x5d610d.length ? _0x5d610d : _0x4e6436, _0x205be7.length ? _0x205be7 : _0x4c8102);
  }
  if (_0x5a9fe3.strategy === STORY_ASSET_PARALLEL_DRAFT_STRATEGY) {
    _0x4e6436.forEach(_0x58f030 => {
      archiveAndResetStoryAssetQualityLane(_0x5a9fe3, _0x58f030);
    });
  } else if (_0x5a9fe3.strategy === STORY_ASSET_EVIDENCE_BATCHED_DRAFT_STRATEGY) {
    archiveAndResetStoryAssetQualityBatches(_0x5a9fe3, _0x4c8102);
  }
  const _0x1c78cd = Array.isArray(_0x5a9fe3.qualityReviewHistory) ? _0x5a9fe3.qualityReviewHistory : [];
  _0x1c78cd.push({
    ...cloneValue(_0x5a9fe3.qualityReview),
    recoveredAt: Date.now(),
    recoveryReason: "authorized-quality-rerun"
  });
  _0x5a9fe3.qualityReviewHistory = _0x1c78cd;
  delete _0x5a9fe3.qualityReview;
  _0x5a9fe3.updatedAt = Date.now();
  await _0x4a14cf?.(cloneValue(_0x5a9fe3));
  return _0x5a9fe3;
}
export async function extractStoryAssetsHybridExperimental({
  project = {},
  episodes = [],
  preferLocal = true,
  localExtract = undefined,
  onProgress = null,
  onCheckpoint = null,
  resumeDraft = null,
  diagnostics = null,
  ..._0x411d9b
} = {}) {
  const storyAssetExtractionSources = normalizeStoryAssetExtractionSources(episodes);
  const storyAssetRequirementEvidencePlan = createStoryAssetRequirementEvidencePlan(storyAssetExtractionSources);
  const _0x3ad0fe = {
    character: getHardRequiredStoryAssetNames(storyAssetRequirementEvidencePlan, "character"),
    scene: collectRequiredStorySceneNames(storyAssetRequirementEvidencePlan),
    prop: getHardRequiredStoryAssetNames(storyAssetRequirementEvidencePlan, "prop")
  };
  const storyAssetRequiredContractsByKind = createStoryAssetRequiredContractsByKind({
    project: project,
    requirementEvidence: storyAssetRequirementEvidencePlan,
    sourceScenes: storyAssetExtractionSources,
    requiredAssetNamesByKind: _0x3ad0fe
  });
  const storyAssetAuthoritativeSourceFingerprint = createStoryAssetAuthoritativeSourceFingerprint(storyAssetExtractionSources);
  const _0x4be53d = String(resumeDraft?.hybridAuthoritativeSourceFingerprint || "").trim();
  const _0x381936 = Boolean(_0x4be53d && _0x4be53d !== storyAssetAuthoritativeSourceFingerprint);
  const _0x6eed6b = Boolean(_0x381936 && Number(resumeDraft?.hybridQualityPolicyVersion) >= 5 && Number(resumeDraft?.hybridQualityPolicyVersion) <= STORY_ASSET_HYBRID_QUALITY_POLICY_VERSION && hasSameStoryAssetAuthoritativeContent(resumeDraft?.hybridEvidenceScenes, storyAssetExtractionSources));
  const _0x24e84c = Boolean(_0x381936 && !_0x6eed6b);
  if (_0x6eed6b) {
    reportDiagnostics(diagnostics, "story-asset-hybrid-resume", {
      status: "compatibility-migration",
      reason: "derived-character-normalization-drift"
    });
  }
  const paidRerunAuthorization = _0x411d9b?.paidRerunAuthorization;
  const _0x48027b = _0x24e84c && resumeDraft?.strategy === STORY_ASSET_PARALLEL_DRAFT_STRATEGY ? getStoryAssetPaidDraftKinds(resumeDraft) : [];
  const _0x5e88aa = _0x24e84c && resumeDraft?.strategy === STORY_ASSET_EVIDENCE_BATCHED_DRAFT_STRATEGY ? getStoryAssetProtectedPaidBatchKeys(resumeDraft) : [];
  const _0xdd81b7 = _0x48027b.filter(_0x4099c7 => !isStoryAssetPaidLaneRerunAuthorized(paidRerunAuthorization, _0x4099c7));
  const _0x37626e = _0x5e88aa.filter(_0x53afe3 => !isStoryAssetPaidBatchRerunAuthorized(paidRerunAuthorization, _0x53afe3));
  if (_0xdd81b7.length || _0x37626e.length) {
    const response_19bac5 = cloneValue(resumeDraft);
    response_19bac5.status = "blocked";
    response_19bac5.hybridSourceChangeReview = {
      status: "blocked",
      reason: "authoritative-source-changed",
      previousSourceFingerprint: _0x4be53d,
      nextSourceFingerprint: storyAssetAuthoritativeSourceFingerprint,
      paidKinds: _0x48027b,
      unauthorizedKinds: _0xdd81b7,
      paidBatchKeys: _0x5e88aa,
      unauthorizedBatchKeys: _0x37626e
    };
    response_19bac5.kindStates = response_19bac5.kindStates && typeof response_19bac5.kindStates === "object" ? response_19bac5.kindStates : {};
    _0xdd81b7.forEach(_0x360b52 => {
      response_19bac5.kindStates[_0x360b52] = {
        ...(response_19bac5.kindStates[_0x360b52] || {}),
        kind: _0x360b52,
        status: "blocked-source-changed",
        errorType: "authoritative-source-changed",
        errorMessage: "剧本权威正文已变化；需要用户明确授权后才能重新提交该付费通道。"
      };
    });
    response_19bac5.batchSubmissionRecords = response_19bac5.batchSubmissionRecords && typeof response_19bac5.batchSubmissionRecords === "object" ? response_19bac5.batchSubmissionRecords : {};
    _0x37626e.forEach(_0x474610 => {
      const response_28fb29 = response_19bac5.batchSubmissionRecords[_0x474610];
      if (!response_28fb29) {
        return;
      }
      if (response_28fb29.status !== "blocked-incompatible") {
        response_28fb29.incompatiblePreviousStatus = response_28fb29.status;
      }
      response_28fb29.status = "blocked-incompatible";
      response_28fb29.errorType = "authoritative-source-changed";
      response_28fb29.errorMessage = "剧本权威正文已变化；需要逐批明确授权后才能重新提交该付费批次。";
      response_28fb29.blockedAt = Date.now();
    });
    response_19bac5.failures = _0xdd81b7.map(_0xce539b => ({
      stage: "kind",
      kind: _0xce539b,
      errorType: "authoritative-source-changed",
      errorMessage: "剧本权威正文已变化；需要用户明确授权后才能重新提交该付费通道。"
    }));
    response_19bac5.updatedAt = Date.now();
    await onCheckpoint?.(response_19bac5);
    const error = new Error("剧本权威正文已变化；已有付费提交未获得精确授权，未自动重新请求。");
    error.type = "ASSET_AUTHORITATIVE_SOURCE_CHANGED";
    error.blockedKinds = _0xdd81b7;
    error.blockedBatchIds = _0x37626e;
    error.assetExtractionDraft = cloneValue(response_19bac5);
    throw error;
  }
  if (_0x24e84c && _0x48027b.length) {
    const _0x213dcb = Array.isArray(resumeDraft?.hybridPaidSourceHistory) ? cloneValue(resumeDraft.hybridPaidSourceHistory) : [];
    const _0x186916 = [..._0x213dcb, createStoryAssetSourceChangePaidHistoryEntry(resumeDraft, _0x48027b, _0x4be53d, storyAssetAuthoritativeSourceFingerprint)];
    const _0x1f6c2e = onCheckpoint;
    onCheckpoint = async _0x1ad9ca => {
      await _0x1f6c2e?.({
        ..._0x1ad9ca,
        hybridPaidSourceHistory: cloneValue(_0x186916)
      });
    };
  }
  if (_0x24e84c && _0x5e88aa.length) {
    const _0x5b3a2d = cloneValue(resumeDraft?.paidBatchHistory || {});
    _0x5e88aa.forEach(_0x122830 => {
      const _0x136763 = Array.isArray(_0x5b3a2d[_0x122830]) ? _0x5b3a2d[_0x122830] : [];
      _0x136763.push({
        ...cloneValue(resumeDraft?.batchSubmissionRecords?.[_0x122830]),
        archivedAt: Date.now(),
        archiveReason: "authorized-authoritative-source-change-rerun",
        previousSourceFingerprint: _0x4be53d,
        nextSourceFingerprint: storyAssetAuthoritativeSourceFingerprint
      });
      _0x5b3a2d[_0x122830] = _0x136763;
    });
    const _0x73db7f = onCheckpoint;
    onCheckpoint = async _0x48403e => {
      const _0x19bc99 = _0x48403e?.paidBatchHistory && typeof _0x48403e.paidBatchHistory === "object" ? _0x48403e.paidBatchHistory : {};
      const _0xacf54d = cloneValue(_0x5b3a2d);
      Object.entries(_0x19bc99).forEach(([_0x3187c6, _0x591e72]) => {
        _0xacf54d[_0x3187c6] = [...(Array.isArray(_0xacf54d[_0x3187c6]) ? _0xacf54d[_0x3187c6] : []), ...(Array.isArray(_0x591e72) ? cloneValue(_0x591e72) : [])];
      });
      await _0x73db7f?.({
        ..._0x48403e,
        paidBatchHistory: _0xacf54d
      });
    };
  }
  let _0x21be0b = _0x24e84c ? null : resumeDraft;
  _0x21be0b = await prepareStoryAssetQualityRecoveryDraft(_0x21be0b, paidRerunAuthorization, onCheckpoint);
  if (_0x24e84c) {
    reportDiagnostics(diagnostics, "story-asset-hybrid-resume", {
      status: "invalidated",
      reason: "authoritative-source-changed"
    });
  }
  const _0x156c2b = async ({
    extractionMode: _0x402d5d,
    localRuntime = null,
    candidateInventory = null,
    capacityError: _0x426bb1
  }) => {
    const _0x246399 = _0x21be0b?.strategy === STORY_ASSET_EVIDENCE_BATCHED_DRAFT_STRATEGY && Array.isArray(_0x21be0b?.hybridEvidenceScenes) && _0x21be0b.hybridEvidenceScenes.length ? cloneValue(_0x21be0b.hybridEvidenceScenes) : storyAssetExtractionSources;
    const _0x135213 = Boolean(_0x21be0b?.strategy === STORY_ASSET_PARALLEL_DRAFT_STRATEGY);
    const _0x3c609a = _0x135213 ? getStoryAssetPaidDraftKinds(_0x21be0b) : [];
    const _0x5ef4a3 = _0x3c609a.filter(_0x3f33e1 => !isStoryAssetPaidLaneRerunAuthorized(paidRerunAuthorization, _0x3f33e1));
    if (_0x5ef4a3.length) {
      const response_42ce79 = cloneValue(_0x21be0b);
      response_42ce79.status = "blocked";
      response_42ce79.hybridCapacityReview = {
        status: "blocked",
        reason: "parallel-contract-over-capacity",
        paidKinds: _0x3c609a,
        unauthorizedKinds: _0x5ef4a3,
        capacityDetails: cloneValue(_0x426bb1?.capacityDetails)
      };
      response_42ce79.kindStates = response_42ce79.kindStates && typeof response_42ce79.kindStates === "object" ? response_42ce79.kindStates : {};
      _0x5ef4a3.forEach(_0x45d9f5 => {
        response_42ce79.kindStates[_0x45d9f5] = {
          ...(response_42ce79.kindStates?.[_0x45d9f5] || {}),
          kind: _0x45d9f5,
          status: "blocked-incompatible",
          errorType: "capacity-strategy-incompatible",
          errorMessage: "当前完整输出合同需要切换到证据分批链；需要用户明确授权后才能重新提交该付费通道。"
        };
      });
      response_42ce79.updatedAt = Date.now();
      await onCheckpoint?.(response_42ce79);
      const error = new Error("完整输出合同超过单路安全容量；" + _0x5ef4a3.join("、") + "已有付费结果，未自动切换并重新请求。");
      error.type = "ASSET_CONTRACT_INCOMPATIBLE";
      error.blockedKinds = _0x5ef4a3;
      error.assetExtractionDraft = cloneValue(response_42ce79);
      throw error;
    }
    reportDiagnostics(diagnostics, "story-asset-hybrid-capacity-route", {
      status: "started",
      extractionMode: _0x402d5d,
      ...(_0x426bb1?.capacityDetails || {}),
      requestLimit: 3
    });
    const _0x3e51d9 = _0x135213 && _0x3c609a.length ? [...(Array.isArray(_0x21be0b?.hybridPaidStrategyHistory) ? cloneValue(_0x21be0b.hybridPaidStrategyHistory) : []), {
      ...createStoryAssetSourceChangePaidHistoryEntry(_0x21be0b, _0x3c609a, _0x21be0b?.hybridAuthoritativeSourceFingerprint || "", storyAssetAuthoritativeSourceFingerprint),
      reason: "authorized-capacity-strategy-rerun",
      capacityDetails: cloneValue(_0x426bb1?.capacityDetails)
    }] : null;
    let _0x5a7228 = null;
    const _0x4adc72 = async _0x2d8708 => {
      const _0x1759ab = {
        ..._0x2d8708,
        hybridQualityPolicyVersion: STORY_ASSET_HYBRID_QUALITY_POLICY_VERSION,
        hybridExtractionMode: _0x402d5d,
        hybridCapacityFallback: {
          strategy: "evidence-batched-api",
          requestLimit: 3,
          capacityDetails: cloneValue(_0x426bb1?.capacityDetails)
        },
        hybridEvidenceScenes: cloneValue(_0x246399),
        hybridLocalRuntime: localRuntime || _0x2d8708?.hybridLocalRuntime || null,
        ...(candidateInventory ? {
          hybridCandidateInventory: cloneValue(candidateInventory)
        } : {}),
        ...(_0x3e51d9 ? {
          hybridPaidStrategyHistory: cloneValue(_0x3e51d9)
        } : {}),
        hybridAuthoritativeSourceFingerprint: storyAssetAuthoritativeSourceFingerprint
      };
      _0x5a7228 = cloneValue(_0x1759ab);
      await onCheckpoint?.(_0x1759ab);
    };
    let _0xbfeddd = null;
    try {
      _0xbfeddd = await extractStoryAssetsEvidenceBatched({
        ..._0x411d9b,
        project: project,
        episodes: episodes,
        sourceScenes: _0x246399,
        authoritativeSourceScenes: createHardAuthoritativeSourceScenes(storyAssetExtractionSources, storyAssetRequirementEvidencePlan),
        diagnostics: diagnostics,
        onProgress: onProgress,
        resumeDraft: _0x135213 ? null : _0x21be0b,
        allowLocalBaselineFallback: false,
        requestLimit: 3,
        onCheckpoint: _0x4adc72
      });
    } catch (error_3882ab) {
      if (_0x5a7228 && ["ASSET_EXTRACTION_CONTINUE_REQUIRED", "ASSET_SUBMISSION_AMBIGUOUS", "ASSET_PAID_RESULT_BLOCKED", "ASSET_CONTRACT_INCOMPATIBLE"].includes(error_3882ab?.type)) {
        error_3882ab.assetExtractionDraft = {
          ...cloneValue(_0x5a7228),
          ...cloneValue(error_3882ab.assetExtractionDraft || {}),
          hybridQualityPolicyVersion: _0x5a7228.hybridQualityPolicyVersion,
          hybridExtractionMode: _0x5a7228.hybridExtractionMode,
          hybridCapacityFallback: cloneValue(_0x5a7228.hybridCapacityFallback),
          hybridEvidenceScenes: cloneValue(_0x5a7228.hybridEvidenceScenes),
          hybridLocalRuntime: cloneValue(_0x5a7228.hybridLocalRuntime),
          hybridCandidateInventory: cloneValue(_0x5a7228.hybridCandidateInventory),
          hybridAuthoritativeSourceFingerprint: _0x5a7228.hybridAuthoritativeSourceFingerprint
        };
      }
      throw error_3882ab;
    }
    const _0x3d7117 = removeNarrativeUploadFallbackCharacterAssets(_0xbfeddd, storyAssetRequirementEvidencePlan, storyAssetExtractionSources, storyAssetExtractionSources);
    try {
      assertStoryAssetPublicResultQuality(_0x3d7117, storyAssetExtractionSources, _0x3ad0fe);
    } catch (error_3f1211) {
      await checkpointStoryAssetQualityFailure(error_3f1211, _0x5a7228, _0x4adc72);
      throw error_3f1211;
    }
    return {
      ..._0x3d7117,
      extractionStrategy: _0x3d7117.extractionStrategy,
      extractionMode: _0x402d5d,
      localRuntime: localRuntime
    };
  };
  const hasCompleteStructuredStorySceneEvidence2 = hasCompleteStructuredStorySceneEvidence(storyAssetExtractionSources, storyAssetRequirementEvidencePlan);
  if (shouldUseDirectStoryAssetApi(project, storyAssetExtractionSources)) {
    const storyProjectChapterCharacters = getStoryProjectChapterCharacters(project);
    const reusableStoryAssetCandidateInventory = getReusableStoryAssetCandidateInventory(_0x21be0b, storyAssetAuthoritativeSourceFingerprint, _0x6eed6b ? [_0x21be0b?.hybridAuthoritativeSourceFingerprint] : []);
    const _0x2f43c7 = Boolean(_0x21be0b && !reusableStoryAssetCandidateInventory);
    let response_38707f = reusableStoryAssetCandidateInventory;
    if (!response_38707f && _0x2f43c7) {
      response_38707f = createStoryAssetCandidateInventory({
        status: "disabled",
        sourceFingerprint: storyAssetAuthoritativeSourceFingerprint
      });
    } else if (!response_38707f && !preferLocal) {
      response_38707f = createStoryAssetCandidateInventory({
        status: "disabled",
        sourceFingerprint: storyAssetAuthoritativeSourceFingerprint
      });
    } else if (!response_38707f) {
      try {
        const storyAssetMentionsLocal = await extractStoryAssetMentionsLocal({
          sourceScenes: storyAssetExtractionSources,
          ...(typeof localExtract === "function" ? {
            localExtract: localExtract
          } : {}),
          onProgress: onProgress
        });
        const _0x3a8c56 = storyAssetMentionsLocal.mentions.length ? createStoryAssetLocalEvidenceScenes(storyAssetExtractionSources, storyAssetMentionsLocal.mentions) : [];
        const _0x457390 = {
          model: storyAssetMentionsLocal.model,
          device: storyAssetMentionsLocal.device,
          precision: storyAssetMentionsLocal.precision,
          mentionCount: storyAssetMentionsLocal.mentions.length,
          originalCharacters: storyAssetExtractionSources.reduce((_0x52c703, _0x45eb2a) => _0x52c703 + _0x45eb2a.body.length, 0),
          evidenceCharacters: _0x3a8c56.reduce((_0x439087, _0x10c071) => _0x439087 + _0x10c071.body.length, 0)
        };
        response_38707f = createStoryAssetCandidateInventory({
          status: "ready",
          evidenceScenes: _0x3a8c56,
          localRuntime: _0x457390,
          sourceFingerprint: storyAssetAuthoritativeSourceFingerprint
        });
        reportDiagnostics(diagnostics, "story-asset-hybrid-local", {
          status: "succeeded",
          ..._0x457390,
          purpose: "optional-candidate-inventory"
        });
      } catch (error_4a71bb) {
        response_38707f = createStoryAssetCandidateInventory({
          status: "unavailable",
          sourceFingerprint: storyAssetAuthoritativeSourceFingerprint
        });
        reportDiagnostics(diagnostics, "story-asset-hybrid-local", {
          status: "fallback",
          purpose: "optional-candidate-inventory",
          errorMessage: String(error_4a71bb?.message || error_4a71bb || "")
        });
      }
    }
    const budgetedStoryAssetEvidenceProject = createBudgetedStoryAssetEvidenceProject(project, storyAssetExtractionSources, {
      requirementEvidence: storyAssetRequirementEvidencePlan,
      includeAllSceneHeadings: true,
      includeAllSceneCharacters: true,
      bodyCharacterBudget: STORY_ASSET_DIRECT_API_MAX_SOURCE_CHARACTERS
    });
    const _0x4aea88 = response_38707f.status === "ready" && response_38707f.evidenceScenes.length ? createStoryAssetOptionalCandidatesByKind(response_38707f.evidenceScenes, storyAssetExtractionSources, {
      maxItemsPerKind: STORY_ASSET_CANDIDATE_MAX_ITEMS_PER_KIND,
      maxCharactersPerKind: STORY_ASSET_CANDIDATE_MAX_CHARACTERS_PER_KIND,
      hardRequiredAssetNamesByKind: _0x3ad0fe
    }) : createEmptyStoryAssetCandidatesByKind();
    const _0xf89390 = mergeStoryAssetActionPropCandidates(_0x4aea88, storyAssetExtractionSources);
    let _0x5623f6 = null;
    try {
      _0x5623f6 = resolveStoryAssetFocusedOutputMode({
        requiredAssetNamesByKind: _0x3ad0fe,
        candidateAssetsByKind: _0xf89390,
        maxOutputTokens: STORY_ASSET_FOCUSED_MAX_OUTPUT_TOKENS
      });
    } catch (error_480961) {
      if (error_480961?.type !== "ASSET_OUTPUT_CAPACITY") {
        throw error_480961;
      }
      return _0x156c2b({
        extractionMode: "parallel-api-capacity-batched",
        localRuntime: response_38707f.localRuntime || null,
        candidateInventory: response_38707f,
        capacityError: error_480961
      });
    }
    const candidateAssetsByKind = _0x5623f6.candidateAssetsByKind;
    reportDiagnostics(diagnostics, "story-asset-hybrid-parallel-api", {
      status: "started",
      chapterCharacters: storyProjectChapterCharacters,
      sourceSceneCount: storyAssetExtractionSources.length
    });
    onProgress?.({
      stage: "parallel-api-asset-extraction",
      current: 0,
      total: 3,
      message: "完整剧本共 " + storyProjectChapterCharacters + " 字，正在分别提取角色、场景与道具；三类各调用一次且不自动重试"
    });
    const _0x4472a3 = _0x21be0b;
    const storyAssetQualityResumeRequirementAliases = createStoryAssetQualityResumeRequirementAliases(_0x21be0b, _0x3ad0fe, storyAssetExtractionSources);
    const _0x5bd31f = _0x21be0b && Number(_0x21be0b?.hybridQualityPolicyVersion || 0) < 5 ? [{
      project: project,
      requiredAssetNamesByKind: _0x3ad0fe
    }] : [];
    const isStoryAssetSceneHeadingContractMigration2 = isStoryAssetSceneHeadingContractMigration({
      resumeDraft: _0x4472a3,
      requiredAssetNamesByKind: _0x3ad0fe,
      requiredAssetsByKind: storyAssetRequiredContractsByKind,
      candidateAssetsByKind: candidateAssetsByKind,
      responseModeByKind: _0x5623f6.modeByKind
    });
    const _0x43d641 = isStoryAssetSceneHeadingContractMigration2;
    if (isStoryAssetSceneHeadingContractMigration2) {
      _0x5bd31f.push({
        project: budgetedStoryAssetEvidenceProject,
        requiredAssetNamesByKind: getSavedStoryAssetRequiredNamesByKind(_0x4472a3)
      });
      reportDiagnostics(diagnostics, "story-asset-hybrid-resume", {
        status: "compatibility-migration",
        reason: "scene-heading-label-normalization"
      });
    }
    let _0x1b3f9e = null;
    const storyAssetsParallel = await extractStoryAssetsParallel({
      ..._0x411d9b,
      project: budgetedStoryAssetEvidenceProject,
      requiredAssetNamesByKind: _0x3ad0fe,
      requiredAssetsByKind: storyAssetRequiredContractsByKind,
      candidateAssetsByKind: candidateAssetsByKind,
      compactOutputByKind: _0x5623f6.modeByKind,
      resumeRequiredAssetNamesByKindAliases: storyAssetQualityResumeRequirementAliases,
      resumeSourceAliases: _0x5bd31f,
      resumeSourceFingerprintAliases: [],
      allowSavedPaidResultContractRevalidation: _0x43d641,
      allowOversizedPrompt: true,
      automaticRecovery: false,
      structuredOutputFallback: "none",
      maxOutputTokens: STORY_ASSET_FOCUSED_MAX_OUTPUT_TOKENS,
      onCheckpoint: async _0x556913 => {
        const _0x11bdd8 = {
          ..._0x556913,
          hybridQualityPolicyVersion: STORY_ASSET_HYBRID_QUALITY_POLICY_VERSION,
          hybridExtractionMode: "parallel-api",
          hybridEvidenceScenes: cloneValue(storyAssetExtractionSources),
          hybridCandidateInventory: cloneValue(response_38707f),
          hybridAuthoritativeSourceFingerprint: storyAssetAuthoritativeSourceFingerprint
        };
        _0x1b3f9e = cloneValue(_0x11bdd8);
        await onCheckpoint?.(_0x11bdd8);
      },
      resumeDraft: _0x4472a3,
      resumeCompatibilityPolicyVersion: Number(_0x21be0b?.hybridQualityPolicyVersion || 0),
      onProgress: onProgress
    });
    const _0xecce38 = removeNarrativeUploadFallbackCharacterAssets(consolidateDirectStorySceneAssets(lockStoryAssetRequiredSourceChapterIds(storyAssetsParallel, storyAssetRequiredContractsByKind, candidateAssetsByKind), _0x3ad0fe.scene), storyAssetRequirementEvidencePlan, storyAssetExtractionSources, storyAssetExtractionSources);
    try {
      assertStoryAssetPublicResultQuality(_0xecce38, storyAssetExtractionSources, _0x3ad0fe);
    } catch (error_4c0a43) {
      await checkpointStoryAssetQualityFailure(error_4c0a43, _0x1b3f9e, onCheckpoint);
      throw error_4c0a43;
    }
    reportDiagnostics(diagnostics, "story-asset-hybrid-parallel-api", {
      status: "succeeded",
      chapterCharacters: storyProjectChapterCharacters,
      assetCount: _0xecce38.assets.length
    });
    return {
      ..._0xecce38,
      extractionMode: "parallel-api",
      localRuntime: response_38707f.localRuntime || null
    };
  }
  let _0x101330 = "api-fallback";
  let _0xc472cf = null;
  let _0x23bf9b = false;
  const _0x3d5f1a = _0x21be0b?.qualityReview?.status === "blocked" ? String(_0x21be0b?.hybridExtractionMode || "").trim() : "";
  const _0x41106b = Boolean(Array.isArray(_0x21be0b?.hybridEvidenceScenes) && (_0x21be0b?.hybridExtractionMode === "local-pp-uie" || _0x21be0b?.strategy === STORY_ASSET_EVIDENCE_BATCHED_DRAFT_STRATEGY));
  let _0x28fa3e = _0x41106b ? cloneValue(_0x21be0b.hybridEvidenceScenes) : null;
  if (_0x3d5f1a === "api-fallback") {
    _0x23bf9b = _0x21be0b?.strategy === STORY_ASSET_PARALLEL_DRAFT_STRATEGY && Array.isArray(_0x21be0b?.hybridEvidenceScenes);
    _0x28fa3e = _0x23bf9b ? cloneValue(_0x21be0b.hybridEvidenceScenes) : storyAssetExtractionSources;
  } else if (preferLocal && !_0x28fa3e) {
    try {
      const storyAssetMentionsLocal = await extractStoryAssetMentionsLocal({
        sourceScenes: storyAssetExtractionSources,
        ...(typeof localExtract === "function" ? {
          localExtract: localExtract
        } : {}),
        onProgress: onProgress
      });
      if (!storyAssetMentionsLocal.mentions.length && !hasCompleteStructuredStorySceneEvidence2) {
        throw createMissingLocalStoryAssetEvidenceError();
      }
      _0x28fa3e = createStoryAssetLocalEvidenceScenes(storyAssetExtractionSources, storyAssetMentionsLocal.mentions);
      _0x101330 = "local-pp-uie";
      _0xc472cf = {
        model: storyAssetMentionsLocal.model,
        device: storyAssetMentionsLocal.device,
        precision: storyAssetMentionsLocal.precision,
        mentionCount: storyAssetMentionsLocal.mentions.length,
        originalCharacters: storyAssetExtractionSources.reduce((_0x1f4c6e, _0x7371ad) => _0x1f4c6e + _0x7371ad.body.length, 0),
        evidenceCharacters: _0x28fa3e.reduce((_0x50d070, _0x206177) => _0x50d070 + _0x206177.body.length, 0)
      };
      reportDiagnostics(diagnostics, "story-asset-hybrid-local", {
        status: "succeeded",
        ..._0xc472cf
      });
      onProgress?.({
        stage: "local-evidence-ready",
        current: 1,
        total: 1,
        message: "PP-UIE 已把正文压缩为 " + _0xc472cf.evidenceCharacters + " 字证据，正在按资产建立档案并调用 API 核验事实、补全视觉"
      });
    } catch (error_382429) {
      if (!hasCompleteStructuredStorySceneEvidence2) {
        reportDiagnostics(diagnostics, "story-asset-hybrid-local", {
          status: "stopped",
          errorMessage: String(error_382429?.message || error_382429 || ""),
          apiRequestCount: 0
        });
        throw createMissingLocalStoryAssetEvidenceError(error_382429);
      }
      _0x101330 = "api-fallback";
      _0x28fa3e = createStoryAssetLocalEvidenceScenes(storyAssetExtractionSources, []);
      _0x23bf9b = true;
      reportDiagnostics(diagnostics, "story-asset-hybrid-local", {
        status: "fallback",
        errorMessage: String(error_382429?.message || error_382429 || "")
      });
      onProgress?.({
        stage: "local-evidence-fallback",
        current: 0,
        total: 1,
        message: "本地 PP-UIE 不可用，已改用结构化首尾证据；角色、场景、道具各调用一次且不自动重试"
      });
    }
  } else if (_0x28fa3e) {
    _0x101330 = "local-pp-uie";
    _0xc472cf = _0x21be0b?.hybridLocalRuntime ? cloneValue(_0x21be0b.hybridLocalRuntime) : null;
  } else {
    _0x28fa3e = createStoryAssetLocalEvidenceScenes(storyAssetExtractionSources, []);
    _0x23bf9b = true;
  }
  if (_0x101330 === "local-pp-uie" || _0x23bf9b) {
    const _0x164293 = _0x21be0b;
    const storyAssetQualityResumeRequirementAliases = createStoryAssetQualityResumeRequirementAliases(_0x21be0b, _0x3ad0fe, storyAssetExtractionSources);
    const budgetedStoryAssetEvidenceProject = createBudgetedStoryAssetEvidenceProject(project, _0x28fa3e, {
      requirementEvidence: storyAssetRequirementEvidencePlan
    });
    const _0x136edf = Number(_0x21be0b?.hybridQualityPolicyVersion) || 0;
    const _0x2ed0d7 = storyAssetQualityResumeRequirementAliases.map(_0x5c7101 => ({
      project: createBudgetedStoryAssetEvidenceProject(project, _0x28fa3e, _0x136edf >= 3 ? {
        requirementEvidence: storyAssetRequirementEvidencePlan,
        includeAllSceneCharacters: true
      } : {
        includeAllSceneHeadings: true,
        includeAllSceneCharacters: true
      }),
      requiredAssetNamesByKind: _0x5c7101
    }));
    if (_0x21be0b && _0x136edf < 5) {
      _0x2ed0d7.push({
        project: createBudgetedStoryAssetEvidenceProject(project, _0x28fa3e, {
          requirementEvidence: storyAssetRequirementEvidencePlan,
          includeAllSceneHeadings: _0x136edf < 3,
          includeAllSceneCharacters: true,
          bodyCharacterBudget: Number.MAX_SAFE_INTEGER
        }),
        requiredAssetNamesByKind: _0x3ad0fe
      });
    }
    const _0x525b9f = mergeStoryAssetActionPropCandidates(createStoryAssetOptionalCandidatesByKind(_0x28fa3e, storyAssetExtractionSources, {
      maxItemsPerKind: STORY_ASSET_CANDIDATE_MAX_ITEMS_PER_KIND,
      maxCharactersPerKind: STORY_ASSET_CANDIDATE_MAX_CHARACTERS_PER_KIND,
      hardRequiredAssetNamesByKind: _0x3ad0fe
    }), storyAssetExtractionSources);
    let _0xff7118 = null;
    try {
      _0xff7118 = resolveStoryAssetFocusedOutputMode({
        requiredAssetNamesByKind: _0x3ad0fe,
        candidateAssetsByKind: _0x525b9f,
        maxOutputTokens: STORY_ASSET_FOCUSED_MAX_OUTPUT_TOKENS
      });
    } catch (error_39e542) {
      if (error_39e542?.type !== "ASSET_OUTPUT_CAPACITY") {
        throw error_39e542;
      }
      return _0x156c2b({
        extractionMode: _0x101330 + "-capacity-batched",
        localRuntime: _0xc472cf,
        capacityError: error_39e542
      });
    }
    const candidateAssetsByKind = _0xff7118.candidateAssetsByKind;
    const isStoryAssetSceneHeadingContractMigration2 = isStoryAssetSceneHeadingContractMigration({
      resumeDraft: _0x164293,
      requiredAssetNamesByKind: _0x3ad0fe,
      requiredAssetsByKind: storyAssetRequiredContractsByKind,
      candidateAssetsByKind: candidateAssetsByKind,
      responseModeByKind: _0xff7118.modeByKind
    });
    const _0x5b8ce1 = isStoryAssetSceneHeadingContractMigration2;
    if (isStoryAssetSceneHeadingContractMigration2) {
      _0x2ed0d7.push({
        project: budgetedStoryAssetEvidenceProject,
        requiredAssetNamesByKind: getSavedStoryAssetRequiredNamesByKind(_0x164293)
      });
      reportDiagnostics(diagnostics, "story-asset-hybrid-resume", {
        status: "compatibility-migration",
        reason: "scene-heading-label-normalization"
      });
    }
    onProgress?.({
      stage: "parallel-api-asset-extraction",
      current: 0,
      total: 3,
      message: _0x101330 === "local-pp-uie" ? "本地证据已准备，正在并行反推角色、场景与道具；三类各调用一次且不自动重试" : "结构化证据已准备，正在并行反推角色、场景与道具；三类各调用一次且不自动重试"
    });
    let _0x188c09 = null;
    const _0x305a49 = async _0x204748 => {
      const _0x535e7a = {
        ..._0x204748,
        hybridQualityPolicyVersion: STORY_ASSET_HYBRID_QUALITY_POLICY_VERSION,
        hybridExtractionMode: _0x101330,
        hybridEvidenceScenes: cloneValue(_0x28fa3e),
        hybridLocalRuntime: _0xc472cf || _0x204748?.hybridLocalRuntime || null,
        hybridAuthoritativeSourceFingerprint: storyAssetAuthoritativeSourceFingerprint
      };
      _0x188c09 = cloneValue(_0x535e7a);
      await onCheckpoint?.(_0x535e7a);
    };
    const storyAssetsParallel = await extractStoryAssetsParallel({
      ..._0x411d9b,
      project: budgetedStoryAssetEvidenceProject,
      requiredAssetNamesByKind: _0x3ad0fe,
      requiredAssetsByKind: storyAssetRequiredContractsByKind,
      candidateAssetsByKind: candidateAssetsByKind,
      compactOutputByKind: _0xff7118.modeByKind,
      resumeRequiredAssetNamesByKindAliases: storyAssetQualityResumeRequirementAliases,
      resumeSourceAliases: _0x2ed0d7,
      resumeSourceFingerprintAliases: [],
      allowSavedPaidResultContractRevalidation: _0x5b8ce1,
      allowOversizedPrompt: true,
      automaticRecovery: false,
      structuredOutputFallback: "none",
      maxOutputTokens: STORY_ASSET_FOCUSED_MAX_OUTPUT_TOKENS,
      resumeDraft: _0x164293,
      resumeCompatibilityPolicyVersion: Number(_0x21be0b?.hybridQualityPolicyVersion || 0),
      onProgress: onProgress,
      onCheckpoint: _0x305a49
    });
    const _0x5271a2 = removeNarrativeUploadFallbackCharacterAssets(consolidateDirectStorySceneAssets(lockStoryAssetRequiredSourceChapterIds(storyAssetsParallel, storyAssetRequiredContractsByKind, candidateAssetsByKind), _0x3ad0fe.scene), storyAssetRequirementEvidencePlan, _0x28fa3e, storyAssetExtractionSources, {
      requireVerifiedFallbackCharacters: true
    });
    try {
      assertStoryAssetPublicResultQuality(_0x5271a2, storyAssetExtractionSources, _0x3ad0fe);
    } catch (error_4b58df) {
      await checkpointStoryAssetQualityFailure(error_4b58df, _0x188c09, _0x305a49);
      throw error_4b58df;
    }
    return {
      ..._0x5271a2,
      extractionStrategy: _0x101330 === "local-pp-uie" ? "local-pp-uie-plus-parallel-api" : "bounded-parallel-api-fallback",
      extractionMode: _0x101330,
      localRuntime: _0xc472cf
    };
  }
  let _0x3c8953 = null;
  const _0x4d131b = async _0x2ebda0 => {
    const _0x41f0d5 = {
      ..._0x2ebda0,
      hybridQualityPolicyVersion: STORY_ASSET_HYBRID_QUALITY_POLICY_VERSION,
      hybridExtractionMode: _0x101330,
      hybridEvidenceScenes: _0x101330 === "local-pp-uie" ? cloneValue(_0x28fa3e) : null,
      hybridLocalRuntime: _0xc472cf || _0x2ebda0?.hybridLocalRuntime || null,
      hybridAuthoritativeSourceFingerprint: storyAssetAuthoritativeSourceFingerprint
    };
    _0x3c8953 = cloneValue(_0x41f0d5);
    await onCheckpoint?.(_0x41f0d5);
  };
  const storyAssetsEvidenceBatched = await extractStoryAssetsEvidenceBatched({
    ..._0x411d9b,
    project: project,
    episodes: episodes,
    sourceScenes: _0x28fa3e,
    authoritativeSourceScenes: createHardAuthoritativeSourceScenes(storyAssetExtractionSources, storyAssetRequirementEvidencePlan),
    diagnostics: diagnostics,
    onProgress: onProgress,
    resumeDraft: _0x21be0b,
    allowLocalBaselineFallback: false,
    requestLimit: 3,
    onCheckpoint: _0x4d131b
  });
  const _0x52f24f = removeNarrativeUploadFallbackCharacterAssets(storyAssetsEvidenceBatched, storyAssetRequirementEvidencePlan, _0x28fa3e, storyAssetExtractionSources);
  try {
    assertStoryAssetPublicResultQuality(_0x52f24f, storyAssetExtractionSources, _0x3ad0fe);
  } catch (error_564bfe) {
    await checkpointStoryAssetQualityFailure(error_564bfe, _0x3c8953, _0x4d131b);
    throw error_564bfe;
  }
  return {
    ..._0x52f24f,
    extractionStrategy: _0x52f24f.extractionStrategy,
    extractionMode: _0x101330,
    localRuntime: _0xc472cf
  };
}
