import { registerResourceUploadEntry } from "./resourceEntry.js";
import { createProjectLifecycle } from "./projectLifecycle.js";
import { registerAppGlobalEvents } from "./globalEvents.js";
export function bootstrapAppProject({
  store: _0x22e6f6,
  CanvasTabManager: _0x2a0cf2,
  project: _0x129329,
  loadCustomPresets: _0x56ff12,
  migrateLegacyThumbnailsInMultiData: _0x48caa8,
  sanitizeMultiCanvasDataForPersistence: _0x2e4ac1,
  commit: _0xbd1624,
  patchStoreSourceNodeNamesFromFileName: _0x4d41d6,
  applySourceNamesFromFileNameToCanvas: _0x49928c,
  uploadFile: _0x555709,
  getBaseName: _0x5091f4
} = {}) {
  const uRLSearchParams = new URLSearchParams(window.location.search);
  const _0x521d85 = uRLSearchParams.get("id");
  window.currentProjectId = _0x521d85 || "default_v2_project";
  if (!_0x521d85) {
    console.log("[main] 未指定项目 ID，使用默认: " + window.currentProjectId + " ");
  }
  registerResourceUploadEntry({
    store: _0x22e6f6,
    uploadFile: _0x555709,
    getBaseName: _0x5091f4,
    getCurrentProjectId: () => window.currentProjectId
  });
  const projectLifecycle = createProjectLifecycle({
    store: _0x22e6f6,
    CanvasTabManager: _0x2a0cf2,
    project: _0x129329,
    loadCustomPresets: _0x56ff12,
    migrateLegacyThumbnailsInMultiData: _0x48caa8,
    sanitizeMultiCanvasDataForPersistence: _0x2e4ac1,
    commit: _0xbd1624,
    patchStoreSourceNodeNamesFromFileName: _0x4d41d6,
    applySourceNamesFromFileNameToCanvas: _0x49928c
  });
  projectLifecycle.bindHeaderProjectNameAutoSave();
  projectLifecycle.bindPersistRevisionAutoSave();
  registerAppGlobalEvents({
    onBeforeUnload: projectLifecycle.onBeforeUnload,
    onPageHide: projectLifecycle.onPageHide,
    onVisibilityChange: projectLifecycle.onVisibilityChange,
    onDocumentDragEnter: projectLifecycle.onDocumentDragEnter,
    onDocumentDragOver: projectLifecycle.onDocumentDragOver,
    onDocumentDrop: projectLifecycle.onDocumentDrop,
    onBoot: projectLifecycle.initApp
  });
  return projectLifecycle;
}
