const DEFAULT_MAX_CHARS = 6000;
const DEFAULT_MAX_STRING_CHARS = 800;
const DEFAULT_MAX_ARRAY_ITEMS = 12;
const DEFAULT_MAX_DEPTH = 5;
const SENSITIVE_OR_BULKY_KEYS = new Set(["authorization", "apikey", "api_key", "base64", "blob", "body", "buffer", "bytes", "data", "headers", "raw", "request", "response", "secret", "token"]);
function truncateText(_0x8b317f, _0x40d60f = DEFAULT_MAX_STRING_CHARS) {
  const _0x44f22b = String(_0x8b317f || "");
  if (_0x44f22b.length <= _0x40d60f) {
    return _0x44f22b;
  }
  return _0x44f22b.slice(0, Math.max(0, _0x40d60f - 3)) + "...";
}
function sanitizeValue(_0xf3aec, {
  depth = 0,
  maxDepth = DEFAULT_MAX_DEPTH,
  maxArrayItems = DEFAULT_MAX_ARRAY_ITEMS,
  maxStringChars = DEFAULT_MAX_STRING_CHARS
} = {}) {
  if (_0xf3aec == null || typeof _0xf3aec === "number" || typeof _0xf3aec === "boolean") {
    return _0xf3aec;
  }
  if (typeof _0xf3aec === "string") {
    return truncateText(_0xf3aec, maxStringChars);
  }
  if (depth >= maxDepth) {
    return "[truncated]";
  }
  if (Array.isArray(_0xf3aec)) {
    return _0xf3aec.slice(0, maxArrayItems).map(_0x457776 => sanitizeValue(_0x457776, {
      depth: depth + 1,
      maxDepth: maxDepth,
      maxArrayItems: maxArrayItems,
      maxStringChars: maxStringChars
    }));
  }
  if (typeof _0xf3aec !== "object") {
    return String(_0xf3aec);
  }
  const _0x53f9af = {};
  for (const [_0xc7fd6e, _0x378272] of Object.entries(_0xf3aec)) {
    if (SENSITIVE_OR_BULKY_KEYS.has(String(_0xc7fd6e || "").toLowerCase())) {
      continue;
    }
    _0x53f9af[_0xc7fd6e] = sanitizeValue(_0x378272, {
      depth: depth + 1,
      maxDepth: maxDepth,
      maxArrayItems: maxArrayItems,
      maxStringChars: maxStringChars
    });
  }
  return _0x53f9af;
}
function trimToBudget(_0x445a70, _0x328152 = DEFAULT_MAX_CHARS) {
  let _0x520af2 = JSON.stringify(_0x445a70);
  if (_0x520af2.length <= _0x328152) {
    return _0x445a70;
  }
  const response_4a6712 = {
    ok: _0x445a70?.ok === true,
    status: String(_0x445a70?.status || ""),
    commandId: String(_0x445a70?.commandId || ""),
    errorCode: String(_0x445a70?.errorCode || ""),
    message: truncateText(_0x445a70?.message || "", Math.max(160, _0x328152 - 320)),
    truncated: true
  };
  _0x520af2 = JSON.stringify(response_4a6712);
  if (_0x520af2.length <= _0x328152) {
    return response_4a6712;
  }
  return {
    ok: response_4a6712.ok,
    status: response_4a6712.status,
    commandId: response_4a6712.commandId,
    truncated: true
  };
}
export function sanitizeAgentToolResult(_0x4fe59c, _0x5141fd = {}) {
  return trimToBudget(sanitizeValue(_0x4fe59c, _0x5141fd), _0x5141fd.maxChars);
}
function getActionResponse(_0xabca00 = {}) {
  const _0x3d9184 = Array.isArray(_0xabca00.results) ? _0xabca00.results : [];
  return _0x3d9184.at(-1) || {};
}
function normalizeStringArray(_0x34dca5) {
  if (Array.isArray(_0x34dca5)) {
    return [...new Set(_0x34dca5.map(_0x420df0 => String(_0x420df0 || "").trim()).filter(Boolean))];
  } else {
    return [];
  }
}
export function deriveAgentCapabilityDiscovery({
  action = {},
  execution = {}
} = {}) {
  if (execution.ok !== true) {
    return {
      commandIds: [],
      modelIds: []
    };
  }
  const _0x4b5445 = String(action.type || "");
  const result = getActionResponse(execution)?.result || {};
  if (_0x4b5445 === "agent.capabilities.search") {
    return {
      commandIds: normalizeStringArray(result.commandIds),
      modelIds: []
    };
  }
  if (_0x4b5445 === "agent.command.describe" && result.found !== false) {
    return {
      commandIds: normalizeStringArray([result.commandId || action.args?.commandId]),
      modelIds: []
    };
  }
  if (_0x4b5445 === "agent.models.search") {
    return {
      commandIds: [],
      modelIds: normalizeStringArray(result.modelIds)
    };
  }
  return {
    commandIds: [],
    modelIds: []
  };
}
export function buildAgentToolResult({
  step = 0,
  action = {},
  execution = {}
} = {}) {
  const actionResponse = getActionResponse(execution);
  return sanitizeAgentToolResult({
    step: Number(step) || 0,
    commandId: String(action.type || actionResponse.commandId || ""),
    ok: execution.ok === true,
    status: String(execution.status || (execution.ok === true ? "success" : "failed")),
    errorCode: String(execution.errorCode || actionResponse.errorCode || ""),
    message: String(execution.message || actionResponse.message || ""),
    result: actionResponse.result,
    verification: actionResponse.verification,
    alias: String(actionResponse.alias || action.alias || action.as || "")
  });
}
function collectIds(_0x39b01c, _0x4c2211, _0x5355ba) {
  if (!_0x39b01c || typeof _0x39b01c !== "object") {
    return;
  }
  for (const _0x35b26c of _0x4c2211) {
    const _0x14a560 = String(_0x39b01c[_0x35b26c] || "").trim();
    if (_0x14a560) {
      _0x5355ba.add(_0x14a560);
    }
  }
  for (const _0x5ef463 of _0x4c2211.map(_0x15bf79 => _0x15bf79 + "s")) {
    for (const _0x184006 of Array.isArray(_0x39b01c[_0x5ef463]) ? _0x39b01c[_0x5ef463] : []) {
      const _0x125334 = String(_0x184006 || "").trim();
      if (_0x125334) {
        _0x5355ba.add(_0x125334);
      }
    }
  }
}
export function deriveAgentRuntimeProvenance({
  action = {},
  execution = {},
  previous = {}
} = {}) {
  const set = new Set(Array.isArray(previous.createdNodeIds) ? previous.createdNodeIds : []);
  const set2 = new Set(Array.isArray(previous.createdEdgeIds) ? previous.createdEdgeIds : []);
  const actionResponse = getActionResponse(execution);
  if (execution.ok === true && ["node.create", "node.createConnected", "node.duplicate", "collage.createFromSelection"].includes(String(action.type || ""))) {
    collectIds(actionResponse.result, ["nodeId", "id"], set);
  }
  if (execution.ok === true && String(action.type || "") === "graph.connect") {
    collectIds(actionResponse.result, ["edgeId", "id"], set2);
  }
  return {
    createdNodeIds: [...set],
    createdEdgeIds: [...set2]
  };
}
export function fingerprintAgentAction(_0x12fddc = {}) {
  const _0x462e7f = JSON.stringify({
    type: String(_0x12fddc.type || ""),
    args: _0x12fddc.args && typeof _0x12fddc.args === "object" ? _0x12fddc.args : {}
  });
  let _0x3bea4a = 2166136261;
  for (let _0x10fc62 = 0; _0x10fc62 < _0x462e7f.length; _0x10fc62 += 1) {
    _0x3bea4a ^= _0x462e7f.charCodeAt(_0x10fc62);
    _0x3bea4a = Math.imul(_0x3bea4a, 16777619);
  }
  return "agent-action-" + (_0x3bea4a >>> 0).toString(16).padStart(8, "0");
}
