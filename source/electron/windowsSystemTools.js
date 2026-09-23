import { Buffer } from "node:buffer";
import NodePathDefault from "node:path";
const MAX_FAILURE_TEXT_LENGTH = 2000;
const WINDOWS_SYSTEM_TOOLS = Object.freeze({
  netstat: {
    fallback: "netstat.exe",
    relativePath: ["System32", "netstat.exe"]
  },
  powershell: {
    fallback: "powershell.exe",
    relativePath: ["System32", "WindowsPowerShell", "v1.0", "powershell.exe"]
  },
  taskkill: {
    fallback: "taskkill.exe",
    relativePath: ["System32", "taskkill.exe"]
  }
});
function resolveWindowsRoot(_0x53d899 = process.env) {
  const _0x73261e = [_0x53d899?.SystemRoot, _0x53d899?.SYSTEMROOT, _0x53d899?.WINDIR, _0x53d899?.windir];
  for (const _0x59c2a1 of _0x73261e) {
    const _0x37df20 = String(_0x59c2a1 || "").trim().replace(/^"|"$/g, "");
    if (NodePathDefault.win32.isAbsolute(_0x37df20)) {
      return _0x37df20;
    }
  }
  return "";
}
export function resolveWindowsSystemToolPath(_0x35f4d9, {
  env = process.env
} = {}) {
  const _0x5ad4ba = WINDOWS_SYSTEM_TOOLS[String(_0x35f4d9 || "").trim().toLowerCase()];
  if (!_0x5ad4ba) {
    throw new TypeError("Unsupported Windows system tool: " + _0x35f4d9);
  }
  const windowsRoot = resolveWindowsRoot(env);
  if (windowsRoot) {
    return NodePathDefault.win32.join(windowsRoot, ..._0x5ad4ba.relativePath);
  } else {
    return _0x5ad4ba.fallback;
  }
}
function normalizeFailureText(_0x311e2f) {
  const _0x32abbe = Buffer.isBuffer(_0x311e2f) ? _0x311e2f.toString("utf8") : String(_0x311e2f ?? "");
  return _0x32abbe.slice(0, MAX_FAILURE_TEXT_LENGTH);
}
export function describeSystemCommandFailure(_0xb079f2) {
  const _0x3afac5 = {};
  for (const _0x59a01d of ["code", "errno", "status", "signal", "syscall", "path"]) {
    if (_0xb079f2?.[_0x59a01d] !== undefined) {
      _0x3afac5[_0x59a01d] = _0xb079f2[_0x59a01d];
    }
  }
  const failureText = normalizeFailureText(_0xb079f2?.message);
  const failureText2 = normalizeFailureText(_0xb079f2?.stderr);
  if (failureText) {
    _0x3afac5.message = failureText;
  }
  if (failureText2) {
    _0x3afac5.stderr = failureText2;
  }
  return _0x3afac5;
}
export const __windowsSystemToolsForTest = {
  resolveWindowsRoot: resolveWindowsRoot
};
