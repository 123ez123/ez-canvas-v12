export function bindRunningHubInstanceDevMode(_0x33142, {
  commitValue: _0x2e1103,
  getNodeData: _0x3b846d,
  getNodeFieldValue: _0x5114a8
}) {
  const defaultView = _0x33142?.ownerDocument?.defaultView || globalThis.window;
  const _0x1f66d5 = _0x43a273 => {
    const _0x5c5a21 = _0x43a273?.detail?.enabled === true;
    _0x33142?.querySelectorAll?.(".ui-schema-instance-toggle[data-ui-schema-developer-values]")?.forEach?.(_0x1048fe => {
      let _0x33038a = [];
      try {
        _0x33038a = JSON.parse(_0x1048fe.dataset.uiSchemaDeveloperValues || "[]").map(_0x5bbe79 => String(_0x5bbe79));
      } catch {
        _0x33038a = [];
      }
      _0x1048fe.dataset.uiSchemaDeveloperMode = _0x5c5a21 && _0x33038a.length ? "true" : "false";
      if (_0x5c5a21) {
        return;
      }
      const _0x40312d = String(_0x1048fe.dataset.uiSchemaField || "").trim();
      const _0xc66537 = typeof _0x3b846d === "function" ? _0x3b846d() || {} : {};
      const _0x51f791 = _0x5114a8(_0xc66537, _0x40312d, _0x1048fe.dataset.uiSchemaDefault);
      if (_0x40312d && _0x33038a.includes(String(_0x51f791 ?? ""))) {
        _0x2e1103(_0x40312d, _0x1048fe.dataset.uiSchemaNormalDefault || "default");
      }
    });
  };
  defaultView?.addEventListener?.("dev-mode-changed", _0x1f66d5);
  _0x1f66d5({
    detail: {
      enabled: defaultView?.DEV_MODE === true
    }
  });
  return () => {
    defaultView?.removeEventListener?.("dev-mode-changed", _0x1f66d5);
  };
}
