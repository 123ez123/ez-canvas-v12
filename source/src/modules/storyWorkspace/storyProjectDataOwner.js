import { normalizeStoryWorkspaceAssetData } from "./storyAssetAppearances.js";
import { createStoryProjectUiState } from "./storyProjectSession.js";
import { isStoryProjectTaskTokenCurrent, isStoryProjectTaskTokenLive } from "./storyProjectTaskToken.js";
import { createStoryWorkspaceSnapshot } from "./storyWorkspacePersistence.js";
const normalizeText = _0x20e47e => String(_0x20e47e ?? "").trim();
const cloneData = _0xc18daf => JSON.parse(JSON.stringify(_0xc18daf));
const getProjectId = _0x401b6d => normalizeText(_0x401b6d?.project?.id);
const getEntryId = _0x3b63bd => normalizeText(_0x3b63bd?.id || _0x3b63bd?.data?.project?.id);
export function createStoryProjectDataOwner({
  state: _0x23ce50
} = {}) {
  if (!_0x23ce50 || typeof _0x23ce50 !== "object") {
    throw new TypeError("Story project data requires workspace state.");
  }
  const map = new Map();
  function _0x265a37(_0x36b37c) {
    const projectId = getProjectId(_0x36b37c);
    if (!projectId) {
      return false;
    }
    map.set(projectId, _0x36b37c);
    return true;
  }
  function _0x5c957c(_0x16007d) {
    const text = normalizeText(_0x16007d);
    return (_0x23ce50.projects || []).find(_0x38cfa8 => getEntryId(_0x38cfa8) === text) || null;
  }
  function _0x2b69c9(_0x13cf2a) {
    const text = normalizeText(_0x13cf2a);
    if (!text) {
      return null;
    }
    if (text === getProjectId(_0x23ce50.data)) {
      return _0x23ce50.data;
    }
    if (map.has(text)) {
      return map.get(text);
    }
    const _0x42ee84 = _0x5c957c(text);
    if (!_0x42ee84?.data?.project) {
      return null;
    }
    const storyWorkspaceAssetData = normalizeStoryWorkspaceAssetData(cloneData(_0x42ee84.data));
    _0x265a37(storyWorkspaceAssetData);
    return storyWorkspaceAssetData;
  }
  function _0x285441(_0x252f81, {
    isCurrent = _0x252f81 === _0x23ce50.data,
    projectTitleEdited = false
  } = {}) {
    const projectId = getProjectId(_0x252f81);
    if (!projectId) {
      return false;
    }
    _0x265a37(_0x252f81);
    const _0x296cf7 = _0x23ce50.projects ||= [];
    const index = _0x296cf7.findIndex(_0x37deaf => getEntryId(_0x37deaf) === projectId);
    const _0x55eaa4 = index >= 0 ? _0x296cf7[index] : {};
    const _0x150f32 = {
      ..._0x55eaa4,
      id: projectId,
      title: _0x252f81.project.title,
      createdAt: Number(_0x55eaa4.createdAt || 0) || Date.now(),
      updatedAt: Date.now(),
      projectTitleEdited: isCurrent ? _0x23ce50.projectTitleEdited === true : projectTitleEdited === true || _0x55eaa4.projectTitleEdited === true,
      ui: isCurrent && _0x23ce50.view !== "home" ? createStoryProjectUiState(_0x23ce50) : cloneData(_0x55eaa4.ui || (isCurrent ? createStoryProjectUiState(_0x23ce50) : {})),
      data: cloneData(_0x252f81)
    };
    if (index >= 0) {
      _0x296cf7[index] = _0x150f32;
    } else {
      _0x296cf7.unshift(_0x150f32);
    }
    return true;
  }
  function _0xc0a33d() {
    return _0x23ce50.hasCreatedProject === true && _0x285441(_0x23ce50.data);
  }
  function _0xb8b56f(_0x54ec33) {
    return isStoryProjectTaskTokenLive(_0x23ce50, _0x54ec33) && _0x265a37(_0x54ec33.data);
  }
  function _0x295fa4(_0x56050e) {
    if (!isStoryProjectTaskTokenLive(_0x23ce50, _0x56050e)) {
      return false;
    }
    return _0x285441(_0x56050e.data, {
      isCurrent: isStoryProjectTaskTokenCurrent(_0x23ce50, _0x56050e),
      projectTitleEdited: _0x56050e.projectTitleEdited
    });
  }
  function _0x479fb8(_0x130e6c) {
    _0x23ce50.data = _0x130e6c;
    _0x265a37(_0x130e6c);
    return _0x130e6c;
  }
  function _0x315abe(_0x22a091, {
    beforeActivate = () => {}
  } = {}) {
    if (!_0x5c957c(_0x22a091)) {
      return null;
    }
    _0xc0a33d();
    const _0x4d3736 = _0x2b69c9(_0x22a091);
    if (!_0x4d3736) {
      return null;
    }
    beforeActivate();
    _0x479fb8(_0x4d3736);
    return _0x5c957c(_0x22a091);
  }
  function _0x3709e7(_0x2fbca4) {
    const entryId = getEntryId(_0x2fbca4);
    if (!entryId || !_0x2fbca4?.data?.project) {
      return false;
    }
    const _0x3f5ca2 = _0x23ce50.projects ||= [];
    if (_0x5c957c(entryId)) {
      return false;
    }
    _0x265a37(_0x2fbca4.data);
    _0x3f5ca2.unshift({
      ..._0x2fbca4,
      id: entryId,
      data: cloneData(_0x2fbca4.data)
    });
    return true;
  }
  function _0x1095ba(_0x413305) {
    const text = normalizeText(_0x413305);
    const projects = _0x23ce50.projects || [];
    _0x23ce50.projects = projects.filter(_0x16f21e => getEntryId(_0x16f21e) !== text);
    map.delete(text);
    return _0x23ce50.projects.length !== projects.length;
  }
  function _0x3b9e24(_0x4ebcb5, {
    preserveLive = false
  } = {}) {
    if (!preserveLive) {
      map.clear();
    }
    _0x23ce50.projects = (_0x4ebcb5 || []).map(_0x129044 => {
      const entryId = getEntryId(_0x129044);
      const _0x250eb6 = preserveLive ? _0x23ce50.hasCreatedProject && entryId === getProjectId(_0x23ce50.data) ? _0x23ce50.data : map.get(entryId) : null;
      const data = _0x250eb6 || _0x129044.data;
      _0x265a37(data);
      return {
        ..._0x129044,
        data: data ? cloneData(data) : data
      };
    });
  }
  function _0x1a170f() {
    const set = new Set([getProjectId(_0x23ce50.data), ...map.keys(), ...(_0x23ce50.projects || []).map(getEntryId)]);
    return [...set].map(_0x2b69c9).filter(Boolean);
  }
  function _0x407117(_0x2fb569) {
    let _0x1f54f5 = false;
    let _0x4c0393 = false;
    for (const _0x20d4fb of _0x1a170f()) {
      const _0x516c70 = _0x20d4fb === _0x23ce50.data;
      if (!_0x2fb569(_0x20d4fb, {
        isCurrent: _0x516c70
      })) {
        continue;
      }
      if (!_0x516c70 || _0x23ce50.hasCreatedProject) {
        _0x285441(_0x20d4fb, {
          isCurrent: _0x516c70
        });
      }
      _0x1f54f5 = true;
      _0x4c0393 ||= _0x516c70;
    }
    return {
      changed: _0x1f54f5,
      currentProjectChanged: _0x4c0393
    };
  }
  _0x265a37(_0x23ce50.data);
  return Object.freeze({
    activate: _0x315abe,
    addEntry: _0x3709e7,
    applyChanges: _0x407117,
    createSnapshot() {
      _0xc0a33d();
      for (const _0x36c8e3 of _0x23ce50.projects || []) {
        const _0x6787e1 = _0x2b69c9(getEntryId(_0x36c8e3));
        if (!_0x6787e1 || _0x6787e1 === _0x23ce50.data) {
          continue;
        }
        _0x36c8e3.title = _0x6787e1.project.title;
        _0x36c8e3.data = cloneData(_0x6787e1);
      }
      return createStoryWorkspaceSnapshot(_0x23ce50);
    },
    getAllData: _0x1a170f,
    getData: _0x2b69c9,
    getEntry: _0x5c957c,
    registerTaskData: _0xb8b56f,
    releaseData: _0x253a3c => map.delete(normalizeText(_0x253a3c)),
    removeEntry: _0x1095ba,
    replaceCurrent: _0x479fb8,
    restoreEntries: _0x3b9e24,
    syncCurrentEntry: _0xc0a33d,
    syncTaskEntry: _0x295fa4
  });
}
