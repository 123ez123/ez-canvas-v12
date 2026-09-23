import { getActiveStoryboard3DScene } from "./projectModel.js";
import { Storyboard3DSceneRuntime } from "./sceneRuntime.js";
import { sampleStoryboard3DShotAnimation } from "./shotAnimation.js";
import { resolveStoryboardExportDimensions } from "./storyboardExport.js";
export async function captureDirectorShotFrame({
  project: _0x183509,
  sceneId: _0x15b6e8,
  shotId: _0x333714,
  time = 0,
  width: _0x4ddec4,
  height: _0x17389b,
  importedModelResolver: _0x426e08,
  windowObject = globalThis.window
}) {
  const _0x1136c2 = structuredClone(_0x183509);
  const _0x3adaef = _0x1136c2.scenes.find(_0x5eb3f9 => _0x5eb3f9.id === _0x15b6e8);
  const _0x5885dc = _0x3adaef?.shots.find(_0x488b5d => _0x488b5d.id === _0x333714);
  if (!_0x5885dc) {
    throw new Error("截图对应镜头不存在。");
  }
  const storyboardExportDimensions = resolveStoryboardExportDimensions({
    aspectRatio: _0x5885dc.camera.aspectRatio
  });
  _0x4ddec4 ||= storyboardExportDimensions.width;
  _0x17389b ||= storyboardExportDimensions.height;
  _0x1136c2.activeSceneId = _0x3adaef.id;
  _0x3adaef.activeShotId = _0x5885dc.id;
  const storyboard3DSceneRuntime = new Storyboard3DSceneRuntime({
    container: windowObject.document.createElement("div"),
    importedModelResolver: _0x426e08
  });
  try {
    storyboard3DSceneRuntime.timelinePreviewActive = true;
    storyboard3DSceneRuntime.sync({
      project: _0x1136c2,
      sceneId: _0x3adaef.id
    });
    storyboard3DSceneRuntime.resize(_0x4ddec4, _0x17389b);
    await storyboard3DSceneRuntime.waitForCaptureReady({});
    storyboard3DSceneRuntime.previewTimelineSample(sampleStoryboard3DShotAnimation(_0x5885dc.animation, time, {
      camera: _0x5885dc.camera,
      objects: _0x3adaef.objects,
      objectTransforms: Object.fromEntries(_0x3adaef.objects.map(_0x59fd3d => [_0x59fd3d.id, _0x59fd3d.transform]))
    }));
    storyboard3DSceneRuntime.renderNow();
    return {
      blob: await storyboard3DSceneRuntime.captureBlob({
        includeEditorOverlays: false
      }),
      width: _0x4ddec4,
      height: _0x17389b
    };
  } finally {
    storyboard3DSceneRuntime.dispose();
  }
}
export async function renderStoryboard3DShotFrame({
  shot: _0x117a28,
  width: _0x569dac,
  height: _0xf0ac63,
  runtime: _0x2be93c,
  getProject: _0x492a23,
  getEditorState: _0x6c210e,
  getHost: _0x2480df,
  windowObject: _0x2e2a5c
} = {}) {
  if (!_0x2be93c) {
    throw new Error("3D 离屏渲染器尚未就绪。");
  }
  const _0x436ca7 = structuredClone(_0x492a23());
  const activeStoryboard3DScene = _0x436ca7.scenes.find(_0x15faa1 => _0x15faa1.id === _0x117a28?.sceneId) || getActiveStoryboard3DScene(_0x436ca7);
  const _0x3f54aa = activeStoryboard3DScene?.shots?.find(_0x348f3b => _0x348f3b.id === _0x117a28?.id);
  if (!activeStoryboard3DScene || !_0x3f54aa) {
    throw new Error("找不到需要渲染的镜头。");
  }
  _0x436ca7.activeSceneId = activeStoryboard3DScene.id;
  activeStoryboard3DScene.activeShotId = _0x3f54aa.id;
  _0x3f54aa.camera = structuredClone(_0x117a28.camera);
  _0x2be93c.resize(Math.max(64, Number(_0x569dac) || 1920), Math.max(64, Number(_0xf0ac63) || 1080));
  _0x2be93c.sync({
    project: _0x436ca7,
    sceneId: activeStoryboard3DScene.id,
    selectedObjectIds: [],
    activeTool: "select"
  });
  _0x2be93c.renderNow();
  try {
    await _0x2be93c.waitForCaptureReady?.({});
    const _0x466fde = await _0x2be93c.captureBlob({
      includeEditorOverlays: false
    });
    const createImageBitmap = _0x2e2a5c?.createImageBitmap || globalThis.createImageBitmap;
    if (typeof createImageBitmap === "function") {
      return createImageBitmap(_0x466fde);
    }
    const URL = _0x2e2a5c?.URL || globalThis.URL;
    const Image = _0x2e2a5c?.Image;
    if (!Image || !URL?.createObjectURL) {
      throw new Error("当前环境无法解码离屏渲染结果。");
    }
    const objectURL = URL.createObjectURL(_0x466fde);
    return await new Promise((_0x1d83cb, _0x37c9e3) => {
      const image = new Image();
      image.onload = () => {
        image.close = () => URL.revokeObjectURL(objectURL);
        _0x1d83cb(image);
      };
      image.onerror = () => {
        URL.revokeObjectURL(objectURL);
        _0x37c9e3(new Error("离屏渲染结果解码失败。"));
      };
      image.src = objectURL;
    });
  } finally {
    if (!_0x2be93c.disposed) {
      const _0x2a467f = _0x492a23();
      const _0x200825 = _0x6c210e();
      _0x2be93c.sync({
        project: _0x2a467f,
        sceneId: _0x2a467f.activeSceneId,
        selectedObjectIds: _0x200825.selectedObjectIds,
        activeTool: _0x200825.activeTool
      });
      const _0x28dfee = _0x2480df()?.getBoundingClientRect?.();
      _0x2be93c.resize(Math.max(1, Math.round(_0x28dfee?.width || 1)), Math.max(1, Math.round(_0x28dfee?.height || 1)));
      _0x2be93c.renderNow();
    }
  }
}
