import { executeCanvasCommandPlan } from "../canvasCommands/index.js";
import { worldToScreen } from "../../core/math.js";
import { createAgentActionPostconditionHandler } from "./agentActionPostconditions.js";
import { normalizeAgentPrecreatedNode } from "./agentPrecreatedNode.js";
const NODE_CREATING_COMMANDS = new Set(["node.create", "node.createConnected", "node.duplicate", "collage.createFromSelection"]);
function normalizeAgentActionArgs(_0x44ca9e = {}, _0x5eabea = null, {
  precreateReservation = false
} = {}) {
  const _0x5d7cbb = _0x44ca9e.args && typeof _0x44ca9e.args === "object" && !Array.isArray(_0x44ca9e.args) ? {
    ..._0x44ca9e.args
  } : {};
  if (String(_0x44ca9e.type || _0x44ca9e.commandId || "").trim() !== "node.create") {
    if (String(_0x44ca9e.type || _0x44ca9e.commandId || "").trim() === "node.duplicate") {
      delete _0x5d7cbb.dx;
      delete _0x5d7cbb.dy;
      return {
        ..._0x5d7cbb,
        placement: "spawn-preferences"
      };
    }
    return _0x5d7cbb;
  }
  delete _0x5d7cbb.x;
  delete _0x5d7cbb.y;
  delete _0x5d7cbb.sequenceKey;
  delete _0x5d7cbb.reuseNodeId;
  delete _0x5d7cbb.agentReservation;
  const agentPrecreatedNode = normalizeAgentPrecreatedNode(_0x5eabea);
  const _0x134507 = agentPrecreatedNode && String(_0x5d7cbb.type || "").trim() === agentPrecreatedNode.type ? agentPrecreatedNode.nodeId : "";
  return {
    ..._0x5d7cbb,
    placement: "viewport-center-sequence",
    ...(_0x134507 ? {
      reuseNodeId: _0x134507
    } : {}),
    ...(precreateReservation ? {
      agentReservation: true
    } : {})
  };
}
function readCanvasState(_0x5b3c57 = {}) {
  const store = _0x5b3c57.store || _0x5b3c57.graphStore;
  return store?.getStateRaw?.() ?? store?.getState?.() ?? null;
}
function collectCreatedNodeResult(_0x521ebc = [], _0x3bde5a = []) {
  const set = new Set();
  const set2 = new Set();
  const set3 = new Set();
  const _0x1e4d72 = [];
  _0x521ebc.forEach((_0x2ebd78, _0x4bfa1a) => {
    const _0x3e75d3 = String(_0x2ebd78?.type || _0x2ebd78?.commandId || "").trim();
    if (!NODE_CREATING_COMMANDS.has(_0x3e75d3)) {
      return;
    }
    const _0x3e9b12 = _0x3bde5a[_0x4bfa1a];
    if (_0x3e9b12?.ok !== true) {
      return;
    }
    const result = _0x3e9b12.result || {};
    if (result.reused === true) {
      const _0x38e4b0 = String(result.nodeId || result.node?.id || "").trim();
      if (_0x38e4b0) {
        set3.add(_0x38e4b0);
      }
    }
    const _0x214979 = _0x3e75d3 === "node.duplicate" ? [...(Array.isArray(result.nodeIds) ? result.nodeIds : []), ...(Array.isArray(result.ids) ? result.ids : [])] : [result.nodeId, result.node?.id];
    const size = set.size;
    _0x214979.forEach(_0x1bba6f => {
      const _0x494a9f = String(_0x1bba6f || "").trim();
      if (!_0x494a9f) {
        return;
      }
      set.add(_0x494a9f);
      if (_0x3e75d3 !== "node.create") {
        set2.add(_0x494a9f);
      }
    });
    if (_0x3e75d3 === "node.duplicate") {
      (Array.isArray(result.sourceIds) ? result.sourceIds : []).forEach(_0x425dd7 => {
        const _0x409923 = String(_0x425dd7 || "").trim();
        if (_0x409923) {
          set2.add(_0x409923);
        }
      });
    }
    if (set.size === size) {
      _0x1e4d72.push(_0x3e75d3);
    }
  });
  return {
    nodeIds: [...set],
    revealNodeIds: [...set2],
    reusedNodeIds: [...set3],
    unresolvedCommandIds: _0x1e4d72
  };
}
function getAgentSidebarViewportInsets(_0x3af82f = {}) {
  const windowObject = _0x3af82f.windowObject || globalThis.window;
  const body = windowObject?.document?.body;
  if (!body?.classList?.contains?.("agent-sidebar-open") || body.classList.contains("agent-sidebar-collapsed")) {
    return null;
  }
  const _0xb95ef = windowObject.document.querySelector?.(".agent-sidebar.is-open");
  const _0x142ad9 = Number(_0xb95ef?.getBoundingClientRect?.()?.width);
  if (Number.isFinite(_0x142ad9) && _0x142ad9 > 0) {
    return {
      right: _0x142ad9
    };
  } else {
    return null;
  }
}
function revealCreatedNodes(_0xb5107c = {}, _0x1fd29c = []) {
  if (typeof _0xb5107c.focusNodes !== "function" || _0x1fd29c.length === 0) {
    return;
  }
  const agentSidebarViewportInsets = getAgentSidebarViewportInsets(_0xb5107c);
  const _0x45e3a3 = () => _0xb5107c.focusNodes(_0x1fd29c, 96, 500, {
    maxZoom: 1,
    ...(agentSidebarViewportInsets ? {
      viewportInsets: agentSidebarViewportInsets
    } : {})
  });
  if (typeof _0xb5107c.scheduleFrame === "function") {
    _0xb5107c.scheduleFrame(_0x45e3a3);
  } else {
    _0x45e3a3();
  }
}
function collectCreatedNodesOutsideVisibleCanvas(_0x47f5c8 = {}, _0x14868e = {}, _0x5301c1 = []) {
  const windowObject = _0x47f5c8.windowObject || globalThis.window;
  const _0x5aa4cc = Number(windowObject?.innerWidth);
  const _0x1308f9 = Number(windowObject?.innerHeight);
  if (!(_0x5aa4cc > 0) || !(_0x1308f9 > 0)) {
    return [];
  }
  const agentSidebarViewportInsets = getAgentSidebarViewportInsets(_0x47f5c8) || {};
  const _0xaa40c7 = Math.max(1, _0x5aa4cc - Math.max(0, Number(agentSidebarViewportInsets.right) || 0));
  const viewport = _0x14868e?.viewport || {
    x: 0,
    y: 0,
    zoom: 1
  };
  const _0x7bf4fd = Math.max(0.0001, Number(viewport.zoom) || 1);
  const _0x3f5c25 = 16;
  return _0x5301c1.filter(_0x16cc91 => {
    const _0x535786 = _0x14868e?.nodes?.[_0x16cc91];
    if (!_0x535786) {
      return false;
    }
    const _0x3327ed = worldToScreen(Number(_0x535786.x) || 0, Number(_0x535786.y) || 0, viewport);
    const _0x4a9280 = Math.max(1, Number(_0x535786.width) || 160) * _0x7bf4fd;
    const _0x4cb73b = Math.max(1, Number(_0x535786.height) || 120) * _0x7bf4fd;
    return _0x3327ed.x < _0x3f5c25 || _0x3327ed.y < _0x3f5c25 || _0x3327ed.x + _0x4a9280 > _0xaa40c7 - _0x3f5c25 || _0x3327ed.y + _0x4cb73b > _0x1308f9 - _0x3f5c25;
  });
}
export async function executeAgentActions(_0x1791ef = [], {
  commandContext = {},
  executePlan = executeCanvasCommandPlan,
  executeCommand: _0x10924f,
  initialScope = {},
  shouldContinue = null,
  createNodeSequenceKey = "",
  precreatedNode = null,
  precreateReservation = false
} = {}) {
  if (!Array.isArray(_0x1791ef)) {
    return {
      ok: false,
      status: "failed",
      errorCode: "INVALID_AGENT_ACTIONS",
      message: "Agent actions must be an array.",
      results: []
    };
  }
  const _0x2edb4a = _0x1791ef.map(_0x5866c8 => ({
    type: _0x5866c8.type,
    ...(_0x5866c8.alias || _0x5866c8.resultAlias || _0x5866c8.as ? {
      alias: _0x5866c8.alias || _0x5866c8.resultAlias || _0x5866c8.as
    } : {}),
    args: normalizeAgentActionArgs(_0x5866c8, precreatedNode, {
      precreateReservation: precreateReservation
    })
  }));
  const response_663477 = await executePlan(_0x2edb4a, commandContext, {
    initialScope: initialScope,
    ...(typeof shouldContinue === "function" ? {
      shouldContinue: shouldContinue
    } : {}),
    ...(createNodeSequenceKey ? {
      createNodeSequenceKey: createNodeSequenceKey
    } : {}),
    afterAction: createAgentActionPostconditionHandler({
      commandContext: commandContext,
      ...(typeof _0x10924f === "function" ? {
        executeCommand: _0x10924f
      } : {}),
      shouldContinue: shouldContinue
    })
  });
  const actions = response_663477?.result?.actions || [];
  const createdNodeResult = collectCreatedNodeResult(_0x2edb4a, actions);
  const nodeIds = createdNodeResult.nodeIds;
  const canvasState = readCanvasState(commandContext);
  const _0x2941c5 = canvasState?.nodes ? nodeIds.filter(_0xd16b78 => !canvasState.nodes[_0xd16b78]) : [];
  if (response_663477.ok === true && (createdNodeResult.unresolvedCommandIds.length > 0 || _0x2941c5.length > 0)) {
    return {
      ok: false,
      status: "failed",
      errorCode: "AGENT_CREATED_NODE_MISSING",
      message: "Agent node creation returned success, but the new node was not committed to the canvas store.",
      results: actions,
      raw: response_663477,
      createdNodeIds: nodeIds,
      missingNodeIds: _0x2941c5,
      unresolvedCommandIds: createdNodeResult.unresolvedCommandIds
    };
  }
  const createdNodesOutsideVisibleCanvas = collectCreatedNodesOutsideVisibleCanvas(commandContext, canvasState, nodeIds.filter(_0x35a634 => !createdNodeResult.reusedNodeIds.includes(_0x35a634)));
  revealCreatedNodes(commandContext, [...new Set([...createdNodeResult.revealNodeIds, ...createdNodesOutsideVisibleCanvas])]);
  return {
    ok: response_663477.ok === true,
    status: response_663477.ok === true ? "success" : "failed",
    errorCode: response_663477.errorCode || "",
    message: response_663477.message || "",
    results: actions,
    raw: response_663477,
    createdNodeIds: nodeIds
  };
}
