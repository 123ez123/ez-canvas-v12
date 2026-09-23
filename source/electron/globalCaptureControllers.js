import { createGlobalCaptureWindowController } from "./globalCaptureWindowController.js";
import { createGlobalTextPresetShortcutController } from "./globalTextPresetShortcutController.js";
import { createSelectedTextCaptureController } from "./selectedTextCapture.js";
export function createGlobalCaptureControllers({
  dirname: _0x4f993b,
  accelerator = "Alt+C",
  focusCanvas: _0x296a5e,
  getMainWindow: _0x2e402a,
  logDiagnosticEvent: _0x43c16a,
  selectedTextCaptureController = null
} = {}) {
  let _0xa6b212 = null;
  const selectedTextCaptureController2 = selectedTextCaptureController || createSelectedTextCaptureController({
    onKeyReleased: _0x1eb990 => _0xa6b212?.releaseShortcutKey(_0x1eb990)
  });
  const globalCaptureWindowController = createGlobalCaptureWindowController({
    dirname: _0x4f993b,
    onAction: (_0x24f3b9, _0x42af1b) => _0xa6b212?.dispatchCaptureAction?.(_0x24f3b9, _0x42af1b) || {
      ok: false,
      reason: "controller-unavailable"
    },
    logDiagnosticEvent: _0x43c16a
  });
  _0xa6b212 = createGlobalTextPresetShortcutController({
    accelerator: accelerator,
    copySelectedText: selectedTextCaptureController2.capture,
    hasKeyReleaseTracking: () => selectedTextCaptureController2.isKeyReleaseTrackingAvailable?.() === true,
    focusCanvas: _0x296a5e,
    getMainWindow: _0x2e402a,
    showCapturePanel: globalCaptureWindowController.show,
    hideCapturePanel: globalCaptureWindowController.hide,
    isCapturePanelVisible: globalCaptureWindowController.isVisible,
    logDiagnosticEvent: _0x43c16a
  });
  const _0x2a5ed6 = {
    ...globalCaptureWindowController,
    prewarm: () => Promise.all([globalCaptureWindowController.prewarm(), selectedTextCaptureController2.prewarm()]),
    destroy: () => {
      _0xa6b212.destroy();
      selectedTextCaptureController2.destroy();
      globalCaptureWindowController.destroy();
    }
  };
  return {
    globalCaptureWindowController: _0x2a5ed6,
    globalTextPresetShortcutController: _0xa6b212
  };
}
