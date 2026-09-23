import { desktopBridge } from "../services/desktopBridge.js";
import { buildClipboardMediaSignature, clipboardImageBlobFromBase64 } from "./clipboardMediaSignature.js";
const CLIPBOARD_GRAPH_SCHEMA_VERSION = 1;
let clipData = null;
let clipMeta = {
  copiedAt: 0,
  systemSignatureAtCopy: "",
  systemCopiedAt: 0,
  systemSignature: ""
};
function buildClipboardSignatureFromReadResult({
  files = [],
  mediaType = "",
  mediaSize = 0,
  text = ""
} = {}) {
  if (Array.isArray(files) && files.length > 0) {
    const _0x28ea4d = files.map(_0x4df2d8 => String(_0x4df2d8?.path || _0x4df2d8?.name || "")).filter(Boolean).slice(0, 8).join("|");
    return "files:" + _0x28ea4d + "|len:" + files.length;
  }
  if (mediaType) {
    return "media:" + String(mediaType).toLowerCase() + "|" + (Number(mediaSize) || 0);
  }
  const _0x28f794 = String(text || "");
  if (!_0x28f794.trim()) {
    return "";
  }
  const _0x3577b1 = _0x28f794.slice(0, 256);
  return "text:" + _0x3577b1 + "|len:" + _0x28f794.length;
}
function cloneJson(_0x1f0af1) {
  return JSON.parse(JSON.stringify(_0x1f0af1));
}
function normalizeNodeClipboardPayload(_0x5ebe4f, {
  edges = []
} = {}) {
  if (!Array.isArray(_0x5ebe4f) || _0x5ebe4f.length === 0) {
    return null;
  }
  return {
    schemaVersion: CLIPBOARD_GRAPH_SCHEMA_VERSION,
    nodes: cloneJson(_0x5ebe4f),
    edges: Array.isArray(edges) ? cloneJson(edges) : []
  };
}
async function captureElectronClipboardSignatureBestEffort() {
  const clipboard = desktopBridge.clipboard;
  if (!clipboard.canUseFiles() && !clipboard.canUseImages() && !clipboard.canUseText()) {
    return "";
  }
  try {
    if (typeof clipboard.readFileReferences === "function") {
      const fileReferences = await clipboard.readFileReferences();
      if (fileReferences?.ok && Array.isArray(fileReferences.files) && fileReferences.files.length > 0) {
        const clipboardSignatureFromReadResult = buildClipboardSignatureFromReadResult({
          files: fileReferences.files
        });
        if (clipboardSignatureFromReadResult) {
          return clipboardSignatureFromReadResult;
        }
      }
    }
    if (typeof clipboard.readImage === "function") {
      const image = await clipboard.readImage();
      if (image?.ok && image.dataBase64) {
        return await buildClipboardMediaSignature(clipboardImageBlobFromBase64(image.dataBase64, image.mimeType || "image/png"));
      }
    }
    if (typeof clipboard.readText === "function") {
      const text = await clipboard.readText();
      if (text?.ok && typeof text.text === "string") {
        const clipboardSignatureFromReadResult = buildClipboardSignatureFromReadResult({
          text: text.text
        });
        if (clipboardSignatureFromReadResult) {
          return clipboardSignatureFromReadResult;
        }
      }
    }
  } catch (error_119942) {}
  return "";
}
async function captureSystemClipboardSignatureBestEffort() {
  const _0x3f7aa3 = await captureElectronClipboardSignatureBestEffort();
  if (_0x3f7aa3) {
    return _0x3f7aa3;
  }
  try {
    const clipboard = globalThis?.navigator?.clipboard;
    const _0x345a85 = typeof clipboard?.read === "function";
    const _0x39cc14 = typeof clipboard?.readText === "function";
    if (_0x345a85) {
      const _0x123f09 = await clipboard.read();
      for (const _0x25a670 of _0x123f09) {
        const _0x3609fb = _0x25a670.types.find(_0x323f41 => _0x323f41.startsWith("image/") || _0x323f41.startsWith("video/") || _0x323f41.startsWith("audio/"));
        if (_0x3609fb) {
          const type = await _0x25a670.getType(_0x3609fb);
          return await buildClipboardMediaSignature(type, _0x3609fb);
        }
        if (_0x25a670.types.includes("text/plain")) {
          const type = await _0x25a670.getType("text/plain");
          const _0x28bee5 = await type.text();
          const clipboardSignatureFromReadResult = buildClipboardSignatureFromReadResult({
            text: _0x28bee5
          });
          if (clipboardSignatureFromReadResult) {
            return clipboardSignatureFromReadResult;
          }
        }
      }
    }
    if (_0x39cc14) {
      const text = await clipboard.readText();
      return buildClipboardSignatureFromReadResult({
        text: text
      });
    }
  } catch (error_5c9e57) {}
  return "";
}
export function markSystemClipboardWrite({
  signature = "",
  mediaType = "",
  mediaSize = 0,
  text = ""
} = {}) {
  const clipboardSignatureFromReadResult = String(signature || "").trim() || buildClipboardSignatureFromReadResult({
    mediaType: mediaType,
    mediaSize: mediaSize,
    text: text
  });
  clipMeta = {
    ...clipMeta,
    systemCopiedAt: Date.now(),
    systemSignature: clipboardSignatureFromReadResult || clipMeta.systemSignature || ""
  };
}
export function observeSystemClipboardSignature(_0x1ccb4b) {
  const _0x36b271 = String(_0x1ccb4b || "").trim();
  if (!_0x36b271) {
    return;
  }
  clipMeta = {
    ...clipMeta,
    systemSignature: _0x36b271
  };
}
export function setClipboard(_0x1ced38, _0x5a0b50 = {}) {
  const nodeClipboardPayload = normalizeNodeClipboardPayload(_0x1ced38, _0x5a0b50);
  if (!nodeClipboardPayload) {
    clipData = null;
    clipMeta = {
      ...clipMeta,
      copiedAt: 0,
      systemSignatureAtCopy: ""
    };
    return;
  }
  clipData = nodeClipboardPayload;
  const _0x4142cc = Date.now();
  clipMeta = {
    ...clipMeta,
    copiedAt: _0x4142cc,
    systemSignatureAtCopy: clipMeta.systemSignature || ""
  };
  Promise.resolve().then(async () => {
    const _0x5d0458 = await captureSystemClipboardSignatureBestEffort();
    if (!clipData) {
      return;
    }
    if (clipMeta.copiedAt !== _0x4142cc) {
      return;
    }
    clipMeta = {
      ...clipMeta,
      systemSignatureAtCopy: _0x5d0458 || clipMeta.systemSignatureAtCopy || ""
    };
  }).catch(() => {});
}
export function getClipboard() {
  if (!clipData) {
    return null;
  }
  if (Array.isArray(clipData)) {
    return cloneJson(clipData);
  }
  return cloneJson(Array.isArray(clipData.nodes) ? clipData.nodes : []);
}
export function getClipboardGraph() {
  if (!clipData) {
    return null;
  }
  if (Array.isArray(clipData)) {
    return {
      schemaVersion: CLIPBOARD_GRAPH_SCHEMA_VERSION,
      nodes: cloneJson(clipData),
      edges: []
    };
  }
  return {
    schemaVersion: CLIPBOARD_GRAPH_SCHEMA_VERSION,
    nodes: cloneJson(Array.isArray(clipData.nodes) ? clipData.nodes : []),
    edges: cloneJson(Array.isArray(clipData.edges) ? clipData.edges : [])
  };
}
export function getClipboardMeta() {
  return {
    ...clipMeta
  };
}
