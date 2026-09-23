import { getModelManifest } from "../../manifests/index.js";
import { buildModelProviderProfileSelectionPatch } from "../../modules/modelProviderProfileSelection.js";
import { buildModelUiSchemaDefaultParams } from "../aigenImage/uiSchemaRenderer.js";
import { buildAudioWorkflowGenerationParams } from "./audioWorkflowGenerationParams.js";
function getPlainParams(_0x237430) {
  if (_0x237430 && typeof _0x237430 === "object" && !Array.isArray(_0x237430)) {
    return {
      ..._0x237430
    };
  } else {
    return {};
  }
}
function arePlainParamsEqual(_0xdd4818, _0x1eb20b) {
  return JSON.stringify(getPlainParams(_0xdd4818)) === JSON.stringify(getPlainParams(_0x1eb20b));
}
function getWorkflowKey(_0xf5533a = {}) {
  return String(_0xf5533a?.key || _0xf5533a?.modelId || "").trim();
}
function buildAudioWorkflowProviderProfilePatch(_0x1bc567, _0x174a07) {
  return buildModelProviderProfileSelectionPatch(_0x1bc567, _0x174a07);
}
export function getAudioWorkflowUiSchemaField(_0x1cdb02 = "", _0x253312 = "") {
  const _0x5cd458 = String(_0x253312 || "").trim();
  if (!_0x5cd458) {
    return null;
  }
  const fields = getModelManifest(String(_0x1cdb02 || "").trim())?.uiSchema?.fields;
  if (!Array.isArray(fields)) {
    return null;
  }
  return fields.find(_0x4e1da9 => String(_0x4e1da9?.id || "").trim() === _0x5cd458) || null;
}
export function doesAudioWorkflowSchemaHaveField(_0x270a0c = "", _0x2f0177 = "") {
  return !!getAudioWorkflowUiSchemaField(_0x270a0c, _0x2f0177);
}
export function buildAudioWorkflowGenerationParamsPatch({
  nodeData = {},
  workflowKey = "",
  extraParams = {},
  currentModelKey = ""
} = {}) {
  const _0x42a301 = String(workflowKey || "").trim();
  const _0x25f42f = String(currentModelKey || nodeData?.model || nodeData?.audioWorkflowKey || "").trim();
  const plainParams = getPlainParams(nodeData?.generationParamsByModel);
  const plainParams2 = getPlainParams(nodeData?.generationParams);
  if (_0x25f42f) {
    plainParams[_0x25f42f] = plainParams2;
  }
  const audioWorkflowGenerationParams = buildAudioWorkflowGenerationParams({
    schemaDefaults: buildModelUiSchemaDefaultParams(_0x42a301),
    savedParams: getPlainParams(plainParams[_0x42a301]),
    currentParams: plainParams2,
    extraParams: extraParams,
    targetHasSpeakerId: doesAudioWorkflowSchemaHaveField(_0x42a301, "speakerId")
  });
  if (_0x42a301) {
    plainParams[_0x42a301] = audioWorkflowGenerationParams;
  }
  return {
    generationParams: audioWorkflowGenerationParams,
    generationParamsByModel: plainParams
  };
}
export function buildAudioWorkflowSelectionPatch({
  nodeData = {},
  workflow = {},
  extraParams = {}
} = {}) {
  const workflowKey = getWorkflowKey(workflow);
  if (!workflowKey) {
    return {};
  }
  const _0x5e312a = String(workflow?.provider || "runninghubwf").trim();
  return {
    provider: _0x5e312a,
    audioWorkflowKey: workflowKey,
    audioWorkflowLabel: workflow?.label || "",
    model: workflowKey,
    ...buildAudioWorkflowProviderProfilePatch(nodeData, workflowKey),
    ...buildAudioWorkflowGenerationParamsPatch({
      nodeData: nodeData,
      workflowKey: workflowKey,
      extraParams: extraParams
    })
  };
}
export function buildAudioWorkflowDefaultSyncPatch({
  nodeData = {},
  workflow = {}
} = {}) {
  const workflowKey = getWorkflowKey(workflow);
  if (!workflowKey) {
    return {};
  }
  const _0x5608c9 = {};
  const _0x2b96b2 = String(workflow?.provider || "runninghubwf").trim();
  if (nodeData.provider !== _0x2b96b2) {
    _0x5608c9.provider = _0x2b96b2;
  }
  if (nodeData.audioWorkflowKey !== workflowKey) {
    _0x5608c9.audioWorkflowKey = workflowKey;
  }
  if (nodeData.audioWorkflowLabel !== workflow?.label) {
    _0x5608c9.audioWorkflowLabel = workflow?.label || "";
  }
  if (nodeData.model !== workflowKey) {
    _0x5608c9.model = workflowKey;
  }
  const audioWorkflowProviderProfilePatch = buildAudioWorkflowProviderProfilePatch(nodeData, workflowKey);
  if (audioWorkflowProviderProfilePatch.providerProfileId !== undefined && audioWorkflowProviderProfilePatch.providerProfileId !== nodeData.providerProfileId) {
    _0x5608c9.providerProfileId = audioWorkflowProviderProfilePatch.providerProfileId;
  }
  if (audioWorkflowProviderProfilePatch.providerProfileIdByModel !== undefined && !arePlainParamsEqual(audioWorkflowProviderProfilePatch.providerProfileIdByModel, nodeData.providerProfileIdByModel)) {
    _0x5608c9.providerProfileIdByModel = audioWorkflowProviderProfilePatch.providerProfileIdByModel;
  }
  if (audioWorkflowProviderProfilePatch.rhProviderProfileId !== undefined && audioWorkflowProviderProfilePatch.rhProviderProfileId !== nodeData.rhProviderProfileId && (audioWorkflowProviderProfilePatch.rhProviderProfileId || Object.hasOwn(nodeData, "rhProviderProfileId"))) {
    _0x5608c9.rhProviderProfileId = audioWorkflowProviderProfilePatch.rhProviderProfileId;
  }
  const audioWorkflowGenerationParamsPatch = buildAudioWorkflowGenerationParamsPatch({
    nodeData: nodeData,
    workflowKey: workflowKey,
    currentModelKey: _0x5608c9.model ? workflowKey : ""
  });
  if (!arePlainParamsEqual(audioWorkflowGenerationParamsPatch.generationParams, nodeData.generationParams) || !arePlainParamsEqual(audioWorkflowGenerationParamsPatch.generationParamsByModel, nodeData.generationParamsByModel)) {
    _0x5608c9.generationParams = audioWorkflowGenerationParamsPatch.generationParams;
    _0x5608c9.generationParamsByModel = audioWorkflowGenerationParamsPatch.generationParamsByModel;
  }
  return _0x5608c9;
}
