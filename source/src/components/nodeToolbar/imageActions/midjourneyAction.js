import { t } from "../../../i18n/index.js";
import { createToolbarActionPopupAnchorPositionGetter, positionToolbarActionSubmenuAbove } from "../actionMenu.js";
import { showProviderApiKeyMissingToastForError } from "../../../modules/providerApiKeyMissingToast.js";
const APIMART_MIDJOURNEY_MODEL_ID = "apimart/midjourney";
const MJ_SECONDARY_ACTION_POLL_OPTIONS = Object.freeze({
  maxPolls: 900,
  pollIntervalMs: 2000
});
const MJ_VARIATION_OPTIONS = Object.freeze([Object.freeze({
  mode: "weak",
  labelKey: "variationWeakAction"
}), Object.freeze({
  mode: "medium",
  labelKey: "variationMediumAction"
}), Object.freeze({
  mode: "strong",
  labelKey: "variationStrongAction"
})]);
const MJ_REMIX_VARIATION_OPTIONS = Object.freeze([Object.freeze({
  mode: "weak",
  labelKey: "variationWeakAction"
}), Object.freeze({
  mode: "strong",
  labelKey: "variationStrongAction"
})]);
function midjourneyText(_0x261954, _0x251435 = {}) {
  return t("nodeToolbar.midjourney." + _0x261954, _0x251435);
}
function clampMainImageIndex(_0x445c41 = {}) {
  const _0x210e8c = Array.isArray(_0x445c41?.images) ? _0x445c41.images : [];
  if (_0x210e8c.length === 0) {
    return 0;
  }
  const int = Number.parseInt(_0x445c41?.mainImageIndex, 10);
  if (!Number.isFinite(int)) {
    return 0;
  }
  return Math.max(0, Math.min(_0x210e8c.length - 1, int));
}
function normalizeMjIndex(_0x1b533f, _0x4aef87 = 0) {
  const int = Number.parseInt(_0x1b533f, 10);
  if (Number.isFinite(int) && int >= 1 && int <= 4) {
    return int;
  }
  if (_0x4aef87 >= 1 && _0x4aef87 <= 4) {
    return _0x4aef87;
  } else {
    return 0;
  }
}
function normalizeMjModelVersion(_0x298314) {
  return String(_0x298314 || "").trim().toLowerCase().replace(/^v/, "");
}
function normalizeMjSpeed(_0x474d0, _0xbca6f1 = "relax") {
  const _0xd15b1f = String(_0x474d0 || "").trim().toLowerCase();
  if (_0xd15b1f === "relax" || _0xd15b1f === "fast" || _0xd15b1f === "turbo") {
    return _0xd15b1f;
  }
  return _0xbca6f1;
}
function normalizeBooleanFlag(_0x8ff3c3) {
  if (_0x8ff3c3 === true || _0x8ff3c3 === false) {
    return _0x8ff3c3;
  }
  const _0x3751db = String(_0x8ff3c3 ?? "").trim().toLowerCase();
  if (!_0x3751db) {
    return false;
  }
  return _0x3751db === "true" || _0x3751db === "1" || _0x3751db === "yes";
}
export function isApimartMidjourneyHdSupported(_0x3d87d6 = "") {
  const mjModelVersion = normalizeMjModelVersion(_0x3d87d6);
  return mjModelVersion !== "8.2" && mjModelVersion !== "8.1";
}
function isApimartMidjourneyRemixModel(_0x3dbf30 = "") {
  const mjModelVersion = normalizeMjModelVersion(_0x3dbf30);
  return mjModelVersion === "8.2" || mjModelVersion === "8.1";
}
export function getApimartMidjourneyVariationOptions(_0x3c980b = "") {
  if (isApimartMidjourneyRemixModel(_0x3c980b)) {
    return MJ_REMIX_VARIATION_OPTIONS;
  } else {
    return MJ_VARIATION_OPTIONS;
  }
}
function normalizeButtons(_0x16a9ca) {
  if (!Array.isArray(_0x16a9ca)) {
    return [];
  }
  return _0x16a9ca.map(_0x13bf06 => {
    if (!_0x13bf06 || typeof _0x13bf06 !== "object") {
      return null;
    }
    const _0x145031 = String(_0x13bf06.customId || _0x13bf06.custom_id || "").trim();
    const _0x3b7514 = String(_0x13bf06.label || _0x13bf06.name || _0x13bf06.text || "").trim();
    if (!_0x145031 && !_0x3b7514) {
      return null;
    }
    return {
      ...(_0x145031 ? {
        customId: _0x145031
      } : {}),
      ...(_0x3b7514 ? {
        label: _0x3b7514
      } : {})
    };
  }).filter(Boolean);
}
function getCurrentImage(_0x496c67 = {}) {
  const _0x585ec4 = Array.isArray(_0x496c67?.images) ? _0x496c67.images : [];
  if (_0x585ec4.length === 0) {
    return _0x496c67 || {};
  }
  return _0x585ec4[clampMainImageIndex(_0x496c67)] || {};
}
function getCurrentImageUrl(asset = {}, _0x23cf02 = null) {
  const currentImage = getCurrentImage(asset);
  const _0xe07ca1 = String(currentImage?.localPath || asset?.localPath || "").trim();
  const _0x36d7e2 = typeof _0x23cf02 === "function" ? _0x23cf02(_0xe07ca1) : "";
  return String(_0x36d7e2 || currentImage?.thumbUrl || currentImage?.imageUrl || currentImage?.sourceUrl || currentImage?.src || asset?.thumbUrl || asset?.imageUrl || asset?.sourceUrl || asset?.src || "").trim();
}
function isApimartMidjourneyNode(payload = {}, payload2 = {}) {
  const _0x5cf3f4 = String(payload2?.metadata?.provider || payload2?.provider || payload?.provider || payload?.taskProvider || "").trim().toLowerCase();
  const _0xe073be = [payload2?.metadata?.model, payload2?.model, payload?.model, payload?.modelId, payload?.taskModelId, payload?.executionId, payload?.taskExecutionId];
  const _0x2eff55 = _0xe073be.some(_0x2f68a1 => {
    const _0x129526 = String(_0x2f68a1 || "").trim().toLowerCase();
    return _0x129526 === APIMART_MIDJOURNEY_MODEL_ID || _0x129526.includes("midjourney");
  });
  return _0x2eff55 && (!_0x5cf3f4 || _0x5cf3f4 === "apimart");
}
export function resolveApimartMidjourneyToolbarContext(payload = {}) {
  const currentImage = getCurrentImage(payload);
  const apimartMidjourney = currentImage?.metadata?.apimartMidjourney || currentImage?.apimartMidjourney || payload?.metadata?.apimartMidjourney || null;
  if (!isApimartMidjourneyNode(payload, currentImage)) {
    return {
      enabled: false
    };
  }
  const _0x32e08a = apimartMidjourney && typeof apimartMidjourney === "object" ? apimartMidjourney : {};
  const _0x5e0025 = Array.isArray(payload?.images) ? payload.images : [];
  const _0x4fff70 = clampMainImageIndex(payload);
  const mjIndex = normalizeMjIndex(_0x32e08a.index, _0x4fff70 + 1);
  const _0x177390 = String(_0x32e08a.taskId || payload?.asyncTaskId || payload?.taskId || "").trim();
  const buttons = normalizeButtons(_0x32e08a.buttons);
  const _0x8aaa1b = String(_0x32e08a.action || "").trim().toUpperCase();
  if (_0x8aaa1b.includes("UPSCALE")) {
    return {
      enabled: false
    };
  }
  const _0x36442e = buttons.length > 0 || String(_0x32e08a.gridImageUrl || "").trim() || _0x8aaa1b.includes("IMAGINE") || _0x5e0025.length >= 4;
  if (!_0x177390 || !mjIndex || !_0x36442e) {
    return {
      enabled: false
    };
  }
  const _0xc6c55c = String(_0x32e08a.mjModel || currentImage?.metadata?.mjModel || payload?.generationParams?.mjModel || payload?.mjModel || "").trim();
  const mjSpeed = normalizeMjSpeed(_0x32e08a.speed || currentImage?.metadata?.speed || payload?.generationParams?.speed || payload?.speed || "");
  const _0x5a452f = String(_0x32e08a.prompt || currentImage?.metadata?.prompt || payload?.prompt || payload?.generationParams?.prompt || "").trim();
  const booleanFlag = normalizeBooleanFlag(_0x32e08a.hd ?? currentImage?.metadata?.hd ?? payload?.generationParams?.hd ?? payload?.hd);
  const isApimartMidjourneyHdSupported2 = isApimartMidjourneyHdSupported(_0xc6c55c) && booleanFlag !== true;
  return {
    enabled: true,
    taskId: _0x177390,
    index: mjIndex,
    buttons: buttons,
    image: currentImage,
    supportsHd: isApimartMidjourneyHdSupported2,
    mjModel: _0xc6c55c,
    speed: mjSpeed,
    prompt: _0x5a452f,
    hd: booleanFlag
  };
}
function resolveHdCommand(_0x2b7eca = "") {
  const _0x42f6fe = String(_0x2b7eca || "").trim().toLowerCase();
  if (_0x42f6fe.includes("5.")) {
    return "upsample_v5_2x";
  }
  if (_0x42f6fe.includes("6")) {
    return "upsample_v6_2x_subtle";
  }
  return "upsample_v7_2x_subtle";
}
export function buildApimartMidjourneyHdCustomId(_0x1ff09d = [], _0x20682a = 0, _0x819028 = "") {
  const mjIndex = normalizeMjIndex(_0x20682a);
  if (!mjIndex) {
    return "";
  }
  if (!isApimartMidjourneyHdSupported(_0x819028)) {
    return "";
  }
  const hdCommand = resolveHdCommand(_0x819028);
  for (const _0x2ce7e3 of normalizeButtons(_0x1ff09d)) {
    const _0x443fae = String(_0x2ce7e3?.customId || "").trim();
    if (!_0x443fae) {
      continue;
    }
    const _0x5b6956 = _0x443fae.split("::");
    if (_0x5b6956.length < 5) {
      continue;
    }
    if (String(_0x5b6956[0]).toUpperCase() !== "MJ") {
      continue;
    }
    if (String(_0x5b6956[1]).toUpperCase() !== "JOB") {
      continue;
    }
    if (!String(_0x5b6956[2] || "").startsWith("upsample")) {
      continue;
    }
    if (Number.parseInt(_0x5b6956[3], 10) !== mjIndex) {
      continue;
    }
    _0x5b6956[2] = hdCommand;
    return _0x5b6956.join("::");
  }
  return "";
}
function midjourneyOutputText({
  actionLabel = "",
  index = 0
} = {}) {
  return midjourneyText("outputText", {
    model: midjourneyText("modelLabel"),
    action: actionLabel,
    index: index
  });
}
function getPlainObject(_0x34ee5f) {
  if (_0x34ee5f && typeof _0x34ee5f === "object" && !Array.isArray(_0x34ee5f)) {
    return _0x34ee5f;
  } else {
    return {};
  }
}
export function buildApimartMidjourneyTargetNodePayload({
  id = "",
  x = 0,
  y = 0,
  width = 288,
  height = 288,
  name = "",
  outputText = "",
  fileName = "",
  generationParams = {},
  startedAt = 0,
  startPatch = {},
  protocolPatch = {}
} = {}) {
  return {
    id: id,
    type: "ai-image",
    x: Number(x) || 0,
    y: Number(y) || 0,
    width: Math.max(1, Math.round(Number(width) || 288)),
    height: Math.max(1, Math.round(Number(height) || 288)),
    needsAutoResize: false,
    name: name,
    prompt: "",
    src: "",
    imageUrl: "",
    sourceUrl: "",
    thumbUrl: "",
    localPath: "",
    fileName: fileName,
    outputText: outputText,
    provider: "apimart",
    model: APIMART_MIDJOURNEY_MODEL_ID,
    adapterType: "modelApi",
    generationParams: {
      ...getPlainObject(generationParams)
    },
    ...getPlainObject(startPatch),
    ...getPlainObject(protocolPatch),
    generationStartTime: startedAt
  };
}
function normalizeVariationMode(_0x585b67) {
  const _0x1d7cb5 = String(_0x585b67 || "").trim().toLowerCase();
  if (_0x1d7cb5 === "weak" || _0x1d7cb5 === "strong") {
    return _0x1d7cb5;
  }
  return "medium";
}
export function buildApimartMidjourneyActionPayload({
  kind = "",
  actionContext = {},
  customId = "",
  variationMode = "",
  outputText = ""
} = {}) {
  const _0x5bde53 = String(kind || "") === "variation";
  return {
    parentTaskId: String(actionContext?.taskId || "").trim(),
    index: actionContext?.index,
    customId: String(customId || ""),
    speed: normalizeMjSpeed(actionContext?.speed),
    prompt: String(actionContext?.prompt || "").trim(),
    actionKind: kind,
    mjModel: String(actionContext?.mjModel || "").trim(),
    ...(_0x5bde53 ? {
      variationMode: normalizeVariationMode(variationMode)
    } : {}),
    outputText: outputText
  };
}
function getVariationActionLabel(_0x4e584e) {
  switch (normalizeVariationMode(_0x4e584e)) {
    case "weak":
      return midjourneyText("variationWeakAction");
    case "strong":
      return midjourneyText("variationStrongAction");
    default:
      return midjourneyText("variationMediumAction");
  }
}
function normalizeResumedImages(_0x532c3b) {
  if (_0x532c3b?.isBatch && Array.isArray(_0x532c3b.images)) {
    return _0x532c3b.images;
  }
  if (_0x532c3b) {
    return [_0x532c3b];
  } else {
    return [];
  }
}
function getResultUrlFromImage(_0x2ee785 = {}) {
  return String(_0x2ee785?.sourceUrl || _0x2ee785?.imageUrl || _0x2ee785?.thumbUrl || _0x2ee785?.src || _0x2ee785?.url || "").trim();
}
function setButtonVisible(element_18b59a, _0x36eddf) {
  if (!element_18b59a) {
    return;
  }
  element_18b59a.hidden = !_0x36eddf;
  element_18b59a.classList.toggle("is-hidden", !_0x36eddf);
  element_18b59a.setAttribute("aria-hidden", _0x36eddf ? "false" : "true");
}
function setBusy(element_3c590d, _0x3c311e) {
  if (!element_3c590d) {
    return;
  }
  element_3c590d.classList.toggle("is-task-running", _0x3c311e);
  const element_484144 = element_3c590d.querySelector("svg");
  if (!element_484144) {
    return;
  }
  if (_0x3c311e) {
    element_484144.classList.add("v2-spinning");
  } else {
    element_484144.classList.remove("v2-spinning");
  }
}
function openVariationSubmenu(element_33524b, _0x1d28e9, _0x80b824 = MJ_VARIATION_OPTIONS) {
  const _0x20581f = document.querySelector(".v2-mj-variation-submenu");
  if (_0x20581f) {
    const __v2MjVariationAnchorBtn = _0x20581f.__v2MjVariationAnchorBtn && _0x20581f.__v2MjVariationAnchorBtn === element_33524b;
    const _0x420ad8 = typeof _0x20581f.__v2MjVariationClose === "function" ? _0x20581f.__v2MjVariationClose : () => _0x20581f.remove();
    _0x420ad8();
    if (__v2MjVariationAnchorBtn) {
      return () => {};
    }
  }
  const element = document.createElement("div");
  element.className = "v2-mj-variation-submenu node-toolbar-action-submenu";
  element.__v2MjVariationAnchorBtn = element_33524b;
  element.setAttribute("role", "menu");
  const element2 = document.createElement("div");
  element2.className = "node-toolbar-action-menu-title";
  element2.textContent = midjourneyText("chooseVariation");
  element.appendChild(element2);
  const _0x581441 = Array.isArray(_0x80b824) && _0x80b824.length > 0 ? _0x80b824 : MJ_VARIATION_OPTIONS;
  for (const _0x55190b of _0x581441) {
    const element3 = document.createElement("div");
    element3.className = "node-toolbar-action-menu-item node-toolbar-action-submenu-item";
    element3.setAttribute("role", "menuitem");
    element3.tabIndex = 0;
    element3.textContent = midjourneyText(_0x55190b.labelKey);
    const _0x561be9 = event_1ecc2e => {
      event_1ecc2e.stopPropagation();
      event_1ecc2e.preventDefault();
      _0x28bed5();
      _0x1d28e9?.(_0x55190b.mode);
    };
    element3.addEventListener("click", _0x561be9);
    element3.addEventListener("keydown", _0x888580 => {
      if (_0x888580.key !== "Enter" && _0x888580.key !== " ") {
        return;
      }
      _0x561be9(_0x888580);
    });
    element.appendChild(element3);
  }
  const toolbarActionPopupAnchorPositionGetter = createToolbarActionPopupAnchorPositionGetter(element_33524b, {
    gap: 10
  });
  const _0x208a72 = () => {
    const _0x128154 = toolbarActionPopupAnchorPositionGetter();
    positionToolbarActionSubmenuAbove(_0x128154, element);
  };
  _0x208a72();
  Object.assign(element.style, {
    opacity: "0",
    pointerEvents: "none"
  });
  const _0x3389a5 = _0x74fd00 => {
    const target = _0x74fd00.target;
    if (element.contains(target) || element_33524b.contains(target)) {
      return;
    }
    _0x28bed5();
  };
  const _0x3f6466 = _0x53978a => {
    if (_0x53978a.key === "Escape") {
      _0x28bed5();
    }
  };
  const _0x3ac4d8 = () => _0x208a72();
  const _0x28bed5 = () => {
    document.removeEventListener("pointerdown", _0x3389a5, true);
    document.removeEventListener("keydown", _0x3f6466, true);
    window.removeEventListener("resize", _0x3ac4d8, true);
    window.removeEventListener("scroll", _0x3ac4d8, true);
    element_33524b.classList.remove("is-active");
    if (document.body.contains(element)) {
      element.remove();
    }
  };
  element.__v2MjVariationClose = _0x28bed5;
  document.body.appendChild(element);
  element_33524b.classList.add("is-active");
  const _0x4b9222 = typeof requestAnimationFrame === "function" ? requestAnimationFrame : _0x21bb90 => setTimeout(_0x21bb90, 0);
  _0x4b9222(() => {
    _0x208a72();
    element.style.opacity = "1";
    element.style.pointerEvents = "auto";
  });
  document.addEventListener("pointerdown", _0x3389a5, true);
  document.addEventListener("keydown", _0x3f6466, true);
  window.addEventListener("resize", _0x3ac4d8, true);
  window.addEventListener("scroll", _0x3ac4d8, true);
  return _0x28bed5;
}
export function bindApimartMidjourneyActions(_0x10b385) {
  const {
    toolbarEl: toolbarEl,
    nodeId: nodeId,
    getNodeData: getNodeData,
    store: store,
    submitTask: submitTask,
    buildImageGenerationFailurePatch: buildImageGenerationFailurePatch,
    buildImageGenerationResultPatch: buildImageGenerationResultPatch,
    calcDisplaySizeByMedia: calcDisplaySizeByMedia,
    calcSafeSpawnPosNearNode: calcSafeSpawnPosNearNode,
    localPathToUrl: localPathToUrl,
    resolveApiInputRatioBasis: resolveApiInputRatioBasis,
    resolveFinalResultDisplaySize: resolveFinalResultDisplaySize,
    saveOutputImageResult: saveOutputImageResult,
    buildToolbarImageFields: buildToolbarImageFields,
    submitApimartMidjourneyUpscaleRequest: submitApimartMidjourneyUpscaleRequest,
    submitApimartMidjourneyVariationRequest: submitApimartMidjourneyVariationRequest,
    resumeApimartMidjourneyUpscaleTask: resumeApimartMidjourneyUpscaleTask,
    createLocalSaveFailureError: createLocalSaveFailureError,
    isLocalSaveFailure: isLocalSaveFailure,
    buildClearedImageMediaFields: buildClearedImageMediaFields,
    IMAGE_LOCAL_SAVE_FAILURE_MESSAGE: IMAGE_LOCAL_SAVE_FAILURE_MESSAGE,
    selectToolbarTaskNode: selectToolbarTaskNode,
    notifyImageToolbarTaskChange: notifyImageToolbarTaskChange
  } = _0x10b385;
  const _0x2771d7 = toolbarEl.querySelector(".act-mj-variation");
  const _0x1fc75c = toolbarEl.querySelector(".act-mj-hd");
  if (!_0x2771d7 && !_0x1fc75c) {
    return;
  }
  let _0x4c2e4f = () => {};
  const _0xa7bc83 = () => {
    const apimartMidjourneyToolbarContext = resolveApimartMidjourneyToolbarContext(getNodeData());
    setButtonVisible(_0x2771d7, apimartMidjourneyToolbarContext.enabled);
    setButtonVisible(_0x1fc75c, apimartMidjourneyToolbarContext.enabled && apimartMidjourneyToolbarContext.supportsHd !== false);
    if (!apimartMidjourneyToolbarContext.enabled) {
      _0x4c2e4f();
      _0x4c2e4f = () => {};
    }
  };
  _0xa7bc83();
  let _0x2f0b2e = "";
  const _0x2898d9 = (_0x16f041, _0x4b741c, _0x447755 = {}) => {
    if (_0x2f0b2e) {
      window.showToast?.(midjourneyText("busy"), "info");
      return;
    }
    (async () => {
      let _0x1fc610 = null;
      let _0x2a440e = null;
      let _0x2d50f7 = "";
      let _0x5cf60f = "";
      let _0x48a5a7 = "";
      let _0x474f47 = null;
      const _0x42ed95 = _0x16f041 === "hd";
      const _0x268c96 = _0x16f041 === "variation";
      const variationMode = normalizeVariationMode(_0x447755?.variationMode);
      const _0x2918a1 = _0x42ed95 ? midjourneyText("hdAction") : getVariationActionLabel(variationMode);
      try {
        _0x2f0b2e = _0x16f041;
        setBusy(_0x4b741c, true);
        const nodeData = getNodeData() || {};
        const apimartMidjourneyToolbarContext = resolveApimartMidjourneyToolbarContext(nodeData);
        if (!apimartMidjourneyToolbarContext.enabled) {
          window.showToast?.(midjourneyText("missingContext"), "error");
          return;
        }
        if (_0x42ed95 && apimartMidjourneyToolbarContext.supportsHd === false) {
          window.showToast?.(midjourneyText("hdUnsupported"), "info");
          return;
        }
        const _0x12d4d4 = _0x42ed95 ? buildApimartMidjourneyHdCustomId(apimartMidjourneyToolbarContext.buttons, apimartMidjourneyToolbarContext.index, apimartMidjourneyToolbarContext.mjModel) : "";
        if (_0x42ed95 && !_0x12d4d4) {
          window.showToast?.(midjourneyText("hdCustomIdMissing"), "error");
          return;
        }
        const _0x154588 = store.getState().nodes[nodeId] || nodeData;
        if (!_0x154588) {
          window.showToast?.(midjourneyText("sourceNodeMissing"), "error");
          return;
        }
        const currentImageUrl = getCurrentImageUrl(nodeData, localPathToUrl);
        _0x1fc610 = await resolveApiInputRatioBasis(_0x154588, currentImageUrl);
        const {
          width: width,
          height: height
        } = calcDisplaySizeByMedia(_0x1fc610.width, _0x1fc610.height);
        const {
          x: x,
          y: y
        } = calcSafeSpawnPosNearNode(store.getState().nodes, _0x154588, width, height);
        const _0x4a62b = "ai-image-apimart-mj-" + _0x16f041 + "-" + Date.now() + "-" + Math.random().toString(36).slice(2, 6);
        const _0x3cc804 = midjourneyOutputText({
          actionLabel: _0x2918a1,
          index: apimartMidjourneyToolbarContext.index
        });
        const _0x5ecb6f = {
          ...getPlainObject(nodeData?.generationParams),
          ...(apimartMidjourneyToolbarContext.mjModel ? {
            mjModel: apimartMidjourneyToolbarContext.mjModel
          } : {}),
          ...(apimartMidjourneyToolbarContext.speed ? {
            speed: apimartMidjourneyToolbarContext.speed
          } : {})
        };
        const apimartMidjourneyActionPayload = buildApimartMidjourneyActionPayload({
          kind: _0x16f041,
          actionContext: apimartMidjourneyToolbarContext,
          customId: _0x12d4d4,
          variationMode: variationMode,
          outputText: _0x3cc804
        });
        const response_227321 = await submitTask({
          sourceNodeId: _0x154588.id,
          trigger: "toolbar",
          taskType: "apimart-midjourney-" + _0x16f041,
          provider: "apimart",
          adapterType: "modelApi",
          async: true,
          modelId: APIMART_MIDJOURNEY_MODEL_ID,
          executionId: _0x268c96 ? "apimart.model-api.midjourney.variation" : "apimart.model-api.midjourney.upscale",
          payload: apimartMidjourneyActionPayload,
          cancellable: true,
          resumable: true,
          onTaskChange: notifyImageToolbarTaskChange,
          createTargetNode: ({
            startedAt: _0x29cd25,
            startPatch: _0x2fbc40,
            protocolPatch: _0x316873
          }) => buildApimartMidjourneyTargetNodePayload({
            id: _0x4a62b,
            x: x,
            y: y,
            width: width,
            height: height,
            needsAutoResize: false,
            name: _0x42ed95 ? midjourneyText("hdProcessingName") : midjourneyText("variationProcessingName"),
            outputText: _0x3cc804,
            fileName: "apimart_midjourney_" + _0x16f041 + "_" + Date.now() + ".png",
            generationParams: _0x5ecb6f,
            startedAt: _0x29cd25,
            startPatch: _0x2fbc40,
            protocolPatch: _0x316873
          }),
          submit: async (payload, _0x4d0afb) => {
            selectToolbarTaskNode(_0x4d0afb.targetNodeId);
            const _0x5a3825 = _0x268c96 ? submitApimartMidjourneyVariationRequest : submitApimartMidjourneyUpscaleRequest;
            const _0x33cbb0 = await _0x5a3825({
              taskId: payload.parentTaskId,
              index: payload.index,
              customId: payload.customId,
              speed: payload.speed,
              prompt: payload.prompt,
              mjModel: payload.mjModel,
              variationMode: payload.variationMode,
              signal: _0x4d0afb.signal
            });
            if (_0x33cbb0?.taskId) {
              _0x4d0afb.onTaskId(_0x33cbb0.taskId);
            }
            return {
              taskId: _0x33cbb0?.taskId || ""
            };
          },
          poll: async ({
            taskId: _0x4da84e,
            signal: _0x3cc16e
          }) => {
            const _0x57a7e3 = await resumeApimartMidjourneyUpscaleTask(_0x4da84e, {
              provider: "apimart",
              model: APIMART_MIDJOURNEY_MODEL_ID
            }, {
              ...MJ_SECONDARY_ACTION_POLL_OPTIONS,
              apimartMidjourneySource: {
                action: _0x268c96 ? "VARIATION" : "UPSCALE",
                ...(apimartMidjourneyActionPayload.mjModel ? {
                  mjModel: apimartMidjourneyActionPayload.mjModel
                } : {}),
                ...(apimartMidjourneyActionPayload.speed ? {
                  speed: apimartMidjourneyActionPayload.speed
                } : {}),
                ...(apimartMidjourneyActionPayload.prompt ? {
                  prompt: apimartMidjourneyActionPayload.prompt
                } : {}),
                ...(_0x42ed95 ? {
                  hd: true
                } : {})
              },
              signal: _0x3cc16e
            });
            if (_0x57a7e3?.pending) {
              return _0x57a7e3;
            }
            const _0x990fd3 = normalizeResumedImages(_0x57a7e3).filter(_0x16e49e => _0x16e49e && !_0x16e49e.error && getResultUrlFromImage(_0x16e49e));
            const _0x269adc = _0x990fd3[0] || null;
            if (!_0x269adc || _0x269adc.error) {
              throw new Error(String(_0x269adc?.error || midjourneyText("missingResultImage")));
            }
            const resultUrlFromImage = getResultUrlFromImage(_0x269adc);
            if (!resultUrlFromImage) {
              throw new Error(midjourneyText("missingResultImage"));
            }
            return {
              resultUrl: resultUrlFromImage,
              resumedImage: _0x269adc,
              resultImages: _0x990fd3
            };
          },
          resultBuilder: async (_0xaacd6b, _0x41fe49) => {
            const _0x1b15b2 = String(_0xaacd6b?.resultUrl || "").trim();
            if (!_0x1b15b2) {
              throw new Error(midjourneyText("missingResultImage"));
            }
            _0x2d50f7 = _0x1b15b2;
            _0x474f47 = _0xaacd6b?.resumedImage || null;
            const _0x1b1e2a = Array.isArray(_0xaacd6b?.resultImages) ? _0xaacd6b.resultImages : [];
            if (_0x268c96 && _0x1b1e2a.length > 1) {
              _0x5cf60f = _0x474f47?.thumbUrl || _0x474f47?.imageUrl || _0x1b15b2;
              _0x48a5a7 = _0x474f47?.localPath || "";
              _0x2a440e = await resolveFinalResultDisplaySize(_0x1fc610, {
                localPath: _0x48a5a7,
                imageUrl: _0x5cf60f,
                sourceUrl: _0x1b15b2,
                thumbUrl: _0x5cf60f,
                src: _0x5cf60f
              });
              if (!_0x48a5a7) {
                throw createLocalSaveFailureError();
              }
              return {
                name: midjourneyText("variationResultName"),
                ...buildImageGenerationResultPatch({
                  isBatch: true,
                  images: _0x1b1e2a
                }, {
                  startedAt: _0x41fe49.startedAt
                }),
                fileName: _0x474f47?.fileName || "apimart_midjourney_" + _0x16f041 + "_" + Date.now() + ".png",
                width: _0x2a440e.width,
                height: _0x2a440e.height,
                outputText: _0x3cc804
              };
            }
            let _0xcdac18;
            try {
              _0xcdac18 = await saveOutputImageResult(_0x1b15b2, {
                resumedImage: _0x474f47,
                ext: "png",
                includeSrc: true,
                taskKey: _0x41fe49.taskId ? "apimart:image:" + _0x41fe49.taskId : ""
              });
            } catch (error_5d96dc) {
              console.warn("[ApimartMJ] saveOutputFromUrlToServer failed:", error_5d96dc);
              _0xcdac18 = {
                localPath: "",
                thumbUrl: _0x1b15b2,
                fields: buildToolbarImageFields({
                  localPath: "",
                  resultUrl: _0x1b15b2,
                  thumbUrl: _0x1b15b2,
                  includeSrc: true
                })
              };
            }
            _0x5cf60f = _0xcdac18.thumbUrl || _0x1b15b2;
            _0x48a5a7 = _0xcdac18.localPath || "";
            const fields = _0xcdac18.fields;
            _0x2a440e = await resolveFinalResultDisplaySize(_0x1fc610, {
              localPath: _0x48a5a7,
              imageUrl: _0x5cf60f || _0x1b15b2,
              sourceUrl: _0x1b15b2,
              thumbUrl: _0x5cf60f,
              src: _0x5cf60f || _0x1b15b2
            });
            if (!_0x48a5a7) {
              throw createLocalSaveFailureError();
            }
            return {
              name: _0x42ed95 ? midjourneyText("hdResultName") : midjourneyText("variationResultName"),
              ...buildImageGenerationResultPatch(fields, {
                startedAt: _0x41fe49.startedAt
              }),
              ...fields,
              sourceUrl: _0x1b15b2 || fields.sourceUrl || "",
              fileName: _0x474f47?.fileName || fields.fileName || "apimart_midjourney_" + _0x16f041 + "_" + Date.now() + ".png",
              width: _0x2a440e.width,
              height: _0x2a440e.height,
              outputText: _0x3cc804
            };
          },
          failureBuilder: async (_0x252b14, _0x12d129) => {
            const _0x1cd79b = _0x252b14 instanceof Error ? _0x252b14.message : String(_0x252b14 || midjourneyText("unknownError"));
            if (isLocalSaveFailure(_0x252b14)) {
              _0x2a440e ||= await resolveFinalResultDisplaySize(_0x1fc610, {
                localPath: _0x48a5a7,
                imageUrl: _0x5cf60f || _0x2d50f7,
                sourceUrl: _0x2d50f7,
                thumbUrl: _0x5cf60f,
                src: _0x5cf60f || _0x2d50f7
              });
              return {
                name: _0x42ed95 ? midjourneyText("hdResultName") : midjourneyText("variationResultName"),
                ...buildClearedImageMediaFields(),
                fileName: "apimart_midjourney_" + _0x16f041 + "_" + Date.now() + ".png",
                width: _0x2a440e.width,
                height: _0x2a440e.height,
                outputText: _0x3cc804,
                ...buildImageGenerationFailurePatch({
                  error: IMAGE_LOCAL_SAVE_FAILURE_MESSAGE,
                  startedAt: _0x12d129.startedAt
                }),
                rhStatusMessage: IMAGE_LOCAL_SAVE_FAILURE_MESSAGE
              };
            }
            return {
              name: midjourneyText("failedName"),
              ...buildImageGenerationFailurePatch({
                error: _0x1cd79b,
                startedAt: _0x12d129.startedAt
              }),
              outputText: midjourneyText("outputTextWithError", {
                outputText: _0x3cc804,
                error: _0x1cd79b
              })
            };
          },
          cancelledBuilder: () => ({
            name: midjourneyText("cancelledName"),
            outputText: midjourneyText("outputTextWithStatus", {
              outputText: _0x3cc804,
              status: midjourneyText("status.cancelled")
            })
          })
        });
        if (response_227321.status === "success") {
          window.showToast?.(midjourneyText("successToast"), "success");
        } else if (response_227321.status === "failed") {
          if (isLocalSaveFailure(response_227321.error)) {
            window.showToast?.("⚠️ " + IMAGE_LOCAL_SAVE_FAILURE_MESSAGE, "warn");
          } else {
            const _0x32579c = response_227321.error instanceof Error ? response_227321.error.message : String(response_227321.error || midjourneyText("unknownError"));
            const _0x3d6625 = showProviderApiKeyMissingToastForError(response_227321.error, {
              providerId: "apimart",
              model: APIMART_MIDJOURNEY_MODEL_ID,
              type: "error",
              message: midjourneyText("failedWithError", {
                error: _0x32579c
              })
            });
            if (!_0x3d6625) {
              window.showToast?.(midjourneyText("failedWithError", {
                error: _0x32579c
              }), "error");
            }
          }
        } else if (response_227321.status === "cancelled") {
          window.showToast?.(midjourneyText("cancelledToast"), "info");
        } else if (response_227321.status === "pending") {
          window.showToast?.(midjourneyText("pendingToast"), "info");
        }
      } catch (error_1ec41d) {
        const _0x4dec81 = error_1ec41d instanceof Error ? error_1ec41d.message : String(error_1ec41d || midjourneyText("unknownError"));
        const _0x3c0f54 = showProviderApiKeyMissingToastForError(error_1ec41d, {
          providerId: "apimart",
          model: APIMART_MIDJOURNEY_MODEL_ID,
          type: "error",
          message: midjourneyText("failedWithError", {
            error: _0x4dec81
          })
        });
        if (!_0x3c0f54) {
          window.showToast?.(midjourneyText("failedWithError", {
            error: _0x4dec81
          }), "error");
        }
      } finally {
        _0x2f0b2e = "";
        setBusy(_0x4b741c, false);
        _0xa7bc83();
      }
    })();
  };
  _0x2771d7?.addEventListener("click", event_5ef3c1 => {
    event_5ef3c1.stopPropagation();
    event_5ef3c1.preventDefault();
    if (_0x2f0b2e) {
      window.showToast?.(midjourneyText("busy"), "info");
      return;
    }
    const apimartMidjourneyToolbarContext = resolveApimartMidjourneyToolbarContext(getNodeData());
    _0x4c2e4f = openVariationSubmenu(_0x2771d7, _0x2f67e6 => {
      _0x2898d9("variation", _0x2771d7, {
        variationMode: _0x2f67e6
      });
    }, getApimartMidjourneyVariationOptions(apimartMidjourneyToolbarContext.mjModel));
  });
  _0x1fc75c?.addEventListener("click", event_2b2ef0 => {
    event_2b2ef0.stopPropagation();
    event_2b2ef0.preventDefault();
    _0x4c2e4f();
    _0x4c2e4f = () => {};
    _0x2898d9("hd", _0x1fc75c);
  });
}
