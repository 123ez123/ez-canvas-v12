import { reviewElement, reviewTime } from "./collaborationReviewDom.js";
export function renderCommentThreads({
  list: element_3c8590,
  comments: _0x1bb9bb,
  session: _0x57c814,
  reply: _0x30c85c,
  resolve: _0x1d7418
}) {
  const scrollTop = element_3c8590.scrollTop;
  element_3c8590.replaceChildren();
  const map = new Map(_0x57c814.state.members.map(_0x323212 => [_0x323212.id, _0x323212.name]));
  for (const _0x4c708c of _0x1bb9bb.filter(_0x27eb22 => _0x27eb22.id === _0x27eb22.thread)) {
    const element_1955f2 = reviewElement("section", "collaboration-comment-thread");
    element_1955f2.classList.toggle("is-resolved", !!_0x4c708c.resolved);
    for (const _0x18e25a of [_0x4c708c, ..._0x1bb9bb.filter(_0x48e4b2 => _0x48e4b2.thread === _0x4c708c.id && _0x48e4b2.id !== _0x4c708c.id)]) {
      const element_9c88d7 = reviewElement("div", "collaboration-comment-message");
      element_9c88d7.classList.toggle("is-mentioned", _0x18e25a.mentions.includes(_0x57c814.state.actorId));
      element_9c88d7.append(reviewElement("strong", "", map.get(_0x18e25a.actor) || _0x18e25a.name), reviewElement("time", "collaboration-subtle", reviewTime(_0x18e25a.created)), reviewElement("p", "", _0x18e25a.body));
      element_1955f2.append(element_9c88d7);
    }
    const _0x3c3bf8 = reviewElement("div", "collaboration-actions");
    if (!_0x4c708c.resolved) {
      const element_4336ae = reviewElement("button", "collaboration-button", "回复");
      element_4336ae.addEventListener("click", () => _0x30c85c(_0x4c708c));
      _0x3c3bf8.append(element_4336ae);
    } else {
      _0x3c3bf8.append(reviewElement("span", "collaboration-subtle", "已解决"));
    }
    if (_0x4c708c.actor === _0x57c814.state.actorId || ["owner", "admin"].includes(_0x57c814.state.role)) {
      const element_4e95a8 = reviewElement("button", "collaboration-button", _0x4c708c.resolved ? "重新打开" : "标记解决");
      element_4e95a8.addEventListener("click", () => _0x1d7418(_0x4c708c, element_4e95a8));
      _0x3c3bf8.append(element_4e95a8);
    }
    element_1955f2.append(_0x3c3bf8);
    element_3c8590.append(element_1955f2);
  }
  if (!_0x1bb9bb.length) {
    element_3c8590.append(reviewElement("p", "collaboration-subtle", "还没有评论，写下你的建议吧"));
  }
  element_3c8590.scrollTop = scrollTop;
}
