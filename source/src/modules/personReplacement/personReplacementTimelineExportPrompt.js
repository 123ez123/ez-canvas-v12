import { desktopBridge } from "../../services/desktopBridge.js";
import { beginModalInteraction } from "../../services/modalInteractionScope.js";
let sequence = 0;
export function createPersonReplacementTimelineExportPrompt({
  documentObject = globalThis.document,
  openJianying = () => desktopBridge.nodeExport.openJianying()
} = {}) {
  let _0x254826 = null;
  const _0x38bcfa = () => _0x254826?.();
  const _0x5670bd = (_0x2c79e4, _0x38c984) => {
    _0x38bcfa();
    if (!documentObject?.body || !documentObject.createElement) {
      return Promise.resolve(_0x2c79e4);
    }
    return new Promise(_0x1745c1 => {
      const element = documentObject.createElement("div");
      element.className = "custom-confirm-overlay person-replacement-timeline-export-confirm";
      const _0x291a9c = "person-replacement-export-confirm-" + ++sequence;
      element.innerHTML = "<section class=\"custom-confirm-box\" role=\"dialog\" aria-modal=\"true\" aria-labelledby=\"" + _0x291a9c + "\" aria-describedby=\"" + _0x291a9c + "-message\" tabindex=\"-1\">\n        <div class=\"confirm-title\" id=\"" + _0x291a9c + "\">是否立即打开剪映？</div>\n        <div class=\"confirm-msg\" id=\"" + _0x291a9c + "-message\"></div>\n        <div class=\"confirm-btns\">\n          <button type=\"button\" class=\"confirm-btn confirm-cancel\">稍后</button>\n          <button type=\"button\" class=\"confirm-btn confirm-ok\">打开剪映</button>\n        </div>\n      </section>";
      element.querySelector(".confirm-msg").textContent = "草稿“" + (_0x38c984 || "替换工作室") + "”已保存到剪映草稿目录。";
      const element_4254b3 = element.querySelector("[role=dialog]");
      const element_145b3c = element.querySelector(".confirm-cancel");
      const element_21fa7d = element.querySelector(".confirm-ok");
      let _0x1008cf = false;
      let _0x13bb70 = false;
      let _0x58eb9e = () => {};
      const _0x44a662 = _0x1e8246 => {
        if (_0x13bb70) {
          return;
        }
        _0x13bb70 = true;
        _0x254826 = null;
        element.remove();
        _0x58eb9e();
        _0x1745c1(_0x1e8246);
      };
      _0x254826 = () => _0x44a662({
        ..._0x2c79e4,
        jianyingLaunch: "skipped"
      });
      const _0x520d5b = () => {
        if (!_0x1008cf) {
          _0x254826?.();
        }
      };
      element_145b3c.addEventListener("click", _0x520d5b);
      element.addEventListener("click", _0x433227 => {
        if (_0x433227.target === element) {
          _0x520d5b();
        }
      });
      element_21fa7d.addEventListener("click", async () => {
        if (_0x1008cf || _0x13bb70) {
          return;
        }
        _0x1008cf = true;
        element_21fa7d.disabled = true;
        element_145b3c.disabled = true;
        element_21fa7d.setAttribute("aria-busy", "true");
        element_21fa7d.innerHTML = "<span class=\"storyboard-script-loading-spinner\" aria-hidden=\"true\"></span><span>正在打开…</span>";
        element_4254b3.focus({
          preventScroll: true
        });
        try {
          const _0x3e42f8 = await openJianying();
          _0x44a662(_0x3e42f8?.success ? {
            ..._0x2c79e4,
            jianyingLaunch: "opened"
          } : {
            ..._0x2c79e4,
            jianyingLaunch: "failed",
            jianyingLaunchError: "草稿已保存，" + (_0x3e42f8?.error || "请手动打开剪映。")
          });
        } catch {
          _0x44a662({
            ..._0x2c79e4,
            jianyingLaunch: "failed",
            jianyingLaunchError: "草稿已保存，请手动打开剪映。"
          });
        }
      });
      documentObject.body.appendChild(element);
      _0x58eb9e = beginModalInteraction({
        root: element_4254b3,
        onClose: _0x520d5b,
        preferredSelector: ".confirm-cancel"
      });
    });
  };
  return Object.freeze({
    show: _0x5670bd,
    close: _0x38bcfa,
    destroy: _0x38bcfa
  });
}
