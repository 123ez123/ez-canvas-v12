import { applyStoryAssetDetailSplitRatioToLayout, applyStoryAssetSplitRatioToLayout, beginStoryHorizontalResizeSession, beginStoryVerticalResizeSession } from "./storyWorkspaceInteractions.js";
export function createStoryAssetLayoutResizeController({
  state: _0x5bc272,
  viewportElement: _0x32c7f7,
  documentObject = globalThis.document,
  windowObject = globalThis.window,
  schedulePersistence = null
} = {}) {
  const _0x2bf2f3 = () => schedulePersistence?.({
    uiOnly: true
  });
  function _0x10ef93(_0x261c8a, {
    shouldPersist = false,
    layout = null,
    splitter = null
  } = {}) {
    const _0xa99c12 = layout || _0x32c7f7?.querySelector?.(".story-page.is-current .story-assets-layout") || _0x32c7f7?.querySelector?.(".story-assets-layout");
    const _0x16913c = splitter || _0xa99c12?.querySelector?.("[data-story-assets-splitter]");
    _0x5bc272.assetSplitRatio = applyStoryAssetSplitRatioToLayout(_0xa99c12, _0x16913c, _0x261c8a);
    if (shouldPersist) {
      _0x2bf2f3();
    }
    return _0x5bc272.assetSplitRatio;
  }
  function _0x4e5e41(_0x5c9bdb) {
    const element_40b488 = _0x5c9bdb?.target?.closest?.("[data-story-assets-splitter]");
    if (!element_40b488) {
      return false;
    }
    const _0x1006c8 = element_40b488.closest?.(".story-assets-layout");
    return beginStoryHorizontalResizeSession({
      event: _0x5c9bdb,
      splitter: element_40b488,
      layout: _0x1006c8,
      windowObject: windowObject,
      body: documentObject?.body,
      resizingClass: "story-assets-resizing",
      onRatio: _0xeb50c2 => _0x10ef93(_0xeb50c2, {
        layout: _0x1006c8,
        splitter: element_40b488
      }),
      onFinish: _0x2bf2f3
    });
  }
  function _0x1fad7c(_0x2668e1, {
    shouldPersist = false,
    layout = null,
    splitter = null
  } = {}) {
    const _0x49f234 = layout || _0x32c7f7?.querySelector?.(".story-page.is-current [data-story-asset-detail-layout]");
    const _0x227699 = splitter || _0x49f234?.querySelector?.("[data-story-asset-detail-splitter]");
    _0x5bc272.assetDetailSplitRatio = applyStoryAssetDetailSplitRatioToLayout(_0x49f234, _0x227699, _0x2668e1);
    if (shouldPersist) {
      _0x2bf2f3();
    }
    return _0x5bc272.assetDetailSplitRatio;
  }
  function _0x42979c(_0x13cf2a) {
    const element_15f76d = _0x13cf2a?.target?.closest?.("[data-story-asset-detail-splitter]");
    if (!element_15f76d) {
      return false;
    }
    const _0x5df686 = element_15f76d.closest?.("[data-story-asset-detail-layout]");
    return beginStoryVerticalResizeSession({
      event: _0x13cf2a,
      splitter: element_15f76d,
      layout: _0x5df686,
      windowObject: windowObject,
      body: documentObject?.body,
      resizingClass: "story-asset-detail-resizing",
      onRatio: _0x53b9b9 => _0x1fad7c(_0x53b9b9, {
        layout: _0x5df686,
        splitter: element_15f76d
      }),
      onFinish: _0x2bf2f3
    });
  }
  function _0x2f54ed(event) {
    const _0x19c1d2 = event?.target?.closest?.("[data-story-assets-splitter]");
    if (_0x19c1d2 && ["ArrowLeft", "ArrowRight"].includes(event.key)) {
      event.preventDefault?.();
      event.stopPropagation?.();
      _0x10ef93(_0x5bc272.assetSplitRatio + (event.key === "ArrowLeft" ? -2 : 2), {
        shouldPersist: true
      });
      return true;
    }
    const _0x8494dd = event?.target?.closest?.("[data-story-asset-detail-splitter]");
    if (!_0x8494dd || !["ArrowUp", "ArrowDown"].includes(event.key)) {
      return false;
    }
    event.preventDefault?.();
    event.stopPropagation?.();
    _0x1fad7c(_0x5bc272.assetDetailSplitRatio + (event.key === "ArrowUp" ? -2 : 2), {
      shouldPersist: true
    });
    return true;
  }
  return Object.freeze({
    beginAssetDetailSplitResize: _0x42979c,
    beginAssetSplitResize: _0x4e5e41,
    handleKeyDown: _0x2f54ed,
    setAssetDetailSplitRatio: _0x1fad7c,
    setAssetSplitRatio: _0x10ef93
  });
}
