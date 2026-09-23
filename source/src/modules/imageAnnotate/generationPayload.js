const canvasToBlob = (_0x196522, _0x2d571d) => new Promise(_0x2d1001 => _0x196522.toBlob(_0x2d1001, _0x2d571d));
const createSceneCanvas = ({
  documentRef: _0x3af993,
  naturalW: _0x180890,
  naturalH: _0x2ea616
}) => {
  const element = _0x3af993.createElement("canvas");
  element.width = _0x180890;
  element.height = _0x2ea616;
  return element;
};
const buildEraseInputCanvas = ({
  documentRef: _0x44e978,
  loaded: _0x43eac8,
  maskCanvas: _0x587f81,
  naturalW: _0x3e6efa,
  naturalH: _0x42e204
}) => {
  const sceneCanvas = createSceneCanvas({
    documentRef: _0x44e978,
    naturalW: _0x3e6efa,
    naturalH: _0x42e204
  });
  const context = sceneCanvas.getContext("2d");
  context.drawImage(_0x43eac8, 0, 0, _0x3e6efa, _0x42e204);
  const sceneCanvas2 = createSceneCanvas({
    documentRef: _0x44e978,
    naturalW: _0x3e6efa,
    naturalH: _0x42e204
  });
  const context2 = sceneCanvas2.getContext("2d");
  context2.fillStyle = "#00FF00";
  context2.fillRect(0, 0, _0x3e6efa, _0x42e204);
  context2.save();
  context2.globalCompositeOperation = "destination-in";
  context2.drawImage(_0x587f81, 0, 0);
  context2.restore();
  context.drawImage(sceneCanvas2, 0, 0);
  return sceneCanvas;
};
const buildRepaintInputCanvas = ({
  documentRef: _0x32a91d,
  loaded: _0x2341e8,
  maskCanvas: _0x19bd56,
  naturalW: _0x1e93c3,
  naturalH: _0x3ad7b4
}) => {
  const sceneCanvas = createSceneCanvas({
    documentRef: _0x32a91d,
    naturalW: _0x1e93c3,
    naturalH: _0x3ad7b4
  });
  const context = sceneCanvas.getContext("2d");
  context.drawImage(_0x2341e8, 0, 0, _0x1e93c3, _0x3ad7b4);
  context.save();
  context.globalCompositeOperation = "destination-out";
  context.drawImage(_0x19bd56, 0, 0);
  context.restore();
  return sceneCanvas;
};
export const buildGenerationPayload = async ({
  scene: _0x196e40,
  commands: _0x4329b2,
  promptText: _0x2709ef,
  node: _0xfd2f8b,
  imgUrl: _0xce7c9e,
  model: _0x4f7300,
  provider: _0x42b707,
  imageSize: _0x5b42ff,
  erasePrompt: _0x2a35a3,
  loadImage: _0x4a18fe,
  createSelectionMaskCanvas: _0x75437,
  getModelProvider: _0x364891,
  notify = () => {},
  documentRef = null,
  urlApi = null
} = {}) => {
  const document = documentRef || globalThis.document;
  const URL = urlApi || globalThis.URL;
  const _0x5b0d4c = Array.isArray(_0x4329b2) ? _0x4329b2 : [];
  if (_0x196e40 === "erase") {
    if (!_0x5b0d4c.length) {
      notify("请先涂抹要消除的区域", "warn");
      return null;
    }
    const _0x441fd5 = await _0x4a18fe(_0xce7c9e);
    const naturalWidth = _0x441fd5.naturalWidth || _0x441fd5.width;
    const naturalHeight = _0x441fd5.naturalHeight || _0x441fd5.height;
    const _0x11297e = naturalWidth / (_0xfd2f8b?.width || 1);
    const _0x4070b2 = naturalHeight / (_0xfd2f8b?.height || 1);
    const _0x2bf357 = _0x75437(naturalWidth, naturalHeight, _0x11297e, _0x4070b2);
    const eraseInputCanvas = buildEraseInputCanvas({
      documentRef: document,
      loaded: _0x441fd5,
      maskCanvas: _0x2bf357,
      naturalW: naturalWidth,
      naturalH: naturalHeight
    });
    const _0x356333 = await canvasToBlob(eraseInputCanvas, "image/png");
    if (!_0x356333) {
      throw new Error("消除输入图导出失败");
    }
    const objectURL = URL.createObjectURL(_0x356333);
    return {
      payload: {
        prompt: _0x2a35a3,
        model: _0x4f7300,
        provider: _0x42b707 || _0x364891(_0x4f7300),
        imageSize: _0x5b42ff || "1K",
        batchSize: 1,
        inputUrls: [objectURL],
        suppressAspectRatio: true
      },
      inputUrl: objectURL,
      naturalWidth: naturalWidth,
      naturalHeight: naturalHeight
    };
  }
  if (_0x196e40 === "repaint") {
    const _0x3bc455 = String(_0x2709ef || "").trim();
    if (!_0x5b0d4c.length) {
      notify("请先选中要重绘的区域", "warn");
      return null;
    }
    if (!_0x3bc455) {
      notify("请输入重绘提示词", "warn");
      return null;
    }
    const _0x37594b = await _0x4a18fe(_0xce7c9e);
    const naturalWidth = _0x37594b.naturalWidth || _0x37594b.width;
    const naturalHeight = _0x37594b.naturalHeight || _0x37594b.height;
    const _0x112a99 = naturalWidth / (_0xfd2f8b?.width || 1);
    const _0x42a2e7 = naturalHeight / (_0xfd2f8b?.height || 1);
    const _0xba3e08 = _0x75437(naturalWidth, naturalHeight, _0x112a99, _0x42a2e7);
    const repaintInputCanvas = buildRepaintInputCanvas({
      documentRef: document,
      loaded: _0x37594b,
      maskCanvas: _0xba3e08,
      naturalW: naturalWidth,
      naturalH: naturalHeight
    });
    const _0x28a7d8 = await canvasToBlob(repaintInputCanvas, "image/png");
    if (!_0x28a7d8) {
      throw new Error("重绘输入图导出失败");
    }
    const objectURL = URL.createObjectURL(_0x28a7d8);
    return {
      payload: {
        prompt: _0x3bc455,
        model: _0x4f7300,
        provider: _0x42b707 || _0x364891(_0x4f7300),
        imageSize: _0x5b42ff || "1K",
        batchSize: 1,
        inputUrls: [objectURL],
        suppressAspectRatio: true
      },
      inputUrl: objectURL,
      naturalWidth: naturalWidth,
      naturalHeight: naturalHeight
    };
  }
  return null;
};
