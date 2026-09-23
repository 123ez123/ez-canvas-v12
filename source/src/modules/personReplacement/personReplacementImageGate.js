import { isPersonReplacementSceneOnlyPromptPackage } from "./personReplacementPromptCompiler.js";
import { getPersonReplacementDuplicateRoleLabels } from "./personReplacementSourceIdentity.js";
import { PERSON_REPLACEMENT_PROMPT_MODE_MANUAL, PERSON_REPLACEMENT_PROMPT_MODE_TEST, isPersonReplacementTestModeAvailable } from "./personReplacementPromptMode.js";
import { getModelManifest } from "../../manifests/index.js";
import { getTargetInputPolicy } from "../modelInputPolicy.js";
import { PERSON_REPLACEMENT_DEFAULT_IMAGE_MODEL_ID } from "./personReplacementProject.js";
import { getPersonReplacementPromptReferenceReviewMessage } from "./personReplacementPromptReferenceReview.js";
import { localPathToUrl } from "../../utils/localMediaPath.js";
export function buildPersonReplacementImageGate({
  project = {},
  shot = {},
  promptPackage = {},
  inputUrls = null,
  modelId = "",
  recovering = false
} = {}) {
  promptPackage ||= {};
  const replacementImageModelId = modelId || project.settings?.replacementImageModelId || PERSON_REPLACEMENT_DEFAULT_IMAGE_MODEL_ID;
  const modelManifest = getModelManifest(replacementImageModelId);
  const _0x4a1cfe = Number(getTargetInputPolicy({
    type: "ai-image",
    model: replacementImageModelId,
    provider: project.settings?.replacementImageProvider,
    generationParams: project.settings?.replacementImageGenerationParams
  }).maxByKind?.image);
  const _0xa74745 = promptPackage.referenceImages?.find(_0x4ad876 => _0x4ad876.role === "source-keyframe");
  const annotatedSource = promptPackage.annotatedSource && !_0xa74745?.originalRef && promptPackage.referenceImages.some(_0x2a6f00 => _0x2a6f00.role !== "source-keyframe" && (localPathToUrl(_0x2a6f00.ref) || _0x2a6f00.ref) === (localPathToUrl(_0xa74745?.ref) || _0xa74745?.ref));
  const set_432f08 = new Set((inputUrls || promptPackage.referenceImages?.map(_0x3e34b7 => _0x3e34b7.ref) || []).map(_0x28a69c => String(_0x28a69c || "").trim()).filter(Boolean)).size + (annotatedSource ? 1 : 0);
  const _0x27d91e = modelManifest?.extensions?.inputValidation?.rejectImageOverflow === true;
  const isFinite = _0x27d91e && Number.isFinite(_0x4a1cfe) && set_432f08 > _0x4a1cfe;
  const _0x36d8a6 = promptPackage.promptMode === PERSON_REPLACEMENT_PROMPT_MODE_MANUAL;
  const set = new Set(promptPackage.activePersonIds || []);
  const _0x4f6651 = _0x36d8a6 ? [] : getPersonReplacementDuplicateRoleLabels({
    ...shot,
    people: (shot.people || []).filter(_0x1f9be1 => set.has(_0x1f9be1.id))
  }, project);
  const _0x48ad5c = promptPackage.referenceImages?.some(_0x126971 => _0x126971.role === "source-keyframe");
  const isPersonReplacementSceneOnlyPromptPackage2 = !_0x36d8a6 && isPersonReplacementSceneOnlyPromptPackage(promptPackage);
  const personReplacementPromptReferenceReviewMessage = getPersonReplacementPromptReferenceReviewMessage(shot, promptPackage);
  const {
    mappedPersonIds = [],
    missingLocatorPersonIds = [],
    unmappedPersonIds = [],
    unresolvedOrientationPersonIds = [],
    overflowPersonIds = []
  } = promptPackage;
  const _0x3dc05e = [...(promptPackage.promptMode === PERSON_REPLACEMENT_PROMPT_MODE_TEST && !recovering && !isPersonReplacementTestModeAvailable() ? ["developer-mode"] : []), ...(personReplacementPromptReferenceReviewMessage ? ["reference-review"] : []), ...(!_0x48ad5c ? ["missing-source"] : []), ...(isFinite ? ["image-limit"] : []), ...(!_0x36d8a6 && !isPersonReplacementSceneOnlyPromptPackage2 ? [...(!set.size || missingLocatorPersonIds.length === set.size ? ["missing-person-box"] : []), ...(_0x4f6651.length ? ["duplicate-role"] : []), ...(overflowPersonIds.length ? ["person-limit"] : []), ...(missingLocatorPersonIds.length ? ["missing-locator"] : []), ...(unresolvedOrientationPersonIds.length ? ["missing-orientation"] : []), ...(unmappedPersonIds.length ? ["missing-mapping"] : [])] : [])];
  const _0x1df089 = {
    "developer-mode": "测试模式仅限开发者，请开启开发者模式或切回其他替换模式。",
    "reference-review": personReplacementPromptReferenceReviewMessage,
    "image-limit": (modelManifest?.displayName || "所选模型") + " 最多支持 " + _0x4a1cfe + " 张输入图片，当前共 " + set_432f08 + " 张（包含原图、人物/场景参考图、定位图及 @ 引用），请减少图片后再生成。",
    "missing-source": "请先选择待修改的原图。",
    "duplicate-role": "同一镜头内角色不能重复：" + _0x4f6651.join("、") + "。请修改红色框中的角色名。",
    "person-limit": "单次最多替换 8 个目标人物。",
    "missing-locator": "存在缺少定位框的人物，请切换关键帧或手动补框后再生成。",
    "missing-orientation": "还有 " + unresolvedOrientationPersonIds.length + " 个人物未确认朝向，请先选择朝向。",
    "missing-mapping": "还有 " + unmappedPersonIds.length + " 个人物框未绑定可用的目标形象。",
    "missing-person-box": "请先把至少一个素材形象拖到首帧人物框。"
  };
  return {
    eligible: _0x3dc05e.length === 0,
    manual: _0x36d8a6,
    sceneOnly: isPersonReplacementSceneOnlyPromptPackage2,
    enforceImageLimit: _0x27d91e,
    mappingComplete: !_0x36d8a6 && mappedPersonIds.length > 0 && _0x3dc05e.length === 0,
    blockers: _0x3dc05e,
    message: _0x1df089[_0x3dc05e[0]] || "",
    duplicateRoleLabels: _0x4f6651,
    mappedPersonIds: mappedPersonIds,
    missingLocatorPersonIds: missingLocatorPersonIds,
    unmappedPersonIds: unmappedPersonIds,
    unresolvedOrientationPersonIds: unresolvedOrientationPersonIds,
    overflowPersonIds: overflowPersonIds
  };
}
