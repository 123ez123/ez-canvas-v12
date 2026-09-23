import { loadProject, resolveCanvasData, saveProject } from "./projectService.js";
import { desktopBridge } from "./desktopBridge.js";
import { assertCanvasProjectSaveAllowed } from "./canvasProjectAccess.js";
import { sanitizeMultiCanvasDataForPersistence } from "../utils/thumbnailPersistence.js";
import { discardStagedProjectPackage, stageProjectPackageFile } from "../../api/projectPackageApi.js";
function getDesktopProjectApi() {
  if (!desktopBridge.project.api && !desktopBridge.isChromeShell) {
    return null;
  }
  return desktopBridge.project;
}
async function clearRecoverySnapshotAfterSave(_0x512a20) {
  if (!_0x512a20 || typeof _0x512a20.clearRecoverySnapshot !== "function") {
    return;
  }
  try {
    await _0x512a20.clearRecoverySnapshot();
  } catch (error_5701dc) {
    console.warn("[desktopProjectService] 清理恢复快照失败:", error_5701dc);
  }
}
function isAutoDefaultRecentProject(_0x3bf018) {
  const _0xf90ce9 = String(_0x3bf018?.filename || "").trim().toLowerCase();
  const _0x3119e6 = String(_0x3bf018?.name || "").trim();
  const _0x3f6cec = String(_0x3bf018?.displayPath || _0x3bf018?.path || "");
  return /\.(?:aicanvas|aicproj|json)$/i.test(_0xf90ce9) && _0xf90ce9.replace(/\.(?:aicanvas|aicproj|json)$/i, "") === "默认画布" && _0x3119e6 === "默认画布" && /(^|[\\/])user[\\/]Canvas Project[\\/]/i.test(_0x3f6cec);
}
export function canUseDesktopProjectApi() {
  const desktopProjectApi = getDesktopProjectApi();
  return !!desktopProjectApi && typeof desktopProjectApi.open === "function" && typeof desktopProjectApi.save === "function" && typeof desktopProjectApi.listRecent === "function" && typeof desktopProjectApi.removeRecent === "function";
}
export function normalizeDesktopProjectOpenResult(_0x109e43) {
  if (!_0x109e43 || _0x109e43.canceled) {
    return _0x109e43 || {
      canceled: true
    };
  }
  return {
    ..._0x109e43,
    multiData: resolveCanvasData(_0x109e43.data || {})
  };
}
export async function openDesktopProject(_0x5bae31 = {}) {
  const desktopProjectApi = getDesktopProjectApi();
  if (!desktopProjectApi || typeof desktopProjectApi.open !== "function") {
    throw new Error("Electron project API is unavailable");
  }
  const _0x371036 = await desktopProjectApi.open({
    recentId: _0x5bae31.recentId || ""
  });
  return normalizeDesktopProjectOpenResult(_0x371036);
}
export async function saveDesktopProject(_0x4cc71f, _0x2dc00c, _0x137e13 = {}) {
  assertCanvasProjectSaveAllowed(_0x2dc00c);
  const _0x20b950 = sanitizeMultiCanvasDataForPersistence(_0x2dc00c || {});
  const desktopProjectApi = getDesktopProjectApi();
  if (desktopProjectApi && typeof desktopProjectApi.save === "function") {
    const _0x543b63 = await desktopProjectApi.save({
      projectName: _0x4cc71f,
      projectId: _0x137e13.projectId || globalThis.window?.currentProjectId || "",
      recentId: _0x137e13.recentId || globalThis.window?._v2CurrentRecentProjectId || "",
      mode: _0x137e13.mode || "save",
      multiData: _0x20b950
    });
    if (_0x543b63?.success) {
      await clearRecoverySnapshotAfterSave(desktopProjectApi);
    }
    return _0x543b63;
  }
  return await saveProject(_0x4cc71f, _0x20b950);
}
export async function exportDesktopProjectPackage(_0x151f6c, _0x13e1d2, _0x247247 = {}) {
  assertCanvasProjectSaveAllowed(_0x13e1d2);
  const _0x4c1248 = sanitizeMultiCanvasDataForPersistence(_0x13e1d2 || {});
  const desktopProjectApi = getDesktopProjectApi();
  if (!desktopProjectApi || typeof desktopProjectApi.exportPackage !== "function") {
    throw new Error("Electron project package export API is unavailable");
  }
  return await desktopProjectApi.exportPackage({
    projectName: _0x151f6c,
    projectId: _0x247247.projectId || globalThis.window?.currentProjectId || "",
    recentId: _0x247247.recentId || globalThis.window?._v2CurrentRecentProjectId || "",
    displayPath: _0x247247.displayPath || globalThis.window?._v2CurrentProjectDisplayPath || "",
    operationId: _0x247247.operationId || "",
    multiData: _0x4c1248
  });
}
export async function exportDesktopWorkspaceProjectPackage({
  projectType: _0x1ea9c8,
  projectId = "",
  projectName = "",
  projectData: _0xc59d78,
  operationId = ""
} = {}) {
  const desktopProjectApi = getDesktopProjectApi();
  if (!desktopProjectApi || typeof desktopProjectApi.exportPackage !== "function") {
    throw new Error("Electron project package export API is unavailable");
  }
  return await desktopProjectApi.exportPackage({
    projectType: _0x1ea9c8,
    projectId: projectId,
    projectName: projectName,
    projectData: _0xc59d78,
    operationId: operationId
  });
}
export async function importDesktopWorkspaceProjectPackage(_0x1be661 = {}) {
  const desktopProjectApi = getDesktopProjectApi();
  if (!desktopProjectApi || typeof desktopProjectApi.importPackage !== "function") {
    throw new Error("Electron project package import API is unavailable");
  }
  let _0x40470d = null;
  try {
    let _0x5cafe1 = String(_0x1be661.path || "").trim();
    if (!_0x5cafe1 && _0x1be661.file) {
      _0x40470d = await stageProjectPackageFile(_0x1be661.file, {
        signal: _0x1be661.signal
      });
      _0x5cafe1 = _0x40470d.path;
    }
    const _0x45f061 = await desktopProjectApi.importPackage({
      path: _0x5cafe1,
      operationId: _0x1be661.operationId || ""
    });
    return _0x45f061;
  } finally {
    if (_0x40470d?.stageId) {
      try {
        await discardStagedProjectPackage(_0x40470d.stageId);
      } catch (error_5bc729) {
        console.warn("[desktopProjectService] 清理暂存项目包失败:", error_5bc729);
      }
    }
  }
}
export async function importDesktopProjectPackage(_0x27dd7b = {}) {
  const _0x5b1d9e = await importDesktopWorkspaceProjectPackage(_0x27dd7b);
  if (_0x5b1d9e?.projectType && _0x5b1d9e.projectType !== "canvas") {
    return _0x5b1d9e;
  }
  return normalizeDesktopProjectOpenResult(_0x5b1d9e);
}
export async function listDesktopRecentProjects() {
  const desktopProjectApi = getDesktopProjectApi();
  if (!desktopProjectApi || typeof desktopProjectApi.listRecent !== "function") {
    return [];
  }
  const _0x1f0727 = await desktopProjectApi.listRecent();
  if (Array.isArray(_0x1f0727)) {
    return _0x1f0727.filter(_0x34f332 => !isAutoDefaultRecentProject(_0x34f332));
  } else {
    return [];
  }
}
export async function removeDesktopRecentProject(_0x21bbd6) {
  const desktopProjectApi = getDesktopProjectApi();
  if (!desktopProjectApi || typeof desktopProjectApi.removeRecent !== "function") {
    return [];
  }
  const _0x40b5c6 = await desktopProjectApi.removeRecent({
    recentId: _0x21bbd6
  });
  if (Array.isArray(_0x40b5c6)) {
    return _0x40b5c6;
  } else {
    return [];
  }
}
export async function loadProjectWithFallback(_0x128abf) {
  return await loadProject(_0x128abf);
}
