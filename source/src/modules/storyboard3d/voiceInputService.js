function getRecognitionConstructor(_0x2639cb) {
  return _0x2639cb?.SpeechRecognition || _0x2639cb?.webkitSpeechRecognition || null;
}
export function isStoryboard3DVoiceInputSupported(_0x1688b0 = globalThis.window) {
  return typeof getRecognitionConstructor(_0x1688b0) === "function";
}
function collectRecognitionText(_0x4fa1ad) {
  const _0x5c8505 = [];
  const _0x5c6726 = [];
  const results = _0x4fa1ad?.results || [];
  const _0xc8d74f = Math.max(0, Number(_0x4fa1ad?.resultIndex || 0));
  for (let _0x3d148f = _0xc8d74f; _0x3d148f < results.length; _0x3d148f += 1) {
    const _0x48402f = results[_0x3d148f];
    const _0x55101f = String(_0x48402f?.[0]?.transcript || "").trim();
    if (!_0x55101f) {
      continue;
    }
    if (_0x48402f.isFinal) {
      _0x5c8505.push(_0x55101f);
    } else {
      _0x5c6726.push(_0x55101f);
    }
  }
  return {
    finalText: _0x5c8505.join(" ").trim(),
    interimText: _0x5c6726.join(" ").trim()
  };
}
export class Storyboard3DVoiceInputService {
  constructor({
    windowObject = globalThis.window,
    lang = "zh-CN",
    continuous = false,
    interimResults = true,
    onStateChange: _0x172605,
    onTranscript: _0x4f9035,
    onError: _0x41bc09
  } = {}) {
    this.window = windowObject;
    this.lang = lang;
    this.continuous = Boolean(continuous);
    this.interimResults = Boolean(interimResults);
    this.onStateChange = _0x172605;
    this.onTranscript = _0x4f9035;
    this.onError = _0x41bc09;
    this.recognition = null;
    this.state = "idle";
    this.finalTranscript = "";
    this._stopping = false;
  }
  isSupported() {
    return isStoryboard3DVoiceInputSupported(this.window);
  }
  _setState(_0x5ce201, _0x22fd1b = {}) {
    if (this.state === _0x5ce201 && Object.keys(_0x22fd1b).length === 0) {
      return;
    }
    this.state = _0x5ce201;
    this.onStateChange?.({
      state: _0x5ce201,
      ..._0x22fd1b
    });
  }
  _bindRecognition(_0x18d891) {
    _0x18d891.lang = this.lang;
    _0x18d891.continuous = this.continuous;
    _0x18d891.interimResults = this.interimResults;
    _0x18d891.maxAlternatives = 1;
    _0x18d891.onstart = () => {
      this._stopping = false;
      this._setState("listening");
    };
    _0x18d891.onspeechstart = () => this._setState("transcribing");
    _0x18d891.onresult = _0x373f6d => {
      const {
        finalText: finalText,
        interimText: interimText
      } = collectRecognitionText(_0x373f6d);
      if (finalText) {
        this.finalTranscript = [this.finalTranscript, finalText].filter(Boolean).join(" ");
      }
      const _0x5a9a48 = [this.finalTranscript, interimText].filter(Boolean).join(" ").trim();
      this.onTranscript?.({
        transcript: _0x5a9a48,
        finalText: this.finalTranscript,
        interimText: interimText,
        isFinal: Boolean(finalText && !interimText)
      });
    };
    _0x18d891.onerror = _0x340050 => {
      const _0x521bcf = String(_0x340050?.error || "recognition-error");
      const _0x52259a = ["no-speech", "aborted"].includes(_0x521bcf);
      this._setState(_0x52259a ? "idle" : "error", {
        error: _0x521bcf
      });
      if (!_0x52259a) {
        this.onError?.({
          error: _0x521bcf,
          message: String(_0x340050?.message || "")
        });
      }
    };
    _0x18d891.onend = () => {
      this.recognition = null;
      this._setState("idle", {
        transcript: this.finalTranscript,
        stopped: this._stopping
      });
      this._stopping = false;
    };
  }
  start({
    resetTranscript = true
  } = {}) {
    if (!this.isSupported()) {
      const error = new Error("当前运行环境不支持语音转文字。");
      error.code = "speech-recognition-unsupported";
      this._setState("error", {
        error: error.code
      });
      this.onError?.({
        error: error.code,
        message: error.message
      });
      throw error;
    }
    if (this.recognition) {
      return false;
    }
    if (resetTranscript) {
      this.finalTranscript = "";
    }
    const recognitionConstructor = getRecognitionConstructor(this.window);
    const recognitionConstructor2 = new recognitionConstructor();
    this.recognition = recognitionConstructor2;
    this._bindRecognition(recognitionConstructor2);
    this._setState("starting");
    try {
      recognitionConstructor2.start();
      return true;
    } catch (error_5d3f1f) {
      this.recognition = null;
      this._setState("error", {
        error: "start-failed"
      });
      this.onError?.({
        error: "start-failed",
        message: error_5d3f1f?.message || String(error_5d3f1f)
      });
      throw error_5d3f1f;
    }
  }
  stop() {
    if (!this.recognition) {
      return false;
    }
    this._stopping = true;
    this._setState("stopping");
    this.recognition.stop?.();
    return true;
  }
  abort() {
    if (!this.recognition) {
      return false;
    }
    this._stopping = true;
    this.recognition.abort?.();
    return true;
  }
  destroy() {
    const recognition = this.recognition;
    this.recognition = null;
    recognition?.abort?.();
    if (recognition) {
      recognition.onstart = null;
      recognition.onspeechstart = null;
      recognition.onresult = null;
      recognition.onerror = null;
      recognition.onend = null;
    }
    this._setState("idle");
  }
}
export function createStoryboard3DVoiceInputService(_0xaac445 = {}) {
  return new Storyboard3DVoiceInputService(_0xaac445);
}
