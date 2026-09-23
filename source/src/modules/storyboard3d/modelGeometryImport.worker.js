import { collectStoryboard3DGeometryTransferables, parseStoryboard3DWorkerGeometry } from "./geometryImportWorkerCore.js";
self.addEventListener("message", _0x494bf1 => {
  const data = _0x494bf1.data || {};
  if (data.type !== "parse") {
    return;
  }
  try {
    const storyboard3DWorkerGeometry = parseStoryboard3DWorkerGeometry({
      format: data.format,
      buffer: data.buffer,
      name: data.name,
      onProgress: _0x3572d7 => self.postMessage({
        type: "progress",
        requestId: data.requestId,
        progress: _0x3572d7
      })
    });
    self.postMessage({
      type: "result",
      requestId: data.requestId,
      payload: storyboard3DWorkerGeometry
    }, collectStoryboard3DGeometryTransferables(storyboard3DWorkerGeometry));
  } catch (error_29bdf3) {
    self.postMessage({
      type: "error",
      requestId: data.requestId,
      error: {
        name: String(error_29bdf3?.name || "Error"),
        message: String(error_29bdf3?.message || "Worker geometry import failed."),
        code: String(error_29bdf3?.code || "MODEL_WORKER_PARSE_FAILED")
      }
    });
  }
});
