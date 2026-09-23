import { findAvailablePosition, generateId } from "../../core/math.js";
import { buildQuickCreateStoryboardCells, buildStoryboardNodePayload, computeQuickCreateStoryboardSize, computePreparedStoryboardSize, resolveNearestStoryboardAspect, resolveStoryboardSourceImageRef } from "../../core/storyboardFactory.js";
import { calcSafeSpawnPosNearNode } from "../nodeSpawn.js";
import { createCanvasCommandError } from "./commandRegistry.js";
const IMAGE_NODE_TYPES = new Set(["source-image", "ai-image", "image"]);
const MAX_STORYBOARD_CELLS = 100;
function getState(_0x5699b0) {
  return _0x5699b0.store?.getStateRaw?.() || _0x5699b0.store?.getState?.() || {};
}
function getStore(_0x5b9c20) {
  return _0x5b9c20.graphStore || _0x5b9c20.store;
}
function getNode(_0x1cc97f, _0x56c624) {
  const _0x4c4721 = String(_0x56c624 || "").trim();
  if (_0x4c4721) {
    return getState(_0x1cc97f).nodes?.[_0x4c4721] || null;
  } else {
    return null;
  }
}
function getSelectedNodeIds(_0x2944e5) {
  const selectedNodeIds = getState(_0x2944e5).selectedNodeIds;
  if (Array.isArray(selectedNodeIds)) {
    return selectedNodeIds.map(_0x55d699 => String(_0x55d699 || "").trim()).filter(Boolean);
  } else {
    return [];
  }
}
function isImageNode(_0x5221aa) {
  return IMAGE_NODE_TYPES.has(String(_0x5221aa?.type || "").trim());
}
function trimString(_0x484f70) {
  if (typeof _0x484f70 === "string") {
    return _0x484f70.trim();
  } else {
    return "";
  }
}
function firstString(..._0x6b7b5) {
  for (const _0x34396f of _0x6b7b5) {
    const _0x5e798c = trimString(_0x34396f);
    if (_0x5e798c) {
      return _0x5e798c;
    }
  }
  return "";
}
function positiveNumber(..._0x9b843c) {
  for (const _0x411ecc of _0x9b843c) {
    const _0x2ca6cb = Number(_0x411ecc);
    if (Number.isFinite(_0x2ca6cb) && _0x2ca6cb > 0) {
      return _0x2ca6cb;
    }
  }
  return 0;
}
function positiveInt(_0x2fef1c, _0xcacdaf, {
  min = 1,
  max = 12
} = {}) {
  const _0x58230c = Number(_0x2fef1c);
  const _0x4ae192 = Number.isFinite(_0x58230c) ? Math.trunc(_0x58230c) : _0xcacdaf;
  return Math.max(min, Math.min(max, _0x4ae192));
}
function pickMainImage(_0x160e63 = {}) {
  const _0x3ba296 = Array.isArray(_0x160e63.images) ? _0x160e63.images : [];
  if (_0x3ba296.length === 0) {
    return null;
  }
  const _0x44cfcf = Math.max(0, Math.trunc(Number(_0x160e63.mainImageIndex) || 0));
  return _0x3ba296[_0x44cfcf] || _0x3ba296[0] || null;
}
function resolveImageNodeAsset(asset = {}) {
  const mainImage = pickMainImage(asset) || {};
  const _0x263edb = firstString(mainImage.localPath, mainImage.originalLocalPath, mainImage.displayLocalPath, asset.localPath, asset.originalLocalPath, asset.displayLocalPath);
  const _0x459c1a = firstString(mainImage.thumbLocalPath, asset.thumbLocalPath);
  const _0x337876 = firstString(mainImage.imageUrl, mainImage.url, mainImage.sourceUrl, mainImage.thumbUrl, mainImage.capturePreviewUrl, asset.imageUrl, asset.url, asset.sourceUrl, asset.src, asset.thumbUrl, asset.capturePreviewUrl);
  const _0x393f7f = positiveNumber(mainImage.originalWidth, mainImage.imageWidth, mainImage.width, mainImage.naturalWidth, asset.originalWidth, asset.imageWidth, asset.imgWidth, asset.naturalWidth, asset.width);
  const _0x573bb6 = positiveNumber(mainImage.originalHeight, mainImage.imageHeight, mainImage.height, mainImage.naturalHeight, asset.originalHeight, asset.imageHeight, asset.imgHeight, asset.naturalHeight, asset.height);
  return {
    localPath: _0x263edb,
    thumbLocalPath: _0x459c1a,
    url: _0x263edb ? "" : _0x337876,
    width: _0x393f7f,
    height: _0x573bb6,
    hasAsset: Boolean(_0x263edb || _0x459c1a || _0x337876)
  };
}
function resolveStoryboardSourceIds(_0x4faece = {}, _0x520252 = {}) {
  const isArray = Array.isArray(_0x4faece.ids) && _0x4faece.ids.length > 0;
  const _0x291750 = Boolean(String(_0x4faece.nodeId || "").trim());
  const _0x45f8e7 = isArray ? _0x4faece.ids : _0x291750 ? [_0x4faece.nodeId] : getSelectedNodeIds(_0x520252).filter(_0x1f7ebc => isImageNode(getNode(_0x520252, _0x1f7ebc)));
  const _0x4144d8 = [];
  const set = new Set();
  for (const _0xd6a6cf of _0x45f8e7) {
    const _0x3682cd = String(_0xd6a6cf || "").trim();
    if (!_0x3682cd || set.has(_0x3682cd)) {
      continue;
    }
    const node = getNode(_0x520252, _0x3682cd);
    if (!node) {
      throw createCanvasCommandError("NODE_NOT_FOUND", "Canvas node not found: " + _0x3682cd, {
        nodeId: _0x3682cd
      });
    }
    if (!isImageNode(node)) {
      throw createCanvasCommandError("UNSUPPORTED_NODE_TYPE", "storyboard.createFromImages does not support node type: " + (node.type || "(unknown)"), {
        nodeId: _0x3682cd,
        nodeType: node.type
      });
    }
    _0x4144d8.push(_0x3682cd);
    set.add(_0x3682cd);
  }
  if (_0x4144d8.length === 0) {
    throw createCanvasCommandError("MISSING_IMAGE_NODES", "storyboard.createFromImages requires image node ids or selected image nodes.");
  }
  if (_0x4144d8.length > MAX_STORYBOARD_CELLS) {
    throw createCanvasCommandError("TOO_MANY_STORYBOARD_CELLS", "storyboard.createFromImages supports up to " + MAX_STORYBOARD_CELLS + " image nodes.", {
      count: _0x4144d8.length,
      max: MAX_STORYBOARD_CELLS
    });
  }
  return _0x4144d8;
}
function normalizeOrder(_0x76cba0 = "") {
  const _0x38c4a4 = String(_0x76cba0 || "").trim().toLowerCase();
  if (_0x38c4a4 === "visual" || _0x38c4a4 === "grid" || _0x38c4a4 === "reading") {
    return "visual";
  }
  if (_0x38c4a4 === "left-to-right" || _0x38c4a4 === "x" || _0x38c4a4 === "horizontal") {
    return "left-to-right";
  }
  if (_0x38c4a4 === "top-to-bottom" || _0x38c4a4 === "y" || _0x38c4a4 === "vertical") {
    return "top-to-bottom";
  }
  return "selection";
}
function sortImageIds(_0x4f9a31 = [], _0x2be442 = {}, _0x219822 = "selection") {
  const order = normalizeOrder(_0x219822);
  if (order === "selection" || _0x4f9a31.length <= 1) {
    return _0x4f9a31;
  }
  const nodes = getState(_0x2be442).nodes || {};
  return [..._0x4f9a31].sort((_0x1f2af4, _0x5a79f0) => {
    const _0x347e24 = nodes[_0x1f2af4] || {};
    const _0x3ad091 = nodes[_0x5a79f0] || {};
    const _0x1a7ff8 = Number(_0x347e24.x) || 0;
    const _0x4af5e3 = Number(_0x347e24.y) || 0;
    const _0x2fde38 = Number(_0x3ad091.x) || 0;
    const _0x4bb92a = Number(_0x3ad091.y) || 0;
    if (order === "left-to-right") {
      return _0x1a7ff8 - _0x2fde38 || _0x4af5e3 - _0x4bb92a;
    }
    if (order === "top-to-bottom") {
      return _0x4af5e3 - _0x4bb92a || _0x1a7ff8 - _0x2fde38;
    }
    return _0x4af5e3 - _0x4bb92a || _0x1a7ff8 - _0x2fde38;
  });
}
function resolveGrid(_0x525468 = {}, _0x4c8401 = 1) {
  const _0x4c3bbc = Object.prototype.hasOwnProperty.call(_0x525468, "cols") || Object.prototype.hasOwnProperty.call(_0x525468, "columns");
  const _0x50665c = Object.prototype.hasOwnProperty.call(_0x525468, "rows");
  let _0x7153ed = _0x4c3bbc ? positiveInt(_0x525468.cols ?? _0x525468.columns, 0) : 0;
  let _0x18687e = _0x50665c ? positiveInt(_0x525468.rows, 0) : 0;
  if (!_0x7153ed && !_0x18687e) {
    _0x7153ed = Math.max(1, Math.ceil(Math.sqrt(_0x4c8401)));
    _0x18687e = Math.max(1, Math.ceil(_0x4c8401 / _0x7153ed));
  } else if (_0x7153ed && !_0x18687e) {
    _0x18687e = Math.max(1, Math.ceil(_0x4c8401 / _0x7153ed));
  } else if (!_0x7153ed && _0x18687e) {
    _0x7153ed = Math.max(1, Math.ceil(_0x4c8401 / _0x18687e));
  } else if (_0x7153ed * _0x18687e < _0x4c8401) {
    _0x18687e = Math.max(_0x18687e, Math.ceil(_0x4c8401 / _0x7153ed));
  }
  return {
    cols: _0x7153ed,
    rows: _0x18687e
  };
}
function buildStoryboardCells(_0xafbf73, _0xccaab7 = [], _0x5861ad = {}, _0x5e3730 = _0xccaab7.length) {
  const _0x3bff7f = [];
  for (let _0x3ec3be = 0; _0x3ec3be < _0x5e3730; _0x3ec3be += 1) {
    const _0x3a4d64 = _0xccaab7[_0x3ec3be] || "";
    const _0x3941a8 = _0x3a4d64 ? getNode(_0x5861ad, _0x3a4d64) : null;
    if (!_0x3941a8) {
      _0x3bff7f.push({
        id: _0xafbf73 + "-cell-" + (_0x3ec3be + 1),
        url: "",
        isEmpty: true
      });
      continue;
    }
    const imageNodeAsset = resolveImageNodeAsset(_0x3941a8);
    if (!imageNodeAsset.hasAsset) {
      throw createCanvasCommandError("IMAGE_ASSET_NOT_FOUND", "Image node has no usable local path or URL: " + _0x3a4d64, {
        nodeId: _0x3a4d64
      });
    }
    _0x3bff7f.push({
      id: _0xafbf73 + "-cell-" + (_0x3ec3be + 1),
      localPath: imageNodeAsset.localPath || null,
      thumbLocalPath: imageNodeAsset.thumbLocalPath || null,
      url: imageNodeAsset.url,
      originalWidth: imageNodeAsset.width || null,
      originalHeight: imageNodeAsset.height || null,
      imageWidth: imageNodeAsset.width || null,
      imageHeight: imageNodeAsset.height || null,
      storyboardSourceNodeId: _0x3a4d64,
      storyboardExtractedCell: true,
      storyboardLockedCell: true,
      isEmpty: false
    });
  }
  return _0x3bff7f;
}
function getFirstAssetSize(_0x31ea6b = [], _0x122fc4 = {}) {
  for (const _0x4ee75f of _0x31ea6b) {
    const imageNodeAsset = resolveImageNodeAsset(getNode(_0x122fc4, _0x4ee75f) || {});
    if (imageNodeAsset.width > 0 && imageNodeAsset.height > 0) {
      return {
        width: imageNodeAsset.width,
        height: imageNodeAsset.height
      };
    }
  }
  return {
    width: 1,
    height: 1
  };
}
function resolveStoryboardPosition(_0x1fc9b9 = {}, _0x3342c3 = {}, node2 = {}, _0x147272 = []) {
  const _0x1260f4 = Number(_0x1fc9b9.x);
  const _0x2dfb1e = Number(_0x1fc9b9.y);
  if (Number.isFinite(_0x1260f4) && Number.isFinite(_0x2dfb1e)) {
    return {
      x: _0x1260f4,
      y: _0x2dfb1e
    };
  }
  const nodes = getState(_0x3342c3).nodes || {};
  const node = getNode(_0x3342c3, _0x147272[0]) || {};
  const _0x310518 = (Number(node.x) || 0) + Math.max(0, Number(node.width) || 0) + 80;
  const _0x276e8f = Number(node.y) || 0;
  return findAvailablePosition(nodes, _0x310518, _0x276e8f, Math.max(1, Number(node2.width) || 1), Math.max(1, Number(node2.height) || 1), 40, "right");
}
export function registerStoryboardCommands(_0x355f20) {
  _0x355f20.register({
    id: "storyboard.createFromImages",
    description: "Create a storyboard node from existing image nodes.",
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
        },
        name: {
          type: "string"
        },
        cols: {
          type: "number"
        },
        columns: {
          type: "number"
        },
        rows: {
          type: "number"
        },
        orderBy: {
          type: "string"
        },
        x: {
          type: "number"
        },
        y: {
          type: "number"
        }
      },
      defaults: {
        orderBy: "selection",
        placement: "right-of-first-image"
      },
      selectionFallback: true
    },
    capabilitySchema: {
      reads: ["nodes", "selection"],
      writes: ["nodes", "selection"],
      selectionFallback: true,
      requiresMountedRuntime: false
    },
    returnSchema: {
      aliasFields: ["nodeId", "node", "sourceNodeIds", "cols", "rows", "cellCount"]
    },
    validate(_0x464137 = {}, _0x556d2e = {}) {
      try {
        const _0xdd2263 = sortImageIds(resolveStoryboardSourceIds(_0x464137, _0x556d2e), _0x556d2e, _0x464137.orderBy);
        const grid = resolveGrid(_0x464137, _0xdd2263.length);
        return {
          args: {
            ..._0x464137,
            ids: _0xdd2263,
            cols: grid.cols,
            rows: grid.rows,
            name: String(_0x464137.name || "Storyboard").trim() || "Storyboard"
          }
        };
      } catch (error_c4dd73) {
        return {
          ok: false,
          errorCode: error_c4dd73.errorCode || "INVALID_STORYBOARD_IMAGES",
          message: error_c4dd73.message || "Invalid storyboard image nodes.",
          details: error_c4dd73.details
        };
      }
    },
    execute(_0x433c46, _0x4624d5) {
      const store = getStore(_0x4624d5);
      const id = generateId("storyboard");
      const firstAssetSize = getFirstAssetSize(_0x433c46.ids, _0x4624d5);
      const nearestStoryboardAspect = resolveNearestStoryboardAspect(firstAssetSize.width, firstAssetSize.height);
      const preparedStoryboardSize = computePreparedStoryboardSize({
        aspectLabel: nearestStoryboardAspect,
        cols: _0x433c46.cols,
        rows: _0x433c46.rows,
        sourceWidth: firstAssetSize.width,
        sourceHeight: firstAssetSize.height
      });
      const storyboardPosition = resolveStoryboardPosition(_0x433c46, _0x4624d5, preparedStoryboardSize, _0x433c46.ids);
      const storyboardCells = buildStoryboardCells(id, _0x433c46.ids, _0x4624d5, _0x433c46.cols * _0x433c46.rows);
      const storyboardNodePayload = buildStoryboardNodePayload({
        id: id,
        name: _0x433c46.name,
        x: storyboardPosition.x,
        y: storyboardPosition.y,
        width: preparedStoryboardSize.width,
        height: preparedStoryboardSize.height,
        cols: _0x433c46.cols,
        rows: _0x433c46.rows,
        aspectRatio: nearestStoryboardAspect,
        cells: storyboardCells,
        isEditing: false
      });
      const _0x1901a8 = () => {
        store?.addNode?.(storyboardNodePayload);
        store?.setSelectedNodes?.([id]);
      };
      if (typeof store?.batch === "function") {
        store.batch(_0x1901a8);
      } else {
        _0x1901a8();
      }
      _0x4624d5.commit?.();
      return {
        nodeId: id,
        node: storyboardNodePayload,
        sourceNodeIds: [..._0x433c46.ids],
        cols: _0x433c46.cols,
        rows: _0x433c46.rows,
        cellCount: storyboardCells.length
      };
    }
  });
  _0x355f20.register({
    id: "storyboard.createGridFromNode",
    description: "Create a repeated-image storyboard grid next to one canvas node.",
    riskLevel: "safe",
    argsSchema: {
      required: ["sourceId", "cols", "rows"],
      properties: {
        sourceId: {
          type: "string"
        },
        name: {
          type: "string"
        },
        cols: {
          type: "number"
        },
        rows: {
          type: "number"
        },
        baseShortSide: {
          type: "number"
        }
      },
      defaults: {
        baseShortSide: 400,
        placement: "right-of-source"
      }
    },
    capabilitySchema: {
      reads: ["nodes"],
      writes: ["nodes", "selection"]
    },
    returnSchema: {
      aliasFields: ["nodeId", "node", "sourceId", "cols", "rows", "cellCount"]
    },
    validate(_0x159af9 = {}, _0x277ffd = {}) {
      const _0x51a5d4 = String(_0x159af9.sourceId || "").trim();
      const node = getNode(_0x277ffd, _0x51a5d4);
      if (!_0x51a5d4 || !node) {
        return {
          ok: false,
          errorCode: "NODE_NOT_FOUND",
          message: "Canvas node not found: " + (_0x51a5d4 || "(empty)")
        };
      }
      if (!resolveStoryboardSourceImageRef(node)) {
        return {
          ok: false,
          errorCode: "IMAGE_ASSET_NOT_FOUND",
          message: "Canvas node has no storyboard-compatible image: " + _0x51a5d4
        };
      }
      return {
        args: {
          ..._0x159af9,
          sourceId: _0x51a5d4,
          name: String(_0x159af9.name || "Storyboard").trim() || "Storyboard",
          cols: positiveInt(_0x159af9.cols, 2),
          rows: positiveInt(_0x159af9.rows, 2),
          baseShortSide: positiveNumber(_0x159af9.baseShortSide, 400)
        }
      };
    },
    execute(_0x417772, _0x33070e) {
      const store = getStore(_0x33070e);
      const node = getNode(_0x33070e, _0x417772.sourceId);
      const storyboardSourceImageRef = resolveStoryboardSourceImageRef(node);
      const id = generateId("storyboard");
      const quickCreateStoryboardSize = computeQuickCreateStoryboardSize({
        sourceWidth: node.width,
        sourceHeight: node.height,
        baseShortSide: _0x417772.baseShortSide
      });
      const _0x1a60a7 = calcSafeSpawnPosNearNode(getState(_0x33070e).nodes || {}, node, quickCreateStoryboardSize.width, quickCreateStoryboardSize.height);
      const storyboardNodePayload = buildStoryboardNodePayload({
        id: id,
        name: _0x417772.name,
        x: _0x1a60a7.x,
        y: _0x1a60a7.y,
        width: quickCreateStoryboardSize.width,
        height: quickCreateStoryboardSize.height,
        cols: _0x417772.cols,
        rows: _0x417772.rows,
        aspectRatio: resolveNearestStoryboardAspect(node.width, node.height),
        cells: buildQuickCreateStoryboardCells({
          cols: _0x417772.cols,
          rows: _0x417772.rows,
          imageRef: storyboardSourceImageRef
        })
      });
      store?.addNode?.(storyboardNodePayload);
      store?.setSelectedNodes?.([id]);
      _0x33070e.commit?.();
      return {
        nodeId: id,
        node: storyboardNodePayload,
        sourceId: _0x417772.sourceId,
        cols: _0x417772.cols,
        rows: _0x417772.rows,
        cellCount: storyboardNodePayload.cells.length
      };
    }
  });
}
