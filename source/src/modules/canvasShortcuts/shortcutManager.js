import { beginModalInteraction } from "../../services/modalInteractionScope.js";
import { generateId } from "../../core/math.js";
import { canManageCanvasShortcuts, createDefaultShortcutCatalog } from "./shortcutCatalog.js";
import { captureShortcutGraph } from "./shortcutGraph.js";
import { createShortcutCard, element } from "./shortcutPresentation.js";
function createDraftItem(_0x559e17 = null) {
  return {
    id: generateId("shortcut"),
    name: _0x559e17 ? "新模板" : "新快捷方式",
    icon: "template",
    subtitle: "",
    badge: "",
    cover: "",
    enabled: true,
    action: _0x559e17 ? {
      kind: "graph",
      graph: structuredClone(_0x559e17)
    } : {
      kind: "node",
      nodeType: "ai-image"
    }
  };
}
export function openShortcutManager({
  catalogStore: _0x3104fa,
  canvasStore: _0x35ae40,
  returnFocus: _0x579662,
  initialGraph = null
}) {
  if (!canManageCanvasShortcuts()) {
    return null;
  }
  const state = _0x3104fa.getState();
  const _0x4fc7c3 = structuredClone(state.catalog);
  let id = _0x4fc7c3.items[0]?.id || "";
  if (initialGraph) {
    if (_0x4fc7c3.items.length >= 64) {
      throw new Error("快捷方式最多 64 项");
    }
    const draftItem = createDraftItem(initialGraph);
    _0x4fc7c3.items.push(draftItem);
    id = draftItem.id;
  }
  let _0x116218 = false;
  let _0x989d27 = false;
  let _0x9202f1 = () => {};
  const element_402da7 = element("div", "canvas-shortcuts-overlay");
  element_402da7.id = "canvasShortcutsManager";
  element_402da7.innerHTML = "<section class=\"canvas-shortcuts-dialog\" role=\"dialog\" aria-modal=\"true\" aria-labelledby=\"canvasShortcutsTitle\">\n    <header><h2 id=\"canvasShortcutsTitle\">空白画布快捷方式</h2><button type=\"button\" data-action=\"close\" aria-label=\"关闭管理界面\">关闭</button></header>\n    <div class=\"canvas-shortcuts-manager-body\">\n      <aside class=\"canvas-shortcuts-sidebar\"><div class=\"canvas-shortcuts-tools\"><button type=\"button\" data-action=\"add\">新增</button><button type=\"button\" data-action=\"defaults\">恢复默认</button></div><div class=\"canvas-shortcuts-list\" role=\"list\" aria-label=\"快捷方式列表\"></div></aside>\n      <div class=\"canvas-shortcuts-editor\">\n        <p class=\"canvas-shortcuts-no-selection\">点击“新增”创建快捷方式</p>\n        <form class=\"canvas-shortcuts-form\" hidden>\n          <label>名称<input name=\"name\" maxlength=\"50\" required autocomplete=\"off\"></label>\n          <label>副标题（可选）<input name=\"subtitle\" maxlength=\"80\" autocomplete=\"off\" placeholder=\"鼠标悬停时显示的说明\"></label>\n          <label>模板分类<select name=\"category\"><option value=\"\">自动按节点类型</option><option value=\"text\">文本生成</option><option value=\"image\">图片生成</option><option value=\"video\">视频生成</option><option value=\"audio\">音频生成</option></select></label>\n          <div class=\"canvas-shortcuts-fields\"><label>图标<select name=\"icon\"><option value=\"text\">文本</option><option value=\"image\">图片</option><option value=\"video\">视频</option><option value=\"audio\">音频</option><option value=\"template\">模板</option></select></label><label>角标（可选）<input name=\"badge\" maxlength=\"24\" autocomplete=\"off\" placeholder=\"例如 SD 2.5\"></label></div>\n          <label>封面图片（可选）<input name=\"coverFile\" type=\"file\" accept=\"image/png,image/jpeg,image/webp\"></label>\n          <button type=\"button\" data-action=\"clear-cover\">移除封面</button>\n          <label>点击后添加<select name=\"action\"><option value=\"ai-text\">文本生成节点</option><option value=\"ai-image\">图片生成节点</option><option value=\"ai-video\">视频生成节点</option><option value=\"ai-audio\">音频生成节点</option><option value=\"graph\">选中节点模板</option></select></label>\n          <div class=\"canvas-shortcuts-graph\" hidden><button type=\"button\" data-action=\"capture\">使用画布选中节点</button><p class=\"canvas-shortcuts-graph-info\"></p><p>保存素材、参数和内部连线；插入后由用户点击生成。</p></div>\n          <label class=\"canvas-shortcuts-checkbox\"><input name=\"enabled\" type=\"checkbox\">在空白画布显示</label>\n          <div class=\"canvas-shortcuts-tools\"><button type=\"button\" data-action=\"up\">上移</button><button type=\"button\" data-action=\"down\">下移</button><button type=\"button\" data-action=\"remove\">删除此项</button></div>\n          <p>卡片预览</p><div class=\"canvas-shortcuts-preview v2-node-menu-compact\"></div>\n        </form>\n      </div>\n    </div>\n    <footer><span class=\"canvas-shortcuts-status\" role=\"status\" aria-live=\"polite\"></span><button type=\"button\" data-action=\"close\">取消</button><button type=\"button\" data-action=\"save\">保存并应用</button></footer>\n  </section>";
  document.body.append(element_402da7);
  const element_24809a = element_402da7.querySelector("form");
  const element_1c58ff = element_402da7.querySelector(".canvas-shortcuts-list");
  const _0x5e993c = element_402da7.querySelector(".canvas-shortcuts-editor");
  const element_17503d = element_402da7.querySelector(".canvas-shortcuts-status");
  element_17503d.tabIndex = -1;
  const _0x19152c = () => _0x4fc7c3.items.find(_0x214fda => _0x214fda.id === id);
  const _0x3645e1 = _0x7ff85b => {
    element_17503d.textContent = _0x7ff85b;
  };
  const _0x3db215 = () => {
    if (_0x989d27) {
      return;
    }
    _0x116218 = true;
    window.removeEventListener("dev-mode-changed", _0x23d151);
    window.removeEventListener("aicanvas:runtime-info", _0x23d151);
    _0x9202f1();
    element_402da7.remove();
  };
  const _0x23d151 = () => {
    if (!canManageCanvasShortcuts()) {
      _0x989d27 = false;
      _0x3db215();
    }
  };
  const _0x149bf3 = () => {
    const _0x5bcc9f = _0x19152c();
    if (!_0x5bcc9f) {
      return;
    }
    element_402da7.querySelector(".canvas-shortcuts-preview").replaceChildren(createShortcutCard(_0x5bcc9f, {
      preview: true
    }));
    const _0x121bb0 = _0x5bcc9f.action.kind === "graph";
    element_402da7.querySelector(".canvas-shortcuts-graph").hidden = !_0x121bb0;
    element_402da7.querySelector(".canvas-shortcuts-graph-info").textContent = _0x121bb0 && _0x5bcc9f.action.graph ? _0x5bcc9f.action.graph.nodes.length + " 个节点 · " + _0x5bcc9f.action.graph.edges.length + " 条连线" : "尚未保存节点，请先在画布中选中内容。";
  };
  const _0x1d6df5 = () => {
    const scrollTop = element_1c58ff.scrollTop;
    element_1c58ff.replaceChildren(..._0x4fc7c3.items.map(_0x5f0188 => {
      const element_9c8e03 = element("div", "canvas-shortcuts-list-row");
      element_9c8e03.setAttribute("role", "listitem");
      const element_592af3 = element("button", _0x5f0188.id === id ? "is-selected" : "", "" + (_0x5f0188.name || "未命名") + (_0x5f0188.enabled ? "" : " · 已隐藏"));
      element_592af3.type = "button";
      element_592af3.dataset.editShortcutId = _0x5f0188.id;
      element_592af3.setAttribute("aria-pressed", String(_0x5f0188.id === id));
      element_9c8e03.append(element_592af3);
      return element_9c8e03;
    }));
    element_1c58ff.scrollTop = scrollTop;
  };
  const _0xee9d73 = () => {
    const _0x245ca8 = _0x19152c();
    element_24809a.hidden = !_0x245ca8;
    element_402da7.querySelector(".canvas-shortcuts-no-selection").hidden = !!_0x245ca8;
    if (!_0x245ca8) {
      return;
    }
    element_24809a.elements.name.value = _0x245ca8.name;
    element_24809a.elements.subtitle.value = _0x245ca8.subtitle || "";
    element_24809a.elements.category.value = _0x245ca8.category || "";
    element_24809a.elements.icon.value = _0x245ca8.icon;
    element_24809a.elements.badge.value = _0x245ca8.badge;
    element_24809a.elements.enabled.checked = _0x245ca8.enabled;
    element_24809a.elements.action.value = _0x245ca8.action.kind === "graph" ? "graph" : _0x245ca8.action.nodeType;
    element_24809a.elements.coverFile.value = "";
    const _0x3ad161 = _0x4fc7c3.items.indexOf(_0x245ca8);
    element_402da7.querySelector("[data-action=\"up\"]").disabled = _0x3ad161 === 0;
    element_402da7.querySelector("[data-action=\"down\"]").disabled = _0x3ad161 === _0x4fc7c3.items.length - 1;
    _0x5e993c.scrollTop = 0;
    _0x149bf3();
  };
  const _0x9e96f6 = () => {
    _0x1d6df5();
    _0xee9d73();
  };
  element_24809a.addEventListener("submit", event_539c0c => event_539c0c.preventDefault());
  element_24809a.addEventListener("input", _0x1e50a9 => {
    const _0x483e17 = _0x19152c();
    if (!_0x483e17 || _0x989d27) {
      return;
    }
    const {
      name: name,
      value: value,
      checked: checked
    } = _0x1e50a9.target;
    if (["name", "subtitle", "badge", "icon"].includes(name)) {
      _0x483e17[name] = value;
    }
    if (name === "category") {
      if (value) {
        _0x483e17.category = value;
      } else {
        delete _0x483e17.category;
      }
    }
    if (name === "enabled") {
      _0x483e17.enabled = checked;
    }
    if (name === "action") {
      _0x483e17.action = value === "graph" ? {
        kind: "graph",
        graph: null
      } : {
        kind: "node",
        nodeType: value
      };
    }
    _0x149bf3();
  });
  element_24809a.addEventListener("change", async _0x1ca067 => {
    _0x1d6df5();
    if (_0x1ca067.target.name !== "coverFile" || _0x989d27) {
      return;
    }
    const _0x4ebedf = _0x19152c();
    const _0x5d35c4 = _0x1ca067.target.files?.[0];
    if (!_0x5d35c4 || !_0x4ebedf) {
      return;
    }
    try {
      if (!/^image\/(png|jpeg|webp)$/.test(_0x5d35c4.type) || _0x5d35c4.size > 1048576) {
        throw new Error("请选择不超过 1 MB 的 PNG、JPEG 或 WebP 图片");
      }
      const promise = await new Promise((_0x55f768, _0x55b4cc) => {
        const fileReader = new FileReader();
        fileReader.onload = () => _0x55f768(fileReader.result);
        fileReader.onerror = () => _0x55b4cc(new Error("封面读取失败"));
        fileReader.readAsDataURL(_0x5d35c4);
      });
      if (_0x116218 || _0x989d27 || _0x19152c() !== _0x4ebedf) {
        return;
      }
      _0x4ebedf.cover = promise;
      _0x149bf3();
      _0x3645e1("");
    } catch (error_22c93b) {
      _0x3645e1(error_22c93b.message);
    }
  });
  element_402da7.addEventListener("click", async event_4f01de => {
    event_4f01de.stopPropagation();
    if (_0x989d27) {
      return;
    }
    const _0x3dae4c = event_4f01de.target.closest("[data-edit-shortcut-id]");
    if (_0x3dae4c) {
      id = _0x3dae4c.dataset.editShortcutId;
      _0x9e96f6();
      element_24809a.elements.name.focus();
      return;
    }
    const action = event_4f01de.target.closest("[data-action]")?.dataset.action;
    if (!action) {
      return;
    }
    if (!canManageCanvasShortcuts()) {
      _0x3db215();
      return;
    }
    try {
      _0x3645e1("");
      if (action === "close") {
        _0x3db215();
        return;
      }
      if (action === "add") {
        if (_0x4fc7c3.items.length >= 64) {
          throw new Error("快捷方式最多 64 项");
        }
        const draftItem = createDraftItem();
        _0x4fc7c3.items.push(draftItem);
        id = draftItem.id;
      } else if (action === "defaults") {
        _0x4fc7c3.items = createDefaultShortcutCatalog().items;
        id = _0x4fc7c3.items[0].id;
      } else if (action === "capture" && _0x19152c()) {
        _0x19152c().action = {
          kind: "graph",
          graph: captureShortcutGraph(_0x35ae40)
        };
      } else if (action === "clear-cover" && _0x19152c()) {
        _0x19152c().cover = "";
      } else if (action === "remove") {
        const index = _0x4fc7c3.items.findIndex(_0x5559f1 => _0x5559f1.id === id);
        if (index >= 0) {
          _0x4fc7c3.items.splice(index, 1);
        }
        id = _0x4fc7c3.items[Math.min(index, _0x4fc7c3.items.length - 1)]?.id || "";
      } else if (["up", "down"].includes(action)) {
        const index = _0x4fc7c3.items.findIndex(_0x354aa5 => _0x354aa5.id === id);
        const _0x4da099 = index + (action === "up" ? -1 : 1);
        if (index >= 0 && _0x4da099 >= 0 && _0x4da099 < _0x4fc7c3.items.length) {
          [_0x4fc7c3.items[index], _0x4fc7c3.items[_0x4da099]] = [_0x4fc7c3.items[_0x4da099], _0x4fc7c3.items[index]];
        }
      } else if (action === "save") {
        if (!element_24809a.hidden && !element_24809a.reportValidity()) {
          return;
        }
        _0x989d27 = true;
        element_402da7.setAttribute("aria-busy", "true");
        element_17503d.focus();
        element_402da7.querySelectorAll("button, input, select").forEach(_0x2f356d => {
          _0x2f356d.disabled = true;
        });
        _0x3645e1("正在保存…");
        try {
          await _0x3104fa.save(_0x4fc7c3, state.revision);
          _0x989d27 = false;
          _0x3db215();
        } finally {
          _0x989d27 = false;
          element_402da7.removeAttribute("aria-busy");
          element_402da7.querySelectorAll("button, input, select").forEach(_0x56b286 => {
            _0x56b286.disabled = false;
          });
          if (!_0x116218) {
            element_402da7.querySelector("[data-action=\"save\"]").focus();
          }
        }
        return;
      }
      _0x9e96f6();
      if (element_24809a.hidden) {
        element_402da7.querySelector("[data-action=\"add\"]").focus();
      }
    } catch (error_3ffb1b) {
      if (!_0x116218) {
        _0x3645e1(error_3ffb1b.message || "保存失败，请重试");
      }
    }
  });
  element_402da7.addEventListener("dblclick", event_20891d => event_20891d.stopPropagation());
  window.addEventListener("dev-mode-changed", _0x23d151);
  window.addEventListener("aicanvas:runtime-info", _0x23d151);
  _0x9e96f6();
  _0x9202f1 = beginModalInteraction({
    root: element_402da7,
    onClose: _0x3db215,
    returnFocus: _0x579662,
    preferredSelector: "input[name=\"name\"]"
  });
  return element_402da7;
}
