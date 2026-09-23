import { createContextMenuIcon } from "../../components/contextMenuIcon.js";
export function createCollaborationNicknameEditor({
  row: _0x290dda,
  controls: _0x4d3760,
  element: _0x404421,
  button: _0x57e8d6,
  run: _0x100e36,
  actions: _0x21f9eb,
  getState: _0xc5873e,
  person: _0x557459
}) {
  let _0x238924 = _0x557459.name;
  let _0x135340 = false;
  let _0x2258e7 = false;
  const session = _0xc5873e().session;
  const _0x24a873 = () => !_0x2258e7 && _0xc5873e().session?.roomId === session.roomId && _0xc5873e().actorId === _0x557459.id;
  const element_50534b = _0x404421("form", "collaboration-nickname-editor");
  element_50534b.hidden = true;
  const element_1ec043 = _0x404421("input", "collaboration-input");
  element_1ec043.maxLength = 32;
  element_1ec043.required = true;
  element_1ec043.setAttribute("aria-label", "新的协作昵称");
  element_1ec043.autocomplete = "off";
  const element_57fa92 = _0x57e8d6("", () => {
    element_1ec043.value = _0x238924;
    element_50534b.hidden = false;
    element_57fa92.hidden = true;
    element_1ec043.focus();
    element_1ec043.select();
  }, _0x4d3760, false);
  element_57fa92.setAttribute("aria-label", "修改我的协作昵称");
  element_57fa92.append(createContextMenuIcon("edit"));
  const _0x256de2 = _0x404421("button", "collaboration-button", "保存");
  _0x256de2.type = "submit";
  const element_4c818a = _0x404421("button", "collaboration-button", "取消");
  element_4c818a.type = "button";
  function _0x7cfff2(_0x37c554 = false) {
    element_50534b.hidden = true;
    element_57fa92.hidden = false;
    if (_0x37c554 && _0x24a873()) {
      element_57fa92.focus();
    }
  }
  element_4c818a.addEventListener("click", () => {
    if (!_0x135340) {
      _0x7cfff2(true);
    }
  });
  element_1ec043.addEventListener("input", () => element_1ec043.setCustomValidity(""));
  element_50534b.addEventListener("keydown", event => {
    if (event.isComposing || event.keyCode === 229) {
      if (event.key === "Enter") {
        event.preventDefault();
      }
      return;
    }
    if (event.key === "Escape") {
      event.preventDefault();
      event.stopPropagation();
      if (!_0x135340) {
        _0x7cfff2(true);
      }
    }
  });
  element_50534b.addEventListener("submit", async event_368e89 => {
    event_368e89.preventDefault();
    if (!_0x24a873() || _0x135340) {
      return;
    }
    const _0x384a9a = element_1ec043.value.trim();
    if (!_0x384a9a) {
      element_1ec043.setCustomValidity("请输入昵称");
      element_1ec043.reportValidity();
      return;
    }
    if (_0x384a9a === _0x238924) {
      _0x7cfff2(true);
      return;
    }
    await _0x100e36(_0x256de2, async () => {
      _0x135340 = true;
      element_1ec043.disabled = true;
      element_4c818a.disabled = true;
      element_57fa92.disabled = true;
      try {
        await _0x21f9eb.renameSelf(_0x384a9a);
        if (_0x24a873()) {
          _0x238924 = _0x384a9a;
          element_57fa92.disabled = false;
          _0x7cfff2(!element_50534b.hidden);
        }
      } finally {
        _0x135340 = false;
        element_1ec043.disabled = false;
        element_4c818a.disabled = false;
        element_57fa92.disabled = false;
      }
    }, "正在更新昵称…");
  });
  element_50534b.append(element_1ec043, _0x256de2, element_4c818a);
  _0x290dda.append(element_50534b);
  return {
    update(_0x48000d) {
      _0x238924 = _0x48000d;
    },
    close() {
      _0x7cfff2();
    },
    destroy() {
      _0x2258e7 = true;
    }
  };
}
