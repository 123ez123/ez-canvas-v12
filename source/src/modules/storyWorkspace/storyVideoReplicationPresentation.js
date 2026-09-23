import { renderWorkspaceEpisodeRail } from "../workspaceEpisodeRailPresentation.js";
import { formatStoryClockDuration } from "./storyPlanningData.js";
import { getVideoReplicationDialogueSummary } from "../../domain/storyGeneration/videoReplicationSourceAnalysis.js";
function getSourceDurationLabel(_0x411277) {
  const _0x2f3a8a = Number(_0x411277.sourceVideo?.durationSec);
  if (Number.isFinite(_0x2f3a8a) && _0x2f3a8a > 0) {
    return formatStoryClockDuration(_0x2f3a8a);
  } else {
    return "--:--";
  }
}
function escapeHtml(_0xf60de2) {
  return String(_0xf60de2 ?? "").replaceAll("&", "&amp;").replaceAll("<", "&lt;").replaceAll(">", "&gt;").replaceAll("\"", "&quot;").replaceAll("'", "&#39;");
}
export function renderStoryVideoReplicationEpisodeRail(_0x285fed = [], _0x4022ad = "") {
  return renderWorkspaceEpisodeRail({
    items: (Array.isArray(_0x285fed) ? _0x285fed : []).map(_0x45f9a7 => ({
      ..._0x45f9a7,
      meta: String(_0x45f9a7?.clips?.length || 0)
    })),
    selectedId: _0x4022ad,
    listData: {
      "data-story-replication-episode-rail-list": true
    },
    getButtonData: _0x191f3c => ({
      "data-story-open-episode": _0x191f3c.id
    })
  });
}
function getEvidenceSummary(_0xe318b3) {
  if (_0xe318b3.replication?.error) {
    return _0xe318b3.replication.error;
  }
  const sourceAnalysis = _0xe318b3.replication?.sourceAnalysis;
  if (!sourceAnalysis) {
    return _0xe318b3.replication?.error || _0xe318b3.replication?.message || "待分析";
  }
  const _0x445824 = sourceAnalysis.characters.filter(_0x3e17ec => _0x3e17ec.role === "main").length;
  return sourceAnalysis.characters.length + " 个角色" + (_0x445824 ? " · " + _0x445824 + " 位主角" : "") + " · " + getVideoReplicationDialogueSummary(sourceAnalysis).label;
}
function syncStoryReplicationCardSelection(element_52921f, _0x520127, _0x5cb71b, _0x539095 = false) {
  const _0x1c9abf = ["pending", "failed"].includes(_0x520127.replication?.status);
  const _0x21da6a = Boolean(_0x5cb71b && _0x1c9abf && _0x520127.replication?.selectedForAnalysis);
  element_52921f.classList.toggle("is-selection-mode", _0x5cb71b);
  element_52921f.classList.toggle("is-checked", _0x21da6a);
  const element_17bbe1 = element_52921f.querySelector("[data-replication-card-action]");
  if (!element_17bbe1) {
    return;
  }
  element_17bbe1.disabled = getStatusView(_0x520127).busy || _0x5cb71b && (!_0x1c9abf || _0x539095) || !_0x520127.replication?.sourceAnalysis && (_0x539095 || !_0x520127.sourceVideo?.videoRef);
  if (_0x5cb71b) {
    element_17bbe1.setAttribute("aria-pressed", String(_0x21da6a));
  } else {
    element_17bbe1.removeAttribute("aria-pressed");
  }
  if (!_0x5cb71b && _0x520127.replication?.sourceAnalysis) {
    element_17bbe1.dataset.replicationOpen = _0x520127.id;
  } else {
    element_17bbe1.removeAttribute("data-replication-open");
  }
  const _0x3d6bd5 = element_17bbe1.querySelector("[data-replication-selection-indicator]");
  _0x3d6bd5.hidden = !_0x5cb71b || !_0x1c9abf;
  _0x3d6bd5.textContent = _0x21da6a ? "✓" : "";
  const _0x3c8106 = element_17bbe1.querySelector("[data-replication-action-label]");
  _0x3c8106.hidden = _0x5cb71b;
  _0x3c8106.textContent = getStatusView(_0x520127).busy ? "处理中…" : _0x520127.replication?.sourceAnalysis ? "查看分析 →" : _0x520127.replication?.status === "failed" ? "重试分析 →" : "开始分析 →";
}
export function syncStoryReplicationSelection(element_444126, _0x10b23c) {
  const episodes = _0x10b23c.data.episodes;
  const _0x28200f = _0x10b23c.replicationSelectionMode === true;
  const _0xe3f0e5 = episodes.filter(_0x412c51 => ["pending", "failed"].includes(_0x412c51.replication?.status));
  const _0x219e10 = _0xe3f0e5.filter(_0x4e6938 => _0x4e6938.replication.selectedForAnalysis).length;
  const _0x4989d7 = episodes.some(_0x8d82c4 => getStatusView(_0x8d82c4).busy);
  element_444126.querySelectorAll("article[data-story-replication-episode-id]").forEach(_0x43a7ee => {
    const _0x362c4d = episodes.find(_0x350752 => _0x350752.id === _0x43a7ee.dataset.storyReplicationEpisodeId);
    if (_0x362c4d) {
      syncStoryReplicationCardSelection(_0x43a7ee, _0x362c4d, _0x28200f, _0x4989d7);
    }
  });
  element_444126.querySelectorAll("[data-replication-selection]").forEach(_0x26a05c => {
    const replicationSelection = _0x26a05c.dataset.replicationSelection;
    _0x26a05c.hidden = replicationSelection === "enter" ? _0x28200f : !_0x28200f;
    _0x26a05c.disabled = replicationSelection !== "cancel" && (_0x4989d7 || !_0xe3f0e5.length);
    if (replicationSelection === "all") {
      _0x26a05c.textContent = _0x219e10 && _0x219e10 === _0xe3f0e5.length ? "取消全选" : "全选";
    }
  });
  element_444126.querySelectorAll("[data-replication-analyze]").forEach(element_bd0ddc => {
    const _0x4172ad = element_bd0ddc.dataset.replicationAnalyze === "selected";
    element_bd0ddc.hidden = _0x4172ad ? !_0x28200f : _0x28200f;
    element_bd0ddc.disabled = _0x4989d7 || !(_0x4172ad ? _0x219e10 : _0xe3f0e5.length);
    element_bd0ddc.setAttribute("aria-busy", String(_0x4989d7));
    if (_0x4172ad) {
      element_bd0ddc.textContent = "分析选中" + (_0x219e10 ? " (" + _0x219e10 + ")" : "");
    }
  });
}
function getStatusView(_0x45602b = {}) {
  const status = _0x45602b?.replication?.status || "queued";
  if (status === "uploading") {
    return {
      label: "上传中",
      busy: true
    };
  }
  if (status === "analyzing") {
    return {
      label: "解析中",
      busy: true
    };
  }
  if (status === "ready") {
    return {
      label: "解析完成",
      busy: false
    };
  }
  if (status === "failed") {
    return {
      label: "解析失败",
      busy: false
    };
  }
  if (status === "pending") {
    return {
      label: "待分析",
      busy: false
    };
  }
  return {
    label: "等待解析",
    busy: true
  };
}
function renderVideoCard(_0x255f15 = {}, _0x39ce03 = 0, _0x45ff5a = false) {
  const sourceVideo = _0x255f15.sourceVideo || {};
  const statusView = getStatusView(_0x255f15);
  const _0x40f0ae = String(sourceVideo.posterUrl || _0x255f15.coverUrl || "").trim();
  const _0x502739 = ["pending", "failed"].includes(_0x255f15.replication?.status);
  const selectedForAnalysis = _0x45ff5a && _0x502739 && _0x255f15.replication?.selectedForAnalysis;
  const _0x2f7416 = _0x255f15?.replication?.status === "failed" && !sourceVideo.videoRef;
  return "<article class=\"story-episode-card story-replication-card is-" + escapeHtml(_0x255f15?.replication?.status || "queued") + (_0x45ff5a ? " is-selection-mode" : "") + (selectedForAnalysis ? " is-checked" : "") + "\" data-story-replication-episode-id=\"" + escapeHtml(_0x255f15.id) + "\" draggable=\"false\" aria-busy=\"" + statusView.busy + "\">\n    <span class=\"story-replication-drag-handle\" data-story-replication-drag-handle draggable=\"true\" role=\"button\" tabindex=\"0\" aria-label=\"拖动调整第 " + (_0x39ce03 + 1) + " 条视频顺序\" title=\"拖动调整顺序\"><span></span><span></span><span></span><span></span><span></span><span></span></span>\n    <button type=\"button\" class=\"story-replication-preview\" data-story-action=\"preview-replication-video\" data-story-replication-episode-id=\"" + escapeHtml(_0x255f15.id) + "\" aria-label=\"播放第 " + (_0x39ce03 + 1) + " 条原视频\" " + (sourceVideo.videoRef ? "" : "disabled") + ">\n      <img" + (_0x40f0ae ? " src=\"" + escapeHtml(_0x40f0ae) + "\"" : "") + " alt=\"第 " + (_0x39ce03 + 1) + " 条视频首帧\" draggable=\"false\" " + (_0x40f0ae ? "" : "hidden") + ">\n      <span class=\"story-replication-poster-placeholder\" " + (_0x40f0ae ? "hidden" : "") + " aria-hidden=\"true\">▶</span>\n      <span class=\"story-replication-play\" aria-hidden=\"true\">▶</span>\n    </button>\n    <button type=\"button\" class=\"story-episode-copy story-replication-copy\" data-replication-card-action=\"" + escapeHtml(_0x255f15.id) + "\" " + (!_0x45ff5a && _0x255f15.replication?.sourceAnalysis ? "data-replication-open=\"" + escapeHtml(_0x255f15.id) + "\"" : "") + " " + (_0x45ff5a ? "aria-pressed=\"" + Boolean(selectedForAnalysis) + "\"" : "") + " " + (statusView.busy || _0x45ff5a && !_0x502739 || _0x2f7416 ? "disabled" : "") + ">\n      <span class=\"story-asset-select-indicator\" data-replication-selection-indicator " + (_0x45ff5a && _0x502739 ? "" : "hidden") + " aria-hidden=\"true\">" + (selectedForAnalysis ? "✓" : "") + "</span>\n      <span class=\"story-replication-title-row\">\n        <span class=\"story-replication-status\" data-story-replication-status>" + escapeHtml(statusView.label) + "</span>\n      </span>\n      <span class=\"story-episode-title\"><span data-story-replication-number>视频 " + (_0x39ce03 + 1) + "：</span><span data-story-replication-title>" + escapeHtml(_0x255f15.title || sourceVideo.fileName || "未命名视频") + "</span></span>\n      <span class=\"story-replication-meta\"><span data-story-replication-duration>" + escapeHtml(getSourceDurationLabel(_0x255f15)) + "</span><span data-story-replication-synopsis>" + escapeHtml(getEvidenceSummary(_0x255f15)) + "</span></span>\n      <span class=\"story-episode-enter\" data-replication-action-label " + (_0x45ff5a ? "hidden" : "") + ">" + (statusView.busy ? "处理中…" : _0x255f15.replication?.sourceAnalysis ? "查看分析 →" : _0x502739 ? _0x255f15.replication.status === "failed" ? "重试分析 →" : "开始分析 →" : "") + "</span>\n    </button>\n      <div class=\"story-replication-card-actions\" data-story-replication-card-actions " + (_0x2f7416 ? "" : "hidden") + ">\n        <button type=\"button\" data-story-action=\"reupload-replication-video\" data-story-replication-episode-id=\"" + escapeHtml(_0x255f15.id) + "\">重新上传该视频</button>\n      </div>\n  </article>";
}
export function renderStoryVideoReplicationPage({
  episodes = [],
  targetLabel = "原语言",
  styleLabel = "",
  selectionMode = false,
  footerMarkup = ""
} = {}) {
  const _0x36f9b0 = episodes.some(_0x15739e => getStatusView(_0x15739e).busy);
  const _0x54300a = episodes.filter(_0x5e3f33 => ["pending", "failed"].includes(_0x5e3f33.replication?.status));
  const _0x3ecaaa = _0x54300a.filter(_0x3f2665 => _0x3f2665.replication.selectedForAnalysis).length;
  return "<section class=\"story-replication-page story-content-page\" data-story-replication-page>\n    <header class=\"story-replication-heading story-page-heading\">\n      <div>\n        <span class=\"story-eyebrow\">原片分析 · " + episodes.length + " 条视频</span>\n        <h2>视频解析</h2>\n      </div>\n      <div class=\"story-heading-actions story-replication-analysis-actions\">\n        <button type=\"button\" class=\"story-secondary-button workspace-selection-trigger\" data-replication-selection=\"enter\" " + (selectionMode ? "hidden" : "") + " " + (_0x36f9b0 || !_0x54300a.length ? "disabled" : "") + ">多选</button>\n        <button type=\"button\" class=\"story-secondary-button\" data-replication-selection=\"all\" " + (selectionMode ? "" : "hidden") + " " + (_0x36f9b0 || !_0x54300a.length ? "disabled" : "") + ">" + (_0x3ecaaa && _0x3ecaaa === _0x54300a.length ? "取消全选" : "全选") + "</button>\n        <button type=\"button\" class=\"story-secondary-button\" data-replication-selection=\"cancel\" " + (selectionMode ? "" : "hidden") + ">取消多选</button>\n        <button type=\"button\" class=\"story-primary-button story-main-action-button\" data-replication-analyze=\"selected\" " + (selectionMode ? "" : "hidden") + " " + (_0x36f9b0 || !_0x3ecaaa ? "disabled" : "") + ">分析选中" + (_0x3ecaaa ? " (" + _0x3ecaaa + ")" : "") + "</button>\n        <button type=\"button\" class=\"story-primary-button story-main-action-button\" data-replication-analyze=\"all\" " + (selectionMode ? "hidden" : "") + " " + (_0x36f9b0 || !_0x54300a.length ? "disabled" : "") + ">批量分析</button>\n      </div>\n    </header>\n    <div class=\"story-episode-grid story-replication-grid\" data-story-replication-grid>\n      " + episodes.map((_0xf1ce4f, _0x387e51) => renderVideoCard(_0xf1ce4f, _0x387e51, selectionMode)).join("") + "\n    </div>\n    <div data-replication-review-host hidden></div>\n    " + footerMarkup + "\n  </section>";
}
export function syncStoryVideoReplicationCardElement(element_2529f4, _0x444efb = {}, _0x4f2247 = 0) {
  if (!element_2529f4 || !_0x444efb) {
    return false;
  }
  const sourceVideo = _0x444efb.sourceVideo || {};
  const statusView = getStatusView(_0x444efb);
  const status = _0x444efb?.replication?.status || "queued";
  ["pending", "queued", "uploading", "analyzing", "ready", "failed"].forEach(_0x2543f2 => {
    element_2529f4.classList?.toggle?.("is-" + _0x2543f2, _0x2543f2 === status);
  });
  element_2529f4.setAttribute?.("aria-busy", String(statusView.busy));
  const _0x15b119 = element_2529f4.querySelector?.("[data-story-replication-number]");
  const _0x22911c = element_2529f4.querySelector?.("[data-story-replication-title]");
  const _0x589dab = element_2529f4.querySelector?.("[data-story-replication-duration]");
  const _0xf80576 = element_2529f4.querySelector?.("[data-story-replication-status]");
  const _0x4d6447 = element_2529f4.querySelector?.("[data-story-replication-synopsis]");
  const element_14c999 = element_2529f4.querySelector?.("[data-story-replication-card-actions]");
  const element_39b9c5 = element_2529f4.querySelector?.(".story-replication-preview");
  const element_111af0 = element_39b9c5?.querySelector?.("img");
  const _0x3dc82d = element_39b9c5?.querySelector?.(".story-replication-poster-placeholder");
  const _0x1d8a93 = String(sourceVideo.posterUrl || _0x444efb.coverUrl || "").trim();
  if (_0x15b119) {
    _0x15b119.textContent = "视频 " + (_0x4f2247 + 1) + "：";
  }
  if (_0x22911c) {
    _0x22911c.textContent = _0x444efb.title || "视频 " + (_0x4f2247 + 1);
  }
  if (_0x589dab) {
    _0x589dab.textContent = getSourceDurationLabel(_0x444efb);
  }
  if (_0xf80576) {
    _0xf80576.textContent = statusView.label;
  }
  const _0xb270de = element_2529f4.querySelector?.("[data-replication-select-analysis]");
  if (_0xb270de) {
    _0xb270de.disabled = !["pending", "failed"].includes(status);
  }
  if (_0x4d6447) {
    _0x4d6447.textContent = getEvidenceSummary(_0x444efb);
  }
  syncStoryReplicationCardSelection(element_2529f4, _0x444efb, element_2529f4.classList.contains("is-selection-mode"));
  if (element_14c999) {
    element_14c999.hidden = status !== "failed" || !!String(sourceVideo.videoRef || "").trim();
    const _0x4ee4b9 = element_14c999.querySelector?.("[data-story-action=\"reupload-replication-video\"]");
    if (_0x4ee4b9) {
      _0x4ee4b9.dataset.storyReplicationEpisodeId = _0x444efb.id;
    }
  }
  if (element_39b9c5) {
    element_39b9c5.disabled = !String(sourceVideo.videoRef || "").trim();
    element_39b9c5.dataset.storyReplicationEpisodeId = _0x444efb.id;
    element_39b9c5.setAttribute("aria-label", "播放第 " + (_0x4f2247 + 1) + " 条原视频");
  }
  if (element_111af0) {
    if (_0x1d8a93 && element_111af0.getAttribute("src") !== _0x1d8a93) {
      element_111af0.setAttribute("src", _0x1d8a93);
    }
    element_111af0.hidden = !_0x1d8a93;
    element_111af0.alt = "第 " + (_0x4f2247 + 1) + " 条视频首帧";
  }
  if (_0x3dc82d) {
    _0x3dc82d.hidden = Boolean(_0x1d8a93);
  }
  const element_2ff490 = element_2529f4.querySelector?.("[data-story-replication-drag-handle]");
  if (element_2ff490) {
    element_2ff490.setAttribute("aria-label", "拖动调整第 " + (_0x4f2247 + 1) + " 条视频顺序");
  }
  return true;
}
