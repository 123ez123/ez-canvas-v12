export function insertPlainTextAtSelection(_0x293271, {
  documentObject = globalThis.document
} = {}) {
  if (typeof documentObject?.execCommand !== "function") {
    return false;
  }
  const _0x4ebc5d = String(_0x293271 ?? "");
  if (_0x4ebc5d) {
    const activeElement = documentObject.activeElement;
    const _0x2d0579 = activeElement ? documentObject.defaultView?.getComputedStyle?.(activeElement)?.whiteSpace : "";
    const _0x436259 = /^(pre|pre-wrap|pre-line|break-spaces)$/.test(_0x2d0579 || "");
    const _0x41626d = _0x4ebc5d.replace(/&/g, "&amp;").replace(/</g, "&lt;").replace(/>/g, "&gt;").replace(/\r\n?|\n/g, _0x436259 ? "\n" : "<br>").replace(/(?:<br>|\n)$/, "<br class=\"Apple-interchange-newline\">");
    try {
      if (documentObject.execCommand("insertHTML", false, _0x41626d)) {
        return true;
      }
    } catch {}
  }
  try {
    return documentObject.execCommand("insertText", false, _0x4ebc5d) === true;
  } catch {
    return false;
  }
}
