export function renderVideoFooterShell(_0x1d7d29, element_3c376a, _0x13de9f = {}) {
  if (!_0x1d7d29 || !element_3c376a) {
    return;
  }
  const {
    DEBUG_WRENCH_ICON_HTML: DEBUG_WRENCH_ICON_HTML,
    getDefaultVideoModelId: getDefaultVideoModelId,
    getDisplayModelName: getDisplayModelName,
    getVideoCancelTooltip: getVideoCancelTooltip,
    getVideoGenerateTitle: getVideoGenerateTitle,
    renderNodeModelTrigger: renderNodeModelTrigger,
    videoPanelText: videoPanelText
  } = _0x13de9f;
  const defaultVideoModelId = String(_0x1d7d29._data?.model || "").trim() || getDefaultVideoModelId();
  const _0x24635f = _0x1d7d29._isRunninghubWorkflowModel(defaultVideoModelId, _0x1d7d29._data?.provider);
  _0x1d7d29._uiSchemaCleanup?.();
  _0x1d7d29._uiSchemaCleanup = null;
  _0x1d7d29._footerControllerCleanup?.();
  _0x1d7d29._footerControllerCleanup = null;
  _0x1d7d29.rhVramAdvPanelEl = null;
  element_3c376a.dataset.deferredDetailsShell = "1";
  element_3c376a.innerHTML = "\n        <div class=\"img-model-pills\">\n          <div class=\"img-model-wrap\">\n            " + renderNodeModelTrigger({
    iconHtml: _0x1d7d29._getModelIconHTML(defaultVideoModelId, _0x1d7d29._data?.provider),
    label: getDisplayModelName(defaultVideoModelId)
  }) + "\n            <div class=\"floating-menu img-model-menu node-model-menu\" data-node-menu-kind=\"video\" data-lazy-model-menu=\"video\"></div>\n          </div>\n        </div>\n        <div class=\"prompt-actions\">\n          <button type=\"button\" class=\"prompt-submit debug-wrench-btn\" title=\"" + videoPanelText("debugApiParams") + "\">\n            " + DEBUG_WRENCH_ICON_HTML + "\n          </button>\n          <button type=\"button\" class=\"prompt-submit img-gen-btn\" " + (_0x24635f ? "data-tooltip=\"" + getVideoCancelTooltip() + "\"" : "title=\"" + getVideoGenerateTitle() + "\"") + ">\n            <svg width=\"14\" height=\"14\" viewBox=\"0 0 24 24\" fill=\"none\" stroke=\"currentColor\" stroke-width=\"2\"><line x1=\"12\" y1=\"19\" x2=\"12\" y2=\"5\"/><polyline points=\"5 12 12 5 19 12\"/></svg>\n          </button>\n        </div>";
  _0x1d7d29.btnEl = element_3c376a.querySelector(".img-gen-btn");
}
