import * as PpioAdapter from "./adapters/PpioAdapter.js";
import { enableTextRequestStreaming, readTextEventStream, shouldRetryWithoutTextStreaming } from "./textEventStream.js";
import { buildTextRequestFromManifest } from "./adapters/ModelApiManifestNormalizer.js";
import { extractTextResponseMetadata } from "./adapters/textResponseMetadata.js";
import { ensureConfig, getProviderConfig } from "./configApi.js";
import { applyCameraAngleToPrompt } from "./cameraPromptApi.js";
import { fetchWithTimeout, fetchWithTimeoutWithSignal, buildApiUrl } from "./apiBase.js";
import { resolveMappedResponseValue } from "./adapters/modelApiMappingEngine.js";
import { processInputImages, processInputImagesPreserveOrder, uploadToRunningHub } from "./imageUploadApi.js";
import { processInputVideos } from "./videoUploadApi.js";
import { uploadModelApiMediaInputs } from "./mediaInputUploadRouter.js";
import { uploadInputsToVolcengineFiles } from "./volcengineFileApi.js";
import { get } from "./requester.js";
import { generateTextWithCliProvider } from "./cliProviderApi.js";
import { prepareCliTextImageInputs } from "./cliTextInputs.js";
import { encodeTextMediaInputs } from "./textInlineMediaInputs.js";
import { isModelApiModel, normalizeProviderId, resolveModelExecution } from "../src/manifests/index.js";
import { buildChatCompletionsStructuredOutput, getTextStructuredOutputRequestMeta, shouldFallbackTextStructuredOutput } from "./adapters/textStructuredOutput.js";
import { ApiError, parseError, parseNetworkError } from "./errors/index.js";
import { buildRunningHubModelApiUrl, resolveRunningHubModelApiProfileId, resolveRunningHubModelApiBaseUrl } from "../src/modules/runningHubProviderProfiles.js";
import { normalizeModelProviderProfileId } from "../src/modules/modelProviderProfileSelection.js";
const GENERATION_TIMEOUT = 300000;
const MIN_GENERATION_TIMEOUT = 30000;
const MAX_GENERATION_TIMEOUT = 900000;
const IMAGE_MENTION_RE = /@图片\d+/g;
const VIDEO_MENTION_RE = /@视频\d+/g;
const AUDIO_MENTION_RE = /@音频\d+/g;
const GPT_TEXT_VIDEO_MEDIA_RE = /\.(?:mp4|mov|m4v|webm|mkv|avi|mpeg|mpg|3gp)(?:[?#].*)?$/i;
const GPT_TEXT_AUDIO_MEDIA_RE = /\.(?:mp3|wav|m4a|aac|flac|ogg|opus|wma)(?:[?#].*)?$/i;
const GPT_TEXT_UNSUPPORTED_MEDIA_RE = /\.(?:mp4|mov|m4v|webm|mkv|avi|mpeg|mpg|3gp|mp3|wav|m4a|aac|flac|ogg|opus|wma)(?:[?#].*)?$/i;
const RUNNINGHUB_CONTACT_SHEET_MAX_SIDE_PX = 2048;
const RUNNINGHUB_CONTACT_SHEET_GAP_PX = 24;
const RUNNINGHUB_CONTACT_SHEET_MIN_CELL_PX = 256;
const RUNNINGHUB_CONTACT_SHEET_COLOR_TOKENS = Object.freeze({
  background: "--canvas-contact-sheet-bg",
  cellBackground: "--canvas-contact-sheet-cell-bg",
  cellStroke: "--canvas-contact-sheet-cell-stroke",
  badgeBackground: "--canvas-contact-sheet-badge-bg",
  badgeText: "--canvas-contact-sheet-badge-text"
});
const RUNNINGHUB_CONTACT_SHEET_COLOR_FALLBACKS = Object.freeze({
  background: "white",
  cellBackground: "whitesmoke",
  cellStroke: "gainsboro",
  badgeBackground: "midnightblue",
  badgeText: "white"
});
function normalizeInputUrls(_0x891b20) {
  if (Array.isArray(_0x891b20)) {
    return _0x891b20.map(_0x314bd8 => String(_0x314bd8 || "").trim()).filter(Boolean);
  } else {
    return [];
  }
}
function hasUnsupportedGptTextMediaUrl(_0x1cfcd1) {
  return normalizeInputUrls(_0x1cfcd1).some(_0x324ef5 => GPT_TEXT_UNSUPPORTED_MEDIA_RE.test(_0x324ef5));
}
function isLikelyVideoUrl(_0x480631) {
  return GPT_TEXT_VIDEO_MEDIA_RE.test(String(_0x480631 || "").trim());
}
function isLikelyAudioUrl(_0xa94e66) {
  return GPT_TEXT_AUDIO_MEDIA_RE.test(String(_0xa94e66 || "").trim());
}
function hasUnsupportedGptTextAudioUrl(_0x14d7d2) {
  return normalizeInputUrls(_0x14d7d2).some(_0x2efae8 => isLikelyAudioUrl(_0x2efae8));
}
function splitChatCompletionInputUrls(_0x4045cb) {
  const _0x153df2 = [];
  const _0x30d2d7 = [];
  const _0x26b1c7 = [];
  for (const _0x20da68 of normalizeInputUrls(_0x4045cb)) {
    if (isLikelyVideoUrl(_0x20da68)) {
      _0x30d2d7.push(_0x20da68);
    } else if (isLikelyAudioUrl(_0x20da68)) {
      _0x26b1c7.push(_0x20da68);
    } else {
      _0x153df2.push(_0x20da68);
    }
  }
  return {
    imageUrls: _0x153df2,
    videoUrls: _0x30d2d7,
    audioUrls: _0x26b1c7
  };
}
function resolveChatCompletionInputUrls({
  providerId = "",
  mediaPolicy = "",
  inputUrls: _0x157f24,
  inputImageUrls: _0x44e6d9,
  inputVideoUrls: _0x493c4e,
  inputAudioUrls: _0x35abdf
}) {
  const _0x329aa0 = String(mediaPolicy || "").trim().toLowerCase();
  const inputUrls = normalizeInputUrls(_0x157f24);
  const inputUrls2 = normalizeInputUrls(_0x44e6d9);
  const inputUrls3 = normalizeInputUrls(_0x493c4e);
  const inputUrls4 = normalizeInputUrls(_0x35abdf);
  const _0x45c488 = splitChatCompletionInputUrls(inputUrls);
  if (_0x329aa0 === "text-only") {
    if (inputUrls.length > 0 || inputUrls2.length > 0 || inputUrls3.length > 0 || inputUrls4.length > 0) {
      const textProviderLabel = formatTextProviderLabel(providerId);
      throw new Error(textProviderLabel + " 文本模型暂不支持图片、视频或音频参考，请仅输入文本");
    }
    return [];
  }
  if (_0x329aa0 === "image-video-audio") {
    return {
      inputUrls: inputUrls,
      inputImageUrls: inputUrls2.length > 0 ? inputUrls2 : _0x45c488.imageUrls,
      inputVideoUrls: inputUrls3.length > 0 ? inputUrls3 : _0x45c488.videoUrls,
      inputAudioUrls: inputUrls4.length > 0 ? inputUrls4 : _0x45c488.audioUrls,
      allowVideo: true,
      allowAudio: true,
      mediaPolicy: _0x329aa0
    };
  }
  if (_0x329aa0 === "image-video") {
    if (_0x45c488.audioUrls.length > 0 || inputUrls4.length > 0 || hasUnsupportedGptTextAudioUrl(inputUrls2) || hasUnsupportedGptTextAudioUrl(inputUrls3)) {
      const textProviderLabel = formatTextProviderLabel(providerId);
      throw new Error(textProviderLabel + " 文本模型暂不支持音频参考，请改用图片或视频参考");
    }
    return {
      inputUrls: inputUrls,
      inputImageUrls: inputUrls2.length > 0 ? inputUrls2 : _0x45c488.imageUrls,
      inputVideoUrls: inputUrls3.length > 0 ? inputUrls3 : _0x45c488.videoUrls,
      allowVideo: true,
      mediaPolicy: _0x329aa0
    };
  }
  if (_0x329aa0 !== "image-only") {
    return inputUrls;
  }
  if (inputUrls3.length > 0 || hasUnsupportedGptTextMediaUrl(inputUrls) || hasUnsupportedGptTextMediaUrl(inputUrls2)) {
    const textProviderLabel = formatTextProviderLabel(providerId);
    throw new Error(textProviderLabel + " 文本模型已统一使用 GPT 图文格式，暂不支持视频或音频参考，请改用图片参考");
  }
  if (inputUrls2.length > 0) {
    return inputUrls2;
  } else {
    return inputUrls;
  }
}
const RUNNINGHUB_POLL_INTERVAL_MS = 3000;
function sleep(_0xf2c5f0, element_331f0f = null) {
  if (!element_331f0f) {
    return new Promise(_0x5abd9c => setTimeout(_0x5abd9c, _0xf2c5f0));
  }
  if (element_331f0f.aborted) {
    return Promise.reject(new DOMException("Aborted", "AbortError"));
  }
  return new Promise((_0x4db5a4, _0x4fdfb8) => {
    const _0x45493e = setTimeout(() => {
      element_331f0f.removeEventListener("abort", _0x1318c6);
      _0x4db5a4();
    }, _0xf2c5f0);
    const _0x1318c6 = () => {
      clearTimeout(_0x45493e);
      _0x4fdfb8(new DOMException("Aborted", "AbortError"));
    };
    element_331f0f.addEventListener("abort", _0x1318c6, {
      once: true
    });
  });
}
function resolveGenerationTimeoutMs(_0x42e847 = {}) {
  if (_0x42e847?.disableRequestTimeout === true) {
    return null;
  }
  const requestTimeoutMs = _0x42e847?.requestTimeoutMs ?? _0x42e847?.timeoutMs;
  const _0x5b9663 = Number(requestTimeoutMs);
  if (!Number.isFinite(_0x5b9663) || _0x5b9663 <= 0) {
    return GENERATION_TIMEOUT;
  }
  return Math.min(MAX_GENERATION_TIMEOUT, Math.max(MIN_GENERATION_TIMEOUT, Math.trunc(_0x5b9663)));
}
function resolveCssColorValue(_0x2c13b3, _0x392d43 = new Set()) {
  const _0x46a61b = String(_0x2c13b3 || "").trim();
  if (!_0x46a61b) {
    return "";
  }
  const _0x43f67d = /^var\(\s*(--[A-Za-z0-9_-]+)\s*(?:,\s*([^)]+?)\s*)?\)$/.exec(_0x46a61b);
  if (!_0x43f67d) {
    return _0x46a61b;
  }
  const _0x211b2d = _0x43f67d[1];
  const _0x1abc9b = (_0x43f67d[2] || "").trim();
  if (_0x392d43.has(_0x211b2d)) {
    return resolveCssColorValue(_0x1abc9b, _0x392d43);
  }
  _0x392d43.add(_0x211b2d);
  return readDocumentCssColorToken(_0x211b2d, _0x392d43) || resolveCssColorValue(_0x1abc9b, _0x392d43);
}
function readDocumentCssColorToken(_0x4a41e0, _0x2723d5 = new Set()) {
  const documentElement = globalThis?.document?.documentElement;
  const getComputedStyle = globalThis?.getComputedStyle || globalThis?.window?.getComputedStyle;
  if (!documentElement || typeof getComputedStyle !== "function") {
    return "";
  }
  const _0x76ce90 = getComputedStyle(documentElement).getPropertyValue(_0x4a41e0).trim();
  if (!_0x76ce90) {
    return "";
  }
  return resolveCssColorValue(_0x76ce90, _0x2723d5);
}
function getRunningHubContactSheetPalette() {
  return {
    background: readDocumentCssColorToken(RUNNINGHUB_CONTACT_SHEET_COLOR_TOKENS.background) || RUNNINGHUB_CONTACT_SHEET_COLOR_FALLBACKS.background,
    cellBackground: readDocumentCssColorToken(RUNNINGHUB_CONTACT_SHEET_COLOR_TOKENS.cellBackground) || RUNNINGHUB_CONTACT_SHEET_COLOR_FALLBACKS.cellBackground,
    cellStroke: readDocumentCssColorToken(RUNNINGHUB_CONTACT_SHEET_COLOR_TOKENS.cellStroke) || RUNNINGHUB_CONTACT_SHEET_COLOR_FALLBACKS.cellStroke,
    badgeBackground: readDocumentCssColorToken(RUNNINGHUB_CONTACT_SHEET_COLOR_TOKENS.badgeBackground) || RUNNINGHUB_CONTACT_SHEET_COLOR_FALLBACKS.badgeBackground,
    badgeText: readDocumentCssColorToken(RUNNINGHUB_CONTACT_SHEET_COLOR_TOKENS.badgeText) || RUNNINGHUB_CONTACT_SHEET_COLOR_FALLBACKS.badgeText
  };
}
function pickFirstNonEmptyString(_0x533215) {
  for (const _0x4c5d56 of _0x533215) {
    if (typeof _0x4c5d56 === "string" && _0x4c5d56.trim()) {
      return _0x4c5d56.trim();
    }
  }
  return "";
}
function extractChatMessageText(_0x4488a9) {
  if (typeof _0x4488a9 === "string") {
    return _0x4488a9.trim();
  }
  if (!Array.isArray(_0x4488a9)) {
    return "";
  }
  return _0x4488a9.map(_0x46f069 => {
    if (typeof _0x46f069 === "string") {
      return _0x46f069.trim();
    }
    if (typeof _0x46f069?.text === "string") {
      return _0x46f069.text.trim();
    }
    if (typeof _0x46f069?.content === "string") {
      return _0x46f069.content.trim();
    }
    return "";
  }).filter(Boolean).join("\n");
}
function isRunningHubTextModel(_0x29a66d, _0x4dd244) {
  return _0x29a66d === "runninghub" && isModelApiModel(_0x4dd244, "runninghub");
}
const MANIFEST_REQUIRED_TEXT_PROVIDERS = Object.freeze(new Set(["agnes", "apimart", "bailian", "grsai", "ppio", "runninghub", "volcengine"]));
function formatTextProviderLabel(_0x3c8628) {
  const providerId = normalizeProviderId(_0x3c8628);
  if (providerId === "agnes") {
    return "Agnes AI";
  }
  if (providerId === "apimart") {
    return "APIMart";
  }
  if (providerId === "grsai") {
    return "GRSAI";
  }
  if (providerId === "ppio") {
    return "PPIO";
  }
  if (providerId === "runninghub") {
    return "RunningHub";
  }
  if (providerId === "volcengine") {
    return "Volcengine";
  }
  return providerId || "Text";
}
function resolveTextExecution(payload = {}, _0x4e7544 = "") {
  const providerId = normalizeProviderId(payload?.provider);
  if (providerId === "custom" || providerId === "openai") {
    return null;
  }
  return resolveModelExecution(_0x4e7544 || payload?.model, {
    providerHint: providerId
  }) || resolveModelExecution(_0x4e7544 || payload?.model);
}
function resolveTextProviderId(_0xd10363 = {}, _0x2871cd = "", execution = null) {
  if (_0xd10363.provider === "custom") {
    return "openai";
  }
  return normalizeProviderId(execution?.modelManifest?.provider || _0xd10363.provider);
}
function isManifestBackedTextExecution(execution) {
  return execution?.modelManifest?.kind === "text" && execution?.executionManifest?.kind === "text" && execution?.modelManifest?.adapterType === "modelApi" && execution?.executionManifest?.adapterType === "modelApi";
}
function isCliTextRuntimeExecution(execution) {
  return execution?.modelManifest?.kind === "text" && execution?.executionManifest?.kind === "text" && execution?.modelManifest?.adapterType === "localRuntime" && execution?.executionManifest?.adapterType === "localRuntime" && execution?.executionManifest?.runtime === "cliText" && !!execution?.executionManifest?.extensions?.cliProvider;
}
function buildFinalTextPrompt(payload = {}) {
  return applyCameraAngleToPrompt(payload.prompt, payload.cameraAngle);
}
async function generateCliRuntimeText(_0x4e2b7c, execution) {
  const cliTextImageInputs = prepareCliTextImageInputs(_0x4e2b7c, execution.modelManifest);
  const _0x5e47d2 = String(execution?.executionManifest?.extensions?.cliProvider || "").trim();
  if (!_0x5e47d2) {
    throw new Error("CLI text runtime manifest missing cliProvider");
  }
  const _0x3f00ff = _0x4e2b7c?.generationParams && typeof _0x4e2b7c.generationParams === "object" && !Array.isArray(_0x4e2b7c.generationParams) ? _0x4e2b7c.generationParams : {};
  const _0x324f0b = {};
  ["cliModel", "reasoningEffort"].forEach(_0x1aacfc => {
    const _0x105bb8 = String(_0x3f00ff[_0x1aacfc] || "").trim();
    if (_0x105bb8) {
      _0x324f0b[_0x1aacfc] = _0x105bb8;
    }
  });
  return generateTextWithCliProvider({
    provider: _0x5e47d2,
    prompt: buildFinalTextPrompt(_0x4e2b7c),
    systemPrompt: String(_0x4e2b7c?.systemPrompt || "").trim(),
    ...(_0x4e2b7c?.structuredOutput && typeof _0x4e2b7c.structuredOutput === "object" ? {
      structuredOutput: _0x4e2b7c.structuredOutput
    } : {}),
    ...(Object.keys(_0x324f0b).length ? {
      generationParams: _0x324f0b
    } : {}),
    timeoutMs: resolveGenerationTimeoutMs(_0x4e2b7c),
    disableRequestTimeout: _0x4e2b7c?.disableRequestTimeout === true,
    onText: _0x4e2b7c?.onText,
    signal: _0x4e2b7c?.signal,
    inputImageUrls: await cliTextImageInputs
  });
}
function getTextManifestMissingError(_0x937603, _0x268f41 = "") {
  const textProviderLabel = formatTextProviderLabel(_0x268f41);
  if (_0x268f41) {
    return new Error(textProviderLabel + " text model API manifest missing: " + _0x937603);
  }
  return new Error("Text model API manifest missing: " + _0x937603);
}
function assertTextManifestResolution(_0x72583e, _0x2d941b, _0x45654c) {
  if (isManifestBackedTextExecution(_0x45654c)) {
    return;
  }
  if (!_0x2d941b || MANIFEST_REQUIRED_TEXT_PROVIDERS.has(normalizeProviderId(_0x2d941b))) {
    throw getTextManifestMissingError(_0x72583e, _0x2d941b);
  }
}
function parseRunningHubResponseData(_0x28a347) {
  if (!_0x28a347) {
    return {};
  }
  if (typeof _0x28a347 === "object") {
    return _0x28a347;
  }
  const _0x37bf0a = String(_0x28a347 || "").trim();
  if (!_0x37bf0a) {
    return {};
  }
  try {
    return JSON.parse(_0x37bf0a);
  } catch {}
  const sseJsonSnapshots = extractSseJsonSnapshots(_0x37bf0a);
  if (sseJsonSnapshots.length > 0) {
    const chatCompletionSnapshots = normalizeChatCompletionSnapshots(sseJsonSnapshots);
    if (chatCompletionSnapshots) {
      return chatCompletionSnapshots;
    }
    for (const _0x204948 of sseJsonSnapshots) {
      if (getRunningHubTaskId(_0x204948)) {
        return _0x204948;
      }
    }
    return sseJsonSnapshots[sseJsonSnapshots.length - 1];
  }
  throw new Error("无法解析 RunningHUB 文本接口响应");
}
function extractSseJsonSnapshots(_0x307f1f) {
  const _0x4fbf45 = String(_0x307f1f || "").split("\n").filter(_0x51b2c7 => _0x51b2c7.trim().startsWith("data:"));
  if (_0x4fbf45.length === 0) {
    return [];
  }
  const _0x50111a = [];
  for (const _0x4b8b32 of _0x4fbf45) {
    const _0x1e3345 = String(_0x4b8b32 || "").trim().replace(/^data:\s*/, "").trim();
    if (!_0x1e3345 || _0x1e3345 === "[DONE]") {
      continue;
    }
    try {
      _0x50111a.push(JSON.parse(_0x1e3345));
    } catch {}
  }
  return _0x50111a;
}
function normalizeChatCompletionSnapshots(_0x5831a1) {
  const _0x455e75 = [];
  let _0x2a4bc6 = null;
  let _0xcb88c0 = "";
  let _0x433162 = "assistant";
  for (const _0x439040 of _0x5831a1 || []) {
    if (!_0x439040 || typeof _0x439040 !== "object") {
      continue;
    }
    const choices = _0x439040.choices || _0x439040.data?.choices || [];
    if (!Array.isArray(choices) || choices.length === 0) {
      continue;
    }
    _0x2a4bc6 = _0x439040;
    for (const _0x4fe045 of choices) {
      if (!_0x4fe045 || typeof _0x4fe045 !== "object") {
        continue;
      }
      if (_0x4fe045.finish_reason) {
        _0xcb88c0 = _0x4fe045.finish_reason;
      }
      if (typeof _0x4fe045.delta?.role === "string") {
        _0x433162 = _0x4fe045.delta.role || _0x433162;
      }
      if (typeof _0x4fe045.message?.role === "string") {
        _0x433162 = _0x4fe045.message.role || _0x433162;
      }
      if (typeof _0x4fe045.delta?.content === "string") {
        _0x455e75.push(_0x4fe045.delta.content);
      }
      if (typeof _0x4fe045.message?.content === "string") {
        _0x455e75.push(_0x4fe045.message.content);
      }
      if (typeof _0x4fe045.text === "string") {
        _0x455e75.push(_0x4fe045.text);
      }
    }
  }
  const _0x3f8425 = _0x455e75.join("");
  if (!_0x3f8425) {
    return null;
  }
  return {
    id: _0x2a4bc6?.id || "",
    object: "chat.completion",
    choices: [{
      index: 0,
      message: {
        role: _0x433162,
        content: _0x3f8425
      },
      finish_reason: _0xcb88c0 || "stop"
    }]
  };
}
function getRunningHubTaskId(_0x3f3746) {
  return String(_0x3f3746?.taskId || _0x3f3746?.task_id || _0x3f3746?.data?.taskId || _0x3f3746?.data?.task_id || _0x3f3746?.data?.id || _0x3f3746?.id || "").trim();
}
function isChatCompletionResponse(_0x59d1ab) {
  const choices = _0x59d1ab?.choices || _0x59d1ab?.data?.choices;
  if (Array.isArray(choices)) {
    return true;
  }
  const _0x5afb1c = String(_0x59d1ab?.object || _0x59d1ab?.data?.object || "");
  return _0x5afb1c.startsWith("chat.completion");
}
function stringifyRunningHubReason(_0x4546fd) {
  if (_0x4546fd == null) {
    return "";
  }
  if (typeof _0x4546fd === "string") {
    return _0x4546fd.trim();
  }
  if (typeof _0x4546fd === "object") {
    const firstNonEmptyString = pickFirstNonEmptyString([_0x4546fd.message, _0x4546fd.errorMessage, _0x4546fd.error, _0x4546fd.msg, _0x4546fd.reason, _0x4546fd.detail]);
    if (firstNonEmptyString) {
      return firstNonEmptyString;
    }
    try {
      return JSON.stringify(_0x4546fd);
    } catch {}
  }
  return String(_0x4546fd || "").trim();
}
function getRunningHubTextErrorMessage(_0x305c2b, _0x2d4913 = "文本生成失败") {
  return pickFirstNonEmptyString([_0x305c2b?.errorMessage, _0x305c2b?.message, _0x305c2b?.error, _0x305c2b?.msg, stringifyRunningHubReason(_0x305c2b?.failedReason), stringifyRunningHubReason(_0x305c2b?.reason)]) || _0x2d4913;
}
function sanitizeGeneratedText(_0x23787e) {
  return String(_0x23787e || "").replace(/<think>[\s\S]*?<\/think>\n?/g, "").trim();
}
function hasImageMentions(_0x2929ce) {
  return /@图片\d+/.test(String(_0x2929ce || ""));
}
function hasVideoMentions(_0x898f7b) {
  return /@视频\d+/.test(String(_0x898f7b || ""));
}
function hasAudioMentions(_0x2b06ab) {
  return /@音频\d+/.test(String(_0x2b06ab || ""));
}
function resolveInputFetchUrl(_0x1ac99e) {
  const _0x2f4ef4 = String(_0x1ac99e || "").trim();
  if (!_0x2f4ef4) {
    return "";
  }
  if (/^(?:https?:|data:|blob:)/i.test(_0x2f4ef4)) {
    return _0x2f4ef4;
  }
  if (_0x2f4ef4.startsWith("/")) {
    return buildApiUrl(_0x2f4ef4);
  }
  return _0x2f4ef4;
}
function loadCanvasImageFromObjectUrl(_0x262b03) {
  return new Promise((_0x5ae173, _0x191cf5) => {
    const Image = globalThis?.Image;
    if (typeof Image !== "function") {
      _0x191cf5(new Error("当前环境不支持图片加载"));
      return;
    }
    const image = new Image();
    if ("crossOrigin" in image) {
      image.crossOrigin = "anonymous";
    }
    image.onload = () => _0x5ae173(image);
    image.onerror = () => _0x191cf5(new Error("图片加载失败"));
    image.src = _0x262b03;
  });
}
async function loadCanvasImageSource(_0x2e9aa2) {
  const createImageBitmap = globalThis?.createImageBitmap;
  if (typeof createImageBitmap === "function") {
    const imageBitmap = await createImageBitmap(_0x2e9aa2);
    const _0x291f37 = Number(imageBitmap?.width || 0);
    const _0x273580 = Number(imageBitmap?.height || 0);
    if (_0x291f37 > 0 && _0x273580 > 0) {
      return {
        handle: imageBitmap,
        width: _0x291f37,
        height: _0x273580,
        dispose: () => imageBitmap?.close?.()
      };
    }
    imageBitmap?.close?.();
  }
  const URL = globalThis?.URL;
  if (typeof URL?.createObjectURL !== "function") {
    throw new Error("当前环境不支持多图合成");
  }
  const objectURL = URL.createObjectURL(_0x2e9aa2);
  try {
    const canvasImageFromObjectUrl = await loadCanvasImageFromObjectUrl(objectURL);
    const _0xb1ec1e = Number(canvasImageFromObjectUrl?.naturalWidth || canvasImageFromObjectUrl?.width || 0);
    const _0x24c233 = Number(canvasImageFromObjectUrl?.naturalHeight || canvasImageFromObjectUrl?.height || 0);
    if (!(_0xb1ec1e > 0) || !(_0x24c233 > 0)) {
      throw new Error("图片尺寸无效");
    }
    return {
      handle: canvasImageFromObjectUrl,
      width: _0xb1ec1e,
      height: _0x24c233,
      dispose: () => URL.revokeObjectURL?.(objectURL)
    };
  } catch (error_5a6674) {
    URL.revokeObjectURL?.(objectURL);
    throw error_5a6674;
  }
}
function createCanvasTarget(_0x5375e9, _0x57ae31) {
  const OffscreenCanvas = globalThis?.OffscreenCanvas;
  if (typeof OffscreenCanvas === "function") {
    const offscreenCanvas = new OffscreenCanvas(_0x5375e9, _0x57ae31);
    return {
      canvas: offscreenCanvas,
      toBlob: async () => {
        if (typeof offscreenCanvas.convertToBlob === "function") {
          return await offscreenCanvas.convertToBlob({
            type: "image/png"
          });
        }
        return null;
      }
    };
  }
  if (typeof document !== "undefined" && typeof document.createElement === "function") {
    const element = document.createElement("canvas");
    element.width = _0x5375e9;
    element.height = _0x57ae31;
    return {
      canvas: element,
      toBlob: async () => await new Promise(_0x328f8b => {
        if (typeof element.toBlob !== "function") {
          _0x328f8b(null);
          return;
        }
        element.toBlob(_0xaf2a2 => _0x328f8b(_0xaf2a2), "image/png");
      })
    };
  }
  throw new Error("当前环境不支持多图合成");
}
function resolveRunningHubContactSheetGrid(_0x583359) {
  const _0x6e864c = Math.max(1, Math.trunc(Number(_0x583359) || 1));
  const _0x27444a = _0x6e864c === 2 ? 2 : Math.ceil(Math.sqrt(_0x6e864c));
  const _0x4157f3 = Math.ceil(_0x6e864c / _0x27444a);
  return {
    cols: _0x27444a,
    rows: _0x4157f3
  };
}
function resolveRunningHubContactSheetCellSize(_0xd94668, _0x43cfd4) {
  const _0x23e625 = RUNNINGHUB_CONTACT_SHEET_MAX_SIDE_PX;
  const _0x2808ca = RUNNINGHUB_CONTACT_SHEET_GAP_PX;
  const _0x4ef7ee = Math.floor((_0x23e625 - _0x2808ca * (_0xd94668 + 1)) / _0xd94668);
  const _0x34ebce = Math.floor((_0x23e625 - _0x2808ca * (_0x43cfd4 + 1)) / _0x43cfd4);
  return Math.max(RUNNINGHUB_CONTACT_SHEET_MIN_CELL_PX, Math.min(_0x4ef7ee, _0x34ebce));
}
async function composeRunningHubMultiImageBlob(_0x152119) {
  const inputUrls = normalizeInputUrls(_0x152119);
  const _0x392e70 = [];
  for (const _0x51e3de of inputUrls) {
    try {
      const _0x16034e = await get(resolveInputFetchUrl(_0x51e3de), {
        provider: "remote",
        buildUrl: false,
        responseType: "blob"
      });
      const canvasImageSource = await loadCanvasImageSource(_0x16034e);
      _0x392e70.push({
        blob: _0x16034e,
        source: canvasImageSource
      });
    } catch {}
  }
  if (_0x392e70.length === 0) {
    throw new Error("参考图片处理失败，无法合成多图输入");
  }
  if (_0x392e70.length === 1) {
    const blob = _0x392e70[0].blob;
    _0x392e70[0].source?.dispose?.();
    return blob;
  }
  try {
    const {
      cols: cols,
      rows: rows
    } = resolveRunningHubContactSheetGrid(_0x392e70.length);
    const _0x509618 = RUNNINGHUB_CONTACT_SHEET_GAP_PX;
    const runningHubContactSheetCellSize = resolveRunningHubContactSheetCellSize(cols, rows);
    const runningHubContactSheetPalette = getRunningHubContactSheetPalette();
    const _0x39e76f = cols * runningHubContactSheetCellSize + _0x509618 * (cols + 1);
    const _0x43f79d = rows * runningHubContactSheetCellSize + _0x509618 * (rows + 1);
    const {
      canvas: canvas,
      toBlob: toBlob
    } = createCanvasTarget(_0x39e76f, _0x43f79d);
    const _0x349dba = canvas?.getContext?.("2d");
    if (!_0x349dba || typeof _0x349dba.drawImage !== "function") {
      throw new Error("当前环境不支持多图合成");
    }
    _0x349dba.fillStyle = runningHubContactSheetPalette.background;
    _0x349dba.fillRect?.(0, 0, _0x39e76f, _0x43f79d);
    const _0x54f8cf = Math.max(30, Math.round(runningHubContactSheetCellSize * 0.14));
    const _0x201b6f = Math.max(16, Math.round(_0x54f8cf * 0.48));
    _0x392e70.forEach((_0x109f89, _0x4bf054) => {
      const _0x59d17c = Math.floor(_0x4bf054 / cols);
      const _0x383d3d = _0x4bf054 % cols;
      const _0x2bf144 = _0x509618 + _0x383d3d * (runningHubContactSheetCellSize + _0x509618);
      const _0x12db84 = _0x509618 + _0x59d17c * (runningHubContactSheetCellSize + _0x509618);
      _0x349dba.fillStyle = runningHubContactSheetPalette.cellBackground;
      _0x349dba.fillRect?.(_0x2bf144, _0x12db84, runningHubContactSheetCellSize, runningHubContactSheetCellSize);
      const _0x438d5a = Math.max(1, Number(_0x109f89.source.width || 1));
      const _0x24cdb7 = Math.max(1, Number(_0x109f89.source.height || 1));
      const _0x39d558 = Math.min(runningHubContactSheetCellSize / _0x438d5a, runningHubContactSheetCellSize / _0x24cdb7);
      const _0x2e1af7 = Math.max(1, Math.round(_0x438d5a * _0x39d558));
      const _0x3af5f1 = Math.max(1, Math.round(_0x24cdb7 * _0x39d558));
      const _0x367349 = _0x2bf144 + Math.round((runningHubContactSheetCellSize - _0x2e1af7) / 2);
      const _0x5ac21e = _0x12db84 + Math.round((runningHubContactSheetCellSize - _0x3af5f1) / 2);
      _0x349dba.drawImage(_0x109f89.source.handle, _0x367349, _0x5ac21e, _0x2e1af7, _0x3af5f1);
      _0x349dba.strokeStyle = runningHubContactSheetPalette.cellStroke;
      _0x349dba.lineWidth = 2;
      _0x349dba.strokeRect?.(_0x2bf144 + 1, _0x12db84 + 1, runningHubContactSheetCellSize - 2, runningHubContactSheetCellSize - 2);
      _0x349dba.fillStyle = runningHubContactSheetPalette.badgeBackground;
      _0x349dba.fillRect?.(_0x2bf144 + 12, _0x12db84 + 12, _0x54f8cf, _0x54f8cf);
      _0x349dba.fillStyle = runningHubContactSheetPalette.badgeText;
      _0x349dba.font = "600 " + _0x201b6f + "px sans-serif";
      _0x349dba.textAlign = "center";
      _0x349dba.textBaseline = "middle";
      _0x349dba.fillText?.(String(_0x4bf054 + 1), _0x2bf144 + 12 + _0x54f8cf / 2, _0x12db84 + 12 + _0x54f8cf / 2);
    });
    const _0x5cfe5c = await toBlob();
    if (!_0x5cfe5c) {
      throw new Error("多图合成失败");
    }
    return _0x5cfe5c;
  } finally {
    _0x392e70.forEach(_0x4dac01 => {
      _0x4dac01.source?.dispose?.();
    });
  }
}
async function buildRunningHubTextImageUrl(_0x1b9f62, _0x307621, _0x2b0d27 = {}) {
  const inputUrls = normalizeInputUrls(_0x1b9f62);
  if (inputUrls.length === 0) {
    return "";
  }
  if (inputUrls.length === 1) {
    const _0x33da7b = await processInputImages(inputUrls, _0x307621, {
      applyInputQualityProfile: true,
      provider: "runninghub",
      preferFree: false,
      strictUpload: true,
      apiUrl: _0x2b0d27.apiUrl
    });
    return String(_0x33da7b[0] || "").trim();
  }
  const _0x444151 = await composeRunningHubMultiImageBlob(inputUrls);
  return String(await uploadToRunningHub(_0x444151, _0x307621, {
    apiUrl: _0x2b0d27.apiUrl
  })).trim();
}
function mergeAdjacentTextParts(_0xd93f65, {
  createTextPart: _0x9b3e68,
  isTextPart: _0x2fe38a
}) {
  const _0x27be9c = [];
  let _0x592f9d = "";
  const _0x1e62ca = () => {
    if (!_0x592f9d) {
      return;
    }
    _0x27be9c.push(_0x9b3e68(_0x592f9d));
    _0x592f9d = "";
  };
  for (const _0x3cbae3 of _0xd93f65) {
    if (!_0x3cbae3) {
      continue;
    }
    if (_0x2fe38a(_0x3cbae3)) {
      _0x592f9d += String(_0x3cbae3.text || "");
      continue;
    }
    _0x1e62ca();
    _0x27be9c.push(_0x3cbae3);
  }
  _0x1e62ca();
  return _0x27be9c;
}
function buildPromptMediaParts(_0x1e4340, _0xad1e17, {
  createTextPart: _0x599c43,
  isTextPart: _0x438c3f
}, _0x476cec = {}) {
  const _0x360a78 = String(_0x1e4340 || "");
  const promptMediaGroups = normalizePromptMediaGroups(_0xad1e17, _0x476cec);
  const _0x47d861 = promptMediaGroups.some(_0x498e41 => _0x498e41.parts.length > 0);
  if (!_0x47d861) {
    if (_0x360a78) {
      return [_0x599c43(_0x360a78)];
    } else {
      return [];
    }
  }
  const _0x143732 = [];
  const set = new Set();
  const _0x405a2c = [];
  for (const _0x17d9a1 of promptMediaGroups) {
    _0x17d9a1.mentionRe.lastIndex = 0;
    let _0x38f614;
    while (_0x38f614 = _0x17d9a1.mentionRe.exec(_0x360a78)) {
      const int = Number.parseInt(_0x38f614[0].replace(/\D+/g, ""), 10);
      const _0x39ed9b = Number.isFinite(int) ? Math.max(0, int - 1) : -1;
      _0x405a2c.push({
        index: _0x38f614.index,
        endIndex: _0x38f614.index + _0x38f614[0].length,
        text: _0x38f614[0],
        group: _0x17d9a1,
        mediaIndex: _0x39ed9b
      });
    }
  }
  _0x405a2c.sort((_0x3b1cdf, _0x4b5390) => _0x3b1cdf.index - _0x4b5390.index || _0x3b1cdf.endIndex - _0x4b5390.endIndex);
  let _0x512964 = 0;
  for (const _0x5beb93 of _0x405a2c) {
    if (_0x5beb93.index < _0x512964) {
      continue;
    }
    const _0x62f1b7 = _0x360a78.slice(_0x512964, _0x5beb93.index);
    if (_0x62f1b7) {
      _0x143732.push(_0x599c43(_0x62f1b7));
    }
    const _0x37b165 = _0x5beb93.group.parts[_0x5beb93.mediaIndex];
    if (_0x37b165) {
      _0x143732.push(_0x37b165);
      set.add(_0x5beb93.group.kind + ":" + _0x5beb93.mediaIndex);
    } else {
      _0x143732.push(_0x599c43(_0x5beb93.text));
    }
    _0x512964 = _0x5beb93.endIndex;
  }
  const _0x3d285b = _0x360a78.slice(_0x512964);
  if (_0x3d285b) {
    _0x143732.push(_0x599c43(_0x3d285b));
  }
  promptMediaGroups.forEach(_0x2f8561 => {
    _0x2f8561.parts.forEach((_0x1abf22, _0xffeae1) => {
      if (_0x1abf22 && !set.has(_0x2f8561.kind + ":" + _0xffeae1)) {
        _0x143732.push(_0x1abf22);
      }
    });
  });
  if (_0x143732.length === 0) {
    return promptMediaGroups.flatMap(_0x180d5b => _0x180d5b.parts.filter(Boolean));
  }
  return mergeAdjacentTextParts(_0x143732, {
    createTextPart: _0x599c43,
    isTextPart: _0x438c3f
  });
}
function normalizePromptMediaGroups(_0x36456a, _0x5220fa = {}) {
  const _0x194075 = Array.isArray(_0x36456a) && _0x36456a.some(_0x1c98d5 => _0x1c98d5 && Array.isArray(_0x1c98d5.parts)) ? _0x36456a : [{
    kind: "image",
    mentionRe: IMAGE_MENTION_RE,
    parts: _0x36456a,
    preserveSlots: _0x5220fa?.preserveSlots === true
  }];
  return _0x194075.map((_0x52c447, _0x209dc8) => {
    const _0x1d3a23 = _0x52c447?.preserveSlots === true || _0x5220fa?.preserveSlots === true;
    const _0x4cbda2 = Array.isArray(_0x52c447?.parts) ? _0x1d3a23 ? _0x52c447.parts.slice() : _0x52c447.parts.filter(Boolean) : [];
    return {
      kind: String(_0x52c447?.kind || "media" + _0x209dc8),
      mentionRe: _0x52c447?.mentionRe || IMAGE_MENTION_RE,
      parts: _0x4cbda2
    };
  });
}
function normalizeChatCompletionMediaInput(_0x2d4437, _0x39f504 = {}) {
  const _0x29bb3e = _0x2d4437 && typeof _0x2d4437 === "object" && !Array.isArray(_0x2d4437) ? _0x2d4437 : {};
  const inputUrls = normalizeInputUrls(_0x29bb3e.inputUrls !== undefined ? _0x29bb3e.inputUrls : _0x2d4437);
  const _0x1ea103 = String(_0x39f504.mediaPolicy || _0x29bb3e.mediaPolicy || "").trim().toLowerCase();
  const _0x9072d8 = _0x39f504.allowVideo === true || _0x29bb3e.allowVideo === true || _0x1ea103 === "image-video" || _0x1ea103 === "image-video-audio";
  const _0x5008b5 = _0x39f504.allowAudio === true || _0x29bb3e.allowAudio === true || _0x1ea103 === "image-video-audio";
  const inputUrls2 = normalizeInputUrls(_0x39f504.inputImageUrls);
  const inputUrls3 = normalizeInputUrls(_0x29bb3e.inputImageUrls);
  const inputUrls4 = normalizeInputUrls(_0x39f504.inputVideoUrls);
  const inputUrls5 = normalizeInputUrls(_0x29bb3e.inputVideoUrls);
  const inputUrls6 = normalizeInputUrls(_0x39f504.inputAudioUrls);
  const inputUrls7 = normalizeInputUrls(_0x29bb3e.inputAudioUrls);
  const _0x4e200b = splitChatCompletionInputUrls(inputUrls);
  return {
    inputImageUrls: inputUrls2.length > 0 ? inputUrls2 : inputUrls3.length > 0 ? inputUrls3 : _0x9072d8 ? _0x4e200b.imageUrls : inputUrls,
    inputVideoUrls: _0x9072d8 ? inputUrls4.length > 0 ? inputUrls4 : inputUrls5.length > 0 ? inputUrls5 : _0x4e200b.videoUrls : [],
    inputAudioUrls: _0x5008b5 ? inputUrls6.length > 0 ? inputUrls6 : inputUrls7.length > 0 ? inputUrls7 : _0x4e200b.audioUrls : []
  };
}
function resolveChatCompletionVideoUrl(_0x5378f9, _0x530bcb) {
  const _0x4fd3ca = String(_0x5378f9 || "").trim();
  if (!_0x4fd3ca) {
    return "";
  }
  const providerId = normalizeProviderId(_0x530bcb);
  if (providerId === "volcengine") {
    if (/^https?:\/\//i.test(_0x4fd3ca)) {
      return _0x4fd3ca;
    }
    throw new Error("火山方舟视频输入需要公网可访问的视频 URL，当前本地视频无法直接发送");
  }
  if (providerId === "grsai") {
    if (/^https?:\/\//i.test(_0x4fd3ca)) {
      return _0x4fd3ca;
    }
    throw new Error("GRSAI 视频理解需要公网视频 URL；请配置 RunningHub 上传或启用对象存储");
  }
  return resolveInputFetchUrl(_0x4fd3ca);
}
function inferGeminiNativeMediaMimeType(_0x13877f, _0x16d8cc) {
  const _0x8e5edf = String(_0x13877f || "").trim().toLowerCase().split(/[?#]/, 1)[0];
  if (_0x16d8cc === "image") {
    if (_0x8e5edf.endsWith(".png")) {
      return "image/png";
    }
    if (_0x8e5edf.endsWith(".webp")) {
      return "image/webp";
    }
    if (_0x8e5edf.endsWith(".gif")) {
      return "image/gif";
    }
    return "image/jpeg";
  }
  if (_0x8e5edf.endsWith(".webm")) {
    return "video/webm";
  }
  if (_0x8e5edf.endsWith(".mov")) {
    return "video/quicktime";
  }
  if (_0x8e5edf.endsWith(".mpeg") || _0x8e5edf.endsWith(".mpg")) {
    return "video/mpeg";
  }
  return "video/mp4";
}
function createGeminiNativeFilePart(_0x2265b0, _0x2b2b4d) {
  const _0x3423bb = String(_0x2265b0 || "").trim();
  if (!/^https?:\/\//i.test(_0x3423bb)) {
    throw new Error("Gemini 原生" + (_0x2b2b4d === "video" ? "视频" : "图片") + "输入需要公网可访问的 URL");
  }
  return {
    fileData: {
      mimeType: inferGeminiNativeMediaMimeType(_0x3423bb, _0x2b2b4d),
      fileUri: _0x3423bb
    }
  };
}
async function buildGeminiNativeVideoUserParts(_0x308ce2, _0x5e07d6, _0x53701b, _0x1170e8, _0x570bea = {}) {
  const chatCompletionMediaInput = normalizeChatCompletionMediaInput(_0x5e07d6, {
    ..._0x570bea,
    allowVideo: true,
    mediaPolicy: _0x570bea.mediaPolicy || "image-video"
  });
  const _0x8970de = String(_0x570bea.uploadProvider || _0x1170e8).trim();
  const _0x44b9d9 = String(_0x570bea.imageUploadProvider || _0x8970de).trim();
  const _0x6135d3 = String(_0x570bea.videoUploadProvider || _0x8970de).trim();
  const _0x626adb = {
    getProviderConfig: getProviderConfig,
    processInputImages: processInputImages,
    processInputVideos: processInputVideos
  };
  const _0x365566 = _0x1a9879 => {
    const _0x537e79 = normalizeProviderId(_0x1a9879) === normalizeProviderId(_0x1170e8);
    return {
      fallbackProvider: _0x1a9879,
      ...(_0x537e79 ? {
        apiKey: _0x53701b,
        apiUrl: _0x570bea.apiUrl
      } : {}),
      reusePublicUrls: true,
      strictUpload: true
    };
  };
  const _0x26d721 = chatCompletionMediaInput.inputImageUrls.length > 0 ? await uploadModelApiMediaInputs("image", chatCompletionMediaInput.inputImageUrls, _0x626adb, _0x365566(_0x44b9d9)) : [];
  const _0x10d626 = _0x570bea.videoInputEncoding === "base64";
  const _0x5c8d74 = _0x10d626 ? await encodeTextMediaInputs(chatCompletionMediaInput.inputVideoUrls, "video", _0x37d990 => get(resolveInputFetchUrl(_0x37d990), {
    provider: "remote",
    responseType: "blob",
    timeout: GENERATION_TIMEOUT,
    buildUrl: false,
    retries: 0,
    signal: _0x570bea.signal
  })) : chatCompletionMediaInput.inputVideoUrls.length > 0 ? await uploadModelApiMediaInputs("video", chatCompletionMediaInput.inputVideoUrls, _0x626adb, _0x365566(_0x6135d3)) : [];
  const _0x3758ec = _0x26d721.map(_0x57ed9c => createGeminiNativeFilePart(_0x57ed9c, "image"));
  const _0x14a718 = _0x5c8d74.map(_0x4b322f => {
    if (!_0x10d626) {
      return createGeminiNativeFilePart(_0x4b322f, "video");
    }
    const _0x114ed0 = _0x4b322f.indexOf(",");
    return {
      inlineData: {
        mimeType: _0x4b322f.slice(5, _0x4b322f.indexOf(";")),
        data: _0x4b322f.slice(_0x114ed0 + 1)
      }
    };
  });
  if (hasImageMentions(_0x308ce2) && chatCompletionMediaInput.inputImageUrls.length > 0 && _0x3758ec.length === 0) {
    throw new Error("参考图片处理失败，无法映射 @图片 引用");
  }
  if (hasVideoMentions(_0x308ce2) && chatCompletionMediaInput.inputVideoUrls.length > 0 && _0x14a718.length === 0) {
    throw new Error("参考视频处理失败，无法映射 @视频 引用");
  }
  return buildPromptMediaParts(_0x308ce2, [{
    kind: "image",
    mentionRe: IMAGE_MENTION_RE,
    parts: _0x3758ec,
    preserveSlots: true
  }, {
    kind: "video",
    mentionRe: VIDEO_MENTION_RE,
    parts: _0x14a718,
    preserveSlots: true
  }], {
    createTextPart: _0x17e380 => ({
      text: _0x17e380
    }),
    isTextPart: _0x123cf9 => !!_0x123cf9 && typeof _0x123cf9.text === "string"
  });
}
async function buildVolcengineResponsesUserContent(_0x17bc1c, _0x5d9ead, _0x22ebfb, _0x5021cb, _0x17cf1a = {}) {
  const _0x418949 = String(_0x17cf1a.mediaPolicy || "image-video").trim().toLowerCase();
  const chatCompletionMediaInput = normalizeChatCompletionMediaInput(_0x5d9ead, {
    ..._0x17cf1a,
    allowVideo: true,
    allowAudio: _0x17cf1a.allowAudio === true || _0x418949 === "image-video-audio",
    mediaPolicy: _0x418949
  });
  const _0x3eb595 = String(_0x17cf1a.model || "").trim();
  const _0x446dc7 = _0x17cf1a.forceCustomProviderFreeImageHost === true;
  const _0x2a77f5 = chatCompletionMediaInput.inputImageUrls.length > 0 ? _0x446dc7 ? await processInputImagesPreserveOrder(chatCompletionMediaInput.inputImageUrls, "", {
    applyInputQualityProfile: true,
    provider: "freeImageHost",
    strictUpload: true
  }) : await uploadInputsToVolcengineFiles(chatCompletionMediaInput.inputImageUrls, _0x22ebfb, {
    baseUrl: _0x17cf1a.baseUrl,
    kind: "image",
    model: _0x3eb595
  }) : [];
  const _0x112d6b = chatCompletionMediaInput.inputVideoUrls.length > 0 ? await uploadInputsToVolcengineFiles(chatCompletionMediaInput.inputVideoUrls, _0x22ebfb, {
    baseUrl: _0x17cf1a.baseUrl,
    kind: "video",
    model: _0x3eb595,
    videoFps: _0x17cf1a.videoFps ?? 0.3
  }) : [];
  const _0xcb204e = chatCompletionMediaInput.inputAudioUrls.length > 0 ? await uploadInputsToVolcengineFiles(chatCompletionMediaInput.inputAudioUrls, _0x22ebfb, {
    baseUrl: _0x17cf1a.baseUrl,
    kind: "audio",
    model: _0x3eb595
  }) : [];
  const _0x568702 = _0x2a77f5.map(_0x57a510 => {
    const _0x59f23e = String(_0x57a510 || "").trim();
    if (!_0x59f23e) {
      return null;
    }
    if (_0x446dc7) {
      return {
        type: "input_image",
        image_url: _0x59f23e
      };
    } else {
      return {
        type: "input_image",
        file_id: _0x59f23e
      };
    }
  });
  const _0x295394 = _0x112d6b.map(_0x5251d2 => String(_0x5251d2 || "").trim() ? {
    type: "input_video",
    file_id: _0x5251d2
  } : null);
  const _0x15a00e = _0xcb204e.map(_0x281f21 => String(_0x281f21 || "").trim() ? {
    type: "input_audio",
    file_id: _0x281f21
  } : null);
  if (hasImageMentions(_0x17bc1c) && chatCompletionMediaInput.inputImageUrls.length > 0 && _0x568702.filter(Boolean).length === 0) {
    throw new Error("参考图片处理失败，无法映射 @图片 引用");
  }
  if (hasVideoMentions(_0x17bc1c) && chatCompletionMediaInput.inputVideoUrls.length > 0 && _0x295394.filter(Boolean).length === 0) {
    throw new Error("参考视频处理失败，无法映射 @视频 引用");
  }
  if (hasAudioMentions(_0x17bc1c) && chatCompletionMediaInput.inputAudioUrls.length > 0 && _0x15a00e.filter(Boolean).length === 0) {
    throw new Error("参考音频处理失败，无法映射 @音频 引用");
  }
  return buildPromptMediaParts(_0x17bc1c, [{
    kind: "image",
    mentionRe: IMAGE_MENTION_RE,
    parts: _0x568702,
    preserveSlots: true
  }, {
    kind: "video",
    mentionRe: VIDEO_MENTION_RE,
    parts: _0x295394,
    preserveSlots: true
  }, {
    kind: "audio",
    mentionRe: AUDIO_MENTION_RE,
    parts: _0x15a00e,
    preserveSlots: true
  }], {
    createTextPart: _0x235b62 => ({
      type: "input_text",
      text: _0x235b62
    }),
    isTextPart: _0x5a68cb => !!_0x5a68cb && _0x5a68cb.type === "input_text"
  });
}
async function buildChatCompletionUserContent(_0x2cb1b1, _0x27cdb7, _0x2837a8, _0x417ab3, _0x31e82f = {}) {
  const chatCompletionMediaInput = normalizeChatCompletionMediaInput(_0x27cdb7, _0x31e82f);
  const inputImageUrls = chatCompletionMediaInput.inputImageUrls;
  const inputVideoUrls = chatCompletionMediaInput.inputVideoUrls;
  const providerId = normalizeProviderId(_0x417ab3);
  const _0x352a45 = _0x31e82f.forceCustomProviderFreeImageHost === true || providerId === "custom";
  const _0x46490f = providerId === "apimart" || providerId === "grsai" || providerId === "runninghub";
  const _0x3a8e9d = _0x352a45 || !_0x46490f ? "freeImageHost" : providerId;
  const _0x5855a9 = _0x46490f && !_0x352a45 ? _0x2837a8 : "";
  const _0x39d6aa = _0x31e82f.mediaInputEncoding === "base64";
  const _0x53f46a = _0x4a4eae => get(resolveInputFetchUrl(_0x4a4eae), {
    provider: "remote",
    responseType: "blob",
    timeout: GENERATION_TIMEOUT,
    buildUrl: false,
    retries: 0,
    signal: _0x31e82f.signal
  });
  const _0x283e11 = _0x39d6aa ? await encodeTextMediaInputs(inputImageUrls, "image", _0x53f46a) : inputImageUrls.length > 0 ? await processInputImagesPreserveOrder(inputImageUrls, _0x5855a9, {
    applyInputQualityProfile: true,
    provider: _0x3a8e9d,
    preferFree: _0x3a8e9d === "freeImageHost",
    strictUpload: _0x31e82f.strictUpload === true || _0x352a45 || providerId === "agnes"
  }) : [];
  const _0x58e947 = _0x39d6aa ? await encodeTextMediaInputs(inputVideoUrls, "video", _0x53f46a) : inputVideoUrls.length > 0 ? await uploadModelApiMediaInputs("video", inputVideoUrls, {
    getProviderConfig: getProviderConfig,
    processInputVideos: processInputVideos
  }, {
    fallbackProvider: "runninghub",
    ...(providerId === "runninghub" ? {
      apiKey: _0x2837a8,
      apiUrl: _0x31e82f.apiUrl,
      providerProfileId: _0x31e82f.providerProfileId
    } : {}),
    strictUpload: true,
    reusePublicUrls: true
  }) : inputVideoUrls;
  const _0x33f384 = _0x283e11.map(_0x5525ba => String(_0x5525ba || "").trim() ? {
    type: "image_url",
    image_url: {
      url: _0x5525ba
    }
  } : null);
  const _0x5094e8 = _0x33f384.filter(Boolean);
  if (hasImageMentions(_0x2cb1b1) && inputImageUrls.length > 0 && _0x5094e8.length === 0) {
    throw new Error("参考图片处理失败，无法映射 @图片 引用");
  }
  const _0x326a21 = _0x58e947.map(_0x475fc4 => {
    const chatCompletionVideoUrl = resolveChatCompletionVideoUrl(_0x475fc4, _0x417ab3);
    if (chatCompletionVideoUrl) {
      return {
        type: "video_url",
        video_url: {
          url: chatCompletionVideoUrl
        }
      };
    } else {
      return null;
    }
  });
  const _0x2478aa = _0x326a21.filter(Boolean);
  if (hasVideoMentions(_0x2cb1b1) && inputVideoUrls.length > 0 && _0x2478aa.length === 0) {
    throw new Error("参考视频处理失败，无法映射 @视频 引用");
  }
  const promptMediaParts = buildPromptMediaParts(_0x2cb1b1, [{
    kind: "image",
    mentionRe: IMAGE_MENTION_RE,
    parts: _0x33f384,
    preserveSlots: true
  }, {
    kind: "video",
    mentionRe: VIDEO_MENTION_RE,
    parts: _0x326a21,
    preserveSlots: true
  }], {
    createTextPart: _0x92028e => ({
      type: "text",
      text: _0x92028e
    }),
    isTextPart: _0x178351 => !!_0x178351 && _0x178351.type === "text"
  });
  if (promptMediaParts.length === 1 && promptMediaParts[0]?.type === "text") {
    return promptMediaParts[0].text;
  }
  if (promptMediaParts.length > 0) {
    return promptMediaParts;
  } else {
    return String(_0x2cb1b1 || "");
  }
}
export async function buildGenerateTextRequest(_0x1ac540) {
  await ensureConfig();
  const finalTextPrompt = buildFinalTextPrompt(_0x1ac540);
  const model = _0x1ac540.model || "gemini-3.1-pro";
  const textExecution = resolveTextExecution(_0x1ac540, model);
  const textProviderId = resolveTextProviderId(_0x1ac540, model, textExecution);
  assertTextManifestResolution(model, textProviderId, textExecution);
  const modelProviderProfileId = normalizeModelProviderProfileId(textExecution?.modelManifest || model, _0x1ac540.providerProfileId);
  const _0x11abfe = isRunningHubTextModel(textProviderId, model) ? modelProviderProfileId || resolveRunningHubModelApiProfileId(textExecution?.modelManifest?.modelId || model, _0x1ac540.providerProfileId) : "";
  const providerConfig = getProviderConfig(modelProviderProfileId || _0x11abfe || textProviderId);
  const _0x563004 = _0x11abfe ? {
    ...providerConfig,
    apiUrl: resolveRunningHubModelApiBaseUrl(_0x11abfe)
  } : providerConfig;
  const _0x3f7ef5 = _0x563004.apiUrl.replace(/\/v1\/?$/, "");
  const _0x2f78ee = isRunningHubTextModel(textProviderId, model) ? _0x563004.modelApiKey || _0x1ac540.apiKey : _0x1ac540.apiKey || _0x563004.apiKey;
  if (!_0x2f78ee) {
    throw ApiError.authError(textProviderId, null, "API Key 未配置（厂商：" + textProviderId + "），无法发起文本生成请求");
  }
  const inputUrls = normalizeInputUrls(_0x1ac540.inputUrls);
  const inputUrls2 = normalizeInputUrls(_0x1ac540.inputImageUrls);
  const inputUrls3 = normalizeInputUrls(_0x1ac540.inputVideoUrls);
  const inputUrls4 = normalizeInputUrls(_0x1ac540.inputAudioUrls);
  if (isManifestBackedTextExecution(textExecution)) {
    const textRequestFromManifest = await buildTextRequestFromManifest({
      ..._0x1ac540,
      model: model,
      inputUrls: inputUrls,
      inputImageUrls: inputUrls2,
      inputVideoUrls: inputUrls3,
      inputAudioUrls: inputUrls4
    }, finalTextPrompt, {
      getProviderConfig: getProviderConfig,
      buildRunningHubTextImageUrl: buildRunningHubTextImageUrl,
      resolveChatCompletionInputUrls: resolveChatCompletionInputUrls,
      buildChatCompletionUserContent: buildChatCompletionUserContent,
      buildGeminiNativeVideoUserParts: buildGeminiNativeVideoUserParts,
      buildVolcengineResponsesUserContent: buildVolcengineResponsesUserContent
    }, {
      expectedProvider: textProviderId
    });
    if (textRequestFromManifest) {
      return textRequestFromManifest;
    }
    throw getTextManifestMissingError(model, textProviderId);
  }
  const chatCompletionInputUrls = resolveChatCompletionInputUrls({
    providerId: textProviderId,
    inputUrls: inputUrls,
    inputImageUrls: inputUrls2,
    inputVideoUrls: inputUrls3,
    inputAudioUrls: inputUrls4
  });
  const chatCompletionUserContent = await buildChatCompletionUserContent(finalTextPrompt, chatCompletionInputUrls, _0x2f78ee, textProviderId);
  const _0xfce4be = {
    model: model,
    stream: false,
    messages: [{
      role: "system",
      content: _0x1ac540.systemPrompt || "You are a helpful assistant."
    }, {
      role: "user",
      content: chatCompletionUserContent
    }],
    ...(Math.trunc(Number(_0x1ac540.maxOutputTokens) || 0) > 0 ? {
      max_tokens: Math.trunc(Number(_0x1ac540.maxOutputTokens))
    } : {}),
    ...buildChatCompletionsStructuredOutput(_0x1ac540.structuredOutput)
  };
  const textStructuredOutputRequestMeta = getTextStructuredOutputRequestMeta(_0x1ac540.structuredOutput);
  if (textProviderId === "ppio" || textProviderId === "openai" || textProviderId === "grsai") {
    let _0xcaca62;
    if (textProviderId === "ppio") {
      _0xcaca62 = PpioAdapter.getTextProxyApiUrl(_0x3f7ef5);
    } else if (_0x3f7ef5.includes(":generateContent") || _0x3f7ef5.includes("/v1beta/models") || _0x3f7ef5.endsWith("/chat/completions") || _0x3f7ef5.includes("/api/") && _0x3f7ef5.split("/api/").length > 1) {
      _0xcaca62 = _0x3f7ef5;
    } else if (_0x3f7ef5.endsWith("/api")) {
      _0xcaca62 = _0x3f7ef5;
    } else if (_0x3f7ef5.endsWith("/v1")) {
      _0xcaca62 = _0x3f7ef5;
    } else {
      _0xcaca62 = _0x3f7ef5 + "/v1";
    }
    return {
      url: "/api/v2/proxy/completions",
      headers: {
        "Content-Type": "application/json"
      },
      body: {
        apiUrl: _0xcaca62,
        apiKey: _0x2f78ee,
        ..._0xfce4be
      },
      isProxy: true,
      structuredOutput: textStructuredOutputRequestMeta
    };
  }
  let _0x44aae5;
  if (_0x3f7ef5.includes(":generateContent") || _0x3f7ef5.includes("/v1beta/models") || _0x3f7ef5.endsWith("/chat/completions") || _0x3f7ef5.includes("/api/") && _0x3f7ef5.split("/api/").length > 1) {
    _0x44aae5 = _0x3f7ef5;
  } else if (_0x3f7ef5.endsWith("/api")) {
    _0x44aae5 = _0x3f7ef5 + "/v1/chat/completions";
  } else if (_0x3f7ef5.endsWith("/v1")) {
    _0x44aae5 = _0x3f7ef5 + "/chat/completions";
  } else {
    _0x44aae5 = _0x3f7ef5 + "/v1/chat/completions";
  }
  return {
    url: _0x44aae5,
    headers: {
      "Content-Type": "application/json",
      Authorization: "Bearer " + _0x2f78ee
    },
    body: _0xfce4be,
    isProxy: false,
    structuredOutput: textStructuredOutputRequestMeta
  };
}
function parseTextResponse(_0xe818bd, _0x4d11ad) {
  const _0x3dfdcc = "";
  const _0x136f76 = _0xe818bd.length;
  const _0x445006 = _0xe818bd.slice(0, 400);
  const _0x177930 = _0xe818bd.slice(Math.max(0, _0x136f76 - 400));
  const _0x1ea7c9 = /<!doctype\s+html|<html[\s>]/i.test(_0x445006);
  const _0x1dc4fd = _0xe818bd.replace(/^\uFEFF/, "").trim();
  let _0x3d6e96;
  try {
    _0x3d6e96 = JSON.parse(_0x1dc4fd);
  } catch (error_274f6a) {
    const _0x2aa056 = _0x1dc4fd.indexOf("{");
    const _0x15e0b6 = _0x1dc4fd.lastIndexOf("}");
    if (_0x2aa056 !== -1 && _0x15e0b6 > _0x2aa056) {
      try {
        _0x3d6e96 = JSON.parse(_0x1dc4fd.slice(_0x2aa056, _0x15e0b6 + 1));
      } catch {}
    }
    if (!_0x3d6e96) {
      const _0x2d9e85 = _0x1dc4fd.split("\n").filter(_0x875f2d => _0x875f2d.trim().startsWith("data:"));
      if (_0x2d9e85.length > 0) {
        const _0x297b6d = _0x2d9e85[_0x2d9e85.length - 1].replace(/^data:\s*/, "").trim();
        if (_0x297b6d === "[DONE]") {
          const _0x35eae7 = _0x2d9e85.filter(_0xb8b5d5 => _0xb8b5d5.replace(/^data:\s*/, "").trim() !== "[DONE]");
          if (_0x35eae7.length > 0) {
            const _0x2554a8 = _0x35eae7[_0x35eae7.length - 1].replace(/^data:\s*/, "").trim();
            _0x3d6e96 = JSON.parse(_0x2554a8);
          } else {
            throw new ApiError({
              type: "PARSE_ERROR",
              message: "服务端返回了空响应",
              status: _0x4d11ad,
              retryable: false
            });
          }
        } else {
          try {
            _0x3d6e96 = JSON.parse(_0x297b6d);
          } catch (error_51452a) {
            throw new ApiError({
              type: "PARSE_ERROR",
              message: "无法解析服务端响应: " + error_51452a.message,
              status: _0x4d11ad,
              retryable: false
            });
          }
        }
      } else {
        throw new ApiError({
          type: "PARSE_ERROR",
          message: "服务端返回的不是可解析的 JSON。HTTP " + _0x4d11ad + (_0x3dfdcc ? " (" + _0x3dfdcc + ")" : "") + "，长度 " + _0x136f76 + "。\n" + (_0x1ea7c9 ? "响应看起来像 HTML（常见原因：网关/防火墙拦截、API 地址错误、上游返回了错误页）。\n" : "") + "响应片段(截断)：\n[开头]\n" + _0x445006 + "\n[结尾]\n" + _0x177930,
          status: _0x4d11ad,
          retryable: false
        });
      }
    }
  }
  return _0x3d6e96;
}
function extractTextContent(_0x35e6a5, _0x19793d = null) {
  const _0x1f25a5 = Array.isArray(_0x35e6a5?.output) ? _0x35e6a5.output : Array.isArray(_0x35e6a5?.data?.output) ? _0x35e6a5.data.output : [];
  const _0x340e0b = _0x1f25a5.filter(_0x1c293b => (_0x1c293b?.type === "message" || _0x1c293b?.role === "assistant") && Array.isArray(_0x1c293b?.content)).at(-1);
  const _0x583f2e = (_0x340e0b?.content || []).map(_0x58ccd6 => typeof _0x58ccd6?.text === "string" ? _0x58ccd6.text.trim() : typeof _0x58ccd6?.content === "string" ? _0x58ccd6.content.trim() : "").filter(Boolean).join("\n");
  if (_0x583f2e) {
    return _0x583f2e;
  }
  const mappedResponseValue = resolveMappedResponseValue(_0x35e6a5, _0x19793d?.resultPaths || _0x19793d?.textFields || []);
  if (mappedResponseValue) {
    return mappedResponseValue;
  }
  const choices = _0x35e6a5?.choices || _0x35e6a5?.data?.choices;
  let chatMessageText = extractChatMessageText(choices?.[0]?.message?.content);
  if (!chatMessageText) {
    chatMessageText = extractChatMessageText(choices?.[0]?.delta?.content);
  }
  if (!chatMessageText) {
    chatMessageText = extractChatMessageText(choices?.[0]?.message?.reasoning_content);
  }
  if (!chatMessageText) {
    chatMessageText = extractChatMessageText(choices?.[0]?.delta?.reasoning_content);
  }
  if (!chatMessageText) {
    const parts = _0x35e6a5?.data?.candidates?.[0]?.content?.parts || _0x35e6a5?.candidates?.[0]?.content?.parts || [];
    if (Array.isArray(parts)) {
      const _0x4658c7 = parts.filter(_0x5019bd => _0x5019bd?.thought !== true).map(_0x3a41d4 => String(_0x3a41d4?.text || "").trim()).filter(Boolean).join("\n");
      chatMessageText = _0x4658c7 || parts.map(_0x3e7e2b => String(_0x3e7e2b?.text || "").trim()).filter(Boolean).at(-1) || "";
    }
  }
  if (!chatMessageText) {
    const _0x2c72f9 = _0x1f25a5.flatMap(_0x167eec => Array.isArray(_0x167eec?.content) ? _0x167eec.content : []);
    chatMessageText = pickFirstNonEmptyString(_0x2c72f9.map(_0x20b025 => _0x20b025?.text)) || pickFirstNonEmptyString(_0x2c72f9.map(_0x4cef46 => _0x4cef46?.content)) || pickFirstNonEmptyString([_0x35e6a5?.output_text, _0x35e6a5?.data?.output_text]);
  }
  if (!chatMessageText) {
    const _0x3048eb = Array.isArray(_0x35e6a5?.results) ? _0x35e6a5.results : Array.isArray(_0x35e6a5?.data?.results) ? _0x35e6a5.data.results : [];
    chatMessageText = pickFirstNonEmptyString(_0x3048eb.map(_0x45e3e6 => _0x45e3e6?.text)) || pickFirstNonEmptyString([_0x35e6a5?.text, _0x35e6a5?.output, typeof _0x35e6a5?.content === "string" ? _0x35e6a5.content : "", _0x35e6a5?.markdown, _0x35e6a5?.caption, _0x35e6a5?.data?.text, _0x35e6a5?.data?.output, typeof _0x35e6a5?.data?.content === "string" ? _0x35e6a5.data.content : ""]);
  }
  return chatMessageText;
}
async function pollRunningHubTextTask(_0x4fe40f, _0x5350e5, _0x2eac2c, _0x12ae02, _0x470b66 = GENERATION_TIMEOUT, _0xb480f = null) {
  const _0x17892c = Date.now();
  while (_0x470b66 === null || Date.now() - _0x17892c < _0x470b66) {
    await sleep(RUNNINGHUB_POLL_INTERVAL_MS, _0xb480f);
    const withOptionalTimeout = await fetchWithOptionalTimeout(buildApiUrl("/api/v2/proxy/image"), {
      method: "POST",
      headers: {
        "Content-Type": "application/json"
      },
      body: JSON.stringify({
        apiUrl: buildRunningHubModelApiUrl(_0x12ae02, "/openapi/v2/query"),
        apiKey: _0x5350e5,
        taskId: _0x4fe40f
      })
    }, _0x470b66 === null ? null : 30000, _0xb480f);
    if (!withOptionalTimeout.ok) {
      const _0x51af9c = await withOptionalTimeout.text().catch(() => "");
      let _0x31fc78;
      try {
        _0x31fc78 = JSON.parse(_0x51af9c);
      } catch {
        _0x31fc78 = {
          error: _0x51af9c
        };
      }
      throw parseError(_0x2eac2c, _0x31fc78, withOptionalTimeout.status);
    }
    const runningHubResponseData = parseRunningHubResponseData(await withOptionalTimeout.text());
    const _0x387e20 = Number(runningHubResponseData?.code);
    if (Number.isFinite(_0x387e20)) {
      if (_0x387e20 === 804 || _0x387e20 === 813) {
        continue;
      }
      if (_0x387e20 !== 0) {
        throw new Error(getRunningHubTextErrorMessage(runningHubResponseData, "文本任务轮询失败"));
      }
    }
    const _0x2af2c1 = runningHubResponseData?.data && typeof runningHubResponseData.data === "object" ? runningHubResponseData.data : runningHubResponseData;
    const _0x8ba837 = String(_0x2af2c1?.status || "").toUpperCase();
    if (["SUCCESS", "SUCCEEDED", "COMPLETED"].includes(_0x8ba837)) {
      return _0x2af2c1;
    }
    if (["FAILED", "FAIL", "ERROR", "CANCELLED", "CANCELED"].includes(_0x8ba837)) {
      throw new Error(getRunningHubTextErrorMessage(_0x2af2c1, "文本任务执行失败"));
    }
  }
  throw new Error("文本任务超时，请稍后重试");
}
function fetchWithOptionalTimeout(_0x4fb25a, _0x45f1db, _0x32e5c0, _0x588d20 = null) {
  if (_0x588d20) {
    return fetchWithTimeoutWithSignal(_0x4fb25a, _0x45f1db, _0x32e5c0, _0x588d20);
  }
  if (_0x32e5c0 === null) {
    return fetch(_0x4fb25a, _0x45f1db);
  }
  return fetchWithTimeout(_0x4fb25a, _0x45f1db, _0x32e5c0);
}
async function sendGenerateTextRequest(request, _0x4f91f0, _0x4b0417 = null) {
  const _0x16c337 = request.isProxy ? buildApiUrl(request.url) : request.url;
  const _0x4db8cb = request.isProxy && request.body && typeof request.body === "object" && !Array.isArray(request.body) ? {
    ...request.body
  } : request.body;
  if (request.isProxy && _0x4db8cb && typeof _0x4db8cb === "object" && !Array.isArray(_0x4db8cb)) {
    if (_0x4f91f0 === null) {
      _0x4db8cb.disableRequestTimeout = true;
    } else if (_0x4f91f0 !== GENERATION_TIMEOUT) {
      _0x4db8cb.requestTimeoutMs = _0x4f91f0;
    }
  }
  return await fetchWithOptionalTimeout(_0x16c337, {
    method: "POST",
    headers: request.headers,
    body: JSON.stringify(_0x4db8cb)
  }, _0x4f91f0, _0x4b0417);
}
function createGeneratedTextResult(_0x39f484, _0x49c35d = null, _0x357e47 = null, _0x54b3d6 = "") {
  const _0x1eeffd = String(_0x54b3d6 || "").trim();
  return {
    text: sanitizeGeneratedText(_0x39f484),
    ...(_0x49c35d ? {
      structuredOutputFallback: _0x49c35d
    } : {}),
    ...(_0x357e47 ? {
      transportTiming: _0x357e47
    } : {}),
    ...(_0x1eeffd ? {
      finishReason: _0x1eeffd
    } : {})
  };
}
function getGeneratedTextFinishReason(_0x34c012) {
  return String(_0x34c012?.finishReason || _0x34c012?.finish_reason || _0x34c012?.choices?.[0]?.finish_reason || _0x34c012?.data?.choices?.[0]?.finish_reason || _0x34c012?.candidates?.[0]?.finishReason || _0x34c012?.data?.candidates?.[0]?.finishReason || _0x34c012?.output?.at?.(-1)?.status || _0x34c012?.data?.output?.at?.(-1)?.status || "").trim();
}
function getTextTransportTimeMs() {
  if (typeof globalThis.performance?.now === "function") {
    return globalThis.performance.now();
  } else {
    return Date.now();
  }
}
export async function generateText(_0x4938d2) {
  const model = _0x4938d2?.model || "gemini-3.1-pro";
  const textExecution = resolveTextExecution(_0x4938d2, model);
  if (isCliTextRuntimeExecution(textExecution)) {
    return generateCliRuntimeText(_0x4938d2, textExecution);
  }
  let _0x56d301 = enableTextRequestStreaming(await buildGenerateTextRequest(_0x4938d2), _0x4938d2?.onText);
  const textProviderId = resolveTextProviderId(_0x4938d2, model, textExecution);
  const generationTimeoutMs = resolveGenerationTimeoutMs(_0x4938d2);
  let _0xe76e68 = null;
  const textTransportTimeMs = getTextTransportTimeMs();
  let _0x373755 = textTransportTimeMs;
  let _0x18fa2f = textTransportTimeMs;
  let _0x3cd59d = textTransportTimeMs;
  const _0x19eec4 = () => ({
    responseHeadersMs: Math.max(0, _0x373755 - textTransportTimeMs),
    responseBodyMs: Math.max(0, _0x3cd59d - _0x18fa2f),
    totalMs: Math.max(0, getTextTransportTimeMs() - textTransportTimeMs)
  });
  let response_347508;
  try {
    response_347508 = await sendGenerateTextRequest(_0x56d301, generationTimeoutMs, _0x4938d2?.signal);
    _0x373755 = getTextTransportTimeMs();
  } catch (error_3a589a) {
    throw parseNetworkError(textProviderId, error_3a589a, generationTimeoutMs);
  }
  let _0x403696 = "";
  if (!response_347508.ok) {
    _0x403696 = await response_347508.text().catch(() => "");
    if (shouldRetryWithoutTextStreaming(_0x56d301, response_347508.status, _0x403696)) {
      _0x56d301 = {
        ..._0x56d301,
        body: {
          ..._0x56d301.body,
          stream: false
        }
      };
      try {
        response_347508 = await sendGenerateTextRequest(_0x56d301, generationTimeoutMs, _0x4938d2?.signal);
        _0x373755 = getTextTransportTimeMs();
      } catch (error_505f6d) {
        throw parseNetworkError(textProviderId, error_505f6d, generationTimeoutMs);
      }
      _0x403696 = response_347508.ok ? "" : await response_347508.text().catch(() => "");
    }
    if (shouldFallbackTextStructuredOutput(_0x56d301.structuredOutput, response_347508.status)) {
      const _0x3f1030 = _0x56d301.body?.stream === true ? _0x4938d2?.onText : null;
      _0xe76e68 = {
        mode: "prompt",
        status: Number(response_347508.status) || 0
      };
      _0x56d301 = enableTextRequestStreaming(await buildGenerateTextRequest({
        ..._0x4938d2,
        structuredOutput: null
      }), _0x3f1030);
      try {
        response_347508 = await sendGenerateTextRequest(_0x56d301, generationTimeoutMs, _0x4938d2?.signal);
        _0x373755 = getTextTransportTimeMs();
      } catch (error_2b1bc6) {
        throw parseNetworkError(textProviderId, error_2b1bc6, generationTimeoutMs);
      }
      _0x403696 = response_347508.ok ? "" : await response_347508.text().catch(() => "");
    }
  }
  if (!response_347508.ok) {
    let _0x2be34c;
    try {
      _0x2be34c = JSON.parse(_0x403696);
    } catch {
      _0x2be34c = {
        error: _0x403696
      };
    }
    throw parseError(textProviderId, _0x2be34c, response_347508.status);
  }
  _0x18fa2f = getTextTransportTimeMs();
  if ((_0x56d301.body?.stream === true || typeof _0x4938d2?.onText === "function") && /text\/event-stream/i.test(response_347508.headers.get("content-type") || "")) {
    const textEventStream = await readTextEventStream(response_347508, {
      onText: _0x4938d2.onText,
      signal: _0x4938d2.signal,
      timeoutMs: generationTimeoutMs === null ? null : generationTimeoutMs - (_0x18fa2f - textTransportTimeMs)
    });
    _0x3cd59d = getTextTransportTimeMs();
    return {
      ...createGeneratedTextResult(textEventStream.text, _0xe76e68, _0x19eec4(), textEventStream.finishReason),
      ...extractTextResponseMetadata(textEventStream.finalResponse, _0x56d301)
    };
  }
  const _0x15166b = await response_347508.text();
  _0x3cd59d = getTextTransportTimeMs();
  if (isRunningHubTextModel(textProviderId, _0x4938d2.model)) {
    const runningHubResponseData = parseRunningHubResponseData(_0x15166b);
    const _0x2ebc7c = Number(runningHubResponseData?.code);
    if (Number.isFinite(_0x2ebc7c) && _0x2ebc7c !== 0) {
      throw new Error(getRunningHubTextErrorMessage(runningHubResponseData, "文本任务创建失败"));
    }
    const textContent = extractTextContent(runningHubResponseData, _0x56d301.responseMapping);
    if (textContent) {
      return createGeneratedTextResult(textContent, _0xe76e68, _0x19eec4(), getGeneratedTextFinishReason(runningHubResponseData));
    }
    let _0x377230 = runningHubResponseData;
    const _0x38d79b = String(runningHubResponseData?.status || runningHubResponseData?.data?.status || "").toUpperCase();
    const _0x1ef78b = isChatCompletionResponse(runningHubResponseData) ? "" : getRunningHubTaskId(runningHubResponseData);
    if (["RUNNING", "PENDING", "QUEUED", "SUBMITTED"].includes(_0x38d79b) || _0x1ef78b && !["SUCCESS", "SUCCEEDED", "COMPLETED"].includes(_0x38d79b)) {
      if (!_0x1ef78b) {
        throw new Error("RunningHUB 文本任务创建成功但未返回 taskId");
      }
      _0x377230 = await pollRunningHubTextTask(_0x1ef78b, _0x56d301.body.apiKey, textProviderId, resolveRunningHubModelApiProfileId(resolveTextExecution(_0x4938d2, _0x4938d2.model)?.modelManifest?.modelId || _0x4938d2.model, _0x4938d2?.providerProfileId), generationTimeoutMs, _0x4938d2?.signal);
    } else if (["FAILED", "FAIL", "ERROR", "CANCELLED", "CANCELED"].includes(_0x38d79b)) {
      throw new Error(getRunningHubTextErrorMessage(runningHubResponseData, "文本任务创建失败"));
    }
    const textContent2 = extractTextContent(_0x377230, _0x56d301.responseMapping);
    if (!textContent2) {
      throw new ApiError({
        type: "PARSE_ERROR",
        provider: textProviderId,
        message: "RunningHUB 未返回文本内容",
        raw: _0x377230,
        retryable: false
      });
    }
    return createGeneratedTextResult(textContent2, _0xe76e68, _0x19eec4(), getGeneratedTextFinishReason(_0x377230));
  }
  const textResponse = parseTextResponse(_0x15166b, response_347508.status);
  if (textResponse?.error) {
    throw parseError(textProviderId, textResponse, response_347508.status);
  }
  const textContent = extractTextContent(textResponse, _0x56d301.responseMapping);
  if (!textContent) {
    throw new ApiError({
      type: "PARSE_ERROR",
      provider: textProviderId,
      message: "服务端未返回文本内容",
      raw: textResponse,
      retryable: false
    });
  }
  return {
    ...createGeneratedTextResult(textContent, _0xe76e68, _0x19eec4(), getGeneratedTextFinishReason(textResponse)),
    ...extractTextResponseMetadata(textResponse, _0x56d301)
  };
}
