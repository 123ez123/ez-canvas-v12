import * as ThreeRuntime from "../panoramaSceneNode/threeRuntime.js";
import { createThreeObjStoryboard3DParser, createThreeStlStoryboard3DParser } from "./legacyModelImportAdapters.js";
export const DEFAULT_STORYBOARD_3D_WORKER_IMPORT_MIN_BYTES = 1048576;
export const STORYBOARD_3D_WORKER_IMPORT_FORMATS = Object.freeze(["obj", "stl"]);
export const STORYBOARD_3D_GEOMETRY_WORKER_URL = new URL("./modelGeometryImport.worker.js", import.meta.url);
function abortError(_0x3a984a = "Model geometry worker import was cancelled.") {
  const error = new Error(String(_0x3a984a?.message || _0x3a984a || "Model geometry worker import was cancelled."));
  error.name = "AbortError";
  error.code = "ABORT_ERR";
  return error;
}
function workerError(_0x1f10a3, _0x225836 = "Model geometry worker import failed.") {
  const error2 = _0x1f10a3?.error || _0x1f10a3 || {};
  const error = new Error(String(error2.message || _0x225836));
  error.name = String(error2.name || "Error");
  error.code = String(error2.code || "MODEL_WORKER_PARSE_FAILED");
  return error;
}
function createDefaultWorkerFactory(_0x4110d4) {
  if (typeof _0x4110d4 !== "function") {
    return null;
  }
  return (_0x36828d, _0x42b2bc) => new _0x4110d4(_0x36828d, _0x42b2bc);
}
export function supportsStoryboard3DGeometryImportWorker({
  WorkerConstructor = globalThis.Worker,
  workerFactory: _0x4cd4b1
} = {}) {
  return typeof _0x4cd4b1 === "function" || typeof WorkerConstructor === "function";
}
function bindWorkerListener(element_3e949b, _0x269fb1, _0x35dc9a) {
  if (typeof element_3e949b?.addEventListener === "function") {
    element_3e949b.addEventListener(_0x269fb1, _0x35dc9a);
    return () => element_3e949b.removeEventListener?.(_0x269fb1, _0x35dc9a);
  }
  const _0x2a32cb = "on" + _0x269fb1;
  element_3e949b[_0x2a32cb] = _0x35dc9a;
  return () => {
    if (element_3e949b[_0x2a32cb] === _0x35dc9a) {
      element_3e949b[_0x2a32cb] = null;
    }
  };
}
export function createStoryboard3DWorkerGeometryImportTask({
  format: _0x23fdc0,
  buffer: _0x39876c,
  name = "",
  signal: element_165988,
  onProgress: _0x521810,
  workerFactory: _0x8b6ef3,
  WorkerConstructor = globalThis.Worker,
  workerUrl = STORYBOARD_3D_GEOMETRY_WORKER_URL
} = {}) {
  const _0x4d63c0 = String(_0x23fdc0 || "").trim().toLowerCase();
  if (!STORYBOARD_3D_WORKER_IMPORT_FORMATS.includes(_0x4d63c0)) {
    throw new Error("Worker geometry import does not support " + (_0x4d63c0.toUpperCase() || "this format") + ".");
  }
  if (!(_0x39876c instanceof ArrayBuffer)) {
    throw new TypeError("Worker geometry import requires an ArrayBuffer.");
  }
  const defaultWorkerFactory = _0x8b6ef3 || createDefaultWorkerFactory(WorkerConstructor);
  if (!defaultWorkerFactory) {
    throw workerError({
      code: "MODEL_WORKER_UNAVAILABLE",
      message: "Module Worker is unavailable."
    });
  }
  let _0x560f79 = null;
  let _0x44d09b = false;
  let _0xba31f0;
  let _0x24197e = () => {};
  let _0x885501 = () => {};
  let _0x227481 = () => {};
  const _0x14ed13 = globalThis.crypto?.randomUUID?.() || "geometry-" + Date.now() + "-" + Math.random().toString(36).slice(2, 9);
  const _0x152c6b = ({
    terminate = true
  } = {}) => {
    _0x24197e();
    _0x885501();
    _0x227481();
    if (terminate) {
      _0x560f79?.terminate?.();
    }
  };
  const promise = new Promise((_0x18069c, _0x1ddf5e) => {
    _0xba31f0 = _0x1ddf5e;
    if (element_165988?.aborted) {
      _0x44d09b = true;
      _0x1ddf5e(abortError(element_165988.reason));
      return;
    }
    try {
      _0x560f79 = defaultWorkerFactory(workerUrl, {
        type: "module",
        name: "storyboard3d-geometry-import"
      });
    } catch (error_8a5f5) {
      _0x44d09b = true;
      _0x1ddf5e(workerError(error_8a5f5, "Module Worker could not be created."));
      return;
    }
    if (!_0x560f79 || typeof _0x560f79.postMessage !== "function") {
      _0x44d09b = true;
      _0x560f79?.terminate?.();
      _0x1ddf5e(workerError({
        code: "MODEL_WORKER_UNAVAILABLE",
        message: "Worker factory returned an invalid Worker."
      }));
      return;
    }
    const _0x25d848 = (_0x32c299, _0x50bda3) => {
      if (_0x44d09b) {
        return;
      }
      _0x44d09b = true;
      _0x152c6b();
      _0x32c299(_0x50bda3);
    };
    _0x24197e = bindWorkerListener(_0x560f79, "message", _0x2bc4f6 => {
      const data = _0x2bc4f6?.data || {};
      if (data.requestId !== _0x14ed13) {
        return;
      }
      if (data.type === "progress") {
        const _0x32c0d4 = Math.max(0, Math.min(1, Number(data.progress) || 0));
        _0x521810?.(_0x32c0d4, {
          format: _0x4d63c0,
          worker: true
        });
      } else if (data.type === "result") {
        _0x25d848(_0x18069c, data.payload);
      } else if (data.type === "error") {
        _0x25d848(_0x1ddf5e, workerError(data));
      }
    });
    _0x885501 = bindWorkerListener(_0x560f79, "error", _0x30745e => {
      _0x25d848(_0x1ddf5e, workerError(_0x30745e, "Module Worker crashed during model parsing."));
    });
    if (element_165988?.addEventListener) {
      const _0x40a311 = () => _0x25d848(_0x1ddf5e, abortError(element_165988.reason));
      element_165988.addEventListener("abort", _0x40a311, {
        once: true
      });
      _0x227481 = () => element_165988.removeEventListener?.("abort", _0x40a311);
    }
    _0x521810?.(0, {
      format: _0x4d63c0,
      worker: true
    });
    try {
      _0x560f79.postMessage({
        type: "parse",
        requestId: _0x14ed13,
        format: _0x4d63c0,
        name: String(name || ""),
        buffer: _0x39876c
      }, [_0x39876c]);
    } catch (error_4cbbf7) {
      _0x25d848(_0x1ddf5e, workerError(error_4cbbf7, "Model buffer could not be sent to the Worker."));
    }
  });
  const _0x4589ae = (_0x39c59e = "Model geometry worker import was terminated.") => {
    if (_0x44d09b) {
      return false;
    }
    _0x44d09b = true;
    _0x152c6b();
    _0xba31f0?.(abortError(_0x39c59e));
    return true;
  };
  return {
    requestId: _0x14ed13,
    promise: promise,
    terminate: _0x4589ae,
    abort: _0x4589ae,
    get worker() {
      return _0x560f79;
    }
  };
}
function cachedFileLike(_0x15d835, _0x14873c) {
  return {
    ..._0x15d835,
    name: String(_0x15d835?.name || _0x15d835?.fileName || ""),
    size: _0x14873c.byteLength,
    async arrayBuffer() {
      return _0x14873c;
    }
  };
}
function attributeFromPayload(_0x1e3d0e) {
  const float32Array = new Float32Array(_0x1e3d0e.array);
  return new ThreeRuntime.BufferAttribute(float32Array, Math.max(1, Number(_0x1e3d0e.itemSize) || 1));
}
export function rebuildStoryboard3DWorkerGeometryPayload(_0xfa97cf, {
  materialFactory = _0x295857 => new ThreeRuntime.MeshStandardMaterial({
    color: 12107464,
    vertexColors: _0x295857.hasAttribute("color"),
    roughness: 0.72,
    metalness: 0.04
  })
} = {}) {
  if (!_0xfa97cf || !Array.isArray(_0xfa97cf.meshes) || !_0xfa97cf.meshes.length) {
    throw workerError({
      code: "MODEL_WORKER_RESULT_INVALID",
      message: "Worker returned no model geometry."
    });
  }
  const group = new ThreeRuntime.Group();
  group.name = String(_0xfa97cf.name || "Imported model");
  const _0x269898 = [];
  for (const _0x3df917 of _0xfa97cf.meshes) {
    const bufferGeometry = new ThreeRuntime.BufferGeometry();
    for (const [_0x36d0c3, _0x59922d] of Object.entries(_0x3df917.attributes || {})) {
      if (_0x59922d?.array instanceof ArrayBuffer) {
        bufferGeometry.setAttribute(_0x36d0c3, attributeFromPayload(_0x59922d));
      }
    }
    if (!bufferGeometry.hasAttribute("position")) {
      bufferGeometry.dispose();
      throw workerError({
        code: "MODEL_WORKER_RESULT_INVALID",
        message: "Worker mesh has no position attribute."
      });
    }
    if (!bufferGeometry.hasAttribute("normal")) {
      bufferGeometry.computeVertexNormals();
    }
    bufferGeometry.computeBoundingBox();
    bufferGeometry.computeBoundingSphere();
    _0x269898.push(bufferGeometry);
    const _0x29c431 = materialFactory(bufferGeometry, {
      format: _0xfa97cf.format,
      mesh: _0x3df917
    });
    const mesh = new ThreeRuntime.Mesh(bufferGeometry, _0x29c431);
    mesh.name = String(_0x3df917.name || "Mesh");
    mesh.userData.storyboard3dMaterialName = String(_0x3df917.materialName || "");
    group.add(mesh);
  }
  group.userData.storyboard3dWorkerImport = true;
  group.userData.materialLibraries = [...(_0xfa97cf.materialLibraries || [])];
  return {
    scene: group,
    scenes: [group],
    animations: [],
    cameras: [],
    geometry: _0xfa97cf.format === "stl" && _0x269898.length === 1 ? _0x269898[0] : undefined,
    bounds: _0xfa97cf.bounds || null,
    triangleCount: Math.max(0, Number(_0xfa97cf.triangleCount) || 0),
    materialLibraries: [...(_0xfa97cf.materialLibraries || [])],
    workerImport: {
      used: true,
      format: _0xfa97cf.format
    }
  };
}
function isAbort(_0x2623dc, _0x3a4d90) {
  return _0x3a4d90?.aborted === true || _0x2623dc?.name === "AbortError" || _0x2623dc?.code === "ABORT_ERR";
}
function createWorkerBackedParser({
  format: _0x1c223a,
  fallbackParser: _0x4878ac,
  minBytes = DEFAULT_STORYBOARD_3D_WORKER_IMPORT_MIN_BYTES,
  WorkerConstructor = globalThis.Worker,
  workerFactory: _0x46969f,
  workerUrl: _0x4b0b14,
  materialFactory: _0x1a2386,
  onProgress: _0x43000a
} = {}) {
  if (typeof _0x4878ac !== "function") {
    throw new TypeError("A main-thread fallback parser is required.");
  }
  return async function _0x5b7259(response_413c2b, _0x47141c = {}) {
    if (typeof response_413c2b?.arrayBuffer !== "function") {
      throw new Error(_0x1c223a.toUpperCase() + " file is unreadable.");
    }
    const _0x592c9f = await response_413c2b.arrayBuffer();
    if (!(_0x592c9f instanceof ArrayBuffer)) {
      throw new Error(_0x1c223a.toUpperCase() + " file did not return an ArrayBuffer.");
    }
    const _0x108e93 = cachedFileLike(response_413c2b, _0x592c9f);
    const _0x3442c7 = Math.max(0, Number(_0x47141c.workerMinBytes ?? minBytes) || 0);
    const onWorkerProgress = _0x47141c.onWorkerProgress || _0x43000a;
    const supportsStoryboard3DGeometryImportWorker2 = supportsStoryboard3DGeometryImportWorker({
      WorkerConstructor: WorkerConstructor,
      workerFactory: _0x46969f
    });
    if (!supportsStoryboard3DGeometryImportWorker2 || _0x592c9f.byteLength < _0x3442c7 || _0x47141c.disableWorker === true) {
      onWorkerProgress?.(0, {
        format: _0x1c223a,
        worker: false,
        reason: !supportsStoryboard3DGeometryImportWorker2 ? "unavailable" : "below-threshold"
      });
      return _0x4878ac(_0x108e93, _0x47141c);
    }
    try {
      const storyboard3DWorkerGeometryImportTask = createStoryboard3DWorkerGeometryImportTask({
        format: _0x1c223a,
        buffer: _0x592c9f.slice(0),
        name: _0x108e93.name,
        signal: _0x47141c.signal,
        onProgress: onWorkerProgress,
        workerFactory: _0x46969f,
        WorkerConstructor: WorkerConstructor,
        workerUrl: _0x4b0b14
      });
      const promise = await storyboard3DWorkerGeometryImportTask.promise;
      return rebuildStoryboard3DWorkerGeometryPayload(promise, {
        materialFactory: _0x1a2386
      });
    } catch (error_3cbe68) {
      if (isAbort(error_3cbe68, _0x47141c.signal)) {
        throw error_3cbe68;
      }
      onWorkerProgress?.(0, {
        format: _0x1c223a,
        worker: false,
        reason: "worker-fallback",
        error: error_3cbe68
      });
      return _0x4878ac(_0x108e93, _0x47141c);
    }
  };
}
export function createThreeObjWorkerStoryboard3DParser(_0x5bebe4 = {}) {
  return createWorkerBackedParser({
    ..._0x5bebe4,
    format: "obj",
    fallbackParser: _0x5bebe4.fallbackParser || createThreeObjStoryboard3DParser(_0x5bebe4.fallback)
  });
}
export function createThreeStlWorkerStoryboard3DParser(_0x88156a = {}) {
  const materialFactory = _0x88156a.materialFactory;
  return createWorkerBackedParser({
    ..._0x88156a,
    format: "stl",
    materialFactory: materialFactory,
    fallbackParser: _0x88156a.fallbackParser || createThreeStlStoryboard3DParser({
      materialFactory: materialFactory
    })
  });
}
export function createThreeWorkerBackedStoryboard3DModelParsers(_0x149359 = {}) {
  return {
    obj: createThreeObjWorkerStoryboard3DParser(_0x149359.obj),
    stl: createThreeStlWorkerStoryboard3DParser(_0x149359.stl)
  };
}
