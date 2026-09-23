import * as ThreeRuntime from "../panoramaSceneNode/threeRuntime.js";
import { createStoryboard3DBinaryAssetRepository } from "./binaryAssetRepository.js";
import { normalizeDirectorSceneSettings } from "./directorSceneSettings.js";
export class DirectorSceneRuntime {
  constructor(_0x5c4e9c) {
    this.runtime = _0x5c4e9c;
    this.materials = new Map();
    this.token = 0;
    this.assetId = "";
    this.pending = false;
    this.error = null;
  }
  roots(_0x4604ce = new Set()) {
    return (this.runtime.adapted?.scene.objects || []).filter(_0x483ca4 => _0x483ca4.visible !== false && !_0x4604ce.has(_0x483ca4.id) && ["prop", "character"].includes(_0x483ca4.type)).map(_0x52492a => {
      const bridge = this.runtime.bridge;
      const _0x13db37 = _0x52492a.type === "character" ? bridge._mannequinMap?.get(_0x52492a.id) : bridge._cubeMap?.get(_0x52492a.id);
      const _0x33c0a1 = this.runtime.importedInstanceByObjectId.get(_0x52492a.id);
      return {
        id: _0x52492a.id,
        root: _0x33c0a1?.mesh || this.runtime.importedModelRoots.get(_0x52492a.id) || _0x13db37?.group,
        instanceId: _0x33c0a1 ? _0x33c0a1.objectIds.indexOf(_0x52492a.id) : null
      };
    }).filter(_0xfb929b => _0xfb929b.root?.isObject3D);
  }
  sync() {
    const bridge = this.runtime.bridge;
    if (!bridge.scene?.isScene) {
      return;
    }
    const directorSceneSettings = normalizeDirectorSceneSettings(this.runtime.adapted.scene.directorSettings);
    this.settings = directorSceneSettings;
    if (!this.ground && bridge._ground?.material) {
      this.ground = new ThreeRuntime.Mesh(new ThreeRuntime.PlaneGeometry(1, 1), bridge._ground.material.clone());
      this.ground.rotation.x = -Math.PI / 2;
      this.ground.receiveShadow = true;
      bridge.scene.add(this.ground);
    }
    if (this.ground) {
      const _0x5422a1 = directorSceneSettings.groundHeight === 0 && directorSceneSettings.groundOpacity === 1;
      bridge.setGroundFillVisible(_0x5422a1 && directorSceneSettings.groundVisible && !this.runtime.adapted.scene.background?.imageUrl);
      const groundSize = this.runtime.adapted.scene.environment?.groundSize || 100;
      this.ground.scale.set(groundSize, groundSize, 1);
      this.ground.position.y = directorSceneSettings.groundHeight - 0.001;
      this.ground.visible = !_0x5422a1 && directorSceneSettings.groundVisible && !this.runtime.adapted.scene.background?.imageUrl;
      this.ground.material.opacity = directorSceneSettings.groundOpacity;
      this.ground.material.transparent = directorSceneSettings.groundOpacity < 1;
      this.ground.material.depthWrite = directorSceneSettings.groundOpacity >= 1;
    }
    this.syncMaterials(directorSceneSettings.displayMode);
    this.syncPanorama(directorSceneSettings.panorama);
    this.syncLabels(directorSceneSettings.labels);
    this.materialWaitStart ||= Date.now();
    if (directorSceneSettings.displayMode !== "solid" && Date.now() - this.materialWaitStart < 30000 && !this.materialTimer && [...(bridge._mannequinMap?.values() || [])].some(_0x14a8b3 => !_0x14a8b3.modelRoot && !_0x14a8b3.modelLoadError)) {
      this.materialTimer = setTimeout(() => {
        this.materialTimer = null;
        if (!this.runtime.disposed) {
          this.sync();
        }
      }, 100);
    }
  }
  syncLabels(_0x7e0b17) {
    if (!_0x7e0b17) {
      if (this.labelFrame != null) {
        cancelAnimationFrame(this.labelFrame);
      }
      this.labelFrame = null;
      this.labels?.remove();
      this.labels = null;
      return;
    }
    const domElement = this.runtime.bridge.renderer.domElement;
    const ownerDocument = domElement.ownerDocument;
    if (!this.labels) {
      this.labels = ownerDocument.createElement("div");
      this.labels.className = "storyboard-3d-director-labels";
      domElement.parentElement.append(this.labels);
    }
    const _0x23a10e = this.runtime.adapted.scene.objects.filter(_0x75105a => _0x75105a.visible !== false && _0x75105a.type !== "group");
    this.labels.replaceChildren(..._0x23a10e.map(_0x27bd53 => {
      const element = ownerDocument.createElement("span");
      element.textContent = _0x27bd53.name;
      element.dataset.objectId = _0x27bd53.id;
      return element;
    }));
    if (this.labelFrame != null) {
      return;
    }
    const _0x19a064 = () => {
      this.labelFrame = null;
      if (this.runtime.disposed || !this.labels?.isConnected) {
        return;
      }
      if (domElement.getClientRects().length) {
        const map = new Map(this.roots().map(_0x538484 => [_0x538484.id, _0x538484]));
        for (const _0x2122b7 of this.labels.children) {
          const _0x92770f = this.runtime.adapted.scene.objects.find(_0x10ba38 => _0x10ba38.id === _0x2122b7.dataset.objectId);
          const _0x45079c = map.get(_0x92770f?.id);
          const root = _0x45079c?.root;
          const matrix4 = new ThreeRuntime.Matrix4();
          if (_0x45079c?.instanceId != null) {
            root.getMatrixAt(_0x45079c.instanceId, matrix4);
            matrix4.premultiply(root.matrixWorld);
          }
          const _0x50b6c8 = _0x45079c?.instanceId != null ? new ThreeRuntime.Vector3().setFromMatrixPosition(matrix4).toArray() : root ? root.getWorldPosition(new ThreeRuntime.Vector3()).toArray() : _0x92770f?.transform.position;
          const _0x53337b = _0x50b6c8 && this.runtime.getDirectorViewport().project(_0x50b6c8);
          _0x2122b7.hidden = !_0x53337b;
          if (_0x53337b) {
            _0x2122b7.style.left = _0x53337b.x + "px";
            _0x2122b7.style.top = _0x53337b.y + "px";
          }
        }
      }
      this.labelFrame = requestAnimationFrame(_0x19a064);
    };
    this.labelFrame = requestAnimationFrame(_0x19a064);
  }
  syncMaterials(_0x5086a1) {
    const set = new Set();
    for (const {
      root: root
    } of this.roots()) {
      root.traverse(_0x1c7e2f => {
        if (!_0x1c7e2f.isMesh || !_0x1c7e2f.material) {
          return;
        }
        set.add(_0x1c7e2f);
        let _0x37e242 = this.materials.get(_0x1c7e2f);
        if (_0x5086a1 === "solid") {
          if (_0x37e242) {
            _0x1c7e2f.material = _0x37e242.original;
            _0x37e242.clones.forEach(_0x7b6c94 => _0x7b6c94.dispose());
            this.materials.delete(_0x1c7e2f);
          }
          return;
        }
        if (!_0x37e242) {
          const _0x174769 = Array.isArray(_0x1c7e2f.material) ? _0x1c7e2f.material : [_0x1c7e2f.material];
          _0x37e242 = {
            original: _0x1c7e2f.material,
            clones: _0x174769.map(_0x402ed3 => _0x402ed3.clone())
          };
          this.materials.set(_0x1c7e2f, _0x37e242);
          _0x1c7e2f.material = Array.isArray(_0x1c7e2f.material) ? _0x37e242.clones : _0x37e242.clones[0];
        }
        _0x1c7e2f.material = Array.isArray(_0x37e242.original) ? _0x37e242.clones : _0x37e242.clones[0];
        _0x37e242.clones.forEach((_0x473624, _0x7c971a) => {
          const _0x4f46ad = Array.isArray(_0x37e242.original) ? _0x37e242.original[_0x7c971a] : _0x37e242.original;
          _0x473624.transparent = _0x5086a1 === "transparent" || _0x4f46ad.transparent;
          _0x473624.opacity = _0x5086a1 === "transparent" ? 0.35 : _0x4f46ad.opacity;
          _0x473624.depthWrite = _0x5086a1 !== "transparent";
          if (_0x473624.color) {
            _0x473624.color.copy(_0x5086a1 === "clay" ? this.runtime.bridge._ground.material.color : _0x4f46ad.color);
          }
          if ("map" in _0x473624) {
            _0x473624.map = _0x5086a1 === "clay" ? null : _0x4f46ad.map;
          }
          _0x473624.needsUpdate = true;
        });
      });
    }
    for (const [_0x5088f8, _0x3a1640] of this.materials) {
      if (!set.has(_0x5088f8)) {
        _0x5088f8.material = _0x3a1640.original;
        _0x3a1640.clones.forEach(_0x3920d7 => _0x3920d7.dispose());
        this.materials.delete(_0x5088f8);
      }
    }
  }
  prepareMaterials() {
    for (const [_0x481170, _0x11a076] of this.materials) {
      _0x481170.material = _0x11a076.original;
    }
  }
  syncPanorama(_0x4546a7) {
    const _0x1dac1c = _0x4546a7.enabled ? _0x4546a7.assetId : "";
    if (this.sphere) {
      this.sphere.visible = Boolean(_0x1dac1c);
      this.sphere.scale.setScalar(_0x4546a7.radius);
      this.sphere.rotation.set(..._0x4546a7.rotation);
    }
    if (_0x1dac1c === this.assetId) {
      return;
    }
    this.assetId = _0x1dac1c;
    this.error = null;
    const _0x11eb93 = ++this.token;
    if (!_0x1dac1c) {
      this.pending = false;
      return;
    }
    this.pending = true;
    this.repository ||= createStoryboard3DBinaryAssetRepository();
    this.repository.get(_0x1dac1c).then(async _0x5f11e2 => {
      if (!_0x5f11e2) {
        throw new Error("全景素材不存在，请重新导入。");
      }
      const objectURL = URL.createObjectURL(_0x5f11e2.primaryFile.blob);
      try {
        const async = await new ThreeRuntime.TextureLoader().loadAsync(objectURL);
        if (_0x11eb93 !== this.token || this.runtime.disposed) {
          async.dispose();
          return;
        }
        async.colorSpace = ThreeRuntime.SRGBColorSpace;
        if (!this.sphere) {
          this.sphere = new ThreeRuntime.Mesh(new ThreeRuntime.SphereGeometry(1, 64, 32), new ThreeRuntime.MeshBasicMaterial({
            side: ThreeRuntime.BackSide,
            depthWrite: false
          }));
          this.sphere.renderOrder = -100;
          this.runtime.bridge.scene.add(this.sphere);
        }
        this.sphere.material.map?.dispose();
        this.sphere.material.map = async;
        this.sphere.material.needsUpdate = true;
        this.syncPanorama(this.settings.panorama);
        this.runtime.renderNow();
      } finally {
        URL.revokeObjectURL(objectURL);
      }
    }).catch(_0x586591 => {
      if (_0x11eb93 === this.token) {
        this.error = _0x586591;
      }
    }).finally(() => {
      if (_0x11eb93 === this.token) {
        this.pending = false;
        this.runtime._notifyVisualChange("panorama");
      }
    });
  }
  surfaceHeight(_0x2eb349, _0x59bed2, _0x23da13 = []) {
    const raycaster = new ThreeRuntime.Raycaster(new ThreeRuntime.Vector3(_0x2eb349, 10000, _0x59bed2), new ThreeRuntime.Vector3(0, -1, 0));
    const _0x16eec5 = this.roots(new Set(_0x23da13));
    const _0x22cd07 = _0x16eec5.flatMap(({
      root: _0x49ec5d,
      instanceId: _0x5dc7f1
    }) => {
      _0x49ec5d.updateMatrixWorld(true);
      return raycaster.intersectObject(_0x49ec5d, true).filter(_0x10d8df => _0x10d8df.object.isMesh && _0x10d8df.object.visible && (_0x5dc7f1 == null || _0x5dc7f1 === _0x10d8df.instanceId));
    }).sort((_0x2f35a3, _0x14d6d8) => _0x2f35a3.distance - _0x14d6d8.distance);
    return Math.max(this.settings?.groundHeight || 0, _0x22cd07[0]?.point.y ?? -Infinity);
  }
  obstacles(_0x6e3228 = []) {
    return this.roots(new Set(_0x6e3228)).map(({
      id: _0x38d61e,
      root: _0x4b073b,
      instanceId: _0x3ead86
    }) => {
      _0x4b073b.updateMatrixWorld(true);
      let _0x2dd872;
      if (_0x3ead86 != null) {
        _0x4b073b.geometry.computeBoundingBox();
        const matrix4 = new ThreeRuntime.Matrix4();
        _0x4b073b.getMatrixAt(_0x3ead86, matrix4);
        matrix4.premultiply(_0x4b073b.matrixWorld);
        _0x2dd872 = _0x4b073b.geometry.boundingBox.clone().applyMatrix4(matrix4);
      } else {
        _0x2dd872 = new ThreeRuntime.Box3().setFromObject(_0x4b073b);
      }
      return {
        id: _0x38d61e,
        min: _0x2dd872.min.toArray(),
        max: _0x2dd872.max.toArray()
      };
    });
  }
  dispose() {
    clearTimeout(this.materialTimer);
    this.syncLabels(false);
    this.token++;
    this.pending = false;
    for (const [_0x33cbca, _0x199117] of this.materials) {
      _0x33cbca.material = _0x199117.original;
      _0x199117.clones.forEach(_0x446697 => _0x446697.dispose());
    }
    this.materials.clear();
    for (const _0x5e5481 of [this.ground, this.sphere]) {
      _0x5e5481?.removeFromParent();
      _0x5e5481?.geometry.dispose();
      _0x5e5481?.material.map?.dispose();
      _0x5e5481?.material.dispose();
    }
    this.repository?.close();
  }
}
