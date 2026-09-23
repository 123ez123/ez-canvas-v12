export function resolveWorkspaceLibraryContextSelection(_0x1cbf61, _0x778994, _0x4f6a0e = []) {
  if (_0x778994 && _0x4f6a0e.includes(_0x1cbf61)) {
    return [..._0x4f6a0e];
  } else {
    return [_0x1cbf61];
  }
}
export function createWorkspaceAssetLibraryContextMenuItems({
  selectedCount = 0,
  selectionMode = false,
  items = []
} = {}) {
  return [{
    label: "加入到项目" + (selectionMode && selectedCount ? " (" + selectedCount + ")" : ""),
    icon: "folder-open",
    disabled: selectedCount === 0,
    subItems: items
  }];
}