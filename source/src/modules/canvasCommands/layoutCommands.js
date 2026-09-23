import { buildNodeOffsetPlan, computeAlignTargets, computeArrangeColumnTargets, computeArrangeGridTargets, computeArrangeRowTargets, computeDistributeTargets, computeMoveNearNodeTargets, computeSelectionBounds, getAlignableSelectionNodes, resolveArrangeGridColumns } from "../../core/math.js";
import { createCanvasCommandError } from "./commandRegistry.js";
const ALIGN_MODES = new Set(["left", "h-center", "right", "top", "v-center", "bottom"]);
const DISTRIBUTE_AXES = new Set(["horizontal", "vertical"]);
const MOVE_NEAR_PLACEMENTS = new Set(["left", "right", "top", "bottom"]);
function getState(_0x4b61d0) {
  return _0x4b61d0.store?.getStateRaw?.() || _0x4b61d0.store?.getState?.() || {};
}
function normalizeNodeIds(_0x43c23f = {}, _0x3a9c21 = {}, {
  min = 2
} = {}) {
  const state = getState(_0x3a9c21);
  const nodes = state.nodes || {};
  const _0xe6bac9 = Array.isArray(_0x43c23f.ids) && _0x43c23f.ids.length > 0 ? _0x43c23f.ids : state.selectedNodeIds || [];
  const _0x3e5592 = [];
  const set = new Set();
  for (const _0x30fb03 of _0xe6bac9) {
    const _0x4dfcd7 = String(_0x30fb03 || "").trim();
    if (!_0x4dfcd7 || set.has(_0x4dfcd7)) {
      continue;
    }
    if (!nodes[_0x4dfcd7]) {
      throw createCanvasCommandError("NODE_NOT_FOUND", "Canvas node not found: " + _0x4dfcd7, {
        nodeId: _0x4dfcd7
      });
    }
    _0x3e5592.push(_0x4dfcd7);
    set.add(_0x4dfcd7);
  }
  if (_0x3e5592.length < min) {
    throw createCanvasCommandError("INSUFFICIENT_NODES", "At least " + min + " canvas node(s) are required.");
  }
  return _0x3e5592;
}
function normalizeGap(_0x167d7c, _0x26b777) {
  if (_0x167d7c === undefined || _0x167d7c === null || _0x167d7c === "") {
    const _0x46bcfc = Number(_0x26b777.ui?.alignDistributeGap);
    if (Number.isFinite(_0x46bcfc) && _0x46bcfc >= 0) {
      return _0x46bcfc;
    } else {
      return undefined;
    }
  }
  const _0x276025 = Number(_0x167d7c);
  if (!Number.isFinite(_0x276025) || _0x276025 < 0) {
    throw createCanvasCommandError("INVALID_DISTRIBUTE_GAP", "layout.distribute gap must be a non-negative number.");
  }
  return _0x276025;
}
function normalizeOptionalGap(_0x12888c, _0x40789e = 40) {
  if (_0x12888c === undefined || _0x12888c === null || _0x12888c === "") {
    return _0x40789e;
  }
  const _0x30373a = Number(_0x12888c);
  if (!Number.isFinite(_0x30373a) || _0x30373a < 0) {
    throw createCanvasCommandError("INVALID_LAYOUT_GAP", "Layout gap must be a non-negative number.");
  }
  return _0x30373a;
}
function normalizePositiveInteger(_0x2cb96c, _0x10e061) {
  if (_0x2cb96c === undefined || _0x2cb96c === null || _0x2cb96c === "") {
    return _0x10e061;
  }
  const _0x22c077 = Number(_0x2cb96c);
  if (!Number.isFinite(_0x22c077) || _0x22c077 <= 0) {
    throw createCanvasCommandError("INVALID_LAYOUT_COLUMNS", "layout.arrangeGrid columns must be a positive number.");
  }
  return Math.trunc(_0x22c077);
}
function applyTargetPositions(_0x18b371, _0x37270f) {
  const state = getState(_0x18b371);
  const _0x2d1b44 = Object.fromEntries(Object.entries(_0x37270f || {}).filter(([_0x159e4f, _0x47ac77]) => state.nodes?.[_0x159e4f] && _0x47ac77).map(([_0x153e09, _0x42963d]) => [_0x153e09, {
    x: Number(_0x42963d.x),
    y: Number(_0x42963d.y)
  }]));
  const nodeOffsetPlan = buildNodeOffsetPlan(state.nodes || {}, _0x37270f);
  const _0x2d2045 = Object.keys(nodeOffsetPlan);
  if (_0x2d2045.length === 0) {
    return {
      movedIds: _0x2d2045,
      positions: _0x2d1b44
    };
  }
  const store = _0x18b371.store || _0x18b371.graphStore;
  const _0x1457d8 = () => store?.moveNodesByOffsets?.(nodeOffsetPlan);
  if (typeof store?.batch === "function") {
    store.batch(_0x1457d8);
  } else {
    _0x1457d8();
  }
  _0x18b371.commit?.();
  return {
    movedIds: _0x2d2045,
    positions: _0x2d1b44
  };
}
function getAlignableItems(_0x4ca2e5, _0x1095ef) {
  const state = getState(_0x4ca2e5);
  const alignableSelectionNodes = getAlignableSelectionNodes(state.nodes || {}, _0x1095ef);
  if (alignableSelectionNodes.length < 2) {
    throw createCanvasCommandError("INSUFFICIENT_ALIGNABLE_NODES", "At least two alignable canvas nodes are required.");
  }
  return alignableSelectionNodes;
}
export function registerLayoutCommands(_0xf8cf2d) {
  _0xf8cf2d.register({
    id: "layout.align",
    description: "Align canvas nodes.",
    riskLevel: "safe",
    argsSchema: {
      required: ["mode"],
      properties: {
        ids: {
          type: "array",
          items: {
            type: "string"
          }
        },
        mode: {
          type: "string",
          enum: Array.from(ALIGN_MODES)
        }
      },
      selectionFallback: true
    },
    capabilitySchema: {
      reads: ["nodes", "selection"],
      writes: ["nodes"],
      selectionFallback: true
    },
    returnSchema: {
      aliasFields: ["ids", "movedIds", "mode"]
    },
    validate(_0x339b74 = {}, _0x5eb095 = {}) {
      const _0x201fcb = String(_0x339b74.mode || "").trim();
      if (!ALIGN_MODES.has(_0x201fcb)) {
        return {
          ok: false,
          errorCode: "INVALID_ALIGN_MODE",
          message: "Unsupported layout.align mode: " + (_0x201fcb || "(empty)")
        };
      }
      try {
        return {
          args: {
            ids: normalizeNodeIds(_0x339b74, _0x5eb095),
            mode: _0x201fcb
          }
        };
      } catch (error_e1d1c8) {
        return {
          ok: false,
          errorCode: error_e1d1c8.errorCode || "INVALID_ALIGN_SELECTION",
          message: error_e1d1c8.message
        };
      }
    },
    execute(_0x11e0c5, _0x2a30f9) {
      const alignableItems = getAlignableItems(_0x2a30f9, _0x11e0c5.ids);
      const selectionBounds = computeSelectionBounds(alignableItems);
      const alignTargets = computeAlignTargets(alignableItems, _0x11e0c5.mode, selectionBounds);
      const targetPositions = applyTargetPositions(_0x2a30f9, alignTargets);
      return {
        ids: _0x11e0c5.ids,
        movedIds: targetPositions.movedIds,
        positions: targetPositions.positions,
        mode: _0x11e0c5.mode
      };
    }
  });
  _0xf8cf2d.register({
    id: "layout.distribute",
    description: "Distribute canvas nodes.",
    riskLevel: "safe",
    argsSchema: {
      required: ["axis"],
      properties: {
        ids: {
          type: "array",
          items: {
            type: "string"
          }
        },
        axis: {
          type: "string",
          enum: Array.from(DISTRIBUTE_AXES)
        },
        gap: {
          type: "number"
        }
      },
      defaults: {
        gap: "ui.alignDistributeGap"
      },
      selectionFallback: true
    },
    capabilitySchema: {
      reads: ["nodes", "selection", "ui.alignDistributeGap"],
      writes: ["nodes"],
      selectionFallback: true
    },
    returnSchema: {
      aliasFields: ["ids", "movedIds", "axis", "gap"]
    },
    validate(_0x36f900 = {}, _0x2ecd1a = {}) {
      const _0x512386 = String(_0x36f900.axis || "").trim();
      if (!DISTRIBUTE_AXES.has(_0x512386)) {
        return {
          ok: false,
          errorCode: "INVALID_DISTRIBUTE_AXIS",
          message: "Unsupported layout.distribute axis: " + (_0x512386 || "(empty)")
        };
      }
      try {
        const state = getState(_0x2ecd1a);
        return {
          args: {
            ids: normalizeNodeIds(_0x36f900, _0x2ecd1a),
            axis: _0x512386,
            gap: normalizeGap(_0x36f900.gap, state)
          }
        };
      } catch (error_2aae82) {
        return {
          ok: false,
          errorCode: error_2aae82.errorCode || "INVALID_DISTRIBUTE_SELECTION",
          message: error_2aae82.message
        };
      }
    },
    execute(_0x584fdc, _0x214bec) {
      const alignableItems = getAlignableItems(_0x214bec, _0x584fdc.ids);
      const distributeTargets = computeDistributeTargets(alignableItems, _0x584fdc.axis, _0x584fdc.gap);
      const targetPositions = applyTargetPositions(_0x214bec, distributeTargets);
      return {
        ids: _0x584fdc.ids,
        movedIds: targetPositions.movedIds,
        positions: targetPositions.positions,
        axis: _0x584fdc.axis,
        gap: _0x584fdc.gap
      };
    }
  });
  _0xf8cf2d.register({
    id: "layout.arrangeRow",
    description: "Arrange canvas nodes in a row.",
    riskLevel: "safe",
    argsSchema: {
      properties: {
        ids: {
          type: "array",
          items: {
            type: "string"
          }
        },
        gap: {
          type: "number"
        },
        align: {
          type: "string"
        }
      },
      defaults: {
        gap: 40,
        align: "top"
      },
      selectionFallback: true
    },
    capabilitySchema: {
      reads: ["nodes", "selection"],
      writes: ["nodes"],
      selectionFallback: true
    },
    returnSchema: {
      aliasFields: ["ids", "movedIds", "gap"]
    },
    validate(_0x540a52 = {}, _0x4d3e58 = {}) {
      try {
        return {
          args: {
            ids: normalizeNodeIds(_0x540a52, _0x4d3e58),
            gap: normalizeOptionalGap(_0x540a52.gap, 40),
            align: String(_0x540a52.align || "top").trim()
          }
        };
      } catch (error_5c0e2f) {
        return {
          ok: false,
          errorCode: error_5c0e2f.errorCode || "INVALID_ARRANGE_ROW",
          message: error_5c0e2f.message
        };
      }
    },
    execute(_0x3882ad, _0x2d71a8) {
      const alignableItems = getAlignableItems(_0x2d71a8, _0x3882ad.ids);
      const arrangeRowTargets = computeArrangeRowTargets(alignableItems, {
        gap: _0x3882ad.gap,
        align: _0x3882ad.align
      });
      const targetPositions = applyTargetPositions(_0x2d71a8, arrangeRowTargets);
      return {
        ids: _0x3882ad.ids,
        movedIds: targetPositions.movedIds,
        positions: targetPositions.positions,
        gap: _0x3882ad.gap,
        align: _0x3882ad.align
      };
    }
  });
  _0xf8cf2d.register({
    id: "layout.arrangeColumn",
    description: "Arrange canvas nodes in a column.",
    riskLevel: "safe",
    argsSchema: {
      properties: {
        ids: {
          type: "array",
          items: {
            type: "string"
          }
        },
        gap: {
          type: "number"
        },
        align: {
          type: "string"
        }
      },
      defaults: {
        gap: 40,
        align: "left"
      },
      selectionFallback: true
    },
    capabilitySchema: {
      reads: ["nodes", "selection"],
      writes: ["nodes"],
      selectionFallback: true
    },
    returnSchema: {
      aliasFields: ["ids", "movedIds", "gap"]
    },
    validate(_0x4f0ee1 = {}, _0x7faa8b = {}) {
      try {
        return {
          args: {
            ids: normalizeNodeIds(_0x4f0ee1, _0x7faa8b),
            gap: normalizeOptionalGap(_0x4f0ee1.gap, 40),
            align: String(_0x4f0ee1.align || "left").trim()
          }
        };
      } catch (error_36bb72) {
        return {
          ok: false,
          errorCode: error_36bb72.errorCode || "INVALID_ARRANGE_COLUMN",
          message: error_36bb72.message
        };
      }
    },
    execute(_0x364867, _0x4578b4) {
      const alignableItems = getAlignableItems(_0x4578b4, _0x364867.ids);
      const arrangeColumnTargets = computeArrangeColumnTargets(alignableItems, {
        gap: _0x364867.gap,
        align: _0x364867.align
      });
      const targetPositions = applyTargetPositions(_0x4578b4, arrangeColumnTargets);
      return {
        ids: _0x364867.ids,
        movedIds: targetPositions.movedIds,
        positions: targetPositions.positions,
        gap: _0x364867.gap,
        align: _0x364867.align
      };
    }
  });
  _0xf8cf2d.register({
    id: "layout.arrangeGrid",
    description: "Arrange canvas nodes in a grid.",
    riskLevel: "safe",
    argsSchema: {
      properties: {
        ids: {
          type: "array",
          items: {
            type: "string"
          }
        },
        columns: {
          type: "number"
        },
        gap: {
          type: "number"
        },
        gapX: {
          type: "number"
        },
        gapY: {
          type: "number"
        }
      },
      defaults: {
        gapX: 40,
        gapY: 40
      },
      selectionFallback: true
    },
    capabilitySchema: {
      reads: ["nodes", "selection", "edges"],
      writes: ["nodes"],
      selectionFallback: true
    },
    returnSchema: {
      aliasFields: ["ids", "movedIds", "columns", "gapX", "gapY"]
    },
    validate(_0x32121e = {}, _0x2794e2 = {}) {
      try {
        return {
          args: {
            ids: normalizeNodeIds(_0x32121e, _0x2794e2),
            columns: normalizePositiveInteger(_0x32121e.columns, undefined),
            gapX: normalizeOptionalGap(_0x32121e.gapX ?? _0x32121e.gap, 40),
            gapY: normalizeOptionalGap(_0x32121e.gapY ?? _0x32121e.gap, 40)
          }
        };
      } catch (error_512fff) {
        return {
          ok: false,
          errorCode: error_512fff.errorCode || "INVALID_ARRANGE_GRID",
          message: error_512fff.message
        };
      }
    },
    execute(_0x30e4f0, _0x3dd5f7) {
      const state = getState(_0x3dd5f7);
      const alignableItems = getAlignableItems(_0x3dd5f7, _0x30e4f0.ids);
      const _0xd55e44 = Object.values(state.edges || {});
      const arrangeGridColumns = resolveArrangeGridColumns(alignableItems, {
        columns: _0x30e4f0.columns,
        gapX: _0x30e4f0.gapX,
        gapY: _0x30e4f0.gapY,
        relations: _0xd55e44
      });
      const arrangeGridTargets = computeArrangeGridTargets(alignableItems, {
        columns: arrangeGridColumns,
        gapX: _0x30e4f0.gapX,
        gapY: _0x30e4f0.gapY,
        relations: _0xd55e44
      });
      const targetPositions = applyTargetPositions(_0x3dd5f7, arrangeGridTargets);
      return {
        ids: _0x30e4f0.ids,
        movedIds: targetPositions.movedIds,
        positions: targetPositions.positions,
        columns: arrangeGridColumns,
        gapX: _0x30e4f0.gapX,
        gapY: _0x30e4f0.gapY
      };
    }
  });
  _0xf8cf2d.register({
    id: "layout.moveNearNode",
    description: "Move canvas nodes near another node.",
    riskLevel: "safe",
    argsSchema: {
      required: ["anchorId"],
      properties: {
        ids: {
          type: "array",
          items: {
            type: "string"
          }
        },
        anchorId: {
          type: "string"
        },
        targetId: {
          type: "string"
        },
        placement: {
          type: "string",
          enum: Array.from(MOVE_NEAR_PLACEMENTS)
        },
        gap: {
          type: "number"
        }
      },
      defaults: {
        placement: "right",
        gap: 40
      },
      selectionFallback: true
    },
    capabilitySchema: {
      reads: ["nodes", "selection"],
      writes: ["nodes"],
      selectionFallback: true
    },
    returnSchema: {
      aliasFields: ["ids", "anchorId", "movedIds", "placement", "gap"]
    },
    validate(_0x43d830 = {}, _0x29e62b = {}) {
      const _0x1ef07 = String(_0x43d830.anchorId || _0x43d830.targetId || "").trim();
      const _0x46f4df = String(_0x43d830.placement || "right").trim();
      if (!MOVE_NEAR_PLACEMENTS.has(_0x46f4df)) {
        return {
          ok: false,
          errorCode: "INVALID_MOVE_NEAR_PLACEMENT",
          message: "Unsupported layout.moveNearNode placement: " + (_0x46f4df || "(empty)")
        };
      }
      try {
        const _0x4f6ba4 = normalizeNodeIds(_0x43d830, _0x29e62b, {
          min: 1
        }).filter(_0x990c29 => _0x990c29 !== _0x1ef07);
        if (!_0x1ef07) {
          throw createCanvasCommandError("MISSING_ANCHOR_NODE_ID", "layout.moveNearNode requires anchorId.");
        }
        if (!getState(_0x29e62b).nodes?.[_0x1ef07]) {
          throw createCanvasCommandError("NODE_NOT_FOUND", "Canvas node not found: " + _0x1ef07);
        }
        if (_0x4f6ba4.length === 0) {
          throw createCanvasCommandError("INSUFFICIENT_NODES", "layout.moveNearNode requires at least one movable node.");
        }
        return {
          args: {
            ids: _0x4f6ba4,
            anchorId: _0x1ef07,
            placement: _0x46f4df,
            gap: normalizeOptionalGap(_0x43d830.gap, 40)
          }
        };
      } catch (error_56dc53) {
        return {
          ok: false,
          errorCode: error_56dc53.errorCode || "INVALID_MOVE_NEAR_NODE",
          message: error_56dc53.message
        };
      }
    },
    execute(_0x50fd30, _0x192aa0) {
      const state = getState(_0x192aa0);
      const alignableSelectionNodes = getAlignableSelectionNodes(state.nodes || {}, _0x50fd30.ids);
      const [_0x4d9000] = getAlignableSelectionNodes(state.nodes || {}, [_0x50fd30.anchorId]);
      if (!_0x4d9000 || alignableSelectionNodes.length === 0) {
        throw createCanvasCommandError("INSUFFICIENT_ALIGNABLE_NODES", "layout.moveNearNode requires alignable nodes.");
      }
      const moveNearNodeTargets = computeMoveNearNodeTargets(alignableSelectionNodes, _0x4d9000, {
        placement: _0x50fd30.placement,
        gap: _0x50fd30.gap
      });
      const targetPositions = applyTargetPositions(_0x192aa0, moveNearNodeTargets);
      return {
        ids: _0x50fd30.ids,
        anchorId: _0x50fd30.anchorId,
        movedIds: targetPositions.movedIds,
        positions: targetPositions.positions,
        placement: _0x50fd30.placement,
        gap: _0x50fd30.gap
      };
    }
  });
}
