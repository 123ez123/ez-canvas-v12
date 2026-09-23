import AppStoreDefault from "../../core/stores/appStore.js";
import { t } from "../../i18n/index.js";
import { bindImageFunctionControls } from "../imageFunctionControls.js";
import { resetGenerateButtonIdleUi, setGenerateButtonLoadingUi } from "../previewGenerateButtonUi.js";
import { buildLocalEditState, LOCAL_EDIT_STATE_KEY } from "./stateAdapters.js";
import { runGenerationResultFlow } from "./generationResultFlow.js";
const text = _0x4a4c97 => t("imageAnnotate.localEdit." + _0x4a4c97);
const getSubmitLabel = _0xef14a3 => text(_0xef14a3 === "erase" ? "generateErase" : "generateRepaint");
export function persistLocalEditState(_0x3e9622) {
  if (!_0x3e9622._isGenerationScene() || !_0x3e9622.nodeId) {
    return;
  }
  const stateRaw = AppStoreDefault.getStateRaw();
  if (!stateRaw.nodes?.[_0x3e9622.nodeId]) {
    return;
  }
  AppStoreDefault.updateNodeData(_0x3e9622.nodeId, {
    [LOCAL_EDIT_STATE_KEY]: buildLocalEditState({
      scene: _0x3e9622._mode.scene,
      promptText: _0x3e9622.promptText,
      commands: _0x3e9622._commands,
      tool: stateRaw.annotate?.tool,
      brushSizePx: stateRaw.annotate?.brushSizePx
    })
  });
}
export function syncLocalEditMode(_0x572fed) {
  const generationToolbarEl = _0x572fed.generationToolbarEl;
  if (!generationToolbarEl) {
    return;
  }
  const scene = _0x572fed._mode.scene;
  for (const element_56ef11 of generationToolbarEl.querySelectorAll("[data-local-edit-scene]")) {
    const _0x2f6aef = element_56ef11.dataset.localEditScene === scene;
    element_56ef11.classList.toggle("active", _0x2f6aef);
    element_56ef11.setAttribute("aria-pressed", String(_0x2f6aef));
  }
  generationToolbarEl.querySelector(".v2-annotate-gen-prompt-wrap").hidden = scene === "erase";
  const element_5a3ea4 = generationToolbarEl.querySelector(".go");
  element_5a3ea4.title = getSubmitLabel(scene);
  element_5a3ea4.setAttribute("aria-label", element_5a3ea4.title);
}
export function switchLocalEditMode(_0x2f6ba8, _0x2ac357) {
  if (!_0x2f6ba8.active || !_0x2f6ba8._isGenerationScene() || _0x2f6ba8._localEditSubmission || _0x2f6ba8._draft) {
    return false;
  }
  if (_0x2ac357 !== "repaint" && _0x2ac357 !== "erase") {
    return false;
  }
  if (_0x2ac357 === _0x2f6ba8._mode.scene) {
    return false;
  }
  _0x2f6ba8._closeGenerationMenus();
  _0x2f6ba8._mode.scene = _0x2ac357;
  syncLocalEditMode(_0x2f6ba8);
  persistLocalEditState(_0x2f6ba8);
  _0x2f6ba8._updateView(_0x2f6ba8._view);
  return true;
}
export function bindLocalEditControls(payload) {
  const generationToolbarEl = payload.generationToolbarEl;
  if (!generationToolbarEl) {
    return;
  }
  generationToolbarEl.addEventListener("pointerdown", event_2bd763 => event_2bd763.stopPropagation());
  generationToolbarEl.querySelector(".v2-annotate-gen-prompt-input").addEventListener("input", _0x5bf5d2 => {
    payload.promptText = _0x5bf5d2.target.value;
    persistLocalEditState(payload);
  });
  for (const element_83349e of generationToolbarEl.querySelectorAll("[data-local-edit-scene]")) {
    element_83349e.addEventListener("click", event_24c029 => {
      event_24c029.stopPropagation();
      switchLocalEditMode(payload, element_83349e.dataset.localEditScene);
    });
  }
  payload._functionControls = bindImageFunctionControls(generationToolbarEl, {
    selection: payload._functionSelection,
    onChange: _0x246fa0 => {
      payload._functionSelection = _0x246fa0;
      payload.model = _0x246fa0.modelId;
      payload.provider = _0x246fa0.provider;
      payload.imageSize = _0x246fa0.generationParams.imageSize || payload.imageSize;
      AppStoreDefault.updateNodeData(payload.nodeId, {
        model: _0x246fa0.modelId,
        provider: _0x246fa0.provider,
        generationParams: _0x246fa0.generationParams,
        generationParamsByModel: _0x246fa0.generationParamsByModel,
        providerProfileId: _0x246fa0.providerProfileId,
        providerProfileIdByModel: _0x246fa0.providerProfileIdByModel
      });
    },
    onResize: () => payload.active && payload._updateView(payload._view)
  });
  generationToolbarEl.querySelector(".go").addEventListener("click", event_106be5 => {
    event_106be5.stopPropagation();
    payload._save();
  });
  generationToolbarEl.querySelector(".debug-wrench-btn").addEventListener("click", event_249d51 => {
    event_249d51.stopPropagation();
    payload._handleDebugRequest();
  });
  syncLocalEditMode(payload);
}
export async function submitLocalEdit(_0x5e773b, _0x25ae24, _0x5a8d86, _0x4c0636 = runGenerationResultFlow) {
  if (_0x5e773b._localEditSubmission || !_0x5e773b.active) {
    return;
  }
  const _localEditSession = _0x5e773b._localEditSession;
  const _0x30abf0 = globalThis.window?.CanvasTabManager?.getActiveCanvasId?.();
  const currentProjectId = globalThis.window?.currentProjectId;
  const scene = _0x5e773b._mode.scene;
  const _0x40d9d5 = {
    ..._0x25ae24
  };
  const generationToolbarEl = _0x5e773b.generationToolbarEl;
  const element_570fb6 = generationToolbarEl.querySelector(".go");
  const _0xfa7b65 = {};
  _0x5e773b._localEditSubmission = _0xfa7b65;
  _0x5e773b._closeGenerationMenus();
  const _0x1eef14 = [...generationToolbarEl.querySelectorAll("button, input")];
  const _0x1eedaa = _0x1eef14.map(_0x3cfa7e => _0x3cfa7e.disabled);
  _0x1eef14.forEach(_0x19ef68 => {
    _0x19ef68.disabled = true;
  });
  generationToolbarEl.setAttribute("aria-busy", "true");
  setGenerateButtonLoadingUi(element_570fb6, {
    title: t("imageAnnotate.actions.generating")
  });
  if (globalThis.window?.matchMedia?.("(prefers-reduced-motion: reduce)").matches) {
    element_570fb6.querySelector("svg").style.animation = "none";
  }
  const _0x351a4b = () => _0x5e773b.active && _0x5e773b._localEditSession === _localEditSession && _0x5e773b.nodeId === _0x40d9d5.id && !!AppStoreDefault.getStateRaw().nodes?.[_0x40d9d5.id] && globalThis.window?.CanvasTabManager?.getActiveCanvasId?.() === _0x30abf0 && globalThis.window?.currentProjectId === currentProjectId;
  let _0x4e7f1f = null;
  try {
    _0x4e7f1f = await _0x5e773b._buildGenerationPayload(_0x40d9d5, _0x5a8d86);
    if (!_0x4e7f1f?.payload || !_0x351a4b()) {
      return;
    }
    const _0xf35103 = _0x4e7f1f;
    _0x4e7f1f = null;
    await _0x4c0636({
      scene: scene,
      built: _0xf35103,
      sourceNode: _0x40d9d5,
      fallbackModel: _0xf35103.payload.model,
      fallbackProvider: _0xf35103.payload.provider,
      exitController: _0x2096d5 => {
        if (_0x351a4b()) {
          _0x5e773b.exit(_0x2096d5);
        }
      },
      notify: (_0x4b113b, _0x1537cf) => window.showToast?.(_0x4b113b, _0x1537cf)
    });
  } catch (error_27874d) {
    if (_0x351a4b()) {
      window.showToast?.(error_27874d?.message || t("imageAnnotate.toasts.saveFailed"), "error");
    }
  } finally {
    if (_0x4e7f1f?.inputUrl) {
      URL.revokeObjectURL(_0x4e7f1f.inputUrl);
    }
    if (_0x5e773b._localEditSubmission === _0xfa7b65) {
      _0x5e773b._localEditSubmission = null;
    }
    if (_0x5e773b.generationToolbarEl === generationToolbarEl) {
      _0x1eef14.forEach((_0x931abb, _0x4e0108) => {
        _0x931abb.disabled = _0x1eedaa[_0x4e0108];
      });
      generationToolbarEl.removeAttribute("aria-busy");
      resetGenerateButtonIdleUi(element_570fb6, getSubmitLabel(scene));
    }
  }
}
