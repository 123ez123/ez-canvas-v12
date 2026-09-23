import { scrollClosestElementHorizontallyWithWheel } from "../workspaceHorizontalWheel.js";
import { reconcileElementTree } from "./personReplacementShotSelectionRendering.js";
import { createPersonReplacementResultHistoryLayout } from "./personReplacementResultHistoryLayout.js";
const PANEL = "[data-person-replacement-result-history-menu]";
const TOGGLE = "[data-person-replacement-result-history-toggle]";
const CLOSE = "[data-person-replacement-result-history-close]";
export function createPersonReplacementResultHistoryController({
  getRoot: _0x3880d3,
  getProject: _0x25221e,
  renderHistoryMenu: _0x5099be,
  selectShot: _0x650362,
  isCutEditorOpen = () => false
} = {}) {
  let _0x2c0d05 = null;
  let element_5e0937 = null;
  let _0x204cbc = "";
  let _0x353979 = 0;
  const personReplacementResultHistoryLayout = createPersonReplacementResultHistoryLayout();
  const _0x5633c4 = _0x3f9e70 => Array.from(_0x3880d3()?.querySelectorAll?.(TOGGLE) || []).find(_0x240823 => _0x240823.dataset.shotId === _0x3f9e70);
  const _0x3c053c = () => {
    if (!_0x2c0d05) {
      return null;
    }
    const _0xd1bc3e = element_5e0937?.querySelector?.(".story-media-history-list");
    const activeElement = element_5e0937?.ownerDocument?.activeElement;
    return {
      ..._0x2c0d05,
      scrollLeft: _0xd1bc3e?.scrollLeft || 0,
      focus: element_5e0937?.contains?.(activeElement) && activeElement?.matches?.("button") ? Object.fromEntries(["storyAction", "shotId", "replacementImageResultIndex", "replacementVideoResultIndex", "personReplacementResultHistoryClose"].filter(_0x4e42ab => _0x4e42ab in activeElement.dataset).map(_0x3cbebb => [_0x3cbebb, activeElement.dataset[_0x3cbebb]])) : null
    };
  };
  const _0x2dc5c0 = _0x2acd2a => scrollClosestElementHorizontallyWithWheel(_0x2acd2a, ".story-media-history-list", {
    boundaryRoot: element_5e0937,
    stopPropagation: true,
    preserveNestedScrollable: true
  });
  const _0x25fda9 = () => {
    for (const element_5c57f0 of _0x3880d3()?.querySelectorAll?.(TOGGLE) || []) {
      const _0x3b134d = _0x2c0d05?.shotId === element_5c57f0.dataset.shotId;
      element_5c57f0.setAttribute("aria-expanded", String(_0x3b134d));
      element_5c57f0.setAttribute("aria-label", "" + (_0x3b134d ? "收起" : "展开") + element_5c57f0.dataset.resultCount + " 个结果");
    }
  };
  const _0x43e86e = ({
    animate = false
  } = {}) => {
    const _0x3429cb = ++_0x353979;
    const _0x3322a9 = element_5e0937;
    _0x2c0d05 = null;
    if (element_5e0937) {
      element_5e0937.classList.remove("is-visible");
      element_5e0937.setAttribute("aria-hidden", "true");
      element_5e0937.inert = true;
    }
    _0x25fda9();
    const _0x5baf12 = () => {
      if (_0x3429cb !== _0x353979 || _0x3322a9 !== element_5e0937) {
        return;
      }
      if (element_5e0937) {
        element_5e0937.hidden = true;
        element_5e0937.innerHTML = "";
      }
      _0x204cbc = "";
    };
    const _0x43e46f = personReplacementResultHistoryLayout.hide({
      animate: animate
    });
    if (_0x43e46f.length) {
      Promise.allSettled(_0x43e46f.map(_0x445958 => _0x445958.finished)).then(_0x5baf12);
      return;
    }
    _0x5baf12();
  };
  const _0x4dcc8b = (element_37f03f = _0x3c053c()) => {
    const _0x2dd3a5 = _0x3880d3()?.querySelector?.(PANEL) || null;
    if (_0x2dd3a5 !== element_5e0937) {
      element_5e0937?.removeEventListener?.("wheel", _0x2dc5c0);
      element_5e0937 = _0x2dd3a5;
      _0x204cbc = "";
      element_5e0937?.addEventListener?.("wheel", _0x2dc5c0, {
        passive: false
      });
    }
    const _0x53bc80 = _0x25221e();
    const workspace = _0x53bc80.workspace;
    if (!_0x2c0d05 || !element_5e0937 || workspace.view !== "project" || _0x2c0d05.projectId !== _0x53bc80.id || _0x2c0d05.step !== workspace.step || workspace.selectedShotId !== _0x2c0d05.shotId || workspace.shotSelectionMode || isCutEditorOpen()) {
      _0x43e86e();
      return false;
    }
    const index = _0x53bc80.shots.findIndex(_0x2c9e12 => _0x2c9e12.id === _0x2c0d05.shotId);
    if (index < 0) {
      _0x43e86e();
      return false;
    }
    const _0x249eb7 = _0x5099be({
      kind: _0x2c0d05.step === 3 ? "video" : "image",
      shot: _0x53bc80.shots[index],
      title: "片段" + String(index + 1).padStart(2, "0"),
      allowSingleResult: true
    });
    if (!_0x249eb7) {
      _0x43e86e();
      return false;
    }
    const _0x316f00 = "<div class=\"person-replacement-result-history-content\"><button type=\"button\" class=\"person-replacement-result-history-close\" data-person-replacement-result-history-close aria-label=\"收起结果\">收起</button>" + _0x249eb7 + "</div>";
    if (_0x204cbc !== _0x316f00) {
      const _0x3ebd05 = element_5e0937.cloneNode?.(false);
      if (_0x3ebd05 && _0x204cbc) {
        _0x3ebd05.innerHTML = _0x316f00;
        reconcileElementTree(element_5e0937, _0x3ebd05, {
          preserveImageNodes: true
        });
      } else {
        element_5e0937.innerHTML = _0x316f00;
      }
      _0x204cbc = _0x316f00;
    }
    ++_0x353979;
    element_5e0937.inert = false;
    element_5e0937.hidden = false;
    element_5e0937.classList.add("is-visible");
    element_5e0937.setAttribute("aria-hidden", "false");
    element_5e0937.dataset.shotId = _0x2c0d05.shotId;
    element_5e0937.dataset.historyKind = _0x2c0d05.step === 3 ? "video" : "image";
    personReplacementResultHistoryLayout.show(element_5e0937);
    _0x25fda9();
    if (element_37f03f?.shotId === _0x2c0d05.shotId) {
      const _0x33deea = element_5e0937.querySelector(".story-media-history-list");
      if (_0x33deea) {
        _0x33deea.scrollLeft = element_37f03f.scrollLeft || 0;
      }
      if (element_37f03f.focus) {
        const _0x119b37 = Array.from(element_5e0937.querySelectorAll("button")).find(_0x26aa9f => Object.entries(element_37f03f.focus).every(([_0x51d04f, _0x26d38a]) => _0x26aa9f.dataset[_0x51d04f] === _0x26d38a));
        _0x119b37?.focus?.({
          preventScroll: true
        });
      }
    }
    return true;
  };
  const _0x194c36 = event => {
    const _0x42b2c = event.target?.closest?.(CLOSE);
    const _0xd7898a = event.target?.closest?.(TOGGLE);
    if (!_0xd7898a && !_0x42b2c || !_0x3880d3()?.contains?.(_0xd7898a || _0x42b2c)) {
      return false;
    }
    event.preventDefault?.();
    event.stopPropagation?.();
    if (_0x42b2c || _0x2c0d05?.shotId === _0xd7898a.dataset.shotId) {
      const _0x351b2d = _0x5633c4(_0x2c0d05?.shotId);
      _0x43e86e({
        animate: true
      });
      _0x351b2d?.focus?.({
        preventScroll: true
      });
      return true;
    }
    if (_0xd7898a.disabled) {
      return true;
    }
    const shotId = _0xd7898a.dataset.shotId;
    _0x650362(shotId, {
      ensureVisible: false
    });
    const _0x2be291 = _0x25221e();
    _0x2c0d05 = {
      projectId: _0x2be291.id,
      step: _0x2be291.workspace.step,
      shotId: shotId
    };
    _0x4dcc8b(null);
    _0x5633c4(shotId)?.focus?.({
      preventScroll: true
    });
    return true;
  };
  return Object.freeze({
    capture: _0x3c053c,
    refresh: _0x4dcc8b,
    hide: _0x43e86e,
    handleClick: _0x194c36,
    restore(_0x1c9e04) {
      if (!_0x1c9e04) {
        return false;
      }
      _0x2c0d05 = {
        projectId: _0x1c9e04.projectId,
        step: _0x1c9e04.step,
        shotId: _0x1c9e04.shotId
      };
      return _0x4dcc8b(_0x1c9e04);
    },
    handleKeyDown(event) {
      if (event.key !== "Escape" || !_0x2c0d05) {
        return false;
      }
      const _0x3c385b = _0x5633c4(_0x2c0d05.shotId);
      _0x43e86e({
        animate: true
      });
      _0x3c385b?.focus?.({
        preventScroll: true
      });
      event.preventDefault?.();
      event.stopPropagation?.();
      return true;
    },
    destroy() {
      _0x43e86e();
      element_5e0937?.removeEventListener?.("wheel", _0x2dc5c0);
      personReplacementResultHistoryLayout.destroy();
      element_5e0937 = null;
    }
  });
}
