import AppStoreDefault from "../core/stores/appStore.js";
import { screenToWorld, isPointInRect, isRectIntersect } from "../core/math.js";
export function getSelectedNodeIds() {
  return AppStoreDefault.getState().selectedNodeIds;
}
export function getSelectedNodes() {
  const {
    nodes: nodes,
    selectedNodeIds: selectedNodeIds
  } = AppStoreDefault.getState();
  return selectedNodeIds.map(_0x326b7a => nodes[_0x326b7a]).filter(Boolean);
}
export function getSelectionCount() {
  return AppStoreDefault.getState().selectedNodeIds.length;
}
export function isNodeSelected(_0x32f016) {
  return AppStoreDefault.getState().selectedNodeIds.includes(_0x32f016);
}
export function selectNode(_0x54df06) {
  AppStoreDefault.setSelectedNodes([_0x54df06]);
}
export function selectNodes(_0x2be378) {
  AppStoreDefault.setSelectedNodes(_0x2be378);
}
export function addToSelection(_0x2c869f) {
  const selectedNodeIds = getSelectedNodeIds();
  if (!selectedNodeIds.includes(_0x2c869f)) {
    AppStoreDefault.setSelectedNodes([...selectedNodeIds, _0x2c869f]);
  }
}
export function removeFromSelection(_0x38faf0) {
  const selectedNodeIds = getSelectedNodeIds();
  AppStoreDefault.setSelectedNodes(selectedNodeIds.filter(_0x1456a2 => _0x1456a2 !== _0x38faf0));
}
export function toggleNodeSelection(_0x40fd0b) {
  if (isNodeSelected(_0x40fd0b)) {
    removeFromSelection(_0x40fd0b);
  } else {
    addToSelection(_0x40fd0b);
  }
}
export function clearSelection() {
  AppStoreDefault.clearSelection();
}
export function selectAll() {
  const {
    nodes: nodes
  } = AppStoreDefault.getState();
  AppStoreDefault.setSelectedNodes(Object.keys(nodes));
}
export function invertSelection() {
  const {
    nodes: nodes,
    selectedNodeIds: selectedNodeIds
  } = AppStoreDefault.getState();
  const _0x17f410 = Object.keys(nodes);
  const _0x4b5582 = _0x17f410.filter(_0x4f65d4 => !selectedNodeIds.includes(_0x4f65d4));
  AppStoreDefault.setSelectedNodes(_0x4b5582);
}
export function selectByType(_0x5ecf38) {
  const {
    nodes: nodes
  } = AppStoreDefault.getState();
  const _0x3edf73 = Object.values(nodes).filter(_0x56404e => _0x56404e.type === _0x5ecf38).map(_0x54678e => _0x54678e.id);
  AppStoreDefault.setSelectedNodes(_0x3edf73);
}
export function startSelectionBox(_0x1bcb02, _0x2480c8) {
  const {
    viewport: viewport
  } = AppStoreDefault.getState();
  const _0x531d65 = screenToWorld(_0x1bcb02, _0x2480c8, viewport);
  AppStoreDefault.setSelectionBox({
    active: true,
    x1: _0x531d65.x,
    y1: _0x531d65.y,
    x2: _0x531d65.x,
    y2: _0x531d65.y
  });
}
export function updateSelectionBox(_0x49bf77, _0x5a8330) {
  const {
    viewport: viewport
  } = AppStoreDefault.getState();
  const _0x213099 = screenToWorld(_0x49bf77, _0x5a8330, viewport);
  AppStoreDefault.setSelectionBox({
    x2: _0x213099.x,
    y2: _0x213099.y
  });
}
export function endSelectionBox(_0x1d3e77 = false) {
  const {
    nodes: nodes,
    selectionBox: selectionBox,
    selectedNodeIds: selectedNodeIds
  } = AppStoreDefault.getState();
  if (!selectionBox.active) {
    return;
  }
  const _0x9d44a9 = Math.min(selectionBox.x1, selectionBox.x2);
  const _0x9ea743 = Math.max(selectionBox.x1, selectionBox.x2);
  const _0x3654d6 = Math.min(selectionBox.y1, selectionBox.y2);
  const _0x5003de = Math.max(selectionBox.y1, selectionBox.y2);
  const _0x530c1e = _0x9ea743 - _0x9d44a9;
  const _0x1713b2 = _0x5003de - _0x3654d6;
  const _0x305acd = [];
  for (const _0x17a507 of Object.values(nodes)) {
    const width = _0x17a507.width || 100;
    const height = _0x17a507.height || 100;
    if (isRectIntersect(_0x9d44a9, _0x3654d6, _0x530c1e, _0x1713b2, _0x17a507.x, _0x17a507.y, width, height)) {
      _0x305acd.push(_0x17a507.id);
    }
  }
  if (_0x1d3e77) {
    const _0x104af1 = [...new Set([...selectedNodeIds, ..._0x305acd])];
    AppStoreDefault.setSelectedNodes(_0x104af1);
  } else {
    AppStoreDefault.setSelectedNodes(_0x305acd);
  }
  AppStoreDefault.setSelectionBox({
    active: false
  });
}
export function getSelectionBox() {
  const {
    selectionBox: selectionBox
  } = AppStoreDefault.getState();
  if (selectionBox.active) {
    return selectionBox;
  } else {
    return null;
  }
}
export function isSelecting() {
  return AppStoreDefault.getState().selectionBox.active;
}
export function deleteSelectedNodes() {
  const {
    selectedNodeIds: selectedNodeIds
  } = AppStoreDefault.getState();
  selectedNodeIds.forEach(_0x4ef572 => AppStoreDefault.deleteNode(_0x4ef572));
}
export function copySelectedNodes() {
  const selectedNodes = getSelectedNodes();
  return selectedNodes.map(_0xd7d440 => ({
    ..._0xd7d440,
    id: undefined,
    parentId: null
  }));
}
export function moveSelectedNodes(_0x494198, _0x4d6b58) {
  const {
    selectedNodeIds: selectedNodeIds
  } = AppStoreDefault.getState();
  AppStoreDefault.moveNodes(selectedNodeIds, _0x494198, _0x4d6b58);
}
export function subscribeToSelection(_0x1e9984) {
  return AppStoreDefault.subscribeSelector(_0xed3d16 => _0xed3d16.selectedNodeIds, _0x308895 => _0x1e9984(_0x308895));
}
export function getSelectionCenter() {
  const selectedNodes = getSelectedNodes();
  if (selectedNodes.length === 0) {
    return null;
  }
  let _0x63b4ba = 0;
  let _0x201289 = 0;
  for (const _0x251d33 of selectedNodes) {
    _0x63b4ba += _0x251d33.x + (_0x251d33.width || 0) / 2;
    _0x201289 += _0x251d33.y + (_0x251d33.height || 0) / 2;
  }
  return {
    x: _0x63b4ba / selectedNodes.length,
    y: _0x201289 / selectedNodes.length
  };
}
export function getSelectionBounds() {
  const selectedNodes = getSelectedNodes();
  if (selectedNodes.length === 0) {
    return null;
  }
  let _0x304653 = Infinity;
  let _0x277844 = Infinity;
  let _0x2c8527 = -Infinity;
  let _0x1dab2f = -Infinity;
  for (const _0x26a960 of selectedNodes) {
    _0x304653 = Math.min(_0x304653, _0x26a960.x);
    _0x277844 = Math.min(_0x277844, _0x26a960.y);
    _0x2c8527 = Math.max(_0x2c8527, _0x26a960.x + (_0x26a960.width || 0));
    _0x1dab2f = Math.max(_0x1dab2f, _0x26a960.y + (_0x26a960.height || 0));
  }
  return {
    left: _0x304653,
    top: _0x277844,
    right: _0x2c8527,
    bottom: _0x1dab2f,
    width: _0x2c8527 - _0x304653,
    height: _0x1dab2f - _0x277844
  };
}
