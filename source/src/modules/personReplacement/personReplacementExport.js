import { saveMediaDownload, saveMediaFilesDownload } from "../../services/downloadSaveService.js";
import { localPathToUrl, normalizeLocalPath } from "../../utils/localMediaPath.js";
export const PERSON_REPLACEMENT_EXPORT_MODES = Object.freeze({
  FINAL_VIDEO: "final-video",
  CURRENT_CLIP: "current-clip",
  ALL_REPLACEMENT_CLIPS: "all-replacement-clips",
  ALL_CLIPS_AND_IMAGES: "all-clips-and-images"
});
function normalizeText(_0x2f817a) {
  return String(_0x2f817a || "").trim();
}
function normalizeMode(_0x5ca83c) {
  const text = normalizeText(_0x5ca83c);
  if (Object.values(PERSON_REPLACEMENT_EXPORT_MODES).includes(text)) {
    return text;
  }
  return PERSON_REPLACEMENT_EXPORT_MODES.CURRENT_CLIP;
}
function formatSequence(_0x2fad7f) {
  return String(_0x2fad7f + 1).padStart(2, "0");
}
function resolveMediaExtension(_0x206d98, _0x185742) {
  const _0x43ec1e = normalizeText(_0x206d98).replace(/[?#].*$/, "").match(/\.([a-z0-9]{2,10})$/i);
  return normalizeText(_0x43ec1e?.[1]).toLowerCase() || _0x185742;
}
function buildMediaFile({
  ref: _0x5cae7b,
  kind: _0x504086,
  filename: _0xcadb51
}) {
  const text = normalizeText(_0x5cae7b);
  if (!text) {
    return null;
  }
  const localPath = normalizeLocalPath(text);
  return {
    kind: _0x504086,
    localPath: localPath,
    url: localPathToUrl(localPath) || text,
    filename: _0xcadb51
  };
}
function buildReplacementVideoFile(_0x3e00a9, _0x4446ab) {
  const text = normalizeText(_0x3e00a9?.resultVideoRef);
  if (!text) {
    return null;
  }
  return buildMediaFile({
    ref: text,
    kind: "video",
    filename: "镜头片段" + formatSequence(_0x4446ab) + "-替换视频." + resolveMediaExtension(text, "mp4")
  });
}
function buildReplacementImageFile(_0x2189aa, _0xd222ee) {
  const text = normalizeText(_0x2189aa?.replacementImageRef);
  if (!text) {
    return null;
  }
  return buildMediaFile({
    ref: text,
    kind: "image",
    filename: "镜头片段" + formatSequence(_0xd222ee) + "-替换图." + resolveMediaExtension(text, "png")
  });
}
function buildReplacementAudioFile(_0x2434af) {
  const text = normalizeText(_0x2434af?.audio?.replacementAudioRef);
  if (!text) {
    return null;
  }
  return buildMediaFile({
    ref: text,
    kind: "audio",
    filename: "替换音频." + resolveMediaExtension(text, "wav")
  });
}
function buildFinalVideoFile(_0x41de15) {
  const text = normalizeText(_0x41de15?.output?.finalVideoRef);
  if (!text) {
    return null;
  }
  return buildMediaFile({
    ref: text,
    kind: "video",
    filename: "完整视频." + resolveMediaExtension(text, "mp4")
  });
}
function createSkippedEntry(_0x4d0ede, _0x4f1a21, _0x4dc95a) {
  return {
    shotId: normalizeText(_0x4d0ede?.id),
    shotName: "镜头片段" + formatSequence(_0x4f1a21),
    kind: _0x4dc95a
  };
}
export function buildPersonReplacementExportPlan({
  project = {},
  mode = PERSON_REPLACEMENT_EXPORT_MODES.CURRENT_CLIP
} = {}) {
  const mode2 = normalizeMode(mode);
  const _0x388b96 = Array.isArray(project.shots) ? project.shots : [];
  const _0x424b4c = [];
  const _0x1aab7d = [];
  if (mode2 === PERSON_REPLACEMENT_EXPORT_MODES.FINAL_VIDEO) {
    const finalVideoFile = buildFinalVideoFile(project);
    if (!finalVideoFile) {
      throw new Error("完整视频尚未封装，请先完成视频与音轨合成。");
    }
    _0x424b4c.push(finalVideoFile);
  } else if (mode2 === PERSON_REPLACEMENT_EXPORT_MODES.CURRENT_CLIP) {
    const text = normalizeText(project.workspace?.selectedShotId);
    const index = _0x388b96.findIndex(_0x35e838 => normalizeText(_0x35e838?.id) === text);
    if (index < 0) {
      throw new Error("请先选择要导出的镜头片段。");
    }
    const replacementVideoFile = buildReplacementVideoFile(_0x388b96[index], index);
    if (!replacementVideoFile) {
      throw new Error("当前片段还没有可导出的替换视频。");
    }
    _0x424b4c.push(replacementVideoFile);
  } else {
    _0x388b96.forEach((_0x569ba4, _0x193b96) => {
      const replacementVideoFile = buildReplacementVideoFile(_0x569ba4, _0x193b96);
      if (replacementVideoFile) {
        _0x424b4c.push(replacementVideoFile);
      } else {
        _0x1aab7d.push(createSkippedEntry(_0x569ba4, _0x193b96, "video"));
      }
      if (mode2 === PERSON_REPLACEMENT_EXPORT_MODES.ALL_CLIPS_AND_IMAGES) {
        const replacementImageFile = buildReplacementImageFile(_0x569ba4, _0x193b96);
        if (replacementImageFile) {
          _0x424b4c.push(replacementImageFile);
        } else {
          _0x1aab7d.push(createSkippedEntry(_0x569ba4, _0x193b96, "image"));
        }
      }
    });
    const replacementAudioFile = buildReplacementAudioFile(project);
    if (replacementAudioFile) {
      _0x424b4c.push(replacementAudioFile);
    }
    if (!_0x424b4c.length) {
      throw new Error(mode2 === PERSON_REPLACEMENT_EXPORT_MODES.ALL_CLIPS_AND_IMAGES ? "当前项目还没有可导出的替换片段、音频或替换图。" : "当前项目还没有可导出的替换片段或音频。");
    }
  }
  const _0x24fd77 = mode2 === PERSON_REPLACEMENT_EXPORT_MODES.FINAL_VIDEO ? "导出完整视频" : mode2 === PERSON_REPLACEMENT_EXPORT_MODES.CURRENT_CLIP ? "导出当前片段" : mode2 === PERSON_REPLACEMENT_EXPORT_MODES.ALL_REPLACEMENT_CLIPS ? "导出所有替换片段/音频" : "导出所有替换结果";
  return {
    mode: mode2,
    title: _0x24fd77,
    files: _0x424b4c,
    skipped: _0x1aab7d
  };
}
export async function exportPersonReplacementMedia({
  project = {},
  mode = PERSON_REPLACEMENT_EXPORT_MODES.CURRENT_CLIP,
  saveMedia = saveMediaDownload,
  saveMediaFiles = saveMediaFilesDownload
} = {}) {
  const personReplacementExportPlan = buildPersonReplacementExportPlan({
    project: project,
    mode: mode
  });
  const _0xb0f6dd = personReplacementExportPlan.mode === PERSON_REPLACEMENT_EXPORT_MODES.FINAL_VIDEO || personReplacementExportPlan.mode === PERSON_REPLACEMENT_EXPORT_MODES.CURRENT_CLIP ? await saveMedia({
    ...personReplacementExportPlan.files[0],
    title: personReplacementExportPlan.title
  }) : await saveMediaFiles({
    title: personReplacementExportPlan.title,
    files: personReplacementExportPlan.files
  });
  return {
    ..._0xb0f6dd,
    mode: personReplacementExportPlan.mode,
    requestedCount: personReplacementExportPlan.files.length + personReplacementExportPlan.skipped.length,
    exportedCount: _0xb0f6dd?.count ?? personReplacementExportPlan.files.length,
    skipped: personReplacementExportPlan.skipped,
    skippedCount: personReplacementExportPlan.skipped.length
  };
}
