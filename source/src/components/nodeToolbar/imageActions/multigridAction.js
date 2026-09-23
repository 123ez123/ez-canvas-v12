import { t } from "../../../i18n/index.js";
import { createToolbarActionPopupAnchorPositionGetter, positionToolbarActionSubmenuAbove } from "../actionMenu.js";
function multigridText(_0x50e837, _0x4ce942 = {}) {
  return t("nodeToolbar.multigrid." + _0x50e837, _0x4ce942);
}
export function bindImageMultigridAction(_0x3d0014) {
  const {
    toolbarEl: toolbarEl,
    nodeId: nodeId,
    getStateSnapshot: getStateSnapshot,
    store: store,
    generateId: generateId,
    buildStoryboardNodePayload: buildStoryboardNodePayload,
    computePreparedStoryboardSize: computePreparedStoryboardSize,
    resolveNearestStoryboardAspect: resolveNearestStoryboardAspect,
    calcSafeSpawnPosNearNode: calcSafeSpawnPosNearNode,
    executeGridCrop: executeGridCrop,
    prepareGridCells: prepareGridCells
  } = _0x3d0014;
  const element_987979 = toolbarEl.querySelector(".act-multigrid");
  if (element_987979) {
    element_987979.addEventListener("click", event_538ce2 => {
      event_538ce2.stopPropagation();
      event_538ce2.preventDefault();
      const _0x52bae7 = document.querySelector(".v2-multigrid-popup");
      if (_0x52bae7) {
        const __v2MultigridAnchorBtn = _0x52bae7.__v2MultigridAnchorBtn && _0x52bae7.__v2MultigridAnchorBtn === element_987979;
        const _0x24c078 = typeof _0x52bae7.__v2MultigridClose === "function" ? _0x52bae7.__v2MultigridClose : () => _0x52bae7.remove();
        _0x24c078();
        if (__v2MultigridAnchorBtn) {
          return;
        }
      }
      const element = document.createElement("div");
      element.className = "v2-multigrid-popup node-toolbar-action-menu node-toolbar-action-menu--fit";
      element.__v2MultigridAnchorBtn = element_987979;
      const toolbarActionPopupAnchorPositionGetter = createToolbarActionPopupAnchorPositionGetter(element_987979);
      const _0x55765e = toolbarActionPopupAnchorPositionGetter();
      Object.assign(element.style, {
        position: "fixed",
        left: _0x55765e.left + "px",
        top: _0x55765e.top + "px",
        transform: "translateY(10px)",
        opacity: "0",
        pointerEvents: "none"
      });
      const element2 = document.createElement("div");
      element2.className = "node-toolbar-action-menu-title";
      element2.textContent = multigridText("chooseGrid");
      element.appendChild(element2);
      const _0x4c6fad = [{
        id: "grid-4",
        titleKey: "grid4Title",
        descKey: "grid4Desc",
        cols: 2,
        rows: 2,
        svgElements: [{
          tag: "rect",
          attrs: {
            x: "3",
            y: "3",
            width: "7",
            height: "7"
          }
        }, {
          tag: "rect",
          attrs: {
            x: "14",
            y: "3",
            width: "7",
            height: "7"
          }
        }, {
          tag: "rect",
          attrs: {
            x: "14",
            y: "14",
            width: "7",
            height: "7"
          }
        }, {
          tag: "rect",
          attrs: {
            x: "3",
            y: "14",
            width: "7",
            height: "7"
          }
        }]
      }, {
        id: "grid-9",
        titleKey: "grid9Title",
        descKey: "grid9Desc",
        cols: 3,
        rows: 3,
        svgElements: [{
          tag: "rect",
          attrs: {
            x: "3",
            y: "3",
            width: "4",
            height: "4"
          }
        }, {
          tag: "rect",
          attrs: {
            x: "10",
            y: "3",
            width: "4",
            height: "4"
          }
        }, {
          tag: "rect",
          attrs: {
            x: "17",
            y: "3",
            width: "4",
            height: "4"
          }
        }, {
          tag: "rect",
          attrs: {
            x: "3",
            y: "10",
            width: "4",
            height: "4"
          }
        }, {
          tag: "rect",
          attrs: {
            x: "10",
            y: "10",
            width: "4",
            height: "4"
          }
        }, {
          tag: "rect",
          attrs: {
            x: "17",
            y: "10",
            width: "4",
            height: "4"
          }
        }, {
          tag: "rect",
          attrs: {
            x: "3",
            y: "17",
            width: "4",
            height: "4"
          }
        }, {
          tag: "rect",
          attrs: {
            x: "10",
            y: "17",
            width: "4",
            height: "4"
          }
        }, {
          tag: "rect",
          attrs: {
            x: "17",
            y: "17",
            width: "4",
            height: "4"
          }
        }]
      }, {
        id: "grid-16",
        titleKey: "grid16Title",
        descKey: "grid16Desc",
        cols: 4,
        rows: 4,
        svgElements: [{
          tag: "path",
          attrs: {
            d: "M3 3h18v18H3z"
          }
        }, {
          tag: "path",
          attrs: {
            d: "M7.5 3v18"
          }
        }, {
          tag: "path",
          attrs: {
            d: "M12 3v18"
          }
        }, {
          tag: "path",
          attrs: {
            d: "M16.5 3v18"
          }
        }, {
          tag: "path",
          attrs: {
            d: "M3 7.5h18"
          }
        }, {
          tag: "path",
          attrs: {
            d: "M3 12h18"
          }
        }, {
          tag: "path",
          attrs: {
            d: "M3 16.5h18"
          }
        }]
      }, {
        id: "grid-25",
        titleKey: "grid25Title",
        descKey: "grid25Desc",
        cols: 5,
        rows: 5,
        svgElements: [{
          tag: "path",
          attrs: {
            d: "M3 3h18v18H3z"
          }
        }, {
          tag: "path",
          attrs: {
            d: "M6.6 3v18"
          }
        }, {
          tag: "path",
          attrs: {
            d: "M10.2 3v18"
          }
        }, {
          tag: "path",
          attrs: {
            d: "M13.8 3v18"
          }
        }, {
          tag: "path",
          attrs: {
            d: "M17.4 3v18"
          }
        }, {
          tag: "path",
          attrs: {
            d: "M3 6.6h18"
          }
        }, {
          tag: "path",
          attrs: {
            d: "M3 10.2h18"
          }
        }, {
          tag: "path",
          attrs: {
            d: "M3 13.8h18"
          }
        }, {
          tag: "path",
          attrs: {
            d: "M3 17.4h18"
          }
        }]
      }];
      const _0x1d7a0f = "http://www.w3.org/2000/svg";
      const _0x355c09 = 5;
      const _0x2ceccc = (_0x10fcb7, _0x261e31, _0x6a1e3c) => {
        const elementNS = document.createElementNS(_0x1d7a0f, "svg");
        elementNS.setAttribute("viewBox", "0 0 24 24");
        elementNS.setAttribute("fill", "none");
        elementNS.setAttribute("stroke", "currentColor");
        elementNS.setAttribute("stroke-width", String(_0x10fcb7));
        elementNS.setAttribute("width", String(_0x261e31));
        elementNS.setAttribute("height", String(_0x6a1e3c));
        return elementNS;
      };
      const _0x6d549a = (element_3fa541, _0x956de7) => {
        for (const _0x187181 of _0x956de7 || []) {
          if (!_0x187181 || !_0x187181.tag || !_0x187181.attrs) {
            continue;
          }
          const elementNS = document.createElementNS(_0x1d7a0f, _0x187181.tag);
          for (const [_0x12af2c, _0x20098a] of Object.entries(_0x187181.attrs)) {
            elementNS.setAttribute(_0x12af2c, String(_0x20098a));
          }
          element_3fa541.appendChild(elementNS);
        }
      };
      const _0x3bbd80 = element_131e1e => {
        element_131e1e.replaceChildren();
        const element_447239 = _0x2ceccc(2, 16, 16);
        const elementNS = document.createElementNS(_0x1d7a0f, "path");
        elementNS.setAttribute("d", "M6 2v14a2 2 0 0 0 2 2h14M18 22V8a2 2 0 0 0-2-2H2");
        element_447239.appendChild(elementNS);
        const element3 = document.createElement("span");
        element3.textContent = multigridText("crop");
        element_131e1e.appendChild(element_447239);
        element_131e1e.appendChild(element3);
      };
      const _0x2fc815 = element_ccef50 => {
        element_ccef50.replaceChildren();
        const element_4db150 = _0x2ceccc(2, 16, 16);
        const elementNS = document.createElementNS(_0x1d7a0f, "path");
        elementNS.setAttribute("d", "M12 5v14M5 12h14");
        element_4db150.appendChild(elementNS);
        const element3 = document.createElement("span");
        element3.textContent = multigridText("create");
        element_ccef50.appendChild(element_4db150);
        element_ccef50.appendChild(element3);
      };
      const _0xc13f9e = (_0x4b9a81, _0x10d6f9) => {
        const _0x33315d = Number(_0x4b9a81);
        const _0x17da5c = Number(_0x10d6f9);
        if (!Number.isFinite(_0x33315d) || !Number.isFinite(_0x17da5c) || _0x33315d <= 0 || _0x17da5c <= 0) {
          return null;
        }
        return {
          width: _0x33315d,
          height: _0x17da5c
        };
      };
      const _0x402170 = ({
        nodeData: _0x1f68f8,
        cells: _0x469f6c
      }) => {
        const _0x347616 = Number(_0x1f68f8?.mainImageIndex) || 0;
        const _0x4be900 = Array.isArray(_0x1f68f8?.images) ? _0x1f68f8.images[_0x347616] : null;
        const _0x256255 = [_0xc13f9e(_0x1f68f8?.originalWidth, _0x1f68f8?.originalHeight), _0xc13f9e(_0x1f68f8?.imageWidth, _0x1f68f8?.imageHeight), _0xc13f9e(_0x1f68f8?.imgWidth, _0x1f68f8?.imgHeight), _0xc13f9e(_0x1f68f8?.naturalWidth, _0x1f68f8?.naturalHeight), _0xc13f9e(_0x4be900?.originalWidth, _0x4be900?.originalHeight), _0xc13f9e(_0x4be900?.imageWidth, _0x4be900?.imageHeight), _0xc13f9e(_0x4be900?.width, _0x4be900?.height), _0xc13f9e(_0x469f6c?.[0]?.sourceWidth, _0x469f6c?.[0]?.sourceHeight), _0xc13f9e(_0x1f68f8?.width, _0x1f68f8?.height)];
        return _0x256255.find(Boolean) || {
          width: 1,
          height: 1
        };
      };
      const _0x3dc9fc = async ({
        cols: _0x245417,
        rows: _0x1fb34f
      }) => {
        const _0x1d446e = getStateSnapshot().nodes[nodeId];
        if (!_0x1d446e) {
          throw new Error(multigridText("nodeMissing"));
        }
        const gridCells = await prepareGridCells({
          nodeData: _0x1d446e,
          cols: _0x245417,
          rows: _0x1fb34f
        });
        _0x517f0d();
        const stateSnapshot = getStateSnapshot();
        const _0xad686c = stateSnapshot.nodes[nodeId];
        if (!_0xad686c) {
          return;
        }
        const id = generateId("storyboard");
        const _0x1fb73a = _0x402170({
          nodeData: _0xad686c,
          cells: gridCells
        });
        const nearestStoryboardAspect = resolveNearestStoryboardAspect(_0x1fb73a.width, _0x1fb73a.height);
        const preparedStoryboardSize = computePreparedStoryboardSize({
          aspectLabel: nearestStoryboardAspect,
          cols: _0x245417,
          rows: _0x1fb34f,
          sourceWidth: _0x1fb73a.width,
          sourceHeight: _0x1fb73a.height
        });
        const _0x1bf3d9 = calcSafeSpawnPosNearNode(stateSnapshot.nodes, _0xad686c, preparedStoryboardSize.width, preparedStoryboardSize.height);
        store.addNode(buildStoryboardNodePayload({
          id: id,
          name: multigridText("storyboardName"),
          x: _0x1bf3d9.x,
          y: _0x1bf3d9.y,
          width: preparedStoryboardSize.width,
          height: preparedStoryboardSize.height,
          cells: gridCells,
          cols: _0x245417,
          rows: _0x1fb34f,
          aspectRatio: nearestStoryboardAspect,
          isEditing: false
        }));
        store.setSelectedNodes([id]);
        window._triggerLocalCacheSave?.();
        window.showToast?.(multigridText("storyboardCreated"), "success");
      };
      const _0x3aa045 = async ({
        cols: _0x4f14f1,
        rows: _0x1354fe,
        onBusy: _0x17591c,
        onRestore: _0x135fa4
      }) => {
        const _0x5cdb57 = element_987979?.querySelector("svg");
        _0x5cdb57?.classList.add("v2-spinning");
        _0x17591c?.();
        try {
          await _0x3dc9fc({
            cols: _0x4f14f1,
            rows: _0x1354fe
          });
        } catch (error_230801) {
          console.error("[Storyboard] Create failed:", error_230801);
          const _0x1e9d6f = error_230801 instanceof Error ? error_230801.message : String(error_230801 || multigridText("unknownError"));
          window.showToast?.(multigridText("storyboardFailed", {
            error: _0x1e9d6f
          }), "error");
          _0x135fa4?.();
        } finally {
          _0x5cdb57?.classList.remove("v2-spinning");
        }
      };
      let _0x27a4ec = null;
      let _0xf24345 = () => {};
      const _0x5f38f1 = _0x5085a0 => {
        const element3 = document.createElement("div");
        element3.className = "node-toolbar-action-menu-item node-toolbar-action-grid-item";
        const element4 = document.createElement("div");
        element4.className = "node-toolbar-action-menu-icon";
        const _0x19cff2 = _0x2ceccc(1.5, 24, 24);
        _0x6d549a(_0x19cff2, _0x5085a0.svgElements);
        element4.appendChild(_0x19cff2);
        element3.appendChild(element4);
        const element5 = document.createElement("div");
        element5.className = "node-toolbar-action-menu-body";
        element5.style.flex = "0 0 auto";
        element5.style.minWidth = "64px";
        const element6 = document.createElement("span");
        element6.className = "node-toolbar-action-menu-item-title";
        element6.textContent = multigridText(_0x5085a0.titleKey);
        element5.appendChild(element6);
        const element7 = document.createElement("span");
        element7.className = "node-toolbar-action-menu-item-desc";
        element7.textContent = multigridText(_0x5085a0.descKey);
        element5.appendChild(element7);
        element3.appendChild(element5);
        const element8 = document.createElement("div");
        element8.className = "node-toolbar-action-inline-actions";
        const element9 = document.createElement("button");
        const _0x566299 = _0x5085a0.cols * _0x5085a0.rows;
        const _0xdb6fd5 = multigridText("cropTooltip", {
          count: _0x566299
        });
        element9.type = "button";
        element9.setAttribute("aria-label", _0xdb6fd5);
        element9.setAttribute("title", _0xdb6fd5);
        element9.setAttribute("data-tooltip", _0xdb6fd5);
        element9.className = "node-toolbar-action-mini-button";
        _0x3bbd80(element9);
        element9.onclick = async event_4b2657 => {
          event_4b2657.stopPropagation();
          _0x517f0d();
          const _0x478c0d = getStateSnapshot().nodes[nodeId];
          if (!_0x478c0d) {
            window.showToast?.(multigridText("nodeMissing"), "error");
            return;
          }
          const textContent = element9.textContent;
          const _0x33a6cf = element_987979?.querySelector("svg");
          element9.textContent = multigridText("cropLoading");
          element9.style.pointerEvents = "none";
          _0x33a6cf?.classList.add("v2-spinning");
          try {
            const {
              newIds: newIds
            } = await executeGridCrop({
              nodeData: _0x478c0d,
              cols: _0x5085a0.cols,
              rows: _0x5085a0.rows
            });
            if (newIds.length > 0) {
              window.showToast?.(multigridText("cropSuccess", {
                count: newIds.length
              }), "success");
            } else {
              window.showToast?.(multigridText("cropEmpty"), "error");
            }
          } catch (error_298ded) {
            console.error("[GridCrop] Execute failed:", error_298ded);
            const _0x28f2ec = error_298ded instanceof Error ? error_298ded.message : String(error_298ded || multigridText("unknownError"));
            window.showToast?.(_0x28f2ec, "error");
          } finally {
            element9.textContent = textContent;
            element9.style.pointerEvents = "auto";
            _0x33a6cf?.classList.remove("v2-spinning");
          }
        };
        const element10 = document.createElement("button");
        const _0x22b931 = multigridText("createTooltip", {
          cols: _0x5085a0.cols,
          rows: _0x5085a0.rows
        });
        element10.type = "button";
        element10.setAttribute("aria-label", _0x22b931);
        element10.setAttribute("title", _0x22b931);
        element10.setAttribute("data-tooltip", _0x22b931);
        element10.className = "node-toolbar-action-mini-button node-toolbar-action-mini-button--primary";
        _0x2fc815(element10);
        element10.onclick = async event_5d24f3 => {
          event_5d24f3.stopPropagation();
          if (element10.disabled) {
            return;
          }
          await _0x3aa045({
            cols: _0x5085a0.cols,
            rows: _0x5085a0.rows,
            onBusy: () => {
              element10.disabled = true;
              element10.textContent = multigridText("createBusy");
            },
            onRestore: () => {
              element10.disabled = false;
              _0x2fc815(element10);
            }
          });
        };
        element8.appendChild(element9);
        element8.appendChild(element10);
        element3.appendChild(element8);
        element3.addEventListener("click", event_4c46aa => {
          event_4c46aa.stopPropagation();
        });
        return element3;
      };
      const _0x20a4c7 = () => {
        const element3 = document.createElement("div");
        element3.className = "node-toolbar-action-menu-item node-toolbar-action-grid-item node-toolbar-action-grid-custom";
        const element4 = document.createElement("div");
        element4.className = "node-toolbar-action-menu-icon";
        const _0x46b67b = _0x2ceccc(1.5, 24, 24);
        _0x6d549a(_0x46b67b, [{
          tag: "path",
          attrs: {
            d: "M3 3h18v18H3z"
          }
        }, {
          tag: "path",
          attrs: {
            d: "M6.6 3v18"
          }
        }, {
          tag: "path",
          attrs: {
            d: "M10.2 3v18"
          }
        }, {
          tag: "path",
          attrs: {
            d: "M13.8 3v18"
          }
        }, {
          tag: "path",
          attrs: {
            d: "M17.4 3v18"
          }
        }, {
          tag: "path",
          attrs: {
            d: "M3 6.6h18"
          }
        }, {
          tag: "path",
          attrs: {
            d: "M3 10.2h18"
          }
        }, {
          tag: "path",
          attrs: {
            d: "M3 13.8h18"
          }
        }, {
          tag: "path",
          attrs: {
            d: "M3 17.4h18"
          }
        }]);
        element4.appendChild(_0x46b67b);
        element3.appendChild(element4);
        const element5 = document.createElement("div");
        element5.className = "node-toolbar-action-menu-body node-toolbar-action-grid-custom-body";
        const element6 = document.createElement("span");
        element6.className = "node-toolbar-action-menu-item-title";
        element6.textContent = multigridText("customTitle");
        element5.appendChild(element6);
        const element7 = document.createElement("span");
        element7.className = "node-toolbar-action-menu-item-desc";
        element7.textContent = multigridText("customDesc");
        element5.appendChild(element7);
        element3.appendChild(element5);
        const element8 = document.createElement("div");
        element8.className = "node-toolbar-action-caret";
        element8.innerHTML = "&gt;";
        element3.appendChild(element8);
        let element_35d154 = null;
        let _0xd8678b = 0;
        let _0x27fb72 = 0;
        let _0xfc73b3 = 0;
        let _0x4429bc = null;
        const _0x2ecc0c = () => {
          if (!element_35d154) {
            return;
          }
          element_35d154.querySelectorAll(".node-toolbar-action-grid-picker-cell").forEach(element_be0559 => element_be0559.classList.remove("is-preview"));
          const _0x26e384 = element_35d154.querySelector(".node-toolbar-action-grid-submenu-preview");
          if (_0x26e384) {
            _0x26e384.textContent = multigridText("chooseSpec");
          }
        };
        const _0x440777 = ({
          cols: _0x166d5c,
          rows: _0x2cdb01,
          busy = false
        }) => {
          if (!element_35d154) {
            return;
          }
          element_35d154.querySelectorAll(".node-toolbar-action-grid-picker-cell").forEach(element_40280e => {
            const _0x16d3a2 = Number(element_40280e.dataset.gridCols) || 0;
            const _0x3b2a99 = Number(element_40280e.dataset.gridRows) || 0;
            element_40280e.classList.toggle("is-preview", _0x16d3a2 <= _0x166d5c && _0x3b2a99 <= _0x2cdb01);
          });
          const _0x347ae3 = element_35d154.querySelector(".node-toolbar-action-grid-submenu-preview");
          if (_0x347ae3) {
            _0x347ae3.textContent = busy ? multigridText("customBusy", {
              cols: _0x166d5c,
              rows: _0x2cdb01
            }) : multigridText("customPreview", {
              cols: _0x166d5c,
              rows: _0x2cdb01
            });
          }
        };
        const _0x1c6610 = () => {
          if (_0xd8678b) {
            clearTimeout(_0xd8678b);
          }
          _0xd8678b = 0;
          if (_0x27fb72) {
            clearTimeout(_0x27fb72);
          }
          _0x27fb72 = 0;
          if (_0xfc73b3) {
            cancelAnimationFrame(_0xfc73b3);
          }
          _0xfc73b3 = 0;
          if (_0x4429bc) {
            document.removeEventListener("pointerdown", _0x4429bc);
            _0x4429bc = null;
          }
        };
        const _0x3e0c48 = () => {
          if (!element_35d154) {
            return;
          }
          const _0x365795 = element_35d154;
          element_35d154 = null;
          _0x27a4ec = null;
          if (element.__v2MultigridSubmenuEl === _0x365795) {
            element.__v2MultigridSubmenuEl = null;
          }
          element3.classList.remove("is-open");
          _0x1c6610();
          if (document.body.contains(_0x365795)) {
            _0x365795.remove();
          }
        };
        _0xf24345 = _0x3e0c48;
        const _0x5bc8a8 = () => {
          if (_0x27fb72) {
            clearTimeout(_0x27fb72);
          }
          _0x27fb72 = 0;
        };
        const _0xaec0f2 = () => {
          _0x5bc8a8();
          _0x27fb72 = setTimeout(() => _0x3e0c48(), 160);
        };
        const _0x37027a = () => {
          if (element_35d154 && document.body.contains(element_35d154)) {
            return element_35d154;
          }
          const _0x2880d4 = document.querySelector(".v2-multigrid-custom-submenu");
          if (_0x2880d4) {
            _0x2880d4.remove();
          }
          element_35d154 = document.createElement("div");
          element_35d154.className = "v2-multigrid-custom-submenu node-toolbar-action-submenu node-toolbar-action-grid-submenu";
          _0x27a4ec = element_35d154;
          element.__v2MultigridSubmenuEl = element_35d154;
          element3.classList.add("is-open");
          Object.assign(element_35d154.style, {
            position: "fixed",
            opacity: "0",
            pointerEvents: "none"
          });
          const element9 = document.createElement("div");
          element9.className = "node-toolbar-action-menu-title";
          element9.textContent = multigridText("customMenuTitle");
          element_35d154.appendChild(element9);
          const element10 = document.createElement("div");
          element10.className = "node-toolbar-action-grid-submenu-preview";
          element10.textContent = multigridText("chooseSpec");
          element_35d154.appendChild(element10);
          const element11 = document.createElement("div");
          element11.className = "node-toolbar-action-grid-picker";
          element11.setAttribute("role", "grid");
          element11.setAttribute("aria-label", multigridText("customAria"));
          for (let _0xd55de9 = 1; _0xd55de9 <= _0x355c09; _0xd55de9 += 1) {
            for (let _0x508d67 = 1; _0x508d67 <= _0x355c09; _0x508d67 += 1) {
              const element12 = document.createElement("button");
              element12.type = "button";
              element12.className = "node-toolbar-action-grid-picker-cell";
              element12.dataset.gridCols = String(_0x508d67);
              element12.dataset.gridRows = String(_0xd55de9);
              element12.setAttribute("role", "gridcell");
              element12.setAttribute("aria-label", multigridText("cellAria", {
                cols: _0x508d67,
                rows: _0xd55de9
              }));
              element12.setAttribute("title", _0x508d67 + "×" + _0xd55de9);
              element12.addEventListener("pointerenter", () => _0x440777({
                cols: _0x508d67,
                rows: _0xd55de9
              }));
              element12.addEventListener("focus", () => _0x440777({
                cols: _0x508d67,
                rows: _0xd55de9
              }));
              element12.addEventListener("click", async event_42a4c2 => {
                event_42a4c2.stopPropagation();
                if (element3.classList.contains("is-busy")) {
                  return;
                }
                await _0x3aa045({
                  cols: _0x508d67,
                  rows: _0xd55de9,
                  onBusy: () => {
                    element3.classList.add("is-busy");
                    element11.setAttribute("aria-busy", "true");
                    _0x440777({
                      cols: _0x508d67,
                      rows: _0xd55de9,
                      busy: true
                    });
                  },
                  onRestore: () => {
                    element3.classList.remove("is-busy");
                    element11.removeAttribute("aria-busy");
                    _0x440777({
                      cols: _0x508d67,
                      rows: _0xd55de9
                    });
                  }
                });
              });
              element11.appendChild(element12);
            }
          }
          element11.addEventListener("pointerleave", () => {
            if (!element3.classList.contains("is-busy")) {
              _0x2ecc0c();
            }
          });
          element_35d154.appendChild(element11);
          const _0x485b6c = () => {
            if (!element_35d154 || !document.body.contains(element_35d154) || !document.body.contains(element)) {
              if (_0xfc73b3) {
                cancelAnimationFrame(_0xfc73b3);
              }
              _0xfc73b3 = 0;
              return;
            }
            const boundingClientRect = element.getBoundingClientRect();
            if (boundingClientRect.width <= 0 || boundingClientRect.height <= 0) {
              _0xfc73b3 = requestAnimationFrame(_0x485b6c);
              return;
            }
            const _0x2fcf51 = 12;
            const _0x4ff38a = 8;
            const _0x3f69f3 = Math.min(boundingClientRect.width, window.innerWidth - _0x4ff38a * 2);
            element_35d154.style.width = _0x3f69f3 + "px";
            const _0x2d7107 = Math.min(boundingClientRect.height, window.innerHeight - _0x4ff38a * 2);
            element_35d154.style.height = "auto";
            element_35d154.style.maxHeight = _0x2d7107 + "px";
            const height = element_35d154.getBoundingClientRect().height;
            const _0x2919c7 = Math.min(height > 0 ? height : element_35d154.scrollHeight, _0x2d7107);
            const _0x447693 = boundingClientRect.right + _0x2fcf51;
            const _0x280723 = boundingClientRect.left - _0x3f69f3 - _0x2fcf51;
            const _0x28b384 = window.innerWidth - _0x3f69f3 - _0x4ff38a;
            const _0x31da13 = window.innerHeight - _0x2919c7 - _0x4ff38a;
            const _0x1b3eb3 = _0x447693 <= _0x28b384 ? _0x447693 : Math.max(_0x4ff38a, _0x280723);
            const _0x2e2906 = Math.max(_0x4ff38a, Math.min(boundingClientRect.top, Math.max(_0x4ff38a, _0x31da13)));
            element_35d154.style.left = _0x1b3eb3 + "px";
            element_35d154.style.top = _0x2e2906 + "px";
            _0xfc73b3 = requestAnimationFrame(_0x485b6c);
          };
          _0xfc73b3 = requestAnimationFrame(_0x485b6c);
          element_35d154.addEventListener("pointerenter", _0xfef84 => {
            if (_0xfef84.pointerType !== "mouse") {
              return;
            }
            _0x5bc8a8();
          });
          element_35d154.addEventListener("pointerleave", _0x2a7b7a => {
            if (_0x2a7b7a.pointerType !== "mouse") {
              return;
            }
            _0xaec0f2();
          });
          document.body.appendChild(element_35d154);
          element_35d154.offsetHeight;
          element_35d154.style.opacity = "1";
          element_35d154.style.pointerEvents = "auto";
          _0x4429bc = _0x179069 => {
            if (!element_35d154) {
              return;
            }
            if (!element_35d154.contains(_0x179069.target) && !element3.contains(_0x179069.target)) {
              _0x3e0c48();
            }
          };
          document.addEventListener("pointerdown", _0x4429bc);
          return element_35d154;
        };
        element3.__v2LastPointerType = "mouse";
        element3.addEventListener("pointerdown", _0x1a72c7 => {
          element3.__v2LastPointerType = _0x1a72c7.pointerType || "mouse";
        });
        const _0x46cd40 = () => {
          _0x5bc8a8();
          if (_0xd8678b) {
            clearTimeout(_0xd8678b);
          }
          _0xd8678b = setTimeout(() => _0x37027a(), 60);
        };
        element3.addEventListener("pointerenter", _0x2f70e0 => {
          if (_0x2f70e0.pointerType !== "mouse") {
            return;
          }
          _0x46cd40();
        });
        element3.addEventListener("pointerleave", _0x5374c2 => {
          if (_0x5374c2.pointerType !== "mouse") {
            return;
          }
          _0xaec0f2();
        });
        element3.addEventListener("click", event_158297 => {
          event_158297.stopPropagation();
          if (element3.__v2LastPointerType === "touch") {
            if (element_35d154 && document.body.contains(element_35d154)) {
              _0x3e0c48();
            } else {
              _0x37027a();
            }
            return;
          }
          _0x37027a();
        });
        return element3;
      };
      _0x4c6fad.forEach(_0x5d2e76 => element.appendChild(_0x5f38f1(_0x5d2e76)));
      element.appendChild(_0x20a4c7());
      document.body.appendChild(element);
      positionToolbarActionSubmenuAbove(toolbarActionPopupAnchorPositionGetter(), element);
      element.offsetHeight;
      element.style.pointerEvents = "auto";
      element.style.opacity = "1";
      element.style.transform = "translateY(0)";
      let _0x2e9f8b = 0;
      let _0x1659ce = null;
      const _0x2bb1de = () => {
        if (_0x2e9f8b) {
          cancelAnimationFrame(_0x2e9f8b);
        }
        _0x2e9f8b = 0;
        _0xf24345();
        if (_0x1659ce) {
          document.removeEventListener("pointerdown", _0x1659ce);
          _0x1659ce = null;
        }
      };
      const _0x517f0d = () => {
        if (element.__v2MultigridClosing) {
          return;
        }
        element.__v2MultigridClosing = true;
        _0x2bb1de();
        element.style.opacity = "0";
        element.style.pointerEvents = "none";
        element.style.transform = "translateY(10px)";
        setTimeout(() => element.remove(), 250);
      };
      element.__v2MultigridClose = _0x517f0d;
      const _0x53a95f = () => {
        if (!document.body.contains(element) || !document.body.contains(element_987979)) {
          _0x2bb1de();
          return;
        }
        if (!toolbarActionPopupAnchorPositionGetter.hasVisibleAnchor()) {
          _0x2e9f8b = requestAnimationFrame(_0x53a95f);
          return;
        }
        positionToolbarActionSubmenuAbove(toolbarActionPopupAnchorPositionGetter(), element);
        _0x2e9f8b = requestAnimationFrame(_0x53a95f);
      };
      _0x2e9f8b = requestAnimationFrame(_0x53a95f);
      _0x1659ce = _0xa01b89 => {
        if (element.__v2MultigridClosing) {
          return;
        }
        const __v2MultigridSubmenuEl = _0x27a4ec || element.__v2MultigridSubmenuEl;
        const _0x59aeb3 = element.contains(_0xa01b89.target);
        const _0x43c72c = __v2MultigridSubmenuEl && __v2MultigridSubmenuEl.contains(_0xa01b89.target);
        if (!_0x59aeb3 && !_0x43c72c && _0xa01b89.target !== element_987979) {
          _0x517f0d();
        }
      };
      setTimeout(() => document.addEventListener("pointerdown", _0x1659ce), 10);
    });
  }
}
