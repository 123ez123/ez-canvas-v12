import { activateMenuKeyboard } from "../../modules/floatingMenuKeyboard.js";
import { t } from "../../i18n/index.js";
import { getDisplayModelName, PROVIDERS_META } from "../../modules/providers.js";
import { getModelManifest, resolveModelExecution, resolveModelProvider } from "../../manifests/index.js";
import { buildUiSchemaParamPatch, bindUiSchemaFieldControls, bindModelUiSchemaControls, renderModelUiSchemaControls, renderUiSchemaFields } from "../aigenImage/uiSchemaRenderer.js";
import { buildUiSchemaVisibilitySignature } from "../aigenImage/uiSchemaVisibility.js";
import { renderNodeModelTrigger } from "../shared/nodeModelMenu.js";
import { bindNodeSubmenus, closeNodeFooterMenus, createFloatingModelMenuPortal, createFloatingUiSchemaPopupPortal } from "../shared/nodeFooterControls.js";
import { ADVANCED_SETTINGS_TUNE_ICON_MARKUP } from "../sharedIconMarkup.js";
import { buildVideoModelMenuHTML, renderVideoModelTriggerIconHTML } from "../video-node/modelSelectorShared.js";
import { buildRhWorkflowFieldPatch, buildVideoModelApiModelSelectionPatch } from "../video-node/parameterPanelModelSelectionPolicy.js";
import { buildVideoWorkflowDisplayParamsPatch, buildVideoWorkflowGenerationParamsPatch, buildVideoWorkflowModelSelectionPatch, buildVideoWorkflowReferenceSummaryParamsPatch, getRunningHubVideoWorkflowFpsOptions, hasRunningHubVideoWorkflowUiPlacement, isRunningHubVideoWorkflowManifest } from "../video-node/runningHubVideoUiSchema.js";
import { resolveVideoAdvancedSchemaTarget } from "../video-node/videoAdvancedSchemaTarget.js";
import { buildDreaminaModelSelectionParamPatch, buildDreaminaParamPatch, buildDreaminaParamSchemaFields, getDreaminaEffectiveNodeData, resolveDreaminaRememberedRouteModel } from "../video-node/dreaminaParameterSchema.js";
import { buildDreaminaTaskModelMenuHtml, getDreaminaTaskModelMenuMeta, getRhV54FpsOptions } from "../video-node/parameterPanelModelHelpers.js";
import { ensureDreaminaStyleVideoModelForTask, getDreaminaStyleVideoDurationRange, getDreaminaStyleVideoResolutionOptions, getDreaminaVideoTaskParamVisibility, isDreaminaStyleVideoModel, normalizeDreaminaStyleVideoDuration, normalizeDreaminaStyleVideoResolution, normalizeDreaminaVideoAspectRatio, normalizeDreaminaVideoRouteMode, resolveDreaminaStyleVideoProvider, resolveDreaminaVideoTaskType } from "../../modules/dreaminaVideoModelHelper.js";
import { bindModelCredentialMenu, syncModelCredentialMenu } from "../../modules/modelCredentialUi.js";
import { buildModelProviderProfileSelectionPatch } from "../../modules/modelProviderProfileSelection.js";
function escapeHtml(_0x505f65) {
  return String(_0x505f65 ?? "").replace(/&/g, "&amp;").replace(/</g, "&lt;").replace(/>/g, "&gt;").replace(/"/g, "&quot;").replace(/'/g, "&#39;");
}
function getPlainObject(_0x45dc73) {
  if (_0x45dc73 && typeof _0x45dc73 === "object" && !Array.isArray(_0x45dc73)) {
    return {
      ..._0x45dc73
    };
  } else {
    return {};
  }
}
function normalizeAllowedModelIds(_0xe6460f = []) {
  return [...new Set((Array.isArray(_0xe6460f) ? _0xe6460f : []).map(_0x346b4f => String(_0x346b4f || "").trim()).filter(Boolean))];
}
function resolveAllowedModelId(_0x3f4980, _0x570647 = []) {
  const _0x343318 = String(_0x3f4980 || "").trim();
  if (_0x570647.length && !_0x570647.includes(_0x343318)) {
    return _0x570647[0];
  } else {
    return _0x343318;
  }
}
function resolveRunningHubWorkflowAllowedModelId(_0x2d0954, _0x185ea2 = []) {
  const _0x1435c7 = String(_0x2d0954 || "").trim();
  const modelManifest = getModelManifest(_0x1435c7);
  if (_0x185ea2.length && modelManifest?.provider === "runninghubwf" && modelManifest?.adapterType === "workflow" && !_0x185ea2.includes(_0x1435c7)) {
    return _0x185ea2[0];
  } else {
    return _0x1435c7;
  }
}
const DEFAULT_VIDEO_FOOTER_PLACEMENT_ORDER = Object.freeze(["resolution", "mode"]);
function normalizeReferenceCounts(_0x278e13 = {}) {
  return {
    imageCount: Math.max(0, Number(_0x278e13?.imageCount) || 0),
    videoCount: Math.max(0, Number(_0x278e13?.videoCount) || 0),
    audioCount: Math.max(0, Number(_0x278e13?.audioCount) || 0)
  };
}
function wrapSchemaPlacement(_0x1521f8, _0x37cd6b) {
  if (_0x37cd6b) {
    return "<div class=\"ui-schema-placement " + _0x1521f8 + "\">" + _0x37cd6b + "</div>";
  } else {
    return "";
  }
}
function renderVideoAdvancedControlsMarkup(_0x5c34d7) {
  if (!_0x5c34d7) {
    return "";
  }
  const _0x1ec200 = escapeHtml(t("videoNode.parameterPanel.advancedSettings"));
  return "<div class=\"rh-adv-wrap\"><button type=\"button\" class=\"img-pill-btn rh-adv2-btn advanced-settings-icon-button\" data-tooltip=\"" + _0x1ec200 + "\" aria-label=\"" + _0x1ec200 + "\" aria-expanded=\"false\">" + ADVANCED_SETTINGS_TUNE_ICON_MARKUP + "</button></div>\n    <div class=\"rh-vram-adv-panel\">" + _0x5c34d7 + "</div>";
}
function getDreaminaProviderLabel(_0x4feb61) {
  const _0x59ea99 = String(_0x4feb61 || "").trim().toLowerCase();
  if (_0x59ea99 === "dreamina") {
    return t("videoNode.parameterPanel.providers.dreamina");
  }
  if (_0x59ea99 === "volcengine") {
    return t("videoNode.parameterPanel.providers.volcengine");
  }
  return t("videoNode.parameterPanel.providers.default");
}
function resolveDreaminaSelectorLayout(_0x184467, _0x2a941e) {
  const dreaminaEffectiveNodeData = getDreaminaEffectiveNodeData(_0x184467);
  const dreaminaStyleVideoProvider = resolveDreaminaStyleVideoProvider(dreaminaEffectiveNodeData.model, dreaminaEffectiveNodeData.provider);
  const dreaminaVideoRouteMode = normalizeDreaminaVideoRouteMode(dreaminaEffectiveNodeData.dreaminaRouteMode, dreaminaEffectiveNodeData.mode);
  const dreaminaVideoTaskType = resolveDreaminaVideoTaskType({
    routeMode: dreaminaVideoRouteMode,
    ...normalizeReferenceCounts(_0x2a941e)
  });
  const dreaminaStyleVideoModelForTask = ensureDreaminaStyleVideoModelForTask(dreaminaVideoTaskType, dreaminaEffectiveNodeData.model, dreaminaStyleVideoProvider);
  const dreaminaStyleVideoResolution = normalizeDreaminaStyleVideoResolution(dreaminaVideoTaskType, dreaminaStyleVideoModelForTask, dreaminaEffectiveNodeData.resolution || dreaminaEffectiveNodeData.videoSize, dreaminaStyleVideoProvider);
  const dreaminaVideoAspectRatio = normalizeDreaminaVideoAspectRatio(dreaminaEffectiveNodeData.aspectRatio, {
    preserveAdaptive: true
  });
  const dreaminaStyleVideoDuration = normalizeDreaminaStyleVideoDuration(dreaminaVideoTaskType, dreaminaStyleVideoModelForTask, dreaminaEffectiveNodeData.duration, dreaminaStyleVideoProvider);
  const _0x9327c0 = {
    ...getPlainObject(dreaminaEffectiveNodeData.generationParams),
    dreaminaRouteMode: dreaminaVideoRouteMode,
    aspectRatio: dreaminaVideoAspectRatio,
    duration: dreaminaStyleVideoDuration,
    ...(dreaminaStyleVideoResolution ? {
      resolution: dreaminaStyleVideoResolution
    } : {})
  };
  const _0x32ee01 = {
    ...dreaminaEffectiveNodeData,
    model: dreaminaStyleVideoModelForTask,
    provider: dreaminaStyleVideoProvider,
    dreaminaRouteMode: dreaminaVideoRouteMode,
    aspectRatio: dreaminaVideoAspectRatio,
    duration: dreaminaStyleVideoDuration,
    ...(dreaminaStyleVideoResolution ? {
      resolution: dreaminaStyleVideoResolution,
      videoSize: dreaminaStyleVideoResolution
    } : {}),
    generationParams: _0x9327c0
  };
  const dreaminaVideoTaskParamVisibility = getDreaminaVideoTaskParamVisibility(dreaminaVideoTaskType);
  const dreaminaParamSchemaFields = buildDreaminaParamSchemaFields({
    routeMode: dreaminaVideoRouteMode,
    currentRatio: dreaminaVideoAspectRatio,
    currentResolution: dreaminaStyleVideoResolution,
    currentDuration: dreaminaStyleVideoDuration,
    durationRange: getDreaminaStyleVideoDurationRange(dreaminaVideoTaskType, dreaminaStyleVideoModelForTask, dreaminaStyleVideoProvider),
    resolutionOptions: getDreaminaStyleVideoResolutionOptions(dreaminaVideoTaskType, dreaminaStyleVideoModelForTask, dreaminaStyleVideoProvider)
  });
  const _0x187ee8 = (_0x459b64, _0x28a239 = {}) => renderUiSchemaFields(_0x459b64.filter(Boolean), _0x32ee01, {
    sourceId: "dreamina-video-normal-params",
    ..._0x28a239
  });
  const dreaminaTaskModelMenuMeta = getDreaminaTaskModelMenuMeta(dreaminaStyleVideoModelForTask, dreaminaStyleVideoProvider);
  const _0x3c265c = "<div class=\"dreamina-task-model-wrap\">\n    <button type=\"button\" class=\"img-pill-btn dreamina-task-model-btn\">\n      <span class=\"dreamina-task-model-label\">" + escapeHtml(dreaminaTaskModelMenuMeta?.title || getDisplayModelName(dreaminaStyleVideoModelForTask)) + "</span>\n    </button>\n    <div class=\"floating-menu dreamina-task-model-menu\">" + buildDreaminaTaskModelMenuHtml(dreaminaStyleVideoModelForTask, dreaminaVideoTaskType, dreaminaStyleVideoProvider) + "</div>\n  </div>";
  const _0x383ada = [_0x3c265c, dreaminaVideoTaskParamVisibility.mode ? wrapSchemaPlacement("ui-schema-mode-slot dreamina-video-mode-schema", _0x187ee8([dreaminaParamSchemaFields.mode])) : "", dreaminaVideoTaskParamVisibility.ratio ? wrapSchemaPlacement("ui-schema-resolution-slot dreamina-video-ratio-schema", _0x187ee8([dreaminaParamSchemaFields.resolution, dreaminaParamSchemaFields.aspectRatio], {
    placement: "resolution"
  })) : "", dreaminaVideoTaskParamVisibility.duration ? wrapSchemaPlacement("ui-schema-duration-slot dreamina-video-duration-schema", _0x187ee8([dreaminaParamSchemaFields.duration])) : ""].join("");
  return {
    kind: "dreamina",
    model: dreaminaStyleVideoModelForTask,
    provider: dreaminaStyleVideoProvider,
    modelLabel: getDreaminaProviderLabel(dreaminaStyleVideoProvider),
    nodeData: _0x32ee01,
    taskType: dreaminaVideoTaskType,
    controlsHtml: _0x383ada,
    advanced: ""
  };
}
export function resolveVideoSelectorSchemaLayout(_0x26bad0, payload = {}, {
  referenceCounts = {}
} = {}) {
  const _0xdd7c10 = String(_0x26bad0 || payload?.model || "").trim();
  const modelProvider = resolveModelProvider(_0xdd7c10, payload?.provider || "");
  const _0x4ad0b2 = {
    ...payload,
    model: _0xdd7c10,
    provider: modelProvider
  };
  if (isDreaminaStyleVideoModel(_0xdd7c10, modelProvider)) {
    return resolveDreaminaSelectorLayout(_0x4ad0b2, referenceCounts);
  }
  const modelExecution = resolveModelExecution(_0xdd7c10, {
    providerHint: modelProvider
  }) || resolveModelExecution(_0xdd7c10);
  const modelManifest = modelExecution?.modelManifest || getModelManifest(_0xdd7c10);
  const _0x35cf87 = String(modelExecution?.canonicalModelId || modelManifest?.modelId || _0xdd7c10).trim();
  const isRunningHubVideoWorkflowManifest2 = isRunningHubVideoWorkflowManifest(_0x35cf87);
  let _0x83aca4 = {
    ..._0x4ad0b2,
    model: _0x35cf87
  };
  if (isRunningHubVideoWorkflowManifest2) {
    const videoWorkflowReferenceSummaryParamsPatch = buildVideoWorkflowReferenceSummaryParamsPatch(_0x83aca4, _0x35cf87, referenceCounts);
    const videoWorkflowGenerationParamsPatch = buildVideoWorkflowGenerationParamsPatch(_0x83aca4, _0x35cf87, videoWorkflowReferenceSummaryParamsPatch);
    _0x83aca4 = {
      ..._0x83aca4,
      ...videoWorkflowGenerationParamsPatch,
      ...buildVideoWorkflowDisplayParamsPatch(_0x35cf87, videoWorkflowGenerationParamsPatch.generationParams, {
        v54FpsOptions: getRhV54FpsOptions()
      })
    };
  }
  const _0xc857a = (_0xdce7a4, _0x28b39c = {}) => renderModelUiSchemaControls(_0x35cf87, _0x83aca4, {
    placement: _0xdce7a4,
    ..._0x28b39c
  });
  const _0x42ee65 = [];
  if (isRunningHubVideoWorkflowManifest2) {
    const _0x1b2e70 = _0x115e47 => hasRunningHubVideoWorkflowUiPlacement(_0x35cf87, _0x115e47, {
      includeToolbarOnly: true
    });
    if (_0x1b2e70("mode")) {
      _0x42ee65.push(wrapSchemaPlacement("ui-schema-mode-slot", _0xc857a("mode")));
    }
    if (_0x1b2e70("videoParams")) {
      _0x42ee65.push(wrapSchemaPlacement("ui-schema-video-params-slot", _0xc857a("videoParams", {
        unwrap: true,
        rhVideoFpsOptions: getRunningHubVideoWorkflowFpsOptions(_0x35cf87, {
          v54FpsOptions: getRhV54FpsOptions()
        })
      })));
    }
    if (_0x1b2e70("resolution")) {
      _0x42ee65.push(wrapSchemaPlacement("ui-schema-resolution-slot", _0xc857a("resolution")));
    }
    _0x42ee65.push(wrapSchemaPlacement("ui-schema-instance-slot", _0xc857a("instance", {
      variant: "instanceToggle"
    })));
  } else if (modelManifest?.adapterType === "modelApi" && modelManifest?.kind === "video") {
    const _0x466470 = Array.isArray(modelManifest?.uiSchema?.footerPlacementOrder) ? modelManifest.uiSchema.footerPlacementOrder : [];
    const _0x2adec1 = [..._0x466470.filter(_0x10393a => DEFAULT_VIDEO_FOOTER_PLACEMENT_ORDER.includes(String(_0x10393a || "").trim())), ...DEFAULT_VIDEO_FOOTER_PLACEMENT_ORDER].filter((_0x2989b5, _0x142294, _0x1db490) => _0x1db490.indexOf(_0x2989b5) === _0x142294);
    _0x2adec1.forEach(_0x40a0c9 => {
      _0x42ee65.push(wrapSchemaPlacement("ui-schema-" + _0x40a0c9 + "-slot", _0xc857a(_0x40a0c9)));
    });
  }
  const videoAdvancedSchemaTarget = resolveVideoAdvancedSchemaTarget(_0x83aca4, {
    fallbackNodeData: _0x83aca4,
    buildRunningHubNodeData: _0x4a2e29 => _0x4a2e29
  });
  const _0xbe6553 = videoAdvancedSchemaTarget ? renderModelUiSchemaControls(videoAdvancedSchemaTarget.modelId, videoAdvancedSchemaTarget.nodeData, {
    placement: videoAdvancedSchemaTarget.placement
  }) : "";
  return {
    kind: isRunningHubVideoWorkflowManifest2 ? "workflow" : "modelApi",
    model: _0x35cf87,
    provider: modelProvider,
    modelLabel: getDisplayModelName(_0x35cf87),
    nodeData: _0x83aca4,
    controlsHtml: _0x42ee65.join(""),
    advanced: _0xbe6553
  };
}
export function renderAIGenVideoModelSelectorMarkup({
  modelId = "",
  provider = "",
  className = "",
  generationParams = {},
  generationParamsByModel = {},
  uiSchemaFieldState = {},
  providerProfileId = "",
  providerProfileIdByModel = {},
  referenceCounts = {},
  showSchemaControls = true,
  allowedModelIds = [],
  runningHubWorkflowAllowedModelIds = []
} = {}) {
  const allowedModelIds2 = normalizeAllowedModelIds(allowedModelIds);
  const allowedModelIds3 = normalizeAllowedModelIds(runningHubWorkflowAllowedModelIds);
  const runningHubWorkflowAllowedModelId = resolveRunningHubWorkflowAllowedModelId(resolveAllowedModelId(modelId, allowedModelIds2), allowedModelIds3);
  const _0x12b79a = {
    model: runningHubWorkflowAllowedModelId,
    provider: provider,
    generationParams: getPlainObject(generationParams),
    generationParamsByModel: getPlainObject(generationParamsByModel),
    uiSchemaFieldState: getPlainObject(uiSchemaFieldState),
    providerProfileId: String(providerProfileId || "").trim(),
    providerProfileIdByModel: getPlainObject(providerProfileIdByModel)
  };
  const videoSelectorSchemaLayout = resolveVideoSelectorSchemaLayout(runningHubWorkflowAllowedModelId, _0x12b79a, {
    referenceCounts: referenceCounts
  });
  return "<div class=\"img-model-pills aigen-video-model-selector " + escapeHtml(className) + "\" data-aigen-video-model-selector>\n    <div class=\"img-model-wrap\">\n      " + renderNodeModelTrigger({
    iconHtml: renderVideoModelTriggerIconHTML({
      model: videoSelectorSchemaLayout.model,
      provider: videoSelectorSchemaLayout.provider,
      providersMeta: PROVIDERS_META
    }),
    label: videoSelectorSchemaLayout.modelLabel
  }) + "\n      " + buildVideoModelMenuHTML({
    activeModel: videoSelectorSchemaLayout.model,
    provider: videoSelectorSchemaLayout.provider,
    allowedModelIds: allowedModelIds2,
    runningHubWorkflowAllowedModelIds: allowedModelIds3
  }) + "\n    </div>\n    " + (showSchemaControls ? "<div class=\"aigen-video-schema-controls\">" + videoSelectorSchemaLayout.controlsHtml + "</div>\n    " + renderVideoAdvancedControlsMarkup(videoSelectorSchemaLayout.advanced) : "") + "\n  </div>";
}
function createVideoModelMenuPortal({
  menu: _0x4cabf6,
  trigger: _0x277c92,
  host: _0x59b627,
  documentObject: _0x40cb3c,
  windowObject: _0x308c7d,
  submenuPlacement = "viewport-auto"
} = {}) {
  return createFloatingModelMenuPortal({
    menu: _0x4cabf6,
    trigger: _0x277c92,
    host: _0x59b627,
    documentObject: _0x40cb3c,
    windowObject: _0x308c7d,
    portalClass: "aigen-video-model-menu-portal",
    submenuPlacement: submenuPlacement
  });
}
function createSchemaPopupViewportPositioner({
  selector: element_39376c,
  documentObject: _0x555365,
  windowObject: _0x123a77,
  placement = "inline"
} = {}) {
  if (!element_39376c || placement !== "viewport-auto-up") {
    return {
      destroy() {}
    };
  }
  let element_229f73 = null;
  let _0x3b5b3b = null;
  let _0x1f944c = 0;
  const _0x345adf = 16;
  const _0x3be96e = 8;
  const _0x1bec21 = () => {
    _0x1f944c = 0;
    if (!element_229f73?.isConnected || !element_229f73.classList?.contains?.("show")) {
      return;
    }
    const _0x4d52e1 = _0x3b5b3b?.querySelector?.("[data-ui-schema-menu-trigger]") || _0x3b5b3b;
    const _0xb10801 = _0x4d52e1?.getBoundingClientRect?.();
    const _0xa88fa7 = element_229f73.getBoundingClientRect?.();
    const _0x73fa1f = Number(_0x123a77?.innerWidth) || Number(_0x555365?.documentElement?.clientWidth) || 0;
    const _0x1c5623 = Number(_0x123a77?.innerHeight) || Number(_0x555365?.documentElement?.clientHeight) || 0;
    if (!_0xb10801 || !_0xa88fa7 || _0x73fa1f <= 0 || _0x1c5623 <= 0) {
      return;
    }
    const _0x8ffcfc = Math.max(_0x345adf, _0x73fa1f - _0x345adf - _0xa88fa7.width);
    const _0x233bca = Math.min(Math.max(_0xb10801.right - _0xa88fa7.width, _0x345adf), _0x8ffcfc);
    const _0x1f89c6 = Math.max(_0x345adf, _0x1c5623 - _0x345adf - _0xa88fa7.height);
    const _0x7da842 = _0xb10801.top - _0x3be96e - _0xa88fa7.height;
    const _0x36f332 = _0xb10801.bottom + _0x3be96e;
    const _0x24b6d6 = _0x7da842 >= _0x345adf ? Math.min(_0x7da842, _0x1f89c6) : Math.min(Math.max(_0x36f332, _0x345adf), _0x1f89c6);
    element_229f73.style?.setProperty?.("position", "fixed");
    element_229f73.style?.setProperty?.("left", Math.round(_0x233bca) + "px");
    element_229f73.style?.setProperty?.("top", Math.round(_0x24b6d6) + "px");
    element_229f73.style?.setProperty?.("right", "auto");
    element_229f73.style?.setProperty?.("bottom", "auto");
  };
  const _0x19016a = () => {
    if (_0x1f944c) {
      _0x123a77?.cancelAnimationFrame?.(_0x1f944c);
    }
    const _0x41e91f = _0x123a77?.requestAnimationFrame?.bind?.(_0x123a77) || (_0x2fe3df => _0x123a77?.setTimeout?.(_0x2fe3df, 0));
    _0x1f944c = _0x41e91f(_0x1bec21);
  };
  const _0x279c87 = _0x3e167d => {
    const popup = _0x3e167d?.detail?.popup || null;
    const fieldEl = _0x3e167d?.detail?.fieldEl || null;
    if (!popup || !fieldEl || !element_39376c.contains?.(fieldEl)) {
      return;
    }
    if (!_0x3e167d.detail?.shouldOpen) {
      if (popup === element_229f73) {
        element_229f73 = null;
        _0x3b5b3b = null;
      }
      return;
    }
    element_229f73 = popup;
    _0x3b5b3b = fieldEl;
    _0x19016a();
  };
  element_39376c.addEventListener?.("ui-schema-menu-before-open", _0x279c87);
  _0x555365?.addEventListener?.("scroll", _0x19016a, true);
  _0x123a77?.addEventListener?.("resize", _0x19016a);
  return {
    destroy() {
      if (_0x1f944c) {
        _0x123a77?.cancelAnimationFrame?.(_0x1f944c);
        _0x1f944c = 0;
      }
      element_39376c.removeEventListener?.("ui-schema-menu-before-open", _0x279c87);
      _0x555365?.removeEventListener?.("scroll", _0x19016a, true);
      _0x123a77?.removeEventListener?.("resize", _0x19016a);
      element_229f73 = null;
      _0x3b5b3b = null;
    }
  };
}
export function bindAIGenVideoModelSelector(_0x4b4411, {
  modelId = "",
  provider = "",
  generationParams = {},
  generationParamsByModel = {},
  uiSchemaFieldState = {},
  providerProfileId = "",
  providerProfileIdByModel = {},
  referenceCounts = {},
  showSchemaControls = true,
  allowedModelIds = [],
  runningHubWorkflowAllowedModelIds = [],
  onChange: _0x2d5c00,
  documentObject = globalThis.document,
  windowObject = globalThis.window,
  floatingMenuHost = null,
  modelSubmenuPlacement = "viewport-auto",
  schemaPopupPlacement = "inline"
} = {}) {
  const element_353d0e = _0x4b4411?.matches?.("[data-aigen-video-model-selector]") ? _0x4b4411 : _0x4b4411?.querySelector?.("[data-aigen-video-model-selector]");
  if (!element_353d0e || !documentObject) {
    return {
      destroy() {}
    };
  }
  const _0x1135b6 = element_353d0e.querySelector(".img-model-btn-trigger");
  const _0x1631a4 = element_353d0e.querySelector(".img-model-label");
  const _0x35452c = element_353d0e.querySelector(".img-model-menu");
  const videoModelMenuPortal = createVideoModelMenuPortal({
    menu: _0x35452c,
    trigger: _0x1135b6,
    host: floatingMenuHost,
    documentObject: documentObject,
    windowObject: windowObject,
    submenuPlacement: modelSubmenuPlacement
  });
  const schemaPopupViewportPositioner = createSchemaPopupViewportPositioner({
    selector: element_353d0e,
    documentObject: documentObject,
    windowObject: windowObject,
    placement: schemaPopupPlacement
  });
  const floatingUiSchemaPopupPortal = createFloatingUiSchemaPopupPortal({
    selector: element_353d0e,
    host: floatingMenuHost,
    documentObject: documentObject,
    windowObject: windowObject,
    placement: schemaPopupPlacement
  });
  const _0x1f51e0 = "standalone-video-model-selector";
  const allowedModelIds2 = normalizeAllowedModelIds(allowedModelIds);
  const allowedModelIds3 = normalizeAllowedModelIds(runningHubWorkflowAllowedModelIds);
  let runningHubWorkflowAllowedModelId = resolveRunningHubWorkflowAllowedModelId(resolveAllowedModelId(modelId, allowedModelIds2), allowedModelIds3);
  let _0x17e676 = String(provider || "").trim();
  let _0xee1167 = {
    model: runningHubWorkflowAllowedModelId,
    provider: _0x17e676,
    generationParams: getPlainObject(generationParams),
    generationParamsByModel: getPlainObject(generationParamsByModel),
    uiSchemaFieldState: getPlainObject(uiSchemaFieldState),
    providerProfileId: String(providerProfileId || "").trim(),
    providerProfileIdByModel: getPlainObject(providerProfileIdByModel)
  };
  let referenceCounts2 = normalizeReferenceCounts(referenceCounts);
  let videoSelectorSchemaLayout = resolveVideoSelectorSchemaLayout(runningHubWorkflowAllowedModelId, _0xee1167, {
    referenceCounts: referenceCounts2
  });
  let _0x458b97 = null;
  let _0x415b31 = "";
  let _0x528165 = null;
  const _0xd228b3 = () => {
    const element = documentObject.createElement("template");
    element.innerHTML = buildVideoModelMenuHTML({
      activeModel: videoSelectorSchemaLayout?.model || runningHubWorkflowAllowedModelId,
      provider: videoSelectorSchemaLayout?.provider || _0x17e676,
      subscriptionState: typeof windowObject?.getSubscriptionState === "function" ? windowObject.getSubscriptionState() : {},
      allowedModelIds: allowedModelIds2,
      runningHubWorkflowAllowedModelIds: allowedModelIds3
    }).trim();
    const firstElementChild = element.content.firstElementChild;
    if (_0x35452c && firstElementChild) {
      _0x35452c.innerHTML = firstElementChild.innerHTML;
    }
    _0x528165?.();
    _0x528165 = bindNodeSubmenus(_0x35452c);
    syncModelCredentialMenu(_0x35452c, {
      documentObject: documentObject,
      getProviderProfileId: () => String(_0xee1167.providerProfileId || "").trim()
    });
  };
  const _0x104ea7 = () => {
    if (_0x1631a4) {
      _0x1631a4.textContent = videoSelectorSchemaLayout?.modelLabel || getDisplayModelName(runningHubWorkflowAllowedModelId);
    }
    const element = documentObject.createElement("template");
    element.innerHTML = renderVideoModelTriggerIconHTML({
      model: videoSelectorSchemaLayout?.model || runningHubWorkflowAllowedModelId,
      provider: videoSelectorSchemaLayout?.provider || _0x17e676,
      providersMeta: PROVIDERS_META
    }).trim();
    const firstElementChild = element.content.firstElementChild;
    if (firstElementChild && _0x1135b6?.firstElementChild && _0x1135b6.firstElementChild.outerHTML !== firstElementChild.outerHTML) {
      _0x1135b6.firstElementChild.replaceWith(firstElementChild);
    }
  };
  const _0x4aa3c7 = {
    getState: () => ({
      nodes: {
        [_0x1f51e0]: _0xee1167
      }
    }),
    getIncomingEdges: () => [],
    updateNodeData: (_0x3feef9, _0x3ed0dd = {}) => {
      _0xee1167 = {
        ..._0xee1167,
        ..._0x3ed0dd
      };
      runningHubWorkflowAllowedModelId = String(_0xee1167.model || runningHubWorkflowAllowedModelId).trim();
      _0x17e676 = String(_0xee1167.provider || _0x17e676).trim();
      const uiSchemaVisibilitySignature = buildUiSchemaVisibilitySignature(runningHubWorkflowAllowedModelId, _0xee1167);
      if (_0x3ed0dd?.model || uiSchemaVisibilitySignature !== _0x415b31) {
        _0x256c17();
      } else {
        videoSelectorSchemaLayout = resolveVideoSelectorSchemaLayout(runningHubWorkflowAllowedModelId, _0xee1167, {
          referenceCounts: referenceCounts2
        });
        _0x104ea7();
      }
      _0x2d5c00?.({
        modelId: runningHubWorkflowAllowedModelId,
        provider: _0x17e676,
        generationParams: getPlainObject(_0xee1167.generationParams),
        generationParamsByModel: getPlainObject(_0xee1167.generationParamsByModel),
        providerProfileId: String(_0xee1167.providerProfileId || "").trim(),
        providerProfileIdByModel: getPlainObject(_0xee1167.providerProfileIdByModel),
        patch: {
          ..._0x3ed0dd
        }
      });
    }
  };
  const _0x256c17 = () => {
    if (!showSchemaControls) {
      return;
    }
    floatingUiSchemaPopupPortal.close();
    videoSelectorSchemaLayout = resolveVideoSelectorSchemaLayout(runningHubWorkflowAllowedModelId, _0xee1167, {
      referenceCounts: referenceCounts2
    });
    _0xee1167 = {
      ..._0xee1167,
      ...videoSelectorSchemaLayout.nodeData,
      generationParamsByModel: getPlainObject(videoSelectorSchemaLayout.nodeData?.generationParamsByModel || _0xee1167.generationParamsByModel)
    };
    runningHubWorkflowAllowedModelId = String(videoSelectorSchemaLayout.model || runningHubWorkflowAllowedModelId).trim();
    _0x17e676 = String(videoSelectorSchemaLayout.provider || _0x17e676).trim();
    _0x415b31 = buildUiSchemaVisibilitySignature(runningHubWorkflowAllowedModelId, _0xee1167);
    _0x104ea7();
    const element_4745fc = element_353d0e.querySelector(".aigen-video-schema-controls");
    if (element_4745fc) {
      element_4745fc.innerHTML = videoSelectorSchemaLayout.controlsHtml;
    }
    element_353d0e.querySelectorAll(":scope > .rh-adv-wrap, :scope > .rh-vram-adv-panel").forEach(_0x389404 => _0x389404.remove());
    if (element_4745fc && videoSelectorSchemaLayout.advanced) {
      element_4745fc.insertAdjacentHTML("afterend", renderVideoAdvancedControlsMarkup(videoSelectorSchemaLayout.advanced));
    }
    _0x458b97?.();
    if (videoSelectorSchemaLayout.kind === "dreamina") {
      _0x458b97 = bindUiSchemaFieldControls(element_353d0e, {
        getNodeData: () => _0xee1167,
        commitFieldValue: (_0x44bb57, _0x2dd061, _0x5bdbe5) => {
          const _0x7be334 = String(_0x44bb57 || "").trim();
          const dreaminaEffectiveNodeData = getDreaminaEffectiveNodeData(_0x5bdbe5);
          const dreaminaStyleVideoProvider = resolveDreaminaStyleVideoProvider(dreaminaEffectiveNodeData.model, dreaminaEffectiveNodeData.provider);
          const dreaminaVideoRouteMode = _0x7be334 === "dreaminaRouteMode" ? normalizeDreaminaVideoRouteMode(_0x2dd061) : normalizeDreaminaVideoRouteMode(dreaminaEffectiveNodeData.dreaminaRouteMode, dreaminaEffectiveNodeData.mode);
          const dreaminaVideoTaskType = resolveDreaminaVideoTaskType({
            routeMode: dreaminaVideoRouteMode,
            ...referenceCounts2
          });
          let _0x250c24;
          if (_0x7be334 === "dreaminaRouteMode") {
            const dreaminaStyleVideoModelForTask = ensureDreaminaStyleVideoModelForTask(dreaminaVideoTaskType, dreaminaEffectiveNodeData.model, dreaminaStyleVideoProvider);
            _0x250c24 = {
              ...buildDreaminaModelSelectionParamPatch({
                ...dreaminaEffectiveNodeData,
                generationParams: {
                  ...getPlainObject(dreaminaEffectiveNodeData.generationParams),
                  dreaminaRouteMode: dreaminaVideoRouteMode
                }
              }, {
                model: dreaminaStyleVideoModelForTask,
                provider: dreaminaStyleVideoProvider,
                taskType: dreaminaVideoTaskType,
                fallbackValues: {
                  dreaminaRouteMode: dreaminaVideoRouteMode
                }
              }),
              model: dreaminaStyleVideoModelForTask,
              provider: dreaminaStyleVideoProvider
            };
          } else {
            let _0x2795d5 = _0x2dd061;
            if (_0x7be334 === "resolution") {
              _0x2795d5 = normalizeDreaminaStyleVideoResolution(dreaminaVideoTaskType, dreaminaEffectiveNodeData.model, _0x2dd061, dreaminaStyleVideoProvider);
            } else if (_0x7be334 === "duration") {
              _0x2795d5 = normalizeDreaminaStyleVideoDuration(dreaminaVideoTaskType, dreaminaEffectiveNodeData.model, _0x2dd061, dreaminaStyleVideoProvider);
            } else if (_0x7be334 === "aspectRatio") {
              _0x2795d5 = normalizeDreaminaVideoAspectRatio(_0x2dd061, {
                preserveAdaptive: true
              });
            }
            _0x250c24 = ["resolution", "duration", "aspectRatio"].includes(_0x7be334) ? buildDreaminaParamPatch(dreaminaEffectiveNodeData, {
              [_0x7be334]: _0x2795d5
            }) : buildUiSchemaParamPatch(dreaminaEffectiveNodeData, _0x7be334, _0x2795d5);
          }
          _0x4aa3c7.updateNodeData(_0x1f51e0, _0x250c24);
          return _0xee1167;
        }
      });
    } else {
      _0x458b97 = bindModelUiSchemaControls(element_353d0e, {
        nodeId: _0x1f51e0,
        nodeData: _0xee1167,
        store: _0x4aa3c7,
        buildPatch: (_0x12d17c, _0xbed78, _0x381598, _0x14fc26) => buildRhWorkflowFieldPatch(_0x12d17c, _0xbed78, _0x381598, _0x14fc26)
      });
    }
  };
  const _0x1ec823 = event_30061d => event_30061d.stopPropagation();
  const _0x913f46 = () => {
    const _0x1c413d = element_353d0e.querySelector(".rh-vram-adv-panel");
    element_353d0e.querySelector(".rh-adv2-btn")?.setAttribute("aria-expanded", String(_0x1c413d?.classList.contains("show") === true));
  };
  const _0x2dae99 = event_49881a => {
    event_49881a.stopPropagation();
    const _0x2892b7 = !videoModelMenuPortal.isOpen();
    floatingUiSchemaPopupPortal.close();
    closeNodeFooterMenus(element_353d0e, _0x35452c);
    _0x913f46();
    if (_0x2892b7) {
      _0xd228b3();
      videoModelMenuPortal.open();
      activateMenuKeyboard(_0x35452c);
    } else {
      videoModelMenuPortal.close();
    }
  };
  const _0x3071f3 = _0x249c2f => {
    const _0x1ed291 = _0x249c2f.target.closest?.(".node-menu-item[data-value]");
    if (!_0x1ed291 || _0x1ed291.dataset.disabled === "true") {
      return;
    }
    const _0x3f3877 = String(_0x1ed291.dataset.value || "").trim();
    if (!_0x3f3877) {
      return;
    }
    if (allowedModelIds2.length && !allowedModelIds2.includes(_0x3f3877)) {
      return;
    }
    const modelManifest = getModelManifest(_0x3f3877);
    if (allowedModelIds3.length && modelManifest?.provider === "runninghubwf" && modelManifest?.adapterType === "workflow" && !allowedModelIds3.includes(_0x3f3877)) {
      return;
    }
    const modelProvider = resolveModelProvider(_0x3f3877, _0x1ed291.dataset.provider || _0x17e676);
    let _0x1f59da;
    if (isDreaminaStyleVideoModel(_0x3f3877, modelProvider)) {
      const dreaminaEffectiveNodeData = getDreaminaEffectiveNodeData(_0xee1167);
      const dreaminaVideoRouteMode = normalizeDreaminaVideoRouteMode(dreaminaEffectiveNodeData.dreaminaRouteMode, dreaminaEffectiveNodeData.mode);
      const dreaminaVideoTaskType = resolveDreaminaVideoTaskType({
        routeMode: dreaminaVideoRouteMode,
        ...referenceCounts2
      });
      const dreaminaStyleVideoModelForTask = ensureDreaminaStyleVideoModelForTask(dreaminaVideoTaskType, _0x3f3877, modelProvider);
      const dreaminaRememberedRouteModel = resolveDreaminaRememberedRouteModel(_0xee1167, {
        provider: modelProvider,
        routeMode: dreaminaVideoRouteMode,
        taskType: dreaminaVideoTaskType,
        fallbackModel: dreaminaStyleVideoModelForTask
      });
      const _0x53ca97 = allowedModelIds2.length && !allowedModelIds2.includes(dreaminaRememberedRouteModel) ? dreaminaStyleVideoModelForTask : dreaminaRememberedRouteModel || dreaminaStyleVideoModelForTask;
      if (allowedModelIds2.length && !allowedModelIds2.includes(_0x53ca97)) {
        return;
      }
      _0x1f59da = {
        ...buildDreaminaModelSelectionParamPatch(_0xee1167, {
          model: _0x53ca97,
          provider: modelProvider,
          taskType: dreaminaVideoTaskType
        }),
        model: _0x53ca97,
        provider: modelProvider
      };
    } else {
      _0x1f59da = isRunningHubVideoWorkflowManifest(_0x3f3877) ? buildVideoWorkflowModelSelectionPatch(_0xee1167, _0x3f3877) : buildVideoModelApiModelSelectionPatch(_0xee1167, _0x3f3877, modelProvider);
    }
    const _0x30866f = [_0x3f3877, _0x1f59da.model || _0x3f3877].find(_0xdb5db0 => getModelManifest(_0xdb5db0)?.vip === true && typeof windowObject?.isModelAllowedBySubscription === "function" && !windowObject.isModelAllowedBySubscription(_0xdb5db0, modelProvider));
    if (_0x30866f) {
      windowObject.openSubscriptionDialog?.({
        modelId: _0x30866f,
        provider: modelProvider
      });
      return;
    }
    const modelProviderProfileSelectionPatch = buildModelProviderProfileSelectionPatch(_0xee1167, _0x1f59da.model || _0x3f3877, _0x1ed291.dataset.credentialResolvedProviderProfileId);
    _0x4aa3c7.updateNodeData(_0x1f51e0, {
      ..._0x1f59da,
      ...modelProviderProfileSelectionPatch,
      model: _0x1f59da.model || _0x3f3877,
      provider: _0x1f59da.provider || modelProvider
    });
    videoModelMenuPortal.close();
    _0xd228b3();
  };
  const _0x30b5 = event_3109d3 => {
    const _0x31004d = event_3109d3.target.closest?.(".dreamina-task-model-btn");
    if (_0x31004d) {
      event_3109d3.stopPropagation();
      const _0x5997d2 = _0x31004d.parentElement?.querySelector?.(".dreamina-task-model-menu");
      const _0x5c1952 = !_0x5997d2?.classList.contains("show");
      closeNodeFooterMenus(element_353d0e, _0x5997d2);
      _0x913f46();
      _0x5997d2?.classList.toggle("show", _0x5c1952);
      if (_0x5c1952) {
        activateMenuKeyboard(_0x5997d2);
      }
      return;
    }
    const _0x143812 = event_3109d3.target.closest?.(".dreamina-task-model-menu .node-menu-item[data-value]");
    if (!_0x143812 || _0x143812.dataset.disabled === "true") {
      return;
    }
    event_3109d3.stopPropagation();
    const _0x4121fd = String(_0x143812.dataset.value || "").trim();
    if (!_0x4121fd) {
      return;
    }
    const dreaminaStyleVideoProvider = resolveDreaminaStyleVideoProvider(_0x4121fd, _0x143812.dataset.provider || _0x17e676);
    if (getModelManifest(_0x4121fd)?.vip === true && typeof windowObject?.isModelAllowedBySubscription === "function" && !windowObject.isModelAllowedBySubscription(_0x4121fd, dreaminaStyleVideoProvider)) {
      windowObject.openSubscriptionDialog?.({
        modelId: _0x4121fd,
        provider: dreaminaStyleVideoProvider
      });
      return;
    }
    const taskType = videoSelectorSchemaLayout?.taskType || resolveDreaminaVideoTaskType({
      routeMode: _0xee1167?.generationParams?.dreaminaRouteMode,
      ...referenceCounts2
    });
    _0x4aa3c7.updateNodeData(_0x1f51e0, {
      ...buildDreaminaModelSelectionParamPatch(_0xee1167, {
        model: _0x4121fd,
        provider: dreaminaStyleVideoProvider,
        taskType: taskType
      }),
      ...buildModelProviderProfileSelectionPatch(_0xee1167, _0x4121fd),
      model: _0x4121fd,
      provider: dreaminaStyleVideoProvider
    });
    _0xd228b3();
  };
  const _0x3a9221 = event_3fed0f => {
    const _0x7ff0c7 = event_3fed0f.target.closest?.(".rh-adv2-btn");
    if (!_0x7ff0c7 || !element_353d0e.contains(_0x7ff0c7)) {
      return;
    }
    event_3fed0f.stopPropagation();
    const _0x33d4a3 = element_353d0e.querySelector(".rh-vram-adv-panel");
    floatingUiSchemaPopupPortal.close();
    closeNodeFooterMenus(element_353d0e, _0x33d4a3);
    _0x33d4a3?.classList.toggle("show");
    _0x913f46();
    videoModelMenuPortal.close();
  };
  const _0x4b3596 = _0x142c4a => {
    if (element_353d0e.contains(_0x142c4a.target) || videoModelMenuPortal.contains(_0x142c4a.target) || floatingUiSchemaPopupPortal.contains(_0x142c4a.target)) {
      return;
    }
    videoModelMenuPortal.close();
    floatingUiSchemaPopupPortal.close();
    closeNodeFooterMenus(element_353d0e);
    _0x913f46();
  };
  const _0x49999c = () => videoModelMenuPortal.close();
  element_353d0e.addEventListener("pointerdown", _0x1ec823);
  _0x35452c?.addEventListener("pointerdown", _0x1ec823);
  _0x1135b6?.addEventListener("click", _0x2dae99);
  _0x35452c?.addEventListener("click", _0x3071f3);
  element_353d0e.addEventListener("click", _0x30b5);
  element_353d0e.addEventListener("click", _0x3a9221);
  element_353d0e.addEventListener("ui-schema-menu-before-open", _0x49999c);
  documentObject.addEventListener("click", _0x4b3596);
  const _0x25914a = bindModelCredentialMenu(_0x35452c, {
    documentObject: documentObject,
    getProviderProfileId: () => String(_0xee1167.providerProfileId || "").trim()
  });
  _0xd228b3();
  _0x256c17();
  return {
    syncContext(_0x2edb2a = {}) {
      const plainObject = getPlainObject(_0x2edb2a.generationParams ?? _0xee1167.generationParams);
      const plainObject2 = getPlainObject(_0x2edb2a.uiSchemaFieldState ?? _0xee1167.uiSchemaFieldState);
      const referenceCounts3 = normalizeReferenceCounts(_0x2edb2a.referenceCounts ?? referenceCounts2);
      if (JSON.stringify([plainObject, plainObject2, referenceCounts3]) === JSON.stringify([_0xee1167.generationParams, _0xee1167.uiSchemaFieldState, referenceCounts2])) {
        return;
      }
      _0xee1167 = {
        ..._0xee1167,
        generationParams: plainObject,
        uiSchemaFieldState: plainObject2
      };
      referenceCounts2 = referenceCounts3;
      _0x256c17();
    },
    applyProviderProfilePatch(_0x156e94 = {}) {
      _0x4aa3c7.updateNodeData(_0x1f51e0, {
        providerProfileId: String(_0x156e94.providerProfileId || "").trim(),
        providerProfileIdByModel: getPlainObject(_0x156e94.providerProfileIdByModel || _0xee1167.providerProfileIdByModel)
      });
      syncModelCredentialMenu(_0x35452c, {
        documentObject: documentObject,
        getProviderProfileId: () => String(_0xee1167.providerProfileId || "").trim()
      });
      return true;
    },
    destroy() {
      floatingUiSchemaPopupPortal.destroy();
      _0x458b97?.();
      _0x528165?.();
      _0x25914a?.();
      videoModelMenuPortal.destroy();
      schemaPopupViewportPositioner.destroy();
      element_353d0e.removeEventListener("pointerdown", _0x1ec823);
      _0x35452c?.removeEventListener("pointerdown", _0x1ec823);
      _0x1135b6?.removeEventListener("click", _0x2dae99);
      _0x35452c?.removeEventListener("click", _0x3071f3);
      element_353d0e.removeEventListener("click", _0x30b5);
      element_353d0e.removeEventListener("click", _0x3a9221);
      element_353d0e.removeEventListener("ui-schema-menu-before-open", _0x49999c);
      documentObject.removeEventListener("click", _0x4b3596);
    }
  };
}
