import NodePathDefault from "node:path";
export function resolvePreferredRuntimePythonCommand({
  existsSync: _0x194793,
  fallbackCommand = "",
  platform = process.platform,
  runtimeRoot = ""
} = {}) {
  const _0x437064 = platform === "win32" ? [NodePathDefault.join(runtimeRoot, "python", "python.exe"), NodePathDefault.join(runtimeRoot, "python", "Scripts", "python.exe"), fallbackCommand] : [NodePathDefault.join(runtimeRoot, "python", "bin", "python3"), NodePathDefault.join(runtimeRoot, "python", "bin", "python"), fallbackCommand];
  return _0x437064.find(_0x35654e => NodePathDefault.isAbsolute(_0x35654e) ? _0x194793(_0x35654e) : true);
}
const ASR_RUNTIME_DIRNAME = "asr";
const RUNTIME_DIRNAME = "runtime";
const CURRENT_STATE_FILENAME = "current.json";
function normalizeRoot(_0x4ba3dd) {
  return String(_0x4ba3dd || "").trim();
}
function isSameOrInsidePath(_0x5d3766, _0x33cdc1) {
  const _0x4c409d = NodePathDefault.resolve(_0x5d3766);
  const _0xa5577f = NodePathDefault.resolve(_0x33cdc1);
  const _0x55100f = NodePathDefault.relative(_0xa5577f, _0x4c409d);
  return _0x55100f === "" || !!_0x55100f && !_0x55100f.startsWith("..") && !NodePathDefault.isAbsolute(_0x55100f);
}
export function resolveAsrRuntimeBaseDir(_0x274297 = "") {
  const root = normalizeRoot(_0x274297);
  if (root) {
    return NodePathDefault.join(root, RUNTIME_DIRNAME, ASR_RUNTIME_DIRNAME);
  } else {
    return "";
  }
}
export function resolveAsrRuntimeStatePath(_0x4238d2 = "") {
  const asrRuntimeBaseDir = resolveAsrRuntimeBaseDir(_0x4238d2);
  if (asrRuntimeBaseDir) {
    return NodePathDefault.join(asrRuntimeBaseDir, CURRENT_STATE_FILENAME);
  } else {
    return "";
  }
}
export function normalizeAsrRuntimeVersion(_0x4636f2 = "") {
  const _0xe53662 = String(_0x4636f2 || "").trim();
  return _0xe53662.replace(/[^a-zA-Z0-9._-]/g, "_").slice(0, 80) || "unknown";
}
export function resolveAsrRuntimeInstallDir({
  userDataRoot = "",
  version = ""
} = {}) {
  const asrRuntimeBaseDir = resolveAsrRuntimeBaseDir(userDataRoot);
  if (!asrRuntimeBaseDir) {
    return "";
  }
  return NodePathDefault.join(asrRuntimeBaseDir, "versions", normalizeAsrRuntimeVersion(version));
}
export function readInstalledAsrRuntimeState({
  userDataRoot = "",
  existsSync = () => false,
  readFileSync = () => ""
} = {}) {
  const asrRuntimeStatePath = resolveAsrRuntimeStatePath(userDataRoot);
  if (!asrRuntimeStatePath || !existsSync(asrRuntimeStatePath)) {
    return null;
  }
  try {
    const _0x10cf47 = JSON.parse(String(readFileSync(asrRuntimeStatePath, "utf8") || "{}"));
    const root = normalizeRoot(_0x10cf47?.runtimeRoot);
    const asrRuntimeBaseDir = resolveAsrRuntimeBaseDir(userDataRoot);
    if (!asrRuntimeBaseDir || !isSameOrInsidePath(root, asrRuntimeBaseDir)) {
      return null;
    }
    if (!root || !existsSync(root)) {
      return null;
    }
    return {
      version: String(_0x10cf47?.version || ""),
      runtimeRoot: root,
      platform: String(_0x10cf47?.platform || ""),
      arch: String(_0x10cf47?.arch || ""),
      installedAt: Number(_0x10cf47?.installedAt || 0) || 0
    };
  } catch {
    return null;
  }
}
export function resolveAsrRuntimePythonCommand({
  userDataRoot = "",
  existsSync = () => false,
  readFileSync = () => "",
  fallbackCommand = "",
  platform = process.platform
} = {}) {
  const installedAsrRuntimeState = readInstalledAsrRuntimeState({
    userDataRoot: userDataRoot,
    existsSync: existsSync,
    readFileSync: readFileSync
  });
  if (!installedAsrRuntimeState?.runtimeRoot) {
    return fallbackCommand;
  }
  return resolvePreferredRuntimePythonCommand({
    existsSync: existsSync,
    fallbackCommand: fallbackCommand,
    platform: platform,
    runtimeRoot: installedAsrRuntimeState.runtimeRoot
  });
}
