import { buildClipboardGraphSnapshot, prepareClipboardGraphPaste } from "../clipboardGraph.js";
import { stripImageGenerationRuntimeState } from "../../core/imageTaskRuntimeState.js";
import { computeNodesWorldBounds, generateId } from "../../core/math.js";
import { validateShortcutGraph } from "./shortcutCatalog.js";
export function captureShortcutGraph(_0x31b36d, _0x5e9241 = null) {
  const state = _0x31b36d.getState();
  const set = new Set(_0x5e9241 || state.selectedNodeIds || []);
  if (!set.size) {
    throw new Error("请先在画布中选中需要保存的节点");
  }
  const _0x273653 = _0x31b36d.serialize();
  let _0x5dc404 = true;
  while (_0x5dc404) {
    _0x5dc404 = false;
    for (const _0x47d52f of _0x273653.nodes) {
      if (set.has(_0x47d52f.parentId) && !set.has(_0x47d52f.id)) {
        set.add(_0x47d52f.id);
        _0x5dc404 = true;
      }
    }
  }
  const clipboardGraphSnapshot = buildClipboardGraphSnapshot({
    nodesById: Object.fromEntries(_0x273653.nodes.map(_0x5322b4 => [_0x5322b4.id, _0x5322b4])),
    edgesById: _0x273653.edges,
    selectedIds: [...set],
    sanitizeNode: stripImageGenerationRuntimeState
  });
  for (const _0x58b1ee of clipboardGraphSnapshot.nodes) {
    if (!set.has(_0x58b1ee.parentId)) {
      _0x58b1ee.parentId = null;
    }
  }
  return validateShortcutGraph(clipboardGraphSnapshot);
}
export function prepareShortcutGraph(_0x30c60a, _0x33bc0b) {
  validateShortcutGraph(_0x30c60a);
  const nodesWorldBounds = computeNodesWorldBounds(Object.fromEntries(_0x30c60a.nodes.map(_0x580745 => [_0x580745.id, _0x580745])));
  const clipboardGraphPaste = prepareClipboardGraphPaste({
    graph: _0x30c60a,
    x: _0x33bc0b.x - nodesWorldBounds.width / 2,
    y: _0x33bc0b.y - nodesWorldBounds.height / 2,
    generateNodeId: () => generateId("node"),
    generateEdgeId: () => generateId("edge"),
    sanitizeNode: stripImageGenerationRuntimeState
  });
  return clipboardGraphPaste;
}
export function insertShortcutGraph({
  store: _0x2271a3,
  graph: _0x1e1c1a,
  center: _0x54471e,
  commit: _0x5978db
}) {
  const shortcutGraph = prepareShortcutGraph(_0x1e1c1a, _0x54471e);
  const _0x17d8af = [...(_0x2271a3.getState().selectedNodeIds || [])];
  _0x2271a3.batch(() => {
    try {
      shortcutGraph.nodes.forEach(_0x583fd8 => _0x2271a3.addNode(_0x583fd8));
      shortcutGraph.edges.forEach(_0x2501ee => _0x2271a3.addEdge(_0x2501ee));
      _0x2271a3.setSelectedNodes(shortcutGraph.newIds);
    } catch (error_7084ce) {
      _0x2271a3.deleteNodes(shortcutGraph.newIds);
      _0x2271a3.setSelectedNodes(_0x17d8af);
      throw error_7084ce;
    }
  });
  _0x5978db();
  return shortcutGraph.newIds;
}
