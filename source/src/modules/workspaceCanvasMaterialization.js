import { findAvailablePosition } from "../core/math.js";
import { getNodeSpawnPrefs } from "./nodeSpawn.js";
function asObject(_0x2d22df) {
  if (_0x2d22df && typeof _0x2d22df === "object" && !Array.isArray(_0x2d22df)) {
    return _0x2d22df;
  } else {
    return {};
  }
}
function normalizeText(_0x403b8f) {
  return String(_0x403b8f || "").trim();
}
function withoutNodeType(_0x55c3e4) {
  const _0x2ef9e4 = {
    ...asObject(_0x55c3e4)
  };
  delete _0x2ef9e4.type;
  return _0x2ef9e4;
}
function normalizeProjectBindingPolicies(_0x3094fa) {
  const _0x3a30b4 = Array.isArray(_0x3094fa) ? _0x3094fa : [];
  if (!_0x3a30b4.length || _0x3a30b4.some(_0x231449 => typeof _0x231449?.getProjectId !== "function" || typeof _0x231449?.findProjectAnchor !== "function")) {
    throw new Error("workspace canvas materialization binding policies are incomplete");
  }
  return _0x3a30b4;
}
export function createWorkspaceCanvasMaterializationAdapter({
  canvasTabManager: _0x5bee39,
  createNodeAtCursor: _0x3950c1,
  getGraphState: _0x485596,
  getGraphSnapshot = null,
  restoreGraphSnapshot = null,
  updateNodeData: _0x8cf916,
  moveNode: _0x35bfe7,
  deleteNodes: _0x420c46 = null,
  connectNodes: _0x4289b9 = null,
  groupNodes = null,
  focusNodes: _0x384f19 = null,
  getNodeSize = () => ({}),
  projectBindingPolicies = [],
  commit = () => {}
} = {}) {
  if (typeof _0x5bee39?.addCanvas !== "function" || typeof _0x5bee39?.getActiveCanvasId !== "function" || typeof _0x3950c1 !== "function" || typeof _0x485596 !== "function" || typeof _0x8cf916 !== "function" || typeof _0x35bfe7 !== "function") {
    throw new Error("workspace canvas materialization adapter dependencies are incomplete");
  }
  const projectBindingPolicies2 = normalizeProjectBindingPolicies(projectBindingPolicies);
  const _0x526c87 = _0x24d5ec => asObject(_0x485596()?.nodes)[normalizeText(_0x24d5ec)] || null;
  const _0x517169 = (..._0xfe656d) => {
    for (const _0x18d6f4 of _0xfe656d) {
      for (const _0x20093f of projectBindingPolicies2) {
        const text = normalizeText(_0x20093f.getProjectId(_0x18d6f4));
        if (text) {
          return {
            policy: _0x20093f,
            projectId: text
          };
        }
      }
    }
    return null;
  };
  const _0x308ac6 = _0x8aa8ee => {
    const text = normalizeText(_0x8aa8ee?.projectId);
    const policy = _0x8aa8ee?.policy;
    if (!text || typeof policy?.findProjectAnchor !== "function") {
      return null;
    }
    const _0x39b4a7 = Object.values(asObject(_0x485596()?.nodes));
    return policy.findProjectAnchor({
      nodes: _0x39b4a7,
      projectId: text
    }) || null;
  };
  return {
    canvasExists(_0x5d4f71) {
      const text = normalizeText(_0x5d4f71);
      if (!text) {
        return false;
      }
      const _0x48acab = _0x5bee39.getMultiDataSnapshot?.() || {};
      if (Array.isArray(_0x48acab.canvases)) {
        return _0x48acab.canvases.some(_0x390e04 => normalizeText(_0x390e04?.id) === text);
      } else {
        return normalizeText(_0x5bee39.getActiveCanvasId()) === text;
      }
    },
    async switchCanvas(_0x9a18de) {
      const text = normalizeText(_0x9a18de);
      if (!text) {
        return false;
      }
      if (normalizeText(_0x5bee39.getActiveCanvasId()) === text) {
        return true;
      }
      if (typeof _0x5bee39.switchTo !== "function") {
        return false;
      }
      return (await _0x5bee39.switchTo(text)) !== false;
    },
    async createCanvas(_0x36ebe3) {
      await _0x5bee39.addCanvas();
      const text = normalizeText(_0x5bee39.getActiveCanvasId());
      if (!text) {
        throw new Error("新建项目画布后未获得活动画布 ID");
      }
      _0x5bee39.renameCanvas?.(text, _0x36ebe3);
      return text;
    },
    renameCanvas(_0x490378, _0x3a3c66) {
      _0x5bee39.renameCanvas?.(_0x490378, _0x3a3c66);
    },
    nodeExists(_0x298ead) {
      return Boolean(_0x526c87(_0x298ead));
    },
    getNode(_0x4b55bf) {
      return _0x526c87(_0x4b55bf);
    },
    async createNode(_0x24cb66, node = {}) {
      const text = normalizeText(node.type || _0x24cb66?.type);
      const _0x1a0543 = asObject(getNodeSize(text));
      const _0x203b3 = Number(node.width) || Number(_0x1a0543.width) || undefined;
      const _0x3f01b4 = Number(node.height) || Number(_0x1a0543.height) || undefined;
      const _0x3f3fe3 = _0x3950c1(text, _0x203b3, _0x3f01b4, _0x24cb66?.name, {
        placement: "viewport-center-sequence",
        sequenceKey: node.sequenceKey,
        skipCommit: true
      });
      if (!_0x3f3fe3?.id) {
        throw new Error("创建项目画布节点失败：" + (_0x24cb66?.name || text));
      }
      const _0x2d5b90 = withoutNodeType(_0x24cb66);
      _0x8cf916(_0x3f3fe3.id, _0x2d5b90);
      const _0x23e0d3 = _0x526c87(_0x3f3fe3.id) || {
        ..._0x3f3fe3,
        ..._0x2d5b90
      };
      const _0x18474b = _0x517169(_0x24cb66);
      const _0x3f5105 = _0x308ac6(_0x18474b) || _0x23e0d3;
      const _0x141f18 = asObject(node.position);
      const _0x61a873 = Number(_0x3f5105.x || 0) + (Number(_0x141f18.x) || 0);
      const _0x5a9b40 = Number(_0x3f5105.y || 0) + (Number(_0x141f18.y) || 0);
      const nodeSpawnPrefs = getNodeSpawnPrefs();
      const set = new Set([normalizeText(_0x3f3fe3.id), normalizeText(node.parentNodeId)].filter(Boolean));
      const _0x127f86 = Object.fromEntries(Object.entries(asObject(_0x485596()?.nodes)).filter(([_0xf33644]) => !set.has(normalizeText(_0xf33644))));
      const _0x3a71eb = nodeSpawnPrefs.direction === "down" || nodeSpawnPrefs.direction === "left" ? nodeSpawnPrefs.direction : "right";
      const _0x455836 = nodeSpawnPrefs.avoidOverlap === false ? {
        x: _0x61a873,
        y: _0x5a9b40
      } : findAvailablePosition(_0x127f86, _0x61a873, _0x5a9b40, Number(_0x23e0d3.width) || _0x203b3, Number(_0x23e0d3.height) || _0x3f01b4, Math.max(0, Number(nodeSpawnPrefs.spacing) || 0), _0x3a71eb);
      const _0x18460c = _0x455836.x - Number(_0x23e0d3.x || 0);
      const _0x2ba776 = _0x455836.y - Number(_0x23e0d3.y || 0);
      if (_0x18460c || _0x2ba776) {
        _0x35bfe7(_0x3f3fe3.id, _0x18460c, _0x2ba776);
      }
      return _0x526c87(_0x3f3fe3.id) || {
        ..._0x23e0d3,
        x: _0x455836.x,
        y: _0x455836.y
      };
    },
    async updateNode(_0x33b7b8, _0x2677a4, node = {}) {
      const text = normalizeText(_0x33b7b8);
      if (!text) {
        return null;
      }
      const _0x99fa0f = _0x526c87(text);
      const _0x575736 = Number(node.width);
      const _0x347a74 = Number(node.height);
      const _0x18f709 = {
        ...withoutNodeType(_0x2677a4),
        ...(_0x575736 > 0 ? {
          width: _0x575736
        } : {}),
        ...(_0x347a74 > 0 ? {
          height: _0x347a74
        } : {})
      };
      _0x8cf916(text, _0x18f709);
      if (node.position && _0x99fa0f) {
        const _0x41713e = _0x517169(_0x2677a4, _0x99fa0f);
        const _0x73ed18 = _0x308ac6(_0x41713e) || _0x526c87(text);
        const _0x4d2aff = asObject(node.position);
        const _0x3869ef = Number(_0x73ed18?.x || 0) + (Number(_0x4d2aff.x) || 0);
        const _0x107abc = Number(_0x73ed18?.y || 0) + (Number(_0x4d2aff.y) || 0);
        const _0x1130b5 = _0x526c87(text) || _0x99fa0f;
        const _0x56e1ec = _0x3869ef - Number(_0x1130b5?.x || 0);
        const _0x985c70 = _0x107abc - Number(_0x1130b5?.y || 0);
        if (_0x56e1ec || _0x985c70) {
          _0x35bfe7(text, _0x56e1ec, _0x985c70);
        }
      }
      return _0x526c87(text) || {
        id: text,
        ..._0x18f709
      };
    },
    deleteNodes(_0x92bf0f = []) {
      if (typeof _0x420c46 !== "function") {
        return false;
      }
      const _0x1d18ed = (Array.isArray(_0x92bf0f) ? _0x92bf0f : []).map(normalizeText).filter(_0x27c351 => _0x27c351 && _0x526c87(_0x27c351));
      if (!_0x1d18ed.length) {
        return true;
      }
      _0x420c46([...new Set(_0x1d18ed)]);
      return true;
    },
    createMutationSnapshot() {
      if (typeof getGraphSnapshot !== "function") {
        return null;
      }
      return getGraphSnapshot();
    },
    restoreMutationSnapshot(_0x4633c5) {
      if (!_0x4633c5 || typeof restoreGraphSnapshot !== "function") {
        return false;
      }
      return restoreGraphSnapshot(_0x4633c5) !== false;
    },
    async deleteCanvas(_0x48286) {
      const text = normalizeText(_0x48286);
      if (!text || typeof _0x5bee39?.deleteCanvas !== "function") {
        return false;
      }
      return (await _0x5bee39.deleteCanvas(text, {
        skipDirtyConfirm: true
      })) !== false;
    },
    setNodeParent(_0xd54fb9, _0xff7b46) {
      const text = normalizeText(_0xd54fb9);
      const text2 = normalizeText(_0xff7b46);
      if (!text || !text2) {
        return false;
      }
      if (normalizeText(_0x526c87(text)?.parentId) === text2) {
        return true;
      }
      if (typeof groupNodes !== "function") {
        return false;
      }
      const _0x2f21cd = groupNodes([text], text2);
      return _0x2f21cd !== false;
    },
    connectNodes(_0x1774b4, _0x90f014, _0x2da3ce = {}) {
      const text = normalizeText(_0x1774b4);
      const text2 = normalizeText(_0x90f014);
      if (!text || !text2) {
        return false;
      }
      const edges = _0x485596()?.edges;
      const _0x176cb2 = Array.isArray(edges) ? edges : Object.values(asObject(edges));
      const _0x2e1e20 = _0x176cb2.some(_0x5a6bd9 => normalizeText(_0x5a6bd9?.sourceId) === text && normalizeText(_0x5a6bd9?.targetId) === text2);
      if (_0x2e1e20) {
        return true;
      }
      if (typeof _0x4289b9 !== "function") {
        return false;
      }
      const _0x65b3c0 = _0x4289b9({
        sourceId: text,
        targetId: text2,
        preferredRefSlot: normalizeText(_0x2da3ce.preferredRefSlot)
      });
      return _0x65b3c0 !== false;
    },
    focusNodes(_0x3c1b10, _0x515b4f = {}) {
      if (typeof _0x384f19 !== "function") {
        return false;
      }
      const _0x4bac0b = Array.isArray(_0x3c1b10) ? _0x3c1b10.map(normalizeText).filter(Boolean) : [];
      if (!_0x4bac0b.length) {
        return false;
      }
      return _0x384f19(_0x4bac0b, _0x515b4f.padding, _0x515b4f.durationMs, _0x515b4f);
    },
    commit: commit
  };
}
