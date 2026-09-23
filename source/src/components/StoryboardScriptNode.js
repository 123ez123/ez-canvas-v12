import AppStoreDefault from "../core/stores/appStore.js";
import NodeRuntimeRegistryDefault from "../core/nodeRuntimeRegistry.js";
import { submitTask } from "../core/generationTaskRuntime.js";
import { resolveGenerationButtonMode } from "../core/generationTaskUiState.js";
import { buildCanonicalStoryboardScriptJson, createDefaultStoryboardScriptState, getStoryboardScriptDisplayColumns, getStoryboardScriptDefaultName, normalizeStoryboardScriptSelectedRowIndexes, normalizeStoryboardScriptMediaMode, normalizeStoryboardScriptViewMode, resolveStoryboardScriptResizeMinSize, serializeCanonicalStoryboardScriptJson, serializeStoryboardScriptRowsToCsv, STORYBOARD_SCRIPT_COLUMNS, STORYBOARD_SCRIPT_TABLE_EXPORT_MIME, STORYBOARD_SCRIPT_TEXT_MODEL, STORYBOARD_SCRIPT_TEXT_PROVIDER } from "../core/storyboardScriptFactory.js";
import { generateId } from "../core/math.js";
import { assertVideoAnalysisModel, getVideoAnalysisModelIds } from "../manifests/textVideoUnderstanding.js";
import { buildStoryboardScriptImageSystemPrompt, buildStoryboardScriptImagePrompt, buildStoryboardScriptPrompt, buildStoryboardScriptTextOnlySystemPrompt, buildStoryboardScriptTextOnlyPrompt, buildStoryboardScriptVideoSystemPrompt, buildStoryboardScriptVideoPrompt, extractRequestedStoryboardShotCount, normalizeStoryboardScriptGenerationResult, STORYBOARD_SCRIPT_GENERATION_SCHEMA_VERSION } from "../core/storyboardScriptGeneration.js";
import { getModelManifest, resolveModelManifest, sanitizeModelUiSchemaParams } from "../manifests/index.js";
import { activateMenuKeyboard } from "../modules/floatingMenuKeyboard.js";
import { getPromptAssetInputRefsFromNode, insertPresetPromptIntoEditor, previewPresetPromptInEditor, _rehydratePromptPills, resolvePresetPromptTextWithTextRefs, resolvePromptTextWithTextRefs, shouldUsePromptPreviewForPreset } from "../modules/nodePromptShared.js";
import { resolveEffectiveInputKind } from "../modules/modelInputPolicy.js";
import { commit } from "../modules/history.js";
import { resetGenerateButtonIdleUi, setGenerateButtonLoadingUi } from "../modules/previewGenerateButtonUi.js";
import { getNanoBananaSelectionFromModel } from "../modules/nanoBananaModeRules.js";
import { getAIGenerationDefaultSizeByType } from "../services/fileService.js";
import { resolveGenerationInputImageUrl } from "../services/imageReferenceUrlService.js";
import { resolveCanvasVideoUrl } from "../services/canvasMediaLocalService.js";
import { saveTextDownload } from "../services/downloadSaveService.js";
import { sanitizePromptHtml } from "../utils/dom.js";
import { localPathToUrl } from "../utils/localMediaPath.js";
import { generateText } from "../../api/aiTextApi.js";
import { extractStoryboardVideoFramesFromServer, STORYBOARD_VIDEO_FRAME_LIMIT } from "../../api/storyboardVideoFrameApi.js";
import { getDisplayModelName } from "../modules/providers.js";
import { createBatchSpawnLayoutNearNode } from "../modules/nodeSpawn.js";
import { DEFAULT_IMAGE_NODE_MODEL, DEFAULT_IMAGE_NODE_PROVIDER } from "./aigenImage/defaults.js";
import { bindImageModelMenuSubmenu, buildImageModelMenuHTML, renderImageModelTriggerIconHTML, resolveApimartImageMenuSelection, resolveGrsaiImageMenuSelection, resolveRunningHubModelImageMenuSelection, resolveRunningHubWorkflowImageMenuSelection, resolveVolcengineImageMenuSelection, setImageModelTriggerIcon } from "./aigenImage/uiModuleModelHelpers.js";
import { buildImageDisplayRatioResizePatch } from "./shared/generationDisplayPolicy.js";
import { bindDreaminaImageMenu, normalizeDreaminaImageModel } from "./aigenImage/dreaminaModelMenuHelper.js";
import { bindModelUiSchemaControls, buildModelUiSchemaDefaultParams, hasVisibleModelUiSchema, renderModelUiSchemaControls, syncModelUiSchemaControls } from "./aigenImage/uiSchemaRenderer.js";
import { buildTextModelSmallIconHTML } from "./aigenText/apimartTextModelMenu.js";
import { createNodeResizeHandle } from "./aigenText/nodeResizeUi.js";
import { _renderSharedRefBar } from "./AIGenTextNode.js";
import { closeNodeFooterMenus } from "./shared/nodeFooterControls.js";
import { ADVANCED_SETTINGS_TUNE_ICON_MARKUP } from "./sharedIconMarkup.js";
import { buildSharedPromptPanel } from "./sharedPromptPanel.js";
import { t } from "../i18n/index.js";
const CARD_FIELDS = Object.freeze(["景别", "场景", "画面描述", "角色", "角色描述", "角色动作", "情绪", "角色图", "参考", "图片提示词", "视频提示词", "对白", "音效"]);
const CARD_FIELD_KEYS = new Set(CARD_FIELDS);
const NARROW_TABLE_COLUMNS = new Set(["镜号", "时长"]);
const COMPACT_TABLE_COLUMNS = new Set(["景别", "场景", "情绪"]);
const WIDE_TABLE_COLUMNS = new Set(["画面描述", "角色描述", "图片提示词", "视频提示词"]);
const STORYBOARD_SCRIPT_TEXT_REQUEST_TIMEOUT_MS = 1000000;
const STORYBOARD_TOOLBAR_GENERATE_ICON_HTML = "<svg viewBox=\"0 0 24 24\" fill=\"none\" stroke=\"currentColor\" stroke-width=\"2\" width=\"16\" height=\"16\"><rect x=\"3\" y=\"4\" width=\"18\" height=\"16\" rx=\"2\"/><path d=\"M8 4v16\"/><path d=\"M3 9h18\"/><path d=\"M3 14h18\"/><path d=\"M13 17l2 2 4-4\"/></svg>";
const STORYBOARD_TOOLBAR_FULLSCREEN_ICON_HTML = "<svg viewBox=\"0 0 24 24\" fill=\"none\" stroke=\"currentColor\" stroke-width=\"2\" width=\"16\" height=\"16\"><path d=\"M8 3H5a2 2 0 0 0-2 2v3\"/><path d=\"M16 3h3a2 2 0 0 1 2 2v3\"/><path d=\"M21 16v3a2 2 0 0 1-2 2h-3\"/><path d=\"M8 21H5a2 2 0 0 1-2-2v-3\"/></svg>";
const STORYBOARD_TOOLBAR_DOWNLOAD_ICON_HTML = "<svg viewBox=\"0 0 24 24\" fill=\"none\" stroke=\"currentColor\" stroke-width=\"2\" width=\"16\" height=\"16\"><path d=\"M21 15v4a2 2 0 0 1-2 2H5a2 2 0 0 1-2-2v-4\"/><polyline points=\"7 10 12 15 17 10\"/><line x1=\"12\" y1=\"15\" x2=\"12\" y2=\"3\"/></svg>";
const STORYBOARD_QUEUE_ICON_HTML = "<svg width=\"16\" height=\"16\" viewBox=\"0 0 24 24\" fill=\"none\" stroke=\"currentColor\" stroke-width=\"2.4\" stroke-linecap=\"round\"><path d=\"M5 7h14\"/><path d=\"M5 12h14\"/><path d=\"M5 17h14\"/></svg>";
const STORYBOARD_COLUMN_I18N_KEYS = Object.freeze({
  镜号: "shotNo",
  时长: "duration",
  景别: "shotSize",
  场景: "scene",
  画面描述: "visualDescription",
  角色: "character",
  角色描述: "characterDescription",
  角色动作: "characterAction",
  情绪: "emotion",
  角色图: "characterImage",
  参考: "reference",
  图片提示词: "imagePrompt",
  视频提示词: "videoPrompt",
  对白: "dialogue",
  音效: "soundEffect"
});
const STORYBOARD_IMAGE_BATCH_PADDING = 30;
const STORYBOARD_IMAGE_BATCH_TITLE_HEIGHT = 20;
function storyboardScriptText(_0x34a1bb, _0x80f2db = {}) {
  return t("storyboardScript." + _0x34a1bb, _0x80f2db);
}
function getStoryboardColumnLabel(_0x421aef, _0x5735f6 = "") {
  const _0x354ee9 = STORYBOARD_COLUMN_I18N_KEYS[String(_0x421aef || "")];
  if (!_0x354ee9) {
    return String(_0x5735f6 || _0x421aef || "");
  }
  return storyboardScriptText("columns." + _0x354ee9);
}
const getStateSnapshot = () => typeof AppStoreDefault.getStateRaw === "function" ? AppStoreDefault.getStateRaw() : AppStoreDefault.getState();
function getSelectedRowIndexes(_0x5b7e13) {
  return normalizeStoryboardScriptSelectedRowIndexes(_0x5b7e13?.selectedRowIndexes, Array.isArray(_0x5b7e13?.rows) ? _0x5b7e13.rows.length : 0);
}
function resolveStoryboardColumnDensity(_0xc39ba0) {
  const _0x443cf3 = String(_0xc39ba0 || "");
  if (NARROW_TABLE_COLUMNS.has(_0x443cf3)) {
    return "narrow";
  }
  if (COMPACT_TABLE_COLUMNS.has(_0x443cf3)) {
    return "compact";
  }
  if (WIDE_TABLE_COLUMNS.has(_0x443cf3)) {
    return "wide";
  }
  return "normal";
}
function getStoryboardColumnsForMediaMode(_0x173348, _0x17cf8a = []) {
  return getStoryboardScriptDisplayColumns({
    mediaMode: _0x173348,
    rows: _0x17cf8a
  });
}
function getStoryboardCardFieldsForMediaMode(_0x4ea209, _0x39c257 = []) {
  return getStoryboardScriptDisplayColumns({
    mediaMode: _0x4ea209,
    rows: _0x39c257
  }).map(_0x9a5018 => _0x9a5018.key).filter(_0x483917 => CARD_FIELD_KEYS.has(_0x483917));
}
function formatCellValue(_0x4fd6ff) {
  if (_0x4fd6ff == null) {
    return "";
  }
  if (typeof _0x4fd6ff === "string") {
    return _0x4fd6ff;
  }
  if (typeof _0x4fd6ff === "number" || typeof _0x4fd6ff === "boolean") {
    return String(_0x4fd6ff);
  }
  try {
    return JSON.stringify(_0x4fd6ff);
  } catch {
    return String(_0x4fd6ff);
  }
}
const STORYBOARD_IMAGE_PLACEHOLDER_PATTERN = /@图片\d+/g;
function normalizeStoryboardImagePlaceholder(_0x5cda90) {
  return String(_0x5cda90 || "").trim().replace(/\s+/g, "");
}
function extractStoryboardImagePlaceholders(_0x4e4b4f) {
  return String(_0x4e4b4f || "").match(STORYBOARD_IMAGE_PLACEHOLDER_PATTERN) || [];
}
function extractGeneratedText(_0x385ef5) {
  if (typeof _0x385ef5 === "string") {
    return _0x385ef5;
  }
  return String(_0x385ef5?.text || _0x385ef5?.outputText || _0x385ef5?.output || _0x385ef5?.content || _0x385ef5?.message || "");
}
function getStoryboardImagePlaceholder(_0x339d7f) {
  return "@图片" + Math.max(1, Math.trunc(Number(_0x339d7f) || 1));
}
function getStoryboardVideoPlaceholder(_0x29ea43) {
  return "@视频" + Math.max(1, Math.trunc(Number(_0x29ea43) || 1));
}
function buildStoryboardImageRefMap(_0x405d5d = []) {
  const _0x3155ae = Array.isArray(_0x405d5d) ? _0x405d5d : [];
  const map = new Map();
  _0x3155ae.forEach((_0x55aea0, _0x5ebed2) => {
    const storyboardImagePlaceholder = normalizeStoryboardImagePlaceholder(_0x55aea0?.label) || getStoryboardImagePlaceholder(_0x5ebed2 + 1);
    const _0x589016 = String(_0x55aea0?.url || "").trim();
    if (!storyboardImagePlaceholder || !_0x589016) {
      return;
    }
    map.set(storyboardImagePlaceholder, {
      ..._0x55aea0,
      label: storyboardImagePlaceholder,
      url: _0x589016
    });
  });
  return map;
}
function mergeStoryboardImageRefs(..._0x3d10c5) {
  const _0x3d0730 = [];
  const set = new Set();
  _0x3d10c5.flat().forEach(_0xcc7ca8 => {
    const storyboardImagePlaceholder = normalizeStoryboardImagePlaceholder(_0xcc7ca8?.label);
    const _0xcd1938 = String(_0xcc7ca8?.url || "").trim();
    if (!storyboardImagePlaceholder || !_0xcd1938 || set.has(storyboardImagePlaceholder)) {
      return;
    }
    set.add(storyboardImagePlaceholder);
    _0x3d0730.push({
      ..._0xcc7ca8,
      label: storyboardImagePlaceholder,
      url: _0xcd1938,
      type: "image"
    });
  });
  return _0x3d0730;
}
function pickStoryboardIndexedItem(_0x59ad08, _0x58df94) {
  if (!Array.isArray(_0x59ad08) || _0x59ad08.length === 0) {
    return null;
  }
  const _0x2566d0 = Number.isFinite(Number(_0x58df94)) ? Math.max(0, Math.trunc(Number(_0x58df94))) : 0;
  return _0x59ad08[Math.min(_0x2566d0, _0x59ad08.length - 1)] || null;
}
function toStoryboardUsableMediaUrl(_0x3217e6) {
  const _0x53345a = String(_0x3217e6 || "").trim();
  if (!_0x53345a) {
    return "";
  }
  if (/^(?:https?:|blob:|data:|\/)/i.test(_0x53345a)) {
    return _0x53345a;
  }
  return localPathToUrl(_0x53345a) || "";
}
function resolveStoryboardVideoRefUrl(_0x32f378 = {}) {
  const storyboardIndexedItem = pickStoryboardIndexedItem(_0x32f378?.videos, _0x32f378?.mainVideoIndex);
  const _0x469015 = [resolveCanvasVideoUrl(storyboardIndexedItem), resolveCanvasVideoUrl(_0x32f378), storyboardIndexedItem?.videoUrl, storyboardIndexedItem?.url, storyboardIndexedItem?.src, storyboardIndexedItem?.localPath, _0x32f378?.videoUrl, _0x32f378?.url, _0x32f378?.src, _0x32f378?.localPath];
  return _0x469015.map(_0x487ae7 => toStoryboardUsableMediaUrl(_0x487ae7)).find(Boolean) || "";
}
function createStoryboardRoleImagePreview(_0x9ad517, _0x42efba = new Map()) {
  const storyboardImagePlaceholders = extractStoryboardImagePlaceholders(_0x9ad517);
  const _0x190e9e = storyboardImagePlaceholders.map(_0x1f9c3f => _0x42efba.get(normalizeStoryboardImagePlaceholder(_0x1f9c3f))).filter(_0x479fe3 => _0x479fe3?.url);
  if (_0x190e9e.length === 0) {
    return null;
  }
  const element = document.createElement("span");
  element.className = "storyboard-script-role-images";
  _0x190e9e.slice(0, 3).forEach(_0x2728cb => {
    const element2 = document.createElement("img");
    element2.className = "storyboard-script-role-image-thumb";
    element2.src = _0x2728cb.url;
    element2.alt = _0x2728cb.label || getStoryboardColumnLabel("角色图");
    element2.loading = "lazy";
    element2.draggable = false;
    element2.title = _0x2728cb.label || "";
    element.appendChild(element2);
  });
  if (_0x190e9e.length > 3) {
    const element2 = document.createElement("span");
    element2.className = "storyboard-script-role-image-more";
    element2.textContent = "+" + (_0x190e9e.length - 3);
    element.appendChild(element2);
  }
  return element;
}
function appendStoryboardCellDisplay(element_1ec956, _0x4f6765, _0x478565, _0x1ff5e7 = new Map()) {
  const cellValue = formatCellValue(_0x478565);
  element_1ec956.dataset.storyboardRawValue = cellValue;
  element_1ec956.replaceChildren();
  element_1ec956.classList.remove("storyboard-script-image-cell");
  if (_0x4f6765 === "角色图" || _0x4f6765 === "参考") {
    const storyboardRoleImagePreview = createStoryboardRoleImagePreview(cellValue, _0x1ff5e7);
    if (storyboardRoleImagePreview) {
      element_1ec956.classList.add("storyboard-script-image-cell");
      element_1ec956.appendChild(storyboardRoleImagePreview);
      return;
    }
  }
  element_1ec956.textContent = cellValue;
}
function buildStoryboardBodyRenderSignature(_0xc62e7, _0x8c47c6 = []) {
  const _0x25a5f0 = mergeStoryboardImageRefs(_0x8c47c6, _0xc62e7?.referenceImageRefs).map(_0x2ebdcb => ({
    label: normalizeStoryboardImagePlaceholder(_0x2ebdcb?.label),
    url: String(_0x2ebdcb?.url || "").trim()
  }));
  try {
    return JSON.stringify({
      viewMode: normalizeStoryboardScriptViewMode(_0xc62e7?.viewMode),
      mediaMode: normalizeStoryboardScriptMediaMode(_0xc62e7?.mediaMode),
      selectionMode: _0xc62e7?.selectionMode === true,
      rows: Array.isArray(_0xc62e7?.rows) ? _0xc62e7.rows : [],
      refs: _0x25a5f0
    });
  } catch {
    return "" + Date.now();
  }
}
function collectDirectStoryboardImageRefs(_0x1e24b3 = [], _0x1641a0 = {}) {
  const _0x5eb8ac = [];
  for (const _0x2f5b94 of Array.isArray(_0x1e24b3) ? _0x1e24b3 : []) {
    const _0x28b99d = _0x1641a0?.[_0x2f5b94?.sourceId];
    if (!_0x28b99d) {
      continue;
    }
    if (resolveEffectiveInputKind(_0x28b99d, _0x2f5b94) !== "image") {
      continue;
    }
    const generationInputImageUrl = resolveGenerationInputImageUrl(_0x28b99d);
    if (!generationInputImageUrl) {
      continue;
    }
    _0x5eb8ac.push({
      label: getStoryboardImagePlaceholder(_0x5eb8ac.length + 1),
      url: generationInputImageUrl,
      type: "image",
      sourceId: String(_0x2f5b94?.sourceId || ""),
      source: "node"
    });
  }
  return _0x5eb8ac;
}
function collectDirectStoryboardVideoRefs(_0x3608d9 = [], _0x330abf = {}) {
  const _0x535bf0 = [];
  for (const _0x1389ac of Array.isArray(_0x3608d9) ? _0x3608d9 : []) {
    const _0x516d9a = _0x330abf?.[_0x1389ac?.sourceId];
    if (!_0x516d9a) {
      continue;
    }
    if (resolveEffectiveInputKind(_0x516d9a, _0x1389ac) !== "video") {
      continue;
    }
    const storyboardVideoRefUrl = resolveStoryboardVideoRefUrl(_0x516d9a);
    if (!storyboardVideoRefUrl) {
      continue;
    }
    _0x535bf0.push({
      label: getStoryboardVideoPlaceholder(_0x535bf0.length + 1),
      url: storyboardVideoRefUrl,
      type: "video",
      sourceId: String(_0x1389ac?.sourceId || ""),
      source: "node"
    });
  }
  return _0x535bf0;
}
function normalizeStoryboardImageInputRefs({
  directImageRefs = [],
  promptAssetRefs = [],
  hiddenAssetRefs = []
} = {}) {
  const _0x27efcc = [];
  const _0x1232c1 = (_0x20368f, _0x32adf4 = "") => {
    const _0x5a3d27 = String(_0x20368f?.url || "").trim();
    if (!_0x5a3d27) {
      return;
    }
    const storyboardImagePlaceholder = String(_0x20368f?.placeholder || _0x20368f?.label || _0x32adf4 || "").trim() || getStoryboardImagePlaceholder(_0x27efcc.length + 1);
    _0x27efcc.push({
      ..._0x20368f,
      label: storyboardImagePlaceholder,
      url: _0x5a3d27,
      type: "image"
    });
  };
  directImageRefs.forEach(_0xc94a06 => _0x1232c1(_0xc94a06, _0xc94a06?.label));
  promptAssetRefs.filter(_0x37b152 => _0x37b152?.type === "image").forEach(_0x10475f => _0x1232c1({
    ..._0x10475f,
    label: ""
  }, _0x10475f?.placeholder));
  hiddenAssetRefs.filter(_0x449ae3 => _0x449ae3?.type === "image").forEach(_0x56b91d => {
    _0x1232c1({
      ..._0x56b91d,
      label: ""
    }, getStoryboardImagePlaceholder(_0x27efcc.length + 1));
  });
  return _0x27efcc.map((_0x20e080, _0x112a5d) => ({
    ..._0x20e080,
    label: _0x20e080.label || getStoryboardImagePlaceholder(_0x112a5d + 1)
  }));
}
function normalizeStoryboardVideoInputRefs({
  directVideoRefs = [],
  promptAssetRefs = [],
  hiddenAssetRefs = []
} = {}) {
  const _0x377fd1 = [];
  const _0x48a3e3 = (_0x46d156, _0x22bfb9 = "") => {
    const _0x136ec0 = String(_0x46d156?.url || "").trim();
    if (!_0x136ec0) {
      return;
    }
    const storyboardVideoPlaceholder = String(_0x46d156?.placeholder || _0x46d156?.label || _0x22bfb9 || "").trim() || getStoryboardVideoPlaceholder(_0x377fd1.length + 1);
    _0x377fd1.push({
      ..._0x46d156,
      label: storyboardVideoPlaceholder,
      url: _0x136ec0,
      type: "video"
    });
  };
  directVideoRefs.forEach(_0x267547 => _0x48a3e3(_0x267547, _0x267547?.label));
  promptAssetRefs.filter(_0x32220b => _0x32220b?.type === "video").forEach(_0x40107e => _0x48a3e3({
    ..._0x40107e,
    label: ""
  }, _0x40107e?.placeholder));
  hiddenAssetRefs.filter(_0x305f4a => _0x305f4a?.type === "video").forEach(_0x3128a4 => {
    _0x48a3e3({
      ..._0x3128a4,
      label: ""
    }, getStoryboardVideoPlaceholder(_0x377fd1.length + 1));
  });
  return _0x377fd1.map((_0x5ed247, _0x268177) => ({
    ..._0x5ed247,
    label: _0x5ed247.label || getStoryboardVideoPlaceholder(_0x268177 + 1)
  }));
}
function buildStoryboardReferenceSummary({
  imageLabels = [],
  videoLabels = []
} = {}) {
  const _0x4e3d2d = [];
  if (Array.isArray(imageLabels) && imageLabels.length > 0) {
    _0x4e3d2d.push("参考图片：" + imageLabels.join("、"));
  }
  if (Array.isArray(videoLabels) && videoLabels.length > 0) {
    _0x4e3d2d.push("参考视频：" + videoLabels.join("、"));
  }
  return _0x4e3d2d.join("\n");
}
function formatStoryboardVideoTime(_0x31448d) {
  const _0x58e4a8 = Math.max(0, Number(_0x31448d) || 0);
  const _0x240532 = Math.floor(_0x58e4a8);
  const _0x3394a5 = Math.floor(_0x240532 / 60);
  const _0x38fc24 = _0x240532 % 60;
  const _0x1360d2 = Math.round((_0x58e4a8 - _0x240532) * 10);
  return String(_0x3394a5).padStart(2, "0") + ":" + String(_0x38fc24).padStart(2, "0") + "." + _0x1360d2;
}
function formatStoryboardVideoTimeRange(_0x50b861 = {}) {
  const storyboardVideoTime = formatStoryboardVideoTime(_0x50b861.start);
  const storyboardVideoTime2 = formatStoryboardVideoTime(Number(_0x50b861.end) > Number(_0x50b861.start) ? _0x50b861.end : _0x50b861.captureTime);
  return storyboardVideoTime + "-" + storyboardVideoTime2;
}
function buildStoryboardVideoFrameReferenceSummary(_0x5ed347 = []) {
  const _0xf67bc2 = Array.isArray(_0x5ed347) ? _0x5ed347 : [];
  if (_0xf67bc2.length === 0) {
    return "";
  }
  return _0xf67bc2.map(_0x317e17 => {
    const storyboardImagePlaceholder = normalizeStoryboardImagePlaceholder(_0x317e17?.label);
    const _0x537abc = String(_0x317e17?.videoLabel || "@视频1").trim();
    const _0x2f359a = String(_0x317e17?.timeRange || "").trim();
    const _0x34ae5b = _0x317e17?.sentAsImage === false ? "（仅提供时间码，画面请结合原视频判断）" : "";
    return storyboardImagePlaceholder + "：来自 " + _0x537abc + (_0x2f359a ? " " + _0x2f359a : "") + _0x34ae5b;
  }).filter(Boolean).join("\n");
}
function getStoryboardModelImageInputLimit(_0x431591, _0x359ece) {
  const modelManifest = getModelManifest(_0x431591, _0x359ece);
  const _0x6df1c8 = Number(modelManifest?.inputSlots?.maxByKind?.image);
  if (Number.isFinite(_0x6df1c8) && _0x6df1c8 > 0) {
    return Math.trunc(_0x6df1c8);
  } else {
    return STORYBOARD_VIDEO_FRAME_LIMIT;
  }
}
function chunkStoryboardFrameRefs(_0x5c6be2 = [], _0x819623 = STORYBOARD_VIDEO_FRAME_LIMIT) {
  const _0x5807bc = Array.isArray(_0x5c6be2) ? _0x5c6be2 : [];
  const _0x49fa38 = Math.max(1, Math.trunc(Number(_0x819623) || 1));
  const _0x54bd59 = [];
  for (let _0x4c9f22 = 0; _0x4c9f22 < _0x5807bc.length; _0x4c9f22 += _0x49fa38) {
    _0x54bd59.push(_0x5807bc.slice(_0x4c9f22, _0x4c9f22 + _0x49fa38));
  }
  return _0x54bd59;
}
function buildCombinedStoryboardBatchJson({
  rows = [],
  title = getStoryboardScriptDefaultName()
} = {}) {
  const _0x356fe5 = (Array.isArray(rows) ? rows : []).map((_0x233d75, _0x38444c) => ({
    ..._0x233d75,
    镜号: String(_0x38444c + 1)
  }));
  return JSON.stringify({
    schemaVersion: STORYBOARD_SCRIPT_GENERATION_SCHEMA_VERSION,
    type: "storyboard-script",
    sourceMode: "video",
    title: String(title || getStoryboardScriptDefaultName()).trim() || getStoryboardScriptDefaultName(),
    detectedIntent: {
      shotCount: _0x356fe5.length,
      language: "zh-CN"
    },
    rows: _0x356fe5
  }, null, 2);
}
async function runStoryboardScriptGenerationPayload(_0x1ed7bd) {
  assertVideoAnalysisModel(_0x1ed7bd.model);
  const _0x333021 = Array.isArray(_0x1ed7bd?.videoFrameBatches) ? _0x1ed7bd.videoFrameBatches.filter(_0x58c605 => Array.isArray(_0x58c605) && _0x58c605.length > 0) : [];
  if (_0x1ed7bd?.sourceMode !== "video" || _0x333021.length <= 1) {
    return generateText(_0x1ed7bd);
  }
  const _0x103a6b = [];
  let _0x31a9fd = "";
  for (const _0x2bbf2c of _0x333021) {
    const _0x587055 = _0x2bbf2c.map(_0x5b1de0 => _0x5b1de0.url).filter(Boolean);
    const storyboardScriptVideoPrompt = buildStoryboardScriptVideoPrompt(_0x1ed7bd.rawPromptText || "", {
      videoCount: Array.isArray(_0x1ed7bd.inputVideoUrls) ? _0x1ed7bd.inputVideoUrls.length : 0,
      videoLabels: _0x1ed7bd.videoLabels,
      videoFrameSummary: buildStoryboardVideoFrameReferenceSummary(_0x2bbf2c.map(_0x3d768e => ({
        ..._0x3d768e,
        sentAsImage: true
      })))
    });
    const text = await generateText({
      ..._0x1ed7bd,
      prompt: storyboardScriptVideoPrompt,
      inputImageUrls: _0x587055,
      inputUrls: [..._0x587055, ...(_0x1ed7bd.inputVideoUrls || [])]
    });
    const storyboardScriptGenerationResult = normalizeStoryboardScriptGenerationResult(extractGeneratedText(text).trim(), {
      requireMarker: true,
      sourceMode: "video"
    });
    if (!storyboardScriptGenerationResult.ok) {
      throw new Error(storyboardScriptText("errors.invalidJsonTooManyFrames"));
    }
    if (!_0x31a9fd) {
      _0x31a9fd = storyboardScriptGenerationResult.title;
    }
    _0x103a6b.push(...storyboardScriptGenerationResult.rows);
  }
  return {
    text: buildCombinedStoryboardBatchJson({
      rows: _0x103a6b,
      title: _0x31a9fd || getStoryboardScriptDefaultName()
    })
  };
}
function resolveStoryboardScriptTextModel(_0xfbef30 = {}) {
  const _0x5d3e52 = String(_0xfbef30.storyboardScript?.model || _0xfbef30.model || STORYBOARD_SCRIPT_TEXT_MODEL).trim();
  return _0x5d3e52 || STORYBOARD_SCRIPT_TEXT_MODEL;
}
function resolveStoryboardScriptTextProvider(_0x2bc95c = {}) {
  const _0x3d65b2 = String(_0x2bc95c.storyboardScript?.provider || _0x2bc95c.provider || STORYBOARD_SCRIPT_TEXT_PROVIDER).trim();
  return _0x3d65b2 || STORYBOARD_SCRIPT_TEXT_PROVIDER;
}
function buildStoryboardScriptStatePatch({
  current: _0x1e9324,
  prompt: _0x542b5c,
  model: _0x435981,
  provider: _0x2a25a1,
  sourceMode = "",
  status: _0x593cd9,
  normalized = null,
  error = "",
  referenceImageRefs = null
}) {
  const rows = normalized?.rows ?? _0x1e9324.rows ?? [];
  const canonicalStoryboardScriptJson = buildCanonicalStoryboardScriptJson({
    ..._0x1e9324,
    ...(normalized || {}),
    rows: rows
  });
  return {
    ..._0x1e9324,
    version: 1,
    viewMode: _0x1e9324.viewMode || "list",
    prompt: _0x542b5c,
    model: _0x435981,
    provider: _0x2a25a1,
    sourceMode: normalized?.sourceMode || sourceMode || _0x1e9324.sourceMode || "text",
    isGenerating: _0x593cd9 === "running",
    jobStatus: _0x593cd9,
    jobError: error,
    rawJson: normalized?.rawJson ?? _0x1e9324.rawJson ?? "",
    canonicalJson: JSON.stringify(canonicalStoryboardScriptJson, null, 2),
    rows: rows,
    selectedRowIndexes: normalized ? [] : normalizeStoryboardScriptSelectedRowIndexes(_0x1e9324.selectedRowIndexes, rows.length),
    selectionMode: normalized ? false : _0x1e9324.selectionMode === true,
    title: canonicalStoryboardScriptJson.title,
    detectedIntent: canonicalStoryboardScriptJson.detectedIntent,
    referenceImageRefs: Array.isArray(referenceImageRefs) ? referenceImageRefs : Array.isArray(_0x1e9324.referenceImageRefs) ? _0x1e9324.referenceImageRefs : [],
    warnings: normalized?.warnings ?? _0x1e9324.warnings ?? [],
    updatedAt: Date.now()
  };
}
function createToolbarButton({
  action: _0x105dfb,
  label: _0x190783,
  tooltip: _0x1f98cc,
  iconHtml: _0xc90123,
  showLabel = false
}) {
  const element = document.createElement("button");
  element.type = "button";
  element.className = ["ftb-btn", showLabel ? "" : "icon-only", "act-" + _0x105dfb].filter(Boolean).join(" ");
  if (!showLabel) {
    element.dataset.tooltip = _0x1f98cc || _0x190783;
  }
  element.setAttribute("aria-label", _0x190783);
  element.innerHTML = showLabel ? _0xc90123 + "<span>" + _0x190783 + "</span>" : _0xc90123;
  return element;
}
function setToolbarButtonLabel(element_19d878, _0x3643c0) {
  if (!element_19d878) {
    return;
  }
  element_19d878.setAttribute("aria-label", _0x3643c0);
  const _0xacf49a = element_19d878.querySelector("span");
  if (_0xacf49a) {
    _0xacf49a.textContent = _0x3643c0;
    delete element_19d878.dataset.tooltip;
  } else {
    element_19d878.dataset.tooltip = _0x3643c0;
  }
}
function replaceModelTriggerIcon(_0xc86f2, _0x5ce330) {
  const firstElementChild2 = _0xc86f2?.firstElementChild;
  const _0x3e533c = String(_0x5ce330 || "").trim();
  if (!firstElementChild2 || !_0x3e533c) {
    return;
  }
  const storyboardModelIconHtml = _0xc86f2.dataset?.storyboardModelIconHtml || "";
  if (storyboardModelIconHtml === _0x3e533c) {
    return;
  }
  if (!storyboardModelIconHtml && String(firstElementChild2.outerHTML || "").trim() === _0x3e533c) {
    _0xc86f2.dataset.storyboardModelIconHtml = _0x3e533c;
    return;
  }
  const element = document.createElement("template");
  element.innerHTML = _0x3e533c;
  const firstElementChild = element.content.firstElementChild;
  if (!firstElementChild) {
    return;
  }
  _0xc86f2.dataset.storyboardModelIconHtml = _0x3e533c;
  firstElementChild2.replaceWith(firstElementChild);
}
function escapePromptTextForHtml(_0x16f6eb) {
  return String(_0x16f6eb || "").replace(/&/g, "&amp;").replace(/</g, "&lt;").replace(/>/g, "&gt;").replace(/"/g, "&quot;");
}
function getStoryboardRowImagePrompt(_0x1fc3ee) {
  if (!_0x1fc3ee || typeof _0x1fc3ee !== "object") {
    return "";
  }
  return formatCellValue(_0x1fc3ee.图片提示词 ?? _0x1fc3ee.imagePrompt ?? _0x1fc3ee.image_prompt ?? _0x1fc3ee.imagePromptText ?? "").trim();
}
function getStoryboardRowShotNo(_0xb4bd7b, _0x2ebe1b) {
  return formatCellValue(_0xb4bd7b?.镜号 ?? _0xb4bd7b?.shotNo ?? _0xb4bd7b?.shotNumber ?? _0x2ebe1b + 1).trim();
}
function clonePlainObject(_0x4cefcf) {
  if (!_0x4cefcf || typeof _0x4cefcf !== "object" || Array.isArray(_0x4cefcf)) {
    return null;
  }
  try {
    return JSON.parse(JSON.stringify(_0x4cefcf));
  } catch {
    return {
      ..._0x4cefcf
    };
  }
}
function getPlainObject(_0x37ddbf) {
  if (_0x37ddbf && typeof _0x37ddbf === "object" && !Array.isArray(_0x37ddbf)) {
    return {
      ..._0x37ddbf
    };
  } else {
    return {};
  }
}
function getImageNodeSizeForAspectRatio(_0x52ecaa) {
  const aIGenerationDefaultSizeByType = getAIGenerationDefaultSizeByType("ai-image");
  const imageDisplayRatioResizePatch = buildImageDisplayRatioResizePatch({
    nodeData: {
      x: 0,
      y: 0,
      width: aIGenerationDefaultSizeByType.width,
      height: aIGenerationDefaultSizeByType.height
    },
    ratioValue: _0x52ecaa,
    minSide: Math.min(aIGenerationDefaultSizeByType.width, aIGenerationDefaultSizeByType.height)
  });
  return {
    width: Number(imageDisplayRatioResizePatch.width) || aIGenerationDefaultSizeByType.width,
    height: Number(imageDisplayRatioResizePatch.height) || aIGenerationDefaultSizeByType.height
  };
}
function sanitizeExportFileName(_0x3617a4) {
  const _0x38567b = String(_0x3617a4 || "").trim().replace(/[\\/:*?"<>|]/g, "_").replace(/\s+/g, "_").slice(0, 80);
  return _0x38567b || getStoryboardScriptDefaultName();
}
function formatExportTimestamp(_0x3e6b4d = new Date()) {
  const _0x48a03f = _0x277d47 => String(_0x277d47).padStart(2, "0");
  return [_0x3e6b4d.getFullYear(), _0x48a03f(_0x3e6b4d.getMonth() + 1), _0x48a03f(_0x3e6b4d.getDate()), "-", _0x48a03f(_0x3e6b4d.getHours()), _0x48a03f(_0x3e6b4d.getMinutes()), _0x48a03f(_0x3e6b4d.getSeconds())].join("");
}
function focusStoryboardImageBatch(_0x2db2ad, _0xb828ce) {
  const _0x1cd6e1 = [_0x2db2ad, _0xb828ce].map(_0x511397 => String(_0x511397 || "").trim()).filter(Boolean);
  if (_0x1cd6e1.length === 0) {
    return;
  }
  AppStoreDefault.setSelectedNodes(_0x1cd6e1);
  const _0x2e23d6 = typeof window !== "undefined" ? window : null;
  try {
    if (typeof _0x2e23d6?.v2FocusOnNodes === "function") {
      _0x2e23d6.v2FocusOnNodes(_0x1cd6e1, 80, 800);
    } else if (typeof _0x2e23d6?.v2FocusOnNode === "function") {
      _0x2e23d6.v2FocusOnNode(_0x1cd6e1[_0x1cd6e1.length - 1], 80, 800);
    }
  } catch (error_56bd15) {
    console.warn("[StoryboardScriptNode] focus created image batch failed", error_56bd15);
  }
}
function createStoryboardScriptLoadingOverlay() {
  const element = document.createElement("div");
  element.className = "storyboard-script-loading-overlay";
  element.setAttribute("role", "status");
  element.setAttribute("aria-live", "polite");
  const element2 = document.createElement("div");
  element2.className = "storyboard-script-loading-spinner";
  element.appendChild(element2);
  const element3 = document.createElement("div");
  element3.className = "storyboard-script-loading-label";
  element3.textContent = storyboardScriptText("loading");
  element.appendChild(element3);
  const element4 = document.createElement("div");
  element4.className = "storyboard-script-loading-bar";
  const element5 = document.createElement("div");
  element5.className = "storyboard-script-loading-bar-fill";
  element4.appendChild(element5);
  element.appendChild(element4);
  return element;
}
function waitForStoryboardLoadingPaint() {
  const _0x19e69f = typeof window !== "undefined" ? window : null;
  if (!_0x19e69f) {
    return Promise.resolve();
  }
  return new Promise(_0x3e058f => {
    const _0x1ed40f = () => _0x3e058f();
    if (typeof _0x19e69f.requestAnimationFrame === "function") {
      _0x19e69f.requestAnimationFrame(() => {
        if (typeof _0x19e69f.setTimeout === "function") {
          _0x19e69f.setTimeout(_0x1ed40f, 0);
        } else {
          _0x1ed40f();
        }
      });
      return;
    }
    if (typeof _0x19e69f.setTimeout === "function") {
      _0x19e69f.setTimeout(_0x1ed40f, 0);
      return;
    }
    _0x1ed40f();
  });
}
function createSvgIcon() {
  const _0x493551 = "http://www.w3.org/2000/svg";
  const elementNS = document.createElementNS(_0x493551, "svg");
  elementNS.setAttribute("width", "16");
  elementNS.setAttribute("height", "16");
  elementNS.setAttribute("viewBox", "0 0 24 24");
  elementNS.setAttribute("fill", "none");
  elementNS.setAttribute("stroke", "currentColor");
  elementNS.setAttribute("stroke-width", "2");
  const elementNS2 = document.createElementNS(_0x493551, "rect");
  elementNS2.setAttribute("x", "3");
  elementNS2.setAttribute("y", "4");
  elementNS2.setAttribute("width", "18");
  elementNS2.setAttribute("height", "16");
  elementNS2.setAttribute("rx", "2");
  elementNS.appendChild(elementNS2);
  ["9", "14"].forEach(_0x29a367 => {
    const elementNS3 = document.createElementNS(_0x493551, "line");
    elementNS3.setAttribute("x1", "3");
    elementNS3.setAttribute("y1", _0x29a367);
    elementNS3.setAttribute("x2", "21");
    elementNS3.setAttribute("y2", _0x29a367);
    elementNS.appendChild(elementNS3);
  });
  const elementNS3 = document.createElementNS(_0x493551, "line");
  elementNS3.setAttribute("x1", "8");
  elementNS3.setAttribute("y1", "4");
  elementNS3.setAttribute("x2", "8");
  elementNS3.setAttribute("y2", "20");
  elementNS.appendChild(elementNS3);
  return elementNS;
}
export class StoryboardScriptNode {
  constructor(_0x5946b9) {
    this._data = _0x5946b9 || {};
    this.nodeId = this._data.id;
    this.refBarEl = null;
    this.promptEl = null;
    this._promptPanelEl = null;
    this.btnEl = null;
    this._toolbarGenerateBtn = null;
    this._toolbarFullscreenBtn = null;
    this._toolbarDownloadBtn = null;
    this._queueBtn = null;
    this._imageModeBtn = null;
    this._videoModeBtn = null;
    this._selectionCountEl = null;
    this._onDocumentPointerDown = null;
    this._onModelTriggerClickCapture = null;
    this._storyboardImageModelMenu = null;
    this._storyboardImageModelMenuBound = false;
    this._storyboardImageSchemaCleanup = null;
    this._storyboardImageSchemaModel = "";
    this._storyboardImageSchemaSelectionMode = null;
    this.rhAdvPanelEl = null;
    this.rhAdvWrap = null;
    this.uiSchemaModeSlot = null;
    this.uiSchemaResolutionSlot = null;
    this.uiSchemaInstanceSlot = null;
    this.uiSchemaBatchSlot = null;
    this._isGeneratingScript = false;
    this._isPromptGenerateLoadingPrimed = false;
    this._activeCellEdit = null;
    this._storyboardViewScrollByKey = new Map();
    this._storyboardBodyRenderSignature = "";
    this._skipNextStoryboardBodyRender = false;
    this._fullscreenOverlayEl = null;
    this._onFullscreenKeydown = null;
    this.el = document.createElement("div");
    this.el.className = "v2-node-component storyboard-script-node";
  }
  mount() {
    this.el.replaceChildren();
    const _0x29ab43 = this._getScriptState().displayOnly === true;
    this.el.classList.toggle("is-display-only", _0x29ab43);
    const element = document.createElement("div");
    element.className = "storyboard-script-header";
    const element2 = document.createElement("div");
    element2.className = "storyboard-script-title";
    element2.appendChild(createSvgIcon());
    const element3 = document.createElement("span");
    element3.textContent = getStoryboardScriptDefaultName();
    element2.appendChild(element3);
    const element4 = document.createElement("span");
    element4.className = "storyboard-script-beta";
    element4.textContent = "BETA";
    element2.appendChild(element4);
    const element5 = document.createElement("div");
    element5.className = "storyboard-script-header-controls";
    const element6 = document.createElement("div");
    element6.className = "storyboard-script-media-switch";
    element6.setAttribute("role", "group");
    element6.setAttribute("aria-label", storyboardScriptText("mediaModeAria"));
    this._imageModeBtn = this._createMediaModeButton("image", storyboardScriptText("mediaMode.image"));
    this._videoModeBtn = this._createMediaModeButton("video", storyboardScriptText("mediaMode.video"));
    element6.appendChild(this._imageModeBtn);
    element6.appendChild(this._videoModeBtn);
    const element7 = document.createElement("div");
    element7.className = "storyboard-script-view-switch";
    element7.setAttribute("role", "group");
    element7.setAttribute("aria-label", storyboardScriptText("viewModeAria"));
    this._listBtn = this._createModeButton("list", storyboardScriptText("viewMode.list"));
    this._cardBtn = this._createModeButton("card", storyboardScriptText("viewMode.card"));
    element7.appendChild(this._listBtn);
    element7.appendChild(this._cardBtn);
    element5.appendChild(element6);
    element5.appendChild(element7);
    element.appendChild(element2);
    element.appendChild(element5);
    this._bodyEl = document.createElement("div");
    this._bodyEl.className = "storyboard-script-body";
    this._bindBodyInteractions();
    if (!_0x29ab43) {
      this._promptPanelEl = buildSharedPromptPanel(this, {
        placeholder: storyboardScriptText("promptPlaceholder"),
        btnTitle: storyboardScriptText("generate"),
        modelMenu: {
          provider: resolveStoryboardScriptTextProvider(this._data),
          allowedModelIds: getVideoAnalysisModelIds(),
          allowCustomModels: false,
          defaultModel: STORYBOARD_SCRIPT_TEXT_MODEL,
          model: resolveStoryboardScriptTextModel(this._data),
          onSelect: ({
            modelId: _0x3bf3a3,
            provider: _0x217093
          }) => {
            assertVideoAnalysisModel(_0x3bf3a3);
            const _0xb21304 = this._getScriptState();
            const _0x170780 = {
              ..._0xb21304,
              model: _0x3bf3a3,
              provider: _0x217093,
              sourceMode: "text"
            };
            this._data = {
              ...this._data,
              model: _0x3bf3a3,
              provider: _0x217093,
              storyboardScript: _0x170780
            };
            AppStoreDefault.updateNodeData(this.nodeId, {
              model: _0x3bf3a3,
              provider: _0x217093,
              storyboardScript: _0x170780
            });
          }
        }
      });
      this._bindPromptGenerateImmediateLoading();
      this._installSelectionCountIndicator();
      this._installStoryboardImagePromptSchemaControls();
      this._installStoryboardQueueButton();
      this._bindStoryboardImageModelTrigger();
    }
    this.el.appendChild(element);
    this.el.appendChild(this._bodyEl);
    this._toolbarEl = this._createToolbar();
    this.el.appendChild(this._toolbarEl);
    if (this._promptPanelEl) {
      this.el.appendChild(this._promptPanelEl);
    }
    this._resizeHandleEl = createNodeResizeHandle(this, {
      store: AppStoreDefault,
      getStateSnapshot: getStateSnapshot,
      commit: commit,
      resolveMinSize: resolveStoryboardScriptResizeMinSize
    });
    this.el.appendChild(this._resizeHandleEl);
    this._renderRefBar();
    this._bindOutsideSelectionCancel();
    this._updateSubmitButtonState();
    this._render();
    return this.el;
  }
  _createToolbar() {
    const element = document.createElement("div");
    element.className = "node-floating-toolbar v2-text-toolbar v2-storyboard-script-toolbar";
    element.addEventListener("pointerdown", event_37511b => {
      event_37511b.stopPropagation();
    });
    element.addEventListener("dblclick", event_2d275b => {
      event_2d275b.preventDefault();
      event_2d275b.stopPropagation();
    });
    this._toolbarGenerateBtn = createToolbarButton({
      action: "generate-storyboard",
      label: storyboardScriptText("toolbar.editMode"),
      tooltip: storyboardScriptText("toolbar.editMode"),
      iconHtml: STORYBOARD_TOOLBAR_GENERATE_ICON_HTML,
      showLabel: true
    });
    this._toolbarGenerateBtn.addEventListener("click", event_52d5b2 => {
      event_52d5b2.stopPropagation();
      const _0xe7b44a = this._getScriptState();
      if (_0xe7b44a.selectionMode === true) {
        this._cancelSelectionMode();
      } else {
        this._enterSelectionMode();
      }
    });
    this._toolbarFullscreenBtn = createToolbarButton({
      action: "fullscreen-script",
      label: storyboardScriptText("toolbar.fullscreen"),
      tooltip: storyboardScriptText("toolbar.fullscreen"),
      iconHtml: STORYBOARD_TOOLBAR_FULLSCREEN_ICON_HTML
    });
    this._toolbarFullscreenBtn.addEventListener("click", event_40b4e2 => {
      event_40b4e2.stopPropagation();
      this._openFullscreenScript();
    });
    this._toolbarDownloadBtn = createToolbarButton({
      action: "download-table",
      label: storyboardScriptText("toolbar.download"),
      tooltip: storyboardScriptText("toolbar.downloadTable"),
      iconHtml: STORYBOARD_TOOLBAR_DOWNLOAD_ICON_HTML
    });
    this._toolbarDownloadBtn.addEventListener("click", event_359663 => {
      event_359663.stopPropagation();
      this._downloadScriptTable();
    });
    element.appendChild(this._toolbarGenerateBtn);
    element.appendChild(this._toolbarFullscreenBtn);
    element.appendChild(this._toolbarDownloadBtn);
    return element;
  }
  _bindOutsideSelectionCancel() {
    this._unbindOutsideSelectionCancel();
    this._onDocumentPointerDown = _0x2e161c => {
      const _0x3656bf = this._getScriptState();
      if (_0x3656bf.selectionMode !== true) {
        return;
      }
      const target = _0x2e161c.target;
      if (!(target instanceof Element)) {
        return;
      }
      const elementById = document.getElementById(this.nodeId);
      if (this._fullscreenOverlayEl?.contains(target)) {
        return;
      }
      if (this.el.contains(target) || elementById?.contains(target)) {
        return;
      }
      this._cancelSelectionMode();
    };
    document.addEventListener("pointerdown", this._onDocumentPointerDown, true);
  }
  _unbindOutsideSelectionCancel() {
    if (!this._onDocumentPointerDown) {
      return;
    }
    document.removeEventListener("pointerdown", this._onDocumentPointerDown, true);
    this._onDocumentPointerDown = null;
  }
  _bindStoryboardImageModelTrigger() {
    const element_5c8f3c = this._promptPanelEl?.querySelector(".img-model-btn-trigger");
    if (!element_5c8f3c) {
      return;
    }
    this._onModelTriggerClickCapture = event_44b94c => {
      const _0x2667d8 = this._getScriptState();
      if (_0x2667d8.selectionMode !== true) {
        return;
      }
      event_44b94c.preventDefault();
      event_44b94c.stopPropagation();
      event_44b94c.stopImmediatePropagation?.();
      this._toggleStoryboardImageModelMenu();
    };
    element_5c8f3c.addEventListener("click", this._onModelTriggerClickCapture, {
      capture: true
    });
  }
  _unbindStoryboardImageModelTrigger() {
    const element_5bb72e = this._promptPanelEl?.querySelector(".img-model-btn-trigger");
    if (!element_5bb72e || !this._onModelTriggerClickCapture) {
      return;
    }
    element_5bb72e.removeEventListener("click", this._onModelTriggerClickCapture, {
      capture: true
    });
    this._onModelTriggerClickCapture = null;
  }
  _removeStoryboardImageModelMenu() {
    this._storyboardImageModelMenu?.remove();
    this._storyboardImageModelMenu = null;
    this._storyboardImageModelMenuBound = false;
  }
  _getStoryboardImagePromptNodeData(_0x2505b0 = this._data, _0xc00fd4 = null) {
    const defaultStoryboardScriptState = _0xc00fd4 || createDefaultStoryboardScriptState(_0x2505b0?.storyboardScript || {});
    const dreaminaImageModel = normalizeDreaminaImageModel(defaultStoryboardScriptState.imageModel || DEFAULT_IMAGE_NODE_MODEL, defaultStoryboardScriptState.imageProvider || DEFAULT_IMAGE_NODE_PROVIDER);
    return {
      ...(_0x2505b0 || {}),
      type: "ai-image",
      model: dreaminaImageModel,
      provider: defaultStoryboardScriptState.imageProvider || DEFAULT_IMAGE_NODE_PROVIDER,
      providerProfileId: defaultStoryboardScriptState.imageProviderProfileId || "",
      generationParams: getPlainObject(_0x2505b0?.generationParams),
      generationParamsByModel: getPlainObject(_0x2505b0?.generationParamsByModel)
    };
  }
  _installStoryboardImagePromptSchemaControls() {
    const element_3ae68f = this._promptPanelEl?.querySelector(".prompt-panel-footer");
    const _0xfaf09c = element_3ae68f?.querySelector(".img-model-pills");
    const _0x3530da = _0xfaf09c?.querySelector(".img-model-wrap");
    const _0x50bb81 = element_3ae68f?.querySelector(".prompt-actions");
    const _0x257e26 = _0x50bb81?.querySelector(".debug-wrench-btn");
    if (!element_3ae68f || !_0xfaf09c || !_0x3530da || !_0x50bb81 || !_0x257e26) {
      return;
    }
    const _0xddd540 = _0x35e498 => {
      const element = document.createElement("div");
      element.className = "ui-schema-placement " + _0x35e498 + " storyboard-image-schema-only";
      element.hidden = true;
      return element;
    };
    this.uiSchemaModeSlot = _0xddd540("ui-schema-mode-slot");
    this.uiSchemaResolutionSlot = _0xddd540("ui-schema-resolution-slot");
    this.uiSchemaBatchSlot = _0xddd540("ui-schema-batch-slot");
    this.uiSchemaInstanceSlot = _0xddd540("ui-schema-instance-slot");
    _0x3530da.after(this.uiSchemaModeSlot, this.uiSchemaResolutionSlot);
    this.rhAdvWrap = document.createElement("div");
    this.rhAdvWrap.className = "rh-adv-wrap storyboard-image-schema-only";
    this.rhAdvWrap.hidden = true;
    const element = document.createElement("button");
    element.type = "button";
    element.className = "img-pill-btn rh-adv-btn advanced-settings-icon-button";
    const _0x5ef8d2 = storyboardScriptText("advancedSettings");
    element.setAttribute("data-tooltip", _0x5ef8d2);
    element.setAttribute("aria-label", _0x5ef8d2);
    element.setAttribute("aria-expanded", "false");
    element.innerHTML = ADVANCED_SETTINGS_TUNE_ICON_MARKUP;
    this.rhAdvWrap.appendChild(element);
    _0x50bb81.insertBefore(this.rhAdvWrap, _0x257e26);
    _0x50bb81.insertBefore(this.uiSchemaBatchSlot, _0x257e26);
    _0x50bb81.insertBefore(this.uiSchemaInstanceSlot, _0x257e26);
    this.rhAdvPanelEl = document.createElement("div");
    this.rhAdvPanelEl.className = "rh-adv-panel storyboard-image-schema-only";
    element_3ae68f.appendChild(this.rhAdvPanelEl);
    element.addEventListener("click", event_439364 => {
      event_439364.stopPropagation();
      if (this.rhAdvPanelEl?.hidden) {
        return;
      }
      closeNodeFooterMenus(element_3ae68f, this.rhAdvPanelEl);
      const _0x41dd8c = this.rhAdvPanelEl?.classList.toggle("show") === true;
      element.setAttribute("aria-expanded", String(_0x41dd8c));
      this._storyboardImageModelMenu?.classList.remove("show");
    });
    this.rhAdvPanelEl.addEventListener("click", event_106a63 => {
      event_106a63.stopPropagation();
    });
    this._storyboardImageSchemaCleanup?.();
    this._storyboardImageSchemaCleanup = bindModelUiSchemaControls(element_3ae68f, {
      nodeId: this.nodeId,
      nodeData: this._getStoryboardImagePromptNodeData(),
      store: AppStoreDefault,
      decorateNodeData: _0x58052b => this._getStoryboardImagePromptNodeData(_0x58052b, createDefaultStoryboardScriptState(_0x58052b?.storyboardScript || {})),
      buildPatch: (_0xca248, _0x7a538, _0x1b8453) => {
        const defaultStoryboardScriptState = createDefaultStoryboardScriptState(_0xca248?.storyboardScript || {});
        const _0x285482 = {
          ...defaultStoryboardScriptState,
          updatedAt: Date.now()
        };
        if (_0x7a538 !== "aspectRatio") {
          return {
            storyboardScript: _0x285482
          };
        }
        return {
          aspectRatio: _0x1b8453,
          storyboardScript: _0x285482
        };
      },
      afterCommit: (_0x3fba31, _0x5cf415, _0x1ef597, {
        patch: _0x4395f0
      } = {}) => {
        if (_0x4395f0 && typeof _0x4395f0 === "object") {
          this._data = {
            ...this._data,
            ..._0x4395f0
          };
        }
        this._syncStoryboardImageSchemaControls(this._getScriptState());
      }
    });
  }
  _syncStoryboardImageSchemaControls(_0x3a3c1d = this._getScriptState()) {
    const _0x34e0d9 = this._promptPanelEl?.querySelector(".prompt-panel-footer");
    if (!_0x34e0d9 || !this.uiSchemaModeSlot || !this.uiSchemaResolutionSlot) {
      return;
    }
    const isArray = Array.isArray(_0x3a3c1d.rows) && _0x3a3c1d.rows.length > 0 && _0x3a3c1d.selectionMode === true;
    const dreaminaImageModel = normalizeDreaminaImageModel(_0x3a3c1d.imageModel || DEFAULT_IMAGE_NODE_MODEL, _0x3a3c1d.imageProvider || DEFAULT_IMAGE_NODE_PROVIDER);
    const _0x23ff97 = this._getStoryboardImagePromptNodeData(this._data, _0x3a3c1d);
    const _0x5a7109 = this._storyboardImageSchemaModel !== dreaminaImageModel || this._storyboardImageSchemaSelectionMode !== isArray;
    if (_0x5a7109) {
      const _0x18aeb4 = (_0x2affb6, _0x31a2fa, _0x513d80) => {
        if (!_0x2affb6) {
          return;
        }
        const _0x4ae60a = isArray ? renderModelUiSchemaControls(dreaminaImageModel, _0x23ff97, {
          placement: _0x31a2fa,
          variant: _0x513d80
        }) : "";
        _0x2affb6.innerHTML = _0x4ae60a;
        _0x2affb6.hidden = !isArray || !_0x4ae60a;
      };
      _0x18aeb4(this.uiSchemaModeSlot, "mode", "pillMenu");
      _0x18aeb4(this.uiSchemaResolutionSlot, "resolution", "resolutionPill");
      _0x18aeb4(this.uiSchemaBatchSlot, "batch", "pillMenu");
      _0x18aeb4(this.uiSchemaInstanceSlot, "instance", "instanceToggle");
      if (this.rhAdvPanelEl) {
        this.rhAdvPanelEl.innerHTML = isArray ? renderModelUiSchemaControls(dreaminaImageModel, _0x23ff97, {
          placement: "advanced",
          variant: "advancedRow"
        }) : "";
      }
      this._storyboardImageSchemaModel = dreaminaImageModel;
      this._storyboardImageSchemaSelectionMode = isArray;
    }
    syncModelUiSchemaControls(_0x34e0d9, _0x23ff97);
    const hasVisibleModelUiSchema2 = isArray && hasVisibleModelUiSchema(dreaminaImageModel, _0x23ff97, {
      placement: "advanced"
    });
    if (this.rhAdvWrap) {
      this.rhAdvWrap.hidden = !hasVisibleModelUiSchema2;
    }
    if (this.rhAdvPanelEl) {
      this.rhAdvPanelEl.hidden = !hasVisibleModelUiSchema2;
      if (!hasVisibleModelUiSchema2 || !isArray) {
        this.rhAdvPanelEl.classList.remove("show");
        this.rhAdvWrap?.querySelector?.(".rh-adv-btn")?.setAttribute("aria-expanded", "false");
      }
    }
  }
  _buildStoryboardImageModelPatch(_0x2c14b5, _0xc558e9, _0x8a5469, _0x254aa3 = {}) {
    const defaultStoryboardScriptState = createDefaultStoryboardScriptState(_0x2c14b5?.storyboardScript || this._getScriptState());
    const _0x56975b = String(_0x2c14b5?.model || "").trim();
    const _0x45145 = String(_0xc558e9 || "").trim() || DEFAULT_IMAGE_NODE_MODEL;
    const _0x27568d = String(_0x8a5469 || "").trim() || DEFAULT_IMAGE_NODE_PROVIDER;
    const _0x1b73e7 = _0x254aa3 && typeof _0x254aa3 === "object" ? {
      ..._0x254aa3
    } : {};
    delete _0x1b73e7.storyboardScript;
    const plainObject = getPlainObject(_0x2c14b5?.generationParamsByModel);
    if (_0x56975b) {
      plainObject[_0x56975b] = getPlainObject(_0x2c14b5?.generationParams);
    }
    const modelManifest = getModelManifest(_0x45145);
    const set = new Set((modelManifest?.uiSchema?.fields || []).map(_0x1bcebb => String(_0x1bcebb?.id || "").trim()).filter(Boolean));
    const plainObject2 = getPlainObject(_0x1b73e7.generationParams);
    const plainObject3 = getPlainObject(plainObject[_0x45145]);
    const modelUiSchemaDefaultParams = buildModelUiSchemaDefaultParams(_0x45145);
    const _0x542f31 = {};
    set.forEach(_0x2e1546 => {
      if (Object.prototype.hasOwnProperty.call(_0x1b73e7, _0x2e1546)) {
        _0x542f31[_0x2e1546] = _0x1b73e7[_0x2e1546];
        delete _0x1b73e7[_0x2e1546];
      }
    });
    delete _0x1b73e7.generationParams;
    delete _0x1b73e7.generationParamsByModel;
    const _0x1bf78d = sanitizeModelUiSchemaParams(_0x45145, {
      ...modelUiSchemaDefaultParams,
      ...plainObject3,
      ...plainObject2,
      ..._0x542f31
    }, {
      includeDefaults: true
    });
    if (_0x45145) {
      plainObject[_0x45145] = _0x1bf78d;
    }
    const _0x678220 = {
      ...defaultStoryboardScriptState,
      selectionMode: true,
      imageModel: _0x45145,
      imageProvider: _0x27568d,
      imageProviderProfileId: _0x1b73e7.providerProfileId || defaultStoryboardScriptState.imageProviderProfileId || "",
      updatedAt: Date.now()
    };
    const aspectRatio = _0x1bf78d.aspectRatio || _0x1b73e7.aspectRatio || _0x2c14b5?.aspectRatio;
    return {
      ..._0x1b73e7,
      model: _0x45145,
      provider: _0x27568d,
      ...(aspectRatio ? {
        aspectRatio: aspectRatio
      } : {}),
      generationParams: _0x1bf78d,
      generationParamsByModel: plainObject,
      storyboardScript: _0x678220
    };
  }
  _bindStoryboardImageModelMenu(_0x55f99c) {
    if (!_0x55f99c || this._storyboardImageModelMenuBound) {
      return;
    }
    const _0x26dce5 = this._promptPanelEl?.querySelector(".img-model-btn-trigger");
    const _0x8bb11b = this._promptPanelEl?.querySelector(".img-model-label");
    const _0x5ee626 = {
      modelMenu: _0x55f99c,
      modelTrigger: _0x26dce5,
      modelLabel: _0x8bb11b,
      nodeId: this.nodeId,
      store: AppStoreDefault,
      fallbackNodeData: this._data,
      buildModelPatch: (..._0x1d3a63) => this._buildStoryboardImageModelPatch(..._0x1d3a63)
    };
    bindImageModelMenuSubmenu({
      ..._0x5ee626,
      toggleSelector: "[data-grsai-toggle]",
      submenuSelector: ".grsai-submenu",
      defaultProvider: "grsai",
      resolveSelection: resolveGrsaiImageMenuSelection,
      afterSelect: ({
        item: _0x2a23f2
      }) => setImageModelTriggerIcon(_0x26dce5, "grsai", _0x2a23f2)
    });
    bindImageModelMenuSubmenu({
      ..._0x5ee626,
      toggleSelector: "[data-ppio-toggle]",
      submenuSelector: ".ppio-submenu",
      defaultProvider: "ppio",
      afterSelect: ({
        item: _0x5cfb55
      }) => setImageModelTriggerIcon(_0x26dce5, "ppio", _0x5cfb55)
    });
    bindDreaminaImageMenu(_0x5ee626);
    bindImageModelMenuSubmenu({
      ..._0x5ee626,
      toggleSelector: "[data-apimart-toggle]",
      submenuSelector: ".apimart-submenu",
      defaultProvider: "apimart",
      resolveSelection: resolveApimartImageMenuSelection,
      afterSelect: ({
        item: _0x234f6a
      }) => setImageModelTriggerIcon(_0x26dce5, "apimart", _0x234f6a)
    });
    bindImageModelMenuSubmenu({
      ..._0x5ee626,
      toggleSelector: "[data-agnes-toggle]",
      submenuSelector: ".agnes-submenu",
      defaultProvider: "agnes",
      afterSelect: ({
        item: _0x82fa22
      }) => setImageModelTriggerIcon(_0x26dce5, "agnes", _0x82fa22)
    });
    bindImageModelMenuSubmenu({
      ..._0x5ee626,
      toggleSelector: "[data-volcengine-toggle]",
      submenuSelector: ".volcengine-submenu",
      defaultProvider: "volcengine",
      resolveSelection: resolveVolcengineImageMenuSelection,
      afterSelect: ({
        item: _0x3db0cf
      }) => setImageModelTriggerIcon(_0x26dce5, "volcengine", _0x3db0cf)
    });
    bindImageModelMenuSubmenu({
      ..._0x5ee626,
      toggleSelector: "[data-runninghubwf-toggle]",
      submenuSelector: ".runninghubwf-submenu",
      defaultProvider: "runninghubwf",
      resolveSelection: resolveRunningHubWorkflowImageMenuSelection,
      afterSelect: ({
        item: _0x141a2c
      }) => setImageModelTriggerIcon(_0x26dce5, "runninghubwf", _0x141a2c)
    });
    bindImageModelMenuSubmenu({
      ..._0x5ee626,
      toggleSelector: "[data-runninghub-toggle]",
      submenuSelector: ".runninghub-submenu",
      defaultProvider: "runninghub",
      resolveSelection: resolveRunningHubModelImageMenuSelection,
      afterSelect: ({
        item: _0x19614c,
        provider: _0xe72a
      }) => setImageModelTriggerIcon(_0x26dce5, _0xe72a, _0x19614c)
    });
    this._storyboardImageModelMenuBound = true;
  }
  _ensureStoryboardImageModelMenu() {
    if (this._storyboardImageModelMenu?.isConnected) {
      return this._storyboardImageModelMenu;
    }
    const element_329025 = this._promptPanelEl?.querySelector(".img-model-wrap");
    if (!element_329025) {
      return null;
    }
    const _0x42f211 = this._getScriptState();
    const dreaminaImageModel = normalizeDreaminaImageModel(_0x42f211.imageModel || DEFAULT_IMAGE_NODE_MODEL, _0x42f211.imageProvider || DEFAULT_IMAGE_NODE_PROVIDER);
    const element = document.createElement("template");
    element.innerHTML = buildImageModelMenuHTML({
      activeModel: dreaminaImageModel,
      nanoSelection: getNanoBananaSelectionFromModel(dreaminaImageModel, _0x42f211.imageProvider || DEFAULT_IMAGE_NODE_PROVIDER)
    }).trim();
    const firstElementChild = element.content.firstElementChild;
    if (!firstElementChild) {
      return null;
    }
    firstElementChild.classList.add("storyboard-image-model-menu");
    element_329025.style.position = element_329025.style.position || "relative";
    element_329025.appendChild(firstElementChild);
    this._storyboardImageModelMenu = firstElementChild;
    this._storyboardImageModelMenuBound = false;
    this._bindStoryboardImageModelMenu(firstElementChild);
    return firstElementChild;
  }
  _toggleStoryboardImageModelMenu() {
    const _0xeded87 = this._promptPanelEl?.querySelector(".prompt-panel-footer");
    const element_2c5ec3 = this._ensureStoryboardImageModelMenu();
    if (!element_2c5ec3) {
      return;
    }
    const _0x22e2c3 = !element_2c5ec3.classList.contains("show");
    closeNodeFooterMenus(_0xeded87 || this._promptPanelEl, element_2c5ec3);
    element_2c5ec3.classList.toggle("show", _0x22e2c3);
    if (_0x22e2c3) {
      activateMenuKeyboard(element_2c5ec3);
    }
  }
  _installSelectionCountIndicator() {
    const _0x1e9186 = this._promptPanelEl?.querySelector(".prompt-actions");
    const _0x63fad0 = _0x1e9186?.querySelector(".debug-wrench-btn");
    if (!_0x1e9186 || !_0x63fad0) {
      return;
    }
    this._selectionCountEl = document.createElement("div");
    this._selectionCountEl.className = "storyboard-script-selection-count";
    this._selectionCountEl.textContent = "0/0";
    this._selectionCountEl.setAttribute("aria-label", storyboardScriptText("selectionCount", {
      selected: 0,
      total: 0
    }));
    _0x1e9186.insertBefore(this._selectionCountEl, _0x63fad0);
  }
  _installStoryboardQueueButton() {
    const _0x204e1e = this._promptPanelEl?.querySelector(".prompt-actions");
    if (!_0x204e1e || !this.btnEl || this._queueBtn) {
      return;
    }
    const element = document.createElement("button");
    element.type = "button";
    element.className = "prompt-submit storyboard-script-queue-btn";
    element.title = storyboardScriptText("toolbar.queue");
    element.setAttribute("aria-label", storyboardScriptText("toolbar.queue"));
    element.innerHTML = STORYBOARD_QUEUE_ICON_HTML;
    element.hidden = true;
    element.addEventListener("click", event_ed3fbf => {
      event_ed3fbf.stopPropagation();
      this._flushPromptHtmlCommit?.();
      this._createImageNodesFromSelectedStoryboards({
        startGeneration: false
      });
    });
    _0x204e1e.insertBefore(element, this.btnEl);
    this._queueBtn = element;
  }
  _createModeButton(_0x516001, _0x1818d6) {
    const element = document.createElement("button");
    element.type = "button";
    element.className = "storyboard-script-view-btn";
    element.dataset.mode = _0x516001;
    element.textContent = _0x1818d6;
    element.addEventListener("pointerdown", event_22bd97 => {
      event_22bd97.stopPropagation();
    });
    element.addEventListener("dblclick", event_46723d => {
      event_46723d.stopPropagation();
    });
    element.addEventListener("click", event_1153b0 => {
      event_1153b0.stopPropagation();
      this._setViewMode(_0x516001);
    });
    return element;
  }
  _createMediaModeButton(_0x40301e, _0x5b77fc) {
    const element = document.createElement("button");
    element.type = "button";
    element.className = "storyboard-script-view-btn storyboard-script-media-btn";
    element.dataset.mediaMode = _0x40301e;
    element.textContent = _0x5b77fc;
    element.addEventListener("pointerdown", event_14c907 => {
      event_14c907.stopPropagation();
    });
    element.addEventListener("dblclick", event_451f64 => {
      event_451f64.stopPropagation();
    });
    element.addEventListener("click", event_3d94d2 => {
      event_3d94d2.stopPropagation();
      this._setMediaMode(_0x40301e);
    });
    return element;
  }
  _getScriptState() {
    return createDefaultStoryboardScriptState(this._data.storyboardScript || {});
  }
  _syncSelectionModeUi(_0x2c4b8c = this._getScriptState()) {
    const _0x54adfc = Array.isArray(_0x2c4b8c.rows) ? _0x2c4b8c.rows.length : 0;
    const selectedRowIndexes = getSelectedRowIndexes(_0x2c4b8c);
    const _0x32894a = _0x54adfc > 0 && _0x2c4b8c.selectionMode === true;
    const _0x410866 = _0x32894a ? storyboardScriptText("toolbar.exitEdit") : storyboardScriptText("toolbar.editMode");
    const _0x1a532f = _0x32894a ? _0x2c4b8c.imageModel || DEFAULT_IMAGE_NODE_MODEL : resolveStoryboardScriptTextModel({
      storyboardScript: _0x2c4b8c
    });
    const _0x31d7b9 = _0x32894a ? _0x2c4b8c.imageProvider || DEFAULT_IMAGE_NODE_PROVIDER : resolveStoryboardScriptTextProvider({
      storyboardScript: _0x2c4b8c
    });
    this._promptPanelEl?.classList.toggle("is-storyboard-image-mode", _0x32894a);
    if (this._queueBtn) {
      this._queueBtn.hidden = !_0x32894a;
    }
    this.el?.classList.toggle("has-storyboard-rows", _0x54adfc > 0);
    this.el?.classList.toggle("is-storyboard-selection-mode", _0x32894a);
    this._toolbarGenerateBtn?.classList.toggle("active", _0x32894a);
    setToolbarButtonLabel(this._toolbarGenerateBtn, _0x410866);
    this._promptPanelEl?.querySelector(".node-model-menu")?.classList.toggle("is-storyboard-text-menu-hidden", _0x32894a);
    if (!_0x32894a) {
      this._storyboardImageModelMenu?.classList.remove("show");
    }
    const _0x2212cd = this._promptPanelEl?.querySelector(".img-model-btn-trigger");
    const _0x2afe72 = this._promptPanelEl?.querySelector(".img-model-label");
    const displayModelName = getDisplayModelName(_0x1a532f);
    if (_0x2afe72) {
      if (_0x2afe72.textContent !== displayModelName) {
        _0x2afe72.textContent = displayModelName;
      }
    }
    if (_0x32894a) {
      replaceModelTriggerIcon(_0x2212cd, renderImageModelTriggerIconHTML({
        model: _0x1a532f,
        provider: _0x31d7b9
      }));
    } else {
      replaceModelTriggerIcon(_0x2212cd, buildTextModelSmallIconHTML(_0x1a532f) || "<div class=\"text-model-icon-small text-model-icon-badge\">AI</div>");
    }
    if (this._selectionCountEl) {
      this._selectionCountEl.textContent = selectedRowIndexes.length + "/" + _0x54adfc;
      this._selectionCountEl.setAttribute("aria-label", storyboardScriptText("selectionCount", {
        selected: selectedRowIndexes.length,
        total: _0x54adfc
      }));
      this._selectionCountEl.hidden = !_0x32894a;
    }
    this._syncStoryboardImageSchemaControls(_0x2c4b8c);
  }
  _enterSelectionMode() {
    this._finishCellEdit({
      commit: true
    });
    const _0x27c3a1 = this._getScriptState();
    if (!Array.isArray(_0x27c3a1.rows) || _0x27c3a1.rows.length === 0) {
      window.showToast?.(storyboardScriptText("toasts.generateScriptFirst"), "warn");
      return;
    }
    const imageModel = _0x27c3a1.imageModel || DEFAULT_IMAGE_NODE_MODEL;
    const imageProvider = _0x27c3a1.imageProvider || DEFAULT_IMAGE_NODE_PROVIDER;
    const _data = AppStoreDefault.getState?.().nodes?.[this.nodeId] || this._data;
    const _0x27e023 = this._buildStoryboardImageModelPatch(_data, imageModel, imageProvider);
    const _0x2f3d56 = {
      ..._0x27e023.storyboardScript,
      viewMode: "list",
      selectionMode: true,
      selectedRowIndexes: getSelectedRowIndexes(_0x27c3a1),
      updatedAt: Date.now()
    };
    this._data = {
      ...this._data,
      ..._0x27e023,
      storyboardScript: _0x2f3d56
    };
    AppStoreDefault.updateNodeData(this.nodeId, {
      ..._0x27e023,
      storyboardScript: _0x2f3d56
    });
  }
  _cancelSelectionMode() {
    let _0x380755 = this._getScriptState();
    if (_0x380755.selectionMode !== true) {
      return;
    }
    this._finishCellEdit({
      commit: true
    });
    _0x380755 = this._getScriptState();
    const storyboardScriptTextModel = resolveStoryboardScriptTextModel({
      storyboardScript: _0x380755
    });
    const storyboardScriptTextProvider = resolveStoryboardScriptTextProvider({
      storyboardScript: _0x380755
    });
    const _0x3ffcf3 = {
      ..._0x380755,
      selectionMode: false,
      selectedRowIndexes: [],
      updatedAt: Date.now()
    };
    this._data = {
      ...this._data,
      model: storyboardScriptTextModel,
      provider: storyboardScriptTextProvider,
      storyboardScript: _0x3ffcf3
    };
    AppStoreDefault.updateNodeData(this.nodeId, {
      model: storyboardScriptTextModel,
      provider: storyboardScriptTextProvider,
      storyboardScript: _0x3ffcf3
    });
  }
  _updateSelectedRowIndexes(_0x23ae5c) {
    const _0x295622 = this._getScriptState();
    const storyboardScriptSelectedRowIndexes = normalizeStoryboardScriptSelectedRowIndexes(_0x23ae5c, _0x295622.rows.length);
    const _0x14d069 = {
      ..._0x295622,
      selectedRowIndexes: storyboardScriptSelectedRowIndexes,
      updatedAt: Date.now()
    };
    this._data = {
      ...this._data,
      storyboardScript: _0x14d069
    };
    this._syncListSelectionState(_0x14d069);
    AppStoreDefault.updateNodeData(this.nodeId, {
      storyboardScript: _0x14d069
    });
  }
  _toggleRowSelection(_0x241405, _0x2930c6) {
    const _0xde3829 = this._getScriptState();
    const set = new Set(getSelectedRowIndexes(_0xde3829));
    if (_0x2930c6) {
      set.add(_0x241405);
    } else {
      set.delete(_0x241405);
    }
    this._updateSelectedRowIndexes([...set].sort((_0x2ed326, _0x1dc49e) => _0x2ed326 - _0x1dc49e));
  }
  _setAllRowsSelected(_0x4a666d) {
    const _0x4c2132 = this._getScriptState();
    const _0x31815f = _0x4a666d ? _0x4c2132.rows.map((_0x2b4458, _0x59dd13) => _0x59dd13) : [];
    this._updateSelectedRowIndexes(_0x31815f);
  }
  _setViewMode(_0x3c86d5) {
    this._finishCellEdit({
      commit: true
    });
    const storyboardScriptViewMode = normalizeStoryboardScriptViewMode(_0x3c86d5);
    const _0x5b0301 = this._getScriptState();
    if (_0x5b0301.viewMode === storyboardScriptViewMode) {
      return;
    }
    AppStoreDefault.updateNodeData(this.nodeId, {
      storyboardScript: {
        ..._0x5b0301,
        viewMode: storyboardScriptViewMode
      }
    });
  }
  _setMediaMode(_0x5eb1c3) {
    this._finishCellEdit({
      commit: true
    });
    const storyboardScriptMediaMode = normalizeStoryboardScriptMediaMode(_0x5eb1c3);
    const _0x5c25f5 = this._getScriptState();
    if (_0x5c25f5.mediaMode === storyboardScriptMediaMode) {
      return;
    }
    AppStoreDefault.updateNodeData(this.nodeId, {
      storyboardScript: {
        ..._0x5c25f5,
        mediaMode: storyboardScriptMediaMode,
        updatedAt: Date.now()
      }
    });
  }
  _syncModeButtons(_0x26de6f, _0x441edf) {
    [this._listBtn, this._cardBtn].forEach(element_2b5a1c => {
      if (!element_2b5a1c) {
        return;
      }
      const _0x1555a6 = element_2b5a1c.dataset.mode === _0x26de6f;
      element_2b5a1c.classList.toggle("is-active", _0x1555a6);
      element_2b5a1c.setAttribute("aria-pressed", _0x1555a6 ? "true" : "false");
    });
    const storyboardScriptMediaMode = normalizeStoryboardScriptMediaMode(_0x441edf);
    [this._imageModeBtn, this._videoModeBtn].forEach(element_33bbb4 => {
      if (!element_33bbb4) {
        return;
      }
      const _0x30e950 = element_33bbb4.dataset.mediaMode === storyboardScriptMediaMode;
      element_33bbb4.classList.toggle("is-active", _0x30e950);
      element_33bbb4.setAttribute("aria-pressed", _0x30e950 ? "true" : "false");
    });
  }
  _isStoryboardScriptGenerating(_0x5c0d41 = null) {
    const _data = AppStoreDefault.getState?.().nodes?.[this.nodeId] || this._data || {};
    const defaultStoryboardScriptState = _0x5c0d41 || createDefaultStoryboardScriptState(_data.storyboardScript || this._data.storyboardScript || {});
    return this._isGeneratingScript || _data.isGenerating === true || defaultStoryboardScriptState.isGenerating === true || String(defaultStoryboardScriptState.jobStatus || _data.jobStatus || "") === "running";
  }
  _syncGeneratingOverlay(_0x507637) {
    if (!this._bodyEl) {
      return;
    }
    const _0x5cef11 = _0x507637 === true;
    this.el?.classList?.toggle("is-storyboard-script-generating", _0x5cef11);
    this._bodyEl.classList.toggle("is-generating", _0x5cef11);
    this._bodyEl.setAttribute("aria-busy", _0x5cef11 ? "true" : "false");
    const _0x40b161 = this._bodyEl.querySelector(".storyboard-script-loading-overlay");
    if (!_0x5cef11) {
      _0x40b161?.remove();
      return;
    }
    if (_0x40b161) {
      return;
    }
    this._bodyEl.appendChild(createStoryboardScriptLoadingOverlay());
  }
  _setStoryboardGeneratingState(_0x5a73f6, _0x3881be = {}) {
    const _0x13a452 = this._getScriptState();
    const _0x2832b4 = {
      ..._0x13a452,
      ..._0x3881be,
      isGenerating: _0x5a73f6 === true,
      jobStatus: _0x5a73f6 === true ? "running" : _0x3881be.jobStatus || "",
      updatedAt: Date.now()
    };
    this._data = {
      ...this._data,
      storyboardScript: _0x2832b4
    };
    AppStoreDefault.updateNodeData(this.nodeId, {
      storyboardScript: _0x2832b4
    });
  }
  _showStoryboardLoadingOverlayImmediately() {
    if (this._isGeneratingScript) {
      return;
    }
    const _0x3bc6bd = this._getScriptState();
    if (_0x3bc6bd.selectionMode === true) {
      return;
    }
    this._isGeneratingScript = true;
    this._isPromptGenerateLoadingPrimed = true;
    this._setStoryboardGeneratingState(true);
    this._syncGeneratingOverlay(true);
  }
  _bindPromptGenerateImmediateLoading() {
    const btnEl = this.btnEl;
    if (!(btnEl instanceof HTMLElement)) {
      return;
    }
    btnEl.addEventListener("click", () => {
      if (btnEl.disabled) {
        return;
      }
      this._showStoryboardLoadingOverlayImmediately();
    }, {
      capture: true
    });
  }
  _getEffectiveSubmitPromptText() {
    return this._getStoryboardSubmitInput().promptText;
  }
  _getStoryboardSubmitInput(_0x2b4cee = null) {
    const state = AppStoreDefault.getState();
    const nodes = state.nodes || {};
    const _data = nodes?.[this.nodeId] || this._data || {};
    const incomingEdges = AppStoreDefault.getIncomingEdges(this.nodeId);
    const directStoryboardImageRefs = collectDirectStoryboardImageRefs(incomingEdges, nodes);
    const directStoryboardVideoRefs = collectDirectStoryboardVideoRefs(incomingEdges, nodes);
    const _0x4599af = [];
    const _0x5bb1ee = {
      image: directStoryboardImageRefs.length,
      video: directStoryboardVideoRefs.length,
      audio: 0
    };
    const _0x3039db = _0x2b4cee == null ? resolvePromptTextWithTextRefs : resolvePresetPromptTextWithTextRefs;
    const _0x363ad5 = _0x3039db({
      template: _0x2b4cee,
      promptEl: this.promptEl,
      inEdges: incomingEdges,
      nodes: nodes,
      assetInputRefs: _0x4599af,
      assetMediaCounts: _0x5bb1ee,
      allowedAssetTypes: ["text", "image", "video"]
    }).trim();
    const promptAssetInputRefsFromNode = getPromptAssetInputRefsFromNode(_data, {
      allowedTypes: ["image", "video"]
    });
    const storyboardImageInputRefs = normalizeStoryboardImageInputRefs({
      directImageRefs: directStoryboardImageRefs,
      promptAssetRefs: _0x4599af,
      hiddenAssetRefs: promptAssetInputRefsFromNode
    });
    const storyboardVideoInputRefs = normalizeStoryboardVideoInputRefs({
      directVideoRefs: directStoryboardVideoRefs,
      promptAssetRefs: _0x4599af,
      hiddenAssetRefs: promptAssetInputRefsFromNode
    });
    const _0x4f736c = storyboardImageInputRefs.map(_0x2765b9 => _0x2765b9.url).filter(Boolean);
    const _0x2bd3b9 = storyboardVideoInputRefs.map(_0x10b91d => _0x10b91d.url).filter(Boolean);
    const _0x385651 = _0x4f736c.length > 0 && _0x2bd3b9.length > 0 ? "multimodal" : _0x2bd3b9.length > 0 ? "video" : _0x4f736c.length > 0 ? "image" : "text";
    return {
      promptText: _0x363ad5,
      imageRefs: storyboardImageInputRefs,
      videoRefs: storyboardVideoInputRefs,
      imageLabels: storyboardImageInputRefs.map(_0x5274b7 => _0x5274b7.label),
      videoLabels: storyboardVideoInputRefs.map(_0x2c046d => _0x2c046d.label),
      inputUrls: [..._0x4f736c, ..._0x2bd3b9],
      inputImageUrls: _0x4f736c,
      inputVideoUrls: _0x2bd3b9,
      sourceMode: _0x385651
    };
  }
  _updateSubmitButtonState() {
    if (!this.btnEl) {
      return;
    }
    const _data = AppStoreDefault.getState?.().nodes?.[this.nodeId] || this._data || {};
    const defaultStoryboardScriptState = createDefaultStoryboardScriptState(_data.storyboardScript || this._data.storyboardScript || {});
    const generationButtonMode = resolveGenerationButtonMode({
      ..._data,
      isGenerating: this._isGeneratingScript || _data.isGenerating === true || defaultStoryboardScriptState.isGenerating === true,
      jobStatus: defaultStoryboardScriptState.jobStatus || _data.jobStatus || ""
    }, {
      cancellable: _data.taskCancellable === true
    });
    const _0xe5e8ef = this._getStoryboardSubmitInput();
    const promptText = _0xe5e8ef.promptText;
    const _0x54c999 = defaultStoryboardScriptState.rows.length > 0 && defaultStoryboardScriptState.selectionMode === true;
    const _0xff21f0 = _0x54c999 ? storyboardScriptText("toolbar.generateSelected") : storyboardScriptText("generate");
    const _0x455ed2 = getSelectedRowIndexes(defaultStoryboardScriptState).length;
    const _0x5817b7 = _0x54c999 ? _0x455ed2 > 0 : Boolean(promptText || _0xe5e8ef.inputImageUrls.length > 0 || _0xe5e8ef.inputVideoUrls.length > 0);
    this._syncGeneratingOverlay(generationButtonMode.busy);
    if (this._queueBtn) {
      this._queueBtn.hidden = !_0x54c999;
      this._queueBtn.disabled = !_0x54c999 || _0x455ed2 === 0 || generationButtonMode.busy;
      this._queueBtn.style.cursor = this._queueBtn.disabled ? "var(--unavailable-cursor)" : "";
    }
    this._syncToolbarButtonState({
      canGenerate: defaultStoryboardScriptState.rows.length > 0 && !generationButtonMode.busy && !generationButtonMode.disabled,
      canDownload: Array.isArray(defaultStoryboardScriptState.rows) && defaultStoryboardScriptState.rows.length > 0
    });
    if (generationButtonMode.busy) {
      setGenerateButtonLoadingUi(this.btnEl, {
        title: _0xff21f0,
        disabled: generationButtonMode.disabled,
        ariaLabel: _0xff21f0
      });
      this.btnEl.disabled = generationButtonMode.disabled;
      this.btnEl.style.cursor = generationButtonMode.cursor;
      return;
    }
    resetGenerateButtonIdleUi(this.btnEl, _0xff21f0);
    if (!_0x5817b7) {
      this.btnEl.disabled = true;
      this.btnEl.style.cursor = "var(--unavailable-cursor)";
    } else {
      this.btnEl.disabled = false;
      this.btnEl.style.cursor = "";
    }
  }
  _syncToolbarButtonState({
    canGenerate: _0x4d806b,
    canDownload: _0x4994f7,
    canFullscreen: _0x3b7f67
  } = {}) {
    if (this._toolbarGenerateBtn) {
      this._toolbarGenerateBtn.disabled = _0x4d806b !== true;
      this._toolbarGenerateBtn.style.cursor = _0x4d806b === true ? "" : "var(--unavailable-cursor)";
    }
    if (this._toolbarFullscreenBtn) {
      const _0x292a02 = (_0x3b7f67 ?? _0x4994f7) === true;
      this._toolbarFullscreenBtn.disabled = !_0x292a02;
      this._toolbarFullscreenBtn.style.cursor = _0x292a02 ? "" : "var(--unavailable-cursor)";
    }
    if (this._toolbarDownloadBtn) {
      this._toolbarDownloadBtn.disabled = _0x4994f7 !== true;
      this._toolbarDownloadBtn.style.cursor = _0x4994f7 === true ? "" : "var(--unavailable-cursor)";
    }
  }
  _syncGenerateButtonState() {
    this._updateSubmitButtonState();
  }
  _createFullscreenCloseButton() {
    const element = document.createElement("button");
    element.type = "button";
    element.className = "storyboard-script-fullscreen-close";
    element.setAttribute("aria-label", storyboardScriptText("fullscreen.close"));
    element.innerHTML = "<svg viewBox=\"0 0 24 24\" fill=\"none\" stroke=\"currentColor\" stroke-width=\"2\" width=\"18\" height=\"18\"><path d=\"M18 6 6 18\"/><path d=\"m6 6 12 12\"/></svg>";
    element.addEventListener("click", event_24d22b => {
      event_24d22b.stopPropagation();
      this._closeFullscreenScript();
    });
    return element;
  }
  _openFullscreenScript() {
    this._finishCellEdit({
      commit: true
    });
    const _0x19f909 = this._getScriptState();
    if (!Array.isArray(_0x19f909.rows) || _0x19f909.rows.length === 0) {
      window.showToast?.(storyboardScriptText("toasts.noFullscreenData"), "warn");
      return;
    }
    if (this._fullscreenOverlayEl) {
      this._renderFullscreenContent(_0x19f909);
      this._fullscreenOverlayEl.querySelector(".storyboard-script-fullscreen-close")?.focus?.({
        preventScroll: true
      });
      return;
    }
    const element = document.createElement("div");
    element.className = "storyboard-script-fullscreen-overlay";
    element.setAttribute("role", "dialog");
    element.setAttribute("aria-modal", "true");
    element.setAttribute("aria-label", storyboardScriptText("fullscreen.aria"));
    const element2 = document.createElement("section");
    element2.className = "storyboard-script-fullscreen-panel";
    element2.addEventListener("pointerdown", event_3d93e5 => {
      event_3d93e5.stopPropagation();
    });
    element2.addEventListener("dblclick", event_1f315e => {
      event_1f315e.stopPropagation();
    });
    const element3 = document.createElement("header");
    element3.className = "storyboard-script-fullscreen-header";
    const element4 = document.createElement("div");
    element4.className = "storyboard-script-fullscreen-title-wrap";
    const element5 = document.createElement("div");
    element5.className = "storyboard-script-fullscreen-title";
    element5.textContent = _0x19f909.title || this._data.name || getStoryboardScriptDefaultName();
    const element6 = document.createElement("div");
    element6.className = "storyboard-script-fullscreen-meta";
    element4.appendChild(element5);
    element4.appendChild(element6);
    element3.appendChild(element4);
    element3.appendChild(this._createFullscreenCloseButton());
    const element7 = document.createElement("div");
    element7.className = "storyboard-script-fullscreen-body";
    this._bindFullscreenBodyInteractions(element7);
    element2.appendChild(element3);
    element2.appendChild(element7);
    element.appendChild(element2);
    element.addEventListener("pointerdown", event_167d25 => {
      event_167d25.stopPropagation();
      if (event_167d25.target === element) {
        this._closeFullscreenScript();
      }
    });
    this._onFullscreenKeydown = event => {
      if (event.key !== "Escape") {
        return;
      }
      event.preventDefault();
      event.stopPropagation();
      this._closeFullscreenScript();
    };
    document.addEventListener("keydown", this._onFullscreenKeydown, true);
    document.body.appendChild(element);
    this._fullscreenOverlayEl = element;
    this._renderFullscreenContent(_0x19f909);
    element.querySelector(".storyboard-script-fullscreen-close")?.focus?.({
      preventScroll: true
    });
  }
  _closeFullscreenScript() {
    this._finishCellEdit({
      commit: true
    });
    if (this._onFullscreenKeydown) {
      document.removeEventListener("keydown", this._onFullscreenKeydown, true);
      this._onFullscreenKeydown = null;
    }
    this._fullscreenOverlayEl?.remove();
    this._fullscreenOverlayEl = null;
  }
  _bindFullscreenBodyInteractions(element_39abfc) {
    if (!(element_39abfc instanceof HTMLElement)) {
      return;
    }
    element_39abfc.addEventListener("wheel", event_a656de => {
      event_a656de.stopPropagation();
    }, {
      passive: false
    });
    element_39abfc.addEventListener("pointerdown", _0x33bb42 => {
      const _0x2eb344 = _0x33bb42.target instanceof Element ? _0x33bb42.target : _0x33bb42.target?.parentElement;
      const _0x3ffba3 = _0x2eb344?.closest?.("[data-storyboard-edit-key]");
      if (!_0x3ffba3 || !element_39abfc.contains(_0x3ffba3)) {
        return;
      }
      this._beginCellEdit(_0x3ffba3, {
        focus: false,
        selectAll: false
      });
    }, {
      capture: true
    });
    element_39abfc.addEventListener("pointerdown", event_571464 => {
      event_571464.stopPropagation();
    });
    element_39abfc.addEventListener("dblclick", event => {
      const _0x2d596d = event.target instanceof Element ? event.target : event.target?.parentElement;
      const _0x322745 = _0x2d596d?.closest?.("[data-storyboard-edit-key]");
      event.preventDefault();
      event.stopPropagation();
      if (!_0x322745 || !element_39abfc.contains(_0x322745)) {
        return;
      }
      this._beginCellEdit(_0x322745);
    });
  }
  _renderFullscreenContent(_0x30693e = this._getScriptState(), _0x37ba54 = null) {
    if (!this._fullscreenOverlayEl) {
      return;
    }
    const element_228558 = this._fullscreenOverlayEl.querySelector(".storyboard-script-fullscreen-body");
    if (!(element_228558 instanceof HTMLElement)) {
      return;
    }
    const _0x593abf = Array.isArray(_0x30693e.rows) ? _0x30693e.rows : [];
    const _0x21fc68 = element_228558.querySelector(".storyboard-script-table-wrap, .storyboard-script-card-grid");
    const _0x261750 = _0x21fc68 ? {
      left: _0x21fc68.scrollLeft || 0,
      top: _0x21fc68.scrollTop || 0
    } : null;
    const _0x54927d = _0x37ba54 || mergeStoryboardImageRefs(this._getStoryboardSubmitInput().imageRefs, _0x30693e.referenceImageRefs);
    const _0x163910 = this._fullscreenOverlayEl.querySelector(".storyboard-script-fullscreen-title");
    if (_0x163910) {
      _0x163910.textContent = _0x30693e.title || this._data.name || getStoryboardScriptDefaultName();
    }
    const _0x114411 = this._fullscreenOverlayEl.querySelector(".storyboard-script-fullscreen-meta");
    if (_0x114411) {
      const _0x151365 = normalizeStoryboardScriptViewMode(_0x30693e.viewMode) === "card" ? storyboardScriptText("viewMode.card") : storyboardScriptText("viewMode.list");
      const _0x5f1c42 = normalizeStoryboardScriptMediaMode(_0x30693e.mediaMode) === "video" ? storyboardScriptText("mediaMode.video") : storyboardScriptText("mediaMode.image");
      _0x114411.textContent = storyboardScriptText("fullscreen.meta", {
        count: _0x593abf.length,
        media: _0x5f1c42,
        view: _0x151365
      });
    }
    element_228558.replaceChildren();
    if (_0x593abf.length === 0) {
      element_228558.appendChild(this._createEmptyState());
      return;
    }
    const storyboardImageRefMap = buildStoryboardImageRefMap(_0x54927d);
    const element_8aee93 = normalizeStoryboardScriptViewMode(_0x30693e.viewMode) === "card" ? this._createCardView(_0x593abf, getStoryboardCardFieldsForMediaMode(_0x30693e.mediaMode, _0x593abf), storyboardImageRefMap) : this._createListView(_0x593abf, getStoryboardColumnsForMediaMode(_0x30693e.mediaMode, _0x593abf), storyboardImageRefMap, {
      selectionMode: false
    });
    element_8aee93.classList.add("storyboard-script-fullscreen-scroller");
    element_228558.appendChild(element_8aee93);
    if (_0x261750) {
      const _0xb2faa3 = () => {
        element_8aee93.scrollLeft = Math.max(0, _0x261750.left);
        element_8aee93.scrollTop = Math.max(0, _0x261750.top);
      };
      _0xb2faa3();
      if (typeof window !== "undefined" && typeof window.requestAnimationFrame === "function") {
        window.requestAnimationFrame(_0xb2faa3);
      }
    }
  }
  _renderRefBar() {
    _renderSharedRefBar(this);
  }
  _bindBodyInteractions() {
    if (!this._bodyEl) {
      return;
    }
    this._bodyEl.addEventListener("wheel", event_3509ac => {
      event_3509ac.stopPropagation();
    }, {
      passive: false
    });
    this._bodyEl.addEventListener("pointerdown", _0x27b930 => {
      const _0x223eb5 = this._getScriptState();
      if (_0x223eb5.selectionMode !== true) {
        return;
      }
      const _0x47f7d4 = _0x27b930.target instanceof Element ? _0x27b930.target : _0x27b930.target?.parentElement;
      const _0x295b96 = _0x47f7d4?.closest?.("[data-storyboard-edit-key]");
      if (!_0x295b96 || !this._bodyEl.contains(_0x295b96)) {
        return;
      }
      this._beginCellEdit(_0x295b96, {
        focus: false,
        selectAll: false
      });
    }, {
      capture: true
    });
    this._bodyEl.addEventListener("pointerdown", event_568233 => {
      const _0x319f3f = this._getScriptState();
      if (_0x319f3f.selectionMode !== true) {
        return;
      }
      event_568233.stopPropagation();
    });
    this._bodyEl.addEventListener("dblclick", event => {
      const _0x3a963e = event.target instanceof Element ? event.target : event.target?.parentElement;
      const _0xcd8031 = _0x3a963e?.closest?.("[data-storyboard-edit-key]");
      event.preventDefault();
      event.stopPropagation();
      const _0xfea6ed = this._getScriptState();
      if (_0xfea6ed.selectionMode !== true) {
        this._enterSelectionMode();
        return;
      }
      if (!_0xcd8031 || !this._bodyEl.contains(_0xcd8031)) {
        return;
      }
      this._beginCellEdit(_0xcd8031);
    });
  }
  _beginCellEdit(element_14881c, {
    focus = true,
    selectAll = true
  } = {}) {
    if (!(element_14881c instanceof HTMLElement)) {
      return;
    }
    if (this._activeCellEdit?.target === element_14881c) {
      return;
    }
    this._finishCellEdit({
      commit: true
    });
    const _0x21d6a5 = Number(element_14881c.dataset.storyboardRowIndex);
    const _0x51bf99 = String(element_14881c.dataset.storyboardEditKey || "");
    if (!Number.isInteger(_0x21d6a5) || _0x21d6a5 < 0 || !_0x51bf99) {
      return;
    }
    const storyboardRawValue = element_14881c.dataset.storyboardRawValue ?? element_14881c.textContent ?? "";
    const _0x5a4709 = event_3f0a46 => event_3f0a46.stopPropagation();
    const _0x558d6b = event_5ef30d => event_5ef30d.stopPropagation();
    const _0x34d0e4 = event => {
      event.stopPropagation();
      if (event.key === "Enter" && !event.shiftKey) {
        event.preventDefault();
        this._finishCellEdit({
          commit: true
        });
      } else if (event.key === "Escape") {
        event.preventDefault();
        this._finishCellEdit({
          commit: false
        });
      }
    };
    const _0x1a83fc = () => this._finishCellEdit({
      commit: true
    });
    const _0xc0cbab = () => {
      element_14881c.removeEventListener("pointerdown", _0x5a4709);
      element_14881c.removeEventListener("dblclick", _0x558d6b);
      element_14881c.removeEventListener("keydown", _0x34d0e4);
      element_14881c.removeEventListener("blur", _0x1a83fc);
    };
    this._activeCellEdit = {
      target: element_14881c,
      rowIndex: _0x21d6a5,
      key: _0x51bf99,
      originalText: storyboardRawValue,
      cleanup: _0xc0cbab
    };
    element_14881c.textContent = storyboardRawValue;
    element_14881c.classList.remove("storyboard-script-image-cell");
    element_14881c.classList.add("is-editing");
    element_14881c.contentEditable = "true";
    element_14881c.spellcheck = false;
    element_14881c.addEventListener("pointerdown", _0x5a4709);
    element_14881c.addEventListener("dblclick", _0x558d6b);
    element_14881c.addEventListener("keydown", _0x34d0e4);
    element_14881c.addEventListener("blur", _0x1a83fc);
    if (focus) {
      element_14881c.focus({
        preventScroll: true
      });
    }
    const _0x2285d0 = selectAll ? window.getSelection?.() : null;
    if (_0x2285d0) {
      const range = document.createRange();
      range.selectNodeContents(element_14881c);
      _0x2285d0.removeAllRanges();
      _0x2285d0.addRange(range);
    }
  }
  _finishCellEdit({
    commit: _0x4af371
  }) {
    const _activeCellEdit = this._activeCellEdit;
    if (!_activeCellEdit) {
      return;
    }
    this._activeCellEdit = null;
    _activeCellEdit.cleanup?.();
    _activeCellEdit.target.classList.remove("is-editing");
    _activeCellEdit.target.removeAttribute("contenteditable");
    _activeCellEdit.target.spellcheck = false;
    if (!_0x4af371) {
      this._restoreEditedCellDisplay(_activeCellEdit.target, _activeCellEdit.key, _activeCellEdit.originalText);
      return;
    }
    const _0xba4797 = String(_activeCellEdit.target.textContent || "").replace(/\u00a0/g, " ").trim();
    if (_0xba4797 !== _activeCellEdit.originalText) {
      this._restoreEditedCellDisplay(_activeCellEdit.target, _activeCellEdit.key, _0xba4797);
      this._updateCellValue(_activeCellEdit.rowIndex, _activeCellEdit.key, _0xba4797);
    } else if (_activeCellEdit.key === "角色图" || _activeCellEdit.key === "参考") {
      this._restoreEditedCellDisplay(_activeCellEdit.target, _activeCellEdit.key, _activeCellEdit.originalText);
    }
  }
  _restoreEditedCellDisplay(_0x41b85e, _0x1a4ad8, _0x283efb) {
    if (!(_0x41b85e instanceof HTMLElement)) {
      return;
    }
    const _0x90ceaa = this._getScriptState();
    const _0x3da37f = this._getStoryboardSubmitInput();
    const storyboardImageRefMap = buildStoryboardImageRefMap(mergeStoryboardImageRefs(_0x3da37f.imageRefs, _0x90ceaa.referenceImageRefs));
    appendStoryboardCellDisplay(_0x41b85e, _0x1a4ad8, _0x283efb, storyboardImageRefMap);
  }
  _updateCellValue(_0xa8f6e6, _0x449bd1, _0x5ab084) {
    const _0x4dacd3 = this._getScriptState();
    if (!Array.isArray(_0x4dacd3.rows) || !_0x4dacd3.rows[_0xa8f6e6]) {
      return;
    }
    const _0x19f221 = _0x4dacd3.rows.map((_0x2e38cd, _0x3989f4) => _0x3989f4 === _0xa8f6e6 ? {
      ..._0x2e38cd,
      [_0x449bd1]: _0x5ab084
    } : _0x2e38cd);
    const _0x4406b8 = serializeCanonicalStoryboardScriptJson({
      ..._0x4dacd3,
      rows: _0x19f221
    });
    const _0x5e9e1b = JSON.parse(_0x4406b8);
    const _0x1c1e7b = {
      ..._0x4dacd3,
      rows: _0x19f221,
      canonicalJson: _0x4406b8,
      title: _0x5e9e1b.title,
      detectedIntent: _0x5e9e1b.detectedIntent,
      updatedAt: Date.now()
    };
    this._data = {
      ...this._data,
      storyboardScript: _0x1c1e7b
    };
    this._skipNextStoryboardBodyRender = true;
    AppStoreDefault.updateNodeData(this.nodeId, {
      storyboardScript: _0x1c1e7b
    });
  }
  async _prepareStoryboardVideoFrames({
    submitInput: _0x5043ad,
    promptText: _0x5c7ac7,
    model: _0x49a056,
    provider: _0x349dfd
  }) {
    const _0x35c482 = Array.isArray(_0x5043ad?.videoRefs) ? _0x5043ad.videoRefs : [];
    if (_0x35c482.length === 0) {
      return {
        frameRefs: [],
        frameBatches: [],
        frameSummary: "",
        visibleFrameRefs: []
      };
    }
    const requestedStoryboardShotCount = extractRequestedStoryboardShotCount(_0x5c7ac7, {
      max: STORYBOARD_VIDEO_FRAME_LIMIT
    });
    const _0xb78d91 = requestedStoryboardShotCount || STORYBOARD_VIDEO_FRAME_LIMIT;
    const _0x624117 = Math.max(1, Math.ceil(_0xb78d91 / _0x35c482.length));
    const storyboardModelImageInputLimit = getStoryboardModelImageInputLimit(_0x49a056, _0x349dfd);
    const _0x2bf1a3 = [];
    for (const _0x3691b0 of _0x35c482) {
      if (_0x2bf1a3.length >= _0xb78d91) {
        break;
      }
      const _0x1da749 = _0xb78d91 - _0x2bf1a3.length;
      const _0x30ba12 = Math.max(1, Math.min(_0x624117, _0x1da749));
      const storyboardVideoFramesFromServer = await extractStoryboardVideoFramesFromServer(_0x3691b0.url, {
        maxFrames: _0x30ba12,
        exactCount: requestedStoryboardShotCount > 0
      });
      const _0x347e6a = Array.isArray(storyboardVideoFramesFromServer.frames) ? storyboardVideoFramesFromServer.frames : [];
      for (const _0x10dfc8 of _0x347e6a) {
        if (_0x2bf1a3.length >= _0xb78d91) {
          break;
        }
        const storyboardImagePlaceholder = getStoryboardImagePlaceholder(_0x2bf1a3.length + 1);
        const _0x83ad32 = String(_0x10dfc8.url || "").trim();
        if (!_0x83ad32) {
          continue;
        }
        const _0x44ada2 = {
          ..._0x10dfc8,
          label: storyboardImagePlaceholder,
          url: _0x83ad32,
          type: "image",
          source: "video-frame",
          videoLabel: _0x3691b0.label,
          videoUrl: _0x3691b0.url
        };
        _0x44ada2.timeRange = formatStoryboardVideoTimeRange(_0x44ada2);
        _0x2bf1a3.push(_0x44ada2);
      }
    }
    const _0x29b3cc = _0x2bf1a3.map((_0x40ccb5, _0x5ba4fa) => ({
      ..._0x40ccb5,
      sentAsImage: _0x5ba4fa < storyboardModelImageInputLimit
    }));
    return {
      frameRefs: _0x29b3cc,
      frameBatches: chunkStoryboardFrameRefs(_0x29b3cc, storyboardModelImageInputLimit),
      frameSummary: buildStoryboardVideoFrameReferenceSummary(_0x29b3cc),
      visibleFrameRefs: _0x29b3cc
    };
  }
  async _buildPayload(_0x3c2721 = null) {
    const _0x1293cb = this._getStoryboardSubmitInput(_0x3c2721);
    const promptText = _0x1293cb.promptText;
    const _0x23e72e = _0x1293cb.inputImageUrls.length > 0;
    const _0x1bfeba = _0x1293cb.inputVideoUrls.length > 0;
    if (!promptText && !_0x23e72e && !_0x1bfeba) {
      window.showToast?.(storyboardScriptText("toasts.missingPromptOrReference"), "warn");
      return null;
    }
    const storyboardScriptTextModel = resolveStoryboardScriptTextModel(this._data);
    const storyboardScriptTextProvider = resolveStoryboardScriptTextProvider(this._data);
    const sourceMode = _0x1293cb.sourceMode;
    assertVideoAnalysisModel(storyboardScriptTextModel);
    const _0x3fdcf8 = sourceMode === "video" ? await this._prepareStoryboardVideoFrames({
      submitInput: _0x1293cb,
      promptText: promptText,
      model: storyboardScriptTextModel,
      provider: storyboardScriptTextProvider
    }) : {
      frameRefs: [],
      frameBatches: [],
      frameSummary: "",
      visibleFrameRefs: []
    };
    const storyboardReferenceSummary2 = promptText || buildStoryboardReferenceSummary({
      imageLabels: _0x1293cb.imageLabels,
      videoLabels: _0x1293cb.videoLabels
    });
    const storyboardReferenceSummary = buildStoryboardReferenceSummary({
      imageLabels: _0x1293cb.imageLabels,
      videoLabels: _0x1293cb.videoLabels
    });
    let storyboardScriptTextOnlyPrompt = buildStoryboardScriptTextOnlyPrompt(promptText);
    let storyboardScriptTextOnlySystemPrompt = buildStoryboardScriptTextOnlySystemPrompt();
    if (sourceMode === "image") {
      storyboardScriptTextOnlyPrompt = buildStoryboardScriptImagePrompt(promptText, {
        imageCount: _0x1293cb.inputImageUrls.length,
        imageLabels: _0x1293cb.imageLabels
      });
      storyboardScriptTextOnlySystemPrompt = buildStoryboardScriptImageSystemPrompt();
    } else if (sourceMode === "video") {
      storyboardScriptTextOnlyPrompt = buildStoryboardScriptVideoPrompt(promptText, {
        videoCount: _0x1293cb.inputVideoUrls.length,
        videoLabels: _0x1293cb.videoLabels,
        videoFrameSummary: _0x3fdcf8.frameSummary
      });
      storyboardScriptTextOnlySystemPrompt = buildStoryboardScriptVideoSystemPrompt();
    } else if (sourceMode === "multimodal") {
      storyboardScriptTextOnlyPrompt = buildStoryboardScriptPrompt(promptText, {
        summary: storyboardReferenceSummary,
        imageCount: _0x1293cb.inputImageUrls.length,
        imageLabels: _0x1293cb.imageLabels,
        videoCount: _0x1293cb.inputVideoUrls.length,
        videoLabels: _0x1293cb.videoLabels
      });
      storyboardScriptTextOnlySystemPrompt = "";
    }
    return {
      prompt: storyboardScriptTextOnlyPrompt,
      systemPrompt: storyboardScriptTextOnlySystemPrompt,
      storyboardPrompt: storyboardReferenceSummary2,
      sourceMode: sourceMode,
      inputUrls: sourceMode === "video" ? [..._0x3fdcf8.visibleFrameRefs.filter(_0x5b3ba4 => _0x5b3ba4.sentAsImage !== false).map(_0x18be58 => _0x18be58.url).filter(Boolean), ..._0x1293cb.inputVideoUrls] : _0x1293cb.inputUrls,
      inputImageUrls: sourceMode === "video" ? _0x3fdcf8.visibleFrameRefs.filter(_0x5b4c72 => _0x5b4c72.sentAsImage !== false).map(_0x29138c => _0x29138c.url).filter(Boolean) : _0x1293cb.inputImageUrls,
      inputVideoUrls: _0x1293cb.inputVideoUrls,
      videoLabels: _0x1293cb.videoLabels,
      videoFrameRefs: _0x3fdcf8.visibleFrameRefs,
      videoFrameBatches: _0x3fdcf8.frameBatches,
      referenceImageRefs: _0x3fdcf8.visibleFrameRefs,
      rawPromptText: promptText,
      requestTimeoutMs: STORYBOARD_SCRIPT_TEXT_REQUEST_TIMEOUT_MS,
      model: storyboardScriptTextModel,
      provider: storyboardScriptTextProvider,
      nodeId: this.nodeId
    };
  }
  _createImageNodesFromSelectedStoryboards({
    startGeneration = false
  } = {}) {
    this._finishCellEdit({
      commit: true
    });
    const _data = AppStoreDefault.getState?.().nodes?.[this.nodeId] || this._data || {};
    const defaultStoryboardScriptState = createDefaultStoryboardScriptState(_data.storyboardScript || this._data.storyboardScript || {});
    const _0x654a5d = serializeCanonicalStoryboardScriptJson(defaultStoryboardScriptState);
    const _0x249b60 = JSON.parse(_0x654a5d);
    const selectedRowIndexes = getSelectedRowIndexes(defaultStoryboardScriptState);
    if (defaultStoryboardScriptState.selectionMode !== true) {
      return false;
    }
    if (selectedRowIndexes.length === 0) {
      window.showToast?.(storyboardScriptText("toasts.selectStoryboardsFirst"), "warn");
      return true;
    }
    const _0x1d2632 = selectedRowIndexes.map(_0x282310 => {
      const _0xc90a90 = defaultStoryboardScriptState.rows[_0x282310] || {};
      return {
        rowIndex: _0x282310,
        shotNo: getStoryboardRowShotNo(_0xc90a90, _0x282310),
        prompt: getStoryboardRowImagePrompt(_0xc90a90)
      };
    });
    const _0x42f9e1 = _0x1d2632.filter(payload => !payload.prompt);
    if (_0x42f9e1.length > 0) {
      window.showToast?.(storyboardScriptText("toasts.missingImagePrompt"), "warn");
      return true;
    }
    const imageModel = defaultStoryboardScriptState.imageModel || DEFAULT_IMAGE_NODE_MODEL;
    const imageProvider = defaultStoryboardScriptState.imageProvider || DEFAULT_IMAGE_NODE_PROVIDER;
    const _0x10d047 = String(defaultStoryboardScriptState.imageProviderProfileId || _data.providerProfileId || "").trim();
    const storyboardScriptTextModel = resolveStoryboardScriptTextModel({
      storyboardScript: defaultStoryboardScriptState
    });
    const storyboardScriptTextProvider = resolveStoryboardScriptTextProvider({
      storyboardScript: defaultStoryboardScriptState
    });
    const _0x3a595b = clonePlainObject(_data.generationParams);
    const _0x1fa7c3 = clonePlainObject(_data.generationParamsByModel);
    const aspectRatio = _0x3a595b?.aspectRatio || _data.aspectRatio || "自适应";
    const imageSize = _0x3a595b?.imageSize || _data.imageSize || "";
    const imageNodeSizeForAspectRatio = getImageNodeSizeForAspectRatio(aspectRatio);
    const stateSnapshot = getStateSnapshot();
    const batchSpawnLayoutNearNode = createBatchSpawnLayoutNearNode({
      nodes: stateSnapshot.nodes || {},
      anchorNode: _data,
      itemCount: _0x1d2632.length,
      itemWidth: imageNodeSizeForAspectRatio.width,
      itemHeight: imageNodeSizeForAspectRatio.height,
      maxPerLine: 5,
      padding: STORYBOARD_IMAGE_BATCH_PADDING,
      titleHeight: STORYBOARD_IMAGE_BATCH_TITLE_HEIGHT
    });
    const id = generateId("group");
    AppStoreDefault.addNode({
      id: id,
      type: "group",
      x: batchSpawnLayoutNearNode.groupX,
      y: batchSpawnLayoutNearNode.groupY,
      width: batchSpawnLayoutNearNode.groupWidth,
      height: batchSpawnLayoutNearNode.groupHeight,
      name: storyboardScriptText("imageBatchGroupName"),
      label: storyboardScriptText("imageBatchGroupName")
    });
    const _0x1f0856 = [];
    _0x1d2632.forEach((payload, _0x2073f7) => {
      const itemPosition = batchSpawnLayoutNearNode.getItemPosition(_0x2073f7);
      const id2 = generateId("ai-image");
      const _0x23fe1d = {
        id: id2,
        type: "ai-image",
        x: itemPosition.x,
        y: itemPosition.y,
        width: imageNodeSizeForAspectRatio.width,
        height: imageNodeSizeForAspectRatio.height,
        name: storyboardScriptText("imageNodeName", {
          shot: payload.shotNo || _0x2073f7 + 1
        }),
        prompt: escapePromptTextForHtml(payload.prompt),
        model: imageModel,
        provider: imageProvider,
        ...(imageProvider === "runninghub" && _0x10d047 ? {
          providerProfileId: _0x10d047
        } : {}),
        aspectRatio: aspectRatio,
        needsAutoResize: true,
        storyboardSource: {
          nodeId: this.nodeId,
          rowIndex: payload.rowIndex,
          shotNo: payload.shotNo
        }
      };
      if (_0x3a595b) {
        _0x23fe1d.generationParams = clonePlainObject(_0x3a595b);
      }
      if (_0x1fa7c3) {
        _0x23fe1d.generationParamsByModel = clonePlainObject(_0x1fa7c3);
      }
      if (imageSize) {
        _0x23fe1d.imageSize = imageSize;
      }
      AppStoreDefault.addNode(_0x23fe1d);
      _0x1f0856.push(id2);
    });
    AppStoreDefault.groupNodes(_0x1f0856, id);
    const _0x44c45a = {
      ...defaultStoryboardScriptState,
      canonicalJson: _0x654a5d,
      title: _0x249b60.title,
      detectedIntent: _0x249b60.detectedIntent,
      selectionMode: false,
      selectedRowIndexes: [],
      updatedAt: Date.now()
    };
    this._data = {
      ...this._data,
      model: storyboardScriptTextModel,
      provider: storyboardScriptTextProvider,
      storyboardScript: _0x44c45a
    };
    AppStoreDefault.updateNodeData(this.nodeId, {
      model: storyboardScriptTextModel,
      provider: storyboardScriptTextProvider,
      storyboardScript: _0x44c45a
    });
    commit();
    if (startGeneration) {
      this._startGeneratedImageNodes(_0x1f0856, {
        onStarted: () => focusStoryboardImageBatch(this.nodeId, id)
      });
    } else {
      focusStoryboardImageBatch(this.nodeId, id);
    }
    window.showToast?.(startGeneration ? storyboardScriptText("toasts.createdAndStartedImageNodes", {
      count: _0x1f0856.length
    }) : storyboardScriptText("toasts.createdImageNodes", {
      count: _0x1f0856.length
    }), "success");
    return true;
  }
  _startGeneratedImageNodes(_0x2542af = [], {
    onStarted = null
  } = {}) {
    const _0x125869 = Array.isArray(_0x2542af) ? _0x2542af.map(_0x1863fe => String(_0x1863fe || "").trim()).filter(Boolean) : [];
    if (_0x125869.length === 0) {
      return;
    }
    let _0x36715b = false;
    for (const _0x3d1b7c of _0x125869) {
      const _0x3f0976 = NodeRuntimeRegistryDefault.resolve(_0x3d1b7c, {
        store: AppStoreDefault
      });
      if (!_0x3f0976?.runGeneration) {
        _0x36715b = true;
        continue;
      }
      Promise.resolve(_0x3f0976.runGeneration()).catch(_0x36f614 => {
        console.error("[StoryboardScriptNode] auto image generation failed", _0x36f614);
      });
    }
    if (_0x36715b) {
      globalThis.window?.showToast?.(storyboardScriptText("toasts.autoStartPartialFailed"), "warn");
    }
    try {
      onStarted?.();
    } catch (error_54a9e1) {
      console.warn("[StoryboardScriptNode] post-start callback failed", error_54a9e1);
    }
  }
  runGeneration(_0x430ccc = {}) {
    return this._onGenerate(null, _0x430ccc);
  }
  cancelGeneration() {
    return {
      ok: false,
      status: "not-cancellable",
      message: "Storyboard script generation is not cancellable yet."
    };
  }
  getGenerationStatus() {
    const _data = AppStoreDefault.getState?.().nodes?.[this.nodeId] || this._data || {};
    const defaultStoryboardScriptState = createDefaultStoryboardScriptState(_data.storyboardScript || this._data.storyboardScript || {});
    const _0x4b7514 = this._isStoryboardScriptGenerating(defaultStoryboardScriptState);
    return {
      nodeId: this.nodeId,
      jobStatus: _0x4b7514 ? "running" : String(defaultStoryboardScriptState.jobStatus || "idle"),
      isGenerating: _0x4b7514,
      cancellable: false,
      resumable: false
    };
  }
  async _onGenerate(_0x3f93d4 = null, _0x1709dc = {}) {
    const _0x199710 = this._isPromptGenerateLoadingPrimed === true;
    if (this._isGeneratingScript && !_0x199710) {
      return;
    }
    this._isPromptGenerateLoadingPrimed = false;
    if (_0x1709dc?.insertPrompt === true) {
      insertPresetPromptIntoEditor({
        storeApi: AppStoreDefault,
        nodeId: this.nodeId,
        promptEl: this.promptEl,
        template: _0x3f93d4,
        inEdges: AppStoreDefault.getIncomingEdges(this.nodeId),
        nodes: AppStoreDefault.getState().nodes || {},
        allowedAssetTypes: ["text", "image", "video"]
      });
      this._updateSubmitButtonState?.();
      return;
    }
    if (shouldUsePromptPreviewForPreset(_0x3f93d4)) {
      const _0x219865 = await this._buildPayload(_0x3f93d4);
      if (!_0x219865) {
        this._updateSubmitButtonState?.();
        return;
      }
      previewPresetPromptInEditor({
        storeApi: AppStoreDefault,
        nodeId: this.nodeId,
        promptEl: this.promptEl,
        promptText: _0x219865.prompt
      });
      this._updateSubmitButtonState?.();
      return;
    }
    const _0xeed69d = this._getScriptState();
    if (_0xeed69d.selectionMode === true) {
      this._isGeneratingScript = false;
      this._syncGeneratingOverlay(false);
      this._createImageNodesFromSelectedStoryboards({
        startGeneration: true
      });
      return;
    }
    this._isGeneratingScript = true;
    if (!_0x199710) {
      this._setStoryboardGeneratingState(true);
    }
    this._syncGeneratingOverlay(true);
    await waitForStoryboardLoadingPaint();
    this._updateSubmitButtonState();
    let _0x14c3d9 = null;
    try {
      _0x14c3d9 = await this._buildPayload(_0x3f93d4);
    } catch (error_26486e) {
      this._isGeneratingScript = false;
      this._setStoryboardGeneratingState(false);
      this._updateSubmitButtonState();
      window.showToast?.(error_26486e?.message || storyboardScriptText("errors.videoPreprocessFailed"), "error");
      return;
    }
    if (!_0x14c3d9) {
      this._isGeneratingScript = false;
      this._setStoryboardGeneratingState(false);
      this._updateSubmitButtonState();
      return;
    }
    const _0x3407c5 = Date.now();
    const _0x512904 = this._getScriptState();
    const modelManifest = resolveModelManifest(_0x14c3d9.model, _0x14c3d9.provider);
    try {
      const response_4d51ce = await submitTask({
        sourceNodeId: this.nodeId,
        targetNodeId: this.nodeId,
        trigger: "node",
        taskType: "storyboard-script-generation",
        provider: _0x14c3d9.provider,
        adapterType: "modelApi",
        modelId: _0x14c3d9.model,
        executionId: modelManifest?.executionId || "storyboard-script." + _0x14c3d9.provider + "." + _0x14c3d9.model,
        payload: _0x14c3d9,
        cancellable: false,
        resumable: false,
        async: false,
        submit: () => runStoryboardScriptGenerationPayload(_0x14c3d9),
        startBuilder: () => ({
          model: _0x14c3d9.model,
          provider: _0x14c3d9.provider,
          storyboardScript: buildStoryboardScriptStatePatch({
            current: _0x512904,
            prompt: _0x14c3d9.storyboardPrompt,
            model: _0x14c3d9.model,
            provider: _0x14c3d9.provider,
            sourceMode: _0x14c3d9.sourceMode,
            status: "running",
            referenceImageRefs: _0x14c3d9.referenceImageRefs
          })
        }),
        resultBuilder: async _0x473abf => {
          const _0x283b49 = extractGeneratedText(_0x473abf).trim();
          const storyboardScriptGenerationResult = normalizeStoryboardScriptGenerationResult(_0x283b49, {
            requireMarker: true,
            sourceMode: _0x14c3d9.sourceMode
          });
          if (!storyboardScriptGenerationResult.ok) {
            throw new Error(storyboardScriptText("errors.invalidJsonSwitchModel"));
          }
          return {
            name: storyboardScriptGenerationResult.title || this._data.name || getStoryboardScriptDefaultName(),
            model: _0x14c3d9.model,
            provider: _0x14c3d9.provider,
            storyboardScript: buildStoryboardScriptStatePatch({
              current: _0x512904,
              prompt: _0x14c3d9.storyboardPrompt,
              model: _0x14c3d9.model,
              provider: _0x14c3d9.provider,
              sourceMode: _0x14c3d9.sourceMode,
              normalized: storyboardScriptGenerationResult,
              status: "success",
              referenceImageRefs: _0x14c3d9.referenceImageRefs
            })
          };
        },
        failureBuilder: _0x23e77f => ({
          storyboardScript: buildStoryboardScriptStatePatch({
            current: _0x512904,
            prompt: _0x14c3d9.storyboardPrompt,
            model: _0x14c3d9.model,
            provider: _0x14c3d9.provider,
            sourceMode: _0x14c3d9.sourceMode,
            status: "error",
            error: _0x23e77f?.message || storyboardScriptText("errors.generationFailed"),
            referenceImageRefs: _0x14c3d9.referenceImageRefs
          })
        }),
        parseError: _0x15e14c => _0x15e14c?.message || storyboardScriptText("errors.generationFailed")
      }, {
        store: AppStoreDefault,
        startedAt: _0x3407c5
      });
      if (response_4d51ce.status === "failed") {
        window.showToast?.(response_4d51ce.error?.message || storyboardScriptText("errors.generationFailed"), "error");
      }
    } finally {
      this._isGeneratingScript = false;
      this._updateSubmitButtonState();
    }
  }
  async _downloadScriptTable() {
    this._finishCellEdit({
      commit: true
    });
    const _0x5ea405 = this._getScriptState();
    if (!Array.isArray(_0x5ea405.rows) || _0x5ea405.rows.length === 0) {
      window.showToast?.(storyboardScriptText("toasts.noDownloadData"), "warn");
      return;
    }
    const _0x3ff19b = serializeCanonicalStoryboardScriptJson(_0x5ea405);
    const _0x4f96f5 = JSON.parse(_0x3ff19b);
    const _0x39e4d8 = {
      ..._0x5ea405,
      canonicalJson: _0x3ff19b,
      title: _0x4f96f5.title,
      detectedIntent: _0x4f96f5.detectedIntent,
      updatedAt: Date.now()
    };
    this._data = {
      ...this._data,
      storyboardScript: _0x39e4d8
    };
    AppStoreDefault.updateNodeData(this.nodeId, {
      storyboardScript: _0x39e4d8
    });
    const _0x79d3fd = STORYBOARD_SCRIPT_COLUMNS.map(_0x509b9b => ({
      ..._0x509b9b,
      label: getStoryboardColumnLabel(_0x509b9b.key, _0x509b9b.label)
    }));
    const _0x28b3e2 = serializeStoryboardScriptRowsToCsv(_0x39e4d8.rows, _0x79d3fd);
    const _0x146b30 = sanitizeExportFileName(_0x39e4d8.title || this._data.name || getStoryboardScriptDefaultName());
    try {
      const _0x2c1074 = await saveTextDownload({
        filename: _0x146b30 + "_" + formatExportTimestamp() + ".csv",
        content: _0x28b3e2,
        mimeType: STORYBOARD_SCRIPT_TABLE_EXPORT_MIME,
        title: storyboardScriptText("toolbar.downloadTable"),
        filterName: "CSV"
      });
      if (_0x2c1074?.canceled) {
        return;
      }
    } catch (error_4b8a) {
      window.showToast?.(String(error_4b8a?.message || error_4b8a), "error");
      return;
    }
    window.showToast?.(storyboardScriptText("toasts.downloadedTable"), "success");
  }
  _getStoryboardViewScrollKey(_0x489971, _0x570b76 = "") {
    const storyboardScriptMediaMode = normalizeStoryboardScriptMediaMode(_0x489971?.mediaMode);
    const storyboardScriptViewMode = normalizeStoryboardScriptViewMode(_0x570b76 || _0x489971?.viewMode);
    return storyboardScriptMediaMode + ":" + storyboardScriptViewMode;
  }
  _getCurrentStoryboardScroller() {
    return this._bodyEl?.querySelector?.(".storyboard-script-table-wrap, .storyboard-script-card-grid");
  }
  _rememberStoryboardViewScroll(_0x3e11a1, _0x3cc434, _0x15d991 = "") {
    if (!(_0x3e11a1 instanceof HTMLElement)) {
      return;
    }
    const _0x21412d = this._getStoryboardViewScrollKey(_0x3cc434, _0x15d991);
    this._storyboardViewScrollByKey.set(_0x21412d, {
      left: _0x3e11a1.scrollLeft,
      top: _0x3e11a1.scrollTop
    });
  }
  _captureStoryboardViewScroll(_0x20165c) {
    const element_2d351c = this._getCurrentStoryboardScroller();
    if (!(element_2d351c instanceof HTMLElement)) {
      return;
    }
    const _0x5536ce = element_2d351c.classList.contains("storyboard-script-card-grid") ? "card" : "list";
    this._rememberStoryboardViewScroll(element_2d351c, _0x20165c, _0x5536ce);
  }
  _bindStoryboardViewScrollMemory(element_4b3388, _0x1a8811) {
    if (!(element_4b3388 instanceof HTMLElement)) {
      return;
    }
    if (element_4b3388.dataset.storyboardScrollMemoryBound === "true") {
      return;
    }
    element_4b3388.dataset.storyboardScrollMemoryBound = "true";
    element_4b3388.addEventListener("scroll", () => this._rememberStoryboardViewScroll(element_4b3388, _0x1a8811), {
      passive: true
    });
  }
  _restoreStoryboardViewScroll(_0x45b9bb, _0x3c0fc4) {
    if (!(_0x45b9bb instanceof HTMLElement)) {
      return;
    }
    const _0x3b7361 = this._getStoryboardViewScrollKey(_0x3c0fc4);
    const _0x2a94bb = this._storyboardViewScrollByKey.get(_0x3b7361);
    if (!_0x2a94bb) {
      return;
    }
    const _0x49ec69 = () => {
      const _0x3c6980 = Math.max(0, _0x45b9bb.scrollWidth - _0x45b9bb.clientWidth);
      const _0x5bccb6 = Math.max(0, _0x45b9bb.scrollHeight - _0x45b9bb.clientHeight);
      _0x45b9bb.scrollLeft = Math.min(_0x3c6980, Math.max(0, _0x2a94bb.left || 0));
      _0x45b9bb.scrollTop = Math.min(_0x5bccb6, Math.max(0, _0x2a94bb.top || 0));
    };
    _0x49ec69();
    if (typeof window !== "undefined" && typeof window.requestAnimationFrame === "function") {
      window.requestAnimationFrame(_0x49ec69);
    }
  }
  _render() {
    if (!this._bodyEl) {
      return;
    }
    const _0x30ab5e = this._getScriptState();
    const _0x289365 = this._isStoryboardScriptGenerating(_0x30ab5e);
    this._captureStoryboardViewScroll(_0x30ab5e);
    this._syncModeButtons(_0x30ab5e.viewMode, _0x30ab5e.mediaMode);
    this._syncSelectionModeUi(_0x30ab5e);
    this._updateSubmitButtonState();
    const _0x9d074a = this._getStoryboardSubmitInput();
    const _0x45cd61 = mergeStoryboardImageRefs(_0x9d074a.imageRefs, _0x30ab5e.referenceImageRefs);
    const storyboardBodyRenderSignature = buildStoryboardBodyRenderSignature(_0x30ab5e, _0x45cd61);
    const _0x5aee2d = this._getCurrentStoryboardScroller();
    const _0x5d142b = _0x5aee2d instanceof HTMLElement && (this._storyboardBodyRenderSignature === storyboardBodyRenderSignature || this._skipNextStoryboardBodyRender === true);
    if (_0x5d142b) {
      this._storyboardBodyRenderSignature = storyboardBodyRenderSignature;
      this._skipNextStoryboardBodyRender = false;
      this._bindStoryboardViewScrollMemory(_0x5aee2d, _0x30ab5e);
      this._syncListSelectionState(_0x30ab5e);
      this._syncGeneratingOverlay(_0x289365);
      this._renderFullscreenContent(_0x30ab5e, _0x45cd61);
      return;
    }
    this._skipNextStoryboardBodyRender = false;
    this._storyboardBodyRenderSignature = storyboardBodyRenderSignature;
    this._bodyEl.replaceChildren();
    if (_0x30ab5e.rows.length === 0) {
      this._bodyEl.appendChild(this._createEmptyState());
      this._syncGeneratingOverlay(_0x289365);
      this._renderFullscreenContent(_0x30ab5e, _0x45cd61);
      return;
    }
    const storyboardImageRefMap = buildStoryboardImageRefMap(_0x45cd61);
    let _0x507491 = null;
    if (_0x30ab5e.viewMode === "card") {
      _0x507491 = this._createCardView(_0x30ab5e.rows, getStoryboardCardFieldsForMediaMode(_0x30ab5e.mediaMode, _0x30ab5e.rows), storyboardImageRefMap);
      this._bodyEl.appendChild(_0x507491);
    } else {
      _0x507491 = this._createListView(_0x30ab5e.rows, getStoryboardColumnsForMediaMode(_0x30ab5e.mediaMode, _0x30ab5e.rows), storyboardImageRefMap);
      this._bodyEl.appendChild(_0x507491);
    }
    this._bindStoryboardViewScrollMemory(_0x507491, _0x30ab5e);
    this._restoreStoryboardViewScroll(_0x507491, _0x30ab5e);
    this._syncListSelectionState(_0x30ab5e);
    this._syncGeneratingOverlay(_0x289365);
    this._renderFullscreenContent(_0x30ab5e, _0x45cd61);
  }
  _createEmptyState() {
    const element = document.createElement("div");
    element.className = "storyboard-script-empty";
    const element2 = document.createElement("div");
    element2.className = "storyboard-script-empty-title";
    element2.textContent = storyboardScriptText("empty.title");
    const element3 = document.createElement("div");
    element3.className = "storyboard-script-empty-hint";
    element3.textContent = storyboardScriptText("empty.hint");
    element.appendChild(element2);
    element.appendChild(element3);
    return element;
  }
  _createListView(_0x3c155f, _0x4987bc = STORYBOARD_SCRIPT_COLUMNS, _0x2aafd4 = new Map(), {
    selectionMode: _0x1e9e89 = null
  } = {}) {
    const element = document.createElement("div");
    element.className = "storyboard-script-table-wrap custom-scrollbar";
    const _0x5c0bed = this._getScriptState();
    const _0x56ea1a = _0x1e9e89 == null ? _0x5c0bed.selectionMode === true : _0x1e9e89 === true;
    const _0x13c503 = _0x56ea1a ? getSelectedRowIndexes(_0x5c0bed) : [];
    const set = new Set(_0x13c503);
    const _0xe95856 = _0x3c155f.length > 0 && _0x13c503.length === _0x3c155f.length;
    const element2 = document.createElement("table");
    element2.className = "storyboard-script-table";
    element2.classList.toggle("is-selection-mode", _0x56ea1a);
    const element3 = document.createElement("thead");
    const element4 = document.createElement("tr");
    if (_0x56ea1a) {
      const element5 = document.createElement("th");
      element5.scope = "col";
      element5.className = "storyboard-script-select-cell storyboard-script-select-cell--head";
      const element6 = document.createElement("input");
      element6.type = "checkbox";
      element6.className = "storyboard-script-select-checkbox storyboard-script-select-all";
      element6.checked = _0xe95856;
      element6.indeterminate = _0x13c503.length > 0 && !_0xe95856;
      element6.setAttribute("aria-label", storyboardScriptText("selectAllAria"));
      element6.addEventListener("pointerdown", event_25cabe => {
        event_25cabe.stopPropagation();
      });
      element6.addEventListener("click", event_d4a528 => {
        event_d4a528.stopPropagation();
        this._setAllRowsSelected(element6.checked);
      });
      element5.appendChild(element6);
      element4.appendChild(element5);
    }
    _0x4987bc.forEach(_0x304e01 => {
      const element5 = document.createElement("th");
      element5.scope = "col";
      element5.dataset.storyboardColumnDensity = resolveStoryboardColumnDensity(_0x304e01.key);
      element5.textContent = getStoryboardColumnLabel(_0x304e01.key, _0x304e01.label);
      element4.appendChild(element5);
    });
    element3.appendChild(element4);
    const element5 = document.createElement("tbody");
    _0x3c155f.forEach((_0xbaace7, _0x3d4efb) => {
      const element6 = document.createElement("tr");
      element6.dataset.storyboardRowIndex = String(_0x3d4efb);
      if (_0x56ea1a) {
        const element7 = document.createElement("td");
        element7.className = "storyboard-script-select-cell";
        const element8 = document.createElement("input");
        element8.type = "checkbox";
        element8.className = "storyboard-script-select-checkbox";
        element8.checked = set.has(_0x3d4efb);
        element8.setAttribute("aria-label", storyboardScriptText("selectRowAria", {
          index: _0x3d4efb + 1
        }));
        element8.addEventListener("pointerdown", event_33cb9d => {
          event_33cb9d.stopPropagation();
        });
        element8.addEventListener("click", event_3696ae => {
          event_3696ae.stopPropagation();
          this._toggleRowSelection(_0x3d4efb, element8.checked);
        });
        element7.appendChild(element8);
        element6.appendChild(element7);
      }
      _0x4987bc.forEach(_0x172857 => {
        const element7 = document.createElement("td");
        element7.className = "storyboard-script-editable";
        element7.dataset.storyboardRowIndex = String(_0x3d4efb);
        element7.dataset.storyboardEditKey = _0x172857.key;
        element7.dataset.storyboardColumnDensity = resolveStoryboardColumnDensity(_0x172857.key);
        appendStoryboardCellDisplay(element7, _0x172857.key, _0xbaace7[_0x172857.key], _0x2aafd4);
        element6.appendChild(element7);
      });
      element5.appendChild(element6);
    });
    element2.appendChild(element3);
    element2.appendChild(element5);
    element.appendChild(element2);
    return element;
  }
  _syncListSelectionState(_0x44ae38 = this._getScriptState()) {
    const _0x570e28 = _0x44ae38.selectionMode === true;
    const _0x2cfbb9 = _0x570e28 ? getSelectedRowIndexes(_0x44ae38) : [];
    const set = new Set(_0x2cfbb9);
    const element_49b87c = this._bodyEl?.querySelector?.(".storyboard-script-table");
    if (!(element_49b87c instanceof HTMLElement)) {
      return;
    }
    element_49b87c.classList.toggle("is-selection-mode", _0x570e28);
    const isArray = _0x570e28 && Array.isArray(_0x44ae38.rows) && _0x44ae38.rows.length > 0 && _0x2cfbb9.length === _0x44ae38.rows.length;
    const _0x49114e = element_49b87c.querySelector(".storyboard-script-select-all");
    if (_0x49114e instanceof HTMLInputElement) {
      _0x49114e.checked = isArray;
      _0x49114e.indeterminate = _0x570e28 && _0x2cfbb9.length > 0 && !isArray;
    }
    element_49b87c.querySelectorAll("tbody tr").forEach((element_33ac52, _0x4abb54) => {
      if (!(element_33ac52 instanceof HTMLElement)) {
        return;
      }
      const _0xaafe0f = Number(element_33ac52.dataset.storyboardRowIndex || _0x4abb54);
      const _0x46ad88 = set.has(_0xaafe0f);
      const _0x5c488e = element_33ac52.querySelector(".storyboard-script-select-checkbox");
      if (_0x5c488e instanceof HTMLInputElement) {
        _0x5c488e.checked = _0x46ad88;
      }
    });
  }
  _createCardView(_0x4da538, _0x190620 = CARD_FIELDS, _0x9a900 = new Map()) {
    const element = document.createElement("div");
    element.className = "storyboard-script-card-grid custom-scrollbar";
    _0x4da538.forEach((_0x4487cd, _0x2b64e7) => {
      const element2 = document.createElement("article");
      element2.className = "storyboard-script-card";
      const element3 = document.createElement("div");
      element3.className = "storyboard-script-card-head";
      const element4 = document.createElement("span");
      element4.className = "storyboard-script-shot storyboard-script-editable";
      element4.dataset.storyboardRowIndex = String(_0x2b64e7);
      element4.dataset.storyboardEditKey = "镜号";
      element4.textContent = formatCellValue(_0x4487cd.镜号) || storyboardScriptText("shotFallback", {
        index: _0x2b64e7 + 1
      });
      element3.appendChild(element4);
      const cellValue = formatCellValue(_0x4487cd.时长);
      if (cellValue) {
        const element5 = document.createElement("span");
        element5.className = "storyboard-script-duration storyboard-script-editable";
        element5.dataset.storyboardRowIndex = String(_0x2b64e7);
        element5.dataset.storyboardEditKey = "时长";
        element5.textContent = cellValue;
        element3.appendChild(element5);
      }
      element2.appendChild(element3);
      _0x190620.forEach(_0x47124a => {
        const cellValue2 = formatCellValue(_0x4487cd[_0x47124a]);
        if (!cellValue2) {
          return;
        }
        const element5 = document.createElement("div");
        element5.className = "storyboard-script-card-field";
        const element6 = document.createElement("span");
        element6.className = "storyboard-script-card-label";
        element6.textContent = getStoryboardColumnLabel(_0x47124a, _0x47124a);
        const element7 = document.createElement("span");
        element7.className = "storyboard-script-card-value storyboard-script-editable";
        element7.dataset.storyboardRowIndex = String(_0x2b64e7);
        element7.dataset.storyboardEditKey = _0x47124a;
        appendStoryboardCellDisplay(element7, _0x47124a, cellValue2, _0x9a900);
        element5.appendChild(element6);
        element5.appendChild(element7);
        element2.appendChild(element5);
      });
      element.appendChild(element2);
    });
    return element;
  }
  update(payload) {
    this._data = payload || {};
    if (this.promptEl && document.activeElement !== this.promptEl && payload?.prompt !== undefined) {
      const _0x126b17 = sanitizePromptHtml(payload.prompt || "");
      if (this.promptEl?.innerHTML !== _0x126b17) {
        this.promptEl.innerHTML = _0x126b17;
        _rehydratePromptPills(this);
      }
    }
    this._syncPromptBoxSizeFromData?.(payload);
    this._renderRefBar();
    this._render();
  }
  unmount() {
    this._closeFullscreenScript();
    this._finishCellEdit({
      commit: true
    });
    this._flushPromptHtmlCommit?.();
    this._unbindRefThumbHoverPreview?.();
    this._unbindRefThumbHoverPreview = null;
    this._unbindOutsideSelectionCancel();
    this._unbindStoryboardImageModelTrigger();
    this._removeStoryboardImageModelMenu();
    this._storyboardImageSchemaCleanup?.();
    this._storyboardImageSchemaCleanup = null;
    this._sharedPanelCleanup?.();
  }
}
