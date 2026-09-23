import { ensureThumbDecoded } from "../refThumbMediaReveal.js";
import { reconcilePersonReplacementStableDom } from "./personReplacementStableDom.js";
import { captureWorkspaceScrollPosition, restoreWorkspaceScrollPosition } from "../workspaceWheelNavigation.js";
const VIDEO_REFERENCE_LIST_SELECTOR = "[data-person-replacement-video-reference-list]";
const RESULT_HISTORY_TOGGLE_SELECTOR = ":scope > [data-person-replacement-result-history-toggle]";
const imageSourceReconcileTokens = new WeakMap();
function syncElementAttributes(element_2bcb99, _0x4fa7bc, {
  preserveAttributeNames = []
} = {}) {
  if (!element_2bcb99 || !_0x4fa7bc) {
    return false;
  }
  const set = new Set(preserveAttributeNames);
  const set2 = new Set(Array.from(_0x4fa7bc.attributes || [], _0x63a114 => _0x63a114.name));
  Array.from(element_2bcb99.attributes || []).forEach(_0x5353c5 => {
    if (!set.has(_0x5353c5.name) && !set2.has(_0x5353c5.name)) {
      element_2bcb99.removeAttribute?.(_0x5353c5.name);
    }
  });
  Array.from(_0x4fa7bc.attributes || []).forEach(_0x5244b3 => {
    if (!set.has(_0x5244b3.name) && element_2bcb99.getAttribute?.(_0x5244b3.name) !== _0x5244b3.value) {
      element_2bcb99.setAttribute?.(_0x5244b3.name, _0x5244b3.value);
    }
  });
  return true;
}
function hasEquivalentNodeShape(element_1b9630, element_47e8e9, _0x4bea71 = "") {
  if (!element_1b9630 || !element_47e8e9 || element_1b9630.nodeType !== element_47e8e9.nodeType) {
    return false;
  }
  if (element_1b9630.nodeType === 1 && element_1b9630.tagName !== element_47e8e9.tagName) {
    return false;
  }
  if (_0x4bea71 && element_1b9630.matches?.(_0x4bea71) && element_47e8e9.matches?.(_0x4bea71)) {
    return true;
  }
  const _0x299593 = Array.from(element_1b9630.childNodes || []);
  const _0x353d2c = Array.from(element_47e8e9.childNodes || []);
  return _0x299593.length === _0x353d2c.length && _0x299593.every((_0x5d5e45, _0xabd550) => hasEquivalentNodeShape(_0x5d5e45, _0x353d2c[_0xabd550], _0x4bea71));
}
function reconcileImageNode(element_200701, element_5d25cd) {
  const _0x3c859c = String(element_200701.getAttribute?.("src") || "").trim();
  const _0x440674 = String(element_5d25cd.getAttribute?.("src") || "").trim();
  if (_0x3c859c === _0x440674) {
    imageSourceReconcileTokens.delete(element_200701);
    const _0x3885b0 = element_200701.classList?.contains?.("is-ready") && element_5d25cd.classList?.contains?.("ref-thumb-media");
    syncElementAttributes(element_200701, element_5d25cd, {
      preserveAttributeNames: _0x3885b0 ? ["class"] : []
    });
    if (_0x3885b0) {
      const set = new Set(String(element_5d25cd.getAttribute("class") || "").split(/\s+/).filter(Boolean));
      set.delete("is-pending");
      set.add("is-ready");
      const _0x3246dd = [...set].join(" ");
      if (element_200701.getAttribute("class") !== _0x3246dd) {
        element_200701.setAttribute("class", _0x3246dd);
      }
    }
    return;
  }
  const _0x235e7c = Symbol(_0x440674);
  imageSourceReconcileTokens.set(element_200701, _0x235e7c);
  syncElementAttributes(element_200701, element_5d25cd, {
    preserveAttributeNames: ["src"]
  });
  const _0x126507 = _0x1101ee => {
    if (imageSourceReconcileTokens.get(element_200701) !== _0x235e7c || element_200701.isConnected === false) {
      return;
    }
    syncElementAttributes(element_200701, element_5d25cd);
    if (_0x1101ee && element_200701.classList?.contains?.("ref-thumb-media")) {
      element_200701.classList.remove("is-pending");
      element_200701.classList.add("is-ready");
    }
    imageSourceReconcileTokens.delete(element_200701);
  };
  if (!_0x440674) {
    _0x126507(false);
    return;
  }
  ensureThumbDecoded(_0x440674).then(_0x126507, () => _0x126507(false));
}
function syncEquivalentNodeTree(element_30abad, element_2d8b12, {
  preserveImageNodes = false,
  preserveSelector = ""
} = {}) {
  if (preserveSelector && element_30abad.matches?.(preserveSelector) && element_2d8b12.matches?.(preserveSelector)) {
    return;
  }
  if (element_30abad?.nodeType === 1 && element_2d8b12?.nodeType === 1 && element_30abad.tagName === "IMG" && element_2d8b12.tagName === "IMG") {
    if (preserveImageNodes) {
      reconcileImageNode(element_30abad, element_2d8b12);
    } else if (element_30abad.getAttribute?.("src") !== element_2d8b12.getAttribute?.("src") && typeof element_30abad.replaceWith === "function") {
      element_30abad.replaceWith(element_2d8b12);
    } else {
      syncElementAttributes(element_30abad, element_2d8b12);
    }
    return;
  }
  if (element_30abad.nodeType === 1) {
    syncElementAttributes(element_30abad, element_2d8b12);
  } else if (element_30abad.nodeValue !== element_2d8b12.nodeValue) {
    element_30abad.nodeValue = element_2d8b12.nodeValue;
  }
  const _0x4cc507 = Array.from(element_30abad.childNodes || []);
  const _0x159242 = Array.from(element_2d8b12.childNodes || []);
  _0x4cc507.forEach((_0x4680b2, _0x41dd90) => {
    syncEquivalentNodeTree(_0x4680b2, _0x159242[_0x41dd90], {
      preserveImageNodes: preserveImageNodes,
      preserveSelector: preserveSelector
    });
  });
}
export function reconcileElementTree(element_7510a9, _0x5b59ec, {
  preserveImageNodes = false,
  preserveSelector = "",
  preserveChildNodes = false
} = {}) {
  if (!element_7510a9 || !_0x5b59ec) {
    return false;
  }
  if (preserveChildNodes) {
    return reconcilePersonReplacementStableDom(element_7510a9, _0x5b59ec, {
      preserveSelector: preserveSelector,
      syncAttributes: syncElementAttributes,
      syncImage: reconcileImageNode
    });
  }
  if (hasEquivalentNodeShape(element_7510a9, _0x5b59ec, preserveSelector)) {
    syncEquivalentNodeTree(element_7510a9, _0x5b59ec, {
      preserveImageNodes: preserveImageNodes,
      preserveSelector: preserveSelector
    });
    return true;
  }
  syncElementAttributes(element_7510a9, _0x5b59ec);
  element_7510a9.replaceChildren?.(...Array.from(_0x5b59ec.childNodes || []));
  return true;
}
function getShotTimelineCardRoot(_0x19b343) {
  const parentElement = _0x19b343?.parentElement;
  if (parentElement?.matches?.(".person-replacement-shot-card-shell")) {
    return parentElement;
  } else {
    return _0x19b343;
  }
}
function reconcileShotTimelineCardPair(_0x547003, _0x151f26) {
  if (!_0x547003 || !_0x151f26) {
    return null;
  }
  const shotTimelineCardRoot = getShotTimelineCardRoot(_0x547003);
  const shotTimelineCardRoot2 = getShotTimelineCardRoot(_0x151f26);
  const _0x10235d = shotTimelineCardRoot?.querySelector?.(RESULT_HISTORY_TOGGLE_SELECTOR);
  const _0x3445ee = shotTimelineCardRoot2?.querySelector?.(RESULT_HISTORY_TOGGLE_SELECTOR);
  const _0x5d9625 = Array.from(shotTimelineCardRoot?.querySelectorAll?.("img") || []);
  const _0x45379c = Array.from(shotTimelineCardRoot2?.querySelectorAll?.("img") || []);
  _0x5d9625.forEach((_0x4c19cd, _0xe08572) => {
    const _0x423d69 = _0x45379c[_0xe08572];
    if (!_0x423d69) {
      return;
    }
    reconcileElementTree(_0x4c19cd, _0x423d69, {
      preserveImageNodes: true
    });
    _0x423d69.replaceWith(_0x4c19cd);
  });
  reconcileElementTree(_0x547003, _0x151f26, {
    preserveImageNodes: true
  });
  _0x151f26.replaceWith(_0x547003);
  if (_0x10235d && _0x3445ee) {
    reconcileElementTree(_0x10235d, _0x3445ee);
    _0x3445ee.replaceWith(_0x10235d);
  }
  return {
    currentRoot: shotTimelineCardRoot,
    nextRoot: shotTimelineCardRoot2 === _0x151f26 ? _0x547003 : shotTimelineCardRoot2
  };
}
export function reconcilePersonReplacementShotTimelineCard({
  currentScroller: _0x56f63e,
  nextScroller: _0x47b1ab,
  shotId = ""
} = {}) {
  const _0x5da83f = String(shotId ?? "").trim();
  if (!_0x5da83f) {
    return false;
  }
  const _0x1881b7 = _0x376149 => Array.from(_0x376149?.querySelectorAll?.("[data-person-replacement-shot-card=\"true\"]") || []).find(_0x1de7c9 => String(_0x1de7c9.dataset?.shotId ?? "").trim() === _0x5da83f);
  const _0x44572f = _0x1881b7(_0x56f63e);
  const _0x4e3c23 = _0x1881b7(_0x47b1ab);
  if (!_0x44572f || !_0x4e3c23) {
    return false;
  }
  const shotTimelineCardRoot = getShotTimelineCardRoot(_0x44572f);
  const parentElement = shotTimelineCardRoot?.parentElement;
  const nextSibling = shotTimelineCardRoot?.nextSibling || null;
  if (!parentElement || typeof parentElement.insertBefore !== "function") {
    return false;
  }
  const _0x8033ee = reconcileShotTimelineCardPair(_0x44572f, _0x4e3c23);
  if (!_0x8033ee?.nextRoot) {
    return false;
  }
  if (_0x8033ee.currentRoot?.parentElement === parentElement) {
    _0x8033ee.currentRoot.replaceWith(_0x8033ee.nextRoot);
  } else {
    parentElement.insertBefore(_0x8033ee.nextRoot, nextSibling);
  }
  return true;
}
export function reconcilePersonReplacementShotCardList({
  currentList: _0x2610bf,
  nextList: _0x411eb4
} = {}) {
  if (!_0x2610bf || !_0x411eb4) {
    return false;
  }
  return reconcileElementTree(_0x2610bf, _0x411eb4, {
    preserveChildNodes: true
  });
}
function getDirectShotPreview(_0x975371) {
  return Array.from(_0x975371?.children || []).find(element_1dc2df => !element_1dc2df.matches?.("[data-person-replacement-shot-timeline-stage]") && !element_1dc2df.matches?.("[data-person-replacement-layout-splitter=\"center\"]") && !element_1dc2df.matches?.(".person-replacement-middle-preview-slide--outgoing")) || null;
}
function getVideoReferenceCards(_0x34e1b3) {
  return Array.from(_0x34e1b3?.querySelectorAll?.("[data-person-replacement-video-reference-index]") || []);
}
function getVideoReferenceCardKey(_0x1f212e) {
  return String(_0x1f212e?.dataset?.personReplacementVideoReferenceKey || _0x1f212e?.dataset?.personReplacementVideoReferenceIndex || "");
}
function prepareVideoReferenceCardPairs(_0x22161d, _0xbab2a7) {
  const map = new Map(getVideoReferenceCards(_0xbab2a7).map(_0x24db4d => [getVideoReferenceCardKey(_0x24db4d), _0x24db4d]));
  return getVideoReferenceCards(_0x22161d).map(_0x321afd => ({
    currentCard: _0x321afd,
    nextCard: map.get(getVideoReferenceCardKey(_0x321afd))
  })).filter(({
    nextCard: _0x15278c
  }) => _0x15278c);
}
function reconcileVideoElementTree(_0x529cc3, _0x58b39e) {
  return reconcileElementTree(_0x529cc3, _0x58b39e, {
    preserveImageNodes: true
  });
}
function reconcileVideoReferenceRail(element_b6ecf2, _0x26c873) {
  if (!element_b6ecf2 || !_0x26c873) {
    return false;
  }
  const _0x53ad28 = captureWorkspaceScrollPosition(element_b6ecf2.querySelector?.(VIDEO_REFERENCE_LIST_SELECTOR));
  const _0xc8a35a = () => restoreWorkspaceScrollPosition(element_b6ecf2.querySelector?.(VIDEO_REFERENCE_LIST_SELECTOR), _0x53ad28);
  if (hasEquivalentNodeShape(element_b6ecf2, _0x26c873)) {
    const _0xb2a242 = reconcileVideoElementTree(element_b6ecf2, _0x26c873);
    _0xc8a35a();
    return _0xb2a242;
  }
  prepareVideoReferenceCardPairs(element_b6ecf2, _0x26c873).forEach(({
    currentCard: _0x1038f9,
    nextCard: _0x35af84
  }) => {
    reconcileVideoElementTree(_0x1038f9, _0x35af84);
    _0x35af84.replaceWith(_0x1038f9);
  });
  const _0x1e184b = reconcileVideoElementTree(element_b6ecf2, _0x26c873);
  _0xc8a35a();
  return _0x1e184b;
}
export function reconcilePersonReplacementReferenceInputs({
  currentInputs: element_347ffe,
  nextInputs: element_438811
} = {}) {
  if (!element_347ffe || !element_438811) {
    return false;
  }
  const map = new Map(Array.from(element_438811.querySelectorAll?.("[data-slot]") || []).map(_0x424375 => [String(_0x424375.dataset?.slot || ""), _0x424375]));
  Array.from(element_347ffe.querySelectorAll?.("[data-slot]") || []).forEach(_0x38b54e => {
    const _0x3f4afc = map.get(String(_0x38b54e.dataset?.slot || ""));
    if (!_0x3f4afc) {
      return;
    }
    if (_0x38b54e.tagName !== _0x3f4afc.tagName) {
      return;
    }
    reconcileVideoElementTree(_0x38b54e, _0x3f4afc);
    _0x3f4afc.replaceWith(_0x38b54e);
  });
  reconcileVideoElementTree(element_347ffe, element_438811);
  element_438811.replaceWith(element_347ffe);
  return true;
}
export function reconcilePersonReplacementVideoControlContinuity({
  currentReferenceRail: _0x62d94c,
  nextReferenceRail: _0x56a96f,
  currentReferenceInputs: _0xac0a91,
  nextReferenceInputs: _0x191cd8,
  currentPromptEditor: _0x3a7ab4,
  nextPromptEditor: _0x287df2
} = {}) {
  if (!_0x62d94c || !_0x56a96f || !_0xac0a91 || !_0x191cd8 || !_0x3a7ab4 || !_0x287df2) {
    return false;
  }
  if (!reconcileVideoReferenceRail(_0x62d94c, _0x56a96f)) {
    return false;
  }
  if (!reconcilePersonReplacementReferenceInputs({
    currentInputs: _0xac0a91,
    nextInputs: _0x191cd8
  })) {
    return false;
  }
  syncElementAttributes(_0x3a7ab4, _0x287df2);
  _0x287df2.replaceWith(_0x3a7ab4);
  return true;
}
function collectVideoShotSelectionElements(_0x55fd63, _0x23f5fb) {
  const _0xa4cf4a = _0x55fd63?.querySelector?.(".person-replacement-middle-layout");
  const _0x2e44e6 = _0x23f5fb?.querySelector?.(".person-replacement-middle-layout");
  const _0x190332 = _0xa4cf4a?.querySelector?.("[data-person-replacement-shot-timeline-stage]");
  const _0x4c1b6f = _0x2e44e6?.querySelector?.("[data-person-replacement-shot-timeline-stage]");
  const _0x16b733 = _0x55fd63?.querySelector?.(".person-replacement-video-generation-panel");
  const _0x1ce9fc = _0x23f5fb?.querySelector?.(".person-replacement-video-generation-panel");
  return {
    currentReferenceRail: _0x55fd63?.querySelector?.(".person-replacement-video-reference-assets"),
    nextReferenceRail: _0x23f5fb?.querySelector?.(".person-replacement-video-reference-assets"),
    currentLeftSplitter: _0x55fd63?.querySelector?.("[data-person-replacement-layout-splitter=\"left\"]"),
    nextLeftSplitter: _0x23f5fb?.querySelector?.("[data-person-replacement-layout-splitter=\"left\"]"),
    currentMiddle: _0xa4cf4a,
    nextMiddle: _0x2e44e6,
    currentPreview: getDirectShotPreview(_0xa4cf4a),
    nextPreview: getDirectShotPreview(_0x2e44e6),
    currentScroller: _0x190332?.querySelector?.("[data-person-replacement-shot-timeline-scroll]"),
    nextScroller: _0x4c1b6f?.querySelector?.("[data-person-replacement-shot-timeline-scroll]"),
    currentRightSplitter: _0x55fd63?.querySelector?.("[data-person-replacement-layout-splitter=\"right\"]"),
    nextRightSplitter: _0x23f5fb?.querySelector?.("[data-person-replacement-layout-splitter=\"right\"]"),
    currentGenerationPanel: _0x16b733,
    nextGenerationPanel: _0x1ce9fc,
    currentReferenceInputs: _0x16b733?.querySelector?.("[data-person-replacement-video-reference-inputs]"),
    nextReferenceInputs: _0x1ce9fc?.querySelector?.("[data-person-replacement-video-reference-inputs]"),
    currentFooter: _0x55fd63?.querySelector?.(".person-replacement-step-footer"),
    nextFooter: _0x23f5fb?.querySelector?.(".person-replacement-step-footer")
  };
}
export function reconcilePersonReplacementVideoShotSelection({
  currentPage: _0x757b57,
  nextPage: _0x1718e0
} = {}) {
  const videoShotSelectionElements = collectVideoShotSelectionElements(_0x757b57, _0x1718e0);
  if (Object.values(videoShotSelectionElements).some(_0x2bad5b => !_0x2bad5b)) {
    return false;
  }
  if (!reconcileVideoReferenceRail(videoShotSelectionElements.currentReferenceRail, videoShotSelectionElements.nextReferenceRail)) {
    return false;
  }
  if (!reconcilePersonReplacementReferenceInputs({
    currentInputs: videoShotSelectionElements.currentReferenceInputs,
    nextInputs: videoShotSelectionElements.nextReferenceInputs
  })) {
    return false;
  }
  reconcileVideoElementTree(videoShotSelectionElements.currentPreview, videoShotSelectionElements.nextPreview);
  videoShotSelectionElements.nextPreview.replaceWith(videoShotSelectionElements.currentPreview);
  reconcilePersonReplacementShotCardList({
    currentList: videoShotSelectionElements.currentScroller,
    nextList: videoShotSelectionElements.nextScroller
  });
  videoShotSelectionElements.nextScroller.replaceWith(videoShotSelectionElements.currentScroller);
  reconcileVideoElementTree(videoShotSelectionElements.currentLeftSplitter, videoShotSelectionElements.nextLeftSplitter);
  reconcileVideoElementTree(videoShotSelectionElements.currentMiddle, videoShotSelectionElements.nextMiddle);
  reconcileVideoElementTree(videoShotSelectionElements.currentRightSplitter, videoShotSelectionElements.nextRightSplitter);
  reconcileVideoElementTree(videoShotSelectionElements.currentGenerationPanel, videoShotSelectionElements.nextGenerationPanel);
  reconcileVideoElementTree(videoShotSelectionElements.currentFooter, videoShotSelectionElements.nextFooter);
  return true;
}
function getTargetCharacterCards(_0x3224e5) {
  return Array.from(_0x3224e5?.querySelectorAll?.("[data-person-replacement-target-character-id]") || []);
}
function prepareTargetCardPairs(_0x5c3863, _0x29e79c) {
  const map = new Map(getTargetCharacterCards(_0x29e79c).map(_0x548caa => [_0x548caa.dataset?.personReplacementTargetCharacterId || "", _0x548caa]));
  return getTargetCharacterCards(_0x5c3863).map(element_1d60f3 => {
    const _0x176c94 = map.get(element_1d60f3.dataset?.personReplacementTargetCharacterId || "");
    return {
      currentCard: element_1d60f3,
      nextCard: _0x176c94,
      currentMedia: element_1d60f3.querySelector?.(".story-asset-card-media"),
      nextMedia: _0x176c94?.querySelector?.(".story-asset-card-media")
    };
  });
}
function reconcileTargetCardPair({
  currentCard: _0x1fd5fe,
  nextCard: _0x1555c9,
  currentMedia: _0x4055ca,
  nextMedia: _0x404804
}) {
  syncElementAttributes(_0x1fd5fe, _0x1555c9);
  reconcileElementTree(_0x4055ca, _0x404804, {
    preserveImageNodes: true
  });
}
function reconcileGenerationCopy(_0x4588ab) {
  const {
    currentCopy: currentCopy,
    nextCopy: nextCopy,
    currentPromptField: currentPromptField,
    nextPromptField: nextPromptField,
    currentPromptHeading: currentPromptHeading,
    nextPromptHeading: nextPromptHeading,
    currentPromptReferenceInputs: currentPromptReferenceInputs,
    nextPromptReferenceInputs: nextPromptReferenceInputs,
    currentPromptEditor: currentPromptEditor,
    nextPromptEditor: nextPromptEditor,
    currentFooter: currentFooter,
    nextFooter: nextFooter,
    currentGenerateButton: currentGenerateButton,
    nextGenerateButton: nextGenerateButton
  } = _0x4588ab;
  syncElementAttributes(currentCopy, nextCopy);
  syncElementAttributes(currentPromptField, nextPromptField);
  reconcilePersonReplacementReferenceInputs({
    currentInputs: currentPromptReferenceInputs,
    nextInputs: nextPromptReferenceInputs
  });
  reconcileElementTree(currentPromptHeading, nextPromptHeading, {
    preserveImageNodes: true
  });
  reconcileElementTree(currentPromptEditor, nextPromptEditor, {
    preserveImageNodes: true
  });
  syncElementAttributes(currentFooter, nextFooter);
  currentGenerateButton.replaceWith?.(nextGenerateButton);
  Array.from(currentCopy.children || []).filter(_0x1ccd23 => _0x1ccd23 !== currentPromptField && _0x1ccd23 !== currentFooter).forEach(_0x8f7568 => _0x8f7568.remove?.());
  let _0x3560a3 = false;
  Array.from(nextCopy.children || []).forEach(_0x1d7b54 => {
    if (_0x1d7b54 === nextPromptField) {
      return;
    }
    if (_0x1d7b54 === nextFooter) {
      _0x3560a3 = true;
      return;
    }
    if (_0x3560a3) {
      currentCopy.append?.(_0x1d7b54);
    } else {
      currentCopy.insertBefore?.(_0x1d7b54, currentFooter);
    }
  });
}
function collectImageShotSelectionElements(_0x47bcf0, _0x102707) {
  const _0x53c4da = _0x47bcf0?.querySelector?.(".person-replacement-middle-layout");
  const _0x39437e = _0x102707?.querySelector?.(".person-replacement-middle-layout");
  const _0x29bdcb = _0x47bcf0?.querySelector?.(".person-replacement-target-assets");
  const _0x4b2963 = _0x102707?.querySelector?.(".person-replacement-target-assets");
  const _0x2d4851 = _0x47bcf0?.querySelector?.(".person-replacement-image-generation-panel");
  const _0x59fb62 = _0x102707?.querySelector?.(".person-replacement-image-generation-panel");
  const _0x6031fc = _0x2d4851?.querySelector?.(".person-replacement-generation-copy");
  const _0x519c30 = _0x59fb62?.querySelector?.(".person-replacement-generation-copy");
  const _0xb6e8ff = _0x6031fc?.querySelector?.(".person-replacement-prompt-field");
  const _0x1be64a = _0x519c30?.querySelector?.(".person-replacement-prompt-field");
  const _0x4ca6f1 = _0x6031fc?.querySelector?.(".prompt-panel-footer");
  const _0x417058 = _0x519c30?.querySelector?.(".prompt-panel-footer");
  return {
    currentMiddle: _0x53c4da,
    nextMiddle: _0x39437e,
    currentPreview: getDirectShotPreview(_0x53c4da),
    nextPreview: getDirectShotPreview(_0x39437e),
    currentTargetRail: _0x29bdcb,
    nextTargetRail: _0x4b2963,
    currentGenerationPanel: _0x2d4851,
    nextGenerationPanel: _0x59fb62,
    currentResultPreview: _0x2d4851?.querySelector?.(".person-replacement-generation-preview"),
    nextResultPreview: _0x59fb62?.querySelector?.(".person-replacement-generation-preview"),
    currentCopy: _0x6031fc,
    nextCopy: _0x519c30,
    currentPromptField: _0xb6e8ff,
    nextPromptField: _0x1be64a,
    currentPromptHeading: _0xb6e8ff?.querySelector?.(".person-replacement-prompt-field-heading"),
    nextPromptHeading: _0x1be64a?.querySelector?.(".person-replacement-prompt-field-heading"),
    currentPromptReferenceInputs: _0xb6e8ff?.querySelector?.(".person-replacement-prompt-reference-inputs"),
    nextPromptReferenceInputs: _0x1be64a?.querySelector?.(".person-replacement-prompt-reference-inputs"),
    currentPromptEditor: _0xb6e8ff?.querySelector?.("[data-person-replacement-field=\"image-prompt\"]"),
    nextPromptEditor: _0x1be64a?.querySelector?.("[data-person-replacement-field=\"image-prompt\"]"),
    currentFooter: _0x4ca6f1,
    nextFooter: _0x417058,
    currentModelSelector: _0x4ca6f1?.querySelector?.("[data-aigen-image-model-selector]"),
    nextModelSelector: _0x417058?.querySelector?.("[data-aigen-image-model-selector]"),
    currentGenerateButton: _0x4ca6f1?.querySelector?.("[data-person-replacement-action=\"generate-replacement-image\"]"),
    nextGenerateButton: _0x417058?.querySelector?.("[data-person-replacement-action=\"generate-replacement-image\"]")
  };
}
export function reconcilePersonReplacementImageShotSelection({
  currentPage: _0x11f33b,
  nextPage: _0x2e5ef6
} = {}) {
  const imageShotSelectionElements = collectImageShotSelectionElements(_0x11f33b, _0x2e5ef6);
  const targetCardPairs = prepareTargetCardPairs(imageShotSelectionElements.currentTargetRail, imageShotSelectionElements.nextTargetRail);
  const _0x2f2de5 = Object.values(imageShotSelectionElements);
  if (_0x2f2de5.some(_0x310e1c => !_0x310e1c) || targetCardPairs.some(_0x5dab6d => Object.values(_0x5dab6d).some(_0x1f9f64 => !_0x1f9f64))) {
    return false;
  }
  reconcileElementTree(imageShotSelectionElements.currentPreview, imageShotSelectionElements.nextPreview, {
    preserveImageNodes: true
  });
  targetCardPairs.forEach(reconcileTargetCardPair);
  imageShotSelectionElements.currentResultPreview.querySelectorAll?.(".person-replacement-image-preview-slide--outgoing")?.forEach?.(_0x18a5b8 => _0x18a5b8.remove?.());
  reconcileElementTree(imageShotSelectionElements.currentResultPreview, imageShotSelectionElements.nextResultPreview, {
    preserveImageNodes: true
  });
  reconcileGenerationCopy(imageShotSelectionElements);
  return true;
}
