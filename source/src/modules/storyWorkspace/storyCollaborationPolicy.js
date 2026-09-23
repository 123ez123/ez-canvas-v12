export function isStoryCollaborationProject(_0x11759f) {
  const stage = _0x11759f?.project?.collaboration?.stage;
  return stage === "writing" || stage === "confirmed";
}
