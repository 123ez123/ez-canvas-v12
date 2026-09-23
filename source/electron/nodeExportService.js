import { createReadStream, createWriteStream, existsSync, mkdirSync, mkdtempSync, renameSync, rmSync, statSync } from "node:fs";
import NodePathDefault from "node:path";
import { Readable } from "node:stream";
import { pipeline } from "node:stream/promises";
import YazlDefault from "yazl";
export const NODE_EXPORT_FILE_EXTENSION = ".zip";
export const NODE_EXPORT_MANIFEST_NAME = "manifest.json";
export const NODE_EXPORT_PACKAGE_KIND = "aiCanvas.nodeExport";
export const NODE_EXPORT_SCHEMA_VERSION = 1;
const KIND_DIR = Object.freeze({
  text: "Text",
  image: "image",
  video: "video",
  audio: "audio"
});
const KIND_DEFAULT_EXT = Object.freeze({
  text: "txt",
  image: "png",
  video: "mp4",
  audio: "mp3"
});
const MEDIA_KINDS = new Set(["image", "video", "audio"]);
const RESERVED_WINDOWS_NAMES = new Set(["CON", "PRN", "AUX", "NUL", "COM1", "COM2", "COM3", "COM4", "COM5", "COM6", "COM7", "COM8", "COM9", "LPT1", "LPT2", "LPT3", "LPT4", "LPT5", "LPT6", "LPT7", "LPT8", "LPT9"]);
function trimText(_0x4d7696) {
  return String(_0x4d7696 || "").trim();
}
function pad2(_0x505397) {
  return String(_0x505397).padStart(2, "0");
}
export function defaultNodeExportZipName(_0x45fffc = new Date()) {
  const _0x49aeb3 = _0x45fffc instanceof Date ? _0x45fffc : new Date(_0x45fffc);
  const _0x136e79 = [_0x49aeb3.getFullYear(), pad2(_0x49aeb3.getMonth() + 1), pad2(_0x49aeb3.getDate()), "-", pad2(_0x49aeb3.getHours()), pad2(_0x49aeb3.getMinutes()), pad2(_0x49aeb3.getSeconds())].join("");
  return "AI-CanvasPro-Export-" + _0x136e79 + NODE_EXPORT_FILE_EXTENSION;
}
export function withNodeExportZipExtension(_0x774788) {
  const _0x155f50 = trimText(_0x774788);
  if (!_0x155f50) {
    return _0x155f50;
  }
  if (NodePathDefault.extname(_0x155f50).toLowerCase() === NODE_EXPORT_FILE_EXTENSION) {
    return _0x155f50;
  } else {
    return "" + _0x155f50 + NODE_EXPORT_FILE_EXTENSION;
  }
}
function sanitizeArchiveBaseName(_0x3ceb9a, _0xeaee56) {
  let _0x407fc6 = trimText(_0x3ceb9a).replace(/[\\/:*?"<>|\x00-\x1F]/g, "_").replace(/\s+/g, " ").replace(/[. ]+$/g, "").slice(0, 120).trim();
  if (!_0x407fc6) {
    _0x407fc6 = _0xeaee56;
  }
  if (RESERVED_WINDOWS_NAMES.has(_0x407fc6.toUpperCase())) {
    _0x407fc6 = _0x407fc6 + "_";
  }
  return _0x407fc6 || "file";
}
function safeDecode(_0x889414) {
  try {
    return decodeURIComponent(_0x889414);
  } catch {
    return _0x889414;
  }
}
function basenameFromUrl(_0xc4bea6) {
  const _0x567300 = trimText(_0xc4bea6);
  if (!_0x567300) {
    return "";
  }
  try {
    const uRL = new URL(_0x567300);
    return safeDecode(uRL.pathname.split("/").filter(Boolean).pop() || "");
  } catch {
    return safeDecode(_0x567300.split(/[?#]/, 1)[0].replace(/\\/g, "/").split("/").pop() || "");
  }
}
function extensionFromValue(_0x428a20) {
  const _0x1fc6ee = basenameFromUrl(_0x428a20);
  const _0xf8fc4f = _0x1fc6ee.match(/\.([a-z0-9]{1,8})$/i);
  return String(_0xf8fc4f?.[1] || "").toLowerCase();
}
function getItemExtension(_0x1d3b08) {
  const kind = normalizeKind(_0x1d3b08?.kind);
  if (kind === "text") {
    return "txt";
  }
  return extensionFromValue(_0x1d3b08?.localPath) || extensionFromValue(_0x1d3b08?.url) || extensionFromValue(_0x1d3b08?.filenameHint) || KIND_DEFAULT_EXT[kind] || "bin";
}
function normalizeKind(_0x5769db) {
  const _0x3b371a = trimText(_0x5769db).toLowerCase();
  if (Object.prototype.hasOwnProperty.call(KIND_DIR, _0x3b371a)) {
    return _0x3b371a;
  } else {
    return "";
  }
}
function allocateArchivePath(_0x388ffc, _0x379a11) {
  const kind = normalizeKind(_0x388ffc?.kind);
  const _0x18f10d = KIND_DIR[kind];
  const _0x46a658 = kind || "file";
  const _0x55e5a9 = sanitizeArchiveBaseName(_0x388ffc?.filenameBase || _0x388ffc?.nodeName, _0x46a658);
  const itemExtension = getItemExtension(_0x388ffc);
  for (let _0xfab122 = 1; _0xfab122 < 1000; _0xfab122 += 1) {
    const _0x27392b = _0xfab122 === 1 ? "" : " (" + _0xfab122 + ")";
    const _0x20215a = _0x18f10d + "/" + _0x55e5a9 + _0x27392b + "." + itemExtension;
    const _0x17787b = _0x20215a.toLowerCase();
    if (_0x379a11.has(_0x17787b)) {
      continue;
    }
    _0x379a11.add(_0x17787b);
    return _0x20215a;
  }
  throw new Error("Unable to allocate unique export file name");
}
function normalizeRemoteUrl(_0x393dcd) {
  const _0x19ff84 = trimText(_0x393dcd);
  if (!_0x19ff84) {
    return "";
  }
  try {
    const uRL = new URL(_0x19ff84);
    if (uRL.protocol !== "http:" && uRL.protocol !== "https:") {
      return "";
    }
    return uRL.href;
  } catch {
    return "";
  }
}
function writeZip(_0x59b638, _0x3af732) {
  return new Promise((_0x113c79, _0x1d5a18) => {
    const writeStream = createWriteStream(_0x3af732);
    writeStream.once("close", _0x113c79);
    writeStream.once("error", _0x1d5a18);
    _0x59b638.outputStream.once("error", _0x1d5a18);
    _0x59b638.outputStream.pipe(writeStream);
    _0x59b638.end();
  });
}
async function downloadRemoteToTemp({
  url: _0x314d5e,
  tempDir: _0x537f9c,
  fetchImpl: _0x3f9905,
  ext: _0x33b758
}) {
  if (typeof _0x3f9905 !== "function") {
    throw new Error("fetch is not available in the main process");
  }
  const response_2f754b = await _0x3f9905(_0x314d5e);
  if (!response_2f754b?.ok) {
    throw new Error("HTTP " + (response_2f754b?.status || 0));
  }
  const _0x1bdf1f = NodePathDefault.join(_0x537f9c, "remote-" + Date.now() + "-" + Math.random().toString(36).slice(2) + "." + (_0x33b758 || "bin"));
  if (response_2f754b.body && typeof Readable.fromWeb === "function") {
    await pipeline(Readable.fromWeb(response_2f754b.body), createWriteStream(_0x1bdf1f));
  } else {
    const _0x53f39d = Buffer.from(await response_2f754b.arrayBuffer());
    await pipeline(Readable.from(_0x53f39d), createWriteStream(_0x1bdf1f));
  }
  const _0xa47628 = statSync(_0x1bdf1f);
  if (!_0xa47628.isFile()) {
    throw new Error("Remote download did not produce a file");
  }
  return _0x1bdf1f;
}
export async function saveNodeMediaToFile({
  outputPath: _0x4c14ff,
  item: _0x2fedc6,
  resolveLocalVirtualPath: _0x400e30,
  fetchImpl = globalThis.fetch
} = {}) {
  const kind = normalizeKind(_0x2fedc6?.kind);
  if (!MEDIA_KINDS.has(kind)) {
    throw new Error("Only media items can be saved");
  }
  const _0x5b4f93 = trimText(_0x4c14ff);
  if (!_0x5b4f93) {
    throw new Error("Save path is required");
  }
  if (!NodePathDefault.isAbsolute(_0x5b4f93)) {
    throw new Error("Save path must be absolute");
  }
  const _0x342bd6 = NodePathDefault.resolve(_0x5b4f93);
  const _0x10f578 = trimText(_0x2fedc6?.localPath);
  let _0x22ca96 = "";
  let _0x1960f8 = "";
  if (_0x10f578) {
    if (typeof _0x400e30 !== "function") {
      throw new Error("resolveLocalVirtualPath is required");
    }
    _0x22ca96 = _0x400e30(_0x10f578);
    if (!_0x22ca96) {
      throw new Error("Local media path is not allowed");
    }
    _0x22ca96 = NodePathDefault.resolve(_0x22ca96);
    const _0x5d61b9 = statSync(_0x22ca96);
    if (!_0x5d61b9.isFile()) {
      throw new Error("Local media path is not a file");
    }
    if (_0x22ca96 === _0x342bd6) {
      return {
        success: true,
        canceled: false,
        path: _0x342bd6,
        filename: NodePathDefault.basename(_0x342bd6),
        kind: kind
      };
    }
  } else {
    _0x1960f8 = normalizeRemoteUrl(_0x2fedc6?.url);
    if (!_0x1960f8) {
      throw new Error("Media source is required");
    }
    if (typeof fetchImpl !== "function") {
      throw new Error("fetch is not available in the main process");
    }
  }
  mkdirSync(NodePathDefault.dirname(_0x342bd6), {
    recursive: true
  });
  const _0x2e85b8 = NodePathDefault.join(NodePathDefault.dirname(_0x342bd6), "." + NodePathDefault.basename(_0x342bd6) + "." + process.pid + "-" + Date.now() + "-" + Math.random().toString(36).slice(2) + ".part");
  try {
    if (_0x22ca96) {
      await pipeline(createReadStream(_0x22ca96), createWriteStream(_0x2e85b8, {
        flags: "wx"
      }));
    } else {
      const impl = await fetchImpl(_0x1960f8);
      if (!impl?.ok) {
        throw new Error("HTTP " + (impl?.status || 0));
      }
      if (impl.body && typeof Readable.fromWeb === "function") {
        await pipeline(Readable.fromWeb(impl.body), createWriteStream(_0x2e85b8, {
          flags: "wx"
        }));
      } else {
        const _0x42460b = Buffer.from(await impl.arrayBuffer());
        await pipeline(Readable.from(_0x42460b), createWriteStream(_0x2e85b8, {
          flags: "wx"
        }));
      }
    }
    if (existsSync(_0x342bd6)) {
      rmSync(_0x342bd6, {
        force: true
      });
    }
    renameSync(_0x2e85b8, _0x342bd6);
    return {
      success: true,
      canceled: false,
      path: _0x342bd6,
      filename: NodePathDefault.basename(_0x342bd6),
      kind: kind
    };
  } finally {
    if (existsSync(_0x2e85b8)) {
      rmSync(_0x2e85b8, {
        force: true
      });
    }
  }
}
function createSkipped(node, _0xd0b0fa, _0x482588 = "") {
  return {
    nodeId: trimText(node?.nodeId),
    nodeName: trimText(node?.nodeName),
    nodeType: trimText(node?.nodeType),
    kind: normalizeKind(node?.kind) || trimText(node?.kind),
    reason: _0xd0b0fa,
    detail: trimText(_0x482588)
  };
}
function normalizeItems(_0x1c207b) {
  if (Array.isArray(_0x1c207b)) {
    return _0x1c207b.filter(_0x358e40 => _0x358e40 && typeof _0x358e40 === "object" && !Array.isArray(_0x358e40));
  } else {
    return [];
  }
}
export async function exportNodeItemsToZip({
  outputPath: _0x2393a2,
  items: _0x7ca51,
  resolveLocalVirtualPath: _0x1dd1f1,
  tempRoot: _0x5a92f1,
  fetchImpl = globalThis.fetch,
  now = new Date()
} = {}) {
  const _0x1287e4 = withNodeExportZipExtension(_0x2393a2);
  if (!_0x1287e4) {
    throw new Error("Export path is required");
  }
  if (!NodePathDefault.isAbsolute(_0x1287e4)) {
    throw new Error("Export path must be absolute");
  }
  const _0x1c1aa4 = NodePathDefault.resolve(_0x1287e4);
  if (typeof _0x1dd1f1 !== "function") {
    throw new Error("resolveLocalVirtualPath is required");
  }
  const items = normalizeItems(_0x7ca51);
  const set = new Set();
  const _0x5613cf = [];
  const _0x2ee923 = [];
  let _0x5b8424 = "";
  try {
    for (const _0xd77d6a of items) {
      const kind = normalizeKind(_0xd77d6a?.kind);
      if (!kind) {
        _0x2ee923.push(createSkipped(_0xd77d6a, "UNSUPPORTED_KIND"));
        continue;
      }
      if (kind === "text") {
        const _0x167b35 = String(_0xd77d6a?.text ?? "");
        if (!_0x167b35.trim()) {
          _0x2ee923.push(createSkipped(_0xd77d6a, "EMPTY_TEXT"));
          continue;
        }
        const _0x56c647 = allocateArchivePath({
          ..._0xd77d6a,
          kind: kind
        }, set);
        _0x5613cf.push({
          item: _0xd77d6a,
          kind: kind,
          archivePath: _0x56c647,
          buffer: Buffer.from(_0x167b35, "utf8"),
          compress: true
        });
        continue;
      }
      const _0x59e395 = trimText(_0xd77d6a?.localPath);
      if (_0x59e395) {
        const _0x1df7c5 = _0x1dd1f1(_0x59e395);
        if (!_0x1df7c5) {
          _0x2ee923.push(createSkipped(_0xd77d6a, "INVALID_LOCAL_PATH", _0x59e395));
          continue;
        }
        try {
          const _0x4c41ed = statSync(_0x1df7c5);
          if (!_0x4c41ed.isFile()) {
            _0x2ee923.push(createSkipped(_0xd77d6a, "LOCAL_PATH_NOT_FILE", _0x59e395));
            continue;
          }
          const _0x5ebd8a = allocateArchivePath({
            ..._0xd77d6a,
            kind: kind
          }, set);
          _0x5613cf.push({
            item: _0xd77d6a,
            kind: kind,
            archivePath: _0x5ebd8a,
            sourcePath: _0x1df7c5,
            compress: false
          });
        } catch (error_4a9efc) {
          _0x2ee923.push(createSkipped(_0xd77d6a, "LOCAL_FILE_MISSING", error_4a9efc?.message || _0x59e395));
        }
        continue;
      }
      const remoteUrl = normalizeRemoteUrl(_0xd77d6a?.url);
      if (!remoteUrl) {
        _0x2ee923.push(createSkipped(_0xd77d6a, "NO_MEDIA_SOURCE"));
        continue;
      }
      try {
        if (!_0x5b8424) {
          const _0x25e1d2 = _0x5a92f1 || NodePathDefault.dirname(_0x1c1aa4);
          mkdirSync(_0x25e1d2, {
            recursive: true
          });
          _0x5b8424 = mkdtempSync(NodePathDefault.join(_0x25e1d2, "aic-node-export-"));
        }
        const _0xf322c3 = await downloadRemoteToTemp({
          url: remoteUrl,
          tempDir: _0x5b8424,
          fetchImpl: fetchImpl,
          ext: getItemExtension(_0xd77d6a)
        });
        const _0x20a7f1 = allocateArchivePath({
          ..._0xd77d6a,
          kind: kind
        }, set);
        _0x5613cf.push({
          item: _0xd77d6a,
          kind: kind,
          archivePath: _0x20a7f1,
          sourcePath: _0xf322c3,
          compress: false
        });
      } catch (error_8e3ec2) {
        _0x2ee923.push(createSkipped(_0xd77d6a, "REMOTE_DOWNLOAD_FAILED", error_8e3ec2?.message || remoteUrl));
      }
    }
    if (_0x5613cf.length <= 0) {
      return {
        success: false,
        canceled: false,
        code: "NO_EXPORTABLE_ITEMS",
        exportedCount: 0,
        skipped: _0x2ee923,
        counts: {}
      };
    }
    const _0x114f0c = {
      text: 0,
      image: 0,
      video: 0,
      audio: 0
    };
    for (const _0xd31945 of _0x5613cf) {
      _0x114f0c[_0xd31945.kind] += 1;
    }
    const _0x1f0da2 = {
      schemaVersion: NODE_EXPORT_SCHEMA_VERSION,
      packageKind: NODE_EXPORT_PACKAGE_KIND,
      exportedAt: (now instanceof Date ? now : new Date(now)).toISOString(),
      exportedCount: _0x5613cf.length,
      counts: _0x114f0c,
      items: _0x5613cf.map(_0x25c26b => ({
        nodeId: trimText(_0x25c26b.item?.nodeId),
        nodeName: trimText(_0x25c26b.item?.nodeName),
        nodeType: trimText(_0x25c26b.item?.nodeType),
        kind: _0x25c26b.kind,
        archivePath: _0x25c26b.archivePath
      })),
      skipped: _0x2ee923
    };
    mkdirSync(NodePathDefault.dirname(_0x1c1aa4), {
      recursive: true
    });
    const zipFile = new YazlDefault.ZipFile();
    for (const _0x129e62 of _0x5613cf) {
      if (_0x129e62.buffer) {
        zipFile.addBuffer(_0x129e62.buffer, _0x129e62.archivePath);
      } else {
        zipFile.addFile(_0x129e62.sourcePath, _0x129e62.archivePath, {
          compress: _0x129e62.compress !== false
        });
      }
    }
    zipFile.addBuffer(Buffer.from(JSON.stringify(_0x1f0da2, null, 2) + "\n", "utf8"), NODE_EXPORT_MANIFEST_NAME);
    await writeZip(zipFile, _0x1c1aa4);
    return {
      success: true,
      canceled: false,
      path: _0x1c1aa4,
      filename: NodePathDefault.basename(_0x1c1aa4),
      exportedCount: _0x5613cf.length,
      skipped: _0x2ee923,
      counts: _0x114f0c
    };
  } finally {
    if (_0x5b8424 && existsSync(_0x5b8424)) {
      rmSync(_0x5b8424, {
        recursive: true,
        force: true
      });
    }
  }
}
