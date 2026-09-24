const LOCAL_SAVE_FAILURE = '视频已返回，但保存到本地失败';

export function isFailedVideoOutputLocalization(node = {}) {
  const messages = [node.jobError, node.error, node.asyncTaskError, node.rhStatusMessage];
  if (Array.isArray(node.videos)) {
    messages.push(...node.videos.map(video => video?.error || video?.saveError));
  }
  return messages.some(message => String(message || '').includes(LOCAL_SAVE_FAILURE));
}
