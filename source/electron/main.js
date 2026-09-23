import { app, autoUpdater, BrowserWindow, dialog, Menu, nativeImage, Notification, powerSaveBlocker, protocol, safeStorage, screen, session, shell, WebContentsView } from "electron";
import ElectronUpdaterDefault from "electron-updater";
import { execFileSync, spawn } from "node:child_process";
import { randomBytes } from "node:crypto";
import { createWriteStream, existsSync, mkdirSync, readFileSync, realpathSync, readdirSync, renameSync, statSync, writeFileSync } from "node:fs";
import NodeHttpDefault from "node:http";
import NodePathDefault from "node:path";
import { fileURLToPath } from "node:url";
import { installAppMenu } from "./appMenu.js";
import { resolveApplicationResourceRoot } from "./applicationResourceRoot.js";
import { APP_WINDOW_MIN_HEIGHT, APP_WINDOW_MIN_WIDTH } from "./appWindowSizePolicy.js";
import { createAssetCapabilityOperations } from "./assetCapabilityOperations.js";
import { createImageDerivativeWorker } from "./imageDerivativeWorker.js";
import { createLocalPreviewProtocolRuntime } from "./localPreviewProtocolRuntime.js";
import { resolveExistingPathWithinRoot } from "./localPathContainment.js";
import { createMediaTaskRuntime } from "./mediaTaskRuntime.js";
import { createDeviceIdentityManager } from "./deviceIdentity.js";
import { createDiagnosticsManager } from "./diagnostics.js";
import { createForegroundDialogPresenter } from "./dialogPresenter.js";
import { createDoubaoAsrConfigResolver } from "./doubaoAsrConfig.js";
import { createBailianAsrConfigResolver } from "./bailianAsrConfig.js";
import { formatExternalUrlForLog, normalizeExternalUrl } from "./externalLinks.js";
import { createLocalAssetCleanupManager } from "./localAssetCleanup.js";
import { createLocalAssetCleanupRootsResolver, readFileSavePathsForLocalCleanup } from "./localAssetCleanupRoots.js";
import { syncRecentProjectsToSystemRecentDocuments } from "./recentDocuments.js";
import { installRecoverySnapshotBeforeClose, requestRendererRecoverySnapshot } from "./recoverySnapshot.js";
import { createSecureSettingsStore } from "./secureSettingsStore.js";
import { createScreenshotOverlayController } from "./screenshotOverlayController.js";
import { createGlobalCaptureControllers } from "./globalCaptureControllers.js";
import { buildLegacyFileSavePathEnv, createStorageRoots } from "./storageRoots.js";
import { readUserSettingsFromFilesSync } from "./fileSaveSettingsReader.js";
import { resolveFunasrModelRootDir } from "./funasrModelRoot.js";
import { createUpdaterController } from "./updaterController.js";
import { extractPreviewVideoUrlFromNotes, normalizeUpdaterInfoPayload } from "./updaterInfoNormalizer.js";
import { createUpdateInstallPreparation } from "./updateInstallPreparation.js";
import { resolveAsrRuntimePythonCommand, resolvePreferredRuntimePythonCommand } from "./pythonRuntimeResolver.js";
import { createNodeExportController } from "./nodeExportController.js";
import { createProjectPackageController } from "./projectPackageController.js";
import { buildProjectOpenResponse } from "./projectCapabilityOperations.js";
import { createSystemNotificationSoundFileService, listNotificationSoundMp3Files } from "./notificationSoundFiles.js";
import { createBackgroundCompletionNotifier } from "./backgroundCompletionNotification.js";
import { resolveBackendLaunchSpec } from "./backendLaunchResolver.js";
import { findVerifiedBackendProcessPids } from "./backendProcessIdentity.js";
import { activateMainWindow } from "./mainWindowActivation.js";
import { buildMainIpcHandlerDeps, createMainIpcHandlerInstaller } from "./ipc/mainIpcSetup.js";
import { createLocalRuntimeKeepAliveController } from "./localRuntimeKeepAlive.js";
import { configureRendererResponsiveness } from "./rendererResponsiveness.js";
import { createRemoteAssetImporter } from "./remoteAssetImport.js";
import { buildRuntimePythonCertificateEnv, buildRuntimeToolEnv, resolveRuntimeRoot, resolveRuntimeToolPath } from "./runtimeAssetResolver.js";
import { installWindowsTaskbarIdentity } from "./windowsTaskbarIdentity.js";
import { createWebPreviewViewManager } from "./webPreviewViewManager.js";
import { createNativeContextMenuIconFactory } from "./nativeContextMenuIcons.js";
import { createStartupHelpers } from "./mainStartupHelpers.js";
import { findFirstSupportedProjectPathFromArgs, getRecoverySnapshotInfo, readRecoverySnapshot, removeRecoverySnapshot, SUPPORTED_PROJECT_FILE_EXTENSIONS, upsertRecentProject, writeRecoverySnapshot } from "../src/services/desktopProjectFileStore.js";
import { buildChromeShellStartupMetadataUrl, CHROME_SHELL_STARTUP_READY_EVENT } from "../src/services/chromeShellStartupReadiness.js";
import { registerIpcHandlers } from "./ipc/registerIpcHandlers.js";
import { checkChromeShellBrowserVersionBeforeLaunch } from "./chromeShellBrowserVersion.js";
import { activateChromeShellWindowSoon, closeChromeShellLaunchForUpdate, focusChromeShellLaunchWindow, isChromeShellLaunchActive, resolveChromeShellBrowserExecutable, resolveChromeShellProfileDir, shouldQuitWhenAllElectronWindowsClosed } from "./chromeShellLauncher.js";
import { createCanvasRuntimeModeController } from "./canvasRuntimeMode.js";
import { promptForChromeShellStartupFailure, promptForMissingChromeShellBrowser } from "./chromeShellStartupFallback.js";
import { createChromeShellProfileRecovery, runChromeShellStartupWithProfileRecovery } from "./chromeShellProfileRecovery.js";
import { startChromeShellRuntime } from "./chromeShellRuntime.js";
import { createDesktopStartupLifecycle } from "./desktopStartupLifecycle.js";
import { launchMonitoredBackendProcess } from "./backendStartupMonitor.js";
import { createChromeShellStartupHealthController, resolveChromeShellStartupReadyTimeoutMs } from "./chromeShellStartupHealth.js";
import { installDevReloadShortcuts } from "./devReloadShortcuts.js";
import { startDesktopHttpBridge } from "./desktopHttpBridge.js";
import { buildLegacyRendererStorageMigrationAppUrl, createLegacyRendererStorageMigration } from "./legacyRendererStorageMigration.js";
import { reclaimStartupPort } from "./startupPortRecovery.js";
import { collectListeningPortPids, probeTcpPortAvailable } from "./startupPortInspector.js";
import { resolveWindowsSystemToolPath } from "./windowsSystemTools.js";
const APP_DISPLAY_NAME = "EZ Canvas";
const APP_USER_MODEL_ID = app.isPackaged ? "com.shuocanvas.editor" : "com.shuocanvas.editor.dev";
const APP_USER_DATA_DIRNAME = "AI CanvasPro";
const APP_USER_DATA_ROOT = process.env.AICANVAS_TEST_USER_DATA_DIR ? NodePathDefault.resolve(process.env.AICANVAS_TEST_USER_DATA_DIR) : NodePathDefault.join(app.getPath("appData"), APP_USER_DATA_DIRNAME);
const APP_TEST_SESSION_DATA_ROOT = process.env.AICANVAS_TEST_SESSION_DATA_DIR ? NodePathDefault.resolve(process.env.AICANVAS_TEST_SESSION_DATA_DIR) : process.env.AICANVAS_TEST_USER_DATA_DIR ? NodePathDefault.join(APP_USER_DATA_ROOT, "session") : "";
const __filename = fileURLToPath(import.meta.url);
const __dirname = NodePathDefault.dirname(__filename);
const APP_ROOT = resolveApplicationResourceRoot(app.isPackaged ? app.getAppPath() : NodePathDefault.resolve(__dirname, ".."));
const APP_WINDOW_ICON_PATH = process.platform === "win32" ? NodePathDefault.join(APP_ROOT, "build", "app-icon.ico") : undefined;
const APP_WINDOW_SIZE_GUARD_DLL_PATH = NodePathDefault.join(APP_ROOT, "native", "window-size-guard", "bin", "window-size-guard-x64.dll");
const RUNTIME_ROOT = resolveRuntimeRoot({
  appIsPackaged: app.isPackaged,
  appRoot: APP_ROOT,
  resourcesPath: process.resourcesPath
});
const STORAGE_ROOTS = createStorageRoots({
  appIsPackaged: app.isPackaged,
  appRoot: APP_ROOT,
  processExecPath: process.execPath,
  userDataRoot: APP_USER_DATA_ROOT,
  localAppData: process.env.LOCALAPPDATA
});
const PACKAGED_INSTALL_ROOT = STORAGE_ROOTS.installRoot;
const PACKAGED_INSTALL_DATA_ROOT = STORAGE_ROOTS.installDataRoot;
const PACKAGED_FILES_ROOT = STORAGE_ROOTS.storageRoot;
const LEGACY_PACKAGED_FILES_ROOTS = STORAGE_ROOTS.legacyFilesRoots;
const HOST = "127.0.0.1";
const PORT = Number.parseInt(process.env.AICANVAS_PORT || "8777", 10) || 8777;
const APP_ORIGIN = "http://" + HOST + ":" + PORT;
const APP_URL = APP_ORIGIN + "/";
const SERVER_READY_TIMEOUT_MS = /^(?:[1-9]\d*)$/.test(process.env.AICANVAS_SERVER_READY_TIMEOUT_MS || "") ? Number.parseInt(process.env.AICANVAS_SERVER_READY_TIMEOUT_MS, 10) : 120000;
const SERVER_READY_INTERVAL_MS = 400;
const LOCAL_ACCESS_TOKEN = randomBytes(32).toString("hex");
const SERVER_ID_HEADER = "x-aicanvas-server";
const SERVER_ID_VALUE = "AI CanvasPro";
const LOCAL_PREVIEW_SCHEME = "aic-local-preview";
const LOCAL_PREVIEW_TTL_MS = 43200000;
const CLIPBOARD_FILE_REFERENCES_FORMAT = "application/x-ai-canvas-file-references";
const RECOVERY_SNAPSHOT_FILENAME = "recovery-snapshot.json";
const GLOBAL_SCREENSHOT_ACCELERATOR = "Alt+Q";
const GLOBAL_CAPTURE_LAUNCHER_ACCELERATOR = "Alt+C";
let mainWindow = null;
let spawnedServer = null;
let updaterHandlersInstalled = false;
let updateCheckStarted = false;
let autoUpdaterInstance = null;
let updaterController = null;
let localApiTokenHeaderInstalled = false;
let latestUpdaterEvent = null;
let latestUpdaterInfo = null;
let backendRestartInProgress = false;
let localAssetCleanupManager = null;
let secureSettingsStore = null;
let updateInstallPreparation = null;
let chromeShellLaunch = null;
let chromeShellBrowserWorker = null;
let chromeShellWebPreviewManager = null;
let desktopHttpBridge = null;
let chromeShellStartupInProgress = false;
let chromeShellStartupSettledPromise = Promise.resolve();
function isAssetImportLoggingEnabled() {
  return /^(1|true|yes|on)$/i.test(String(process.env.AIC_ASSET_IMPORT_LOG || "").trim());
}
let rendererProjectState = {
  hasUnsavedChanges: false,
  projectName: ""
};
let isQuittingForUpdate = false;
const pendingExternalProjectOpenRequests = [];
const taskbarProgressSources = new Map();
const powerSaveBlockerReasons = new Map();
const chromeShellStartupHealth = createChromeShellStartupHealthController();
const canvasRuntimeMode = createCanvasRuntimeModeController({
  env: process.env,
  appIsPackaged: app.isPackaged,
  platform: process.platform
});
const desktopStartupLifecycle = createDesktopStartupLifecycle({
  app: app,
  getSpawnedServer: () => spawnedServer,
  probeServer: probeServer,
  clearPortBeforeStart: clearPortBeforeStart,
  ensureServerRunning: ensureServerRunning
});
configureRendererResponsiveness(app);
protocol.registerSchemesAsPrivileged([{
  scheme: LOCAL_PREVIEW_SCHEME,
  privileges: {
    standard: true,
    secure: true,
    supportFetchAPI: true,
    corsEnabled: true,
    stream: true
  }
}]);
app.setName(APP_DISPLAY_NAME);
if (process.platform === "win32") {
  app.setAppUserModelId(APP_USER_MODEL_ID);
}
mkdirSync(APP_USER_DATA_ROOT, {
  recursive: true
});
app.setPath("userData", APP_USER_DATA_ROOT);
if (APP_TEST_SESSION_DATA_ROOT) {
  mkdirSync(APP_TEST_SESSION_DATA_ROOT, {
    recursive: true
  });
  app.setPath("sessionData", APP_TEST_SESSION_DATA_ROOT);
}
const GOT_SINGLE_INSTANCE_LOCK = app.requestSingleInstanceLock();
if (!GOT_SINGLE_INSTANCE_LOCK) {
  console.warn("[electron] " + APP_DISPLAY_NAME + " launcher is already running; forwarding to the existing instance.");
  app.exit(0);
  process.exit(0);
}
const USER_DATA_DIR = APP_USER_DATA_ROOT;
const LOG_DIR = NodePathDefault.join(USER_DATA_DIR, "logs");
const SERVER_LOG_PATH = NodePathDefault.join(LOG_DIR, "server.log");
const WINDOW_STATE_PATH = NodePathDefault.join(USER_DATA_DIR, "window-state.json");
const LEGACY_CHROME_SHELL_BROWSER_CHOICE_PATH = NodePathDefault.join(USER_DATA_DIR, "chrome-shell-browser-choice.json");
mkdirSync(LOG_DIR, {
  recursive: true
});
const legacyRendererStorageMigration = createLegacyRendererStorageMigration({
  userDataDir: USER_DATA_DIR,
  appUrl: APP_URL,
  createWindow: () => new BrowserWindow({
    show: false,
    webPreferences: {
      nodeIntegration: false,
      contextIsolation: true,
      sandbox: true,
      backgroundThrottling: false
    }
  })
});
const DEFAULT_WINDOW_STATE = {
  width: 1440,
  height: 960,
  isMaximized: false
};
const diagnostics = createDiagnosticsManager({
  app: app,
  logDir: LOG_DIR,
  diagnosticsDir: NodePathDefault.join(LOG_DIR, "diagnostics"),
  serverLogPath: SERVER_LOG_PATH,
  getMetadata: async () => {
    const _0x3dc949 = await requestLocalJson("/api/v2/runtime/info").catch(() => null);
    return {
      app: {
        name: APP_DISPLAY_NAME,
        version: readAppVersionFromIndexHtml() || app.getVersion(),
        packaged: app.isPackaged,
        appPathType: app.isPackaged ? "packaged" : "development"
      },
      runtime: {
        electron: process.versions.electron || "",
        chrome: process.versions.chrome || "",
        node: process.versions.node || "",
        v8: process.versions.v8 || ""
      },
      backend: {
        url: APP_URL,
        spawned: Boolean(spawnedServer),
        pid: spawnedServer?.pid || null,
        ready: Boolean(_0x3dc949?.success),
        outboundTls: _0x3dc949?.outboundTls || null
      },
      updater: {
        ...(updaterController?.getState?.() || {}),
        latestEvent: latestUpdaterEvent || null,
        latestInfo: latestUpdaterInfo || null
      },
      paths: {
        logs: "userData/logs",
        diagnostics: "userData/logs/diagnostics or Downloads"
      }
    };
  }
});
const foregroundDialogs = createForegroundDialogPresenter({
  app: app,
  dialog: dialog,
  getMainWindow: () => mainWindow,
  shouldUseOwnerWindow: () => canvasRuntimeMode.shouldUseChromeShellRuntime()
});
const showOpenDialog = foregroundDialogs.showOpenDialog;
const showSaveDialog = foregroundDialogs.showSaveDialog;
const getDialogParentWindow = foregroundDialogs.getDialogParentWindow;
const screenshotOverlayController = createScreenshotOverlayController({
  appRoot: APP_ROOT,
  dirname: __dirname,
  accelerator: GLOBAL_SCREENSHOT_ACCELERATOR,
  getMainWindow: () => mainWindow,
  focusCanvas: () => focusMainWindow(),
  logDiagnosticEvent: logDiagnosticEvent
});
const {
  globalCaptureWindowController,
  globalTextPresetShortcutController
} = createGlobalCaptureControllers({
  dirname: __dirname,
  accelerator: GLOBAL_CAPTURE_LAUNCHER_ACCELERATOR,
  focusCanvas: () => focusMainWindow(),
  getMainWindow: () => mainWindow,
  logDiagnosticEvent: logDiagnosticEvent
});
diagnostics.ensureInitialFiles();
function logDiagnosticEvent(_0x18b00a = {}) {
  const _0xa4145d = chromeShellStartupHealth.observeDiagnosticEvent(_0x18b00a);
  const _0x304358 = diagnostics.logEvent(_0x18b00a);
  if (_0x18b00a?.type === CHROME_SHELL_STARTUP_READY_EVENT) {
    return {
      ..._0x304358,
      startupReadyAccepted: _0xa4145d
    };
  } else {
    return _0x304358;
  }
}
const localRuntimeKeepAlive = createLocalRuntimeKeepAliveController({
  getWindow: () => mainWindow,
  requestLocalJson: requestLocalJson,
  setPowerSaveBlocker: setPowerSaveBlocker,
  logDiagnosticEvent: logDiagnosticEvent
});
const {
  delay,
  loadStartupStatus,
  isLocalAppUrl,
  openExternalUrl
} = createStartupHelpers({
  appDisplayName: APP_DISPLAY_NAME,
  appOrigin: APP_ORIGIN,
  getMainWindow: () => mainWindow,
  logDiagnosticEvent: logDiagnosticEvent,
  shellApi: shell,
  normalizeExternalUrl: normalizeExternalUrl,
  formatExternalUrlForLog: formatExternalUrlForLog
});
function normalizeTaskbarProgress(_0x163295) {
  const _0x53a514 = Number(_0x163295);
  if (!Number.isFinite(_0x53a514) || _0x53a514 < 0) {
    return null;
  }
  return Math.max(0, Math.min(1, _0x53a514));
}
function refreshTaskbarProgress() {
  if (!mainWindow || mainWindow.isDestroyed()) {
    return;
  }
  const _0x58abb1 = taskbarProgressSources.get("updater") ?? taskbarProgressSources.get("media") ?? null;
  mainWindow.setProgressBar(_0x58abb1 == null ? -1 : _0x58abb1);
}
function setTaskbarProgressSource(_0x43f00, _0x30c6b4) {
  const _0x402bc8 = String(_0x43f00 || "").trim();
  if (!_0x402bc8) {
    return;
  }
  const taskbarProgress = normalizeTaskbarProgress(_0x30c6b4);
  if (taskbarProgress == null) {
    taskbarProgressSources.delete(_0x402bc8);
  } else {
    taskbarProgressSources.set(_0x402bc8, taskbarProgress);
  }
  refreshTaskbarProgress();
}
function setPowerSaveBlocker(_0x590999, _0x1cabb3, _0x427888 = "prevent-display-sleep") {
  const _0x34136c = String(_0x590999 || "").trim();
  if (!_0x34136c) {
    return;
  }
  const _0x2b334a = _0x427888 === "prevent-app-suspension" ? "prevent-app-suspension" : "prevent-display-sleep";
  if (_0x1cabb3) {
    if (powerSaveBlockerReasons.has(_0x34136c)) {
      return;
    }
    const _0x4544a1 = powerSaveBlocker.start(_0x2b334a);
    powerSaveBlockerReasons.set(_0x34136c, _0x4544a1);
    logDiagnosticEvent({
      type: "power_save_blocker.started",
      level: "info",
      source: "main",
      message: "Power save blocker started",
      context: {
        reason: _0x34136c,
        blockerId: _0x4544a1,
        type: _0x2b334a
      }
    });
    return;
  }
  const _0x44edd1 = powerSaveBlockerReasons.get(_0x34136c);
  if (_0x44edd1 == null) {
    return;
  }
  powerSaveBlockerReasons.delete(_0x34136c);
  try {
    if (powerSaveBlocker.isStarted(_0x44edd1)) {
      powerSaveBlocker.stop(_0x44edd1);
    }
  } catch (error_43a5ac) {
    console.warn("[electron] failed to stop power save blocker:", error_43a5ac);
  }
  logDiagnosticEvent({
    type: "power_save_blocker.stopped",
    level: "info",
    source: "main",
    message: "Power save blocker stopped",
    context: {
      reason: _0x34136c,
      blockerId: _0x44edd1
    }
  });
}
function stopAllPowerSaveBlockers() {
  for (const _0x43bbb9 of [...powerSaveBlockerReasons.keys()]) {
    setPowerSaveBlocker(_0x43bbb9, false);
  }
}
function normalizeWindowState(_0x2f251d) {
  const _0x1778b8 = _0x2f251d && typeof _0x2f251d === "object" ? _0x2f251d : {};
  const _0x69abcb = _0x1778b8.bounds && typeof _0x1778b8.bounds === "object" ? _0x1778b8.bounds : _0x1778b8;
  const int = Number.parseInt(_0x69abcb.width, 10);
  const int2 = Number.parseInt(_0x69abcb.height, 10);
  const int3 = Number.parseInt(_0x69abcb.x, 10);
  const int4 = Number.parseInt(_0x69abcb.y, 10);
  const _0x17fdc1 = {
    width: Number.isFinite(int) && int >= 1024 ? int : DEFAULT_WINDOW_STATE.width,
    height: Number.isFinite(int2) && int2 >= 720 ? int2 : DEFAULT_WINDOW_STATE.height,
    isMaximized: _0x1778b8.isMaximized === true
  };
  if (Number.isFinite(int3) && Number.isFinite(int4)) {
    _0x17fdc1.x = int3;
    _0x17fdc1.y = int4;
  }
  return _0x17fdc1;
}
function isWindowStateOnDisplay(node) {
  if (!Number.isFinite(node?.x) || !Number.isFinite(node?.y)) {
    return true;
  }
  const _0x54e569 = {
    x: node.x,
    y: node.y,
    width: node.width,
    height: node.height
  };
  return screen.getAllDisplays().some(({
    workArea: _0x4cb02f
  }) => {
    return _0x54e569.x < _0x4cb02f.x + _0x4cb02f.width && _0x54e569.x + _0x54e569.width > _0x4cb02f.x && _0x54e569.y < _0x4cb02f.y + _0x4cb02f.height && _0x54e569.y + _0x54e569.height > _0x4cb02f.y;
  });
}
function readWindowState() {
  try {
    const windowState = normalizeWindowState(JSON.parse(readFileSync(WINDOW_STATE_PATH, "utf8")));
    if (!isWindowStateOnDisplay(windowState)) {
      delete windowState.x;
      delete windowState.y;
    }
    return windowState;
  } catch {
    return {
      ...DEFAULT_WINDOW_STATE
    };
  }
}
function writeWindowState(_0x526d9f) {
  if (!_0x526d9f || _0x526d9f.isDestroyed()) {
    return;
  }
  const bounds = _0x526d9f.getBounds();
  const windowState = normalizeWindowState({
    ...bounds,
    isMaximized: _0x526d9f.isMaximized()
  });
  const _0x180fcc = WINDOW_STATE_PATH + "." + process.pid + "." + Date.now() + ".tmp";
  try {
    mkdirSync(NodePathDefault.dirname(WINDOW_STATE_PATH), {
      recursive: true
    });
    writeFileSync(_0x180fcc, JSON.stringify(windowState, null, 2) + "\n", "utf8");
    renameSync(_0x180fcc, WINDOW_STATE_PATH);
  } catch (error_28d735) {
    console.warn("[electron] failed to save window state:", error_28d735);
  }
}
function installWindowStatePersistence(_0x209a0f) {
  let _0x766772 = null;
  const _0x47c672 = () => {
    if (_0x766772) {
      clearTimeout(_0x766772);
    }
    _0x766772 = setTimeout(() => {
      _0x766772 = null;
      writeWindowState(_0x209a0f);
    }, 400);
  };
  _0x209a0f.on("move", _0x47c672);
  _0x209a0f.on("resize", _0x47c672);
  _0x209a0f.on("maximize", _0x47c672);
  _0x209a0f.on("unmaximize", _0x47c672);
  _0x209a0f.on("close", () => {
    if (_0x766772) {
      clearTimeout(_0x766772);
      _0x766772 = null;
    }
    writeWindowState(_0x209a0f);
  });
}
function probeServer(_0x495865 = 1200) {
  return new Promise(_0x54b1b6 => {
    const _0x239cb6 = NodeHttpDefault.get(APP_ORIGIN + "/api/v2/runtime/info", {
      timeout: _0x495865
    }, _0x40e565 => {
      const _0x42bdf3 = String(_0x40e565.headers[SERVER_ID_HEADER] || "");
      _0x40e565.resume();
      _0x54b1b6(_0x40e565.statusCode === 200 && _0x42bdf3 === SERVER_ID_VALUE);
    });
    _0x239cb6.on("timeout", () => {
      _0x239cb6.destroy();
      _0x54b1b6(false);
    });
    _0x239cb6.on("error", () => {
      _0x54b1b6(false);
    });
  });
}
function requestLocalJson(_0x509c7d, _0x3b2b18 = 1600) {
  return new Promise((_0x25f663, _0x55e06b) => {
    const _0x3e4a9f = NodeHttpDefault.request({
      hostname: HOST,
      port: PORT,
      path: _0x509c7d,
      method: "GET",
      timeout: _0x3b2b18,
      headers: {
        "X-AIC-Local-Token": LOCAL_ACCESS_TOKEN
      }
    }, _0x42e3e2 => {
      const _0x18e324 = [];
      _0x42e3e2.on("data", _0x5d559a => _0x18e324.push(Buffer.from(_0x5d559a)));
      _0x42e3e2.on("end", () => {
        const _0x3a17f7 = Buffer.concat(_0x18e324).toString("utf8");
        if (_0x42e3e2.statusCode < 200 || _0x42e3e2.statusCode >= 300) {
          _0x55e06b(new Error(_0x3a17f7 || "HTTP " + _0x42e3e2.statusCode));
          return;
        }
        try {
          _0x25f663(_0x3a17f7 ? JSON.parse(_0x3a17f7) : {});
        } catch (error_5efafe) {
          _0x55e06b(error_5efafe);
        }
      });
    });
    _0x3e4a9f.on("timeout", () => {
      _0x3e4a9f.destroy(new Error("Local service request timed out"));
    });
    _0x3e4a9f.on("error", _0x55e06b);
    _0x3e4a9f.end();
  });
}
async function clearPortBeforeStart(_0x4e6bfb = null) {
  const backendLaunch = resolveBackendLaunch();
  return reclaimStartupPort({
    port: PORT,
    env: process.env,
    collectListeningPortPids: collectListeningPortPids,
    probePortAvailable: () => probeTcpPortAvailable({
      host: HOST,
      port: PORT
    }),
    confirmRuntimeIdentity: async ({
      pids: _0x3e647d
    }) => {
      if (!(await probeServer())) {
        return [];
      }
      return findVerifiedBackendProcessPids({
        pids: _0x3e647d,
        appIsPackaged: app.isPackaged,
        appRoot: APP_ROOT,
        backendCommand: backendLaunch.command,
        host: HOST,
        port: PORT,
        platform: process.platform,
        env: process.env
      });
    },
    terminateProcess: _0x50e556 => {
      if (process.platform === "win32") {
        const windowsSystemToolPath = resolveWindowsSystemToolPath("taskkill", {
          env: process.env
        });
        execFileSync(windowsSystemToolPath, ["/PID", String(_0x50e556), "/F", "/T"], {
          stdio: "ignore",
          windowsHide: true
        });
      } else {
        process.kill(_0x50e556, "SIGTERM");
      }
    },
    delayFn: delay,
    onReclaim: () => _0x4e6bfb?.({
      kind: "loading",
      title: APP_DISPLAY_NAME + " 正在启动",
      detail: "正在恢复上次未关闭的运行环境。",
      hint: "启动完成后会自动进入画布。"
    }),
    onEnumerationUnavailable: ({
      error: _0x40cbfe
    }) => {
      logDiagnosticEvent({
        type: "startup_port.enumeration_unavailable",
        level: "warn",
        source: "main",
        message: "Startup port listener enumeration failed; the port is free, continuing startup",
        context: {
          port: PORT,
          resolution: "port-free-continue",
          ...(_0x40cbfe?.details || {})
        }
      });
    }
  });
}
function resolvePythonCommand() {
  if (app.isPackaged) {
    const _0x4d458a = process.platform === "win32" ? [NodePathDefault.join(RUNTIME_ROOT, "python", "python.exe"), NodePathDefault.join(RUNTIME_ROOT, "python", "Scripts", "python.exe")] : [NodePathDefault.join(RUNTIME_ROOT, "python", "bin", "python3"), NodePathDefault.join(RUNTIME_ROOT, "python", "bin", "python")];
    return _0x4d458a.find(_0x3788e1 => existsSync(_0x3788e1)) || _0x4d458a[0];
  }
  const _0x250af1 = process.platform === "win32" ? [NodePathDefault.join(APP_ROOT, "venv", "python.exe"), NodePathDefault.join(APP_ROOT, "venv", "Scripts", "python.exe"), "python"] : [NodePathDefault.join(APP_ROOT, "venv", "bin", "python3"), NodePathDefault.join(APP_ROOT, "venv", "bin", "python"), "python3", "python"];
  return _0x250af1.find(_0x27aa12 => {
    if (NodePathDefault.isAbsolute(_0x27aa12)) {
      return existsSync(_0x27aa12);
    } else {
      return true;
    }
  });
}
function resolveBackendLaunch() {
  return resolveBackendLaunchSpec({
    appIsPackaged: app.isPackaged,
    appRoot: APP_ROOT,
    runtimeRoot: RUNTIME_ROOT,
    platform: process.platform,
    existsSync: existsSync,
    pythonCommand: resolvePythonCommand()
  });
}
function resolveRuntimeTool(_0xd6cda3) {
  return resolveRuntimeToolPath({
    name: _0xd6cda3,
    runtimeRoot: RUNTIME_ROOT,
    appIsPackaged: app.isPackaged,
    appRoot: APP_ROOT,
    platform: process.platform,
    existsSync: existsSync
  });
}
function buildPackagedServerEnv() {
  const path = app.getPath("userData");
  const storageRoot = getStorageRoot();
  return {
    AIC_USER_DIR: NodePathDefault.join(path, "user"),
    AIC_CANVAS_DIR: NodePathDefault.join(storageRoot, "projects"),
    AIC_DATA_DIR: NodePathDefault.join(storageRoot, "data"),
    AIC_OUTPUT_DIR: NodePathDefault.join(storageRoot, "output"),
    AIC_UPLOADS_DIR: NodePathDefault.join(storageRoot, "data", "uploads"),
    AIC_ASSETS_DIR: NodePathDefault.join(storageRoot, "data", "assets"),
    AIC_WORKFLOWS_DIR: NodePathDefault.join(storageRoot, "data", "workflows"),
    ...buildLegacyFileSavePathEnv(LEGACY_PACKAGED_FILES_ROOTS),
    ...buildRuntimeToolEnv({
      runtimeRoot: RUNTIME_ROOT,
      appIsPackaged: app.isPackaged,
      appRoot: APP_ROOT,
      platform: process.platform,
      existsSync: existsSync
    }),
    ...buildRuntimePythonCertificateEnv({
      runtimeRoot: RUNTIME_ROOT,
      existsSync: existsSync,
      readdirSync: readdirSync,
      env: process.env
    })
  };
}
function getStorageRoot() {
  return PACKAGED_FILES_ROOT;
}
function getUserRoot() {
  return NodePathDefault.join(app.getPath("userData"), "user");
}
const {
  getStableDeviceId
} = createDeviceIdentityManager({
  app: app,
  appRoot: APP_ROOT,
  getUserRoot: getUserRoot,
  logEvent: logDiagnosticEvent
});
const createWebPreviewContextMenuIcon = createNativeContextMenuIconFactory(nativeImage);
const webPreviewViewManager = createWebPreviewViewManager({
  WebContentsView: WebContentsView,
  BrowserWindow: BrowserWindow,
  getMainWindow: () => mainWindow,
  openExternalUrl: openExternalUrl,
  createContextMenu: _0x2646dc => Menu.buildFromTemplate(_0x2646dc),
  createContextMenuIcon: createWebPreviewContextMenuIcon,
  logDiagnosticEvent: logDiagnosticEvent
});
const importRemoteAssetToLibrary = createRemoteAssetImporter({
  importAssetToLibrary: importAssetToLibrary,
  getWebPreviewEntry: (_0x5cea90, _0x3331aa) => webPreviewViewManager._getEntry(_0x5cea90, _0x3331aa),
  tempRoot: app.getPath("temp")
});
const projectPackageController = createProjectPackageController({
  app: app,
  dialog: dialog,
  getMainWindow: () => getDialogParentWindow(),
  getCanvasProjectDir: getCanvasProjectDir,
  getOutputDir: getOutputDir,
  getUploadsDir: getUploadsDir,
  getAssetsDir: getAssetsDir,
  getWorkflowsDir: getWorkflowsDir,
  readAppVersion: () => readAppVersionFromIndexHtml() || app.getVersion(),
  upsertRecentProject: upsertRecentProject,
  getRecentProjectsStorePath: getRecentProjectsStorePath,
  syncSystemRecentDocumentsBestEffort: syncSystemRecentDocumentsBestEffort,
  buildProjectOpenResponse: buildProjectOpenResponse,
  showSaveDialog: showSaveDialog,
  showOpenDialog: showOpenDialog
});
const nodeExportController = createNodeExportController({
  app: app,
  dialog: dialog,
  getMainWindow: () => getDialogParentWindow(),
  resolveLocalVirtualPath: resolveLocalVirtualPath,
  getRuntimeToolOrFallback: getRuntimeToolOrFallback,
  showSaveDialog: showSaveDialog,
  showOpenDialog: showOpenDialog,
  openPath: _0x5c019b => shell.openPath(_0x5c019b)
});
const systemNotificationSoundFiles = createSystemNotificationSoundFileService({
  appRoot: APP_ROOT,
  openPath: _0x5ae95e => shell.openPath(_0x5ae95e),
  spawnProcess: spawn,
  platform: process.platform,
  logEvent: logDiagnosticEvent
});
const backgroundCompletionNotifier = createBackgroundCompletionNotifier({
  Notification: Notification,
  getMainWindow: () => mainWindow,
  focusMainWindow: focusMainWindow,
  onClick: _0x2aa263 => mainWindow && !mainWindow.isDestroyed?.() && mainWindow.webContents?.send?.("notification:generationCompleteClicked", _0x2aa263),
  logEvent: logDiagnosticEvent,
  resolveNotificationIconPath: resolveLocalVirtualPath,
  appName: APP_DISPLAY_NAME
});
const mainCapabilityContext = {
  app: app,
  readAppVersionFromIndexHtml: readAppVersionFromIndexHtml,
  getStableDeviceId: getStableDeviceId,
  getUpdaterController: getUpdaterController,
  getBackgroundCompletionNotifier: () => backgroundCompletionNotifier,
  getSecureSettingsStore: getSecureSettingsStore,
  normalizeSecureSettingsKeys: normalizeSecureSettingsKeys,
  fileReferencesFormat: CLIPBOARD_FILE_REFERENCES_FORMAT,
  createClipboardNativeImage: createClipboardNativeImage,
  screenshotOverlayController: screenshotOverlayController,
  globalCaptureWindowController: globalCaptureWindowController,
  globalTextPresetShortcutController: globalTextPresetShortcutController,
  normalizeClipboardFileReferences: normalizeClipboardFileReferences,
  parseClipboardFileReferencesFromText: parseClipboardFileReferencesFromText,
  ...projectPackageController,
  ...nodeExportController,
  handleRendererUnsavedState: handleRendererUnsavedState,
  getRecentProjectsStorePath: getRecentProjectsStorePath,
  syncSystemRecentDocumentsBestEffort: syncSystemRecentDocumentsBestEffort,
  pendingExternalProjectOpenRequests: pendingExternalProjectOpenRequests,
  getCanvasProjectDir: getCanvasProjectDir,
  showOpenDialog: showOpenDialog,
  showSaveDialog: showSaveDialog,
  supportedProjectFileExtensions: SUPPORTED_PROJECT_FILE_EXTENSIONS,
  getRecoverySnapshotPath: getRecoverySnapshotPath,
  writeRecoverySnapshotFile: writeRecoverySnapshot,
  getRecoverySnapshotFileInfo: getRecoverySnapshotInfo,
  readRecoverySnapshotFile: readRecoverySnapshot,
  removeRecoverySnapshotFile: removeRecoverySnapshot,
  importAssetToLibrary: importAssetToLibrary,
  importRemoteAssetToLibrary: importRemoteAssetToLibrary,
  createLocalPreviewUrl: createLocalPreviewUrl,
  resolveLocalVirtualPath: resolveLocalVirtualPath,
  resolveKnownFolder: resolveKnownFolder,
  openExternalUrl: openExternalUrl,
  getWebPreviewViewManager: () => canvasRuntimeMode.shouldUseChromeShellRuntime() ? chromeShellWebPreviewManager : webPreviewViewManager,
  selectDirectory: selectDirectory,
  listNotificationSoundMp3Files: listNotificationSoundMp3Files,
  getDataDir: getDataDir,
  ...systemNotificationSoundFiles,
  getMediaTaskQueue: getMediaTaskQueue,
  getLocalAssetCleanupManager: getLocalAssetCleanupManager,
  consumeAssetUpdateEvents: consumeAssetUpdateEvents,
  readLegacyRendererStorageMigration: () => legacyRendererStorageMigration.read(),
  completeLegacyRendererStorageMigration: _0x28d830 => legacyRendererStorageMigration.complete(_0x28d830),
  diagnostics: diagnostics,
  logDir: LOG_DIR,
  logDiagnosticEvent: logDiagnosticEvent
};
const mainCapabilityHandlers = buildMainIpcHandlerDeps(mainCapabilityContext);
const installIpcHandlers = createMainIpcHandlerInstaller({
  registerIpcHandlers: registerIpcHandlers,
  context: mainCapabilityContext
});
function readConfiguredUserSettingsSync() {
  const LOCALAPPDATA = process.env.LOCALAPPDATA || app.getPath("userData");
  return readUserSettingsFromFilesSync([NodePathDefault.join(getUserRoot(), "settings.json"), NodePathDefault.join(APP_ROOT, "user", "settings.json"), NodePathDefault.join(LOCALAPPDATA, "AI-CanvasPro", "settings.json")]);
}
function readConfiguredFileSavePathsSync() {
  const fileSavePaths = readConfiguredUserSettingsSync()?.fileSavePaths;
  if (fileSavePaths && typeof fileSavePaths === "object") {
    return fileSavePaths;
  } else {
    return {};
  }
}
function getConfiguredPath(_0x3712a1, _0x43814f) {
  const _0x35aad8 = String(readConfiguredFileSavePathsSync()?.[_0x3712a1] || "").trim();
  if (_0x35aad8) {
    return NodePathDefault.resolve(_0x35aad8);
  } else {
    return _0x43814f;
  }
}
function getDataDir() {
  const configuredFileSavePathsSync = readConfiguredFileSavePathsSync();
  const _0x3dc557 = String(configuredFileSavePathsSync?.dataDir || "").trim();
  if (_0x3dc557) {
    return NodePathDefault.resolve(_0x3dc557);
  }
  const _0x27084d = String(configuredFileSavePathsSync?.tempDir || "").trim();
  if (_0x27084d) {
    const _0x48d6cc = NodePathDefault.resolve(_0x27084d);
    if (NodePathDefault.basename(_0x48d6cc).toLowerCase() === "uploads") {
      return NodePathDefault.dirname(_0x48d6cc);
    } else {
      return _0x48d6cc;
    }
  }
  return NodePathDefault.join(getStorageRoot(), "data");
}
function getCanvasProjectDir() {
  return getConfiguredPath("canvasDir", NodePathDefault.join(getStorageRoot(), "projects"));
}
function getRecentProjectsStorePath() {
  return NodePathDefault.join(app.getPath("userData"), "recent-projects.json");
}
function getSecureSettingsStorePath() {
  return NodePathDefault.join(app.getPath("userData"), "secure-settings.json");
}
function getRecoverySnapshotPath() {
  return NodePathDefault.join(app.getPath("userData"), RECOVERY_SNAPSHOT_FILENAME);
}
function getUploadsDir() {
  const configuredFileSavePathsSync = readConfiguredFileSavePathsSync();
  if (!String(configuredFileSavePathsSync?.dataDir || "").trim() && String(configuredFileSavePathsSync?.tempDir || "").trim()) {
    return NodePathDefault.resolve(configuredFileSavePathsSync.tempDir);
  }
  return NodePathDefault.join(getDataDir(), "uploads");
}
function getOutputDir() {
  return getConfiguredPath("outputDir", NodePathDefault.join(getStorageRoot(), "output"));
}
function getAssetsDir() {
  return NodePathDefault.join(getDataDir(), "assets");
}
function getWorkflowsDir() {
  return NodePathDefault.join(getDataDir(), "workflows");
}
function getFunasrModelRootDir() {
  return resolveFunasrModelRootDir(readConfiguredUserSettingsSync(), {
    fallbackDataDir: getDataDir()
  });
}
const localPreviewProtocolRuntime = createLocalPreviewProtocolRuntime({
  protocol: protocol,
  scheme: LOCAL_PREVIEW_SCHEME,
  appOrigin: APP_ORIGIN,
  ttlMs: LOCAL_PREVIEW_TTL_MS,
  resolveLocalVirtualPath: resolveLocalVirtualPath
});
function createLocalPreviewUrl(_0x4fc4a1 = {}) {
  return localPreviewProtocolRuntime.createUrl(_0x4fc4a1);
}
function installLocalPreviewProtocol() {
  localPreviewProtocolRuntime.install();
}
let mediaTaskRuntime = null;
function getRuntimeToolOrFallback(_0x31842f) {
  return resolveRuntimeTool(_0x31842f) || _0x31842f;
}
function getMediaTaskRuntime() {
  if (mediaTaskRuntime) {
    return mediaTaskRuntime;
  }
  mediaTaskRuntime = createMediaTaskRuntime({
    appRoot: APP_ROOT,
    platform: process.platform,
    env: process.env,
    getRuntimeToolOrFallback: getRuntimeToolOrFallback,
    getAssetsDir: getAssetsDir,
    getOutputDir: getOutputDir,
    resolveLocalVirtualPath: resolveLocalVirtualPath,
    updateAssetRecord: updateAssetRecord,
    sendAssetUpdated: sendAssetUpdated,
    setTaskbarProgressSource: setTaskbarProgressSource,
    setPowerSaveBlocker: setPowerSaveBlocker,
    NotificationCtor: Notification,
    focusMainWindow: focusMainWindow,
    publishTaskUpdate: _0xf5a61 => {
      mainWindow?.webContents?.send("mediaTask:update", _0xf5a61);
    },
    getDoubaoAsrConfig: resolveDoubaoAsrConfig,
    getBailianAsrConfig: resolveBailianAsrConfig,
    getPythonCertificateEnv: () => buildRuntimePythonCertificateEnv({
      runtimeRoot: RUNTIME_ROOT,
      existsSync: existsSync,
      readdirSync: readdirSync,
      env: process.env
    }),
    getFunasrModelRootDir: getFunasrModelRootDir,
    getUserDataRoot: () => app.getPath("userData"),
    resolveFallbackPythonCommand: () => resolvePreferredRuntimePythonCommand({
      existsSync: existsSync,
      fallbackCommand: resolvePythonCommand(),
      platform: process.platform,
      runtimeRoot: RUNTIME_ROOT
    }),
    resolvePythonCommand: () => resolveAsrRuntimePythonCommand({
      userDataRoot: app.getPath("userData"),
      existsSync: existsSync,
      readFileSync: readFileSync,
      fallbackCommand: resolvePreferredRuntimePythonCommand({
        existsSync: existsSync,
        fallbackCommand: resolvePythonCommand(),
        platform: process.platform,
        runtimeRoot: RUNTIME_ROOT
      }),
      platform: process.platform
    })
  });
  return mediaTaskRuntime;
}
function getMediaTaskQueue() {
  return getMediaTaskRuntime().getQueue();
}
function ffprobeVideoPlaybackInfoForImport(_0x2264d5) {
  return getMediaTaskRuntime().probeVideoPlaybackInfoForImport(_0x2264d5);
}
let assetCapabilityOperations = null;
function getAssetCapabilityOperations() {
  if (assetCapabilityOperations) {
    return assetCapabilityOperations;
  }
  assetCapabilityOperations = createAssetCapabilityOperations({
    getAssetsDir: getAssetsDir,
    getMediaTaskQueue: getMediaTaskQueue,
    createImageFromPath: _0x28d3ce => nativeImage.createFromPath(_0x28d3ce),
    createImageDerivatives: createImageDerivativeWorker({
      BrowserWindow: BrowserWindow
    }),
    probeVideoPlaybackInfo: ffprobeVideoPlaybackInfoForImport,
    publishAssetUpdate: _0x456596 => {
      mainWindow?.webContents?.send("asset:updated", _0x456596);
    },
    shouldBufferAssetUpdates: () => canvasRuntimeMode.shouldUseChromeShellRuntime(),
    isImportLoggingEnabled: isAssetImportLoggingEnabled
  });
  return assetCapabilityOperations;
}
function importAssetToLibrary(_0x475551 = {}) {
  return getAssetCapabilityOperations().importAssetToLibrary(_0x475551);
}
function updateAssetRecord(_0x3652fb, _0xe6b14f, _0x32445a = {}) {
  return getAssetCapabilityOperations().updateAssetRecord(_0x3652fb, _0xe6b14f, _0x32445a);
}
function sendAssetUpdated(_0x1e1401) {
  return getAssetCapabilityOperations().sendAssetUpdated(_0x1e1401);
}
function consumeAssetUpdateEvents() {
  return getAssetCapabilityOperations().consumeAssetUpdateEvents();
}
function toAssetLocalPath(..._0x42994e) {
  return getAssetCapabilityOperations().toAssetLocalPath(..._0x42994e);
}
function installLocalApiTokenHeader() {
  if (localApiTokenHeaderInstalled) {
    return;
  }
  localApiTokenHeaderInstalled = true;
  session.defaultSession.webRequest.onBeforeSendHeaders({
    urls: [APP_ORIGIN + "/api/*", "http://localhost:" + PORT + "/api/*"]
  }, (_0x53e1ca, _0x39b9e6) => {
    _0x39b9e6({
      requestHeaders: {
        ..._0x53e1ca.requestHeaders,
        "X-AIC-Local-Token": LOCAL_ACCESS_TOKEN
      }
    });
  });
}
async function waitForServerReady(_0x1b5124 = null, _0x4ec722 = null) {
  const _0x2dae93 = Date.now();
  while (Date.now() - _0x2dae93 < SERVER_READY_TIMEOUT_MS) {
    const _0x691b04 = _0x4ec722 ? await Promise.race([probeServer(), _0x4ec722]) : await probeServer();
    if (_0x691b04) {
      return true;
    }
    const _0x29e1b5 = Date.now() - _0x2dae93;
    _0x1b5124?.({
      kind: "loading",
      title: APP_DISPLAY_NAME + " 正在启动",
      detail: "正在准备画布环境。",
      hint: "已等待 " + Math.ceil(_0x29e1b5 / 1000) + " 秒，预计最多需要 " + Math.ceil(SERVER_READY_TIMEOUT_MS / 1000) + " 秒。"
    });
    if (_0x4ec722) {
      await Promise.race([delay(SERVER_READY_INTERVAL_MS), _0x4ec722]);
    } else {
      await delay(SERVER_READY_INTERVAL_MS);
    }
  }
  return false;
}
async function ensureServerRunning(_0x211ca9 = null) {
  _0x211ca9?.({
    kind: "loading",
    title: APP_DISPLAY_NAME + " 正在启动",
    detail: "正在准备画布环境。",
    hint: "启动完成后会自动进入画布。"
  });
  const _0x469165 = await probeServer();
  desktopStartupLifecycle.assertStarting();
  if (_0x469165) {
    _0x211ca9?.({
      kind: "loading",
      title: APP_DISPLAY_NAME + " 正在启动",
      detail: "正在打开画布。",
      hint: ""
    });
    return "reused";
  }
  const backendLaunch = resolveBackendLaunch();
  _0x211ca9?.({
    kind: "loading",
    title: APP_DISPLAY_NAME + " 正在启动",
    detail: "正在加载本地工作环境。",
    hint: "启动完成后会自动进入画布。"
  });
  const writeStream = createWriteStream(SERVER_LOG_PATH, {
    flags: "a"
  });
  writeStream.write("\n[" + new Date().toISOString() + "] starting " + backendLaunch.kind + " " + (backendLaunch.command + " --host=" + HOST + " --port=" + PORT + " ") + ("timeoutMs=" + SERVER_READY_TIMEOUT_MS + "\n"));
  const _0x3ab42a = _0x26d809 => {
    writeStream.write("[" + new Date().toISOString() + "] spawn error: " + (_0x26d809?.stack || _0x26d809?.message || _0x26d809) + "\n");
    logDiagnosticEvent({
      type: "backend.spawn_error",
      level: "error",
      source: "main",
      message: "Failed to spawn local Python service",
      error: _0x26d809,
      context: {
        command: backendLaunch.command,
        port: PORT
      }
    });
    _0x211ca9?.({
      kind: "error",
      title: APP_DISPLAY_NAME + " 启动失败",
      detail: "启动本地工作环境失败。",
      hint: "请重启应用，若仍失败请导出诊断日志。"
    });
  };
  let _0x2db7ca;
  const _0x513611 = launchMonitoredBackendProcess({
    spawnProcess: spawn,
    command: backendLaunch.command,
    args: [...backendLaunch.args, "--host=" + HOST, "--port=" + PORT],
    options: {
      cwd: backendLaunch.cwd,
      env: {
        ...process.env,
        AIC_APP_ROOT: APP_ROOT,
        AICANVAS_PORT: String(PORT),
        AIC_LOCAL_TOKEN: LOCAL_ACCESS_TOKEN,
        PYTHONIOENCODING: "utf-8",
        PYTHONUNBUFFERED: "1",
        PYTHONUTF8: "1",
        ...buildPackagedServerEnv()
      },
      stdio: ["ignore", "pipe", "pipe"],
      windowsHide: true
    },
    logStream: writeStream,
    onSpawnError: _0x3ab42a,
    onExit: (_0x574538, _0x3d015c) => {
      writeStream.write("[" + new Date().toISOString() + "] exited code=" + (_0x574538 ?? "") + " signal=" + (_0x3d015c ?? "") + "\n");
      if (_0x574538 !== 0 || _0x3d015c) {
        logDiagnosticEvent({
          type: "backend.exited",
          level: "warn",
          source: "main",
          message: "Local Python service exited",
          context: {
            code: _0x574538,
            signal: _0x3d015c,
            port: PORT
          }
        });
      }
      if (spawnedServer === _0x2db7ca) {
        spawnedServer = null;
      }
    }
  });
  _0x2db7ca = _0x513611.child;
  spawnedServer = _0x2db7ca;
  let _0x316393 = false;
  try {
    _0x316393 = await waitForServerReady(_0x211ca9, _0x513611.failure);
  } catch (error_407ed7) {
    stopSpawnedServer();
    throw error_407ed7;
  }
  if (!_0x316393) {
    _0x513611.markReady();
    stopSpawnedServer();
    logDiagnosticEvent({
      type: "backend.ready_timeout",
      level: "error",
      source: "main",
      message: "Local Python service did not become ready",
      context: {
        appUrl: APP_URL,
        timeoutMs: SERVER_READY_TIMEOUT_MS
      }
    });
    throw new Error(APP_DISPLAY_NAME + " server did not become ready at " + APP_URL);
  }
  _0x513611.markReady();
  _0x211ca9?.({
    kind: "loading",
    title: APP_DISPLAY_NAME + " 正在启动",
    detail: "正在打开画布。",
    hint: ""
  });
  return "started";
}
function stopSpawnedServer() {
  if (!spawnedServer || spawnedServer.killed) {
    return;
  }
  try {
    spawnedServer.kill();
  } catch {} finally {
    spawnedServer = null;
  }
}
async function closeChromeShellForUpdate() {
  const _0x4c8668 = chromeShellLaunch;
  const _0x132731 = await closeChromeShellLaunchForUpdate({
    launch: _0x4c8668,
    env: process.env,
    platform: process.platform
  });
  if (!_0x132731) {
    const error = new Error("Chrome shell window could not be closed before update");
    error.code = "CHROME_SHELL_WINDOW_CLOSE_FAILED";
    throw error;
  }
  if (chromeShellLaunch === _0x4c8668) {
    chromeShellLaunch = null;
  }
}
async function focusMainWindow() {
  if (activateMainWindow({
    app: app,
    window: mainWindow
  })) {
    return true;
  }
  if (process.platform === "win32") {
    return focusChromeShellLaunchWindow({
      launch: chromeShellLaunch,
      env: process.env,
      platform: process.platform
    });
  }
  return Boolean(activateChromeShellWindowSoon({
    child: chromeShellLaunch?.process
  }));
}
function normalizeVirtualLocalPath(_0x1778e4) {
  const _0x244e19 = String(_0x1778e4 || "").trim();
  if (!_0x244e19) {
    return "";
  }
  if (/^(?:file|javascript|data|blob):/i.test(_0x244e19)) {
    return "";
  }
  if (/^https?:/i.test(_0x244e19)) {
    try {
      const uRL = new URL(_0x244e19);
      const _0x6baf1c = String(uRL.hostname || "").toLowerCase();
      if (_0x6baf1c !== "localhost" && _0x6baf1c !== "127.0.0.1" && _0x6baf1c !== "::1" && _0x6baf1c !== "[::1]") {
        return "";
      }
      return normalizeVirtualLocalPath(uRL.pathname);
    } catch {
      return "";
    }
  }
  const _0x3f6a2d = _0x244e19.replace(/\\/g, "/");
  if (/^[a-z][a-z0-9+.-]*:/i.test(_0x3f6a2d)) {
    return "";
  }
  if (/^[a-zA-Z]:\//.test(_0x3f6a2d) || _0x3f6a2d.startsWith("//")) {
    return "";
  }
  let _0x4a367f = _0x3f6a2d.split(/[?#]/, 1)[0];
  try {
    _0x4a367f = decodeURIComponent(_0x4a367f);
  } catch {}
  const _0x5bd0b9 = NodePathDefault.posix.normalize(_0x4a367f.replace(/^\/+/, ""));
  if (!_0x5bd0b9 || _0x5bd0b9 === "." || _0x5bd0b9 === ".." || _0x5bd0b9.startsWith("../")) {
    return "";
  }
  if (!_0x5bd0b9.startsWith("data/assets/") && !_0x5bd0b9.startsWith("data/uploads/") && !_0x5bd0b9.startsWith("output/")) {
    return "";
  }
  return _0x5bd0b9;
}
function resolveLocalVirtualPath(_0x16196f) {
  const virtualLocalPath = normalizeVirtualLocalPath(_0x16196f);
  if (!virtualLocalPath) {
    return "";
  }
  const _0x4253c8 = [["data/assets/", getAssetsDir()], ["data/uploads/", getUploadsDir()], ["output/", getOutputDir()]];
  for (const [_0x2a2af1, _0x530f8e] of _0x4253c8) {
    if (!virtualLocalPath.startsWith(_0x2a2af1)) {
      continue;
    }
    const _0x587ad3 = virtualLocalPath.slice(_0x2a2af1.length);
    return resolveExistingPathWithinRoot(_0x530f8e, _0x587ad3);
  }
  return "";
}
function getSecureSettingsStore() {
  if (!secureSettingsStore) {
    secureSettingsStore = createSecureSettingsStore({
      filePath: getSecureSettingsStorePath(),
      safeStorage: safeStorage
    });
  }
  return secureSettingsStore;
}
const resolveDoubaoAsrConfig = createDoubaoAsrConfigResolver({
  appRoot: APP_ROOT,
  getSecureSettingsStore: getSecureSettingsStore,
  getUserRoot: getUserRoot,
  processEnv: process.env
});
const resolveBailianAsrConfig = createBailianAsrConfigResolver({
  getSecureSettingsStore: getSecureSettingsStore,
  getUserRoot: getUserRoot
});
function normalizeSecureSettingsKeys(_0x3f8197 = {}) {
  const _0x44218f = Array.isArray(_0x3f8197?.keys) ? _0x3f8197.keys : [_0x3f8197?.key];
  return _0x44218f.map(_0x496358 => String(_0x496358 || "").trim()).filter(Boolean);
}
async function syncSystemRecentDocumentsBestEffort() {
  try {
    return await syncRecentProjectsToSystemRecentDocuments({
      app: app,
      recentStorePath: getRecentProjectsStorePath()
    });
  } catch (error_109398) {
    console.warn("[electron] sync recent documents failed:", error_109398);
    return {
      ok: false,
      error: String(error_109398?.message || error_109398),
      count: 0,
      paths: []
    };
  }
}
function resolveClipboardAbsoluteFilePath(_0x3dae94) {
  let _0x2ea123 = String(_0x3dae94 || "").trim();
  if (!_0x2ea123) {
    return "";
  }
  _0x2ea123 = _0x2ea123.replace(/^"|"$/g, "");
  if (/^file:\/\//i.test(_0x2ea123)) {
    try {
      _0x2ea123 = fileURLToPath(_0x2ea123);
    } catch {
      return "";
    }
  }
  if (!NodePathDefault.isAbsolute(_0x2ea123)) {
    return "";
  }
  try {
    const _0x63705c = realpathSync(_0x2ea123);
    const _0x3b1a3b = statSync(_0x63705c);
    if (_0x3b1a3b.isFile()) {
      return _0x63705c;
    } else {
      return "";
    }
  } catch {
    return "";
  }
}
function resolveClipboardImagePath(_0x2a5c25 = {}) {
  const clipboardAbsoluteFilePath = resolveClipboardAbsoluteFilePath(_0x2a5c25?.absolutePath);
  if (clipboardAbsoluteFilePath) {
    return clipboardAbsoluteFilePath;
  }
  const _0x2000fc = String(_0x2a5c25?.localPath || "").trim();
  if (!_0x2000fc) {
    return "";
  }
  const localVirtualPath = resolveLocalVirtualPath(_0x2000fc);
  if (!localVirtualPath) {
    return "";
  }
  try {
    const _0x1f5f57 = statSync(localVirtualPath);
    if (_0x1f5f57.isFile()) {
      return localVirtualPath;
    } else {
      return "";
    }
  } catch {
    return "";
  }
}
function createClipboardNativeImage(_0x3c5947 = {}) {
  const _0x250704 = String(_0x3c5947?.pngBase64 || "").trim();
  if (_0x250704) {
    return nativeImage.createFromBuffer(Buffer.from(_0x250704, "base64"));
  }
  const clipboardImagePath = resolveClipboardImagePath(_0x3c5947);
  if (!clipboardImagePath) {
    return nativeImage.createEmpty();
  }
  return nativeImage.createFromPath(clipboardImagePath);
}
function getMimeTypeForClipboardFile(_0x263148) {
  const _0x4f42e4 = NodePathDefault.extname(String(_0x263148 || "")).toLowerCase();
  const _0x270fc4 = {
    ".png": "image/png",
    ".jpg": "image/jpeg",
    ".jpeg": "image/jpeg",
    ".webp": "image/webp",
    ".gif": "image/gif",
    ".bmp": "image/bmp",
    ".avif": "image/avif",
    ".mp4": "video/mp4",
    ".m4v": "video/mp4",
    ".webm": "video/webm",
    ".mov": "video/quicktime",
    ".mp3": "audio/mpeg",
    ".wav": "audio/wav",
    ".m4a": "audio/mp4",
    ".aac": "audio/aac",
    ".ogg": "audio/ogg",
    ".flac": "audio/flac",
    ".txt": "text/plain"
  };
  return _0x270fc4[_0x4f42e4] || "application/octet-stream";
}
function buildClipboardFileMeta(_0xb667f0) {
  const _0x2ba3c7 = statSync(_0xb667f0);
  return {
    path: _0xb667f0,
    name: NodePathDefault.basename(_0xb667f0),
    type: getMimeTypeForClipboardFile(_0xb667f0),
    size: Number(_0x2ba3c7.size || 0) || 0
  };
}
function normalizeClipboardFileReferences(_0x403374 = []) {
  const set = new Set();
  const _0x260ff9 = [];
  (Array.isArray(_0x403374) ? _0x403374 : [_0x403374]).forEach(_0x54c03a => {
    const _0x3227db = _0x54c03a && typeof _0x54c03a === "object" ? _0x54c03a.path : _0x54c03a;
    const clipboardAbsoluteFilePath = resolveClipboardAbsoluteFilePath(_0x3227db);
    if (!clipboardAbsoluteFilePath) {
      return;
    }
    const _0x4cdd84 = process.platform === "win32" || process.platform === "darwin" ? clipboardAbsoluteFilePath.toLowerCase() : clipboardAbsoluteFilePath;
    if (set.has(_0x4cdd84)) {
      return;
    }
    set.add(_0x4cdd84);
    _0x260ff9.push(buildClipboardFileMeta(clipboardAbsoluteFilePath));
  });
  return _0x260ff9;
}
function parseClipboardFileReferencesFromText(_0x3e0e42) {
  const _0x2651db = String(_0x3e0e42 || "").split(/\r?\n/).map(_0x583e06 => _0x583e06.trim()).filter(Boolean);
  return normalizeClipboardFileReferences(_0x2651db);
}
function resolveKnownFolder(_0x174d99) {
  const _0x1990ef = String(_0x174d99 || "").trim();
  if (_0x1990ef === "assets") {
    return getAssetsDir();
  }
  if (_0x1990ef === "output") {
    return getOutputDir();
  }
  if (_0x1990ef === "project") {
    return getCanvasProjectDir();
  }
  return "";
}
function getLocalAssetCleanupManager() {
  if (localAssetCleanupManager) {
    return localAssetCleanupManager;
  }
  localAssetCleanupManager = createLocalAssetCleanupManager({
    trashItem: _0xceef21 => shell.trashItem(_0xceef21),
    getRoots: createLocalAssetCleanupRootsResolver({
      readCurrentFileSavePaths: () => readFileSavePathsForLocalCleanup({
        requestLocalJson: requestLocalJson,
        logDiagnosticEvent: logDiagnosticEvent
      }),
      getCurrentDefaults: () => ({
        canvasDir: getCanvasProjectDir(),
        outputDir: getOutputDir(),
        dataDir: getDataDir(),
        uploadsDir: getUploadsDir(),
        assetsDir: getAssetsDir(),
        workflowsDir: getWorkflowsDir(),
        workflowThumbsDir: NodePathDefault.join(getWorkflowsDir(), "thumbs"),
        recentProjectsStorePath: getRecentProjectsStorePath(),
        recoverySnapshotPath: getRecoverySnapshotPath(),
        canvasShortcutsPath: NodePathDefault.join(getUserRoot(), "canvas-shortcuts.json")
      })
    })
  });
  return localAssetCleanupManager;
}
function normalizeWindowProjectName(_0xe6cacc) {
  return String(_0xe6cacc || "").replace(/\s+/g, " ").trim();
}
function updateMainWindowUnsavedState(_0x2aae59 = mainWindow) {
  if (!_0x2aae59 || _0x2aae59.isDestroyed()) {
    return;
  }
  const _0x376ba9 = rendererProjectState.hasUnsavedChanges === true;
  _0x2aae59.setTitle("" + APP_DISPLAY_NAME + (_0x376ba9 ? " *" : ""));
  try {
    _0x2aae59.setDocumentEdited(_0x376ba9);
  } catch {}
}
function handleRendererUnsavedState(_0x4a4749 = {}) {
  rendererProjectState = {
    hasUnsavedChanges: _0x4a4749?.hasUnsavedChanges === true || _0x4a4749?.dirty === true,
    projectName: normalizeWindowProjectName(_0x4a4749?.projectName)
  };
  updateMainWindowUnsavedState();
}
function enqueueExternalProjectOpenRequest(_0x3a18dd) {
  if (!_0x3a18dd || typeof _0x3a18dd !== "object") {
    return;
  }
  pendingExternalProjectOpenRequests.push({
    ..._0x3a18dd,
    queuedAt: Date.now()
  });
  mainWindow?.webContents?.send("project:externalOpenAvailable");
}
function findFirstSupportedProjectPackagePathFromArgs(_0x47c87c) {
  const _0x43a7d9 = Array.isArray(_0x47c87c) ? _0x47c87c : [];
  for (const _0x29e197 of _0x43a7d9) {
    const _0x205965 = String(_0x29e197 || "").trim().replace(/^"|"$/g, "");
    if (!_0x205965 || !NodePathDefault.isAbsolute(_0x205965) || NodePathDefault.extname(_0x205965).toLowerCase() !== ".aicpkg") {
      continue;
    }
    try {
      if (statSync(_0x205965).isFile()) {
        return NodePathDefault.resolve(_0x205965);
      }
    } catch {}
  }
  return "";
}
function queueExternalProjectOpenPath(_0x1e2bf7, _0x5a2d39) {
  const firstSupportedProjectPackagePathFromArgs = findFirstSupportedProjectPackagePathFromArgs([_0x1e2bf7]);
  const firstSupportedProjectPathFromArgs = firstSupportedProjectPackagePathFromArgs || findFirstSupportedProjectPathFromArgs([_0x1e2bf7], {
    mustExist: true
  });
  if (!firstSupportedProjectPathFromArgs) {
    return false;
  }
  try {
    enqueueExternalProjectOpenRequest(firstSupportedProjectPackagePathFromArgs ? {
      success: true,
      canceled: false,
      kind: "projectPackage",
      path: firstSupportedProjectPathFromArgs,
      filePath: firstSupportedProjectPathFromArgs,
      filename: NodePathDefault.basename(firstSupportedProjectPathFromArgs),
      source: _0x5a2d39
    } : mainCapabilityHandlers.projectOperations.openPath(firstSupportedProjectPathFromArgs, {
      source: _0x5a2d39
    }));
    logDiagnosticEvent({
      type: "project.external_open_queued",
      level: "info",
      source: "main",
      message: "External project open queued",
      context: {
        source: _0x5a2d39,
        filePath: firstSupportedProjectPathFromArgs
      }
    });
  } catch (error_207a80) {
    logDiagnosticEvent({
      type: "project.external_open_failed",
      level: "error",
      source: "main",
      message: "External project open failed",
      error: error_207a80,
      context: {
        source: _0x5a2d39,
        filePath: firstSupportedProjectPathFromArgs
      }
    });
    enqueueExternalProjectOpenRequest({
      success: false,
      canceled: false,
      source: _0x5a2d39,
      filePath: firstSupportedProjectPathFromArgs,
      filename: NodePathDefault.basename(firstSupportedProjectPathFromArgs),
      error: String(error_207a80?.message || error_207a80)
    });
  }
  return true;
}
function queueExternalProjectOpenFromArgs(_0x20d2fc, _0x2078c3) {
  const firstSupportedProjectPackagePathFromArgs = findFirstSupportedProjectPackagePathFromArgs(_0x20d2fc) || findFirstSupportedProjectPathFromArgs(_0x20d2fc, {
    mustExist: true
  });
  if (firstSupportedProjectPackagePathFromArgs) {
    return queueExternalProjectOpenPath(firstSupportedProjectPackagePathFromArgs, _0x2078c3);
  } else {
    return false;
  }
}
function normalizeDialogOptionText(_0x1ba5b3, _0x51aab7 = "", _0x571212 = 180) {
  const _0x37ba15 = String(_0x1ba5b3 || "").replace(/\0/g, "").trim();
  if (!_0x37ba15) {
    return _0x51aab7;
  }
  return _0x37ba15.slice(0, _0x571212);
}
async function selectDirectory(_0x18788c = {}) {
  const dialogOptionText = normalizeDialogOptionText(_0x18788c?.title, "选择保存目录", 80);
  const dialogOptionText2 = normalizeDialogOptionText(_0x18788c?.defaultPath, "", 1024);
  const _0x3e6fac = {
    title: dialogOptionText,
    properties: ["openDirectory", "createDirectory"]
  };
  if (dialogOptionText2) {
    _0x3e6fac.defaultPath = dialogOptionText2;
  }
  const _0x1e5e27 = await showOpenDialog(_0x3e6fac);
  if (_0x1e5e27.canceled || !_0x1e5e27.filePaths?.[0]) {
    return {
      success: false,
      canceled: true
    };
  }
  return {
    success: true,
    canceled: false,
    path: _0x1e5e27.filePaths[0]
  };
}
function readAppVersionFromIndexHtml() {
  try {
    const fileSync = readFileSync(NodePathDefault.join(APP_ROOT, "index.html"), "utf8");
    const _0x5a9996 = fileSync.match(/<meta\s+name=["']app-version["']\s+content=["']([^"']+)["']/i);
    return String(_0x5a9996?.[1] || "").trim();
  } catch {
    return "";
  }
}
function getAutoUpdater() {
  if (!autoUpdaterInstance) {
    autoUpdaterInstance = ElectronUpdaterDefault.autoUpdater;
  }
  return autoUpdaterInstance;
}
function handleUpdaterEvent(_0x1e9458 = {}) {
  const _0x243f24 = String(_0x1e9458.type || "");
  if (_0x243f24 === "download-started" || _0x243f24 === "download-retry") {
    setTaskbarProgressSource("updater", 0);
    setPowerSaveBlocker("updater", true);
    return;
  }
  if (_0x243f24 === "download-progress") {
    setPowerSaveBlocker("updater", true);
    return;
  }
  if (_0x243f24 === "downloaded" || _0x243f24 === "download-cancelled" || _0x243f24 === "download-failed" || _0x243f24 === "error" || _0x243f24 === "not-available") {
    setTaskbarProgressSource("updater", -1);
    setPowerSaveBlocker("updater", false);
  }
}
function markQuittingForUpdate() {
  isQuittingForUpdate = true;
}
function getUpdateInstallPreparation() {
  if (!updateInstallPreparation) {
    updateInstallPreparation = createUpdateInstallPreparation({
      getSpawnedServer: () => spawnedServer,
      clearSpawnedServer: _0xc9ccfe => {
        if (spawnedServer === _0xc9ccfe) {
          spawnedServer = null;
        }
      },
      markQuittingForUpdate: markQuittingForUpdate,
      resetQuittingForUpdate: () => {
        isQuittingForUpdate = false;
      },
      waitForChromeShellStartup: () => chromeShellStartupSettledPromise,
      getMainWindow: () => mainWindow,
      getRendererProjectState: () => rendererProjectState,
      requestRendererRecoverySnapshot: requestRendererRecoverySnapshot,
      destroyScreenshotOverlayWindow: () => screenshotOverlayController.destroyScreenshotOverlayWindow(),
      stopAllPowerSaveBlockers: stopAllPowerSaveBlockers,
      closeChromeShell: closeChromeShellForUpdate,
      logEvent: logDiagnosticEvent
    });
  }
  return updateInstallPreparation;
}
function getUpdaterController() {
  if (!updaterController) {
    updaterController = createUpdaterController({
      autoUpdater: getAutoUpdater(),
      createCancellationToken: () => new ElectronUpdaterDefault.CancellationToken(),
      isPackaged: () => app.isPackaged,
      normalizeInfo: normalizeUpdaterInfo,
      logEvent: logDiagnosticEvent,
      prepareBeforeInstall: () => getUpdateInstallPreparation().prepareForUpdateInstall(),
      quitApplication: () => app.quit(),
      setProgressBar: _0x48d719 => {
        setTaskbarProgressSource("updater", _0x48d719);
      },
      sendEvent: _0x34dbf6 => {
        latestUpdaterEvent = _0x34dbf6;
        if (_0x34dbf6?.info) {
          latestUpdaterInfo = _0x34dbf6.info;
        }
        handleUpdaterEvent(_0x34dbf6);
        if (!mainWindow || mainWindow.isDestroyed()) {
          return;
        }
        mainWindow.webContents.send("appUpdater:event", _0x34dbf6);
      }
    });
  }
  return updaterController;
}
function readLocalPreviewVideoUrl() {
  try {
    const fileSync = readFileSync(NodePathDefault.join(APP_ROOT, "release_notes.txt"), "utf8");
    const previewVideoUrlFromNotes = extractPreviewVideoUrlFromNotes(fileSync);
    if (previewVideoUrlFromNotes) {
      return previewVideoUrlFromNotes;
    }
  } catch {}
  try {
    const fileSync = readFileSync(NodePathDefault.join(APP_ROOT, "release_video_url.txt"), "utf8");
    return fileSync.split(/\r?\n/).map(_0x4a0c41 => _0x4a0c41.trim()).find(_0x379783 => _0x379783 && !_0x379783.startsWith("#")) || "";
  } catch {
    return "";
  }
}
function normalizeUpdaterInfo(_0x925f72) {
  return normalizeUpdaterInfoPayload(_0x925f72, {
    readLocalPreviewVideoUrl: readLocalPreviewVideoUrl
  });
}
function installUpdaterHandlers() {
  if (updaterHandlersInstalled) {
    return;
  }
  updaterHandlersInstalled = true;
  getUpdaterController().installHandlers();
}
function scheduleUpdateCheck() {
  if (!app.isPackaged || updateCheckStarted) {
    return;
  }
  updateCheckStarted = true;
  installUpdaterHandlers();
  getUpdaterController().checkForUpdates().catch(_0xed763c => {
    console.warn("[electron][updater] check failed:", _0xed763c);
  });
}
function loadCanvasWindow(_0xc527ea = mainWindow) {
  if (!_0xc527ea || _0xc527ea.isDestroyed()) {
    return;
  }
  _0xc527ea.loadURL(APP_URL);
}
async function restartBackendAndReload() {
  if (app.isPackaged || backendRestartInProgress) {
    return;
  }
  backendRestartInProgress = true;
  try {
    loadStartupStatus({
      kind: "loading",
      title: APP_DISPLAY_NAME + " 正在重新启动",
      detail: "正在重新加载画布环境。",
      hint: "完成后会自动回到画布。"
    });
    localRuntimeKeepAlive.stop();
    stopSpawnedServer();
    await clearPortBeforeStart(loadStartupStatus);
    await ensureServerRunning(loadStartupStatus);
    localRuntimeKeepAlive.start("backend-restart");
    loadCanvasWindow();
  } catch (error_1eeda0) {
    console.error("[electron] backend restart failed:", error_1eeda0);
    logDiagnosticEvent({
      type: "backend.restart_failed",
      level: "error",
      source: "main",
      message: "Backend restart failed",
      error: error_1eeda0
    });
    loadStartupStatus({
      kind: "error",
      title: APP_DISPLAY_NAME + " 重新启动失败",
      detail: "画布环境重新加载失败。",
      hint: "请重启应用，若仍失败请导出诊断日志。"
    });
  } finally {
    backendRestartInProgress = false;
  }
}
function createMainWindow() {
  installAppMenu({
    app: app,
    Menu: Menu,
    shell: shell,
    getMainWindow: () => mainWindow,
    logDir: LOG_DIR,
    restartBackendAndReload: restartBackendAndReload,
    stopSpawnedServer: stopSpawnedServer
  });
  installLocalApiTokenHeader();
  const {
    isMaximized: isMaximized,
    ..._0x53f8f0
  } = readWindowState();
  rendererProjectState = {
    hasUnsavedChanges: false,
    projectName: ""
  };
  mainWindow = new BrowserWindow({
    ..._0x53f8f0,
    minWidth: APP_WINDOW_MIN_WIDTH,
    minHeight: APP_WINDOW_MIN_HEIGHT,
    title: APP_DISPLAY_NAME,
    icon: APP_WINDOW_ICON_PATH,
    show: false,
    autoHideMenuBar: true,
    webPreferences: {
      preload: NodePathDefault.join(__dirname, "preload.cjs"),
      contextIsolation: true,
      nodeIntegration: false,
      sandbox: true,
      backgroundThrottling: false,
      devTools: !app.isPackaged
    }
  });
  installWindowsTaskbarIdentity({
    window: mainWindow,
    appId: APP_USER_MODEL_ID,
    iconPath: APP_WINDOW_ICON_PATH,
    executablePath: process.execPath,
    displayName: APP_DISPLAY_NAME
  });
  installDevReloadShortcuts({
    app: app,
    window: mainWindow
  });
  installWindowStatePersistence(mainWindow);
  installRecoverySnapshotBeforeClose(mainWindow, {
    getRendererProjectState: () => rendererProjectState,
    shouldBypassClose: () => isQuittingForUpdate,
    logEvent: logDiagnosticEvent
  });
  refreshTaskbarProgress();
  mainWindow.on("page-title-updated", event_2bfd50 => {
    event_2bfd50.preventDefault();
    updateMainWindowUnsavedState(mainWindow);
  });
  mainWindow.once("ready-to-show", () => {
    if (isMaximized) {
      mainWindow?.maximize();
    }
    mainWindow?.show();
    localRuntimeKeepAlive.start("ready-to-show");
  });
  mainWindow.webContents.on("did-finish-load", () => {
    if (latestUpdaterEvent) {
      mainWindow?.webContents.send("appUpdater:event", latestUpdaterEvent);
    }
    if (pendingExternalProjectOpenRequests.length > 0) {
      mainWindow?.webContents.send("project:externalOpenAvailable");
    }
    screenshotOverlayController.sendGlobalScreenshotShortcutStatus();
    globalTextPresetShortcutController.sendShortcutStatus();
    localRuntimeKeepAlive.start("did-finish-load");
  });
  mainWindow.webContents.on("did-fail-load", (_0x2503a5, _0xfd1051, _0x25de96, _0x469d33) => {
    logDiagnosticEvent({
      type: "renderer.load_failed",
      level: "error",
      source: "main",
      message: "Renderer failed to load",
      context: {
        errorCode: _0xfd1051,
        errorDescription: _0x25de96,
        url: _0x469d33
      }
    });
  });
  mainWindow.webContents.on("render-process-gone", (_0x54ba54, _0x221733 = {}) => {
    logDiagnosticEvent({
      type: "renderer.process_gone",
      level: "error",
      source: "main",
      message: "Renderer process exited unexpectedly",
      context: _0x221733
    });
  });
  mainWindow.webContents.setWindowOpenHandler(({
    url: _0x287a2d
  }) => {
    openExternalUrl(_0x287a2d);
    return {
      action: "deny"
    };
  });
  mainWindow.webContents.on("will-navigate", (event_932d21, _0x3c07b9) => {
    if (isLocalAppUrl(_0x3c07b9)) {
      return;
    }
    event_932d21.preventDefault();
    openExternalUrl(_0x3c07b9);
  });
  mainWindow.on("focus", () => void localRuntimeKeepAlive.start("focus"));
  mainWindow.on("show", () => void localRuntimeKeepAlive.start("show"));
  mainWindow.on("restore", () => void localRuntimeKeepAlive.start("restore"));
  mainWindow.on("hide", () => void localRuntimeKeepAlive.refresh("hide"));
  mainWindow.on("minimize", () => void localRuntimeKeepAlive.refresh("minimize"));
  mainWindow.on("closed", () => {
    webPreviewViewManager.disposeViews();
    localRuntimeKeepAlive.stop();
    mainWindow = null;
  });
  mainWindow.on("unresponsive", () => {
    logDiagnosticEvent({
      type: "renderer.unresponsive",
      level: "warn",
      source: "main",
      message: "Renderer became unresponsive"
    });
  });
}
async function startApp(_0x50e76b) {
  if (isQuittingForUpdate) {
    return;
  }
  if (!desktopStartupLifecycle.requestStart(_0x50e76b)) {
    return;
  }
  installLocalPreviewProtocol();
  scheduleUpdateCheck();
  installIpcHandlers();
  globalCaptureWindowController.prewarm();
  if (canvasRuntimeMode.shouldUseChromeShellRuntime()) {
    if (chromeShellStartupInProgress) {
      return chromeShellStartupSettledPromise;
    }
    chromeShellStartupInProgress = true;
    let _0x1f3b64;
    chromeShellStartupSettledPromise = new Promise(_0x170520 => {
      _0x1f3b64 = _0x170520;
    });
    try {
      if (isChromeShellLaunchActive(chromeShellLaunch) && (await focusMainWindow())) {
        return;
      }
      if (chromeShellLaunch?.detached === true && (await focusChromeShellLaunchWindow({
        launch: chromeShellLaunch,
        env: process.env,
        platform: process.platform
      }))) {
        return;
      }
      chromeShellLaunch = null;
      const chromeShellBrowserExecutable = resolveChromeShellBrowserExecutable({
        env: process.env,
        platform: process.platform
      });
      const chromeShellBrowserExecutable2 = resolveChromeShellBrowserExecutable({
        env: process.env,
        platform: process.platform,
        preferredBrowser: "edge"
      });
      if (!chromeShellBrowserExecutable && !chromeShellBrowserExecutable2) {
        const _0x51e401 = await promptForMissingChromeShellBrowser({
          dialogApi: dialog,
          shellApi: shell,
          appName: APP_DISPLAY_NAME
        });
        if (_0x51e401 === "electron") {
          canvasRuntimeMode.useElectronForCurrentLaunch();
          return startApp();
        }
        app.quit();
        return;
      }
      const _0x104a7d = await checkChromeShellBrowserVersionBeforeLaunch({
        browserPath: chromeShellBrowserExecutable,
        edgeBrowserPath: chromeShellBrowserExecutable2,
        preferencePath: LEGACY_CHROME_SHELL_BROWSER_CHOICE_PATH,
        env: process.env,
        platform: process.platform,
        logEvent: logDiagnosticEvent
      });
      if (!_0x104a7d.continueLaunch) {
        if (_0x104a7d.action === "electron-fallback") {
          const _0x2b5beb = _0x104a7d.inspection?.reason === "version-unavailable";
          const _0x29047e = await promptForChromeShellStartupFailure({
            dialogApi: dialog,
            shellApi: shell,
            appName: APP_DISPLAY_NAME,
            error: new Error(_0x2b5beb ? "无法读取 Chrome / Edge 版本，不能启动浏览器窗口" : "当前 Chrome / Edge 版本过低，不能启动浏览器窗口")
          });
          if (_0x29047e === "electron") {
            canvasRuntimeMode.useElectronForCurrentLaunch();
            return startApp();
          }
        }
        app.quit();
        return;
      }
      if (_0x104a7d.browserPath && _0x104a7d.browserPath !== chromeShellBrowserExecutable) {
        process.env.AIC_CHROME_SHELL_BROWSER = _0x104a7d.browserPath;
      }
      const chromeShellStartupReadyTimeoutMs = resolveChromeShellStartupReadyTimeoutMs(process.env);
      const browserPath = _0x104a7d.browserPath || chromeShellBrowserExecutable;
      const chromeShellProfileDir = resolveChromeShellProfileDir({
        app: app,
        env: process.env,
        browserPath: browserPath
      });
      let _0x37176e = null;
      const _0x170a78 = () => {
        if (_0x37176e) {
          return _0x37176e;
        }
        _0x37176e = (async () => {
          screenshotOverlayController.installGlobalScreenshotShortcut();
          globalTextPresetShortcutController.installGlobalShortcut();
          queueExternalProjectOpenFromArgs(process.argv, "startup");
          await desktopStartupLifecycle.prepareBackend();
          let _0x16edbc = {
            available: false
          };
          try {
            _0x16edbc = await legacyRendererStorageMigration.prepare();
          } catch (error_403e84) {
            logDiagnosticEvent({
              type: "storage.legacy_renderer_migration_prepare_failed",
              level: "warn",
              source: "main",
              message: "Legacy Electron renderer storage migration could not be prepared",
              error: error_403e84
            });
          }
          desktopStartupLifecycle.assertStarting();
          return buildLegacyRendererStorageMigrationAppUrl(APP_URL, _0x16edbc);
        })();
        return _0x37176e;
      };
      const {
        runtime: runtime
      } = await runChromeShellStartupWithProfileRecovery({
        logEvent: logDiagnosticEvent,
        rotateProfile: () => createChromeShellProfileRecovery({
          sessionDataRoot: app.getPath("sessionData"),
          profileDir: chromeShellProfileDir
        }).rotateWhenReleased(),
        startAttempt: async () => {
          const _0x38a54b = randomBytes(16).toString("hex");
          return startChromeShellRuntime({
            app: app,
            appUrl: APP_URL,
            env: process.env,
            windowsTaskbarIdentity: {
              appId: APP_USER_MODEL_ID,
              iconPath: APP_WINDOW_ICON_PATH,
              executablePath: process.execPath,
              displayName: APP_DISPLAY_NAME,
              sizeGuardDllPath: APP_WINDOW_SIZE_GUARD_DLL_PATH
            },
            displayWorkAreas: screen.getAllDisplays().map(({
              workArea: _0x3b9f03
            }) => ({
              ..._0x3b9f03
            })),
            desktopHttpBridge: desktopHttpBridge,
            startHttpBridge: startDesktopHttpBridge,
            token: LOCAL_ACCESS_TOKEN,
            handlers: mainCapabilityHandlers,
            logEvent: logDiagnosticEvent,
            closeShellLaunch: closeChromeShellLaunchForUpdate,
            waitForRendererReady: () => chromeShellStartupHealth.waitForReady({
              startupAttemptId: _0x38a54b,
              timeoutMs: chromeShellStartupReadyTimeoutMs
            }),
            prepare: async () => ({
              appUrl: buildChromeShellStartupMetadataUrl(await _0x170a78(), {
                startupAttemptId: _0x38a54b,
                readyTimeoutMs: chromeShellStartupReadyTimeoutMs
              })
            }),
            onClosed: () => {
              chromeShellBrowserWorker = null;
              chromeShellWebPreviewManager = null;
              chromeShellLaunch = null;
              return desktopStartupLifecycle.onShellClosed({
                isQuittingForUpdate: isQuittingForUpdate,
                hasUnsavedChanges: rendererProjectState.hasUnsavedChanges === true
              });
            }
          });
        }
      });
      chromeShellLaunch = runtime.chromeShellLaunch?.detached === true || isChromeShellLaunchActive(runtime.chromeShellLaunch) ? runtime.chromeShellLaunch : null;
      chromeShellBrowserWorker = runtime.browserWorker;
      desktopHttpBridge = runtime.desktopHttpBridge;
      chromeShellWebPreviewManager = runtime.webPreviewManager;
      return;
    } finally {
      chromeShellStartupInProgress = false;
      _0x1f3b64();
    }
  }
  createMainWindow();
  screenshotOverlayController.installGlobalScreenshotShortcut();
  globalTextPresetShortcutController.installGlobalShortcut();
  queueExternalProjectOpenFromArgs(process.argv, "startup");
  await desktopStartupLifecycle.prepareBackend();
  localRuntimeKeepAlive.start("server-ready");
  loadCanvasWindow();
}
async function handleStartupFailure(_0x3fd03a) {
  if (desktopStartupLifecycle.isQuitting() || _0x3fd03a?.code === "AIC_DESKTOP_STARTUP_CANCELLED") {
    return;
  }
  if (_0x3fd03a?.code === "CHROME_SHELL_STARTUP_CANCELLED") {
    chromeShellStartupHealth.cancel("Chrome shell closed during startup");
    app.quit();
    return;
  }
  console.error("[electron] startup failed:", _0x3fd03a);
  logDiagnosticEvent({
    type: "app.startup_failed",
    level: "error",
    source: "main",
    message: "Application startup failed",
    error: _0x3fd03a,
    context: {
      code: String(_0x3fd03a?.code || ""),
      ...(_0x3fd03a?.details ? {
        details: _0x3fd03a.details
      } : {})
    }
  });
  if (canvasRuntimeMode.shouldUseChromeShellRuntime()) {
    chromeShellStartupHealth.cancel("Chrome shell startup failed before renderer readiness");
    const _0x473ac1 = await promptForChromeShellStartupFailure({
      dialogApi: dialog,
      shellApi: shell,
      appName: APP_DISPLAY_NAME,
      error: _0x3fd03a
    });
    if (_0x473ac1 === "electron") {
      const _0x510e30 = _0x3fd03a?.code === "CHROME_SHELL_RENDERER_READY_TIMEOUT";
      logDiagnosticEvent({
        type: _0x510e30 ? "chrome_shell.renderer_ready_timeout_fallback" : "chrome_shell.early_exit_fallback",
        level: "error",
        source: "main",
        message: _0x510e30 ? "Chrome shell renderer readiness timed out; user selected Electron compatibility mode" : "Chrome shell startup failed; user selected Electron compatibility mode",
        error: _0x3fd03a
      });
      canvasRuntimeMode.useElectronForCurrentLaunch();
      try {
        await startApp();
        return;
      } catch (error_14c854) {
        console.error("[electron] Electron compatibility fallback failed:", error_14c854);
      }
    } else {
      app.quit();
      return;
    }
  }
  loadStartupStatus({
    kind: "error",
    title: APP_DISPLAY_NAME + " 启动失败",
    detail: "应用启动时遇到问题。",
    hint: "请重启应用，若仍失败请导出诊断日志。"
  });
}
function installAppLifecycleHandlers() {
  autoUpdater.on("before-quit-for-update", markQuittingForUpdate);
  app.on("open-file", (event_4986bd, _0x22e588) => {
    event_4986bd.preventDefault();
    queueExternalProjectOpenPath(_0x22e588, "open-file");
    if (canvasRuntimeMode.shouldUseChromeShellRuntime()) {
      startApp([...process.argv.slice(1), _0x22e588]).catch(handleStartupFailure);
      return;
    }
    focusMainWindow();
  });
  app.whenReady().then(() => {
    startApp().catch(handleStartupFailure);
  });
  app.on("second-instance", (_0x1cb3a2, _0x270d72) => {
    queueExternalProjectOpenFromArgs(_0x270d72, "second-instance");
    if (canvasRuntimeMode.shouldUseChromeShellRuntime()) {
      startApp(_0x270d72.slice(1)).catch(handleStartupFailure);
      return;
    }
    focusMainWindow();
  });
  app.on("activate", () => {
    const _0x2287df = async () => {
      if (canvasRuntimeMode.shouldUseChromeShellRuntime()) {
        await startApp();
        return;
      }
      if (await focusMainWindow()) {
        return;
      }
      if (BrowserWindow.getAllWindows().length === 0) {
        await startApp();
      }
    };
    _0x2287df().catch(_0x491037 => {
      console.error("[electron] activate failed:", _0x491037);
      logDiagnosticEvent({
        type: "app.activate_failed",
        level: "error",
        source: "main",
        message: "Application activate failed",
        error: _0x491037
      });
    });
  });
  app.on("window-all-closed", () => {
    if (shouldQuitWhenAllElectronWindowsClosed({
      platform: process.platform,
      useChromeShellRuntime: canvasRuntimeMode.shouldUseChromeShellRuntime()
    })) {
      app.quit();
    }
  });
  app.on("before-quit", () => {
    desktopStartupLifecycle.beginQuit();
    try {
      const process = chromeShellLaunch?.process;
      if (process && process.exitCode === null && !process.killed) {
        process.kill?.();
      }
    } catch {}
    screenshotOverlayController.destroyScreenshotOverlayWindow();
    globalCaptureWindowController.destroy();
    foregroundDialogs.destroyOwnerWindow();
    localRuntimeKeepAlive.stop();
    chromeShellWebPreviewManager?.dispose?.();
    chromeShellWebPreviewManager = null;
    chromeShellBrowserWorker?.dispose?.();
    chromeShellBrowserWorker = null;
    desktopHttpBridge?.close?.();
    desktopHttpBridge = null;
    stopSpawnedServer();
    stopAllPowerSaveBlockers();
  });
  app.on("will-quit", () => {
    screenshotOverlayController.uninstallGlobalScreenshotShortcut();
    globalTextPresetShortcutController.uninstallGlobalShortcut();
  });
}
if (GOT_SINGLE_INSTANCE_LOCK) {
  installAppLifecycleHandlers();
}
process.on("uncaughtException", _0x334d58 => {
  logDiagnosticEvent({
    type: "main.uncaught_exception",
    level: "error",
    source: "main",
    message: "Uncaught exception in Electron main process",
    error: _0x334d58
  });
  console.error("[electron] uncaught exception:", _0x334d58);
});
process.on("unhandledRejection", _0x5afd82 => {
  logDiagnosticEvent({
    type: "main.unhandled_rejection",
    level: "error",
    source: "main",
    message: "Unhandled rejection in Electron main process",
    error: _0x5afd82 instanceof Error ? _0x5afd82 : null,
    context: _0x5afd82 instanceof Error ? {} : {
      reason: String(_0x5afd82)
    }
  });
  console.error("[electron] unhandled rejection:", _0x5afd82);
});
