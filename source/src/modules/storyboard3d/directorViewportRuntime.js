import * as ThreeRuntime from "../panoramaSceneNode/threeRuntime.js";
import { clientToViewportNdc, ndcToViewportPoint, intersectRayWithAxisPlane } from "../../core/math.js";
import { focalLengthToFov, cameraPoseToSceneView } from "../../core/panoramaSceneMath.js";
export class DirectorViewportRuntime {
  constructor(_0x50443b) {
    this.bridge = _0x50443b;
  }
  get canvas() {
    return this.bridge.renderer.domElement;
  }
  project(_0x500169) {
    const _0x3266d6 = new ThreeRuntime.Vector3(..._0x500169).project(this.bridge.camera);
    return ndcToViewportPoint(_0x3266d6, this.canvas.getBoundingClientRect());
  }
  pointOnPlane(_0x4efcd3, _0x6bd78a, _0x592db7, _0x3603c0) {
    const _0x20bd1 = clientToViewportNdc(_0x4efcd3, _0x6bd78a, this.canvas.getBoundingClientRect());
    if (!_0x20bd1) {
      return null;
    }
    const raycaster = new ThreeRuntime.Raycaster();
    raycaster.setFromCamera(_0x20bd1, this.bridge.camera);
    return intersectRayWithAxisPlane(raycaster.ray.origin.toArray(), raycaster.ray.direction.toArray(), _0x592db7, _0x3603c0);
  }
  frameSceneView(_0xf9b2cd) {
    if (!_0xf9b2cd.length) {
      return null;
    }
    const _0x56a71c = new ThreeRuntime.Box3().setFromPoints(_0xf9b2cd.map(_0x5b6d99 => new ThreeRuntime.Vector3(..._0x5b6d99)));
    const boundingSphere = _0x56a71c.getBoundingSphere(new ThreeRuntime.Sphere());
    const _0x3025f5 = Math.max(3, boundingSphere.radius / Math.sin(Math.min(35, this.bridge.camera.aspect * 35) * Math.PI / 360) * 1.2);
    const worldDirection = this.bridge.camera.getWorldDirection(new ThreeRuntime.Vector3());
    const _0x18017b = boundingSphere.center.clone().addScaledVector(worldDirection, -_0x3025f5);
    return cameraPoseToSceneView({
      position: _0x18017b,
      forward: worldDirection
    }, _0x3025f5);
  }
  async renderMonitor(node, _0x30794c) {
    if (!_0x30794c || !node?.isConnected) {
      return;
    }
    if (this.monitor?.domElement !== node) {
      this.disposeMonitor();
      this.monitor = new ThreeRuntime.WebGLRenderer({
        canvas: node,
        antialias: true,
        alpha: true
      });
      this.monitor.outputColorSpace = this.bridge.renderer.outputColorSpace;
      this.monitor.toneMapping = this.bridge.renderer.toneMapping;
      this.monitor.toneMappingExposure = this.bridge.renderer.toneMappingExposure;
      this.monitor.shadowMap.enabled = this.bridge.renderer.shadowMap.enabled;
      this.monitor.shadowMap.type = this.bridge.renderer.shadowMap.type;
      this.monitorCamera = new ThreeRuntime.PerspectiveCamera();
    }
    const _0x117f2a = Math.max(1, Math.round(node.clientWidth));
    const _0x4f08b3 = String(_0x30794c.aspectRatio || "16:9").split(":").map(Number);
    const _0x2e4a83 = _0x4f08b3[0] > 0 && _0x4f08b3[1] > 0 ? _0x4f08b3[0] / _0x4f08b3[1] : 16 / 9;
    const _0x47bcf1 = Math.max(1, Math.round(_0x117f2a / _0x2e4a83));
    if (node.width !== _0x117f2a || node.height !== _0x47bcf1) {
      this.monitor.setSize(_0x117f2a, _0x47bcf1, false);
    }
    const monitorCamera = this.monitorCamera;
    Object.assign(monitorCamera, {
      aspect: _0x2e4a83,
      near: _0x30794c.near || 0.1,
      far: _0x30794c.far || 1000,
      fov: _0x30794c.fov ?? focalLengthToFov(_0x30794c.focalLength)
    });
    monitorCamera.position.fromArray(_0x30794c.position);
    monitorCamera.up.set(0, 1, 0);
    monitorCamera.lookAt(new ThreeRuntime.Vector3(..._0x30794c.target));
    monitorCamera.rotateZ(_0x30794c.roll || 0);
    monitorCamera.updateProjectionMatrix();
    return this.bridge._withCleanCaptureFrame(() => this.monitor.render(this.bridge.scene, monitorCamera));
  }
  disposeMonitor() {
    this.monitor?.dispose();
    this.monitor?.forceContextLoss();
    this.monitor = null;
    this.monitorCamera = null;
  }
}
