import { createProjectCapabilityOperations } from "../projectCapabilityOperations.js";
import { createSecureSettingsCapabilityOperations } from "../secureSettingsCapabilityOperations.js";
import { createClipboardCapabilityOperations } from "../clipboardCapabilityOperations.js";
import { createDiagnosticsCapabilityOperations } from "../diagnosticsCapabilityOperations.js";
import { createAgentInformationCapabilityOperations } from "../agentInformationCapabilityOperations.js";
import { createAgentSkillCapabilityOperations } from "../agentSkillCapabilityOperations.js";
import { openShellFolder } from "../shellItemRevealer.js";
import ElectronDefault from "electron";
const {
  shell = {},
  clipboard = {}
} = typeof ElectronDefault === "object" && ElectronDefault ? ElectronDefault : {};
export function buildMainIpcHandlerDeps(_0x156af2 = {}) {
  const {
    app: app,
    readAppVersionFromIndexHtml: readAppVersionFromIndexHtml,
    getStableDeviceId: getStableDeviceId,
    getUpdaterController: getUpdaterController,
    getBackgroundCompletionNotifier: getBackgroundCompletionNotifier,
    getDataDir: getDataDir,
    getSecureSettingsStore: getSecureSettingsStore,
    normalizeSecureSettingsKeys: normalizeSecureSettingsKeys,
    fileReferencesFormat: fileReferencesFormat,
    clipboardApi = clipboard,
    createClipboardNativeImage: createClipboardNativeImage,
    screenshotOverlayController: screenshotOverlayController,
    globalCaptureWindowController: globalCaptureWindowController,
    globalTextPresetShortcutController: globalTextPresetShortcutController,
    normalizeClipboardFileReferences: normalizeClipboardFileReferences,
    parseClipboardFileReferencesFromText: parseClipboardFileReferencesFromText,
    exportDesktopProjectPackage: exportDesktopProjectPackage,
    importDesktopProjectPackage: importDesktopProjectPackage,
    exportSelectedNodesPackage: exportSelectedNodesPackage,
    saveMediaFile: saveMediaFile,
    saveTextFile: saveTextFile,
    saveMediaFiles: saveMediaFiles,
    saveTimeline: saveTimeline,
    openJianying: openJianying,
    handleRendererUnsavedState: handleRendererUnsavedState,
    getRecentProjectsStorePath: getRecentProjectsStorePath,
    syncSystemRecentDocumentsBestEffort: syncSystemRecentDocumentsBestEffort,
    pendingExternalProjectOpenRequests: pendingExternalProjectOpenRequests,
    getCanvasProjectDir: getCanvasProjectDir,
    showOpenDialog: showOpenDialog,
    showSaveDialog: showSaveDialog,
    projectFileStore: projectFileStore,
    supportedProjectFileExtensions: supportedProjectFileExtensions,
    getRecoverySnapshotPath: getRecoverySnapshotPath,
    writeRecoverySnapshotFile: writeRecoverySnapshotFile,
    getRecoverySnapshotFileInfo: getRecoverySnapshotFileInfo,
    readRecoverySnapshotFile: readRecoverySnapshotFile,
    removeRecoverySnapshotFile: removeRecoverySnapshotFile,
    importAssetToLibrary: importAssetToLibrary,
    importRemoteAssetToLibrary: importRemoteAssetToLibrary,
    createLocalPreviewUrl: createLocalPreviewUrl,
    resolveLocalVirtualPath: resolveLocalVirtualPath,
    resolveKnownFolder: resolveKnownFolder,
    openExternalUrl: openExternalUrl,
    getWebPreviewViewManager: getWebPreviewViewManager,
    selectDirectory: selectDirectory,
    listNotificationSoundMp3Files: listNotificationSoundMp3Files,
    listSystemNotificationSoundFiles: listSystemNotificationSoundFiles,
    openSystemNotificationSoundFolder: openSystemNotificationSoundFolder,
    playNotificationSound: playNotificationSound,
    getMediaTaskQueue: getMediaTaskQueue,
    getLocalAssetCleanupManager: getLocalAssetCleanupManager,
    consumeAssetUpdateEvents: consumeAssetUpdateEvents,
    readLegacyRendererStorageMigration: readLegacyRendererStorageMigration,
    completeLegacyRendererStorageMigration: completeLegacyRendererStorageMigration,
    diagnostics: diagnostics,
    logDir: logDir,
    logDiagnosticEvent: logDiagnosticEvent,
    openFolder: openFolder,
    getUserDataRoot: getUserDataRoot
  } = _0x156af2;
  const projectCapabilityOperations = createProjectCapabilityOperations({
    exportDesktopProjectPackage: exportDesktopProjectPackage,
    importDesktopProjectPackage: importDesktopProjectPackage,
    handleRendererUnsavedState: handleRendererUnsavedState,
    getRecentProjectsStorePath: getRecentProjectsStorePath,
    syncSystemRecentDocumentsBestEffort: syncSystemRecentDocumentsBestEffort,
    pendingExternalProjectOpenRequests: pendingExternalProjectOpenRequests,
    getCanvasProjectDir: getCanvasProjectDir,
    showOpenDialog: showOpenDialog,
    showSaveDialog: showSaveDialog,
    projectFileStore: projectFileStore,
    supportedProjectFileExtensions: supportedProjectFileExtensions,
    getRecoverySnapshotPath: getRecoverySnapshotPath,
    writeRecoverySnapshotFile: writeRecoverySnapshotFile,
    getRecoverySnapshotFileInfo: getRecoverySnapshotFileInfo,
    readRecoverySnapshotFile: readRecoverySnapshotFile,
    removeRecoverySnapshotFile: removeRecoverySnapshotFile,
    logDiagnosticEvent: logDiagnosticEvent
  });
  const secureSettingsCapabilityOperations = createSecureSettingsCapabilityOperations({
    getSecureSettingsStore: getSecureSettingsStore,
    normalizeSecureSettingsKeys: normalizeSecureSettingsKeys
  });
  const clipboardCapabilityOperations = createClipboardCapabilityOperations({
    clipboardApi: clipboardApi,
    fileReferencesFormat: fileReferencesFormat,
    createClipboardNativeImage: createClipboardNativeImage,
    normalizeClipboardFileReferences: normalizeClipboardFileReferences,
    parseClipboardFileReferencesFromText: parseClipboardFileReferencesFromText
  });
  const _0x1448d2 = typeof openFolder === "function" ? openFolder : _0x5214c4 => openShellFolder(_0x5214c4, {
    shellApi: shell,
    logEvent: logDiagnosticEvent
  });
  const diagnosticsCapabilityOperations = createDiagnosticsCapabilityOperations({
    diagnostics: diagnostics,
    logDir: logDir,
    showSaveDialog: showSaveDialog,
    openFolder: _0x1448d2
  });
  const agentSkillCapabilityOperations = createAgentSkillCapabilityOperations({
    getUserDataRoot: typeof getUserDataRoot === "function" ? getUserDataRoot : () => app?.getPath?.("userData") || "",
    showOpenDialog: showOpenDialog,
    openFolder: _0x1448d2
  });
  const agentInformationCapabilityOperations = createAgentInformationCapabilityOperations();
  return {
    getAppVersion: () => readAppVersionFromIndexHtml() || app.getVersion(),
    getStableDeviceId: getStableDeviceId,
    getUpdaterController: getUpdaterController,
    getBackgroundCompletionNotifier: getBackgroundCompletionNotifier,
    getDataDir: getDataDir,
    secureSettingsOperations: secureSettingsCapabilityOperations,
    clipboardOperations: clipboardCapabilityOperations,
    captureDesktopDisplay: screenshotOverlayController.captureDesktopDisplay,
    configureGlobalScreenshotShortcut: screenshotOverlayController.configureGlobalScreenshotShortcut,
    consumeGlobalScreenshotCaptureEvents: screenshotOverlayController.consumeGlobalScreenshotCaptureEvents,
    getGlobalScreenshotShortcutStatus: screenshotOverlayController.getGlobalScreenshotShortcutStatus,
    configureGlobalTextPresetShortcut: globalTextPresetShortcutController?.configureGlobalShortcut,
    chooseGlobalCaptureWindowAction: globalCaptureWindowController?.chooseAction,
    cancelGlobalCaptureWindow: globalCaptureWindowController?.cancel,
    setGlobalCaptureWindowExpanded: globalCaptureWindowController?.setExpanded,
    acknowledgeGlobalCaptureWindowPresentation: globalCaptureWindowController?.didPresent,
    consumeGlobalTextPresetEvents: globalTextPresetShortcutController?.consumeEvents,
    claimGlobalTextPresetEvent: globalTextPresetShortcutController?.claimEvent,
    acknowledgeGlobalTextPresetEvent: globalTextPresetShortcutController?.acknowledgeEvent,
    getGlobalTextPresetShortcutStatus: globalTextPresetShortcutController?.getShortcutStatus,
    handleScreenshotOverlayConfirm: screenshotOverlayController.handleScreenshotOverlayConfirm,
    handleScreenshotOverlayCancel: screenshotOverlayController.handleScreenshotOverlayCancel,
    projectOperations: projectCapabilityOperations,
    exportSelectedNodesPackage: exportSelectedNodesPackage,
    saveMediaFile: saveMediaFile,
    saveTextFile: saveTextFile,
    saveMediaFiles: saveMediaFiles,
    saveTimeline: saveTimeline,
    openJianying: openJianying,
    importAssetToLibrary: importAssetToLibrary,
    importRemoteAssetToLibrary: importRemoteAssetToLibrary,
    createLocalPreviewUrl: createLocalPreviewUrl,
    resolveLocalVirtualPath: resolveLocalVirtualPath,
    resolveKnownFolder: resolveKnownFolder,
    openExternalUrl: openExternalUrl,
    getWebPreviewViewManager: getWebPreviewViewManager,
    selectDirectory: selectDirectory,
    listNotificationSoundMp3Files: listNotificationSoundMp3Files,
    listSystemNotificationSoundFiles: listSystemNotificationSoundFiles,
    openSystemNotificationSoundFolder: openSystemNotificationSoundFolder,
    playNotificationSound: playNotificationSound,
    getMediaTaskQueue: getMediaTaskQueue,
    getLocalAssetCleanupManager: getLocalAssetCleanupManager,
    consumeAssetUpdateEvents: consumeAssetUpdateEvents,
    readLegacyRendererStorageMigration: readLegacyRendererStorageMigration,
    completeLegacyRendererStorageMigration: completeLegacyRendererStorageMigration,
    diagnostics: diagnostics,
    diagnosticsOperations: diagnosticsCapabilityOperations,
    agentInformationOperations: agentInformationCapabilityOperations,
    agentSkillOperations: agentSkillCapabilityOperations,
    logDir: logDir,
    logDiagnosticEvent: logDiagnosticEvent,
    openFolder: openFolder
  };
}
export function createMainIpcHandlerInstaller({
  registerIpcHandlers: _0x3ae17b,
  context: _0x5a6038
} = {}) {
  if (typeof _0x3ae17b !== "function") {
    throw new TypeError("registerIpcHandlers must be a function");
  }
  let _0x3a9014 = false;
  return function _0x26bd9c() {
    if (_0x3a9014) {
      return false;
    }
    _0x3a9014 = true;
    _0x3ae17b(buildMainIpcHandlerDeps(_0x5a6038));
    return true;
  };
}
