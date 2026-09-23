export async function buildClipboardMediaSignature(response_1ddd2b, _0x2bc967 = response_1ddd2b?.type) {
  if (!response_1ddd2b || !globalThis.crypto?.subtle) {
    return "";
  }
  try {
    const _0x32fa45 = await globalThis.crypto.subtle.digest("SHA-256", await response_1ddd2b.arrayBuffer());
    const _0x108a4e = Array.from(new Uint8Array(_0x32fa45), _0x477678 => _0x477678.toString(16).padStart(2, "0")).join("");
    return "media:" + String(_0x2bc967).toLowerCase() + "|sha256:" + _0x108a4e;
  } catch {
    return "";
  }
}
export function clipboardImageBlobFromBase64(_0x5c1184, _0x4151fb = "image/png") {
  const _0x1316b3 = atob(String(_0x5c1184 || ""));
  const uint8Array = new Uint8Array(_0x1316b3.length);
  for (let _0x26a24c = 0; _0x26a24c < _0x1316b3.length; _0x26a24c += 1) {
    uint8Array[_0x26a24c] = _0x1316b3.charCodeAt(_0x26a24c);
  }
  return new Blob([uint8Array], {
    type: _0x4151fb
  });
}
