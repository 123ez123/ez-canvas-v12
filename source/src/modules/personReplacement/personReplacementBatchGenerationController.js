import { createTaskBatchCancellationController, runTaskBatchQueue } from "../../core/taskBatchExecution.js";
function normalizeText(_0x2953b9) {
  return String(_0x2953b9 ?? "").trim();
}
function isSameShotSelection(_0x7b508f, _0x4956b3) {
  return _0x7b508f.length === _0x4956b3.size && _0x7b508f.every(_0xb43718 => _0x4956b3.has(_0xb43718));
}
export function createPersonReplacementBatchGenerationController({
  getProject: _0x16c16c,
  buildImagePresentation: _0x166c2d,
  getCharacterAppearance: _0x59db49,
  runRequest: _0x72d9d4,
  requestRender: _0x5b7fa4,
  refreshShotSelectionControls: _0x589168,
  resolveCharacterImageBatchConcurrency: _0x204ad0,
  onGenerateReplacementImageRequested: _0x480f74,
  onCancelReplacementImageRequested: _0x148774,
  onGenerateReplacementVideoRequested: _0x466aca,
  onCancelReplacementVideoRequested: _0x2c5564,
  onGenerateCharacterImageRequested: _0x33692e,
  onGenerationBatchCompleted: _0x1ec746,
  windowObject = globalThis.window || globalThis
} = {}) {
  if (typeof _0x16c16c !== "function" || typeof _0x166c2d !== "function" || typeof _0x59db49 !== "function" || typeof _0x72d9d4 !== "function" || typeof _0x5b7fa4 !== "function" || typeof _0x589168 !== "function" || typeof _0x204ad0 !== "function") {
    throw new TypeError("Person replacement batch generation requires project and task adapters.");
  }
  const map = new Map();
  let _0x247d35 = 0;
  let _0xe83061 = false;
  let _0x53c80e = "";
  let set = new Set();
  let set2 = new Set();
  let _0x40da9f = null;
  const _0x201cc7 = () => {
    if (!_0x589168()) {
      _0x5b7fa4();
    }
  };
  const _0x248a6c = () => {
    const _0x2b9540 = _0x16c16c();
    return new Set(Array.isArray(_0x2b9540.workspace.selectedShotIds) ? _0x2b9540.workspace.selectedShotIds.map(normalizeText).filter(Boolean) : []);
  };
  const _0x3460ca = () => {
    const _0x2b3c36 = _0x16c16c();
    const text = normalizeText(_0x2b3c36.id);
    const _0x21d70c = _0x2b3c36.workspace.step === 3 ? "video" : "image";
    const _0x3a2b55 = _0x248a6c();
    if (!text || !_0x3a2b55.size) {
      return null;
    }
    return [...map.values()].find(_0x28d737 => _0x28d737.projectId === text && _0x28d737.kind === _0x21d70c && isSameShotSelection(_0x28d737.targetShotIds, _0x3a2b55)) || null;
  };
  const _0x294847 = () => {
    const _0xc53faf = _0x16c16c();
    const text = normalizeText(_0xc53faf.id);
    const _0x23a360 = _0xc53faf.workspace.step === 3 ? "video" : "image";
    return [...new Set([...map.values()].filter(_0xe0330c => _0xe0330c.projectId === text && _0xe0330c.kind === _0x23a360).flatMap(_0x57a1a4 => [..._0x57a1a4.generatingShotIds]))];
  };
  const _0x272c34 = () => {
    const _0x3c8a8a = _0x3460ca();
    return {
      active: Boolean(_0x3c8a8a),
      label: _0x3c8a8a?.label || "",
      generatingShotIds: _0x294847(),
      cancelRequested: _0x3c8a8a?.cancellation?.isRequested?.() === true
    };
  };
  const _0x37c236 = () => ({
    active: _0xe83061,
    label: _0x53c80e,
    generatingCharacterIds: [...set],
    cancelRequested: _0x40da9f?.isRequested?.() === true
  });
  const _0x50dbcb = () => Boolean(_0x3460ca());
  const _0x8ff8e3 = (_0x8960cf = "image") => {
    const _0x25c6bc = _0x16c16c();
    const _0x2ab65d = [...new Set(_0x25c6bc.workspace.selectedShotIds.map(normalizeText).filter(Boolean))];
    if (!_0x2ab65d.length) {
      return false;
    }
    const text = normalizeText(_0x25c6bc.workspace.selectedShotId);
    const _0xd4446d = _0x2ab65d.includes(text) ? [text, ..._0x2ab65d.filter(_0x33945d => _0x33945d !== text)] : _0x2ab65d;
    const _0x293513 = _0x8960cf === "video";
    const text2 = normalizeText(_0x25c6bc.id);
    const _0x5c2819 = [...map.values()].find(_0x5c735a => _0x5c735a.projectId === text2 && _0x5c735a.kind === _0x8960cf && isSameShotSelection(_0x5c735a.targetShotIds, new Set(_0xd4446d)));
    if (_0x5c2819) {
      return false;
    }
    const _0x6072f4 = _0x293513 ? [] : _0xd4446d.map(_0x5a1fc5 => _0x25c6bc.shots.find(_0x46d7b7 => _0x46d7b7.id === _0x5a1fc5)).filter(_0x4b2f14 => {
      if (!_0x4b2f14) {
        return false;
      }
      const _0x4c9652 = _0x166c2d({
        ..._0x25c6bc,
        workspace: {
          ..._0x25c6bc.workspace,
          selectedShotId: normalizeText(_0x4b2f14.id)
        }
      });
      return !_0x4c9652.gate.sceneOnly && _0x4c9652.gate.duplicateRoleLabels.length > 0;
    });
    if (_0x6072f4.length) {
      windowObject?.showToast?.("有 " + _0x6072f4.length + " 个镜头存在重复角色名，请先修改红色框中的角色。", "warn");
      return false;
    }
    const _0x459f44 = _0x293513 ? _0x466aca : _0x480f74;
    const _0x263a6a = _0x293513 ? "批量生成视频" : "批量生成";
    const taskBatchCancellationController = createTaskBatchCancellationController();
    const _0x2b9fcf = "shot-batch-" + ++_0x247d35;
    const _0x4d3ab1 = {
      id: _0x2b9fcf,
      projectId: text2,
      kind: _0x293513 ? "video" : "image",
      targetShotIds: _0xd4446d,
      generatingShotIds: new Set(_0xd4446d),
      activeShotIds: new Set(),
      cancellation: taskBatchCancellationController,
      label: _0x263a6a + " 0/" + _0xd4446d.length
    };
    map.set(_0x2b9fcf, _0x4d3ab1);
    _0x201cc7();
    let _0x5cff9 = 0;
    runTaskBatchQueue({
      targets: _0xd4446d,
      concurrency: _0xd4446d.length,
      shouldStop: taskBatchCancellationController.isRequested,
      onTargetStart: ({
        target: _0x3797c2
      }) => {
        _0x4d3ab1.activeShotIds.add(_0x3797c2);
      },
      runTarget: _0x37bedd => _0x72d9d4(_0x459f44, {
        projectId: text2,
        shotId: _0x37bedd,
        notifyCompletion: false
      }, {}, {
        applyCallbackResult: !_0x293513
      }),
      onTargetSettled: ({
        target: _0x13bbb2
      }) => {
        _0x4d3ab1.activeShotIds.delete(_0x13bbb2);
        _0x4d3ab1.generatingShotIds.delete(_0x13bbb2);
        _0x5cff9 += 1;
        _0x4d3ab1.label = taskBatchCancellationController.isRequested() ? "正在停止批量生成 · 已结束 " + _0x5cff9 + "/" + _0xd4446d.length : _0x263a6a + " " + _0x5cff9 + "/" + _0xd4446d.length;
        _0x201cc7();
      }
    }).then(_0xb95fd3 => {
      const _0x468519 = _0xb95fd3.filter(response_4595d1 => response_4595d1.status !== "cancelled");
      const _0x5dda49 = _0x468519.filter(response_1a8ce3 => response_1a8ce3.status === "fulfilled" && response_1a8ce3.value?.ok === true).length;
      _0x72d9d4(_0x1ec746, {
        kind: _0x293513 ? "video" : "image",
        projectId: text2,
        shotIds: _0xd4446d,
        totalCount: _0x468519.length,
        successCount: _0x5dda49,
        failureCount: _0x468519.length - _0x5dda49,
        ...(_0xb95fd3.length > _0x468519.length ? {
          cancelledCount: _0xb95fd3.length - _0x468519.length
        } : {})
      }, {}, {
        applyCallbackResult: false
      });
    }).finally(() => {
      if (map.get(_0x2b9fcf) !== _0x4d3ab1) {
        return;
      }
      map.delete(_0x2b9fcf);
      _0x201cc7();
    });
    return true;
  };
  const _0x193bb4 = () => {
    const _0xd32b1a = _0x3460ca();
    const cancellation = _0xd32b1a?.cancellation;
    if (!_0xd32b1a || !cancellation?.request?.()) {
      return false;
    }
    const _0x99967 = [..._0xd32b1a.activeShotIds];
    _0xd32b1a.generatingShotIds = new Set(_0x99967);
    _0xd32b1a.label = "正在停止批量生成";
    _0x201cc7();
    const _0x2dc78b = _0xd32b1a.kind === "video" ? _0x2c5564 : _0x148774;
    Promise.allSettled(_0x99967.map(_0x261ec0 => Promise.resolve(_0x72d9d4(_0x2dc78b, {
      projectId: _0xd32b1a.projectId,
      shotId: _0x261ec0
    }, {}, {
      applyCallbackResult: false
    }))));
    return true;
  };
  const _0x5a79b8 = () => {
    if (_0xe83061) {
      return false;
    }
    const _0x9c910 = _0x16c16c();
    const _0x5aa8c0 = [...new Set(_0x9c910.workspace.selectedAssetIds.map(normalizeText).filter(_0x57fde5 => _0x57fde5 && _0x9c910.characters.some(_0x61ad39 => _0x61ad39.id === _0x57fde5)))];
    if (!_0x5aa8c0.length) {
      return false;
    }
    const taskBatchCancellationController = createTaskBatchCancellationController();
    _0x40da9f = taskBatchCancellationController;
    _0xe83061 = true;
    set = new Set(_0x5aa8c0);
    set2 = new Set();
    _0x53c80e = "批量生成 0/" + _0x5aa8c0.length;
    _0x5b7fa4();
    let _0x29b695 = 0;
    const _0x4ce9b5 = _0x204ad0({
      targetCount: _0x5aa8c0.length,
      modelId: _0x9c910.settings.characterImageModelId,
      provider: _0x9c910.settings.characterImageProvider,
      providerProfileId: _0x9c910.settings.characterImageProviderProfileId
    });
    runTaskBatchQueue({
      targets: _0x5aa8c0,
      concurrency: _0x4ce9b5,
      shouldStop: taskBatchCancellationController.isRequested,
      onTargetStart: ({
        target: _0x422aa7
      }) => {
        set2.add(_0x422aa7);
      },
      runTarget: _0x5b8296 => {
        const _0x485386 = _0x16c16c();
        const _0xca6af8 = _0x485386.characters.find(_0x43572c => _0x43572c.id === _0x5b8296);
        return _0x72d9d4(_0x33692e, {
          characterId: _0x5b8296,
          appearanceId: _0x59db49(_0xca6af8)?.id,
          prompt: _0xca6af8?.description,
          promptPresetId: _0x485386.workspace.assetPromptPresetId,
          modelId: _0x485386.settings.characterImageModelId,
          provider: _0x485386.settings.characterImageProvider,
          providerProfileId: _0x485386.settings.characterImageProviderProfileId,
          generationParams: _0x485386.settings.characterImageGenerationParams,
          notifyCompletion: false
        });
      },
      onTargetSettled: ({
        target: _0x2f49f4
      }) => {
        set2.delete(_0x2f49f4);
        set.delete(_0x2f49f4);
        _0x29b695 += 1;
        _0x53c80e = taskBatchCancellationController.isRequested() ? "已取消后续生成 · 正在完成 " + set2.size + " 项" : "批量生成 " + _0x29b695 + "/" + _0x5aa8c0.length;
        _0x5b7fa4();
      }
    }).then(_0x3ca329 => {
      const _0xf300d3 = _0x3ca329.filter(response_3224b7 => response_3224b7.status !== "cancelled");
      const _0x251f91 = _0xf300d3.filter(response_df617 => response_df617.status === "fulfilled" && response_df617.value?.ok === true).length;
      _0x72d9d4(_0x1ec746, {
        kind: "asset",
        characterIds: _0x5aa8c0,
        totalCount: _0xf300d3.length,
        successCount: _0x251f91,
        failureCount: _0xf300d3.length - _0x251f91,
        ...(_0x3ca329.length > _0xf300d3.length ? {
          cancelledCount: _0x3ca329.length - _0xf300d3.length
        } : {})
      }, {}, {
        applyCallbackResult: false
      });
    }).finally(() => {
      if (_0x40da9f !== taskBatchCancellationController) {
        return;
      }
      _0xe83061 = false;
      _0x53c80e = "";
      set = new Set();
      set2 = new Set();
      _0x40da9f = null;
      _0x5b7fa4();
    });
    return true;
  };
  const _0x4a818c = () => {
    const _0x5cd2eb = _0x40da9f;
    if (!_0xe83061 || !_0x5cd2eb?.request?.()) {
      return false;
    }
    set = new Set(set2);
    _0x53c80e = set2.size ? "已取消后续生成 · 正在完成 " + set2.size + " 项" : "已取消后续生成";
    _0x5b7fa4();
    return true;
  };
  const _0x5bebde = () => {
    map.forEach(_0x4bcd09 => _0x4bcd09.cancellation?.request?.());
    _0x40da9f?.request?.();
  };
  return Object.freeze({
    cancelAssetBatch: _0x4a818c,
    cancelShotBatch: _0x193bb4,
    destroy: _0x5bebde,
    getAssetRenderState: _0x37c236,
    getMatchingShotSession: _0x3460ca,
    getShotRenderState: _0x272c34,
    isShotBatchForCurrentProject: _0x50dbcb,
    runAssetBatch: _0x5a79b8,
    runShotBatch: _0x8ff8e3
  });
}
