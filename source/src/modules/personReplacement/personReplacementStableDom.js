function nodeKey(element_30d547) {
  if (element_30d547.nodeType === 3 && !element_30d547.nodeValue.trim()) {
    let nextSibling = element_30d547.nextSibling;
    while (nextSibling?.nodeType === 3 && !nextSibling.nodeValue.trim()) {
      nextSibling = nextSibling.nextSibling;
    }
    return "space:" + (nextSibling ? nodeKey(nextSibling) : "end");
  }
  if (element_30d547.nodeType !== 1) {
    return String(element_30d547.nodeType);
  }
  if (element_30d547.matches(".story-asset-card-shell")) {
    const _0x41a920 = element_30d547.querySelector(":scope > [data-story-asset-id]");
    if (_0x41a920) {
      return element_30d547.tagName + ":shell:" + _0x41a920.dataset.storyAssetId;
    }
  }
  const dataset = element_30d547.dataset || {};
  const _0x408491 = dataset.personReplacementShotCard === "true" ? dataset.shotId : dataset.storyAssetId || dataset.personReplacementVideoReferenceKey || dataset.slot;
  const personReplacementAction = dataset.personReplacementAction || dataset.storyAction;
  const _0x426b12 = _0x408491 ? "item:" + _0x408491 : personReplacementAction ? "action:" + personReplacementAction + ":" + (dataset.characterId || dataset.sourceId || dataset.shotId || "") : element_30d547.id || String(element_30d547.getAttribute("class") || "").split(/\s+/).find(_0x3e21e3 => _0x3e21e3 && !_0x3e21e3.startsWith("is-")) || "";
  return element_30d547.tagName + ":" + _0x426b12;
}
export function reconcilePersonReplacementStableDom(_0x12a69b, _0x1aa8d8, {
  preserveSelector = "",
  syncAttributes: _0xce46ef,
  syncImage: _0xfd4cc7
} = {}) {
  const _0x25a008 = (element_4909d4, element_3ed412) => {
    if (preserveSelector && element_4909d4.matches?.(preserveSelector) && element_3ed412.matches?.(preserveSelector)) {
      return;
    }
    if (element_4909d4.nodeType !== 1) {
      if (element_4909d4.nodeValue !== element_3ed412.nodeValue) {
        element_4909d4.nodeValue = element_3ed412.nodeValue;
      }
      return;
    }
    if (element_4909d4.tagName === "IMG") {
      _0xfd4cc7(element_4909d4, element_3ed412);
      return;
    }
    _0xce46ef(element_4909d4, element_3ed412);
    const set = new Set(element_4909d4.childNodes);
    const _0x479ce2 = [...element_3ed412.childNodes].map(_0x267687 => {
      const _0x395cb1 = nodeKey(_0x267687);
      const _0x3dfbfd = [...set].find(_0xace7d0 => nodeKey(_0xace7d0) === _0x395cb1);
      if (_0x3dfbfd) {
        set.delete(_0x3dfbfd);
      }
      return {
        child: _0x267687,
        match: _0x3dfbfd
      };
    });
    for (const _0x33c274 of set) {
      _0x33c274.remove();
    }
    let firstChild = element_4909d4.firstChild;
    for (const {
      child: child,
      match: match
    } of _0x479ce2) {
      if (match) {
        _0x25a008(match, child);
        if (match !== firstChild) {
          element_4909d4.insertBefore(match, firstChild);
        }
        firstChild = match.nextSibling;
      } else {
        element_4909d4.insertBefore(child, firstChild);
      }
    }
  };
  _0x25a008(_0x12a69b, _0x1aa8d8);
  return true;
}
