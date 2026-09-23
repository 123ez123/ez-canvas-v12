import { renderStoryHomeComposerBody } from "./storyHomePresentation.js";
import { syncStoryReplicationSelection } from "./storyVideoReplicationPresentation.js";
import { resolveWorkspaceCardMultiSelection } from "../workspaceAssetSelection.js";
import { createStoryMarqueeSelectionController } from "./storyMarqueeSelection.js";
export function syncStoryReplicationHomeSources(element_18ee2f, _0x514800) {
  const _0x152910 = element_18ee2f.querySelector("[data-story-replication-upload-list]");
  if (!_0x152910) {
    return;
  }
  const element = element_18ee2f.ownerDocument.createElement("template");
  element.innerHTML = renderStoryHomeComposerBody(_0x514800);
  const content = element.content;
  const _0x1361ee = content.querySelector("[data-story-replication-upload-list]");
  const map = new Map([..._0x152910.children].map(_0x53c7a4 => [_0x53c7a4.dataset.replicationSourceKey, _0x53c7a4]));
  const _0x3ebedd = [..._0x1361ee.children];
  const set = new Set(_0x3ebedd.map(_0x2dd968 => _0x2dd968.dataset.replicationSourceKey));
  const scrollTop = _0x152910.scrollTop;
  for (const [_0x1634a5, _0x14f152] of map) {
    if (!set.has(_0x1634a5)) {
      _0x14f152.remove();
    }
  }
  _0x3ebedd.forEach((_0xdc51f9, _0xa6337) => {
    const _0x51a508 = map.get(_0xdc51f9.dataset.replicationSourceKey);
    const element_36c591 = _0x51a508 || _0xdc51f9;
    element_36c591.querySelector("[data-story-replication-file-index]").dataset.storyReplicationFileIndex = String(_0xa6337);
    if (_0x152910.children[_0xa6337] !== element_36c591) {
      _0x152910.insertBefore(element_36c591, _0x152910.children[_0xa6337] || null);
    }
  });
  _0x152910.hidden = _0x1361ee.hidden;
  _0x152910.scrollTop = scrollTop;
  element_18ee2f.querySelector(".story-replication-upload").classList.toggle("has-sources", !_0x1361ee.hidden);
  element_18ee2f.querySelector(".story-replication-upload-empty").hidden = !_0x1361ee.hidden;
}
export function bindStoryReplicationIntake(element_f52396, {
  state: _0x3abd80,
  analyze: _0x54e7a4,
  sync: _0x18ec39,
  persist: _0x431d0b
} = {}) {
  const _0x130e50 = element_f52396.querySelector("[data-story-replication-grid]");
  const _0x4b286c = () => _0x3abd80.data.episodes.filter(_0x2c7eae => ["pending", "failed"].includes(_0x2c7eae.replication?.status));
  const _0x4c2dad = () => _0x3abd80.data.episodes.some(_0x3451b2 => ["queued", "uploading", "analyzing"].includes(_0x3451b2.replication?.status));
  const _0x5901b0 = () => syncStoryReplicationSelection(element_f52396, _0x3abd80);
  const _0x2539e6 = _0x45eab5 => {
    _0x3abd80.replicationSelectionMode = true;
    for (const _0x22db39 of _0x4b286c()) {
      _0x22db39.replication.selectedForAnalysis = _0x45eab5.includes(_0x22db39.id);
    }
    _0x5901b0();
    _0x18ec39();
    _0x431d0b();
  };
  const _0x4b00d4 = () => {
    _0x3abd80.replicationSelectionMode = false;
    for (const _0x3d6093 of _0x3abd80.data.episodes) {
      _0x3d6093.replication.selectedForAnalysis = false;
    }
    _0x5901b0();
    _0x18ec39();
    _0x431d0b();
  };
  const _0x531a43 = _0x130e50 ? createStoryMarqueeSelectionController({
    root: element_f52396.closest(".story-workspace-root") || element_f52396,
    documentObject: element_f52396.ownerDocument,
    windowObject: element_f52396.ownerDocument.defaultView,
    surfaceSelector: "[data-story-replication-grid]",
    itemSelector: ".story-replication-card:is(.is-pending, .is-failed)",
    blockedControlSelector: "button, input, select, [draggable='true']",
    getItemId: _0x492519 => _0x492519.dataset.storyReplicationEpisodeId,
    getConfig: () => ({
      enabled: !_0x4c2dad(),
      selectedIds: _0x4b286c().filter(_0x37c3e2 => _0x37c3e2.replication.selectedForAnalysis).map(_0x6e72fc => _0x6e72fc.id),
      commit: _0x2539e6
    })
  }) : null;
  const _0x1a3120 = _0x2430f2 => _0x531a43?.begin(_0x2430f2);
  const _0x45817c = _0x28f38b => {
    if (_0x28f38b.key === "Escape" && _0x3abd80.replicationSelectionMode) {
      _0x4b00d4();
    }
  };
  const _0x27983a = event_2ec2a3 => {
    if (_0x531a43?.consumeClick(event_2ec2a3)) {
      return;
    }
    const _0x35c6f6 = event_2ec2a3.target.closest("[data-replication-selection]");
    if (_0x35c6f6 && !_0x35c6f6.disabled) {
      const replicationSelection = _0x35c6f6.dataset.replicationSelection;
      if (replicationSelection === "all") {
        _0x2539e6(_0x4b286c().every(_0x4e9b40 => _0x4e9b40.replication.selectedForAnalysis) ? [] : _0x4b286c().map(_0x1bf917 => _0x1bf917.id));
      } else if (replicationSelection === "cancel") {
        _0x4b00d4();
      } else {
        for (const _0x579a67 of _0x3abd80.data.episodes) {
          _0x579a67.replication.selectedForAnalysis = false;
        }
        _0x3abd80.replicationSelectionMode = replicationSelection === "enter";
        _0x5901b0();
        _0x18ec39();
        _0x431d0b();
      }
      return;
    }
    const _0x127412 = event_2ec2a3.target.closest("[data-replication-card-action]");
    if (_0x127412 && !_0x127412.disabled) {
      const replicationCardAction = _0x127412.dataset.replicationCardAction;
      if (_0x3abd80.replicationSelectionMode || event_2ec2a3.shiftKey) {
        if (!_0x4b286c().some(_0x2840c3 => _0x2840c3.id === replicationCardAction) || _0x4c2dad()) {
          return;
        }
        event_2ec2a3.stopImmediatePropagation();
        const workspaceCardMultiSelection = resolveWorkspaceCardMultiSelection({
          selectedIds: _0x4b286c().filter(_0x3271ce => _0x3271ce.replication.selectedForAnalysis).map(_0x54f11f => _0x54f11f.id),
          itemId: replicationCardAction,
          selectionMode: _0x3abd80.replicationSelectionMode,
          shiftKey: event_2ec2a3.shiftKey
        });
        _0x2539e6(workspaceCardMultiSelection.selectedIds);
      } else if (!_0x127412.hasAttribute("data-replication-open")) {
        _0x54e7a4({
          episodeId: replicationCardAction
        });
      }
      return;
    }
    const _0xed1463 = event_2ec2a3.target.closest("[data-replication-analyze], [data-story-action='analyze-all-replication']");
    if (!_0xed1463 || _0xed1463.disabled) {
      return;
    }
    _0x54e7a4({
      all: _0xed1463.dataset.replicationAnalyze === "all" || _0xed1463.dataset.storyAction === "analyze-all-replication"
    });
  };
  element_f52396.addEventListener("click", _0x27983a);
  element_f52396.addEventListener("pointerdown", _0x1a3120);
  element_f52396.addEventListener("keydown", _0x45817c);
  element_f52396.addEventListener("story-replication-updated", _0x5901b0);
  _0x5901b0();
  return {
    destroy() {
      _0x531a43?.destroy();
      element_f52396.removeEventListener("pointerdown", _0x1a3120);
      element_f52396.removeEventListener("keydown", _0x45817c);
      element_f52396.removeEventListener("story-replication-updated", _0x5901b0);
      element_f52396.removeEventListener("click", _0x27983a);
    }
  };
}
