import { bindUiSchemaBindingEvents, notifyUiSchemaMenuAfterOpen } from "./uiSchemaBindingEvents.js";
export function createUiSchemaBindingSession(element_1d9d33, {
  getNodeData: _0x17a8f5,
  commitFieldValue: _0x3acfb5
} = {}, _0x3c7264 = {}) {
  const {
    RANDOM_SEED_DEFAULT_MAX: RANDOM_SEED_DEFAULT_MAX,
    RANDOM_SEED_DEFAULT_MIN: RANDOM_SEED_DEFAULT_MIN,
    UI_SCHEMA_POPUP_EXIT_MS: UI_SCHEMA_POPUP_EXIT_MS,
    evaluateUiSchemaNumberExpression: evaluateUiSchemaNumberExpression,
    formatRhV54BreastJiggle: formatRhV54BreastJiggle,
    getNodeFieldValue: getNodeFieldValue,
    getOptionDisableRepairPatch: getOptionDisableRepairPatch,
    getRangeValueDisplayLabel: getRangeValueDisplayLabel,
    getRenderedOptionDisableWhen: getRenderedOptionDisableWhen,
    getRhV54BreastJiggleRangeFromFieldEl: getRhV54BreastJiggleRangeFromFieldEl,
    getUiSchemaFieldAdapterDefinition: getUiSchemaFieldAdapterDefinition,
    normalizeRhV54MaskExpand: normalizeRhV54MaskExpand,
    openExternalLink: openExternalLink,
    parseRangeValuesFromFieldEl: parseRangeValuesFromFieldEl,
    syncInstanceToggleField: syncInstanceToggleField,
    syncModelUiSchemaControls: syncModelUiSchemaControls,
    syncRhAiAppFooterParamField: syncRhAiAppFooterParamField,
    t: t
  } = _0x3c7264;
  if (!element_1d9d33 || typeof _0x3acfb5 !== "function") {
    return () => {};
  }
  const _0x14c2af = (_0x2d2938, _0x5a89e7, {
    skipSync = false
  } = {}) => {
    const _0x34c087 = typeof _0x17a8f5 === "function" ? _0x17a8f5() || {} : {};
    const _0x350530 = _0x3acfb5(_0x2d2938, _0x5a89e7, _0x34c087);
    const _0x2bba03 = _0x350530 && typeof _0x350530 === "object" ? _0x350530 : typeof _0x17a8f5 === "function" ? _0x17a8f5() || _0x34c087 : _0x34c087;
    if (!skipSync) {
      syncModelUiSchemaControls(element_1d9d33, {
        ..._0x34c087,
        ..._0x2bba03
      });
    }
    return _0x2bba03;
  };
  let _0x313241 = null;
  let _0x1a0e97 = false;
  let _0x113407 = null;
  let _0x1002ba = false;
  let _0x167a77 = null;
  let _0x1775e2 = 0;
  const map = new Map();
  const _0x2630bf = () => {
    _0x1775e2 += 1;
  };
  const _0x456bf7 = _0x26d74f => _0x26d74f?.classList?.contains("ui-schema-duration-pop") ? "flex" : "block";
  const _0x4fa3e7 = element_3bd65e => {
    if (!element_3bd65e) {
      return;
    }
    element_3bd65e.classList?.remove?.("is-closing");
    element_3bd65e.setAttribute?.("aria-hidden", "false");
    element_3bd65e.closest?.(".ui-schema-pill-menu")?.querySelector?.("[data-ui-schema-menu-trigger]")?.setAttribute?.("aria-expanded", "true");
    if (element_3bd65e.classList?.contains("floating-menu")) {
      element_3bd65e.style.display = "";
      element_3bd65e.classList?.add?.("show");
      return;
    }
    element_3bd65e.style.display = _0x456bf7(element_3bd65e);
    element_3bd65e.classList?.add?.("show");
  };
  const _0x2b516e = (element_c3822, _0x19269e = {}) => {
    if (!element_c3822) {
      return;
    }
    const _0xc9fcd0 = element_c3822.classList?.contains("floating-menu");
    const _0x7623d0 = _0xc9fcd0 ? element_c3822.classList?.contains("show") : element_c3822.style.display !== "none" || element_c3822.classList?.contains("show");
    element_c3822.classList?.remove("show");
    element_c3822.setAttribute?.("aria-hidden", "true");
    element_c3822.closest?.(".ui-schema-pill-menu")?.querySelector?.("[data-ui-schema-menu-trigger]")?.setAttribute?.("aria-expanded", "false");
    if (_0x19269e?.immediate) {
      element_c3822.classList?.remove("is-closing");
      if (_0xc9fcd0) {
        element_c3822.style.display = "";
      } else {
        element_c3822.style.display = "none";
      }
      return;
    }
    if (element_c3822.classList?.contains("is-closing")) {
      return;
    }
    if (!_0x7623d0) {
      if (_0xc9fcd0) {
        element_c3822.style.display = "";
      } else {
        element_c3822.style.display = "none";
      }
      return;
    }
    element_c3822.classList?.add("is-closing");
    setTimeout(() => {
      if (!element_c3822.classList?.contains("is-closing")) {
        return;
      }
      element_c3822.classList.remove("is-closing");
      if (_0xc9fcd0) {
        element_c3822.style.display = "";
      } else {
        element_c3822.style.display = "none";
      }
    }, UI_SCHEMA_POPUP_EXIT_MS);
  };
  const _0x52aabe = (_0x15d5d1 = {}) => {
    const except = _0x15d5d1?.except || null;
    element_1d9d33.querySelectorAll(".ui-schema-floating-menu, .ui-schema-popup").forEach(_0x106c9c => {
      if (_0x106c9c === except) {
        return;
      }
      _0x2b516e(_0x106c9c, _0x15d5d1);
    });
  };
  const _0xcc68a = (_0x463863, _0x4eced8) => {
    const _0x3328ad = _0x463863?.closest?.("[data-ui-schema-composite-field]") || null;
    const _0x5f43c1 = String(_0x3328ad?.dataset?.uiSchemaCompositeField || "").trim();
    const _0x489bbb = String(_0x463863?.dataset?.uiSchemaField || "").trim();
    return {
      compositeField: _0x5f43c1,
      fieldId: _0x489bbb,
      menu: _0x4eced8
    };
  };
  const _0xf11e84 = _0x1e610f => {
    if (!_0x1e610f) {
      return null;
    }
    if (_0x1e610f.menu && _0x1e610f.menu.isConnected !== false) {
      return _0x1e610f.menu;
    }
    if (_0x1e610f.compositeField) {
      const _0x1a3bb3 = Array.from(element_1d9d33.querySelectorAll?.("[data-ui-schema-composite-field]") || []).find(_0xffa22 => String(_0xffa22?.dataset?.uiSchemaCompositeField || "").trim() === _0x1e610f.compositeField);
      const _0x511e15 = _0x1a3bb3?.querySelector?.(".ui-schema-popup");
      if (_0x511e15) {
        return _0x511e15;
      }
    }
    if (_0x1e610f.fieldId) {
      const _0x522ea7 = Array.from(element_1d9d33.querySelectorAll?.("[data-ui-schema-field]") || []).find(_0x38447f => String(_0x38447f?.dataset?.uiSchemaField || "").trim() === _0x1e610f.fieldId);
      const _0x2a1522 = _0x522ea7?.querySelector?.(".ui-schema-popup") || _0x522ea7?.closest?.("[data-ui-schema-composite-field]")?.querySelector?.(".ui-schema-popup");
      if (_0x2a1522) {
        return _0x2a1522;
      }
    }
    return null;
  };
  const _0x27adbc = element_1e3744 => {
    if (!element_1e3744 || element_1e3744.classList?.contains("is-closing")) {
      return false;
    }
    if (element_1e3744.classList?.contains("floating-menu")) {
      return element_1e3744.classList.contains("show");
    }
    return element_1e3744.style.display !== "none";
  };
  const _0x8a5b2e = _0x341df6 => {
    const _0xde1345 = map.get(_0x341df6);
    if (_0xde1345?.timer) {
      clearTimeout(_0xde1345.timer);
    }
    map.delete(_0x341df6);
  };
  const _0xdfc1c1 = () => {
    Array.from(map.entries()).forEach(([_0x5d39ce, _0x4e169f]) => {
      if (_0x4e169f?.timer) {
        clearTimeout(_0x4e169f.timer);
      }
      map.delete(_0x5d39ce);
      _0x14c2af(_0x5d39ce, _0x4e169f?.value ?? "");
    });
  };
  const _0x5eaa1c = (_0x7aea1c, _0x22105c) => {
    _0x8a5b2e(_0x7aea1c);
    const _0x4154d5 = setTimeout(() => {
      map.delete(_0x7aea1c);
      _0x14c2af(_0x7aea1c, _0x22105c);
    }, 180);
    map.set(_0x7aea1c, {
      timer: _0x4154d5,
      value: _0x22105c
    });
  };
  const _0x318270 = _0x45d9c6 => {
    const _0x9d4dbd = String(_0x45d9c6?.closest?.("[data-ui-schema-field]")?.dataset?.uiSchemaType || "").trim().toLowerCase();
    const _0x46c683 = String(_0x45d9c6?.tagName || "").trim().toLowerCase();
    const _0x44ea4a = String(_0x45d9c6?.type || "").trim().toLowerCase();
    return _0x9d4dbd === "text" || _0x9d4dbd === "textarea" || _0x46c683 === "textarea" || _0x44ea4a === "text";
  };
  const _0x4a44ef = element_384ce3 => {
    if (!element_384ce3?.addEventListener) {
      return false;
    }
    let _0x32c22d = null;
    const _0x77b525 = () => {
      element_384ce3.removeEventListener("click", _0x2e364f, true);
      if (_0x32c22d) {
        clearTimeout(_0x32c22d);
        _0x32c22d = null;
      }
    };
    const _0x2e364f = event_4c9d1a => {
      event_4c9d1a.preventDefault?.();
      event_4c9d1a.stopPropagation?.();
      event_4c9d1a.stopImmediatePropagation?.();
      _0x77b525();
    };
    element_384ce3.addEventListener("click", _0x2e364f, true);
    _0x32c22d = setTimeout(_0x77b525, 350);
    return true;
  };
  const _0x67fd0a = (_0x1fa130, _0x4083b3) => {
    const _0x4acfe5 = Number(_0x1fa130);
    if (Number.isFinite(_0x4acfe5)) {
      return _0x4acfe5;
    } else {
      return _0x4083b3;
    }
  };
  const _0xdce99c = () => {
    const crypto = globalThis.crypto || globalThis.window?.crypto;
    if (crypto?.getRandomValues) {
      const uint32Array = new Uint32Array(1);
      crypto.getRandomValues(uint32Array);
      return uint32Array[0] / 4294967296;
    }
    return Math.random();
  };
  const _0xf594a7 = _0x55f804 => {
    const _0x373d85 = Math.trunc(_0x67fd0a(_0x55f804?.dataset?.uiSchemaRandomSeedMin, RANDOM_SEED_DEFAULT_MIN));
    const _0x184501 = Math.trunc(_0x67fd0a(_0x55f804?.dataset?.uiSchemaRandomSeedMax, RANDOM_SEED_DEFAULT_MAX));
    const _0x1b5a58 = Math.min(_0x373d85, _0x184501);
    const _0x565392 = Math.max(_0x373d85, _0x184501);
    return String(_0x1b5a58 + Math.floor(_0xdce99c() * (_0x565392 - _0x1b5a58 + 1)));
  };
  const _0x23c05c = (_0x555bf5, _0x5484f6) => {
    const _0x2d9c4e = _0x67fd0a(_0x555bf5?.dataset?.uiSchemaDefault, 0);
    const _0x4439b7 = _0x67fd0a(_0x555bf5?.dataset?.uiSchemaMin, -Infinity);
    const _0x1ee073 = _0x67fd0a(_0x555bf5?.dataset?.uiSchemaMax, Infinity);
    const _0x4c2ead = evaluateUiSchemaNumberExpression(_0x5484f6);
    const _0x261f06 = _0x555bf5?.dataset?.uiSchemaNumberMode === "float";
    const _0x375c71 = Number.isFinite(_0x4c2ead) ? _0x261f06 ? _0x4c2ead : Math.trunc(_0x4c2ead) : _0x2d9c4e;
    return Math.max(_0x4439b7, Math.min(_0x1ee073, _0x375c71));
  };
  const _0x4f0699 = (_0x4cfae5, _0x2f5146) => {
    const _0x36bc4a = String(_0x4cfae5?.dataset?.uiSchemaField || "").trim();
    if (_0x36bc4a === "rhVideoFrames" && Number(_0x2f5146) === 0) {
      return t("aigenImage.uiSchema.fullLength");
    } else {
      return String(_0x2f5146);
    }
  };
  const _0x35437d = (_0x456861, _0x484814) => {
    const _0x8b4287 = _0x23c05c(_0x456861, _0x484814);
    const element_552d17 = _0x456861?.querySelector?.(".rh-stepper-value");
    if (element_552d17) {
      element_552d17.textContent = _0x4f0699(_0x456861, _0x8b4287);
      element_552d17.setAttribute("aria-valuenow", String(_0x8b4287));
    }
    return _0x8b4287;
  };
  const _0x3fef09 = (_0x299b04, _0x5e6294) => {
    const _0x2aea79 = Number(_0x5e6294);
    if (!Number.isFinite(_0x2aea79)) {
      return String(_0x5e6294 ?? "");
    }
    if (_0x299b04?.dataset?.uiSchemaNumberMode === "float") {
      return String(Number(_0x2aea79.toFixed(10)));
    }
    return String(Math.trunc(_0x2aea79));
  };
  const _0x188e28 = (_0x452cd8, _0x55f367) => {
    const _0x42884f = _0x23c05c(_0x452cd8, _0x55f367);
    const _0x45ce45 = _0x452cd8?.querySelector?.(".ui-schema-rh-aiapp-footer-input");
    if (_0x45ce45) {
      _0x45ce45.value = _0x3fef09(_0x452cd8, _0x42884f);
    }
    syncRhAiAppFooterParamField(_0x452cd8, _0x42884f);
    return _0x42884f;
  };
  const _0x4680ee = _0x48435e => {
    const _0x1e05c6 = String(_0x48435e?.dataset?.uiSchemaField || "").trim();
    const _0x5948e4 = typeof _0x17a8f5 === "function" ? _0x17a8f5() || {} : {};
    return _0x23c05c(_0x48435e, getNodeFieldValue(_0x5948e4, _0x1e05c6, _0x48435e?.dataset?.uiSchemaDefault ?? 0));
  };
  const _0x64de26 = (_0x561f23, _0x1503f0) => {
    const _0x51a347 = _0x561f23?.target?.closest?.("[data-ui-schema-field][data-ui-schema-adapter]");
    const _0xbe2bd1 = String(_0x51a347?.dataset?.uiSchemaAdapter || "").trim();
    const _0x465f53 = _0xbe2bd1 ? getUiSchemaFieldAdapterDefinition(_0xbe2bd1) : null;
    if (!_0x51a347 || !_0x465f53 || typeof _0x465f53.bind !== "function") {
      return false;
    }
    return _0x465f53.bind({
      event: _0x561f23,
      eventName: _0x1503f0,
      root: element_1d9d33,
      fieldEl: _0x51a347,
      helpers: {
        commitValue: _0x14c2af,
        generateRandomSeedForField: _0xf594a7,
        setRhVideoStepperValueEl: _0x35437d
      }
    }) === true;
  };
  const _0x54577b = _0x51729b => {
    const _0x81831d = String(_0x51729b?.dataset?.uiSchemaField || "").trim();
    const _0x264cd3 = typeof _0x17a8f5 === "function" ? _0x17a8f5() || {} : {};
    return _0x23c05c(_0x51729b, getNodeFieldValue(_0x264cd3, _0x81831d, _0x51729b?.dataset?.uiSchemaDefault ?? 0));
  };
  const _0xa61f30 = _0x5d490b => {
    const element_338812 = _0x5d490b?.closest?.(".ui-schema-rh-video-stepper");
    const _0x4ef20d = String(element_338812?.dataset?.uiSchemaField || "").trim();
    if (!element_338812 || !_0x4ef20d) {
      return;
    }
    const _0x6c516e = _0x54577b(element_338812);
    const element_40327c = element_1d9d33.ownerDocument?.createElement?.("input");
    if (!element_40327c) {
      return;
    }
    element_40327c.className = "rh-stepper-input";
    element_40327c.type = "text";
    element_40327c.autocomplete = "off";
    element_40327c.step = String(element_338812.dataset.uiSchemaStep || "1");
    element_40327c.min = String(element_338812.dataset.uiSchemaMin || "0");
    element_40327c.max = String(element_338812.dataset.uiSchemaMax || "");
    element_40327c.value = String(_0x6c516e);
    let _0x4308ed = false;
    const _0x2d3e11 = _0x16a81e => {
      if (_0x4308ed) {
        return;
      }
      _0x4308ed = true;
      const _0x556f2e = _0x16a81e ? _0x23c05c(element_338812, element_40327c.value) : _0x6c516e;
      const element = element_1d9d33.ownerDocument.createElement("div");
      element.className = "rh-stepper-value";
      element.setAttribute("role", "spinbutton");
      element.setAttribute("tabindex", "0");
      element.setAttribute("aria-label", _0x5d490b.getAttribute("aria-label") || element_338812.querySelector(".rh-vram-adv-label span")?.textContent || _0x4ef20d);
      element.textContent = _0x4f0699(element_338812, _0x556f2e);
      element.setAttribute("aria-valuenow", String(_0x556f2e));
      element_40327c.replaceWith(element);
      if (_0x16a81e) {
        _0x14c2af(_0x4ef20d, _0x556f2e);
      }
    };
    element_40327c.addEventListener("click", event_1d3a1e => event_1d3a1e.stopPropagation());
    element_40327c.addEventListener("mousedown", event_458ec6 => event_458ec6.stopPropagation());
    element_40327c.addEventListener("keydown", _0x1adc63 => {
      if (_0x1adc63.key === "Enter") {
        _0x2d3e11(true);
      }
      if (_0x1adc63.key === "Escape") {
        _0x2d3e11(false);
      }
    });
    element_40327c.addEventListener("blur", () => _0x2d3e11(true));
    _0x5d490b.replaceWith(element_40327c);
    element_40327c.focus();
    element_40327c.select();
  };
  const _0x1fa538 = () => {
    if (!_0x113407) {
      return;
    }
    _0x113407.el?.classList?.remove("is-dragging");
    _0x113407.doc?.removeEventListener?.("mousemove", _0x221194);
    _0x113407.doc?.removeEventListener?.("mouseup", _0x4595fd);
    _0x113407 = null;
  };
  const _0x221194 = event_4364bd => {
    if (!_0x113407) {
      return;
    }
    const _0x18b210 = event_4364bd.clientX - _0x113407.x;
    if (Math.abs(_0x18b210) >= 2) {
      _0x113407.dragged = true;
    }
    const _0x1c4cf0 = Math.trunc(_0x18b210 / 6);
    const _0x4b74be = _0x67fd0a(_0x113407.fieldEl?.dataset?.uiSchemaStep, 1);
    const _0x598228 = _0x23c05c(_0x113407.fieldEl, _0x113407.base + _0x1c4cf0 * _0x4b74be);
    if (_0x598228 !== _0x113407.last) {
      _0x113407.moved = true;
      _0x113407.last = _0x598228;
      _0x35437d(_0x113407.fieldEl, _0x598228);
    }
  };
  const _0x4595fd = () => {
    if (!_0x113407) {
      return;
    }
    const _0x129ab1 = _0x113407;
    _0x1fa538();
    if (_0x129ab1.dragged || _0x129ab1.moved) {
      _0x1002ba = !_0x4a44ef(_0x129ab1.doc);
    }
    if (_0x129ab1.moved) {
      _0x14c2af(_0x129ab1.fieldId, _0x129ab1.last);
    }
  };
  const _0x5676c5 = () => {
    if (!_0x167a77) {
      return;
    }
    _0x167a77.input?.classList?.remove("is-dragging");
    _0x167a77.doc?.removeEventListener?.("mousemove", _0x12acbb);
    _0x167a77.doc?.removeEventListener?.("mouseup", _0x3be310);
    _0x167a77 = null;
  };
  const _0x12acbb = event => {
    if (!_0x167a77) {
      return;
    }
    event.preventDefault?.();
    const _0x144524 = event.clientX - _0x167a77.x;
    if (Math.abs(_0x144524) >= 2) {
      _0x167a77.dragged = true;
    }
    const _0x4e9940 = Math.trunc(_0x144524 / 6);
    const _0x39f744 = _0x67fd0a(_0x167a77.fieldEl?.dataset?.uiSchemaStep, 1);
    const _0x35cfa6 = _0x23c05c(_0x167a77.fieldEl, _0x167a77.base + _0x4e9940 * _0x39f744);
    if (_0x35cfa6 !== _0x167a77.last) {
      _0x167a77.moved = true;
      _0x167a77.last = _0x35cfa6;
      _0x188e28(_0x167a77.fieldEl, _0x35cfa6);
    }
  };
  const _0x3be310 = () => {
    if (!_0x167a77) {
      return;
    }
    const _0xfb1ab7 = _0x167a77;
    _0x5676c5();
    if (_0xfb1ab7.moved) {
      _0x14c2af(_0xfb1ab7.fieldId, _0xfb1ab7.last);
      _0x4a44ef(_0xfb1ab7.doc);
      return;
    }
    if (!_0xfb1ab7.dragged) {
      _0xfb1ab7.input?.focus?.();
      _0xfb1ab7.input?.select?.();
    }
  };
  const _0x53a657 = (_0x3f661e, _0x2261f5) => {
    const _0x284932 = _0x67fd0a(_0x3f661e?.dataset?.uiSchemaDefault, 25);
    const _0x43b0e0 = _0x67fd0a(_0x3f661e?.dataset?.uiSchemaMin, -9999);
    const _0x1420a4 = _0x67fd0a(_0x3f661e?.dataset?.uiSchemaMax, 9999);
    const rhV54MaskExpand = normalizeRhV54MaskExpand(_0x2261f5, _0x284932);
    return Math.max(_0x43b0e0, Math.min(_0x1420a4, rhV54MaskExpand));
  };
  const _0x52825d = (_0x2f5e9b, _0x57a8a2) => {
    const _0x58afc0 = _0x53a657(_0x2f5e9b, _0x57a8a2);
    const element_23b1fe = _0x2f5e9b?.querySelector?.(".rh-stepper-value");
    if (element_23b1fe) {
      element_23b1fe.textContent = String(_0x58afc0);
      element_23b1fe.setAttribute("aria-valuenow", String(_0x58afc0));
    }
    return _0x58afc0;
  };
  const _0x196bc4 = _0xa1676 => {
    const _0x311efb = String(_0xa1676?.dataset?.uiSchemaField || "").trim();
    const _0x17858c = typeof _0x17a8f5 === "function" ? _0x17a8f5() || {} : {};
    return _0x53a657(_0xa1676, getNodeFieldValue(_0x17858c, _0x311efb, _0xa1676?.dataset?.uiSchemaDefault ?? 25));
  };
  const _0x49ccec = _0x5130cd => {
    const element_485eba = _0x5130cd?.closest?.(".ui-schema-rh-v54-mask-expand");
    const _0x3772c1 = String(element_485eba?.dataset?.uiSchemaField || "").trim();
    if (!element_485eba || !_0x3772c1 || element_485eba.classList?.contains("is-rh-disabled")) {
      return;
    }
    const _0x436109 = _0x196bc4(element_485eba);
    const element_2a0443 = element_1d9d33.ownerDocument?.createElement?.("input");
    if (!element_2a0443) {
      return;
    }
    element_2a0443.className = "rh-stepper-input";
    element_2a0443.type = "number";
    element_2a0443.step = String(element_485eba.dataset.uiSchemaStep || "1");
    element_2a0443.min = String(element_485eba.dataset.uiSchemaMin || "-9999");
    element_2a0443.max = String(element_485eba.dataset.uiSchemaMax || "9999");
    element_2a0443.value = String(_0x436109);
    let _0x2e52e2 = false;
    const _0x1506f4 = _0x39d1a3 => {
      if (_0x2e52e2) {
        return;
      }
      _0x2e52e2 = true;
      const _0xfb1e72 = _0x39d1a3 ? _0x53a657(element_485eba, element_2a0443.value) : _0x436109;
      const element = element_1d9d33.ownerDocument.createElement("div");
      element.className = "rh-stepper-value";
      element.setAttribute("role", "spinbutton");
      element.setAttribute("tabindex", "0");
      element.setAttribute("aria-label", _0x5130cd.getAttribute("aria-label") || t("aigenImage.uiSchema.maskExpandValue"));
      element.textContent = String(_0xfb1e72);
      element.setAttribute("aria-valuenow", String(_0xfb1e72));
      element_2a0443.replaceWith(element);
      if (_0x39d1a3) {
        _0x14c2af(_0x3772c1, _0xfb1e72);
      }
    };
    element_2a0443.addEventListener("click", event_3a113f => event_3a113f.stopPropagation());
    element_2a0443.addEventListener("mousedown", event_29ce90 => event_29ce90.stopPropagation());
    element_2a0443.addEventListener("keydown", _0x57b0c5 => {
      if (_0x57b0c5.key === "Enter") {
        _0x1506f4(true);
      }
      if (_0x57b0c5.key === "Escape") {
        _0x1506f4(false);
      }
    });
    element_2a0443.addEventListener("blur", () => _0x1506f4(true));
    _0x5130cd.replaceWith(element_2a0443);
    element_2a0443.focus();
    element_2a0443.select();
  };
  const _0x164767 = () => {
    if (!_0x313241) {
      return;
    }
    _0x313241.el?.classList?.remove("is-dragging");
    _0x313241.doc?.removeEventListener?.("mousemove", _0x2f965e);
    _0x313241.doc?.removeEventListener?.("mouseup", _0x28f476);
    _0x313241 = null;
  };
  const _0x2f965e = event_ebaba4 => {
    if (!_0x313241) {
      return;
    }
    const _0x1c40aa = event_ebaba4.clientX - _0x313241.x;
    if (Math.abs(_0x1c40aa) >= 2) {
      _0x313241.dragged = true;
    }
    const _0x1b5e7a = Math.trunc(_0x1c40aa / 6);
    const _0x5af56c = _0x53a657(_0x313241.fieldEl, _0x313241.base + _0x1b5e7a);
    if (_0x5af56c !== _0x313241.last) {
      _0x313241.moved = true;
      _0x313241.last = _0x5af56c;
      _0x52825d(_0x313241.fieldEl, _0x5af56c);
    }
  };
  const _0x28f476 = () => {
    if (!_0x313241) {
      return;
    }
    const _0x27e06f = _0x313241;
    _0x164767();
    if (_0x27e06f.dragged || _0x27e06f.moved) {
      _0x1a0e97 = !_0x4a44ef(_0x27e06f.doc);
    }
    if (_0x27e06f.moved) {
      _0x14c2af(_0x27e06f.fieldId, _0x27e06f.last);
    }
  };
  const _0x231619 = (event, _0x5d59df = null) => {
    const element_2f795c = event.target?.closest?.(".ui-schema-rh-aiapp-footer-param--input .ui-schema-rh-aiapp-footer-input");
    if (element_2f795c && event.button === 0) {
      const _0x4332cc = element_2f795c.closest(".ui-schema-rh-aiapp-footer-param--input") || _0x5d59df;
      const _0x40ff03 = String(_0x4332cc?.dataset?.uiSchemaField || "").trim();
      if (!_0x4332cc || !_0x40ff03 || element_2f795c.disabled || element_2f795c.getAttribute?.("aria-disabled") === "true") {
        return;
      }
      const ownerDocument = element_1d9d33.ownerDocument || globalThis.document;
      if (!ownerDocument?.addEventListener) {
        return;
      }
      event.preventDefault();
      event.stopPropagation();
      const _0x4ec905 = _0x4680ee(_0x4332cc);
      _0x5676c5();
      _0x167a77 = {
        x: event.clientX,
        base: _0x4ec905,
        last: _0x4ec905,
        moved: false,
        dragged: false,
        fieldEl: _0x4332cc,
        fieldId: _0x40ff03,
        input: element_2f795c,
        doc: ownerDocument
      };
      element_2f795c.classList.add("is-dragging");
      ownerDocument.addEventListener("mousemove", _0x12acbb);
      ownerDocument.addEventListener("mouseup", _0x3be310);
      return;
    }
    const element_18a088 = event.target?.closest?.(".ui-schema-rh-video-stepper .rh-stepper-value");
    if (element_18a088 && event.button === 0) {
      const _0x4aa3fe = element_18a088.closest(".ui-schema-rh-video-stepper") || _0x5d59df;
      const _0x21fc3e = String(_0x4aa3fe?.dataset?.uiSchemaField || "").trim();
      if (!_0x4aa3fe || !_0x21fc3e) {
        return;
      }
      const ownerDocument = element_1d9d33.ownerDocument || globalThis.document;
      if (!ownerDocument) {
        return;
      }
      event.preventDefault();
      event.stopPropagation();
      const _0x4208de = _0x54577b(_0x4aa3fe);
      _0x1fa538();
      _0x113407 = {
        x: event.clientX,
        base: _0x4208de,
        last: _0x4208de,
        moved: false,
        dragged: false,
        fieldEl: _0x4aa3fe,
        fieldId: _0x21fc3e,
        el: element_18a088,
        doc: ownerDocument
      };
      element_18a088.classList.add("is-dragging");
      ownerDocument.addEventListener("mousemove", _0x221194);
      ownerDocument.addEventListener("mouseup", _0x4595fd);
      return;
    }
    const element_30e2ef = event.target?.closest?.(".ui-schema-rh-v54-mask-expand .rh-stepper-value");
    if (!element_30e2ef || event.button !== 0) {
      return;
    }
    const element_218e77 = element_30e2ef.closest(".ui-schema-rh-v54-mask-expand") || _0x5d59df;
    const _0x115f36 = String(element_218e77?.dataset?.uiSchemaField || "").trim();
    if (!element_218e77 || !_0x115f36 || element_218e77.classList?.contains("is-rh-disabled")) {
      return;
    }
    const ownerDocument = element_1d9d33.ownerDocument || globalThis.document;
    if (!ownerDocument) {
      return;
    }
    event.preventDefault();
    event.stopPropagation();
    const _0x203901 = _0x196bc4(element_218e77);
    _0x164767();
    _0x313241 = {
      x: event.clientX,
      base: _0x203901,
      last: _0x203901,
      moved: false,
      dragged: false,
      fieldEl: element_218e77,
      fieldId: _0x115f36,
      el: element_30e2ef,
      doc: ownerDocument
    };
    element_30e2ef.classList.add("is-dragging");
    ownerDocument.addEventListener("mousemove", _0x2f965e);
    ownerDocument.addEventListener("mouseup", _0x28f476);
  };
  const _0x53d78a = (event, _0x23c9be = null) => {
    _0xdfc1c1();
    const _0x4fe15f = event.target?.closest?.("[data-ui-schema-field-help-url]");
    if (_0x4fe15f) {
      event.preventDefault();
      event.stopPropagation();
      const _0x5925e4 = String(_0x4fe15f.dataset.uiSchemaFieldHelpUrl || "").trim();
      if (_0x5925e4) {
        openExternalLink(_0x5925e4).catch(() => {});
      }
      return;
    }
    if (_0x64de26(event, "click")) {
      return;
    }
    const _0x260dd7 = event.target?.closest?.(".ui-schema-rh-video-stepper .rh-stepper-value");
    if (_0x260dd7) {
      event.stopPropagation();
      if (_0x1002ba) {
        _0x1002ba = false;
        return;
      }
      _0xa61f30(_0x260dd7);
      return;
    }
    const _0x421c44 = event.target?.closest?.(".ui-schema-rh-v54-mask-expand .rh-stepper-value");
    if (_0x421c44) {
      event.stopPropagation();
      if (_0x1a0e97) {
        _0x1a0e97 = false;
        return;
      }
      _0x49ccec(_0x421c44);
      return;
    }
    const element_461961 = event.target?.closest?.("[data-ui-schema-menu-trigger]");
    if (element_461961) {
      event.stopPropagation();
      const _0x26e853 = element_461961.closest("[data-ui-schema-field], [data-ui-schema-composite-field]") || _0x23c9be;
      const __uiSchemaPortaledPopup = _0x26e853?.querySelector(".ui-schema-floating-menu") || _0x26e853?.querySelector(".ui-schema-popup") || _0x26e853?.__uiSchemaPortaledPopup;
      const _0xad3d3f = __uiSchemaPortaledPopup ? !_0x27adbc(__uiSchemaPortaledPopup) : false;
      element_1d9d33.dispatchEvent(new CustomEvent("ui-schema-menu-before-open", {
        detail: {
          fieldEl: _0x26e853,
          popup: __uiSchemaPortaledPopup,
          shouldOpen: _0xad3d3f
        }
      }));
      element_1d9d33.querySelectorAll(".ui-schema-floating-menu").forEach(_0x5251e9 => {
        if (_0x5251e9 !== __uiSchemaPortaledPopup) {
          _0x2b516e(_0x5251e9);
        }
      });
      element_1d9d33.querySelectorAll(".ui-schema-popup").forEach(_0x1407f6 => {
        if (_0x1407f6 === __uiSchemaPortaledPopup) {
          return;
        }
        _0x2b516e(_0x1407f6);
      });
      if (_0xad3d3f) {
        _0x4fa3e7(__uiSchemaPortaledPopup);
      } else {
        _0x2b516e(__uiSchemaPortaledPopup);
      }
      notifyUiSchemaMenuAfterOpen(element_1d9d33, {
        fieldEl: _0x26e853,
        popup: __uiSchemaPortaledPopup,
        shouldOpen: _0xad3d3f
      });
      return;
    }
    if (event.target?.closest?.(".ui-schema-popup, .ui-schema-floating-menu")) {
      event.stopPropagation();
    }
    const element_3f0a71 = event.target?.closest?.("[data-ui-schema-field]") || _0x23c9be;
    if (!element_3f0a71) {
      return;
    }
    const _0x593735 = String(element_3f0a71.dataset.uiSchemaField || "").trim();
    if (!_0x593735) {
      return;
    }
    const element_1cafe5 = event.target.closest("[data-ui-schema-value]");
    if (!element_1cafe5) {
      return;
    }
    const _0x277296 = typeof _0x17a8f5 === "function" ? _0x17a8f5() || {} : {};
    const optionDisableRepairPatch = getOptionDisableRepairPatch(getRenderedOptionDisableWhen(element_1cafe5), _0x277296);
    const _0x4e0b69 = element_1cafe5.dataset.uiSchemaStaticDisabled === "true" || element_1cafe5.hasAttribute?.("data-ui-schema-static-disabled");
    if (_0x4e0b69 || (element_1cafe5.dataset.uiSchemaDisabled === "true" || element_1cafe5.disabled === true) && !optionDisableRepairPatch) {
      return;
    }
    event.stopPropagation();
    const uiSchemaValue = element_1cafe5.dataset.uiSchemaValue;
    const _0x53ced9 = element_3f0a71.dataset.uiSchemaValueType === "boolean" ? uiSchemaValue === "true" : element_3f0a71.dataset.uiSchemaValueType === "number" ? Number(uiSchemaValue) : uiSchemaValue;
    const _0x5f53b1 = event.target?.closest?.(".ui-schema-popup, .ui-schema-floating-menu, .img-ratio-popup, .rh-res-popup") || null;
    const _0x18edc2 = _0x5f53b1?.classList?.contains?.("ui-schema-popup") === true;
    const _0x58e98f = _0x18edc2 ? _0xcc68a(element_3f0a71, _0x5f53b1) : null;
    const _0x4eb62d = () => {
      if (!_0x18edc2) {
        return;
      }
      _0x4fa3e7(_0xf11e84(_0x58e98f));
    };
    const _0x887d0b = () => {
      const _0x50cd31 = _0x1775e2 + 1;
      _0x1775e2 = _0x50cd31;
      _0x4eb62d();
      const _0x3f0399 = typeof requestAnimationFrame === "function" ? requestAnimationFrame : _0x39e2ca => setTimeout(_0x39e2ca, 0);
      _0x3f0399(() => {
        if (_0x50cd31 === _0x1775e2) {
          _0x4eb62d();
        }
      });
    };
    if (_0x18edc2 && _0x5f53b1) {
      _0x52aabe({
        immediate: true,
        except: _0x5f53b1
      });
    } else {
      _0x52aabe({
        immediate: true
      });
      if (_0x5f53b1?.__uiSchemaPortalRoot === element_1d9d33) {
        element_1d9d33.dispatchEvent(new CustomEvent("ui-schema-portaled-close-request", {
          detail: {
            popup: _0x5f53b1
          }
        }));
      }
    }
    element_3f0a71.querySelectorAll("[data-ui-schema-value]").forEach(element_690ab9 => {
      element_690ab9.classList.remove("active");
      if (element_690ab9.hasAttribute?.("aria-selected")) {
        element_690ab9.setAttribute("aria-selected", "false");
      }
    });
    element_1cafe5.classList.add("active");
    if (element_1cafe5.hasAttribute?.("aria-selected")) {
      element_1cafe5.setAttribute("aria-selected", "true");
    }
    const _0x36dad8 = element_3f0a71.querySelector(".ui-schema-menu-trigger .ui-schema-pill-label");
    if (_0x36dad8) {
      const uiSchemaOptionLabel = element_1cafe5.dataset.uiSchemaOptionLabel || element_1cafe5.textContent?.trim?.() || String(_0x53ced9);
      _0x36dad8.textContent = uiSchemaOptionLabel;
    }
    syncRhAiAppFooterParamField(element_3f0a71, _0x53ced9);
    syncInstanceToggleField(element_3f0a71, _0x53ced9);
    for (const [_0x188362, _0x3d5835] of Object.entries(optionDisableRepairPatch || {})) {
      if (_0x188362 !== _0x593735) {
        _0x14c2af(_0x188362, _0x3d5835, {
          skipSync: true
        });
      }
    }
    const _0xc3a92c = element_3f0a71.closest("[data-ui-schema-composite-field=\"voiceQualityRatio\"]");
    const _0x2f21a8 = String(_0xc3a92c?.dataset?.uiSchemaPrimaryField || "").trim();
    const _0x366a2e = String(_0xc3a92c?.dataset?.uiSchemaSecondaryField || "").trim();
    if (_0xc3a92c && _0x593735 === _0x2f21a8) {
      if (_0x366a2e) {
        _0x8a5b2e(_0x366a2e);
      }
      const _0xc0dd7e = _0x14c2af(_0x593735, _0x53ced9, {
        skipSync: true
      });
      syncModelUiSchemaControls(element_1d9d33, _0xc0dd7e);
    } else {
      _0x14c2af(_0x593735, _0x53ced9);
    }
    _0x887d0b();
  };
  const _0x233df9 = (_0x2ea076, _0x2a471d = null) => {
    const element_24cbde = _0x2ea076.target?.closest?.("[data-ui-schema-input]");
    if (!element_24cbde) {
      return;
    }
    const _0x370b09 = String(element_24cbde.dataset.uiSchemaInput || "").trim();
    if (!_0x370b09) {
      return;
    }
    const _0x36a683 = element_24cbde.closest("[data-ui-schema-field]") || _0x2a471d;
    const _0x466539 = element_24cbde.closest("[data-ui-schema-range-values]") || _0x36a683;
    const rangeValuesFromFieldEl = parseRangeValuesFromFieldEl(_0x466539);
    const _0x5f4038 = element_24cbde.type === "range" && rangeValuesFromFieldEl?.length ? rangeValuesFromFieldEl[Math.max(0, Math.min(rangeValuesFromFieldEl.length - 1, Number(element_24cbde.value)))] : element_24cbde.type === "range" || element_24cbde.type === "number" ? _0x36a683?.classList?.contains("ui-schema-rh-aiapp-footer-param--input") ? _0x23c05c(_0x36a683, element_24cbde.value) : Number(element_24cbde.value) : element_24cbde.value;
    if (_0x2ea076.type === "change" && element_24cbde.type === "number" && _0x36a683?.classList?.contains("ui-schema-rh-aiapp-footer-param--input")) {
      element_24cbde.value = String(_0x5f4038);
    }
    const _0x5a9627 = _0x36a683?.querySelector(".ui-schema-value");
    if (_0x5a9627) {
      _0x5a9627.textContent = String(_0x5f4038);
    }
    syncRhAiAppFooterParamField(_0x36a683, _0x5f4038);
    const _0x54e566 = element_24cbde.closest(".ui-schema-rh-v54-breast-jiggle");
    const _0x4c8a19 = _0x54e566?.querySelector(".rh-breast-jiggle-value");
    if (_0x4c8a19) {
      _0x4c8a19.textContent = formatRhV54BreastJiggle(_0x5f4038, getRhV54BreastJiggleRangeFromFieldEl(_0x54e566));
    }
    const _0x5817ee = element_24cbde.closest(".ui-schema-duration-pill") || _0x36a683?.closest?.(".ui-schema-duration-pill");
    const _0x3db1d = _0x5817ee?.querySelector(".ui-schema-duration-label");
    if (_0x3db1d) {
      _0x3db1d.textContent = getRangeValueDisplayLabel(_0x466539, _0x5f4038, _0x5f4038 + "S");
    }
    const _0x1a0517 = element_24cbde.closest(".ui-schema-field") || _0x36a683;
    const element_5c668d = _0x1a0517?.querySelector(".ui-schema-pill-label");
    const _0x18131e = _0x1a0517?.querySelector(".rh-res-title");
    if (element_5c668d && _0x18131e) {
      const _0x4c70fb = element_5c668d.querySelector(".ui-schema-resolution-value");
      if (_0x4c70fb) {
        _0x4c70fb.textContent = String(_0x5f4038);
      } else {
        element_5c668d.textContent = (_0x18131e.textContent || "Resolution") + " " + _0x5f4038;
      }
    }
    if (_0x318270(element_24cbde)) {
      if (_0x2ea076.type === "input") {
        _0x5eaa1c(_0x370b09, _0x5f4038);
      } else {
        _0x8a5b2e(_0x370b09);
        _0x14c2af(_0x370b09, _0x5f4038);
      }
      return;
    }
    _0x14c2af(_0x370b09, _0x5f4038);
  };
  const _0x4f4ab = bindUiSchemaBindingEvents(element_1d9d33, {
    handleClick: _0x53d78a,
    handleMouseDown: _0x231619,
    handleInput: _0x233df9,
    invalidatePendingMenuRestore: _0x2630bf,
    commitValue: _0x14c2af,
    getNodeData: _0x17a8f5,
    getNodeFieldValue: getNodeFieldValue
  });
  const _0x520dce = () => {
    _0xdfc1c1();
    _0x164767();
    _0x1fa538();
    _0x5676c5();
    _0x4f4ab();
  };
  _0x520dce.flushPendingTextCommits = _0xdfc1c1;
  return _0x520dce;
}
