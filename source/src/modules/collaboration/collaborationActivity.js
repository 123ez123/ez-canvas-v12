import { reviewElement, reviewTime } from "./collaborationReviewDom.js";
const LABELS = {
  create: "新增了",
  update: "修改了",
  delete: "删除了",
  generating: "开始生成",
  generationEnd: "结束生成",
  comment: "评论了",
  resolve: "解决了评论：",
  reopen: "重新打开评论："
};
export function createCollaborationActivity({
  root: _0x55c883,
  getState: _0x407bfb,
  actions: _0x4e8259
}) {
  const element_5f1cd0 = reviewElement("details", "collaboration-activity");
  const _0x5236be = reviewElement("summary", "", "协作动态");
  _0x5236be.tabIndex = 0;
  const element_333733 = reviewElement("p", "collaboration-feedback");
  element_333733.setAttribute("role", "status");
  const element_5e26cd = reviewElement("button", "collaboration-button", "重试加载");
  element_5e26cd.addEventListener("click", () => _0x4e8259.refreshReview?.());
  const element_27632b = reviewElement("div", "collaboration-activity-list");
  element_27632b.setAttribute("aria-label", "最近协作动态");
  element_5f1cd0.append(_0x5236be, element_333733, element_5e26cd, element_27632b);
  _0x55c883.append(element_5f1cd0);
  let _0x6cdc72 = "";
  let _0xfa8912 = "";
  const map = new Map();
  element_5f1cd0.addEventListener("toggle", () => {
    if (element_5f1cd0.open) {
      _0x421f3a();
    }
  });
  function _0x421f3a() {
    const _0x411b2e = _0x407bfb();
    const review = _0x411b2e.session?.review;
    if (_0xfa8912 !== _0x411b2e.session?.roomId) {
      _0xfa8912 = _0x411b2e.session?.roomId;
      _0x6cdc72 = "";
      element_5f1cd0.open = false;
      map.clear();
      element_27632b.replaceChildren();
    }
    if (!element_5f1cd0.open) {
      return;
    }
    const _0x3b1cc0 = !!review?.loading && review.revision < 0;
    const error = review?.error || (_0x3b1cc0 ? "正在加载动态…" : "最近 100 条操作");
    if (element_333733.textContent !== error) {
      element_333733.textContent = error;
    }
    element_333733.classList.toggle("is-pending", _0x3b1cc0);
    element_5e26cd.hidden = !review?.error;
    element_5e26cd.disabled = !!review?.loading;
    const _0x415480 = JSON.stringify(review?.activities || []);
    if (_0x6cdc72 !== _0x415480) {
      _0x6cdc72 = _0x415480;
      const scrollTop = element_27632b.scrollTop;
      const top = element_27632b.getBoundingClientRect().top;
      const element_3b0d23 = scrollTop > 0 ? [...element_27632b.children].find(element_1c0f48 => element_1c0f48.getBoundingClientRect().bottom > top) : null;
      const top2 = element_3b0d23?.getBoundingClientRect().top;
      const set = new Set();
      let firstChild = element_27632b.firstChild;
      for (const _0x44e0a9 of review?.activities || []) {
        set.add(_0x44e0a9.seq);
        let element_5293ac = map.get(_0x44e0a9.seq);
        if (!element_5293ac) {
          element_5293ac = reviewElement("div", "collaboration-activity-item");
          element_5293ac.classList.toggle("is-mentioned", _0x44e0a9.mentions?.includes(_0x411b2e.actorId));
          element_5293ac.append(reviewElement("span", "", _0x44e0a9.name + " " + (LABELS[_0x44e0a9.kind] || "操作了")));
          for (const _0x4df009 of _0x44e0a9.nodes) {
            const element_3e49b6 = reviewElement("button", "collaboration-button collaboration-text-action", _0x4df009.name);
            element_3e49b6.dataset.nodeId = _0x4df009.id;
            element_3e49b6.disabled = _0x4e8259.hasReviewNode ? !_0x4e8259.hasReviewNode(_0x4df009.id) : true;
            element_3e49b6.addEventListener("click", () => _0x4e8259.openReviewNode?.(_0x4df009.id, ["comment", "resolve", "reopen"].includes(_0x44e0a9.kind)));
            element_5293ac.append(element_3e49b6);
          }
          element_5293ac.append(reviewElement("time", "collaboration-subtle", reviewTime(_0x44e0a9.created)));
          map.set(_0x44e0a9.seq, element_5293ac);
        }
        if (element_5293ac !== firstChild) {
          element_27632b.insertBefore(element_5293ac, firstChild);
        }
        firstChild = element_5293ac.nextSibling;
      }
      while (firstChild) {
        const nextSibling = firstChild.nextSibling;
        firstChild.remove();
        firstChild = nextSibling;
      }
      for (const _0x59d697 of map.keys()) {
        if (!set.has(_0x59d697)) {
          map.delete(_0x59d697);
        }
      }
      if (!element_27632b.childElementCount) {
        element_27632b.append(reviewElement("p", "collaboration-subtle", "还没有协作动态"));
      }
      element_27632b.scrollTop = element_3b0d23?.isConnected ? element_27632b.scrollTop + element_3b0d23.getBoundingClientRect().top - top2 : scrollTop;
    }
    for (const _0x564903 of element_27632b.querySelectorAll("button[data-node-id]")) {
      const _0x14336e = !_0x4e8259.hasReviewNode?.(_0x564903.dataset.nodeId);
      if (_0x564903.disabled !== _0x14336e) {
        _0x564903.disabled = _0x14336e;
      }
    }
  }
  return {
    render: _0x421f3a
  };
}
