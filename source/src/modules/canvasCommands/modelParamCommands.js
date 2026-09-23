import { getModelManifest, resolveModelExecution, sanitizeModelUiSchemaParams } from "../../manifests/index.js";
import { buildGenerationParamDisplayPatch } from "./generationParamDisplay.js";
const MODEL_NODE_KINDS = Object.freeze({
  "ai-text": "text",
  "ai-image": "image",
  "ai-video": "video",
  "ai-audio": "audio",
  "storyboard-script": "text"
});
function getState(_0x305bdd) {
  return _0x305bdd.store?.getStateRaw?.() || _0x305bdd.store?.getState?.() || {};
}
function getNode(_0x23b192, _0xa4124) {
  const _0x44c4b5 = String(_0xa4124 || "").trim();
  if (_0x44c4b5) {
    return getState(_0x23b192).nodes?.[_0x44c4b5] || null;
  } else {
    return null;
  }
}
function getStore(_0x192d0b) {
  return _0x192d0b.graphStore || _0x192d0b.store;
}
function getPlainObject(_0x56493c) {
  if (_0x56493c && typeof _0x56493c === "object" && !Array.isArray(_0x56493c)) {
    return _0x56493c;
  } else {
    return {};
  }
}
function getDeclaredParamIds(_0x4c6b9b) {
  return new Set((Array.isArray(_0x4c6b9b?.uiSchema?.fields) ? _0x4c6b9b.uiSchema.fields : []).map(_0xe48e0 => String(_0xe48e0?.id || "").trim()).filter(Boolean));
}
function normalizeParamsArgs(_0x5eb6b1 = {}) {
  if (_0x5eb6b1.params && typeof _0x5eb6b1.params === "object" && !Array.isArray(_0x5eb6b1.params)) {
    return {
      ..._0x5eb6b1.params
    };
  }
  const _0x381e0e = String(_0x5eb6b1.field || _0x5eb6b1.param || "").trim();
  if (_0x381e0e) {
    return {
      [_0x381e0e]: _0x5eb6b1.value
    };
  }
  return {};
}
function normalizeModelArgs(payload = {}) {
  return {
    modelId: String(payload.model || payload.modelId || "").trim(),
    providerHint: String(payload.provider || "").trim(),
    preserveParams: payload.resetParams === true ? false : payload.preserveParams !== false,
    params: getPlainObject(payload.params)
  };
}
function validateModelPatchArgs(_0x55a00c, _0x3b05d8 = {}, _0x28b501 = {}) {
  const _0x5b7da3 = String(_0x3b05d8.nodeId || "").trim();
  if (!_0x5b7da3) {
    return {
      ok: false,
      errorCode: "MISSING_NODE_ID",
      message: _0x55a00c + " requires nodeId."
    };
  }
  const node = getNode(_0x28b501, _0x5b7da3);
  if (!node) {
    return {
      ok: false,
      errorCode: "NODE_NOT_FOUND",
      message: "Canvas node not found: " + _0x5b7da3
    };
  }
  const modelArgs = normalizeModelArgs(_0x3b05d8);
  if (!modelArgs.modelId) {
    return {
      ok: false,
      errorCode: "MISSING_MODEL_ID",
      message: _0x55a00c + " requires model or modelId."
    };
  }
  const modelExecution = resolveModelExecution(modelArgs.modelId, {
    providerHint: modelArgs.providerHint
  });
  const modelManifest = modelExecution?.modelManifest || null;
  if (!modelManifest) {
    return {
      ok: false,
      errorCode: "MODEL_MANIFEST_NOT_FOUND",
      message: "Model manifest not found: " + modelArgs.modelId
    };
  }
  const _0xd5f779 = MODEL_NODE_KINDS[String(node.type || "").trim()] || "";
  if (!_0xd5f779) {
    return {
      ok: false,
      errorCode: "MODEL_UNSUPPORTED_NODE",
      message: "Canvas node does not support model selection: " + _0x5b7da3
    };
  }
  if (String(modelManifest.kind || "") !== _0xd5f779) {
    return {
      ok: false,
      errorCode: "MODEL_KIND_MISMATCH",
      message: "Model " + modelManifest.modelId + " is " + (modelManifest.kind || "(unknown)") + ", not " + _0xd5f779 + "."
    };
  }
  const _0xed9ea7 = modelArgs.preserveParams ? getPlainObject(node.generationParams) : {};
  const _0x1381f5 = sanitizeModelUiSchemaParams(modelManifest.modelId, {
    ..._0xed9ea7,
    ...modelArgs.params
  }, {
    includeDefaults: true
  });
  return {
    args: {
      nodeId: _0x5b7da3,
      modelId: modelManifest.modelId,
      provider: modelManifest.provider || modelArgs.providerHint,
      params: _0x1381f5,
      preserveParams: modelArgs.preserveParams,
      changedParamIds: Object.keys(modelArgs.params)
    }
  };
}
function executeModelPatch(_0xad2945, _0xc46893) {
  const node = getNode(_0xc46893, _0xad2945.nodeId) || {};
  const store = getStore(_0xc46893);
  store?.updateNodeData?.(_0xad2945.nodeId, {
    model: _0xad2945.modelId,
    provider: _0xad2945.provider,
    generationParams: _0xad2945.params,
    ...buildGenerationParamDisplayPatch({
      store: store,
      nodeId: _0xad2945.nodeId,
      nodeData: node,
      modelId: _0xad2945.modelId,
      generationParams: _0xad2945.params,
      force: true
    })
  });
  _0xc46893.commit?.();
  return {
    nodeId: _0xad2945.nodeId,
    modelId: _0xad2945.modelId,
    model: _0xad2945.modelId,
    provider: _0xad2945.provider,
    params: _0xad2945.params,
    changedParamIds: _0xad2945.changedParamIds
  };
}
export function registerModelParamCommands(_0x4be6a3) {
  function _0x11313b(_0xcf3e82, _0x3f45c3) {
    _0x4be6a3.register({
      id: _0xcf3e82,
      description: _0x3f45c3,
      riskLevel: "safe",
      argsSchema: {
        required: ["nodeId", "model"],
        properties: {
          nodeId: {
            type: "string"
          },
          model: {
            type: "string"
          },
          modelId: {
            type: "string"
          },
          provider: {
            type: "string"
          },
          params: {
            type: "object"
          },
          preserveParams: {
            type: "boolean"
          },
          resetParams: {
            type: "boolean"
          }
        },
        defaults: {
          preserveParams: true,
          resetParams: false
        }
      },
      capabilitySchema: {
        reads: ["nodes", "modelRegistry"],
        writes: ["nodes"]
      },
      returnSchema: {
        aliasFields: ["nodeId", "modelId", "model", "provider", "params"]
      },
      validate(_0x3ee4da = {}, _0x2cc162 = {}) {
        return validateModelPatchArgs(_0xcf3e82, _0x3ee4da, _0x2cc162);
      },
      execute: executeModelPatch
    });
  }
  _0x11313b("node.setModel", "Set a manifest-backed model on a generation node.");
  _0x11313b("node.changeModel", "Change a generation node to another manifest-backed model.");
  _0x4be6a3.register({
    id: "node.setParams",
    description: "Set manifest-backed node generation parameters.",
    riskLevel: "safe",
    argsSchema: {
      required: ["nodeId"],
      properties: {
        nodeId: {
          type: "string"
        },
        params: {
          type: "object"
        },
        field: {
          type: "string"
        },
        param: {
          type: "string"
        },
        value: {},
        modelId: {
          type: "string"
        }
      }
    },
    capabilitySchema: {
      reads: ["nodes", "modelRegistry"],
      writes: ["nodes"]
    },
    returnSchema: {
      aliasFields: ["nodeId", "modelId", "params", "changedParamIds"]
    },
    validate(_0xff4acf = {}, _0x406c3d = {}) {
      const _0x5d23ea = String(_0xff4acf.nodeId || "").trim();
      if (!_0x5d23ea) {
        return {
          ok: false,
          errorCode: "MISSING_NODE_ID",
          message: "node.setParams requires nodeId."
        };
      }
      const node = getNode(_0x406c3d, _0x5d23ea);
      if (!node) {
        return {
          ok: false,
          errorCode: "NODE_NOT_FOUND",
          message: "Canvas node not found: " + _0x5d23ea
        };
      }
      const _0x48741d = String(_0xff4acf.modelId || node.model || "").trim();
      if (!_0x48741d) {
        return {
          ok: false,
          errorCode: "MISSING_MODEL_ID",
          message: "node.setParams requires a node model backed by a manifest."
        };
      }
      const modelManifest = getModelManifest(_0x48741d);
      if (!modelManifest) {
        return {
          ok: false,
          errorCode: "MODEL_MANIFEST_NOT_FOUND",
          message: "Model manifest not found: " + _0x48741d
        };
      }
      const declaredParamIds = getDeclaredParamIds(modelManifest);
      if (declaredParamIds.size === 0) {
        return {
          ok: false,
          errorCode: "MODEL_PARAMS_UNSUPPORTED",
          message: "Model has no uiSchema params: " + _0x48741d
        };
      }
      const paramsArgs = normalizeParamsArgs(_0xff4acf);
      const _0xdf6b5c = Object.keys(paramsArgs);
      if (_0xdf6b5c.length === 0) {
        return {
          ok: false,
          errorCode: "MISSING_PARAMS",
          message: "node.setParams requires params or field/value."
        };
      }
      const _0x1f1ed0 = _0xdf6b5c.filter(_0x2c9200 => !declaredParamIds.has(_0x2c9200));
      if (_0x1f1ed0.length > 0) {
        return {
          ok: false,
          errorCode: "UNSUPPORTED_MODEL_PARAM",
          message: "Unsupported model param(s): " + _0x1f1ed0.join(", "),
          details: {
            modelId: _0x48741d,
            unknown: _0x1f1ed0
          }
        };
      }
      const plainObject = getPlainObject(node.generationParams);
      const _0x3d9f5c = {
        ...plainObject,
        ...paramsArgs
      };
      const _0x60d532 = sanitizeModelUiSchemaParams(_0x48741d, _0x3d9f5c, {
        includeDefaults: false
      });
      return {
        args: {
          nodeId: _0x5d23ea,
          modelId: _0x48741d,
          params: _0x60d532,
          changedParamIds: _0xdf6b5c
        }
      };
    },
    execute(_0x50f3ac, _0x598ec6) {
      const node = getNode(_0x598ec6, _0x50f3ac.nodeId) || {};
      const store = getStore(_0x598ec6);
      store?.updateNodeData?.(_0x50f3ac.nodeId, {
        generationParams: _0x50f3ac.params,
        ...buildGenerationParamDisplayPatch({
          store: store,
          nodeId: _0x50f3ac.nodeId,
          nodeData: node,
          modelId: _0x50f3ac.modelId,
          generationParams: _0x50f3ac.params,
          changedParamIds: _0x50f3ac.changedParamIds
        })
      });
      _0x598ec6.commit?.();
      return {
        nodeId: _0x50f3ac.nodeId,
        modelId: _0x50f3ac.modelId,
        params: _0x50f3ac.params,
        changedParamIds: _0x50f3ac.changedParamIds
      };
    }
  });
}
