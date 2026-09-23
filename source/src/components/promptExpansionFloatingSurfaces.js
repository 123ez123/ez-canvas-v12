export function hostPromptFloatingSurfaces(element_1c45dc, _0xbbf6d3, {
  externalDialogSelector: _0x4f83a9,
  onExternalDialog: _0x12e448
} = {}) {
  const ownerDocument = element_1c45dc.ownerDocument;
  const map = new Map();
  function _0x22fd10(element_2ebcdf) {
    if (!element_2ebcdf.matches?.(_0xbbf6d3) || element_2ebcdf.parentNode === element_1c45dc) {
      return;
    }
    if (!map.has(element_2ebcdf)) {
      const comment = ownerDocument.createComment("prompt-floating-surface");
      element_2ebcdf.before(comment);
      map.set(element_2ebcdf, comment);
    }
    element_1c45dc.appendChild(element_2ebcdf);
  }
  [...ownerDocument.body.children].forEach(_0x22fd10);
  const mutationObserver = new ownerDocument.defaultView.MutationObserver(_0x54a7ae => {
    for (const _0x474b7d of _0x54a7ae) {
      if (_0x474b7d.target === element_1c45dc) {
        for (const _0x4ebbbd of _0x474b7d.removedNodes) {
          if (_0x4ebbbd.parentNode === element_1c45dc || _0x4ebbbd.parentNode === ownerDocument.body) {
            continue;
          }
          map.get(_0x4ebbbd)?.remove();
          map.delete(_0x4ebbbd);
        }
        continue;
      }
      for (const element_409f21 of _0x474b7d.addedNodes) {
        if (_0x4f83a9 && element_409f21.matches?.(_0x4f83a9)) {
          _0x12e448?.();
          return;
        }
        _0x22fd10(element_409f21);
      }
    }
  });
  mutationObserver.observe(ownerDocument.body, {
    childList: true
  });
  mutationObserver.observe(element_1c45dc, {
    childList: true
  });
  return () => {
    mutationObserver.disconnect();
    for (const [_0xde76, _0x2c6791] of map) {
      if (_0xde76.parentNode === element_1c45dc && _0x2c6791.parentNode) {
        _0x2c6791.before(_0xde76);
      }
      _0x2c6791.remove();
    }
    map.clear();
  };
}
