const SCROLLERS = [".storyboard-3d-timeline-grid", ".storyboard-3d-timeline-toolbar", ".storyboard-3d-timeline-key-editor", ".storyboard-3d-director-path-points"];
const controlKey = _0x3fef7e => JSON.stringify({
  tag: _0x3fef7e?.tagName,
  data: Object.entries(_0x3fef7e?.dataset || {}).sort(([_0x161262], [_0x4da560]) => _0x161262.localeCompare(_0x4da560)),
  clip: _0x3fef7e?.closest?.("[data-director-clip]")?.dataset.directorClip || ""
});
export function captureTimelinePresentation(_0x1aa856) {
  const element_2929bb = _0x1aa856?.querySelector?.("[data-storyboard-3d-shot-timeline]");
  if (!element_2929bb) {
    return null;
  }
  const activeElement = element_2929bb.ownerDocument.activeElement;
  return {
    shotId: element_2929bb.dataset.shotId,
    details: [...element_2929bb.querySelectorAll("details")].map((element_13f01f, _0x285010) => ({
      index: _0x285010,
      text: element_13f01f.querySelector("summary")?.textContent,
      open: element_13f01f.open
    })),
    scroll: SCROLLERS.map(_0x1d0b33 => {
      const _0xe16a1b = element_2929bb.querySelector(_0x1d0b33);
      return {
        selector: _0x1d0b33,
        top: _0xe16a1b?.scrollTop || 0,
        left: _0xe16a1b?.scrollLeft || 0
      };
    }),
    focus: element_2929bb.contains(activeElement) ? controlKey(activeElement) : null,
    selection: typeof activeElement?.selectionStart === "number" ? [activeElement.selectionStart, activeElement.selectionEnd] : null
  };
}
export function restoreTimelinePresentation(_0x355102, element_2a645c) {
  const element_15628d = _0x355102?.querySelector?.("[data-storyboard-3d-shot-timeline]");
  if (!element_2a645c || element_2a645c.shotId !== element_15628d?.dataset.shotId) {
    return;
  }
  const _0x4e2d87 = element_15628d.querySelectorAll("details");
  for (const _0x2a5056 of element_2a645c.details || []) {
    if (_0x4e2d87[_0x2a5056.index]?.querySelector("summary")?.textContent === _0x2a5056.text) {
      _0x4e2d87[_0x2a5056.index].open = _0x2a5056.open;
    }
  }
  if (element_2a645c.focus) {
    queueMicrotask(() => {
      const element_23b04f = _0x355102?.querySelector?.("[data-storyboard-3d-shot-timeline]");
      if (element_23b04f?.dataset.shotId !== element_2a645c.shotId) {
        return;
      }
      const element_c951bc = [...element_23b04f.querySelectorAll("input, select, button, textarea")].find(_0x2425c0 => controlKey(_0x2425c0) === element_2a645c.focus);
      const activeElement = element_23b04f.ownerDocument.activeElement;
      if (!element_c951bc?.isConnected || activeElement !== element_23b04f.ownerDocument.body && activeElement !== element_c951bc) {
        return;
      }
      element_c951bc.focus({
        preventScroll: true
      });
      if (element_2a645c.selection && typeof element_c951bc.selectionStart === "number") {
        element_c951bc.setSelectionRange(...element_2a645c.selection);
      }
    });
  }
  element_2a645c.scroll.forEach(({
    selector: _0x28a99c,
    top: _0x818da8,
    left: _0x476d1f
  }) => {
    const _0x157641 = element_15628d.querySelector(_0x28a99c);
    if (_0x157641) {
      _0x157641.scrollTop = _0x818da8;
      _0x157641.scrollLeft = _0x476d1f;
    }
  });
}
