import { createHash } from "node:crypto";
import { createReadStream, createWriteStream, existsSync, readFileSync } from "node:fs";
import { mkdir, readdir, rm, rename, writeFile } from "node:fs/promises";
import NodePathDefault from "node:path";
import { Readable } from "node:stream";
import { pipeline } from "node:stream/promises";
import ExtractZipDefault from "extract-zip";
import { resolveAsrRuntimeBaseDir, resolveAsrRuntimeInstallDir, resolveAsrRuntimePythonCommand, resolveAsrRuntimeStatePath } from "../asrRuntimeResolver.js";
import { resolvePreferredRuntimePythonCommand } from "../pythonRuntimeResolver.js";
const ASR_RUNTIME_STAGE = Object.freeze({
  CHECK: "asr-runtime-check",
  MANIFEST: "asr-runtime-manifest",
  DOWNLOAD: "asr-runtime-download",
  EXTRACT: "asr-runtime-extract",
  VERIFY: "asr-runtime-verify"
});
function normalizeText(_0x47df15) {
  return String(_0x47df15 || "").trim();
}
function normalizeUrl(_0x59cba3) {
  const text = normalizeText(_0x59cba3);
  if (!text) {
    return "";
  }
  try {
    const uRL = new URL(text);
    if (uRL.protocol === "http:" || uRL.protocol === "https:") {
      return uRL.href;
    } else {
      return "";
    }
  } catch {
    return "";
  }
}
function normalizePlatform(_0x42f22e = process.platform) {
  const _0x179352 = normalizeText(_0x42f22e).toLowerCase();
  return _0x179352 || process.platform;
}
function normalizeArch(_0x586b5b = process.arch) {
  const _0x2b831a = normalizeText(_0x586b5b).toLowerCase();
  return _0x2b831a || process.arch;
}
function normalizeManifestPackage(_0x4780c8 = {}) {
  if (!_0x4780c8 || typeof _0x4780c8 !== "object") {
    return null;
  }
  const url = normalizeUrl(_0x4780c8.url);
  const _0x24fb4c = Array.isArray(_0x4780c8.mirrors) ? _0x4780c8.mirrors.map(_0x22fe7a => normalizeUrl(typeof _0x22fe7a === "string" ? _0x22fe7a : _0x22fe7a?.url)).filter(Boolean) : [];
  return {
    version: normalizeText(_0x4780c8.version),
    platform: normalizePlatform(_0x4780c8.platform),
    arch: normalizeArch(_0x4780c8.arch),
    url: url,
    mirrors: _0x24fb4c,
    sha256: normalizeText(_0x4780c8.sha256).toLowerCase(),
    size: Number(_0x4780c8.size || 0) || 0
  };
}
export function selectAsrRuntimePackage(_0x2e07fe = {}, {
  platform = process.platform,
  arch = process.arch
} = {}) {
  const platform2 = normalizePlatform(platform);
  const arch2 = normalizeArch(arch);
  const _0x1e47df = Array.isArray(_0x2e07fe?.packages) ? _0x2e07fe.packages.map(normalizeManifestPackage).filter(Boolean) : [normalizeManifestPackage(_0x2e07fe)].filter(Boolean);
  return _0x1e47df.find(_0x3a4103 => _0x3a4103.platform === platform2 && _0x3a4103.arch === arch2 && (_0x3a4103.url || _0x3a4103.mirrors.length)) || null;
}
function getPackageDownloadUrl(_0x125ad6 = {}) {
  return normalizeUrl(_0x125ad6.url) || _0x125ad6.mirrors?.find(Boolean) || "";
}
async function hashFileSha256(_0x8e1583) {
  const hash = createHash("sha256");
  for await (const _0x2865cd of createReadStream(_0x8e1583)) {
    hash.update(_0x2865cd);
  }
  return hash.digest("hex");
}
async function downloadToFile({
  fetchImpl = fetch,
  queue: _0x13aa1d,
  task: _0x4b9e69,
  targetPath: _0x16fb0e,
  url: _0xdca9a8
} = {}) {
  const impl = await fetchImpl(_0xdca9a8);
  if (!impl?.ok) {
    throw new Error("ASR runtime download failed: HTTP " + (impl?.status || "unknown"));
  }
  const _0x30f5c5 = Number(impl.headers?.get?.("content-length") || 0) || 0;
  let _0x332a4c = 0;
  const _0x80754f = impl.body?.getReader ? Readable.fromWeb(impl.body) : impl.body;
  if (!_0x80754f) {
    throw new Error("ASR runtime download response is empty");
  }
  await mkdir(NodePathDefault.dirname(_0x16fb0e), {
    recursive: true
  });
  await pipeline(_0x80754f, async function* (_0x30ed8e) {
    for await (const _0x258198 of _0x30ed8e) {
      _0x332a4c += Buffer.byteLength(_0x258198);
      if (_0x30f5c5 > 0) {
        const _0x5c82d8 = Math.max(0, Math.min(1, _0x332a4c / _0x30f5c5));
        _0x13aa1d?.emitProgress?.(_0x4b9e69, 0.18 + _0x5c82d8 * 0.42, "Downloading subtitle component " + Math.round(_0x5c82d8 * 100) + "%", {
          stage: ASR_RUNTIME_STAGE.DOWNLOAD
        });
      }
      yield _0x258198;
    }
  }, createWriteStream(_0x16fb0e));
}
async function readManifest({
  fetchImpl = fetch,
  manifestUrl = ""
} = {}) {
  const url = normalizeUrl(manifestUrl);
  if (!url) {
    throw new Error("ASR runtime manifest URL is not configured");
  }
  const impl = await fetchImpl(url);
  if (!impl?.ok) {
    throw new Error("ASR runtime manifest request failed: HTTP " + (impl?.status || "unknown"));
  }
  return await impl.json();
}
function resolvePythonInExtractedRuntime(_0xa4fa02, _0x26d083 = process.platform) {
  return resolvePreferredRuntimePythonCommand({
    existsSync: existsSync,
    fallbackCommand: "",
    platform: _0x26d083,
    runtimeRoot: _0xa4fa02
  });
}
async function resolveExtractedRuntimeRoot(_0x2ff571, _0x5a7be2 = process.platform) {
  if (resolvePythonInExtractedRuntime(_0x2ff571, _0x5a7be2)) {
    return _0x2ff571;
  }
  const _0x494978 = await readdir(_0x2ff571, {
    withFileTypes: true
  });
  const _0x2c38eb = _0x494978.filter(_0xcd12c4 => _0xcd12c4.isDirectory()).map(_0x3e61d2 => NodePathDefault.join(_0x2ff571, _0x3e61d2.name));
  if (_0x2c38eb.length === 1 && resolvePythonInExtractedRuntime(_0x2c38eb[0], _0x5a7be2)) {
    return _0x2c38eb[0];
  }
  throw new Error("ASR runtime archive must contain a python runtime directory");
}
async function writeCurrentRuntimeState({
  arch: _0x2151e5,
  manifestUrl: _0x41c0b1,
  platform: _0x392123,
  runtimeRoot: _0x21dd35,
  sha256: _0x583130,
  statePath: _0x13cb7b,
  version: _0x2d207c
}) {
  await mkdir(NodePathDefault.dirname(_0x13cb7b), {
    recursive: true
  });
  await writeFile(_0x13cb7b, JSON.stringify({
    version: _0x2d207c,
    runtimeRoot: _0x21dd35,
    platform: _0x392123,
    arch: _0x2151e5,
    sha256: _0x583130,
    manifestUrl: _0x41c0b1,
    installedAt: Date.now()
  }, null, 2) + "\n", "utf8");
}
async function runAsrRuntimeSmoke({
  appRoot: _0x46f5ee,
  pythonCommand: _0x29617c,
  queue: _0xaed177,
  task: _0x16ee98
} = {}) {
  if (!_0x29617c) {
    throw new Error("ASR Python runtime is unavailable");
  }
  await _0xaed177.runProcess(_0x16ee98, _0x29617c, ["-c", ["import torch", "import torchaudio", "import funasr", "import modelscope", "from nemo.collections.asr.models import SortformerEncLabelModel", "print('asr runtime smoke ok')"].join("; ")], {
    cwd: _0x46f5ee,
    progressMessage: "Verifying subtitle component"
  });
}
export function createAsrRuntimeInstallMediaTaskHandler({
  appRoot = process.cwd(),
  fetchImpl = fetch,
  getAsrRuntimeManifestUrl = () => "",
  getUserDataRoot = () => "",
  resolveFallbackPythonCommand = () => "",
  platform = process.platform,
  arch = process.arch
} = {}) {
  return async (_0xa01b72, _0xd9cb5e) => {
    const text = normalizeText(getUserDataRoot?.());
    if (!text) {
      throw new Error("User data directory is unavailable");
    }
    const _0xf9d79 = _0xa01b72?.payload?.args?.forceRepair === true;
    _0xd9cb5e.emitProgress(_0xa01b72, 0.03, "Checking subtitle component", {
      stage: ASR_RUNTIME_STAGE.CHECK
    });
    const asrRuntimePythonCommand = resolveAsrRuntimePythonCommand({
      userDataRoot: text,
      existsSync: existsSync,
      readFileSync: readFileSync,
      fallbackCommand: "",
      platform: platform
    });
    if (asrRuntimePythonCommand && !_0xf9d79) {
      return {
        success: true,
        available: true,
        source: "installed",
        pythonCommand: asrRuntimePythonCommand
      };
    }
    const text2 = normalizeText(resolveFallbackPythonCommand?.());
    if (!_0xf9d79 && text2 && existsSync(text2)) {
      try {
        await runAsrRuntimeSmoke({
          appRoot: appRoot,
          pythonCommand: text2,
          queue: _0xd9cb5e,
          task: _0xa01b72
        });
        return {
          success: true,
          available: true,
          source: "bundled",
          pythonCommand: text2
        };
      } catch {}
    }
    _0xd9cb5e.emitProgress(_0xa01b72, 0.1, "Loading subtitle component manifest", {
      stage: ASR_RUNTIME_STAGE.MANIFEST
    });
    const url = normalizeUrl(_0xa01b72?.payload?.args?.manifestUrl) || normalizeUrl(getAsrRuntimeManifestUrl?.());
    const manifest = await readManifest({
      fetchImpl: fetchImpl,
      manifestUrl: url
    });
    const asrRuntimePackage = selectAsrRuntimePackage(manifest, {
      platform: platform,
      arch: arch
    });
    if (!asrRuntimePackage) {
      throw new Error("No ASR runtime package for " + platform + "-" + arch);
    }
    const packageDownloadUrl = getPackageDownloadUrl(asrRuntimePackage);
    const version = asrRuntimePackage.version || normalizeText(manifest?.version) || "unknown";
    const asrRuntimeBaseDir = resolveAsrRuntimeBaseDir(text);
    const asrRuntimeInstallDir = resolveAsrRuntimeInstallDir({
      userDataRoot: text,
      version: version
    });
    const asrRuntimeStatePath = resolveAsrRuntimeStatePath(text);
    const _0xa0f225 = NodePathDefault.join(asrRuntimeBaseDir, "_tmp", _0xa01b72.id);
    const _0x352758 = NodePathDefault.join(_0xa0f225, "asr-runtime.zip");
    const _0x17e6be = NodePathDefault.join(_0xa0f225, "extract");
    await rm(_0xa0f225, {
      recursive: true,
      force: true
    });
    await mkdir(_0x17e6be, {
      recursive: true
    });
    await downloadToFile({
      fetchImpl: fetchImpl,
      queue: _0xd9cb5e,
      task: _0xa01b72,
      targetPath: _0x352758,
      url: packageDownloadUrl
    });
    if (asrRuntimePackage.sha256) {
      const _0x42fa5e = await hashFileSha256(_0x352758);
      if (_0x42fa5e.toLowerCase() !== asrRuntimePackage.sha256) {
        throw new Error("ASR runtime checksum verification failed");
      }
    }
    _0xd9cb5e.emitProgress(_0xa01b72, 0.68, "Extracting subtitle component", {
      stage: ASR_RUNTIME_STAGE.EXTRACT
    });
    await ExtractZipDefault(_0x352758, {
      dir: _0x17e6be
    });
    const extractedRuntimeRoot = await resolveExtractedRuntimeRoot(_0x17e6be, platform);
    await rm(asrRuntimeStatePath, {
      force: true
    });
    await rm(asrRuntimeInstallDir, {
      recursive: true,
      force: true
    });
    await mkdir(NodePathDefault.dirname(asrRuntimeInstallDir), {
      recursive: true
    });
    await rename(extractedRuntimeRoot, asrRuntimeInstallDir);
    const preferredRuntimePythonCommand = resolvePreferredRuntimePythonCommand({
      existsSync: existsSync,
      fallbackCommand: "",
      platform: platform,
      runtimeRoot: asrRuntimeInstallDir
    });
    _0xd9cb5e.emitProgress(_0xa01b72, 0.84, "Verifying subtitle component", {
      stage: ASR_RUNTIME_STAGE.VERIFY
    });
    await runAsrRuntimeSmoke({
      appRoot: appRoot,
      pythonCommand: preferredRuntimePythonCommand,
      queue: _0xd9cb5e,
      task: _0xa01b72
    });
    await writeCurrentRuntimeState({
      arch: arch,
      manifestUrl: url,
      platform: platform,
      runtimeRoot: asrRuntimeInstallDir,
      sha256: asrRuntimePackage.sha256,
      statePath: asrRuntimeStatePath,
      version: version
    });
    await rm(_0xa0f225, {
      recursive: true,
      force: true
    });
    return {
      success: true,
      available: true,
      source: "downloaded",
      version: version,
      runtimeRoot: asrRuntimeInstallDir
    };
  };
}
