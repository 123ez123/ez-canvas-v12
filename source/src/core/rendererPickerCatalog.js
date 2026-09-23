import { getAIGenerationDefaultSizeByType, getNodeDefaultSize } from "../services/fileService.js";
import { getNodeCreationMenuItem } from "../modules/nodeCreationMenuCatalog.js";
import { t } from "../i18n/index.js";
function createGenerationPickerItem(_0x552c56, _0x5e0b4a, _0x494c3b) {
  const aIGenerationDefaultSizeByType = getAIGenerationDefaultSizeByType(_0x552c56);
  return {
    type: _0x552c56,
    label: t("coreUi.renderer.picker.items." + _0x5e0b4a),
    defaultLabel: t("coreUi.renderer.picker.defaults." + _0x494c3b),
    width: aIGenerationDefaultSizeByType.width,
    height: aIGenerationDefaultSizeByType.height
  };
}
export function getRendererPickerNodeTypes() {
  const nodeCreationMenuItem = getNodeCreationMenuItem("storyboard");
  const nodeDefaultSize = getNodeDefaultSize("storyboard");
  return [createGenerationPickerItem("ai-text", "aiText", "aiText"), createGenerationPickerItem("ai-image", "aiImage", "aiImage"), createGenerationPickerItem("ai-video", "aiVideo", "aiVideo"), createGenerationPickerItem("ai-audio", "aiAudio", "aiAudio"), {
    type: "storyboard",
    label: nodeCreationMenuItem?.label || "宫格图",
    defaultLabel: nodeCreationMenuItem?.defaultName || nodeCreationMenuItem?.label || "宫格图",
    width: nodeDefaultSize.width,
    height: nodeDefaultSize.height
  }];
}
