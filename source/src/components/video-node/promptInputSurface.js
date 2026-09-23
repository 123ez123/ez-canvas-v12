import { createReferenceInputThumbnailHtml } from "../../modules/referenceInputThumbnail.js";
import { sanitizePromptHtml } from "../../utils/dom.js";
import { createPromptAttachmentButtonHTML } from "../refAttachmentButton.js";
import { formatInputSlotLabelHtml } from "../shared/inputSlotLabelFormatter.js";
import { t } from "../../i18n/index.js";
const FIXED_REF_KIND_LABEL_KEYS = Object.freeze({
  text: "kind.text",
  image: "kind.image",
  video: "kind.video",
  audio: "kind.audio"
});
const FIXED_REF_SLOT_FALLBACK_LABEL_KEYS = Object.freeze({
  sourceVideo: "slots.sourceVideo",
  refImage: "slots.refImage",
  firstFrame: "slots.firstFrame",
  videoMask: "slots.videoMask",
  maskImage: "slots.maskImage",
  audio: "slots.audio"
});
function referenceInputText(_0x4d4319, _0x5d55b0 = {}) {
  return t("videoNode.referenceInput." + _0x4d4319, _0x5d55b0);
}
function escapeHtmlText(_0x439691) {
  return String(_0x439691 ?? "").replace(/&/g, "&amp;").replace(/</g, "&lt;").replace(/>/g, "&gt;");
}
function escapeHtmlAttr(_0x7dac66) {
  return escapeHtmlText(_0x7dac66).replace(/"/g, "&quot;").replace(/'/g, "&#39;");
}
function normalizeInputUrl(_0x593ab1 = {}) {
  return String(_0x593ab1?.thumbUrl || _0x593ab1?.url || _0x593ab1?.displayUrl || _0x593ab1?.imageUrl || _0x593ab1?.videoUrl || _0x593ab1?.audioUrl || _0x593ab1?.localUrl || _0x593ab1?.localPath || "").trim();
}
export function getVideoFixedInputSlotLabelText(_0x139978, _0x2abf77) {
  const _0x5b232c = String(_0x2abf77 || "").trim();
  const _0x6cc3a6 = _0x139978?.slotById?.[_0x5b232c] || null;
  const _0x118ddd = String(_0x139978?.slotKindById?.[_0x5b232c] || "").trim();
  const _0x16e7dc = FIXED_REF_KIND_LABEL_KEYS[_0x118ddd];
  const _0x3ed361 = FIXED_REF_SLOT_FALLBACK_LABEL_KEYS[_0x5b232c];
  return String(_0x6cc3a6?.label || "").trim() || (_0x3ed361 ? referenceInputText(_0x3ed361) : "") || (_0x16e7dc ? referenceInputText(_0x16e7dc) : "") || _0x5b232c;
}
export function createVideoPromptEditorElements({
  documentObject = globalThis.document,
  promptHtml = "",
  placeholder = ""
} = {}) {
  const element = documentObject.createElement("div");
  element.className = "prompt-input-wrapper";
  element.classList.add("is-resizable");
  const element2 = documentObject.createElement("div");
  element2.className = "prompt-textarea custom-textarea";
  element2.contentEditable = "true";
  element2.spellcheck = false;
  element2.dataset.placeholder = String(placeholder || "");
  element2.innerHTML = String(promptHtml || "");
  element.appendChild(element2);
  return {
    inputWrap: element,
    promptEl: element2
  };
}
export function renderVideoPromptEditorMarkup({
  promptHtml = "",
  placeholder = "",
  attributes = ""
} = {}) {
  const _0x100d9e = sanitizePromptHtml(String(promptHtml || ""));
  const _0x183dff = String(attributes || "").trim();
  return "<div class=\"prompt-input-wrapper is-resizable\"><div class=\"prompt-textarea custom-textarea\" contenteditable=\"true\" spellcheck=\"false\" data-placeholder=\"" + escapeHtmlAttr(placeholder) + "\"" + (_0x183dff ? " " + _0x183dff : "") + ">" + _0x100d9e + "</div></div>";
}
function createReferenceMediaMarkup(_0x172e08, _0x405e35) {
  const inputUrl = normalizeInputUrl(_0x405e35);
  if (_0x172e08 === "image" && inputUrl) {
    return createReferenceInputThumbnailHtml({
      kind: _0x172e08,
      thumbnailUrl: inputUrl
    });
  }
  if (_0x172e08 === "video" && inputUrl) {
    const _0x3ddafb = String(_0x405e35?.thumbUrl || "").trim();
    if (_0x3ddafb || _0x405e35?.previewVideoUrl) {
      return createReferenceInputThumbnailHtml({
        kind: _0x172e08,
        thumbnailUrl: _0x3ddafb,
        videoUrl: _0x405e35?.previewVideoUrl
      });
    }
  }
  return createReferenceInputThumbnailHtml({
    kind: _0x172e08 || "image"
  });
}
function createReferenceDeleteButtonMarkup(_0x1a47f, {
  action = "",
  value = "",
  showTitle = true
} = {}) {
  const _0x212c93 = String(action || "").trim();
  const _0x133fd8 = _0x212c93 ? " data-ref-remove-action=\"" + escapeHtmlAttr(_0x212c93) + "\" data-ref-remove-value=\"" + escapeHtmlAttr(value) + "\"" : "";
  const _0x340054 = showTitle ? " title=\"" + escapeHtmlAttr(referenceInputText("removeReference")) + "\"" : "";
  return "<button type=\"button\" class=\"ref-thumb-delete\"" + _0x133fd8 + _0x340054 + " aria-label=\"" + escapeHtmlAttr(referenceInputText("removeReference") + " " + _0x1a47f) + "\">&times;</button>";
}
export function renderVideoFixedInputSlotMarkup({
  fixedInputConfig: _0x18e1dc,
  slot: _0x34966d,
  input = null,
  readOnly = false,
  showTitle = true
} = {}) {
  const _0x31c6ea = String(_0x34966d || "").trim();
  const _0x24fd2e = String(_0x18e1dc?.slotKindById?.[_0x31c6ea] || "").trim();
  const videoFixedInputSlotLabelText = getVideoFixedInputSlotLabelText(_0x18e1dc, _0x31c6ea);
  const _0x4406ff = showTitle ? " title=\"" + escapeHtmlAttr(videoFixedInputSlotLabelText) + "\"" : "";
  const _0x358e82 = "data-slot=\"" + escapeHtmlAttr(_0x31c6ea) + "\" data-kind=\"" + escapeHtmlAttr(_0x24fd2e) + "\"" + _0x4406ff;
  if (!input || !normalizeInputUrl(input)) {
    if (readOnly) {
      return "<div class=\"ref-thumb-wrap ref-upload-slot rh-v5-ref-box ref-thumb-wrap--readonly is-empty\" " + _0x358e82 + " role=\"img\" aria-label=\"" + escapeHtmlAttr(videoFixedInputSlotLabelText) + "\"><span class=\"ref-upload-label\">" + formatInputSlotLabelHtml(videoFixedInputSlotLabelText) + "</span></div>";
    }
    return "<button type=\"button\" class=\"ref-thumb-wrap ref-upload-slot rh-v5-ref-box\" " + _0x358e82 + "><span class=\"ref-upload-label\">" + formatInputSlotLabelHtml(videoFixedInputSlotLabelText) + "</span></button>";
  }
  if (readOnly) {
    return renderReadOnlyReferenceItem({
      ...input,
      kind: _0x24fd2e,
      slotId: _0x31c6ea,
      name: videoFixedInputSlotLabelText,
      showTitle: showTitle
    });
  }
  return "<div class=\"ref-thumb-wrap rh-v5-ref-box\" " + _0x358e82 + " data-ref-origin=\"asset\">" + createReferenceMediaMarkup(_0x24fd2e, input) + createReferenceDeleteButtonMarkup(videoFixedInputSlotLabelText, {
    showTitle: showTitle
  }) + "</div>";
}
export function renderVideoFixedInputSlotsMarkup({
  fixedInputConfig: _0x5afba9,
  inputsBySlot = {},
  readOnly = false,
  readOnlySlots = [],
  showTitles = true
} = {}) {
  const set = new Set(Array.isArray(readOnlySlots) ? readOnlySlots.map(_0x4fa6b5 => String(_0x4fa6b5 || "").trim()).filter(Boolean) : []);
  return (Array.isArray(_0x5afba9?.visibleSlots) ? _0x5afba9.visibleSlots : []).map(_0x325b89 => renderVideoFixedInputSlotMarkup({
    fixedInputConfig: _0x5afba9,
    slot: _0x325b89,
    input: inputsBySlot?.[_0x325b89] || null,
    readOnly: readOnly || set.has(String(_0x325b89 || "").trim()),
    showTitle: showTitles
  })).join("");
}
function renderGenericReferenceItem(_0x4d7fb1, _0x467e0b, {
  showTitle = true
} = {}) {
  const _0x243be1 = String(_0x4d7fb1?.kind || "image").trim();
  const _0x3d7319 = String(_0x4d7fb1?.name || _0x4d7fb1?.label || _0x243be1 + " " + (_0x467e0b + 1)).trim();
  const _0x4c2429 = String(_0x4d7fb1?.slotId || _0x243be1 + "-" + (_0x467e0b + 1)).trim();
  return "<div class=\"ref-thumb-wrap\" data-slot=\"" + escapeHtmlAttr(_0x4c2429) + "\" data-kind=\"" + escapeHtmlAttr(_0x243be1) + "\" data-ref-origin=\"asset\">" + createReferenceMediaMarkup(_0x243be1, _0x4d7fb1) + createReferenceDeleteButtonMarkup(_0x3d7319, {
    showTitle: showTitle
  }) + "</div>";
}
function renderReadOnlyReferenceItem(_0x3c9790, _0x13b4d6) {
  const _0x50eae5 = String(_0x3c9790?.kind || _0x3c9790?.type || "image").trim();
  const _0x425323 = String(_0x3c9790?.name || _0x3c9790?.label || _0x50eae5 + " " + (_0x13b4d6 + 1)).trim();
  const _0x505b76 = String(_0x3c9790?.slotId || _0x3c9790?.slot || "").trim();
  const _0x4bfed1 = String(_0x3c9790?.removeAction || "").trim();
  const _0x5daeb2 = String(_0x3c9790?.removeValue || "");
  const _0x4557c3 = _0x3c9790?.showTitle !== false;
  const _0x74b725 = _0x50eae5 + ":" + String(_0x3c9790?.url || normalizeInputUrl(_0x3c9790)).trim();
  const _0x2bf592 = _0x4557c3 ? " title=\"" + escapeHtmlAttr(_0x425323) + "\"" : "";
  return "<div class=\"ref-thumb-wrap ref-thumb-wrap--readonly\"" + (_0x505b76 ? " data-slot=\"" + escapeHtmlAttr(_0x505b76) + "\"" : "") + " data-kind=\"" + escapeHtmlAttr(_0x50eae5) + "\" data-ref-origin=\"asset\" data-ref-readonly-key=\"" + escapeHtmlAttr(_0x74b725) + "\" role=\"" + (_0x4bfed1 ? "group" : "img") + "\" aria-label=\"" + escapeHtmlAttr(_0x425323) + "\"" + _0x2bf592 + ">" + createReferenceMediaMarkup(_0x50eae5, _0x3c9790) + (_0x4bfed1 ? createReferenceDeleteButtonMarkup(_0x425323, {
    action: _0x4bfed1,
    value: _0x5daeb2,
    showTitle: _0x4557c3
  }) : "") + "</div>";
}
function renderReadOnlyReferenceInputsMarkup(_0x4fdea1 = [], {
  showTitles = true
} = {}) {
  const _0x1e143f = Array.isArray(_0x4fdea1) ? _0x4fdea1.filter(_0x41d284 => normalizeInputUrl(_0x41d284)) : [];
  if (!_0x1e143f.length) {
    return "";
  }
  return "<div class=\"ref-thumb-container ref-thumb-container--readonly\">" + _0x1e143f.map((_0x4eee18, _0x46d010) => renderReadOnlyReferenceItem({
    ..._0x4eee18,
    showTitle: showTitles && _0x4eee18?.showTitle !== false
  }, _0x46d010)).join("") + "</div>";
}
export function renderVideoReferenceBarContentMarkup({
  fixedInputConfig = null,
  inputsBySlot = {},
  readOnlyFixedInputs = false,
  readOnlyFixedInputSlots = [],
  inputs = [],
  readOnlyInputs = [],
  showItemTitles = true,
  attachmentButtonHtml = createPromptAttachmentButtonHTML({
    stroke: "var(--white-90)"
  })
} = {}) {
  const _0x46e54f = renderReadOnlyReferenceInputsMarkup(readOnlyInputs, {
    showTitles: showItemTitles
  });
  if (fixedInputConfig?.visibleSlots?.length) {
    const _0x441de1 = String(fixedInputConfig?.manifest?.displayName || "").trim() || String(fixedInputConfig?.manifest?.label || "").trim() || referenceInputText("fixedInputs");
    return attachmentButtonHtml + " <div class=\"ref-thumb-container rh-v5-ref-container\" aria-label=\"" + escapeHtmlAttr(referenceInputText("fixedInputsAria", {
      label: _0x441de1
    })) + "\">" + renderVideoFixedInputSlotsMarkup({
      fixedInputConfig: fixedInputConfig,
      inputsBySlot: inputsBySlot,
      readOnly: readOnlyFixedInputs,
      readOnlySlots: readOnlyFixedInputSlots,
      showTitles: showItemTitles
    }) + "</div>" + _0x46e54f;
  }
  const _0x121a68 = Array.isArray(inputs) ? inputs.filter(_0x554616 => normalizeInputUrl(_0x554616)) : [];
  if (!_0x121a68.length) {
    return "" + attachmentButtonHtml + _0x46e54f;
  }
  return attachmentButtonHtml + " <div class=\"ref-thumb-container\">" + _0x121a68.map((_0xf0c35c, _0x9903e) => renderGenericReferenceItem(_0xf0c35c, _0x9903e, {
    showTitle: showItemTitles
  })).join("") + "</div>" + _0x46e54f;
}
export function renderVideoReferenceBarMarkup(_0x2a295c = {}) {
  const _0x1a1f43 = Boolean(_0x2a295c?.fixedInputConfig?.visibleSlots?.length);
  const isArray = Array.isArray(_0x2a295c?.inputs) && _0x2a295c.inputs.some(_0x4fc1b7 => normalizeInputUrl(_0x4fc1b7));
  const isArray2 = Array.isArray(_0x2a295c?.readOnlyInputs) && _0x2a295c.readOnlyInputs.some(_0x355b99 => normalizeInputUrl(_0x355b99));
  const _0x2d7ce2 = _0x1a1f43 ? "node-ref-bar active rh-v5-refbar" : isArray || isArray2 ? "node-ref-bar active" : "node-ref-bar";
  return "<div class=\"" + _0x2d7ce2 + "\">" + renderVideoReferenceBarContentMarkup(_0x2a295c) + "</div>";
}
