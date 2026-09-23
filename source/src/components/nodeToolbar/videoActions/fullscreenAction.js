import { closeActiveVideoPreview, openVideoPreview } from "../../../modules/imagePreview.js";
export function bindVideoFullscreenAction(_0x26d8aa) {
  const {
    toolbarEl: toolbarEl,
    _getCurrentVideoUrl: _getCurrentVideoUrl,
    _getCurrentVideoPlaybackUrl: _getCurrentVideoPlaybackUrl
  } = _0x26d8aa;
  const element_327cc3 = toolbarEl.querySelector(".act-fullscreen");
  if (element_327cc3) {
    element_327cc3.addEventListener("click", event_ba7b1b => {
      event_ba7b1b.stopPropagation();
      if (closeActiveVideoPreview()) {
        return;
      }
      const _0x2b5e77 = _getCurrentVideoUrl();
      if (!_0x2b5e77) {
        return;
      }
      openVideoPreview(_0x2b5e77, {
        playbackUrl: _getCurrentVideoPlaybackUrl?.() || "",
        overlayDataset: {
          nodeToolbarVideoFullscreenOverlay: "true"
        }
      });
    });
  }
}
