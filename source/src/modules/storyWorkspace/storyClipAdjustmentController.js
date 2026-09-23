import { sanitizePromptHtmlForCommit } from "../nodePromptShared.js";
import { applyStoryClipAdjustmentCandidate, buildStoryClipAdjustmentGenerationKey, clearStoryClipAdjustmentUndo, discardStoryClipAdjustmentCandidate, getStoryClipPromptLockedTokens, restoreStoryClipPromptHistoryEntry, serializeStoryClipPromptElement, setStoryClipAdjustmentCandidate } from "./storyClipAdjustment.js";
import { renderStoryClipPromptMentions } from "./storyClipMentions.js";
import { formatStoryClockDuration, normalizeDurationSeconds } from "./storyPlanningData.js";
import { isStoryMinimaxH3PromptMode, normalizeStoryPromptMode } from "./storyPromptModes.js";
import { normalizeStorySceneMaxSeconds } from "./storyProjectPlanning.js";
import { normalizeStoryPromptLanguage } from "../../domain/storyGeneration/promptLanguage.js";
function normalizeText(_0x5a90e1) {
  return String(_0x5a90e1 || "").trim();
}
export function createStoryClipAdjustmentController({
  state: _0x584de9,
  root: _0x14244a,
  documentObject = globalThis.document,
  adjustClipPrompt = null,
  getSelection = () => ({
    episode: null,
    clip: null
  }),
  projectTasks = {},
  applyClipVideoSettings = () => {},
  schedulePersistence = () => {},
  render = () => {},
  refreshPromptRestore = () => false,
  refreshReferenceSummary = () => {},
  refreshTimeline = () => {},
  notifyTextTaskComplete = () => {},
  showToast = () => {},
  showTaskApiKeyError = () => false,
  showTaskResultToast = () => false
} = {}) {
  const createToken = projectTasks.createToken || (() => null);
  const isLive = projectTasks.isLive || (() => false);
  const isCurrent = projectTasks.isCurrent || (() => false);
  const syncEntry = projectTasks.syncEntry || (() => false);
  const map = new Map();
  function _0xe3cd85(_0x9b84f8, _0x30c95a) {
    if (map.get(_0x9b84f8) !== _0x30c95a) {
      return;
    }
    map.delete(_0x9b84f8);
    _0x584de9.clipAdjustmentGeneratingIds = (_0x584de9.clipAdjustmentGeneratingIds || []).filter(_0x17484b => _0x17484b !== _0x9b84f8);
  }
  function _0x3a66f6({
    close = false
  } = {}) {
    if (close) {
      _0x584de9.clipAdjustmentOpen = false;
    }
    _0x584de9.clipAdjustmentInstruction = "";
    _0x584de9.clipAdjustmentPromptMode = "";
    _0x584de9.clipAdjustmentPromptModeOpen = false;
    _0x584de9.clipAdjustmentLanguage = "";
    _0x584de9.clipAdjustmentLanguageOpen = false;
    _0x584de9.clipPromptHistoryOpen = false;
  }
  function _0x4e018d(_0x5064cc = "") {
    const element = documentObject.createElement("div");
    element.innerHTML = String(_0x5064cc || "");
    return element;
  }
  function _0x33b10a(payload) {
    const _0x107b39 = payload.id === _0x584de9.selectedClipId ? _0x14244a?.querySelector?.("[data-story-clip-prompt]") : null;
    const _0x158c63 = _0x107b39 ? sanitizePromptHtmlForCommit(_0x107b39.innerHTML) : sanitizePromptHtmlForCommit(renderStoryClipPromptMentions(payload?.prompt || "", {
      assets: _0x584de9.data?.assets || [],
      episode: getSelection().episode,
      clipFrames: _0x584de9.data?.clipFrames || []
    }));
    const _0xd6df41 = _0x107b39 || _0x4e018d(_0x158c63);
    return {
      sourcePromptHtml: _0x158c63,
      sourcePromptText: serializeStoryClipPromptElement(_0xd6df41),
      lockedTokens: getStoryClipPromptLockedTokens(_0xd6df41),
      officialPromptHtml: sanitizePromptHtmlForCommit(payload?.prompt || "")
    };
  }
  function _0x514bad(_0xf05c41, _0x278775) {
    const project = _0x584de9.data?.project || {};
    return {
      projectTitle: project.title,
      sourceMode: project.sourceMode,
      targetLocale: _0xf05c41?.replication?.targetLocale || project.replication?.targetLocale || "source",
      sourceLanguage: _0xf05c41?.replication?.sourceAnalysis?.sourceLanguage || "",
      storySummary: project.summary,
      episodeNumber: _0xf05c41?.number,
      episodeTitle: _0xf05c41?.title,
      episodeSynopsis: _0xf05c41?.synopsis,
      clipTitle: _0x278775?.title,
      clipScript: _0x278775?.script,
      creativeIntent: _0x278775?.creativeIntent,
      transition: _0x278775?.transition
    };
  }
  function _0x1d5c7c(_0xaabfaa) {
    if (!_0xaabfaa) {
      return false;
    }
    const _0x1d626d = (_0xaabfaa.clips || []).reduce((_0x487f0a, _0x11b57c) => _0x487f0a + normalizeDurationSeconds(_0x11b57c?.durationSec || _0x11b57c?.durationSeconds || _0x11b57c?.duration), 0);
    _0xaabfaa.durationSec = Number(_0x1d626d.toFixed(1));
    _0xaabfaa.duration = formatStoryClockDuration(_0xaabfaa.durationSec);
    return true;
  }
  async function _0x3eca48({
    instructionOverride = "",
    promptModeOverride = "",
    languageOverride = "",
    selectionOverride = null,
    sourceOverride = null,
    contextOverride = null,
    projectTokenOverride = null,
    execution = {
      model: _0x584de9.models.text,
      provider: _0x584de9.textProvider,
      providerProfileId: _0x584de9.textProviderProfileId
    },
    reserved = false,
    reservation = null,
    reopenOnError = true
  } = {}) {
    if (typeof adjustClipPrompt !== "function") {
      showToast("AI 调整服务尚未初始化。", "error");
      return false;
    }
    const {
      episode: episode,
      clip: clip
    } = selectionOverride || getSelection();
    if (!episode || !clip) {
      return false;
    }
    const text = normalizeText(clip.id);
    const set = new Set((Array.isArray(_0x584de9.clipAdjustmentGeneratingIds) ? _0x584de9.clipAdjustmentGeneratingIds : []).map(_0x52d463 => normalizeText(_0x52d463)));
    const storyClipAdjustmentGenerationKey = buildStoryClipAdjustmentGenerationKey(projectTokenOverride?.data?.project?.id || _0x584de9.data?.project?.id, episode.id, text);
    if (!storyClipAdjustmentGenerationKey || !reserved && set.has(storyClipAdjustmentGenerationKey)) {
      return false;
    }
    const text2 = normalizeText(reserved ? instructionOverride : instructionOverride || _0x584de9.clipAdjustmentInstruction);
    const storyPromptMode = normalizeStoryPromptMode(clip.promptMode || episode.promptMode || (projectTokenOverride?.data || _0x584de9.data).project?.planning?.promptMode, {
      allowDeveloperModes: true
    });
    const storyPromptMode2 = normalizeStoryPromptMode(promptModeOverride || !reserved && _0x584de9.clipAdjustmentPromptMode || storyPromptMode, {
      allowDeveloperModes: true
    });
    const _0x190448 = storyPromptMode2 !== storyPromptMode;
    const requiredDialogueLanguage = clip.requiredDialogueLanguage || "";
    const storyPromptLanguage = normalizeStoryPromptLanguage((reserved ? languageOverride : languageOverride || _0x584de9.clipAdjustmentLanguage) || requiredDialogueLanguage);
    if (!text2 && !_0x190448 && !storyPromptLanguage) {
      showToast("请选择提示词模式、转换语言，或填写调整要求。", "warn");
      _0x14244a?.querySelector?.("[data-story-clip-adjustment-instruction]")?.focus();
      return false;
    }
    const _0x16fa49 = sourceOverride || _0x33b10a(clip);
    if (!_0x16fa49.sourcePromptText) {
      showToast("当前片段还没有可调整的视频提示词。", "warn");
      return false;
    }
    const token = projectTokenOverride || createToken();
    if (!isLive(token)) {
      return false;
    }
    const id = episode.id;
    const durationSeconds = normalizeDurationSeconds(clip.durationSec || clip.durationSeconds || clip.duration);
    const storySceneMaxSeconds = normalizeStorySceneMaxSeconds(token.data.project?.planning?.sceneMaxSeconds);
    const _0x529bb1 = isStoryMinimaxH3PromptMode(storyPromptMode2) ? Math.min(15, storySceneMaxSeconds) : storySceneMaxSeconds;
    set.add(storyClipAdjustmentGenerationKey);
    _0x584de9.clipAdjustmentGeneratingIds = [...set];
    if (isCurrent(token)) {
      _0x584de9.clipAdjustmentOpen = false;
      _0x584de9.clipAdjustmentInstruction = "";
      _0x584de9.clipAdjustmentPromptModeOpen = false;
      _0x584de9.clipAdjustmentLanguageOpen = false;
      _0x584de9.clipPromptHistoryOpen = false;
    }
    if (!reserved) {
      render();
    }
    try {
      const _0x58a0ac = Boolean(storyPromptLanguage && !text2 && !_0x190448);
      const _0x527aaa = await adjustClipPrompt({
        scope: "prompt",
        instruction: text2,
        currentPrompt: _0x16fa49.sourcePromptText,
        selection: null,
        preserveAssetRefs: true,
        preserveDuration: _0x58a0ac,
        lockedAssetTokens: _0x16fa49.lockedTokens.assetTokens,
        lockedDurationTokens: _0x58a0ac ? _0x16fa49.lockedTokens.durationTokens : [],
        duration: clip.duration,
        maxDurationSeconds: _0x529bb1,
        context: contextOverride || _0x514bad(episode, clip),
        sourcePromptMode: storyPromptMode,
        targetPromptMode: storyPromptMode2,
        targetLanguage: storyPromptLanguage || clip.promptLanguage,
        ...execution
      });
      if (!isLive(token)) {
        return false;
      }
      const _0x2494bd = token.data.episodes.find(_0x5dc825 => _0x5dc825.id === id);
      const _0x4eea2e = _0x2494bd?.clips?.find(_0x4a8235 => _0x4a8235.id === text);
      if (!_0x4eea2e) {
        return false;
      }
      if ((_0x4eea2e.requiredDialogueLanguage || "") !== requiredDialogueLanguage) {
        throw new Error("对白语言设置已变化，请按最新语言重新调整提示词。");
      }
      const _0x40bbb8 = sanitizePromptHtmlForCommit(renderStoryClipPromptMentions(_0x527aaa.candidateText, {
        assets: token.data.assets,
        episode: _0x2494bd,
        clipFrames: token.data.clipFrames
      }));
      setStoryClipAdjustmentCandidate(_0x4eea2e, {
        id: "candidate-" + Date.now(),
        scope: "prompt",
        instruction: text2,
        promptText: _0x527aaa.candidateText,
        promptHtml: _0x40bbb8,
        sourcePromptHtml: _0x16fa49.officialPromptHtml,
        preserveAssetRefs: true,
        preserveDuration: _0x58a0ac,
        sourceDurationSeconds: durationSeconds,
        candidateDurationSeconds: _0x527aaa.candidateDurationSeconds,
        sourcePromptMode: storyPromptMode,
        targetPromptMode: storyPromptMode2,
        targetLanguage: storyPromptLanguage || clip.promptLanguage || "",
        maxDurationSeconds: _0x529bb1,
        modelId: execution.model,
        provider: execution.provider,
        createdAt: Date.now()
      });
      syncEntry(token);
      schedulePersistence({
        immediate: true
      });
      if (isCurrent(token) && _0x584de9.selectedClipId === text) {
        _0x584de9.clipAdjustmentOpen = false;
        _0x584de9.clipAdjustmentInstruction = "";
        _0x584de9.clipAdjustmentPromptMode = "";
        _0x584de9.clipAdjustmentPromptModeOpen = false;
        _0x584de9.clipAdjustmentLanguage = "";
        _0x584de9.clipAdjustmentLanguageOpen = false;
      }
      notifyTextTaskComplete("AI 调整完成，请在右侧选择提示词版本。", token, {
        episodeId: id,
        clipId: text
      }, {
        notificationMessage: "片段视频提示词 AI 调整完成。"
      });
      return true;
    } catch (error_5c5fd9) {
      if (!isLive(token)) {
        return false;
      }
      const _0x4eecc0 = showTaskApiKeyError(error_5c5fd9, {
        provider: execution.provider,
        modelId: execution.model
      });
      if (!_0x4eecc0) {
        showTaskResultToast(error_5c5fd9?.message || "候选版本生成失败。", "error", error_5c5fd9);
      }
      if (reopenOnError && isCurrent(token) && _0x584de9.selectedClipId === text) {
        _0x584de9.clipAdjustmentOpen = true;
        _0x584de9.clipAdjustmentInstruction = text2;
        _0x584de9.clipAdjustmentPromptMode = storyPromptMode2;
        _0x584de9.clipAdjustmentLanguage = storyPromptLanguage;
        _0x584de9.clipAdjustmentPromptModeOpen = false;
      }
      return false;
    } finally {
      _0xe3cd85(storyClipAdjustmentGenerationKey, reservation);
      if (isCurrent(token)) {
        render();
      }
    }
  }
  async function _0x5f13c9(_0x30043b = {}) {
    const {
      episode: episode,
      clip: clip
    } = getSelection();
    if (!episode || !clip) {
      return false;
    }
    const set = new Set(_0x584de9.selectedClipGenerationIds || []);
    const _0x597d1d = _0x584de9.clipSelectionMode && !_0x30043b.single ? (episode.clips || []).filter(_0x145f31 => set.has(_0x145f31.id)) : [clip];
    const text = normalizeText(_0x30043b.instructionOverride || _0x584de9.clipAdjustmentInstruction);
    const promptModeOverride = _0x30043b.promptModeOverride || _0x584de9.clipAdjustmentPromptMode;
    const languageOverride = _0x30043b.languageOverride || _0x584de9.clipAdjustmentLanguage;
    if (!_0x597d1d.length) {
      showToast("请先选择要调整提示词的片段。", "warn");
      return false;
    }
    const token = createToken();
    const set2 = new Set(_0x584de9.clipAdjustmentGeneratingIds || []);
    const _0xde7162 = _0x597d1d.flatMap(_0xf6ae7b => {
      const storyClipAdjustmentGenerationKey = buildStoryClipAdjustmentGenerationKey(_0x584de9.data?.project?.id, episode.id, _0xf6ae7b.id);
      const promptMode = _0xf6ae7b.promptMode || episode.promptMode || _0x584de9.data.project?.planning?.promptMode;
      if (!storyClipAdjustmentGenerationKey || set2.has(storyClipAdjustmentGenerationKey)) {
        return [];
      }
      if (!text && !languageOverride && (!promptModeOverride || promptModeOverride === promptMode)) {
        return [];
      }
      set2.add(storyClipAdjustmentGenerationKey);
      return [{
        key: storyClipAdjustmentGenerationKey,
        selectionOverride: {
          episode: {
            ...episode
          },
          clip: {
            ..._0xf6ae7b
          }
        },
        sourceOverride: _0x33b10a(_0xf6ae7b),
        contextOverride: _0x514bad(episode, _0xf6ae7b)
      }];
    });
    if (!_0xde7162.length) {
      showToast("请选择转换语言、不同的提示词模式或填写要求；正在调整的片段不会重复提交。", "info");
      return false;
    }
    const _0x2a6fc4 = {
      model: _0x584de9.models.text,
      provider: _0x584de9.textProvider,
      providerProfileId: _0x584de9.textProviderProfileId
    };
    const _0x4b1a26 = Symbol("clip-adjustment-batch");
    _0xde7162.forEach(_0x3a81e7 => map.set(_0x3a81e7.key, _0x4b1a26));
    _0x584de9.clipAdjustmentGeneratingIds = [...set2];
    _0x584de9.clipAdjustmentOpen = false;
    render();
    let _0x18517e = 0;
    const _0x2d4d0d = [];
    try {
      await Promise.all(Array.from({
        length: Math.min(3, _0xde7162.length)
      }, async () => {
        while (_0x18517e < _0xde7162.length) {
          const _0x4f87fa = _0xde7162[_0x18517e++];
          if (!isLive(token)) {
            break;
          }
          _0x2d4d0d.push(await _0x3eca48({
            ..._0x30043b,
            ..._0x4f87fa,
            instructionOverride: text,
            promptModeOverride: promptModeOverride,
            languageOverride: languageOverride,
            execution: _0x2a6fc4,
            reserved: true,
            reservation: _0x4b1a26,
            projectTokenOverride: token,
            reopenOnError: _0xde7162.length === 1 && _0x30043b.reopenOnError !== false
          }));
        }
      }));
      return _0x2d4d0d.some(Boolean);
    } finally {
      _0xde7162.forEach(_0x34b617 => _0xe3cd85(_0x34b617.key, _0x4b1a26));
      if (isCurrent(token)) {
        render();
      }
    }
  }
  function _0x509a69() {
    const {
      episode: episode,
      clip: clip
    } = getSelection();
    const candidate = clip?.promptAdjustment?.candidate;
    if (!clip || !candidate) {
      return false;
    }
    if (sanitizePromptHtmlForCommit(clip.prompt || "") !== sanitizePromptHtmlForCommit(candidate.sourcePromptHtml || "")) {
      showToast("当前提示词已变化，请基于最新内容重新生成候选。", "warn");
      return false;
    }
    if (!applyStoryClipAdjustmentCandidate(clip)) {
      showToast("候选提示词语言与最新对白语言不一致，请重新选择语言并调整。", "warn");
      return false;
    }
    clearStoryClipAdjustmentUndo(clip);
    _0x1d5c7c(episode);
    applyClipVideoSettings(clip);
    _0x3a66f6({
      close: true
    });
    schedulePersistence({
      immediate: true
    });
    render();
    showToast("已使用 AI 调整后的提示词。", "success");
    return true;
  }
  function _0x3b7253(_0xa3525b) {
    const {
      episode: episode,
      clip: clip
    } = getSelection();
    if (!clip) {
      return false;
    }
    const _0x327c77 = _0x14244a?.querySelector?.("[data-story-clip-prompt]");
    if (_0x327c77) {
      clip.prompt = sanitizePromptHtmlForCommit(_0x327c77.innerHTML);
    }
    const _0xed7c79 = restoreStoryClipPromptHistoryEntry(clip, _0xa3525b);
    if (!_0xed7c79) {
      return false;
    }
    _0x1d5c7c(episode);
    _0x3a66f6({
      close: true
    });
    schedulePersistence({
      immediate: true
    });
    if (!refreshPromptRestore()) {
      render();
    }
    refreshReferenceSummary();
    refreshTimeline();
    showToast("已恢复提示词历史版本。", "success");
    return true;
  }
  function _0x54a004() {
    const {
      clip: clip
    } = getSelection();
    if (!discardStoryClipAdjustmentCandidate(clip)) {
      return false;
    }
    _0x3a66f6({
      close: true
    });
    schedulePersistence({
      immediate: true
    });
    render();
    showToast("已保留原提示词版本。", "info");
    return true;
  }
  function _0x3f8cd1() {
    const {
      clip: clip
    } = getSelection();
    const candidate = clip?.promptAdjustment?.candidate;
    if (!candidate) {
      return false;
    }
    _0x5f13c9({
      instructionOverride: candidate.instruction || "保持人物、场景和素材引用不变，重新生成一个提示词版本。",
      promptModeOverride: candidate.targetPromptMode,
      languageOverride: candidate.targetLanguage,
      single: true,
      reopenOnError: false
    });
    return true;
  }
  return Object.freeze({
    applySelected: _0x509a69,
    discardSelected: _0x54a004,
    generateCandidate: _0x5f13c9,
    regenerateSelected: _0x3f8cd1,
    resetUi: _0x3a66f6,
    restorePromptHistory: _0x3b7253
  });
}
