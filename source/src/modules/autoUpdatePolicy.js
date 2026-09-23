export const AUTO_UPDATE_PRIMARY_ACTIONS = Object.freeze({
  CLOSE: "close",
  INSTALL_DESKTOP: "install-desktop",
  RETRY_DESKTOP: "retry-desktop",
  DOWNLOAD_DESKTOP: "download-desktop",
  HOT_APPLY: "hot-apply",
  UNAVAILABLE: "unavailable"
});
export function resolveAutoUpdatePrimaryAction(_0x37bb14 = {}, {
  desktopUpdaterAvailable = false
} = {}) {
  if (_0x37bb14.previewOnly || !_0x37bb14.hasUpdate) {
    return AUTO_UPDATE_PRIMARY_ACTIONS.CLOSE;
  }
  if (_0x37bb14.installDownloadedUpdate) {
    return AUTO_UPDATE_PRIMARY_ACTIONS.INSTALL_DESKTOP;
  }
  if (_0x37bb14.retryDesktopDownload) {
    return AUTO_UPDATE_PRIMARY_ACTIONS.RETRY_DESKTOP;
  }
  if (_0x37bb14.startDesktopDownload || desktopUpdaterAvailable) {
    return AUTO_UPDATE_PRIMARY_ACTIONS.DOWNLOAD_DESKTOP;
  }
  if (_0x37bb14.canHotApply) {
    return AUTO_UPDATE_PRIMARY_ACTIONS.HOT_APPLY;
  }
  return AUTO_UPDATE_PRIMARY_ACTIONS.UNAVAILABLE;
}
export async function ensureDesktopUpdateAvailable(_0x252941) {
  const updateState = await _0x252941.getUpdateState();
  if (updateState?.state === "available" || updateState?.state === "downloaded" || updateState?.state === "error" && updateState?.latestInfo) {
    return updateState;
  }
  const _0x29172a = await _0x252941.checkForUpdates();
  if (_0x29172a?.skipped || _0x29172a?.ok === false) {
    throw new Error("desktop updater unavailable");
  }
  const updateState2 = await _0x252941.getUpdateState();
  if (updateState2?.state !== "available" && updateState2?.state !== "downloaded" && (updateState2?.state !== "error" || !updateState2?.latestInfo)) {
    throw new Error("desktop update not available");
  }
  return updateState2;
}
