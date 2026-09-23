import { fetchUserSettingsFromServer, saveUserSettingsToServer } from "../../../api/userSettingsApi.js";
import { COMPLETION_SOUND_DEFAULTS, BUILT_IN_COMPLETION_SOUND_PATH, normalizeCompletionSoundSettings, previewCompletionSound, setCompletionSoundSettingsCache } from "../../services/completionSoundService.js";
import { showError, showSuccess } from "../../services/toastService.js";
import { t } from "../../i18n/index.js";
import { desktopBridge } from "../../services/desktopBridge.js";
function completionSoundText(_0x4ae80c, _0x2b78d5 = {}) {
  return t("settings.completionSound." + _0x4ae80c, _0x2b78d5);
}
const ELEMENT_IDS = Object.freeze({
  enabledGroup: "completionSoundEnabledGroup",
  notificationEnabledGroup: "completionNotificationEnabledGroup",
  volumeSlider: "completionSoundVolumeSlider",
  volumeValue: "completionSoundVolumeValue",
  fileControl: "completionSoundFileControl",
  fileSelect: "completionSoundFileSelect",
  fileTrigger: "completionSoundFileTrigger",
  fileTriggerText: "completionSoundFileTriggerText",
  fileMenu: "completionSoundFileMenu",
  openFolderButton: "btnCompletionSoundOpenFolder",
  refreshButton: "btnCompletionSoundRefresh",
  previewButton: "btnCompletionSoundPreview",
  status: "completionSoundStatus"
});
let currentSettings = normalizeCompletionSoundSettings(COMPLETION_SOUND_DEFAULTS);
let currentUserSettings = {};
let currentFiles = [];
function getElement(_0x239a93) {
  return document.getElementById(_0x239a93);
}
function normalizeText(_0x301050) {
  return String(_0x301050 || "").trim();
}
function normalizePathKey(_0x5d7713) {
  return normalizeText(_0x5d7713).replace(/\\/g, "/").toLowerCase();
}
function clampVolumePercent(_0x10c1ea) {
  const _0x276425 = Number(_0x10c1ea);
  if (!Number.isFinite(_0x276425)) {
    return Math.round(COMPLETION_SOUND_DEFAULTS.volume * 100);
  }
  return Math.max(0, Math.min(100, Math.round(_0x276425)));
}
function isBuiltInNotifyPath(_0x40e056) {
  const pathKey = normalizePathKey(_0x40e056);
  return pathKey.endsWith("/assets/sounds/notify.mp3") || pathKey === BUILT_IN_COMPLETION_SOUND_PATH;
}
function readSettingsFromControls() {
  const _0x33984b = clampVolumePercent(getElement(ELEMENT_IDS.volumeSlider)?.value);
  return normalizeCompletionSoundSettings({
    ...currentSettings,
    volume: _0x33984b / 100,
    selectedFilePath: normalizeText(getElement(ELEMENT_IDS.fileSelect)?.value) || BUILT_IN_COMPLETION_SOUND_PATH
  });
}
function setStatus(_0x417e62 = "", _0x550c2f = "") {
  const element = getElement(ELEMENT_IDS.status);
  if (!element) {
    return;
  }
  element.textContent = _0x417e62;
  element.classList.toggle("is-error", _0x550c2f === "error");
  element.classList.toggle("is-success", _0x550c2f === "success");
}
function syncEnabledButtons(_0x5af8dd) {
  const element = getElement(ELEMENT_IDS.enabledGroup);
  if (!element) {
    return;
  }
  element.querySelectorAll(".cursor-size-btn").forEach(element_366b44 => {
    const _0x583fb9 = element_366b44.dataset.completionSoundEnabled === "on";
    element_366b44.classList.toggle("active", _0x583fb9 === _0x5af8dd);
    element_366b44.setAttribute?.("aria-pressed", String(_0x583fb9 === _0x5af8dd));
  });
}
function syncNotificationEnabledButtons(_0x2e4f5f) {
  const element = getElement(ELEMENT_IDS.notificationEnabledGroup);
  if (!element) {
    return;
  }
  element.querySelectorAll(".cursor-size-btn").forEach(element_6c4797 => {
    const _0x6ecbcc = element_6c4797.dataset.completionNotificationEnabled === "on";
    element_6c4797.classList.toggle("active", _0x6ecbcc === _0x2e4f5f);
    element_6c4797.setAttribute?.("aria-pressed", String(_0x6ecbcc === _0x2e4f5f));
  });
}
function renderSettings(_0x5ad5bd) {
  currentSettings = normalizeCompletionSoundSettings(_0x5ad5bd);
  setCompletionSoundSettingsCache(currentSettings);
  syncEnabledButtons(currentSettings.enabled);
  syncNotificationEnabledButtons(currentSettings.notificationEnabled);
  const _0x8055c5 = clampVolumePercent(currentSettings.volume * 100);
  const element = getElement(ELEMENT_IDS.volumeSlider);
  const element2 = getElement(ELEMENT_IDS.volumeValue);
  if (element) {
    element.value = String(_0x8055c5);
  }
  if (element2) {
    element2.textContent = _0x8055c5 + "%";
  }
}
function selectFilePathFromList(_0x291183, _0x18c88e) {
  const pathKey = normalizePathKey(_0x18c88e);
  const _0x3efe48 = _0x291183.find(_0x29b7be => normalizePathKey(_0x29b7be?.path) === pathKey);
  if (_0x3efe48?.path) {
    return _0x3efe48.path;
  }
  if (isBuiltInNotifyPath(_0x18c88e)) {
    const _0x6defb = _0x291183.find(_0x81ba8a => normalizeText(_0x81ba8a?.name).toLowerCase() === "notify.mp3");
    if (_0x6defb?.path) {
      return _0x6defb.path;
    }
  }
  return _0x291183[0]?.path || BUILT_IN_COMPLETION_SOUND_PATH;
}
function renderFileOptions(_0x487405, _0xc38e93 = "") {
  currentFiles = Array.isArray(_0x487405) ? _0x487405 : [];
  const element = getElement(ELEMENT_IDS.fileSelect);
  const element2 = getElement(ELEMENT_IDS.fileTriggerText);
  const element3 = getElement(ELEMENT_IDS.fileMenu);
  if (!element) {
    return;
  }
  element.replaceChildren();
  element3?.replaceChildren?.();
  const filePathFromList = selectFilePathFromList(currentFiles, _0xc38e93);
  if (currentFiles.length === 0) {
    const element4 = document.createElement("option");
    element4.value = BUILT_IN_COMPLETION_SOUND_PATH;
    element4.textContent = "notify.mp3";
    element.appendChild(element4);
    element.value = BUILT_IN_COMPLETION_SOUND_PATH;
    if (element2) {
      element2.textContent = "notify.mp3";
    }
    return;
  }
  for (const _0x207e85 of currentFiles) {
    const text = normalizeText(_0x207e85?.path);
    if (!text) {
      continue;
    }
    const element4 = document.createElement("option");
    element4.value = text;
    element4.textContent = normalizeText(_0x207e85?.name) || text;
    element.appendChild(element4);
    const element5 = document.createElement("button");
    element5.type = "button";
    element5.className = "settings-preset-option";
    element5.dataset.value = text;
    element5.textContent = element4.textContent;
    element5.setAttribute?.("role", "option");
    element3?.appendChild?.(element5);
  }
  element.value = filePathFromList;
  syncFileMenuSelection(filePathFromList);
}
function getSelectedFileLabel(_0xd32880) {
  const pathKey = normalizePathKey(_0xd32880);
  const _0x531670 = currentFiles.find(_0x10834b => normalizePathKey(_0x10834b?.path) === pathKey);
  return normalizeText(_0x531670?.name) || "notify.mp3";
}
function syncFileMenuSelection(_0x28f174) {
  const element = getElement(ELEMENT_IDS.fileSelect);
  const element2 = getElement(ELEMENT_IDS.fileTriggerText);
  const element3 = getElement(ELEMENT_IDS.fileMenu);
  if (element) {
    element.value = _0x28f174;
  }
  if (element2) {
    element2.textContent = getSelectedFileLabel(_0x28f174);
  }
  element3?.querySelectorAll?.(".settings-preset-option")?.forEach(element_577661 => {
    const _0x42a180 = normalizePathKey(element_577661.dataset?.value) === normalizePathKey(_0x28f174);
    element_577661.classList.toggle("is-active", _0x42a180);
    element_577661.setAttribute?.("aria-selected", _0x42a180 ? "true" : "false");
  });
}
function setFileMenuOpen(_0x26b8f1, {
  focusMenu = false,
  focusTrigger = false
} = {}) {
  const element = getElement(ELEMENT_IDS.fileControl);
  const element2 = getElement(ELEMENT_IDS.fileTrigger);
  const element3 = getElement(ELEMENT_IDS.fileMenu);
  if (!element || !element2 || !element3) {
    return;
  }
  element.classList.toggle("is-open", !!_0x26b8f1);
  element2.setAttribute?.("aria-expanded", _0x26b8f1 ? "true" : "false");
  element3.hidden = !_0x26b8f1;
  if (_0x26b8f1 && focusMenu) {
    const _0xd7c081 = Array.from(element3.querySelectorAll?.(".settings-preset-option") || []).find(element_43e674 => element_43e674.classList?.contains("is-active")) || element3.querySelectorAll?.(".settings-preset-option")?.[0];
    _0xd7c081?.focus?.();
  } else if (!_0x26b8f1 && focusTrigger) {
    element2.focus?.();
  }
}
function isFileMenuOpen() {
  return !!getElement(ELEMENT_IDS.fileControl)?.classList?.contains("is-open");
}
async function selectCompletionSoundFile(_0x51ae42) {
  const filePathFromList = selectFilePathFromList(currentFiles, _0x51ae42);
  currentSettings = normalizeCompletionSoundSettings({
    ...currentSettings,
    selectedFilePath: filePathFromList
  });
  syncFileMenuSelection(filePathFromList);
  setCompletionSoundSettingsCache(currentSettings);
  setFileMenuOpen(false, {
    focusTrigger: true
  });
  await saveCompletionSoundSettings(currentSettings, {
    silent: true
  });
}
async function saveCompletionSoundSettings(_0x430448, {
  silent = false
} = {}) {
  const completionSoundSettings = normalizeCompletionSoundSettings({
    ..._0x430448,
    updatedAt: Date.now()
  });
  currentSettings = completionSoundSettings;
  setCompletionSoundSettingsCache(completionSoundSettings);
  try {
    const _0x339328 = await fetchUserSettingsFromServer().catch(() => currentUserSettings || {});
    currentUserSettings = {
      ...(_0x339328 || {}),
      completionSound: completionSoundSettings
    };
    const _0x2f966c = await saveUserSettingsToServer(currentUserSettings);
    if (_0x2f966c?.settings && typeof _0x2f966c.settings === "object") {
      currentUserSettings = _0x2f966c.settings;
    }
    if (!silent) {
      showSuccess(completionSoundText("saved"));
    }
    return completionSoundSettings;
  } catch (error_40e4bd) {
    console.error("[completionSoundSettings] save failed:", error_40e4bd);
    showError(completionSoundText("saveFailed", {
      error: error_40e4bd?.message || completionSoundText("unknownError")
    }));
    throw error_40e4bd;
  }
}
async function loadSystemSoundFiles({
  saveSelected = false
} = {}) {
  if (!desktopBridge.notificationSound.isAvailable()) {
    renderFileOptions([], currentSettings.selectedFilePath);
    setStatus(completionSoundText("listUnsupported"), "error");
    return [];
  }
  try {
    setStatus(completionSoundText("readingSystemSounds"));
    const _0x562316 = await desktopBridge.notificationSound.listSystemSounds();
    const _0x5b38c0 = Array.isArray(_0x562316?.files) ? _0x562316.files : [];
    const filePathFromList = selectFilePathFromList(_0x5b38c0, currentSettings.selectedFilePath);
    renderFileOptions(_0x5b38c0, filePathFromList);
    currentSettings = normalizeCompletionSoundSettings({
      ...currentSettings,
      selectedFilePath: filePathFromList
    });
    setCompletionSoundSettingsCache(currentSettings);
    setStatus(_0x5b38c0.length ? completionSoundText("foundMp3Files", {
      count: _0x5b38c0.length
    }) : completionSoundText("emptyMp3Directory"), _0x5b38c0.length ? "success" : "");
    if (saveSelected) {
      await saveCompletionSoundSettings(currentSettings, {
        silent: true
      });
    }
    return _0x5b38c0;
  } catch (error_108c4f) {
    console.error("[completionSoundSettings] list system sounds failed:", error_108c4f);
    renderFileOptions([], currentSettings.selectedFilePath);
    setStatus(completionSoundText("listFailed", {
      error: error_108c4f?.message || completionSoundText("unknownError")
    }), "error");
    return [];
  }
}
function bindEvents() {
  const element = getElement(ELEMENT_IDS.enabledGroup);
  if (element && !element.__completionSoundBound) {
    element.__completionSoundBound = true;
    element.querySelectorAll(".cursor-size-btn").forEach(element_1a8010 => {
      element_1a8010.addEventListener("click", async () => {
        const _0x318114 = element_1a8010.dataset.completionSoundEnabled === "on";
        const completionSoundSettings = normalizeCompletionSoundSettings({
          ...currentSettings,
          enabled: _0x318114
        });
        renderSettings(completionSoundSettings);
        await saveCompletionSoundSettings(completionSoundSettings, {
          silent: true
        });
      });
    });
  }
  const element2 = getElement(ELEMENT_IDS.notificationEnabledGroup);
  if (element2 && !element2.__completionSoundBound) {
    element2.__completionSoundBound = true;
    element2.querySelectorAll(".cursor-size-btn").forEach(element_470ff9 => {
      element_470ff9.addEventListener("click", async () => {
        const _0x4b9f1e = element_470ff9.dataset.completionNotificationEnabled === "on";
        const completionSoundSettings = normalizeCompletionSoundSettings({
          ...currentSettings,
          notificationEnabled: _0x4b9f1e
        });
        renderSettings(completionSoundSettings);
        await saveCompletionSoundSettings(completionSoundSettings, {
          silent: true
        });
      });
    });
  }
  const element3 = getElement(ELEMENT_IDS.volumeSlider);
  if (element3 && !element3.__completionSoundBound) {
    element3.__completionSoundBound = true;
    element3.addEventListener("input", () => {
      const _0x115a3d = clampVolumePercent(element3.value);
      const element4 = getElement(ELEMENT_IDS.volumeValue);
      if (element4) {
        element4.textContent = _0x115a3d + "%";
      }
    });
    element3.addEventListener("change", async () => {
      await saveCompletionSoundSettings(readSettingsFromControls(), {
        silent: true
      });
    });
  }
  const element4 = getElement(ELEMENT_IDS.fileSelect);
  if (element4 && !element4.__completionSoundBound) {
    element4.__completionSoundBound = true;
    element4.addEventListener("change", async () => {
      await saveCompletionSoundSettings(readSettingsFromControls(), {
        silent: true
      });
    });
  }
  const element5 = getElement(ELEMENT_IDS.fileTrigger);
  const element6 = getElement(ELEMENT_IDS.fileMenu);
  if (element5 && element6 && !element5.__completionSoundBound) {
    element5.__completionSoundBound = true;
    element5.addEventListener("click", () => {
      setFileMenuOpen(!isFileMenuOpen(), {
        focusMenu: true
      });
    });
    element5.addEventListener("keydown", event => {
      if (event.key === "ArrowDown" || event.key === "Enter" || event.key === " ") {
        event.preventDefault?.();
        setFileMenuOpen(true, {
          focusMenu: true
        });
      }
    });
    element6.addEventListener("click", _0x2db557 => {
      const _0x334f3f = _0x2db557.target?.closest?.(".settings-preset-option");
      if (!_0x334f3f || _0x334f3f.disabled) {
        return;
      }
      selectCompletionSoundFile(_0x334f3f.dataset.value);
    });
    element6.addEventListener("keydown", event => {
      if (event.key === "Escape") {
        event.preventDefault?.();
        setFileMenuOpen(false, {
          focusTrigger: true
        });
      } else if (event.key === "Enter" || event.key === " ") {
        event.preventDefault?.();
        const _0x40d767 = document.activeElement?.closest?.(".settings-preset-option");
        if (_0x40d767 && !_0x40d767.disabled) {
          selectCompletionSoundFile(_0x40d767.dataset.value);
        }
      }
    });
    if (typeof document.addEventListener === "function") {
      document.addEventListener("pointerdown", _0x47edb0 => {
        if (!isFileMenuOpen()) {
          return;
        }
        const element7 = getElement(ELEMENT_IDS.fileControl);
        if (typeof element7?.contains === "function" && element7.contains(_0x47edb0.target)) {
          return;
        }
        setFileMenuOpen(false);
      });
    }
  }
  getElement(ELEMENT_IDS.openFolderButton)?.addEventListener("click", async () => {
    if (!desktopBridge.notificationSound.isAvailable()) {
      showError(completionSoundText("openFolderUnsupported"));
      return;
    }
    try {
      await desktopBridge.notificationSound.openSystemSoundFolder();
    } catch (error_511d03) {
      showError(completionSoundText("openFolderFailed", {
        error: error_511d03?.message || completionSoundText("unknownError")
      }));
    }
  });
  getElement(ELEMENT_IDS.refreshButton)?.addEventListener("click", () => {
    loadSystemSoundFiles({
      saveSelected: true
    });
  });
  getElement(ELEMENT_IDS.previewButton)?.addEventListener("click", async () => {
    await previewCompletionSound(readSettingsFromControls());
  });
}
export function initCompletionSoundSettings() {
  if (!getElement(ELEMENT_IDS.enabledGroup)) {
    return;
  }
  bindEvents();
  renderSettings(COMPLETION_SOUND_DEFAULTS);
  renderFileOptions([], BUILT_IN_COMPLETION_SOUND_PATH);
  fetchUserSettingsFromServer().then(async _0x3513e2 => {
    currentUserSettings = _0x3513e2 || {};
    renderSettings(_0x3513e2?.completionSound || COMPLETION_SOUND_DEFAULTS);
    await loadSystemSoundFiles({
      saveSelected: false
    });
  }).catch(_0x18d0cd => {
    console.error("[completionSoundSettings] load failed:", _0x18d0cd);
    showError(completionSoundText("loadFailed"));
  });
}
export const __completionSoundSettingsForTest = {
  renderSettings: renderSettings,
  renderFileOptions: renderFileOptions,
  readSettingsFromControls: readSettingsFromControls,
  getCurrentSettings: () => currentSettings,
  getCurrentFiles: () => currentFiles,
  selectFilePathFromList: selectFilePathFromList
};
