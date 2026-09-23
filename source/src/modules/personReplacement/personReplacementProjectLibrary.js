export const PERSON_REPLACEMENT_LIBRARY_SCHEMA_VERSION = 2;
function normalizeText(_0x1b34eb) {
  return String(_0x1b34eb ?? "").trim();
}
function cloneJson(_0x4c2eff) {
  if (!_0x4c2eff || typeof _0x4c2eff !== "object") {
    return _0x4c2eff;
  }
  return JSON.parse(JSON.stringify(_0x4c2eff));
}
const RUNTIME_PROJECT_FIELDS = new Set(["libraryProjects", "libraryAssets", "sourcePreviewRefs"]);
function stripRuntimeProjectFields(_0x2505f7) {
  if (!_0x2505f7 || typeof _0x2505f7 !== "object" || Array.isArray(_0x2505f7)) {
    return _0x2505f7;
  }
  return Object.fromEntries(Object.entries(_0x2505f7).filter(([_0x219e68]) => !RUNTIME_PROJECT_FIELDS.has(_0x219e68)));
}
function getProjectId(_0x47c80f) {
  return normalizeText(_0x47c80f?.id || _0x47c80f?.project?.id);
}
function getProjectUpdatedTime(_0x21d185) {
  const updatedAt = _0x21d185?.updatedAt || _0x21d185?.project?.updatedAt;
  const _0x32c944 = Date.parse(updatedAt || "");
  if (Number.isFinite(_0x32c944)) {
    return _0x32c944;
  } else {
    return 0;
  }
}
function normalizeProjectEntry(_0x1acc7f) {
  if (!_0x1acc7f || typeof _0x1acc7f !== "object" || Array.isArray(_0x1acc7f)) {
    return null;
  }
  const projectId = getProjectId(_0x1acc7f);
  if (!projectId) {
    return null;
  }
  return {
    ...cloneJson(stripRuntimeProjectFields(_0x1acc7f)),
    id: projectId
  };
}
function collectPersistedProjects(_0x345c59) {
  if (!_0x345c59 || typeof _0x345c59 !== "object") {
    return [];
  }
  if (Array.isArray(_0x345c59.projects)) {
    return _0x345c59.projects;
  }
  const project = _0x345c59.project || _0x345c59.currentProject || _0x345c59.data;
  if (project && typeof project === "object") {
    return [project];
  }
  if (getProjectId(_0x345c59)) {
    return [_0x345c59];
  } else {
    return [];
  }
}
export function normalizePersonReplacementProjectLibrary(_0x4d34d6 = {}) {
  const map = new Map();
  collectPersistedProjects(_0x4d34d6).forEach(_0xca8123 => {
    const projectEntry = normalizeProjectEntry(_0xca8123);
    if (!projectEntry) {
      return;
    }
    const _0xd66cb = map.get(projectEntry.id);
    if (!_0xd66cb || getProjectUpdatedTime(projectEntry) >= getProjectUpdatedTime(_0xd66cb)) {
      map.set(projectEntry.id, projectEntry);
    }
  });
  const _0x384e2d = [...map.values()].sort((_0x37c6ca, _0x2bdbb2) => getProjectUpdatedTime(_0x2bdbb2) - getProjectUpdatedTime(_0x37c6ca));
  const text = normalizeText(_0x4d34d6?.currentProjectId || _0x4d34d6?.project?.id || _0x4d34d6?.currentProject?.id);
  const _0x24a11a = _0x384e2d.some(_0x4916e8 => _0x4916e8.id === text) ? text : _0x384e2d[0]?.id || "";
  return {
    schemaVersion: PERSON_REPLACEMENT_LIBRARY_SCHEMA_VERSION,
    currentProjectId: _0x24a11a,
    projects: _0x384e2d
  };
}
export function upsertPersonReplacementProject(_0x4bcb36, _0x5a3254) {
  const personReplacementProjectLibrary = normalizePersonReplacementProjectLibrary(_0x4bcb36);
  const projectEntry = normalizeProjectEntry(_0x5a3254);
  if (!projectEntry) {
    return personReplacementProjectLibrary;
  }
  return {
    ...personReplacementProjectLibrary,
    currentProjectId: projectEntry.id,
    projects: [projectEntry, ...personReplacementProjectLibrary.projects.filter(_0x3be471 => _0x3be471.id !== projectEntry.id)].sort((_0x4f0dff, _0x24c305) => getProjectUpdatedTime(_0x24c305) - getProjectUpdatedTime(_0x4f0dff))
  };
}
export function removePersonReplacementProject(_0x185efa, _0x45e484) {
  const personReplacementProjectLibrary = normalizePersonReplacementProjectLibrary(_0x185efa);
  const text = normalizeText(_0x45e484);
  const _0x4366c6 = personReplacementProjectLibrary.projects.filter(_0x3a1a90 => _0x3a1a90.id !== text);
  return {
    ...personReplacementProjectLibrary,
    currentProjectId: personReplacementProjectLibrary.currentProjectId === text ? _0x4366c6[0]?.id || "" : personReplacementProjectLibrary.currentProjectId,
    projects: _0x4366c6
  };
}
