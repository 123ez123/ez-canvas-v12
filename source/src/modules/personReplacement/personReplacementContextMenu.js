import { createWorkspaceEntityContextMenuItems, createWorkspaceProjectContextMenuItems } from "../workspaceEntityContextMenu.js";
import { t } from "../../i18n/index.js";
import { createWorkspaceAssetLibraryContextMenuItems, resolveWorkspaceLibraryContextSelection } from "../workspaceAssetLibraryContextMenu.js";
import { PERSON_REPLACEMENT_LIBRARY_TARGETS, getPersonReplacementSelectableAssets } from "./personReplacementAssetSettingsPresentation.js";
function libraryAssignmentItems(_0x359c0e, _0x32c257, _0x4e0f2b) {
  const workspace = _0x32c257?.workspace;
  if (workspace?.characterAssetTab !== "library") {
    return [];
  }
  const workspaceLibraryContextSelection = resolveWorkspaceLibraryContextSelection(_0x359c0e, workspace.assetSelectionMode, workspace.selectedAssetIds);
  const _0x33d002 = getPersonReplacementSelectableAssets(_0x32c257, "library").filter(_0xbe66f8 => workspaceLibraryContextSelection.includes(_0xbe66f8.id)).map(_0x1b252c => _0x1b252c.id);
  return createWorkspaceAssetLibraryContextMenuItems({
    selectedCount: _0x33d002.length,
    selectionMode: workspace.assetSelectionMode,
    items: PERSON_REPLACEMENT_LIBRARY_TARGETS.map(({
      kind: _0x3b8637,
      label: _0xf8461e
    }) => ({
      label: _0xf8461e,
      action: () => _0x4e0f2b.addLibraryAssets?.(_0x33d002, _0x3b8637)
    }))
  });
}
const contextMenuText = _0x36e9fe => t("workspaceContextMenu." + _0x36e9fe);
function normalizeText(_0x492d20) {
  return String(_0x492d20 ?? "").trim();
}
export function resolvePersonReplacementContextMenuItems({
  event: _0x438a9b,
  root: _0x485647,
  projects = [],
  commands = {},
  project = null
} = {}) {
  const target = _0x438a9b?.target;
  const _0x28090b = target?.closest?.("[data-story-open-project]");
  if (_0x28090b && _0x485647?.contains?.(_0x28090b)) {
    const text = normalizeText(_0x28090b.dataset.storyOpenProject);
    const _0x597562 = (Array.isArray(projects) ? projects : []).find(_0xaa5f67 => normalizeText(_0xaa5f67?.id) === text);
    const _0x24866b = Number(_0x597562?.archivedAt || 0) > 0;
    return createWorkspaceProjectContextMenuItems({
      archived: _0x24866b,
      onOpen: () => commands.openProject?.(text),
      onRename: () => commands.renameProject?.(text),
      onDuplicate: () => commands.duplicateProject?.(text),
      onCollect: () => commands.collectProject?.(text),
      onArchive: () => commands.setProjectArchived?.(text, !_0x24866b),
      onDelete: () => commands.requestDeleteProject?.(text)
    });
  }
  const element_3f2f5f = target?.closest?.(".story-media-history-entry");
  if (element_3f2f5f && _0x485647?.contains?.(element_3f2f5f)) {
    const _0xfb794d = element_3f2f5f.querySelector?.(".story-media-history-item");
    const _0x125ea1 = element_3f2f5f.querySelector?.(".story-card-delete-control");
    return createWorkspaceEntityContextMenuItems({
      activateLabel: contextMenuText("switchResult"),
      activateIcon: "update",
      activateShortcutActionId: "context-person-switch-result",
      onActivate: _0xfb794d ? () => _0xfb794d.click?.() : null,
      deleteLabel: contextMenuText("deleteResult"),
      deleteShortcutActionId: "context-person-delete-result",
      onDelete: _0x125ea1 ? () => _0x125ea1.click?.() : null,
      deleteDisabled: _0x125ea1?.disabled === true
    });
  }
  const element_e1736e = target?.closest?.("[data-story-asset-id]");
  if (element_e1736e && _0x485647?.contains?.(element_e1736e)) {
    const _0x53f021 = element_e1736e.dataset.personReplacementShotCard === "true";
    const _0x3d183e = element_e1736e.closest?.(".story-asset-card-shell, .story-clip-card-shell");
    const _0x299499 = _0x3d183e?.querySelector?.(".story-card-delete-control");
    return createWorkspaceEntityContextMenuItems({
      activateLabel: contextMenuText(_0x53f021 ? "selectClip" : "viewAsset"),
      activateIcon: "enable",
      activateShortcutActionId: _0x53f021 ? "context-story-select-clip" : "context-story-view-asset",
      onActivate: () => element_e1736e.click?.(),
      extraItems: _0x53f021 ? [] : libraryAssignmentItems(element_e1736e.dataset.storyAssetId, project, commands),
      deleteLabel: contextMenuText(_0x53f021 ? "deleteClip" : "deleteAsset"),
      deleteShortcutActionId: _0x53f021 ? "context-story-delete-clip" : "context-story-delete-asset",
      onDelete: _0x299499 ? () => _0x299499.click?.() : null,
      deleteDisabled: _0x299499?.disabled === true
    });
  }
  return [];
}
