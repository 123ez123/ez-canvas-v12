function normalizeText(_0x2a2df5) {
  return String(_0x2a2df5 ?? "").trim();
}
export function getWorkspaceAssetHoverCard(_0x486737, {
  selector = "[data-workspace-asset-id], [data-workspace-asset-hover-id]"
} = {}) {
  const text = normalizeText(selector);
  if (text) {
    return _0x486737?.closest?.(text) || null;
  } else {
    return null;
  }
}
export function getWorkspaceAssetHoverCardId(_0x1ca276, {
  datasetKeys = ["workspaceAssetHoverId", "workspaceAssetId"]
} = {}) {
  for (const _0x120ddc of Array.isArray(datasetKeys) ? datasetKeys : []) {
    const text = normalizeText(_0x1ca276?.dataset?.[_0x120ddc]);
    if (text) {
      return text;
    }
  }
  return "";
}
