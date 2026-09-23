import { getPersonReplacementImageResults, resolvePersonReplacementImageResultRef } from "./personReplacementProject.js";
function normalizeText(_0x45693f) {
  return String(_0x45693f ?? "").trim();
}
export function setPersonReplacementImageResultAsReference(_0x20912f = {}, {
  shotId = "",
  resultIndex = 0
} = {}) {
  const text = normalizeText(shotId);
  const _0x2c4bf5 = Array.isArray(_0x20912f?.shots) ? _0x20912f.shots : [];
  const index = _0x2c4bf5.findIndex(_0x4be3af => normalizeText(_0x4be3af?.id) === text);
  const _0x2e449b = _0x2c4bf5[index];
  const personReplacementImageResults = getPersonReplacementImageResults(_0x2e449b);
  const _0x1af835 = Math.trunc(Number(resultIndex));
  const personReplacementImageResultRef = resolvePersonReplacementImageResultRef(personReplacementImageResults[_0x1af835]);
  if (index < 0 || !Number.isInteger(_0x1af835) || _0x1af835 < 0 || _0x1af835 >= personReplacementImageResults.length || !personReplacementImageResultRef) {
    return {
      project: _0x20912f,
      changed: false,
      changedShotIds: [],
      imageRef: ""
    };
  }
  const text2 = normalizeText(_0x2e449b?.keyframeRef);
  const text3 = normalizeText(_0x2e449b?.imageIterationReferenceRef);
  const _0x50d493 = {
    ..._0x2e449b,
    replacementImage: {
      ...(_0x2e449b?.replacementImage || {}),
      results: personReplacementImageResults,
      activeIndex: _0x1af835
    },
    replacementImageRef: personReplacementImageResultRef
  };
  const _0x136e70 = _0x5153c9 => ({
    ..._0x20912f,
    shots: _0x2c4bf5.map((_0x17e83b, _0x4efbdc) => _0x4efbdc === index ? _0x5153c9 : _0x17e83b),
    workspace: {
      ...(_0x20912f?.workspace || {}),
      selectedShotId: text
    }
  });
  if (personReplacementImageResultRef === text3) {
    const _0x1312be = {
      ..._0x50d493
    };
    delete _0x1312be.imageIterationReferenceRef;
    return {
      project: _0x136e70(_0x1312be),
      changed: true,
      changedShotIds: [text],
      imageRef: text2,
      clearedReference: true
    };
  }
  const _0x1bc8f3 = {
    ..._0x50d493,
    imageIterationReferenceRef: personReplacementImageResultRef
  };
  return {
    project: _0x136e70(_0x1bc8f3),
    changed: true,
    changedShotIds: [text],
    imageRef: personReplacementImageResultRef
  };
}
