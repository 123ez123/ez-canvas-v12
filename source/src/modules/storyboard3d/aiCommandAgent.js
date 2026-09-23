import { generateText } from "../../../api/aiTextApi.js";
import { DIRECTOR_AI_TOOLS, normalizeDirectorAIArgs } from "./directorAICommands.js";
import { STORYBOARD_3D_AI_ASSET_CANDIDATE_LIMIT, selectRelevantStoryboard3DAssets } from "./assetCatalogSelection.js";
import { describeStoryboard3DAssetSpatialMetadata, resolveStoryboard3DAssetSpatialMetadata } from "./spatialLayout.js";
export const STORYBOARD_3D_AI_COMMAND_TOOLS = Object.freeze([...DIRECTOR_AI_TOOLS, "createScene", "getSceneLayout", "addProp", "addCharacter", "addLight", "updateObject", "deleteObject", "setCharacterAction", "setHandPose", "adjustCamera", "checkComposition", "addShot", "updateShot", "listShots"]);
const TOOL_SET = new Set(STORYBOARD_3D_AI_COMMAND_TOOLS);
const READ_ONLY_TOOL_SET = new Set(["getSceneLayout", "checkComposition", "listShots"]);
export const STORYBOARD_3D_AI_COMMAND_SYSTEM_PROMPT = ["你是 3D 场景预演编辑 Agent。", "只能返回受控 JSON 命令，不得返回 JavaScript、HTML、Markdown 或解释文字。", "只能使用 outputSchema 中列出的 tool。", "引用已有对象时必须使用上下文里真实存在的 sceneId、objectId、shotId。", "availableAssets.rows 每行按 availableAssets.columns 排列；添加道具时，assetId 必须逐字使用第一列的真实 id。", "不要搜索、猜测或编造资产 ID；availableAssets 已经是完整可用清单。", "position、rotation、scale、target 都是长度为 3 的有限数字数组，rotation 使用弧度。", "availableAssets 的 spatial 列描述资产尺寸、锚点和语义角色；摆放时必须据此避免悬空、穿插或错误高度。", "不要直接操作 Three.js；所有修改必须表示为命令。", "同一次用户请求的全部修改使用同一个 transactionId，失败时由执行器整体回滚。"].join("\n");
function normalizeText(_0x11cb9d) {
  return String(_0x11cb9d || "").trim();
}
function resultText(_0x14e198) {
  if (typeof _0x14e198 === "string") {
    return _0x14e198;
  }
  return _0x14e198?.text || _0x14e198?.outputText || _0x14e198?.content || "";
}
function finiteNumber(_0x5f4fb, _0x6737a0, {
  min = -100000,
  max = 100000
} = {}) {
  const _0x4ea6a0 = Number(_0x5f4fb);
  if (!Number.isFinite(_0x4ea6a0) || _0x4ea6a0 < min || _0x4ea6a0 > max) {
    throw new TypeError(_0x6737a0 + " must be a finite number between " + min + " and " + max + ".");
  }
  return _0x4ea6a0;
}
function vector3(_0x46e39d, _0xf67a36, _0x383d6f = null) {
  if (_0x46e39d == null && _0x383d6f) {
    return [..._0x383d6f];
  }
  if (!Array.isArray(_0x46e39d) || _0x46e39d.length !== 3) {
    throw new TypeError(_0xf67a36 + " must contain exactly three numbers.");
  }
  return _0x46e39d.map((_0x481754, _0x39ee07) => finiteNumber(_0x481754, _0xf67a36 + "[" + _0x39ee07 + "]"));
}
function requiredId(_0x29956c, _0x593672) {
  const text = normalizeText(_0x29956c);
  if (!text) {
    throw new TypeError(_0x593672 + " is required.");
  }
  return text;
}
function optionalText(_0x55bcd9, _0x1ed160 = 500) {
  return normalizeText(_0x55bcd9).slice(0, _0x1ed160);
}
function normalizeTransformArgs(_0x48d050, {
  partial = false
} = {}) {
  const _0x3bfd54 = {};
  if (!partial || _0x48d050.position != null) {
    _0x3bfd54.position = vector3(_0x48d050.position, "args.position", [0, 0, 0]);
  }
  if (!partial || _0x48d050.rotation != null) {
    _0x3bfd54.rotation = vector3(_0x48d050.rotation, "args.rotation", [0, 0, 0]);
  }
  if (!partial || _0x48d050.scale != null) {
    _0x3bfd54.scale = vector3(_0x48d050.scale, "args.scale", [1, 1, 1]).map((_0x8f38c4, _0x381865) => finiteNumber(_0x8f38c4, "args.scale[" + _0x381865 + "]", {
      min: 0.001,
      max: 1000
    }));
  }
  return _0x3bfd54;
}
function normalizeCommandArgs(_0x5dfd2e, _0x383546 = {}) {
  const _0x2616ce = _0x383546 && typeof _0x383546 === "object" && !Array.isArray(_0x383546) ? _0x383546 : {};
  const directorAIArgs = normalizeDirectorAIArgs(_0x5dfd2e, _0x2616ce, {
    requiredId: requiredId,
    vector3: vector3,
    finiteNumber: finiteNumber
  });
  if (directorAIArgs) {
    return directorAIArgs;
  }
  switch (_0x5dfd2e) {
    case "createScene":
      return {
        name: optionalText(_0x2616ce.name, 120) || "新场景"
      };
    case "getSceneLayout":
    case "listShots":
    case "checkComposition":
      return {};
    case "addProp":
      return {
        assetId: requiredId(_0x2616ce.assetId, "args.assetId"),
        name: optionalText(_0x2616ce.name, 120),
        ...normalizeTransformArgs(_0x2616ce)
      };
    case "addCharacter":
      return {
        assetId: requiredId(_0x2616ce.assetId, "args.assetId"),
        name: optionalText(_0x2616ce.name, 120),
        bodyPreset: optionalText(_0x2616ce.bodyPreset, 80),
        actionId: optionalText(_0x2616ce.actionId, 120),
        ...normalizeTransformArgs(_0x2616ce)
      };
    case "addLight":
      return {
        lightType: ["directional", "point", "spot", "ambient"].includes(_0x2616ce.lightType) ? _0x2616ce.lightType : "directional",
        intensity: finiteNumber(_0x2616ce.intensity ?? 1, "args.intensity", {
          min: 0,
          max: 100
        }),
        color: optionalText(_0x2616ce.color, 32),
        position: vector3(_0x2616ce.position, "args.position", [3, 5, 3]),
        target: vector3(_0x2616ce.target, "args.target", [0, 0, 0])
      };
    case "updateObject":
      return {
        objectId: requiredId(_0x2616ce.objectId, "args.objectId"),
        name: optionalText(_0x2616ce.name, 120),
        visible: typeof _0x2616ce.visible === "boolean" ? _0x2616ce.visible : undefined,
        locked: typeof _0x2616ce.locked === "boolean" ? _0x2616ce.locked : undefined,
        ...normalizeTransformArgs(_0x2616ce, {
          partial: true
        })
      };
    case "deleteObject":
      return {
        objectId: requiredId(_0x2616ce.objectId, "args.objectId")
      };
    case "setCharacterAction":
      return {
        objectId: requiredId(_0x2616ce.objectId, "args.objectId"),
        actionId: requiredId(_0x2616ce.actionId, "args.actionId")
      };
    case "setHandPose":
      return {
        objectId: requiredId(_0x2616ce.objectId, "args.objectId"),
        hand: _0x2616ce.hand === "right" ? "right" : "left",
        poseId: requiredId(_0x2616ce.poseId, "args.poseId")
      };
    case "adjustCamera":
      return {
        position: vector3(_0x2616ce.position, "args.position", [0, 1.6, 5]),
        target: vector3(_0x2616ce.target, "args.target", [0, 1, 0]),
        focalLength: finiteNumber(_0x2616ce.focalLength ?? 50, "args.focalLength", {
          min: 8,
          max: 300
        })
      };
    case "addShot":
      return {
        name: optionalText(_0x2616ce.name, 120) || "新镜头",
        description: optionalText(_0x2616ce.description, 1000)
      };
    case "updateShot":
      return {
        shotId: requiredId(_0x2616ce.shotId, "args.shotId"),
        name: optionalText(_0x2616ce.name, 120),
        description: optionalText(_0x2616ce.description, 1000),
        focalLength: _0x2616ce.focalLength == null ? undefined : finiteNumber(_0x2616ce.focalLength, "args.focalLength", {
          min: 8,
          max: 300
        })
      };
    default:
      throw new TypeError("Unsupported storyboard AI tool: " + _0x5dfd2e);
  }
}
export function validateStoryboard3DAICommandPlan(_0x5d236d, {
  sceneIds = [],
  maximumCommands = 50
} = {}) {
  if (!_0x5d236d || typeof _0x5d236d !== "object" || Array.isArray(_0x5d236d)) {
    throw new TypeError("AI command plan must be an object.");
  }
  const _0x52daa7 = requiredId(_0x5d236d.transactionId, "transactionId");
  const _0x48ab6c = Array.isArray(_0x5d236d.commands) ? _0x5d236d.commands : [];
  if (_0x48ab6c.length === 0 || _0x48ab6c.length > maximumCommands) {
    throw new RangeError("commands must contain between 1 and " + maximumCommands + " items.");
  }
  const set = new Set(sceneIds.map(normalizeText).filter(Boolean));
  const _0x1bbf48 = _0x48ab6c.map((_0x22285f, _0x1a1772) => {
    if (!_0x22285f || typeof _0x22285f !== "object" || Array.isArray(_0x22285f)) {
      throw new TypeError("commands[" + _0x1a1772 + "] must be an object.");
    }
    const text = normalizeText(_0x22285f.tool);
    if (!TOOL_SET.has(text)) {
      throw new TypeError("commands[" + _0x1a1772 + "].tool is not allowed.");
    }
    const text2 = normalizeText(_0x22285f.sceneId);
    if (text !== "createScene") {
      if (!text2) {
        throw new TypeError("commands[" + _0x1a1772 + "].sceneId is required.");
      }
      if (set.size > 0 && !set.has(text2)) {
        throw new TypeError("commands[" + _0x1a1772 + "].sceneId does not exist.");
      }
    }
    return {
      commandId: normalizeText(_0x22285f.commandId) || _0x52daa7 + ":" + (_0x1a1772 + 1),
      transactionId: _0x52daa7,
      tool: text,
      sceneId: text2,
      source: "ai",
      args: normalizeCommandArgs(text, _0x22285f.args)
    };
  });
  return {
    transactionId: _0x52daa7,
    summary: optionalText(_0x5d236d.summary, 1000),
    commands: _0x1bbf48,
    readOnly: _0x1bbf48.every(_0x38f210 => READ_ONLY_TOOL_SET.has(_0x38f210.tool))
  };
}
function buildProjectContext(_0x3fb574, _0x313323 = []) {
  const _0x286bb7 = Array.isArray(_0x3fb574?.scenes) ? _0x3fb574.scenes : [];
  const map = new Map((Array.isArray(_0x313323) ? _0x313323 : []).filter(_0x558df2 => _0x558df2?.id).map(_0x14b860 => [_0x14b860.id, _0x14b860]));
  return {
    projectId: normalizeText(_0x3fb574?.id),
    projectName: normalizeText(_0x3fb574?.name),
    activeSceneId: normalizeText(_0x3fb574?.activeSceneId),
    scenes: _0x286bb7.map(_0x37a480 => ({
      sceneId: normalizeText(_0x37a480?.id),
      name: normalizeText(_0x37a480?.name),
      objects: (Array.isArray(_0x37a480?.objects) ? _0x37a480.objects : []).map(_0x57c9dc => ({
        objectId: normalizeText(_0x57c9dc?.id),
        type: normalizeText(_0x57c9dc?.type),
        name: normalizeText(_0x57c9dc?.name),
        assetId: normalizeText(_0x57c9dc?.assetId),
        bodyPresetId: normalizeText(_0x57c9dc?.bodyPresetId),
        spatial: resolveStoryboard3DAssetSpatialMetadata(_0x57c9dc?.type === "character" ? {
          id: _0x57c9dc?.bodyPresetId,
          category: "character"
        } : map.get(_0x57c9dc?.assetId)),
        transform: _0x57c9dc?.transform
      })),
      shots: (Array.isArray(_0x37a480?.shots) ? _0x37a480.shots : []).map(_0x1a5104 => ({
        shotId: normalizeText(_0x1a5104?.id),
        name: normalizeText(_0x1a5104?.name),
        description: normalizeText(_0x1a5104?.description),
        camera: _0x1a5104?.camera
      }))
    }))
  };
}
function buildAvailableAssetContext(_0x4be101 = []) {
  const _0x9c874a = (Array.isArray(_0x4be101) ? _0x4be101 : []).filter(_0xaa2b32 => ["builtin", "pack"].includes(_0xaa2b32?.source?.kind)).map(_0x167253 => [normalizeText(_0x167253?.id), normalizeText(_0x167253?.name).slice(0, 80), normalizeText(_0x167253?.category).slice(0, 80), (Array.isArray(_0x167253?.tags) ? _0x167253.tags : []).map(normalizeText).filter(Boolean).slice(0, 4).map(_0xeb47c6 => _0xeb47c6.slice(0, 80)).join(","), describeStoryboard3DAssetSpatialMetadata(_0x167253)]).filter(_0x3bd1ed => _0x3bd1ed[0]);
  return {
    columns: ["id", "name", "category", "tags", "spatial"],
    rows: _0x9c874a
  };
}
export function buildStoryboard3DAICommandPrompt({
  instruction: _0x2c254f,
  project: _0x190b36,
  assets = []
} = {}) {
  const _0x218193 = normalizeText(_0x2c254f).slice(0, 5000);
  if (!_0x218193) {
    throw new Error("请输入要执行的 3D 场景指令。");
  }
  const _0x5286ea = (Array.isArray(assets) ? assets : []).filter(_0x3e2a38 => ["builtin", "pack"].includes(_0x3e2a38?.source?.kind));
  return JSON.stringify({
    task: "plan_storyboard_3d_commands",
    instruction: _0x218193,
    context: buildProjectContext(_0x190b36, _0x5286ea),
    availableAssets: buildAvailableAssetContext(selectRelevantStoryboard3DAssets(_0x5286ea, _0x218193, {
      limit: STORYBOARD_3D_AI_ASSET_CANDIDATE_LIMIT
    })),
    allowedTools: STORYBOARD_3D_AI_COMMAND_TOOLS,
    directorTools: {
      setCameraPath: "shotId, points:[[x,y,z],...], start, duration, smooth",
      setObjectPath: "shotId, objectId, points, start, duration, smooth",
      setCameraMotion: "shotId, preset:orbit/arc/push/pull/crane/slide/spiral, start, duration, amount",
      setCameraFollow: "shotId, mode:relative/path/fixed, followObjectId, lookAtObjectId, followOffset, lookAtOffset, start, duration",
      addActionClip: "shotId, objectId, actionId, start, duration, speed"
    },
    outputSchema: {
      transactionId: "非空字符串",
      summary: "执行摘要",
      commands: [{
        commandId: "可选；事务内唯一",
        tool: "allowedTools 中的一项",
        sceneId: "真实场景 ID；仅 createScene 可为空",
        args: "与 tool 对应的参数对象"
      }]
    }
  });
}
function parseCommandPlanResult(_0x384fce) {
  const text = normalizeText(resultText(_0x384fce));
  if (!text) {
    throw new Error("3D Agent 未返回命令计划。");
  }
  try {
    return JSON.parse(text);
  } catch {
    throw new Error("3D Agent 未返回有效的严格 JSON。");
  }
}
export async function generateStoryboard3DAICommandPlan({
  instruction: _0x58e7a6,
  project: _0xa6cb2a,
  model: _0xbd125b,
  provider: _0x1d1a5e,
  request = generateText,
  assetLibrary: _0x2ad94b,
  onProgress: _0x4fdcca
} = {}) {
  const _0x4a7062 = requiredId(_0xbd125b, "model");
  const _0x151263 = requiredId(_0x1d1a5e, "provider");
  const storyboard3DAICommandPrompt = buildStoryboard3DAICommandPrompt({
    instruction: _0x58e7a6,
    project: _0xa6cb2a,
    assets: _0x2ad94b?.list?.({
      limit: 1600
    }) || []
  });
  const _0x10baa0 = (_0xa6cb2a?.scenes || []).map(_0x4b474c => _0x4b474c?.id).filter(Boolean);
  const _0x4424d4 = {
    model: _0x4a7062,
    provider: _0x151263,
    prompt: storyboard3DAICommandPrompt,
    systemPrompt: STORYBOARD_3D_AI_COMMAND_SYSTEM_PROMPT,
    temperature: 0.15,
    timeoutMs: 240000
  };
  _0x4fdcca?.({
    stage: "planning",
    message: "正在规划受控场景命令"
  });
  const _0x38a8f7 = await request(_0x4424d4);
  try {
    return validateStoryboard3DAICommandPlan(parseCommandPlanResult(_0x38a8f7), {
      sceneIds: _0x10baa0
    });
  } catch (error_5609f8) {
    _0x4fdcca?.({
      stage: "repairing",
      message: "正在校正命令参数"
    });
    const _0x441b76 = await request({
      ..._0x4424d4,
      prompt: JSON.stringify({
        originalTask: JSON.parse(storyboard3DAICommandPrompt),
        rejectionReason: error_5609f8?.message || String(error_5609f8),
        instruction: "重新执行原任务，只返回符合 outputSchema 的严格 JSON。"
      }),
      temperature: 0.05
    });
    return validateStoryboard3DAICommandPlan(parseCommandPlanResult(_0x441b76), {
      sceneIds: _0x10baa0
    });
  }
}
export async function executeStoryboard3DAICommandPlan(_0x2fbdf6, {
  executeTransaction: _0x34d5ec
} = {}) {
  if (typeof _0x34d5ec !== "function") {
    throw new TypeError("executeTransaction must be provided.");
  }
  const _0x3f5983 = validateStoryboard3DAICommandPlan(_0x2fbdf6);
  const _0x3d3530 = await _0x34d5ec(_0x3f5983.commands, {
    transactionId: _0x3f5983.transactionId,
    source: "ai"
  });
  return {
    ..._0x3f5983,
    execution: _0x3d3530
  };
}
