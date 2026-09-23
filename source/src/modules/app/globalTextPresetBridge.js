import { openQuickCapturePromptPresetDraft } from "../promptPresets.js";
import NodeRuntimeRegistryDefault from "../../core/nodeRuntimeRegistry.js";
import AppStoreDefault from "../../core/stores/appStore.js";
import { createGlobalCaptureReceiver } from "./globalCaptureReceiver.js";
const COPY_FAILURE_REASONS = new Set(["no-selection", "no-selected-text", "copy-command-failed", "copy-command-timeout", "unsupported-platform", "capture-failed"]);
const NODE_ACTION_CONFIGS = Object.freeze({
  "source-text": {
    type: "source-text",
    textField: "content",
    nameKey: "globalCapture.nodeNames.sourceText"
  },
  "ai-text": {
    type: "ai-text",
    textField: "prompt",
    nameKey: "globalCapture.nodeNames.aiText"
  },
  "ai-image": {
    type: "ai-image",
    textField: "prompt",
    nameKey: "globalCapture.nodeNames.aiImage"
  },
  "ai-video": {
    type: "ai-video",
    textField: "prompt",
    nameKey: "globalCapture.nodeNames.aiVideo"
  }
});
const DEFAULT_MOUNT_ATTEMPTS = 30;
const DEFAULT_MOUNT_DELAY_MS = 16;
function getCommandFailureMessage(_0xf14e8f) {
  return String(_0xf14e8f?.message || _0xf14e8f?.errorCode || _0xf14e8f?.error || "").trim();
}
function waitForNextFrame(_0x5a8821) {
  return new Promise(_0x528ead => {
    let _0xf91add = false;
    const _0x250094 = () => {
      if (_0xf91add) {
        return;
      }
      _0xf91add = true;
      clearTimeout(_0x2c43e0);
      _0x528ead();
    };
    const _0x2c43e0 = setTimeout(_0x250094, DEFAULT_MOUNT_DELAY_MS);
    if (typeof _0x5a8821 === "function") {
      _0x5a8821(_0x250094);
      return;
    }
    if (typeof globalThis.requestAnimationFrame === "function") {
      globalThis.requestAnimationFrame(_0x250094);
      return;
    }
  });
}
export async function waitForGlobalCaptureNodeMounted({
  nodeId: _0x3a9bf2,
  isNodeMounted: _0x8be3a6,
  scheduleFrame: _0xdd97d5,
  attempts = DEFAULT_MOUNT_ATTEMPTS
} = {}) {
  const _0x3416c8 = String(_0x3a9bf2 || "").trim();
  if (!_0x3416c8 || typeof _0x8be3a6 !== "function") {
    return false;
  }
  for (let _0x161706 = 0; _0x161706 < attempts; _0x161706 += 1) {
    if (_0x8be3a6(_0x3416c8) === true) {
      return true;
    }
    await waitForNextFrame(_0xdd97d5);
  }
  return false;
}
export function installGlobalTextPresetBridge({
  textPresetApi: _0x4ae86f,
  showToast: _0x4f56d2,
  translate: _0xa44866,
  openDraft = openQuickCapturePromptPresetDraft,
  executeCanvasCommand: _0x3c58a6,
  isNodeMounted = _0x3d23f0 => globalThis.window?.v2Renderer?.isNodeMounted?.(_0x3d23f0) === true,
  isNodeGenerationReady = _0x398e2e => typeof NodeRuntimeRegistryDefault.resolve(_0x398e2e, {
    store: AppStoreDefault
  })?.runGeneration === "function",
  scheduleFrame = _0x3834c2 => {
    if (typeof globalThis.window?.requestAnimationFrame === "function") {
      globalThis.window.requestAnimationFrame(_0x3834c2);
      return;
    }
    globalThis.setTimeout?.(_0x3834c2, DEFAULT_MOUNT_DELAY_MS);
  },
  consoleObject = console,
  getCanvasIdentity = () => ""
} = {}) {
  if (!_0x4ae86f) {
    return () => {};
  }
  let _0x2298c6 = false;
  const _0x13f3ff = typeof _0xa44866 === "function" ? _0xa44866 : (_0x32f8b7, _0x6ba5ac = {}) => String(_0x32f8b7 || "").replace(/\{(\w+)\}/g, (_0x499237, _0x1ffee9) => _0x6ba5ac[_0x1ffee9] || "");
  async function _0xf6d442(_0x287fa3) {
    const _0x3b6c8b = await openDraft(_0x287fa3);
    if (!_0x3b6c8b?.hasConfiguredDefault) {
      _0x4f56d2?.(_0x13f3ff("globalTextPreset.defaultMissing"), "warn");
    }
    return {
      ok: true
    };
  }
  async function _0x4da005(_0x591d11, _0x573999) {
    const _0x43127b = NODE_ACTION_CONFIGS[_0x591d11];
    if (!_0x43127b || typeof _0x3c58a6 !== "function") {
      return {
        ok: false,
        reason: "canvas-command-unavailable"
      };
    }
    const _0x514f1e = await _0x3c58a6("node.create", {
      type: _0x43127b.type,
      name: _0x13f3ff(_0x43127b.nameKey),
      [_0x43127b.textField]: _0x573999,
      placement: "viewport-center-sequence",
      sequenceKey: "global-capture"
    });
    if (_0x514f1e?.ok === false) {
      return {
        ok: false,
        reason: getCommandFailureMessage(_0x514f1e) || "node-create-failed",
        retryable: Boolean(_0x514f1e.errorCode && _0x514f1e.errorCode !== "COMMAND_EXECUTION_FAILED")
      };
    }
    const _0x52be82 = String(_0x514f1e?.result?.nodeId || _0x514f1e?.result?.node?.id || "").trim();
    if (_0x52be82) {
      return {
        ok: true,
        nodeId: _0x52be82,
        result: _0x514f1e
      };
    } else {
      return {
        ok: false,
        reason: "node-id-missing"
      };
    }
  }
  async function _0x5efd44(_0xc54b5d, _0x4c857d) {
    const _0x5f52fc = await waitForGlobalCaptureNodeMounted({
      nodeId: _0xc54b5d,
      isNodeMounted: _0x45b624 => !_0x4c857d() || isNodeGenerationReady(_0x45b624) || isNodeMounted(_0x45b624),
      scheduleFrame: scheduleFrame
    });
    if (!_0x4c857d()) {
      return {
        ok: false,
        reason: "canvas-changed"
      };
    }
    if (!_0x5f52fc) {
      return {
        ok: false,
        reason: "node-not-ready"
      };
    }
    const _0x1502f1 = await _0x3c58a6("generation.run", {
      nodeId: _0xc54b5d
    });
    if (_0x1502f1?.ok === false) {
      return {
        ok: false,
        reason: getCommandFailureMessage(_0x1502f1) || "generation-failed"
      };
    } else {
      return {
        ok: true,
        result: _0x1502f1
      };
    }
  }
  async function _0x11dcdc(_0x487670 = {}) {
    const canvasIdentity = getCanvasIdentity();
    const _0x28c1d1 = () => !_0x2298c6 && canvasIdentity === getCanvasIdentity();
    const _0x2eb6ff = String(_0x487670?.text || "").trim();
    if (!_0x2eb6ff) {
      _0x4f56d2?.(_0x13f3ff("globalTextPreset.noSelectedText"), "warn");
      return {
        ok: false,
        reason: "no-selected-text",
        retryable: true
      };
    }
    const _0x1db9c1 = String(_0x487670?.actionId || "").trim();
    try {
      if (_0x1db9c1 === "preset-draft") {
        return await _0xf6d442(_0x2eb6ff);
      }
      if (!NODE_ACTION_CONFIGS[_0x1db9c1]) {
        _0x4f56d2?.(_0x13f3ff("globalCapture.unsupportedAction"), "error");
        return {
          ok: false,
          reason: "unsupported-action",
          retryable: false
        };
      }
      const _0x320f64 = _0x487670?.runImmediately === true && _0x1db9c1 !== "source-text";
      if (_0x320f64) {
        _0x4f56d2?.(_0x13f3ff("globalCapture.preparingGeneration"), "info");
      }
      const response_56ba16 = await _0x4da005(_0x1db9c1, _0x2eb6ff);
      if (!_0x28c1d1()) {
        return {
          ok: response_56ba16.ok,
          reason: response_56ba16.reason,
          retryable: false
        };
      }
      if (!response_56ba16.ok) {
        _0x4f56d2?.(_0x13f3ff("globalCapture.actionFailed", {
          reason: response_56ba16.reason
        }), "error");
        return response_56ba16;
      }
      if (!_0x320f64) {
        _0x4f56d2?.(_0x13f3ff("globalCapture.nodeAdded"), "success");
        return {
          ok: true
        };
      }
      _0x5efd44(response_56ba16.nodeId, _0x28c1d1).then(response_5c3567 => {
        if (!_0x28c1d1()) {
          return;
        }
        _0x4f56d2?.(response_5c3567.ok ? _0x13f3ff("globalCapture.generationStarted") : _0x13f3ff("globalCapture.generationFailed", {
          reason: response_5c3567.reason
        }), response_5c3567.ok ? "success" : "error");
      }).catch(_0x53ae73 => {
        if (_0x28c1d1()) {
          _0x4f56d2?.(_0x13f3ff("globalCapture.generationFailed", {
            reason: String(_0x53ae73?.message || _0x53ae73)
          }), "error");
        }
      });
      return {
        ok: true
      };
    } catch (error_1a977c) {
      consoleObject.error?.("[globalCapture] failed to handle selected text", error_1a977c);
      _0x4f56d2?.(_0x13f3ff("globalCapture.actionFailed", {
        reason: String(error_1a977c?.message || error_1a977c || "")
      }), "error");
      return {
        ok: false,
        reason: String(error_1a977c?.message || error_1a977c || ""),
        retryable: false
      };
    }
  }
  const _0x28c306 = [];
  const globalCaptureReceiver = createGlobalCaptureReceiver({
    api: _0x4ae86f,
    handle: _0x11dcdc
  });
  const _0xaf3d70 = _0x4ae86f.onSelectedText?.((_0x3de293 = {}) => globalCaptureReceiver.receive(_0x3de293));
  if (typeof _0xaf3d70 === "function") {
    _0x28c306.push(_0xaf3d70);
  }
  const _0x371f30 = _0x4ae86f.onGlobalShortcutStatus?.((_0x4ac5ef = {}) => {
    if (_0x4ac5ef?.registered === false && _0x4ac5ef?.reason === "registration-failed") {
      _0x4f56d2?.(_0x13f3ff("globalTextPreset.shortcutRegistrationFailed", {
        accelerator: _0x4ac5ef?.accelerator || "Alt+C"
      }), "warn");
      return;
    }
    if (_0x4ac5ef?.registered === true && COPY_FAILURE_REASONS.has(_0x4ac5ef?.reason)) {
      _0x4f56d2?.(_0x13f3ff("globalTextPreset.noSelectedText"), "warn");
    }
  });
  if (typeof _0x371f30 === "function") {
    _0x28c306.push(_0x371f30);
  }
  return () => {
    _0x2298c6 = true;
    globalCaptureReceiver.dispose();
    _0x28c306.forEach(_0xaa088e => _0xaa088e());
  };
}
