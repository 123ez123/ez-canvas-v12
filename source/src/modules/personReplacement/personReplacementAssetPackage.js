const PERSON_REPLACEMENT_ASSET_PACKAGE_CATEGORY = "替换工作室";
function normalizeText(_0x46a91a) {
  return String(_0x46a91a ?? "").trim();
}
function getAppearanceImage(_0x3b5d24 = {}, _0x425692 = null) {
  const _0x3665ab = _0x425692 && typeof _0x425692 === "object" ? _0x425692 : _0x3b5d24?.generatedImage && typeof _0x3b5d24.generatedImage === "object" ? _0x3b5d24.generatedImage : {};
  const text = normalizeText(_0x3665ab.localPath || _0x3b5d24?.localPath);
  const text2 = normalizeText(_0x3665ab.originalLocalPath || _0x3b5d24?.originalLocalPath);
  const text3 = normalizeText(_0x3665ab.displayLocalPath || _0x3b5d24?.displayLocalPath);
  return {
    ...(_0x3665ab && typeof _0x3665ab === "object" ? _0x3665ab : {}),
    ...(text ? {
      localPath: text
    } : {}),
    ...(text2 ? {
      originalLocalPath: text2
    } : {}),
    ...(text3 ? {
      displayLocalPath: text3
    } : {}),
    imageUrl: normalizeText(_0x3665ab?.imageUrl || _0x3665ab?.displayUrl || _0x3665ab?.url || _0x3b5d24?.imageUrl)
  };
}
export function buildPersonReplacementAssetPackageItemRequest({
  project = {},
  character = {},
  appearance = {},
  image = null
} = {}) {
  const text = normalizeText(project.id);
  const text2 = normalizeText(character.id);
  const text3 = normalizeText(appearance.id);
  const text4 = normalizeText(project.title) || "未命名人物替换项目";
  const text5 = normalizeText(character.name) || "未命名人物";
  const text6 = normalizeText(appearance.name) || "基础形象";
  return {
    packageKey: "person-replacement-project:" + text,
    packageName: text4,
    category: PERSON_REPLACEMENT_ASSET_PACKAGE_CATEGORY,
    itemKey: "person-replacement-appearance:" + text2 + ":" + text3,
    itemName: "人物｜" + text5 + "｜" + text6,
    image: getAppearanceImage(appearance, image),
    metadata: {
      sourceKind: "person-replacement-workspace",
      sourceProjectId: text
    },
    itemMetadata: {
      sourceKind: "person-replacement-workspace",
      sourceProjectId: text,
      sourceCharacterId: text2,
      sourceAppearanceId: text3
    }
  };
}
export async function savePersonReplacementAppearanceToAssetPackage({
  project = {},
  characterId = "",
  appearanceId = "",
  saveAssetPackageItem: _0x54599d,
  persistOutputFromUrl = null
} = {}) {
  const text = normalizeText(characterId);
  const text2 = normalizeText(appearanceId);
  const _0xb6149c = (Array.isArray(project.characters) ? project.characters : []).find(_0x265cc1 => normalizeText(_0x265cc1?.id) === text);
  const _0x4b3fc8 = (Array.isArray(_0xb6149c?.appearances) ? _0xb6149c.appearances : []).find(_0x435f98 => normalizeText(_0x435f98?.id) === text2);
  if (!_0xb6149c || !_0x4b3fc8) {
    throw new Error("当前形象不可加入总素材。");
  }
  if (!normalizeText(_0x4b3fc8.imageUrl)) {
    throw new Error("请先生成或上传当前形象。");
  }
  if (typeof _0x54599d !== "function") {
    throw new Error("总素材服务尚未初始化。");
  }
  let personReplacementAssetPackageItemRequest = buildPersonReplacementAssetPackageItemRequest({
    project: project,
    character: _0xb6149c,
    appearance: _0x4b3fc8
  });
  const text3 = normalizeText(personReplacementAssetPackageItemRequest.image?.imageUrl);
  const _0x3a300c = Boolean(normalizeText(personReplacementAssetPackageItemRequest.image?.localPath || personReplacementAssetPackageItemRequest.image?.originalLocalPath || personReplacementAssetPackageItemRequest.image?.displayLocalPath));
  if (!_0x3a300c && /^(?:https?:|blob:|data:)/i.test(text3) && typeof persistOutputFromUrl === "function") {
    const _0x37dec3 = await persistOutputFromUrl(text3, {
      kind: "image",
      ext: "png",
      dedupeKey: ["person-replacement-asset-package", normalizeText(project.id), text, text2, text3].join(":")
    });
    if (_0x37dec3?.error) {
      throw new Error(_0x37dec3.error);
    }
    const text4 = normalizeText(_0x37dec3?.displayUrl || _0x37dec3?.imageUrl || _0x37dec3?.url || _0x37dec3?.originalUrl || _0x37dec3?.thumbUrl || _0x37dec3?.displayLocalPath || _0x37dec3?.localPath);
    if (!text4) {
      throw new Error("保存当前形象失败：缺少稳定图片地址。");
    }
    personReplacementAssetPackageItemRequest = buildPersonReplacementAssetPackageItemRequest({
      project: project,
      character: _0xb6149c,
      appearance: _0x4b3fc8,
      image: {
        ...personReplacementAssetPackageItemRequest.image,
        ...(_0x37dec3 && typeof _0x37dec3 === "object" ? _0x37dec3 : {}),
        imageUrl: text4
      }
    });
  }
  const _0x1b3af2 = await _0x54599d(personReplacementAssetPackageItemRequest);
  const text4 = normalizeText(_0x1b3af2?.imageUrl || personReplacementAssetPackageItemRequest.image?.imageUrl);
  return {
    characterId: text,
    appearanceId: text2,
    imageUrl: text4,
    totalAssetRef: {
      assetId: normalizeText(_0x1b3af2?.assetId),
      itemIndex: Math.max(0, Math.trunc(Number(_0x1b3af2?.itemIndex) || 0)),
      itemKey: personReplacementAssetPackageItemRequest.itemKey,
      imageUrl: text4,
      updatedAt: Date.now()
    },
    itemCreated: _0x1b3af2?.itemCreated !== false,
    request: personReplacementAssetPackageItemRequest,
    result: _0x1b3af2
  };
}
export function readPersonReplacementLibraryAssets(_0x1f4907, _0xf2e30f = globalThis.console) {
  if (typeof _0x1f4907 !== "function") {
    return [];
  }
  try {
    const _0x4fffa0 = _0x1f4907();
    return (Array.isArray(_0x4fffa0) ? _0x4fffa0 : []).filter(_0x3aa0ee => ["image", "audio"].includes(normalizeText(_0x3aa0ee?.type || _0x3aa0ee?.mediaKind).toLowerCase()));
  } catch (error_545f62) {
    _0xf2e30f?.warn?.("[replacementStudio] failed to read asset library", error_545f62);
    return [];
  }
}
export function createPersonReplacementAppearanceAssetLibraryOperation({
  getProject: _0x43cf05,
  setProject: _0x3d2800,
  saveAssetPackageItem: _0x390d5b,
  persistOutputFromUrl: _0x52e99e,
  showToast = () => {}
} = {}) {
  const set = new Set();
  return async ({
    characterId = "",
    appearanceId = ""
  } = {}) => {
    const _0x2bd226 = _0x43cf05?.() || {};
    const text = normalizeText(_0x2bd226.id);
    const _0x5e04db = [text, normalizeText(characterId), normalizeText(appearanceId)].join(":");
    if (set.has(_0x5e04db)) {
      return null;
    }
    set.add(_0x5e04db);
    showToast("正在将当前形象加入总素材。", "info");
    try {
      const _0xda60a6 = await savePersonReplacementAppearanceToAssetPackage({
        project: _0x2bd226,
        characterId: characterId,
        appearanceId: appearanceId,
        saveAssetPackageItem: _0x390d5b,
        persistOutputFromUrl: _0x52e99e
      });
      const _0x19e0da = _0x43cf05?.() || {};
      if (normalizeText(_0x19e0da.id) !== text) {
        return null;
      }
      let _0x21a4e7 = false;
      const _0x1724da = (Array.isArray(_0x19e0da.characters) ? _0x19e0da.characters : []).map(_0x3aab1b => {
        if (normalizeText(_0x3aab1b.id) !== _0xda60a6.characterId) {
          return _0x3aab1b;
        }
        return {
          ..._0x3aab1b,
          appearances: _0x3aab1b.appearances.map(_0x21e02d => {
            if (normalizeText(_0x21e02d.id) !== _0xda60a6.appearanceId) {
              return _0x21e02d;
            }
            _0x21a4e7 = true;
            return {
              ..._0x21e02d,
              imageUrl: _0xda60a6.imageUrl || _0x21e02d.imageUrl,
              totalAssetRef: _0xda60a6.totalAssetRef
            };
          })
        };
      });
      if (!_0x21a4e7) {
        return null;
      }
      const _0x1b2e61 = _0x3d2800?.({
        ..._0x19e0da,
        characters: _0x1724da
      });
      showToast(_0xda60a6.itemCreated ? "当前形象已加入总素材。" : "已更新总素材中的当前形象。", "success");
      return {
        project: _0x1b2e61,
        ok: true,
        assetId: _0xda60a6.totalAssetRef.assetId,
        itemIndex: _0xda60a6.totalAssetRef.itemIndex
      };
    } catch (error_4b850c) {
      showToast(error_4b850c?.message || "加入总素材失败，请稍后重试。", "error");
      return null;
    } finally {
      set.delete(_0x5e04db);
    }
  };
}
