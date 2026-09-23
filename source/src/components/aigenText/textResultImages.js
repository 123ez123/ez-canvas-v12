import { desktopBridge } from "../../services/desktopBridge.js";
import { openImagePreview } from "../../modules/imagePreview.js";
import { normalizeTextResultImages } from "../../utils/textResultImages.js";
import { normalizeTextToolUsage } from "../../utils/textResultMetadata.js";
import { addTextResultImageToCanvas } from "./textResultImageImport.js";
import { t } from "../../i18n/index.js";
export function syncTextResultImages(_0x2f62e8) {
  const outputEl = _0x2f62e8.outputEl;
  if (!outputEl?.ownerDocument) {
    return;
  }
  const _data = _0x2f62e8._data || {};
  const textResultImages = normalizeTextResultImages(_data.outputImages);
  const _0x577d9b = _data.outputImageSearchRequested === true;
  const textToolUsage = normalizeTextToolUsage(_data.outputToolUsage);
  const _0x3bda1b = JSON.stringify([textResultImages, _0x577d9b, textToolUsage, t("aigenText.result.images")]);
  const _textResultImagesElement = _0x2f62e8._textResultImagesElement;
  if (_0x2f62e8._textResultImagesSignature === _0x3bda1b && _textResultImagesElement?.parentNode === outputEl) {
    return;
  }
  _textResultImagesElement?.remove();
  _0x2f62e8._textResultImagesElement = null;
  _0x2f62e8._textResultImagesSignature = _0x3bda1b;
  if (!_data.outputText || !textResultImages.length && !_0x577d9b) {
    return;
  }
  const ownerDocument = outputEl.ownerDocument;
  const element = ownerDocument.createElement("section");
  element.className = "aigen-text-images";
  element.contentEditable = "false";
  element.addEventListener("pointerdown", event_3f24df => event_3f24df.stopPropagation());
  element.addEventListener("dblclick", event_21a379 => event_21a379.stopPropagation());
  const element2 = ownerDocument.createElement("strong");
  element2.textContent = t("aigenText.result.images");
  element.appendChild(element2);
  const element3 = ownerDocument.createElement("div");
  element3.className = "aigen-text-image-grid";
  for (const _0x74747 of textResultImages) {
    const element4 = ownerDocument.createElement("figure");
    element4.className = "aigen-text-image-card";
    const element5 = ownerDocument.createElement("button");
    element5.type = "button";
    element5.className = "aigen-text-image-preview";
    element5.title = t("aigenText.result.imagePreview");
    element5.setAttribute("aria-label", element5.title + ": " + _0x74747.title);
    const element6 = ownerDocument.createElement("img");
    element6.alt = _0x74747.title;
    element6.loading = "lazy";
    element6.decoding = "async";
    element6.referrerPolicy = "no-referrer";
    element6.draggable = false;
    const element7 = ownerDocument.createElement("span");
    element7.className = "aigen-text-image-load-error";
    element7.textContent = t("aigenText.result.imageLoadFailed");
    element6.addEventListener("error", () => element5.classList.add("is-error"));
    element6.addEventListener("load", () => element5.classList.remove("is-error"));
    element6.src = _0x74747.url;
    element5.append(element6, element7);
    element5.addEventListener("click", event_5906a2 => {
      event_5906a2.stopPropagation();
      openImagePreview(_0x74747.url, {
        alt: _0x74747.title
      });
    });
    const element8 = ownerDocument.createElement("figcaption");
    element8.textContent = _0x74747.title;
    const element9 = ownerDocument.createElement("a");
    element9.href = _0x74747.pageUrl || _0x74747.url;
    element9.textContent = t(_0x74747.pageUrl ? "aigenText.result.imageSource" : "aigenText.result.imageOriginal");
    element9.title = element9.href;
    element9.rel = "noopener noreferrer";
    element9.addEventListener("click", event_3da912 => {
      event_3da912.preventDefault();
      event_3da912.stopPropagation();
      Promise.resolve(desktopBridge.shell.openExternal(element9.href)).catch(() => {});
    });
    const element10 = ownerDocument.createElement("button");
    element10.type = "button";
    element10.className = "aigen-text-image-add";
    element10.textContent = t("aigenText.result.imageAdd");
    const element11 = ownerDocument.createElement("span");
    element11.className = "aigen-text-image-status";
    element11.setAttribute("role", "status");
    element10.addEventListener("click", async event_4eeef6 => {
      event_4eeef6.stopPropagation();
      if (element10.disabled) {
        return;
      }
      element10.disabled = true;
      element10.textContent = t("aigenText.result.imageAdding");
      element11.textContent = "";
      try {
        await addTextResultImageToCanvas({
          nodeId: _0x2f62e8.nodeId,
          image: _0x74747
        });
        element10.textContent = t("aigenText.result.imageAdded");
      } catch (error_562569) {
        element10.textContent = t("aigenText.result.imageRetry");
        element11.textContent = error_562569?.message || t("aigenText.result.imageImportFailed");
      } finally {
        element10.disabled = false;
      }
    });
    element4.append(element5, element8, element9, element10, element11);
    element3.appendChild(element4);
  }
  element.appendChild(element3);
  if (_0x577d9b) {
    const element4 = ownerDocument.createElement("p");
    element4.textContent = textToolUsage === null ? t("aigenText.result.toolUsageUnavailable") : t("aigenText.result.imageToolUsage", {
      text: textToolUsage.web_search_image?.count || 0,
      image: textToolUsage.image_search?.count || 0
    });
    element.appendChild(element4);
    if (!textResultImages.length) {
      const element5 = ownerDocument.createElement("p");
      element5.textContent = t("aigenText.result.imagesEmpty");
      element.appendChild(element5);
    }
  }
  outputEl.appendChild(element);
  _0x2f62e8._textResultImagesElement = element;
}
