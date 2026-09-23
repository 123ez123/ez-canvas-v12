import AppStoreDefault from "../../core/stores/appStore.js";
import { findAvailablePosition, generateId } from "../../core/math.js";
import { desktopBridge } from "../../services/desktopBridge.js";
import { buildSourceMediaNodePayload } from "../../services/fileService.js";
import { buildImageNodeStorageFields } from "../../services/imageDerivativeService.js";
import { localPathToUrl } from "../../utils/localMediaPath.js";
import { normalizeTextResultImages } from "../../utils/textResultImages.js";
import { t } from "../../i18n/index.js";
const pendingByCanvas = new WeakMap();
export async function addTextResultImageToCanvas({
  nodeId: _0x42d314,
  image: _0x23d508,
  storeInstance = AppStoreDefault,
  projectId = globalThis.window?.currentProjectId || "default_v2_project",
  importRemoteAsset = _0x500818 => desktopBridge.assetImport.importRemoteAsset(_0x500818)
} = {}) {
  const _0x2a05a9 = normalizeTextResultImages([_0x23d508])[0];
  const nodes = storeInstance.getStateRaw().nodes;
  if (!_0x2a05a9 || !nodes[_0x42d314]) {
    throw new Error(t("aigenText.result.imageUnavailable"));
  }
  const _0x443c3a = Object.values(nodes).find(_0x38d75a => _0x38d75a.textResultSourceNodeId === _0x42d314 && _0x38d75a.webSourceUrl === _0x2a05a9.url);
  if (_0x443c3a) {
    storeInstance.setSelectedNodes([_0x443c3a.id]);
    return _0x443c3a;
  }
  let _0x30f668 = pendingByCanvas.get(nodes);
  if (!_0x30f668) {
    _0x30f668 = new Map();
    pendingByCanvas.set(nodes, _0x30f668);
  }
  const _0x33c174 = JSON.stringify([_0x42d314, _0x2a05a9.url]);
  if (_0x30f668.has(_0x33c174)) {
    return _0x30f668.get(_0x33c174);
  }
  const _0x51de4e = (async () => {
    const _0x5a86fd = await importRemoteAsset({
      kind: "image",
      url: _0x2a05a9.url,
      title: _0x2a05a9.title,
      pageUrl: _0x2a05a9.pageUrl,
      projectId: projectId
    });
    if (storeInstance.getStateRaw().nodes !== nodes || !nodes[_0x42d314]) {
      throw new Error(t("aigenText.result.imageCanvasChanged"));
    }
    const imageNodeStorageFields = buildImageNodeStorageFields(_0x5a86fd);
    if (!_0x5a86fd?.assetId || !imageNodeStorageFields.originalLocalPath) {
      throw new Error(t("aigenText.result.imageImportFailed"));
    }
    const _0x6923e7 = nodes[_0x42d314];
    const _0x54ac2c = localPathToUrl(imageNodeStorageFields.originalLocalPath);
    const _0x2fc716 = localPathToUrl(imageNodeStorageFields.displayLocalPath) || _0x54ac2c;
    const sourceMediaNodePayload = buildSourceMediaNodePayload({
      id: generateId("source-image"),
      type: "source-image",
      ...imageNodeStorageFields,
      assetId: _0x5a86fd.assetId,
      assetRevision: _0x5a86fd.assetRevision,
      assetUpdatedAt: _0x5a86fd.assetUpdatedAt || _0x5a86fd.updatedAt,
      derivativeStatus: _0x5a86fd.derivativeStatus,
      naturalWidth: _0x5a86fd.originalWidth || _0x5a86fd.width,
      naturalHeight: _0x5a86fd.originalHeight || _0x5a86fd.height,
      name: _0x2a05a9.title,
      src: _0x2fc716,
      imageUrl: _0x2fc716,
      sourceUrl: _0x54ac2c,
      thumbUrl: localPathToUrl(imageNodeStorageFields.thumbLocalPath),
      webSourceUrl: _0x2a05a9.url,
      webPageUrl: _0x2a05a9.pageUrl,
      webSourceTitle: _0x2a05a9.title,
      textResultSourceNodeId: _0x42d314
    });
    const availablePosition = findAvailablePosition(nodes, Number(_0x6923e7.x || 0) + Number(_0x6923e7.width || 500) + 40, Number(_0x6923e7.y || 0), sourceMediaNodePayload.width, sourceMediaNodePayload.height, 24, "right");
    Object.assign(sourceMediaNodePayload, availablePosition);
    storeInstance.addNode(sourceMediaNodePayload);
    storeInstance.setSelectedNodes([sourceMediaNodePayload.id]);
    return sourceMediaNodePayload;
  })();
  _0x30f668.set(_0x33c174, _0x51de4e);
  try {
    return await _0x51de4e;
  } finally {
    _0x30f668.delete(_0x33c174);
  }
}
