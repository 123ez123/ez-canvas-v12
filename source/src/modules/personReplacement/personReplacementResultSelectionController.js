import { getPersonReplacementActiveImageResultIndex, getPersonReplacementActiveVideoResultIndex, getPersonReplacementImageResults, getPersonReplacementVideoResults, resolvePersonReplacementImageResultRef, resolvePersonReplacementImageSourceRef, resolvePersonReplacementVideoImageInput, resolvePersonReplacementVideoResultRef } from "./personReplacementProject.js";
import { reconcilePersonReplacementShotGenerationState } from "./personReplacementShotMapping.js";
import { setPersonReplacementImageResultAsReference } from "./personReplacementImageIteration.js";
import { setPersonReplacementVideoResultAsReference } from "./personReplacementVideoIteration.js";
import { selectPersonReplacementVideoReference, switchPersonReplacementVideoReferenceResult } from "./personReplacementVideoReference.js";
import { PERSON_REPLACEMENT_OUTPUT_TRANSITIONS, transitionPersonReplacementOutput } from "./personReplacementOutputLineage.js";
function normalizeText(_0x451105) {
  return String(_0x451105 ?? "").trim();
}
export function createPersonReplacementResultSelectionController({
  getProject: _0x45b5d4,
  updateProject: _0x22b1e1,
  getShotSwitchDirection: _0x52ce94,
  captureImagePreviewSlide: _0x74731d,
  captureMiddlePreviewSlide: _0x15b0bc,
  captureVideoResultSlide: _0x4c1c28,
  playImagePreviewTransition: _0x3e5a27,
  playMiddlePreviewTransition: _0x555b4e,
  playVideoResultTransition: _0x4d5058,
  scrollShotCardIntoView: _0x2ba24e,
  captureResultHistoryMenu = () => null,
  restoreResultHistoryMenu = () => {},
  windowObject = globalThis.window || globalThis
} = {}) {
  if (typeof _0x45b5d4 !== "function" || typeof _0x22b1e1 !== "function" || typeof _0x52ce94 !== "function" || typeof _0x74731d !== "function" || typeof _0x15b0bc !== "function" || typeof _0x4c1c28 !== "function" || typeof _0x3e5a27 !== "function" || typeof _0x555b4e !== "function" || typeof _0x4d5058 !== "function" || typeof _0x2ba24e !== "function") {
    throw new TypeError("Person replacement result selection requires project and presentation adapters.");
  }
  const _0x142100 = (_0x2a03a3, _0x28a27b = true) => _0x28a27b ? transitionPersonReplacementOutput(_0x2a03a3, {
    type: PERSON_REPLACEMENT_OUTPUT_TRANSITIONS.INVALIDATE
  }) : _0x2a03a3;
  const _0x4a0ad2 = (_0x2f433d, _0x928b11, {
    selectShot: _0x3796cc = true,
    direction = ""
  } = {}) => {
    const _0x1a984f = _0x45b5d4();
    const text = normalizeText(_0x2f433d);
    const _0x66d01a = _0x1a984f.shots.find(_0x210fa1 => _0x210fa1.id === text);
    const personReplacementImageResults = getPersonReplacementImageResults(_0x66d01a);
    if (!_0x66d01a || !personReplacementImageResults.length) {
      return false;
    }
    const personReplacementActiveImageResultIndex = getPersonReplacementActiveImageResultIndex(_0x66d01a, personReplacementImageResults);
    const _0x39b974 = Math.max(0, Math.min(personReplacementImageResults.length - 1, Math.trunc(Number(_0x928b11) || 0)));
    const _0x310d5f = Object.prototype.hasOwnProperty.call(personReplacementImageResults[_0x39b974], "userPrompt");
    const text2 = normalizeText(personReplacementImageResults[_0x39b974]?.userPrompt);
    const _0x5f31f1 = Boolean(_0x310d5f && text2 !== normalizeText(_0x66d01a.imagePrompt));
    if (_0x39b974 === personReplacementActiveImageResultIndex && (!_0x3796cc || text === normalizeText(_0x1a984f.workspace.selectedShotId)) && !_0x5f31f1) {
      return false;
    }
    const _0x33fcaf = _0x3796cc && text !== normalizeText(_0x1a984f.workspace.selectedShotId);
    const _0x1b423d = direction || (_0x33fcaf ? _0x52ce94(text) : _0x39b974 > personReplacementActiveImageResultIndex ? "next" : "previous");
    const _0x2dcbc1 = _0x74731d();
    const personReplacementImageResultRef = resolvePersonReplacementImageResultRef(personReplacementImageResults[_0x39b974]);
    _0x22b1e1({
      ..._0x1a984f,
      shots: _0x1a984f.shots.map(_0x398fc1 => _0x398fc1.id === text ? {
        ..._0x398fc1,
        replacementImage: {
          ...(_0x398fc1.replacementImage || {}),
          results: personReplacementImageResults,
          activeIndex: _0x39b974
        },
        replacementImageRef: personReplacementImageResultRef,
        ...(_0x310d5f ? {
          imagePrompt: text2
        } : {})
      } : _0x398fc1),
      workspace: {
        ..._0x1a984f.workspace,
        selectedShotId: _0x3796cc ? text : _0x1a984f.workspace.selectedShotId
      }
    }, "replacement-image-result");
    _0x3e5a27(_0x1b423d || "next", _0x2dcbc1);
    if (_0x3796cc) {
      _0x2ba24e(text);
    }
    return true;
  };
  const _0x726550 = (_0x423dd6, _0x492a25, _0x383670 = {}) => {
    const _0x1d741f = _0x45b5d4();
    const text = normalizeText(_0x492a25 ?? _0x1d741f.workspace.selectedShotId);
    const _0x5b304c = _0x1d741f.shots.find(_0x4bb144 => _0x4bb144.id === text);
    const personReplacementImageResults = getPersonReplacementImageResults(_0x5b304c);
    if (!_0x5b304c || personReplacementImageResults.length < 2) {
      return false;
    }
    const personReplacementActiveImageResultIndex = getPersonReplacementActiveImageResultIndex(_0x5b304c, personReplacementImageResults);
    const _0x2d76c7 = (personReplacementActiveImageResultIndex + Math.sign(Number(_0x423dd6) || 0) + personReplacementImageResults.length) % personReplacementImageResults.length;
    return _0x4a0ad2(text, _0x2d76c7, {
      ..._0x383670,
      direction: Math.sign(Number(_0x423dd6) || 0) < 0 ? "previous" : "next"
    });
  };
  const _0x53bd01 = (_0x3db603, _0x5632dd) => {
    const _0x31957c = _0x45b5d4();
    const text = normalizeText(_0x3db603);
    const _0x242776 = _0x31957c.shots.find(_0x2c58d7 => _0x2c58d7.id === text);
    const personReplacementImageResults = getPersonReplacementImageResults(_0x242776);
    const _0x4c56d8 = Math.trunc(Number(_0x5632dd));
    if (!_0x242776 || !Number.isInteger(_0x4c56d8) || _0x4c56d8 < 0 || _0x4c56d8 >= personReplacementImageResults.length) {
      return false;
    }
    const personReplacementActiveImageResultIndex = getPersonReplacementActiveImageResultIndex(_0x242776, personReplacementImageResults);
    const _0x47abea = _0x31957c.shots.find(_0x1d68fd => _0x1d68fd.id === normalizeText(_0x31957c.workspace.selectedShotId));
    const personReplacementImageSourceRef = resolvePersonReplacementImageSourceRef(_0x47abea);
    const personReplacementImageResultRef = resolvePersonReplacementImageResultRef(personReplacementImageResults[_0x4c56d8]);
    const _0x9667a5 = personReplacementImageResultRef === normalizeText(_0x242776.imageIterationReferenceRef) ? normalizeText(_0x242776.keyframeRef) : personReplacementImageResultRef;
    const _0x5e5e96 = text !== normalizeText(_0x31957c.workspace.selectedShotId);
    const _0x225b79 = _0x5e5e96 || _0x4c56d8 !== personReplacementActiveImageResultIndex;
    const _0x49241c = _0x5e5e96 || _0x9667a5 !== personReplacementImageSourceRef;
    const _0x1f6b01 = _0x5e5e96 ? _0x52ce94(text) : _0x4c56d8 > personReplacementActiveImageResultIndex ? "next" : "previous";
    const _0x4e5975 = _0x225b79 ? _0x74731d() : null;
    const _0xd55f68 = _0x49241c ? _0x15b0bc() : null;
    const _0x1ca349 = captureResultHistoryMenu();
    const _0x2bbb15 = setPersonReplacementImageResultAsReference(_0x31957c, {
      shotId: text,
      resultIndex: _0x5632dd
    });
    if (!_0x2bbb15.changed) {
      return false;
    }
    _0x22b1e1(reconcilePersonReplacementShotGenerationState(_0x2bbb15.project, new Set(_0x2bbb15.changedShotIds)), "replacement-image-reference");
    if (_0x225b79) {
      _0x3e5a27(_0x1f6b01 || "next", _0x4e5975);
    }
    if (_0x49241c) {
      _0x555b4e(_0x1f6b01 || "next", _0xd55f68);
    }
    if (_0x5e5e96) {
      _0x2ba24e(text);
    }
    restoreResultHistoryMenu(_0x1ca349);
    windowObject?.showToast?.(_0x2bbb15.clearedReference ? "已取消下一轮参考图。" : "已设为下一轮参考图；人物绑定保持不变。", "success");
    return true;
  };
  const _0x166799 = (_0x1a20bd, _0x4dc79a) => {
    const _0x27d720 = _0x45b5d4();
    const text = normalizeText(_0x1a20bd);
    const _0x4d7226 = _0x27d720.shots.find(_0x1d2cbd => _0x1d2cbd.id === text);
    const personReplacementImageResults = getPersonReplacementImageResults(_0x4d7226);
    const _0xbe8b95 = Number(_0x4dc79a);
    if (!_0x4d7226 || personReplacementImageResults.length < 2 || !Number.isInteger(_0xbe8b95) || _0xbe8b95 < 0 || _0xbe8b95 >= personReplacementImageResults.length) {
      return false;
    }
    const _0x1f20d3 = captureResultHistoryMenu();
    const personReplacementActiveImageResultIndex = getPersonReplacementActiveImageResultIndex(_0x4d7226, personReplacementImageResults);
    const personReplacementImageResultRef = resolvePersonReplacementImageResultRef(personReplacementImageResults[personReplacementActiveImageResultIndex]);
    const _0x4d0d10 = personReplacementImageResults.filter((_0x15ab65, _0x392616) => _0x392616 !== _0xbe8b95);
    const _0x1c4ca8 = _0xbe8b95 < personReplacementActiveImageResultIndex ? personReplacementActiveImageResultIndex - 1 : _0xbe8b95 === personReplacementActiveImageResultIndex ? Math.min(_0xbe8b95, _0x4d0d10.length - 1) : personReplacementActiveImageResultIndex;
    const personReplacementImageResultRef2 = resolvePersonReplacementImageResultRef(_0x4d0d10[_0x1c4ca8]);
    const _0x38e306 = Object.prototype.hasOwnProperty.call(_0x4d0d10[_0x1c4ca8], "userPrompt");
    const text2 = normalizeText(_0x4d0d10[_0x1c4ca8]?.userPrompt);
    const _0x5926d7 = personReplacementImageResultRef2 !== personReplacementImageResultRef;
    _0x22b1e1({
      ..._0x27d720,
      shots: _0x27d720.shots.map(_0x326358 => _0x326358.id === text ? {
        ..._0x326358,
        replacementImage: {
          ...(_0x326358.replacementImage || {}),
          results: _0x4d0d10,
          activeIndex: _0x1c4ca8
        },
        replacementImageRef: personReplacementImageResultRef2,
        ...(_0x5926d7 && _0x38e306 ? {
          imagePrompt: text2
        } : {})
      } : _0x326358)
    }, "delete-replacement-image-result", {
      timelineShotId: text
    });
    restoreResultHistoryMenu(_0x1f20d3);
    return true;
  };
  const _0x317b41 = (_0x300777, _0x1d268f, {
    direction = ""
  } = {}) => {
    const _0x121b3b = _0x45b5d4();
    const text = normalizeText(_0x300777);
    const _0x2d2b22 = _0x121b3b.shots.find(_0x2c25d1 => _0x2c25d1.id === text);
    const personReplacementVideoResults = getPersonReplacementVideoResults(_0x2d2b22);
    if (!_0x2d2b22 || !personReplacementVideoResults.length) {
      return false;
    }
    const personReplacementActiveVideoResultIndex = getPersonReplacementActiveVideoResultIndex(_0x2d2b22, personReplacementVideoResults);
    const _0x39d9e7 = Math.max(0, Math.min(personReplacementVideoResults.length - 1, Math.trunc(Number(_0x1d268f) || 0)));
    if (_0x39d9e7 === personReplacementActiveVideoResultIndex) {
      return false;
    }
    const _0x260f52 = direction || (_0x39d9e7 > personReplacementActiveVideoResultIndex ? "next" : "previous");
    const _0x49036c = _0x4c1c28();
    const personReplacementVideoResultRef = resolvePersonReplacementVideoResultRef(personReplacementVideoResults[_0x39d9e7]);
    _0x22b1e1(_0x142100({
      ..._0x121b3b,
      shots: _0x121b3b.shots.map(_0x200174 => _0x200174.id === text ? {
        ..._0x200174,
        replacementVideo: {
          ...(_0x200174.replacementVideo || {}),
          results: personReplacementVideoResults,
          activeIndex: _0x39d9e7
        },
        resultVideoRef: personReplacementVideoResultRef,
        generationStatus: "succeeded",
        error: ""
      } : _0x200174)
    }), "replacement-video-result");
    _0x4d5058(_0x260f52, _0x49036c);
    return true;
  };
  const _0x3401a7 = (_0x15f662, _0x1f5253) => {
    const _0x3a2b9a = _0x45b5d4();
    const text = normalizeText(_0x15f662);
    const _0x16b1a3 = _0x3a2b9a.shots.find(_0x2c0be0 => _0x2c0be0.id === text);
    const personReplacementVideoResults = getPersonReplacementVideoResults(_0x16b1a3);
    const _0x409f3e = Number(_0x1f5253);
    if (!_0x16b1a3 || personReplacementVideoResults.length < 2 || !Number.isInteger(_0x409f3e) || _0x409f3e < 0 || _0x409f3e >= personReplacementVideoResults.length) {
      return false;
    }
    const _0x65feb4 = captureResultHistoryMenu();
    const personReplacementActiveVideoResultIndex = getPersonReplacementActiveVideoResultIndex(_0x16b1a3, personReplacementVideoResults);
    const personReplacementVideoResultRef = resolvePersonReplacementVideoResultRef(personReplacementVideoResults[personReplacementActiveVideoResultIndex]);
    const _0x3d98a7 = personReplacementVideoResults.filter((_0x455d21, _0x3e466f) => _0x3e466f !== _0x409f3e);
    const _0xa9d6a3 = _0x409f3e < personReplacementActiveVideoResultIndex ? personReplacementActiveVideoResultIndex - 1 : _0x409f3e === personReplacementActiveVideoResultIndex ? Math.min(_0x409f3e, _0x3d98a7.length - 1) : personReplacementActiveVideoResultIndex;
    const personReplacementVideoResultRef2 = resolvePersonReplacementVideoResultRef(_0x3d98a7[_0xa9d6a3]);
    const _0x37d61f = personReplacementVideoResultRef2 !== personReplacementVideoResultRef;
    _0x22b1e1(_0x142100({
      ..._0x3a2b9a,
      shots: _0x3a2b9a.shots.map(_0x333361 => _0x333361.id === text ? {
        ..._0x333361,
        replacementVideo: {
          ...(_0x333361.replacementVideo || {}),
          results: _0x3d98a7,
          activeIndex: _0xa9d6a3
        },
        resultVideoRef: personReplacementVideoResultRef2,
        ...(_0x37d61f ? {
          generationStatus: "succeeded",
          error: ""
        } : {})
      } : _0x333361)
    }, _0x37d61f), "delete-replacement-video-result");
    restoreResultHistoryMenu(_0x65feb4);
    return true;
  };
  const _0x25a3b4 = (_0x9e0938, _0xb8bd1d) => {
    const _0x3c6ea9 = _0x45b5d4();
    const _0x43dee3 = setPersonReplacementVideoResultAsReference(_0x3c6ea9, {
      shotId: _0x9e0938,
      resultIndex: _0xb8bd1d
    });
    if (!_0x43dee3.changed) {
      return false;
    }
    const selectedShotId = _0x43dee3.project.workspace.selectedShotId;
    const _0x23a8d7 = _0x3c6ea9.shots.find(_0x58b796 => _0x58b796.id === selectedShotId);
    const _0x31c044 = selectedShotId !== _0x3c6ea9.workspace.selectedShotId;
    const _0x48cd91 = getPersonReplacementActiveVideoResultIndex(_0x23a8d7) !== Math.trunc(Number(_0xb8bd1d));
    const _0x2aacf6 = _0x31c044 ? _0x52ce94(selectedShotId) : Number(_0xb8bd1d) > getPersonReplacementActiveVideoResultIndex(_0x23a8d7) ? "next" : "previous";
    const _0x5387f9 = _0x15b0bc();
    const _0x8173cf = _0x31c044 || _0x48cd91 ? _0x4c1c28() : null;
    const _0x222280 = captureResultHistoryMenu();
    _0x22b1e1(_0x142100(_0x43dee3.project, _0x48cd91), "replacement-video-reference");
    _0x555b4e(_0x2aacf6 || "next", _0x5387f9);
    if (_0x31c044 || _0x48cd91) {
      _0x4d5058(_0x2aacf6 || "next", _0x8173cf);
    }
    if (_0x31c044) {
      _0x2ba24e(selectedShotId);
    }
    restoreResultHistoryMenu(_0x222280);
    windowObject?.showToast?.(_0x43dee3.clearedReference ? "已取消下一轮参考视频。" : "已设为下一轮原视频；人物绑定保持不变。", "success");
    return true;
  };
  const _0x36b40b = (_0x7c2da3, _0x18f9be) => {
    const _0xbb0dcb = _0x45b5d4();
    const text = normalizeText(_0x18f9be ?? _0xbb0dcb.workspace.selectedShotId);
    const _0x34fa22 = _0xbb0dcb.shots.find(_0x25cf99 => _0x25cf99.id === text);
    const personReplacementVideoResults = getPersonReplacementVideoResults(_0x34fa22);
    if (!_0x34fa22 || personReplacementVideoResults.length < 2) {
      return false;
    }
    const personReplacementActiveVideoResultIndex = getPersonReplacementActiveVideoResultIndex(_0x34fa22, personReplacementVideoResults);
    const _0x16e8c2 = (personReplacementActiveVideoResultIndex + Math.sign(Number(_0x7c2da3) || 0) + personReplacementVideoResults.length) % personReplacementVideoResults.length;
    return _0x317b41(text, _0x16e8c2, {
      direction: Math.sign(Number(_0x7c2da3) || 0) < 0 ? "previous" : "next"
    });
  };
  const _0x360b07 = (_0x1158f0, _0x412e52, {
    sourceShotId = "",
    resultIndex: _0x325341,
    referencePersonId = "",
    referenceKind = ""
  } = {}) => {
    const _0x43f20e = _0x45b5d4();
    const text = normalizeText(_0x1158f0);
    const _0x1d8aa3 = _0x43f20e.shots.find(_0x500036 => _0x500036.id === text);
    const personReplacementVideoImageInput = resolvePersonReplacementVideoImageInput(_0x43f20e, _0x1d8aa3);
    const _0x5ab10b = Array.isArray(personReplacementVideoImageInput.referenceOptions) ? personReplacementVideoImageInput.referenceOptions : [];
    if (!_0x1d8aa3 || !_0x5ab10b.length) {
      return false;
    }
    const _0x52e9d0 = Math.max(0, Math.min(_0x5ab10b.length - 1, Math.trunc(Number(_0x412e52) || 0)));
    const _0x1a085d = _0x5ab10b[_0x52e9d0];
    const personReplacementVideoReference = selectPersonReplacementVideoReference(_0x43f20e, {
      targetShotId: text,
      sourceShotId: normalizeText(sourceShotId) || normalizeText(_0x1a085d?.sourceShotId),
      resultIndex: Number.isInteger(Math.trunc(Number(_0x325341))) ? Math.trunc(Number(_0x325341)) : _0x1a085d?.resultIndex,
      referencePersonId: normalizeText(referencePersonId) || normalizeText(_0x1a085d?.reference?.personId),
      referenceKind: normalizeText(referenceKind) || normalizeText(_0x1a085d?.kind)
    });
    if (!personReplacementVideoReference.changed) {
      return false;
    }
    _0x22b1e1(personReplacementVideoReference.project, "video-reference-change");
    return true;
  };
  const _0x326020 = ({
    targetShotId: _0x505eaa,
    sourceShotId: _0x42d072,
    currentResultIndex: _0x400251,
    delta: _0x47089d
  } = {}) => {
    const _0x22fcc9 = _0x45b5d4();
    const _0x52ab53 = switchPersonReplacementVideoReferenceResult(_0x22fcc9, {
      targetShotId: _0x505eaa ?? _0x22fcc9.workspace.selectedShotId,
      sourceShotId: _0x42d072,
      currentResultIndex: _0x400251,
      delta: _0x47089d
    });
    if (!_0x52ab53.changed) {
      return false;
    }
    _0x22b1e1(_0x52ab53.project, "video-reference-change");
    return true;
  };
  return Object.freeze({
    deleteImageResult: _0x166799,
    deleteVideoResult: _0x3401a7,
    selectImageResult: _0x4a0ad2,
    selectVideoReference: _0x360b07,
    selectVideoResult: _0x317b41,
    setImageReference: _0x53bd01,
    setVideoReference: _0x25a3b4,
    switchImageResult: _0x726550,
    switchVideoReferenceResult: _0x326020,
    switchVideoResult: _0x36b40b
  });
}
