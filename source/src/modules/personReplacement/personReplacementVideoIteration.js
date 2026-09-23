import { getPersonReplacementVideoResults, resolvePersonReplacementVideoResultRef, resolvePersonReplacementVideoSourceRef } from "./personReplacementProject.js";
export function setPersonReplacementVideoResultAsReference(_0x56f278 = {}, {
  shotId = "",
  resultIndex = 0
} = {}) {
  const _0x144fd3 = String(shotId ?? "").trim();
  const _0x4f34ec = Array.isArray(_0x56f278.shots) ? _0x56f278.shots : [];
  const _0x36f5c0 = _0x4f34ec.find(_0x16f793 => _0x16f793.id === _0x144fd3);
  const personReplacementVideoResults = getPersonReplacementVideoResults(_0x36f5c0);
  const _0xf4b58c = Math.trunc(Number(resultIndex));
  const personReplacementVideoResultRef = resolvePersonReplacementVideoResultRef(personReplacementVideoResults[_0xf4b58c]);
  if (!_0x36f5c0 || !Number.isInteger(_0xf4b58c) || _0xf4b58c < 0 || _0xf4b58c >= personReplacementVideoResults.length || !personReplacementVideoResultRef) {
    return {
      project: _0x56f278,
      changed: false
    };
  }
  const _0xc316da = personReplacementVideoResultRef === _0x36f5c0.videoIterationReferenceRef;
  const _0x44e52d = {
    ..._0x36f5c0,
    replacementVideo: {
      ..._0x36f5c0.replacementVideo,
      results: personReplacementVideoResults,
      activeIndex: _0xf4b58c
    },
    resultVideoRef: personReplacementVideoResultRef
  };
  delete _0x44e52d.videoIterationInputRef;
  delete _0x44e52d.videoIterationInputIsReversed;
  if (_0xc316da) {
    delete _0x44e52d.videoIterationReferenceRef;
  } else {
    _0x44e52d.videoIterationReferenceRef = personReplacementVideoResultRef;
  }
  return {
    changed: true,
    clearedReference: _0xc316da,
    project: {
      ..._0x56f278,
      shots: _0x4f34ec.map(_0x499dcc => _0x499dcc === _0x36f5c0 ? _0x44e52d : _0x499dcc),
      workspace: {
        ..._0x56f278.workspace,
        selectedShotId: _0x144fd3
      }
    }
  };
}
export function reversePersonReplacementVideoIteration({
  project: _0x289dc0,
  shot: _0x586b2a,
  isReversed: _0x41e948,
  sourceRef: _0x14a212,
  getProject: _0x5994ff,
  setProject: _0x4da253,
  enqueueMediaTask: _0x531ce8,
  resolveMediaRef: _0x21c766,
  isDestroyed: _0xf56820
}) {
  const videoIterationReferenceRef = _0x586b2a.videoIterationReferenceRef;
  if (resolvePersonReplacementVideoSourceRef(_0x586b2a) !== _0x14a212) {
    throw new Error("当前参考视频已变化，请重新打开裁剪。");
  }
  const _0xbdd877 = (async () => {
    const _0x2bc579 = await _0x531ce8({
      kind: "videoReverse",
      src: _0x14a212
    }, {
      wait: true,
      timeout: 600000
    });
    const personReplacementVideoResultRef = resolvePersonReplacementVideoResultRef(_0x21c766(_0x2bc579));
    if (_0x2bc579?.success === false || !personReplacementVideoResultRef) {
      throw new Error(_0x2bc579?.error || "参考视频倒放失败。");
    }
    const _0x5d2380 = _0x5994ff();
    const _0x56029c = _0x5d2380.shots.find(_0x5b8eec => _0x5b8eec.id === _0x586b2a.id);
    if (_0xf56820() || _0x5d2380.id !== _0x289dc0.id || _0x56029c?.videoIterationReferenceRef !== videoIterationReferenceRef || resolvePersonReplacementVideoSourceRef(_0x56029c) !== _0x14a212) {
      return {
        ok: false,
        stale: true
      };
    }
    const _0x250b1e = _0x4da253({
      ..._0x5d2380,
      shots: _0x5d2380.shots.map(_0x15652c => _0x15652c === _0x56029c ? {
        ..._0x15652c,
        videoIterationInputRef: personReplacementVideoResultRef,
        videoIterationInputIsReversed: _0x41e948 === true
      } : _0x15652c)
    }, {
      renderWorkspace: false
    });
    return {
      ok: true,
      project: _0x250b1e
    };
  })();
  return {
    project: _0x289dc0,
    completion: _0xbdd877
  };
}
