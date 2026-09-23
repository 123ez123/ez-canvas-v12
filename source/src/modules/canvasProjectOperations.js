import { loadProjectStrict, resolveCanvasData } from "../services/projectService.js";
import { fetchV2ProjectsFromServer, renameV2ProjectOnServer } from "../../api/projectsV2Api.js";
import { buildUniqueCanvasName, stripCanvasProjectFileExtension } from "../utils/canvasProjectFileNames.js";
import { sanitizeMultiCanvasDataForPersistence } from "../utils/thumbnailPersistence.js";
import { commit as commitHistory } from "./history.js";
import { t } from "../i18n/index.js";
const text = _0x101229 => t("projectDropdown." + _0x101229);
const normalizeName = _0x2b67ef => String(_0x2b67ef || "").replace(/\s+/g, " ").trim();
const lookupName = _0x2c56b4 => normalizeName(stripCanvasProjectFileExtension(_0x2c56b4)).toLowerCase();
export function buildCanvasProjectContext(project = {}, project2 = {}) {
  const _0x2fa419 = String(project.filename || project2.filename || "").trim();
  return {
    projectId: String(project.projectId || project2.projectId || stripCanvasProjectFileExtension(_0x2fa419)).trim(),
    filename: _0x2fa419,
    projectName: String(project.projectName || project2.projectName || stripCanvasProjectFileExtension(_0x2fa419)).trim(),
    recentId: String(project.recentId || project2.recentId || "").trim(),
    displayPath: String(project.displayPath || project2.displayPath || "").trim(),
    lastModified: Number(project.lastModified || project2.lastModified || 0) || 0,
    isTemporary: project.isTemporary === true,
    workspaceProjectScoped: true
  };
}
export function createCanvasProjectOperations({
  getCanvasManager: _0x55242f,
  getActiveProjectContext = () => _0x55242f?.()?.getCanvasProjectContext?.() || {},
  loadProject = loadProjectStrict,
  listProjects = fetchV2ProjectsFromServer,
  renameProject = renameV2ProjectOnServer,
  projectWorkspaceSessions: _0xa80f30,
  renameTemporaryProject = () => false,
  applySourceNames: _0x9bb039,
  commit = commitHistory,
  onProjectHydrated: _0x32c183,
  requestCacheSave: _0x39380c
} = {}) {
  let _0x59c7a8 = Promise.resolve();
  const map = new Map();
  function _0x39eae9(_0x5cb62a) {
    const _0x4584d8 = _0x59c7a8.then(_0x5cb62a);
    _0x59c7a8 = _0x4584d8.catch(() => {});
    return _0x4584d8;
  }
  function _0x307e51() {
    const _0x39083d = _0x55242f?.();
    if (!_0x39083d?.addCanvas || !_0x39083d?.hydrateActiveCanvasSnapshot) {
      throw new Error("CanvasTabManager is unavailable");
    }
    return _0x39083d;
  }
  async function _0x1a2a26(_0x46eba2, _0x366bd, _0x16c7d2) {
    const _activeId = _0x46eba2.getActiveCanvasId?.() || _0x46eba2._activeId;
    if (_0x366bd !== _activeId && (await _0x46eba2.switchTo?.(_0x366bd)) === false) {
      return false;
    }
    _0x46eba2.setCanvasProjectContext?.(_0x366bd, {
      ...(_0x46eba2.getCanvasProjectContext?.(_0x366bd) || {}),
      ..._0x16c7d2
    });
    return {
      activeCanvasId: _0x366bd,
      canvasName: _0x46eba2._canvases?.find(_0x53cece => _0x53cece.id === _0x366bd)?.name || _0x16c7d2.projectName || text("loadedPackageBase"),
      hydratedData: null,
      alreadyOpen: true
    };
  }
  async function _0x4cd379(_0xddfdc2, {
    applySourceNames: _0x197c26 = false
  } = {}) {
    if (!_0xddfdc2 || _0xddfdc2.canceled) {
      return false;
    }
    const _0x498279 = _0x307e51();
    const canvasProjectContext = buildCanvasProjectContext(_0xddfdc2);
    const _0x5d6282 = _0x498279.findCanvasIdByProjectIdentity?.(canvasProjectContext);
    if (_0x5d6282) {
      return _0x1a2a26(_0x498279, _0x5d6282, canvasProjectContext);
    }
    const _0x108956 = sanitizeMultiCanvasDataForPersistence(_0xddfdc2.multiData || resolveCanvasData(_0xddfdc2.data || {}));
    const _0x5812ff = _0x108956?.canvases?.find(_0x347457 => _0x347457?.id === _0x108956.activeCanvasId) || _0x108956?.canvases?.[0];
    if (!_0x5812ff) {
      throw new Error(text("loadFailed"));
    }
    const uniqueCanvasName = buildUniqueCanvasName(_0xddfdc2.projectName || stripCanvasProjectFileExtension(_0xddfdc2.filename) || _0x5812ff.name, _0x498279._canvases || [], {
      fallbackName: text("loadedPackageBase")
    });
    const _0x2d53ef = {
      ..._0x5812ff,
      name: uniqueCanvasName
    };
    if (_0x197c26) {
      _0x9bb039?.(_0x2d53ef);
    }
    if ((await _0x498279.addCanvas()) === false) {
      return false;
    }
    const _activeId = _0x498279.getActiveCanvasId?.() || _0x498279._activeId;
    if (!_activeId) {
      return false;
    }
    _0x498279.renameCanvas?.(_activeId, uniqueCanvasName);
    _0x498279.hydrateActiveCanvasSnapshot(_0x2d53ef);
    _0x498279.setCanvasProjectContext?.(_activeId, {
      ...canvasProjectContext,
      projectName: canvasProjectContext.projectName || uniqueCanvasName
    });
    _0x498279.markCanvasClean?.(_activeId);
    _0x498279.renderTabs?.();
    commit();
    _0x32c183?.({
      activeCanvasId: _activeId,
      projectContext: canvasProjectContext
    });
    _0x39380c?.();
    return {
      activeCanvasId: _activeId,
      canvasName: uniqueCanvasName,
      hydratedData: _0x108956
    };
  }
  function _0x14699d(_0x24accb, _0x6e2ebf, {
    onProgress: _0x590467
  } = {}) {
    const _0x3a626b = String(_0x24accb || "").trim();
    const _0x32af91 = stripCanvasProjectFileExtension(_0x3a626b);
    const _0x3712f1 = JSON.stringify([_0x3a626b, String(_0x6e2ebf || _0x32af91)]);
    if (map.has(_0x3712f1)) {
      return map.get(_0x3712f1);
    }
    const _0x414c59 = _0x39eae9(async () => {
      if (!_0x3a626b) {
        throw new Error(text("loadFailed"));
      }
      await _0x590467?.("reading");
      const _0x5b73a9 = _0x307e51();
      const _0x490851 = {
        projectId: _0x32af91,
        filename: _0x3a626b,
        projectName: _0x6e2ebf || _0x32af91,
        isTemporary: false,
        workspaceProjectScoped: true
      };
      const _0x5e916b = _0x5b73a9.findCanvasIdByProjectIdentity?.(_0x490851);
      if (_0x5e916b) {
        return _0x1a2a26(_0x5b73a9, _0x5e916b, _0x490851);
      }
      let _0x193122;
      try {
        _0x193122 = sanitizeMultiCanvasDataForPersistence(await loadProject(_0x3a626b));
      } catch (error_43dca3) {
        throw new Error(text("loadFailed"), {
          cause: error_43dca3
        });
      }
      if (!_0x193122?.canvases?.length) {
        throw new Error(text("loadFailed"));
      }
      await _0x590467?.("hydrating");
      return _0x4cd379({
        ..._0x490851,
        multiData: _0x193122
      }, {
        applySourceNames: true
      });
    }).finally(() => map.delete(_0x3712f1));
    map.set(_0x3712f1, _0x414c59);
    return _0x414c59;
  }
  function _0x5341c8(_0x3304b5, _0x505389) {
    const _0x5de330 = {
      ..._0x3304b5
    };
    const name = normalizeName(_0x505389);
    return _0x39eae9(async () => {
      if (!name) {
        throw new Error(text("renameFailed"));
      }
      const _0x219304 = await listProjects();
      const _0x9d2f1 = _0x219304.some(_0x626148 => String(_0x626148?.filename || "").trim() !== String(_0x5de330.filename || "").trim() && [_0x626148?.name, _0x626148?.filename].some(_0x53c625 => lookupName(_0x53c625) === lookupName(name)));
      if (_0x9d2f1) {
        throw new Error(text("nameExists"));
      }
      const _0x1b6482 = await renameProject(_0x5de330.filename, name);
      if (!_0x1b6482?.success) {
        throw new Error(text("renameFailed"));
      }
      const _0x3b05c2 = _0x55242f?.();
      const _0x523165 = {
        projectId: stripCanvasProjectFileExtension(_0x5de330.filename),
        filename: _0x5de330.filename,
        projectName: _0x5de330.name || stripCanvasProjectFileExtension(_0x5de330.filename)
      };
      const _0x51980d = _0x3b05c2?.findCanvasIdByProjectIdentity?.(_0x523165);
      const _0x322b5a = String(_0x1b6482.filename || _0x5de330.filename || "").trim();
      if (_0x51980d) {
        _0x3b05c2.setCanvasProjectContext?.(_0x51980d, {
          ...(_0x3b05c2.getCanvasProjectContext?.(_0x51980d) || {}),
          projectId: _0x322b5a ? stripCanvasProjectFileExtension(_0x322b5a) : name,
          filename: _0x322b5a,
          projectName: name,
          recentId: "",
          displayPath: "",
          lastModified: 0,
          isTemporary: false
        });
        _0x3b05c2.renameCanvas?.(_0x51980d, name);
        _0x3b05c2.renderTabs?.();
      }
      await _0xa80f30?.move?.(_0x5de330.filename, _0x1b6482.filename || name, {
        projectName: name
      });
      return {
        ..._0x1b6482,
        name: name,
        filename: _0x322b5a
      };
    });
  }
  function _0xb8f95(_0x1620af) {
    const name = normalizeName(_0x1620af);
    if (!name) {
      return Promise.resolve(false);
    }
    const activeProjectContext = getActiveProjectContext();
    const _0x499ca4 = String(activeProjectContext?.filename || activeProjectContext?.projectId || "").trim();
    if (activeProjectContext?.isTemporary === true || !_0x499ca4) {
      return Promise.resolve(renameTemporaryProject(name));
    }
    return _0x5341c8({
      filename: _0x499ca4,
      name: activeProjectContext.projectName || stripCanvasProjectFileExtension(_0x499ca4)
    }, name).then(_0x24a089 => _0x24a089.name);
  }
  return Object.freeze({
    openProject: _0x14699d,
    appendProject: (_0x350bf0, _0x50b0bc) => _0x39eae9(() => _0x4cd379(_0x350bf0, _0x50b0bc)),
    renameProject: _0x5341c8,
    renameCurrentProject: _0xb8f95
  });
}
