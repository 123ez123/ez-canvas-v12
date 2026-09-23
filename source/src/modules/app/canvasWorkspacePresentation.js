import { createWorkspacePresentationLifecycle } from "../workspacePresentationLifecycle.js";
export function createCanvasWorkspacePresentation({
  root: _0x574b68,
  renderer: _0x3ec695,
  warmup: _0x595e7d
} = {}) {
  const workspacePresentationLifecycle = createWorkspacePresentationLifecycle({
    getRoot: () => _0x574b68,
    initiallyActive: true
  });
  return {
    setPresentationActive(_0x17a154) {
      _0x3ec695.setPresentationActive(_0x17a154);
      _0x595e7d?.setPresentationActive?.(_0x17a154);
      if (_0x17a154) {
        workspacePresentationLifecycle.activate();
      } else {
        workspacePresentationLifecycle.deactivate();
      }
    },
    destroy() {
      workspacePresentationLifecycle.dispose();
    }
  };
}
