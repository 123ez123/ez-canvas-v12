import { renderAudioPlaybackSurface } from "../../components/audio-node/audioPlaybackSurface.js";
import { renderGenerationErrorCardMarkup } from "../../components/generationErrorCard.js";
import { localPathToUrl } from "../../utils/localMediaPath.js";
import { getWorkspaceAssetAppearances, getWorkspaceAssetBaseAppearance } from "../workspaceAssetAppearance.js";
import { renderPersonReplacementVoicePreviewPlayer } from "./personReplacementAssetPresentation.js";
import { normalizePersonReplacementVoiceLayout } from "./personReplacementProjectSession.js";
import { isPersonReplacementVoiceSeparationActive, resolvePersonReplacementVoiceSeparationState } from "./personReplacementVoiceSeparationState.js";
function normalizeText(_0x39a044) {
  return String(_0x39a044 ?? "").trim();
}
function escapeHtml(_0x41bd67) {
  return String(_0x41bd67 ?? "").replaceAll("&", "&amp;").replaceAll("<", "&lt;").replaceAll(">", "&gt;").replaceAll("\"", "&quot;").replaceAll("'", "&apos;");
}
function normalizeMediaUrl(_0x4043f6) {
  const text = normalizeText(_0x4043f6);
  if (!text) {
    return "";
  }
  return localPathToUrl(text) || text;
}
function formatClock(_0x5971dc) {
  const _0x341e7d = Math.max(0, Number(_0x5971dc) || 0);
  const _0x386a55 = Math.floor(_0x341e7d / 60);
  const _0x317cc4 = Math.floor(_0x341e7d % 60);
  return String(_0x386a55).padStart(2, "0") + ":" + String(_0x317cc4).padStart(2, "0");
}
function getCharacterAppearance(_0x6f756f = {}) {
  const workspaceAssetAppearances = getWorkspaceAssetAppearances(_0x6f756f);
  return getWorkspaceAssetBaseAppearance(_0x6f756f) || workspaceAssetAppearances[0] || null;
}
function getCharacterVoiceUrl(_0x3ad679 = {}) {
  return normalizeMediaUrl(_0x3ad679.voiceReference?.audioUrl || _0x3ad679.voiceReference?.localPath || _0x3ad679.voiceRef);
}
export function getPersonReplacementVoiceCloneCharacters(_0x153f0f = {}) {
  if (Array.isArray(_0x153f0f.characters)) {
    return _0x153f0f.characters;
  } else {
    return [];
  }
}
export function renderPersonReplacementVoiceCloneCharacterCards(_0x41de52) {
  const personReplacementVoiceCloneCharacters = getPersonReplacementVoiceCloneCharacters(_0x41de52);
  return personReplacementVoiceCloneCharacters.map(_0xca9c40 => {
    const characterAppearance = getCharacterAppearance(_0xca9c40);
    const mediaUrl = normalizeMediaUrl(characterAppearance?.imageUrl);
    const characterVoiceUrl = getCharacterVoiceUrl(_0xca9c40);
    const _0x488bc7 = Boolean(characterVoiceUrl);
    const _0x5bbc10 = renderPersonReplacementVoicePreviewPlayer({
      ..._0xca9c40,
      kind: "character"
    }, {
      className: "person-replacement-voice-asset-preview",
      showWaveform: false
    });
    return "<article class=\"person-replacement-voice-asset-shell" + (_0x488bc7 ? " has-audio" : " is-missing-audio") + "\">\n      <button type=\"button\" class=\"person-replacement-voice-asset-card" + (_0x488bc7 ? " has-audio" : " is-missing-audio") + "\" data-person-replacement-action=\"select-voice-asset\" data-person-replacement-voice-asset-id=\"" + escapeHtml(_0xca9c40.id) + "\" data-character-id=\"" + escapeHtml(_0xca9c40.id) + "\" " + (_0x488bc7 ? "draggable=\"true\"" : "disabled") + " aria-label=\"" + escapeHtml(_0x488bc7 ? "加载" + _0xca9c40.name + "的人物音频" : _0xca9c40.name + "无音频") + "\">\n        <span class=\"person-replacement-voice-asset-image\">" + (mediaUrl ? "<img src=\"" + escapeHtml(mediaUrl) + "\" alt=\"" + escapeHtml(_0xca9c40.name) + "\">" : "<span aria-hidden=\"true\">人</span>") + "</span>\n        <span class=\"person-replacement-voice-asset-copy\"><strong>" + escapeHtml(_0xca9c40.name) + "</strong><small>" + (_0x488bc7 ? "选择人物素材，使用对应声音" : "无音频") + "</small></span>\n        <span class=\"person-replacement-voice-asset-status" + (_0x488bc7 ? " is-ready" : " is-empty") + "\">" + (_0x488bc7 ? "可用" : "无音频") + "</span>\n      </button>\n      " + _0x5bbc10 + "\n    </article>";
  }).join("");
}
function renderVoiceCloneCharacterAssets(_0x37a4e6) {
  const _0x223ca9 = renderPersonReplacementVoiceCloneCharacterCards(_0x37a4e6);
  return "<aside class=\"person-replacement-voice-assets\" aria-label=\"人物音频素材\">\n    <header class=\"person-replacement-voice-column-heading\"><strong>人物素材</strong><small>显示当前项目的全部人物</small></header>\n    <div class=\"person-replacement-voice-asset-list\">" + (_0x223ca9 || "<p class=\"person-replacement-inline-empty\">暂无人物素材</p>") + "</div>\n    <p class=\"person-replacement-voice-column-hint\">点击右侧句子的“+”后选择高亮人物，也可将人物直接拖入“+”。</p>\n  </aside>";
}
export function renderPersonReplacementVoiceCloneSourceCards(_0x3f3cf2) {
  const _0x224722 = Array.isArray(_0x3f3cf2.sources) ? _0x3f3cf2.sources : [];
  const _0x18c2d0 = Array.isArray(_0x3f3cf2.shots) ? _0x3f3cf2.shots : [];
  return _0x224722.map((_0x1bdd05, _0xfcc1be) => {
    const _0x402c08 = _0x1bdd05.id === _0x3f3cf2.workspace.selectedVoiceSourceId;
    const keyframeRef = _0x18c2d0.find(_0x332c48 => _0x332c48?.sourceId === _0x1bdd05.id && _0x332c48?.keyframeRef)?.keyframeRef || "";
    const mediaUrl = normalizeMediaUrl(_0x1bdd05.thumbnailRef || keyframeRef);
    const mediaUrl2 = normalizeMediaUrl(_0x3f3cf2.sourcePreviewRefs?.[_0x1bdd05.id] || _0x1bdd05.videoRef);
    const mediaUrl3 = normalizeMediaUrl(_0x1bdd05.videoRef);
    const personReplacementVoiceSeparationState = resolvePersonReplacementVoiceSeparationState(_0x3f3cf2, _0x1bdd05.id);
    const isPersonReplacementVoiceSeparationActive2 = isPersonReplacementVoiceSeparationActive(personReplacementVoiceSeparationState);
    const mediaUrl4 = normalizeMediaUrl(personReplacementVoiceSeparationState.vocalsAudioRef || personReplacementVoiceSeparationState.vocalsAudioUrl);
    const _0x4bf850 = Boolean(mediaUrl4);
    const fileName = _0x1bdd05.fileName || "视频 " + (_0xfcc1be + 1);
    const _0x3f3144 = Number(_0x1bdd05.durationSec);
    const _0xa7d1f = Number.isFinite(_0x3f3144) && _0x3f3144 > 0 ? formatClock(_0x3f3144) : "完整视频";
    const _0x10f88e = mediaUrl ? "<img src=\"" + escapeHtml(mediaUrl) + "\" alt=\"" + escapeHtml(fileName + " 视频封面") + "\" decoding=\"async\" draggable=\"false\">" : mediaUrl2 ? "<video muted playsinline preload=\"metadata\" src=\"" + escapeHtml(mediaUrl2) + "\"></video>" : "<span aria-hidden=\"true\">视频</span>";
    const _0x45e33b = renderAudioPlaybackSurface({
      audioUrl: mediaUrl3,
      className: "person-replacement-voice-source-player",
      playLabel: "播放" + fileName + "的原始声音",
      pauseLabel: "暂停" + fileName + "的原始声音",
      dataAttributes: {
        "data-person-replacement-voice-track": "original",
        "data-person-replacement-voice-track-source-id": _0x1bdd05.id
      }
    });
    const _0x4b479b = _0x4bf850 ? renderAudioPlaybackSurface({
      audioUrl: mediaUrl4,
      className: "person-replacement-voice-source-player is-clean-voice",
      playLabel: "播放" + fileName + "的清晰人声",
      pauseLabel: "暂停" + fileName + "的清晰人声",
      dataAttributes: {
        "data-person-replacement-voice-track": "vocals",
        "data-person-replacement-voice-track-source-id": _0x1bdd05.id
      }
    }) : "";
    const _0x5eb66f = isPersonReplacementVoiceSeparationActive2 ? "提取清晰人声" : _0x4bf850 ? "已提取清晰人声" : personReplacementVoiceSeparationState.status === "failed" ? "重试" : "提取清晰人声";
    const _0x5b4d8d = isPersonReplacementVoiceSeparationActive2 ? _0x4bf850 ? "正在更新，当前继续使用上次结果" : "正在分离人声与背景声…" : _0x4bf850 ? "已自动设为声音克隆输入" : "";
    const _0x36c394 = personReplacementVoiceSeparationState.status === "failed" ? personReplacementVoiceSeparationState.error || "提取失败，请重试" : "";
    const _0x259f47 = _0x36c394 ? renderGenerationErrorCardMarkup({
      errorMessage: _0x36c394,
      title: "提取失败",
      className: "person-replacement-voice-error-card",
      role: "alert"
    }) : "";
    const _0x3dfb90 = isPersonReplacementVoiceSeparationActive2 ? "正在提取清晰人声，点击可取消" : _0x4bf850 ? "已提取清晰人声，点击可重新提取" : _0x5eb66f;
    const _0x7dd25a = isPersonReplacementVoiceSeparationActive2 ? "<span class=\"storyboard-script-loading-spinner person-replacement-voice-extraction-spinner\" aria-hidden=\"true\"></span>" : "";
    return "<article class=\"person-replacement-voice-source-shell" + (_0x402c08 ? " is-selected" : "") + (isPersonReplacementVoiceSeparationActive2 ? " is-extracting" : "") + "\" data-person-replacement-voice-source-shell data-source-id=\"" + escapeHtml(_0x1bdd05.id) + "\">\n      <div class=\"person-replacement-voice-source-summary\">\n        <button type=\"button\" class=\"person-replacement-voice-source-card" + (_0x402c08 ? " is-selected" : "") + "\" data-person-replacement-action=\"select-voice-source\" data-source-id=\"" + escapeHtml(_0x1bdd05.id) + "\" aria-pressed=\"" + _0x402c08 + "\" aria-label=\"" + escapeHtml("检测完整原始视频：" + fileName) + "\">\n          <span class=\"person-replacement-voice-source-thumb\">" + _0x10f88e + "</span>\n          <span class=\"person-replacement-voice-source-copy\"><strong>" + escapeHtml(fileName) + "</strong><small>" + escapeHtml(_0xa7d1f) + " · 原始上传</small></span>\n          <span class=\"person-replacement-voice-source-state\">" + (_0x402c08 ? "当前" : "选择") + "</span>\n        </button>\n        <button type=\"button\" class=\"person-replacement-voice-extraction-action" + (isPersonReplacementVoiceSeparationActive2 ? " is-cancel is-loading" : "") + (_0x4bf850 && !isPersonReplacementVoiceSeparationActive2 ? " is-success" : "") + "\" data-person-replacement-action=\"" + (isPersonReplacementVoiceSeparationActive2 ? "cancel-voice-separation" : "extract-clean-voice") + "\" data-source-id=\"" + escapeHtml(_0x1bdd05.id) + "\" title=\"" + escapeHtml(_0x3dfb90) + "\" aria-label=\"" + escapeHtml(_0x3dfb90) + "\" aria-busy=\"" + isPersonReplacementVoiceSeparationActive2 + "\"" + (mediaUrl3 ? "" : " disabled") + ">" + _0x7dd25a + "<span>" + escapeHtml(_0x5eb66f) + "</span></button>\n      </div>\n      <div class=\"person-replacement-voice-source-details\">\n        <section class=\"person-replacement-voice-track\" aria-label=\"原始声音\">\n          <div class=\"person-replacement-voice-track-heading\"><strong>原始声音</strong><small>来自完整原始视频</small></div>\n          " + _0x45e33b + "\n        </section>\n        " + (_0x4bf850 ? "<section class=\"person-replacement-voice-track is-clean-voice\" aria-label=\"清晰人声\">\n          <div class=\"person-replacement-voice-track-heading\"><strong>清晰人声</strong><span>克隆输入</span></div>\n          " + _0x4b479b + "\n        </section>" : "") + "\n        " + _0x259f47 + "\n        " + (_0x5b4d8d ? "<footer class=\"person-replacement-voice-extraction-footer\"><span class=\"person-replacement-voice-extraction-status\" title=\"" + escapeHtml(_0x5b4d8d) + "\">" + escapeHtml(_0x5b4d8d) + "</span></footer>" : "") + "\n      </div>\n    </article>";
  }).join("");
}
function renderVoiceCloneSources(_0x52a0d9) {
  const _0x73ad7e = renderPersonReplacementVoiceCloneSourceCards(_0x52a0d9);
  return "<aside class=\"person-replacement-voice-sources\" aria-label=\"原始上传视频\">\n    <header class=\"person-replacement-voice-column-heading\"><strong>原始视频</strong><small>声音检测始终使用最初上传的完整视频</small></header>\n    <div class=\"person-replacement-voice-source-list\">" + (_0x73ad7e || "<p class=\"person-replacement-inline-empty\">请先在项目首页上传视频</p>") + "</div>\n  </aside>";
}
function renderVoiceLayoutSplitter(_0x2f45d0, _0x4d7221) {
  const _0x1723d7 = _0x2f45d0 === "assets";
  const _0x40de86 = _0x1723d7 ? _0x4d7221.assetsEnd : _0x4d7221.sourcesEnd;
  const _0x2d0ba5 = _0x1723d7 ? 16 : _0x4d7221.assetsEnd + 16;
  const _0x1b20d2 = _0x1723d7 ? _0x4d7221.sourcesEnd - 16 : 60;
  const _0xb4d411 = _0x1723d7 ? "调整原始视频栏宽度" : "调整人物素材栏宽度";
  return "<div class=\"person-replacement-voice-layout-splitter panel-resize-handle panel-resize-handle--transient is-" + _0x2f45d0 + "\" data-person-replacement-voice-layout-splitter=\"" + _0x2f45d0 + "\" role=\"separator\" aria-orientation=\"vertical\" aria-label=\"" + _0xb4d411 + "\" aria-valuemin=\"" + Math.round(_0x2d0ba5) + "\" aria-valuemax=\"" + Math.round(_0x1b20d2) + "\" aria-valuenow=\"" + Math.round(_0x40de86) + "\" tabindex=\"0\"></div>";
}
export function applyPersonReplacementVoiceLayoutToElement(_0x3b796e, _0x341b89) {
  const personReplacementVoiceLayout = normalizePersonReplacementVoiceLayout(_0x341b89);
  _0x3b796e?.style?.setProperty?.("--person-replacement-voice-assets-end", personReplacementVoiceLayout.assetsEnd + "%");
  _0x3b796e?.style?.setProperty?.("--person-replacement-voice-sources-end", personReplacementVoiceLayout.sourcesEnd + "%");
  const _0x4db41d = _0x3b796e?.querySelector?.("[data-person-replacement-voice-layout-splitter=\"assets\"]");
  const _0x48672a = _0x3b796e?.querySelector?.("[data-person-replacement-voice-layout-splitter=\"sources\"]");
  _0x4db41d?.setAttribute?.("aria-valuemax", String(Math.round(personReplacementVoiceLayout.sourcesEnd - 16)));
  _0x4db41d?.setAttribute?.("aria-valuenow", String(Math.round(personReplacementVoiceLayout.assetsEnd)));
  _0x48672a?.setAttribute?.("aria-valuemin", String(Math.round(personReplacementVoiceLayout.assetsEnd + 16)));
  _0x48672a?.setAttribute?.("aria-valuenow", String(Math.round(personReplacementVoiceLayout.sourcesEnd)));
  return personReplacementVoiceLayout;
}
export function renderPersonReplacementVoiceClonePage(_0x9431ce, {
  footerHtml = ""
} = {}) {
  const personReplacementVoiceLayout = normalizePersonReplacementVoiceLayout(_0x9431ce.workspace.voiceLayout);
  return "<div class=\"person-replacement-voice-page\">\n    <div class=\"person-replacement-voice-layout\" data-person-replacement-voice-layout style=\"--person-replacement-voice-assets-end:" + personReplacementVoiceLayout.assetsEnd + "%;--person-replacement-voice-sources-end:" + personReplacementVoiceLayout.sourcesEnd + "%\">\n      " + renderVoiceCloneSources(_0x9431ce) + "\n      " + renderVoiceLayoutSplitter("assets", personReplacementVoiceLayout) + "\n      " + renderVoiceCloneCharacterAssets(_0x9431ce) + "\n      " + renderVoiceLayoutSplitter("sources", personReplacementVoiceLayout) + "\n      <section class=\"person-replacement-voice-studio-column\" aria-label=\"声音克隆工作区\"><div class=\"person-replacement-voice-studio-host\" data-person-replacement-voice-studio-host></div></section>\n    </div>\n    " + footerHtml + "\n  </div>";
}
