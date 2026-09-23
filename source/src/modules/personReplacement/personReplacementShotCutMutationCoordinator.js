import { reversePersonReplacementVideoIteration } from "./personReplacementVideoIteration.js";
function normalizeText(_0x489f4b) {
  return String(_0x489f4b ?? "").trim();
}
function cloneJson(_0x3edb70) {
  return JSON.parse(JSON.stringify(_0x3edb70));
}
export function createPersonReplacementShotCutMutationCoordinator() {
  let _0x397add = 0;
  const map = new Map();
  const _0x34cb17 = () => {
    _0x397add += 1;
    return _0x397add;
  };
  const _0x3adab8 = _0x2472c2 => {
    const _0x44e7e3 = Number(_0x2472c2);
    if (_0x44e7e3 > 0) {
      _0x397add = Math.max(_0x397add, _0x44e7e3);
      return _0x44e7e3;
    }
    return _0x34cb17();
  };
  const _0x16bfbb = _0x595383 => Number(_0x595383) === _0x397add;
  const _0x3e5931 = ({
    projectId: _0x1799ae,
    shotId: _0x4aa110,
    completion: _0x4c3c05
  }) => {
    const _0x557c56 = _0x1799ae + "\0" + _0x4aa110;
    const _0xb21e1b = {
      projectId: _0x1799ae,
      shotId: _0x4aa110,
      completion: null
    };
    _0xb21e1b.completion = Promise.resolve(_0x4c3c05).finally(() => {
      if (map.get(_0x557c56) === _0xb21e1b) {
        map.delete(_0x557c56);
      }
    });
    map.set(_0x557c56, _0xb21e1b);
    return _0xb21e1b.completion;
  };
  const _0x6e1b9f = async ({
    projectId: _0x10021e,
    shotIds = null
  } = {}) => {
    const _0x24d829 = shotIds instanceof Set ? shotIds : null;
    const _0x5ab7f8 = [...map.values()].filter(_0x58e825 => _0x58e825.projectId === normalizeText(_0x10021e) && (!_0x24d829 || _0x24d829.has(_0x58e825.shotId))).map(_0x2299fe => _0x2299fe.completion);
    if (_0x5ab7f8.length) {
      await Promise.allSettled(_0x5ab7f8);
    }
  };
  return {
    acceptRevision: _0x3adab8,
    getRevision: () => _0x397add,
    invalidate: _0x34cb17,
    isCurrent: _0x16bfbb,
    nextRevision: _0x34cb17,
    trackReverseCompletion: _0x3e5931,
    waitForActiveReverse: _0x6e1b9f
  };
}
export function createPersonReplacementShotReverseOperation({
  coordinator: _0x4e87f0,
  getProject: _0x491208,
  setProject: _0x495d5a,
  snapshot: _0x21297a,
  showToast: _0x421368,
  updateShotCutRanges: _0x474750,
  enqueueMediaTask: _0x3da2ca,
  resolveMediaRef: _0x22bbbc,
  isDestroyed = () => false
} = {}) {
  return function _0x3e64f3({
    shotId: _0x56a679,
    isReversed = false,
    iterationReferenceRef = "",
    sourceRef = ""
  } = {}) {
    const _0x114d54 = _0x491208();
    const text = normalizeText(_0x56a679);
    const _0x175bb6 = _0x114d54.shots.find(_0xab929e => normalizeText(_0xab929e.id) === text);
    if (!_0x175bb6) {
      throw new Error("未找到需要倒放的片段");
    }
    if (iterationReferenceRef) {
      if (_0x175bb6.videoIterationReferenceRef !== iterationReferenceRef) {
        throw new Error("当前参考视频已变化，请重新打开裁剪。");
      }
      return reversePersonReplacementVideoIteration({
        project: _0x114d54,
        shot: _0x175bb6,
        isReversed: isReversed,
        sourceRef: sourceRef,
        getProject: _0x491208,
        setProject: _0x495d5a,
        enqueueMediaTask: _0x3da2ca,
        resolveMediaRef: _0x22bbbc,
        isDestroyed: isDestroyed
      });
    }
    const text2 = normalizeText(_0x114d54.id);
    const _0x316b5e = isReversed === true;
    const _0x17d114 = _0x175bb6.isReversed === true;
    const _0x1afca9 = _0x175bb6.materializedIsReversed === true;
    const _0x3891b4 = _0x4e87f0.nextRevision();
    const _0x397d17 = _0x17d114 !== _0x316b5e;
    const _0xb882dc = Boolean(_0x175bb6.videoRef) && _0x1afca9 === _0x316b5e;
    const _0xb8abe9 = {
      ..._0x114d54,
      shots: _0x114d54.shots.map(_0xed2e21 => _0xed2e21.id === text ? {
        ..._0xed2e21,
        isReversed: _0x316b5e,
        materializedIsReversed: _0x1afca9,
        materializationStatus: _0xb882dc ? "succeeded" : "running",
        materializationProgress: _0xb882dc ? 100 : 0,
        ...(_0x397d17 ? {
          replacementImage: {
            results: [],
            activeIndex: 0
          },
          replacementImageRef: ""
        } : {}),
        error: ""
      } : _0xed2e21),
      ...(_0x397d17 ? {
        workspace: {
          ..._0x114d54.workspace,
          imageGeneration: {
            status: "idle",
            shotId: "",
            error: ""
          },
          imageGenerationsByShotId: {},
          videoGeneration: {
            status: "idle",
            shotId: "",
            error: ""
          },
          videoGenerationsByShotId: {},
          videoPreparation: {
            status: "idle",
            progress: 0,
            error: ""
          }
        }
      } : {})
    };
    const _0x22a7ed = _0x495d5a(_0xb8abe9, {
      renderWorkspace: false
    });
    if (_0xb882dc) {
      return {
        project: _0x22a7ed,
        completion: _0x4e87f0.trackReverseCompletion({
          projectId: text2,
          shotId: text,
          completion: Promise.resolve({
            ok: true,
            project: cloneJson(_0x22a7ed),
            changedShotCount: 0
          })
        })
      };
    }
    const _0x1f1b7b = _0x22a7ed.shots.map(_0x5978ff => ({
      shotId: _0x5978ff.id,
      sourceId: _0x5978ff.sourceId,
      startSec: _0x5978ff.startTimeSec,
      endSec: _0x5978ff.endTimeSec,
      ...(_0x5978ff.isReversed === true ? {
        isReversed: true
      } : {})
    }));
    const _0x370ac1 = _0x474750({
      ranges: _0x1f1b7b,
      selectedShotId: _0x22a7ed.workspace.selectedShotId || text,
      renderWorkspace: false,
      notify: false,
      revision: _0x3891b4
    }).then(_0x658b7 => ({
      ok: _0x658b7?.stale !== true,
      ..._0x658b7
    })).catch(_0x52f2f0 => {
      const message = _0x52f2f0?.message || "视频倒放失败，请重试。";
      const _0x9891ff = _0x491208();
      if (!isDestroyed() && _0x4e87f0.isCurrent(_0x3891b4) && normalizeText(_0x9891ff.id) === text2) {
        _0x495d5a({
          ..._0x9891ff,
          shots: _0x9891ff.shots.map(_0x4d4507 => _0x4d4507.id === text ? {
            ..._0x4d4507,
            materializationStatus: "failed",
            materializationProgress: 0,
            error: message
          } : _0x4d4507)
        }, {
          renderWorkspace: false
        });
        _0x421368(message, "error");
      }
      return {
        ok: false,
        project: _0x21297a(),
        error: message,
        stale: !_0x4e87f0.isCurrent(_0x3891b4)
      };
    });
    return {
      project: _0x22a7ed,
      completion: _0x4e87f0.trackReverseCompletion({
        projectId: text2,
        shotId: text,
        completion: _0x370ac1
      })
    };
  };
}
