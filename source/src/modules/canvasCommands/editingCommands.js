import { generateId } from "../../core/math.js";
import { stripImageGenerationRuntimeState } from "../../core/imageTaskRuntimeState.js";
import { getClipboard, getClipboardGraph, setClipboard } from "../clipboard.js";
import { buildClipboardGraphSnapshot, prepareClipboardGraphPaste } from "../clipboardGraph.js";
import { buildCollageNodeDataFromSelection, isCollageImageNode } from "../collage/collageFactory.js";
import { calculateGroupNodeBounds } from "../groupNodeLayout.js";
import { calcSafeSpawnPosNearNode } from "../nodeSpawn.js";
import { createCanvasCommandError } from "./commandRegistry.js";
function getState(_0x2fb862) {
  return _0x2fb862.store?.getStateRaw?.() || _0x2fb862.store?.getState?.() || {};
}
function getStore(_0x4edc47) {
  return _0x4edc47.graphStore || _0x4edc47.store;
}
function normalizeIds(_0x16c1c8 = {}, _0x362187 = {}, {
  min = 1
} = {}) {
  const state = getState(_0x362187);
  const _0xc1f51e = Array.isArray(_0x16c1c8.ids) && _0x16c1c8.ids.length > 0 ? _0x16c1c8.ids : _0x16c1c8.nodeId ? [_0x16c1c8.nodeId] : state.selectedNodeIds || [];
  const _0x22d5d6 = [];
  const set = new Set();
  for (const _0x499a51 of _0xc1f51e) {
    const _0x59cfbb = String(_0x499a51 || "").trim();
    if (!_0x59cfbb || set.has(_0x59cfbb) || !state.nodes?.[_0x59cfbb]) {
      continue;
    }
    set.add(_0x59cfbb);
    _0x22d5d6.push(_0x59cfbb);
  }
  if (_0x22d5d6.length < min) {
    throw createCanvasCommandError("MISSING_NODE_ID", "Canvas command requires at least " + min + " existing node" + (min === 1 ? "" : "s") + ".");
  }
  return _0x22d5d6;
}
function validateIds(_0x124a82, _0x364cbb, _0x569502) {
  try {
    return {
      args: {
        ..._0x124a82,
        ids: normalizeIds(_0x124a82, _0x364cbb, _0x569502)
      }
    };
  } catch (error_29aed4) {
    return {
      ok: false,
      errorCode: error_29aed4.errorCode || "INVALID_NODE_IDS",
      message: error_29aed4.message,
      details: error_29aed4.details
    };
  }
}
function getClipboardApi(_0x571624) {
  return {
    getClipboard: _0x571624.clipboard?.getClipboard || getClipboard,
    getClipboardGraph: _0x571624.clipboard?.getClipboardGraph || getClipboardGraph,
    setClipboard: _0x571624.clipboard?.setClipboard || setClipboard
  };
}
function translate(_0x395259, _0x3794fc, _0x3291ae) {
  const _0x4a2f22 = _0x395259.translate?.(_0x3794fc);
  if (_0x4a2f22 && _0x4a2f22 !== _0x3794fc) {
    return _0x4a2f22;
  } else {
    return _0x3291ae;
  }
}
function showToast(_0x1cbaeb, _0x4d3bec, _0x478445) {
  const showToast2 = _0x1cbaeb.showToast || _0x1cbaeb.windowObject?.showToast;
  showToast2?.(_0x4d3bec, _0x478445);
}
export function registerEditingCommands(_0x305510) {
  _0x305510.register({
    id: "node.group",
    description: "Wrap canvas nodes in a group node.",
    riskLevel: "safe",
    argsSchema: {
      properties: {
        ids: {
          type: "array",
          items: {
            type: "string"
          }
        },
        name: {
          type: "string"
        }
      },
      selectionFallback: true
    },
    capabilitySchema: {
      reads: ["nodes", "selection"],
      writes: ["nodes", "selection"],
      selectionFallback: true
    },
    returnSchema: {
      aliasFields: ["groupId", "nodeId", "ids"]
    },
    validate(_0x4f1dd6 = {}, _0x31f0d2 = {}) {
      return validateIds(_0x4f1dd6, _0x31f0d2, {
        min: 1
      });
    },
    execute(_0x59d217, _0x2eb027) {
      const state = getState(_0x2eb027);
      const store = getStore(_0x2eb027);
      const _0x172155 = _0x59d217.ids.map(_0x19039b => state.nodes[_0x19039b]).filter(Boolean);
      const groupNodeBounds = calculateGroupNodeBounds(_0x172155);
      const id = generateId("group");
      const _0x1d7ad3 = {
        id: id,
        type: "group",
        ...groupNodeBounds,
        name: String(_0x59d217.name || "").trim() || translate(_0x2eb027, "groupNode.defaultName", "New group"),
        color: "var(--indigo)"
      };
      const _0x22feaa = () => {
        store?.addNode?.(_0x1d7ad3);
        store?.groupNodes?.(_0x59d217.ids, id);
        store?.setSelectedNodes?.([id]);
      };
      if (typeof store?.batch === "function") {
        store.batch(_0x22feaa);
      } else {
        _0x22feaa();
      }
      _0x2eb027.commit?.();
      return {
        groupId: id,
        nodeId: id,
        ids: _0x59d217.ids,
        node: _0x1d7ad3
      };
    }
  });
  _0x305510.register({
    id: "node.ungroup",
    description: "Remove group shells while preserving their child nodes.",
    riskLevel: "safe",
    argsSchema: {
      properties: {
        ids: {
          type: "array",
          items: {
            type: "string"
          }
        },
        nodeId: {
          type: "string"
        }
      },
      selectionFallback: true
    },
    capabilitySchema: {
      reads: ["nodes", "selection"],
      writes: ["nodes", "selection"],
      selectionFallback: true
    },
    returnSchema: {
      aliasFields: ["groupIds", "childIds"]
    },
    validate(_0x2d4cb1 = {}, _0x5adca5 = {}) {
      const response_55cc13 = validateIds(_0x2d4cb1, _0x5adca5, {
        min: 1
      });
      if (response_55cc13.ok === false) {
        return response_55cc13;
      }
      const state = getState(_0x5adca5);
      const _0x171b4a = response_55cc13.args.ids.filter(_0x54e700 => String(state.nodes?.[_0x54e700]?.type || "") === "group");
      if (_0x171b4a.length === 0) {
        return {
          ok: false,
          errorCode: "GROUP_NOT_FOUND",
          message: "node.ungroup requires at least one group node."
        };
      }
      return {
        args: {
          ...response_55cc13.args,
          ids: _0x171b4a
        }
      };
    },
    execute(_0xea6ef4, _0x4bd2f4) {
      const state = getState(_0x4bd2f4);
      const store = getStore(_0x4bd2f4);
      const set = new Set(_0xea6ef4.ids);
      const _0x39650b = Object.values(state.nodes || {}).filter(_0x43f3f7 => set.has(String(_0x43f3f7?.parentId || ""))).map(_0x1fbcce => _0x1fbcce.id);
      const _0x1fe3c6 = () => {
        if (_0x39650b.length > 0 && typeof store?.groupNodes === "function") {
          store.groupNodes(_0x39650b, null);
        } else {
          _0x39650b.forEach(_0x4fd671 => store?.updateNodeData?.(_0x4fd671, {
            parentId: undefined
          }));
        }
        store?.deleteNodes?.(_0xea6ef4.ids);
        if (typeof store?.clearSelection === "function") {
          store.clearSelection();
        } else {
          store?.setSelectedNodes?.([]);
        }
      };
      if (typeof store?.batch === "function") {
        store.batch(_0x1fe3c6);
      } else {
        _0x1fe3c6();
      }
      _0x4bd2f4.commit?.();
      return {
        groupIds: _0xea6ef4.ids,
        childIds: _0x39650b
      };
    }
  });
  _0x305510.register({
    id: "clipboard.copy",
    description: "Copy selected canvas nodes and their internal edges.",
    riskLevel: "safe",
    argsSchema: {
      properties: {
        ids: {
          type: "array",
          items: {
            type: "string"
          }
        }
      },
      selectionFallback: true
    },
    capabilitySchema: {
      reads: ["nodes", "edges", "selection"],
      writes: ["clipboard"],
      selectionFallback: true
    },
    returnSchema: {
      aliasFields: ["ids", "nodeCount", "edgeCount"]
    },
    validate(_0x1b3887 = {}, _0x11ae52 = {}) {
      return validateIds(_0x1b3887, _0x11ae52, {
        min: 1
      });
    },
    execute(_0x1e6c39, _0xabaebf) {
      const state = getState(_0xabaebf);
      const clipboardGraphSnapshot = buildClipboardGraphSnapshot({
        nodesById: state.nodes,
        edgesById: state.edges,
        selectedIds: _0x1e6c39.ids,
        sanitizeNode(_0x157b5b) {
          return stripImageGenerationRuntimeState(_0x157b5b);
        }
      });
      getClipboardApi(_0xabaebf).setClipboard(clipboardGraphSnapshot.nodes, {
        edges: clipboardGraphSnapshot.edges
      });
      return {
        ids: clipboardGraphSnapshot.nodes.map(_0x425005 => _0x425005.id),
        nodeCount: clipboardGraphSnapshot.nodes.length,
        edgeCount: clipboardGraphSnapshot.edges.length
      };
    }
  });
  _0x305510.register({
    id: "clipboard.paste",
    description: "Paste the internal canvas clipboard at a world position.",
    riskLevel: "confirm",
    argsSchema: {
      properties: {
        x: {
          type: "number"
        },
        y: {
          type: "number"
        }
      }
    },
    capabilitySchema: {
      reads: ["clipboard"],
      writes: ["nodes", "edges", "selection"]
    },
    returnSchema: {
      aliasFields: ["ids", "nodeIds", "edgeIds", "idMap"]
    },
    execute(_0x53bb4b = {}, _0x55b58c) {
      const clipboardApi = getClipboardApi(_0x55b58c);
      const clipboardGraph = clipboardApi.getClipboardGraph();
      const _0x2e217a = clipboardGraph?.nodes?.length ? clipboardGraph.nodes : clipboardApi.getClipboard();
      if (!Array.isArray(_0x2e217a) || _0x2e217a.length === 0) {
        return {
          ids: [],
          nodeIds: [],
          edgeIds: [],
          idMap: {}
        };
      }
      const _0x46b8a0 = Date.now();
      const _0x12db72 = Math.random().toString(36).slice(2, 5);
      const clipboardGraphPaste = prepareClipboardGraphPaste({
        graph: clipboardGraph || {
          schemaVersion: 1,
          nodes: _0x2e217a,
          edges: []
        },
        x: _0x53bb4b.x,
        y: _0x53bb4b.y,
        generateNodeId(_0x205d41, _0x5e79fe) {
          return String(_0x205d41 || "node").split("_copy_")[0] + "_copy_" + _0x46b8a0 + "_" + _0x12db72 + _0x5e79fe;
        },
        generateEdgeId() {
          return generateId("edge");
        },
        sanitizeNode(_0x2e0209) {
          return stripImageGenerationRuntimeState(_0x2e0209);
        }
      });
      const store = getStore(_0x55b58c);
      const _0x1f7f83 = () => {
        clipboardGraphPaste.nodes.forEach(_0x3df0ff => store?.addNode?.(_0x3df0ff));
        if (clipboardGraphPaste.edges.length > 0) {
          if (typeof store?.updateEdgesBatch === "function") {
            store.updateEdgesBatch([], clipboardGraphPaste.edges);
          } else {
            clipboardGraphPaste.edges.forEach(_0x43c0dd => store?.addEdge?.(_0x43c0dd));
          }
        }
        store?.setSelectedNodes?.(clipboardGraphPaste.newIds);
      };
      if (typeof store?.batch === "function") {
        store.batch(_0x1f7f83);
      } else {
        _0x1f7f83();
      }
      if (clipboardGraphPaste.nodes.length > 0) {
        _0x55b58c.commit?.();
      }
      return {
        ids: clipboardGraphPaste.newIds,
        nodeIds: clipboardGraphPaste.newIds,
        edgeIds: clipboardGraphPaste.edges.map(_0x57a974 => _0x57a974.id),
        idMap: clipboardGraphPaste.idMap
      };
    }
  });
  _0x305510.register({
    id: "collage.createFromSelection",
    description: "Create a collage node from selected image nodes.",
    riskLevel: "safe",
    argsSchema: {
      properties: {
        ids: {
          type: "array",
          items: {
            type: "string"
          }
        }
      },
      selectionFallback: true
    },
    capabilitySchema: {
      reads: ["nodes", "selection"],
      writes: ["nodes", "selection"],
      selectionFallback: true
    },
    returnSchema: {
      aliasFields: ["nodeId", "sourceNodeIds"]
    },
    validate(_0x8afca = {}, _0x9d987e = {}) {
      const response_4cb21a = validateIds(_0x8afca, _0x9d987e, {
        min: 1
      });
      if (response_4cb21a.ok === false) {
        return response_4cb21a;
      }
      const state = getState(_0x9d987e);
      const _0x2d870c = response_4cb21a.args.ids.map(_0x5d5d2a => state.nodes?.[_0x5d5d2a]).filter(isCollageImageNode);
      if (_0x2d870c.length === 0) {
        return {
          ok: false,
          errorCode: "NO_COLLAGE_IMAGES",
          message: translate(_0x9d987e, "canvasInteraction.grids.noImages", "No usable image nodes were selected.")
        };
      }
      return {
        args: {
          ...response_4cb21a.args,
          imageNodeIds: _0x2d870c.map(_0x5c22f0 => _0x5c22f0.id)
        }
      };
    },
    execute(_0x36e6f8, _0x25f137) {
      const state = getState(_0x25f137);
      const _0x381f41 = _0x36e6f8.imageNodeIds.map(_0x1c96eb => state.nodes[_0x1c96eb]).filter(Boolean);
      const id = generateId("collage");
      const collageNodeDataFromSelection = buildCollageNodeDataFromSelection({
        id: id,
        nodes: _0x381f41,
        name: translate(_0x25f137, "canvasInteraction.grids.collageName", "Collage")
      });
      if (!collageNodeDataFromSelection) {
        throw createCanvasCommandError("COLLAGE_BOUNDS_FAILED", translate(_0x25f137, "canvasInteraction.grids.boundsFailed", "Unable to create collage bounds."));
      }
      const _0x618691 = calcSafeSpawnPosNearNode(state.nodes || {}, collageNodeDataFromSelection, collageNodeDataFromSelection.width, collageNodeDataFromSelection.height);
      const _0x3ff947 = {
        ...collageNodeDataFromSelection,
        x: _0x618691.x,
        y: _0x618691.y
      };
      const store = getStore(_0x25f137);
      store?.addNode?.(_0x3ff947);
      store?.setSelectedNodes?.([id]);
      _0x25f137.commit?.();
      const _0x1e9f98 = () => _0x25f137.focusNodes?.([..._0x36e6f8.imageNodeIds, id]);
      if (typeof _0x25f137.scheduleFrame === "function") {
        _0x25f137.scheduleFrame(_0x1e9f98);
      } else {
        _0x1e9f98();
      }
      showToast(_0x25f137, translate(_0x25f137, "canvasInteraction.grids.created", "Collage created."), "success");
      return {
        nodeId: id,
        sourceNodeIds: _0x36e6f8.imageNodeIds,
        node: _0x3ff947
      };
    }
  });
}
