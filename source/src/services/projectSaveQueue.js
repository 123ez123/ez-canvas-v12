export function createProjectSaveQueue(_0x25e6c8) {
  const map = new Map();
  async function _0x47b2ec(_0xb52cfe, _0x432999, _0x5559db) {
    while (_0x5559db) {
      try {
        _0x5559db.resolve(await _0x25e6c8(_0x5559db.snapshot));
      } catch (error_108761) {
        _0x5559db.reject(error_108761);
      }
      _0x5559db = _0x432999.pending;
      _0x432999.pending = null;
    }
    map.delete(_0xb52cfe);
  }
  return (_0x579077, _0x212fc8) => new Promise((_0x13fd0d, _0x1c0e13) => {
    const _0x355b41 = {
      snapshot: _0x212fc8,
      resolve: _0x13fd0d,
      reject: _0x1c0e13
    };
    const _0x1e4f02 = map.get(_0x579077);
    if (_0x1e4f02) {
      _0x1e4f02.pending?.resolve({
        success: false,
        canceled: true,
        superseded: true
      });
      _0x1e4f02.pending = _0x355b41;
      return;
    }
    const _0x2a3b88 = {
      pending: null
    };
    map.set(_0x579077, _0x2a3b88);
    _0x47b2ec(_0x579077, _0x2a3b88, _0x355b41);
  });
}
