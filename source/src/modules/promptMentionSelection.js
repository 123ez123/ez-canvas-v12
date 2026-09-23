import { matchPromptMentions } from "./promptMentionMatcher.js";
export function deletePromptMention(_0x4697ce, _0x2cf9f5, _0x4bd9ad, _0x411db7, _0x31f2a7) {
  const ownerDocument = _0x4697ce.promptEl.ownerDocument;
  if (!ownerDocument?.execCommand) {
    if (_0x4bd9ad.collapsed && _0x4bd9ad.startContainer.nodeType === 3) {
      const startContainer = _0x4bd9ad.startContainer;
      startContainer.textContent = _0x411db7 === "Backspace" ? startContainer.textContent.slice(_0x4bd9ad.startOffset) : startContainer.textContent.slice(0, _0x4bd9ad.startOffset);
    }
    _0x2cf9f5.remove();
    _0x31f2a7(_0x4697ce);
    return;
  }
  const selection = ownerDocument.defaultView.getSelection();
  const _0xa3503 = _0x4bd9ad.cloneRange();
  const range = ownerDocument.createRange();
  range.selectNode(_0x2cf9f5);
  if (_0x4bd9ad.collapsed) {
    if (_0x411db7 === "Backspace") {
      range.setEnd(_0x4bd9ad.startContainer, _0x4bd9ad.startOffset);
    } else {
      range.setStart(_0x4bd9ad.startContainer, _0x4bd9ad.startOffset);
    }
  }
  selection.removeAllRanges();
  selection.addRange(range);
  let _0x4f4be3 = false;
  try {
    _0x4f4be3 = ownerDocument.execCommand("delete", false);
  } catch {}
  if (_0x4f4be3) {
    _0x31f2a7(_0x4697ce);
  } else {
    selection.removeAllRanges();
    selection.addRange(_0xa3503);
  }
}
function cloneTarget(_0x5d0b7f, _0x51b3d2, _0x209466) {
  const _0x20116b = [];
  for (let _0x5b318f = _0x209466; _0x5b318f && _0x5b318f !== _0x5d0b7f; _0x5b318f = _0x5b318f.parentNode) {
    if (!_0x5b318f.parentNode) {
      return null;
    }
    _0x20116b.unshift(Array.prototype.indexOf.call(_0x5b318f.parentNode.childNodes, _0x5b318f));
  }
  return _0x20116b.reduce((_0x9f7c46, _0x114af) => _0x9f7c46?.childNodes[_0x114af], _0x51b3d2);
}
export function insertSelectedPromptMention(_0x51a9a3, _0x2b6add, _0x40fc8d, _0x25652c) {
  const promptEl = _0x51a9a3?.promptEl;
  const ownerDocument = promptEl?.ownerDocument;
  if (!ownerDocument?.execCommand || !ownerDocument.createTreeWalker || _0x2b6add.pillKind) {
    return null;
  }
  const selection = ownerDocument.defaultView.getSelection();
  const triggerRange = _0x40fc8d.triggerRange || (selection.rangeCount ? selection.getRangeAt(0) : null);
  const pillToEdit = _0x40fc8d.pillToEdit;
  if (!pillToEdit && (!triggerRange || !promptEl.contains(triggerRange.startContainer))) {
    return false;
  }
  const element_f49b7c = promptEl.cloneNode(true);
  const pill = _0x25652c.createPill(_0x2b6add, _0x51a9a3);
  if (pillToEdit) {
    if (!promptEl.contains(pillToEdit)) {
      return false;
    }
    cloneTarget(promptEl, element_f49b7c, pillToEdit).replaceWith(pill);
  } else {
    if (triggerRange.startContainer.nodeType !== 3) {
      return false;
    }
    const _0x1332bf = cloneTarget(promptEl, element_f49b7c, triggerRange.startContainer);
    const startOffset = triggerRange.startOffset;
    const _0x2def4e = _0x40fc8d.atIndex >= 0 ? _0x40fc8d.atIndex : Math.max(_0x1332bf.textContent.lastIndexOf("@", startOffset - 1), _0x1332bf.textContent.lastIndexOf("＠", startOffset - 1));
    if (_0x2def4e < 0) {
      return false;
    }
    const range = ownerDocument.createRange();
    range.setStart(_0x1332bf, _0x2def4e);
    range.setEnd(_0x1332bf, startOffset);
    range.deleteContents();
    range.insertNode(pill);
  }
  const _0x171304 = {
    ..._0x2b6add,
    refLabel: "",
    assetName: ""
  };
  const treeWalker = ownerDocument.createTreeWalker(element_f49b7c, 4);
  const _0x4b5f9e = [];
  let _0x522d23;
  while (_0x522d23 = treeWalker.nextNode()) {
    if (_0x522d23.parentElement?.closest(".ref-pill, [contenteditable=\"false\"]")) {
      continue;
    }
    const _0xb78b1d = matchPromptMentions(_0x522d23.textContent, [_0x171304]).filter(_0x5f188c => _0x5f188c.candidates.length === 1);
    if (_0xb78b1d.length) {
      _0x4b5f9e.push({
        node: _0x522d23,
        matches: _0xb78b1d
      });
    }
  }
  if (_0x40fc8d.requireOtherMatches && !_0x4b5f9e.length) {
    return null;
  }
  for (const {
    node: node,
    matches: matches
  } of _0x4b5f9e) {
    for (const _0x31dbe6 of matches.reverse()) {
      const range = ownerDocument.createRange();
      range.setStart(node, _0x31dbe6.start);
      range.setEnd(node, _0x31dbe6.end);
      range.deleteContents();
      range.insertNode(pill.cloneNode(true));
    }
  }
  const _0x3389b8 = [...element_f49b7c.querySelectorAll(".ref-pill")].indexOf(pill);
  const scrollTop = promptEl.scrollTop;
  const scrollLeft = promptEl.scrollLeft;
  const _0x11b5ed = selection.rangeCount ? selection.getRangeAt(0).cloneRange() : null;
  promptEl.focus({
    preventScroll: true
  });
  const range = ownerDocument.createRange();
  range.selectNodeContents(promptEl);
  selection.removeAllRanges();
  selection.addRange(range);
  let _0x4a4332 = false;
  try {
    _0x4a4332 = ownerDocument.execCommand("insertHTML", false, element_f49b7c.innerHTML);
  } catch {}
  if (!_0x4a4332) {
    selection.removeAllRanges();
    if (_0x11b5ed) {
      selection.addRange(_0x11b5ed);
    }
    return false;
  }
  _0x25652c.hydrate(_0x51a9a3);
  const _0x168cc6 = promptEl.querySelectorAll(".ref-pill")[_0x3389b8];
  if (_0x168cc6) {
    const range2 = ownerDocument.createRange();
    range2.setStartAfter(_0x168cc6);
    range2.collapse(true);
    selection.removeAllRanges();
    selection.addRange(range2);
  }
  _0x25652c.commit(_0x51a9a3);
  promptEl.scrollTop = scrollTop;
  promptEl.scrollLeft = scrollLeft;
  return true;
}
