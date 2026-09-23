export function bindStoryboardNodeEvents(_0x1fc6f2, {
  store: _0x15f3c3,
  normalizeEmptyCell: _0x492ce8
} = {}) {
  const el = _0x1fc6f2.el;
  const _0x36713a = el.querySelector(".act-aspect");
  const _0x3ef58c = el.querySelector(".act-grid");
  const _0x5e551e = el.querySelector(".act-split-lines");
  const _0x141346 = el.querySelector(".act-edit");
  const _0x51acf0 = el.querySelector(".act-compose");
  const _0x585cf7 = el.querySelector(".act-clear");
  const _0x55ffae = el.querySelector(".act-collapse");
  [_0x36713a, _0x3ef58c, _0x5e551e, _0x141346, _0x51acf0, _0x585cf7, _0x55ffae].forEach(element_158425 => {
    if (!element_158425) {
      return;
    }
    element_158425.addEventListener("pointerdown", event_1b89df => event_1b89df.stopPropagation());
    element_158425.addEventListener("dblclick", event_4fc979 => event_4fc979.stopPropagation());
  });
  if (_0x5e551e) {
    _0x5e551e.onclick = async event_195bc7 => {
      event_195bc7.stopPropagation();
      event_195bc7.target.closest("button")?.blur();
      if (_0x1fc6f2._isCustomGridEditing) {
        await _0x1fc6f2._confirmCustomGridEdit();
        if (!_0x1fc6f2._isCustomGridEditing) {
          _0x1fc6f2._closeMenu();
        }
        return;
      }
      if (_0x1fc6f2._enterCustomGridEdit()) {
        _0x1fc6f2._showSplitLinesMenu(_0x5e551e);
      }
    };
  }
  if (_0x141346) {
    _0x141346.onclick = event_2c505a => {
      event_2c505a.stopPropagation();
      event_2c505a.target.closest("button")?.blur();
      _0x1fc6f2._toggleEdit(!_0x1fc6f2._isEditing);
    };
  }
  if (_0x1fc6f2._container) {
    _0x1fc6f2._container.ondblclick = event_5578fa => {
      event_5578fa.stopPropagation();
      _0x1fc6f2._toggleEdit(true);
    };
  }
  if (_0x36713a) {
    _0x36713a.onclick = event_177b18 => {
      event_177b18.stopPropagation();
      event_177b18.target.closest("button")?.blur();
      if (_0x1fc6f2._isCustomGridEditing) {
        return;
      }
      if (_0x1fc6f2._activeMenu === "aspect") {
        _0x1fc6f2._closeMenu();
      } else {
        _0x1fc6f2._showAspectMenu(_0x36713a);
      }
    };
  }
  if (_0x3ef58c) {
    _0x3ef58c.onclick = event_2d34f4 => {
      event_2d34f4.stopPropagation();
      event_2d34f4.target.closest("button")?.blur();
      if (_0x1fc6f2._isCustomGridEditing) {
        return;
      }
      if (_0x1fc6f2._activeMenu === "grid") {
        _0x1fc6f2._closeMenu();
      } else {
        _0x1fc6f2._showGridMenu(_0x3ef58c);
      }
    };
  }
  if (_0x51acf0) {
    _0x51acf0.onclick = async event_407a71 => {
      event_407a71.stopPropagation();
      event_407a71.target.closest("button")?.blur();
      if (_0x1fc6f2._isComposing) {
        return;
      }
      await _0x1fc6f2._compose();
    };
  }
  if (_0x585cf7) {
    _0x585cf7.onclick = event_320e06 => {
      event_320e06.stopPropagation();
      event_320e06.target.closest("button")?.blur();
      const _0x44cdc3 = _0x1fc6f2._data.cells.map(_0x330a25 => _0x492ce8(_0x330a25));
      _0x15f3c3.updateNodeData(_0x1fc6f2.id, {
        cells: _0x44cdc3
      });
    };
  }
  if (_0x55ffae) {
    _0x55ffae.onclick = event_348f47 => {
      event_348f47.stopPropagation();
      event_348f47.target.closest("button")?.blur();
      _0x1fc6f2._toggleCollapse(!_0x1fc6f2._isCollapsed);
    };
  }
  const element_6d1437 = _0x1fc6f2.el.querySelector(".sb-collapsed-badge");
  if (element_6d1437) {
    element_6d1437.addEventListener("click", event_6e689d => {
      event_6e689d.stopPropagation();
      _0x1fc6f2._toggleCollapse(false);
    });
    element_6d1437.addEventListener("mouseenter", () => {
      element_6d1437.style.background = "var(--black-80)";
    });
    element_6d1437.addEventListener("mouseleave", () => {
      element_6d1437.style.background = "var(--black-60)";
    });
  }
}
