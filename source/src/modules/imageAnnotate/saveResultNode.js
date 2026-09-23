import AppStoreDefault from "../../core/stores/appStore.js";
import { generateId } from "../../core/math.js";
import { buildGenerationStartPatch } from "../../core/generationTaskLifecycle.js";
import { commit } from "../history.js";
import { calcSafeSpawnPosNearNode } from "../nodeSpawn.js";
import { saveOutputBlob } from "../project.js";
import { buildSourceMediaNodePayload } from "../../services/fileService.js";
import { buildCanvasLocalImageFields } from "../../services/canvasMediaLocalService.js";
import { localPathToUrl, pickResultLocalPath } from "../../utils/localMediaPath.js";
import { buildImageGenerationFailurePatch, buildImageGenerationResultPatch } from "../../components/aigenImage/imageGenerationResultRenderer.js";
import { addToolbarPendingResultNodes, persistToolbarResultNodes, selectToolbarResultNodes, updateToolbarResultNode } from "../toolbarPendingResultNodes.js";
import { t } from "../../i18n/index.js";
function imageAnnotateOutputText(_0x1cfad8, _0x24a483 = {}) {
  return t("imageAnnotate.output." + _0x1cfad8, _0x24a483);
}
function imageAnnotateActionText(_0xe110e2, _0x1522b3 = {}) {
  return t("imageAnnotate.actions." + _0xe110e2, _0x1522b3);
}
export const getSavedAnnotateNodeName = (_0x41d20f, _0xb6c83f) => {
  const _0x36bca1 = _0xb6c83f || imageAnnotateOutputText("baseImage");
  if (_0x41d20f === "repaint") {
    return imageAnnotateOutputText("repaintName", {
      baseName: _0x36bca1
    });
  }
  if (_0x41d20f === "erase") {
    return imageAnnotateOutputText("eraseName", {
      baseName: _0x36bca1
    });
  }
  return imageAnnotateOutputText("annotateName", {
    baseName: _0x36bca1
  });
};
export const getSavedAnnotateSuccessLabel = _0x389cb6 => {
  if (_0x389cb6 === "repaint") {
    return imageAnnotateOutputText("repaintCreated");
  }
  if (_0x389cb6 === "erase") {
    return imageAnnotateOutputText("eraseCreated");
  }
  return imageAnnotateOutputText("annotateCreated");
};
function resolveAnnotateResultBaseNode(_0x56d44d, _0x4f5f46) {
  return AppStoreDefault.getState().nodes?.[_0x56d44d] || _0x4f5f46 || {};
}
function resolveAnnotateResultLayout(_0x359eb0, _0x1ecdda, node) {
  const annotateResultBaseNode = resolveAnnotateResultBaseNode(_0x359eb0, _0x1ecdda);
  const width = node?.width || annotateResultBaseNode.width || 260;
  const height = node?.height || annotateResultBaseNode.height || 260;
  const _0x4f58c8 = calcSafeSpawnPosNearNode(AppStoreDefault.getState().nodes, annotateResultBaseNode, width, height);
  return {
    baseNode: annotateResultBaseNode,
    width: width,
    height: height,
    x: _0x4f58c8.x,
    y: _0x4f58c8.y
  };
}
export const createPendingAnnotateExportNode = ({
  scene: _0x1b53ae,
  sourceNodeId: _0x42cfdc,
  baseNode: _0x16cb44,
  startedAt = Date.now(),
  outputSize: _0x87448d
} = {}) => {
  const annotateResultLayout = resolveAnnotateResultLayout(_0x42cfdc, _0x16cb44, _0x87448d);
  const id = generateId("source-image");
  const sourceMediaNodePayload = buildSourceMediaNodePayload({
    id: id,
    type: "source-image",
    x: annotateResultLayout.x,
    y: annotateResultLayout.y,
    width: annotateResultLayout.width,
    height: annotateResultLayout.height,
    name: getSavedAnnotateNodeName(_0x1b53ae, annotateResultLayout.baseNode.name),
    src: "",
    outputText: imageAnnotateActionText("saving"),
    ...buildGenerationStartPatch({
      startedAt: startedAt
    }),
    fixedSize: true,
    needsAutoResize: false
  });
  addToolbarPendingResultNodes({
    nodes: [sourceMediaNodePayload]
  });
  return {
    newNodeId: id,
    baseNode: annotateResultLayout.baseNode,
    startedAt: startedAt
  };
};
function buildSavedAnnotateResultPatch({
  scene: _0x140db4,
  baseNode: _0x258534,
  saveResult: _0x386ddc,
  fileName: _0xc5fff3,
  startedAt = 0
}) {
  const resultLocalPath = pickResultLocalPath(_0x386ddc);
  const canvasLocalImageFields = buildCanvasLocalImageFields({
    ..._0x386ddc,
    localPath: resultLocalPath,
    imageUrl: _0x386ddc?.displayUrl || _0x386ddc?.thumbUrl || localPathToUrl(resultLocalPath) || String(_0x386ddc?.url || "").trim(),
    sourceUrl: _0x386ddc?.originalUrl || _0x386ddc?.url || localPathToUrl(resultLocalPath),
    thumbUrl: _0x386ddc?.thumbUrl,
    fileName: _0xc5fff3
  }, {
    includeSrc: true
  });
  const src = canvasLocalImageFields.src || canvasLocalImageFields.imageUrl || localPathToUrl(resultLocalPath) || String(_0x386ddc?.url || "").trim();
  const imageGenerationResultPatch = buildImageGenerationResultPatch({
    ..._0x386ddc,
    ...canvasLocalImageFields,
    imageUrl: canvasLocalImageFields.imageUrl || src,
    sourceUrl: canvasLocalImageFields.sourceUrl || src,
    thumbUrl: canvasLocalImageFields.thumbUrl || src,
    localPath: canvasLocalImageFields.localPath || resultLocalPath,
    fileName: _0xc5fff3
  }, {
    startedAt: startedAt
  }) || {};
  return {
    name: getSavedAnnotateNodeName(_0x140db4, _0x258534?.name),
    ...imageGenerationResultPatch,
    ...canvasLocalImageFields,
    src: src,
    localPath: canvasLocalImageFields.localPath || resultLocalPath,
    fileName: _0xc5fff3,
    outputText: "",
    fixedSize: true,
    needsAutoResize: false
  };
}
export const markAnnotateExportNodeFailed = ({
  targetNodeId: _0x1eb113,
  error: _0x22568e,
  startedAt = 0
} = {}) => {
  const _0x566e85 = String(_0x1eb113 || "").trim();
  if (!_0x566e85) {
    return false;
  }
  const _0x1593af = updateToolbarResultNode(_0x566e85, buildImageGenerationFailurePatch({
    error: _0x22568e instanceof Error ? _0x22568e.message : String(_0x22568e || ""),
    startedAt: startedAt
  }) || {});
  if (_0x1593af) {
    persistToolbarResultNodes();
  }
  return _0x1593af;
};
export const saveAnnotateExportResult = async ({
  blob: _0x17e4cf,
  exportType: _0x4c8ed5,
  scene: _0xdc8d07,
  sourceNodeId: _0x475671,
  baseNode: _0x3ef771,
  notify = (_0x4f67f3, _0x578ab3) => window.showToast?.(_0x4f67f3, _0x578ab3),
  triggerLocalCacheSave = () => window._triggerLocalCacheSave?.(),
  targetNodeId = "",
  startedAt = 0,
  saveOutputBlobImpl = saveOutputBlob,
  outputSize: _0x239b26,
  naturalWidth: _0x5df937,
  naturalHeight: _0x533ff1
} = {}) => {
  const _0xfda4b0 = _0x4c8ed5 === "image/png" ? "png" : "jpg";
  const id = generateId("annotate");
  const file = new File([_0x17e4cf], "annotate_" + id + "." + _0xfda4b0, {
    type: _0x4c8ed5
  });
  const _0x19a731 = await saveOutputBlobImpl(file, {
    ext: _0xfda4b0
  });
  const resultLocalPath = pickResultLocalPath(_0x19a731);
  const annotateResultBaseNode = resolveAnnotateResultBaseNode(_0x475671, _0x3ef771);
  const _0x5c45b1 = String(targetNodeId || "").trim();
  const id2 = _0x5c45b1 || generateId("source-image");
  const savedAnnotateResultPatch = buildSavedAnnotateResultPatch({
    scene: _0xdc8d07,
    baseNode: annotateResultBaseNode,
    saveResult: _0x19a731,
    fileName: _0x19a731.filename || file.name,
    startedAt: startedAt
  });
  if (_0x239b26?.width > 0 && _0x239b26?.height > 0) {
    savedAnnotateResultPatch.width = _0x239b26.width;
    savedAnnotateResultPatch.height = _0x239b26.height;
  }
  if (_0x5df937 > 0 && _0x533ff1 > 0) {
    savedAnnotateResultPatch.imageWidth = _0x5df937;
    savedAnnotateResultPatch.imageHeight = _0x533ff1;
  }
  if (_0x5c45b1) {
    updateToolbarResultNode(id2, savedAnnotateResultPatch);
  } else {
    const annotateResultLayout = resolveAnnotateResultLayout(_0x475671, annotateResultBaseNode, _0x239b26);
    AppStoreDefault.addNode(buildSourceMediaNodePayload({
      id: id2,
      type: "source-image",
      x: annotateResultLayout.x,
      y: annotateResultLayout.y,
      width: annotateResultLayout.width,
      height: annotateResultLayout.height,
      ...savedAnnotateResultPatch
    }));
  }
  selectToolbarResultNodes([id2]);
  commit();
  triggerLocalCacheSave();
  notify(getSavedAnnotateSuccessLabel(_0xdc8d07), "success");
  return {
    newNodeId: id2,
    localPath: resultLocalPath,
    srcUrl: savedAnnotateResultPatch.src,
    response: _0x19a731
  };
};
