function escapeHtml(_0x15a279) {
  return String(_0x15a279 ?? "").replaceAll("&", "&amp;").replaceAll("<", "&lt;").replaceAll(">", "&gt;").replaceAll("\"", "&quot;").replaceAll("'", "&#039;");
}
export const WORKSPACE_ASSET_SPLIT_RATIO_MIN = 28;
export const WORKSPACE_ASSET_SPLIT_RATIO_MAX = 72;
export const WORKSPACE_ASSET_SPLIT_RATIO_DEFAULT = 50;
export const WORKSPACE_ASSET_DETAIL_SPLIT_RATIO_MIN = 32;
export const WORKSPACE_ASSET_DETAIL_SPLIT_RATIO_MAX = 68;
export const WORKSPACE_ASSET_DETAIL_SPLIT_RATIO_DEFAULT = 50;
export function normalizeWorkspaceAssetSplitRatio(_0x141148) {
  const _0xe569f9 = Number(_0x141148);
  return Math.max(WORKSPACE_ASSET_SPLIT_RATIO_MIN, Math.min(WORKSPACE_ASSET_SPLIT_RATIO_MAX, Number.isFinite(_0xe569f9) ? _0xe569f9 : WORKSPACE_ASSET_SPLIT_RATIO_DEFAULT));
}
export function normalizeWorkspaceAssetDetailSplitRatio(_0x58a5a2) {
  const _0xa7b90c = Number(_0x58a5a2);
  return Math.max(WORKSPACE_ASSET_DETAIL_SPLIT_RATIO_MIN, Math.min(WORKSPACE_ASSET_DETAIL_SPLIT_RATIO_MAX, Number.isFinite(_0xa7b90c) ? _0xa7b90c : WORKSPACE_ASSET_DETAIL_SPLIT_RATIO_DEFAULT));
}
export function applyWorkspaceAssetSplitRatioToLayout(_0x20a627, _0x4bd662, _0x871d, {
  styleProperty = "--story-assets-left"
} = {}) {
  const workspaceAssetSplitRatio = normalizeWorkspaceAssetSplitRatio(_0x871d);
  _0x20a627?.style?.setProperty?.(styleProperty, workspaceAssetSplitRatio + "%");
  _0x4bd662?.setAttribute?.("aria-valuenow", String(Math.round(workspaceAssetSplitRatio)));
  return workspaceAssetSplitRatio;
}
export function applyWorkspaceAssetDetailSplitRatioToLayout(_0x1cd4db, _0x50fe58, _0x1df4b8, {
  styleProperty = "--workspace-asset-detail-top"
} = {}) {
  const workspaceAssetDetailSplitRatio = normalizeWorkspaceAssetDetailSplitRatio(_0x1df4b8);
  _0x1cd4db?.style?.setProperty?.(styleProperty, workspaceAssetDetailSplitRatio + "%");
  _0x50fe58?.setAttribute?.("aria-valuenow", String(Math.round(workspaceAssetDetailSplitRatio)));
  return workspaceAssetDetailSplitRatio;
}
export function renderWorkspaceAssetSettingsShell({
  className = "",
  tabsHtml = "",
  tablistLabel = "素材分类",
  calloutTitle = "",
  calloutDescription = "",
  calloutActionsHtml = "",
  cardsHtml = "",
  emptyText = "暂无素材",
  detailHtml = "",
  footerHtml = "",
  splitRatio = 50,
  activeTab = "",
  tabCount = 1
} = {}) {
  const workspaceAssetSplitRatio = normalizeWorkspaceAssetSplitRatio(splitRatio);
  const _0x5796d6 = Math.max(1, Math.trunc(Number(tabCount) || 1));
  const _0x1bd539 = activeTab === "library" ? "story-asset-grid story-asset-grid--workspace-library" : "story-asset-grid workspace-project-asset-grid";
  return "<div class=\"story-assets-page story-content-page" + (className ? " " + escapeHtml(className) : "") + "\" data-story-marquee-page-surface=\"assets\" data-workspace-marquee-page-surface=\"assets\">\n    <header class=\"story-page-heading\">\n      <div class=\"story-asset-tabs\" role=\"tablist\" aria-label=\"" + escapeHtml(tablistLabel) + "\" data-active-tab=\"" + escapeHtml(activeTab) + "\" data-tab-count=\"" + _0x5796d6 + "\">\n        " + tabsHtml + "\n      </div>\n    </header>\n    <div class=\"story-assets-switch-region\" data-story-assets-switch-region data-workspace-assets-switch-region>\n      <div class=\"story-assets-layout\" style=\"--story-assets-left: " + workspaceAssetSplitRatio + "%;\">\n        <section class=\"story-assets-list\" data-story-marquee-surface=\"assets\" data-workspace-marquee-surface=\"assets\">\n          <div class=\"story-assets-callout\">\n            <div>\n              <strong>" + escapeHtml(calloutTitle) + "</strong>\n              <p>" + escapeHtml(calloutDescription) + "</p>\n            </div>\n            <div class=\"story-assets-callout-actions\">" + calloutActionsHtml + "</div>\n          </div>\n          <div class=\"" + _0x1bd539 + "\">\n            " + (cardsHtml || "<div class=\"story-inline-empty\">" + escapeHtml(emptyText) + "</div>") + "\n          </div>\n        </section>\n        <div class=\"story-assets-splitter panel-resize-handle panel-resize-handle--transient\" data-story-assets-splitter data-workspace-assets-splitter role=\"separator\" aria-orientation=\"vertical\" aria-label=\"调整素材列表与详情区域宽度\" aria-valuemin=\"28\" aria-valuemax=\"72\" aria-valuenow=\"" + Math.round(workspaceAssetSplitRatio) + "\" tabindex=\"0\"></div>\n        " + detailHtml + "\n      </div>\n      " + footerHtml + "\n    </div>\n  </div>";
}
