const TAU = Math.PI * 2;
const STRAIGHT_BEND_EPSILON = 0.0001;
const finiteNumberOr = (_0x21c3d7, _0x25b354 = 0) => {
  const _0x47f20a = Number(_0x21c3d7);
  if (Number.isFinite(_0x47f20a)) {
    return _0x47f20a;
  } else {
    return _0x25b354;
  }
};
const positiveAngle = _0x120abe => {
  const _0x3ad88f = _0x120abe % TAU;
  if (_0x3ad88f < 0) {
    return _0x3ad88f + TAU;
  } else {
    return _0x3ad88f;
  }
};
const getArrowEndpoints = _0x481856 => ({
  start: {
    x: finiteNumberOr(_0x481856?.x1),
    y: finiteNumberOr(_0x481856?.y1)
  },
  end: {
    x: finiteNumberOr(_0x481856?.x2),
    y: finiteNumberOr(_0x481856?.y2)
  }
});
const getLineGeometry = (_0x5b82e6, _0x419ee3) => {
  const _0x522faf = _0x419ee3.x - _0x5b82e6.x;
  const _0x282888 = _0x419ee3.y - _0x5b82e6.y;
  const _0x3b1d7a = Math.hypot(_0x522faf, _0x282888);
  const _0x3bce9e = _0x3b1d7a > 0 ? {
    x: _0x522faf / _0x3b1d7a,
    y: _0x282888 / _0x3b1d7a
  } : {
    x: 1,
    y: 0
  };
  return {
    type: "straight",
    start: _0x5b82e6,
    end: _0x419ee3,
    middle: {
      x: (_0x5b82e6.x + _0x419ee3.x) / 2,
      y: (_0x5b82e6.y + _0x419ee3.y) / 2
    },
    length: _0x3b1d7a,
    startTangent: _0x3bce9e,
    endTangent: _0x3bce9e
  };
};
const getSegmentDistance = (_0x28b2d7, _0x45a31e, _0x9c1174) => {
  const _0xdd66df = _0x9c1174.x - _0x45a31e.x;
  const _0x4ed42a = _0x9c1174.y - _0x45a31e.y;
  const _0x592280 = _0xdd66df * _0xdd66df + _0x4ed42a * _0x4ed42a;
  if (_0x592280 <= 0) {
    return Math.hypot(_0x28b2d7.x - _0x45a31e.x, _0x28b2d7.y - _0x45a31e.y);
  }
  const _0x2e3620 = Math.max(0, Math.min(1, ((_0x28b2d7.x - _0x45a31e.x) * _0xdd66df + (_0x28b2d7.y - _0x45a31e.y) * _0x4ed42a) / _0x592280));
  return Math.hypot(_0x28b2d7.x - (_0x45a31e.x + _0xdd66df * _0x2e3620), _0x28b2d7.y - (_0x45a31e.y + _0x4ed42a * _0x2e3620));
};
const getElbowGeometry = (_0x3148d7, _0x527257, _0x45a7fe = 0) => {
  const _0xf43806 = _0x527257.x - _0x3148d7.x;
  const _0x5cf5e2 = _0x527257.y - _0x3148d7.y;
  const _0x362d44 = Math.abs(_0xf43806) >= Math.abs(_0x5cf5e2);
  const _0x5a800a = _0x362d44 ? {
    x: (_0x3148d7.x + _0x527257.x) / 2 + _0x45a7fe,
    y: (_0x3148d7.y + _0x527257.y) / 2
  } : {
    x: (_0x3148d7.x + _0x527257.x) / 2,
    y: (_0x3148d7.y + _0x527257.y) / 2 + _0x45a7fe
  };
  const _0x518302 = _0x362d44 ? [_0x3148d7, {
    x: _0x5a800a.x,
    y: _0x3148d7.y
  }, {
    x: _0x5a800a.x,
    y: _0x527257.y
  }, _0x527257] : [_0x3148d7, {
    x: _0x3148d7.x,
    y: _0x5a800a.y
  }, {
    x: _0x527257.x,
    y: _0x5a800a.y
  }, _0x527257];
  const _0x510ec8 = [];
  let _0xb84db3 = 0;
  for (let _0x348bfb = 1; _0x348bfb < _0x518302.length; _0x348bfb += 1) {
    const _0x5200f4 = _0x518302[_0x348bfb].x - _0x518302[_0x348bfb - 1].x;
    const _0xedbde = _0x518302[_0x348bfb].y - _0x518302[_0x348bfb - 1].y;
    const _0x39ed2c = Math.hypot(_0x5200f4, _0xedbde);
    if (_0x39ed2c <= STRAIGHT_BEND_EPSILON) {
      continue;
    }
    _0xb84db3 += _0x39ed2c;
    _0x510ec8.push({
      tangent: {
        x: _0x5200f4 / _0x39ed2c,
        y: _0xedbde / _0x39ed2c
      }
    });
  }
  const startTangent = getLineGeometry(_0x3148d7, _0x527257).startTangent;
  return {
    type: "elbow",
    start: _0x3148d7,
    end: _0x527257,
    middle: _0x5a800a,
    points: _0x518302,
    horizontalRoute: _0x362d44,
    length: _0xb84db3,
    startTangent: _0x510ec8[0]?.tangent || startTangent,
    endTangent: _0x510ec8.at(-1)?.tangent || startTangent
  };
};
export function getArrowGeometry(_0x15e128) {
  const {
    start: start,
    end: end
  } = getArrowEndpoints(_0x15e128);
  const lineGeometry = getLineGeometry(start, end);
  const _0x3be672 = String(_0x15e128?.arrowKind || "").trim();
  if (_0x3be672 === "elbow") {
    return getElbowGeometry(start, end, finiteNumberOr(_0x15e128?.elbowOffset));
  }
  if (_0x3be672 === "straight") {
    return lineGeometry;
  }
  const _0x40a22d = finiteNumberOr(_0x15e128?.bend);
  if (lineGeometry.length <= STRAIGHT_BEND_EPSILON || Math.abs(_0x40a22d) < STRAIGHT_BEND_EPSILON) {
    return lineGeometry;
  }
  const _0x4875a8 = end.x - start.x;
  const _0x13abb7 = end.y - start.y;
  const _0x475a78 = {
    x: -_0x13abb7 / lineGeometry.length,
    y: _0x4875a8 / lineGeometry.length
  };
  const _0x590785 = {
    x: lineGeometry.middle.x + _0x475a78.x * _0x40a22d,
    y: lineGeometry.middle.y + _0x475a78.y * _0x40a22d
  };
  const _0x11baa8 = lineGeometry.length / 2;
  const _0x1d2177 = (_0x40a22d * _0x40a22d - _0x11baa8 * _0x11baa8) / (_0x40a22d * 2);
  const _0x3008df = {
    x: lineGeometry.middle.x + _0x475a78.x * _0x1d2177,
    y: lineGeometry.middle.y + _0x475a78.y * _0x1d2177
  };
  const _0x2e5356 = Math.hypot(_0x11baa8, _0x1d2177);
  if (!Number.isFinite(_0x2e5356) || _0x2e5356 <= STRAIGHT_BEND_EPSILON) {
    return lineGeometry;
  }
  const _0x5e92ec = Math.atan2(start.y - _0x3008df.y, start.x - _0x3008df.x);
  const _0x8196eb = Math.atan2(end.y - _0x3008df.y, end.x - _0x3008df.x);
  const _0x5b2e1b = Math.atan2(_0x590785.y - _0x3008df.y, _0x590785.x - _0x3008df.x);
  const _0x39ec24 = positiveAngle(_0x8196eb - _0x5e92ec);
  const _0x56627c = positiveAngle(_0x5b2e1b - _0x5e92ec);
  const _0x140ad1 = _0x56627c > _0x39ec24 + STRAIGHT_BEND_EPSILON;
  const _0x2aa015 = _0x140ad1 ? positiveAngle(_0x5e92ec - _0x8196eb) : _0x39ec24;
  if (!Number.isFinite(_0x2aa015) || _0x2aa015 <= STRAIGHT_BEND_EPSILON) {
    return lineGeometry;
  }
  const _0x363f40 = _0x140ad1 ? -1 : 1;
  const _0x1d6785 = _0x405aef => ({
    x: -Math.sin(_0x405aef) * _0x363f40,
    y: Math.cos(_0x405aef) * _0x363f40
  });
  return {
    type: "arc",
    start: start,
    end: end,
    middle: _0x590785,
    center: _0x3008df,
    radius: _0x2e5356,
    startAngle: _0x5e92ec,
    endAngle: _0x8196eb,
    anticlockwise: _0x140ad1,
    sweep: _0x2aa015,
    length: _0x2e5356 * _0x2aa015,
    startTangent: _0x1d6785(_0x5e92ec),
    endTangent: _0x1d6785(_0x8196eb)
  };
}
export function getArrowElbowOffsetFromPoint(_0x5ec9c5, _0x22dab9) {
  const {
    start: start,
    end: end
  } = getArrowEndpoints(_0x5ec9c5);
  const _0x4752f9 = Math.abs(end.x - start.x) >= Math.abs(end.y - start.y);
  if (_0x4752f9) {
    return finiteNumberOr(_0x22dab9?.x) - (start.x + end.x) / 2;
  } else {
    return finiteNumberOr(_0x22dab9?.y) - (start.y + end.y) / 2;
  }
}
export function getArrowBendFromPoint(_0x34be0d, _0x404035) {
  const {
    start: start,
    end: end
  } = getArrowEndpoints(_0x34be0d);
  const _0x24e180 = end.x - start.x;
  const _0x21496f = end.y - start.y;
  const _0x476571 = Math.hypot(_0x24e180, _0x21496f);
  if (_0x476571 <= STRAIGHT_BEND_EPSILON) {
    return 0;
  }
  const _0x1f3ea1 = {
    x: (start.x + end.x) / 2,
    y: (start.y + end.y) / 2
  };
  const _0x4c0d99 = {
    x: -_0x21496f / _0x476571,
    y: _0x24e180 / _0x476571
  };
  return (finiteNumberOr(_0x404035?.x) - _0x1f3ea1.x) * _0x4c0d99.x + (finiteNumberOr(_0x404035?.y) - _0x1f3ea1.y) * _0x4c0d99.y;
}
export function getDistanceToArrowPath(_0x2f7b28, _0x1ac076) {
  const arrowGeometry = getArrowGeometry(_0x1ac076);
  const _0x4e92ed = finiteNumberOr(_0x2f7b28?.x);
  const _0x5c10f4 = finiteNumberOr(_0x2f7b28?.y);
  if (arrowGeometry.type === "straight") {
    return getSegmentDistance({
      x: _0x4e92ed,
      y: _0x5c10f4
    }, arrowGeometry.start, arrowGeometry.end);
  }
  if (arrowGeometry.type === "elbow") {
    let POSITIVE_INFINITY = Number.POSITIVE_INFINITY;
    for (let _0x5eb102 = 1; _0x5eb102 < arrowGeometry.points.length; _0x5eb102 += 1) {
      POSITIVE_INFINITY = Math.min(POSITIVE_INFINITY, getSegmentDistance({
        x: _0x4e92ed,
        y: _0x5c10f4
      }, arrowGeometry.points[_0x5eb102 - 1], arrowGeometry.points[_0x5eb102]));
    }
    return POSITIVE_INFINITY;
  }
  const _0x1ee5a2 = Math.atan2(_0x5c10f4 - arrowGeometry.center.y, _0x4e92ed - arrowGeometry.center.x);
  const _0x1b70d1 = arrowGeometry.anticlockwise ? positiveAngle(arrowGeometry.startAngle - _0x1ee5a2) : positiveAngle(_0x1ee5a2 - arrowGeometry.startAngle);
  if (_0x1b70d1 <= arrowGeometry.sweep + STRAIGHT_BEND_EPSILON) {
    return Math.abs(Math.hypot(_0x4e92ed - arrowGeometry.center.x, _0x5c10f4 - arrowGeometry.center.y) - arrowGeometry.radius);
  }
  return Math.min(Math.hypot(_0x4e92ed - arrowGeometry.start.x, _0x5c10f4 - arrowGeometry.start.y), Math.hypot(_0x4e92ed - arrowGeometry.end.x, _0x5c10f4 - arrowGeometry.end.y));
}
