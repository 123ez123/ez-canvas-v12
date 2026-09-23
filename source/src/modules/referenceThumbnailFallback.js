const REFERENCE_FALLBACK_TYPES = new Set(["text", "audio"]);
function normalizeReferenceFallbackType(_0x15fd9f) {
  const _0x19a13c = String(_0x15fd9f || "").trim().toLowerCase();
  if (_0x19a13c.includes("text")) {
    return "text";
  }
  if (_0x19a13c.includes("audio")) {
    return "audio";
  }
  if (REFERENCE_FALLBACK_TYPES.has(_0x19a13c)) {
    return _0x19a13c;
  } else {
    return "";
  }
}
function normalizeClassName(_0x43fefb) {
  return String(_0x43fefb || "").split(/\s+/).map(_0x681ee1 => _0x681ee1.replace(/[^A-Za-z0-9_-]/g, "")).filter(Boolean).join(" ");
}
export function getReferenceFallbackThumbLabel(_0x11b911) {
  const referenceFallbackType = normalizeReferenceFallbackType(_0x11b911);
  if (referenceFallbackType) {
    return referenceFallbackType.toUpperCase();
  } else {
    return "";
  }
}
export function createReferenceFallbackThumbElement(_0x480a42, _0x77494e = "") {
  const referenceFallbackType = normalizeReferenceFallbackType(_0x480a42);
  if (!referenceFallbackType) {
    return null;
  }
  if (typeof document === "undefined" || typeof document.createElement !== "function") {
    return null;
  }
  const element = document.createElement("span");
  const className = normalizeClassName(_0x77494e);
  element.className = [className, "ref-thumb-fallback", "mention-ref-thumb-fallback", "mention-ref-thumb-" + referenceFallbackType, "ref-thumb-fallback-" + referenceFallbackType].filter(Boolean).join(" ");
  element.textContent = getReferenceFallbackThumbLabel(referenceFallbackType);
  element.setAttribute("aria-hidden", "true");
  element.draggable = false;
  element.contentEditable = "false";
  return element;
}
export function createReferenceFallbackThumbHtml(_0x3b256a, _0x495dff = "ref-thumb-media") {
  const referenceFallbackType = normalizeReferenceFallbackType(_0x3b256a);
  if (!referenceFallbackType) {
    return "";
  }
  const className = normalizeClassName(_0x495dff) || "ref-thumb-media";
  const _0x23d3c3 = [className, "ref-thumb-fallback", "mention-ref-thumb-fallback", "mention-ref-thumb-" + referenceFallbackType, "ref-thumb-fallback-" + referenceFallbackType].join(" ");
  return "<div class=\"" + _0x23d3c3 + "\" aria-hidden=\"true\">" + getReferenceFallbackThumbLabel(referenceFallbackType) + "</div>";
}
