import { generateAudio, resumeRunningHubAudioTask } from "../../../api/aiAudioApi.js";
import { runLocalMediaClipExport } from "../../../api/localMediaTaskApi.js";
import { buildAudioGenerationResultPatch } from "../../components/audio-node/audioGenerationResultRenderer.js";
import { buildAudioWorkflowItems } from "../../components/audio-node/audioModelMenuHelpers.js";
import { getAudioWorkflowSlots } from "../../components/audio-node/audioWorkflowRefSlots.js";
import { buildAudioWorkflowSelectionPatch } from "../../components/audio-node/audioWorkflowSelectionPatch.js";
import { submitTask } from "../../core/generationTaskRuntime.js";
import { resolveModelExecution, sanitizeModelUiSchemaParams } from "../../manifests/index.js";
import { VOLCENGINE_DOUBAO_AUDIO_GENERATION_MODEL_ID } from "../../manifests/audio/modelApi/volcengineAudioModelApiManifests.js";
import { saveRemoteAudioLocallyDetailed } from "../../services/projectService.js";
import { localPathToUrl, normalizeLocalPath, pickResultLocalPath } from "../../utils/localMediaPath.js";
export const STORY_CHARACTER_VOICE_DEFAULT_MODEL_ID = VOLCENGINE_DOUBAO_AUDIO_GENERATION_MODEL_ID;
export const STORY_CHARACTER_VOICE_FALLBACK_LINE = "你好，我已经准备好了，接下来我会保持冷静。";
export const STORY_CHARACTER_VOICE_SAMPLE_MIN_SECONDS = 5;
export const STORY_CHARACTER_VOICE_SAMPLE_MAX_SECONDS = 5;
export const STORY_CHARACTER_VOICE_SAMPLE_MAX_CHARACTERS = 21;
const STORY_CHARACTER_VOICE_SPEECH_UNITS_PER_SECOND = 4;
const STORY_CHARACTER_VOICE_SAMPLE_MIN_UNITS = STORY_CHARACTER_VOICE_SAMPLE_MIN_SECONDS * STORY_CHARACTER_VOICE_SPEECH_UNITS_PER_SECOND;
const STORY_CHARACTER_VOICE_SAMPLE_MAX_UNITS = STORY_CHARACTER_VOICE_SAMPLE_MAX_SECONDS * STORY_CHARACTER_VOICE_SPEECH_UNITS_PER_SECOND;
function normalizeText(_0x16c60c) {
  return String(_0x16c60c || "").trim();
}
export function createStoryCharacterVoicePreviewGuard() {
  let _0x1b9503 = 0;
  let _0x530dbd = null;
  return {
    begin({
      assetId = "",
      source = "",
      audioEl = null
    } = {}) {
      _0x530dbd = Object.freeze({
        generation: ++_0x1b9503,
        assetId: normalizeText(assetId),
        source: normalizeText(source),
        audioEl: audioEl
      });
      return _0x530dbd;
    },
    isCurrent(_0x590b7a) {
      return Boolean(_0x590b7a && _0x530dbd && _0x590b7a.generation === _0x530dbd.generation && _0x590b7a.assetId === _0x530dbd.assetId && _0x590b7a.source === _0x530dbd.source && _0x590b7a.audioEl === _0x530dbd.audioEl);
    },
    invalidate() {
      _0x1b9503 += 1;
      _0x530dbd = null;
    }
  };
}
function uniqueText(_0xdca945 = []) {
  return [...new Set(_0xdca945.map(normalizeText).filter(Boolean))];
}
function countStoryCharacterVoiceSpeechUnits(_0x33f9c2) {
  return [...normalizeText(_0x33f9c2).replace(/[\s，。！？!?；;：:、…“”"'‘’（）()《》]/gu, "")].length;
}
export function estimateStoryCharacterVoiceDurationSec(_0x7bf719) {
  const _0x382738 = countStoryCharacterVoiceSpeechUnits(_0x7bf719);
  return Number((_0x382738 / STORY_CHARACTER_VOICE_SPEECH_UNITS_PER_SECOND).toFixed(1));
}
function ensureAuditionSentence(_0x3d9cf1) {
  const _0x1b3c2e = normalizeText(_0x3d9cf1).replace(/^[，。！？!?；;：:、\s]+/u, "");
  if (!_0x1b3c2e || /[。！？!?…]$/u.test(_0x1b3c2e)) {
    return _0x1b3c2e;
  }
  return _0x1b3c2e + "。";
}
function truncateStoryCharacterVoiceSample(_0x4f428e) {
  const _0x3ad2c4 = [];
  let _0x1a978a = 0;
  for (const _0x45aebb of [...normalizeText(_0x4f428e)]) {
    if (_0x3ad2c4.length >= STORY_CHARACTER_VOICE_SAMPLE_MAX_CHARACTERS - 1) {
      break;
    }
    const _0x4df8f6 = !/[\s，。！？!?；;：:、…“”"'‘’（）()《》]/u.test(_0x45aebb);
    if (_0x4df8f6 && _0x1a978a >= STORY_CHARACTER_VOICE_SAMPLE_MAX_UNITS) {
      break;
    }
    _0x3ad2c4.push(_0x45aebb);
    if (_0x4df8f6) {
      _0x1a978a += 1;
    }
  }
  return ensureAuditionSentence(_0x3ad2c4.join("").replace(/[，、；;：:\s]+$/u, ""));
}
function buildStoryCharacterVoiceSampleFromCandidates(_0x3e4a89 = []) {
  const _0x3d70b4 = [];
  let _0x15430c = 0;
  for (const _0x2e53bf of uniqueText(_0x3e4a89)) {
    if (_0x15430c >= STORY_CHARACTER_VOICE_SAMPLE_MIN_UNITS) {
      break;
    }
    const auditionSentence = ensureAuditionSentence(_0x2e53bf);
    if (!auditionSentence) {
      continue;
    }
    _0x3d70b4.push(auditionSentence);
    _0x15430c += countStoryCharacterVoiceSpeechUnits(auditionSentence);
  }
  if (_0x15430c < STORY_CHARACTER_VOICE_SAMPLE_MIN_UNITS) {
    _0x3d70b4.push(STORY_CHARACTER_VOICE_FALLBACK_LINE);
  }
  return truncateStoryCharacterVoiceSample(_0x3d70b4.join(" "));
}
function escapeRegExp(_0x472dc0) {
  return String(_0x472dc0 || "").replace(/[.*+?^${}()|[\]\\]/g, "\\$&");
}
function stripDialogueSpeaker(_0x1284a8, _0x448175) {
  const text = normalizeText(_0x1284a8);
  const text2 = normalizeText(_0x448175);
  if (!text || !text2) {
    return "";
  }
  const _0x16723d = escapeRegExp(text2);
  const _0x47d54b = text.match(new RegExp("(?:^|[\\s，,。！？!?；;])@?" + _0x16723d + "\\s*[：:]\\s*[“\"'‘]?([^\\n”\"'’]+)", "u"));
  if (_0x47d54b?.[1]) {
    return normalizeText(_0x47d54b[1]).replace(/[”"'’]+$/u, "");
  }
  return "";
}
function collectShotDialogues(_0x1a4666, _0x37f6e9) {
  const _0x8b25a = [];
  (Array.isArray(_0x1a4666) ? _0x1a4666 : []).forEach(_0x37d1dc => {
    (Array.isArray(_0x37d1dc?.clips) ? _0x37d1dc.clips : []).forEach(_0x4d8e67 => {
      (Array.isArray(_0x4d8e67?.shots) ? _0x4d8e67.shots : []).forEach(_0x2b19a8 => {
        const _0x5c067c = stripDialogueSpeaker(_0x2b19a8?.dialogue, _0x37f6e9);
        if (_0x5c067c) {
          _0x8b25a.push(_0x5c067c);
        }
      });
      const _0x160b0b = stripDialogueSpeaker(_0x4d8e67?.dialogue, _0x37f6e9);
      if (_0x160b0b) {
        _0x8b25a.push(_0x160b0b);
      }
    });
  });
  return _0x8b25a;
}
function collectChapterDialogues(_0x367bdf, _0x5bab36) {
  const _0x326ff8 = Array.isArray(_0x367bdf?.chapters) ? _0x367bdf.chapters : [];
  const _0x2bc638 = [..._0x326ff8.map(_0x5f1a60 => _0x5f1a60?.content), _0x367bdf?.plotScript, _0x367bdf?.narrationScript];
  const _0x1a9eb8 = [];
  _0x2bc638.forEach(_0x40add0 => {
    String(_0x40add0 || "").split(/\r?\n/u).forEach(_0x329b42 => {
      const _0x4f55a5 = stripDialogueSpeaker(_0x329b42, _0x5bab36);
      if (_0x4f55a5) {
        _0x1a9eb8.push(_0x4f55a5);
      }
    });
  });
  return _0x1a9eb8;
}
function collectStoryCharacterDialogueCandidates({
  characterName = "",
  project = {},
  episodes = []
} = {}) {
  return uniqueText([...collectShotDialogues(episodes, characterName), ...collectChapterDialogues(project, characterName)]);
}
export function extractStoryCharacterDialogue({
  characterName = "",
  project = {},
  episodes = []
} = {}) {
  const storyCharacterDialogueCandidates = collectStoryCharacterDialogueCandidates({
    characterName: characterName,
    project: project,
    episodes: episodes
  });
  return storyCharacterDialogueCandidates[0] || "";
}
export function getStoryCharacterVoiceSampleText(_0x3b427c = {}) {
  return buildStoryCharacterVoiceSampleFromCandidates(collectStoryCharacterDialogueCandidates(_0x3b427c));
}
export function normalizeStoryCharacterVoiceReference(_0xd8bee8 = {}) {
  const _0xfd3546 = _0xd8bee8 && typeof _0xd8bee8 === "object" && !Array.isArray(_0xd8bee8) ? _0xd8bee8 : {};
  const localPath = normalizeLocalPath(_0xfd3546.localPath || _0xfd3546.path || "");
  const text = normalizeText(_0xfd3546.audioUrl || _0xfd3546.displayUrl || _0xfd3546.url || localPathToUrl(localPath));
  if (!text && !localPath) {
    return null;
  }
  return {
    source: _0xfd3546.source === "generated" ? "generated" : "upload",
    audioUrl: text || localPathToUrl(localPath),
    localPath: localPath,
    fileName: normalizeText(_0xfd3546.fileName || _0xfd3546.name),
    modelId: normalizeText(_0xfd3546.modelId),
    modelLabel: normalizeText(_0xfd3546.modelLabel),
    sampleText: normalizeText(_0xfd3546.sampleText),
    voiceDescription: normalizeText(_0xfd3546.voiceDescription),
    generationParams: _0xfd3546.generationParams && typeof _0xfd3546.generationParams === "object" ? {
      ..._0xfd3546.generationParams
    } : {},
    updatedAt: Number(_0xfd3546.updatedAt) || Date.now()
  };
}
export const STORY_CHARACTER_VOICE_HISTORY_LIMIT = 12;
function getStoryCharacterVoiceReferenceKey(_0x2cd0a3 = null) {
  const storyCharacterVoiceReference = normalizeStoryCharacterVoiceReference(_0x2cd0a3);
  return normalizeText(storyCharacterVoiceReference?.localPath || storyCharacterVoiceReference?.audioUrl);
}
export function normalizeStoryCharacterVoiceHistory(_0xbf4cea = []) {
  const _0x27328c = Array.isArray(_0xbf4cea) ? _0xbf4cea : [];
  const set = new Set();
  const _0x40543a = [];
  _0x27328c.forEach(_0x16ddd1 => {
    const storyCharacterVoiceReference = normalizeStoryCharacterVoiceReference(_0x16ddd1);
    const storyCharacterVoiceReferenceKey = getStoryCharacterVoiceReferenceKey(storyCharacterVoiceReference);
    if (!storyCharacterVoiceReference || !storyCharacterVoiceReferenceKey || set.has(storyCharacterVoiceReferenceKey)) {
      return;
    }
    set.add(storyCharacterVoiceReferenceKey);
    _0x40543a.push(storyCharacterVoiceReference);
  });
  return _0x40543a.slice(0, STORY_CHARACTER_VOICE_HISTORY_LIMIT);
}
export function replaceStoryCharacterVoiceReference(_0x4c2abf = {}, _0x2297fd = {}) {
  const storyCharacterVoiceReference = normalizeStoryCharacterVoiceReference(_0x2297fd);
  if (!storyCharacterVoiceReference) {
    return null;
  }
  const storyCharacterVoiceReference2 = normalizeStoryCharacterVoiceReference(_0x4c2abf.voiceReference);
  const storyCharacterVoiceReferenceKey = getStoryCharacterVoiceReferenceKey(storyCharacterVoiceReference);
  const _0x37a6de = normalizeStoryCharacterVoiceHistory([...(storyCharacterVoiceReference2 ? [storyCharacterVoiceReference2] : []), ...(Array.isArray(_0x4c2abf.voiceReferenceHistory) ? _0x4c2abf.voiceReferenceHistory : [])]).filter(_0x258446 => getStoryCharacterVoiceReferenceKey(_0x258446) !== storyCharacterVoiceReferenceKey);
  _0x4c2abf.voiceReference = storyCharacterVoiceReference;
  _0x4c2abf.voiceReferenceHistory = _0x37a6de;
  return storyCharacterVoiceReference;
}
export function clearStoryCharacterVoiceReference(_0x466694 = {}) {
  const storyCharacterVoiceReference = normalizeStoryCharacterVoiceReference(_0x466694.voiceReference);
  _0x466694.voiceReferenceHistory = normalizeStoryCharacterVoiceHistory([...(storyCharacterVoiceReference ? [storyCharacterVoiceReference] : []), ...(Array.isArray(_0x466694.voiceReferenceHistory) ? _0x466694.voiceReferenceHistory : [])]);
  _0x466694.voiceReference = null;
  return storyCharacterVoiceReference;
}
export function restoreStoryCharacterVoiceHistoryReference(_0x1c9eee = {}, _0x154bdf = 0) {
  const storyCharacterVoiceHistory = normalizeStoryCharacterVoiceHistory(_0x1c9eee.voiceReferenceHistory);
  const _0x17a378 = Math.trunc(Number(_0x154bdf));
  const _0x380dc5 = storyCharacterVoiceHistory[_0x17a378];
  if (!_0x380dc5) {
    return null;
  }
  const storyCharacterVoiceReference = normalizeStoryCharacterVoiceReference(_0x1c9eee.voiceReference);
  _0x1c9eee.voiceReference = _0x380dc5;
  _0x1c9eee.voiceReferenceHistory = normalizeStoryCharacterVoiceHistory([...(storyCharacterVoiceReference ? [storyCharacterVoiceReference] : []), ...storyCharacterVoiceHistory.filter((_0x29a68a, _0x35176c) => _0x35176c !== _0x17a378)]).filter(_0x19fe96 => getStoryCharacterVoiceReferenceKey(_0x19fe96) !== getStoryCharacterVoiceReferenceKey(_0x380dc5));
  return _0x380dc5;
}
export function hasStoryCharacterVoiceReference(_0xab7504 = {}) {
  return Boolean(normalizeStoryCharacterVoiceReference(_0xab7504?.voiceReference));
}
export function getStoryCharacterVoiceWorkflowItems() {
  return buildAudioWorkflowItems();
}
export function getStoryCharacterVoiceWorkflow(_0x41f258 = "") {
  const storyCharacterVoiceWorkflowItems = getStoryCharacterVoiceWorkflowItems();
  return storyCharacterVoiceWorkflowItems.find(_0x477e89 => _0x477e89.key === normalizeText(_0x41f258)) || storyCharacterVoiceWorkflowItems.find(_0x47df87 => _0x47df87.key === STORY_CHARACTER_VOICE_DEFAULT_MODEL_ID) || storyCharacterVoiceWorkflowItems[0] || null;
}
export function createStoryCharacterVoiceEditorDraft({
  asset = {},
  data = {}
} = {}) {
  const storyCharacterVoiceReference = normalizeStoryCharacterVoiceReference(asset?.voiceReference);
  const storyCharacterVoiceWorkflow = getStoryCharacterVoiceWorkflow(storyCharacterVoiceReference?.modelId || STORY_CHARACTER_VOICE_DEFAULT_MODEL_ID);
  const _0x1c9593 = {
    model: storyCharacterVoiceWorkflow?.key || STORY_CHARACTER_VOICE_DEFAULT_MODEL_ID,
    audioWorkflowKey: storyCharacterVoiceWorkflow?.key || STORY_CHARACTER_VOICE_DEFAULT_MODEL_ID,
    provider: storyCharacterVoiceWorkflow?.provider || "volcengine-speech",
    generationParams: storyCharacterVoiceReference?.generationParams || {},
    generationParamsByModel: storyCharacterVoiceReference?.modelId && storyCharacterVoiceReference?.generationParams ? {
      [storyCharacterVoiceReference.modelId]: {
        ...storyCharacterVoiceReference.generationParams
      }
    } : {}
  };
  const _0x579718 = storyCharacterVoiceWorkflow ? {
    ..._0x1c9593,
    ...buildAudioWorkflowSelectionPatch({
      nodeData: _0x1c9593,
      workflow: storyCharacterVoiceWorkflow
    })
  } : _0x1c9593;
  return {
    assetId: normalizeText(asset?.id),
    sampleText: buildStoryCharacterVoiceSampleFromCandidates([storyCharacterVoiceReference?.sampleText, ...collectStoryCharacterDialogueCandidates({
      characterName: asset?.name,
      project: data?.project,
      episodes: data?.episodes
    })]),
    voiceDescription: storyCharacterVoiceReference?.voiceDescription || normalizeText(asset?.voiceDescription) || [normalizeText(asset?.role), normalizeText(asset?.description)].filter(Boolean).join("；"),
    nodeData: _0x579718,
    isGenerating: false,
    error: ""
  };
}
export function selectStoryCharacterVoiceWorkflow(_0x5ca171 = {}, _0x30a5ab = "") {
  const storyCharacterVoiceWorkflow = getStoryCharacterVoiceWorkflow(_0x30a5ab);
  if (!storyCharacterVoiceWorkflow) {
    return _0x5ca171;
  }
  return {
    ..._0x5ca171,
    nodeData: {
      ...(_0x5ca171.nodeData || {}),
      ...buildAudioWorkflowSelectionPatch({
        nodeData: _0x5ca171.nodeData || {},
        workflow: storyCharacterVoiceWorkflow
      })
    },
    error: ""
  };
}
function buildVoicePrompt({
  asset: _0x2b6116,
  sampleText: _0x4e56d2,
  voiceDescription: _0x4c73cc,
  acceptsAudio: _0x49bef8
}) {
  const text2 = normalizeText(_0x4e56d2) || STORY_CHARACTER_VOICE_FALLBACK_LINE;
  if (!_0x49bef8) {
    return text2;
  }
  const text = normalizeText(_0x4c73cc || _0x2b6116?.description);
  return ["任务：生成单一角色的干净对白参考音频。", "音频中只保留一个人的声音，不要背景音乐、环境音效、旁白或混响。", "角色：" + (normalizeText(_0x2b6116?.name) || "角色") + "。", text ? "声音设定（严格遵循）：" + text + "。" : "声音设定：根据角色身份设计自然、有辨识度且可长期复用的音色。", "演绎要求：保持音色稳定，发音自然，情绪和语气符合角色设定。", "台词（只说引号内的内容）：“" + text2 + "”"].filter(Boolean).join("\n");
}
export function buildStoryCharacterVoicePayload({
  asset = {},
  editor = {},
  installId = ""
} = {}) {
  const storyCharacterVoiceWorkflow = getStoryCharacterVoiceWorkflow(editor?.nodeData?.model);
  if (!storyCharacterVoiceWorkflow) {
    throw new Error("当前没有可用的音频模型。");
  }
  const modelExecution = resolveModelExecution(storyCharacterVoiceWorkflow.key, {
    providerHint: storyCharacterVoiceWorkflow.provider
  });
  if (!modelExecution?.modelManifest || !modelExecution?.executionManifest) {
    throw new Error("音频模型缺少执行清单：" + storyCharacterVoiceWorkflow.key);
  }
  const inputSlots = modelExecution.modelManifest.inputSlots || {};
  const _0xae81fd = Number(inputSlots?.maxByKind?.audio || 0);
  const isFinite = Number.isFinite(_0xae81fd) && _0xae81fd > 0;
  const _0xad72e3 = Number(inputSlots?.minByKind?.audio || 0);
  const isFinite2 = Number.isFinite(_0xad72e3) && _0xad72e3 > 0;
  const storyCharacterVoiceReference = normalizeStoryCharacterVoiceReference(asset?.voiceReference);
  const text = normalizeText(storyCharacterVoiceReference?.audioUrl || localPathToUrl(storyCharacterVoiceReference?.localPath));
  const slot = getAudioWorkflowSlots(storyCharacterVoiceWorkflow.key)[0]?.slot || "audioRef";
  const _0x3d25b9 = sanitizeModelUiSchemaParams(storyCharacterVoiceWorkflow.key, editor?.nodeData?.generationParams || {}, {
    includeDefaults: true
  });
  const _0x479d22 = truncateStoryCharacterVoiceSample(normalizeText(editor?.sampleText) || STORY_CHARACTER_VOICE_FALLBACK_LINE);
  return {
    workflow: storyCharacterVoiceWorkflow,
    payload: {
      nodeId: "story-character-voice-" + (normalizeText(asset?.id) || "asset"),
      provider: storyCharacterVoiceWorkflow.provider,
      adapterType: storyCharacterVoiceWorkflow.adapterType,
      audioWorkflowKey: storyCharacterVoiceWorkflow.key,
      audioWorkflowLabel: storyCharacterVoiceWorkflow.label,
      executionId: storyCharacterVoiceWorkflow.executionId,
      prompt: buildVoicePrompt({
        asset: asset,
        sampleText: _0x479d22,
        voiceDescription: editor?.voiceDescription,
        acceptsAudio: isFinite
      }),
      textInputs: [_0x479d22],
      audioRefs: isFinite2 && text ? [{
        refSlot: slot,
        url: text,
        localPath: storyCharacterVoiceReference?.localPath || "",
        sourceType: "story-character-voice"
      }] : [],
      videoRefs: [],
      generationParams: _0x3d25b9,
      installId: normalizeText(installId)
    }
  };
}
function createTaskStore(_0x1ef7a2) {
  const _0x13f3ea = {
    nodes: {
      [_0x1ef7a2]: {
        id: _0x1ef7a2
      }
    }
  };
  return {
    getState: () => _0x13f3ea,
    getStateRaw: () => _0x13f3ea,
    updateNodeData(_0x4fa650, _0x434e0f = {}) {
      if (!_0x13f3ea.nodes[_0x4fa650]) {
        _0x13f3ea.nodes[_0x4fa650] = {
          id: _0x4fa650
        };
      }
      _0x13f3ea.nodes[_0x4fa650] = {
        ..._0x13f3ea.nodes[_0x4fa650],
        ..._0x434e0f
      };
    }
  };
}
async function persistGeneratedAudio(_0x5bbca5) {
  const text = normalizeText(_0x5bbca5);
  if (!text) {
    return {
      localPath: "",
      audioUrl: ""
    };
  }
  const localPath = normalizeLocalPath(text);
  const _0x16b2c1 = localPath ? {
    localPath: localPath,
    audioUrl: localPathToUrl(localPath)
  } : await saveRemoteAudioLocallyDetailed(text);
  const localPath2 = normalizeLocalPath(_0x16b2c1?.localPath || _0x16b2c1?.originalLocalPath || pickResultLocalPath(_0x16b2c1));
  if (!localPath2) {
    throw new Error("生成音频保存到本地失败。");
  }
  return {
    ...(_0x16b2c1 && typeof _0x16b2c1 === "object" ? _0x16b2c1 : {}),
    localPath: localPath2,
    audioUrl: localPathToUrl(localPath2)
  };
}
export async function trimStoryCharacterVoiceAudio(_0x5d3d26 = {}, {
  runClipExport = runLocalMediaClipExport
} = {}) {
  const localPath = normalizeLocalPath(_0x5d3d26?.localPath || _0x5d3d26?.originalLocalPath || pickResultLocalPath(_0x5d3d26));
  if (!localPath) {
    throw new Error("参考人声音频缺少可裁剪的本地文件。");
  }
  const _0x260847 = await runClipExport({
    outputType: "audio",
    electronPayload: {
      kind: "audioCut",
      src: localPath,
      args: {
        start: 0,
        end: STORY_CHARACTER_VOICE_SAMPLE_MAX_SECONDS
      }
    }
  }, {
    timeout: 600000
  });
  const localPath2 = normalizeLocalPath(_0x260847?.localPath || _0x260847?.path || pickResultLocalPath(_0x260847));
  if (!localPath2) {
    throw new Error("参考人声音频裁剪到 5 秒失败。");
  }
  return {
    ..._0x5d3d26,
    ...(_0x260847 && typeof _0x260847 === "object" ? _0x260847 : {}),
    localPath: localPath2,
    audioUrl: localPathToUrl(localPath2),
    fileName: normalizeText(_0x260847?.fileName || _0x260847?.filename || _0x5d3d26?.fileName)
  };
}
export async function generateStoryCharacterVoice({
  asset = {},
  editor = {},
  installId = "",
  abortController = new AbortController(),
  onTaskMeta = null
} = {}) {
  const {
    workflow: workflow,
    payload: payload
  } = buildStoryCharacterVoicePayload({
    asset: asset,
    editor: editor,
    installId: installId
  });
  const nodeId = payload.nodeId;
  const taskStore = createTaskStore(nodeId);
  const _0x2dfaa7 = Date.now();
  const response_35095b = await submitTask({
    sourceNodeId: nodeId,
    targetNodeId: nodeId,
    trigger: "story-character-voice",
    taskType: "audio-generation",
    provider: payload.provider,
    adapterType: payload.adapterType,
    modelId: payload.audioWorkflowKey,
    executionId: payload.executionId,
    payload: payload,
    async: workflow.async === true,
    cancellable: workflow.cancellable === true,
    resumable: workflow.adapterType === "workflow" || workflow.async === true,
    submit: async (_0x59dc34, _0x4d17ef) => generateAudio(payload, {
      signal: _0x4d17ef.signal || abortController.signal,
      runningHubWorkflowQueueLease: _0x4d17ef.runningHubWorkflowQueueLease,
      onTaskId: _0x305cad => {
        _0x4d17ef.onTaskId(_0x305cad);
        onTaskMeta?.({
          taskId: _0x305cad,
          payload: payload,
          workflow: workflow
        });
      },
      onTaskMeta: ({
        taskId: _0x58bcae
      }) => {
        _0x4d17ef.onTaskId(_0x58bcae);
        onTaskMeta?.({
          taskId: _0x58bcae,
          payload: payload,
          workflow: workflow
        });
      }
    }),
    resultBuilder: async (_0xce6270, _0x2c8760) => {
      const audioGenerationResultPatch = await buildAudioGenerationResultPatch(_0xce6270, {
        startedAt: _0x2c8760.startedAt || _0x2dfaa7,
        persistAudioOutput: persistGeneratedAudio
      });
      if (!audioGenerationResultPatch?.audioUrl || !audioGenerationResultPatch?.localPath) {
        throw new Error("音频模型没有返回可用的声音结果。");
      }
      return trimStoryCharacterVoiceAudio(audioGenerationResultPatch);
    },
    parseError: _0x39b68c => _0x39b68c?.message || "声音参考生成失败。"
  }, {
    store: taskStore,
    startedAt: _0x2dfaa7,
    abortController: abortController
  });
  if (response_35095b.status !== "success") {
    throw response_35095b.error || new Error("声音参考生成失败。");
  }
  const _0x13796a = taskStore.getState().nodes[nodeId] || {};
  return normalizeStoryCharacterVoiceReference({
    source: "generated",
    audioUrl: _0x13796a.audioUrl,
    localPath: _0x13796a.localPath,
    fileName: _0x13796a.fileName,
    modelId: workflow.key,
    modelLabel: workflow.label,
    sampleText: payload.textInputs[0],
    voiceDescription: editor.voiceDescription,
    generationParams: payload.generationParams,
    updatedAt: Date.now()
  });
}
export async function resumeStoryCharacterVoice({
  asset = {},
  taskId = "",
  payload = {},
  signal = null
} = {}) {
  const text = normalizeText(taskId);
  if (!text) {
    throw new Error("角色声音任务缺少 taskId，无法恢复。");
  }
  const storyCharacterVoiceWorkflow = getStoryCharacterVoiceWorkflow(payload.audioWorkflowKey || payload.model);
  if (!storyCharacterVoiceWorkflow) {
    throw new Error("角色声音任务对应的音频模型已不可用。");
  }
  if (storyCharacterVoiceWorkflow.adapterType !== "workflow" && !["runninghub", "runninghubwf"].includes(normalizeText(payload.provider))) {
    throw new Error("声音模型“" + storyCharacterVoiceWorkflow.key + "”不支持恢复异步任务。");
  }
  const _0x4a7601 = Date.now();
  const _0x4ac122 = await resumeRunningHubAudioTask(text, {
    ...payload,
    provider: payload.provider || storyCharacterVoiceWorkflow.provider
  }, {
    signal: signal
  });
  const audioGenerationResultPatch = await buildAudioGenerationResultPatch(_0x4ac122, {
    startedAt: _0x4a7601,
    duration: Date.now() - _0x4a7601,
    persistAudioOutput: persistGeneratedAudio
  });
  if (!audioGenerationResultPatch?.audioUrl || !audioGenerationResultPatch?.localPath) {
    throw new Error("音频模型没有返回可用的声音结果。");
  }
  const _0x4b2226 = await trimStoryCharacterVoiceAudio(audioGenerationResultPatch);
  return normalizeStoryCharacterVoiceReference({
    source: "generated",
    audioUrl: _0x4b2226.audioUrl,
    localPath: _0x4b2226.localPath,
    fileName: _0x4b2226.fileName,
    modelId: storyCharacterVoiceWorkflow.key,
    modelLabel: storyCharacterVoiceWorkflow.label,
    sampleText: payload.textInputs?.[0],
    voiceDescription: asset.voiceDescription || asset.description,
    generationParams: payload.generationParams,
    updatedAt: Date.now()
  });
}
