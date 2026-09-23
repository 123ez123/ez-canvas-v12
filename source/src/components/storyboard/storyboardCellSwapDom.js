function restorePendingSource(_0x49bc75, _0x579db9, _0x4f6f0d) {
  if (_0x579db9) {
    _0x49bc75.__storyboardPendingSrc = _0x4f6f0d;
  } else {
    delete _0x49bc75.__storyboardPendingSrc;
  }
}
export function applyImmediateStoryboardCellSwap(_0xa48880, _0x2e7bcd, _0x1c3892) {
  const _0x270ef = Number(_0x2e7bcd);
  const _0x349a93 = Number(_0x1c3892);
  const _0x46b507 = () => {};
  if (!Number.isInteger(_0x270ef) || !Number.isInteger(_0x349a93) || _0x270ef === _0x349a93 || _0x270ef < 0 || _0x349a93 < 0 || !_0xa48880 || _0x270ef >= _0xa48880.length || _0x349a93 >= _0xa48880.length) {
    return {
      ok: false,
      revert: _0x46b507
    };
  }
  const element_b2b150 = _0xa48880[_0x270ef]?.querySelector?.(".cell-content-wrap") || null;
  const element_5c9cf1 = _0xa48880[_0x349a93]?.querySelector?.(".cell-content-wrap") || null;
  if (!element_b2b150 || !element_5c9cf1) {
    return {
      ok: false,
      revert: _0x46b507
    };
  }
  const _0x155a6e = Array.from(element_b2b150.childNodes || []);
  const _0x3059b6 = Array.from(element_5c9cf1.childNodes || []);
  const __storyboardPendingSrc = element_b2b150.__storyboardPendingSrc;
  const __storyboardPendingSrc2 = element_5c9cf1.__storyboardPendingSrc;
  const _0x5800ff = Object.prototype.hasOwnProperty.call(element_b2b150, "__storyboardPendingSrc");
  const _0xeacfac = Object.prototype.hasOwnProperty.call(element_5c9cf1, "__storyboardPendingSrc");
  element_b2b150.replaceChildren(..._0x3059b6);
  element_5c9cf1.replaceChildren(..._0x155a6e);
  delete element_b2b150.__storyboardPendingSrc;
  delete element_5c9cf1.__storyboardPendingSrc;
  let _0xef81af = false;
  const _0x469060 = () => {
    if (_0xef81af) {
      return;
    }
    _0xef81af = true;
    element_b2b150.replaceChildren(..._0x155a6e);
    element_5c9cf1.replaceChildren(..._0x3059b6);
    restorePendingSource(element_b2b150, _0x5800ff, __storyboardPendingSrc);
    restorePendingSource(element_5c9cf1, _0xeacfac, __storyboardPendingSrc2);
  };
  return {
    ok: true,
    revert: _0x469060
  };
}
