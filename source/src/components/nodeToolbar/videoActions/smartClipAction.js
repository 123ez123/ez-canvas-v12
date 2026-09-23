import { t } from "../../../i18n/index.js";
function videoToolbarText(_0x404145, _0xc0e29c = {}) {
  return t("nodeToolbar.video." + _0x404145, _0xc0e29c);
}
export function bindVideoSmartClipAction(_0x298a64) {
  const {
    toolbarEl: toolbarEl,
    nodeData: nodeData,
    store: store,
    findAvailablePosition: findAvailablePosition,
    detectScenes: detectScenes,
    getNodeSpawnPrefs: getNodeSpawnPrefs,
    buildSourceMediaNodePayload: buildSourceMediaNodePayload,
    getAutoMediaSizeByShortSide: getAutoMediaSizeByShortSide,
    _getLatestNodeData: _getLatestNodeData
  } = _0x298a64;
  const element_31959e = toolbarEl.querySelector(".act-smart-clip");
  if (element_31959e) {
    element_31959e.addEventListener("click", async event_ba4421 => {
      event_ba4421.stopPropagation();
      const _0x46505a = _getLatestNodeData();
      const src = _0x46505a.src || _0x46505a.videoUrl;
      if (!src) {
        window.showToast?.(videoToolbarText("invalidVideoSource"), "error");
        return;
      }
      const element_18a74b = element_31959e.querySelector("svg");
      if (element_18a74b) {
        element_18a74b.classList.add("v2-spinning");
      }
      try {
        window.showToast?.(videoToolbarText("analyzingScenes"), "info");
        const _0x285fbd = await detectScenes({
          videoUrl: src,
          provider: "grsai",
          sensitivity: 0.5
        });
        if (_0x285fbd.sceneCount <= 1) {
          window.showToast?.(videoToolbarText("extractNoSegments"), "info");
          return;
        }
        const {
          direction: direction,
          spacing: spacing,
          avoidOverlap: avoidOverlap
        } = getNodeSpawnPrefs();
        const _0x519a0d = store.getState().nodes[nodeData.id];
        if (!_0x519a0d) {
          window.showToast?.(videoToolbarText("sourceNodeMissing"), "error");
          return;
        }
        const _0x1068a4 = [];
        let _0x5f2b76 = 0;
        for (let _0x375e8b = 0; _0x375e8b < _0x285fbd.sceneCount; _0x375e8b++) {
          const _0x44da3e = _0x375e8b < _0x285fbd.sceneChanges.length ? _0x285fbd.sceneChanges[_0x375e8b] : 100;
          const _0x265ff9 = direction === "down" ? "down" : "right";
          const _0x1becec = Number(_0x519a0d.x) || 0;
          const _0x25465f = Number(_0x519a0d.y) || 0;
          const _0xd38fbc = Number(_0x519a0d.width) || 512;
          const _0x43a171 = Number(_0x519a0d.height) || 288;
          const autoMediaSizeByShortSide = getAutoMediaSizeByShortSide(_0xd38fbc, _0x43a171);
          const _0x1171ae = _0x1becec + _0xd38fbc + spacing;
          const _0x25797b = _0x265ff9 === "down" ? _0x25465f + _0x43a171 + spacing * (_0x375e8b + 1) : _0x25465f + Math.round((_0x43a171 - autoMediaSizeByShortSide.height) / 2);
          const _0x2c5888 = avoidOverlap ? findAvailablePosition(store.getState().nodes || {}, _0x1171ae, _0x25797b, autoMediaSizeByShortSide.width, autoMediaSizeByShortSide.height, spacing, _0x265ff9) : {
            x: _0x1171ae,
            y: _0x25797b
          };
          const _0x3be06a = "source-video-scene-" + Date.now() + "-" + _0x375e8b + "-" + Math.random().toString(36).slice(2, 6);
          store.addNode(buildSourceMediaNodePayload({
            id: _0x3be06a,
            type: "source-video",
            name: videoToolbarText("sceneNodeName", {
              index: _0x375e8b + 1
            }),
            src: _0x46505a.src,
            localPath: _0x46505a.localPath,
            clipStart: _0x5f2b76,
            clipEnd: _0x44da3e,
            x: _0x2c5888.x,
            y: _0x2c5888.y,
            width: autoMediaSizeByShortSide.width,
            height: autoMediaSizeByShortSide.height,
            needsAutoResize: false
          }));
          _0x1068a4.push(_0x3be06a);
          _0x5f2b76 = _0x44da3e;
        }
        if (_0x1068a4.length > 0) {
          store.setSelectedNodes(_0x1068a4);
          window.showToast?.(videoToolbarText("sceneNodesCreated", {
            count: _0x1068a4.length
          }), "success");
        }
      } catch (error_3e06af) {
        console.error("智能剪辑失败:", error_3e06af);
        window.showToast?.(videoToolbarText("smartClipFailedRetry"), "error");
      } finally {
        if (element_18a74b) {
          element_18a74b.classList.remove("v2-spinning");
        }
      }
    });
  }
}
