export function createVideoRangeTimelineView({
  documentRef = globalThis.document,
  thumbnailCount = 10,
  labelText = "0.00s"
} = {}) {
  if (!documentRef?.createElement) {
    throw new Error("Video range timeline requires a document");
  }
  const element = documentRef.createElement("div");
  element.className = "v2-video-cliptrack";
  element.dataset.videoRangeTimeline = "";
  const element2 = documentRef.createElement("div");
  element2.className = "v2-video-clipticks";
  const element3 = documentRef.createElement("div");
  element3.className = "v2-video-clipthumbs";
  const _0x5f0711 = [];
  const _0x30e4e1 = Math.max(1, Math.trunc(Number(thumbnailCount) || 0));
  for (let _0x49821d = 0; _0x49821d < _0x30e4e1; _0x49821d += 1) {
    const element4 = documentRef.createElement("div");
    element4.className = "v2-video-clipthumb";
    element3.appendChild(element4);
    _0x5f0711.push(element4);
  }
  const element4 = documentRef.createElement("div");
  element4.className = "v2-video-cliprange";
  const element5 = documentRef.createElement("div");
  element5.className = "v2-video-clipselection";
  const element6 = documentRef.createElement("div");
  element6.className = "v2-video-cliphandle left";
  element6.dataset.handle = "left";
  const element7 = documentRef.createElement("div");
  element7.className = "v2-video-cliphandle right";
  element7.dataset.handle = "right";
  const element8 = documentRef.createElement("div");
  element8.className = "v2-video-clipplayhead";
  const element9 = documentRef.createElement("div");
  element9.className = "v2-video-cliplabel";
  element9.textContent = String(labelText || "0.00s");
  element4.appendChild(element5);
  element4.appendChild(element6);
  element4.appendChild(element7);
  element.appendChild(element3);
  element.appendChild(element4);
  element.appendChild(element8);
  element.appendChild(element2);
  element.appendChild(element9);
  return {
    trackEl: element,
    ticksEl: element2,
    thumbsEl: element3,
    thumbEls: _0x5f0711,
    rangeEl: element4,
    selectionEl: element5,
    leftHandleEl: element6,
    rightHandleEl: element7,
    playheadEl: element8,
    labelEl: element9
  };
}
