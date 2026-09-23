import NodePathDefault from "node:path";
export function resolveNativeBackendExecutable({
  runtimeRoot: _0x1f9883,
  platform = process.platform
}) {
  const _0x417edd = platform === "win32" ? "aicanvas-backend.exe" : "aicanvas-backend";
  return NodePathDefault.join(_0x1f9883, "backend", _0x417edd);
}
export function resolveBackendLaunchSpec({
  appIsPackaged: _0x13a73b,
  appRoot: _0x16c48b,
  runtimeRoot: _0x1af351,
  platform = process.platform,
  existsSync: _0x2adde6,
  pythonCommand: _0x2bb871
}) {
  if (!_0x13a73b) {
    return {
      kind: "python-source",
      command: _0x2bb871,
      args: ["server.py"],
      cwd: _0x16c48b
    };
  }
  const nativeBackendExecutable = resolveNativeBackendExecutable({
    runtimeRoot: _0x1af351,
    platform: platform
  });
  if (!_0x2adde6(nativeBackendExecutable)) {
    throw new Error("Packaged backend executable is missing: " + nativeBackendExecutable + ". Rebuild the native backend before packaging.");
  }
  return {
    kind: "native-backend",
    command: nativeBackendExecutable,
    args: [],
    cwd: _0x16c48b
  };
}
