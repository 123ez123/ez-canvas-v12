import { fetchFileSavePathMigrationStatus, fetchUserSettingsFromServer, saveUserSettingsToServer, startFileSavePathMigration } from "../../../api/userSettingsApi.js";
import { enqueueElectronMediaTask, waitForElectronMediaTask } from "../../../api/localMediaTaskApi.js";
import { t } from "../../i18n/index.js";
import { isAudioVoiceLocalAsrRuntimeFailure } from "../audioVoiceLocalAsrRuntime.js";
import { showError, showSuccess } from "../../services/toastService.js";
import { desktopBridge } from "../../services/desktopBridge.js";
const MIGRATION_POLL_INTERVAL_MS = 350;
const ASR_RUNTIME_INSTALL_TIMEOUT_MS = 5400000;
const AUDIO_VOICE_MODEL_PREPARE_TIMEOUT_MS = 3600000;
const FUNASR_GPU_TORCH_INSTALL_TIMEOUT_MS = 5400000;
const ROOT_FIELD_ID = "fileSaveRootDir";
const ROOT_BUTTON_ID = "btnFileSaveRootDirPick";
const SUBTITLE_RECOGNITION_ENGINE_GROUP_ID = "subtitleRecognitionEngineGroup";
const SUBTITLE_RECOGNITION_MODEL_BUTTON_ID = "btnSubtitleRecognitionModelPrepare";
const SUBTITLE_RECOGNITION_STATUS_ID = "subtitleRecognitionStatus";
const SUBTITLE_RECOGNITION_DEFAULTS = Object.freeze({
  engine: "cpu",
  modelStatus: "notDownloaded",
  modelStatusByEngine: Object.freeze({}),
  modelRootKey: "",
  modelPreparedAt: 0
});
const FIELD_IDS = {
  canvasDir: "fileSaveCanvasDir",
  dataDir: "fileSaveDataDir",
  outputDir: "fileSaveOutputDir"
};
const MANAGED_DIR_NAMES = {
  canvasDir: "projects",
  dataDir: "data",
  outputDir: "output"
};
const MIGRATION_STAGE_I18N_KEYS = Object.freeze({
  准备迁移文件: "migration.preparing",
  正在创建迁移任务: "migration.creatingTask",
  正在迁移文件: "migration.migrating",
  正在迁移输出文件保存路径: "migration.migrateOutput",
  迁移完成: "migration.done"
});
let currentFileSaveUserSettings = {};
let subtitleRecognitionSettings = {
  ...SUBTITLE_RECOGNITION_DEFAULTS
};
let subtitleRecognitionPrepareState = {
  status: "idle",
  progress: 0,
  message: ""
};
let stopSubtitleRecognitionTaskUpdateListener = null;
let activeSubtitleRecognitionTaskId = "";
function fileSaveText(_0x5d003e, _0x1beb6f = {}) {
  return t("settings.fileSave." + _0x5d003e, _0x1beb6f);
}
function errorMessage(_0x50d1c4) {
  if (typeof _0x50d1c4 === "string") {
    return _0x50d1c4 || fileSaveText("runtime.unknownError");
  }
  return _0x50d1c4?.message || fileSaveText("runtime.unknownError");
}
function getInput(_0x4e4ea5) {
  return document.getElementById(FIELD_IDS[_0x4e4ea5]);
}
function getRootInput() {
  return document.getElementById(ROOT_FIELD_ID);
}
function getRootPickButton() {
  return document.getElementById(ROOT_BUTTON_ID);
}
function normalizeText(_0x38a1de) {
  return String(_0x38a1de || "").trim();
}
function normalizeSubtitleRecognitionEngine(_0x261aa0) {
  if (String(_0x261aa0 || "").trim().toLowerCase() === "gpu") {
    return "gpu";
  } else {
    return "cpu";
  }
}
function normalizeSubtitleRecognitionModelStatus(_0x3a169c) {
  const _0x25c031 = String(_0x3a169c || "").trim();
  if (_0x25c031 === "ready") {
    return "ready";
  } else {
    return "notDownloaded";
  }
}
function normalizeSubtitleRecognitionEngineStatus(_0x1c4781 = {}) {
  return {
    modelStatus: normalizeSubtitleRecognitionModelStatus(_0x1c4781?.modelStatus),
    modelRootKey: normalizeText(_0x1c4781?.modelRootKey),
    modelPreparedAt: Number(_0x1c4781?.modelPreparedAt || 0) || 0
  };
}
function normalizeSubtitleRecognitionStatusByEngine(_0x47a3a3 = {}, _0x15e480 = "cpu") {
  const modelStatusByEngine = _0x47a3a3?.modelStatusByEngine || {};
  const _0x17fa3d = {};
  for (const _0x324d37 of ["cpu", "gpu"]) {
    const subtitleRecognitionEngine = normalizeSubtitleRecognitionEngine(_0x324d37);
    const _0xe62797 = modelStatusByEngine?.[subtitleRecognitionEngine];
    if (_0xe62797 && typeof _0xe62797 === "object") {
      _0x17fa3d[subtitleRecognitionEngine] = normalizeSubtitleRecognitionEngineStatus(_0xe62797);
    }
  }
  const subtitleRecognitionEngine = normalizeSubtitleRecognitionEngine(_0x15e480);
  if (Object.keys(_0x17fa3d).length === 0 && !_0x17fa3d[subtitleRecognitionEngine] && _0x47a3a3?.modelStatus === "ready") {
    _0x17fa3d[subtitleRecognitionEngine] = normalizeSubtitleRecognitionEngineStatus(_0x47a3a3);
  }
  return _0x17fa3d;
}
function normalizeSubtitleRecognitionSettings(_0x448c89 = {}) {
  const subtitleRecognitionEngine = normalizeSubtitleRecognitionEngine(_0x448c89?.engine);
  const subtitleRecognitionStatusByEngine = normalizeSubtitleRecognitionStatusByEngine(_0x448c89, subtitleRecognitionEngine);
  const _0x47871b = Object.keys(subtitleRecognitionStatusByEngine).length > 0;
  const subtitleRecognitionEngineStatus = subtitleRecognitionStatusByEngine[subtitleRecognitionEngine] || normalizeSubtitleRecognitionEngineStatus(_0x47871b ? {} : _0x448c89);
  return {
    ...SUBTITLE_RECOGNITION_DEFAULTS,
    ...(_0x448c89 || {}),
    engine: subtitleRecognitionEngine,
    modelStatusByEngine: subtitleRecognitionStatusByEngine,
    modelStatus: normalizeSubtitleRecognitionModelStatus(subtitleRecognitionEngineStatus.modelStatus),
    modelRootKey: normalizeText(subtitleRecognitionEngineStatus.modelRootKey),
    modelPreparedAt: Number(subtitleRecognitionEngineStatus.modelPreparedAt || 0) || 0
  };
}
function translateMigrationStage(_0x588105) {
  const text = normalizeText(_0x588105);
  if (!text) {
    return "";
  }
  const _0x3718f8 = MIGRATION_STAGE_I18N_KEYS[text];
  if (_0x3718f8) {
    return fileSaveText(_0x3718f8);
  } else {
    return text;
  }
}
function trimTrailingPathSeparators(_0x491fc9) {
  const text = normalizeText(_0x491fc9);
  if (/^[a-zA-Z]:[\\/]*$/.test(text)) {
    return text.slice(0, 2) + "\\";
  }
  if (text === "/" || text === "\\") {
    return text;
  }
  return text.replace(/[\\/]+$/g, "");
}
function getPathSeparator(_0x3c398a) {
  const text = normalizeText(_0x3c398a);
  if (text.includes("\\") && !text.includes("/")) {
    return "\\";
  } else {
    return "/";
  }
}
function joinPath(_0x192555, _0x3453b6) {
  const _0xd781f1 = trimTrailingPathSeparators(_0x192555);
  if (!_0xd781f1) {
    return "";
  }
  if (_0xd781f1 === "/" || _0xd781f1 === "\\") {
    return "" + _0xd781f1 + _0x3453b6;
  }
  if (/^[a-zA-Z]:\\$/.test(_0xd781f1)) {
    return "" + _0xd781f1 + _0x3453b6;
  }
  return "" + _0xd781f1 + getPathSeparator(_0xd781f1) + _0x3453b6;
}
function pathKey(_0x17816d) {
  return trimTrailingPathSeparators(_0x17816d).replace(/\\/g, "/").toLowerCase();
}
function pathBasename(_0x4ae5cb) {
  const _0x30b53f = trimTrailingPathSeparators(_0x4ae5cb).replace(/\\/g, "/");
  const _0x1819fa = _0x30b53f.split("/").filter(Boolean);
  return _0x1819fa.at(-1) || "";
}
function normalizeParentPath(_0x5f18be) {
  const _0x4e1d1a = trimTrailingPathSeparators(_0x5f18be);
  const _0x357e4d = _0x4e1d1a.match(/^(.*)[\\/][^\\/]+$/);
  if (!_0x357e4d) {
    return "";
  }
  const _0xffe6d3 = trimTrailingPathSeparators(_0x357e4d[1]);
  if (/^[a-zA-Z]:$/.test(_0xffe6d3)) {
    return _0xffe6d3 + "\\";
  } else {
    return _0xffe6d3;
  }
}
function buildManagedPaths(_0x279843) {
  const _0x335c56 = trimTrailingPathSeparators(_0x279843);
  return {
    canvasDir: joinPath(_0x335c56, MANAGED_DIR_NAMES.canvasDir),
    dataDir: joinPath(_0x335c56, MANAGED_DIR_NAMES.dataDir),
    outputDir: joinPath(_0x335c56, MANAGED_DIR_NAMES.outputDir)
  };
}
function inferManagedRoot(_0x179111) {
  const fileSavePaths = normalizeFileSavePaths(_0x179111);
  const _0x284b12 = [];
  for (const [_0xfaa789, _0x6ee895] of Object.entries(MANAGED_DIR_NAMES)) {
    const text = normalizeText(fileSavePaths?.[_0xfaa789]);
    if (!text || pathBasename(text).toLowerCase() !== _0x6ee895.toLowerCase()) {
      return "";
    }
    _0x284b12.push(normalizeParentPath(text));
  }
  const [_0x3433ba] = _0x284b12;
  if (!_0x3433ba) {
    return "";
  }
  if (_0x284b12.every(_0x28acb8 => pathKey(_0x28acb8) === pathKey(_0x3433ba))) {
    return _0x3433ba;
  } else {
    return "";
  }
}
function inferDataDirFromTempDir(_0x1a1d10) {
  const _0x5ad61f = normalizeText(_0x1a1d10).replace(/\\/g, "/");
  if (!_0x5ad61f) {
    return "";
  }
  if (/\/uploads\/?$/i.test(_0x5ad61f)) {
    return _0x5ad61f.replace(/\/uploads\/?$/i, "");
  } else {
    return _0x5ad61f;
  }
}
function normalizeFileSavePaths(_0x4b89df) {
  return {
    ...(_0x4b89df || {}),
    dataDir: normalizeText(_0x4b89df?.dataDir) || inferDataDirFromTempDir(_0x4b89df?.tempDir)
  };
}
function getSettingsRootDir(_0x1c68ce = {}) {
  return normalizeText(_0x1c68ce?.fileSavePathsMeta?.rootDir) || inferManagedRoot(_0x1c68ce?.fileSavePaths || {});
}
function getCurrentRootKey(_0x438074 = currentFileSaveUserSettings) {
  return pathKey(getSettingsRootDir(_0x438074));
}
function getSubtitleRecognitionEngineStatus(_0x25a04d, _0x33dffb = _0x25a04d?.engine) {
  const subtitleRecognitionSettings2 = normalizeSubtitleRecognitionSettings(_0x25a04d);
  const subtitleRecognitionEngine = normalizeSubtitleRecognitionEngine(_0x33dffb || subtitleRecognitionSettings2.engine);
  return subtitleRecognitionSettings2.modelStatusByEngine?.[subtitleRecognitionEngine] || (subtitleRecognitionEngine === subtitleRecognitionSettings2.engine ? normalizeSubtitleRecognitionEngineStatus(subtitleRecognitionSettings2) : null);
}
function modelStatusForCurrentRoot(_0x423829, _0x204290 = getCurrentRootKey(), _0x72dc08 = _0x423829?.engine) {
  const subtitleRecognitionEngineStatus = getSubtitleRecognitionEngineStatus(_0x423829, _0x72dc08);
  if (!subtitleRecognitionEngineStatus || subtitleRecognitionEngineStatus.modelStatus !== "ready") {
    return "notDownloaded";
  }
  if (subtitleRecognitionEngineStatus.modelRootKey && pathKey(subtitleRecognitionEngineStatus.modelRootKey) === pathKey(_0x204290)) {
    return "ready";
  } else {
    return "notDownloaded";
  }
}
function getSubtitleRecognitionElements() {
  return {
    group: document.getElementById(SUBTITLE_RECOGNITION_ENGINE_GROUP_ID),
    modelButton: document.getElementById(SUBTITLE_RECOGNITION_MODEL_BUTTON_ID),
    status: document.getElementById(SUBTITLE_RECOGNITION_STATUS_ID)
  };
}
function subtitleRecognitionText(_0x1dfee3, _0xcc72a7 = {}) {
  return fileSaveText("subtitleRecognition." + _0x1dfee3, _0xcc72a7);
}
function syncSubtitleRecognitionEngineButtons(_0x591c2a) {
  const group = getSubtitleRecognitionElements().group;
  if (!group) {
    return;
  }
  group.querySelectorAll?.("[data-subtitle-recognition-engine]")?.forEach(element_209175 => {
    const _0x2a9e3d = normalizeSubtitleRecognitionEngine(element_209175.dataset?.subtitleRecognitionEngine) === _0x591c2a;
    element_209175.classList.toggle("active", _0x2a9e3d);
    element_209175.setAttribute?.("aria-pressed", _0x2a9e3d ? "true" : "false");
    element_209175.disabled = subtitleRecognitionPrepareState.status === "downloading" || subtitleRecognitionPrepareState.status === "installing" || subtitleRecognitionPrepareState.status === "checking";
  });
}
function getSubtitleRecognitionStatusLabel() {
  if (subtitleRecognitionPrepareState.status === "downloading") {
    return subtitleRecognitionText("status.downloading", {
      percent: clampPercent(subtitleRecognitionPrepareState.progress * 100) + "%"
    });
  }
  if (subtitleRecognitionPrepareState.status === "installing") {
    return subtitleRecognitionText("status.installing", {
      percent: clampPercent(subtitleRecognitionPrepareState.progress * 100) + "%"
    });
  }
  if (subtitleRecognitionPrepareState.status === "checking") {
    return subtitleRecognitionText("status.checking");
  }
  if (subtitleRecognitionPrepareState.status === "gpuRequired") {
    return subtitleRecognitionText("status.gpuRequired");
  }
  if (subtitleRecognitionPrepareState.status === "error") {
    return subtitleRecognitionText("status.retry");
  }
  const currentRootKey = getCurrentRootKey();
  const _0x1b23a0 = modelStatusForCurrentRoot(subtitleRecognitionSettings, currentRootKey, subtitleRecognitionSettings.engine);
  if (_0x1b23a0 === "ready") {
    return subtitleRecognitionText("status.ready");
  } else {
    return subtitleRecognitionText("status.download");
  }
}
function renderSubtitleRecognitionSettings() {
  const subtitleRecognitionElements = getSubtitleRecognitionElements();
  const subtitleRecognitionEngine = normalizeSubtitleRecognitionEngine(subtitleRecognitionSettings.engine);
  syncSubtitleRecognitionEngineButtons(subtitleRecognitionEngine);
  if (subtitleRecognitionElements.modelButton) {
    const _0x202581 = subtitleRecognitionPrepareState.status === "downloading";
    const _0x4936b9 = subtitleRecognitionPrepareState.status === "installing";
    const _0x477dfd = subtitleRecognitionPrepareState.status === "checking";
    const _0x1f72f8 = subtitleRecognitionPrepareState.status !== "error" && subtitleRecognitionPrepareState.status !== "gpuRequired" && subtitleRecognitionPrepareState.status !== "checking" && subtitleRecognitionPrepareState.status !== "installing" && modelStatusForCurrentRoot(subtitleRecognitionSettings, getCurrentRootKey(), subtitleRecognitionSettings.engine) === "ready";
    subtitleRecognitionElements.modelButton.textContent = getSubtitleRecognitionStatusLabel();
    subtitleRecognitionElements.modelButton.disabled = _0x202581 || _0x477dfd || _0x4936b9;
    subtitleRecognitionElements.modelButton.classList.toggle("is-success", _0x1f72f8);
    subtitleRecognitionElements.modelButton.classList.toggle("is-error", subtitleRecognitionPrepareState.status === "error");
    subtitleRecognitionElements.modelButton.classList.toggle("is-warning", subtitleRecognitionPrepareState.status === "gpuRequired");
    subtitleRecognitionElements.modelButton.classList.toggle("is-busy", _0x202581 || _0x477dfd || _0x4936b9);
  }
  if (subtitleRecognitionElements.status) {
    const text = normalizeText(subtitleRecognitionPrepareState.message);
    subtitleRecognitionElements.status.textContent = text;
    subtitleRecognitionElements.status.classList.toggle("is-error", subtitleRecognitionPrepareState.status === "error");
    subtitleRecognitionElements.status.classList.toggle("is-warning", subtitleRecognitionPrepareState.status === "gpuRequired");
    subtitleRecognitionElements.status.classList.toggle("is-success", modelStatusForCurrentRoot(subtitleRecognitionSettings, getCurrentRootKey(), subtitleRecognitionSettings.engine) === "ready");
  }
}
function clearSubtitleRecognitionTaskUpdateListener() {
  stopSubtitleRecognitionTaskUpdateListener?.();
  stopSubtitleRecognitionTaskUpdateListener = null;
  activeSubtitleRecognitionTaskId = "";
}
function installSubtitleRecognitionTaskUpdateListener(_0x435525, _0x28a5ce = "downloading") {
  clearSubtitleRecognitionTaskUpdateListener();
  const text = normalizeText(_0x435525);
  if (!text || !desktopBridge.mediaTask.isAvailable()) {
    return;
  }
  activeSubtitleRecognitionTaskId = text;
  stopSubtitleRecognitionTaskUpdateListener = desktopBridge.mediaTask.onUpdate(_0x1e9d0f => {
    if (normalizeText(_0x1e9d0f?.taskId) !== activeSubtitleRecognitionTaskId) {
      return;
    }
    const _0x5eb91f = Math.max(0, Math.min(1, Number(_0x1e9d0f?.progress || 0) || 0));
    subtitleRecognitionPrepareState = {
      status: _0x28a5ce,
      progress: _0x5eb91f,
      message: normalizeText(_0x1e9d0f?.message)
    };
    renderSubtitleRecognitionSettings();
  });
}
async function saveSubtitleRecognitionSettings(_0x2b2d52 = {}, {
  silent = true
} = {}) {
  const _0x6f3073 = await fetchUserSettingsFromServer().catch(() => currentFileSaveUserSettings || {});
  const currentRootKey = getCurrentRootKey(_0x6f3073);
  const subtitleRecognitionSettings2 = normalizeSubtitleRecognitionSettings(_0x6f3073?.subtitleRecognition || {});
  const subtitleRecognitionEngine = normalizeSubtitleRecognitionEngine(_0x2b2d52.engine || subtitleRecognitionSettings2.engine);
  const _0x311e8d = {
    ...(subtitleRecognitionSettings2.modelStatusByEngine || {})
  };
  const _0x683a15 = Object.prototype.hasOwnProperty.call(_0x2b2d52, "modelStatus");
  const subtitleRecognitionModelStatus = normalizeSubtitleRecognitionModelStatus(_0x2b2d52.modelStatus);
  if (_0x683a15) {
    _0x311e8d[subtitleRecognitionEngine] = normalizeSubtitleRecognitionEngineStatus({
      modelStatus: subtitleRecognitionModelStatus,
      modelRootKey: subtitleRecognitionModelStatus === "ready" ? currentRootKey : "",
      modelPreparedAt: subtitleRecognitionModelStatus === "ready" ? _0x2b2d52.modelPreparedAt || Date.now() : 0
    });
  }
  const subtitleRecognitionSettings3 = normalizeSubtitleRecognitionSettings({
    ...subtitleRecognitionSettings2,
    ..._0x2b2d52,
    engine: subtitleRecognitionEngine,
    modelStatusByEngine: _0x311e8d,
    ...(_0x683a15 ? {
      modelStatus: subtitleRecognitionModelStatus,
      modelRootKey: subtitleRecognitionModelStatus === "ready" ? currentRootKey : "",
      modelPreparedAt: subtitleRecognitionModelStatus === "ready" ? _0x2b2d52.modelPreparedAt || Date.now() : 0
    } : {})
  });
  currentFileSaveUserSettings = {
    ...(_0x6f3073 || {}),
    subtitleRecognition: subtitleRecognitionSettings3
  };
  const _0x50e1e1 = await saveUserSettingsToServer(currentFileSaveUserSettings);
  if (_0x50e1e1?.settings && typeof _0x50e1e1.settings === "object") {
    currentFileSaveUserSettings = _0x50e1e1.settings;
  }
  subtitleRecognitionSettings = normalizeSubtitleRecognitionSettings(currentFileSaveUserSettings.subtitleRecognition || subtitleRecognitionSettings3);
  renderSubtitleRecognitionSettings();
  if (!silent) {
    showSuccess(subtitleRecognitionText("saved"));
  }
  return subtitleRecognitionSettings;
}
function isGpuRuntimeUnavailableError(_0x121d72) {
  const _0xbc96e7 = errorMessage(_0x121d72).toLowerCase();
  return _0xbc96e7.includes("gpu acceleration was selected") || _0xbc96e7.includes("cuda is not available") || _0xbc96e7.includes("cpu-only pytorch") || _0xbc96e7.includes("cpu-only torch") || _0xbc96e7.includes("requires pytorch") || _0xbc96e7.includes("cuda") && _0xbc96e7.includes("not available");
}
function isGpuRuntimeUnavailableCode(_0x3ed710) {
  return new Set(["gpu_unavailable", "cuda_unavailable", "torch_cpu_only", "torch_missing"]).has(String(_0x3ed710 || ""));
}
function isGpuRuntimeUnavailableResult(_0x3dac93 = {}) {
  return _0x3dac93?.available === false && (isGpuRuntimeUnavailableCode(_0x3dac93?.code) || isGpuRuntimeUnavailableError(_0x3dac93?.message || ""));
}
function getGpuRuntimeUnavailableMessage(_0x3ea9e9 = {}) {
  const _0x1fe805 = String(_0x3ea9e9?.code || "");
  const text = normalizeText(_0x3ea9e9?.gpuName);
  if (_0x1fe805 === "torch_cpu_only") {
    if (text) {
      return subtitleRecognitionText("runtime.torchCpuOnlyWithGpu", {
        gpu: text
      });
    } else {
      return subtitleRecognitionText("runtime.torchCpuOnly");
    }
  }
  if (_0x1fe805 === "torch_missing") {
    return subtitleRecognitionText("runtime.torchMissing");
  }
  if (_0x1fe805 === "cuda_unavailable") {
    return subtitleRecognitionText("runtime.cudaUnavailable");
  }
  return subtitleRecognitionText("runtime.gpuUnavailable");
}
async function checkSubtitleRecognitionRuntime(_0xcb621, {
  showFailureToast = true
} = {}) {
  const subtitleRecognitionEngine = normalizeSubtitleRecognitionEngine(_0xcb621);
  subtitleRecognitionPrepareState = {
    status: "checking",
    progress: 0,
    message: subtitleRecognitionEngine === "gpu" ? subtitleRecognitionText("runtime.checkingGpu") : subtitleRecognitionText("status.checking")
  };
  renderSubtitleRecognitionSettings();
  try {
    const _0x4450df = await enqueueElectronMediaTask({
      kind: "funasrRuntimeCheck",
      cancellable: true,
      args: {
        engine: subtitleRecognitionEngine
      }
    }, {
      wait: true,
      timeout: 120000
    });
    if (isGpuRuntimeUnavailableResult(_0x4450df)) {
      subtitleRecognitionPrepareState = {
        status: "gpuRequired",
        progress: 0,
        message: getGpuRuntimeUnavailableMessage(_0x4450df),
        code: String(_0x4450df?.code || ""),
        gpuName: normalizeText(_0x4450df?.gpuName)
      };
      renderSubtitleRecognitionSettings();
      return {
        available: false,
        engine: subtitleRecognitionEngine
      };
    }
    if (!_0x4450df || _0x4450df.available === false) {
      const _0x16f9f2 = errorMessage(_0x4450df?.message);
      if (String(_0x4450df?.code || "") === "funasr_missing") {
        await saveSubtitleRecognitionSettings({
          engine: subtitleRecognitionEngine,
          modelStatus: "notDownloaded"
        });
      }
      subtitleRecognitionPrepareState = {
        status: "error",
        progress: 0,
        message: _0x16f9f2,
        repairRequired: String(_0x4450df?.code || "") === "funasr_missing"
      };
      renderSubtitleRecognitionSettings();
      if (showFailureToast) {
        showError(subtitleRecognitionText("runtimeCheckFailed", {
          error: _0x16f9f2
        }));
      }
      return {
        available: false,
        engine: subtitleRecognitionEngine
      };
    }
    subtitleRecognitionPrepareState = {
      status: "idle",
      progress: 0,
      message: ""
    };
    renderSubtitleRecognitionSettings();
    return {
      available: true,
      engine: subtitleRecognitionEngine
    };
  } catch (error_4c3d98) {
    const isGpuRuntimeUnavailableError2 = isGpuRuntimeUnavailableError(error_4c3d98);
    subtitleRecognitionPrepareState = {
      status: isGpuRuntimeUnavailableError2 ? "gpuRequired" : "error",
      progress: 0,
      code: isGpuRuntimeUnavailableError2 ? "gpu_unavailable" : "",
      repairRequired: !isGpuRuntimeUnavailableError2 && isAudioVoiceLocalAsrRuntimeFailure(error_4c3d98),
      message: isGpuRuntimeUnavailableError2 ? subtitleRecognitionText("runtime.gpuUnavailable") : errorMessage(error_4c3d98)
    };
    renderSubtitleRecognitionSettings();
    if (!isGpuRuntimeUnavailableError2 && showFailureToast) {
      showError(subtitleRecognitionText("runtimeCheckFailed", {
        error: errorMessage(error_4c3d98)
      }));
    }
    return {
      available: false,
      engine: subtitleRecognitionEngine
    };
  }
}
function shouldInstallSubtitleRecognitionGpuRuntime() {
  return normalizeSubtitleRecognitionEngine(subtitleRecognitionSettings.engine) === "gpu" && subtitleRecognitionPrepareState.status === "gpuRequired";
}
async function installSubtitleRecognitionGpuRuntime() {
  if (subtitleRecognitionPrepareState.status === "installing") {
    return;
  }
  subtitleRecognitionPrepareState = {
    status: "installing",
    progress: 0,
    message: subtitleRecognitionText("runtime.installingGpuTorch")
  };
  renderSubtitleRecognitionSettings();
  try {
    const _0x161e1a = await enqueueElectronMediaTask({
      kind: "funasrGpuTorchInstall",
      args: {
        engine: "gpu"
      }
    });
    const text = normalizeText(_0x161e1a?.taskId);
    if (!text) {
      throw new Error(subtitleRecognitionText("runtime.noTaskId"));
    }
    installSubtitleRecognitionTaskUpdateListener(text, "installing");
    await waitForElectronMediaTask(text, {
      timeout: FUNASR_GPU_TORCH_INSTALL_TIMEOUT_MS,
      diagnosticPayload: {
        kind: "funasrGpuTorchInstall"
      }
    });
    clearSubtitleRecognitionTaskUpdateListener();
    subtitleRecognitionPrepareState = {
      status: "idle",
      progress: 1,
      message: ""
    };
    renderSubtitleRecognitionSettings();
    showSuccess(subtitleRecognitionText("gpuInstallReadyToast"));
    await checkSubtitleRecognitionRuntime("gpu");
  } catch (error_2c76f8) {
    clearSubtitleRecognitionTaskUpdateListener();
    subtitleRecognitionPrepareState = {
      status: "gpuRequired",
      progress: 0,
      message: errorMessage(error_2c76f8),
      code: "gpu_install_failed"
    };
    renderSubtitleRecognitionSettings();
    showError(subtitleRecognitionText("gpuInstallFailed", {
      error: errorMessage(error_2c76f8)
    }));
  }
}
async function prepareSubtitleRecognitionModel() {
  if (subtitleRecognitionPrepareState.status === "downloading" || subtitleRecognitionPrepareState.status === "installing") {
    return;
  }
  let _0x38e6db = subtitleRecognitionPrepareState.repairRequired === true;
  subtitleRecognitionPrepareState = {
    status: "downloading",
    progress: 0,
    message: subtitleRecognitionText("status.downloading", {
      percent: "0%"
    })
  };
  renderSubtitleRecognitionSettings();
  try {
    const _0x21e285 = await enqueueElectronMediaTask({
      kind: "asrRuntimeInstall",
      args: {
        engine: normalizeSubtitleRecognitionEngine(subtitleRecognitionSettings.engine),
        ...(_0x38e6db ? {
          forceRepair: true
        } : {})
      }
    });
    const text = normalizeText(_0x21e285?.taskId);
    if (!text) {
      throw new Error(subtitleRecognitionText("runtime.noTaskId"));
    }
    installSubtitleRecognitionTaskUpdateListener(text);
    await waitForElectronMediaTask(text, {
      timeout: ASR_RUNTIME_INSTALL_TIMEOUT_MS,
      diagnosticPayload: {
        kind: "asrRuntimeInstall"
      }
    });
    _0x38e6db = false;
    clearSubtitleRecognitionTaskUpdateListener();
    subtitleRecognitionPrepareState = {
      status: "downloading",
      progress: 0,
      message: subtitleRecognitionText("status.downloading", {
        percent: "0%"
      })
    };
    renderSubtitleRecognitionSettings();
    const _0x59fe15 = await enqueueElectronMediaTask({
      kind: "audioVoiceModelPrepare",
      args: {
        engine: normalizeSubtitleRecognitionEngine(subtitleRecognitionSettings.engine),
        downloadModelIfMissing: true
      }
    });
    const text2 = normalizeText(_0x59fe15?.taskId);
    if (!text2) {
      throw new Error(subtitleRecognitionText("runtime.noTaskId"));
    }
    installSubtitleRecognitionTaskUpdateListener(text2);
    await waitForElectronMediaTask(text2, {
      timeout: AUDIO_VOICE_MODEL_PREPARE_TIMEOUT_MS,
      diagnosticPayload: {
        kind: "audioVoiceModelPrepare"
      }
    });
    clearSubtitleRecognitionTaskUpdateListener();
    subtitleRecognitionPrepareState = {
      status: "idle",
      progress: 1,
      message: ""
    };
    await saveSubtitleRecognitionSettings({
      engine: normalizeSubtitleRecognitionEngine(subtitleRecognitionSettings.engine),
      modelStatus: "ready",
      modelPreparedAt: Date.now()
    });
    showSuccess(subtitleRecognitionText("readyToast"));
  } catch (error_1904e2) {
    clearSubtitleRecognitionTaskUpdateListener();
    const isGpuRuntimeUnavailableError2 = normalizeSubtitleRecognitionEngine(subtitleRecognitionSettings.engine) === "gpu" && isGpuRuntimeUnavailableError(error_1904e2);
    subtitleRecognitionPrepareState = {
      status: isGpuRuntimeUnavailableError2 ? "gpuRequired" : "error",
      progress: 0,
      code: isGpuRuntimeUnavailableError2 ? "gpu_unavailable" : "",
      repairRequired: _0x38e6db,
      message: isGpuRuntimeUnavailableError2 ? subtitleRecognitionText("runtime.gpuUnavailable") : errorMessage(error_1904e2)
    };
    renderSubtitleRecognitionSettings();
    showError(isGpuRuntimeUnavailableError2 ? subtitleRecognitionText("gpuUnavailableToast") : subtitleRecognitionText("prepareFailed", {
      error: errorMessage(error_1904e2)
    }));
  }
}
function applyPathsToInputs(_0x23cd66) {
  const fileSavePaths = normalizeFileSavePaths(_0x23cd66);
  const rootInput = getRootInput();
  if (rootInput) {
    rootInput.value = inferManagedRoot(fileSavePaths);
  }
  for (const _0x4b9c62 of Object.keys(FIELD_IDS)) {
    const input = getInput(_0x4b9c62);
    if (input) {
      input.value = normalizeText(fileSavePaths?.[_0x4b9c62]);
    }
  }
}
function setInputsDisabled(_0x271cb5) {
  const rootInput = getRootInput();
  const rootPickButton = getRootPickButton();
  if (rootInput) {
    rootInput.disabled = !!_0x271cb5;
  }
  if (rootPickButton) {
    rootPickButton.disabled = !!_0x271cb5;
  }
  for (const _0x17a475 of Object.keys(FIELD_IDS)) {
    const input = getInput(_0x17a475);
    if (input) {
      input.disabled = !!_0x271cb5;
    }
  }
}
function readPathsFromInputs() {
  const text = normalizeText(getRootInput()?.value);
  if (text) {
    return buildManagedPaths(text);
  }
  return {
    canvasDir: normalizeText(getInput("canvasDir")?.value),
    dataDir: normalizeText(getInput("dataDir")?.value),
    outputDir: normalizeText(getInput("outputDir")?.value)
  };
}
function validateRequired(_0x3f55d5) {
  if (!normalizeText(getRootInput()?.value) && !_0x3f55d5.canvasDir && !_0x3f55d5.dataDir && !_0x3f55d5.outputDir) {
    return fileSaveText("validation.chooseRoot");
  }
  if (!_0x3f55d5.canvasDir) {
    return fileSaveText("validation.projectPath");
  }
  if (!_0x3f55d5.dataDir) {
    return fileSaveText("validation.dataPath");
  }
  if (!_0x3f55d5.outputDir) {
    return fileSaveText("validation.outputPath");
  }
  return "";
}
function setSaving(_0x24801f, _0x479553) {
  if (!_0x24801f) {
    return;
  }
  _0x24801f.disabled = !!_0x479553;
  _0x24801f.textContent = _0x479553 ? fileSaveText("runtime.saving") : fileSaveText("save");
}
function getDirectoryPicker() {
  if (desktopBridge.dialog.isAvailable()) {
    return _0x25e964 => desktopBridge.dialog.selectDirectory(_0x25e964);
  } else {
    return null;
  }
}
function readSelectedDirectory(_0x114e61) {
  if (!_0x114e61 || _0x114e61.canceled) {
    return "";
  }
  if (_0x114e61.success === false) {
    return "";
  }
  return normalizeText(_0x114e61.path || _0x114e61.filePath || _0x114e61.filePaths?.[0]);
}
function getPickButtonLabel(_0x150ca2) {
  return normalizeText(_0x150ca2?.querySelector?.("span")?.textContent || _0x150ca2?.textContent || fileSaveText("runtime.choose"));
}
function setPickButtonLabel(_0xce4fc5, _0x3879cb) {
  const _0x4aad88 = _0xce4fc5?.querySelector?.("span");
  if (_0x4aad88) {
    _0x4aad88.textContent = _0x3879cb;
  } else if (_0xce4fc5) {
    _0xce4fc5.textContent = _0x3879cb;
  }
}
function syncDerivedInputsFromRoot() {
  const text = normalizeText(getRootInput()?.value);
  if (!text) {
    return;
  }
  applyPathsToInputs(buildManagedPaths(text));
}
async function pickRootDirectory() {
  const rootInput = getRootInput();
  const directoryPicker = getDirectoryPicker();
  if (!rootInput || typeof directoryPicker !== "function") {
    showError(fileSaveText("runtime.pickerUnsupported"));
    return;
  }
  const rootPickButton = getRootPickButton();
  const pickButtonLabel = getPickButtonLabel(rootPickButton);
  if (rootPickButton) {
    rootPickButton.disabled = true;
    setPickButtonLabel(rootPickButton, fileSaveText("runtime.choosing"));
  }
  try {
    const _0x5e7804 = await directoryPicker({
      title: fileSaveText("runtime.pickTitle"),
      defaultPath: normalizeText(rootInput.value)
    });
    const selectedDirectory = readSelectedDirectory(_0x5e7804);
    if (selectedDirectory) {
      rootInput.value = selectedDirectory;
      syncDerivedInputsFromRoot();
      rootInput.focus?.();
    }
  } catch (error_376e6e) {
    console.error("[Settings] 选择保存目录失败:", error_376e6e);
    showError(fileSaveText("runtime.pickFailed", {
      error: errorMessage(error_376e6e)
    }));
  } finally {
    if (rootPickButton) {
      rootPickButton.disabled = false;
      setPickButtonLabel(rootPickButton, pickButtonLabel);
    }
  }
}
function bindDirectoryPickers() {
  const rootInput = getRootInput();
  if (rootInput && !rootInput.__fileSaveRootInputBound) {
    rootInput.__fileSaveRootInputBound = true;
    rootInput.addEventListener("input", syncDerivedInputsFromRoot);
  }
  const rootPickButton = getRootPickButton();
  if (rootPickButton && !rootPickButton.__fileSaveDirectoryPickerBound) {
    rootPickButton.__fileSaveDirectoryPickerBound = true;
    rootPickButton.addEventListener("click", () => {
      pickRootDirectory();
    });
  }
}
function bindSubtitleRecognitionSettings() {
  const subtitleRecognitionElements = getSubtitleRecognitionElements();
  if (subtitleRecognitionElements.group && !subtitleRecognitionElements.group.__subtitleRecognitionEngineBound) {
    subtitleRecognitionElements.group.__subtitleRecognitionEngineBound = true;
    subtitleRecognitionElements.group.querySelectorAll?.("[data-subtitle-recognition-engine]")?.forEach(element_1a1746 => {
      element_1a1746.addEventListener("click", async () => {
        const subtitleRecognitionEngine = normalizeSubtitleRecognitionEngine(element_1a1746.dataset?.subtitleRecognitionEngine);
        subtitleRecognitionSettings = normalizeSubtitleRecognitionSettings({
          ...subtitleRecognitionSettings,
          engine: subtitleRecognitionEngine
        });
        subtitleRecognitionPrepareState = {
          status: "idle",
          progress: 0,
          message: ""
        };
        renderSubtitleRecognitionSettings();
        try {
          await saveSubtitleRecognitionSettings({
            engine: subtitleRecognitionEngine
          });
          await checkSubtitleRecognitionRuntime(subtitleRecognitionEngine);
        } catch (error_2e7ce5) {
          console.error("[Settings] save subtitle recognition engine failed:", error_2e7ce5);
          showError(subtitleRecognitionText("saveFailed", {
            error: errorMessage(error_2e7ce5)
          }));
        }
      });
    });
  }
  if (subtitleRecognitionElements.modelButton && !subtitleRecognitionElements.modelButton.__subtitleRecognitionPrepareBound) {
    subtitleRecognitionElements.modelButton.__subtitleRecognitionPrepareBound = true;
    subtitleRecognitionElements.modelButton.addEventListener("click", () => {
      if (shouldInstallSubtitleRecognitionGpuRuntime()) {
        return installSubtitleRecognitionGpuRuntime();
      }
      return prepareSubtitleRecognitionModel();
    });
  }
}
function sleep(_0x582d1f) {
  return new Promise(_0x5e86ae => setTimeout(_0x5e86ae, _0x582d1f));
}
function getMigrationElements() {
  return {
    card: document.getElementById("fileSaveMigrationCard"),
    stage: document.getElementById("fileSaveMigrationStage"),
    percent: document.getElementById("fileSaveMigrationPercent"),
    bar: document.getElementById("fileSaveMigrationBar"),
    processed: document.getElementById("fileSaveMigrationProcessed"),
    copied: document.getElementById("fileSaveMigrationCopied"),
    skipped: document.getElementById("fileSaveMigrationSkipped"),
    failed: document.getElementById("fileSaveMigrationFailed"),
    current: document.getElementById("fileSaveMigrationCurrent"),
    errors: document.getElementById("fileSaveMigrationErrors")
  };
}
function clampPercent(_0x2a28b8) {
  const _0x2614f7 = Number(_0x2a28b8);
  if (!Number.isFinite(_0x2614f7)) {
    return 0;
  }
  return Math.max(0, Math.min(100, Math.round(_0x2614f7)));
}
function renderMigrationErrors(element_4480c7, _0x3292e2) {
  if (!element_4480c7) {
    return;
  }
  const _0x288e3a = Array.isArray(_0x3292e2) ? _0x3292e2 : [];
  element_4480c7.replaceChildren();
  element_4480c7.hidden = _0x288e3a.length === 0;
  for (const _0x509493 of _0x288e3a.slice(0, 20)) {
    const element = document.createElement("div");
    element.className = "settings-file-migration-error";
    const text = normalizeText(_0x509493?.path || _0x509493?.localPath || "");
    const text2 = normalizeText(_0x509493?.error || fileSaveText("migration.itemFailed"));
    element.textContent = text ? text + " · " + text2 : text2;
    element_4480c7.appendChild(element);
  }
}
function renderMigrationStatus(_0x19c6a8) {
  const migrationElements = getMigrationElements();
  if (!migrationElements.card) {
    return;
  }
  migrationElements.card.hidden = false;
  const _0x3921d9 = clampPercent(_0x19c6a8?.progress);
  if (migrationElements.percent) {
    migrationElements.percent.textContent = _0x3921d9 + "%";
  }
  if (migrationElements.bar) {
    migrationElements.bar.style.width = _0x3921d9 + "%";
  }
  if (migrationElements.stage) {
    migrationElements.stage.textContent = translateMigrationStage(_0x19c6a8?.stage) || fileSaveText("migration.migrating");
  }
  const _0x2db5aa = Number(_0x19c6a8?.processedFiles || 0);
  const _0x49b923 = Number(_0x19c6a8?.totalFiles || 0);
  if (migrationElements.processed) {
    migrationElements.processed.textContent = _0x2db5aa + " / " + (_0x49b923 || _0x2db5aa);
  }
  if (migrationElements.copied) {
    migrationElements.copied.textContent = String(Number(_0x19c6a8?.copiedCount || 0));
  }
  if (migrationElements.skipped) {
    migrationElements.skipped.textContent = String(Number(_0x19c6a8?.skippedCount || 0));
  }
  if (migrationElements.failed) {
    migrationElements.failed.textContent = String(Number(_0x19c6a8?.failedCount || 0));
  }
  const text = normalizeText(_0x19c6a8?.currentFile);
  if (migrationElements.current) {
    migrationElements.current.textContent = text ? fileSaveText("migration.current", {
      file: text
    }) : "";
    migrationElements.current.title = text;
  }
  renderMigrationErrors(migrationElements.errors, _0x19c6a8?.errors);
}
function resetMigrationStatus() {
  const migrationElements = getMigrationElements();
  if (migrationElements.card) {
    migrationElements.card.hidden = true;
  }
  if (migrationElements.stage) {
    migrationElements.stage.textContent = fileSaveText("migration.preparing");
  }
  if (migrationElements.percent) {
    migrationElements.percent.textContent = "0%";
  }
  if (migrationElements.bar) {
    migrationElements.bar.style.width = "0%";
  }
  if (migrationElements.processed) {
    migrationElements.processed.textContent = "0 / 0";
  }
  if (migrationElements.copied) {
    migrationElements.copied.textContent = "0";
  }
  if (migrationElements.skipped) {
    migrationElements.skipped.textContent = "0";
  }
  if (migrationElements.failed) {
    migrationElements.failed.textContent = "0";
  }
  if (migrationElements.current) {
    migrationElements.current.textContent = "";
    migrationElements.current.title = "";
  }
  renderMigrationErrors(migrationElements.errors, []);
}
function isMigrationFinished(_0x15659c) {
  const text = normalizeText(_0x15659c?.status);
  return text === "done" || text === "error";
}
async function pollMigrationUntilFinished(_0x4c6dcf) {
  let _0x3da4e9 = null;
  while (true) {
    await sleep(MIGRATION_POLL_INTERVAL_MS);
    _0x3da4e9 = await fetchFileSavePathMigrationStatus(_0x4c6dcf);
    renderMigrationStatus(_0x3da4e9);
    if (isMigrationFinished(_0x3da4e9)) {
      return _0x3da4e9;
    }
  }
}
function buildMigrationSummary(_0x1e3cd5) {
  const _0x3bb4f2 = Number(_0x1e3cd5?.copiedCount || 0);
  const _0x2d7f8f = Number(_0x1e3cd5?.skippedCount || 0);
  const _0x7bb951 = Number(_0x1e3cd5?.failedCount || 0);
  return fileSaveText("migration.summary", {
    copied: _0x3bb4f2,
    skipped: _0x2d7f8f,
    failed: _0x7bb951
  });
}
async function saveSettingsWithMigration(_0x3c715e) {
  try {
    renderMigrationStatus({
      status: "pending",
      stage: fileSaveText("migration.creatingTask"),
      progress: 0
    });
    const _0x137585 = await startFileSavePathMigration(_0x3c715e);
    renderMigrationStatus(_0x137585);
    const text = normalizeText(_0x137585?.jobId);
    if (!text) {
      throw new Error(fileSaveText("migration.noJobId"));
    }
    const _0x139e93 = await pollMigrationUntilFinished(text);
    if (normalizeText(_0x139e93?.status) !== "done") {
      throw new Error(_0x139e93?.error || fileSaveText("migration.failedMessage"));
    }
    return _0x139e93;
  } catch (error_12bc86) {
    if (Number(error_12bc86?.status || error_12bc86?.statusCode || 0) === 404) {
      const _0x2bf2d1 = await saveUserSettingsToServer(_0x3c715e);
      const _0xcfa007 = {
        status: "done",
        progress: 100,
        copiedCount: 0,
        skippedCount: 0,
        failedCount: 0,
        settings: _0x2bf2d1?.settings
      };
      renderMigrationStatus(_0xcfa007);
      return _0xcfa007;
    }
    throw error_12bc86;
  }
}
export function initFileSaveSettings() {
  const elementById = document.getElementById("btnFileSavePathsSave");
  if (!elementById) {
    return;
  }
  bindDirectoryPickers();
  bindSubtitleRecognitionSettings();
  fetchUserSettingsFromServer().then(_0x12eea1 => {
    currentFileSaveUserSettings = _0x12eea1 || {};
    applyPathsToInputs(_0x12eea1?.fileSavePaths || {});
    subtitleRecognitionSettings = normalizeSubtitleRecognitionSettings({
      ...(_0x12eea1?.subtitleRecognition || {}),
      modelStatus: modelStatusForCurrentRoot(_0x12eea1?.subtitleRecognition || {}, getCurrentRootKey(_0x12eea1))
    });
    subtitleRecognitionPrepareState = {
      status: "idle",
      progress: 0,
      message: ""
    };
    renderSubtitleRecognitionSettings();
  }).catch(_0x3e8f4c => {
    console.error("[Settings] 加载文件与保存路径失败:", _0x3e8f4c);
    showError(fileSaveText("runtime.loadFailed"));
  });
  resetMigrationStatus();
  elementById.addEventListener("click", async () => {
    const pathsFromInputs = readPathsFromInputs();
    const _0x5f1368 = validateRequired(pathsFromInputs);
    if (_0x5f1368) {
      showError(_0x5f1368);
      return;
    }
    setSaving(elementById, true);
    setInputsDisabled(true);
    resetMigrationStatus();
    try {
      const _0x5128a5 = await fetchUserSettingsFromServer().catch(() => ({}));
      currentFileSaveUserSettings = _0x5128a5 || {};
      const _0x34b88b = pathKey(getSettingsRootDir(_0x5128a5));
      const _0x32c5b4 = pathKey(normalizeText(getRootInput()?.value));
      const _0x3b0650 = _0x32c5b4 && _0x32c5b4 !== _0x34b88b;
      const _0xb7bff4 = await saveSettingsWithMigration({
        ...(_0x5128a5 || {}),
        fileSavePaths: pathsFromInputs,
        fileSavePathsMeta: {
          ...(_0x5128a5?.fileSavePathsMeta || {}),
          source: "user",
          mode: normalizeText(getRootInput()?.value) ? "root" : "custom",
          rootDir: normalizeText(getRootInput()?.value),
          updatedAt: Date.now()
        },
        ...(_0x3b0650 ? {
          subtitleRecognition: normalizeSubtitleRecognitionSettings({
            ...(_0x5128a5?.subtitleRecognition || {}),
            modelStatus: "notDownloaded",
            modelStatusByEngine: {},
            modelRootKey: ""
          })
        } : {})
      });
      const settings = _0xb7bff4?.settings || (await fetchUserSettingsFromServer());
      currentFileSaveUserSettings = settings || {};
      applyPathsToInputs(settings?.fileSavePaths || pathsFromInputs);
      subtitleRecognitionSettings = normalizeSubtitleRecognitionSettings({
        ...(settings?.subtitleRecognition || subtitleRecognitionSettings),
        modelStatus: modelStatusForCurrentRoot(settings?.subtitleRecognition || subtitleRecognitionSettings, getCurrentRootKey(settings))
      });
      subtitleRecognitionPrepareState = {
        status: "idle",
        progress: 0,
        message: ""
      };
      renderSubtitleRecognitionSettings();
      if (Number(_0xb7bff4?.failedCount || 0) > 0) {
        showError(fileSaveText("runtime.partialMigrationFailed", {
          summary: buildMigrationSummary(_0xb7bff4)
        }));
      } else {
        showSuccess(buildMigrationSummary(_0xb7bff4));
      }
    } catch (error_48c2b7) {
      console.error("[Settings] 保存文件与保存路径失败:", error_48c2b7);
      showError(fileSaveText("runtime.saveFailed", {
        error: errorMessage(error_48c2b7)
      }));
    } finally {
      setSaving(elementById, false);
      setInputsDisabled(false);
    }
  });
}
