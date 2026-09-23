import { getModelManifest, sanitizeModelUiSchemaParams } from "../../manifests/index.js";
import { beginModalInteraction } from "../../services/modalInteractionScope.js";
import { worldToScreen } from "../../core/math.js";
import { bindImageOverlayViewportPreview } from "../../modules/imageOverlayViewportPreview.js";
import { createCanvasMediaFocusSurface, positionCanvasEditorToolbar, renderCanvasEditorSubmitButton } from "./canvasEditorSurface.js";
import { t } from "../../i18n/index.js";
import { createModelProviderProfileControl } from "./modelProviderProfileControl.js";
let closeActiveEditor = null;
export function openCanvasGenerationEditor({
  store: _0x1936c,
  sourceNodeId: _0x3133c8,
  modelId: _0x44a098,
  returnFocus: _0x52b961,
  settingsKey: _0x5961e5,
  overlayDataKey: _0x11f635,
  renderSelector: _0x234afd,
  bindSelector: _0x46edf2,
  selectorOptions: _0x19ce40 = {},
  acquireMedia: _0x51e24e,
  unavailableMessage = "",
  allowedModelIds = [_0x44a098]
}) {
  closeActiveEditor?.();
  const _0x42eca9 = () => _0x1936c.getStateRaw?.() || _0x1936c.getState();
  const _0x4d633e = _0x42eca9().nodes?.[_0x3133c8];
  if (!_0x4d633e) {
    return Promise.resolve(null);
  }
  const _0x4c7893 = _0x4d633e[_0x5961e5] || {};
  const _0x31c48d = allowedModelIds.includes(_0x4c7893.modelId) ? _0x4c7893.modelId : _0x44a098;
  const modelManifest = getModelManifest(_0x31c48d);
  let _0x3104c7 = {
    modelId: _0x31c48d,
    provider: modelManifest.provider,
    generationParams: sanitizeModelUiSchemaParams(_0x31c48d, _0x4c7893.generationParams),
    generationParamsByModel: _0x4c7893.generationParamsByModel || {},
    providerProfileId: _0x4c7893.providerProfileId || "",
    providerProfileIdByModel: _0x4c7893.providerProfileIdByModel || {}
  };
  const _0x1d3f07 = {
    ..._0x3104c7,
    ..._0x19ce40,
    className: "canvas-function-controls " + (_0x19ce40.className || "")
  };
  const elementById = document.getElementById(_0x3133c8);
  if (!elementById) {
    return Promise.resolve(null);
  }
  const {
    overlay: overlay,
    release: release,
    update: update
  } = createCanvasMediaFocusSurface({
    root: document.getElementById("v2-wrap"),
    target: elementById
  });
  const _0x3d8630 = _0x51e24e?.({
    target: elementById,
    source: _0x4d633e,
    overlay: overlay
  });
  overlay.dataset[_0x11f635] = "";
  const element = document.createElement("button");
  element.type = "button";
  element.className = "v2-annotate-btn icon-only act-cancel";
  element.setAttribute("aria-label", t("imageAnnotate.toolbar.cancel"));
  element.dataset.tooltip = t("imageAnnotate.toolbar.cancel");
  element.innerHTML = "<svg viewBox=\"0 0 24 24\" fill=\"none\" stroke=\"currentColor\" stroke-width=\"2\" width=\"18\" height=\"18\"><path d=\"M18 6L6 18M6 6l12 12\"/></svg>";
  const element2 = document.createElement("div");
  element2.className = "v2-annotate-toolbar v2-annotate-generation-toolbar";
  element2.innerHTML = _0x234afd(_0x1d3f07) + renderCanvasEditorSubmitButton(t("imageAnnotate.actions.generate"));
  const element_3f71a9 = element2.querySelector(".img-gen-btn");
  if (unavailableMessage) {
    element_3f71a9.disabled = true;
    element_3f71a9.setAttribute("aria-label", unavailableMessage);
    element_3f71a9.dataset.tooltip = unavailableMessage;
    element_3f71a9.title = unavailableMessage;
  }
  element2.prepend(element);
  overlay.append(element2);
  document.body.append(overlay);
  return new Promise(_0x5895c8 => {
    let _0x54e49e = false;
    let _0x107515;
    let _0x471849;
    let _0x1e3068;
    let _0x447dc5;
    let _0x1cd279;
    let _0x32cb84;
    let _0x3a8c56;
    const _0x4be009 = (_0x4cc596 = null) => {
      if (_0x54e49e) {
        return;
      }
      _0x54e49e = true;
      cancelAnimationFrame(_0x32cb84);
      _0x447dc5?.();
      _0x1cd279?.();
      window.removeEventListener("resize", _0x43bdb9);
      window.removeEventListener("aicanvas:active-canvas-changed", _0x180beb);
      _0x107515?.destroy();
      _0x471849?.remove();
      _0x1e3068?.();
      release();
      _0x3d8630?.();
      if (closeActiveEditor === _0x4be009) {
        closeActiveEditor = null;
      }
      _0x5895c8(_0x4cc596);
    };
    const _0x43bdb9 = _0x1838aa => {
      const _0x331913 = _0x42eca9();
      const _0x250994 = _0x331913.nodes?.[_0x3133c8];
      if (!_0x250994 || !elementById.isConnected) {
        return _0x4be009();
      }
      _0x3a8c56 = {
        node: _0x250994,
        viewport: _0x1838aa?.viewport || _0x331913.viewport
      };
      const _0x2a2d6f = {
        ...worldToScreen(_0x250994.x, _0x250994.y, _0x3a8c56.viewport),
        width: _0x250994.width * _0x3a8c56.viewport.zoom,
        height: _0x250994.height * _0x3a8c56.viewport.zoom
      };
      const _0x592353 = _0x2a2d6f.x + _0x2a2d6f.width / 2;
      update(_0x2a2d6f);
      positionCanvasEditorToolbar(element2, {
        center: _0x592353,
        top: _0x2a2d6f.y + _0x2a2d6f.height + 14
      });
    };
    const _0x180beb = () => _0x4be009();
    closeActiveEditor = _0x4be009;
    window.addEventListener("aicanvas:active-canvas-changed", _0x180beb);
    window.addEventListener("resize", _0x43bdb9);
    element.addEventListener("click", () => _0x4be009());
    element_3f71a9.addEventListener("click", () => !unavailableMessage && _0x4be009({
      ..._0x3104c7,
      generationParams: sanitizeModelUiSchemaParams(_0x3104c7.modelId, _0x3104c7.generationParams)
    }));
    _0x107515 = _0x46edf2(element2, {
      ..._0x1d3f07,
      floatingMenuHost: overlay,
      modelSubmenuPlacement: "viewport-auto-up",
      schemaPopupPlacement: "portal-auto-up",
      onChange(_0x30f72c) {
        if (!allowedModelIds.includes(_0x30f72c.modelId)) {
          return;
        }
        _0x3104c7 = _0x30f72c;
        _0x471849?.sync();
        if (_0x42eca9().nodes?.[_0x3133c8]) {
          _0x1936c.updateNodeData(_0x3133c8, {
            [_0x5961e5]: {
              modelId: _0x3104c7.modelId,
              generationParams: sanitizeModelUiSchemaParams(_0x3104c7.modelId, _0x3104c7.generationParams),
              generationParamsByModel: _0x3104c7.generationParamsByModel || {},
              providerProfileId: _0x3104c7.providerProfileId,
              providerProfileIdByModel: _0x3104c7.providerProfileIdByModel || {}
            }
          });
        }
      }
    });
    _0x471849 = createModelProviderProfileControl({
      panel: element2.querySelector(".img-model-wrap"),
      getNodeData: () => ({
        ..._0x3104c7,
        model: _0x3104c7.modelId
      }),
      onChange: _0x6d7642 => {
        if (_0x54e49e) {
          return;
        }
        _0x107515.applyProviderProfilePatch(_0x6d7642);
        _0x471849?.sync();
        _0x43bdb9();
      }
    });
    _0x1e3068 = beginModalInteraction({
      root: overlay,
      onClose: _0x4be009,
      returnFocus: _0x52b961
    });
    _0x447dc5 = _0x1936c.subscribeSelector(_0x233b2e => {
      const _0x4471fa = _0x233b2e.nodes?.[_0x3133c8];
      const viewport = _0x233b2e.viewport;
      return [!!_0x4471fa, _0x4471fa?.x, _0x4471fa?.y, _0x4471fa?.width, _0x4471fa?.height, viewport?.x, viewport?.y, viewport?.zoom];
    }, () => _0x43bdb9());
    _0x1cd279 = bindImageOverlayViewportPreview({
      getView: () => _0x3a8c56,
      updateView: _0x43bdb9
    });
    _0x43bdb9();
    _0x32cb84 = requestAnimationFrame(() => overlay.classList.add("visible"));
  });
}
