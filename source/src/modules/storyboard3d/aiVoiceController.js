import { executeStoryboard3DAICommandPlan, generateStoryboard3DAICommandPlan, validateStoryboard3DAICommandPlan } from "./aiCommandAgent.js";
import { createStoryboard3DAssetLibrary } from "./assetLibrary.js";
import { STORYBOARD_3D_ACTIONS, STORYBOARD_3D_HAND_POSES } from "./characterRig.js";
import { cloneStoryboard3DProject, createDefaultStoryboard3DTransform, createStoryboard3DScene, createStoryboard3DShot, migrateStoryboard3DProject } from "./projectModel.js";
import { upsertStoryboard3DCameraKeyframe } from "./shotAnimation.js";
import { createStoryboard3DVoiceInputService } from "./voiceInputService.js";
import { executeDirectorAICommand } from "./directorAICommands.js";
const ACTION_IDS = new Set(STORYBOARD_3D_ACTIONS.map(_0x148d0d => _0x148d0d.id));
const HAND_POSE_IDS = new Set(STORYBOARD_3D_HAND_POSES.map(_0x4b69e5 => _0x4b69e5.id));
function normalizedText(_0x31453c) {
  return String(_0x31453c || "").trim();
}
function createId(_0x1fa7bc, _0x4761b5) {
  const _0x3213a3 = typeof _0x4761b5 === "function" ? _0x4761b5(_0x1fa7bc) : globalThis.crypto?.randomUUID?.();
  return normalizedText(_0x3213a3) || _0x1fa7bc + "_" + Date.now() + "_" + Math.random().toString(36).slice(2, 10);
}
function requireScene(_0x197740, _0x3257aa) {
  const _0x2496e4 = _0x197740.scenes.find(_0x4ab4d0 => _0x4ab4d0.id === _0x3257aa);
  if (!_0x2496e4) {
    throw new Error("Scene does not exist: " + _0x3257aa);
  }
  return _0x2496e4;
}
function requireObject(_0x5b7f92, _0x297ece) {
  const _0x582ba8 = _0x5b7f92.objects.find(_0x55fd0d => _0x55fd0d.id === _0x297ece);
  if (!_0x582ba8) {
    throw new Error("Object does not exist: " + _0x297ece);
  }
  return _0x582ba8;
}
function requireShot(_0x74c7a8, _0x3bbdd2) {
  const _0x5ec755 = _0x74c7a8.shots.find(_0x4a301b => _0x4a301b.id === _0x3bbdd2);
  if (!_0x5ec755) {
    throw new Error("Shot does not exist: " + _0x3bbdd2);
  }
  return _0x5ec755;
}
function activeShot(_0x468d8f) {
  return _0x468d8f.shots.find(_0x2756d5 => _0x2756d5.id === _0x468d8f.activeShotId) || _0x468d8f.shots[0] || null;
}
function mergeTransform(_0x166bbe, _0xb37c2d) {
  return {
    position: _0xb37c2d.position ? [..._0xb37c2d.position] : [..._0x166bbe.position],
    rotation: _0xb37c2d.rotation ? [..._0xb37c2d.rotation] : [..._0x166bbe.rotation],
    scale: _0xb37c2d.scale ? [..._0xb37c2d.scale] : [..._0x166bbe.scale]
  };
}
function resolveCamera(_0x2fa686, _0x3a4e1b) {
  const _0x512fea = _0x3a4e1b?.(_0x2fa686.id);
  if (_0x512fea) {
    return cloneStoryboard3DProject(_0x512fea);
  }
  return cloneStoryboard3DProject(activeShot(_0x2fa686)?.camera || {});
}
function sceneLayout(_0x4e96bc) {
  const _0x409bb0 = _0x4e96bc.objects.filter(_0x52a343 => _0x52a343.type !== "camera");
  return {
    sceneId: _0x4e96bc.id,
    name: _0x4e96bc.name,
    objectCount: _0x409bb0.length,
    objects: _0x409bb0.map(_0x48c60d => ({
      objectId: _0x48c60d.id,
      type: _0x48c60d.type,
      name: _0x48c60d.name,
      visible: _0x48c60d.visible,
      locked: _0x48c60d.locked,
      transform: cloneStoryboard3DProject(_0x48c60d.transform)
    }))
  };
}
function executeSafeTool(_0x345186, _0x462094, _0x33b805) {
  const {
    args: args,
    sceneId: sceneId,
    tool: tool
  } = _0x462094;
  if (tool === "createScene") {
    const storyboard3DScene = createStoryboard3DScene({
      name: args.name,
      now: _0x33b805.now,
      idFactory: _0x33b805.idFactory
    });
    _0x345186.scenes.push(storyboard3DScene);
    _0x345186.activeSceneId = storyboard3DScene.id;
    return {
      changed: true,
      result: {
        sceneId: storyboard3DScene.id
      }
    };
  }
  const _0x41ed95 = requireScene(_0x345186, sceneId);
  const _0x16760e = executeDirectorAICommand(_0x41ed95, tool, args);
  if (_0x16760e) {
    return _0x16760e;
  }
  if (tool === "getSceneLayout") {
    return {
      changed: false,
      result: sceneLayout(_0x41ed95)
    };
  }
  if (tool === "listShots") {
    return {
      changed: false,
      result: _0x41ed95.shots.map(_0x22e56f => ({
        shotId: _0x22e56f.id,
        name: _0x22e56f.name,
        description: _0x22e56f.description,
        camera: cloneStoryboard3DProject(_0x22e56f.camera)
      }))
    };
  }
  if (tool === "checkComposition") {
    const _0x2734a2 = activeShot(_0x41ed95);
    return {
      changed: false,
      result: {
        sceneId: _0x41ed95.id,
        shotId: _0x2734a2?.id || null,
        objectCount: _0x41ed95.objects.filter(_0x10d77e => _0x10d77e.visible !== false && _0x10d77e.type !== "camera").length,
        camera: _0x2734a2 ? cloneStoryboard3DProject(_0x2734a2.camera) : null
      }
    };
  }
  if (tool === "addProp") {
    const _0x1651a7 = _0x33b805.assetLibrary.find(args.assetId);
    if (!_0x1651a7) {
      throw new Error("Asset does not exist: " + args.assetId);
    }
    if (!["builtin", "pack"].includes(_0x1651a7.source?.kind)) {
      throw new Error("Asset is not available to the 3D Agent: " + args.assetId);
    }
    const _0x328881 = {
      id: createId("prop", _0x33b805.idFactory),
      type: "prop",
      name: args.name || _0x1651a7.name,
      assetId: _0x1651a7.source?.assetId || _0x1651a7.id,
      visible: true,
      locked: false,
      transform: mergeTransform(createDefaultStoryboard3DTransform(), args),
      castShadow: true,
      receiveShadow: true
    };
    _0x41ed95.objects.push(_0x328881);
    _0x33b805.usedAssetIds.add(args.assetId);
    return {
      changed: true,
      result: {
        objectId: _0x328881.id
      }
    };
  }
  if (tool === "addCharacter") {
    if (args.actionId && !ACTION_IDS.has(args.actionId)) {
      throw new Error("Character action does not exist: " + args.actionId);
    }
    const _0x1f5302 = {
      id: createId("character", _0x33b805.idFactory),
      type: "character",
      name: args.name || "Character",
      bodyPresetId: args.bodyPreset || args.assetId,
      ...(args.actionId ? {
        actionId: args.actionId
      } : {}),
      visible: true,
      locked: false,
      transform: mergeTransform(createDefaultStoryboard3DTransform(), args)
    };
    _0x41ed95.objects.push(_0x1f5302);
    return {
      changed: true,
      result: {
        objectId: _0x1f5302.id
      }
    };
  }
  if (tool === "addLight") {
    const _0x3b1adc = {
      id: createId("light", _0x33b805.idFactory),
      type: "light",
      name: args.lightType + " light",
      lightType: args.lightType,
      color: args.color || "#ffffff",
      intensity: args.intensity,
      visible: true,
      locked: false,
      transform: {
        ...createDefaultStoryboard3DTransform(),
        position: [...args.position]
      },
      castShadow: args.lightType !== "ambient"
    };
    _0x41ed95.objects.push(_0x3b1adc);
    return {
      changed: true,
      result: {
        objectId: _0x3b1adc.id
      }
    };
  }
  if (tool === "deleteObject") {
    const _0x4adfa5 = requireObject(_0x41ed95, args.objectId);
    if (_0x4adfa5.locked) {
      throw new Error("Object is locked: " + _0x4adfa5.id);
    }
    _0x41ed95.objects = _0x41ed95.objects.filter(_0x4cd000 => _0x4cd000.id !== _0x4adfa5.id);
    return {
      changed: true,
      result: {
        objectId: _0x4adfa5.id
      }
    };
  }
  if (tool === "updateObject") {
    const _0x381c5c = requireObject(_0x41ed95, args.objectId);
    if (_0x381c5c.locked && args.locked !== false) {
      throw new Error("Object is locked: " + _0x381c5c.id);
    }
    if (args.name) {
      _0x381c5c.name = args.name;
    }
    if (typeof args.visible === "boolean") {
      _0x381c5c.visible = args.visible;
    }
    if (typeof args.locked === "boolean") {
      _0x381c5c.locked = args.locked;
    }
    _0x381c5c.transform = mergeTransform(_0x381c5c.transform, args);
    return {
      changed: true,
      result: {
        objectId: _0x381c5c.id
      }
    };
  }
  if (tool === "setCharacterAction") {
    const _0x9c4a11 = requireObject(_0x41ed95, args.objectId);
    if (_0x9c4a11.type !== "character") {
      throw new Error("Object is not a character: " + _0x9c4a11.id);
    }
    if (_0x9c4a11.locked) {
      throw new Error("Object is locked: " + _0x9c4a11.id);
    }
    if (!ACTION_IDS.has(args.actionId)) {
      throw new Error("Character action does not exist: " + args.actionId);
    }
    _0x9c4a11.actionId = args.actionId;
    _0x9c4a11.actionTime = 0;
    return {
      changed: true,
      result: {
        objectId: _0x9c4a11.id,
        actionId: _0x9c4a11.actionId
      }
    };
  }
  if (tool === "setHandPose") {
    const _0x4a5128 = requireObject(_0x41ed95, args.objectId);
    if (_0x4a5128.type !== "character") {
      throw new Error("Object is not a character: " + _0x4a5128.id);
    }
    if (_0x4a5128.locked) {
      throw new Error("Object is locked: " + _0x4a5128.id);
    }
    if (!HAND_POSE_IDS.has(args.poseId)) {
      throw new Error("Hand pose does not exist: " + args.poseId);
    }
    _0x4a5128[args.hand === "right" ? "rightHandPoseId" : "leftHandPoseId"] = args.poseId;
    return {
      changed: true,
      result: {
        objectId: _0x4a5128.id,
        hand: args.hand,
        poseId: args.poseId
      }
    };
  }
  if (tool === "adjustCamera") {
    const _0x568d7e = activeShot(_0x41ed95);
    if (!_0x568d7e) {
      throw new Error("Scene has no shot: " + _0x41ed95.id);
    }
    _0x568d7e.camera = {
      ..._0x568d7e.camera,
      position: [...args.position],
      target: [...args.target],
      focalLength: args.focalLength
    };
    _0x568d7e.animation = upsertStoryboard3DCameraKeyframe(_0x568d7e.animation, {
      time: 0,
      camera: _0x568d7e.camera
    });
    _0x568d7e.updatedAt = _0x33b805.now;
    return {
      changed: true,
      result: {
        shotId: _0x568d7e.id
      }
    };
  }
  if (tool === "addShot") {
    const camera = resolveCamera(_0x41ed95, _0x33b805.readCurrentCamera);
    const storyboard3DShot = createStoryboard3DShot({
      sceneId: _0x41ed95.id,
      name: args.name,
      description: args.description,
      camera: camera,
      order: _0x41ed95.shots.length,
      now: _0x33b805.now,
      idFactory: _0x33b805.idFactory
    });
    _0x41ed95.shots.push(storyboard3DShot);
    _0x41ed95.activeShotId = storyboard3DShot.id;
    return {
      changed: true,
      result: {
        shotId: storyboard3DShot.id
      }
    };
  }
  if (tool === "updateShot") {
    const _0x24ba7c = requireShot(_0x41ed95, args.shotId);
    if (args.name) {
      _0x24ba7c.name = args.name;
    }
    if (args.description) {
      _0x24ba7c.description = args.description;
    }
    if (args.focalLength != null) {
      _0x24ba7c.camera.focalLength = args.focalLength;
      _0x24ba7c.animation = upsertStoryboard3DCameraKeyframe(_0x24ba7c.animation, {
        time: 0,
        camera: _0x24ba7c.camera
      });
    }
    _0x24ba7c.updatedAt = _0x33b805.now;
    return {
      changed: true,
      result: {
        shotId: _0x24ba7c.id
      }
    };
  }
  throw new Error("Unsupported safe storyboard tool: " + tool);
}
export class Storyboard3DToolExecutionError extends Error {
  constructor(_0x26ab35, {
    command: _0x38b42d,
    cause: _0x3ed999
  } = {}) {
    super(_0x26ab35, {
      cause: _0x3ed999
    });
    this.name = "Storyboard3DToolExecutionError";
    this.commandId = _0x38b42d?.commandId || null;
    this.tool = _0x38b42d?.tool || null;
  }
}
export function createStoryboard3DSafeToolExecutor({
  projectStore: _0x1d2e87,
  assetLibrary = createStoryboard3DAssetLibrary(),
  idFactory: _0x3a647e,
  now = () => Date.now(),
  readCurrentCamera: _0x12977d
} = {}) {
  if (typeof _0x1d2e87?.getSnapshot !== "function") {
    throw new TypeError("A storyboard project store is required");
  }
  const replaceProject = _0x1d2e87.replaceProject || _0x1d2e87.load;
  if (typeof replaceProject !== "function") {
    throw new TypeError("The storyboard project store must support project replacement");
  }
  return async function _0x503680(_0x4200c3, _0x29f550 = {}) {
    const snapshot = _0x1d2e87.getSnapshot();
    const _0x2926df = validateStoryboard3DAICommandPlan({
      transactionId: _0x29f550.transactionId || createId("transaction", _0x3a647e),
      commands: _0x4200c3
    }, {
      sceneIds: snapshot.scenes.map(_0x456f39 => _0x456f39.id)
    });
    const _0x311af2 = cloneStoryboard3DProject(snapshot);
    const _0x2f5e01 = [];
    const set = new Set();
    let _0x225e66 = false;
    const _0x5aa89f = now();
    for (const _0x128af7 of _0x2926df.commands) {
      try {
        const _0x2522f8 = executeSafeTool(_0x311af2, _0x128af7, {
          assetLibrary: assetLibrary,
          idFactory: _0x3a647e,
          now: _0x5aa89f,
          readCurrentCamera: _0x12977d,
          usedAssetIds: set
        });
        _0x225e66 ||= _0x2522f8.changed;
        _0x2f5e01.push({
          commandId: _0x128af7.commandId,
          tool: _0x128af7.tool,
          changed: _0x2522f8.changed,
          result: _0x2522f8.result
        });
      } catch (error_cdf259) {
        throw new Storyboard3DToolExecutionError("3D command failed: " + _0x128af7.tool + ": " + (error_cdf259?.message || String(error_cdf259)), {
          command: _0x128af7,
          cause: error_cdf259
        });
      }
    }
    let _0x4d305f = snapshot;
    if (_0x225e66) {
      _0x311af2.updatedAt = _0x5aa89f;
      _0x4d305f = migrateStoryboard3DProject(_0x311af2, {
        now: _0x5aa89f,
        idFactory: _0x3a647e
      });
      replaceProject.call(_0x1d2e87, _0x4d305f, "ai-transaction:" + _0x2926df.transactionId);
      set.forEach(_0x1a9fd9 => assetLibrary.markUsed(_0x1a9fd9));
    }
    return {
      ok: true,
      transactionId: _0x2926df.transactionId,
      changed: _0x225e66,
      commands: _0x2f5e01,
      project: cloneStoryboard3DProject(_0x4d305f)
    };
  };
}
function resolveOption(_0xa23a7f) {
  if (typeof _0xa23a7f === "function") {
    return _0xa23a7f();
  } else {
    return _0xa23a7f;
  }
}
export class Storyboard3DAIVoiceController {
  constructor({
    projectStore: _0x26141c,
    model: _0x65c4c5,
    provider: _0x512f38,
    request: _0xe6308,
    executeTransaction: _0x4b3431,
    assetLibrary: _0x30bbe9,
    idFactory: _0x17d840,
    now: _0x1b2972,
    readCurrentCamera: _0x1f9223,
    voiceServiceFactory = createStoryboard3DVoiceInputService,
    windowObject = globalThis.window,
    onStateChange: _0x5605d7,
    onTranscript: _0x1a0c45,
    onPlan: _0x5248ac,
    onExecution: _0x2860eb,
    onError: _0x146d28
  } = {}) {
    if (typeof _0x26141c?.getSnapshot !== "function") {
      throw new TypeError("A storyboard project store is required");
    }
    this.projectStore = _0x26141c;
    this.assetLibrary = _0x30bbe9 || createStoryboard3DAssetLibrary();
    this.model = _0x65c4c5;
    this.provider = _0x512f38;
    this.request = _0xe6308;
    this.executeTransaction = _0x4b3431 || createStoryboard3DSafeToolExecutor({
      projectStore: _0x26141c,
      assetLibrary: this.assetLibrary,
      idFactory: _0x17d840,
      now: _0x1b2972,
      readCurrentCamera: _0x1f9223
    });
    this.onStateChange = _0x5605d7;
    this.onTranscript = _0x1a0c45;
    this.onPlan = _0x5248ac;
    this.onExecution = _0x2860eb;
    this.onError = _0x146d28;
    this.state = {
      status: "idle",
      instruction: "",
      interimTranscript: "",
      plan: null,
      execution: null,
      error: null
    };
    this.runToken = 0;
    this.voiceService = voiceServiceFactory({
      windowObject: windowObject,
      onStateChange: _0x287b27 => this._handleVoiceState(_0x287b27),
      onTranscript: _0x4b8db0 => this._handleTranscript(_0x4b8db0),
      onError: _0x30436e => this._fail(_0x30436e)
    });
  }
  _setState(_0x4eed5c, _0x16733a) {
    this.state = {
      ...this.state,
      ..._0x4eed5c
    };
    const snapshot = this.getSnapshot();
    this.onStateChange?.(snapshot, {
      reason: _0x16733a
    });
    return snapshot;
  }
  _handleVoiceState(_0x806825) {
    if (["starting", "listening", "transcribing", "stopping"].includes(_0x806825.state)) {
      this._setState({
        status: _0x806825.state,
        error: null
      }, "voice-" + _0x806825.state);
    } else if (this.state.status !== "planning" && this.state.status !== "executing") {
      this._setState({
        status: "idle"
      }, "voice-idle");
    }
  }
  _handleTranscript(_0x126d68) {
    this._setState({
      instruction: _0x126d68.transcript,
      interimTranscript: _0x126d68.interimText || "",
      error: null
    }, "voice-transcript");
    this.onTranscript?.(_0x126d68);
  }
  _fail(_0x9f188d) {
    const _0x4616a8 = _0x9f188d instanceof Error ? _0x9f188d : new Error(_0x9f188d?.message || String(_0x9f188d));
    this._setState({
      status: "error",
      error: _0x4616a8
    }, "error");
    this.onError?.(_0x4616a8);
    return _0x4616a8;
  }
  setInstruction(_0x2b1e91) {
    return this._setState({
      instruction: normalizedText(_0x2b1e91),
      interimTranscript: "",
      error: null
    }, "set-instruction");
  }
  startVoice(_0x4ba8d4) {
    return this.voiceService.start(_0x4ba8d4);
  }
  stopVoice() {
    return this.voiceService.stop();
  }
  abortVoice() {
    return this.voiceService.abort();
  }
  async plan({
    instruction = this.state.instruction,
    model: _0x13dd1e,
    provider: _0x127153
  } = {}) {
    const _0x5812ee = ++this.runToken;
    this._setState({
      status: "planning",
      error: null,
      execution: null
    }, "planning");
    try {
      const storyboard3DAICommandPlan = await generateStoryboard3DAICommandPlan({
        instruction: instruction,
        project: this.projectStore.getSnapshot(),
        model: normalizedText(_0x13dd1e || resolveOption(this.model)),
        provider: normalizedText(_0x127153 || resolveOption(this.provider)),
        ...(this.request ? {
          request: this.request
        } : {}),
        assetLibrary: this.assetLibrary,
        onProgress: _0xc8591 => this.onStateChange?.(this.getSnapshot(), {
          reason: _0xc8591.stage,
          progress: _0xc8591
        })
      });
      if (_0x5812ee !== this.runToken) {
        return null;
      }
      this._setState({
        status: "ready",
        plan: storyboard3DAICommandPlan
      }, "plan-ready");
      this.onPlan?.(storyboard3DAICommandPlan);
      return storyboard3DAICommandPlan;
    } catch (error_45b9d6) {
      if (_0x5812ee !== this.runToken) {
        return null;
      }
      throw this._fail(error_45b9d6);
    }
  }
  async executePlan(_0x514ec7 = this.state.plan) {
    if (!_0x514ec7) {
      throw this._fail(new Error("No 3D command plan is ready"));
    }
    const _0x596b39 = ++this.runToken;
    this._setState({
      status: "executing",
      error: null
    }, "executing");
    try {
      const _0x54f4f5 = await executeStoryboard3DAICommandPlan(_0x514ec7, {
        executeTransaction: this.executeTransaction
      });
      if (_0x596b39 !== this.runToken) {
        return null;
      }
      this._setState({
        status: "completed",
        plan: _0x54f4f5,
        execution: _0x54f4f5.execution
      }, "completed");
      this.onExecution?.(_0x54f4f5.execution, _0x54f4f5);
      return _0x54f4f5;
    } catch (error_41f993) {
      if (_0x596b39 !== this.runToken) {
        return null;
      }
      throw this._fail(error_41f993);
    }
  }
  async submit(_0x10c0ba = {}) {
    const _0x341f2a = await this.plan(_0x10c0ba);
    if (!_0x341f2a) {
      return null;
    }
    return this.executePlan(_0x341f2a);
  }
  cancel() {
    this.runToken += 1;
    this.abortVoice();
    return this._setState({
      status: "idle",
      error: null
    }, "cancel");
  }
  getSnapshot() {
    return {
      ...this.state,
      plan: this.state.plan ? cloneStoryboard3DProject(this.state.plan) : null,
      execution: this.state.execution ? cloneStoryboard3DProject(this.state.execution) : null,
      voiceSupported: this.voiceService.isSupported?.() === true
    };
  }
  destroy() {
    this.runToken += 1;
    this.voiceService.destroy?.();
    this._setState({
      status: "idle"
    }, "destroy");
  }
}
export function createStoryboard3DAIVoiceController(_0x5a715d) {
  return new Storyboard3DAIVoiceController(_0x5a715d);
}
