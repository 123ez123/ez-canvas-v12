import { findAvailablePosition, generateId } from "../../core/math.js";
import { buildSourceMediaNodePayload, getAutoMediaSizeByShortSide } from "../../services/fileService.js";
import { localPathToUrl } from "../../utils/localMediaPath.js";
import { getNodeSpawnPrefs } from "../nodeSpawn.js";
import { calcSegmentRetakeInputStart } from "./segmentRetakeSession.js";
import { t } from "../../i18n/index.js";
export function getSegmentRetakeVideoEdges(_0x213bba, _0x3577b7) {
  const state = _0x213bba.getState();
  return _0x213bba.getIncomingEdges(_0x3577b7).filter(_0x3051f => String(state.nodes?.[_0x3051f.sourceId]?.type || "").includes("video") || _0x3051f.refSlot === "referenceVideo");
}
function createClipNode(_0x1a3d46, node, _0x403f2b, _0x15484d) {
  const _0x9ef7c4 = _0x1a3d46.nodes?.[_0x403f2b.sourceNodeId] || node;
  const autoMediaSizeByShortSide = getAutoMediaSizeByShortSide(node.width || 560, node.height || 315);
  const {
    spacing: spacing,
    direction: direction,
    avoidOverlap: avoidOverlap
  } = getNodeSpawnPrefs();
  const _0x3f5877 = calcSegmentRetakeInputStart({
    targetNode: node,
    itemWidth: autoMediaSizeByShortSide.width,
    itemHeight: autoMediaSizeByShortSide.height,
    spacing: spacing,
    direction: direction
  });
  const _0x870be9 = avoidOverlap ? findAvailablePosition(_0x1a3d46.nodes, _0x3f5877.x, _0x3f5877.y, autoMediaSizeByShortSide.width, autoMediaSizeByShortSide.height, spacing, "down") : _0x3f5877;
  const _0x357f76 = localPathToUrl(_0x15484d.localPath);
  return buildSourceMediaNodePayload({
    id: generateId("source-video-retake"),
    type: "source-video",
    x: _0x870be9.x,
    y: _0x870be9.y,
    ...autoMediaSizeByShortSide,
    name: t("videoClip.cut.newNodeName", {
      name: _0x9ef7c4.name || t("videoClip.cut.videoFallback")
    }),
    src: _0x357f76,
    videoUrl: _0x357f76,
    videoThumbSrc: _0x357f76,
    localPath: _0x15484d.localPath,
    originalLocalPath: _0x15484d.localPath,
    videoDuration: _0x15484d.durationSec,
    needsAutoResize: false,
    fixedSize: true
  });
}
export function bindSegmentRetakeInput({
  store: _0x267da5,
  nodeId: _0x59e887,
  nodePatch: _0x5e0a51,
  fullLength: _0x12b2a8
}) {
  const state = _0x267da5.getState();
  const _0xcaf27a = state.nodes[_0x59e887];
  const segmentRetake = _0x5e0a51.segmentRetake;
  const materializedClip = segmentRetake.materializedClip;
  let _0x667395 = _0x12b2a8 ? state.nodes[segmentRetake.sourceNodeId] : state.nodes[materializedClip?.nodeId];
  let _0x400990 = null;
  if (!_0x12b2a8 && (_0x667395?.type !== "source-video" || _0x667395.localPath !== materializedClip.localPath)) {
    _0x400990 = createClipNode(state, _0xcaf27a, segmentRetake, materializedClip);
    _0x667395 = _0x400990;
  }
  if (!_0x12b2a8) {
    segmentRetake.materializedClip = {
      ...materializedClip,
      nodeId: _0x667395.id
    };
  }
  const segmentRetakeVideoEdges = getSegmentRetakeVideoEdges(_0x267da5, _0x59e887);
  const _0x3e3894 = _0x12b2a8 ? segmentRetake.sourceMediaKey || segmentRetake.sourceLocalPath || segmentRetake.sourceUrl : materializedClip.localPath;
  const _0x47d9e7 = segmentRetakeVideoEdges.find(_0x313050 => _0x313050.sourceId === _0x667395?.id && (!_0x313050.sourceMediaKey || _0x313050.sourceMediaKey === _0x3e3894));
  const _0x10be39 = _0x667395 ? segmentRetakeVideoEdges.filter(_0x1a3182 => _0x1a3182 !== _0x47d9e7) : [];
  const _0x3f8bc6 = _0x667395 && !_0x47d9e7 ? {
    id: generateId("edge-retake-video"),
    sourceId: _0x667395.id,
    targetId: _0x59e887,
    refSlot: "referenceVideo",
    sourceMediaKey: _0x3e3894
  } : null;
  _0x267da5.batch(() => {
    if (_0x400990) {
      _0x267da5.addNode(_0x400990);
    }
    _0x10be39.forEach(_0x391272 => _0x267da5.removeEdge(_0x391272.id));
    if (_0x3f8bc6) {
      _0x267da5.addEdge(_0x3f8bc6);
    }
    _0x267da5.updateNodeData(_0x59e887, _0x5e0a51);
  });
  return Boolean(_0x400990 || _0x3f8bc6 || _0x10be39.length);
}
