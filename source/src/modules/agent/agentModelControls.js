import { bindAIGenTextModelSelector } from "../../components/aigenText/modelSelector.js";
import { bindAIGenTextRuntimeParameterControls } from "../../components/aigenText/runtimeModelParameterControls.js";
import { buildModelGenerationParamsSelectionPatch } from "../modelGenerationParamMemory.js";
export function commitAgentModelSelection(_0x4ed514, payload = {}) {
  const _0x42f50c = String(payload.model || payload.modelId || "").trim();
  const _0x40e046 = String(payload.provider || "").trim();
  if (!_0x42f50c) {
    return null;
  }
  const _0x2161d3 = String(payload.providerProfileId || "").trim();
  const _0x88490 = payload.providerProfileIdByModel && typeof payload.providerProfileIdByModel === "object" ? payload.providerProfileIdByModel : {};
  const _0x38aa41 = _0x4ed514?.getSettings?.() || {};
  const _0x12fc7f = {
    model: _0x42f50c,
    provider: _0x40e046,
    providerProfileId: _0x2161d3,
    providerProfileIdByModel: _0x88490,
    ...(typeof _0x4ed514?.getSettings === "function" ? buildModelGenerationParamsSelectionPatch(_0x38aa41, _0x42f50c) : {})
  };
  return _0x4ed514?.updateSettings?.(_0x12fc7f) || {
    ..._0x38aa41,
    ..._0x12fc7f
  };
}
export function bindAgentModelControls(_0x40e600, {
  modelSettings: _0x5b34f6,
  initialSettings = {},
  documentObject = globalThis.document
} = {}) {
  const _0x12f56a = () => _0x5b34f6?.getSettings?.() || initialSettings;
  let _0x1369de = null;
  const _0x10f19d = bindAIGenTextModelSelector(_0x40e600, {
    modelId: initialSettings.model,
    provider: initialSettings.provider,
    providerProfileId: initialSettings.providerProfileId,
    providerProfileIdByModel: initialSettings.providerProfileIdByModel,
    documentObject: documentObject,
    onChange: _0x43060c => {
      const _0x575522 = commitAgentModelSelection(_0x5b34f6, _0x43060c);
      _0x1369de?.setModel?.(_0x575522?.model);
      return _0x575522;
    }
  });
  _0x1369de = bindAIGenTextRuntimeParameterControls(_0x40e600, {
    modelId: initialSettings.model,
    getState: _0x12f56a,
    onChange: _0x1a7ba9 => _0x5b34f6?.updateSettings?.(_0x1a7ba9) || {
      ..._0x12f56a(),
      ..._0x1a7ba9
    }
  });
  return {
    sync(payload = _0x12f56a()) {
      _0x10f19d?.setSelection?.({
        modelId: payload.model,
        provider: payload.provider,
        providerProfileId: payload.providerProfileId,
        providerProfileIdByModel: payload.providerProfileIdByModel
      });
      _0x1369de?.sync?.(payload);
    },
    destroy() {
      _0x10f19d?.destroy?.();
      _0x1369de?.destroy?.();
    }
  };
}
