import { normalizeStoryPromptMode } from "./storyPromptModes.js";
import { normalizeStoryPromptLanguage } from "../../domain/storyGeneration/promptLanguage.js";
export const STORY_CLIP_ADJUSTMENT_SCOPES = Object.freeze(["selection", "prompt", "clip"]);
export const STORY_CLIP_PROMPT_HISTORY_LIMIT = 20;
function normalizeText(_0x29f06e) {
  return String(_0x29f06e || "").trim();
}
export function buildStoryClipAdjustmentGenerationKey(_0x228de6 = "", _0x4158b9 = "", _0x59dee1 = "") {
  const _0x3e4399 = [_0x228de6, _0x4158b9, _0x59dee1].map(normalizeText);
  if (_0x3e4399.every(Boolean)) {
    return JSON.stringify(_0x3e4399);
  } else {
    return "";
  }
}
export function isStoryClipAdjustmentGenerating(_0x232427 = {}, _0x48d587 = {}, _0x1e06f = {}) {
  const storyClipAdjustmentGenerationKey = buildStoryClipAdjustmentGenerationKey(_0x232427?.data?.project?.id, _0x48d587?.id, _0x1e06f?.id);
  return Boolean(storyClipAdjustmentGenerationKey && Array.isArray(_0x232427?.clipAdjustmentGeneratingIds) && _0x232427.clipAdjustmentGeneratingIds.includes(storyClipAdjustmentGenerationKey));
}
function normalizeDurationSeconds(_0x48fc2) {
  const _0x30d2e0 = String(_0x48fc2 ?? "").match(/\d+(?:\.\d+)?/);
  const _0x11c140 = Number(_0x30d2e0?.[0]);
  if (Number.isFinite(_0x11c140) && _0x11c140 > 0) {
    return Number(_0x11c140.toFixed(1));
  } else {
    return 0;
  }
}
function formatDurationSeconds(_0x404d0f) {
  const durationSeconds = normalizeDurationSeconds(_0x404d0f);
  if (durationSeconds > 0) {
    return durationSeconds.toFixed(1) + "s";
  } else {
    return "";
  }
}
function hashPromptHistoryValue(_0x464000) {
  let _0xcb69ca = 2166136261;
  const _0x4d4f3f = String(_0x464000 || "");
  for (let _0x18d728 = 0; _0x18d728 < _0x4d4f3f.length; _0x18d728 += 1) {
    _0xcb69ca ^= _0x4d4f3f.charCodeAt(_0x18d728);
    _0xcb69ca = Math.imul(_0xcb69ca, 16777619);
  }
  return (_0xcb69ca >>> 0).toString(36);
}
function getPromptHistoryEntryKey(_0x53b06f = {}) {
  return [normalizeText(_0x53b06f.promptHtml), normalizeStoryPromptLanguage(_0x53b06f.promptLanguage), normalizeStoryPromptMode(_0x53b06f.promptMode, {
    allowDeveloperModes: true
  }), normalizeDurationSeconds(_0x53b06f.durationSec || _0x53b06f.duration)].join("\0");
}
export function normalizeStoryClipPromptHistory(_0x2274e0 = []) {
  const _0x265e85 = [];
  const set = new Set();
  for (const _0x4495da of Array.isArray(_0x2274e0) ? _0x2274e0 : []) {
    if (!_0x4495da || typeof _0x4495da !== "object") {
      continue;
    }
    const text = normalizeText(_0x4495da.promptHtml || _0x4495da.prompt);
    if (!text) {
      continue;
    }
    const storyPromptMode = normalizeStoryPromptMode(_0x4495da.promptMode, {
      allowDeveloperModes: true
    });
    const durationSeconds = normalizeDurationSeconds(_0x4495da.durationSec || _0x4495da.durationSeconds || _0x4495da.duration);
    const _0x344fe2 = Number(_0x4495da.savedAt || _0x4495da.createdAt);
    const _0x5632d7 = Number.isFinite(_0x344fe2) && _0x344fe2 > 0 ? Math.trunc(_0x344fe2) : 0;
    const _0x34f802 = {
      id: normalizeText(_0x4495da.id) || "prompt-history-" + _0x5632d7 + "-" + hashPromptHistoryValue(text + "\0" + storyPromptMode + "\0" + durationSeconds),
      promptHtml: text,
      promptMode: storyPromptMode,
      promptLanguage: normalizeStoryPromptLanguage(_0x4495da.promptLanguage),
      durationSec: durationSeconds,
      duration: durationSeconds > 0 ? formatDurationSeconds(durationSeconds) : normalizeText(_0x4495da.duration),
      instruction: normalizeText(_0x4495da.instruction),
      source: normalizeText(_0x4495da.source) || "ai-adjustment",
      savedAt: _0x5632d7
    };
    const promptHistoryEntryKey = getPromptHistoryEntryKey(_0x34f802);
    if (set.has(promptHistoryEntryKey)) {
      continue;
    }
    set.add(promptHistoryEntryKey);
    _0x265e85.push(_0x34f802);
    if (_0x265e85.length >= STORY_CLIP_PROMPT_HISTORY_LIMIT) {
      break;
    }
  }
  return _0x265e85;
}
export function createStoryClipPromptHistoryEntry(payload, {
  instruction = "",
  promptMode = "",
  source = "ai-adjustment",
  savedAt = Date.now()
} = {}) {
  const text = normalizeText(payload?.prompt);
  if (!text) {
    return null;
  }
  const storyPromptMode = normalizeStoryPromptMode(promptMode || payload?.promptMode, {
    allowDeveloperModes: true
  });
  const durationSeconds = normalizeDurationSeconds(payload?.durationSec || payload?.durationSeconds || payload?.duration);
  const _0x474aef = Number.isFinite(Number(savedAt)) && Number(savedAt) > 0 ? Math.trunc(Number(savedAt)) : Date.now();
  return {
    id: "prompt-history-" + _0x474aef + "-" + hashPromptHistoryValue(text + "\0" + storyPromptMode + "\0" + durationSeconds),
    promptHtml: text,
    promptMode: storyPromptMode,
    promptLanguage: normalizeStoryPromptLanguage(payload?.promptLanguage),
    durationSec: durationSeconds,
    duration: durationSeconds > 0 ? formatDurationSeconds(durationSeconds) : normalizeText(payload?.duration),
    instruction: normalizeText(instruction),
    source: normalizeText(source) || "ai-adjustment",
    savedAt: _0x474aef
  };
}
export function saveCurrentStoryClipPromptToHistory(_0x5298a3, _0x4d8c47 = {}) {
  if (!_0x5298a3 || typeof _0x5298a3 !== "object") {
    return null;
  }
  const storyClipPromptHistoryEntry = createStoryClipPromptHistoryEntry(_0x5298a3, _0x4d8c47);
  if (!storyClipPromptHistoryEntry) {
    return null;
  }
  _0x5298a3.promptHistory = normalizeStoryClipPromptHistory([storyClipPromptHistoryEntry, ...normalizeStoryClipPromptHistory(_0x5298a3.promptHistory)]);
  return storyClipPromptHistoryEntry;
}
export function restoreStoryClipPromptHistoryEntry(payload, _0x6ca99c, _0x21048f = Date.now()) {
  if (!payload || typeof payload !== "object") {
    return null;
  }
  const storyClipPromptHistory = normalizeStoryClipPromptHistory(payload.promptHistory);
  const _0x20bc46 = storyClipPromptHistory.find(_0x39417a => _0x39417a.id === normalizeText(_0x6ca99c));
  if (!_0x20bc46) {
    return null;
  }
  const storyClipPromptHistoryEntry = createStoryClipPromptHistoryEntry(payload, {
    instruction: "恢复历史版本前自动保存",
    source: "history-restore",
    savedAt: _0x21048f
  });
  payload.prompt = _0x20bc46.promptHtml;
  payload.promptMode = _0x20bc46.promptMode;
  payload.promptLanguage = _0x20bc46.promptLanguage;
  if (_0x20bc46.durationSec > 0) {
    payload.durationSec = _0x20bc46.durationSec;
    payload.duration = formatDurationSeconds(_0x20bc46.durationSec);
  }
  payload.promptHistory = normalizeStoryClipPromptHistory([storyClipPromptHistoryEntry, ...storyClipPromptHistory.filter(_0x4c287f => _0x4c287f.id !== _0x20bc46.id)].filter(Boolean));
  payload.promptAdjustment = {
    ...getAdjustmentState(payload),
    candidate: null,
    lastApplied: null
  };
  return _0x20bc46;
}
function normalizePromptText(_0x1d0138) {
  return String(_0x1d0138 || "").replace(/\r\n?/g, "\n").replace(/\u00a0/g, " ").trim();
}
function normalizePromptTextRaw(_0x551b4a) {
  return String(_0x551b4a || "").replace(/\r\n?/g, "\n").replace(/\u00a0/g, " ");
}
function getNodeChildren(_0x86c2f0) {
  return Array.from(_0x86c2f0?.childNodes || []);
}
function getNodeTagName(_0x4dfa98) {
  return String(_0x4dfa98?.tagName || _0x4dfa98?.nodeName || "").toLowerCase();
}
function nodeHasClass(_0x19c19b, _0x1ba447) {
  if (_0x19c19b?.classList?.contains?.(_0x1ba447)) {
    return true;
  }
  return String(_0x19c19b?.className || "").split(/\s+/).includes(_0x1ba447);
}
function getNodeData(_0x54e86f, _0x2e67a6, _0x1d3ec5) {
  return String(_0x54e86f?.dataset?.[_0x2e67a6] || _0x54e86f?.getAttribute?.(_0x1d3ec5) || "").trim();
}
function serializeStoryPromptNode(_0x502072) {
  if (!_0x502072) {
    return "";
  }
  if (Number(_0x502072.nodeType) === 3) {
    return String(_0x502072.textContent || "");
  }
  if (nodeHasClass(_0x502072, "ref-pill")) {
    const nodeData3 = getNodeData(_0x502072, "label", "data-label") || normalizeText(_0x502072.textContent);
    const nodeData = getNodeData(_0x502072, "promptPillKind", "data-prompt-pill-kind");
    const nodeData2 = getNodeData(_0x502072, "assetId", "data-asset-id");
    if (nodeData === "time" || nodeData2 === "story-meta:time") {
      if (nodeData3) {
        return "⏱ " + nodeData3;
      } else {
        return "";
      }
    }
    if (!nodeData3) {
      return "";
    }
    if (nodeData3.startsWith("@")) {
      return nodeData3;
    } else {
      return "@" + nodeData3;
    }
  }
  const nodeTagName = getNodeTagName(_0x502072);
  if (nodeTagName === "br") {
    return "\n";
  }
  const _0xa49fcb = getNodeChildren(_0x502072).map(serializeStoryPromptNode).join("");
  if (["div", "p", "section", "article", "blockquote", "li"].includes(nodeTagName)) {
    return _0xa49fcb + "\n";
  } else {
    return _0xa49fcb;
  }
}
export function serializeStoryClipPromptElement(_0xa651cd) {
  return normalizePromptText(serializeStoryPromptNode(_0xa651cd));
}
export function getStoryClipPromptLockedTokens(_0x2cc764) {
  const _0x355512 = [];
  const _0x244159 = [];
  const set = new Set();
  const set2 = new Set();
  _0x2cc764?.querySelectorAll?.(".ref-pill")?.forEach?.(_0x47a0cd => {
    const text = normalizeText(serializeStoryPromptNode(_0x47a0cd));
    if (!text) {
      return;
    }
    const nodeData = getNodeData(_0x47a0cd, "promptPillKind", "data-prompt-pill-kind");
    const nodeData2 = getNodeData(_0x47a0cd, "assetId", "data-asset-id");
    const _0x213174 = nodeData === "time" || nodeData2 === "story-meta:time";
    const _0x2fa9d2 = _0x213174 ? _0x244159 : _0x355512;
    const _0x3b225d = _0x213174 ? set2 : set;
    if (_0x3b225d.has(text)) {
      return;
    }
    _0x3b225d.add(text);
    _0x2fa9d2.push(text);
  });
  const _0x44b7da = serializeStoryClipPromptElement(_0x2cc764);
  for (const _0x528231 of _0x44b7da.matchAll(/⏱\s*\d+(?:\.\d+)?s|\d+(?:\.\d+)?\s*[-–]\s*\d+(?:\.\d+)?\s*(?:秒|s)|\b\d{2}:\d{2}\.\d{3}\b/gu)) {
    if (!set2.has(_0x528231[0])) {
      set2.add(_0x528231[0]);
      _0x244159.push(_0x528231[0]);
    }
  }
  return {
    assetTokens: _0x355512,
    durationTokens: _0x244159
  };
}
function isNodeInside(_0x1c0c5b, _0x1f8ae0) {
  if (!_0x1c0c5b || !_0x1f8ae0) {
    return false;
  }
  return _0x1c0c5b === _0x1f8ae0 || _0x1c0c5b.contains?.(_0x1f8ae0) === true;
}
export function captureStoryClipPromptSelection({
  promptEl: _0x2b9895,
  selection: _0x98e728,
  documentObject = globalThis.document
} = {}) {
  if (!_0x2b9895 || !_0x98e728 || _0x98e728.rangeCount < 1 || _0x98e728.isCollapsed) {
    return null;
  }
  const rangeAt = _0x98e728.getRangeAt(0);
  if (!isNodeInside(_0x2b9895, rangeAt.startContainer) || !isNodeInside(_0x2b9895, rangeAt.endContainer)) {
    return null;
  }
  const promptTextRaw = normalizePromptTextRaw(serializeStoryPromptNode(rangeAt.cloneContents?.()));
  const _0x4a8554 = promptTextRaw.trim();
  if (!_0x4a8554) {
    return null;
  }
  const promptTextRaw2 = normalizePromptTextRaw(serializeStoryPromptNode(_0x2b9895));
  const _0x353136 = promptTextRaw2.trim();
  if (!_0x353136) {
    return null;
  }
  let _0x48e8c2 = -1;
  if (typeof documentObject?.createRange === "function") {
    const range = documentObject.createRange();
    range.selectNodeContents(_0x2b9895);
    range.setEnd(rangeAt.startContainer, rangeAt.startOffset);
    const promptTextRaw3 = normalizePromptTextRaw(serializeStoryPromptNode(range.cloneContents?.()));
    const _0x5895b3 = promptTextRaw2.length - promptTextRaw2.trimStart().length;
    const _0x668bef = promptTextRaw.length - promptTextRaw.trimStart().length;
    _0x48e8c2 = promptTextRaw3.length + _0x668bef - _0x5895b3;
  }
  if (_0x48e8c2 < 0 || _0x353136.slice(_0x48e8c2, _0x48e8c2 + _0x4a8554.length) !== _0x4a8554) {
    _0x48e8c2 = _0x353136.indexOf(_0x4a8554);
  }
  if (_0x48e8c2 < 0) {
    return null;
  }
  return {
    start: _0x48e8c2,
    end: _0x48e8c2 + _0x4a8554.length,
    text: _0x4a8554,
    sourcePromptText: _0x353136
  };
}
export function normalizeStoryClipAdjustmentScope(_0x3dc07f, _0x107605 = false) {
  const text = normalizeText(_0x3dc07f);
  if (text === "selection" && !_0x107605) {
    return "prompt";
  }
  if (STORY_CLIP_ADJUSTMENT_SCOPES.includes(text)) {
    return text;
  } else {
    return "prompt";
  }
}
export function buildStoryClipAdjustmentCandidateText({
  sourcePromptText = "",
  generatedText = "",
  scope = "prompt",
  selection = null
} = {}) {
  const promptText = normalizePromptText(sourcePromptText);
  const promptText2 = normalizePromptText(generatedText);
  if (!promptText) {
    throw new Error("当前片段还没有可调整的视频提示词。");
  }
  if (!promptText2) {
    throw new Error("AI 没有返回可用的候选内容。");
  }
  if (normalizeStoryClipAdjustmentScope(scope, Boolean(selection)) !== "selection") {
    return promptText2;
  }
  const _0x2c37e3 = Math.max(0, Math.trunc(Number(selection?.start) || 0));
  const _0x37e7b3 = Math.max(_0x2c37e3, Math.trunc(Number(selection?.end) || _0x2c37e3));
  if (_0x37e7b3 > promptText.length || !normalizeText(promptText.slice(_0x2c37e3, _0x37e7b3))) {
    throw new Error("选中文字已经变化，请重新选择后再调整。");
  }
  return normalizePromptText("" + promptText.slice(0, _0x2c37e3) + promptText2 + promptText.slice(_0x37e7b3));
}
function getAdjustmentState(_0x2b85f9) {
  if (_0x2b85f9?.promptAdjustment && typeof _0x2b85f9.promptAdjustment === "object") {
    return _0x2b85f9.promptAdjustment;
  } else {
    return {};
  }
}
export function setStoryClipAdjustmentCandidate(_0x476e52, _0x2bf035) {
  if (!_0x476e52 || typeof _0x476e52 !== "object" || !_0x2bf035?.promptHtml) {
    return false;
  }
  _0x476e52.promptAdjustment = {
    ...getAdjustmentState(_0x476e52),
    candidate: {
      ..._0x2bf035
    }
  };
  return true;
}
export function discardStoryClipAdjustmentCandidate(_0xd2831a) {
  if (!_0xd2831a || typeof _0xd2831a !== "object") {
    return false;
  }
  const adjustmentState = getAdjustmentState(_0xd2831a);
  if (!adjustmentState.candidate) {
    return false;
  }
  _0xd2831a.promptAdjustment = {
    ...adjustmentState,
    candidate: null
  };
  return true;
}
export function applyStoryClipAdjustmentCandidate(payload, _0x2fc863 = Date.now()) {
  if (payload?.requiredDialogueLanguage && payload.requiredDialogueLanguage !== payload.promptAdjustment?.candidate?.targetLanguage) {
    return false;
  }
  const candidate = getAdjustmentState(payload).candidate;
  if (!payload || !candidate?.promptHtml) {
    return false;
  }
  const _0x59a458 = String(payload.prompt || "");
  const storyPromptLanguage = normalizeStoryPromptLanguage(payload.promptLanguage);
  const _0x3d0f25 = String(payload.duration || "");
  const durationSeconds = normalizeDurationSeconds(payload.durationSec || payload.durationSeconds || payload.duration);
  const durationSeconds2 = normalizeDurationSeconds(candidate.candidateDurationSeconds);
  const storyPromptMode = normalizeStoryPromptMode(candidate.sourcePromptMode || payload.promptMode, {
    allowDeveloperModes: true
  });
  const storyPromptMode2 = normalizeStoryPromptMode(candidate.targetPromptMode || storyPromptMode, {
    allowDeveloperModes: true
  });
  const _0x4ad994 = normalizeText(candidate.promptHtml) !== normalizeText(_0x59a458) || normalizeStoryPromptLanguage(candidate.targetLanguage) !== storyPromptLanguage || storyPromptMode2 !== storyPromptMode || durationSeconds2 > 0 && durationSeconds2 !== durationSeconds;
  if (_0x4ad994) {
    saveCurrentStoryClipPromptToHistory(payload, {
      instruction: candidate.instruction,
      promptMode: storyPromptMode,
      source: "ai-adjustment",
      savedAt: _0x2fc863
    });
  }
  payload.prompt = String(candidate.promptHtml);
  payload.promptMode = storyPromptMode2;
  payload.promptLanguage = normalizeStoryPromptLanguage(candidate.targetLanguage) || storyPromptLanguage;
  delete payload.requiredDialogueLanguage;
  if (durationSeconds2 > 0) {
    payload.durationSec = durationSeconds2;
    payload.duration = formatDurationSeconds(durationSeconds2);
  }
  payload.promptAdjustment = {
    candidate: null,
    lastApplied: {
      previousPromptHtml: _0x59a458,
      previousPromptLanguage: storyPromptLanguage,
      appliedPromptHtml: payload.prompt,
      previousDuration: _0x3d0f25,
      previousDurationSec: durationSeconds,
      appliedDuration: String(payload.duration || ""),
      appliedDurationSec: normalizeDurationSeconds(payload.durationSec || payload.duration),
      instruction: normalizeText(candidate.instruction),
      previousPromptMode: storyPromptMode,
      appliedPromptMode: storyPromptMode2,
      scope: normalizeStoryClipAdjustmentScope(candidate.scope),
      appliedAt: Number(_0x2fc863) || Date.now()
    }
  };
  return true;
}
export function undoStoryClipAdjustment(payload) {
  const adjustmentState = getAdjustmentState(payload);
  if (!payload || !adjustmentState.lastApplied?.previousPromptHtml) {
    return false;
  }
  payload.prompt = String(adjustmentState.lastApplied.previousPromptHtml);
  payload.promptLanguage = normalizeStoryPromptLanguage(adjustmentState.lastApplied.previousPromptLanguage);
  payload.promptMode = normalizeStoryPromptMode(adjustmentState.lastApplied.previousPromptMode || payload.promptMode, {
    allowDeveloperModes: true
  });
  const durationSeconds = normalizeDurationSeconds(adjustmentState.lastApplied.previousDurationSec || adjustmentState.lastApplied.previousDuration);
  if (durationSeconds > 0) {
    payload.durationSec = durationSeconds;
    payload.duration = formatDurationSeconds(durationSeconds);
  }
  payload.promptAdjustment = {
    candidate: adjustmentState.candidate || null,
    lastApplied: null
  };
  return true;
}
export function clearStoryClipAdjustmentUndo(_0x2d09f7) {
  const adjustmentState = getAdjustmentState(_0x2d09f7);
  if (!_0x2d09f7 || !adjustmentState.lastApplied) {
    return false;
  }
  _0x2d09f7.promptAdjustment = {
    ...adjustmentState,
    lastApplied: null
  };
  return true;
}
