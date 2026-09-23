export function projectPointToViewportEdge(_0xde57d8, node, _0x54a023 = 24) {
  const _0x923a90 = node.left + Math.min(_0x54a023, node.width / 2);
  const _0x4f3e68 = node.top + Math.min(_0x54a023, node.height / 2);
  const _0x2055f7 = node.left + node.width - Math.min(_0x54a023, node.width / 2);
  const _0x3b31b9 = node.top + node.height - Math.min(_0x54a023, node.height / 2);
  const _0x1328f1 = (_0x923a90 + _0x2055f7) / 2;
  const _0x3b1e5f = (_0x4f3e68 + _0x3b31b9) / 2;
  const _0x29bf61 = _0xde57d8.x - _0x1328f1;
  const _0x4f567f = _0xde57d8.y - _0x3b1e5f;
  const _0x2859d5 = _0xde57d8.x < node.left || _0xde57d8.x > node.left + node.width || _0xde57d8.y < node.top || _0xde57d8.y > node.top + node.height;
  const _0x326b29 = Math.min(1, _0x29bf61 ? (_0x2055f7 - _0x923a90) / 2 / Math.abs(_0x29bf61) : Infinity, _0x4f567f ? (_0x3b31b9 - _0x4f3e68) / 2 / Math.abs(_0x4f567f) : Infinity);
  return {
    x: _0x1328f1 + _0x29bf61 * _0x326b29,
    y: _0x3b1e5f + _0x4f567f * _0x326b29,
    outside: _0x2859d5,
    angle: Math.atan2(_0x4f567f, _0x29bf61) * 180 / Math.PI
  };
}
export function spreadViewportBoundaryPoint(_0x26aaf5, node, _0x43b340, _0x39f8a2 = 44) {
  const _0x371c3f = Math.min(_0x26aaf5.x - node.left, node.left + node.width - _0x26aaf5.x) < Math.min(_0x26aaf5.y - node.top, node.top + node.height - _0x26aaf5.y);
  const _0x24466b = _0x371c3f ? "y" : "x";
  const _0xa8d571 = _0x371c3f ? "x" : "y";
  const _0x3c0927 = Math.min(160, node.width / 2);
  const _0x57ad1b = _0x371c3f ? _0x39f8a2 : _0x3c0927;
  const _0x5516d1 = (_0x371c3f ? node.top : node.left) + 32;
  const _0x544916 = _0x5516d1 + (_0x371c3f ? node.height : node.width) - 64;
  const _0x394976 = [];
  const _0x39f988 = Math.max(1, Math.ceil((_0x371c3f ? node.width : node.height) / (_0x371c3f ? _0x3c0927 : _0x39f8a2)));
  for (let _0x4dbf93 = 0; _0x4dbf93 < _0x39f988; _0x4dbf93++) {
    for (let _0x56deaa = _0x5516d1; _0x56deaa <= _0x544916; _0x56deaa += _0x57ad1b) {
      _0x394976.push({
        ..._0x26aaf5,
        [_0x24466b]: _0x56deaa,
        [_0xa8d571]: _0x26aaf5[_0xa8d571] + _0x4dbf93 * (_0x371c3f ? _0x3c0927 : _0x39f8a2) * (_0x26aaf5[_0xa8d571] < (_0x371c3f ? node.left + node.width / 2 : node.top + node.height / 2) ? 1 : -1)
      });
    }
  }
  _0x394976.unshift(_0x26aaf5);
  _0x394976.sort((_0x487a1a, _0x2c8ff6) => Math.hypot(_0x487a1a.x - _0x26aaf5.x, _0x487a1a.y - _0x26aaf5.y) - Math.hypot(_0x2c8ff6.x - _0x26aaf5.x, _0x2c8ff6.y - _0x26aaf5.y));
  const _0x291649 = _0x411fd3 => {
    const _0x282827 = Math.min(136, node.width * 0.25 + 16);
    const _0x4a8cc3 = _0x411fd3.x > node.left + node.width / 2;
    const _0x37fabd = _0x411fd3.y > node.top + node.height - 60;
    return {
      left: _0x4a8cc3 ? _0x411fd3.x - 10 - _0x282827 : _0x411fd3.x,
      right: _0x4a8cc3 ? _0x411fd3.x + 12 : _0x411fd3.x + 14 + _0x282827,
      top: _0x37fabd ? _0x411fd3.y - 40 : _0x411fd3.y,
      bottom: _0x37fabd ? _0x411fd3.y + 12 : _0x411fd3.y + 40
    };
  };
  const _0x4083d9 = _0x394976.find(_0x52e415 => {
    const _0x4f38c7 = _0x291649(_0x52e415);
    return _0x4f38c7.left >= node.left && _0x4f38c7.right <= node.left + node.width && _0x4f38c7.top >= node.top && _0x4f38c7.bottom <= node.top + node.height && _0x43b340.every(_0x2a8aaa => {
      const _0x4bc257 = _0x291649(_0x2a8aaa);
      return _0x4f38c7.right + 4 <= _0x4bc257.left || _0x4bc257.right + 4 <= _0x4f38c7.left || _0x4f38c7.bottom + 4 <= _0x4bc257.top || _0x4bc257.bottom + 4 <= _0x4f38c7.top;
    });
  }) || _0x26aaf5;
  _0x43b340.push(_0x4083d9);
  return _0x4083d9;
}
