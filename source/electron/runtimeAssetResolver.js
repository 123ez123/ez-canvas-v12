import NodePathDefault from "node:path";
const RUNTIME_DIRNAME = "runtime";
const DEV_RUNTIME_DIR = NodePathDefault.join(".electron-runtime", "runtime");
const CERTIFI_CA_BUNDLE_RELATIVE_PATH = NodePathDefault.join("site-packages", "certifi", "cacert.pem");
function normalizeRoot(_0x5b5dab) {
  return String(_0x5b5dab || "").trim();
}
function getDirectoryEntryName(_0x12542c) {
  if (typeof _0x12542c === "string") {
    return _0x12542c;
  } else {
    return String(_0x12542c?.name || "");
  }
}
function isDirectoryEntry(_0x449ffb) {
  if (typeof _0x449ffb?.isDirectory === "function") {
    return _0x449ffb.isDirectory();
  } else {
    return true;
  }
}
function collectPythonLibCaBundleCandidates({
  pythonRoot: _0x54c4ab,
  readdirSync: _0x11610a
}) {
  const _0x40cf51 = NodePathDefault.join(_0x54c4ab, "lib");
  let _0x56af60 = [];
  try {
    _0x56af60 = _0x11610a(_0x40cf51, {
      withFileTypes: true
    });
  } catch {
    return [];
  }
  return _0x56af60.filter(_0x5959c9 => isDirectoryEntry(_0x5959c9)).map(_0x503157 => getDirectoryEntryName(_0x503157)).filter(_0x8f4e71 => /^python\d+(?:\.\d+)*$/i.test(_0x8f4e71)).map(_0x4af5f8 => NodePathDefault.join(_0x40cf51, _0x4af5f8, CERTIFI_CA_BUNDLE_RELATIVE_PATH));
}
export function resolveRuntimeRoot({
  appIsPackaged = false,
  appRoot = "",
  resourcesPath = ""
} = {}) {
  const root = normalizeRoot(appIsPackaged ? resourcesPath : appRoot);
  if (!root) {
    return "";
  }
  if (appIsPackaged) {
    return NodePathDefault.join(root, RUNTIME_DIRNAME);
  } else {
    return NodePathDefault.join(root, DEV_RUNTIME_DIR);
  }
}
export function resolveRuntimeToolPath({
  name: _0x35352b,
  runtimeRoot: _0x4f94b7,
  appIsPackaged = true,
  appRoot = "",
  platform = process.platform,
  existsSync = () => false
} = {}) {
  const _0x471d0b = String(_0x35352b || "").trim();
  const root = normalizeRoot(_0x4f94b7);
  if (!_0x471d0b || !root) {
    return "";
  }
  const _0x5d29bd = platform === "win32" && !_0x471d0b.toLowerCase().endsWith(".exe") ? _0x471d0b + ".exe" : _0x471d0b;
  const _0x3bb7d0 = [NodePathDefault.join(root, "ffmpeg", "bin", _0x5d29bd)];
  if (!appIsPackaged && platform === "win32" && normalizeRoot(appRoot)) {
    _0x3bb7d0.unshift(NodePathDefault.join(appRoot, "vendor", "ffmpeg", "windows-x64", "bin", _0x5d29bd));
  }
  return _0x3bb7d0.find(_0x5377ad => existsSync(_0x5377ad)) || "";
}
export function resolveRuntimeDreaminaCliPath({
  runtimeRoot: _0x33a49f,
  platform = process.platform,
  existsSync = () => false
} = {}) {
  const root = normalizeRoot(_0x33a49f);
  if (!root) {
    return "";
  }
  const _0x5c4c42 = platform === "win32" ? "dreamina.exe" : "dreamina";
  const _0x23f98e = NodePathDefault.join(root, "dreamina", _0x5c4c42);
  if (existsSync(_0x23f98e)) {
    return _0x23f98e;
  } else {
    return "";
  }
}
export function resolveRuntimePythonCaBundlePath({
  runtimeRoot: _0x1678b3,
  existsSync = () => false,
  readdirSync = () => []
} = {}) {
  const root = normalizeRoot(_0x1678b3);
  if (!root) {
    return "";
  }
  const _0x250caa = NodePathDefault.join(root, "python");
  const _0x227a85 = [NodePathDefault.join(root, "backend", "certifi", "cacert.pem"), NodePathDefault.join(_0x250caa, "Lib", CERTIFI_CA_BUNDLE_RELATIVE_PATH), ...collectPythonLibCaBundleCandidates({
    pythonRoot: _0x250caa,
    readdirSync: readdirSync
  })];
  return _0x227a85.find(_0x38cbd6 => existsSync(_0x38cbd6)) || "";
}
export function buildRuntimePythonCertificateEnv({
  runtimeRoot: _0x44e596,
  existsSync = () => false,
  readdirSync = () => [],
  env = {}
} = {}) {
  const _0x5a9e2f = [env.REQUESTS_CA_BUNDLE, env.SSL_CERT_FILE].map(_0x3e0f51 => normalizeRoot(_0x3e0f51)).find(_0x1d93a1 => _0x1d93a1 && existsSync(_0x1d93a1));
  const runtimePythonCaBundlePath = _0x5a9e2f || resolveRuntimePythonCaBundlePath({
    runtimeRoot: _0x44e596,
    existsSync: existsSync,
    readdirSync: readdirSync
  });
  if (!runtimePythonCaBundlePath) {
    return {};
  }
  return {
    SSL_CERT_FILE: runtimePythonCaBundlePath,
    REQUESTS_CA_BUNDLE: runtimePythonCaBundlePath
  };
}
export function buildRuntimeToolEnv({
  runtimeRoot: _0x44439a,
  appIsPackaged = true,
  appRoot = "",
  platform = process.platform,
  existsSync = () => false
} = {}) {
  const _0x559154 = normalizeRoot(_0x44439a) ? NodePathDefault.join(_0x44439a, "codex", platform === "win32" ? "codex.exe" : "codex") : "";
  return {
    AIC_FFMPEG_EXE: resolveRuntimeToolPath({
      name: "ffmpeg",
      runtimeRoot: _0x44439a,
      appIsPackaged: appIsPackaged,
      appRoot: appRoot,
      platform: platform,
      existsSync: existsSync
    }),
    AIC_FFPROBE_EXE: resolveRuntimeToolPath({
      name: "ffprobe",
      runtimeRoot: _0x44439a,
      appIsPackaged: appIsPackaged,
      appRoot: appRoot,
      platform: platform,
      existsSync: existsSync
    }),
    AIC_DREAMINA_CLI_EXE: resolveRuntimeDreaminaCliPath({
      runtimeRoot: _0x44439a,
      platform: platform,
      existsSync: existsSync
    }),
    ...(_0x559154 && existsSync(_0x559154) ? {
      AIC_CODEX_CLI_EXE: _0x559154
    } : {})
  };
}
