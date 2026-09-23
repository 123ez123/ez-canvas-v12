import { fetchVideoFirstFrameThumbFromServer } from "../../../api/videoThumbApi.js";
import { startVideoFrameSnapshotPersistence } from "../../components/videoFrameCapture.js";
import { saveOutputBlob, saveOutputFromUrl } from "../../services/projectService.js";
import { localPathToUrl } from "../../utils/localMediaPath.js";
import { playAssetCreateFly } from "../assetCreateFly.js";
import VideoClipControllerDefault from "../VideoClipController.js";
import { syncStoryAsyncButton } from "./storyAsyncButtonPresentation.js";
import { captureStoryClipFrameSnapshot } from "./storyClipFrameCapture.js";
import { createStoryClipFrameRecord, createStoryClipVideoRecord, normalizeStoryClipFrames, upsertStoryClipFrame } from "./storyClipFrames.js";
function normalizeText(_0xcd513d) {
  return String(_0xcd513d || "").trim();
}
function findEpisode(_0x44d3b1, _0x2f9c2f) {
  return (Array.isArray(_0x44d3b1?.episodes) ? _0x44d3b1.episodes : []).find(_0xbd23ac => normalizeText(_0xbd23ac?.id) === normalizeText(_0x2f9c2f)) || null;
}
function findClip(_0x2dbbf6, _0x6ca098) {
  return (Array.isArray(_0x2dbbf6?.clips) ? _0x2dbbf6.clips : []).find(_0x338aac => normalizeText(_0x338aac?.id) === normalizeText(_0x6ca098)) || null;
}
export function createStoryClipFrameProductionController({
  state: _0x1ca9af,
  viewportEl: _0x550518,
  documentObject = globalThis.document,
  windowObject = globalThis.window,
  getSelection = () => ({
    episode: null,
    clip: null
  }),
  projectTasks = {},
  schedulePersistence = () => {},
  syncFrameToCanvas = () => Promise.resolve(false),
  syncFrameRail = () => false,
  settleFrameCard = () => false,
  render = () => {},
  showToast = () => {}
} = {}) {
  const set = new Set();
  const createToken = projectTasks.createToken || (() => null);
  const isLive = projectTasks.isLive || (() => false);
  const isCurrent = projectTasks.isCurrent || (() => false);
  const syncEntry = projectTasks.syncEntry || (() => false);
  function _0x3f4158(_0x1acbb8) {
    const _0x57efa5 = _0x1acbb8?.closest?.(".story-video-result[data-story-video-result-index]");
    const _0x4c55c1 = _0x57efa5?.querySelector?.(".story-video-stage");
    const element_91d63 = _0x57efa5?.querySelector?.("[data-story-video-player]");
    const {
      episode: episode,
      clip: clip
    } = getSelection();
    if (!_0x4c55c1 || !element_91d63 || !episode || !clip) {
      showToast("当前片段视频不可用。", "warn");
      return false;
    }
    const _0x802cbb = Math.max(0, Math.trunc(Number(_0x1acbb8?.dataset?.storyVideoResultIndex) || 0));
    const _0xb180be = Array.isArray(clip?.video?.results) ? clip.video.results[_0x802cbb] || {} : {};
    const text = normalizeText(_0xb180be.displayLocalPath || _0xb180be.localPath || _0xb180be.originalLocalPath);
    const _0x29417d = [localPathToUrl(text), _0xb180be.videoUrl, _0xb180be.url, _0xb180be.displayUrl, element_91d63.dataset?.storyVideoUrl, element_91d63.currentSrc, element_91d63.getAttribute?.("src")].map(normalizeText).find(Boolean) || "";
    if (!_0x29417d) {
      showToast("当前片段视频源不可用。", "warn");
      return false;
    }
    const text2 = normalizeText(_0xb180be.taskId || _0xb180be.id || text || _0x29417d);
    const _0x5e9b83 = element_91d63.getBoundingClientRect?.();
    const token = createToken();
    const text3 = normalizeText(_0xb180be.posterUrl || _0xb180be.thumbUrl || _0xb180be.thumbnailUrl || _0xb180be.coverUrl);
    return VideoClipControllerDefault.initForSource({
      anchorId: "story-video-clip:" + normalizeText(clip.id) + ":" + _0x802cbb,
      wrapperEl: _0x4c55c1,
      videoEl: element_91d63,
      sourceUrl: _0x29417d,
      sourceLocalPath: text,
      sourceData: _0xb180be,
      posterUrl: text3,
      durationSec: Number(element_91d63.duration) || Number(_0xb180be.videoDuration) || 0,
      videoWidth: Number(element_91d63.videoWidth) || Number(_0xb180be.videoWidth) || 0,
      videoHeight: Number(element_91d63.videoHeight) || Number(_0xb180be.videoHeight) || 0,
      dimMode: false,
      onConfirm: ({
        startSec: _0x1a4379,
        endSec: _0x56a70f,
        durationSec: _0x504618,
        cutLocalPath: _0x6d5238,
        videoUrl: _0x35f698,
        fps: _0x41910d,
        result: _0x5e5a4e
      }) => {
        if (!isLive(token)) {
          return;
        }
        const episode2 = findEpisode(token.data, episode.id);
        const clip2 = findClip(episode2, clip.id);
        if (!episode2 || !clip2) {
          return;
        }
        const storyClipVideoRecord = createStoryClipVideoRecord({
          saved: {
            src: _0x35f698,
            localPath: _0x6d5238,
            originalLocalPath: _0x6d5238,
            videoDuration: _0x504618,
            videoFps: _0x41910d,
            videoWidth: Number(_0x5e5a4e?.width) || Number(_0xb180be.videoWidth) || Number(element_91d63.videoWidth) || 0,
            videoHeight: Number(_0x5e5a4e?.height) || Number(_0xb180be.videoHeight) || Number(element_91d63.videoHeight) || 0
          },
          episode: episode2,
          clip: clip2,
          videoResultIndex: _0x802cbb,
          startTimeSec: _0x1a4379,
          endTimeSec: _0x56a70f,
          sourceKey: text2,
          sourceUrl: _0x29417d
        });
        token.data.clipFrames = upsertStoryClipFrame(token.data.clipFrames, storyClipVideoRecord);
        syncEntry(token);
        schedulePersistence({
          immediate: true
        });
        syncFrameToCanvas(token, storyClipVideoRecord);
        if (isCurrent(token)) {
          _0x1ca9af.episodeAssetRailTab = "frames";
          if (!syncFrameRail({
            refreshContent: true
          })) {
            render();
          }
          const element = documentObject.createElement("video");
          element.src = _0x35f698;
          element.muted = true;
          element.playsInline = true;
          if (text3) {
            element.poster = text3;
          }
          const _0x55e4d9 = _0x550518?.querySelector?.("[data-story-episode-asset-tab=\"frames\"]");
          playAssetCreateFly({
            fromRect: _0x5e9b83,
            contentElement: element,
            toElement: _0x55e4d9,
            documentObject: documentObject,
            windowObject: windowObject
          });
        }
        fetchVideoFirstFrameThumbFromServer(_0x35f698, {
          assetId: storyClipVideoRecord.id
        }).then(_0x38db68 => {
          if (!isLive(token)) {
            return;
          }
          const text4 = normalizeText(_0x38db68?.thumbUrl || _0x38db68?.url);
          const text5 = normalizeText(_0x38db68?.thumbLocalPath || _0x38db68?.localPath);
          if (!text4 && !text5) {
            return;
          }
          const _0x569217 = normalizeStoryClipFrames(token.data.clipFrames).find(_0xe5deb2 => _0xe5deb2.id === storyClipVideoRecord.id);
          if (!_0x569217) {
            return;
          }
          token.data.clipFrames = upsertStoryClipFrame(token.data.clipFrames, {
            ..._0x569217,
            thumbUrl: text4,
            thumbLocalPath: text5
          });
          syncEntry(token);
          schedulePersistence({
            immediate: true
          });
          const _0x76f948 = normalizeStoryClipFrames(token.data.clipFrames).find(_0x1a701d => _0x1a701d.id === storyClipVideoRecord.id);
          if (_0x76f948) {
            syncFrameToCanvas(token, _0x76f948);
          }
          if (isCurrent(token)) {
            syncFrameRail({
              refreshContent: true
            });
          }
        }).catch(() => {});
      }
    });
  }
  async function _0x255fc1(_0x15758c) {
    const _0x2dcb5a = _0x15758c?.closest?.(".story-video-result[data-story-video-result-index]");
    const element_2ea488 = _0x2dcb5a?.querySelector?.("[data-story-video-player]");
    const {
      episode: episode,
      clip: clip
    } = getSelection();
    if (!element_2ea488 || !episode || !clip) {
      showToast("当前片段视频不可用。", "warn");
      return false;
    }
    const _0x5b058c = Math.max(0, Math.trunc(Number(_0x15758c?.dataset?.storyVideoResultIndex) || 0));
    const _0x2e6576 = Math.max(0, Number(element_2ea488.currentTime) || 0);
    const _0x3b2d21 = [normalizeText(_0x1ca9af.data?.project?.id), normalizeText(clip.id), _0x5b058c, Math.round(_0x2e6576 * 1000)].join(":");
    if (set.has(_0x3b2d21)) {
      return false;
    }
    set.add(_0x3b2d21);
    _0x15758c.disabled = true;
    syncStoryAsyncButton(_0x15758c, true, {
      spinnerOnly: true
    });
    const _0x2e5443 = element_2ea488.getBoundingClientRect?.();
    let _0x4665e4 = false;
    const token = createToken();
    const _0x10b754 = Array.isArray(clip?.video?.results) ? clip.video.results[_0x5b058c] || {} : {};
    const text = normalizeText(element_2ea488.dataset?.storyVideoUrl || element_2ea488.currentSrc);
    const text2 = normalizeText(_0x10b754.taskId || _0x10b754.id || _0x10b754.localPath || _0x10b754.displayLocalPath || _0x10b754.videoUrl || _0x10b754.url || text);
    try {
      const {
        snapshot: snapshot,
        localizedVideo: localizedVideo
      } = await captureStoryClipFrameSnapshot({
        videoEl: element_2ea488,
        sourceResult: _0x10b754,
        sourceUrl: text,
        currentTimeSec: _0x2e6576,
        saveOutputFromUrl: saveOutputFromUrl,
        documentObject: documentObject,
        fileNamePrefix: "story_clip_frame"
      });
      if (!isLive(token)) {
        return false;
      }
      const episode2 = findEpisode(token.data, episode.id);
      const clip2 = findClip(episode2, clip.id);
      if (!episode2 || !clip2) {
        return false;
      }
      const _0x50d98f = Array.isArray(clip2?.video?.results) ? clip2.video.results[_0x5b058c] : null;
      if (_0x50d98f && localizedVideo) {
        _0x50d98f.localPath = localizedVideo.localPath;
        _0x50d98f.originalLocalPath = localizedVideo.originalLocalPath;
        _0x50d98f.displayLocalPath = localizedVideo.displayLocalPath;
      }
      let _0xcb3ffa = null;
      let _0x5aac75 = false;
      const {
        savePromise: savePromise,
        previewUrl: previewUrl
      } = startVideoFrameSnapshotPersistence(snapshot, saveOutputBlob, {
        onPreview: ({
          previewUrl: _0x486b9e
        }) => {
          _0xcb3ffa = {
            ...createStoryClipFrameRecord({
              saved: {
                src: _0x486b9e,
                fileName: snapshot.fileName,
                originalWidth: snapshot.originalWidth,
                originalHeight: snapshot.originalHeight
              },
              episode: episode2,
              clip: clip2,
              videoResultIndex: _0x5b058c,
              currentTimeSec: _0x2e6576,
              sourceKey: text2,
              sourceUrl: text
            }),
            captureSavePending: true,
            captureSaveError: "",
            isTransient: true
          };
          const _0x1d9b95 = normalizeStoryClipFrames(token.data.clipFrames).find(_0x195bc7 => _0x195bc7.id === _0xcb3ffa.id);
          if (!_0x1d9b95 && _0xcb3ffa.imageUrl) {
            token.data.clipFrames = upsertStoryClipFrame(token.data.clipFrames, _0xcb3ffa);
            _0x5aac75 = true;
          }
          if (isCurrent(token)) {
            _0x1ca9af.episodeAssetRailTab = "frames";
            if (!syncFrameRail({
              refreshContent: true
            })) {
              render();
            }
            const element = documentObject.createElement("img");
            element.src = _0x486b9e;
            element.alt = "";
            const _0x113a10 = _0x550518?.querySelector?.("[data-story-episode-asset-tab=\"frames\"]");
            playAssetCreateFly({
              fromRect: _0x2e5443,
              contentElement: element,
              toElement: _0x113a10,
              documentObject: documentObject,
              windowObject: windowObject
            });
            showToast("当前画面已加入片段帧。", "success");
          }
        }
      });
      _0x4665e4 = true;
      savePromise.then(_0x41aa3d => {
        if (!isLive(token)) {
          if (previewUrl) {
            (windowObject?.URL || globalThis.URL)?.revokeObjectURL?.(previewUrl);
          }
          return;
        }
        const storyClipFrameRecord = createStoryClipFrameRecord({
          saved: _0x41aa3d,
          episode: episode2,
          clip: clip2,
          videoResultIndex: _0x5b058c,
          currentTimeSec: _0x2e6576,
          sourceKey: text2,
          sourceUrl: text
        });
        token.data.clipFrames = upsertStoryClipFrame(token.data.clipFrames, storyClipFrameRecord);
        syncEntry(token);
        schedulePersistence({
          immediate: true
        });
        syncFrameToCanvas(token, storyClipFrameRecord);
        if (isCurrent(token)) {
          if (!settleFrameCard(storyClipFrameRecord.id)) {
            syncFrameRail({
              refreshContent: true
            });
          }
        }
        if (previewUrl) {
          (windowObject?.URL || globalThis.URL)?.revokeObjectURL?.(previewUrl);
        }
      }).catch(_0x1ba236 => {
        console.warn("[storyWorkspace] save captured clip frame failed", _0x1ba236);
        if (_0x5aac75 && isLive(token)) {
          token.data.clipFrames = normalizeStoryClipFrames(token.data.clipFrames).map(_0x3c4e39 => _0x3c4e39.id === _0xcb3ffa?.id ? {
            ..._0x3c4e39,
            captureSavePending: false,
            captureSaveError: String(_0x1ba236?.message || "当前帧本地保存失败"),
            isTransient: true
          } : _0x3c4e39);
          if (isCurrent(token)) {
            const _0x10ae7e = String(_0x1ba236?.message || "当前帧本地保存失败");
            if (!settleFrameCard(_0xcb3ffa?.id, {
              errorMessage: _0x10ae7e
            })) {
              syncFrameRail({
                refreshContent: true
              });
            }
            showToast("当前帧已显示，但本地保存失败。", "warning");
          }
        } else {
          if (previewUrl) {
            (windowObject?.URL || globalThis.URL)?.revokeObjectURL?.(previewUrl);
          }
          if (isCurrent(token)) {
            showToast("当前帧本地保存失败。", "warning");
          }
        }
      }).finally(() => {
        set.delete(_0x3b2d21);
      });
      return true;
    } catch (error_499008) {
      console.warn("[storyWorkspace] capture clip frame failed", error_499008);
      showToast(error_499008?.message || "截取当前帧失败，请重试。", "error");
      return false;
    } finally {
      if (!_0x4665e4) {
        set.delete(_0x3b2d21);
      }
      if (_0x15758c?.isConnected !== false) {
        _0x15758c.disabled = false;
        syncStoryAsyncButton(_0x15758c, false);
      }
    }
  }
  return Object.freeze({
    captureSelected: _0x255fc1,
    trimSelected: _0x3f4158
  });
}
