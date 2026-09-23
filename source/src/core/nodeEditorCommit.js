export const NODE_EDITOR_COMMIT_EVENT = "node-editor-before-commit";
export function deferNodeEditorCommit(_0x4868d2, _0x40785c, _0x277cc4) {
  if (!_0x4868d2?.dispatchEvent || typeof CustomEvent === "undefined") {
    return false;
  }
  const customEvent = new CustomEvent(NODE_EDITOR_COMMIT_EVENT, {
    bubbles: true,
    cancelable: true,
    detail: {
      key: _0x40785c,
      commit: _0x277cc4
    }
  });
  _0x4868d2.dispatchEvent(customEvent);
  return customEvent.defaultPrevented;
}
