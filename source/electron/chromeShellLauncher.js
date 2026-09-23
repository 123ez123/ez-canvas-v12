import { spawn } from "node:child_process";
import { existsSync, mkdirSync, readFileSync, writeFileSync } from "node:fs";
import NodePathDefault from "node:path";
import { identifyChromeShellBrowser } from "./chromeShellBrowserVersion.js";
import { attachChromeShellStartupDiagnostics } from "./chromeShellStartupDiagnostics.js";
import { prepareWindowsChromeShellTaskbarIdentity } from "./windowsTaskbarIdentity.js";
const TRUE_RE = /^(1|true|yes|on)$/i;
const FALSE_RE = /^(0|false|no|off)$/i;
const DEFAULT_EARLY_EXIT_GRACE_MS = 5000;
const CHROME_SHELL_SPAWN_ERROR_CODE = "CHROME_SHELL_SPAWN_ERROR";
const WINDOWS_ACTIVATION_TIMEOUT_MS = 6000;
const TRACKED_CLOSE_GRACE_MS = 1500;
const TRACKED_CLOSE_FORCE_MS = 2500;
const BACKGROUND_RESPONSIVENESS_ARGS = Object.freeze(["--disable-background-timer-throttling", "--disable-renderer-backgrounding", "--disable-backgrounding-occluded-windows"]);
function envFlag(_0x2d3726, _0xb33c) {
  const _0x4cd0f6 = String(_0x2d3726?.[_0xb33c] || "").trim();
  if (!_0x4cd0f6) {
    return null;
  }
  if (TRUE_RE.test(_0x4cd0f6)) {
    return true;
  }
  if (FALSE_RE.test(_0x4cd0f6)) {
    return false;
  }
  return null;
}
export function shouldUseChromeShellRuntime(_0x3cf83d = process.env, {
  appIsPackaged = false,
  platform = process.platform
} = {}) {
  const _0x2d61fb = String(_0x3cf83d?.AIC_CANVAS_RUNTIME || "").trim().toLowerCase();
  if (envFlag(_0x3cf83d, "AIC_USE_ELECTRON_CANVAS") === true && (!appIsPackaged || platform !== "win32" && platform !== "darwin")) {
    return false;
  }
  if (_0x2d61fb === "electron" || _0x2d61fb === "browser-window") {
    return false;
  }
  if (_0x2d61fb === "chrome-shell" || _0x2d61fb === "edge-shell") {
    return true;
  }
  if (envFlag(_0x3cf83d, "AIC_USE_CHROME_SHELL") === true) {
    return true;
  }
  return true;
}
export function shouldQuitWhenAllElectronWindowsClosed({
  platform = process.platform,
  useChromeShellRuntime = false
} = {}) {
  if (useChromeShellRuntime) {
    return false;
  }
  return platform !== "darwin";
}
export function isChromeShellLaunchActive(_0x3795f5) {
  const process = _0x3795f5?.process;
  if (!process) {
    return false;
  }
  return process.exitCode == null && process.signalCode == null && process.killed !== true;
}
export function buildChromeShellAppUrl(_0x214dc8, {
  appIsPackaged = false
} = {}) {
  const uRL = new URL(String(_0x214dc8 || "http://127.0.0.1:8777/"));
  uRL.searchParams.set("aicRuntime", "chrome-shell");
  if (appIsPackaged) {
    uRL.searchParams.set("aicPackaged", "1");
  } else {
    uRL.searchParams.delete("aicPackaged");
  }
  return uRL.href;
}
export function resolveChromeShellAppIdentity(_0x14f170) {
  try {
    const uRL = new URL(String(_0x14f170 || ""));
    if (uRL.protocol !== "http:" && uRL.protocol !== "https:" || uRL.username || uRL.password || uRL.searchParams.get("aicRuntime") !== "chrome-shell") {
      return "";
    }
    return uRL.protocol + "//" + uRL.host + uRL.pathname;
  } catch {
    return "";
  }
}
function candidatePathsForPlatform(_0xeecbfb = process.env, _0xec12c3 = process.platform) {
  if (_0xec12c3 === "win32") {
    const ProgramFiles = _0xeecbfb.ProgramFiles || _0xeecbfb.PROGRAMFILES || "";
    const PROGRAMFILES_X86 = _0xeecbfb["ProgramFiles(x86)"] || _0xeecbfb.PROGRAMFILES_X86 || "";
    const LOCALAPPDATA = _0xeecbfb.LOCALAPPDATA || "";
    return [NodePathDefault.join(ProgramFiles, "Google", "Chrome", "Application", "chrome.exe"), NodePathDefault.join(PROGRAMFILES_X86, "Google", "Chrome", "Application", "chrome.exe"), NodePathDefault.join(LOCALAPPDATA, "Google", "Chrome", "Application", "chrome.exe"), NodePathDefault.join(ProgramFiles, "Microsoft", "Edge", "Application", "msedge.exe"), NodePathDefault.join(PROGRAMFILES_X86, "Microsoft", "Edge", "Application", "msedge.exe"), NodePathDefault.join(LOCALAPPDATA, "Microsoft", "Edge", "Application", "msedge.exe")].filter(Boolean);
  }
  if (_0xec12c3 === "darwin") {
    return ["/Applications/Google Chrome.app/Contents/MacOS/Google Chrome", "/Applications/Microsoft Edge.app/Contents/MacOS/Microsoft Edge"];
  }
  return ["/usr/bin/google-chrome", "/usr/bin/google-chrome-stable", "/usr/bin/chromium", "/usr/bin/chromium-browser", "/usr/bin/microsoft-edge", "/usr/bin/microsoft-edge-stable"];
}
export function resolveChromeShellBrowserExecutable({
  env = process.env,
  platform = process.platform,
  exists = existsSync,
  preferredBrowser = "auto"
} = {}) {
  const _0x4f4b12 = ["chrome", "edge"].includes(String(preferredBrowser).toLowerCase()) ? String(preferredBrowser).toLowerCase() : "auto";
  const _0x4b1cf9 = _0x57230b => {
    if (_0x4f4b12 === "auto") {
      return true;
    }
    const _0x153577 = NodePathDefault.basename(String(_0x57230b || "")).toLowerCase();
    if (_0x4f4b12 === "chrome") {
      return ["chrome.exe", "chrome", "google chrome", "google-chrome", "google-chrome-stable"].includes(_0x153577);
    } else {
      return ["msedge.exe", "msedge", "microsoft edge", "microsoft-edge", "microsoft-edge-stable"].includes(_0x153577);
    }
  };
  const _0x38b498 = String(env.AIC_CHROME_SHELL_BROWSER || "").trim();
  if (_0x38b498 && _0x4b1cf9(_0x38b498)) {
    const isAbsolute = /[\\/]/.test(_0x38b498) || NodePathDefault.isAbsolute(_0x38b498);
    if (!isAbsolute || exists(_0x38b498)) {
      return _0x38b498;
    }
  }
  return candidatePathsForPlatform(env, platform).filter(_0x4b1cf9).find(_0x301746 => exists(_0x301746)) || "";
}
export function resolveChromeShellProfileDir({
  app: _0x11010b,
  env = process.env,
  browserPath = ""
} = {}) {
  const _0x4f3dd4 = String(env.AIC_CHROME_SHELL_PROFILE_DIR || "").trim();
  if (_0x4f3dd4) {
    return NodePathDefault.resolve(_0x4f3dd4);
  }
  const _0x2bc8be = _0x11010b?.getPath?.("sessionData") || _0x11010b?.getPath?.("userData") || process.cwd();
  const _0x5cda35 = identifyChromeShellBrowser(browserPath || env.AIC_CHROME_SHELL_BROWSER);
  const _0x1d092a = _0x5cda35 === "edge" ? "edge-shell-profile" : _0x5cda35 === "chromium" ? "chromium-shell-profile" : "chrome-shell-profile";
  return NodePathDefault.join(_0x2bc8be, _0x1d092a);
}
export function prepareChromeShellTaskbarIdentity({
  app: _0x31e014,
  env = process.env,
  platform = process.platform,
  windowsTaskbarIdentity = null,
  exists = existsSync,
  spawnProcess = spawn,
  logEvent = null
} = {}) {
  if (!windowsTaskbarIdentity) {
    return Promise.resolve(null);
  }
  const chromeShellBrowserExecutable = resolveChromeShellBrowserExecutable({
    env: env,
    platform: platform,
    exists: exists
  });
  if (!chromeShellBrowserExecutable) {
    return Promise.resolve(null);
  }
  const chromeShellProfileDir = resolveChromeShellProfileDir({
    app: _0x31e014,
    env: env,
    browserPath: chromeShellBrowserExecutable
  });
  return prepareWindowsChromeShellTaskbarIdentity({
    browserPath: chromeShellBrowserExecutable,
    profileDir: chromeShellProfileDir,
    platform: platform,
    spawnProcess: spawnProcess,
    logEvent: logEvent,
    ...windowsTaskbarIdentity
  });
}
function resolveRemoteDebuggingPort(_0x2c8b14 = process.env) {
  const _0x329eb2 = String(_0x2c8b14.AIC_CHROME_SHELL_REMOTE_DEBUGGING_PORT || "").trim();
  if (!/^\d+$/.test(_0x329eb2)) {
    return "";
  }
  const int = Number.parseInt(_0x329eb2, 10);
  if (int > 0 && int <= 65535) {
    return String(int);
  } else {
    return "";
  }
}
function shouldActivateChromeShellWindow({
  env = process.env,
  platform = process.platform
} = {}) {
  if (platform !== "win32" && platform !== "darwin") {
    return false;
  }
  return envFlag(env, "AIC_CHROME_SHELL_ACTIVATE_WINDOW") !== false;
}
function resolveBackgroundResponsivenessArgs(_0xb27def = process.env) {
  if (envFlag(_0xb27def, "AIC_CHROME_SHELL_PREVENT_BACKGROUND_THROTTLING") === false) {
    return [];
  }
  return [...BACKGROUND_RESPONSIVENESS_ARGS];
}
function resolveBackgroundModeArgs(_0x554ea9 = process.env) {
  if (envFlag(_0x554ea9, "AIC_CHROME_SHELL_DISABLE_BACKGROUND_MODE") === false) {
    return [];
  }
  return ["--disable-background-mode"];
}
function isPlainObject(_0x39e371) {
  return _0x39e371 && typeof _0x39e371 === "object" && !Array.isArray(_0x39e371);
}
function readJsonObject(_0x2234bf, _0x33d9ef = readFileSync) {
  try {
    const _0x1c0f17 = _0x33d9ef(_0x2234bf, "utf8");
    const _0x54f0c2 = JSON.parse(String(_0x1c0f17 || "{}"));
    if (isPlainObject(_0x54f0c2)) {
      return _0x54f0c2;
    } else {
      return {};
    }
  } catch {
    return {};
  }
}
function readChromePreferences(_0x39923f, _0x477d69 = readFileSync) {
  return readJsonObject(_0x39923f, _0x477d69);
}
export function writeChromeShellPreferences({
  profileDir: _0x6df98a,
  disableDevTools = false,
  mkdir = mkdirSync,
  readFile = readFileSync,
  writeFile = writeFileSync
} = {}) {
  const _0x28ab7e = NodePathDefault.join(String(_0x6df98a || ""), "Default");
  mkdir(_0x28ab7e, {
    recursive: true
  });
  const _0xe87633 = NodePathDefault.join(_0x28ab7e, "Preferences");
  const chromePreferences = readChromePreferences(_0xe87633, readFile);
  const _0x5621d4 = isPlainObject(chromePreferences.devtools) ? chromePreferences.devtools : {};
  const _0x4f957f = {
    ..._0x5621d4
  };
  delete _0x4f957f.availability;
  const _0x3bb31a = {
    ...chromePreferences,
    credentials_enable_service: false,
    autofill: {
      ...(chromePreferences.autofill && typeof chromePreferences.autofill === "object" ? chromePreferences.autofill : {}),
      credit_card_enabled: false,
      profile_enabled: false
    },
    profile: {
      ...(chromePreferences.profile && typeof chromePreferences.profile === "object" ? chromePreferences.profile : {}),
      password_manager_enabled: false
    },
    devtools: disableDevTools ? {
      ..._0x5621d4,
      availability: 2
    } : _0x4f957f
  };
  writeFile(_0xe87633, JSON.stringify(_0x3bb31a, null, 2) + "\n", "utf8");
  return {
    preferencesPath: _0xe87633,
    preferences: _0x3bb31a
  };
}
function readPositiveInteger(_0x297aa1) {
  const _0x4e6c4d = Number(_0x297aa1);
  if (Number.isFinite(_0x4e6c4d) && _0x4e6c4d > 0) {
    return Math.round(_0x4e6c4d);
  } else {
    return 0;
  }
}
function readFiniteInteger(_0x1f6e85) {
  const _0x162af7 = Number(_0x1f6e85);
  if (Number.isFinite(_0x162af7)) {
    return Math.round(_0x162af7);
  } else {
    return null;
  }
}
function readNonNegativeInteger(_0x394e67, _0x3c4ee6 = 0) {
  const _0x2f3b9e = Number(_0x394e67);
  if (!Number.isFinite(_0x2f3b9e) || _0x2f3b9e < 0) {
    return _0x3c4ee6;
  }
  return Math.round(_0x2f3b9e);
}
function resolveEarlyExitGraceMs(_0x2ae516 = process.env) {
  const _0x4ccbcc = String(_0x2ae516.AIC_CHROME_SHELL_EARLY_EXIT_GRACE_MS || "").trim();
  if (!_0x4ccbcc) {
    return DEFAULT_EARLY_EXIT_GRACE_MS;
  }
  return readNonNegativeInteger(_0x4ccbcc, DEFAULT_EARLY_EXIT_GRACE_MS);
}
function isCleanEarlyChromeShellExit({
  code: _0x53d805,
  signal: _0x26a427,
  runtimeMs: _0x68dca5,
  graceMs: _0x3ffa2b
}) {
  return _0x53d805 === 0 && !_0x26a427 && _0x3ffa2b > 0 && _0x68dca5 >= 0 && _0x68dca5 < _0x3ffa2b;
}
export function normalizeChromeShellSpawnError(_0x3c4919) {
  if (_0x3c4919?.code === CHROME_SHELL_SPAWN_ERROR_CODE) {
    return _0x3c4919;
  }
  const _0x187ab8 = String(_0x3c4919?.message || "").trim();
  const error = new Error(_0x187ab8 ? "Chrome shell process failed to start: " + _0x187ab8 : "Chrome shell process failed to start");
  error.name = "ChromeShellSpawnError";
  error.code = CHROME_SHELL_SPAWN_ERROR_CODE;
  error.cause = _0x3c4919;
  error.details = {
    originalCode: String(_0x3c4919?.code || ""),
    errno: _0x3c4919?.errno ?? null,
    syscall: String(_0x3c4919?.syscall || ""),
    path: String(_0x3c4919?.path || "")
  };
  return error;
}
function buildWindowsActivationScript(_0x30032b) {
  const positiveInteger = readPositiveInteger(_0x30032b);
  if (!positiveInteger) {
    return "";
  }
  return ("\n$targetPid = " + positiveInteger + "\n$deadline = [DateTime]::UtcNow.AddMilliseconds(" + WINDOWS_ACTIVATION_TIMEOUT_MS + ")\n$typeDefinition = @'\nusing System;\nusing System.Text;\nusing System.Runtime.InteropServices;\npublic static class AicChromeShellWindowActivator {\n  public delegate bool EnumWindowsProc(IntPtr hWnd, IntPtr lParam);\n  [DllImport(\"user32.dll\")] public static extern bool EnumWindows(EnumWindowsProc lpEnumFunc, IntPtr lParam);\n  [DllImport(\"user32.dll\")] public static extern int GetWindowText(IntPtr hWnd, StringBuilder text, int count);\n  [DllImport(\"user32.dll\")] public static extern int GetWindowTextLength(IntPtr hWnd);\n  [DllImport(\"user32.dll\")] public static extern uint GetWindowThreadProcessId(IntPtr hWnd, out uint processId);\n  [DllImport(\"user32.dll\")] public static extern bool GetWindowRect(IntPtr hWnd, out RECT rect);\n  [DllImport(\"user32.dll\")] public static extern bool ShowWindow(IntPtr hWnd, int nCmdShow);\n  [DllImport(\"user32.dll\")] public static extern bool IsIconic(IntPtr hWnd);\n  [DllImport(\"user32.dll\")] public static extern bool SetForegroundWindow(IntPtr hWnd);\n  public struct RECT { public int Left; public int Top; public int Right; public int Bottom; }\n}\n'@\nAdd-Type -TypeDefinition $typeDefinition -ErrorAction SilentlyContinue\nwhile ([DateTime]::UtcNow -lt $deadline) {\n  $script:shown = $false\n  [AicChromeShellWindowActivator]::EnumWindows({\n    param($hWnd, $lParam)\n    $windowProcessId = [uint32]0\n    [void][AicChromeShellWindowActivator]::GetWindowThreadProcessId($hWnd, [ref]$windowProcessId)\n    if ([int]$windowProcessId -ne $targetPid) { return $true }\n    $len = [AicChromeShellWindowActivator]::GetWindowTextLength($hWnd)\n    $text = New-Object System.Text.StringBuilder ([Math]::Max(256, $len + 1))\n    [void][AicChromeShellWindowActivator]::GetWindowText($hWnd, $text, $text.Capacity)\n    $title = $text.ToString()\n    $rect = New-Object AicChromeShellWindowActivator+RECT\n    [void][AicChromeShellWindowActivator]::GetWindowRect($hWnd, [ref]$rect)\n    $width = $rect.Right - $rect.Left\n    $height = $rect.Bottom - $rect.Top\n    $looksLikeAppWindow = ($title -like '*EZ Canvas*' -or $title -like '*SHUO Canvas*') -or $title -like '*AI Canvas*' -or ($width -gt 300 -and $height -gt 300 -and $title -notmatch 'IME')\n    if (-not $looksLikeAppWindow) { return $true }\n    [void][AicChromeShellWindowActivator]::ShowWindow($hWnd, 9)\n    [void][AicChromeShellWindowActivator]::SetForegroundWindow($hWnd)\n    $script:shown = $true\n    return $false\n  }, [IntPtr]::Zero) | Out-Null\n  if ($script:shown) { exit 0 }\n  Start-Sleep -Milliseconds 200\n}\nexit 0\n").trim();
}
function buildMacActivationScript(_0x343316) {
  const positiveInteger = readPositiveInteger(_0x343316);
  if (!positiveInteger) {
    return "";
  }
  return ["ObjC.import(\"AppKit\");", "const app = $.NSRunningApplication.runningApplicationWithProcessIdentifier(" + positiveInteger + ");", "if (app) {", "  app.activateWithOptions($.NSApplicationActivateAllWindows | $.NSApplicationActivateIgnoringOtherApps);", "}"].join("\n");
}
export function activateChromeShellWindowSoon({
  child: _0x20fc55,
  env = process.env,
  platform = process.platform,
  spawnProcess = spawn
} = {}) {
  if (!shouldActivateChromeShellWindow({
    env: env,
    platform: platform
  })) {
    return null;
  }
  const positiveInteger = readPositiveInteger(_0x20fc55?.pid);
  if (!positiveInteger) {
    return null;
  }
  try {
    const _0x1d2232 = platform === "darwin" ? spawnProcess("osascript", ["-l", "JavaScript", "-e", buildMacActivationScript(positiveInteger)], {
      stdio: "ignore",
      detached: true
    }) : spawnProcess("powershell.exe", ["-NoLogo", "-NoProfile", "-ExecutionPolicy", "Bypass", "-Command", buildWindowsActivationScript(positiveInteger)], {
      stdio: "ignore",
      windowsHide: true,
      detached: true
    });
    _0x1d2232?.unref?.();
    return _0x1d2232 || null;
  } catch {
    return null;
  }
}
function buildWindowsChromeShellFocusScript() {
  return ("\n$focusMode = [Environment]::GetEnvironmentVariable(\"AIC_CHROME_SHELL_FOCUS_MODE\")\n$windowAction = [Environment]::GetEnvironmentVariable(\"AIC_CHROME_SHELL_WINDOW_ACTION\")\n$targetPidText = [Environment]::GetEnvironmentVariable(\"AIC_CHROME_SHELL_TARGET_PID\")\n$expectedBrowserPath = [Environment]::GetEnvironmentVariable(\"AIC_CHROME_SHELL_EXPECTED_BROWSER_PATH\")\n$expectedProfileDir = [Environment]::GetEnvironmentVariable(\"AIC_CHROME_SHELL_EXPECTED_PROFILE_DIR\")\n$expectedAppBaseUrl = [Environment]::GetEnvironmentVariable(\"AIC_CHROME_SHELL_EXPECTED_APP_BASE_URL\")\n$timeoutText = [Environment]::GetEnvironmentVariable(\"AIC_CHROME_SHELL_FOCUS_TIMEOUT_MS\")\n$targetPid = 0\n$timeoutMs = " + WINDOWS_ACTIVATION_TIMEOUT_MS + "\n[void][int]::TryParse($targetPidText, [ref]$targetPid)\n[void][int]::TryParse($timeoutText, [ref]$timeoutMs)\n$typeDefinition = @'\nusing System;\nusing System.Text;\nusing System.Runtime.InteropServices;\npublic static class AicChromeShellFocus {\n  public delegate bool EnumWindowsProc(IntPtr hWnd, IntPtr lParam);\n  [DllImport(\"user32.dll\")] public static extern bool EnumWindows(EnumWindowsProc lpEnumFunc, IntPtr lParam);\n  [DllImport(\"user32.dll\")] public static extern bool IsWindowVisible(IntPtr hWnd);\n  [DllImport(\"user32.dll\", CharSet = CharSet.Unicode)] public static extern int GetWindowText(IntPtr hWnd, StringBuilder text, int count);\n  [DllImport(\"user32.dll\")] public static extern int GetWindowTextLength(IntPtr hWnd);\n  [DllImport(\"user32.dll\")] public static extern uint GetWindowThreadProcessId(IntPtr hWnd, out uint processId);\n  [DllImport(\"user32.dll\")] public static extern bool ShowWindow(IntPtr hWnd, int nCmdShow);\n  [DllImport(\"user32.dll\")] public static extern bool SetForegroundWindow(IntPtr hWnd);\n  [DllImport(\"user32.dll\")] public static extern bool IsWindow(IntPtr hWnd);\n  [DllImport(\"user32.dll\", SetLastError = true)] public static extern bool PostMessage(IntPtr hWnd, uint message, IntPtr wParam, IntPtr lParam);\n  [DllImport(\"kernel32.dll\", SetLastError = true)] public static extern IntPtr OpenProcess(uint access, bool inheritHandle, uint processId);\n  [DllImport(\"kernel32.dll\", CharSet = CharSet.Unicode, SetLastError = true)] public static extern bool QueryFullProcessImageName(IntPtr process, uint flags, StringBuilder path, ref uint size);\n  [DllImport(\"kernel32.dll\")] public static extern bool CloseHandle(IntPtr handle);\n  [DllImport(\"shell32.dll\", CharSet = CharSet.Unicode, SetLastError = true)] public static extern IntPtr CommandLineToArgvW(string commandLine, out int argumentCount);\n  [DllImport(\"kernel32.dll\", SetLastError = true)] public static extern IntPtr LocalFree(IntPtr memory);\n  public static string GetProcessPath(uint processId) {\n    IntPtr process = OpenProcess(0x1000, false, processId);\n    if (process == IntPtr.Zero) return \"\";\n    try {\n      StringBuilder path = new StringBuilder(32768);\n      uint size = (uint)path.Capacity;\n      return QueryFullProcessImageName(process, 0, path, ref size) ? path.ToString() : \"\";\n    } finally {\n      CloseHandle(process);\n    }\n  }\n  public static string[] SplitCommandLine(string commandLine) {\n    if (String.IsNullOrWhiteSpace(commandLine)) return new string[0];\n    int argumentCount = 0;\n    IntPtr argumentList = CommandLineToArgvW(commandLine, out argumentCount);\n    if (argumentList == IntPtr.Zero || argumentCount <= 0) return new string[0];\n    try {\n      string[] arguments = new string[argumentCount];\n      for (int index = 0; index < argumentCount; index++) {\n        IntPtr argument = Marshal.ReadIntPtr(argumentList, index * IntPtr.Size);\n        arguments[index] = Marshal.PtrToStringUni(argument) ?? \"\";\n      }\n      return arguments;\n    } finally {\n      LocalFree(argumentList);\n    }\n  }\n}\n'@\ntry { Add-Type -TypeDefinition $typeDefinition -ErrorAction Stop } catch { exit 2 }\n$expectedFullPath = \"\"\n$expectedFullProfileDir = \"\"\n$expectedAppUri = $null\nif (-not [String]::IsNullOrWhiteSpace($expectedBrowserPath)) {\n  try { $expectedFullPath = [IO.Path]::GetFullPath($expectedBrowserPath) } catch { exit 2 }\n}\nif (-not [String]::IsNullOrWhiteSpace($expectedProfileDir)) {\n  try { $expectedFullProfileDir = [IO.Path]::GetFullPath($expectedProfileDir) } catch { exit 2 }\n}\nif (-not [String]::IsNullOrWhiteSpace($expectedAppBaseUrl)) {\n  try {\n    $expectedAppUri = [Uri]$expectedAppBaseUrl\n  } catch { exit 2 }\n}\nif ($focusMode -eq \"detached\" -and (\n  [String]::IsNullOrWhiteSpace($expectedFullPath) -or\n  [String]::IsNullOrWhiteSpace($expectedFullProfileDir) -or\n  $null -eq $expectedAppUri\n)) { exit 2 }\nfunction Test-AicChromeShellLaunchIdentity([uint32]$processId) {\n  try {\n    $record = Get-CimInstance Win32_Process -Filter (\"ProcessId = \" + $processId) -ErrorAction Stop\n  } catch {\n    return $false\n  }\n  if ($null -eq $record) { return $false }\n  $hasExpectedProfile = $false\n  $hasExpectedApp = $false\n  foreach ($argument in [AicChromeShellFocus]::SplitCommandLine([string]$record.CommandLine)) {\n    if ($argument.StartsWith(\"--user-data-dir=\", [StringComparison]::OrdinalIgnoreCase)) {\n      try {\n        $candidateProfile = [IO.Path]::GetFullPath($argument.Substring(16))\n        $hasExpectedProfile = [String]::Equals(\n          $candidateProfile,\n          $expectedFullProfileDir,\n          [StringComparison]::OrdinalIgnoreCase\n        )\n      } catch {\n        $hasExpectedProfile = $false\n      }\n    }\n    if ($argument.StartsWith(\"--app=\", [StringComparison]::OrdinalIgnoreCase)) {\n      try {\n        $candidateAppUri = [Uri]$argument.Substring(6)\n        $hasExpectedApp = (\n          [String]::Equals($candidateAppUri.Scheme, $expectedAppUri.Scheme, [StringComparison]::OrdinalIgnoreCase) -and\n          [String]::Equals($candidateAppUri.Host, $expectedAppUri.Host, [StringComparison]::OrdinalIgnoreCase) -and\n          $candidateAppUri.Port -eq $expectedAppUri.Port -and\n          [String]::Equals($candidateAppUri.AbsolutePath, $expectedAppUri.AbsolutePath, [StringComparison]::Ordinal) -and\n          $candidateAppUri.Query -match '(?:^|[?&])aicRuntime=chrome-shell(?:&|$)'\n        )\n      } catch {\n        $hasExpectedApp = $false\n      }\n    }\n  }\n  return $hasExpectedProfile -and $hasExpectedApp\n}\n$deadline = [DateTime]::UtcNow.AddMilliseconds($timeoutMs)\n$script:targetWindow = [IntPtr]::Zero\nwhile ([DateTime]::UtcNow -lt $deadline) {\n  if ($windowAction -eq \"close\" -and $script:targetWindow -ne [IntPtr]::Zero) {\n    if (-not [AicChromeShellFocus]::IsWindow($script:targetWindow)) { exit 0 }\n    Start-Sleep -Milliseconds 100\n    continue\n  }\n  $script:succeeded = $false\n  [AicChromeShellFocus]::EnumWindows({\n    param($hWnd, $lParam)\n    if (-not [AicChromeShellFocus]::IsWindowVisible($hWnd)) { return $true }\n    $windowProcessId = [uint32]0\n    [void][AicChromeShellFocus]::GetWindowThreadProcessId($hWnd, [ref]$windowProcessId)\n    if ($focusMode -eq \"tracked\" -and [int]$windowProcessId -ne $targetPid) { return $true }\n    $len = [AicChromeShellFocus]::GetWindowTextLength($hWnd)\n    $text = New-Object System.Text.StringBuilder ([Math]::Max(256, $len + 1))\n    [void][AicChromeShellFocus]::GetWindowText($hWnd, $text, $text.Capacity)\n    $title = $text.ToString()\n    if ($focusMode -eq \"detached\" -and $title -notlike \"*SHUO Canvas*\" -and $title -notlike \"*AI Canvas*\") { return $true }\n    if (-not [String]::IsNullOrWhiteSpace($expectedFullPath)) {\n      $processPath = [AicChromeShellFocus]::GetProcessPath($windowProcessId)\n      if ([String]::IsNullOrWhiteSpace($processPath)) { return $true }\n      try { $processPath = [IO.Path]::GetFullPath($processPath) } catch { return $true }\n      if (-not [String]::Equals($processPath, $expectedFullPath, [StringComparison]::OrdinalIgnoreCase)) { return $true }\n    }\n    if ($focusMode -eq \"detached\" -and -not (Test-AicChromeShellLaunchIdentity $windowProcessId)) { return $true }\n    if ($windowAction -eq \"close\") {\n      if ([AicChromeShellFocus]::PostMessage($hWnd, 0x0010, [IntPtr]::Zero, [IntPtr]::Zero)) {\n        $script:targetWindow = $hWnd\n        return $false\n      }\n      return $true\n    }\n    if ([AicChromeShellFocus]::IsIconic($hWnd)) {\n      [void][AicChromeShellFocus]::ShowWindow($hWnd, 9)\n    }\n    [void][AicChromeShellFocus]::SetForegroundWindow($hWnd)\n    $script:succeeded = $true\n    return $false\n  }, [IntPtr]::Zero) | Out-Null\n  if ($script:succeeded) { exit 0 }\n  Start-Sleep -Milliseconds 150\n}\nexit 1\n").trim();
}
function encodePowerShellCommand(_0x5d2575) {
  return Buffer.from(String(_0x5d2575 || ""), "utf16le").toString("base64");
}
function resolveChromeShellFocusTarget(_0xfb10a5) {
  const _0xfea368 = _0xfb10a5?.detached === true;
  const _0x324555 = String(_0xfb10a5?.browserPath || "").trim();
  const _0x454ce9 = String(_0xfb10a5?.profileDir || "").trim();
  const chromeShellAppIdentity = resolveChromeShellAppIdentity(_0xfb10a5?.appUrl);
  if (_0xfea368) {
    if (!NodePathDefault.win32.isAbsolute(_0x324555) || !NodePathDefault.win32.isAbsolute(_0x454ce9) || !chromeShellAppIdentity) {
      return null;
    }
    return {
      mode: "detached",
      targetPid: 0,
      expectedBrowserPath: _0x324555,
      expectedProfileDir: _0x454ce9,
      expectedAppIdentity: chromeShellAppIdentity
    };
  }
  const positiveInteger = readPositiveInteger(_0xfb10a5?.process?.pid);
  if (!positiveInteger || !isChromeShellLaunchActive(_0xfb10a5)) {
    return null;
  }
  return {
    mode: "tracked",
    targetPid: positiveInteger,
    expectedBrowserPath: NodePathDefault.win32.isAbsolute(_0x324555) ? _0x324555 : "",
    expectedProfileDir: "",
    expectedAppIdentity: ""
  };
}
export async function controlChromeShellLaunchWindow({
  launch: _0x860170,
  action = "focus",
  env = process.env,
  platform = process.platform,
  spawnProcess = spawn,
  timeoutMs = WINDOWS_ACTIVATION_TIMEOUT_MS,
  setTimeoutFn = setTimeout,
  clearTimeoutFn = clearTimeout
} = {}) {
  if (platform !== "win32") {
    return false;
  }
  const _0x4689c3 = String(action || "").trim().toLowerCase();
  if (_0x4689c3 !== "focus" && _0x4689c3 !== "close") {
    return false;
  }
  const chromeShellFocusTarget = resolveChromeShellFocusTarget(_0x860170);
  if (!chromeShellFocusTarget) {
    return false;
  }
  const _0x5ef235 = Math.max(100, Math.min(10000, readNonNegativeInteger(timeoutMs, WINDOWS_ACTIVATION_TIMEOUT_MS)));
  let _0x42d7b8;
  try {
    _0x42d7b8 = spawnProcess("powershell.exe", ["-NoLogo", "-NoProfile", "-NonInteractive", "-ExecutionPolicy", "Bypass", "-EncodedCommand", encodePowerShellCommand(buildWindowsChromeShellFocusScript())], {
      stdio: "ignore",
      windowsHide: true,
      env: {
        ...env,
        AIC_CHROME_SHELL_FOCUS_MODE: chromeShellFocusTarget.mode,
        AIC_CHROME_SHELL_WINDOW_ACTION: _0x4689c3,
        AIC_CHROME_SHELL_TARGET_PID: String(chromeShellFocusTarget.targetPid),
        AIC_CHROME_SHELL_EXPECTED_BROWSER_PATH: chromeShellFocusTarget.expectedBrowserPath,
        AIC_CHROME_SHELL_EXPECTED_PROFILE_DIR: chromeShellFocusTarget.expectedProfileDir,
        AIC_CHROME_SHELL_EXPECTED_APP_BASE_URL: chromeShellFocusTarget.expectedAppIdentity,
        AIC_CHROME_SHELL_FOCUS_TIMEOUT_MS: String(_0x5ef235)
      }
    });
  } catch {
    return false;
  }
  if (typeof _0x42d7b8?.once !== "function") {
    return false;
  }
  return new Promise(_0x26f017 => {
    let _0x5e8ea2 = false;
    let _0x4151ed = null;
    const _0xd1c2e6 = _0x1c9326 => {
      if (_0x5e8ea2) {
        return;
      }
      _0x5e8ea2 = true;
      if (_0x4151ed !== null) {
        clearTimeoutFn(_0x4151ed);
      }
      _0x26f017(_0x1c9326 === true);
    };
    _0x42d7b8.once("error", () => _0xd1c2e6(false));
    _0x42d7b8.once("exit", _0x17c413 => _0xd1c2e6(_0x17c413 === 0));
    _0x4151ed = setTimeoutFn(() => {
      try {
        _0x42d7b8.kill?.();
      } catch {}
      _0xd1c2e6(false);
    }, _0x5ef235 + 1000);
  });
}
export function focusChromeShellLaunchWindow(_0xaf7c70 = {}) {
  return controlChromeShellLaunchWindow({
    ..._0xaf7c70,
    action: "focus"
  });
}
function waitForChromeShellProcessExit({
  child: _0x29c15c,
  timeoutMs: _0x3ff673,
  setTimeoutFn: _0x2f0847,
  clearTimeoutFn: _0x480307
}) {
  const _0xe8dafd = () => _0x29c15c?.exitCode !== null && _0x29c15c?.exitCode !== undefined || _0x29c15c?.signalCode !== null && _0x29c15c?.signalCode !== undefined;
  if (_0xe8dafd()) {
    return Promise.resolve(true);
  }
  return new Promise(_0x28dcba => {
    let _0x1dfa85 = false;
    let _0x477d34 = null;
    let _0x5f4d7f = null;
    const _0x1c2a9d = _0x316228 => {
      if (_0x1dfa85) {
        return;
      }
      _0x1dfa85 = true;
      if (_0x477d34 !== null) {
        _0x480307(_0x477d34);
      }
      _0x29c15c?.off?.("exit", _0x5f4d7f);
      _0x28dcba(_0x316228 === true);
    };
    _0x5f4d7f = () => _0x1c2a9d(true);
    _0x29c15c?.once?.("exit", _0x5f4d7f);
    const _0x2ed932 = _0x2f0847(() => _0x1c2a9d(_0xe8dafd()), Math.max(0, Number(_0x3ff673) || 0));
    if (_0x1dfa85) {
      _0x480307(_0x2ed932);
    } else {
      _0x477d34 = _0x2ed932;
    }
  });
}
function runWindowsTaskkill({
  pid: _0x2d7828,
  force: _0x298c70,
  spawnProcess: _0x468b75,
  timeoutMs: _0x413ac9,
  setTimeoutFn: _0x5dd8e9,
  clearTimeoutFn: _0x295b5
}) {
  return new Promise(_0x3c61ef => {
    let _0x178082 = null;
    let _0x7a6964 = false;
    let _0x265703 = null;
    const _0x37cb6a = _0x38a576 => {
      if (_0x7a6964) {
        return;
      }
      _0x7a6964 = true;
      if (_0x265703 !== null) {
        _0x295b5(_0x265703);
      }
      _0x3c61ef(_0x38a576 === true);
    };
    const _0x2fbbb6 = ["/PID", String(_0x2d7828), "/T"];
    if (_0x298c70) {
      _0x2fbbb6.push("/F");
    }
    try {
      _0x178082 = _0x468b75("taskkill.exe", _0x2fbbb6, {
        windowsHide: true,
        stdio: "ignore"
      });
    } catch {
      _0x37cb6a(false);
      return;
    }
    if (typeof _0x178082?.once !== "function") {
      _0x37cb6a(false);
      return;
    }
    _0x178082.once("error", () => _0x37cb6a(false));
    _0x178082.once("exit", _0xe05d8c => _0x37cb6a(_0xe05d8c === 0));
    const _0xdc1818 = _0x5dd8e9(() => {
      try {
        _0x178082.kill?.();
      } catch {}
      _0x37cb6a(false);
    }, Math.max(100, Number(_0x413ac9) || 0));
    if (_0x7a6964) {
      _0x295b5(_0xdc1818);
    } else {
      _0x265703 = _0xdc1818;
    }
  });
}
export async function closeChromeShellLaunchForUpdate({
  launch: _0x4e7fb3,
  env = process.env,
  platform = process.platform,
  spawnProcess = spawn,
  controlWindow = controlChromeShellLaunchWindow,
  setTimeoutFn = setTimeout,
  clearTimeoutFn = clearTimeout,
  gracefulTimeoutMs = TRACKED_CLOSE_GRACE_MS,
  forceTimeoutMs = TRACKED_CLOSE_FORCE_MS
} = {}) {
  if (!_0x4e7fb3) {
    return true;
  }
  if (_0x4e7fb3.detached === true) {
    return controlWindow({
      launch: _0x4e7fb3,
      action: "close",
      env: env,
      platform: platform,
      spawnProcess: spawnProcess,
      setTimeoutFn: setTimeoutFn,
      clearTimeoutFn: clearTimeoutFn
    });
  }
  const process = _0x4e7fb3.process;
  if (!process || process.exitCode !== null && process.exitCode !== undefined || process.signalCode !== null && process.signalCode !== undefined) {
    return true;
  }
  if (platform === "win32" && readPositiveInteger(process.pid)) {
    await runWindowsTaskkill({
      pid: process.pid,
      force: false,
      spawnProcess: spawnProcess,
      timeoutMs: gracefulTimeoutMs,
      setTimeoutFn: setTimeoutFn,
      clearTimeoutFn: clearTimeoutFn
    });
    if (await waitForChromeShellProcessExit({
      child: process,
      timeoutMs: gracefulTimeoutMs,
      setTimeoutFn: setTimeoutFn,
      clearTimeoutFn: clearTimeoutFn
    })) {
      return true;
    }
    await runWindowsTaskkill({
      pid: process.pid,
      force: true,
      spawnProcess: spawnProcess,
      timeoutMs: forceTimeoutMs,
      setTimeoutFn: setTimeoutFn,
      clearTimeoutFn: clearTimeoutFn
    });
    return waitForChromeShellProcessExit({
      child: process,
      timeoutMs: forceTimeoutMs,
      setTimeoutFn: setTimeoutFn,
      clearTimeoutFn: clearTimeoutFn
    });
  }
  try {
    process.kill?.();
  } catch {
    return process.exitCode !== null && process.exitCode !== undefined || process.signalCode !== null && process.signalCode !== undefined;
  }
  return waitForChromeShellProcessExit({
    child: process,
    timeoutMs: gracefulTimeoutMs,
    setTimeoutFn: setTimeoutFn,
    clearTimeoutFn: clearTimeoutFn
  });
}
function normalizeWindowMode(_0x4c625e = {}) {
  const _0x331a04 = String(_0x4c625e.show_state || _0x4c625e.state || "").toLowerCase();
  const _0x3742af = _0x4c625e.fullscreen === true || _0x4c625e.isFullscreen === true || _0x4c625e.is_fullscreen === true || _0x331a04.includes("fullscreen");
  const _0x544d17 = _0x4c625e.maximized === true || _0x4c625e.isMaximized === true || _0x4c625e.is_maximized === true || _0x331a04.includes("maximized");
  return {
    fullscreen: _0x3742af,
    maximized: _0x544d17
  };
}
function normalizeChromeWindowPlacement(node = {}) {
  if (!isPlainObject(node)) {
    return null;
  }
  const finiteInteger = readFiniteInteger(node.left);
  const finiteInteger2 = readFiniteInteger(node.top);
  const finiteInteger3 = readFiniteInteger(node.right);
  const finiteInteger4 = readFiniteInteger(node.bottom);
  const positiveInteger = readPositiveInteger(node.width) || (finiteInteger !== null && finiteInteger3 !== null ? Math.max(0, finiteInteger3 - finiteInteger) : 0);
  const positiveInteger2 = readPositiveInteger(node.height) || (finiteInteger2 !== null && finiteInteger4 !== null ? Math.max(0, finiteInteger4 - finiteInteger2) : 0);
  const {
    fullscreen: fullscreen,
    maximized: maximized
  } = normalizeWindowMode(node);
  if (!fullscreen && !maximized && (!positiveInteger || !positiveInteger2)) {
    return null;
  }
  return {
    fullscreen: fullscreen,
    maximized: maximized,
    x: finiteInteger,
    y: finiteInteger2,
    width: positiveInteger,
    height: positiveInteger2
  };
}
function collectChromeAppWindowPlacements(_0x25a558, _0x4eef05 = []) {
  if (!isPlainObject(_0x25a558)) {
    return _0x4eef05;
  }
  const chromeWindowPlacement = normalizeChromeWindowPlacement(_0x25a558);
  if (chromeWindowPlacement) {
    _0x4eef05.push(chromeWindowPlacement);
  }
  Object.values(_0x25a558).forEach(_0x368a6e => {
    collectChromeAppWindowPlacements(_0x368a6e, _0x4eef05);
  });
  return _0x4eef05;
}
function pickChromeAppWindowPlacement(_0x3a38bc = {}) {
  const chromeAppWindowPlacements = collectChromeAppWindowPlacements(_0x3a38bc?.browser?.app_window_placement);
  if (chromeAppWindowPlacements.length <= 0) {
    return null;
  }
  return [...chromeAppWindowPlacements].sort((_0x584974, _0x2bf281) => {
    const _0x28388f = node => (node.fullscreen ? 1000000000 : 0) + (node.maximized ? 100000000 : 0) + node.width * node.height;
    return _0x28388f(_0x2bf281) - _0x28388f(_0x584974);
  })[0];
}
function readLegacyElectronWindowState(_0xff4db6, _0x12cbcd = readFileSync) {
  const _0x491421 = NodePathDefault.join(NodePathDefault.dirname(String(_0xff4db6 || "")), "window-state.json");
  const jsonObject = readJsonObject(_0x491421, _0x12cbcd);
  const positiveInteger = readPositiveInteger(jsonObject.width);
  const positiveInteger2 = readPositiveInteger(jsonObject.height);
  const {
    fullscreen: fullscreen,
    maximized: maximized
  } = normalizeWindowMode(jsonObject);
  if (!fullscreen && !maximized && (!positiveInteger || !positiveInteger2)) {
    return null;
  }
  return {
    fullscreen: fullscreen,
    maximized: maximized,
    x: null,
    y: null,
    width: positiveInteger,
    height: positiveInteger2
  };
}
function normalizeDisplayWorkArea(_0x367b2a) {
  const _0x433933 = isPlainObject(_0x367b2a?.workArea) ? _0x367b2a.workArea : _0x367b2a;
  if (!isPlainObject(_0x433933)) {
    return null;
  }
  const finiteInteger = readFiniteInteger(_0x433933.x);
  const finiteInteger2 = readFiniteInteger(_0x433933.y);
  const positiveInteger = readPositiveInteger(_0x433933.width);
  const positiveInteger2 = readPositiveInteger(_0x433933.height);
  if (finiteInteger === null || finiteInteger2 === null || !positiveInteger || !positiveInteger2) {
    return null;
  }
  return {
    x: finiteInteger,
    y: finiteInteger2,
    width: positiveInteger,
    height: positiveInteger2
  };
}
function hasReasonableDisplayIntersection(node, node2) {
  const _0x3b0cca = Math.max(0, Math.min(node.x + node.width, node2.x + node2.width) - Math.max(node.x, node2.x));
  const _0x3bbe95 = Math.max(0, Math.min(node.y + node.height, node2.y + node2.height) - Math.max(node.y, node2.y));
  const _0x4a620b = Math.min(240, Math.max(1, node.width * 0.2));
  const _0xab498c = Math.min(120, Math.max(1, node.height * 0.2));
  return _0x3b0cca >= _0x4a620b && _0x3bbe95 >= _0xab498c;
}
function distanceFromWindowCenterToWorkArea(node, node2) {
  const _0x3418ea = node.x + node.width / 2;
  const _0x480590 = node.y + node.height / 2;
  const _0x4f6855 = Math.min(Math.max(_0x3418ea, node2.x), node2.x + node2.width);
  const _0x56dd48 = Math.min(Math.max(_0x480590, node2.y), node2.y + node2.height);
  return (_0x3418ea - _0x4f6855) ** 2 + (_0x480590 - _0x56dd48) ** 2;
}
function constrainWindowStateToDisplayWorkAreas(node, _0x1daafd) {
  if (!Array.isArray(_0x1daafd) || !node || node.fullscreen || node.maximized || node.x === null || node.y === null) {
    return node;
  }
  const _0x299f8c = _0x1daafd.map(_0x514598 => normalizeDisplayWorkArea(_0x514598)).filter(Boolean);
  if (_0x299f8c.length <= 0) {
    return {
      ...node,
      x: null,
      y: null
    };
  }
  if (_0x299f8c.some(_0x43d1ee => hasReasonableDisplayIntersection(node, _0x43d1ee))) {
    return node;
  }
  const _0x151f4e = [..._0x299f8c].sort((_0x512679, _0x57a6a5) => distanceFromWindowCenterToWorkArea(node, _0x512679) - distanceFromWindowCenterToWorkArea(node, _0x57a6a5))[0];
  const _0x34d5e7 = Math.min(node.width, _0x151f4e.width);
  const _0x541848 = Math.min(node.height, _0x151f4e.height);
  return {
    ...node,
    x: _0x151f4e.x + Math.round((_0x151f4e.width - _0x34d5e7) / 2),
    y: _0x151f4e.y + Math.round((_0x151f4e.height - _0x541848) / 2),
    width: _0x34d5e7,
    height: _0x541848
  };
}
function buildWindowStartupArgs(node) {
  if (!node) {
    return [];
  }
  if (node.fullscreen) {
    return ["--start-fullscreen"];
  }
  if (node.maximized) {
    return ["--start-maximized"];
  }
  if (!node.width || !node.height) {
    return [];
  }
  const _0x49dfc4 = ["--window-size=" + node.width + "," + node.height];
  if (node.x !== null && node.y !== null) {
    _0x49dfc4.unshift("--window-position=" + node.x + "," + node.y);
  }
  return _0x49dfc4;
}
export function resolveChromeShellWindowStartupArgs({
  profileDir: _0x4d19f2,
  readFile = readFileSync,
  displayWorkAreas = null
} = {}) {
  const _0x540c73 = NodePathDefault.join(String(_0x4d19f2 || ""), "Default", "Preferences");
  const chromePreferences = readChromePreferences(_0x540c73, readFile);
  return buildWindowStartupArgs(constrainWindowStateToDisplayWorkAreas(pickChromeAppWindowPlacement(chromePreferences) || readLegacyElectronWindowState(_0x4d19f2, readFile), displayWorkAreas));
}
export async function launchChromeShell({
  app: _0x5238b8,
  appUrl: _0xefbe6d,
  env = process.env,
  platform = process.platform,
  windowsTaskbarIdentity = null,
  windowsTaskbarIdentityPreparation = null,
  exists = existsSync,
  mkdir = mkdirSync,
  readFile = readFileSync,
  writeFile = writeFileSync,
  spawnProcess = spawn,
  logEvent = null,
  onExit = null,
  onError = null,
  now = () => Date.now(),
  displayWorkAreas = null
} = {}) {
  const chromeShellBrowserExecutable = resolveChromeShellBrowserExecutable({
    env: env,
    platform: platform,
    exists: exists
  });
  if (!chromeShellBrowserExecutable) {
    throw new Error("Chrome or Edge executable not found");
  }
  const chromeShellProfileDir = resolveChromeShellProfileDir({
    app: _0x5238b8,
    env: env,
    browserPath: chromeShellBrowserExecutable
  });
  mkdir(chromeShellProfileDir, {
    recursive: true
  });
  const _0xda757d = _0x5238b8?.isPackaged === true;
  writeChromeShellPreferences({
    profileDir: chromeShellProfileDir,
    disableDevTools: _0xda757d,
    mkdir: mkdir,
    readFile: readFile,
    writeFile: writeFile
  });
  const chromeShellAppUrl = buildChromeShellAppUrl(_0xefbe6d, {
    appIsPackaged: _0xda757d
  });
  const remoteDebuggingPort = resolveRemoteDebuggingPort(env);
  const chromeShellWindowStartupArgs = resolveChromeShellWindowStartupArgs({
    profileDir: chromeShellProfileDir,
    readFile: readFile,
    displayWorkAreas: displayWorkAreas
  });
  const _0x46c68a = ["--user-data-dir=" + chromeShellProfileDir, "--no-first-run", "--no-default-browser-check", "--enable-logging=stderr", "--autoplay-policy=no-user-gesture-required", ...resolveBackgroundModeArgs(env), ...resolveBackgroundResponsivenessArgs(env), ...chromeShellWindowStartupArgs, ...(remoteDebuggingPort ? ["--remote-debugging-port=" + remoteDebuggingPort] : []), "--app=" + chromeShellAppUrl];
  const _0x88b6cb = windowsTaskbarIdentityPreparation ? await windowsTaskbarIdentityPreparation : await prepareWindowsChromeShellTaskbarIdentity({
    browserPath: chromeShellBrowserExecutable,
    profileDir: chromeShellProfileDir,
    platform: platform,
    spawnProcess: spawnProcess,
    logEvent: logEvent,
    ...windowsTaskbarIdentity
  });
  let _0x353412;
  let _0x100301 = 0;
  try {
    _0x100301 = now();
    _0x353412 = spawnProcess(chromeShellBrowserExecutable, _0x46c68a, {
      stdio: ["ignore", "ignore", "pipe"],
      windowsHide: false
    });
  } catch (error_1be8da) {
    _0x88b6cb?.cancel?.();
    throw normalizeChromeShellSpawnError(error_1be8da);
  }
  const _0xaab0bf = {
    startupDiagnostics: attachChromeShellStartupDiagnostics(_0x353412),
    browserPath: chromeShellBrowserExecutable,
    profileDir: chromeShellProfileDir,
    appUrl: chromeShellAppUrl,
    process: _0x353412,
    spawnedAt: _0x100301,
    detached: false,
    spawnError: null
  };
  _0x353412?.once?.("error", _0x2f48f1 => {
    const chromeShellSpawnError = normalizeChromeShellSpawnError(_0x2f48f1);
    _0xaab0bf.spawnError = chromeShellSpawnError;
    _0x88b6cb?.cancel?.();
    onError?.(chromeShellSpawnError);
  });
  if (typeof onExit === "function") {
    _0x353412?.once?.("exit", (_0x3d9dd1, _0x1c2274) => onExit({
      code: _0x3d9dd1,
      signal: _0x1c2274,
      spawnedAt: _0x100301
    }));
  }
  _0x88b6cb?.attach(_0x353412);
  activateChromeShellWindowSoon({
    child: _0x353412,
    env: env,
    platform: platform,
    spawnProcess: spawnProcess
  });
  return _0xaab0bf;
}
function shouldQuitWhenChromeShellExits(_0x3618ca = process.env) {
  return envFlag(_0x3618ca, "AIC_CHROME_SHELL_KEEP_LAUNCHER") !== true;
}
export async function launchChromeShellWithLifecycle({
  app: _0x8a0e04,
  appUrl: _0x16885b,
  env = process.env,
  platform = process.platform,
  windowsTaskbarIdentity = null,
  windowsTaskbarIdentityPreparation = null,
  exists = existsSync,
  mkdir = mkdirSync,
  readFile = readFileSync,
  writeFile = writeFileSync,
  spawnProcess = spawn,
  logEvent = null,
  onClosed = null,
  onLaunchError = null,
  now = () => Date.now(),
  displayWorkAreas = null
} = {}) {
  const earlyExitGraceMs = resolveEarlyExitGraceMs(env);
  let _0x5ea550 = null;
  _0x5ea550 = await launchChromeShell({
    app: _0x8a0e04,
    appUrl: _0x16885b,
    env: env,
    platform: platform,
    windowsTaskbarIdentity: windowsTaskbarIdentity,
    windowsTaskbarIdentityPreparation: windowsTaskbarIdentityPreparation,
    exists: exists,
    mkdir: mkdir,
    readFile: readFile,
    writeFile: writeFile,
    spawnProcess: spawnProcess,
    logEvent: logEvent,
    now: now,
    displayWorkAreas: displayWorkAreas,
    onExit: ({
      code: _0x56ae6b,
      signal: _0x4ad125,
      spawnedAt: _0x119f04
    }) => {
      const _0x2fed79 = Math.max(0, now() - _0x119f04);
      const _0x535da8 = {
        code: _0x56ae6b,
        signal: _0x4ad125,
        runtimeMs: _0x2fed79
      };
      if (isCleanEarlyChromeShellExit({
        ..._0x535da8,
        graceMs: earlyExitGraceMs
      })) {
        if (_0x5ea550) {
          _0x5ea550.detached = true;
        }
        logEvent?.({
          type: "chrome_shell.early_exit_ignored",
          level: "warn",
          source: "main",
          message: "Chrome shell process exited before the app-window grace period elapsed",
          context: {
            ..._0x535da8,
            graceMs: earlyExitGraceMs,
            profileDir: _0x5ea550?.profileDir || "",
            appUrl: _0x5ea550?.appUrl || ""
          }
        });
        onClosed?.({
          ..._0x535da8,
          detached: true
        });
        return;
      }
      if (_0x5ea550) {
        _0x5ea550.detached = false;
      }
      logEvent?.({
        type: "chrome_shell.exited",
        level: "info",
        source: "main",
        message: "Chrome shell process exited",
        context: _0x535da8
      });
      const _0x4caf75 = onClosed?.({
        ..._0x535da8,
        detached: false
      }) !== false;
      if (_0x4caf75 && shouldQuitWhenChromeShellExits(env)) {
        _0x8a0e04?.quit?.();
      }
    },
    onError: _0x40d61c => {
      const chromeShellSpawnError = normalizeChromeShellSpawnError(_0x40d61c);
      if (_0x5ea550) {
        _0x5ea550.spawnError = chromeShellSpawnError;
      }
      logEvent?.({
        type: "chrome_shell.spawn_error",
        level: "error",
        source: "main",
        message: "Chrome shell process failed",
        error: chromeShellSpawnError
      });
      onLaunchError?.(chromeShellSpawnError);
    }
  });
  logEvent?.({
    type: "chrome_shell.launched",
    level: "info",
    source: "main",
    message: "Chrome shell launched",
    context: {
      browserPath: _0x5ea550.browserPath,
      profileDir: _0x5ea550.profileDir,
      appUrl: _0x5ea550.appUrl
    }
  });
  return _0x5ea550;
}
export const __chromeShellLauncherForTest = {
  candidatePathsForPlatform: candidatePathsForPlatform,
  envFlag: envFlag,
  resolveRemoteDebuggingPort: resolveRemoteDebuggingPort,
  shouldQuitWhenChromeShellExits: shouldQuitWhenChromeShellExits
};
