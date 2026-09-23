export function createAgentScrollableWheelHandler(_0x45eff4) {
  return event_506703 => {
    const _0x5c3828 = Number(event_506703.deltaY || event_506703.deltaX || 0);
    const _0x422bc1 = Number(event_506703.deltaMode) === 1 ? 16 : Number(event_506703.deltaMode) === 2 ? Math.max(1, Number(_0x45eff4.clientHeight) || 1) : 1;
    const _0x5e8b58 = Math.max(0, Number(_0x45eff4.scrollHeight || 0) - Number(_0x45eff4.clientHeight || 0));
    const _0x31af03 = Math.max(0, Number(_0x45eff4.scrollTop || 0));
    const _0x10d025 = Math.min(_0x5e8b58, Math.max(0, _0x31af03 + _0x5c3828 * _0x422bc1));
    if (_0x10d025 !== _0x31af03) {
      event_506703.preventDefault?.();
      _0x45eff4.scrollTop = _0x10d025;
    }
    event_506703.stopPropagation?.();
  };
}