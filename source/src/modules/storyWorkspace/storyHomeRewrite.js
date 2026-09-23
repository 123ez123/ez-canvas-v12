function normalizeText(_0x268933) {
  return String(_0x268933 ?? "").trim();
}
export const STORY_HOME_REWRITE_SOURCE_HINT = "参考剧本会原样保留；AI 将按要求生成新的故事蓝图与世界观。";
export function hasStoryHomeReferenceScript(_0x3f3682 = {}) {
  return Boolean(normalizeText(_0x3f3682.scriptFileName) && normalizeText(_0x3f3682.scriptText));
}
export function canStartStoryHomeGeneration(_0x22fca5 = {}) {
  if (_0x22fca5.homeTab === "collaborate") {
    return false;
  }
  if (_0x22fca5.homeTab === "replication") {
    return Boolean(_0x22fca5.replicationSourceFiles?.length);
  }
  if (_0x22fca5.isParsingDocument) {
    return false;
  }
  if (_0x22fca5.homeTab === "upload") {
    return Boolean(normalizeText(_0x22fca5.scriptFileName));
  }
  const _0x42ed00 = Boolean(normalizeText(_0x22fca5.scriptFileName));
  return Boolean(normalizeText(_0x22fca5.idea)) && (!_0x42ed00 || hasStoryHomeReferenceScript(_0x22fca5));
}
export function resolveStoryHomeGenerationMode(_0x74b8e2 = {}) {
  if (_0x74b8e2.homeTab === "generate" && hasStoryHomeReferenceScript(_0x74b8e2)) {
    return "rewrite";
  } else {
    return _0x74b8e2.homeTab;
  }
}
export function clearStoryHomeReferenceScript(_0x30e2da = {}) {
  _0x30e2da.scriptFileName = "";
  _0x30e2da.scriptText = "";
  _0x30e2da.scriptCharacterCount = null;
  if (_0x30e2da.hasCreatedProject !== true && _0x30e2da.data?.project) {
    _0x30e2da.data.project.sourceDocument = null;
  }
}
export function getStoryHomeSummaryTaskCopy(_0x5af706 = "generate") {
  if (_0x5af706 === "rewrite") {
    return {
      label: "改写剧本蓝图",
      message: "正在根据参考剧本和改写要求生成故事蓝图",
      status: "正在根据参考剧本和改写要求生成故事蓝图..."
    };
  }
  return {
    label: "生成剧本摘要",
    message: "正在根据原始创意生成剧本摘要",
    status: "正在根据原始创意生成剧本摘要..."
  };
}
function getStoryHomeDocumentDropZone(_0x4d5c84) {
  return _0x4d5c84?.closest?.("[data-story-rewrite-drop], [data-story-script-drop]") || null;
}
export function handleStoryHomeDocumentDragOver(event) {
  const storyHomeDocumentDropZone = getStoryHomeDocumentDropZone(event?.target);
  if (!storyHomeDocumentDropZone) {
    return false;
  }
  event.preventDefault?.();
  event.stopPropagation?.();
  if (event.dataTransfer) {
    event.dataTransfer.dropEffect = "copy";
  }
  storyHomeDocumentDropZone.classList?.add?.("is-dragover");
  return true;
}
export function handleStoryHomeDocumentDragLeave(_0x53675e) {
  const storyHomeDocumentDropZone = getStoryHomeDocumentDropZone(_0x53675e?.target);
  if (!storyHomeDocumentDropZone || storyHomeDocumentDropZone.contains?.(_0x53675e.relatedTarget)) {
    return false;
  }
  storyHomeDocumentDropZone.classList?.remove?.("is-dragover");
  return true;
}
export async function handleStoryHomeDocumentDrop(event, _0x71c0e8) {
  const storyHomeDocumentDropZone = getStoryHomeDocumentDropZone(event?.target);
  if (!storyHomeDocumentDropZone) {
    return false;
  }
  event.preventDefault?.();
  event.stopPropagation?.();
  storyHomeDocumentDropZone.classList?.remove?.("is-dragover");
  const _0x50be26 = event.dataTransfer?.files?.[0];
  if (_0x50be26 && typeof _0x71c0e8 === "function") {
    await _0x71c0e8(_0x50be26);
  }
  return true;
}
