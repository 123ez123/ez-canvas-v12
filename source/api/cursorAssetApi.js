import { fetchWithTimeout } from "./apiBase.js";
export function readCursorHotspot(_0x4d7f80) {
  const dataView = new DataView(_0x4d7f80);
  if (dataView.byteLength < 22 || dataView.getUint16(2, true) !== 2 || dataView.getUint16(4, true) !== 1) {
    throw new Error("Unsupported cursor directory");
  }
  return {
    x: dataView.getUint16(10, true),
    y: dataView.getUint16(12, true)
  };
}
export async function loadCursorHotspot(_0x3a658c) {
  const withTimeout = await fetchWithTimeout(_0x3a658c, {}, 5000);
  if (!withTimeout.ok) {
    throw new Error("Cursor asset unavailable");
  }
  return readCursorHotspot(await withTimeout.arrayBuffer());
}
export async function loadCursorMetrics(_0x2801df) {
  const withTimeout = await fetchWithTimeout(_0x2801df, {}, 5000);
  if (!withTimeout.ok) {
    throw new Error("Cursor asset unavailable");
  }
  const _0x3947cd = await withTimeout.arrayBuffer();
  const dataView = new DataView(_0x3947cd);
  const cursorHotspot = readCursorHotspot(_0x3947cd);
  return {
    hotspot: cursorHotspot,
    width: dataView.getUint8(6) || 256,
    height: dataView.getUint8(7) || 256
  };
}
