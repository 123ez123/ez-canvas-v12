import { FilesetResolver, PoseLandmarker } from "../../../vendor/mediapipe/tasks-vision/vision_bundle.mjs";
import { STORYBOARD_3D_IMAGE_POSE_RUNTIME } from "./imagePoseRuntimeManifest.js";
const WASM_ROOT_URL = new URL("../../../vendor/mediapipe/tasks-vision/wasm", import.meta.url).href;
const MODEL_URL = new URL("../../../assets/models/pose-landmarker/pose_landmarker_heavy.task", import.meta.url).href;
let poseLandmarkerPromise = null;
function serializeLandmark(_0x576c4a = {}) {
  return {
    x: Number(_0x576c4a.x) || 0,
    y: Number(_0x576c4a.y) || 0,
    z: Number(_0x576c4a.z) || 0,
    visibility: Number.isFinite(Number(_0x576c4a.visibility)) ? Number(_0x576c4a.visibility) : 1,
    presence: Number.isFinite(Number(_0x576c4a.presence)) ? Number(_0x576c4a.presence) : 1
  };
}
async function getPoseLandmarker() {
  if (!poseLandmarkerPromise) {
    poseLandmarkerPromise = (async () => {
      const _0x58963b = await FilesetResolver.forVisionTasks(WASM_ROOT_URL, true);
      return PoseLandmarker.createFromOptions(_0x58963b, {
        baseOptions: {
          modelAssetPath: MODEL_URL
        },
        ...STORYBOARD_3D_IMAGE_POSE_RUNTIME.options,
        numPoses: STORYBOARD_3D_IMAGE_POSE_RUNTIME.maxPoses,
        outputSegmentationMasks: false
      });
    })().catch(_0x379c58 => {
      poseLandmarkerPromise = null;
      throw _0x379c58;
    });
  }
  return poseLandmarkerPromise;
}
async function estimatePose(_0x10f1c0) {
  if (typeof createImageBitmap !== "function") {
    const error = new Error("当前运行环境不支持离屏图片解码。");
    error.code = "POSE_IMAGE_BITMAP_UNAVAILABLE";
    throw error;
  }
  const imageBitmap = await createImageBitmap(_0x10f1c0);
  let _0x558712 = null;
  try {
    const poseLandmarker = await getPoseLandmarker();
    _0x558712 = poseLandmarker.detect(imageBitmap);
    const _0x44a670 = _0x558712?.landmarks?.[0];
    const _0x1b5b9e = _0x558712?.worldLandmarks?.[0];
    if (!Array.isArray(_0x44a670) || !Array.isArray(_0x1b5b9e)) {
      const error = new Error("没有在图片中识别到完整人物姿势。");
      error.code = "POSE_NOT_FOUND";
      throw error;
    }
    return {
      imageLandmarks: _0x44a670.map(serializeLandmark),
      worldLandmarks: _0x1b5b9e.map(serializeLandmark)
    };
  } finally {
    _0x558712?.close?.();
    imageBitmap.close?.();
  }
}
function errorPayload(error) {
  return {
    name: String(error?.name || "Error"),
    code: String(error?.code || "POSE_ESTIMATION_FAILED"),
    message: String(error?.message || "姿势识别失败。")
  };
}
self.addEventListener("message", async _0x357254 => {
  const data = _0x357254?.data || {};
  if (data.type !== "estimate" || !data.requestId) {
    return;
  }
  try {
    const _0x2543b2 = await estimatePose(data.image);
    self.postMessage({
      type: "result",
      requestId: data.requestId,
      payload: _0x2543b2
    });
  } catch (error_10b1e1) {
    self.postMessage({
      type: "error",
      requestId: data.requestId,
      error: errorPayload(error_10b1e1)
    });
  }
});
