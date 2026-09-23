import { buildStoryReplicationAdaptationInput, prepareStoryReplicationGenerationScript } from "../../../api/storyReplicationAdaptationApi.js";
import { parseUploadedStoryEpisodeScenes } from "./storyScriptImport.js";
import { getStoryReplicationBindingError } from "./storyReplicationReplacement.js";
export function assertStoryReplicationGenerationCurrent(_0x83ce41, _0x24177b) {
  if (!_0x24177b.replication?.generationPrepared) {
    return;
  }
  const _0xed0823 = _0x83ce41.episodes.find(_0x485ede => _0x485ede.id === _0x24177b.id);
  if (!_0xed0823 || JSON.stringify(buildStoryReplicationAdaptationInput({
    project: _0x83ce41.project,
    episode: _0xed0823,
    assets: _0x83ce41.assets
  })) !== _0x24177b.replication.adaptedScript.inputKey) {
    throw new Error("替换设置或原片核对内容已变化，请按最新设置重新生成；本次结果未覆盖原片。");
  }
}
export async function prepareStoryReplicationGenerationEpisode({
  episode: _0xd1f52e,
  projectData: _0x454a96,
  execution: _0x577d8c,
  onInvocation: _0x5ec252,
  onProgress: _0x2c373d,
  isActive: _0x5cfb2a,
  persist: _0x4b12d7,
  request = prepareStoryReplicationGenerationScript
}) {
  if (!_0xd1f52e.replication?.sourceAnalysis) {
    return _0xd1f52e;
  }
  const storyReplicationBindingError = getStoryReplicationBindingError(_0x454a96);
  if (storyReplicationBindingError) {
    throw new Error(storyReplicationBindingError);
  }
  const storyReplicationAdaptationInput = buildStoryReplicationAdaptationInput({
    project: _0x454a96.project,
    episode: _0xd1f52e,
    assets: _0x454a96.assets
  });
  const _0x3b132a = JSON.stringify(storyReplicationAdaptationInput);
  let adaptedScript = _0xd1f52e.replication.adaptedScript;
  if (adaptedScript?.inputKey !== _0x3b132a) {
    _0x2c373d?.({
      message: "正在按人物替换和对白语言整理原剧情分镜正文"
    });
    const _0x33818d = await request({
      input: storyReplicationAdaptationInput,
      model: _0x577d8c.modelId,
      provider: _0x577d8c.provider,
      providerProfileId: _0x577d8c.providerProfileId,
      onInvocation: _0x5ec252
    });
    if (!_0x5cfb2a()) {
      throw new Error("视频生成所属项目已失效。");
    }
    if (JSON.stringify(buildStoryReplicationAdaptationInput({
      project: _0x454a96.project,
      episode: _0xd1f52e,
      assets: _0x454a96.assets
    })) !== _0x3b132a) {
      throw new Error("替换设置已变化，请按最新设置重新生成；原片分析已保留。");
    }
    adaptedScript = {
      ..._0x33818d,
      inputKey: _0x3b132a
    };
    _0xd1f52e.replication.adaptedScript = adaptedScript;
    try {
      await _0x4b12d7();
    } catch (error_4a662e) {
      delete _0xd1f52e.replication.adaptedScript;
      throw error_4a662e;
    }
  }
  if (!_0x5cfb2a()) {
    throw new Error("视频生成所属项目已失效。");
  }
  return {
    ..._0xd1f52e,
    title: adaptedScript.title || _0xd1f52e.title,
    synopsis: adaptedScript.fullScript.slice(0, 180),
    script: {
      ..._0xd1f52e.script,
      fullText: adaptedScript.fullScript,
      scenes: parseUploadedStoryEpisodeScenes({
        fullText: adaptedScript.fullScript,
        episodeRef: _0xd1f52e.id,
        fallbackHeading: adaptedScript.title || _0xd1f52e.title
      })
    },
    replication: {
      ..._0xd1f52e.replication,
      generationPrepared: true
    }
  };
}
