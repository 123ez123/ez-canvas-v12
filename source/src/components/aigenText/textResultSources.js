import { desktopBridge } from "../../services/desktopBridge.js";
import { t } from "../../i18n/index.js";
import { normalizeTextResultSources, normalizeTextToolUsage } from "../../utils/textResultMetadata.js";
import { syncTextResultImages } from "./textResultImages.js";
export function syncTextResultSources(_0x4590a1) {
  syncTextResultImages(_0x4590a1);
  const outputEl = _0x4590a1.outputEl;
  if (!outputEl?.ownerDocument) {
    return;
  }
  const _data = _0x4590a1._data || {};
  const textResultSources = normalizeTextResultSources(_data.outputSources);
  const textToolUsage = normalizeTextToolUsage(_data.outputToolUsage);
  const _0x57d819 = _data.outputWebSearchRequested === true;
  const _0xa0b24b = JSON.stringify([textResultSources, textToolUsage, _0x57d819, t("aigenText.result.sources")]);
  const _textResultSourcesElement = _0x4590a1._textResultSourcesElement;
  if (_0x4590a1._textResultSourcesSignature === _0xa0b24b && _textResultSourcesElement?.parentNode === outputEl) {
    return;
  }
  _0x4590a1._textResultSourcesSignature = _0xa0b24b;
  _textResultSourcesElement?.remove();
  _0x4590a1._textResultSourcesElement = null;
  if (!_data.outputText || !textResultSources.length && !_0x57d819) {
    return;
  }
  const ownerDocument = outputEl.ownerDocument;
  const element = ownerDocument.createElement("section");
  element.className = "aigen-text-sources";
  if (textResultSources.length) {
    const element2 = ownerDocument.createElement("strong");
    element2.textContent = t("aigenText.result.sources");
    element.appendChild(element2);
    const element3 = ownerDocument.createElement("ol");
    for (const _0x499fdc of textResultSources) {
      const element4 = ownerDocument.createElement("li");
      const element5 = ownerDocument.createElement("a");
      element5.href = _0x499fdc.url;
      element5.textContent = _0x499fdc.title;
      element5.title = _0x499fdc.url;
      element5.rel = "noopener noreferrer";
      element5.addEventListener("pointerdown", event_5cf4c4 => event_5cf4c4.stopPropagation());
      element5.addEventListener("click", event_596786 => {
        event_596786.preventDefault();
        event_596786.stopPropagation();
        Promise.resolve(desktopBridge.shell.openExternal(_0x499fdc.url)).catch(() => {});
      });
      element4.appendChild(element5);
      element3.appendChild(element4);
    }
    element.appendChild(element3);
  }
  if (_0x57d819) {
    const element2 = ownerDocument.createElement("p");
    element2.textContent = textToolUsage === null ? t("aigenText.result.toolUsageUnavailable") : t("aigenText.result.toolUsage", {
      search: textToolUsage.web_search?.count || 0,
      read: textToolUsage.web_extractor?.count || 0
    });
    element.appendChild(element2);
  }
  outputEl.appendChild(element);
  _0x4590a1._textResultSourcesElement = element;
}
