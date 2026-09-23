import { PERSON_REPLACEMENT_VIDEO_REFERENCE_KIND_CHARACTER_IMAGE, PERSON_REPLACEMENT_VIDEO_REFERENCE_KIND_REPLACEMENT_IMAGE, getPersonReplacementActiveImageResultIndex, getPersonReplacementImageResults, resolvePersonReplacementImageResultRef, resolvePersonReplacementVideoImageInput } from "./personReplacementProject.js";
function normalizeText(_0x278a53) {
  return String(_0x278a53 ?? "").trim();
}
function getShot(_0x7ccf3c, _0x5f5123) {
  const text = normalizeText(_0x5f5123);
  return (Array.isArray(_0x7ccf3c?.shots) ? _0x7ccf3c.shots : []).find(_0x2706f3 => normalizeText(_0x2706f3?.id) === text) || null;
}
function updateSourceImageResult(_0x42124b, _0x5c4dee, _0x4be8a4) {
  const _0x5c9694 = _0x5c4dee[_0x4be8a4];
  const personReplacementImageResultRef = resolvePersonReplacementImageResultRef(_0x5c9694);
  if (!_0x42124b || !personReplacementImageResultRef) {
    return null;
  }
  const _0xf30d8a = Object.prototype.hasOwnProperty.call(_0x5c9694, "userPrompt");
  return {
    ..._0x42124b,
    replacementImage: {
      ...(_0x42124b.replacementImage || {}),
      results: _0x5c4dee,
      activeIndex: _0x4be8a4
    },
    replacementImageRef: personReplacementImageResultRef,
    ...(_0xf30d8a ? {
      imagePrompt: normalizeText(_0x5c9694?.userPrompt)
    } : {})
  };
}
export function selectPersonReplacementVideoReference(_0x3b8b08 = {}, {
  targetShotId: _0x77ad80,
  sourceShotId: _0x10babf,
  resultIndex: _0x1d02ec,
  referencePersonId: _0x2aa6b5,
  referenceKind = PERSON_REPLACEMENT_VIDEO_REFERENCE_KIND_REPLACEMENT_IMAGE
} = {}) {
  const text = normalizeText(_0x77ad80);
  const text2 = normalizeText(_0x10babf);
  const shot = getShot(_0x3b8b08, text);
  if (!shot) {
    return {
      changed: false,
      project: _0x3b8b08
    };
  }
  if (referenceKind === PERSON_REPLACEMENT_VIDEO_REFERENCE_KIND_CHARACTER_IMAGE) {
    const _0x343395 = resolvePersonReplacementVideoImageInput(_0x3b8b08, shot, "character-reference").referenceOptions?.filter(_0x1b0a8c => _0x1b0a8c?.kind === PERSON_REPLACEMENT_VIDEO_REFERENCE_KIND_CHARACTER_IMAGE) || [];
    const text3 = normalizeText(_0x2aa6b5);
    const _0xc3dcd6 = _0x343395.find(_0x3a2a12 => normalizeText(_0x3a2a12?.reference?.personId) === text3) || (!text3 ? _0x343395[0] : null);
    const text4 = normalizeText(_0xc3dcd6?.reference?.personId);
    if (!_0xc3dcd6 || !text4) {
      return {
        changed: false,
        project: _0x3b8b08
      };
    }
    if (shot.replacementVideoReferenceKind === PERSON_REPLACEMENT_VIDEO_REFERENCE_KIND_CHARACTER_IMAGE && normalizeText(shot.replacementVideoReferencePersonId) === text4) {
      return {
        changed: false,
        project: _0x3b8b08
      };
    }
    return {
      changed: true,
      project: {
        ..._0x3b8b08,
        shots: _0x3b8b08.shots.map(_0x465d69 => normalizeText(_0x465d69?.id) === text ? {
          ..._0x465d69,
          replacementVideoReferenceKind: PERSON_REPLACEMENT_VIDEO_REFERENCE_KIND_CHARACTER_IMAGE,
          replacementVideoReferencePersonId: text4
        } : _0x465d69)
      }
    };
  }
  const shot2 = getShot(_0x3b8b08, text2);
  const personReplacementImageResults = getPersonReplacementImageResults(shot2);
  const _0x31f59c = Math.trunc(Number(_0x1d02ec));
  if (!shot2 || !Number.isInteger(_0x31f59c) || _0x31f59c < 0 || _0x31f59c >= personReplacementImageResults.length) {
    return {
      changed: false,
      project: _0x3b8b08
    };
  }
  const _0x12885a = updateSourceImageResult(shot2, personReplacementImageResults, _0x31f59c);
  const text3 = normalizeText(_0x12885a?.replacementImageRef);
  if (!_0x12885a || !text3) {
    return {
      changed: false,
      project: _0x3b8b08
    };
  }
  const _0x16ffd0 = shot.replacementVideoReferenceKind === PERSON_REPLACEMENT_VIDEO_REFERENCE_KIND_REPLACEMENT_IMAGE && normalizeText(shot.replacementVideoReferenceSourceShotId) === text2 && normalizeText(shot.replacementVideoReferenceImageRef) === text3 && getPersonReplacementActiveImageResultIndex(shot2, personReplacementImageResults) === _0x31f59c;
  if (_0x16ffd0) {
    return {
      changed: false,
      project: _0x3b8b08
    };
  }
  return {
    changed: true,
    sourceShotId: text2,
    resultIndex: _0x31f59c,
    imageRef: text3,
    project: {
      ..._0x3b8b08,
      shots: _0x3b8b08.shots.map(_0x32bce4 => {
        const text4 = normalizeText(_0x32bce4?.id);
        let _0x5d4cf5 = text4 === text2 ? _0x12885a : _0x32bce4;
        if (text4 === text) {
          const {
            replacementVideoReferencePersonId: replacementVideoReferencePersonId,
            ..._0x56e543
          } = _0x5d4cf5;
          _0x5d4cf5 = {
            ..._0x56e543,
            replacementVideoReferenceKind: PERSON_REPLACEMENT_VIDEO_REFERENCE_KIND_REPLACEMENT_IMAGE,
            replacementVideoReferenceSourceShotId: text2,
            replacementVideoReferenceImageRef: text3
          };
        }
        return _0x5d4cf5;
      })
    }
  };
}
export function switchPersonReplacementVideoReferenceResult(_0x2697f0 = {}, {
  targetShotId: _0x582ad2,
  sourceShotId: _0x18c3aa,
  currentResultIndex: _0x33f891,
  delta: _0x1322bb
} = {}) {
  const text = normalizeText(_0x582ad2);
  const text2 = normalizeText(_0x18c3aa);
  const shot = getShot(_0x2697f0, text);
  const shot2 = getShot(_0x2697f0, text2);
  const personReplacementImageResults = getPersonReplacementImageResults(shot2);
  if (!shot || !shot2 || personReplacementImageResults.length < 2) {
    return {
      changed: false,
      project: _0x2697f0
    };
  }
  const _0x4b0b20 = Math.trunc(Number(_0x33f891));
  const _0x49b8ca = Number.isInteger(_0x4b0b20) && _0x4b0b20 >= 0 && _0x4b0b20 < personReplacementImageResults.length ? _0x4b0b20 : getPersonReplacementActiveImageResultIndex(shot2, personReplacementImageResults);
  const _0x4d6609 = Math.sign(Number(_0x1322bb) || 0);
  if (!_0x4d6609) {
    return {
      changed: false,
      project: _0x2697f0
    };
  }
  const _0xec5dff = (_0x49b8ca + _0x4d6609 + personReplacementImageResults.length) % personReplacementImageResults.length;
  const personReplacementVideoImageInput = resolvePersonReplacementVideoImageInput(_0x2697f0, shot, "first-frame");
  const _0x198f83 = personReplacementVideoImageInput.referenceOptions?.[personReplacementVideoImageInput.activeReferenceIndex];
  const _0x2dc4b0 = shot.replacementVideoReferenceKind !== PERSON_REPLACEMENT_VIDEO_REFERENCE_KIND_CHARACTER_IMAGE && normalizeText(_0x198f83?.sourceShotId) === text2;
  if (_0x2dc4b0) {
    return selectPersonReplacementVideoReference(_0x2697f0, {
      targetShotId: text,
      sourceShotId: text2,
      resultIndex: _0xec5dff
    });
  }
  const _0x1b1342 = updateSourceImageResult(shot2, personReplacementImageResults, _0xec5dff);
  if (!_0x1b1342) {
    return {
      changed: false,
      project: _0x2697f0
    };
  }
  return {
    changed: true,
    sourceShotId: text2,
    resultIndex: _0xec5dff,
    imageRef: _0x1b1342.replacementImageRef,
    project: {
      ..._0x2697f0,
      shots: _0x2697f0.shots.map(_0x3139b5 => normalizeText(_0x3139b5?.id) === text2 ? _0x1b1342 : _0x3139b5)
    }
  };
}
