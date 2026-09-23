export const CUSTOM_PROVIDER_TUTORIAL_URL = "https://i1etb6xynr.feishu.cn/wiki/Q9fdwIl99iqi4LkkKbQcTpvznQ2#share-L8y1dPJhGopRV9xENvscIsLFnSh";
export function appendCustomProviderDiscoverySource(_0x4c7a1d, _0x105f96, _0x19c983) {
  if (!["documentation", "video-contracts", "model-capabilities"].includes(_0x105f96.discoverySource)) {
    return;
  }
  const element = _0x4c7a1d.ownerDocument.createElement("span");
  element.className = "custom-provider-model-kind-tag";
  element.dataset.customProviderDiscoverySource = _0x105f96.discoverySource;
  element.textContent = _0x19c983(_0x105f96.availability === "available" ? "sourceLiveCapabilities" : "sourceDocumentation");
  _0x4c7a1d.append(element);
}
export function createCustomProviderEditorShell({
  documentObject: _0x456231,
  editorId: _0x1f772b,
  tutorialLabel = "",
  discoverLabel = "",
  deleteAriaLabel = ""
} = {}) {
  if (!_0x456231?.createElement) {
    throw new TypeError("createCustomProviderEditorShell requires a document");
  }
  const element = _0x456231.createElement("div");
  element.className = "custom-provider-editor-item";
  element.dataset.customProviderEditorId = _0x1f772b;
  const element2 = _0x456231.createElement("div");
  element2.className = "custom-provider-editor-item-head";
  const element3 = _0x456231.createElement("button");
  element3.type = "button";
  element3.className = "custom-provider-editor-tab";
  element3.dataset.customProviderEditorTab = "";
  element3.setAttribute("aria-selected", "false");
  const element4 = _0x456231.createElement("span");
  element4.className = "custom-provider-editor-item-title";
  element4.dataset.customProviderEditorTitle = "";
  element3.append(element4);
  const element5 = _0x456231.createElement("div");
  element5.className = "custom-provider-editor-item-actions";
  const element6 = _0x456231.createElement("button");
  element6.type = "button";
  element6.className = "settings-provider-guide-btn custom-provider-tutorial-btn";
  element6.dataset.customProviderTutorial = "";
  element6.dataset.externalUrl = CUSTOM_PROVIDER_TUTORIAL_URL;
  element6.textContent = tutorialLabel;
  const element7 = _0x456231.createElement("button");
  element7.type = "button";
  element7.className = "custom-provider-primary-btn custom-provider-discover-btn";
  element7.dataset.customProviderDiscover = "";
  element7.textContent = discoverLabel;
  const element8 = _0x456231.createElement("button");
  element8.type = "button";
  element8.className = "custom-provider-delete-btn canvas-tab-close";
  element8.dataset.customProviderDelete = "";
  element8.setAttribute("aria-label", deleteAriaLabel);
  element8.textContent = "×";
  element5.append(element6, element7);
  element2.append(element3, element8);
  element.append(element2, element5);
  return element;
}
