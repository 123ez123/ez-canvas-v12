import { parseStoryEpisodeSplitResult } from "../storyGenerationApi.js";
import { reviewStoryEpisodeSplitQuality as reviewStoryEpisodeSplitQuality2 } from "./storyEpisodeSplitQualityReview.js";
import { resolveStoryPromptModeClipMaxSeconds } from "../../src/domain/storyGeneration/promptModeRules.js";
import { groupStoryEpisodeRepairClips } from "./storyEpisodeRepairGrouping.js";
function normalizeText(_0x1b9a6a) {
  return String(_0x1b9a6a || "").trim();
}
export function reviewStoryEpisodeSplitQuality(_0x4b83a2 = {}) {
  const _0x1014af = {
    ...(_0x4b83a2.project?.planning || {}),
    ...(_0x4b83a2.constraints || {})
  };
  const text = normalizeText(_0x1014af.promptMode) || "seedance-2.0";
  _0x1014af.sceneMaxSeconds = resolveStoryPromptModeClipMaxSeconds(text, _0x1014af.sceneMaxSeconds);
  return reviewStoryEpisodeSplitQuality2({
    ..._0x4b83a2,
    constraints: _0x1014af,
    validateClips: ({
      episodeRef: _0xf6e2a3,
      clips: _0x59416f
    }) => groupStoryEpisodeRepairClips(parseStoryEpisodeSplitResult({
      episodeRef: _0xf6e2a3,
      clips: _0x59416f
    }, {
      episodeRef: _0xf6e2a3,
      episode: _0x4b83a2.episode,
      scriptMode: normalizeText(_0x4b83a2.project?.scriptMode),
      constraints: _0x1014af,
      assets: _0x4b83a2.assets,
      minimumShotsPerClip: 1,
      maximumShotsPerClip: 12,
      repairMissingShotFields: true,
      requireAllPlanCharacters: false,
      completeCharacterAssetUsages: false,
      clipDurationConstraints: _0x4b83a2.clipDurationConstraints,
      rejectUnsupportedClipDuration: Boolean(_0x4b83a2.clipDurationConstraints),
      promptMode: text
    }).clips, {
      promptMode: text,
      maxSeconds: _0x1014af.sceneMaxSeconds,
      assets: _0x4b83a2.assets,
      rawClips: _0x59416f
    })
  });
}
