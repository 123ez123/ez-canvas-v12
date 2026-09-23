function normalizeText(_0x135f3a) {
  return String(_0x135f3a ?? "").trim();
}
export function readPersonReplacementVideoPromptEditor(element_331f32) {
  if (!element_331f32) {
    return "";
  }
  if (element_331f32.matches?.("[contenteditable=\"true\"]")) {
    if (typeof element_331f32.innerText === "string") {
      return element_331f32.innerText;
    }
    return String(element_331f32.innerHTML || element_331f32.textContent || "").replace(/<br\b[^>]*\/?>/giu, "\n").replace(/<\/(?:div|p|section|article|blockquote|li)>/giu, "\n").replace(/<[^>]+>/gu, "").replace(/&nbsp;/giu, " ").replace(/&lt;/giu, "<").replace(/&gt;/giu, ">").replace(/&quot;/giu, "\"").replace(/&#39;|&apos;/giu, "'").replace(/&amp;/giu, "&");
  }
  return String(element_331f32.value || "");
}
export function isPersonReplacementVideoFile(_0x242572) {
  const _0x3b200f = normalizeText(_0x242572?.type).toLowerCase();
  return _0x3b200f.startsWith("video/") || /\.(?:mkv|mov|mp4|webm)$/iu.test(_0x242572?.name || "");
}
export function isPersonReplacementImageFile(_0x24f221) {
  const _0x5536b7 = normalizeText(_0x24f221?.type).toLowerCase();
  return _0x5536b7.startsWith("image/") || /\.(?:avif|gif|jpe?g|png|webp)$/iu.test(_0x24f221?.name || "");
}
export function isPersonReplacementAudioFile(_0x582080) {
  const _0x354292 = normalizeText(_0x582080?.type).toLowerCase();
  return _0x354292.startsWith("audio/") || /\.(?:aac|flac|m4a|mp3|ogg|opus|wav)$/iu.test(_0x582080?.name || "");
}