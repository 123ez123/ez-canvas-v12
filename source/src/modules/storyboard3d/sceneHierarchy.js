import { cloneStoryboard3DProject, createDefaultStoryboard3DTransform } from "./projectModel.js";
function normalizeId(_0x2d29f4) {
  return String(_0x2d29f4 || "").trim();
}
function normalizeName(_0x1e02e8) {
  return String(_0x1e02e8 || "").trim();
}
function finite(_0x2a635e, _0x4c400 = 0) {
  const _0x36769d = Number(_0x2a635e);
  if (Number.isFinite(_0x36769d)) {
    return _0x36769d;
  } else {
    return _0x4c400;
  }
}
function normalizeVector3(_0x3c86fe, _0x41f99d) {
  const _0x5e699d = Array.isArray(_0x3c86fe) ? _0x3c86fe : [];
  return [finite(_0x5e699d[0], _0x41f99d[0]), finite(_0x5e699d[1], _0x41f99d[1]), finite(_0x5e699d[2], _0x41f99d[2])];
}
function normalizeTransform(_0x4500e7) {
  return {
    position: normalizeVector3(_0x4500e7?.position, [0, 0, 0]),
    rotation: normalizeVector3(_0x4500e7?.rotation, [0, 0, 0]),
    scale: normalizeVector3(_0x4500e7?.scale, [1, 1, 1]).map(_0x3cd085 => Math.max(0.001, _0x3cd085))
  };
}
function cloneScene(_0x324d6e) {
  return cloneStoryboard3DProject(_0x324d6e);
}
function objectMap(_0x1377f0) {
  return new Map((Array.isArray(_0x1377f0?.objects) ? _0x1377f0.objects : []).map(_0x1e1997 => [normalizeId(_0x1e1997?.id), _0x1e1997]));
}
function requireObject(_0x2d7383, _0x2ff422) {
  const _0x25fac9 = objectMap(_0x2d7383).get(normalizeId(_0x2ff422));
  if (!_0x25fac9) {
    throw new Error("Storyboard object does not exist: " + _0x2ff422);
  }
  return _0x25fac9;
}
function requireGroup(_0x4c749e, _0x722e9e) {
  const _0x5ed655 = requireObject(_0x4c749e, _0x722e9e);
  if (_0x5ed655.type !== "group") {
    throw new Error("Storyboard parent must be a group: " + _0x722e9e);
  }
  return _0x5ed655;
}
function createGroupId(_0x1d8619, _0x119648) {
  const set = new Set((_0x1d8619.objects || []).map(_0x226277 => normalizeId(_0x226277.id)));
  if (typeof _0x119648 === "function") {
    for (let _0x218c0e = 0; _0x218c0e < 1000; _0x218c0e += 1) {
      const id = normalizeId(_0x119648("group"));
      if (id && !set.has(id)) {
        return id;
      }
    }
    throw new Error("Unable to create a unique storyboard group id");
  }
  let _0x35fdfa = 1;
  let _0x191635 = "group-" + _0x35fdfa;
  while (set.has(_0x191635)) {
    _0x35fdfa += 1;
    _0x191635 = "group-" + _0x35fdfa;
  }
  return _0x191635;
}
function assertValidHierarchy(_0x5d90a2) {
  const response_1272de = validateStoryboard3DSceneHierarchy(_0x5d90a2);
  if (!response_1272de.ok) {
    const error = new Error(response_1272de.errors.map(_0x5f541e => _0x5f541e.message).join(" "));
    error.code = "STORYBOARD_3D_HIERARCHY_INVALID";
    error.details = response_1272de;
    throw error;
  }
  return _0x5d90a2;
}
function assignParent(_0x38f200, _0x43d3f6) {
  const id = normalizeId(_0x43d3f6);
  if (id) {
    _0x38f200.parentId = id;
  } else {
    delete _0x38f200.parentId;
  }
}
function collectDescendantIds(_0x11060d, _0x54bcc6) {
  const map = new Map();
  (_0x11060d.objects || []).forEach(_0x10a6b6 => {
    const id = normalizeId(_0x10a6b6.parentId);
    if (!id) {
      return;
    }
    if (!map.has(id)) {
      map.set(id, []);
    }
    map.get(id).push(normalizeId(_0x10a6b6.id));
  });
  const set = new Set();
  const _0x3dcaf1 = [...(map.get(normalizeId(_0x54bcc6)) || [])];
  while (_0x3dcaf1.length > 0) {
    const _0x1f27aa = _0x3dcaf1.pop();
    if (!_0x1f27aa || set.has(_0x1f27aa)) {
      continue;
    }
    set.add(_0x1f27aa);
    _0x3dcaf1.push(...(map.get(_0x1f27aa) || []));
  }
  return set;
}
export function validateStoryboard3DSceneHierarchy(_0x10fa02) {
  const _0x48ce4a = [];
  const _0x73163a = Array.isArray(_0x10fa02?.objects) ? _0x10fa02.objects : [];
  const map = new Map();
  _0x73163a.forEach((_0xeaa785, _0x5c5337) => {
    const id = normalizeId(_0xeaa785?.id);
    if (!id) {
      _0x48ce4a.push({
        code: "HIERARCHY_OBJECT_ID_REQUIRED",
        objectId: "",
        message: "Scene object at index " + _0x5c5337 + " has no id."
      });
      return;
    }
    if (map.has(id)) {
      _0x48ce4a.push({
        code: "HIERARCHY_DUPLICATE_OBJECT_ID",
        objectId: id,
        message: "Duplicate storyboard object id: " + id + "."
      });
      return;
    }
    map.set(id, _0xeaa785);
  });
  map.forEach((_0x115432, _0x1fc928) => {
    const id = normalizeId(_0x115432.parentId);
    if (!id) {
      return;
    }
    if (id === _0x1fc928) {
      _0x48ce4a.push({
        code: "HIERARCHY_SELF_PARENT",
        objectId: _0x1fc928,
        parentId: id,
        message: "Storyboard object cannot parent itself: " + _0x1fc928 + "."
      });
      return;
    }
    const _0x3c97e2 = map.get(id);
    if (!_0x3c97e2) {
      _0x48ce4a.push({
        code: "HIERARCHY_PARENT_NOT_FOUND",
        objectId: _0x1fc928,
        parentId: id,
        message: "Storyboard parent does not exist: " + id + "."
      });
      return;
    }
    if (_0x3c97e2.type !== "group") {
      _0x48ce4a.push({
        code: "HIERARCHY_PARENT_NOT_GROUP",
        objectId: _0x1fc928,
        parentId: id,
        message: "Storyboard parent must be a group: " + id + "."
      });
    }
  });
  const map2 = new Map();
  function _0x47b9c0(_0x2080fc, _0x1239b1 = []) {
    const _0x2865cf = map2.get(_0x2080fc);
    if (_0x2865cf === "visited") {
      return;
    }
    if (_0x2865cf === "visiting") {
      const _0x59ee57 = _0x1239b1.indexOf(_0x2080fc);
      const _0x390692 = [..._0x1239b1.slice(Math.max(0, _0x59ee57)), _0x2080fc];
      _0x48ce4a.push({
        code: "HIERARCHY_CYCLE",
        objectId: _0x2080fc,
        cycle: _0x390692,
        message: "Storyboard hierarchy contains a cycle: " + _0x390692.join(" -> ") + "."
      });
      return;
    }
    map2.set(_0x2080fc, "visiting");
    const id = normalizeId(map.get(_0x2080fc)?.parentId);
    if (id && map.has(id)) {
      _0x47b9c0(id, [..._0x1239b1, _0x2080fc]);
    }
    map2.set(_0x2080fc, "visited");
  }
  map.forEach((_0x6f7290, _0x294e62) => _0x47b9c0(_0x294e62));
  return {
    ok: _0x48ce4a.length === 0,
    errors: _0x48ce4a,
    objectCount: _0x73163a.length,
    groupCount: _0x73163a.filter(_0x31d8a3 => _0x31d8a3?.type === "group").length
  };
}
export function createStoryboard3DSceneGroup(_0x3ab949, {
  id: _0x4a5216,
  name = "Group",
  transform = createDefaultStoryboard3DTransform(),
  parentId: _0x54c48c,
  childIds = [],
  idFactory: _0xa77f4
} = {}) {
  const _0x179c57 = cloneScene(_0x3ab949);
  const id = normalizeId(_0x4a5216);
  if (id && objectMap(_0x179c57).has(id)) {
    throw new Error("Storyboard object id already exists: " + id);
  }
  if (_0x54c48c) {
    requireGroup(_0x179c57, _0x54c48c);
  }
  const groupId = id || createGroupId(_0x179c57, _0xa77f4);
  _0x179c57.objects = Array.isArray(_0x179c57.objects) ? _0x179c57.objects : [];
  _0x179c57.objects.push({
    id: groupId,
    type: "group",
    name: normalizeName(name) || "Group",
    visible: true,
    locked: false,
    transform: normalizeTransform(transform),
    ...(normalizeId(_0x54c48c) ? {
      parentId: normalizeId(_0x54c48c)
    } : {})
  });
  const _0x2204f9 = [...new Set(childIds.map(normalizeId).filter(Boolean))];
  _0x2204f9.forEach(_0xdb3067 => {
    const _0x3baa74 = requireObject(_0x179c57, _0xdb3067);
    assignParent(_0x3baa74, groupId);
  });
  return assertValidHierarchy(_0x179c57);
}
export function setStoryboard3DObjectParent(_0x2e643e, _0x11fc02, _0x47175b = null) {
  const _0x160439 = cloneScene(_0x2e643e);
  const _0x39cd6a = requireObject(_0x160439, _0x11fc02);
  if (_0x47175b) {
    requireGroup(_0x160439, _0x47175b);
  }
  assignParent(_0x39cd6a, _0x47175b);
  return assertValidHierarchy(_0x160439);
}
export function addStoryboard3DObjectsToGroup(_0x1f28c3, _0x4c499a, _0x427092) {
  const _0x2ef135 = cloneScene(_0x1f28c3);
  requireGroup(_0x2ef135, _0x427092);
  const _0x34093f = [...new Set((Array.isArray(_0x4c499a) ? _0x4c499a : []).map(normalizeId).filter(Boolean))];
  _0x34093f.forEach(_0x5e31d3 => {
    const _0x4147e6 = requireObject(_0x2ef135, _0x5e31d3);
    assignParent(_0x4147e6, _0x427092);
  });
  return assertValidHierarchy(_0x2ef135);
}
export function groupStoryboard3DSceneObjects(_0x40d4b6, _0x16e915, _0x4d7ec0 = {}) {
  return createStoryboard3DSceneGroup(_0x40d4b6, {
    ..._0x4d7ec0,
    childIds: Array.isArray(_0x16e915) ? _0x16e915 : []
  });
}
export function renameStoryboard3DSceneGroup(_0x447c63, _0x8e0579, _0x5b94de) {
  const _0x3686b8 = cloneScene(_0x447c63);
  const _0x373186 = requireGroup(_0x3686b8, _0x8e0579);
  const name = normalizeName(_0x5b94de);
  if (name) {
    _0x373186.name = name;
  }
  return _0x3686b8;
}
export function ungroupStoryboard3DSceneGroup(_0x4e0066, _0x5c7f9b) {
  return deleteStoryboard3DSceneGroup(_0x4e0066, _0x5c7f9b, {
    deleteChildren: false
  });
}
export function deleteStoryboard3DSceneGroup(_0x188e6a, _0x427cdc, {
  deleteChildren = false
} = {}) {
  const _0x591d6e = cloneScene(_0x188e6a);
  const _0x460028 = requireGroup(_0x591d6e, _0x427cdc);
  const id = normalizeId(_0x427cdc);
  const id2 = normalizeId(_0x460028.parentId);
  if (deleteChildren) {
    const descendantIds = collectDescendantIds(_0x591d6e, id);
    descendantIds.add(id);
    _0x591d6e.objects = _0x591d6e.objects.filter(_0xb58a2 => !descendantIds.has(normalizeId(_0xb58a2.id)));
  } else {
    _0x591d6e.objects.forEach(_0x3fab59 => {
      if (normalizeId(_0x3fab59.parentId) === id) {
        assignParent(_0x3fab59, id2);
      }
    });
    _0x591d6e.objects = _0x591d6e.objects.filter(_0xdad431 => normalizeId(_0xdad431.id) !== id);
  }
  return assertValidHierarchy(_0x591d6e);
}
export function applyStoryboard3DHierarchyOperation(_0x8181fe, _0x50d973, _0xed4d7f, {
  now: _0x3929fe,
  idFactory: _0x3056f6
} = {}) {
  const _0x38cf08 = cloneStoryboard3DProject(_0x8181fe);
  const index = (Array.isArray(_0x38cf08.scenes) ? _0x38cf08.scenes : []).findIndex(_0x3224a6 => _0x3224a6.id === _0x50d973);
  if (index < 0) {
    throw new Error("Storyboard scene does not exist: " + _0x50d973);
  }
  const id = normalizeId(_0xed4d7f?.type);
  const _0x191421 = _0xed4d7f?.args && typeof _0xed4d7f.args === "object" ? _0xed4d7f.args : {};
  const _0x5e7947 = _0x38cf08.scenes[index];
  if (id === "create-group") {
    _0x38cf08.scenes[index] = createStoryboard3DSceneGroup(_0x5e7947, {
      ..._0x191421,
      idFactory: _0x3056f6
    });
  } else if (id === "group-objects") {
    _0x38cf08.scenes[index] = groupStoryboard3DSceneObjects(_0x5e7947, _0x191421.objectIds, {
      ..._0x191421,
      idFactory: _0x3056f6
    });
  } else if (id === "add-to-group") {
    _0x38cf08.scenes[index] = addStoryboard3DObjectsToGroup(_0x5e7947, _0x191421.objectIds, _0x191421.groupId);
  } else if (id === "set-parent") {
    _0x38cf08.scenes[index] = setStoryboard3DObjectParent(_0x5e7947, _0x191421.objectId, _0x191421.parentId);
  } else if (id === "rename-group") {
    _0x38cf08.scenes[index] = renameStoryboard3DSceneGroup(_0x5e7947, _0x191421.groupId, _0x191421.name);
  } else if (id === "ungroup") {
    _0x38cf08.scenes[index] = ungroupStoryboard3DSceneGroup(_0x5e7947, _0x191421.groupId);
  } else if (id === "delete-group") {
    _0x38cf08.scenes[index] = deleteStoryboard3DSceneGroup(_0x5e7947, _0x191421.groupId, {
      deleteChildren: _0x191421.deleteChildren === true
    });
  } else {
    throw new Error("Unsupported storyboard hierarchy operation: " + id);
  }
  _0x38cf08.updatedAt = Math.max(0, finite(_0x3929fe, finite(_0x38cf08.updatedAt, 0)));
  return _0x38cf08;
}
