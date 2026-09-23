import { showError, showWarning } from "../../services/index.js";
import { markSystemClipboardWrite } from "../../modules/clipboard.js";
import AppStoreDefault from "../../core/stores/appStore.js";
import { registerStaticInnerHTML, sanitizeRichTextHtml } from "../../utils/dom.js";
import { TEXT_TOOLBAR_HTML } from "./textToolbarHtml.js";
import { bindStoryboardScriptToolbarAction } from "./storyboardScriptAction.js";
import { bindNodeToolbarFullscreenOverlay, closeExistingNodeToolbarFullscreen } from "./fullscreenOverlayToggle.js";
import { t } from "../../i18n/index.js";
export { TEXT_TOOLBAR_HTML };
registerStaticInnerHTML("toolbar:text", TEXT_TOOLBAR_HTML);
const TEXT_FULLSCREEN_OVERLAY_SELECTOR = "[data-node-toolbar-text-fullscreen-overlay='true']";
function textToolbarText(_0x1f4ecd) {
  return t("nodeToolbar.text." + _0x1f4ecd);
}
export function bindTextToolbarEvents(element_2ccb16, _0x1d1a95, _0x4dc7f9) {
  if (!element_2ccb16) {
    return;
  }
  element_2ccb16.addEventListener("pointerdown", event_f98b68 => event_f98b68.stopPropagation());
  element_2ccb16.addEventListener("dblclick", event_47d4d8 => {
    event_47d4d8.preventDefault();
    event_47d4d8.stopPropagation();
  });
  const _0xb8cce9 = (..._0x528f8e) => {
    for (const _0x530eaf of _0x528f8e) {
      if (typeof _0x530eaf === "string") {
        return _0x530eaf;
      }
    }
    return "";
  };
  const _0x301341 = () => {
    const _0x8b02a6 = typeof _0x1d1a95?.id === "string" ? _0x1d1a95.id : "";
    if (!_0x8b02a6) {
      return _0x1d1a95 || {};
    }
    const _0x4098e4 = typeof AppStoreDefault.getStateRaw === "function" ? AppStoreDefault.getStateRaw() : AppStoreDefault.getState();
    return _0x4098e4?.nodes?.[_0x8b02a6] || _0x1d1a95 || {};
  };
  const _0x29a785 = _0x485957 => String(_0x485957 ?? "").replace(/\r\n?/g, "\n");
  const _0x5b25cc = _0x3e4c8c => _0x29a785(_0x3e4c8c).replace(/[\u00A0\u200B\u200C\u200D\uFEFF]/g, "");
  const _0x3d879b = _0xfe1a5 => {
    const _0x3abdce = _0x5b25cc(_0xfe1a5);
    return _0x3abdce.split("\n").filter(_0xc781c0 => _0xc781c0.trim() !== "").join("\n");
  };
  const _0x14b976 = _0x46d209 => {
    const _0x62a4d = sanitizeRichTextHtml(typeof _0x46d209 === "string" ? _0x46d209 : "");
    if (!_0x62a4d.trim()) {
      return "";
    }
    const element = document.createElement("div");
    element.innerHTML = _0x62a4d;
    const _0x28b9e8 = _0x2f0ef5 => _0x2f0ef5?.nodeType === Node.ELEMENT_NODE && String(_0x2f0ef5.tagName || "").toLowerCase() === "br";
    const _0x108479 = element_55356d => {
      const _0x1c3c21 = String(element_55356d?.tagName || "").toLowerCase();
      const _0xda08cd = _0x1c3c21 === "hr" || !!element_55356d.querySelector?.("img, video, audio, canvas, svg, iframe, hr");
      const _0x491940 = _0x5b25cc(element_55356d.innerText || element_55356d.textContent || "").trim();
      return !!_0x491940 || _0xda08cd;
    };
    const _0xa072a8 = [];
    let _0x1f5acb = false;
    let _0x37f6eb = false;
    Array.from(element.childNodes).forEach(_0x8d5be2 => {
      if (_0x8d5be2.nodeType === Node.TEXT_NODE) {
        if (!_0x5b25cc(_0x8d5be2.textContent || "").trim()) {
          return;
        }
        if (_0x37f6eb) {
          _0xa072a8.push(document.createElement("br"));
          _0x37f6eb = false;
        }
        _0xa072a8.push(_0x8d5be2);
        _0x1f5acb = true;
        return;
      }
      if (_0x8d5be2.nodeType !== Node.ELEMENT_NODE) {
        return;
      }
      if (_0x28b9e8(_0x8d5be2)) {
        if (_0x1f5acb) {
          _0x37f6eb = true;
        }
        return;
      }
      const _0x124e4e = _0x8d5be2;
      if (!_0x108479(_0x124e4e)) {
        return;
      }
      if (_0x37f6eb) {
        _0xa072a8.push(document.createElement("br"));
        _0x37f6eb = false;
      }
      _0xa072a8.push(_0x124e4e);
      _0x1f5acb = true;
    });
    element.replaceChildren(..._0xa072a8);
    return element.innerHTML || "";
  };
  const _0x29fee9 = _0x15ded5 => {
    const element = document.createElement("div");
    return _0x29a785(_0x15ded5).split("\n").map(_0x48cba5 => {
      element.textContent = _0x48cba5;
      return element.innerHTML;
    }).join("<br>");
  };
  const _0x59bfab = ({
    rawText: _0x533bb5,
    richHtml: _0x359396
  } = {}) => {
    const _0x4b1dfd = typeof _0x533bb5 === "string" ? _0x533bb5 : "";
    const _0x1c2985 = sanitizeRichTextHtml(typeof _0x359396 === "string" ? _0x359396 : "");
    const _0x351260 = typeof _0x1d1a95?.id === "string" ? _0x1d1a95.id : "";
    if (!_0x351260) {
      window._triggerLocalCacheSave?.();
      return;
    }
    const _0x59f6ce = _0x301341();
    const _0x168ba5 = String(_0x59f6ce?.type || _0x1d1a95?.type || "");
    const _0x191041 = {};
    if (_0x168ba5 === "ai-text" || Object.prototype.hasOwnProperty.call(_0x59f6ce || {}, "outputText") || Object.prototype.hasOwnProperty.call(_0x1d1a95 || {}, "outputText")) {
      _0x191041.outputText = _0x4b1dfd;
    }
    if (_0x168ba5 === "source-text" || _0x168ba5 === "text" || Object.prototype.hasOwnProperty.call(_0x59f6ce || {}, "content") || Object.prototype.hasOwnProperty.call(_0x1d1a95 || {}, "content")) {
      _0x191041.content = _0x4b1dfd;
      _0x191041.contentHtml = _0x1c2985;
    }
    if (!Object.keys(_0x191041).length) {
      _0x191041.content = _0x4b1dfd;
    }
    try {
      AppStoreDefault.updateNodeData(_0x351260, _0x191041);
      Object.assign(_0x1d1a95, _0x191041);
    } catch (error_288dba) {
      console.warn("[TextToolbar] Persist fullscreen text failed:", error_288dba);
    }
    window._triggerLocalCacheSave?.();
  };
  const element_311e8c = element_2ccb16.querySelector(".act-copy");
  if (element_311e8c) {
    const _0x3cf0a = Array.from(element_311e8c.childNodes).map(_0x87136a => _0x87136a.cloneNode(true));
    const attribute = element_311e8c.getAttribute("data-tooltip") || textToolbarText("copy");
    const attribute2 = element_311e8c.getAttribute("aria-label") || "";
    let _0x3b550e = null;
    element_311e8c.addEventListener("click", event_2116d2 => {
      event_2116d2.stopPropagation();
      const _0x4501aa = _0x4dc7f9 ? _0x4dc7f9() : _0x1d1a95.content || _0x1d1a95.resultText || "";
      if (!_0x4501aa) {
        showWarning(textToolbarText("noTextToCopy"));
        return;
      }
      navigator.clipboard.writeText(_0x4501aa).then(() => {
        markSystemClipboardWrite({
          text: _0x4501aa
        });
        if (_0x3b550e) {
          clearTimeout(_0x3b550e);
          _0x3b550e = null;
        }
        element_311e8c.replaceChildren();
        const _0x34fd6c = "http://www.w3.org/2000/svg";
        const elementNS = document.createElementNS(_0x34fd6c, "svg");
        elementNS.setAttribute("viewBox", "0 0 24 24");
        elementNS.setAttribute("fill", "none");
        elementNS.setAttribute("stroke", "currentColor");
        elementNS.setAttribute("stroke-width", "2");
        elementNS.setAttribute("width", "16");
        elementNS.setAttribute("height", "16");
        const elementNS2 = document.createElementNS(_0x34fd6c, "polyline");
        elementNS2.setAttribute("points", "20 6 9 17 4 12");
        elementNS.appendChild(elementNS2);
        element_311e8c.appendChild(elementNS);
        element_311e8c.classList.add("is-copied");
        element_311e8c.setAttribute("data-tooltip", textToolbarText("copied"));
        element_311e8c.setAttribute("aria-label", textToolbarText("copied"));
        _0x3b550e = setTimeout(() => {
          element_311e8c.replaceChildren(..._0x3cf0a.map(_0x1ebe99 => _0x1ebe99.cloneNode(true)));
          element_311e8c.setAttribute("data-tooltip", attribute);
          if (attribute2) {
            element_311e8c.setAttribute("aria-label", attribute2);
          } else {
            element_311e8c.removeAttribute("aria-label");
          }
          element_311e8c.classList.remove("is-copied");
          _0x3b550e = null;
        }, 2000);
      }).catch(_0x5ecf9d => {
        console.error("复制失败:", _0x5ecf9d);
        showError(textToolbarText("copyFailed"));
      });
    });
  }
  const element_37f653 = element_2ccb16.querySelector(".act-clear-empty-lines");
  if (element_37f653) {
    element_37f653.addEventListener("click", event_18120f => {
      event_18120f.stopPropagation();
      const _0x44a36d = _0x301341();
      const _0x189a5c = _0xb8cce9(_0x4dc7f9 ? _0x4dc7f9() : undefined, _0x44a36d?.content, _0x44a36d?.outputText, _0x1d1a95?.content, _0x1d1a95?.outputText, _0x1d1a95?.resultText);
      const _0x2378d6 = _0x29a785(_0x189a5c);
      if (!_0x2378d6.trim()) {
        showWarning(textToolbarText("noTextToClean"));
        return;
      }
      const _0x454879 = _0x3d879b(_0x2378d6);
      if (_0x5b25cc(_0x454879) === _0x5b25cc(_0x2378d6)) {
        window.showToast?.(textToolbarText("noBlankLines"), "info");
        return;
      }
      const _0xf9d2b1 = _0xb8cce9(_0x44a36d?.contentHtml, _0x1d1a95?.contentHtml);
      let _0xdd2d1d = _0x14b976(_0xf9d2b1);
      if (_0xf9d2b1.trim()) {
        const _0x22e613 = _0x29a785(_0xf9d2b1).trim();
        const _0x53ade8 = _0x29a785(_0xdd2d1d).trim();
        if (_0x22e613 === _0x53ade8) {
          _0xdd2d1d = _0x29fee9(_0x454879);
        }
      }
      _0x59bfab({
        rawText: _0x454879,
        richHtml: _0xdd2d1d
      });
      window.showToast?.(textToolbarText("clearedBlankLines"), "success");
    });
  }
  bindStoryboardScriptToolbarAction({
    toolbarEl: element_2ccb16,
    nodeData: _0x1d1a95,
    store: AppStoreDefault,
    getStateSnapshot: () => typeof AppStoreDefault.getStateRaw === "function" ? AppStoreDefault.getStateRaw() : AppStoreDefault.getState()
  });
  const element_5f28b0 = element_2ccb16.querySelector(".act-fullscreen");
  if (element_5f28b0) {
    element_5f28b0.addEventListener("click", event_4abec6 => {
      event_4abec6.stopPropagation();
      if (closeExistingNodeToolbarFullscreen(TEXT_FULLSCREEN_OVERLAY_SELECTOR)) {
        return;
      }
      const _0x3e3c7b = _0x301341();
      const _0x1282f6 = _0xb8cce9(_0x3e3c7b?.content, _0x3e3c7b?.outputText, _0x4dc7f9 ? _0x4dc7f9() : undefined, _0x1d1a95?.content, _0x1d1a95?.resultText);
      const _0x583438 = _0xb8cce9(_0x3e3c7b?.contentHtml, _0x1d1a95?.contentHtml);
      const _0x415286 = sanitizeRichTextHtml(_0x583438);
      const element = document.createElement("div");
      element.dataset.nodeToolbarTextFullscreenOverlay = "true";
      Object.assign(element.style, {
        position: "fixed",
        inset: "0",
        background: "var(--overlay-dim)",
        zIndex: "99999",
        display: "flex",
        alignItems: "center",
        justifyContent: "center",
        backdropFilter: "blur(4px)"
      });
      const element2 = document.createElement("div");
      Object.assign(element2.style, {
        background: "var(--bg-2)",
        border: "1px solid var(--stroke-08)",
        borderRadius: "12px",
        width: "90%",
        maxWidth: "1000px",
        height: "90vh",
        display: "flex",
        flexDirection: "column",
        boxShadow: "var(--shadow-dialog)"
      });
      const element3 = document.createElement("div");
      Object.assign(element3.style, {
        display: "flex",
        alignItems: "center",
        justifyContent: "space-between",
        padding: "12px 20px",
        borderBottom: "1px solid var(--stroke-05)"
      });
      const element4 = document.createElement("div");
      const element5 = document.createElement("button");
      element5.setAttribute("data-tooltip", textToolbarText("copy"));
      element5.setAttribute("aria-label", textToolbarText("copy"));
      Object.assign(element5.style, {
        background: "transparent",
        border: "none",
        color: "var(--text-muted)",
        cursor: "pointer",
        padding: "6px",
        borderRadius: "6px",
        display: "flex",
        alignItems: "center",
        transition: "background 0.2s"
      });
      const _0x91b17d = "http://www.w3.org/2000/svg";
      const elementNS = document.createElementNS(_0x91b17d, "svg");
      elementNS.setAttribute("viewBox", "0 0 24 24");
      elementNS.setAttribute("fill", "none");
      elementNS.setAttribute("stroke", "currentColor");
      elementNS.setAttribute("stroke-width", "2");
      elementNS.setAttribute("width", "16");
      elementNS.setAttribute("height", "16");
      const elementNS2 = document.createElementNS(_0x91b17d, "rect");
      elementNS2.setAttribute("x", "9");
      elementNS2.setAttribute("y", "9");
      elementNS2.setAttribute("width", "13");
      elementNS2.setAttribute("height", "13");
      elementNS2.setAttribute("rx", "2");
      elementNS2.setAttribute("ry", "2");
      const elementNS3 = document.createElementNS(_0x91b17d, "path");
      elementNS3.setAttribute("d", "M5 15H4a2 2 0 0 1-2-2V4a2 2 0 0 1 2-2h9a2 2 0 0 1 2 2v1");
      elementNS.appendChild(elementNS2);
      elementNS.appendChild(elementNS3);
      element5.appendChild(elementNS);
      element4.appendChild(element5);
      element5.onmouseenter = () => element5.style.background = "var(--white-10)";
      element5.onmouseleave = () => element5.style.background = "transparent";
      const element6 = document.createElement("div");
      Object.assign(element6.style, {
        display: "flex",
        alignItems: "center",
        gap: "4px"
      });
      const _0x1bfdb1 = (_0x54f88b, _0x2e79b9, _0xecaba0 = null, _0x589aa3 = "") => {
        if (_0x54f88b === "|") {
          const element7 = document.createElement("div");
          Object.assign(element7.style, {
            width: "1px",
            height: "14px",
            background: "var(--stroke-10)",
            margin: "0 4px"
          });
          return element7;
        }
        const element7 = document.createElement("button");
        if (_0x589aa3) {
          element7.setAttribute("data-tooltip", _0x589aa3);
          element7.setAttribute("aria-label", _0x589aa3);
        }
        element7.replaceChildren();
        if (_0x54f88b && typeof _0x54f88b === "object" && _0x54f88b.kind === "svg") {
          const elementNS4 = document.createElementNS(_0x91b17d, "svg");
          elementNS4.setAttribute("viewBox", "0 0 24 24");
          elementNS4.setAttribute("fill", "none");
          elementNS4.setAttribute("stroke", "currentColor");
          elementNS4.setAttribute("stroke-width", "2");
          elementNS4.setAttribute("width", "14");
          elementNS4.setAttribute("height", "14");
          if (_0x54f88b.name === "ul") {
            const elementNS5 = document.createElementNS(_0x91b17d, "line");
            elementNS5.setAttribute("x1", "8");
            elementNS5.setAttribute("y1", "6");
            elementNS5.setAttribute("x2", "21");
            elementNS5.setAttribute("y2", "6");
            const elementNS6 = document.createElementNS(_0x91b17d, "line");
            elementNS6.setAttribute("x1", "8");
            elementNS6.setAttribute("y1", "12");
            elementNS6.setAttribute("x2", "21");
            elementNS6.setAttribute("y2", "12");
            const elementNS7 = document.createElementNS(_0x91b17d, "line");
            elementNS7.setAttribute("x1", "8");
            elementNS7.setAttribute("y1", "18");
            elementNS7.setAttribute("x2", "21");
            elementNS7.setAttribute("y2", "18");
            const elementNS8 = document.createElementNS(_0x91b17d, "line");
            elementNS8.setAttribute("x1", "3");
            elementNS8.setAttribute("y1", "6");
            elementNS8.setAttribute("x2", "3.01");
            elementNS8.setAttribute("y2", "6");
            const elementNS9 = document.createElementNS(_0x91b17d, "line");
            elementNS9.setAttribute("x1", "3");
            elementNS9.setAttribute("y1", "12");
            elementNS9.setAttribute("x2", "3.01");
            elementNS9.setAttribute("y2", "12");
            const elementNS10 = document.createElementNS(_0x91b17d, "line");
            elementNS10.setAttribute("x1", "3");
            elementNS10.setAttribute("y1", "18");
            elementNS10.setAttribute("x2", "3.01");
            elementNS10.setAttribute("y2", "18");
            elementNS4.appendChild(elementNS5);
            elementNS4.appendChild(elementNS6);
            elementNS4.appendChild(elementNS7);
            elementNS4.appendChild(elementNS8);
            elementNS4.appendChild(elementNS9);
            elementNS4.appendChild(elementNS10);
          } else if (_0x54f88b.name === "ol") {
            const elementNS5 = document.createElementNS(_0x91b17d, "line");
            elementNS5.setAttribute("x1", "10");
            elementNS5.setAttribute("y1", "6");
            elementNS5.setAttribute("x2", "21");
            elementNS5.setAttribute("y2", "6");
            const elementNS6 = document.createElementNS(_0x91b17d, "line");
            elementNS6.setAttribute("x1", "10");
            elementNS6.setAttribute("y1", "12");
            elementNS6.setAttribute("x2", "21");
            elementNS6.setAttribute("y2", "12");
            const elementNS7 = document.createElementNS(_0x91b17d, "line");
            elementNS7.setAttribute("x1", "10");
            elementNS7.setAttribute("y1", "18");
            elementNS7.setAttribute("x2", "21");
            elementNS7.setAttribute("y2", "18");
            const elementNS8 = document.createElementNS(_0x91b17d, "path");
            elementNS8.setAttribute("d", "M4 6h1v4");
            const elementNS9 = document.createElementNS(_0x91b17d, "path");
            elementNS9.setAttribute("d", "M4 10h2");
            const elementNS10 = document.createElementNS(_0x91b17d, "path");
            elementNS10.setAttribute("d", "M6 18H4c0-1 2-2 2-3s-1-1.5-2-1");
            elementNS4.appendChild(elementNS5);
            elementNS4.appendChild(elementNS6);
            elementNS4.appendChild(elementNS7);
            elementNS4.appendChild(elementNS8);
            elementNS4.appendChild(elementNS9);
            elementNS4.appendChild(elementNS10);
          }
          element7.appendChild(elementNS4);
        } else {
          element7.textContent = String(_0x54f88b ?? "");
          if (_0x54f88b === "B") {
            element7.style.fontWeight = "700";
          }
          if (_0x54f88b === "I") {
            element7.style.fontStyle = "italic";
          }
          if (_0x54f88b === "H₁" || _0x54f88b === "H₂" || _0x54f88b === "H₃") {
            element7.style.fontSize = "12px";
            element7.style.fontWeight = "700";
          }
          if (_0x54f88b === "¶") {
            element7.style.fontSize = "14px";
            element7.style.fontWeight = "700";
          }
        }
        Object.assign(element7.style, {
          background: "transparent",
          border: "none",
          color: "var(--text-secondary)",
          cursor: "pointer",
          width: "28px",
          height: "28px",
          borderRadius: "6px",
          display: "flex",
          alignItems: "center",
          justifyContent: "center",
          fontSize: "14px",
          fontFamily: "serif",
          transition: "all 0.2s"
        });
        element7.onmouseenter = () => element7.style.background = "var(--white-10)";
        element7.onmouseleave = () => element7.style.background = "transparent";
        element7.onclick = event_10b394 => {
          event_10b394.preventDefault();
          document.execCommand(_0x2e79b9, false, _0xecaba0);
        };
        return element7;
      };
      const _0x121bbe = [{
        l: "H₁",
        c: "formatBlock",
        v: "H1",
        tooltip: textToolbarText("heading1")
      }, {
        l: "H₂",
        c: "formatBlock",
        v: "H2",
        tooltip: textToolbarText("heading2")
      }, {
        l: "H₃",
        c: "formatBlock",
        v: "H3",
        tooltip: textToolbarText("heading3")
      }, {
        l: "¶",
        c: "formatBlock",
        v: "P",
        tooltip: textToolbarText("paragraph")
      }, {
        l: "|"
      }, {
        l: "B",
        c: "bold",
        tooltip: textToolbarText("bold")
      }, {
        l: "I",
        c: "italic",
        tooltip: textToolbarText("italic")
      }, {
        l: "|"
      }, {
        l: {
          kind: "svg",
          name: "ul"
        },
        c: "insertUnorderedList",
        tooltip: textToolbarText("unorderedList")
      }, {
        l: {
          kind: "svg",
          name: "ol"
        },
        c: "insertOrderedList",
        tooltip: textToolbarText("orderedList")
      }, {
        l: "|"
      }, {
        l: "—",
        c: "insertHorizontalRule",
        tooltip: textToolbarText("divider")
      }];
      _0x121bbe.forEach(_0x59f0b9 => element6.appendChild(_0x1bfdb1(_0x59f0b9.l, _0x59f0b9.c, _0x59f0b9.v, _0x59f0b9.tooltip)));
      const element7 = document.createElement("div");
      const element8 = document.createElement("button");
      element8.setAttribute("data-tooltip", textToolbarText("close"));
      element8.setAttribute("aria-label", textToolbarText("close"));
      Object.assign(element8.style, {
        background: "transparent",
        border: "none",
        color: "var(--text-muted)",
        cursor: "pointer",
        padding: "6px",
        borderRadius: "6px",
        display: "flex",
        alignItems: "center",
        transition: "background 0.2s"
      });
      const elementNS4 = document.createElementNS(_0x91b17d, "svg");
      elementNS4.setAttribute("viewBox", "0 0 24 24");
      elementNS4.setAttribute("fill", "none");
      elementNS4.setAttribute("stroke", "currentColor");
      elementNS4.setAttribute("stroke-width", "2");
      elementNS4.setAttribute("width", "16");
      elementNS4.setAttribute("height", "16");
      const elementNS5 = document.createElementNS(_0x91b17d, "path");
      elementNS5.setAttribute("d", "M18 6L6 18");
      const elementNS6 = document.createElementNS(_0x91b17d, "path");
      elementNS6.setAttribute("d", "M6 6l12 12");
      elementNS4.appendChild(elementNS5);
      elementNS4.appendChild(elementNS6);
      element8.appendChild(elementNS4);
      element7.appendChild(element8);
      element8.onmouseenter = () => element8.style.background = "var(--white-10)";
      element8.onmouseleave = () => element8.style.background = "transparent";
      element3.appendChild(element4);
      element3.appendChild(element6);
      element3.appendChild(element7);
      const element9 = document.createElement("div");
      Object.assign(element9.style, {
        flex: "1",
        padding: "40px 60px",
        overflowY: "auto",
        color: "var(--text-secondary)",
        fontSize: "16px",
        lineHeight: "1.8",
        outline: "none",
        wordBreak: "break-word",
        whiteSpace: "pre-wrap"
      });
      element9.contentEditable = "true";
      element9.spellcheck = false;
      if (_0x415286) {
        element9.innerHTML = _0x415286;
      } else {
        element9.textContent = _0x1282f6;
      }
      element9.className = "v2-rt-editor";
      element2.appendChild(element3);
      element2.appendChild(element9);
      element5.onclick = () => {
        const innerText = element9.innerText || "";
        navigator.clipboard.writeText(innerText).then(() => {
          markSystemClipboardWrite({
            text: innerText
          });
          const _0x495053 = Array.from(element5.childNodes).map(_0x4b4227 => _0x4b4227.cloneNode(true));
          element5.replaceChildren();
          const elementNS7 = document.createElementNS(_0x91b17d, "svg");
          elementNS7.setAttribute("viewBox", "0 0 24 24");
          elementNS7.setAttribute("fill", "none");
          elementNS7.setAttribute("stroke", "currentColor");
          elementNS7.setAttribute("stroke-width", "2");
          elementNS7.setAttribute("width", "16");
          elementNS7.setAttribute("height", "16");
          const elementNS8 = document.createElementNS(_0x91b17d, "polyline");
          elementNS8.setAttribute("points", "20 6 9 17 4 12");
          elementNS7.appendChild(elementNS8);
          element5.appendChild(elementNS7);
          setTimeout(() => {
            element5.replaceChildren(..._0x495053.map(_0x1d9ae1 => _0x1d9ae1.cloneNode(true)));
          }, 2000);
        });
      };
      element2.addEventListener("click", event_54a20e => event_54a20e.stopPropagation());
      const _0x18ae8d = bindNodeToolbarFullscreenOverlay(element, {
        onClose() {
          _0x59bfab({
            rawText: element9.innerText || "",
            richHtml: sanitizeRichTextHtml(element9.innerHTML || "")
          });
        }
      });
      element8.onclick = _0x18ae8d;
      element.addEventListener("click", _0x4468cf => {
        if (_0x4468cf.target === element) {
          _0x18ae8d();
        }
      });
      element.appendChild(element2);
      document.body.appendChild(element);
      window._triggerLocalCacheSave?.();
      setTimeout(() => element9.focus(), 50);
    });
  }
}
