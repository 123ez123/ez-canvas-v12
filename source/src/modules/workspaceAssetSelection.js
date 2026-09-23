function normalizeText(_0x4fdee0) {
  return String(_0x4fdee0 ?? "").trim();
}
export function toggleWorkspaceAssetSelectAll(_0x1d714c = [], _0x1bb5fd = []) {
  const _0x45d162 = (Array.isArray(_0x1d714c) ? _0x1d714c : []).map(_0x148de5 => normalizeText(_0x148de5?.id)).filter(Boolean);
  const set = new Set((Array.isArray(_0x1bb5fd) ? _0x1bb5fd : []).map(normalizeText).filter(Boolean));
  const _0x29b089 = _0x45d162.length > 0 && _0x45d162.every(_0x51d533 => set.has(_0x51d533));
  if (_0x29b089) {
    return [];
  } else {
    return _0x45d162;
  }
}
export function toggleWorkspaceAssetSelection(_0x311a59 = [], _0x1573ad = "", _0x30d995 = false) {
  const text = normalizeText(_0x1573ad);
  const _0x2e0795 = (Array.isArray(_0x311a59) ? _0x311a59 : []).map(normalizeText).filter(Boolean);
  if (!_0x30d995 || !text) {
    return _0x2e0795;
  }
  if (_0x2e0795.includes(text)) {
    return _0x2e0795.filter(_0x1b2a54 => _0x1b2a54 !== text);
  } else {
    return [..._0x2e0795, text];
  }
}
export function resolveWorkspaceCardMultiSelection({
  selectedIds = [],
  itemId = "",
  activeItemId = "",
  selectionMode = false,
  shiftKey = false,
  enabled = true
} = {}) {
  const _0x57596d = (Array.isArray(selectedIds) ? selectedIds : []).map(normalizeText).filter(Boolean);
  const text = normalizeText(itemId);
  const _0x119dae = enabled === true && Boolean(text) && (selectionMode === true || shiftKey === true);
  if (!_0x119dae) {
    return {
      handled: false,
      selectionMode: selectionMode === true,
      selectedIds: _0x57596d
    };
  }
  if (shiftKey === true && selectionMode !== true) {
    return {
      handled: true,
      selectionMode: true,
      selectedIds: [...new Set([normalizeText(activeItemId), text].filter(Boolean))]
    };
  }
  return {
    handled: true,
    selectionMode: true,
    selectedIds: toggleWorkspaceAssetSelection(_0x57596d, text, true)
  };
}
export function renderWorkspaceAssetSelectionActions({
  selectionMode = false,
  selectedCount = 0,
  allSelected = false,
  primaryActionHtml = "",
  enterSelectionLabel = "多选",
  selectAllLabel = "全选",
  clearSelectionLabel = "取消全选"
} = {}) {
  if (!selectionMode) {
    return primaryActionHtml + "<button type=\"button\" class=\"story-secondary-button workspace-selection-trigger\" data-workspace-action=\"toggle-asset-selection\" data-story-action=\"toggle-asset-selection\">" + enterSelectionLabel + "</button>";
  }
  const _0x5bee98 = Math.max(0, Math.trunc(Number(selectedCount) || 0));
  return "<button type=\"button\" class=\"story-secondary-button\" data-workspace-action=\"toggle-all-assets\" data-story-action=\"toggle-all-assets\" aria-pressed=\"" + allSelected + "\">" + (allSelected ? clearSelectionLabel : selectAllLabel) + "</button><button type=\"button\" class=\"story-secondary-button\" data-workspace-action=\"cancel-asset-selection\" data-story-action=\"cancel-asset-selection\">取消</button>" + (_0x5bee98 || primaryActionHtml ? primaryActionHtml : "");
}
