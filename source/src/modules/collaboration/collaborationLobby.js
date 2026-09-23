import { createContextMenuIcon } from "../../components/contextMenuIcon.js";
export function createCollaborationLobby({
  root: _0x3da446,
  head: _0x4d0904,
  actions: _0x5dc183,
  element: _0x307411,
  button: _0x4aed21,
  input: _0x4bd469,
  run: _0x55ba96,
  isBusy: _0x36add9
}) {
  let _0x345a2b = "host";
  let _0xd9ed03 = false;
  let _0x3701cb = "";
  const _0x73e260 = _0x307411("div", "collaboration-profile");
  const element_2e501e = _0x4bd469("协作昵称", _0x73e260);
  element_2e501e.maxLength = 32;
  element_2e501e.addEventListener("change", () => _0x5dc183.setDisplayName(element_2e501e.value));
  const element_1b1824 = _0x307411("button", "collaboration-button collaboration-quiet");
  element_1b1824.type = "button";
  element_1b1824.setAttribute("aria-label", "修改协作昵称");
  element_1b1824.append(createContextMenuIcon("edit"));
  element_1b1824.addEventListener("click", () => {
    element_2e501e.focus();
    element_2e501e.select();
  });
  _0x73e260.append(element_1b1824);
  _0x4d0904.insertBefore(_0x73e260, _0x4d0904.lastChild);
  const element_3b32c6 = _0x307411("div", "collaboration-tabs");
  element_3b32c6.setAttribute("role", "tablist");
  element_3b32c6.setAttribute("aria-label", "协作方式");
  const _0xf45bf2 = {};
  const _0x3c6bfd = {};
  _0x3da446.append(element_3b32c6);
  for (const [_0x5f4083, _0x507687] of [["host", "开房"], ["join", "加入"]]) {
    const element_413806 = _0x307411("button", "collaboration-button collaboration-tab", _0x507687);
    element_413806.type = "button";
    element_413806.id = "collaboration-" + _0x5f4083 + "-tab";
    element_413806.setAttribute("role", "tab");
    element_413806.setAttribute("aria-controls", "collaboration-" + _0x5f4083 + "-view");
    element_413806.addEventListener("click", () => _0x4e4633(_0x5f4083));
    element_413806.addEventListener("keydown", event => {
      if (!["ArrowLeft", "ArrowRight", "Home", "End"].includes(event.key)) {
        return;
      }
      event.preventDefault();
      _0x4e4633(event.key === "Home" ? "host" : event.key === "End" ? "join" : _0x345a2b === "host" ? "join" : "host");
      _0x3c6bfd[_0x345a2b].focus();
    });
    const element_40bf6f = _0x307411("div", "collaboration-lobby-view");
    element_40bf6f.id = "collaboration-" + _0x5f4083 + "-view";
    element_40bf6f.setAttribute("role", "tabpanel");
    element_40bf6f.setAttribute("aria-labelledby", element_413806.id);
    _0x3c6bfd[_0x5f4083] = element_413806;
    _0xf45bf2[_0x5f4083] = element_40bf6f;
    element_3b32c6.append(element_413806);
    _0x3da446.append(element_40bf6f);
  }
  function _0x4e4633(_0xc3ea01) {
    if (_0x3701cb && _0xc3ea01 !== _0x3701cb) {
      return;
    }
    if (_0xc3ea01 !== _0x345a2b) {
      _0x5bc31e();
    }
    _0x345a2b = _0xc3ea01;
    element_3b32c6.dataset.mode = _0x345a2b;
    for (const _0x39e8b6 of Object.keys(_0xf45bf2)) {
      _0xf45bf2[_0x39e8b6].hidden = !!_0x3701cb || _0x39e8b6 !== _0x345a2b;
      _0x3c6bfd[_0x39e8b6].disabled = !!_0x3701cb && _0x39e8b6 !== _0x3701cb;
      _0x3c6bfd[_0x39e8b6].setAttribute("aria-selected", String(_0x39e8b6 === _0x345a2b));
      _0x3c6bfd[_0x39e8b6].tabIndex = _0x39e8b6 === _0x345a2b ? 0 : -1;
    }
  }
  const element_2dd8cc = _0x307411("div", "collaboration-current");
  element_2dd8cc.append(createContextMenuIcon("source", {
    size: 28
  }));
  const _0x425ef4 = _0x307411("div", "collaboration-current-text");
  const _0x2a7fb5 = _0x307411("span", "collaboration-node-count collaboration-subtle");
  _0x425ef4.append(_0x307411("strong", "", "当前画布"), _0x2a7fb5);
  element_2dd8cc.append(_0x425ef4);
  let _0x13c481 = "";
  let _0x379ab7 = false;
  const _0x2bc5cc = _0x307411("div", "collaboration-host-actions");
  element_2dd8cc.append(_0x2bc5cc);
  const element_11504e = _0x307411("button", "collaboration-button collaboration-primary", "立即开房");
  element_11504e.type = "button";
  _0x2bc5cc.append(element_11504e);
  element_11504e.addEventListener("click", () => {
    if (!_0x13c481) {
      return _0x55ba96(element_11504e, () => _0x5dc183.create());
    }
    _0x379ab7 = true;
    element_11504e.hidden = true;
    element_2117ec.hidden = false;
    element_2dd8cc.classList.add("is-choosing");
    element_226cad.focus();
  });
  const element_2117ec = _0x307411("div", "collaboration-host-choice");
  element_2117ec.hidden = true;
  element_2117ec.setAttribute("role", "group");
  element_2117ec.setAttribute("aria-label", "恢复上次协作或新建协作");
  _0x2bc5cc.append(element_2117ec);
  const element_226cad = _0x4aed21("恢复上次", () => _0x5dc183.resume(), element_2117ec);
  element_226cad.classList.add("collaboration-primary");
  _0x4aed21("新建协作", () => _0x5dc183.create({
    fresh: true
  }), element_2117ec);
  function _0x5bc31e() {
    _0x379ab7 = false;
    element_11504e.hidden = false;
    element_2117ec.hidden = true;
    element_2dd8cc.classList.remove("is-choosing");
  }
  element_2117ec.addEventListener("keydown", event => {
    if (event.key !== "Escape" || element_2117ec.querySelector("[aria-busy=\"true\"]")) {
      return;
    }
    event.preventDefault();
    event.stopPropagation();
    _0x5bc31e();
    element_11504e.focus();
  });
  _0xf45bf2.host.append(element_2dd8cc);
  const element_3dd440 = _0x307411("div", "collaboration-section");
  element_3dd440.hidden = true;
  element_3dd440.setAttribute("aria-label", "协作端口恢复");
  const _0x8f8222 = _0x307411("p", "collaboration-subtle");
  const _0xf9fd13 = _0x307411("div", "collaboration-actions");
  const _0x3918a8 = _0x4aed21("重试原端口", () => _0x5dc183.retryHostPort(), _0xf9fd13, "正在重试协作连接…");
  const _0x342a08 = _0x4aed21("更换端口并继续", () => _0x5dc183.retryHostPort(true), _0xf9fd13, "正在更换协作端口…");
  element_3dd440.append(_0x8f8222, _0x307411("p", "collaboration-subtle", "更换后，本机所有房间的旧邀请地址将不可用。房间与画布保留，请生成并重新发送邀请信息。"), _0xf9fd13);
  _0xf45bf2.host.append(element_3dd440);
  _0xf45bf2.join.append(_0x307411("h3", "", "加入协作画布"), _0x307411("p", "collaboration-subtle", "粘贴房主发来的邀请信息，即可加入。"));
  const element_4fab50 = _0x4bd469("邀请连接信息", _0xf45bf2.join, {
    placeholder: "粘贴房主生成的 AICLAN2.…"
  });
  const element_1d8d5e = _0x4aed21("加入协作", () => _0x5dc183.join(element_4fab50.value.trim()), _0xf45bf2.join);
  element_1d8d5e.classList.add("collaboration-primary");
  element_1d8d5e.disabled = true;
  element_4fab50.addEventListener("input", () => {
    element_1d8d5e.disabled = _0x36add9() || !element_4fab50.value.trim();
  });
  element_4fab50.addEventListener("keydown", event => {
    if (event.key === "Enter" && !event.isComposing) {
      event.preventDefault();
      element_1d8d5e.click();
    }
  });
  const _0x3046d1 = _0x307411("div", "collaboration-lobby-footer");
  const _0x5f1abc = _0x307411("div", "collaboration-session-slot");
  _0x3da446.append(_0x5f1abc);
  const _0x5cc0c7 = _0x307411("div", "collaboration-session-controls");
  _0x3da446.append(_0x5cc0c7);
  const _0x59ac8a = _0x307411("span", "collaboration-subtle", "已使用本机画布授权");
  const _0x3f67a0 = _0x307411("details", "collaboration-help");
  const element_22bc7f = _0x307411("summary", "", "连接说明");
  element_22bc7f.prepend(createContextMenuIcon("details"));
  _0x3f67a0.append(element_22bc7f, _0x307411("p", "collaboration-subtle", "本机作为房主，成员通过局域网或 VPN 连接。加入先同步节点，素材按需从房主读取，视频分段播放；房主离线后协作暂停。成员新增素材只传给房主，生成费用由发起人自己的模型账号承担。"), _0x307411("p", "collaboration-subtle", "本机文件分片续传，单文件上限 2 GiB，房间素材总量上限 5 GiB；临时或远程素材上限 256 MiB。再次协作时打开原画布开房；项目文件只能由房主保存。"));
  _0x3046d1.append(_0x59ac8a, _0x3f67a0);
  _0x3da446.append(_0x3046d1);
  _0x4e4633("host");
  return {
    resetHostChoice: _0x5bc31e,
    mountSession(_0x38fb77) {
      _0x5f1abc.append(_0x38fb77);
    },
    mountSessionControls(..._0x4a79ed) {
      _0x5cc0c7.append(..._0x4a79ed);
    },
    render(_0x34da36) {
      element_3dd440.hidden = !_0x34da36.hostPortConflict || !!_0x34da36.session;
      _0x8f8222.textContent = _0x34da36.hostPortConflict?.message || "";
      _0x3918a8.disabled = _0x342a08.disabled = _0x36add9();
      element_11504e.disabled = _0x36add9();
      _0x73e260.hidden = _0x3da446.hidden || !!_0x34da36.session;
      element_3b32c6.hidden = !!_0x34da36.session;
      _0x3046d1.hidden = !!_0x34da36.session;
      _0x5cc0c7.hidden = !_0x34da36.session;
      element_2e501e.readOnly = !!_0x34da36.session;
      element_1b1824.hidden = !!_0x34da36.session;
      if (document.activeElement !== element_2e501e) {
        element_2e501e.value = _0x34da36.displayName || "成员";
      }
      _0x3701cb = _0x34da36.session ? _0x34da36.session.role === "owner" ? "host" : "join" : "";
      if (_0x3701cb) {
        _0x4e4633(_0x3701cb);
      } else if (_0xd9ed03) {
        _0x4e4633("host");
      }
      _0x5f1abc.hidden = !_0x34da36.session;
      _0xd9ed03 = !!_0x34da36.session;
      _0x2a7fb5.textContent = (_0x34da36.nodeCount || 0) + " 个节点";
      const _0x1d754f = _0x34da36.resumeRoom && !_0x34da36.session ? _0x34da36.resumeRoom.canvasId + ":" + _0x34da36.resumeRoom.roomId + ":" + _0x34da36.resumeRoom.hosting : "";
      if (_0x379ab7 && _0x1d754f !== _0x13c481) {
        _0x5bc31e();
      }
      _0x13c481 = _0x1d754f;
      if (!element_1d8d5e.hasAttribute("aria-busy")) {
        element_1d8d5e.disabled = !element_4fab50.value.trim();
      }
    }
  };
}
