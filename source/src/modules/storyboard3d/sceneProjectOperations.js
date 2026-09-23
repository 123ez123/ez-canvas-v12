import { cloneStoryboard3DProject, createDefaultStoryboard3DEnvironment } from "./projectModel.js";
import { normalizeStoryboard3DCameraState, replaceStoryboard3DShotCamera } from "./cameraShotSystem.js";
import { remapStoryboard3DAnimationObjectIds } from "./shotAnimation.js";
export const STORYBOARD_3D_ENVIRONMENT_PRESETS = Object.freeze({
  empty: Object.freeze({
    ...createDefaultStoryboard3DEnvironment("empty")
  }),
  outdoor: Object.freeze({
    ...createDefaultStoryboard3DEnvironment("outdoor"),
    groundSize: 200,
    backgroundColor: "#8fb5d9"
  }),
  indoor: Object.freeze({
    ...createDefaultStoryboard3DEnvironment("indoor"),
    groundSize: 50,
    backgroundColor: "#24262b"
  }),
  studio: Object.freeze({
    ...createDefaultStoryboard3DEnvironment("studio"),
    groundSize: 30,
    backgroundColor: "#15161a"
  })
});
function finite(_0x29f65f, _0x56d555 = 0) {
  const _0x429de2 = Number(_0x29f65f);
  if (Number.isFinite(_0x429de2)) {
    return _0x429de2;
  } else {
    return _0x56d555;
  }
}
function clamp(_0x4edfed, _0x2795f4, _0x3e8763) {
  return Math.min(_0x3e8763, Math.max(_0x2795f4, _0x4edfed));
}
function normalizeName(_0x1829d7) {
  return String(_0x1829d7 || "").trim();
}
function resolveNow(_0x360720, _0x5c0c30) {
  return Math.max(0, finite(_0x5c0c30, finite(_0x360720?.updatedAt, 0)));
}
function collectProjectIds(_0x51dd7f) {
  const set = new Set();
  if (_0x51dd7f?.id) {
    set.add(String(_0x51dd7f.id));
  }
  (Array.isArray(_0x51dd7f?.scenes) ? _0x51dd7f.scenes : []).forEach(_0x2bb393 => {
    if (_0x2bb393?.id) {
      set.add(String(_0x2bb393.id));
    }
    (Array.isArray(_0x2bb393?.objects) ? _0x2bb393.objects : []).forEach(_0x5a34db => {
      if (_0x5a34db?.id) {
        set.add(String(_0x5a34db.id));
      }
    });
    (Array.isArray(_0x2bb393?.shots) ? _0x2bb393.shots : []).forEach(_0x36ce8b => {
      if (_0x36ce8b?.id) {
        set.add(String(_0x36ce8b.id));
      }
    });
  });
  return set;
}
function createUniqueId({
  prefix: _0x4837c7,
  sourceId: _0x199bbf,
  usedIds: _0x5a7d68,
  idFactory: _0x47c38
}) {
  if (typeof _0x47c38 === "function") {
    let _0x4cd28c = 0;
    while (_0x4cd28c < 1000) {
      const name = normalizeName(_0x47c38(_0x4837c7));
      if (name && !_0x5a7d68.has(name)) {
        _0x5a7d68.add(name);
        return name;
      }
      _0x4cd28c += 1;
    }
    throw new Error("Unable to create a unique " + _0x4837c7 + " id");
  }
  const _0x531c7a = (normalizeName(_0x199bbf) || _0x4837c7) + "-copy";
  let _0x19a9e9 = _0x531c7a;
  let _0xe01c2 = 2;
  while (_0x5a7d68.has(_0x19a9e9)) {
    _0x19a9e9 = _0x531c7a + "-" + _0xe01c2;
    _0xe01c2 += 1;
  }
  _0x5a7d68.add(_0x19a9e9);
  return _0x19a9e9;
}
function cloneSceneWithNewIds(_0x5f0a1e, {
  usedIds: _0x2c16eb,
  idFactory: _0x2f7159,
  name: _0x1ffeba,
  now: _0x1c1485,
  identityMap: _0x3cde5f
} = {}) {
  const _0x1ffa13 = cloneStoryboard3DProject(_0x5f0a1e);
  const _0x7324ca = String(_0x1ffa13.id || "scene");
  const uniqueId = createUniqueId({
    prefix: "scene",
    sourceId: _0x7324ca,
    usedIds: _0x2c16eb,
    idFactory: _0x2f7159
  });
  const map = new Map();
  const map2 = new Map();
  _0x1ffa13.id = uniqueId;
  _0x1ffa13.name = normalizeName(_0x1ffeba) || (_0x1ffa13.name || "Scene") + " Copy";
  _0x1ffa13.objects = (Array.isArray(_0x1ffa13.objects) ? _0x1ffa13.objects : []).map(_0x5ee26c => {
    const _0x11e5be = String(_0x5ee26c.id || _0x5ee26c.type || "object");
    const uniqueId2 = createUniqueId({
      prefix: _0x5ee26c.type || "object",
      sourceId: _0x11e5be,
      usedIds: _0x2c16eb,
      idFactory: _0x2f7159
    });
    map.set(_0x11e5be, uniqueId2);
    return {
      ..._0x5ee26c,
      id: uniqueId2
    };
  });
  _0x1ffa13.objects = _0x1ffa13.objects.map(_0x4f18cf => ({
    ..._0x4f18cf,
    ...(_0x4f18cf.parentId && map.has(String(_0x4f18cf.parentId)) ? {
      parentId: map.get(String(_0x4f18cf.parentId))
    } : {}),
    ...(Array.isArray(_0x4f18cf.attachmentIds) ? {
      attachmentIds: _0x4f18cf.attachmentIds.map(_0x18784b => map.get(String(_0x18784b)) || String(_0x18784b))
    } : {})
  }));
  _0x1ffa13.shots = (Array.isArray(_0x1ffa13.shots) ? _0x1ffa13.shots : []).map((_0x59db8b, _0x64ac91) => {
    const _0x253acd = String(_0x59db8b.id || "shot-" + (_0x64ac91 + 1));
    const uniqueId2 = createUniqueId({
      prefix: "shot",
      sourceId: _0x253acd,
      usedIds: _0x2c16eb,
      idFactory: _0x2f7159
    });
    map2.set(_0x253acd, uniqueId2);
    return {
      ..._0x59db8b,
      id: uniqueId2,
      sceneId: uniqueId,
      ...(_0x59db8b.animation ? {
        animation: remapStoryboard3DAnimationObjectIds(_0x59db8b.animation, map)
      } : {}),
      ...(_0x59db8b.cameraId ? {
        cameraId: map.get(String(_0x59db8b.cameraId)) || String(_0x59db8b.cameraId)
      } : {}),
      order: _0x64ac91,
      createdAt: _0x1c1485,
      updatedAt: _0x1c1485
    };
  });
  _0x1ffa13.activeShotId = map2.get(String(_0x1ffa13.activeShotId || "")) || _0x1ffa13.shots[0]?.id || "";
  const map3 = new Map([[_0x7324ca, uniqueId], ...map, ...map2]);
  if (_0x1ffa13.generatedLayers) {
    _0x1ffa13.generatedLayers = remapDirectorIdentities(_0x1ffa13.generatedLayers, map3);
  }
  if (_0x1ffa13.directorSettings) {
    _0x1ffa13.directorSettings = remapDirectorIdentities(_0x1ffa13.directorSettings, map3);
  }
  if (_0x3cde5f) {
    for (const [_0x1034b2, _0x88db2b] of map3) {
      _0x3cde5f.set(_0x1034b2, _0x88db2b);
    }
  }
  return _0x1ffa13;
}
function remapDirectorIdentities(_0x30974b, _0x3543e5) {
  if (typeof _0x30974b === "string") {
    return _0x3543e5.get(_0x30974b) || _0x30974b;
  }
  if (Array.isArray(_0x30974b)) {
    return _0x30974b.map(_0x227f45 => remapDirectorIdentities(_0x227f45, _0x3543e5));
  }
  if (_0x30974b && typeof _0x30974b === "object") {
    return Object.fromEntries(Object.entries(_0x30974b).map(([_0x5e07c6, _0x237450]) => [_0x3543e5.get(_0x5e07c6) || _0x5e07c6, remapDirectorIdentities(_0x237450, _0x3543e5)]));
  }
  return _0x30974b;
}
function updateProject(_0x1bf64b, _0x44cf62, _0xa2eb0f) {
  const _0x147d9b = cloneStoryboard3DProject(_0x1bf64b);
  const _0xe59d27 = _0x44cf62(_0x147d9b) !== false;
  if (_0xe59d27) {
    _0x147d9b.updatedAt = resolveNow(_0x1bf64b, _0xa2eb0f);
  }
  return _0x147d9b;
}
function findScene(_0x189cef, _0x32b82) {
  return (Array.isArray(_0x189cef?.scenes) ? _0x189cef.scenes : []).find(_0x16cb1f => _0x16cb1f.id === _0x32b82);
}
function findShot(_0x47974f, _0x490276) {
  return (Array.isArray(_0x47974f?.shots) ? _0x47974f.shots : []).find(_0x38a740 => _0x38a740.id === _0x490276);
}
function stableCameraSignature(_0x22cda8) {
  const storyboard3DCameraState = normalizeStoryboard3DCameraState(_0x22cda8);
  return JSON.stringify([storyboard3DCameraState.position, storyboard3DCameraState.target, storyboard3DCameraState.focalLength, storyboard3DCameraState.near, storyboard3DCameraState.far, storyboard3DCameraState.aspectRatio]);
}
export function saveStoryboard3DProjectAsCopy(_0x33bbea, {
  id: _0x2381dc,
  name: _0x2286a1,
  now: _0x16fc11,
  idFactory: _0x445277
} = {}) {
  const _0x2d2124 = cloneStoryboard3DProject(_0x33bbea);
  const now = resolveNow(_0x2d2124, _0x16fc11);
  const projectIds = collectProjectIds(_0x2d2124);
  const _0x40cf2 = String(_0x2d2124.id || "project");
  const name = normalizeName(_0x2381dc) || createUniqueId({
    prefix: "project",
    sourceId: _0x40cf2,
    usedIds: projectIds,
    idFactory: _0x445277
  });
  const map = new Map();
  const map2 = new Map([[_0x40cf2, name]]);
  const _0xf9d4b8 = (Array.isArray(_0x2d2124.scenes) ? _0x2d2124.scenes : []).map(_0x1b70bf => {
    const _0x30ac5a = cloneSceneWithNewIds(_0x1b70bf, {
      usedIds: projectIds,
      idFactory: _0x445277,
      name: _0x1b70bf.name,
      now: now,
      identityMap: map2
    });
    map.set(String(_0x1b70bf.id), _0x30ac5a.id);
    return _0x30ac5a;
  });
  return {
    ..._0x2d2124,
    id: name,
    name: normalizeName(_0x2286a1) || (_0x2d2124.name || "3D Storyboard") + " Copy",
    scenes: _0xf9d4b8,
    ...(_0x2d2124.recycleBin ? {
      recycleBin: remapDirectorIdentities(_0x2d2124.recycleBin, map2)
    } : {}),
    ...(_0x2d2124.generationJobs ? {
      generationJobs: remapDirectorIdentities(_0x2d2124.generationJobs, map2).map(response_6c530f => response_6c530f.status === "running" ? {
        ...response_6c530f,
        status: "failed",
        message: "此任务运行于原项目，副本不重复提交。"
      } : response_6c530f)
    } : {}),
    activeSceneId: map.get(String(_0x2d2124.activeSceneId || "")) || _0xf9d4b8[0]?.id || "",
    createdAt: now,
    updatedAt: now
  };
}
export function renameStoryboard3DScene(_0x37b575, _0x6ce88e, _0xb2e97e, {
  now: _0x432db8
} = {}) {
  const name = normalizeName(_0xb2e97e);
  return updateProject(_0x37b575, _0x263158 => {
    const scene = findScene(_0x263158, _0x6ce88e);
    if (!scene || !name || scene.name === name) {
      return false;
    }
    scene.name = name;
    return true;
  }, _0x432db8);
}
export function duplicateStoryboard3DScene(_0x1d234d, _0x4ac27e, {
  name: _0x202064,
  now: _0xd97711,
  idFactory: _0x22bf0a
} = {}) {
  const now = resolveNow(_0x1d234d, _0xd97711);
  const projectIds = collectProjectIds(_0x1d234d);
  return updateProject(_0x1d234d, _0x2b968d => {
    const index = _0x2b968d.scenes.findIndex(_0x26a1a8 => _0x26a1a8.id === _0x4ac27e);
    if (index < 0) {
      return false;
    }
    const _0x4ab01e = cloneSceneWithNewIds(_0x2b968d.scenes[index], {
      usedIds: projectIds,
      idFactory: _0x22bf0a,
      name: _0x202064,
      now: now
    });
    _0x2b968d.scenes.splice(index + 1, 0, _0x4ab01e);
    _0x2b968d.activeSceneId = _0x4ab01e.id;
    return true;
  }, now);
}
export function deleteStoryboard3DScene(_0x4d7f87, _0x474682, {
  now: _0x54342b
} = {}) {
  return updateProject(_0x4d7f87, _0xd67db8 => {
    if (!Array.isArray(_0xd67db8.scenes) || _0xd67db8.scenes.length <= 1) {
      return false;
    }
    const index = _0xd67db8.scenes.findIndex(_0x117960 => _0x117960.id === _0x474682);
    if (index < 0) {
      return false;
    }
    _0xd67db8.scenes.splice(index, 1);
    if (_0xd67db8.activeSceneId === _0x474682) {
      _0xd67db8.activeSceneId = _0xd67db8.scenes[Math.min(index, _0xd67db8.scenes.length - 1)].id;
    }
    return true;
  }, _0x54342b);
}
export function reorderStoryboard3DScene(_0x51b28f, _0x24eece, _0x2e83e5, {
  now: _0x6175a8
} = {}) {
  return updateProject(_0x51b28f, _0x7a0a9a => {
    const index = _0x7a0a9a.scenes.findIndex(_0x7bf4b4 => _0x7bf4b4.id === _0x24eece);
    if (index < 0) {
      return false;
    }
    const _0x502082 = clamp(Math.round(finite(_0x2e83e5, index)), 0, _0x7a0a9a.scenes.length - 1);
    if (_0x502082 === index) {
      return false;
    }
    const [_0x434bb5] = _0x7a0a9a.scenes.splice(index, 1);
    _0x7a0a9a.scenes.splice(_0x502082, 0, _0x434bb5);
    return true;
  }, _0x6175a8);
}
export function applyStoryboard3DEnvironmentPreset(_0xda32e8, _0x42c2d4, _0x4195de, {
  overrides = {},
  now: _0x2f6360
} = {}) {
  const _0x2dab83 = STORYBOARD_3D_ENVIRONMENT_PRESETS[_0x4195de];
  if (!_0x2dab83) {
    throw new Error("Unsupported 3D environment preset: " + _0x4195de);
  }
  return updateProject(_0xda32e8, _0xb438f9 => {
    const scene = findScene(_0xb438f9, _0x42c2d4);
    if (!scene) {
      return false;
    }
    scene.environment = {
      ...cloneStoryboard3DProject(_0x2dab83),
      ...(overrides && typeof overrides === "object" ? overrides : {}),
      type: _0x2dab83.type,
      groundSize: Math.max(1, finite(overrides?.groundSize, _0x2dab83.groundSize)),
      showGrid: overrides?.showGrid !== false,
      showOutline: overrides?.showOutline !== false,
      enableShadows: overrides?.enableShadows !== false
    };
    if (!normalizeName(scene.environment.backgroundColor)) {
      delete scene.environment.backgroundColor;
    }
    return true;
  }, _0x2f6360);
}
export function replaceStoryboard3DShotFromCurrentView(_0x20007f, {
  sceneId: _0x148348,
  shotId: _0x19f662,
  camera: _0xc64851,
  subjectBounds: _0x1b5a94,
  subjectForward: _0x4fa1ba,
  compositionHint: _0x41a264,
  now: _0x1e4409
} = {}) {
  const now = resolveNow(_0x20007f, _0x1e4409);
  return updateProject(_0x20007f, _0x44dd98 => {
    const index = _0x44dd98.scenes.findIndex(_0x1b4bf5 => _0x1b4bf5.id === _0x148348);
    if (index < 0 || !findShot(_0x44dd98.scenes[index], _0x19f662)) {
      return false;
    }
    const _0x5e750d = replaceStoryboard3DShotCamera(_0x44dd98.scenes[index], _0x19f662, _0xc64851, {
      subjectBounds: _0x1b5a94,
      subjectForward: _0x4fa1ba,
      compositionHint: _0x41a264,
      now: now
    });
    const shot = findShot(_0x5e750d, _0x19f662);
    if (shot) {
      delete shot.thumbnailUrl;
    }
    _0x44dd98.scenes[index] = _0x5e750d;
    return true;
  }, now);
}
export function createStoryboard3DShotThumbnailToken(_0x5d7202, _0x2b4cf7) {
  if (!_0x5d7202 || !_0x2b4cf7?.id || !_0x2b4cf7?.camera) {
    throw new Error("A scene id and persisted shot camera are required");
  }
  return {
    kind: "storyboard3d-shot-thumbnail-token",
    version: 1,
    sceneId: String(_0x5d7202),
    shotId: String(_0x2b4cf7.id),
    cameraSignature: stableCameraSignature(_0x2b4cf7.camera),
    shotUpdatedAt: Math.max(0, finite(_0x2b4cf7.updatedAt, 0))
  };
}
export function applyStoryboard3DShotThumbnail(_0x37b742, _0x15aa35, _0x41fcac, {
  now: _0x59717b
} = {}) {
  const _0x22b109 = cloneStoryboard3DProject(_0x37b742);
  if (_0x15aa35?.kind !== "storyboard3d-shot-thumbnail-token" || _0x15aa35?.version !== 1) {
    return {
      project: _0x22b109,
      applied: false,
      reason: "invalid-token"
    };
  }
  const scene = findScene(_0x22b109, _0x15aa35.sceneId);
  const shot = findShot(scene, _0x15aa35.shotId);
  if (!shot) {
    return {
      project: _0x22b109,
      applied: false,
      reason: "shot-not-found"
    };
  }
  if (stableCameraSignature(shot.camera) !== _0x15aa35.cameraSignature || Math.max(0, finite(shot.updatedAt, 0)) !== _0x15aa35.shotUpdatedAt) {
    return {
      project: _0x22b109,
      applied: false,
      reason: "stale-token"
    };
  }
  const name = normalizeName(_0x41fcac);
  if (!name) {
    return {
      project: _0x22b109,
      applied: false,
      reason: "invalid-thumbnail"
    };
  }
  shot.thumbnailUrl = name;
  shot.updatedAt = resolveNow(_0x37b742, _0x59717b);
  _0x22b109.updatedAt = shot.updatedAt;
  return {
    project: _0x22b109,
    applied: true,
    reason: "applied"
  };
}
