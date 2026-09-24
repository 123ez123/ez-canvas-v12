import assert from "node:assert/strict";
import { test } from "node:test";

import { post } from "../../source/api/requester.js";

test("POST keeps JSON content type when custom headers are supplied", async () => {
  const originalFetch = globalThis.fetch;
  let captured;
  globalThis.fetch = async (url, options) => {
    captured = { url, options };
    return new Response(JSON.stringify({ code: 0 }), {
      status: 200,
      headers: { "Content-Type": "application/json" }
    });
  };
  try {
    const endpoint = "https://www.runninghub.cn/openapi/v2/run/ai-app/2047787809091620866";
    await post("http://127.0.0.1:8779/api/v2/proxy/image", {
      apiUrl: endpoint,
      apiKey: "synthetic-test-key",
      nodeInfoList: []
    }, {
      buildUrl: false,
      provider: "runninghubwf",
      headers: { "X-AIC-Install-Id": "synthetic-install-id" }
    });
    assert.equal(captured.options.headers["Content-Type"], "application/json");
    assert.equal(captured.options.headers["X-AIC-Install-Id"], "synthetic-install-id");
    assert.equal(JSON.parse(captured.options.body).apiUrl, endpoint);
  } finally {
    globalThis.fetch = originalFetch;
  }
});
