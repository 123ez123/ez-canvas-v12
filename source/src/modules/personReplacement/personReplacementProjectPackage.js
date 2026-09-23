import { getPersonReplacementProjectTaskSummary, normalizeReplacementStudioApplicationProject, settleInterruptedReplacementStudioProjectTasks } from "./personReplacementProjectSession.js";
export const PERSON_REPLACEMENT_PROJECT_PACKAGE_PAYLOAD_VERSION = 1;
const TRANSIENT_TASK_ID_FIELDS = new Set(["requestId", "taskId", "remoteTaskId"]);
function normalizeText(_0x3c6c34) {
  return String(_0x3c6c34 ?? "").trim();
}
function cloneForPackage(_0x27ac89, {
  stripTaskIds = false
} = {}) {
  return JSON.parse(JSON.stringify(_0x27ac89, (_0x400041, _0x364e71) => {
    if (typeof _0x364e71 === "string" && _0x364e71.startsWith("blob:")) {
      return "";
    }
    if (stripTaskIds && TRANSIENT_TASK_ID_FIELDS.has(_0x400041)) {
      return "";
    }
    return _0x364e71;
  }));
}
export function canCollectPersonReplacementProject(_0x7c063b = {}) {
  return Boolean(normalizeText(_0x7c063b?.id)) && getPersonReplacementProjectTaskSummary(_0x7c063b).activeCount === 0;
}
export function createPersonReplacementProjectPackagePayload(_0x3f8bed = {}) {
  if (!normalizeText(_0x3f8bed?.id)) {
    throw new Error("人物替换项目不存在。");
  }
  if (!canCollectPersonReplacementProject(_0x3f8bed)) {
    throw new Error("项目仍有任务处理中，请完成后再收集。");
  }
  return {
    payloadVersion: PERSON_REPLACEMENT_PROJECT_PACKAGE_PAYLOAD_VERSION,
    feature: "person-replacement",
    project: cloneForPackage(normalizeReplacementStudioApplicationProject(_0x3f8bed, _0x3f8bed), {
      stripTaskIds: true
    })
  };
}
export function createImportedPersonReplacementProject(_0x26136d = {}, {
  projectId: _0x2deeab,
  now = new Date().toISOString()
} = {}) {
  if (Number(_0x26136d?.payloadVersion) !== PERSON_REPLACEMENT_PROJECT_PACKAGE_PAYLOAD_VERSION || _0x26136d?.feature !== "person-replacement" || !_0x26136d?.project) {
    throw new Error("无效的人物替换项目包内容。");
  }
  const replacementStudioApplicationProject = normalizeReplacementStudioApplicationProject(cloneForPackage(_0x26136d.project, {
    stripTaskIds: true
  }), {});
  const text = normalizeText(_0x2deeab);
  if (!text) {
    throw new Error("导入项目缺少新的项目标识。");
  }
  const text2 = normalizeText(replacementStudioApplicationProject.title) || "未命名人物替换项目";
  const replacementStudioApplicationProject2 = normalizeReplacementStudioApplicationProject({
    ...replacementStudioApplicationProject,
    id: text,
    title: text2 + " - 导入",
    archivedAt: 0,
    createdAt: now,
    updatedAt: now,
    output: {
      ...(replacementStudioApplicationProject.output || {}),
      canvasBinding: {}
    },
    workspace: {
      ...(replacementStudioApplicationProject.workspace || {}),
      view: "home",
      openProjectMenuId: "",
      pendingDeleteProjectId: ""
    }
  }, {});
  const project = settleInterruptedReplacementStudioProjectTasks(replacementStudioApplicationProject2, {
    preserveRecoverableTasks: false,
    message: "导入项目不会继续原项目中的任务，请重试。"
  }).project;
  return cloneForPackage(project, {
    stripTaskIds: true
  });
}
