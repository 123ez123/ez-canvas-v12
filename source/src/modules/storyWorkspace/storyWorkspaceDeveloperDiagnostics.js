import { logDeveloperDiagnosticEvent } from "../../services/diagnosticsService.js";
const STORY_EPISODE_SPLIT_REQUEST_DIAGNOSTIC_PREFIX = "[storyWorkspace][episode-split-request]";
function normalizeText(_0x9e7af0) {
  return String(_0x9e7af0 || "").trim();
}
export function createStoryEpisodeSplitDeveloperDiagnostics(_0x167a5f) {
  const console = _0x167a5f?.console;
  return {
    info(_0x32872e, _0x57510a = {}) {
      console?.info?.(_0x32872e, _0x57510a);
      if (_0x32872e !== STORY_EPISODE_SPLIT_REQUEST_DIAGNOSTIC_PREFIX) {
        return null;
      }
      const text = normalizeText(_0x57510a?.status) || "started";
      return logDeveloperDiagnosticEvent({
        type: "story.episode_split_request.dev",
        level: text === "failed" ? "error" : "info",
        source: "storyWorkspace",
        message: "Experimental episode split API request " + text,
        context: _0x57510a
      }, {
        windowObject: _0x167a5f
      });
    }
  };
}
export function createStoryAssetExtractionDeveloperDiagnostics(_0x1ba263) {
  const console = _0x1ba263?.console;
  return {
    info(_0x2d631a, _0x2ccc91 = {}) {
      console?.info?.(_0x2d631a, _0x2ccc91);
      const text = normalizeText(_0x2ccc91?.status) || "started";
      return logDeveloperDiagnosticEvent({
        type: "story.asset_extraction.dev",
        level: text === "failed" || text === "fallback" ? "error" : "info",
        source: "storyWorkspace",
        message: "Experimental asset extraction " + text,
        context: {
          label: normalizeText(_0x2d631a),
          ..._0x2ccc91
        }
      }, {
        windowObject: _0x1ba263
      });
    }
  };
}
