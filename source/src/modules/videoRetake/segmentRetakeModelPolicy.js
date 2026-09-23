import { getModelManifest, getModelsByKind } from "../../manifests/index.js";
export const SEGMENT_RETAKE_PHASE_EDITING = "editing";
export const SEGMENT_RETAKE_PHASE_SUBMITTED = "submitted";
function getSegmentRetakeCapability(_0x2c7d2a) {
  const segmentRetake = _0x2c7d2a?.extensions?.segmentRetake;
  if (segmentRetake && typeof segmentRetake === "object") {
    return segmentRetake;
  } else {
    return null;
  }
}
function getPlainObject(_0x56d130) {
  if (_0x56d130 && typeof _0x56d130 === "object" && !Array.isArray(_0x56d130)) {
    return _0x56d130;
  } else {
    return {};
  }
}
export function getSegmentRetakeParameterPolicy(_0x2dfc9c = {}) {
  if (!_0x2dfc9c?.segmentRetake) {
    return null;
  }
  const modelManifest = getModelManifest(String(_0x2dfc9c?.model || "").trim());
  const segmentRetakeCapability = getSegmentRetakeCapability(modelManifest);
  const parameterPolicy = segmentRetakeCapability?.parameterPolicy;
  if (segmentRetakeCapability?.supported === true && parameterPolicy && typeof parameterPolicy === "object") {
    return parameterPolicy;
  } else {
    return null;
  }
}
function buildForcedParameterPatch(_0xf4e64) {
  const _0x3569b5 = {};
  for (const _0x36a54e of Object.values(getPlainObject(_0xf4e64))) {
    const _0x2e1050 = String(_0x36a54e?.fieldId || "").trim();
    if (!_0x2e1050 || !Object.prototype.hasOwnProperty.call(_0x36a54e || {}, "value")) {
      continue;
    }
    _0x3569b5[_0x2e1050] = _0x36a54e.value;
  }
  return _0x3569b5;
}
function releaseSegmentRetakeParameterLocks(_0x2b59ad, _0x3129a4) {
  const plainObject = getPlainObject(_0x2b59ad?.uiSchemaFieldState);
  const _0x5c9e64 = {
    ...plainObject
  };
  let _0x2db1ce = false;
  for (const [_0x157e41, _0x35cec3] of Object.entries(_0x3129a4)) {
    const plainObject2 = getPlainObject(plainObject[_0x157e41]);
    const _0x3c9e3a = plainObject2.segmentRetakeLocked === true || plainObject2.disabled === true && Object.prototype.hasOwnProperty.call(plainObject2, "lockedValue") && String(plainObject2.lockedValue) === String(_0x35cec3);
    if (!_0x3c9e3a) {
      continue;
    }
    const _0x26d3ef = {
      ...plainObject2
    };
    delete _0x26d3ef.disabled;
    delete _0x26d3ef.lockedValue;
    delete _0x26d3ef.segmentRetakeLocked;
    if (Object.keys(_0x26d3ef).length > 0) {
      _0x5c9e64[_0x157e41] = _0x26d3ef;
    } else {
      delete _0x5c9e64[_0x157e41];
    }
    _0x2db1ce = true;
  }
  if (_0x2db1ce) {
    return {
      ..._0x2b59ad,
      uiSchemaFieldState: _0x5c9e64
    };
  } else {
    return _0x2b59ad;
  }
}
export function decorateSegmentRetakeParameterNodeData(_0x28bbfe = {}) {
  const segmentRetakeParameterPolicy = getSegmentRetakeParameterPolicy(_0x28bbfe);
  if (!segmentRetakeParameterPolicy) {
    return _0x28bbfe;
  }
  const forcedParameterPatch = buildForcedParameterPatch(segmentRetakeParameterPolicy);
  if (!isSegmentRetakeEditing(_0x28bbfe)) {
    return releaseSegmentRetakeParameterLocks(_0x28bbfe, forcedParameterPatch);
  }
  const plainObject = getPlainObject(_0x28bbfe?.uiSchemaFieldState);
  const _0x5240b4 = {
    ...plainObject
  };
  for (const _0x2c64c8 of Object.keys(forcedParameterPatch)) {
    _0x5240b4[_0x2c64c8] = {
      ...getPlainObject(plainObject[_0x2c64c8]),
      disabled: true,
      lockedValue: forcedParameterPatch[_0x2c64c8],
      segmentRetakeLocked: true
    };
  }
  return {
    ..._0x28bbfe,
    ...forcedParameterPatch,
    generationParams: {
      ...getPlainObject(_0x28bbfe?.generationParams),
      ...forcedParameterPatch
    },
    uiSchemaFieldState: _0x5240b4
  };
}
export function decorateSegmentRetakeParameterSchemaFields(_0x4d63e7 = {}, _0x281c68 = {}) {
  const segmentRetakeParameterPolicy = getSegmentRetakeParameterPolicy(_0x4d63e7);
  if (!segmentRetakeParameterPolicy || !isSegmentRetakeEditing(_0x4d63e7)) {
    return _0x281c68;
  }
  const map = new Map(Object.values(segmentRetakeParameterPolicy).map(_0x464e45 => [_0x464e45.fieldId, _0x464e45]));
  return Object.fromEntries(Object.entries(_0x281c68).map(([_0xaa1a4a, _0x2c6c9a]) => {
    const _0x336b1f = map.get(_0x2c6c9a?.id);
    if (!_0x336b1f) {
      return [_0xaa1a4a, _0x2c6c9a];
    }
    const _0x41ac47 = _0x336b1f.value === -1 || _0x336b1f.value === "auto";
    return [_0xaa1a4a, {
      ..._0x2c6c9a,
      disabled: true,
      defaultValue: _0x336b1f.value,
      ...(_0x41ac47 ? {
        options: [{
          value: _0x336b1f.value,
          label: "Auto",
          selectedLabel: "Auto",
          displayLabel: "Auto"
        }]
      } : {})
    }];
  }));
}
export function applySegmentRetakeSubmitParameterPolicy(_0x2f23e0 = {}, _0x3eee3d = {}) {
  const segmentRetakeParameterPolicy = getSegmentRetakeParameterPolicy(_0x2f23e0);
  if (!segmentRetakeParameterPolicy) {
    return _0x3eee3d;
  }
  const forcedParameterPatch = buildForcedParameterPatch(segmentRetakeParameterPolicy);
  Object.assign(_0x3eee3d, forcedParameterPatch, {
    generationParams: {
      ...getPlainObject(_0x3eee3d?.generationParams),
      ...forcedParameterPatch
    }
  });
  if (Object.prototype.hasOwnProperty.call(forcedParameterPatch, "resolution")) {
    _0x3eee3d.videoResolution = forcedParameterPatch.resolution;
    _0x3eee3d.videoSize = forcedParameterPatch.resolution;
  }
  return _0x3eee3d;
}
export function isSegmentRetakeModelSupported(_0x1a98f6) {
  const modelManifest = getModelManifest(String(_0x1a98f6 || "").trim());
  return getSegmentRetakeCapability(modelManifest)?.supported === true;
}
export function getSegmentRetakeAllowedModelIds() {
  return getModelsByKind("video").filter(_0x37fe4f => getSegmentRetakeCapability(_0x37fe4f)?.supported === true).map(_0x5c6915 => _0x5c6915.modelId);
}
export function getSegmentRetakeAllowedModelIdsForNode(_0x987fcd = {}) {
  if (_0x987fcd?.segmentRetake) {
    return getSegmentRetakeAllowedModelIds();
  } else {
    return [];
  }
}
export function isSegmentRetakeEditing(_0x1323b2 = {}) {
  return _0x1323b2?.segmentRetake?.phase === SEGMENT_RETAKE_PHASE_EDITING;
}
export function buildSegmentRetakePhasePatch(_0x48945f = {}, _0x35ba44) {
  const segmentRetake = _0x48945f?.segmentRetake;
  if (!segmentRetake) {
    return null;
  }
  const _0x4d8ff5 = {
    ...segmentRetake,
    phase: _0x35ba44
  };
  const _0x482f08 = decorateSegmentRetakeParameterNodeData({
    ..._0x48945f,
    segmentRetake: _0x4d8ff5
  });
  const _0x3e03dd = {
    uiSchemaFieldState: _0x482f08.uiSchemaFieldState,
    segmentRetake: {
      ..._0x4d8ff5
    }
  };
  if (_0x35ba44 === SEGMENT_RETAKE_PHASE_EDITING) {
    const segmentRetakeParameterPolicy = getSegmentRetakeParameterPolicy(_0x482f08);
    const forcedParameterPatch = buildForcedParameterPatch(segmentRetakeParameterPolicy);
    Object.assign(_0x3e03dd, forcedParameterPatch, {
      generationParams: _0x482f08.generationParams
    });
  }
  return _0x3e03dd;
}
export function buildSegmentRetakeSessionClearPatch(_0x427fe1 = {}) {
  if (!_0x427fe1?.segmentRetake) {
    return {
      segmentRetake: null
    };
  }
  const segmentRetakePhasePatch = buildSegmentRetakePhasePatch(_0x427fe1, SEGMENT_RETAKE_PHASE_SUBMITTED);
  return {
    ...(segmentRetakePhasePatch || {}),
    segmentRetake: null
  };
}
