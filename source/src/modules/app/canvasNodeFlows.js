import { createDefaultCommentNoteStyle } from "../../components/commentNoteStyle.js";
import { findAvailablePosition, generateId, getViewportScreenCenter, screenToWorld } from "../../core/math.js";
import { t } from "../../i18n/index.js";
import { getNodeSpawnPrefs } from "../nodeSpawn.js";
import { desktopBridge } from "../../services/desktopBridge.js";
import { buildClipboardMediaSignature, clipboardImageBlobFromBase64 } from "../clipboardMediaSignature.js";
function getMimeExtension(_0x280a43, _0x5ccff8 = "bin") {
  const _0x1d4c82 = String(_0x280a43 || "").split(";")[0].trim().toLowerCase();
  if (!_0x1d4c82.includes("/")) {
    return _0x5ccff8;
  }
  const _0x68314 = _0x1d4c82.split("/")[1] || _0x5ccff8;
  return _0x68314.replace(/[^a-z0-9]/g, "") || _0x5ccff8;
}
async function buildSystemClipboardSignature({
  pastedMedia: response_55c5a6,
  pastedText: _0x364e64,
  pastedFiles: _0x3f8f89
}) {
  if (Array.isArray(_0x3f8f89) && _0x3f8f89.length > 0) {
    const _0x1d95bb = _0x3f8f89.map(_0x98b5d3 => String(_0x98b5d3?.path || _0x98b5d3?.name || "")).filter(Boolean).slice(0, 8).join("|");
    return "files:" + _0x1d95bb + "|len:" + _0x3f8f89.length;
  }
  if (response_55c5a6?.mimeType) {
    return await buildClipboardMediaSignature(response_55c5a6.blob, response_55c5a6.mimeType);
  }
  const _0x2dcd69 = String(_0x364e64 || "");
  if (!_0x2dcd69.trim()) {
    return "";
  }
  const _0x122cbd = _0x2dcd69.slice(0, 256);
  return "text:" + _0x122cbd + "|len:" + _0x2dcd69.length;
}
function resolvePastedMediaDescriptor(_0x1d4ed3, _0x177604 = {}) {
  const _0x5e4f4a = String(_0x177604.nodeName || _0x177604.name || "").trim();
  const _0x5c2e41 = String(_0x177604.typeSlug || "").trim();
  if (_0x1d4ed3.startsWith("image/")) {
    return {
      nodeType: "source-image",
      nodeName: _0x5e4f4a || t("canvasNodeFlows.paste.nodeName.image"),
      typeSlug: _0x5c2e41 || "image"
    };
  }
  if (_0x1d4ed3.startsWith("video/")) {
    return {
      nodeType: "source-video",
      nodeName: _0x5e4f4a || t("canvasNodeFlows.paste.nodeName.video"),
      typeSlug: _0x5c2e41 || "video"
    };
  }
  if (_0x1d4ed3.startsWith("audio/")) {
    return {
      nodeType: "source-audio",
      nodeName: _0x5e4f4a || t("canvasNodeFlows.paste.nodeName.audio"),
      typeSlug: _0x5c2e41 || "audio"
    };
  }
  return null;
}
function centerNodeAtWorldPosition(node, _0x26292a, _0x3495f4) {
  const _0xccb18d = Number(node?.width) || 0;
  const _0x3a41e2 = Number(node?.height) || 0;
  return {
    ...node,
    x: _0x26292a - _0xccb18d / 2,
    y: _0x3495f4 - _0x3a41e2 / 2
  };
}
function normalizeSpawnDirection(_0x54c8a4) {
  if (_0x54c8a4 === "left" || _0x54c8a4 === "down") {
    return _0x54c8a4;
  } else {
    return "right";
  }
}
function toFinitePositiveNumber(_0x39abfd, _0x3103e5) {
  const _0x318a48 = Number(_0x39abfd);
  if (Number.isFinite(_0x318a48) && _0x318a48 > 0) {
    return _0x318a48;
  } else {
    return _0x3103e5;
  }
}
function getCssPixelValue(_0x2c8868, _0x24eeae = 0) {
  const document = globalThis.document;
  if (!document) {
    return _0x24eeae;
  }
  try {
    const _0x969a84 = globalThis.getComputedStyle?.(document.body)?.getPropertyValue?.(_0x2c8868);
    const float = Number.parseFloat(_0x969a84);
    if (Number.isFinite(float)) {
      return float;
    } else {
      return _0x24eeae;
    }
  } catch {
    return _0x24eeae;
  }
}
function getVisibleCanvasCenterScreenPosition(_0x50453e = {}) {
  const window = globalThis.window || {};
  const _0x40637b = toFinitePositiveNumber(window.innerWidth, 0);
  const _0x4e6857 = toFinitePositiveNumber(window.innerHeight, 0);
  let _0x149592 = _0x40637b;
  try {
    const document = globalThis.document;
    const body = document?.body;
    if (body?.classList?.contains?.("agent-sidebar-open") && !body.classList.contains("agent-sidebar-collapsed")) {
      const _0x4896f0 = document.querySelector?.(".agent-sidebar.is-open");
      const _0x3e9e29 = Number(_0x4896f0?.getBoundingClientRect?.()?.width);
      const _0x52b225 = Number.isFinite(_0x3e9e29) && _0x3e9e29 > 0 ? _0x3e9e29 : getCssPixelValue("--agent-sidebar-width", 0);
      _0x149592 = Math.max(1, _0x40637b - _0x52b225);
    }
  } catch {}
  return getViewportScreenCenter(_0x50453e, _0x149592, _0x4e6857);
}
function getSequenceNodes(_0x47a1d3, _0x37c20b) {
  if (!_0x37c20b || !_0x47a1d3 || typeof _0x47a1d3 !== "object") {
    return {};
  }
  return Object.fromEntries(Object.entries(_0x47a1d3).filter(([, _0x5d7bcc]) => String(_0x5d7bcc?.spawnSequenceKey || "") === _0x37c20b));
}
async function readElectronClipboardContents() {
  const clipboard = desktopBridge.clipboard;
  if (!clipboard.canUseFiles() && !clipboard.canUseImages() && !clipboard.canUseText()) {
    return {
      pastedFiles: [],
      pastedMedia: null,
      pastedText: "",
      failed: false
    };
  }
  const _0x4efc0d = {
    pastedFiles: [],
    pastedMedia: null,
    pastedText: "",
    failed: false,
    imageReadSucceeded: false
  };
  try {
    if (typeof clipboard.readFileReferences === "function") {
      const fileReferences = await clipboard.readFileReferences();
      if (fileReferences?.reason === "read-failed") {
        _0x4efc0d.failed = true;
      }
      if (fileReferences?.ok && Array.isArray(fileReferences.files)) {
        _0x4efc0d.pastedFiles = fileReferences.files;
      }
    }
    if (_0x4efc0d.pastedFiles.length === 0 && typeof clipboard.readImage === "function") {
      const image = await clipboard.readImage();
      _0x4efc0d.imageReadSucceeded = image?.ok === true || image?.reason === "no-image";
      if (image?.reason && image.reason !== "no-image") {
        _0x4efc0d.failed = true;
      }
      if (image?.ok && image.dataBase64) {
        const _0x432e8e = String(image.mimeType || "image/png");
        const _0x1c20ea = clipboardImageBlobFromBase64(image.dataBase64, _0x432e8e);
        if (_0x1c20ea) {
          _0x4efc0d.pastedMedia = {
            mimeType: _0x432e8e,
            blob: _0x1c20ea
          };
        }
      }
    }
    if (typeof clipboard.readText === "function") {
      const text = await clipboard.readText();
      if (text?.reason === "read-failed") {
        _0x4efc0d.failed = true;
      }
      if (text?.ok && typeof text.text === "string") {
        _0x4efc0d.pastedText = text.text;
      }
    }
  } catch (error_247209) {
    console.warn("[paste] Electron 剪贴板读取失败:", error_247209);
    _0x4efc0d.failed = true;
  }
  return _0x4efc0d;
}
async function readSystemClipboardContents() {
  let _0x4f84d6 = null;
  let _0x3200b2 = "";
  let _0x20b566 = [];
  let _0xab3600 = false;
  const electronClipboardContents = await readElectronClipboardContents();
  _0x20b566 = electronClipboardContents.pastedFiles;
  _0x4f84d6 = electronClipboardContents.pastedMedia;
  _0x3200b2 = electronClipboardContents.pastedText;
  _0xab3600 = !!electronClipboardContents.failed;
  try {
    const clipboard = globalThis?.navigator?.clipboard;
    const _0x1dd18c = typeof clipboard?.read === "function";
    const _0x6e70f3 = typeof clipboard?.readText === "function";
    if (_0x20b566.length === 0 && !_0x4f84d6 && _0x1dd18c) {
      const _0x4b0711 = await clipboard.read();
      for (const _0x14418e of _0x4b0711) {
        const _0x5e55ee = _0x14418e.types.find(_0x5e22e2 => _0x5e22e2.startsWith("image/") || _0x5e22e2.startsWith("video/") || _0x5e22e2.startsWith("audio/"));
        if (!_0x4f84d6 && _0x5e55ee) {
          _0x4f84d6 = {
            mimeType: _0x5e55ee,
            blob: await _0x14418e.getType(_0x5e55ee)
          };
          continue;
        }
        if (!_0x3200b2 && _0x14418e.types.includes("text/plain")) {
          const type = await _0x14418e.getType("text/plain");
          _0x3200b2 = await type.text();
        }
      }
    }
    if (!_0x3200b2 && !_0x4f84d6 && _0x20b566.length === 0 && _0x6e70f3) {
      _0x3200b2 = await clipboard.readText();
    }
  } catch (error_461ba5) {
    console.warn("[paste] 剪贴板读取失败:", error_461ba5);
    _0xab3600 = !!electronClipboardContents.failed || !electronClipboardContents.imageReadSucceeded;
  }
  return {
    pastedFiles: _0x20b566,
    pastedMedia: _0x4f84d6,
    pastedText: _0x3200b2,
    clipboardReadFailed: _0xab3600
  };
}
export function createAppCanvasNodeFlows({
  graphStore: _0x46a57c,
  commit: _0x2a14bb,
  getCursorScreenPosition: _0x388cd5,
  getNodeDefaultSize: _0x4bd4a7,
  getAIGenerationDefaultSizeByType: _0x59dd02,
  getAIGenerationNodeSize: _0x4f56d6,
  createPanoramaNodeDataByType: _0x4039ad,
  processFile: _0x142e89,
  executeCommand: _0x4b04f3,
  getCurrentProjectId: _0x50b428,
  getCanvasIdentity = () => _0x50b428?.(),
  showToast: _0x451ea6,
  loadClipboardModule = () => import("../clipboard.js")
} = {}) {
  function _0x1a3dc2(_0x4c7742 = {}) {
    const canvasIdentity = getCanvasIdentity();
    return {
      ..._0x4c7742,
      projectId: _0x50b428?.() || "default_v2_project",
      isImportCurrent: () => canvasIdentity === getCanvasIdentity() && _0x4c7742.isImportCurrent?.() !== false
    };
  }
  function _0x2fded8() {
    return _0x46a57c?.getStateRaw?.() ?? _0x46a57c?.getState?.() ?? {};
  }
  function _0x56e14e(_0x5f562c = {}) {
    if (_0x5f562c.placement === "viewport-center-sequence") {
      return _0x384669();
    }
    const {
      viewport: viewport
    } = _0x2fded8();
    const visibleCanvasCenterScreenPosition = getVisibleCanvasCenterScreenPosition(viewport);
    const _0x3b0eb1 = _0x388cd5?.() || {};
    const x = typeof _0x3b0eb1.x === "number" && Number.isFinite(_0x3b0eb1.x) ? _0x3b0eb1.x : visibleCanvasCenterScreenPosition.x;
    const y = typeof _0x3b0eb1.y === "number" && Number.isFinite(_0x3b0eb1.y) ? _0x3b0eb1.y : visibleCanvasCenterScreenPosition.y;
    const _0x16b03b = typeof _0x5f562c.screenX === "number" && Number.isFinite(_0x5f562c.screenX) ? _0x5f562c.screenX : x;
    const _0x5d9ebf = typeof _0x5f562c.screenY === "number" && Number.isFinite(_0x5f562c.screenY) ? _0x5f562c.screenY : y;
    return screenToWorld(_0x16b03b, _0x5d9ebf, viewport);
  }
  function _0x384669() {
    const {
      viewport: viewport
    } = _0x2fded8();
    const {
      x: x,
      y: y
    } = getVisibleCanvasCenterScreenPosition(viewport);
    return screenToWorld(x, y, viewport);
  }
  function _0x2ca076(_0x5eba8c, _0xc803e7, _0x567447, _0x307192, _0x534b09 = {}) {
    const {
      x: x,
      y: y
    } = _0x56e14e(_0x534b09);
    const id = generateId(_0x5eba8c);
    const _0x1823e6 = _0x5eba8c === "ai-text" ? _0x59dd02("ai-text") : _0x5eba8c === "ai-image" || _0x5eba8c === "ai-video" ? _0x4f56d6(_0xc803e7, _0x567447) : {
      width: _0xc803e7,
      height: _0x567447
    };
    const width = _0x1823e6.width;
    const height = _0x1823e6.height;
    const _0x301e34 = _0x4039ad?.({
      type: _0x5eba8c,
      id: id,
      x: x - width / 2,
      y: y - height / 2,
      width: width,
      height: height,
      name: _0x307192
    }) || {
      id: id,
      type: _0x5eba8c,
      x: x - width / 2,
      y: y - height / 2,
      width: width,
      height: height,
      name: _0x307192
    };
    if (_0x5eba8c === "comment-note") {
      _0x301e34.name = "";
      _0x301e34.content = "";
      _0x301e34.style = createDefaultCommentNoteStyle();
    }
    if (_0x534b09.placement === "viewport-center-sequence") {
      const {
        spacing: spacing,
        direction: direction,
        avoidOverlap: avoidOverlap
      } = getNodeSpawnPrefs();
      const spawnDirection = normalizeSpawnDirection(direction);
      const _0x3d6e02 = x - width / 2;
      const _0x2e8a02 = y - height / 2;
      const nodes = _0x2fded8().nodes || {};
      const _0x3aee03 = String(_0x534b09.sequenceKey || "").trim();
      const _0x141c1f = avoidOverlap ? nodes : getSequenceNodes(nodes, _0x3aee03);
      const availablePosition = findAvailablePosition(_0x141c1f, _0x3d6e02, _0x2e8a02, width, height, spacing, spawnDirection);
      _0x301e34.x = availablePosition.x;
      _0x301e34.y = availablePosition.y;
      if (_0x3aee03) {
        _0x301e34.spawnSequenceKey = _0x3aee03;
      }
    }
    _0x46a57c.addNode(_0x301e34);
    _0x46a57c.setSelectedNodes([id]);
    if (_0x534b09.skipCommit !== true) {
      _0x2a14bb();
    }
    return _0x301e34;
  }
  async function _0x46754a(_0xf373d9, _0x27eaeb, _0x49862c, _0x5fd6ca, _0x29dda0 = {}) {
    if (!_0xf373d9 || !_0x27eaeb) {
      return false;
    }
    const pastedMediaDescriptor = resolvePastedMediaDescriptor(String(_0x27eaeb), _0x29dda0);
    if (!pastedMediaDescriptor) {
      return false;
    }
    const mimeExtension = getMimeExtension(_0x27eaeb, "dat");
    const _0x1a52b6 = "pasted-" + pastedMediaDescriptor.typeSlug + "-" + Date.now() + "." + mimeExtension;
    const file = new File([_0xf373d9], _0x1a52b6, {
      type: _0x27eaeb
    });
    const projectId = _0x29dda0.projectId || _0x50b428?.() || "default_v2_project";
    const _0x1580c8 = await _0x142e89(file, _0x49862c, _0x5fd6ca, projectId);
    if (!_0x1580c8) {
      return false;
    }
    if (_0x29dda0.isImportCurrent?.() === false) {
      return false;
    }
    const _0xf4437 = centerNodeAtWorldPosition(_0x1580c8, _0x49862c, _0x5fd6ca);
    if (_0x29dda0.placement === "viewport-center-sequence") {
      const {
        spacing: spacing,
        direction: direction,
        avoidOverlap: avoidOverlap
      } = getNodeSpawnPrefs();
      const spawnDirection = normalizeSpawnDirection(direction);
      const _0x9c5c8c = Number(_0xf4437.width) || 300;
      const _0x361805 = Number(_0xf4437.height) || 200;
      const _0x5e7c28 = _0x49862c - _0x9c5c8c / 2;
      const _0x19fdf1 = _0x5fd6ca - _0x361805 / 2;
      const nodes = _0x2fded8().nodes || {};
      const _0x1c282e = String(_0x29dda0.sequenceKey || "").trim();
      const _0x1d634b = avoidOverlap ? nodes : getSequenceNodes(nodes, _0x1c282e);
      const availablePosition = findAvailablePosition(_0x1d634b, _0x5e7c28, _0x19fdf1, _0x9c5c8c, _0x361805, spacing, spawnDirection);
      _0xf4437.x = availablePosition.x;
      _0xf4437.y = availablePosition.y;
      if (_0x1c282e) {
        _0xf4437.spawnSequenceKey = _0x1c282e;
      }
    }
    _0xf4437.name = pastedMediaDescriptor.nodeName;
    _0x46a57c.addNode(_0xf4437);
    _0x46a57c.setSelectedNodes([_0xf4437.id]);
    _0x2a14bb();
    if (_0x29dda0.returnNode === true) {
      return _0xf4437;
    } else {
      return true;
    }
  }
  async function _0x5672ef(_0x361ca3, _0xcd5953, _0x5790b8 = {}) {
    _0x5790b8 = _0x1a3dc2(_0x5790b8);
    const {
      x: x,
      y: y
    } = _0x56e14e(_0x5790b8);
    return await _0x46754a(_0x361ca3, _0xcd5953, x, y, _0x5790b8);
  }
  function _0x1197d1(_0x14ede2) {
    if (typeof File !== "function") {
      return null;
    }
    const _0xe8c1b1 = String(_0x14ede2?.path || "").trim();
    const _0x3e5990 = String(_0x14ede2?.name || _0xe8c1b1.split(/[\\/]/).pop() || "clipboard-file");
    const _0x300f69 = String(_0x14ede2?.type || "").trim();
    if (!_0xe8c1b1 || !_0x300f69) {
      return null;
    }
    const file = new File([], _0x3e5990, {
      type: _0x300f69
    });
    try {
      Object.defineProperty(file, "path", {
        value: _0xe8c1b1,
        configurable: true
      });
    } catch {
      file.path = _0xe8c1b1;
    }
    return file;
  }
  async function _0x443159(_0xabf922, _0x534f3c, _0xf45221, _0x44b7ba) {
    const _0x1724e8 = String(_0xabf922?.type || "").trim();
    const pastedMediaDescriptor = resolvePastedMediaDescriptor(_0x1724e8);
    if (!pastedMediaDescriptor) {
      return false;
    }
    const _0x56079f = _0x1197d1(_0xabf922);
    if (!_0x56079f) {
      return false;
    }
    const projectId = _0x44b7ba.projectId;
    const _0x5eec09 = await _0x142e89(_0x56079f, _0x534f3c, _0xf45221, projectId);
    if (!_0x5eec09 || !_0x44b7ba.isImportCurrent()) {
      return false;
    }
    const _0x18d15a = centerNodeAtWorldPosition(_0x5eec09, _0x534f3c, _0xf45221);
    _0x18d15a.name = pastedMediaDescriptor.nodeName;
    _0x46a57c.addNode(_0x18d15a);
    _0x46a57c.setSelectedNodes([_0x18d15a.id]);
    _0x2a14bb();
    return true;
  }
  async function _0x3b4039(_0x336d25, _0x19bbe8, _0xa7ca94, _0x4bbcc5) {
    if (!Array.isArray(_0x336d25) || _0x336d25.length === 0) {
      return 0;
    }
    let _0x2d0b30 = 0;
    for (const _0x350daf of _0x336d25) {
      if (!_0x4bbcc5.isImportCurrent()) {
        break;
      }
      const _0x483a2a = _0x2d0b30 * 30;
      const _0x42a70f = await _0x443159(_0x350daf, _0x19bbe8 + _0x483a2a, _0xa7ca94 + _0x483a2a, _0x4bbcc5);
      if (_0x42a70f) {
        _0x2d0b30 += 1;
      }
    }
    return _0x2d0b30;
  }
  function _0x31df03(_0x7a9254, _0x4fb8a9, _0x25635d) {
    const {
      width: width,
      height: height
    } = _0x4bd4a7("source-text");
    const id = generateId("source-text");
    _0x46a57c.addNode({
      id: id,
      type: "source-text",
      x: _0x4fb8a9 - width / 2,
      y: _0x25635d - height / 2,
      width: width,
      height: height,
      name: t("canvasNodeFlows.paste.nodeName.text"),
      content: String(_0x7a9254 || "")
    });
    _0x46a57c.setSelectedNodes([id]);
    _0x2a14bb();
  }
  async function _0x2c8eff(_0x3466f0 = {}) {
    _0x3466f0 = _0x1a3dc2(_0x3466f0);
    const {
      x: x,
      y: y
    } = _0x56e14e(_0x3466f0);
    const {
      getClipboard: getClipboard,
      getClipboardMeta: getClipboardMeta,
      observeSystemClipboardSignature: observeSystemClipboardSignature
    } = await loadClipboardModule();
    if (!_0x3466f0.isImportCurrent()) {
      return;
    }
    const clipboard = getClipboard();
    const clipboardMeta = getClipboardMeta();
    const {
      pastedFiles: pastedFiles,
      pastedMedia: pastedMedia,
      pastedText: pastedText,
      clipboardReadFailed: clipboardReadFailed
    } = await readSystemClipboardContents();
    if (!_0x3466f0.isImportCurrent()) {
      return;
    }
    const _0x32bd91 = String(pastedText || "").trim();
    const isArray = Array.isArray(pastedFiles) && pastedFiles.length > 0 || !!pastedMedia || !!_0x32bd91;
    const _0x120932 = isArray ? await buildSystemClipboardSignature({
      pastedFiles: pastedFiles,
      pastedMedia: pastedMedia,
      pastedText: pastedText
    }) : "";
    if (!_0x3466f0.isImportCurrent()) {
      return;
    }
    const _0x2cf58 = clipboard && clipboard.length > 0;
    const _0x195b5d = Number(clipboardMeta?.copiedAt) || 0;
    const _0x84e31a = Number(clipboardMeta?.systemCopiedAt) || 0;
    const _0x4d74f6 = String(clipboardMeta?.systemSignatureAtCopy || "");
    const _0x33c8e0 = String(clipboardMeta?.systemSignature || "");
    if (_0x120932) {
      observeSystemClipboardSignature(_0x120932);
    }
    if (_0x2cf58) {
      const _0x260ace = _0x84e31a > _0x195b5d && _0x195b5d > 0;
      const _0x43b6ab = _0x195b5d > _0x84e31a && _0x84e31a > 0;
      const _0x2eea4c = !!_0x4d74f6 && !!_0x120932;
      const _0x1dcad0 = _0x2eea4c ? _0x4d74f6 === _0x120932 : false;
      const _0x164124 = _0x2eea4c ? _0x4d74f6 !== _0x120932 : false;
      const _0xda482d = !_0x4d74f6 && !!_0x33c8e0 && _0x33c8e0 === _0x120932;
      const _0x2ba3bf = !isArray && !clipboardReadFailed || _0x1dcad0 || _0x43b6ab && _0xda482d;
      if (_0x2ba3bf && !_0x260ace && !_0x164124) {
        _0x4b04f3("paste", {
          x: x,
          y: y
        });
        return;
      }
    }
    if (Array.isArray(pastedFiles) && pastedFiles.length > 0) {
      const _0x1c499f = await _0x3b4039(pastedFiles, x, y, _0x3466f0);
      if (!_0x3466f0.isImportCurrent()) {
        return;
      }
      if (_0x1c499f > 0) {
        _0x451ea6?.(_0x1c499f === 1 ? t("canvasNodeFlows.paste.filePasted") : t("canvasNodeFlows.paste.filesPasted", {
          count: _0x1c499f
        }), "success");
        return;
      }
    }
    if (pastedMedia) {
      const _0x6806a0 = await _0x46754a(pastedMedia.blob, pastedMedia.mimeType, x, y, _0x3466f0);
      if (!_0x3466f0.isImportCurrent()) {
        return;
      }
      if (_0x6806a0) {
        const _0x4dc2c5 = pastedMedia.mimeType.startsWith("image/") ? t("canvasNodeFlows.media.image") : pastedMedia.mimeType.startsWith("video/") ? t("canvasNodeFlows.media.video") : t("canvasNodeFlows.media.audio");
        _0x451ea6?.(t("canvasNodeFlows.paste.mediaPasted", {
          label: _0x4dc2c5
        }), "success");
        return;
      }
    }
    if (_0x32bd91) {
      _0x31df03(_0x32bd91, x, y);
      _0x451ea6?.(t("canvasNodeFlows.paste.textPasted"), "success");
      return;
    }
    if (clipboard && clipboard.length > 0 && !clipboardReadFailed) {
      _0x4b04f3("paste", {
        x: x,
        y: y
      });
      return;
    }
    if (clipboardReadFailed) {
      _0x451ea6?.(t("canvasNodeFlows.paste.clipboardReadFailed"), "error");
      return;
    }
    _0x451ea6?.(t("canvasNodeFlows.paste.clipboardEmpty"), "warning");
  }
  return {
    createNodeAtCursor: _0x2ca076,
    createMediaNodeFromBlob: _0x5672ef,
    handlePasteFromClipboard: _0x2c8eff
  };
}
