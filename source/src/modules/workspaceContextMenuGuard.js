export function containWorkspaceContextMenu(event_1d77c1) {
  if (!event_1d77c1) {
    return false;
  }
  event_1d77c1.preventDefault?.();
  event_1d77c1.stopPropagation?.();
  return true;
}