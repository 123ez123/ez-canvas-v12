import { buildManifestDraftBundle } from "../../manifests/index.js";
import { RH_IMAGE_INSTANCE_FIELD } from "../../manifests/shared/runningHubImageManifestShared.js";
import { createComfyUiWorkflowComponentDrafts, compileComfyUiWorkflowComponents } from "../comfyuiWorkflow/comfyUiWorkflowImport.js";
import { buildRunningHubCustomAppExtensions } from "./rhAiAppImport.js";
export function createRunningHubWorkflowComponentDrafts(_0x55326f) {
  const _0x4556db = JSON.parse(_0x55326f);
  if (!/^\d{1,30}$/.test(String(_0x4556db.workflowId || ""))) {
    throw new Error("缺少有效的 RunningHub 工作流 ID，请先获取工作流");
  }
  if (!["runninghub", "runninghub-international"].includes(_0x4556db.providerProfileId)) {
    throw new Error("工作流缺少来源站点，请重新获取");
  }
  const comfyUiWorkflowComponentDrafts = createComfyUiWorkflowComponentDrafts(JSON.stringify(_0x4556db.workflow));
  return {
    ...comfyUiWorkflowComponentDrafts,
    parsed: {
      ...comfyUiWorkflowComponentDrafts.parsed,
      workflowId: String(_0x4556db.workflowId),
      providerProfileId: _0x4556db.providerProfileId
    }
  };
}
export function buildRunningHubWorkflowManifestBundle({
  input: _0x26b20e,
  kind = "image",
  components = [],
  displayName = "RH 工作流",
  description = "",
  promptHelpTooltip = "",
  appKey = ""
}) {
  const {
    parsed: parsed
  } = createRunningHubWorkflowComponentDrafts(_0x26b20e);
  if (!["image", "video", "audio"].includes(kind)) {
    throw new Error("不支持的工作流输出类型");
  }
  const _0x266db8 = compileComfyUiWorkflowComponents(parsed, kind, components, {
    componentSelectionMode: "manual",
    promptHelpTooltip: promptHelpTooltip
  });
  let _0x30ee00 = 2166136261;
  for (const _0x3cb9ff of JSON.stringify({
    input: _0x26b20e,
    kind: kind,
    components: components,
    displayName: displayName,
    description: description,
    promptHelpTooltip: promptHelpTooltip,
    appKey: appKey
  })) {
    _0x30ee00 = Math.imul(_0x30ee00 ^ _0x3cb9ff.charCodeAt(0), 16777619);
  }
  const _0x262894 = kind + "-" + parsed.workflowId + "-" + (_0x30ee00 >>> 0).toString(36);
  const runningHubCustomAppExtensions = buildRunningHubCustomAppExtensions(kind, "", displayName, appKey, description);
  runningHubCustomAppExtensions.rhAiApp = {
    ...runningHubCustomAppExtensions.rhAiApp,
    workflowId: parsed.workflowId,
    sourceType: "runninghub-workflow"
  };
  runningHubCustomAppExtensions.providerProfiles = [parsed.providerProfileId];
  const _0x34c6f2 = _0x266db8.mapping.inputs.map(({
    inputName: _0x2f571e,
    ..._0x49ff8c
  }) => ({
    ..._0x49ff8c,
    fieldName: _0x2f571e,
    preserveValueType: true,
    ...(["prompt", "param"].includes(_0x49ff8c.source) && typeof _0x49ff8c.defaultValue === "string" ? {
      allowEmpty: true
    } : {}),
    ...(_0x49ff8c.source.endsWith("Input") ? {
      urlField: _0x49ff8c.field
    } : {})
  }));
  return buildManifestDraftBundle({
    sourceId: "runninghub-workflow:" + _0x262894,
    modelId: "runninghub/workflow-" + _0x262894,
    executionId: "runninghub.workflow." + _0x262894 + ".v1",
    provider: "runninghubwf",
    adapterType: "workflow",
    kind: kind,
    outputType: kind,
    displayName: displayName,
    description: description,
    icon: "images/RH.png",
    vip: true,
    workflowId: parsed.workflowId,
    submitMode: "runninghub-task-create",
    queryMode: "runninghubwf-query",
    mapping: {
      nodeInfoList: _0x34c6f2,
      allowEmptyNodeInfoList: true
    },
    uiFields: [RH_IMAGE_INSTANCE_FIELD, ..._0x266db8.uiFields],
    inputSlots: _0x266db8.inputSlots,
    capabilities: _0x266db8.capabilities,
    help: _0x266db8.help,
    prompt: {
      ..._0x266db8.prompt,
      visible: _0x34c6f2.some(_0x5b3158 => _0x5b3158.source === "prompt")
    },
    instanceType: {
      field: "rhInstanceType",
      defaultValue: "default"
    },
    modelExtensions: runningHubCustomAppExtensions,
    result: {
      outputType: kind,
      taskIdPath: "data.taskId",
      paths: ["data[].fileUrl"]
    }
  });
}
