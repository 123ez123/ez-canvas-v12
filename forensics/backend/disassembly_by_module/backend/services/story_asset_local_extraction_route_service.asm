; ARM64/Nuitka disassembly recovered from shipped aicanvas-backend
; module: backend.services.story_asset_local_extraction_route_service
; NOT original source code.

0000000100e0ed68 <_impl_backend$services$story_asset_local_extraction_route_service$$$function__1___init__>:
100e0ed68:     	sub	sp, sp, #0x80
100e0ed6c:     	stp	x26, x25, [sp, #0x30]
100e0ed70:     	stp	x24, x23, [sp, #0x40]
100e0ed74:     	stp	x22, x21, [sp, #0x50]
100e0ed78:     	stp	x20, x19, [sp, #0x60]
100e0ed7c:     	stp	x29, x30, [sp, #0x70]
100e0ed80:     	add	x29, sp, #0x70
100e0ed84:     	mov	x22, x0
100e0ed88:     	ldp	x21, x20, [x2]
100e0ed8c:     	ldr	x19, [x2, #0x10]
100e0ed90:     	adrp	x26, 0x102622000 <__MergedGlobals.111+0x168>
100e0ed94:     	ldr	x23, [x26, #0x4f0]
100e0ed98:     	cbz	x23, 0x100e0edd8 <_impl_backend$services$story_asset_local_extraction_route_service$$$function__1___init__+0x70>
100e0ed9c:     	ldr	x8, [x23]
100e0eda0:     	cmp	x8, #0x2
100e0eda4:     	b.lt	0x100e0edb4 <_impl_backend$services$story_asset_local_extraction_route_service$$$function__1___init__+0x4c>
100e0eda8:     	sub	x8, x8, #0x1
100e0edac:     	str	x8, [x23]
100e0edb0:     	b	0x100e0edd8 <_impl_backend$services$story_asset_local_extraction_route_service$$$function__1___init__+0x70>
100e0edb4:     	ldr	x9, [x23, #0x10]
100e0edb8:     	cbz	x9, 0x100e0ee00 <_impl_backend$services$story_asset_local_extraction_route_service$$$function__1___init__+0x98>
100e0edbc:     	subs	x8, x8, #0x1
100e0edc0:     	str	x8, [x23]
100e0edc4:     	b.ne	0x100e0edd8 <_impl_backend$services$story_asset_local_extraction_route_service$$$function__1___init__+0x70>
100e0edc8:     	ldr	x8, [x23, #0x8]
100e0edcc:     	ldr	x8, [x8, #0x30]
100e0edd0:     	mov	x0, x23
100e0edd4:     	blr	x8
100e0edd8:     	adrp	x24, 0x102622000 <__MergedGlobals.111+0x168>
100e0eddc:     	add	x24, x24, #0x4c8
100e0ede0:     	ldr	x1, [x24]
100e0ede4:     	adrp	x8, 0x1025d1000 <_global_constants+0x88>
100e0ede8:     	ldr	x2, [x8, #0xdc0]
100e0edec:     	mov	x0, x22
100e0edf0:     	mov	w3, #0x18               ; =24
100e0edf4:     	bl	0x102407d40 <_MAKE_FUNCTION_FRAME>
100e0edf8:     	mov	x23, x0
100e0edfc:     	str	x0, [x24, #0x28]
100e0ee00:     	ldr	x9, [x22, #0x38]
100e0ee04:     	add	x10, x23, #0x58
100e0ee08:     	ldr	x8, [x9, #0x8]
100e0ee0c:     	str	x8, [x23, #0x88]
100e0ee10:     	str	x10, [x9, #0x8]
100e0ee14:     	cbz	x8, 0x100e0ee60 <_impl_backend$services$story_asset_local_extraction_route_service$$$function__1___init__+0xf8>
100e0ee18:     	ldrb	w9, [x8, #0x45]
100e0ee1c:     	cmp	w9, #0x1
100e0ee20:     	b.eq	0x100e0ee40 <_impl_backend$services$story_asset_local_extraction_route_service$$$function__1___init__+0xd8>
100e0ee24:     	ldr	x9, [x8, #0x38]
100e0ee28:     	ldr	x10, [x8, #0x20]
100e0ee2c:     	ldrsw	x11, [x10, #0xa8]
100e0ee30:     	add	x10, x10, x11, lsl #1
100e0ee34:     	add	x10, x10, #0xb8
100e0ee38:     	cmp	x9, x10
100e0ee3c:     	b.lo	0x100e0ee60 <_impl_backend$services$story_asset_local_extraction_route_service$$$function__1___init__+0xf8>
100e0ee40:     	ldr	x9, [x23, #0x80]
100e0ee44:     	cbz	x9, 0x100e0ee60 <_impl_backend$services$story_asset_local_extraction_route_service$$$function__1___init__+0xf8>
100e0ee48:     	ldr	x8, [x8, #0x28]
100e0ee4c:     	str	x8, [x9, #0x10]
100e0ee50:     	cbz	x8, 0x100e0ee60 <_impl_backend$services$story_asset_local_extraction_route_service$$$function__1___init__+0xf8>
100e0ee54:     	ldr	x9, [x8]
100e0ee58:     	add	x9, x9, #0x1
100e0ee5c:     	str	x9, [x8]
100e0ee60:     	str	wzr, [x23, #0x40]
100e0ee64:     	ldr	x8, [x23]
100e0ee68:     	add	x8, x8, #0x1
100e0ee6c:     	str	x8, [x23]
100e0ee70:     	adrp	x8, 0x102622000 <__MergedGlobals.111+0x168>
100e0ee74:     	ldr	x2, [x8, #0x548]
100e0ee78:     	mov	x0, x22
100e0ee7c:     	mov	x1, x21
100e0ee80:     	mov	x3, x20
100e0ee84:     	bl	0x10240d244 <_SET_ATTRIBUTE>
100e0ee88:     	cbz	w0, 0x100e0ef5c <_impl_backend$services$story_asset_local_extraction_route_service$$$function__1___init__+0x1f4>
100e0ee8c:     	adrp	x8, 0x102622000 <__MergedGlobals.111+0x168>
100e0ee90:     	ldr	x2, [x8, #0x550]
100e0ee94:     	mov	x0, x22
100e0ee98:     	mov	x1, x21
100e0ee9c:     	mov	x3, x19
100e0eea0:     	bl	0x10240d244 <_SET_ATTRIBUTE>
100e0eea4:     	cbz	w0, 0x100e0efb0 <_impl_backend$services$story_asset_local_extraction_route_service$$$function__1___init__+0x248>
100e0eea8:     	ldr	x8, [x22, #0x38]
100e0eeac:     	ldr	x9, [x8, #0x8]
100e0eeb0:     	ldp	x22, x9, [x9, #0x28]
100e0eeb4:     	str	x9, [x8, #0x8]
100e0eeb8:     	mov	w8, #-0x1               ; =-1
100e0eebc:     	str	w8, [x22, #0x40]
100e0eec0:     	ldr	x0, [x22, #0x10]
100e0eec4:     	cbz	x0, 0x100e0eee8 <_impl_backend$services$story_asset_local_extraction_route_service$$$function__1___init__+0x180>
100e0eec8:     	str	xzr, [x22, #0x10]
100e0eecc:     	ldr	x8, [x0]
100e0eed0:     	subs	x8, x8, #0x1
100e0eed4:     	str	x8, [x0]
100e0eed8:     	b.ne	0x100e0eee8 <_impl_backend$services$story_asset_local_extraction_route_service$$$function__1___init__+0x180>
100e0eedc:     	ldr	x8, [x0, #0x8]
100e0eee0:     	ldr	x8, [x8, #0x30]
100e0eee4:     	blr	x8
100e0eee8:     	ldr	x8, [x22]
100e0eeec:     	subs	x8, x8, #0x1
100e0eef0:     	str	x8, [x22]
100e0eef4:     	b.ne	0x100e0ef08 <_impl_backend$services$story_asset_local_extraction_route_service$$$function__1___init__+0x1a0>
100e0eef8:     	ldr	x8, [x22, #0x8]
100e0eefc:     	ldr	x8, [x8, #0x30]
100e0ef00:     	mov	x0, x22
100e0ef04:     	blr	x8
100e0ef08:     	str	xzr, [x22, #0x88]
100e0ef0c:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100e0ef10:     	ldr	x8, [x8, #0x388]
100e0ef14:     	ldr	x9, [x8]
100e0ef18:     	add	x9, x9, #0x1
100e0ef1c:     	str	x9, [x8]
100e0ef20:     	ldr	x8, [x21]
100e0ef24:     	subs	x8, x8, #0x1
100e0ef28:     	str	x8, [x21]
100e0ef2c:     	b.eq	0x100e0f1ec <_impl_backend$services$story_asset_local_extraction_route_service$$$function__1___init__+0x484>
100e0ef30:     	ldr	x8, [x20]
100e0ef34:     	subs	x8, x8, #0x1
100e0ef38:     	str	x8, [x20]
100e0ef3c:     	b.eq	0x100e0f20c <_impl_backend$services$story_asset_local_extraction_route_service$$$function__1___init__+0x4a4>
100e0ef40:     	ldr	x8, [x19]
100e0ef44:     	adrp	x0, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100e0ef48:     	ldr	x0, [x0, #0x388]
100e0ef4c:     	subs	x8, x8, #0x1
100e0ef50:     	str	x8, [x19]
100e0ef54:     	b.ne	0x100e0f1d0 <_impl_backend$services$story_asset_local_extraction_route_service$$$function__1___init__+0x468>
100e0ef58:     	b	0x100e0f1b8 <_impl_backend$services$story_asset_local_extraction_route_service$$$function__1___init__+0x450>
100e0ef5c:     	mov	w1, #0x13               ; =19
100e0ef60:     	ldr	q0, [x22, #0x60]
100e0ef64:     	str	q0, [sp, #0x20]
100e0ef68:     	ldr	x25, [x22, #0x70]
100e0ef6c:     	stp	xzr, xzr, [x22, #0x68]
100e0ef70:     	str	xzr, [x22, #0x60]
100e0ef74:     	cbz	x25, 0x100e0efcc <_impl_backend$services$story_asset_local_extraction_route_service$$$function__1___init__+0x264>
100e0ef78:     	ldr	x8, [x25, #0x18]
100e0ef7c:     	cmp	x8, x23
100e0ef80:     	b.eq	0x100e0efdc <_impl_backend$services$story_asset_local_extraction_route_service$$$function__1___init__+0x274>
100e0ef84:     	mov	x0, x23
100e0ef88:     	bl	0x102443930 <_MAKE_TRACEBACK>
100e0ef8c:     	mov	x24, x0
100e0ef90:     	str	x25, [x0, #0x10]
100e0ef94:     	ldr	x8, [x25]
100e0ef98:     	cbnz	x8, 0x100e0efe0 <_impl_backend$services$story_asset_local_extraction_route_service$$$function__1___init__+0x278>
100e0ef9c:     	ldr	x8, [x25, #0x8]
100e0efa0:     	ldr	x8, [x8, #0x30]
100e0efa4:     	mov	x0, x25
100e0efa8:     	blr	x8
100e0efac:     	b	0x100e0efe0 <_impl_backend$services$story_asset_local_extraction_route_service$$$function__1___init__+0x278>
100e0efb0:     	mov	w1, #0x14               ; =20
100e0efb4:     	ldr	q0, [x22, #0x60]
100e0efb8:     	str	q0, [sp, #0x20]
100e0efbc:     	ldr	x25, [x22, #0x70]
100e0efc0:     	stp	xzr, xzr, [x22, #0x68]
100e0efc4:     	str	xzr, [x22, #0x60]
100e0efc8:     	cbnz	x25, 0x100e0ef78 <_impl_backend$services$story_asset_local_extraction_route_service$$$function__1___init__+0x210>
100e0efcc:     	mov	x0, x23
100e0efd0:     	bl	0x102443930 <_MAKE_TRACEBACK>
100e0efd4:     	mov	x24, x0
100e0efd8:     	b	0x100e0efe0 <_impl_backend$services$story_asset_local_extraction_route_service$$$function__1___init__+0x278>
100e0efdc:     	mov	x24, x25
100e0efe0:     	stp	x20, x19, [sp, #0x8]
100e0efe4:     	str	x21, [sp]
100e0efe8:     	adrp	x1, 0x102599000 <dyld_stub_binder+0x102599000>
100e0efec:     	add	x1, x1, #0x97d
100e0eff0:     	mov	x0, x23
100e0eff4:     	bl	0x102408294 <_Nuitka_Frame_AttachLocals>
100e0eff8:     	ldr	x0, [x26, #0x4f0]
100e0effc:     	cmp	x23, x0
100e0f000:     	b.ne	0x100e0f024 <_impl_backend$services$story_asset_local_extraction_route_service$$$function__1___init__+0x2bc>
100e0f004:     	ldr	x8, [x0]
100e0f008:     	subs	x8, x8, #0x1
100e0f00c:     	str	x8, [x0]
100e0f010:     	b.ne	0x100e0f020 <_impl_backend$services$story_asset_local_extraction_route_service$$$function__1___init__+0x2b8>
100e0f014:     	ldr	x8, [x0, #0x8]
100e0f018:     	ldr	x8, [x8, #0x30]
100e0f01c:     	blr	x8
100e0f020:     	str	xzr, [x26, #0x4f0]
100e0f024:     	ldr	x8, [x22, #0x38]
100e0f028:     	ldr	x9, [x8, #0x8]
100e0f02c:     	ldp	x23, x9, [x9, #0x28]
100e0f030:     	str	x9, [x8, #0x8]
100e0f034:     	mov	w8, #-0x1               ; =-1
100e0f038:     	str	w8, [x23, #0x40]
100e0f03c:     	ldr	x0, [x23, #0x10]
100e0f040:     	cbz	x0, 0x100e0f058 <_impl_backend$services$story_asset_local_extraction_route_service$$$function__1___init__+0x2f0>
100e0f044:     	str	xzr, [x23, #0x10]
100e0f048:     	ldr	x8, [x0]
100e0f04c:     	subs	x8, x8, #0x1
100e0f050:     	str	x8, [x0]
100e0f054:     	b.eq	0x100e0f0b8 <_impl_backend$services$story_asset_local_extraction_route_service$$$function__1___init__+0x350>
100e0f058:     	ldr	x8, [x23]
100e0f05c:     	subs	x8, x8, #0x1
100e0f060:     	str	x8, [x23]
100e0f064:     	b.eq	0x100e0f0d4 <_impl_backend$services$story_asset_local_extraction_route_service$$$function__1___init__+0x36c>
100e0f068:     	str	xzr, [x23, #0x88]
100e0f06c:     	ldr	x8, [x21]
100e0f070:     	subs	x8, x8, #0x1
100e0f074:     	str	x8, [x21]
100e0f078:     	b.eq	0x100e0f0f8 <_impl_backend$services$story_asset_local_extraction_route_service$$$function__1___init__+0x390>
100e0f07c:     	ldr	x8, [x20]
100e0f080:     	subs	x8, x8, #0x1
100e0f084:     	str	x8, [x20]
100e0f088:     	b.eq	0x100e0f118 <_impl_backend$services$story_asset_local_extraction_route_service$$$function__1___init__+0x3b0>
100e0f08c:     	ldr	x8, [x19]
100e0f090:     	subs	x8, x8, #0x1
100e0f094:     	str	x8, [x19]
100e0f098:     	b.eq	0x100e0f138 <_impl_backend$services$story_asset_local_extraction_route_service$$$function__1___init__+0x3d0>
100e0f09c:     	ldp	x0, x20, [x22, #0x60]
100e0f0a0:     	ldr	x19, [x22, #0x70]
100e0f0a4:     	ldr	q0, [sp, #0x20]
100e0f0a8:     	str	q0, [x22, #0x60]
100e0f0ac:     	str	x24, [x22, #0x70]
100e0f0b0:     	cbnz	x0, 0x100e0f160 <_impl_backend$services$story_asset_local_extraction_route_service$$$function__1___init__+0x3f8>
100e0f0b4:     	b	0x100e0f17c <_impl_backend$services$story_asset_local_extraction_route_service$$$function__1___init__+0x414>
100e0f0b8:     	ldr	x8, [x0, #0x8]
100e0f0bc:     	ldr	x8, [x8, #0x30]
100e0f0c0:     	blr	x8
100e0f0c4:     	ldr	x8, [x23]
100e0f0c8:     	subs	x8, x8, #0x1
100e0f0cc:     	str	x8, [x23]
100e0f0d0:     	b.ne	0x100e0f068 <_impl_backend$services$story_asset_local_extraction_route_service$$$function__1___init__+0x300>
100e0f0d4:     	ldr	x8, [x23, #0x8]
100e0f0d8:     	ldr	x8, [x8, #0x30]
100e0f0dc:     	mov	x0, x23
100e0f0e0:     	blr	x8
100e0f0e4:     	str	xzr, [x23, #0x88]
100e0f0e8:     	ldr	x8, [x21]
100e0f0ec:     	subs	x8, x8, #0x1
100e0f0f0:     	str	x8, [x21]
100e0f0f4:     	b.ne	0x100e0f07c <_impl_backend$services$story_asset_local_extraction_route_service$$$function__1___init__+0x314>
100e0f0f8:     	ldr	x8, [x21, #0x8]
100e0f0fc:     	ldr	x8, [x8, #0x30]
100e0f100:     	mov	x0, x21
100e0f104:     	blr	x8
100e0f108:     	ldr	x8, [x20]
100e0f10c:     	subs	x8, x8, #0x1
100e0f110:     	str	x8, [x20]
100e0f114:     	b.ne	0x100e0f08c <_impl_backend$services$story_asset_local_extraction_route_service$$$function__1___init__+0x324>
100e0f118:     	ldr	x8, [x20, #0x8]
100e0f11c:     	ldr	x8, [x8, #0x30]
100e0f120:     	mov	x0, x20
100e0f124:     	blr	x8
100e0f128:     	ldr	x8, [x19]
100e0f12c:     	subs	x8, x8, #0x1
100e0f130:     	str	x8, [x19]
100e0f134:     	b.ne	0x100e0f09c <_impl_backend$services$story_asset_local_extraction_route_service$$$function__1___init__+0x334>
100e0f138:     	ldr	x8, [x19, #0x8]
100e0f13c:     	ldr	x8, [x8, #0x30]
100e0f140:     	mov	x0, x19
100e0f144:     	blr	x8
100e0f148:     	ldp	x0, x20, [x22, #0x60]
100e0f14c:     	ldr	x19, [x22, #0x70]
100e0f150:     	ldr	q0, [sp, #0x20]
100e0f154:     	str	q0, [x22, #0x60]
100e0f158:     	str	x24, [x22, #0x70]
100e0f15c:     	cbz	x0, 0x100e0f17c <_impl_backend$services$story_asset_local_extraction_route_service$$$function__1___init__+0x414>
100e0f160:     	ldr	x8, [x0]
100e0f164:     	subs	x8, x8, #0x1
100e0f168:     	str	x8, [x0]
100e0f16c:     	b.ne	0x100e0f17c <_impl_backend$services$story_asset_local_extraction_route_service$$$function__1___init__+0x414>
100e0f170:     	ldr	x8, [x0, #0x8]
100e0f174:     	ldr	x8, [x8, #0x30]
100e0f178:     	blr	x8
100e0f17c:     	cbz	x20, 0x100e0f1a0 <_impl_backend$services$story_asset_local_extraction_route_service$$$function__1___init__+0x438>
100e0f180:     	ldr	x8, [x20]
100e0f184:     	subs	x8, x8, #0x1
100e0f188:     	str	x8, [x20]
100e0f18c:     	b.ne	0x100e0f1a0 <_impl_backend$services$story_asset_local_extraction_route_service$$$function__1___init__+0x438>
100e0f190:     	ldr	x8, [x20, #0x8]
100e0f194:     	ldr	x8, [x8, #0x30]
100e0f198:     	mov	x0, x20
100e0f19c:     	blr	x8
100e0f1a0:     	mov	x0, #0x0                ; =0
100e0f1a4:     	cbz	x19, 0x100e0f1d0 <_impl_backend$services$story_asset_local_extraction_route_service$$$function__1___init__+0x468>
100e0f1a8:     	ldr	x8, [x19]
100e0f1ac:     	subs	x8, x8, #0x1
100e0f1b0:     	str	x8, [x19]
100e0f1b4:     	b.ne	0x100e0f1d0 <_impl_backend$services$story_asset_local_extraction_route_service$$$function__1___init__+0x468>
100e0f1b8:     	ldr	x8, [x19, #0x8]
100e0f1bc:     	ldr	x8, [x8, #0x30]
100e0f1c0:     	mov	x20, x0
100e0f1c4:     	mov	x0, x19
100e0f1c8:     	blr	x8
100e0f1cc:     	mov	x0, x20
100e0f1d0:     	ldp	x29, x30, [sp, #0x70]
100e0f1d4:     	ldp	x20, x19, [sp, #0x60]
100e0f1d8:     	ldp	x22, x21, [sp, #0x50]
100e0f1dc:     	ldp	x24, x23, [sp, #0x40]
100e0f1e0:     	ldp	x26, x25, [sp, #0x30]
100e0f1e4:     	add	sp, sp, #0x80
100e0f1e8:     	ret
100e0f1ec:     	ldr	x8, [x21, #0x8]
100e0f1f0:     	ldr	x8, [x8, #0x30]
100e0f1f4:     	mov	x0, x21
100e0f1f8:     	blr	x8
100e0f1fc:     	ldr	x8, [x20]
100e0f200:     	subs	x8, x8, #0x1
100e0f204:     	str	x8, [x20]
100e0f208:     	b.ne	0x100e0ef40 <_impl_backend$services$story_asset_local_extraction_route_service$$$function__1___init__+0x1d8>
100e0f20c:     	ldr	x8, [x20, #0x8]
100e0f210:     	ldr	x8, [x8, #0x30]
100e0f214:     	mov	x0, x20
100e0f218:     	blr	x8
100e0f21c:     	b	0x100e0ef40 <_impl_backend$services$story_asset_local_extraction_route_service$$$function__1___init__+0x1d8>

0000000100e0f220 <_impl_backend$services$story_asset_local_extraction_route_service$$$function__2__json_ok>:
100e0f220:     	stp	x24, x23, [sp, #-0x40]!
100e0f224:     	stp	x22, x21, [sp, #0x10]
100e0f228:     	stp	x20, x19, [sp, #0x20]
100e0f22c:     	stp	x29, x30, [sp, #0x30]
100e0f230:     	add	x29, sp, #0x30
100e0f234:     	ldr	x19, [x2]
100e0f238:     	adrp	x23, 0x102622000 <__MergedGlobals.111+0x168>
100e0f23c:     	add	x23, x23, #0x558
100e0f240:     	ldp	x21, x22, [x23]
100e0f244:     	mov	w0, #0x2                ; =2
100e0f248:     	bl	0x102592fd0 <dyld_stub_binder+0x102592fd0>
100e0f24c:     	mov	x20, x0
100e0f250:     	mov	x1, x21
100e0f254:     	mov	x2, x22
100e0f258:     	bl	0x102592904 <dyld_stub_binder+0x102592904>
100e0f25c:     	ldr	x1, [x23, #0x10]
100e0f260:     	mov	x0, x20
100e0f264:     	mov	x2, x19
100e0f268:     	bl	0x102592904 <dyld_stub_binder+0x102592904>
100e0f26c:     	ldr	x8, [x19]
100e0f270:     	subs	x8, x8, #0x1
100e0f274:     	str	x8, [x19]
100e0f278:     	b.eq	0x100e0f294 <_impl_backend$services$story_asset_local_extraction_route_service$$$function__2__json_ok+0x74>
100e0f27c:     	mov	x0, x20
100e0f280:     	ldp	x29, x30, [sp, #0x30]
100e0f284:     	ldp	x20, x19, [sp, #0x20]
100e0f288:     	ldp	x22, x21, [sp, #0x10]
100e0f28c:     	ldp	x24, x23, [sp], #0x40
100e0f290:     	ret
100e0f294:     	ldr	x8, [x19, #0x8]
100e0f298:     	ldr	x8, [x8, #0x30]
100e0f29c:     	mov	x0, x19
100e0f2a0:     	blr	x8
100e0f2a4:     	mov	x0, x20
100e0f2a8:     	ldp	x29, x30, [sp, #0x30]
100e0f2ac:     	ldp	x20, x19, [sp, #0x20]
100e0f2b0:     	ldp	x22, x21, [sp, #0x10]
100e0f2b4:     	ldp	x24, x23, [sp], #0x40
100e0f2b8:     	ret

0000000100e0f2bc <_impl_backend$services$story_asset_local_extraction_route_service$$$function__3__json_err>:
100e0f2bc:     	sub	sp, sp, #0x80
100e0f2c0:     	stp	x28, x27, [sp, #0x20]
100e0f2c4:     	stp	x26, x25, [sp, #0x30]
100e0f2c8:     	stp	x24, x23, [sp, #0x40]
100e0f2cc:     	stp	x22, x21, [sp, #0x50]
100e0f2d0:     	stp	x20, x19, [sp, #0x60]
100e0f2d4:     	stp	x29, x30, [sp, #0x70]
100e0f2d8:     	add	x29, sp, #0x70
100e0f2dc:     	mov	x21, x0
100e0f2e0:     	ldp	x20, x19, [x2]
100e0f2e4:     	adrp	x26, 0x102622000 <__MergedGlobals.111+0x168>
100e0f2e8:     	ldr	x22, [x26, #0x4f8]
100e0f2ec:     	cbz	x22, 0x100e0f32c <_impl_backend$services$story_asset_local_extraction_route_service$$$function__3__json_err+0x70>
100e0f2f0:     	ldr	x8, [x22]
100e0f2f4:     	cmp	x8, #0x2
100e0f2f8:     	b.lt	0x100e0f308 <_impl_backend$services$story_asset_local_extraction_route_service$$$function__3__json_err+0x4c>
100e0f2fc:     	sub	x8, x8, #0x1
100e0f300:     	str	x8, [x22]
100e0f304:     	b	0x100e0f32c <_impl_backend$services$story_asset_local_extraction_route_service$$$function__3__json_err+0x70>
100e0f308:     	ldr	x9, [x22, #0x10]
100e0f30c:     	cbz	x9, 0x100e0f354 <_impl_backend$services$story_asset_local_extraction_route_service$$$function__3__json_err+0x98>
100e0f310:     	subs	x8, x8, #0x1
100e0f314:     	str	x8, [x22]
100e0f318:     	b.ne	0x100e0f32c <_impl_backend$services$story_asset_local_extraction_route_service$$$function__3__json_err+0x70>
100e0f31c:     	ldr	x8, [x22, #0x8]
100e0f320:     	ldr	x8, [x8, #0x30]
100e0f324:     	mov	x0, x22
100e0f328:     	blr	x8
100e0f32c:     	adrp	x23, 0x102622000 <__MergedGlobals.111+0x168>
100e0f330:     	add	x23, x23, #0x4d0
100e0f334:     	ldr	x1, [x23]
100e0f338:     	adrp	x8, 0x1025d1000 <_global_constants+0x88>
100e0f33c:     	ldr	x2, [x8, #0xdc0]
100e0f340:     	mov	x0, x21
100e0f344:     	mov	w3, #0x10               ; =16
100e0f348:     	bl	0x102407d40 <_MAKE_FUNCTION_FRAME>
100e0f34c:     	mov	x22, x0
100e0f350:     	str	x0, [x23, #0x28]
100e0f354:     	ldr	x9, [x21, #0x38]
100e0f358:     	add	x10, x22, #0x58
100e0f35c:     	ldr	x8, [x9, #0x8]
100e0f360:     	str	x8, [x22, #0x88]
100e0f364:     	str	x10, [x9, #0x8]
100e0f368:     	cbz	x8, 0x100e0f3b4 <_impl_backend$services$story_asset_local_extraction_route_service$$$function__3__json_err+0xf8>
100e0f36c:     	ldrb	w9, [x8, #0x45]
100e0f370:     	cmp	w9, #0x1
100e0f374:     	b.eq	0x100e0f394 <_impl_backend$services$story_asset_local_extraction_route_service$$$function__3__json_err+0xd8>
100e0f378:     	ldr	x9, [x8, #0x38]
100e0f37c:     	ldr	x10, [x8, #0x20]
100e0f380:     	ldrsw	x11, [x10, #0xa8]
100e0f384:     	add	x10, x10, x11, lsl #1
100e0f388:     	add	x10, x10, #0xb8
100e0f38c:     	cmp	x9, x10
100e0f390:     	b.lo	0x100e0f3b4 <_impl_backend$services$story_asset_local_extraction_route_service$$$function__3__json_err+0xf8>
100e0f394:     	ldr	x9, [x22, #0x80]
100e0f398:     	cbz	x9, 0x100e0f3b4 <_impl_backend$services$story_asset_local_extraction_route_service$$$function__3__json_err+0xf8>
100e0f39c:     	ldr	x8, [x8, #0x28]
100e0f3a0:     	str	x8, [x9, #0x10]
100e0f3a4:     	cbz	x8, 0x100e0f3b4 <_impl_backend$services$story_asset_local_extraction_route_service$$$function__3__json_err+0xf8>
100e0f3a8:     	ldr	x9, [x8]
100e0f3ac:     	add	x9, x9, #0x1
100e0f3b0:     	str	x9, [x8]
100e0f3b4:     	str	wzr, [x22, #0x40]
100e0f3b8:     	ldr	x8, [x22]
100e0f3bc:     	add	x8, x8, #0x1
100e0f3c0:     	str	x8, [x22]
100e0f3c4:     	adrp	x27, 0x102622000 <__MergedGlobals.111+0x168>
100e0f3c8:     	add	x27, x27, #0x558
100e0f3cc:     	ldr	x24, [x27]
100e0f3d0:     	ldr	x25, [x27, #0x18]
100e0f3d4:     	mov	w0, #0x3                ; =3
100e0f3d8:     	bl	0x102592fd0 <dyld_stub_binder+0x102592fd0>
100e0f3dc:     	mov	x23, x0
100e0f3e0:     	mov	x1, x24
100e0f3e4:     	mov	x2, x25
100e0f3e8:     	bl	0x102592904 <dyld_stub_binder+0x102592904>
100e0f3ec:     	ldr	x25, [x27, #0x20]
100e0f3f0:     	mov	x0, x20
100e0f3f4:     	bl	0x102592bbc <dyld_stub_binder+0x102592bbc>
100e0f3f8:     	cbz	x0, 0x100e0f43c <_impl_backend$services$story_asset_local_extraction_route_service$$$function__3__json_err+0x180>
100e0f3fc:     	mov	x24, x0
100e0f400:     	mov	x0, x23
100e0f404:     	mov	x1, x25
100e0f408:     	mov	x2, x24
100e0f40c:     	bl	0x102592904 <dyld_stub_binder+0x102592904>
100e0f410:     	ldr	x8, [x24]
100e0f414:     	subs	x8, x8, #0x1
100e0f418:     	str	x8, [x24]
100e0f41c:     	b.eq	0x100e0f444 <_impl_backend$services$story_asset_local_extraction_route_service$$$function__3__json_err+0x188>
100e0f420:     	adrp	x8, 0x102622000 <__MergedGlobals.111+0x168>
100e0f424:     	ldr	x24, [x8, #0x580]
100e0f428:     	adrp	x0, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100e0f42c:     	ldr	x0, [x0, #0x3a0]
100e0f430:     	cmp	x19, x0
100e0f434:     	b.ne	0x100e0f46c <_impl_backend$services$story_asset_local_extraction_route_service$$$function__3__json_err+0x1b0>
100e0f438:     	b	0x100e0f528 <_impl_backend$services$story_asset_local_extraction_route_service$$$function__3__json_err+0x26c>
100e0f43c:     	mov	w24, #0x1e              ; =30
100e0f440:     	b	0x100e0f5c4 <_impl_backend$services$story_asset_local_extraction_route_service$$$function__3__json_err+0x308>
100e0f444:     	ldr	x8, [x24, #0x8]
100e0f448:     	ldr	x8, [x8, #0x30]
100e0f44c:     	mov	x0, x24
100e0f450:     	blr	x8
100e0f454:     	adrp	x8, 0x102622000 <__MergedGlobals.111+0x168>
100e0f458:     	ldr	x24, [x8, #0x580]
100e0f45c:     	adrp	x0, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100e0f460:     	ldr	x0, [x0, #0x3a0]
100e0f464:     	cmp	x19, x0
100e0f468:     	b.eq	0x100e0f528 <_impl_backend$services$story_asset_local_extraction_route_service$$$function__3__json_err+0x26c>
100e0f46c:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100e0f470:     	ldr	x8, [x8, #0x380]
100e0f474:     	cmp	x19, x8
100e0f478:     	b.eq	0x100e0f51c <_impl_backend$services$story_asset_local_extraction_route_service$$$function__3__json_err+0x260>
100e0f47c:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100e0f480:     	ldr	x8, [x8, #0x388]
100e0f484:     	cmp	x19, x8
100e0f488:     	b.eq	0x100e0f51c <_impl_backend$services$story_asset_local_extraction_route_service$$$function__3__json_err+0x260>
100e0f48c:     	ldr	x8, [x19, #0x8]
100e0f490:     	ldr	x9, [x8, #0x60]
100e0f494:     	cbz	x9, 0x100e0f4bc <_impl_backend$services$story_asset_local_extraction_route_service$$$function__3__json_err+0x200>
100e0f498:     	ldr	x9, [x9, #0x48]
100e0f49c:     	cbz	x9, 0x100e0f4bc <_impl_backend$services$story_asset_local_extraction_route_service$$$function__3__json_err+0x200>
100e0f4a0:     	mov	x0, x19
100e0f4a4:     	blr	x9
100e0f4a8:     	sxtw	x8, w0
100e0f4ac:     	mov	x0, x19
100e0f4b0:     	cmp	x8, #0x0
100e0f4b4:     	b.gt	0x100e0f528 <_impl_backend$services$story_asset_local_extraction_route_service$$$function__3__json_err+0x26c>
100e0f4b8:     	b	0x100e0f518 <_impl_backend$services$story_asset_local_extraction_route_service$$$function__3__json_err+0x25c>
100e0f4bc:     	ldr	x9, [x8, #0x70]
100e0f4c0:     	cbz	x9, 0x100e0f4e8 <_impl_backend$services$story_asset_local_extraction_route_service$$$function__3__json_err+0x22c>
100e0f4c4:     	ldr	x9, [x9]
100e0f4c8:     	cbz	x9, 0x100e0f4e8 <_impl_backend$services$story_asset_local_extraction_route_service$$$function__3__json_err+0x22c>
100e0f4cc:     	mov	x0, x19
100e0f4d0:     	blr	x9
100e0f4d4:     	mov	x8, x0
100e0f4d8:     	mov	x0, x19
100e0f4dc:     	cmp	x8, #0x0
100e0f4e0:     	b.gt	0x100e0f528 <_impl_backend$services$story_asset_local_extraction_route_service$$$function__3__json_err+0x26c>
100e0f4e4:     	b	0x100e0f518 <_impl_backend$services$story_asset_local_extraction_route_service$$$function__3__json_err+0x25c>
100e0f4e8:     	ldr	x8, [x8, #0x68]
100e0f4ec:     	mov	x0, x19
100e0f4f0:     	cbz	x8, 0x100e0f528 <_impl_backend$services$story_asset_local_extraction_route_service$$$function__3__json_err+0x26c>
100e0f4f4:     	ldr	x8, [x8]
100e0f4f8:     	mov	x0, x19
100e0f4fc:     	cbz	x8, 0x100e0f528 <_impl_backend$services$story_asset_local_extraction_route_service$$$function__3__json_err+0x26c>
100e0f500:     	mov	x0, x19
100e0f504:     	blr	x8
100e0f508:     	mov	x8, x0
100e0f50c:     	mov	x0, x19
100e0f510:     	cmp	x8, #0x0
100e0f514:     	b.gt	0x100e0f528 <_impl_backend$services$story_asset_local_extraction_route_service$$$function__3__json_err+0x26c>
100e0f518:     	cbnz	x8, 0x100e0f5c0 <_impl_backend$services$story_asset_local_extraction_route_service$$$function__3__json_err+0x304>
100e0f51c:     	adrp	x8, 0x1025d0000 <_Nuitka_Loader_Type+0x30>
100e0f520:     	add	x8, x8, #0xf78
100e0f524:     	ldr	x0, [x8, #0x48]
100e0f528:     	bl	0x10256f3f4 <_BUILTIN_UNICODE1>
100e0f52c:     	cbz	x0, 0x100e0f5c0 <_impl_backend$services$story_asset_local_extraction_route_service$$$function__3__json_err+0x304>
100e0f530:     	mov	x25, x0
100e0f534:     	mov	x0, x23
100e0f538:     	mov	x1, x24
100e0f53c:     	mov	x2, x25
100e0f540:     	bl	0x102592904 <dyld_stub_binder+0x102592904>
100e0f544:     	ldr	x8, [x25]
100e0f548:     	subs	x8, x8, #0x1
100e0f54c:     	str	x8, [x25]
100e0f550:     	b.ne	0x100e0f564 <_impl_backend$services$story_asset_local_extraction_route_service$$$function__3__json_err+0x2a8>
100e0f554:     	ldr	x8, [x25, #0x8]
100e0f558:     	ldr	x8, [x8, #0x30]
100e0f55c:     	mov	x0, x25
100e0f560:     	blr	x8
100e0f564:     	ldr	x8, [x21, #0x38]
100e0f568:     	ldr	x9, [x8, #0x8]
100e0f56c:     	ldp	x21, x9, [x9, #0x28]
100e0f570:     	str	x9, [x8, #0x8]
100e0f574:     	mov	w8, #-0x1               ; =-1
100e0f578:     	str	w8, [x21, #0x40]
100e0f57c:     	ldr	x0, [x21, #0x10]
100e0f580:     	cbz	x0, 0x100e0f598 <_impl_backend$services$story_asset_local_extraction_route_service$$$function__3__json_err+0x2dc>
100e0f584:     	str	xzr, [x21, #0x10]
100e0f588:     	ldr	x8, [x0]
100e0f58c:     	subs	x8, x8, #0x1
100e0f590:     	str	x8, [x0]
100e0f594:     	b.eq	0x100e0f7ec <_impl_backend$services$story_asset_local_extraction_route_service$$$function__3__json_err+0x530>
100e0f598:     	ldr	x8, [x21]
100e0f59c:     	subs	x8, x8, #0x1
100e0f5a0:     	str	x8, [x21]
100e0f5a4:     	b.eq	0x100e0f808 <_impl_backend$services$story_asset_local_extraction_route_service$$$function__3__json_err+0x54c>
100e0f5a8:     	str	xzr, [x21, #0x88]
100e0f5ac:     	ldr	x8, [x20]
100e0f5b0:     	subs	x8, x8, #0x1
100e0f5b4:     	str	x8, [x20]
100e0f5b8:     	b.ne	0x100e0f83c <_impl_backend$services$story_asset_local_extraction_route_service$$$function__3__json_err+0x580>
100e0f5bc:     	b	0x100e0f82c <_impl_backend$services$story_asset_local_extraction_route_service$$$function__3__json_err+0x570>
100e0f5c0:     	mov	w24, #0x1f              ; =31
100e0f5c4:     	ldr	q0, [x21, #0x60]
100e0f5c8:     	str	q0, [sp, #0x10]
100e0f5cc:     	ldr	x25, [x21, #0x70]
100e0f5d0:     	stp	xzr, xzr, [x21, #0x68]
100e0f5d4:     	str	xzr, [x21, #0x60]
100e0f5d8:     	ldr	x8, [x23]
100e0f5dc:     	subs	x8, x8, #0x1
100e0f5e0:     	str	x8, [x23]
100e0f5e4:     	b.eq	0x100e0f628 <_impl_backend$services$story_asset_local_extraction_route_service$$$function__3__json_err+0x36c>
100e0f5e8:     	cbz	x25, 0x100e0f63c <_impl_backend$services$story_asset_local_extraction_route_service$$$function__3__json_err+0x380>
100e0f5ec:     	ldr	x8, [x25, #0x18]
100e0f5f0:     	cmp	x8, x22
100e0f5f4:     	b.eq	0x100e0f650 <_impl_backend$services$story_asset_local_extraction_route_service$$$function__3__json_err+0x394>
100e0f5f8:     	mov	x0, x22
100e0f5fc:     	mov	x1, x24
100e0f600:     	bl	0x102443930 <_MAKE_TRACEBACK>
100e0f604:     	mov	x23, x0
100e0f608:     	str	x25, [x0, #0x10]
100e0f60c:     	ldr	x8, [x25]
100e0f610:     	cbnz	x8, 0x100e0f654 <_impl_backend$services$story_asset_local_extraction_route_service$$$function__3__json_err+0x398>
100e0f614:     	ldr	x8, [x25, #0x8]
100e0f618:     	ldr	x8, [x8, #0x30]
100e0f61c:     	mov	x0, x25
100e0f620:     	blr	x8
100e0f624:     	b	0x100e0f654 <_impl_backend$services$story_asset_local_extraction_route_service$$$function__3__json_err+0x398>
100e0f628:     	ldr	x8, [x23, #0x8]
100e0f62c:     	ldr	x8, [x8, #0x30]
100e0f630:     	mov	x0, x23
100e0f634:     	blr	x8
100e0f638:     	cbnz	x25, 0x100e0f5ec <_impl_backend$services$story_asset_local_extraction_route_service$$$function__3__json_err+0x330>
100e0f63c:     	mov	x0, x22
100e0f640:     	mov	x1, x24
100e0f644:     	bl	0x102443930 <_MAKE_TRACEBACK>
100e0f648:     	mov	x23, x0
100e0f64c:     	b	0x100e0f654 <_impl_backend$services$story_asset_local_extraction_route_service$$$function__3__json_err+0x398>
100e0f650:     	mov	x23, x25
100e0f654:     	stp	x20, x19, [sp]
100e0f658:     	adrp	x1, 0x102599000 <dyld_stub_binder+0x102599000>
100e0f65c:     	add	x1, x1, #0x9e6
100e0f660:     	mov	x0, x22
100e0f664:     	bl	0x102408294 <_Nuitka_Frame_AttachLocals>
100e0f668:     	ldr	x0, [x26, #0x4f8]
100e0f66c:     	cmp	x22, x0
100e0f670:     	b.ne	0x100e0f694 <_impl_backend$services$story_asset_local_extraction_route_service$$$function__3__json_err+0x3d8>
100e0f674:     	ldr	x8, [x0]
100e0f678:     	subs	x8, x8, #0x1
100e0f67c:     	str	x8, [x0]
100e0f680:     	b.ne	0x100e0f690 <_impl_backend$services$story_asset_local_extraction_route_service$$$function__3__json_err+0x3d4>
100e0f684:     	ldr	x8, [x0, #0x8]
100e0f688:     	ldr	x8, [x8, #0x30]
100e0f68c:     	blr	x8
100e0f690:     	str	xzr, [x26, #0x4f8]
100e0f694:     	ldr	x8, [x21, #0x38]
100e0f698:     	ldr	x9, [x8, #0x8]
100e0f69c:     	ldp	x22, x9, [x9, #0x28]
100e0f6a0:     	str	x9, [x8, #0x8]
100e0f6a4:     	mov	w8, #-0x1               ; =-1
100e0f6a8:     	str	w8, [x22, #0x40]
100e0f6ac:     	ldr	x0, [x22, #0x10]
100e0f6b0:     	cbz	x0, 0x100e0f6c8 <_impl_backend$services$story_asset_local_extraction_route_service$$$function__3__json_err+0x40c>
100e0f6b4:     	str	xzr, [x22, #0x10]
100e0f6b8:     	ldr	x8, [x0]
100e0f6bc:     	subs	x8, x8, #0x1
100e0f6c0:     	str	x8, [x0]
100e0f6c4:     	b.eq	0x100e0f718 <_impl_backend$services$story_asset_local_extraction_route_service$$$function__3__json_err+0x45c>
100e0f6c8:     	ldr	x8, [x22]
100e0f6cc:     	subs	x8, x8, #0x1
100e0f6d0:     	str	x8, [x22]
100e0f6d4:     	b.eq	0x100e0f734 <_impl_backend$services$story_asset_local_extraction_route_service$$$function__3__json_err+0x478>
100e0f6d8:     	str	xzr, [x22, #0x88]
100e0f6dc:     	ldr	x8, [x20]
100e0f6e0:     	subs	x8, x8, #0x1
100e0f6e4:     	str	x8, [x20]
100e0f6e8:     	b.eq	0x100e0f758 <_impl_backend$services$story_asset_local_extraction_route_service$$$function__3__json_err+0x49c>
100e0f6ec:     	ldr	x8, [x19]
100e0f6f0:     	subs	x8, x8, #0x1
100e0f6f4:     	str	x8, [x19]
100e0f6f8:     	b.eq	0x100e0f778 <_impl_backend$services$story_asset_local_extraction_route_service$$$function__3__json_err+0x4bc>
100e0f6fc:     	ldp	x0, x20, [x21, #0x60]
100e0f700:     	ldr	x19, [x21, #0x70]
100e0f704:     	ldr	q0, [sp, #0x10]
100e0f708:     	str	q0, [x21, #0x60]
100e0f70c:     	str	x23, [x21, #0x70]
100e0f710:     	cbnz	x0, 0x100e0f7a0 <_impl_backend$services$story_asset_local_extraction_route_service$$$function__3__json_err+0x4e4>
100e0f714:     	b	0x100e0f7bc <_impl_backend$services$story_asset_local_extraction_route_service$$$function__3__json_err+0x500>
100e0f718:     	ldr	x8, [x0, #0x8]
100e0f71c:     	ldr	x8, [x8, #0x30]
100e0f720:     	blr	x8
100e0f724:     	ldr	x8, [x22]
100e0f728:     	subs	x8, x8, #0x1
100e0f72c:     	str	x8, [x22]
100e0f730:     	b.ne	0x100e0f6d8 <_impl_backend$services$story_asset_local_extraction_route_service$$$function__3__json_err+0x41c>
100e0f734:     	ldr	x8, [x22, #0x8]
100e0f738:     	ldr	x8, [x8, #0x30]
100e0f73c:     	mov	x0, x22
100e0f740:     	blr	x8
100e0f744:     	str	xzr, [x22, #0x88]
100e0f748:     	ldr	x8, [x20]
100e0f74c:     	subs	x8, x8, #0x1
100e0f750:     	str	x8, [x20]
100e0f754:     	b.ne	0x100e0f6ec <_impl_backend$services$story_asset_local_extraction_route_service$$$function__3__json_err+0x430>
100e0f758:     	ldr	x8, [x20, #0x8]
100e0f75c:     	ldr	x8, [x8, #0x30]
100e0f760:     	mov	x0, x20
100e0f764:     	blr	x8
100e0f768:     	ldr	x8, [x19]
100e0f76c:     	subs	x8, x8, #0x1
100e0f770:     	str	x8, [x19]
100e0f774:     	b.ne	0x100e0f6fc <_impl_backend$services$story_asset_local_extraction_route_service$$$function__3__json_err+0x440>
100e0f778:     	ldr	x8, [x19, #0x8]
100e0f77c:     	ldr	x8, [x8, #0x30]
100e0f780:     	mov	x0, x19
100e0f784:     	blr	x8
100e0f788:     	ldp	x0, x20, [x21, #0x60]
100e0f78c:     	ldr	x19, [x21, #0x70]
100e0f790:     	ldr	q0, [sp, #0x10]
100e0f794:     	str	q0, [x21, #0x60]
100e0f798:     	str	x23, [x21, #0x70]
100e0f79c:     	cbz	x0, 0x100e0f7bc <_impl_backend$services$story_asset_local_extraction_route_service$$$function__3__json_err+0x500>
100e0f7a0:     	ldr	x8, [x0]
100e0f7a4:     	subs	x8, x8, #0x1
100e0f7a8:     	str	x8, [x0]
100e0f7ac:     	b.ne	0x100e0f7bc <_impl_backend$services$story_asset_local_extraction_route_service$$$function__3__json_err+0x500>
100e0f7b0:     	ldr	x8, [x0, #0x8]
100e0f7b4:     	ldr	x8, [x8, #0x30]
100e0f7b8:     	blr	x8
100e0f7bc:     	cbz	x20, 0x100e0f7e0 <_impl_backend$services$story_asset_local_extraction_route_service$$$function__3__json_err+0x524>
100e0f7c0:     	ldr	x8, [x20]
100e0f7c4:     	subs	x8, x8, #0x1
100e0f7c8:     	str	x8, [x20]
100e0f7cc:     	b.ne	0x100e0f7e0 <_impl_backend$services$story_asset_local_extraction_route_service$$$function__3__json_err+0x524>
100e0f7d0:     	ldr	x8, [x20, #0x8]
100e0f7d4:     	ldr	x8, [x8, #0x30]
100e0f7d8:     	mov	x0, x20
100e0f7dc:     	blr	x8
100e0f7e0:     	mov	x23, #0x0               ; =0
100e0f7e4:     	cbnz	x19, 0x100e0f83c <_impl_backend$services$story_asset_local_extraction_route_service$$$function__3__json_err+0x580>
100e0f7e8:     	b	0x100e0f85c <_impl_backend$services$story_asset_local_extraction_route_service$$$function__3__json_err+0x5a0>
100e0f7ec:     	ldr	x8, [x0, #0x8]
100e0f7f0:     	ldr	x8, [x8, #0x30]
100e0f7f4:     	blr	x8
100e0f7f8:     	ldr	x8, [x21]
100e0f7fc:     	subs	x8, x8, #0x1
100e0f800:     	str	x8, [x21]
100e0f804:     	b.ne	0x100e0f5a8 <_impl_backend$services$story_asset_local_extraction_route_service$$$function__3__json_err+0x2ec>
100e0f808:     	ldr	x8, [x21, #0x8]
100e0f80c:     	ldr	x8, [x8, #0x30]
100e0f810:     	mov	x0, x21
100e0f814:     	blr	x8
100e0f818:     	str	xzr, [x21, #0x88]
100e0f81c:     	ldr	x8, [x20]
100e0f820:     	subs	x8, x8, #0x1
100e0f824:     	str	x8, [x20]
100e0f828:     	b.ne	0x100e0f83c <_impl_backend$services$story_asset_local_extraction_route_service$$$function__3__json_err+0x580>
100e0f82c:     	ldr	x8, [x20, #0x8]
100e0f830:     	ldr	x8, [x8, #0x30]
100e0f834:     	mov	x0, x20
100e0f838:     	blr	x8
100e0f83c:     	ldr	x8, [x19]
100e0f840:     	subs	x8, x8, #0x1
100e0f844:     	str	x8, [x19]
100e0f848:     	b.ne	0x100e0f85c <_impl_backend$services$story_asset_local_extraction_route_service$$$function__3__json_err+0x5a0>
100e0f84c:     	ldr	x8, [x19, #0x8]
100e0f850:     	ldr	x8, [x8, #0x30]
100e0f854:     	mov	x0, x19
100e0f858:     	blr	x8
100e0f85c:     	mov	x0, x23
100e0f860:     	ldp	x29, x30, [sp, #0x70]
100e0f864:     	ldp	x20, x19, [sp, #0x60]
100e0f868:     	ldp	x22, x21, [sp, #0x50]
100e0f86c:     	ldp	x24, x23, [sp, #0x40]
100e0f870:     	ldp	x26, x25, [sp, #0x30]
100e0f874:     	ldp	x28, x27, [sp, #0x20]
100e0f878:     	add	sp, sp, #0x80
100e0f87c:     	ret

0000000100e0f940 <_impl_backend$services$story_asset_local_extraction_route_service$$$function__4__parse_chunks>:
100e0f940:     	sub	sp, sp, #0x1e0
100e0f944:     	stp	x28, x27, [sp, #0x180]
100e0f948:     	stp	x26, x25, [sp, #0x190]
100e0f94c:     	stp	x24, x23, [sp, #0x1a0]
100e0f950:     	stp	x22, x21, [sp, #0x1b0]
100e0f954:     	stp	x20, x19, [sp, #0x1c0]
100e0f958:     	stp	x29, x30, [sp, #0x1d0]
100e0f95c:     	add	x29, sp, #0x1d0
100e0f960:     	mov	x21, x0
100e0f964:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100e0f968:     	ldr	x8, [x8, #0x10]
100e0f96c:     	ldr	x8, [x8]
100e0f970:     	stur	x8, [x29, #-0x60]
100e0f974:     	ldp	x26, x19, [x2]
100e0f978:     	stp	xzr, xzr, [x29, #-0xc0]
100e0f97c:     	stur	xzr, [x29, #-0xb0]
100e0f980:     	adrp	x8, 0x102622000 <__MergedGlobals.111+0x168>
100e0f984:     	ldr	x23, [x8, #0x500]
100e0f988:     	cbz	x23, 0x100e0f9c8 <_impl_backend$services$story_asset_local_extraction_route_service$$$function__4__parse_chunks+0x88>
100e0f98c:     	ldr	x8, [x23]
100e0f990:     	cmp	x8, #0x2
100e0f994:     	b.lt	0x100e0f9a4 <_impl_backend$services$story_asset_local_extraction_route_service$$$function__4__parse_chunks+0x64>
100e0f998:     	sub	x8, x8, #0x1
100e0f99c:     	str	x8, [x23]
100e0f9a0:     	b	0x100e0f9c8 <_impl_backend$services$story_asset_local_extraction_route_service$$$function__4__parse_chunks+0x88>
100e0f9a4:     	ldr	x9, [x23, #0x10]
100e0f9a8:     	cbz	x9, 0x100e0f9f0 <_impl_backend$services$story_asset_local_extraction_route_service$$$function__4__parse_chunks+0xb0>
100e0f9ac:     	subs	x8, x8, #0x1
100e0f9b0:     	str	x8, [x23]
100e0f9b4:     	b.ne	0x100e0f9c8 <_impl_backend$services$story_asset_local_extraction_route_service$$$function__4__parse_chunks+0x88>
100e0f9b8:     	ldr	x8, [x23, #0x8]
100e0f9bc:     	ldr	x8, [x8, #0x30]
100e0f9c0:     	mov	x0, x23
100e0f9c4:     	blr	x8
100e0f9c8:     	adrp	x20, 0x102622000 <__MergedGlobals.111+0x168>
100e0f9cc:     	add	x20, x20, #0x4e0
100e0f9d0:     	ldr	x1, [x20]
100e0f9d4:     	adrp	x8, 0x1025d1000 <_global_constants+0x88>
100e0f9d8:     	ldr	x2, [x8, #0xdc0]
100e0f9dc:     	mov	x0, x21
100e0f9e0:     	mov	w3, #0x60               ; =96
100e0f9e4:     	bl	0x102407d40 <_MAKE_FUNCTION_FRAME>
100e0f9e8:     	mov	x23, x0
100e0f9ec:     	str	x0, [x20, #0x20]
100e0f9f0:     	ldr	x9, [x21, #0x38]
100e0f9f4:     	add	x10, x23, #0x58
100e0f9f8:     	ldr	x8, [x9, #0x8]
100e0f9fc:     	str	x8, [x23, #0x88]
100e0fa00:     	str	x10, [x9, #0x8]
100e0fa04:     	cbz	x8, 0x100e0fa50 <_impl_backend$services$story_asset_local_extraction_route_service$$$function__4__parse_chunks+0x110>
100e0fa08:     	ldrb	w9, [x8, #0x45]
100e0fa0c:     	cmp	w9, #0x1
100e0fa10:     	b.eq	0x100e0fa30 <_impl_backend$services$story_asset_local_extraction_route_service$$$function__4__parse_chunks+0xf0>
100e0fa14:     	ldr	x9, [x8, #0x38]
100e0fa18:     	ldr	x10, [x8, #0x20]
100e0fa1c:     	ldrsw	x11, [x10, #0xa8]
100e0fa20:     	add	x10, x10, x11, lsl #1
100e0fa24:     	add	x10, x10, #0xb8
100e0fa28:     	cmp	x9, x10
100e0fa2c:     	b.lo	0x100e0fa50 <_impl_backend$services$story_asset_local_extraction_route_service$$$function__4__parse_chunks+0x110>
100e0fa30:     	ldr	x9, [x23, #0x80]
100e0fa34:     	cbz	x9, 0x100e0fa50 <_impl_backend$services$story_asset_local_extraction_route_service$$$function__4__parse_chunks+0x110>
100e0fa38:     	ldr	x8, [x8, #0x28]
100e0fa3c:     	str	x8, [x9, #0x10]
100e0fa40:     	cbz	x8, 0x100e0fa50 <_impl_backend$services$story_asset_local_extraction_route_service$$$function__4__parse_chunks+0x110>
100e0fa44:     	ldr	x9, [x8]
100e0fa48:     	add	x9, x9, #0x1
100e0fa4c:     	str	x9, [x8]
100e0fa50:     	str	wzr, [x23, #0x40]
100e0fa54:     	ldr	x8, [x23]
100e0fa58:     	add	x8, x8, #0x1
100e0fa5c:     	str	x8, [x23]
100e0fa60:     	adrp	x8, 0x102622000 <__MergedGlobals.111+0x168>
100e0fa64:     	ldr	x2, [x8, #0x548]
100e0fa68:     	mov	x0, x21
100e0fa6c:     	mov	x1, x26
100e0fa70:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
100e0fa74:     	cbz	x0, 0x100e0fd20 <_impl_backend$services$story_asset_local_extraction_route_service$$$function__4__parse_chunks+0x3e0>
100e0fa78:     	mov	x20, x0
100e0fa7c:     	adrp	x8, 0x1025d1000 <_global_constants+0x88>
100e0fa80:     	ldr	x0, [x8, #0xdc8]
100e0fa84:     	ldr	x22, [x0, #0x20]
100e0fa88:     	ldrb	w8, [x22, #0xa]
100e0fa8c:     	cbz	w8, 0x100e0fb4c <_impl_backend$services$story_asset_local_extraction_route_service$$$function__4__parse_chunks+0x20c>
100e0fa90:     	ldr	w8, [x22, #0xc]
100e0fa94:     	cbz	w8, 0x100e0fab8 <_impl_backend$services$story_asset_local_extraction_route_service$$$function__4__parse_chunks+0x178>
100e0fa98:     	adrp	x9, 0x1025ca000 <__MergedGlobals+0x18>
100e0fa9c:     	ldr	w10, [x9, #0x1bc]
100e0faa0:     	cmp	w8, w10
100e0faa4:     	b.ne	0x100e0fadc <_impl_backend$services$story_asset_local_extraction_route_service$$$function__4__parse_chunks+0x19c>
100e0faa8:     	adrp	x8, 0x102622000 <__MergedGlobals.111+0x168>
100e0faac:     	ldr	x0, [x8, #0x508]
100e0fab0:     	tbz	x0, #0x3f, 0x100e0fb00 <_impl_backend$services$story_asset_local_extraction_route_service$$$function__4__parse_chunks+0x1c0>
100e0fab4:     	b	0x100e0fb5c <_impl_backend$services$story_asset_local_extraction_route_service$$$function__4__parse_chunks+0x21c>
100e0fab8:     	adrp	x9, 0x1025ca000 <__MergedGlobals+0x18>
100e0fabc:     	ldr	w8, [x9, #0x1c0]
100e0fac0:     	add	w10, w8, #0x1
100e0fac4:     	str	w10, [x9, #0x1c0]
100e0fac8:     	str	w8, [x22, #0xc]
100e0facc:     	adrp	x9, 0x1025ca000 <__MergedGlobals+0x18>
100e0fad0:     	ldr	w10, [x9, #0x1bc]
100e0fad4:     	cmp	w8, w10
100e0fad8:     	b.eq	0x100e0faa8 <_impl_backend$services$story_asset_local_extraction_route_service$$$function__4__parse_chunks+0x168>
100e0fadc:     	str	w8, [x9, #0x1bc]
100e0fae0:     	adrp	x24, 0x102622000 <__MergedGlobals.111+0x168>
100e0fae4:     	add	x24, x24, #0x508
100e0fae8:     	ldr	x1, [x24, #0x80]
100e0faec:     	ldr	x2, [x1, #0x18]
100e0faf0:     	mov	x0, x22
100e0faf4:     	bl	0x10240ecb4 <_Nuitka_Py_unicodekeys_lookup_unicode>
100e0faf8:     	str	x0, [x24]
100e0fafc:     	tbnz	x0, #0x3f, 0x100e0fb5c <_impl_backend$services$story_asset_local_extraction_route_service$$$function__4__parse_chunks+0x21c>
100e0fb00:     	ldrb	w8, [x22, #0x9]
100e0fb04:     	mov	w9, #0x1                ; =1
100e0fb08:     	lsl	x8, x9, x8
100e0fb0c:     	add	x8, x22, x8
100e0fb10:     	add	x24, x8, #0x20
100e0fb14:     	add	x8, x24, x0, lsl #4
100e0fb18:     	ldr	x0, [x8, #0x8]
100e0fb1c:     	cbnz	x0, 0x100e0fbc0 <_impl_backend$services$story_asset_local_extraction_route_service$$$function__4__parse_chunks+0x280>
100e0fb20:     	adrp	x25, 0x102622000 <__MergedGlobals.111+0x168>
100e0fb24:     	add	x25, x25, #0x508
100e0fb28:     	ldr	x1, [x25, #0x80]
100e0fb2c:     	ldr	x2, [x1, #0x18]
100e0fb30:     	mov	x0, x22
100e0fb34:     	bl	0x10240ecb4 <_Nuitka_Py_unicodekeys_lookup_unicode>
100e0fb38:     	str	x0, [x25]
100e0fb3c:     	tbnz	x0, #0x3f, 0x100e0fb5c <_impl_backend$services$story_asset_local_extraction_route_service$$$function__4__parse_chunks+0x21c>
100e0fb40:     	add	x8, x24, x0, lsl #4
100e0fb44:     	ldr	x0, [x8, #0x8]
100e0fb48:     	b	0x100e0fb58 <_impl_backend$services$story_asset_local_extraction_route_service$$$function__4__parse_chunks+0x218>
100e0fb4c:     	adrp	x8, 0x102622000 <__MergedGlobals.111+0x168>
100e0fb50:     	ldr	x1, [x8, #0x588]
100e0fb54:     	bl	0x100e0ebb4 <_GET_STRING_DICT_VALUE>
100e0fb58:     	cbnz	x0, 0x100e0fbc0 <_impl_backend$services$story_asset_local_extraction_route_service$$$function__4__parse_chunks+0x280>
100e0fb5c:     	adrp	x8, 0x1025d1000 <_global_constants+0x88>
100e0fb60:     	add	x8, x8, #0x390
100e0fb64:     	ldr	x22, [x8]
100e0fb68:     	adrp	x25, 0x102622000 <__MergedGlobals.111+0x168>
100e0fb6c:     	ldr	x24, [x25, #0x588]
100e0fb70:     	ldr	x2, [x24, #0x18]
100e0fb74:     	cmn	x2, #0x1
100e0fb78:     	b.ne	0x100e0fb94 <_impl_backend$services$story_asset_local_extraction_route_service$$$function__4__parse_chunks+0x254>
100e0fb7c:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100e0fb80:     	ldr	x8, [x8, #0x2c0]
100e0fb84:     	ldr	x8, [x8, #0x78]
100e0fb88:     	mov	x0, x24
100e0fb8c:     	blr	x8
100e0fb90:     	mov	x2, x0
100e0fb94:     	ldr	x8, [x22, #0x20]
100e0fb98:     	ldrb	w8, [x8, #0xa]
100e0fb9c:     	cbz	w8, 0x100e101a8 <_impl_backend$services$story_asset_local_extraction_route_service$$$function__4__parse_chunks+0x868>
100e0fba0:     	sub	x3, x29, #0x80
100e0fba4:     	mov	x0, x22
100e0fba8:     	mov	x1, x24
100e0fbac:     	bl	0x10240ee48 <_Nuitka_PyDictLookupStr>
100e0fbb0:     	ldur	x8, [x29, #-0x80]
100e0fbb4:     	cbz	x8, 0x100e101c0 <_impl_backend$services$story_asset_local_extraction_route_service$$$function__4__parse_chunks+0x880>
100e0fbb8:     	ldr	x0, [x8]
100e0fbbc:     	cbz	x0, 0x100e101c0 <_impl_backend$services$story_asset_local_extraction_route_service$$$function__4__parse_chunks+0x880>
100e0fbc0:     	mov	w8, #0x24               ; =36
100e0fbc4:     	str	w8, [x23, #0x28]
100e0fbc8:     	stp	x19, x0, [x29, #-0x80]
100e0fbcc:     	sub	x2, x29, #0x80
100e0fbd0:     	mov	x0, x21
100e0fbd4:     	mov	x1, x20
100e0fbd8:     	bl	0x10256ac34 <_CALL_FUNCTION_WITH_ARGS2>
100e0fbdc:     	mov	x22, x0
100e0fbe0:     	ldr	x8, [x20]
100e0fbe4:     	subs	x8, x8, #0x1
100e0fbe8:     	str	x8, [x20]
100e0fbec:     	b.eq	0x100e0fd08 <_impl_backend$services$story_asset_local_extraction_route_service$$$function__4__parse_chunks+0x3c8>
100e0fbf0:     	str	x22, [sp, #0xb8]
100e0fbf4:     	cbz	x22, 0x100e0fd20 <_impl_backend$services$story_asset_local_extraction_route_service$$$function__4__parse_chunks+0x3e0>
100e0fbf8:     	bl	0x100e128f0 <_module_var_accessor_backend$services$story_asset_local_extraction_route_service$json>
100e0fbfc:     	cbz	x0, 0x100e10190 <_impl_backend$services$story_asset_local_extraction_route_service$$$function__4__parse_chunks+0x850>
100e0fc00:     	mov	x1, x0
100e0fc04:     	adrp	x8, 0x102622000 <__MergedGlobals.111+0x168>
100e0fc08:     	ldr	x2, [x8, #0x598]
100e0fc0c:     	mov	x0, x21
100e0fc10:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
100e0fc14:     	cbz	x0, 0x100e0fdd8 <_impl_backend$services$story_asset_local_extraction_route_service$$$function__4__parse_chunks+0x498>
100e0fc18:     	mov	x20, x0
100e0fc1c:     	adrp	x8, 0x102622000 <__MergedGlobals.111+0x168>
100e0fc20:     	ldr	x2, [x8, #0x5a0]
100e0fc24:     	mov	x0, x21
100e0fc28:     	ldr	x1, [sp, #0xb8]
100e0fc2c:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
100e0fc30:     	cbz	x0, 0x100e0fd58 <_impl_backend$services$story_asset_local_extraction_route_service$$$function__4__parse_chunks+0x418>
100e0fc34:     	mov	x24, x0
100e0fc38:     	mov	w8, #0x28               ; =40
100e0fc3c:     	str	w8, [x23, #0x28]
100e0fc40:     	adrp	x8, 0x102622000 <__MergedGlobals.111+0x168>
100e0fc44:     	ldr	x2, [x8, #0x5a8]
100e0fc48:     	mov	x0, x21
100e0fc4c:     	mov	x1, x24
100e0fc50:     	bl	0x10257083c <_CALL_FUNCTION_WITH_POS_ARGS1>
100e0fc54:     	mov	x22, x0
100e0fc58:     	ldr	x8, [x24]
100e0fc5c:     	subs	x8, x8, #0x1
100e0fc60:     	str	x8, [x24]
100e0fc64:     	b.eq	0x100e0fd44 <_impl_backend$services$story_asset_local_extraction_route_service$$$function__4__parse_chunks+0x404>
100e0fc68:     	cbz	x22, 0x100e0fd58 <_impl_backend$services$story_asset_local_extraction_route_service$$$function__4__parse_chunks+0x418>
100e0fc6c:     	mov	w8, #0x28               ; =40
100e0fc70:     	str	w8, [x23, #0x28]
100e0fc74:     	mov	x0, x21
100e0fc78:     	mov	x1, x20
100e0fc7c:     	mov	x2, x22
100e0fc80:     	bl	0x10256a528 <_CALL_FUNCTION_WITH_SINGLE_ARG>
100e0fc84:     	ldr	x8, [x20]
100e0fc88:     	subs	x8, x8, #0x1
100e0fc8c:     	str	x8, [x20]
100e0fc90:     	b.eq	0x100e0fd94 <_impl_backend$services$story_asset_local_extraction_route_service$$$function__4__parse_chunks+0x454>
100e0fc94:     	ldr	x8, [x22]
100e0fc98:     	subs	x8, x8, #0x1
100e0fc9c:     	str	x8, [x22]
100e0fca0:     	b.eq	0x100e0fdbc <_impl_backend$services$story_asset_local_extraction_route_service$$$function__4__parse_chunks+0x47c>
100e0fca4:     	cbz	x0, 0x100e0fdd8 <_impl_backend$services$story_asset_local_extraction_route_service$$$function__4__parse_chunks+0x498>
100e0fca8:     	adrp	x1, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100e0fcac:     	ldr	x1, [x1, #0x98]
100e0fcb0:     	str	x0, [sp, #0xa0]
100e0fcb4:     	bl	0x102592cc4 <dyld_stub_binder+0x102592cc4>
100e0fcb8:     	cbz	w0, 0x100e0fdf8 <_impl_backend$services$story_asset_local_extraction_route_service$$$function__4__parse_chunks+0x4b8>
100e0fcbc:     	str	x26, [sp, #0xb0]
100e0fcc0:     	cmn	w0, #0x1
100e0fcc4:     	b.ne	0x100e0fe70 <_impl_backend$services$story_asset_local_extraction_route_service$$$function__4__parse_chunks+0x530>
100e0fcc8:     	mov	x12, #0x0               ; =0
100e0fccc:     	mov	x13, #0x0               ; =0
100e0fcd0:     	mov	x14, #0x0               ; =0
100e0fcd4:     	mov	x28, #0x0               ; =0
100e0fcd8:     	mov	x10, #0x0               ; =0
100e0fcdc:     	mov	x11, #0x0               ; =0
100e0fce0:     	mov	x27, #0x0               ; =0
100e0fce4:     	ldr	q0, [x21, #0x60]
100e0fce8:     	stur	q0, [x29, #-0xc0]
100e0fcec:     	ldr	x8, [x21, #0x70]
100e0fcf0:     	stur	x8, [x29, #-0xb0]
100e0fcf4:     	stp	xzr, xzr, [x21, #0x68]
100e0fcf8:     	str	xzr, [x21, #0x60]
100e0fcfc:     	mov	w1, #0x2d               ; =45
100e0fd00:     	ldr	x9, [sp, #0xa0]
100e0fd04:     	b	0x100e10900 <_impl_backend$services$story_asset_local_extraction_route_service$$$function__4__parse_chunks+0xfc0>
100e0fd08:     	ldr	x8, [x20, #0x8]
100e0fd0c:     	ldr	x8, [x8, #0x30]
100e0fd10:     	mov	x0, x20
100e0fd14:     	blr	x8
100e0fd18:     	str	x22, [sp, #0xb8]
100e0fd1c:     	cbnz	x22, 0x100e0fbf8 <_impl_backend$services$story_asset_local_extraction_route_service$$$function__4__parse_chunks+0x2b8>
100e0fd20:     	str	xzr, [sp, #0xb8]
100e0fd24:     	ldr	q0, [x21, #0x60]
100e0fd28:     	stur	q0, [x29, #-0xc0]
100e0fd2c:     	ldr	x8, [x21, #0x70]
100e0fd30:     	stur	x8, [x29, #-0xb0]
100e0fd34:     	stp	xzr, xzr, [x21, #0x68]
100e0fd38:     	str	xzr, [x21, #0x60]
100e0fd3c:     	mov	w1, #0x24               ; =36
100e0fd40:     	b	0x100e101f8 <_impl_backend$services$story_asset_local_extraction_route_service$$$function__4__parse_chunks+0x8b8>
100e0fd44:     	ldr	x8, [x24, #0x8]
100e0fd48:     	ldr	x8, [x8, #0x30]
100e0fd4c:     	mov	x0, x24
100e0fd50:     	blr	x8
100e0fd54:     	cbnz	x22, 0x100e0fc6c <_impl_backend$services$story_asset_local_extraction_route_service$$$function__4__parse_chunks+0x32c>
100e0fd58:     	ldr	q0, [x21, #0x60]
100e0fd5c:     	stur	q0, [x29, #-0xc0]
100e0fd60:     	ldr	x8, [x21, #0x70]
100e0fd64:     	stur	x8, [x29, #-0xb0]
100e0fd68:     	stp	xzr, xzr, [x21, #0x68]
100e0fd6c:     	str	xzr, [x21, #0x60]
100e0fd70:     	ldr	x8, [x20]
100e0fd74:     	subs	x8, x8, #0x1
100e0fd78:     	str	x8, [x20]
100e0fd7c:     	b.ne	0x100e0fdf0 <_impl_backend$services$story_asset_local_extraction_route_service$$$function__4__parse_chunks+0x4b0>
100e0fd80:     	ldr	x8, [x20, #0x8]
100e0fd84:     	ldr	x8, [x8, #0x30]
100e0fd88:     	mov	x0, x20
100e0fd8c:     	blr	x8
100e0fd90:     	b	0x100e0fdf0 <_impl_backend$services$story_asset_local_extraction_route_service$$$function__4__parse_chunks+0x4b0>
100e0fd94:     	ldr	x8, [x20, #0x8]
100e0fd98:     	ldr	x8, [x8, #0x30]
100e0fd9c:     	mov	x24, x0
100e0fda0:     	mov	x0, x20
100e0fda4:     	blr	x8
100e0fda8:     	mov	x0, x24
100e0fdac:     	ldr	x8, [x22]
100e0fdb0:     	subs	x8, x8, #0x1
100e0fdb4:     	str	x8, [x22]
100e0fdb8:     	b.ne	0x100e0fca4 <_impl_backend$services$story_asset_local_extraction_route_service$$$function__4__parse_chunks+0x364>
100e0fdbc:     	ldr	x8, [x22, #0x8]
100e0fdc0:     	ldr	x8, [x8, #0x30]
100e0fdc4:     	mov	x20, x0
100e0fdc8:     	mov	x0, x22
100e0fdcc:     	blr	x8
100e0fdd0:     	mov	x0, x20
100e0fdd4:     	cbnz	x20, 0x100e0fca8 <_impl_backend$services$story_asset_local_extraction_route_service$$$function__4__parse_chunks+0x368>
100e0fdd8:     	ldr	q0, [x21, #0x60]
100e0fddc:     	stur	q0, [x29, #-0xc0]
100e0fde0:     	ldr	x8, [x21, #0x70]
100e0fde4:     	stur	x8, [x29, #-0xb0]
100e0fde8:     	stp	xzr, xzr, [x21, #0x68]
100e0fdec:     	str	xzr, [x21, #0x60]
100e0fdf0:     	mov	w1, #0x28               ; =40
100e0fdf4:     	b	0x100e101f8 <_impl_backend$services$story_asset_local_extraction_route_service$$$function__4__parse_chunks+0x8b8>
100e0fdf8:     	mov	x0, x21
100e0fdfc:     	mov	w1, #0x2                ; =2
100e0fe00:     	bl	0x102416350 <_MAKE_TUPLE_EMPTY>
100e0fe04:     	mov	x25, x0
100e0fe08:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100e0fe0c:     	ldr	x8, [x8, #0x388]
100e0fe10:     	ldr	x9, [x8]
100e0fe14:     	add	x9, x9, #0x1
100e0fe18:     	str	x9, [x8]
100e0fe1c:     	str	x8, [x0, #0x18]
100e0fe20:     	mov	w8, #0x2e               ; =46
100e0fe24:     	str	w8, [x23, #0x28]
100e0fe28:     	adrp	x8, 0x102622000 <__MergedGlobals.111+0x168>
100e0fe2c:     	add	x8, x8, #0x5b8
100e0fe30:     	ldr	x2, [x8]
100e0fe34:     	ldr	x8, [x8, #0x18]
100e0fe38:     	add	x3, x8, #0x18
100e0fe3c:     	mov	x0, x21
100e0fe40:     	mov	x1, x26
100e0fe44:     	bl	0x102575604 <_CALL_METHOD_WITH_ARGS2>
100e0fe48:     	cbz	x0, 0x100e0ff64 <_impl_backend$services$story_asset_local_extraction_route_service$$$function__4__parse_chunks+0x624>
100e0fe4c:     	mov	x22, #0x0               ; =0
100e0fe50:     	mov	x24, #0x0               ; =0
100e0fe54:     	mov	x28, #0x0               ; =0
100e0fe58:     	mov	x23, #0x0               ; =0
100e0fe5c:     	str	xzr, [sp, #0x98]
100e0fe60:     	mov	x20, #0x0               ; =0
100e0fe64:     	mov	x27, #0x0               ; =0
100e0fe68:     	str	x0, [x25, #0x20]
100e0fe6c:     	b	0x100e1051c <_impl_backend$services$story_asset_local_extraction_route_service$$$function__4__parse_chunks+0xbdc>
100e0fe70:     	adrp	x26, 0x1025d0000 <_Nuitka_Loader_Type+0x30>
100e0fe74:     	add	x26, x26, #0xf78
100e0fe78:     	ldr	x2, [x26, #0x160]
100e0fe7c:     	mov	x0, x21
100e0fe80:     	ldr	x1, [sp, #0xa0]
100e0fe84:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
100e0fe88:     	cbz	x0, 0x100e0ffc8 <_impl_backend$services$story_asset_local_extraction_route_service$$$function__4__parse_chunks+0x688>
100e0fe8c:     	mov	x20, x0
100e0fe90:     	mov	w8, #0x2f               ; =47
100e0fe94:     	str	w8, [x23, #0x28]
100e0fe98:     	adrp	x8, 0x102622000 <__MergedGlobals.111+0x168>
100e0fe9c:     	ldr	x2, [x8, #0x5d8]
100e0fea0:     	mov	x0, x21
100e0fea4:     	mov	x1, x20
100e0fea8:     	bl	0x10257083c <_CALL_FUNCTION_WITH_POS_ARGS1>
100e0feac:     	mov	x27, x0
100e0feb0:     	ldr	x8, [x20]
100e0feb4:     	subs	x8, x8, #0x1
100e0feb8:     	str	x8, [x20]
100e0febc:     	b.ne	0x100e0fed0 <_impl_backend$services$story_asset_local_extraction_route_service$$$function__4__parse_chunks+0x590>
100e0fec0:     	ldr	x8, [x20, #0x8]
100e0fec4:     	ldr	x8, [x8, #0x30]
100e0fec8:     	mov	x0, x20
100e0fecc:     	blr	x8
100e0fed0:     	cbz	x27, 0x100e0ffe8 <_impl_backend$services$story_asset_local_extraction_route_service$$$function__4__parse_chunks+0x6a8>
100e0fed4:     	adrp	x1, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100e0fed8:     	ldr	x1, [x1, #0x230]
100e0fedc:     	mov	x0, x27
100e0fee0:     	bl	0x102592cc4 <dyld_stub_binder+0x102592cc4>
100e0fee4:     	cmn	w0, #0x1
100e0fee8:     	b.eq	0x100e0ff28 <_impl_backend$services$story_asset_local_extraction_route_service$$$function__4__parse_chunks+0x5e8>
100e0feec:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100e0fef0:     	ldr	x8, [x8, #0x3a0]
100e0fef4:     	adrp	x25, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100e0fef8:     	ldr	x25, [x25, #0x380]
100e0fefc:     	cmp	w0, #0x0
100e0ff00:     	csel	x0, x25, x8, eq
100e0ff04:     	bl	0x100e0f880 <_CHECK_IF_TRUE>
100e0ff08:     	cbz	w0, 0x100e10024 <_impl_backend$services$story_asset_local_extraction_route_service$$$function__4__parse_chunks+0x6e4>
100e0ff0c:     	cmn	w0, #0x1
100e0ff10:     	b.eq	0x100e0ff28 <_impl_backend$services$story_asset_local_extraction_route_service$$$function__4__parse_chunks+0x5e8>
100e0ff14:     	mov	x0, x27
100e0ff18:     	bl	0x100e0f880 <_CHECK_IF_TRUE>
100e0ff1c:     	cbz	w0, 0x100e10024 <_impl_backend$services$story_asset_local_extraction_route_service$$$function__4__parse_chunks+0x6e4>
100e0ff20:     	cmn	w0, #0x1
100e0ff24:     	b.ne	0x100e100f4 <_impl_backend$services$story_asset_local_extraction_route_service$$$function__4__parse_chunks+0x7b4>
100e0ff28:     	mov	x12, #0x0               ; =0
100e0ff2c:     	mov	x13, #0x0               ; =0
100e0ff30:     	mov	x14, #0x0               ; =0
100e0ff34:     	mov	x28, #0x0               ; =0
100e0ff38:     	mov	x10, #0x0               ; =0
100e0ff3c:     	mov	x11, #0x0               ; =0
100e0ff40:     	ldr	q0, [x21, #0x60]
100e0ff44:     	stur	q0, [x29, #-0xc0]
100e0ff48:     	ldr	x8, [x21, #0x70]
100e0ff4c:     	stur	x8, [x29, #-0xb0]
100e0ff50:     	stp	xzr, xzr, [x21, #0x68]
100e0ff54:     	str	xzr, [x21, #0x60]
100e0ff58:     	mov	w1, #0x30               ; =48
100e0ff5c:     	ldr	x9, [sp, #0xa0]
100e0ff60:     	b	0x100e10900 <_impl_backend$services$story_asset_local_extraction_route_service$$$function__4__parse_chunks+0xfc0>
100e0ff64:     	str	x26, [sp, #0xb0]
100e0ff68:     	ldr	q0, [x21, #0x60]
100e0ff6c:     	stur	q0, [x29, #-0xc0]
100e0ff70:     	ldr	x8, [x21, #0x70]
100e0ff74:     	stur	x8, [x29, #-0xb0]
100e0ff78:     	stp	xzr, xzr, [x21, #0x68]
100e0ff7c:     	str	xzr, [x21, #0x60]
100e0ff80:     	ldr	x8, [x25]
100e0ff84:     	subs	x8, x8, #0x1
100e0ff88:     	str	x8, [x25]
100e0ff8c:     	b.ne	0x100e0ffa0 <_impl_backend$services$story_asset_local_extraction_route_service$$$function__4__parse_chunks+0x660>
100e0ff90:     	ldr	x8, [x25, #0x8]
100e0ff94:     	ldr	x8, [x8, #0x30]
100e0ff98:     	mov	x0, x25
100e0ff9c:     	blr	x8
100e0ffa0:     	mov	x12, #0x0               ; =0
100e0ffa4:     	mov	x13, #0x0               ; =0
100e0ffa8:     	mov	x14, #0x0               ; =0
100e0ffac:     	mov	x28, #0x0               ; =0
100e0ffb0:     	mov	x10, #0x0               ; =0
100e0ffb4:     	mov	x11, #0x0               ; =0
100e0ffb8:     	mov	x27, #0x0               ; =0
100e0ffbc:     	mov	w1, #0x2e               ; =46
100e0ffc0:     	ldr	x9, [sp, #0xa0]
100e0ffc4:     	b	0x100e10900 <_impl_backend$services$story_asset_local_extraction_route_service$$$function__4__parse_chunks+0xfc0>
100e0ffc8:     	mov	x12, #0x0               ; =0
100e0ffcc:     	mov	x13, #0x0               ; =0
100e0ffd0:     	mov	x14, #0x0               ; =0
100e0ffd4:     	mov	x28, #0x0               ; =0
100e0ffd8:     	mov	x10, #0x0               ; =0
100e0ffdc:     	mov	x11, #0x0               ; =0
100e0ffe0:     	mov	x27, #0x0               ; =0
100e0ffe4:     	b	0x100e10000 <_impl_backend$services$story_asset_local_extraction_route_service$$$function__4__parse_chunks+0x6c0>
100e0ffe8:     	mov	x12, #0x0               ; =0
100e0ffec:     	mov	x13, #0x0               ; =0
100e0fff0:     	mov	x14, #0x0               ; =0
100e0fff4:     	mov	x28, #0x0               ; =0
100e0fff8:     	mov	x10, #0x0               ; =0
100e0fffc:     	mov	x11, #0x0               ; =0
100e10000:     	ldr	q0, [x21, #0x60]
100e10004:     	stur	q0, [x29, #-0xc0]
100e10008:     	ldr	x8, [x21, #0x70]
100e1000c:     	stur	x8, [x29, #-0xb0]
100e10010:     	stp	xzr, xzr, [x21, #0x68]
100e10014:     	str	xzr, [x21, #0x60]
100e10018:     	mov	w1, #0x2f               ; =47
100e1001c:     	ldr	x9, [sp, #0xa0]
100e10020:     	b	0x100e10900 <_impl_backend$services$story_asset_local_extraction_route_service$$$function__4__parse_chunks+0xfc0>
100e10024:     	mov	x0, x21
100e10028:     	mov	w1, #0x2                ; =2
100e1002c:     	bl	0x102416350 <_MAKE_TUPLE_EMPTY>
100e10030:     	mov	x25, x0
100e10034:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100e10038:     	ldr	x8, [x8, #0x388]
100e1003c:     	ldr	x9, [x8]
100e10040:     	add	x9, x9, #0x1
100e10044:     	str	x9, [x8]
100e10048:     	str	x8, [x0, #0x18]
100e1004c:     	mov	w8, #0x31               ; =49
100e10050:     	str	w8, [x23, #0x28]
100e10054:     	adrp	x8, 0x102622000 <__MergedGlobals.111+0x168>
100e10058:     	add	x8, x8, #0x5b8
100e1005c:     	ldr	x2, [x8]
100e10060:     	ldr	x8, [x8, #0x28]
100e10064:     	add	x3, x8, #0x18
100e10068:     	mov	x0, x21
100e1006c:     	ldr	x26, [sp, #0xb0]
100e10070:     	mov	x1, x26
100e10074:     	bl	0x102575604 <_CALL_METHOD_WITH_ARGS2>
100e10078:     	cbz	x0, 0x100e10098 <_impl_backend$services$story_asset_local_extraction_route_service$$$function__4__parse_chunks+0x758>
100e1007c:     	mov	x22, #0x0               ; =0
100e10080:     	mov	x24, #0x0               ; =0
100e10084:     	mov	x28, #0x0               ; =0
100e10088:     	mov	x23, #0x0               ; =0
100e1008c:     	str	xzr, [sp, #0x98]
100e10090:     	mov	x20, #0x0               ; =0
100e10094:     	b	0x100e0fe68 <_impl_backend$services$story_asset_local_extraction_route_service$$$function__4__parse_chunks+0x528>
100e10098:     	ldr	q0, [x21, #0x60]
100e1009c:     	stur	q0, [x29, #-0xc0]
100e100a0:     	ldr	x8, [x21, #0x70]
100e100a4:     	stur	x8, [x29, #-0xb0]
100e100a8:     	stp	xzr, xzr, [x21, #0x68]
100e100ac:     	str	xzr, [x21, #0x60]
100e100b0:     	ldr	x8, [x25]
100e100b4:     	subs	x8, x8, #0x1
100e100b8:     	str	x8, [x25]
100e100bc:     	b.ne	0x100e100d0 <_impl_backend$services$story_asset_local_extraction_route_service$$$function__4__parse_chunks+0x790>
100e100c0:     	ldr	x8, [x25, #0x8]
100e100c4:     	ldr	x8, [x8, #0x30]
100e100c8:     	mov	x0, x25
100e100cc:     	blr	x8
100e100d0:     	mov	x12, #0x0               ; =0
100e100d4:     	mov	x13, #0x0               ; =0
100e100d8:     	mov	x14, #0x0               ; =0
100e100dc:     	mov	x28, #0x0               ; =0
100e100e0:     	mov	x10, #0x0               ; =0
100e100e4:     	mov	x11, #0x0               ; =0
100e100e8:     	mov	w1, #0x31               ; =49
100e100ec:     	ldr	x9, [sp, #0xa0]
100e100f0:     	b	0x100e10900 <_impl_backend$services$story_asset_local_extraction_route_service$$$function__4__parse_chunks+0xfc0>
100e100f4:     	mov	x0, x21
100e100f8:     	mov	x1, x27
100e100fc:     	bl	0x10256fa2c <_BUILTIN_LEN>
100e10100:     	cbz	x0, 0x100e10154 <_impl_backend$services$story_asset_local_extraction_route_service$$$function__4__parse_chunks+0x814>
100e10104:     	mov	x20, x0
100e10108:     	bl	0x100e12c78 <_module_var_accessor_backend$services$story_asset_local_extraction_route_service$STORY_ASSET_LOCAL_MAX_CHUNKS>
100e1010c:     	cbz	x0, 0x100e11a18 <_impl_backend$services$story_asset_local_extraction_route_service$$$function__4__parse_chunks+0x20d8>
100e10110:     	mov	x1, x0
100e10114:     	mov	x0, x20
100e10118:     	bl	0x1025885b0 <_RICH_COMPARE_GT_NBOOL_LONG_OBJECT>
100e1011c:     	ldr	x8, [x20]
100e10120:     	subs	x8, x8, #0x1
100e10124:     	str	x8, [x20]
100e10128:     	b.ne	0x100e10144 <_impl_backend$services$story_asset_local_extraction_route_service$$$function__4__parse_chunks+0x804>
100e1012c:     	ldr	x8, [x20, #0x8]
100e10130:     	ldr	x8, [x8, #0x30]
100e10134:     	mov	x22, x0
100e10138:     	mov	x0, x20
100e1013c:     	blr	x8
100e10140:     	mov	x0, x22
100e10144:     	cmp	w0, #0x1
100e10148:     	b.eq	0x100e10da0 <_impl_backend$services$story_asset_local_extraction_route_service$$$function__4__parse_chunks+0x1460>
100e1014c:     	cmn	w0, #0x1
100e10150:     	b.ne	0x100e10ef0 <_impl_backend$services$story_asset_local_extraction_route_service$$$function__4__parse_chunks+0x15b0>
100e10154:     	mov	x12, #0x0               ; =0
100e10158:     	mov	x13, #0x0               ; =0
100e1015c:     	mov	x14, #0x0               ; =0
100e10160:     	mov	x28, #0x0               ; =0
100e10164:     	mov	x10, #0x0               ; =0
100e10168:     	mov	x11, #0x0               ; =0
100e1016c:     	ldr	q0, [x21, #0x60]
100e10170:     	stur	q0, [x29, #-0xc0]
100e10174:     	ldr	x8, [x21, #0x70]
100e10178:     	stur	x8, [x29, #-0xb0]
100e1017c:     	stp	xzr, xzr, [x21, #0x68]
100e10180:     	str	xzr, [x21, #0x60]
100e10184:     	mov	w1, #0x32               ; =50
100e10188:     	ldr	x9, [sp, #0xa0]
100e1018c:     	b	0x100e10900 <_impl_backend$services$story_asset_local_extraction_route_service$$$function__4__parse_chunks+0xfc0>
100e10190:     	adrp	x8, 0x102622000 <__MergedGlobals.111+0x168>
100e10194:     	ldr	x2, [x8, #0x590]
100e10198:     	sub	x1, x29, #0xc0
100e1019c:     	mov	x0, x21
100e101a0:     	bl	0x10256ea78 <_RAISE_CURRENT_EXCEPTION_NAME_ERROR>
100e101a4:     	b	0x100e0fdf0 <_impl_backend$services$story_asset_local_extraction_route_service$$$function__4__parse_chunks+0x4b0>
100e101a8:     	sub	x3, x29, #0x80
100e101ac:     	mov	x0, x22
100e101b0:     	mov	x1, x24
100e101b4:     	bl	0x10256bc04 <_Nuitka_PyDictLookup>
100e101b8:     	ldur	x8, [x29, #-0x80]
100e101bc:     	cbnz	x8, 0x100e0fbb8 <_impl_backend$services$story_asset_local_extraction_route_service$$$function__4__parse_chunks+0x278>
100e101c0:     	ldr	x2, [x25, #0x588]
100e101c4:     	sub	x1, x29, #0xc0
100e101c8:     	mov	x0, x21
100e101cc:     	bl	0x10256ea78 <_RAISE_CURRENT_EXCEPTION_NAME_ERROR>
100e101d0:     	ldr	x8, [x20]
100e101d4:     	subs	x8, x8, #0x1
100e101d8:     	str	x8, [x20]
100e101dc:     	b.ne	0x100e101f0 <_impl_backend$services$story_asset_local_extraction_route_service$$$function__4__parse_chunks+0x8b0>
100e101e0:     	ldr	x8, [x20, #0x8]
100e101e4:     	ldr	x8, [x8, #0x30]
100e101e8:     	mov	x0, x20
100e101ec:     	blr	x8
100e101f0:     	str	xzr, [sp, #0xb8]
100e101f4:     	mov	w1, #0x26               ; =38
100e101f8:     	ldur	q0, [x29, #-0xc0]
100e101fc:     	stur	q0, [x29, #-0x80]
100e10200:     	ldur	x8, [x29, #-0xb0]
100e10204:     	stur	x8, [x29, #-0x70]
100e10208:     	stp	xzr, xzr, [x29, #-0xb8]
100e1020c:     	stur	xzr, [x29, #-0xc0]
100e10210:     	ldr	x27, [x21, #0x140]
100e10214:     	cbz	x27, 0x100e10224 <_impl_backend$services$story_asset_local_extraction_route_service$$$function__4__parse_chunks+0x8e4>
100e10218:     	ldr	x8, [x27]
100e1021c:     	add	x8, x8, #0x1
100e10220:     	str	x8, [x27]
100e10224:     	ldur	x20, [x29, #-0x70]
100e10228:     	mov	x0, x23
100e1022c:     	bl	0x102443930 <_MAKE_TRACEBACK>
100e10230:     	cbz	x20, 0x100e10244 <_impl_backend$services$story_asset_local_extraction_route_service$$$function__4__parse_chunks+0x904>
100e10234:     	str	x20, [x0, #0x10]
100e10238:     	ldr	x8, [x20]
100e1023c:     	add	x8, x8, #0x1
100e10240:     	str	x8, [x20]
100e10244:     	ldur	x8, [x29, #-0x70]
100e10248:     	cbz	x8, 0x100e10274 <_impl_backend$services$story_asset_local_extraction_route_service$$$function__4__parse_chunks+0x934>
100e1024c:     	ldr	x9, [x8]
100e10250:     	subs	x9, x9, #0x1
100e10254:     	str	x9, [x8]
100e10258:     	b.ne	0x100e10274 <_impl_backend$services$story_asset_local_extraction_route_service$$$function__4__parse_chunks+0x934>
100e1025c:     	ldr	x9, [x8, #0x8]
100e10260:     	ldr	x9, [x9, #0x30]
100e10264:     	mov	x20, x0
100e10268:     	mov	x0, x8
100e1026c:     	blr	x9
100e10270:     	mov	x0, x20
100e10274:     	stur	x0, [x29, #-0x70]
100e10278:     	sub	x1, x29, #0x80
100e1027c:     	mov	x0, x21
100e10280:     	bl	0x100e12a14 <_PUBLISH_CURRENT_EXCEPTION>
100e10284:     	ldr	x8, [x21, #0x140]
100e10288:     	ldr	x22, [x8, #0x8]
100e1028c:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100e10290:     	ldr	x8, [x8, #0x1d0]
100e10294:     	ldr	x24, [x8]
100e10298:     	mov	x0, x21
100e1029c:     	mov	w1, #0x2                ; =2
100e102a0:     	bl	0x102416350 <_MAKE_TUPLE_EMPTY>
100e102a4:     	mov	x20, x0
100e102a8:     	ldr	x8, [x24]
100e102ac:     	add	x8, x8, #0x1
100e102b0:     	str	x8, [x24]
100e102b4:     	str	x24, [x0, #0x18]
100e102b8:     	bl	0x100e128f0 <_module_var_accessor_backend$services$story_asset_local_extraction_route_service$json>
100e102bc:     	cbz	x0, 0x100e10d74 <_impl_backend$services$story_asset_local_extraction_route_service$$$function__4__parse_chunks+0x1434>
100e102c0:     	mov	x1, x0
100e102c4:     	adrp	x8, 0x102622000 <__MergedGlobals.111+0x168>
100e102c8:     	ldr	x2, [x8, #0x5b0]
100e102cc:     	mov	x0, x21
100e102d0:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
100e102d4:     	cbz	x0, 0x100e10330 <_impl_backend$services$story_asset_local_extraction_route_service$$$function__4__parse_chunks+0x9f0>
100e102d8:     	str	x0, [x20, #0x20]
100e102dc:     	mov	x0, x21
100e102e0:     	mov	x1, x22
100e102e4:     	mov	x2, x20
100e102e8:     	bl	0x100e12b54 <_EXCEPTION_MATCH_BOOL>
100e102ec:     	mov	x22, x0
100e102f0:     	ldr	x8, [x20]
100e102f4:     	subs	x8, x8, #0x1
100e102f8:     	str	x8, [x20]
100e102fc:     	b.eq	0x100e10374 <_impl_backend$services$story_asset_local_extraction_route_service$$$function__4__parse_chunks+0xa34>
100e10300:     	cbz	w22, 0x100e10388 <_impl_backend$services$story_asset_local_extraction_route_service$$$function__4__parse_chunks+0xa48>
100e10304:     	cmn	w22, #0x1
100e10308:     	b.ne	0x100e10484 <_impl_backend$services$story_asset_local_extraction_route_service$$$function__4__parse_chunks+0xb44>
100e1030c:     	str	x26, [sp, #0xb0]
100e10310:     	ldr	q0, [x21, #0x60]
100e10314:     	stur	q0, [x29, #-0xc0]
100e10318:     	ldr	x8, [x21, #0x70]
100e1031c:     	stur	x8, [x29, #-0xb0]
100e10320:     	stp	xzr, xzr, [x21, #0x68]
100e10324:     	str	xzr, [x21, #0x60]
100e10328:     	mov	w1, #0x29               ; =41
100e1032c:     	b	0x100e10888 <_impl_backend$services$story_asset_local_extraction_route_service$$$function__4__parse_chunks+0xf48>
100e10330:     	ldr	q0, [x21, #0x60]
100e10334:     	stur	q0, [x29, #-0xc0]
100e10338:     	ldr	x8, [x21, #0x70]
100e1033c:     	stur	x8, [x29, #-0xb0]
100e10340:     	stp	xzr, xzr, [x21, #0x68]
100e10344:     	str	xzr, [x21, #0x60]
100e10348:     	str	x26, [sp, #0xb0]
100e1034c:     	ldr	x8, [x20]
100e10350:     	subs	x8, x8, #0x1
100e10354:     	str	x8, [x20]
100e10358:     	b.ne	0x100e1036c <_impl_backend$services$story_asset_local_extraction_route_service$$$function__4__parse_chunks+0xa2c>
100e1035c:     	ldr	x8, [x20, #0x8]
100e10360:     	ldr	x8, [x8, #0x30]
100e10364:     	mov	x0, x20
100e10368:     	blr	x8
100e1036c:     	mov	w1, #0x29               ; =41
100e10370:     	b	0x100e10888 <_impl_backend$services$story_asset_local_extraction_route_service$$$function__4__parse_chunks+0xf48>
100e10374:     	ldr	x8, [x20, #0x8]
100e10378:     	ldr	x8, [x8, #0x30]
100e1037c:     	mov	x0, x20
100e10380:     	blr	x8
100e10384:     	cbnz	w22, 0x100e10304 <_impl_backend$services$story_asset_local_extraction_route_service$$$function__4__parse_chunks+0x9c4>
100e10388:     	ldr	x8, [x21, #0x140]
100e1038c:     	ldr	x1, [x8, #0x8]
100e10390:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100e10394:     	ldr	x8, [x8, #0x1e8]
100e10398:     	ldr	x2, [x8]
100e1039c:     	mov	x0, x21
100e103a0:     	bl	0x100e12b54 <_EXCEPTION_MATCH_BOOL>
100e103a4:     	cbz	w0, 0x100e106e8 <_impl_backend$services$story_asset_local_extraction_route_service$$$function__4__parse_chunks+0xda8>
100e103a8:     	ldr	x20, [x21, #0x140]
100e103ac:     	ldr	x8, [x20]
100e103b0:     	add	x8, x8, #0x1
100e103b4:     	str	x8, [x20]
100e103b8:     	mov	x0, x21
100e103bc:     	mov	w1, #0x2                ; =2
100e103c0:     	bl	0x102416350 <_MAKE_TUPLE_EMPTY>
100e103c4:     	mov	x25, x0
100e103c8:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100e103cc:     	ldr	x8, [x8, #0x388]
100e103d0:     	ldr	x9, [x8]
100e103d4:     	add	x9, x9, #0x1
100e103d8:     	str	x9, [x8]
100e103dc:     	str	x8, [x0, #0x18]
100e103e0:     	adrp	x8, 0x102622000 <__MergedGlobals.111+0x168>
100e103e4:     	ldr	x2, [x8, #0x5b8]
100e103e8:     	mov	x0, x21
100e103ec:     	mov	x1, x26
100e103f0:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
100e103f4:     	cbz	x0, 0x100e10754 <_impl_backend$services$story_asset_local_extraction_route_service$$$function__4__parse_chunks+0xe14>
100e103f8:     	mov	x22, x0
100e103fc:     	mov	x28, x26
100e10400:     	adrp	x8, 0x102622000 <__MergedGlobals.111+0x168>
100e10404:     	ldr	x26, [x8, #0x5c8]
100e10408:     	mov	x0, x20
100e1040c:     	bl	0x10256f3f4 <_BUILTIN_UNICODE1>
100e10410:     	cbz	x0, 0x100e10770 <_impl_backend$services$story_asset_local_extraction_route_service$$$function__4__parse_chunks+0xe30>
100e10414:     	mov	x24, x0
100e10418:     	mov	w8, #0x2c               ; =44
100e1041c:     	str	w8, [x23, #0x28]
100e10420:     	stp	x26, x0, [x29, #-0xa0]
100e10424:     	sub	x2, x29, #0xa0
100e10428:     	mov	x0, x21
100e1042c:     	mov	x1, x22
100e10430:     	bl	0x10256ac34 <_CALL_FUNCTION_WITH_ARGS2>
100e10434:     	mov	x26, x0
100e10438:     	ldr	x8, [x22]
100e1043c:     	subs	x8, x8, #0x1
100e10440:     	str	x8, [x22]
100e10444:     	b.eq	0x100e107c8 <_impl_backend$services$story_asset_local_extraction_route_service$$$function__4__parse_chunks+0xe88>
100e10448:     	ldr	x8, [x24]
100e1044c:     	subs	x8, x8, #0x1
100e10450:     	str	x8, [x24]
100e10454:     	b.eq	0x100e107e8 <_impl_backend$services$story_asset_local_extraction_route_service$$$function__4__parse_chunks+0xea8>
100e10458:     	cbz	x26, 0x100e107fc <_impl_backend$services$story_asset_local_extraction_route_service$$$function__4__parse_chunks+0xebc>
100e1045c:     	str	x26, [x25, #0x20]
100e10460:     	ldr	x8, [x20]
100e10464:     	subs	x8, x8, #0x1
100e10468:     	str	x8, [x20]
100e1046c:     	b.eq	0x100e10d50 <_impl_backend$services$story_asset_local_extraction_route_service$$$function__4__parse_chunks+0x1410>
100e10470:     	mov	x26, x28
100e10474:     	ldr	x0, [x21, #0x140]
100e10478:     	str	x27, [x21, #0x140]
100e1047c:     	cbnz	x0, 0x100e104e4 <_impl_backend$services$story_asset_local_extraction_route_service$$$function__4__parse_chunks+0xba4>
100e10480:     	b	0x100e10500 <_impl_backend$services$story_asset_local_extraction_route_service$$$function__4__parse_chunks+0xbc0>
100e10484:     	mov	x0, x21
100e10488:     	mov	w1, #0x2                ; =2
100e1048c:     	bl	0x102416350 <_MAKE_TUPLE_EMPTY>
100e10490:     	mov	x25, x0
100e10494:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100e10498:     	ldr	x8, [x8, #0x388]
100e1049c:     	ldr	x9, [x8]
100e104a0:     	add	x9, x9, #0x1
100e104a4:     	str	x9, [x8]
100e104a8:     	str	x8, [x0, #0x18]
100e104ac:     	mov	w8, #0x2a               ; =42
100e104b0:     	str	w8, [x23, #0x28]
100e104b4:     	adrp	x8, 0x102622000 <__MergedGlobals.111+0x168>
100e104b8:     	add	x8, x8, #0x5b8
100e104bc:     	ldp	x2, x8, [x8]
100e104c0:     	add	x3, x8, #0x18
100e104c4:     	mov	x0, x21
100e104c8:     	mov	x1, x26
100e104cc:     	bl	0x102575604 <_CALL_METHOD_WITH_ARGS2>
100e104d0:     	cbz	x0, 0x100e10720 <_impl_backend$services$story_asset_local_extraction_route_service$$$function__4__parse_chunks+0xde0>
100e104d4:     	str	x0, [x25, #0x20]
100e104d8:     	ldr	x0, [x21, #0x140]
100e104dc:     	str	x27, [x21, #0x140]
100e104e0:     	cbz	x0, 0x100e10500 <_impl_backend$services$story_asset_local_extraction_route_service$$$function__4__parse_chunks+0xbc0>
100e104e4:     	ldr	x8, [x0]
100e104e8:     	subs	x8, x8, #0x1
100e104ec:     	str	x8, [x0]
100e104f0:     	b.ne	0x100e10500 <_impl_backend$services$story_asset_local_extraction_route_service$$$function__4__parse_chunks+0xbc0>
100e104f4:     	ldr	x8, [x0, #0x8]
100e104f8:     	ldr	x8, [x8, #0x30]
100e104fc:     	blr	x8
100e10500:     	mov	x22, #0x0               ; =0
100e10504:     	mov	x24, #0x0               ; =0
100e10508:     	mov	x28, #0x0               ; =0
100e1050c:     	mov	x23, #0x0               ; =0
100e10510:     	stp	xzr, xzr, [sp, #0x98]
100e10514:     	mov	x20, #0x0               ; =0
100e10518:     	mov	x27, #0x0               ; =0
100e1051c:     	ldr	x8, [x21, #0x38]
100e10520:     	ldr	x9, [x8, #0x8]
100e10524:     	ldp	x21, x9, [x9, #0x28]
100e10528:     	str	x9, [x8, #0x8]
100e1052c:     	mov	w8, #-0x1               ; =-1
100e10530:     	str	w8, [x21, #0x40]
100e10534:     	ldr	x0, [x21, #0x10]
100e10538:     	cbz	x0, 0x100e1055c <_impl_backend$services$story_asset_local_extraction_route_service$$$function__4__parse_chunks+0xc1c>
100e1053c:     	str	xzr, [x21, #0x10]
100e10540:     	ldr	x8, [x0]
100e10544:     	subs	x8, x8, #0x1
100e10548:     	str	x8, [x0]
100e1054c:     	b.ne	0x100e1055c <_impl_backend$services$story_asset_local_extraction_route_service$$$function__4__parse_chunks+0xc1c>
100e10550:     	ldr	x8, [x0, #0x8]
100e10554:     	ldr	x8, [x8, #0x30]
100e10558:     	blr	x8
100e1055c:     	ldr	x8, [x21]
100e10560:     	subs	x8, x8, #0x1
100e10564:     	str	x8, [x21]
100e10568:     	b.ne	0x100e1057c <_impl_backend$services$story_asset_local_extraction_route_service$$$function__4__parse_chunks+0xc3c>
100e1056c:     	ldr	x8, [x21, #0x8]
100e10570:     	ldr	x8, [x8, #0x30]
100e10574:     	mov	x0, x21
100e10578:     	blr	x8
100e1057c:     	str	xzr, [x21, #0x88]
100e10580:     	ldr	x0, [sp, #0xb8]
100e10584:     	cbz	x0, 0x100e105a4 <_impl_backend$services$story_asset_local_extraction_route_service$$$function__4__parse_chunks+0xc64>
100e10588:     	ldr	x8, [x0]
100e1058c:     	subs	x8, x8, #0x1
100e10590:     	str	x8, [x0]
100e10594:     	b.ne	0x100e105a4 <_impl_backend$services$story_asset_local_extraction_route_service$$$function__4__parse_chunks+0xc64>
100e10598:     	ldr	x8, [x0, #0x8]
100e1059c:     	ldr	x8, [x8, #0x30]
100e105a0:     	blr	x8
100e105a4:     	ldr	x0, [sp, #0xa0]
100e105a8:     	cbz	x0, 0x100e105c8 <_impl_backend$services$story_asset_local_extraction_route_service$$$function__4__parse_chunks+0xc88>
100e105ac:     	ldr	x8, [x0]
100e105b0:     	subs	x8, x8, #0x1
100e105b4:     	str	x8, [x0]
100e105b8:     	b.ne	0x100e105c8 <_impl_backend$services$story_asset_local_extraction_route_service$$$function__4__parse_chunks+0xc88>
100e105bc:     	ldr	x8, [x0, #0x8]
100e105c0:     	ldr	x8, [x8, #0x30]
100e105c4:     	blr	x8
100e105c8:     	cbz	x27, 0x100e105ec <_impl_backend$services$story_asset_local_extraction_route_service$$$function__4__parse_chunks+0xcac>
100e105cc:     	ldr	x8, [x27]
100e105d0:     	subs	x8, x8, #0x1
100e105d4:     	str	x8, [x27]
100e105d8:     	b.ne	0x100e105ec <_impl_backend$services$story_asset_local_extraction_route_service$$$function__4__parse_chunks+0xcac>
100e105dc:     	ldr	x8, [x27, #0x8]
100e105e0:     	ldr	x8, [x8, #0x30]
100e105e4:     	mov	x0, x27
100e105e8:     	blr	x8
100e105ec:     	cbz	x20, 0x100e10610 <_impl_backend$services$story_asset_local_extraction_route_service$$$function__4__parse_chunks+0xcd0>
100e105f0:     	ldr	x8, [x20]
100e105f4:     	subs	x8, x8, #0x1
100e105f8:     	str	x8, [x20]
100e105fc:     	b.ne	0x100e10610 <_impl_backend$services$story_asset_local_extraction_route_service$$$function__4__parse_chunks+0xcd0>
100e10600:     	ldr	x8, [x20, #0x8]
100e10604:     	ldr	x8, [x8, #0x30]
100e10608:     	mov	x0, x20
100e1060c:     	blr	x8
100e10610:     	ldr	x0, [sp, #0x98]
100e10614:     	cbz	x0, 0x100e10634 <_impl_backend$services$story_asset_local_extraction_route_service$$$function__4__parse_chunks+0xcf4>
100e10618:     	ldr	x8, [x0]
100e1061c:     	subs	x8, x8, #0x1
100e10620:     	str	x8, [x0]
100e10624:     	b.ne	0x100e10634 <_impl_backend$services$story_asset_local_extraction_route_service$$$function__4__parse_chunks+0xcf4>
100e10628:     	ldr	x8, [x0, #0x8]
100e1062c:     	ldr	x8, [x8, #0x30]
100e10630:     	blr	x8
100e10634:     	cbz	x23, 0x100e10658 <_impl_backend$services$story_asset_local_extraction_route_service$$$function__4__parse_chunks+0xd18>
100e10638:     	ldr	x8, [x23]
100e1063c:     	subs	x8, x8, #0x1
100e10640:     	str	x8, [x23]
100e10644:     	b.ne	0x100e10658 <_impl_backend$services$story_asset_local_extraction_route_service$$$function__4__parse_chunks+0xd18>
100e10648:     	ldr	x8, [x23, #0x8]
100e1064c:     	ldr	x8, [x8, #0x30]
100e10650:     	mov	x0, x23
100e10654:     	blr	x8
100e10658:     	cbz	x28, 0x100e1067c <_impl_backend$services$story_asset_local_extraction_route_service$$$function__4__parse_chunks+0xd3c>
100e1065c:     	ldr	x8, [x28]
100e10660:     	subs	x8, x8, #0x1
100e10664:     	str	x8, [x28]
100e10668:     	b.ne	0x100e1067c <_impl_backend$services$story_asset_local_extraction_route_service$$$function__4__parse_chunks+0xd3c>
100e1066c:     	ldr	x8, [x28, #0x8]
100e10670:     	ldr	x8, [x8, #0x30]
100e10674:     	mov	x0, x28
100e10678:     	blr	x8
100e1067c:     	cbz	x24, 0x100e106a0 <_impl_backend$services$story_asset_local_extraction_route_service$$$function__4__parse_chunks+0xd60>
100e10680:     	ldr	x8, [x24]
100e10684:     	subs	x8, x8, #0x1
100e10688:     	str	x8, [x24]
100e1068c:     	b.ne	0x100e106a0 <_impl_backend$services$story_asset_local_extraction_route_service$$$function__4__parse_chunks+0xd60>
100e10690:     	ldr	x8, [x24, #0x8]
100e10694:     	ldr	x8, [x8, #0x30]
100e10698:     	mov	x0, x24
100e1069c:     	blr	x8
100e106a0:     	cbz	x22, 0x100e106c4 <_impl_backend$services$story_asset_local_extraction_route_service$$$function__4__parse_chunks+0xd84>
100e106a4:     	ldr	x8, [x22]
100e106a8:     	subs	x8, x8, #0x1
100e106ac:     	str	x8, [x22]
100e106b0:     	b.ne	0x100e106c4 <_impl_backend$services$story_asset_local_extraction_route_service$$$function__4__parse_chunks+0xd84>
100e106b4:     	ldr	x8, [x22, #0x8]
100e106b8:     	ldr	x8, [x8, #0x30]
100e106bc:     	mov	x0, x22
100e106c0:     	blr	x8
100e106c4:     	ldr	x8, [x26]
100e106c8:     	subs	x8, x8, #0x1
100e106cc:     	str	x8, [x26]
100e106d0:     	b.ne	0x100e10ca0 <_impl_backend$services$story_asset_local_extraction_route_service$$$function__4__parse_chunks+0x1360>
100e106d4:     	ldr	x8, [x26, #0x8]
100e106d8:     	ldr	x8, [x8, #0x30]
100e106dc:     	mov	x0, x26
100e106e0:     	blr	x8
100e106e4:     	b	0x100e10ca0 <_impl_backend$services$story_asset_local_extraction_route_service$$$function__4__parse_chunks+0x1360>
100e106e8:     	str	x26, [sp, #0xb0]
100e106ec:     	sub	x1, x29, #0xc0
100e106f0:     	mov	x0, x21
100e106f4:     	bl	0x10241475c <_RERAISE_EXCEPTION>
100e106f8:     	tbz	w0, #0x0, 0x100e10f6c <_impl_backend$services$story_asset_local_extraction_route_service$$$function__4__parse_chunks+0x162c>
100e106fc:     	mov	w1, #0x0                ; =0
100e10700:     	ldur	x8, [x29, #-0xb0]
100e10704:     	cbz	x8, 0x100e10888 <_impl_backend$services$story_asset_local_extraction_route_service$$$function__4__parse_chunks+0xf48>
100e10708:     	ldr	x9, [x8, #0x18]
100e1070c:     	cmp	x9, x23
100e10710:     	b.ne	0x100e10888 <_impl_backend$services$story_asset_local_extraction_route_service$$$function__4__parse_chunks+0xf48>
100e10714:     	ldr	w8, [x8, #0x24]
100e10718:     	str	w8, [x23, #0x28]
100e1071c:     	b	0x100e10888 <_impl_backend$services$story_asset_local_extraction_route_service$$$function__4__parse_chunks+0xf48>
100e10720:     	str	x26, [sp, #0xb0]
100e10724:     	ldr	q0, [x21, #0x60]
100e10728:     	stur	q0, [x29, #-0xc0]
100e1072c:     	ldr	x8, [x21, #0x70]
100e10730:     	stur	x8, [x29, #-0xb0]
100e10734:     	stp	xzr, xzr, [x21, #0x68]
100e10738:     	str	xzr, [x21, #0x60]
100e1073c:     	ldr	x8, [x25]
100e10740:     	subs	x8, x8, #0x1
100e10744:     	str	x8, [x25]
100e10748:     	b.eq	0x100e107b0 <_impl_backend$services$story_asset_local_extraction_route_service$$$function__4__parse_chunks+0xe70>
100e1074c:     	mov	w1, #0x2a               ; =42
100e10750:     	b	0x100e10888 <_impl_backend$services$story_asset_local_extraction_route_service$$$function__4__parse_chunks+0xf48>
100e10754:     	ldr	q0, [x21, #0x60]
100e10758:     	stur	q0, [x29, #-0xc0]
100e1075c:     	ldr	x8, [x21, #0x70]
100e10760:     	stur	x8, [x29, #-0xb0]
100e10764:     	stp	xzr, xzr, [x21, #0x68]
100e10768:     	str	xzr, [x21, #0x60]
100e1076c:     	b	0x100e10818 <_impl_backend$services$story_asset_local_extraction_route_service$$$function__4__parse_chunks+0xed8>
100e10770:     	ldr	q0, [x21, #0x60]
100e10774:     	stur	q0, [x29, #-0xc0]
100e10778:     	ldr	x8, [x21, #0x70]
100e1077c:     	stur	x8, [x29, #-0xb0]
100e10780:     	stp	xzr, xzr, [x21, #0x68]
100e10784:     	str	xzr, [x21, #0x60]
100e10788:     	ldr	x8, [x22]
100e1078c:     	subs	x8, x8, #0x1
100e10790:     	str	x8, [x22]
100e10794:     	mov	x26, x28
100e10798:     	b.ne	0x100e10818 <_impl_backend$services$story_asset_local_extraction_route_service$$$function__4__parse_chunks+0xed8>
100e1079c:     	ldr	x8, [x22, #0x8]
100e107a0:     	ldr	x8, [x8, #0x30]
100e107a4:     	mov	x0, x22
100e107a8:     	blr	x8
100e107ac:     	b	0x100e10818 <_impl_backend$services$story_asset_local_extraction_route_service$$$function__4__parse_chunks+0xed8>
100e107b0:     	ldr	x8, [x25, #0x8]
100e107b4:     	ldr	x8, [x8, #0x30]
100e107b8:     	mov	x0, x25
100e107bc:     	blr	x8
100e107c0:     	mov	w1, #0x2a               ; =42
100e107c4:     	b	0x100e10888 <_impl_backend$services$story_asset_local_extraction_route_service$$$function__4__parse_chunks+0xf48>
100e107c8:     	ldr	x8, [x22, #0x8]
100e107cc:     	ldr	x8, [x8, #0x30]
100e107d0:     	mov	x0, x22
100e107d4:     	blr	x8
100e107d8:     	ldr	x8, [x24]
100e107dc:     	subs	x8, x8, #0x1
100e107e0:     	str	x8, [x24]
100e107e4:     	b.ne	0x100e10458 <_impl_backend$services$story_asset_local_extraction_route_service$$$function__4__parse_chunks+0xb18>
100e107e8:     	ldr	x8, [x24, #0x8]
100e107ec:     	ldr	x8, [x8, #0x30]
100e107f0:     	mov	x0, x24
100e107f4:     	blr	x8
100e107f8:     	cbnz	x26, 0x100e1045c <_impl_backend$services$story_asset_local_extraction_route_service$$$function__4__parse_chunks+0xb1c>
100e107fc:     	ldr	q0, [x21, #0x60]
100e10800:     	stur	q0, [x29, #-0xc0]
100e10804:     	ldr	x8, [x21, #0x70]
100e10808:     	stur	x8, [x29, #-0xb0]
100e1080c:     	stp	xzr, xzr, [x21, #0x68]
100e10810:     	str	xzr, [x21, #0x60]
100e10814:     	mov	x26, x28
100e10818:     	ldr	x8, [x25]
100e1081c:     	subs	x8, x8, #0x1
100e10820:     	str	x8, [x25]
100e10824:     	b.ne	0x100e10838 <_impl_backend$services$story_asset_local_extraction_route_service$$$function__4__parse_chunks+0xef8>
100e10828:     	ldr	x8, [x25, #0x8]
100e1082c:     	ldr	x8, [x8, #0x30]
100e10830:     	mov	x0, x25
100e10834:     	blr	x8
100e10838:     	str	x26, [sp, #0xb0]
100e1083c:     	ldur	q0, [x29, #-0xc0]
100e10840:     	stur	q0, [x29, #-0xa0]
100e10844:     	ldur	x8, [x29, #-0xb0]
100e10848:     	stur	x8, [x29, #-0x90]
100e1084c:     	stp	xzr, xzr, [x29, #-0xb8]
100e10850:     	stur	xzr, [x29, #-0xc0]
100e10854:     	ldr	x8, [x20]
100e10858:     	subs	x8, x8, #0x1
100e1085c:     	str	x8, [x20]
100e10860:     	b.ne	0x100e10874 <_impl_backend$services$story_asset_local_extraction_route_service$$$function__4__parse_chunks+0xf34>
100e10864:     	ldr	x8, [x20, #0x8]
100e10868:     	ldr	x8, [x8, #0x30]
100e1086c:     	mov	x0, x20
100e10870:     	blr	x8
100e10874:     	ldur	q0, [x29, #-0xa0]
100e10878:     	stur	q0, [x29, #-0xc0]
100e1087c:     	ldur	x8, [x29, #-0x90]
100e10880:     	stur	x8, [x29, #-0xb0]
100e10884:     	mov	w1, #0x2c               ; =44
100e10888:     	ldur	q0, [x29, #-0xc0]
100e1088c:     	stur	q0, [x29, #-0xe0]
100e10890:     	ldur	x8, [x29, #-0xb0]
100e10894:     	stur	x8, [x29, #-0xd0]
100e10898:     	stp	xzr, xzr, [x29, #-0xb8]
100e1089c:     	stur	xzr, [x29, #-0xc0]
100e108a0:     	ldr	x0, [x21, #0x140]
100e108a4:     	str	x27, [x21, #0x140]
100e108a8:     	cbz	x0, 0x100e108d0 <_impl_backend$services$story_asset_local_extraction_route_service$$$function__4__parse_chunks+0xf90>
100e108ac:     	ldr	x8, [x0]
100e108b0:     	subs	x8, x8, #0x1
100e108b4:     	str	x8, [x0]
100e108b8:     	b.ne	0x100e108d0 <_impl_backend$services$story_asset_local_extraction_route_service$$$function__4__parse_chunks+0xf90>
100e108bc:     	ldr	x8, [x0, #0x8]
100e108c0:     	ldr	x8, [x8, #0x30]
100e108c4:     	mov	x20, x1
100e108c8:     	blr	x8
100e108cc:     	mov	x1, x20
100e108d0:     	mov	x12, #0x0               ; =0
100e108d4:     	mov	x13, #0x0               ; =0
100e108d8:     	mov	x14, #0x0               ; =0
100e108dc:     	mov	x28, #0x0               ; =0
100e108e0:     	mov	x10, #0x0               ; =0
100e108e4:     	mov	x11, #0x0               ; =0
100e108e8:     	mov	x27, #0x0               ; =0
100e108ec:     	mov	x9, #0x0                ; =0
100e108f0:     	ldur	q0, [x29, #-0xe0]
100e108f4:     	stur	q0, [x29, #-0xc0]
100e108f8:     	ldur	x8, [x29, #-0xd0]
100e108fc:     	stur	x8, [x29, #-0xb0]
100e10900:     	stp	x19, x21, [sp, #0xc0]
100e10904:     	ldur	x25, [x29, #-0xb0]
100e10908:     	cbz	x25, 0x100e10958 <_impl_backend$services$story_asset_local_extraction_route_service$$$function__4__parse_chunks+0x1018>
100e1090c:     	ldr	x8, [x25, #0x18]
100e10910:     	cmp	x8, x23
100e10914:     	b.eq	0x100e109cc <_impl_backend$services$story_asset_local_extraction_route_service$$$function__4__parse_chunks+0x108c>
100e10918:     	mov	x0, x23
100e1091c:     	mov	x26, x14
100e10920:     	mov	x21, x13
100e10924:     	mov	x24, x12
100e10928:     	mov	x22, x11
100e1092c:     	mov	x20, x10
100e10930:     	mov	x19, x27
100e10934:     	mov	x27, x9
100e10938:     	bl	0x102443930 <_MAKE_TRACEBACK>
100e1093c:     	str	x25, [x0, #0x10]
100e10940:     	ldr	x8, [x25]
100e10944:     	add	x8, x8, #0x1
100e10948:     	str	x8, [x25]
100e1094c:     	ldur	x8, [x29, #-0xb0]
100e10950:     	cbnz	x8, 0x100e10984 <_impl_backend$services$story_asset_local_extraction_route_service$$$function__4__parse_chunks+0x1044>
100e10954:     	b	0x100e109ac <_impl_backend$services$story_asset_local_extraction_route_service$$$function__4__parse_chunks+0x106c>
100e10958:     	mov	x0, x23
100e1095c:     	mov	x26, x14
100e10960:     	mov	x21, x13
100e10964:     	mov	x24, x12
100e10968:     	mov	x22, x11
100e1096c:     	mov	x20, x10
100e10970:     	mov	x19, x27
100e10974:     	mov	x27, x9
100e10978:     	bl	0x102443930 <_MAKE_TRACEBACK>
100e1097c:     	ldur	x8, [x29, #-0xb0]
100e10980:     	cbz	x8, 0x100e109ac <_impl_backend$services$story_asset_local_extraction_route_service$$$function__4__parse_chunks+0x106c>
100e10984:     	ldr	x9, [x8]
100e10988:     	subs	x9, x9, #0x1
100e1098c:     	str	x9, [x8]
100e10990:     	b.ne	0x100e109ac <_impl_backend$services$story_asset_local_extraction_route_service$$$function__4__parse_chunks+0x106c>
100e10994:     	ldr	x9, [x8, #0x8]
100e10998:     	ldr	x9, [x9, #0x30]
100e1099c:     	mov	x25, x0
100e109a0:     	mov	x0, x8
100e109a4:     	blr	x9
100e109a8:     	mov	x0, x25
100e109ac:     	stur	x0, [x29, #-0xb0]
100e109b0:     	mov	x9, x27
100e109b4:     	mov	x27, x19
100e109b8:     	mov	x10, x20
100e109bc:     	mov	x11, x22
100e109c0:     	mov	x12, x24
100e109c4:     	mov	x13, x21
100e109c8:     	mov	x14, x26
100e109cc:     	mov	x24, x12
100e109d0:     	stp	x13, x12, [sp, #0x50]
100e109d4:     	stp	x13, x14, [sp, #0xa0]
100e109d8:     	stp	x28, x14, [sp, #0x40]
100e109dc:     	mov	x21, x28
100e109e0:     	mov	x20, x10
100e109e4:     	stp	x11, x10, [sp, #0x30]
100e109e8:     	mov	x22, x11
100e109ec:     	mov	x19, x27
100e109f0:     	stp	xzr, x27, [sp, #0x20]
100e109f4:     	mov	x27, x9
100e109f8:     	ldp	x26, x8, [sp, #0xb8]
100e109fc:     	stp	x26, x9, [sp, #0x10]
100e10a00:     	adrp	x1, 0x102599000 <dyld_stub_binder+0x102599000>
100e10a04:     	add	x1, x1, #0xd3d
100e10a08:     	ldr	x25, [sp, #0xb0]
100e10a0c:     	stp	x25, x8, [sp]
100e10a10:     	mov	x0, x23
100e10a14:     	bl	0x102408294 <_Nuitka_Frame_AttachLocals>
100e10a18:     	adrp	x9, 0x102622000 <__MergedGlobals.111+0x168>
100e10a1c:     	ldr	x0, [x9, #0x500]
100e10a20:     	cmp	x23, x0
100e10a24:     	b.ne	0x100e10a4c <_impl_backend$services$story_asset_local_extraction_route_service$$$function__4__parse_chunks+0x110c>
100e10a28:     	ldr	x8, [x0]
100e10a2c:     	subs	x8, x8, #0x1
100e10a30:     	str	x8, [x0]
100e10a34:     	b.ne	0x100e10a48 <_impl_backend$services$story_asset_local_extraction_route_service$$$function__4__parse_chunks+0x1108>
100e10a38:     	ldr	x8, [x0, #0x8]
100e10a3c:     	ldr	x8, [x8, #0x30]
100e10a40:     	blr	x8
100e10a44:     	adrp	x9, 0x102622000 <__MergedGlobals.111+0x168>
100e10a48:     	str	xzr, [x9, #0x500]
100e10a4c:     	ldr	x8, [sp, #0xc8]
100e10a50:     	ldr	x8, [x8, #0x38]
100e10a54:     	ldr	x9, [x8, #0x8]
100e10a58:     	ldp	x23, x9, [x9, #0x28]
100e10a5c:     	str	x9, [x8, #0x8]
100e10a60:     	mov	w8, #-0x1               ; =-1
100e10a64:     	str	w8, [x23, #0x40]
100e10a68:     	ldr	x0, [x23, #0x10]
100e10a6c:     	cbz	x0, 0x100e10a84 <_impl_backend$services$story_asset_local_extraction_route_service$$$function__4__parse_chunks+0x1144>
100e10a70:     	str	xzr, [x23, #0x10]
100e10a74:     	ldr	x8, [x0]
100e10a78:     	subs	x8, x8, #0x1
100e10a7c:     	str	x8, [x0]
100e10a80:     	b.eq	0x100e10d30 <_impl_backend$services$story_asset_local_extraction_route_service$$$function__4__parse_chunks+0x13f0>
100e10a84:     	ldr	x8, [x23]
100e10a88:     	subs	x8, x8, #0x1
100e10a8c:     	str	x8, [x23]
100e10a90:     	b.ne	0x100e10aa4 <_impl_backend$services$story_asset_local_extraction_route_service$$$function__4__parse_chunks+0x1164>
100e10a94:     	ldr	x8, [x23, #0x8]
100e10a98:     	ldr	x8, [x8, #0x30]
100e10a9c:     	mov	x0, x23
100e10aa0:     	blr	x8
100e10aa4:     	str	xzr, [x23, #0x88]
100e10aa8:     	ldur	q0, [x29, #-0xc0]
100e10aac:     	str	q0, [sp, #0xd0]
100e10ab0:     	ldur	x8, [x29, #-0xb0]
100e10ab4:     	str	x8, [sp, #0xe0]
100e10ab8:     	stp	xzr, xzr, [x29, #-0xc0]
100e10abc:     	stur	xzr, [x29, #-0xb0]
100e10ac0:     	cbz	x26, 0x100e10ae4 <_impl_backend$services$story_asset_local_extraction_route_service$$$function__4__parse_chunks+0x11a4>
100e10ac4:     	ldr	x8, [x26]
100e10ac8:     	subs	x8, x8, #0x1
100e10acc:     	str	x8, [x26]
100e10ad0:     	b.ne	0x100e10ae4 <_impl_backend$services$story_asset_local_extraction_route_service$$$function__4__parse_chunks+0x11a4>
100e10ad4:     	ldr	x8, [x26, #0x8]
100e10ad8:     	ldr	x8, [x8, #0x30]
100e10adc:     	mov	x0, x26
100e10ae0:     	blr	x8
100e10ae4:     	cbz	x27, 0x100e10b08 <_impl_backend$services$story_asset_local_extraction_route_service$$$function__4__parse_chunks+0x11c8>
100e10ae8:     	ldr	x8, [x27]
100e10aec:     	subs	x8, x8, #0x1
100e10af0:     	str	x8, [x27]
100e10af4:     	b.ne	0x100e10b08 <_impl_backend$services$story_asset_local_extraction_route_service$$$function__4__parse_chunks+0x11c8>
100e10af8:     	ldr	x8, [x27, #0x8]
100e10afc:     	ldr	x8, [x8, #0x30]
100e10b00:     	mov	x0, x27
100e10b04:     	blr	x8
100e10b08:     	cbz	x19, 0x100e10b2c <_impl_backend$services$story_asset_local_extraction_route_service$$$function__4__parse_chunks+0x11ec>
100e10b0c:     	ldr	x8, [x19]
100e10b10:     	subs	x8, x8, #0x1
100e10b14:     	str	x8, [x19]
100e10b18:     	b.ne	0x100e10b2c <_impl_backend$services$story_asset_local_extraction_route_service$$$function__4__parse_chunks+0x11ec>
100e10b1c:     	ldr	x8, [x19, #0x8]
100e10b20:     	ldr	x8, [x8, #0x30]
100e10b24:     	mov	x0, x19
100e10b28:     	blr	x8
100e10b2c:     	ldr	x19, [sp, #0xc0]
100e10b30:     	cbz	x22, 0x100e10b54 <_impl_backend$services$story_asset_local_extraction_route_service$$$function__4__parse_chunks+0x1214>
100e10b34:     	ldr	x8, [x22]
100e10b38:     	subs	x8, x8, #0x1
100e10b3c:     	str	x8, [x22]
100e10b40:     	b.ne	0x100e10b54 <_impl_backend$services$story_asset_local_extraction_route_service$$$function__4__parse_chunks+0x1214>
100e10b44:     	ldr	x8, [x22, #0x8]
100e10b48:     	ldr	x8, [x8, #0x30]
100e10b4c:     	mov	x0, x22
100e10b50:     	blr	x8
100e10b54:     	cbz	x20, 0x100e10b78 <_impl_backend$services$story_asset_local_extraction_route_service$$$function__4__parse_chunks+0x1238>
100e10b58:     	mov	x0, x20
100e10b5c:     	ldr	x8, [x20]
100e10b60:     	subs	x8, x8, #0x1
100e10b64:     	str	x8, [x20]
100e10b68:     	b.ne	0x100e10b78 <_impl_backend$services$story_asset_local_extraction_route_service$$$function__4__parse_chunks+0x1238>
100e10b6c:     	ldr	x8, [x0, #0x8]
100e10b70:     	ldr	x8, [x8, #0x30]
100e10b74:     	blr	x8
100e10b78:     	cbz	x21, 0x100e10b9c <_impl_backend$services$story_asset_local_extraction_route_service$$$function__4__parse_chunks+0x125c>
100e10b7c:     	ldr	x8, [x21]
100e10b80:     	subs	x8, x8, #0x1
100e10b84:     	str	x8, [x21]
100e10b88:     	b.ne	0x100e10b9c <_impl_backend$services$story_asset_local_extraction_route_service$$$function__4__parse_chunks+0x125c>
100e10b8c:     	ldr	x8, [x21, #0x8]
100e10b90:     	ldr	x8, [x8, #0x30]
100e10b94:     	mov	x0, x21
100e10b98:     	blr	x8
100e10b9c:     	ldr	x0, [sp, #0xa8]
100e10ba0:     	cbz	x0, 0x100e10bc0 <_impl_backend$services$story_asset_local_extraction_route_service$$$function__4__parse_chunks+0x1280>
100e10ba4:     	ldr	x8, [x0]
100e10ba8:     	subs	x8, x8, #0x1
100e10bac:     	str	x8, [x0]
100e10bb0:     	b.ne	0x100e10bc0 <_impl_backend$services$story_asset_local_extraction_route_service$$$function__4__parse_chunks+0x1280>
100e10bb4:     	ldr	x8, [x0, #0x8]
100e10bb8:     	ldr	x8, [x8, #0x30]
100e10bbc:     	blr	x8
100e10bc0:     	ldr	x0, [sp, #0xa0]
100e10bc4:     	cbz	x0, 0x100e10be4 <_impl_backend$services$story_asset_local_extraction_route_service$$$function__4__parse_chunks+0x12a4>
100e10bc8:     	ldr	x8, [x0]
100e10bcc:     	subs	x8, x8, #0x1
100e10bd0:     	str	x8, [x0]
100e10bd4:     	b.ne	0x100e10be4 <_impl_backend$services$story_asset_local_extraction_route_service$$$function__4__parse_chunks+0x12a4>
100e10bd8:     	ldr	x8, [x0, #0x8]
100e10bdc:     	ldr	x8, [x8, #0x30]
100e10be0:     	blr	x8
100e10be4:     	ldr	x21, [sp, #0xc8]
100e10be8:     	cbz	x24, 0x100e10c0c <_impl_backend$services$story_asset_local_extraction_route_service$$$function__4__parse_chunks+0x12cc>
100e10bec:     	ldr	x8, [x24]
100e10bf0:     	subs	x8, x8, #0x1
100e10bf4:     	str	x8, [x24]
100e10bf8:     	b.ne	0x100e10c0c <_impl_backend$services$story_asset_local_extraction_route_service$$$function__4__parse_chunks+0x12cc>
100e10bfc:     	ldr	x8, [x24, #0x8]
100e10c00:     	ldr	x8, [x8, #0x30]
100e10c04:     	mov	x0, x24
100e10c08:     	blr	x8
100e10c0c:     	ldr	q0, [sp, #0xd0]
100e10c10:     	stur	q0, [x29, #-0xc0]
100e10c14:     	ldr	x8, [sp, #0xe0]
100e10c18:     	stur	x8, [x29, #-0xb0]
100e10c1c:     	ldr	x8, [x25]
100e10c20:     	subs	x8, x8, #0x1
100e10c24:     	str	x8, [x25]
100e10c28:     	b.eq	0x100e10cfc <_impl_backend$services$story_asset_local_extraction_route_service$$$function__4__parse_chunks+0x13bc>
100e10c2c:     	ldr	x8, [x19]
100e10c30:     	subs	x8, x8, #0x1
100e10c34:     	str	x8, [x19]
100e10c38:     	b.eq	0x100e10d1c <_impl_backend$services$story_asset_local_extraction_route_service$$$function__4__parse_chunks+0x13dc>
100e10c3c:     	ldur	x8, [x29, #-0xb0]
100e10c40:     	ldp	x0, x20, [x21, #0x60]
100e10c44:     	ldr	x19, [x21, #0x70]
100e10c48:     	ldur	q0, [x29, #-0xc0]
100e10c4c:     	str	q0, [x21, #0x60]
100e10c50:     	str	x8, [x21, #0x70]
100e10c54:     	cbz	x0, 0x100e10c74 <_impl_backend$services$story_asset_local_extraction_route_service$$$function__4__parse_chunks+0x1334>
100e10c58:     	ldr	x8, [x0]
100e10c5c:     	subs	x8, x8, #0x1
100e10c60:     	str	x8, [x0]
100e10c64:     	b.ne	0x100e10c74 <_impl_backend$services$story_asset_local_extraction_route_service$$$function__4__parse_chunks+0x1334>
100e10c68:     	ldr	x8, [x0, #0x8]
100e10c6c:     	ldr	x8, [x8, #0x30]
100e10c70:     	blr	x8
100e10c74:     	cbz	x20, 0x100e10c98 <_impl_backend$services$story_asset_local_extraction_route_service$$$function__4__parse_chunks+0x1358>
100e10c78:     	ldr	x8, [x20]
100e10c7c:     	subs	x8, x8, #0x1
100e10c80:     	str	x8, [x20]
100e10c84:     	b.ne	0x100e10c98 <_impl_backend$services$story_asset_local_extraction_route_service$$$function__4__parse_chunks+0x1358>
100e10c88:     	ldr	x8, [x20, #0x8]
100e10c8c:     	ldr	x8, [x8, #0x30]
100e10c90:     	mov	x0, x20
100e10c94:     	blr	x8
100e10c98:     	mov	x25, #0x0               ; =0
100e10c9c:     	cbz	x19, 0x100e10cc0 <_impl_backend$services$story_asset_local_extraction_route_service$$$function__4__parse_chunks+0x1380>
100e10ca0:     	ldr	x8, [x19]
100e10ca4:     	subs	x8, x8, #0x1
100e10ca8:     	str	x8, [x19]
100e10cac:     	b.ne	0x100e10cc0 <_impl_backend$services$story_asset_local_extraction_route_service$$$function__4__parse_chunks+0x1380>
100e10cb0:     	ldr	x8, [x19, #0x8]
100e10cb4:     	ldr	x8, [x8, #0x30]
100e10cb8:     	mov	x0, x19
100e10cbc:     	blr	x8
100e10cc0:     	ldur	x8, [x29, #-0x60]
100e10cc4:     	adrp	x9, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100e10cc8:     	ldr	x9, [x9, #0x10]
100e10ccc:     	ldr	x9, [x9]
100e10cd0:     	cmp	x9, x8
100e10cd4:     	b.ne	0x100e11984 <_impl_backend$services$story_asset_local_extraction_route_service$$$function__4__parse_chunks+0x2044>
100e10cd8:     	mov	x0, x25
100e10cdc:     	ldp	x29, x30, [sp, #0x1d0]
100e10ce0:     	ldp	x20, x19, [sp, #0x1c0]
100e10ce4:     	ldp	x22, x21, [sp, #0x1b0]
100e10ce8:     	ldp	x24, x23, [sp, #0x1a0]
100e10cec:     	ldp	x26, x25, [sp, #0x190]
100e10cf0:     	ldp	x28, x27, [sp, #0x180]
100e10cf4:     	add	sp, sp, #0x1e0
100e10cf8:     	ret
100e10cfc:     	ldr	x8, [x25, #0x8]
100e10d00:     	ldr	x8, [x8, #0x30]
100e10d04:     	mov	x0, x25
100e10d08:     	blr	x8
100e10d0c:     	ldr	x8, [x19]
100e10d10:     	subs	x8, x8, #0x1
100e10d14:     	str	x8, [x19]
100e10d18:     	b.ne	0x100e10c3c <_impl_backend$services$story_asset_local_extraction_route_service$$$function__4__parse_chunks+0x12fc>
100e10d1c:     	ldr	x8, [x19, #0x8]
100e10d20:     	ldr	x8, [x8, #0x30]
100e10d24:     	mov	x0, x19
100e10d28:     	blr	x8
100e10d2c:     	b	0x100e10c3c <_impl_backend$services$story_asset_local_extraction_route_service$$$function__4__parse_chunks+0x12fc>
100e10d30:     	ldr	x8, [x0, #0x8]
100e10d34:     	ldr	x8, [x8, #0x30]
100e10d38:     	blr	x8
100e10d3c:     	ldr	x8, [x23]
100e10d40:     	subs	x8, x8, #0x1
100e10d44:     	str	x8, [x23]
100e10d48:     	b.ne	0x100e10aa4 <_impl_backend$services$story_asset_local_extraction_route_service$$$function__4__parse_chunks+0x1164>
100e10d4c:     	b	0x100e10a94 <_impl_backend$services$story_asset_local_extraction_route_service$$$function__4__parse_chunks+0x1154>
100e10d50:     	ldr	x8, [x20, #0x8]
100e10d54:     	ldr	x8, [x8, #0x30]
100e10d58:     	mov	x0, x20
100e10d5c:     	blr	x8
100e10d60:     	mov	x26, x28
100e10d64:     	ldr	x0, [x21, #0x140]
100e10d68:     	str	x27, [x21, #0x140]
100e10d6c:     	cbnz	x0, 0x100e104e4 <_impl_backend$services$story_asset_local_extraction_route_service$$$function__4__parse_chunks+0xba4>
100e10d70:     	b	0x100e10500 <_impl_backend$services$story_asset_local_extraction_route_service$$$function__4__parse_chunks+0xbc0>
100e10d74:     	adrp	x8, 0x102622000 <__MergedGlobals.111+0x168>
100e10d78:     	ldr	x2, [x8, #0x590]
100e10d7c:     	sub	x1, x29, #0xc0
100e10d80:     	mov	x0, x21
100e10d84:     	bl	0x10256ea78 <_RAISE_CURRENT_EXCEPTION_NAME_ERROR>
100e10d88:     	str	x26, [sp, #0xb0]
100e10d8c:     	ldr	x8, [x20]
100e10d90:     	subs	x8, x8, #0x1
100e10d94:     	str	x8, [x20]
100e10d98:     	b.ne	0x100e1036c <_impl_backend$services$story_asset_local_extraction_route_service$$$function__4__parse_chunks+0xa2c>
100e10d9c:     	b	0x100e1035c <_impl_backend$services$story_asset_local_extraction_route_service$$$function__4__parse_chunks+0xa1c>
100e10da0:     	str	x27, [sp, #0x90]
100e10da4:     	mov	x0, x21
100e10da8:     	mov	w1, #0x2                ; =2
100e10dac:     	bl	0x102416350 <_MAKE_TUPLE_EMPTY>
100e10db0:     	mov	x25, x0
100e10db4:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100e10db8:     	ldr	x8, [x8, #0x388]
100e10dbc:     	ldr	x9, [x8]
100e10dc0:     	add	x9, x9, #0x1
100e10dc4:     	str	x9, [x8]
100e10dc8:     	str	x8, [x0, #0x18]
100e10dcc:     	adrp	x8, 0x102622000 <__MergedGlobals.111+0x168>
100e10dd0:     	ldr	x2, [x8, #0x5b8]
100e10dd4:     	mov	x0, x21
100e10dd8:     	ldr	x1, [sp, #0xb0]
100e10ddc:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
100e10de0:     	str	x21, [sp, #0xc8]
100e10de4:     	cbz	x0, 0x100e10f7c <_impl_backend$services$story_asset_local_extraction_route_service$$$function__4__parse_chunks+0x163c>
100e10de8:     	mov	x20, x0
100e10dec:     	adrp	x8, 0x102622000 <__MergedGlobals.111+0x168>
100e10df0:     	add	x8, x8, #0x5f0
100e10df4:     	ldp	x27, x24, [x8]
100e10df8:     	mov	x0, x21
100e10dfc:     	mov	w1, #0x3                ; =3
100e10e00:     	bl	0x102416350 <_MAKE_TUPLE_EMPTY>
100e10e04:     	mov	x22, x0
100e10e08:     	ldr	x8, [x24]
100e10e0c:     	add	x8, x8, #0x1
100e10e10:     	str	x8, [x24]
100e10e14:     	str	x24, [x0, #0x18]
100e10e18:     	bl	0x100e12c78 <_module_var_accessor_backend$services$story_asset_local_extraction_route_service$STORY_ASSET_LOCAL_MAX_CHUNKS>
100e10e1c:     	cbz	x0, 0x100e11ff8 <_impl_backend$services$story_asset_local_extraction_route_service$$$function__4__parse_chunks+0x26b8>
100e10e20:     	mov	x1, x0
100e10e24:     	ldr	x2, [x26, #0x48]
100e10e28:     	ldr	x0, [sp, #0xc8]
100e10e2c:     	bl	0x10241882c <_BUILTIN_FORMAT>
100e10e30:     	cbz	x0, 0x100e10fe4 <_impl_backend$services$story_asset_local_extraction_route_service$$$function__4__parse_chunks+0x16a4>
100e10e34:     	str	x0, [x22, #0x20]
100e10e38:     	adrp	x8, 0x102622000 <__MergedGlobals.111+0x168>
100e10e3c:     	ldr	x8, [x8, #0x600]
100e10e40:     	ldr	x9, [x8]
100e10e44:     	add	x9, x9, #0x1
100e10e48:     	str	x9, [x8]
100e10e4c:     	str	x8, [x22, #0x28]
100e10e50:     	ldr	x0, [x26, #0x48]
100e10e54:     	mov	x1, x22
100e10e58:     	bl	0x102592ee0 <dyld_stub_binder+0x102592ee0>
100e10e5c:     	mov	x24, x0
100e10e60:     	ldr	x8, [x22]
100e10e64:     	subs	x8, x8, #0x1
100e10e68:     	str	x8, [x22]
100e10e6c:     	b.ne	0x100e10e80 <_impl_backend$services$story_asset_local_extraction_route_service$$$function__4__parse_chunks+0x1540>
100e10e70:     	ldr	x8, [x22, #0x8]
100e10e74:     	ldr	x8, [x8, #0x30]
100e10e78:     	mov	x0, x22
100e10e7c:     	blr	x8
100e10e80:     	mov	w8, #0x33               ; =51
100e10e84:     	str	w8, [x23, #0x28]
100e10e88:     	stp	x27, x24, [x29, #-0x80]
100e10e8c:     	sub	x2, x29, #0x80
100e10e90:     	ldr	x0, [sp, #0xc8]
100e10e94:     	mov	x1, x20
100e10e98:     	bl	0x10256ac34 <_CALL_FUNCTION_WITH_ARGS2>
100e10e9c:     	mov	x22, x0
100e10ea0:     	ldr	x8, [x20]
100e10ea4:     	subs	x8, x8, #0x1
100e10ea8:     	str	x8, [x20]
100e10eac:     	b.eq	0x100e11048 <_impl_backend$services$story_asset_local_extraction_route_service$$$function__4__parse_chunks+0x1708>
100e10eb0:     	ldr	x8, [x24]
100e10eb4:     	subs	x8, x8, #0x1
100e10eb8:     	str	x8, [x24]
100e10ebc:     	b.eq	0x100e11068 <_impl_backend$services$story_asset_local_extraction_route_service$$$function__4__parse_chunks+0x1728>
100e10ec0:     	cbz	x22, 0x100e1107c <_impl_backend$services$story_asset_local_extraction_route_service$$$function__4__parse_chunks+0x173c>
100e10ec4:     	mov	x24, #0x0               ; =0
100e10ec8:     	mov	x28, #0x0               ; =0
100e10ecc:     	mov	x23, #0x0               ; =0
100e10ed0:     	str	xzr, [sp, #0x98]
100e10ed4:     	mov	x20, #0x0               ; =0
100e10ed8:     	str	x22, [x25, #0x20]
100e10edc:     	mov	x22, #0x0               ; =0
100e10ee0:     	ldr	x26, [sp, #0xb0]
100e10ee4:     	ldr	x27, [sp, #0x90]
100e10ee8:     	ldr	x21, [sp, #0xc8]
100e10eec:     	b	0x100e1051c <_impl_backend$services$story_asset_local_extraction_route_service$$$function__4__parse_chunks+0xbdc>
100e10ef0:     	mov	x0, x21
100e10ef4:     	mov	x1, #0x0                ; =0
100e10ef8:     	bl	0x102411438 <_MAKE_LIST_EMPTY>
100e10efc:     	mov	x20, x0
100e10f00:     	ldr	x9, [x26, #0x10]
100e10f04:     	ldr	x8, [x9]
100e10f08:     	add	x8, x8, #0x1
100e10f0c:     	str	x9, [sp, #0x98]
100e10f10:     	str	x8, [x9]
100e10f14:     	mov	w8, #0x39               ; =57
100e10f18:     	str	w8, [x23, #0x28]
100e10f1c:     	adrp	x1, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100e10f20:     	ldr	x1, [x1, #0xa8]
100e10f24:     	mov	x0, x21
100e10f28:     	mov	x2, x27
100e10f2c:     	bl	0x10256a528 <_CALL_FUNCTION_WITH_SINGLE_ARG>
100e10f30:     	cbnz	x0, 0x100e110d8 <_impl_backend$services$story_asset_local_extraction_route_service$$$function__4__parse_chunks+0x1798>
100e10f34:     	mov	x12, #0x0               ; =0
100e10f38:     	mov	x13, #0x0               ; =0
100e10f3c:     	mov	x14, #0x0               ; =0
100e10f40:     	mov	x28, #0x0               ; =0
100e10f44:     	ldr	q0, [x21, #0x60]
100e10f48:     	stur	q0, [x29, #-0xc0]
100e10f4c:     	ldr	x8, [x21, #0x70]
100e10f50:     	stur	x8, [x29, #-0xb0]
100e10f54:     	stp	xzr, xzr, [x21, #0x68]
100e10f58:     	str	xzr, [x21, #0x60]
100e10f5c:     	mov	w1, #0x39               ; =57
100e10f60:     	ldp	x10, x9, [sp, #0x98]
100e10f64:     	mov	x11, x20
100e10f68:     	b	0x100e10900 <_impl_backend$services$story_asset_local_extraction_route_service$$$function__4__parse_chunks+0xfc0>
100e10f6c:     	mov	w1, #0x23               ; =35
100e10f70:     	ldur	x8, [x29, #-0xb0]
100e10f74:     	cbnz	x8, 0x100e10708 <_impl_backend$services$story_asset_local_extraction_route_service$$$function__4__parse_chunks+0xdc8>
100e10f78:     	b	0x100e10888 <_impl_backend$services$story_asset_local_extraction_route_service$$$function__4__parse_chunks+0xf48>
100e10f7c:     	ldr	q0, [x21, #0x60]
100e10f80:     	stur	q0, [x29, #-0xc0]
100e10f84:     	ldr	x8, [x21, #0x70]
100e10f88:     	stur	x8, [x29, #-0xb0]
100e10f8c:     	stp	xzr, xzr, [x21, #0x68]
100e10f90:     	str	xzr, [x21, #0x60]
100e10f94:     	mov	w20, #0x33              ; =51
100e10f98:     	ldr	x8, [x25]
100e10f9c:     	subs	x8, x8, #0x1
100e10fa0:     	str	x8, [x25]
100e10fa4:     	b.ne	0x100e10fb8 <_impl_backend$services$story_asset_local_extraction_route_service$$$function__4__parse_chunks+0x1678>
100e10fa8:     	ldr	x8, [x25, #0x8]
100e10fac:     	ldr	x8, [x8, #0x30]
100e10fb0:     	mov	x0, x25
100e10fb4:     	blr	x8
100e10fb8:     	mov	x12, #0x0               ; =0
100e10fbc:     	mov	x13, #0x0               ; =0
100e10fc0:     	mov	x14, #0x0               ; =0
100e10fc4:     	mov	x28, #0x0               ; =0
100e10fc8:     	mov	x10, #0x0               ; =0
100e10fcc:     	mov	x11, #0x0               ; =0
100e10fd0:     	ldr	x9, [sp, #0xa0]
100e10fd4:     	ldr	x27, [sp, #0x90]
100e10fd8:     	ldr	x21, [sp, #0xc8]
100e10fdc:     	mov	x1, x20
100e10fe0:     	b	0x100e10900 <_impl_backend$services$story_asset_local_extraction_route_service$$$function__4__parse_chunks+0xfc0>
100e10fe4:     	ldr	x9, [sp, #0xc8]
100e10fe8:     	ldr	q0, [x9, #0x60]
100e10fec:     	stur	q0, [x29, #-0xc0]
100e10ff0:     	ldr	x8, [x9, #0x70]
100e10ff4:     	stur	x8, [x29, #-0xb0]
100e10ff8:     	stp	xzr, xzr, [x9, #0x68]
100e10ffc:     	str	xzr, [x9, #0x60]
100e11000:     	ldr	x8, [x20]
100e11004:     	subs	x8, x8, #0x1
100e11008:     	str	x8, [x20]
100e1100c:     	b.ne	0x100e11020 <_impl_backend$services$story_asset_local_extraction_route_service$$$function__4__parse_chunks+0x16e0>
100e11010:     	ldr	x8, [x20, #0x8]
100e11014:     	ldr	x8, [x8, #0x30]
100e11018:     	mov	x0, x20
100e1101c:     	blr	x8
100e11020:     	ldr	x8, [x22]
100e11024:     	subs	x8, x8, #0x1
100e11028:     	str	x8, [x22]
100e1102c:     	b.eq	0x100e110b0 <_impl_backend$services$story_asset_local_extraction_route_service$$$function__4__parse_chunks+0x1770>
100e11030:     	mov	w20, #0x35              ; =53
100e11034:     	ldr	x8, [x25]
100e11038:     	subs	x8, x8, #0x1
100e1103c:     	str	x8, [x25]
100e11040:     	b.ne	0x100e10fb8 <_impl_backend$services$story_asset_local_extraction_route_service$$$function__4__parse_chunks+0x1678>
100e11044:     	b	0x100e10fa8 <_impl_backend$services$story_asset_local_extraction_route_service$$$function__4__parse_chunks+0x1668>
100e11048:     	ldr	x8, [x20, #0x8]
100e1104c:     	ldr	x8, [x8, #0x30]
100e11050:     	mov	x0, x20
100e11054:     	blr	x8
100e11058:     	ldr	x8, [x24]
100e1105c:     	subs	x8, x8, #0x1
100e11060:     	str	x8, [x24]
100e11064:     	b.ne	0x100e10ec0 <_impl_backend$services$story_asset_local_extraction_route_service$$$function__4__parse_chunks+0x1580>
100e11068:     	ldr	x8, [x24, #0x8]
100e1106c:     	ldr	x8, [x8, #0x30]
100e11070:     	mov	x0, x24
100e11074:     	blr	x8
100e11078:     	cbnz	x22, 0x100e10ec4 <_impl_backend$services$story_asset_local_extraction_route_service$$$function__4__parse_chunks+0x1584>
100e1107c:     	ldr	x9, [sp, #0xc8]
100e11080:     	ldr	q0, [x9, #0x60]
100e11084:     	stur	q0, [x29, #-0xc0]
100e11088:     	ldr	x8, [x9, #0x70]
100e1108c:     	stur	x8, [x29, #-0xb0]
100e11090:     	stp	xzr, xzr, [x9, #0x68]
100e11094:     	str	xzr, [x9, #0x60]
100e11098:     	mov	w20, #0x33              ; =51
100e1109c:     	ldr	x8, [x25]
100e110a0:     	subs	x8, x8, #0x1
100e110a4:     	str	x8, [x25]
100e110a8:     	b.ne	0x100e10fb8 <_impl_backend$services$story_asset_local_extraction_route_service$$$function__4__parse_chunks+0x1678>
100e110ac:     	b	0x100e10fa8 <_impl_backend$services$story_asset_local_extraction_route_service$$$function__4__parse_chunks+0x1668>
100e110b0:     	ldr	x8, [x22, #0x8]
100e110b4:     	ldr	x8, [x8, #0x30]
100e110b8:     	mov	x0, x22
100e110bc:     	blr	x8
100e110c0:     	mov	w20, #0x35              ; =53
100e110c4:     	ldr	x8, [x25]
100e110c8:     	subs	x8, x8, #0x1
100e110cc:     	str	x8, [x25]
100e110d0:     	b.ne	0x100e10fb8 <_impl_backend$services$story_asset_local_extraction_route_service$$$function__4__parse_chunks+0x1678>
100e110d4:     	b	0x100e10fa8 <_impl_backend$services$story_asset_local_extraction_route_service$$$function__4__parse_chunks+0x1668>
100e110d8:     	mov	x22, x0
100e110dc:     	str	x23, [sp, #0x80]
100e110e0:     	str	x19, [sp, #0xc0]
100e110e4:     	str	x27, [sp, #0x90]
100e110e8:     	bl	0x1024c18a8 <_MAKE_ITERATOR>
100e110ec:     	str	x0, [sp, #0x88]
100e110f0:     	ldr	x8, [x22]
100e110f4:     	subs	x8, x8, #0x1
100e110f8:     	str	x8, [x22]
100e110fc:     	b.ne	0x100e11110 <_impl_backend$services$story_asset_local_extraction_route_service$$$function__4__parse_chunks+0x17d0>
100e11100:     	ldr	x8, [x22, #0x8]
100e11104:     	ldr	x8, [x8, #0x30]
100e11108:     	mov	x0, x22
100e1110c:     	blr	x8
100e11110:     	ldr	x8, [sp, #0x88]
100e11114:     	cbz	x8, 0x100e11940 <_impl_backend$services$story_asset_local_extraction_route_service$$$function__4__parse_chunks+0x2000>
100e11118:     	mov	x19, #0x0               ; =0
100e1111c:     	str	xzr, [sp, #0x68]
100e11120:     	mov	x24, #0x0               ; =0
100e11124:     	str	xzr, [sp, #0xa8]
100e11128:     	mov	x22, #0x0               ; =0
100e1112c:     	ldr	x8, [sp, #0x88]
100e11130:     	ldr	x8, [x8, #0x8]
100e11134:     	ldr	x8, [x8, #0xe0]
100e11138:     	cbz	x8, 0x100e1238c <_impl_backend$services$story_asset_local_extraction_route_service$$$function__4__parse_chunks+0x2a4c>
100e1113c:     	ldr	x0, [sp, #0x88]
100e11140:     	blr	x8
100e11144:     	str	x0, [sp, #0x70]
100e11148:     	cbz	x0, 0x100e1239c <_impl_backend$services$story_asset_local_extraction_route_service$$$function__4__parse_chunks+0x2a5c>
100e1114c:     	cbz	x19, 0x100e11170 <_impl_backend$services$story_asset_local_extraction_route_service$$$function__4__parse_chunks+0x1830>
100e11150:     	ldr	x8, [x19]
100e11154:     	subs	x8, x8, #0x1
100e11158:     	str	x8, [x19]
100e1115c:     	b.ne	0x100e11170 <_impl_backend$services$story_asset_local_extraction_route_service$$$function__4__parse_chunks+0x1830>
100e11160:     	ldr	x8, [x19, #0x8]
100e11164:     	ldr	x8, [x8, #0x30]
100e11168:     	mov	x0, x19
100e1116c:     	blr	x8
100e11170:     	ldr	x0, [sp, #0x70]
100e11174:     	bl	0x1024c19a8 <_MAKE_UNPACK_ITERATOR>
100e11178:     	cbz	x0, 0x100e11a78 <_impl_backend$services$story_asset_local_extraction_route_service$$$function__4__parse_chunks+0x2138>
100e1117c:     	mov	x19, x0
100e11180:     	sub	x1, x29, #0xc0
100e11184:     	mov	x0, x21
100e11188:     	mov	x2, x19
100e1118c:     	mov	w3, #0x0                ; =0
100e11190:     	bl	0x100e12eb4 <_UNPACK_NEXT>
100e11194:     	str	x0, [sp, #0x78]
100e11198:     	cbz	x0, 0x100e11abc <_impl_backend$services$story_asset_local_extraction_route_service$$$function__4__parse_chunks+0x217c>
100e1119c:     	sub	x1, x29, #0xc0
100e111a0:     	mov	x0, x21
100e111a4:     	mov	x2, x19
100e111a8:     	mov	w3, #0x1                ; =1
100e111ac:     	bl	0x100e12eb4 <_UNPACK_NEXT>
100e111b0:     	mov	x28, x0
100e111b4:     	cbz	x0, 0x100e11ac0 <_impl_backend$services$story_asset_local_extraction_route_service$$$function__4__parse_chunks+0x2180>
100e111b8:     	sub	x1, x29, #0xc0
100e111bc:     	mov	x0, x21
100e111c0:     	mov	x2, x19
100e111c4:     	bl	0x100e12f1c <_UNPACK_ITERATOR_CHECK>
100e111c8:     	tbz	w0, #0x0, 0x100e11ac0 <_impl_backend$services$story_asset_local_extraction_route_service$$$function__4__parse_chunks+0x2180>
100e111cc:     	ldr	x8, [x19]
100e111d0:     	subs	x8, x8, #0x1
100e111d4:     	str	x8, [x19]
100e111d8:     	b.ne	0x100e111ec <_impl_backend$services$story_asset_local_extraction_route_service$$$function__4__parse_chunks+0x18ac>
100e111dc:     	ldr	x8, [x19, #0x8]
100e111e0:     	ldr	x8, [x8, #0x30]
100e111e4:     	mov	x0, x19
100e111e8:     	blr	x8
100e111ec:     	ldr	x9, [sp, #0x78]
100e111f0:     	ldr	x8, [x9]
100e111f4:     	add	x8, x8, #0x1
100e111f8:     	str	x8, [x9]
100e111fc:     	cbz	x22, 0x100e11220 <_impl_backend$services$story_asset_local_extraction_route_service$$$function__4__parse_chunks+0x18e0>
100e11200:     	ldr	x8, [x22]
100e11204:     	subs	x8, x8, #0x1
100e11208:     	str	x8, [x22]
100e1120c:     	b.ne	0x100e11220 <_impl_backend$services$story_asset_local_extraction_route_service$$$function__4__parse_chunks+0x18e0>
100e11210:     	ldr	x8, [x22, #0x8]
100e11214:     	ldr	x8, [x8, #0x30]
100e11218:     	mov	x0, x22
100e1121c:     	blr	x8
100e11220:     	ldr	x9, [sp, #0x78]
100e11224:     	ldr	x8, [x9]
100e11228:     	subs	x8, x8, #0x1
100e1122c:     	str	x8, [x9]
100e11230:     	b.ne	0x100e11244 <_impl_backend$services$story_asset_local_extraction_route_service$$$function__4__parse_chunks+0x1904>
100e11234:     	ldr	x0, [sp, #0x78]
100e11238:     	ldr	x8, [x0, #0x8]
100e1123c:     	ldr	x8, [x8, #0x30]
100e11240:     	blr	x8
100e11244:     	ldr	x8, [x28]
100e11248:     	add	x8, x8, #0x1
100e1124c:     	str	x8, [x28]
100e11250:     	ldr	x8, [sp, #0xa8]
100e11254:     	cbz	x8, 0x100e1127c <_impl_backend$services$story_asset_local_extraction_route_service$$$function__4__parse_chunks+0x193c>
100e11258:     	ldr	x9, [sp, #0xa8]
100e1125c:     	ldr	x8, [x9]
100e11260:     	subs	x8, x8, #0x1
100e11264:     	str	x8, [x9]
100e11268:     	b.ne	0x100e1127c <_impl_backend$services$story_asset_local_extraction_route_service$$$function__4__parse_chunks+0x193c>
100e1126c:     	ldr	x0, [sp, #0xa8]
100e11270:     	ldr	x8, [x0, #0x8]
100e11274:     	ldr	x8, [x8, #0x30]
100e11278:     	blr	x8
100e1127c:     	ldr	x8, [x28]
100e11280:     	subs	x8, x8, #0x1
100e11284:     	str	x8, [x28]
100e11288:     	b.ne	0x100e1129c <_impl_backend$services$story_asset_local_extraction_route_service$$$function__4__parse_chunks+0x195c>
100e1128c:     	mov	x0, x28
100e11290:     	ldr	x8, [x28, #0x8]
100e11294:     	ldr	x8, [x8, #0x30]
100e11298:     	blr	x8
100e1129c:     	mov	x0, x28
100e112a0:     	adrp	x1, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100e112a4:     	ldr	x1, [x1, #0x98]
100e112a8:     	bl	0x102592cc4 <dyld_stub_binder+0x102592cc4>
100e112ac:     	cmn	w0, #0x1
100e112b0:     	b.eq	0x100e119f8 <_impl_backend$services$story_asset_local_extraction_route_service$$$function__4__parse_chunks+0x20b8>
100e112b4:     	cmp	w0, #0x0
100e112b8:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100e112bc:     	ldr	x8, [x8, #0x3a0]
100e112c0:     	csel	x0, x25, x8, eq
100e112c4:     	bl	0x100e0f880 <_CHECK_IF_TRUE>
100e112c8:     	cbz	w0, 0x100e11b98 <_impl_backend$services$story_asset_local_extraction_route_service$$$function__4__parse_chunks+0x2258>
100e112cc:     	cmn	w0, #0x1
100e112d0:     	b.eq	0x100e119f8 <_impl_backend$services$story_asset_local_extraction_route_service$$$function__4__parse_chunks+0x20b8>
100e112d4:     	ldr	x2, [x26, #0x160]
100e112d8:     	mov	x0, x21
100e112dc:     	mov	x1, x28
100e112e0:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
100e112e4:     	cbz	x0, 0x100e11988 <_impl_backend$services$story_asset_local_extraction_route_service$$$function__4__parse_chunks+0x2048>
100e112e8:     	mov	x19, x0
100e112ec:     	ldr	x8, [sp, #0x80]
100e112f0:     	mov	w9, #0x3c               ; =60
100e112f4:     	str	w9, [x8, #0x28]
100e112f8:     	adrp	x8, 0x102622000 <__MergedGlobals.111+0x168>
100e112fc:     	ldr	x2, [x8, #0x610]
100e11300:     	mov	x0, x21
100e11304:     	mov	x1, x19
100e11308:     	bl	0x10257083c <_CALL_FUNCTION_WITH_POS_ARGS1>
100e1130c:     	mov	x22, x0
100e11310:     	ldr	x8, [x19]
100e11314:     	subs	x8, x8, #0x1
100e11318:     	str	x8, [x19]
100e1131c:     	b.ne	0x100e11330 <_impl_backend$services$story_asset_local_extraction_route_service$$$function__4__parse_chunks+0x19f0>
100e11320:     	ldr	x8, [x19, #0x8]
100e11324:     	ldr	x8, [x8, #0x30]
100e11328:     	mov	x0, x19
100e1132c:     	blr	x8
100e11330:     	cbz	x22, 0x100e11988 <_impl_backend$services$story_asset_local_extraction_route_service$$$function__4__parse_chunks+0x2048>
100e11334:     	mov	x0, x22
100e11338:     	bl	0x100e0f880 <_CHECK_IF_TRUE>
100e1133c:     	cmp	w0, #0x1
100e11340:     	b.eq	0x100e11414 <_impl_backend$services$story_asset_local_extraction_route_service$$$function__4__parse_chunks+0x1ad4>
100e11344:     	cmn	w0, #0x1
100e11348:     	b.eq	0x100e11fc8 <_impl_backend$services$story_asset_local_extraction_route_service$$$function__4__parse_chunks+0x2688>
100e1134c:     	ldr	x8, [x22]
100e11350:     	subs	x8, x8, #0x1
100e11354:     	str	x8, [x22]
100e11358:     	b.ne	0x100e1136c <_impl_backend$services$story_asset_local_extraction_route_service$$$function__4__parse_chunks+0x1a2c>
100e1135c:     	ldr	x8, [x22, #0x8]
100e11360:     	ldr	x8, [x8, #0x30]
100e11364:     	mov	x0, x22
100e11368:     	blr	x8
100e1136c:     	adrp	x8, 0x102622000 <__MergedGlobals.111+0x168>
100e11370:     	ldr	x22, [x8, #0x618]
100e11374:     	mov	x0, x21
100e11378:     	mov	w1, #0x2                ; =2
100e1137c:     	bl	0x102416350 <_MAKE_TUPLE_EMPTY>
100e11380:     	mov	x19, x0
100e11384:     	ldr	x8, [x22]
100e11388:     	add	x8, x8, #0x1
100e1138c:     	str	x8, [x22]
100e11390:     	str	x22, [x0, #0x18]
100e11394:     	ldr	x1, [x26, #0x18]
100e11398:     	ldr	x0, [sp, #0x78]
100e1139c:     	bl	0x10242246c <_BINARY_OPERATION_ADD_OBJECT_OBJECT_LONG>
100e113a0:     	cbz	x0, 0x100e11c10 <_impl_backend$services$story_asset_local_extraction_route_service$$$function__4__parse_chunks+0x22d0>
100e113a4:     	mov	x22, x0
100e113a8:     	ldr	x2, [x26, #0x48]
100e113ac:     	mov	x0, x21
100e113b0:     	mov	x1, x22
100e113b4:     	bl	0x10241882c <_BUILTIN_FORMAT>
100e113b8:     	mov	x23, x0
100e113bc:     	ldr	x8, [x22]
100e113c0:     	subs	x8, x8, #0x1
100e113c4:     	str	x8, [x22]
100e113c8:     	b.ne	0x100e113dc <_impl_backend$services$story_asset_local_extraction_route_service$$$function__4__parse_chunks+0x1a9c>
100e113cc:     	ldr	x8, [x22, #0x8]
100e113d0:     	ldr	x8, [x8, #0x30]
100e113d4:     	mov	x0, x22
100e113d8:     	blr	x8
100e113dc:     	cbz	x23, 0x100e11c10 <_impl_backend$services$story_asset_local_extraction_route_service$$$function__4__parse_chunks+0x22d0>
100e113e0:     	str	x23, [x19, #0x20]
100e113e4:     	ldr	x0, [x26, #0x48]
100e113e8:     	mov	x1, x19
100e113ec:     	bl	0x102592ee0 <dyld_stub_binder+0x102592ee0>
100e113f0:     	mov	x22, x0
100e113f4:     	ldr	x8, [x19]
100e113f8:     	subs	x8, x8, #0x1
100e113fc:     	str	x8, [x19]
100e11400:     	b.ne	0x100e11414 <_impl_backend$services$story_asset_local_extraction_route_service$$$function__4__parse_chunks+0x1ad4>
100e11404:     	ldr	x8, [x19, #0x8]
100e11408:     	ldr	x8, [x8, #0x30]
100e1140c:     	mov	x0, x19
100e11410:     	blr	x8
100e11414:     	mov	x0, x22
100e11418:     	bl	0x10256f3f4 <_BUILTIN_UNICODE1>
100e1141c:     	mov	x19, x0
100e11420:     	ldr	x8, [x22]
100e11424:     	subs	x8, x8, #0x1
100e11428:     	str	x8, [x22]
100e1142c:     	b.ne	0x100e11440 <_impl_backend$services$story_asset_local_extraction_route_service$$$function__4__parse_chunks+0x1b00>
100e11430:     	ldr	x8, [x22, #0x8]
100e11434:     	ldr	x8, [x8, #0x30]
100e11438:     	mov	x0, x22
100e1143c:     	blr	x8
100e11440:     	cbz	x19, 0x100e11988 <_impl_backend$services$story_asset_local_extraction_route_service$$$function__4__parse_chunks+0x2048>
100e11444:     	adrp	x8, 0x102622000 <__MergedGlobals.111+0x168>
100e11448:     	ldr	x2, [x8, #0x620]
100e1144c:     	mov	x0, x21
100e11450:     	mov	x1, x19
100e11454:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
100e11458:     	mov	x22, x0
100e1145c:     	ldr	x8, [x19]
100e11460:     	subs	x8, x8, #0x1
100e11464:     	str	x8, [x19]
100e11468:     	b.ne	0x100e1147c <_impl_backend$services$story_asset_local_extraction_route_service$$$function__4__parse_chunks+0x1b3c>
100e1146c:     	ldr	x8, [x19, #0x8]
100e11470:     	ldr	x8, [x8, #0x30]
100e11474:     	mov	x0, x19
100e11478:     	blr	x8
100e1147c:     	cbz	x22, 0x100e11988 <_impl_backend$services$story_asset_local_extraction_route_service$$$function__4__parse_chunks+0x2048>
100e11480:     	ldr	x8, [sp, #0x80]
100e11484:     	mov	w9, #0x3c               ; =60
100e11488:     	str	w9, [x8, #0x28]
100e1148c:     	mov	x0, x21
100e11490:     	mov	x1, x22
100e11494:     	bl	0x102569fa0 <_CALL_FUNCTION_NO_ARGS>
100e11498:     	str	x0, [sp, #0x60]
100e1149c:     	ldr	x8, [x22]
100e114a0:     	subs	x8, x8, #0x1
100e114a4:     	str	x8, [x22]
100e114a8:     	b.ne	0x100e114bc <_impl_backend$services$story_asset_local_extraction_route_service$$$function__4__parse_chunks+0x1b7c>
100e114ac:     	ldr	x8, [x22, #0x8]
100e114b0:     	ldr	x8, [x8, #0x30]
100e114b4:     	mov	x0, x22
100e114b8:     	blr	x8
100e114bc:     	ldr	x8, [sp, #0x60]
100e114c0:     	cbz	x8, 0x100e11988 <_impl_backend$services$story_asset_local_extraction_route_service$$$function__4__parse_chunks+0x2048>
100e114c4:     	cbz	x24, 0x100e114e8 <_impl_backend$services$story_asset_local_extraction_route_service$$$function__4__parse_chunks+0x1ba8>
100e114c8:     	ldr	x8, [x24]
100e114cc:     	subs	x8, x8, #0x1
100e114d0:     	str	x8, [x24]
100e114d4:     	b.ne	0x100e114e8 <_impl_backend$services$story_asset_local_extraction_route_service$$$function__4__parse_chunks+0x1ba8>
100e114d8:     	ldr	x8, [x24, #0x8]
100e114dc:     	ldr	x8, [x8, #0x30]
100e114e0:     	mov	x0, x24
100e114e4:     	blr	x8
100e114e8:     	ldr	x2, [x26, #0x160]
100e114ec:     	mov	x0, x21
100e114f0:     	mov	x1, x28
100e114f4:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
100e114f8:     	cbz	x0, 0x100e119a8 <_impl_backend$services$story_asset_local_extraction_route_service$$$function__4__parse_chunks+0x2068>
100e114fc:     	mov	x22, x0
100e11500:     	ldr	x8, [sp, #0x80]
100e11504:     	mov	w9, #0x3d               ; =61
100e11508:     	str	w9, [x8, #0x28]
100e1150c:     	adrp	x8, 0x102622000 <__MergedGlobals.111+0x168>
100e11510:     	ldr	x2, [x8, #0x628]
100e11514:     	mov	x0, x21
100e11518:     	mov	x1, x22
100e1151c:     	bl	0x10257083c <_CALL_FUNCTION_WITH_POS_ARGS1>
100e11520:     	mov	x19, x0
100e11524:     	ldr	x8, [x22]
100e11528:     	subs	x8, x8, #0x1
100e1152c:     	str	x8, [x22]
100e11530:     	b.ne	0x100e11544 <_impl_backend$services$story_asset_local_extraction_route_service$$$function__4__parse_chunks+0x1c04>
100e11534:     	ldr	x8, [x22, #0x8]
100e11538:     	ldr	x8, [x8, #0x30]
100e1153c:     	mov	x0, x22
100e11540:     	blr	x8
100e11544:     	cbz	x19, 0x100e119a8 <_impl_backend$services$story_asset_local_extraction_route_service$$$function__4__parse_chunks+0x2068>
100e11548:     	mov	x0, x19
100e1154c:     	bl	0x100e0f880 <_CHECK_IF_TRUE>
100e11550:     	cmp	w0, #0x1
100e11554:     	b.eq	0x100e11590 <_impl_backend$services$story_asset_local_extraction_route_service$$$function__4__parse_chunks+0x1c50>
100e11558:     	cmn	w0, #0x1
100e1155c:     	b.eq	0x100e12020 <_impl_backend$services$story_asset_local_extraction_route_service$$$function__4__parse_chunks+0x26e0>
100e11560:     	ldr	x8, [x19]
100e11564:     	subs	x8, x8, #0x1
100e11568:     	str	x8, [x19]
100e1156c:     	b.ne	0x100e11580 <_impl_backend$services$story_asset_local_extraction_route_service$$$function__4__parse_chunks+0x1c40>
100e11570:     	ldr	x8, [x19, #0x8]
100e11574:     	ldr	x8, [x8, #0x30]
100e11578:     	mov	x0, x19
100e1157c:     	blr	x8
100e11580:     	ldr	x19, [x26, #0x48]
100e11584:     	ldr	x8, [x19]
100e11588:     	add	x8, x8, #0x1
100e1158c:     	str	x8, [x19]
100e11590:     	mov	x0, x19
100e11594:     	bl	0x10256f3f4 <_BUILTIN_UNICODE1>
100e11598:     	mov	x22, x0
100e1159c:     	ldr	x8, [x19]
100e115a0:     	subs	x8, x8, #0x1
100e115a4:     	str	x8, [x19]
100e115a8:     	b.ne	0x100e115bc <_impl_backend$services$story_asset_local_extraction_route_service$$$function__4__parse_chunks+0x1c7c>
100e115ac:     	ldr	x8, [x19, #0x8]
100e115b0:     	ldr	x8, [x8, #0x30]
100e115b4:     	mov	x0, x19
100e115b8:     	blr	x8
100e115bc:     	cbz	x22, 0x100e119a8 <_impl_backend$services$story_asset_local_extraction_route_service$$$function__4__parse_chunks+0x2068>
100e115c0:     	adrp	x8, 0x102622000 <__MergedGlobals.111+0x168>
100e115c4:     	ldr	x2, [x8, #0x620]
100e115c8:     	mov	x0, x21
100e115cc:     	mov	x1, x22
100e115d0:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
100e115d4:     	mov	x19, x0
100e115d8:     	ldr	x8, [x22]
100e115dc:     	subs	x8, x8, #0x1
100e115e0:     	str	x8, [x22]
100e115e4:     	b.ne	0x100e115f8 <_impl_backend$services$story_asset_local_extraction_route_service$$$function__4__parse_chunks+0x1cb8>
100e115e8:     	ldr	x8, [x22, #0x8]
100e115ec:     	ldr	x8, [x8, #0x30]
100e115f0:     	mov	x0, x22
100e115f4:     	blr	x8
100e115f8:     	cbz	x19, 0x100e119a8 <_impl_backend$services$story_asset_local_extraction_route_service$$$function__4__parse_chunks+0x2068>
100e115fc:     	ldr	x8, [sp, #0x80]
100e11600:     	mov	w9, #0x3d               ; =61
100e11604:     	str	w9, [x8, #0x28]
100e11608:     	mov	x0, x21
100e1160c:     	mov	x1, x19
100e11610:     	bl	0x102569fa0 <_CALL_FUNCTION_NO_ARGS>
100e11614:     	mov	x23, x0
100e11618:     	ldr	x8, [x19]
100e1161c:     	subs	x8, x8, #0x1
100e11620:     	str	x8, [x19]
100e11624:     	b.ne	0x100e11638 <_impl_backend$services$story_asset_local_extraction_route_service$$$function__4__parse_chunks+0x1cf8>
100e11628:     	ldr	x8, [x19, #0x8]
100e1162c:     	ldr	x8, [x8, #0x30]
100e11630:     	mov	x0, x19
100e11634:     	blr	x8
100e11638:     	cbz	x23, 0x100e119a8 <_impl_backend$services$story_asset_local_extraction_route_service$$$function__4__parse_chunks+0x2068>
100e1163c:     	ldr	x8, [sp, #0x68]
100e11640:     	cbz	x8, 0x100e11668 <_impl_backend$services$story_asset_local_extraction_route_service$$$function__4__parse_chunks+0x1d28>
100e11644:     	ldr	x9, [sp, #0x68]
100e11648:     	ldr	x8, [x9]
100e1164c:     	subs	x8, x8, #0x1
100e11650:     	str	x8, [x9]
100e11654:     	b.ne	0x100e11668 <_impl_backend$services$story_asset_local_extraction_route_service$$$function__4__parse_chunks+0x1d28>
100e11658:     	ldr	x0, [sp, #0x68]
100e1165c:     	ldr	x8, [x0, #0x8]
100e11660:     	ldr	x8, [x8, #0x30]
100e11664:     	blr	x8
100e11668:     	mov	x0, x23
100e1166c:     	bl	0x100e0f880 <_CHECK_IF_TRUE>
100e11670:     	cbz	w0, 0x100e11c90 <_impl_backend$services$story_asset_local_extraction_route_service$$$function__4__parse_chunks+0x2350>
100e11674:     	cmn	w0, #0x1
100e11678:     	b.eq	0x100e11c48 <_impl_backend$services$story_asset_local_extraction_route_service$$$function__4__parse_chunks+0x2308>
100e1167c:     	mov	x0, x21
100e11680:     	mov	x1, x23
100e11684:     	bl	0x10256fa2c <_BUILTIN_LEN>
100e11688:     	cbz	x0, 0x100e11aa0 <_impl_backend$services$story_asset_local_extraction_route_service$$$function__4__parse_chunks+0x2160>
100e1168c:     	mov	x19, x0
100e11690:     	bl	0x100e130a8 <_module_var_accessor_backend$services$story_asset_local_extraction_route_service$STORY_ASSET_LOCAL_MAX_CHUNK_CHARACTERS>
100e11694:     	cbz	x0, 0x100e12854 <_impl_backend$services$story_asset_local_extraction_route_service$$$function__4__parse_chunks+0x2f14>
100e11698:     	mov	x1, x0
100e1169c:     	mov	x0, x19
100e116a0:     	bl	0x1025885b0 <_RICH_COMPARE_GT_NBOOL_LONG_OBJECT>
100e116a4:     	mov	x22, x0
100e116a8:     	ldr	x8, [x19]
100e116ac:     	subs	x8, x8, #0x1
100e116b0:     	str	x8, [x19]
100e116b4:     	b.ne	0x100e116c8 <_impl_backend$services$story_asset_local_extraction_route_service$$$function__4__parse_chunks+0x1d88>
100e116b8:     	ldr	x8, [x19, #0x8]
100e116bc:     	ldr	x8, [x8, #0x30]
100e116c0:     	mov	x0, x19
100e116c4:     	blr	x8
100e116c8:     	cmp	w22, #0x1
100e116cc:     	b.eq	0x100e11db8 <_impl_backend$services$story_asset_local_extraction_route_service$$$function__4__parse_chunks+0x2478>
100e116d0:     	cmn	w22, #0x1
100e116d4:     	b.eq	0x100e11aa0 <_impl_backend$services$story_asset_local_extraction_route_service$$$function__4__parse_chunks+0x2160>
100e116d8:     	ldr	x8, [sp, #0x98]
100e116dc:     	cbz	x8, 0x100e11f18 <_impl_backend$services$story_asset_local_extraction_route_service$$$function__4__parse_chunks+0x25d8>
100e116e0:     	ldr	x8, [sp, #0x98]
100e116e4:     	stur	x8, [x29, #-0x80]
100e116e8:     	mov	x0, x21
100e116ec:     	mov	x1, x23
100e116f0:     	bl	0x10256fa2c <_BUILTIN_LEN>
100e116f4:     	cbz	x0, 0x100e11b78 <_impl_backend$services$story_asset_local_extraction_route_service$$$function__4__parse_chunks+0x2238>
100e116f8:     	mov	x19, x0
100e116fc:     	sub	x0, x29, #0x80
100e11700:     	mov	x1, x19
100e11704:     	bl	0x102579a8c <_INPLACE_OPERATION_ADD_OBJECT_LONG>
100e11708:     	mov	x22, x0
100e1170c:     	ldr	x8, [x19]
100e11710:     	subs	x8, x8, #0x1
100e11714:     	str	x8, [x19]
100e11718:     	b.ne	0x100e1172c <_impl_backend$services$story_asset_local_extraction_route_service$$$function__4__parse_chunks+0x1dec>
100e1171c:     	ldr	x8, [x19, #0x8]
100e11720:     	ldr	x8, [x8, #0x30]
100e11724:     	mov	x0, x19
100e11728:     	blr	x8
100e1172c:     	tbz	w22, #0x0, 0x100e11b78 <_impl_backend$services$story_asset_local_extraction_route_service$$$function__4__parse_chunks+0x2238>
100e11730:     	ldur	x8, [x29, #-0x80]
100e11734:     	str	x8, [sp, #0x98]
100e11738:     	cbz	x20, 0x100e11f70 <_impl_backend$services$story_asset_local_extraction_route_service$$$function__4__parse_chunks+0x2630>
100e1173c:     	adrp	x24, 0x102622000 <__MergedGlobals.111+0x168>
100e11740:     	add	x24, x24, #0x668
100e11744:     	ldr	x22, [x24]
100e11748:     	mov	w0, #0x3                ; =3
100e1174c:     	bl	0x102592fd0 <dyld_stub_binder+0x102592fd0>
100e11750:     	mov	x19, x0
100e11754:     	mov	x1, x22
100e11758:     	ldr	x2, [sp, #0x60]
100e1175c:     	bl	0x102592904 <dyld_stub_binder+0x102592904>
100e11760:     	ldr	x27, [x24, #0x8]
100e11764:     	ldr	x2, [x26, #0x160]
100e11768:     	mov	x0, x21
100e1176c:     	mov	x1, x28
100e11770:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
100e11774:     	cbz	x0, 0x100e119c8 <_impl_backend$services$story_asset_local_extraction_route_service$$$function__4__parse_chunks+0x2088>
100e11778:     	mov	x22, x0
100e1177c:     	ldr	x8, [sp, #0x80]
100e11780:     	mov	w9, #0x4a               ; =74
100e11784:     	str	w9, [x8, #0x28]
100e11788:     	adrp	x8, 0x102622000 <__MergedGlobals.111+0x168>
100e1178c:     	ldr	x2, [x8, #0x678]
100e11790:     	mov	x0, x21
100e11794:     	mov	x1, x22
100e11798:     	bl	0x10257083c <_CALL_FUNCTION_WITH_POS_ARGS1>
100e1179c:     	mov	x24, x0
100e117a0:     	ldr	x8, [x22]
100e117a4:     	subs	x8, x8, #0x1
100e117a8:     	str	x8, [x22]
100e117ac:     	b.ne	0x100e117c0 <_impl_backend$services$story_asset_local_extraction_route_service$$$function__4__parse_chunks+0x1e80>
100e117b0:     	ldr	x8, [x22, #0x8]
100e117b4:     	ldr	x8, [x8, #0x30]
100e117b8:     	mov	x0, x22
100e117bc:     	blr	x8
100e117c0:     	cbz	x24, 0x100e119c8 <_impl_backend$services$story_asset_local_extraction_route_service$$$function__4__parse_chunks+0x2088>
100e117c4:     	mov	x0, x24
100e117c8:     	bl	0x100e0f880 <_CHECK_IF_TRUE>
100e117cc:     	cmp	w0, #0x1
100e117d0:     	b.eq	0x100e1180c <_impl_backend$services$story_asset_local_extraction_route_service$$$function__4__parse_chunks+0x1ecc>
100e117d4:     	cmn	w0, #0x1
100e117d8:     	b.eq	0x100e1209c <_impl_backend$services$story_asset_local_extraction_route_service$$$function__4__parse_chunks+0x275c>
100e117dc:     	ldr	x8, [x24]
100e117e0:     	subs	x8, x8, #0x1
100e117e4:     	str	x8, [x24]
100e117e8:     	b.ne	0x100e117fc <_impl_backend$services$story_asset_local_extraction_route_service$$$function__4__parse_chunks+0x1ebc>
100e117ec:     	ldr	x8, [x24, #0x8]
100e117f0:     	ldr	x8, [x8, #0x30]
100e117f4:     	mov	x0, x24
100e117f8:     	blr	x8
100e117fc:     	ldr	x24, [x26, #0x48]
100e11800:     	ldr	x8, [x24]
100e11804:     	add	x8, x8, #0x1
100e11808:     	str	x8, [x24]
100e1180c:     	mov	x0, x24
100e11810:     	bl	0x10256f3f4 <_BUILTIN_UNICODE1>
100e11814:     	mov	x22, x0
100e11818:     	ldr	x8, [x24]
100e1181c:     	subs	x8, x8, #0x1
100e11820:     	str	x8, [x24]
100e11824:     	b.ne	0x100e11838 <_impl_backend$services$story_asset_local_extraction_route_service$$$function__4__parse_chunks+0x1ef8>
100e11828:     	ldr	x8, [x24, #0x8]
100e1182c:     	ldr	x8, [x8, #0x30]
100e11830:     	mov	x0, x24
100e11834:     	blr	x8
100e11838:     	cbz	x22, 0x100e119c8 <_impl_backend$services$story_asset_local_extraction_route_service$$$function__4__parse_chunks+0x2088>
100e1183c:     	adrp	x8, 0x102622000 <__MergedGlobals.111+0x168>
100e11840:     	ldr	x2, [x8, #0x620]
100e11844:     	mov	x0, x21
100e11848:     	mov	x1, x22
100e1184c:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
100e11850:     	mov	x24, x0
100e11854:     	ldr	x8, [x22]
100e11858:     	subs	x8, x8, #0x1
100e1185c:     	str	x8, [x22]
100e11860:     	b.ne	0x100e11874 <_impl_backend$services$story_asset_local_extraction_route_service$$$function__4__parse_chunks+0x1f34>
100e11864:     	ldr	x8, [x22, #0x8]
100e11868:     	ldr	x8, [x8, #0x30]
100e1186c:     	mov	x0, x22
100e11870:     	blr	x8
100e11874:     	cbz	x24, 0x100e119c8 <_impl_backend$services$story_asset_local_extraction_route_service$$$function__4__parse_chunks+0x2088>
100e11878:     	ldr	x8, [sp, #0x80]
100e1187c:     	mov	w9, #0x4a               ; =74
100e11880:     	str	w9, [x8, #0x28]
100e11884:     	mov	x0, x21
100e11888:     	mov	x1, x24
100e1188c:     	bl	0x102569fa0 <_CALL_FUNCTION_NO_ARGS>
100e11890:     	mov	x22, x0
100e11894:     	ldr	x8, [x24]
100e11898:     	subs	x8, x8, #0x1
100e1189c:     	str	x8, [x24]
100e118a0:     	b.ne	0x100e118b4 <_impl_backend$services$story_asset_local_extraction_route_service$$$function__4__parse_chunks+0x1f74>
100e118a4:     	ldr	x8, [x24, #0x8]
100e118a8:     	ldr	x8, [x8, #0x30]
100e118ac:     	mov	x0, x24
100e118b0:     	blr	x8
100e118b4:     	cbz	x22, 0x100e119c8 <_impl_backend$services$story_asset_local_extraction_route_service$$$function__4__parse_chunks+0x2088>
100e118b8:     	mov	x0, x19
100e118bc:     	mov	x1, x27
100e118c0:     	mov	x2, x22
100e118c4:     	bl	0x102592904 <dyld_stub_binder+0x102592904>
100e118c8:     	ldr	x8, [x22]
100e118cc:     	subs	x8, x8, #0x1
100e118d0:     	str	x8, [x22]
100e118d4:     	b.ne	0x100e118e8 <_impl_backend$services$story_asset_local_extraction_route_service$$$function__4__parse_chunks+0x1fa8>
100e118d8:     	ldr	x8, [x22, #0x8]
100e118dc:     	ldr	x8, [x8, #0x30]
100e118e0:     	mov	x0, x22
100e118e4:     	blr	x8
100e118e8:     	adrp	x8, 0x102622000 <__MergedGlobals.111+0x168>
100e118ec:     	ldr	x1, [x8, #0x680]
100e118f0:     	mov	x0, x19
100e118f4:     	mov	x2, x23
100e118f8:     	bl	0x102592904 <dyld_stub_binder+0x102592904>
100e118fc:     	mov	x0, x20
100e11900:     	mov	x1, x19
100e11904:     	bl	0x10241197c <_LIST_APPEND1>
100e11908:     	mov	x0, x21
100e1190c:     	bl	0x100e1329c <_CONSIDER_THREADING>
100e11910:     	ldp	x19, x22, [sp, #0x70]
100e11914:     	str	x23, [sp, #0x68]
100e11918:     	ldr	x24, [sp, #0x60]
100e1191c:     	str	x28, [sp, #0xa8]
100e11920:     	tbnz	w0, #0x0, 0x100e1112c <_impl_backend$services$story_asset_local_extraction_route_service$$$function__4__parse_chunks+0x17ec>
100e11924:     	ldr	q0, [x21, #0x60]
100e11928:     	stur	q0, [x29, #-0xc0]
100e1192c:     	ldr	x8, [x21, #0x70]
100e11930:     	stur	x8, [x29, #-0xb0]
100e11934:     	str	xzr, [x21, #0x70]
100e11938:     	mov	w26, #0x39              ; =57
100e1193c:     	b	0x100e11c60 <_impl_backend$services$story_asset_local_extraction_route_service$$$function__4__parse_chunks+0x2320>
100e11940:     	mov	x12, #0x0               ; =0
100e11944:     	mov	x13, #0x0               ; =0
100e11948:     	mov	x14, #0x0               ; =0
100e1194c:     	mov	x28, #0x0               ; =0
100e11950:     	ldr	q0, [x21, #0x60]
100e11954:     	stur	q0, [x29, #-0xc0]
100e11958:     	ldr	x8, [x21, #0x70]
100e1195c:     	stur	x8, [x29, #-0xb0]
100e11960:     	stp	xzr, xzr, [x21, #0x68]
100e11964:     	str	xzr, [x21, #0x60]
100e11968:     	mov	w1, #0x39               ; =57
100e1196c:     	ldp	x10, x9, [sp, #0x98]
100e11970:     	ldr	x27, [sp, #0x90]
100e11974:     	ldr	x19, [sp, #0xc0]
100e11978:     	mov	x11, x20
100e1197c:     	ldr	x23, [sp, #0x80]
100e11980:     	b	0x100e10900 <_impl_backend$services$story_asset_local_extraction_route_service$$$function__4__parse_chunks+0xfc0>
100e11984:     	bl	0x1025930f0 <dyld_stub_binder+0x1025930f0>
100e11988:     	ldr	q0, [x21, #0x60]
100e1198c:     	stur	q0, [x29, #-0xc0]
100e11990:     	ldr	x8, [x21, #0x70]
100e11994:     	stur	x8, [x29, #-0xb0]
100e11998:     	stp	xzr, xzr, [x21, #0x68]
100e1199c:     	str	xzr, [x21, #0x60]
100e119a0:     	mov	w26, #0x3c              ; =60
100e119a4:     	b	0x100e11c6c <_impl_backend$services$story_asset_local_extraction_route_service$$$function__4__parse_chunks+0x232c>
100e119a8:     	ldr	q0, [x21, #0x60]
100e119ac:     	stur	q0, [x29, #-0xc0]
100e119b0:     	ldr	x8, [x21, #0x70]
100e119b4:     	stur	x8, [x29, #-0xb0]
100e119b8:     	stp	xzr, xzr, [x21, #0x68]
100e119bc:     	str	xzr, [x21, #0x60]
100e119c0:     	mov	w26, #0x3d              ; =61
100e119c4:     	b	0x100e11c68 <_impl_backend$services$story_asset_local_extraction_route_service$$$function__4__parse_chunks+0x2328>
100e119c8:     	ldr	q0, [x21, #0x60]
100e119cc:     	stur	q0, [x29, #-0xc0]
100e119d0:     	ldr	x8, [x21, #0x70]
100e119d4:     	stur	x8, [x29, #-0xb0]
100e119d8:     	stp	xzr, xzr, [x21, #0x68]
100e119dc:     	str	xzr, [x21, #0x60]
100e119e0:     	ldr	x8, [x19]
100e119e4:     	subs	x8, x8, #0x1
100e119e8:     	str	x8, [x19]
100e119ec:     	b.eq	0x100e11bf8 <_impl_backend$services$story_asset_local_extraction_route_service$$$function__4__parse_chunks+0x22b8>
100e119f0:     	mov	w26, #0x4a              ; =74
100e119f4:     	b	0x100e11c64 <_impl_backend$services$story_asset_local_extraction_route_service$$$function__4__parse_chunks+0x2324>
100e119f8:     	ldr	q0, [x21, #0x60]
100e119fc:     	stur	q0, [x29, #-0xc0]
100e11a00:     	ldr	x8, [x21, #0x70]
100e11a04:     	stur	x8, [x29, #-0xb0]
100e11a08:     	stp	xzr, xzr, [x21, #0x68]
100e11a0c:     	str	xzr, [x21, #0x60]
100e11a10:     	mov	w26, #0x3a              ; =58
100e11a14:     	b	0x100e11c6c <_impl_backend$services$story_asset_local_extraction_route_service$$$function__4__parse_chunks+0x232c>
100e11a18:     	adrp	x8, 0x102622000 <__MergedGlobals.111+0x168>
100e11a1c:     	ldr	x2, [x8, #0x5e8]
100e11a20:     	sub	x1, x29, #0xc0
100e11a24:     	mov	x22, x21
100e11a28:     	mov	x0, x21
100e11a2c:     	bl	0x10256ea78 <_RAISE_CURRENT_EXCEPTION_NAME_ERROR>
100e11a30:     	ldr	x8, [x20]
100e11a34:     	subs	x8, x8, #0x1
100e11a38:     	str	x8, [x20]
100e11a3c:     	b.ne	0x100e11a50 <_impl_backend$services$story_asset_local_extraction_route_service$$$function__4__parse_chunks+0x2110>
100e11a40:     	ldr	x8, [x20, #0x8]
100e11a44:     	ldr	x8, [x8, #0x30]
100e11a48:     	mov	x0, x20
100e11a4c:     	blr	x8
100e11a50:     	mov	x12, #0x0               ; =0
100e11a54:     	mov	x13, #0x0               ; =0
100e11a58:     	mov	x14, #0x0               ; =0
100e11a5c:     	mov	x28, #0x0               ; =0
100e11a60:     	mov	x10, #0x0               ; =0
100e11a64:     	mov	x11, #0x0               ; =0
100e11a68:     	mov	w1, #0x32               ; =50
100e11a6c:     	ldr	x9, [sp, #0xa0]
100e11a70:     	mov	x21, x22
100e11a74:     	b	0x100e10900 <_impl_backend$services$story_asset_local_extraction_route_service$$$function__4__parse_chunks+0xfc0>
100e11a78:     	ldr	q0, [x21, #0x60]
100e11a7c:     	stur	q0, [x29, #-0xc0]
100e11a80:     	ldr	x8, [x21, #0x70]
100e11a84:     	stur	x8, [x29, #-0xb0]
100e11a88:     	stp	xzr, xzr, [x21, #0x68]
100e11a8c:     	str	xzr, [x21, #0x60]
100e11a90:     	stur	x8, [x29, #-0x90]
100e11a94:     	ldur	q0, [x29, #-0xc0]
100e11a98:     	stur	q0, [x29, #-0xa0]
100e11a9c:     	b	0x100e11b60 <_impl_backend$services$story_asset_local_extraction_route_service$$$function__4__parse_chunks+0x2220>
100e11aa0:     	ldr	q0, [x21, #0x60]
100e11aa4:     	stur	q0, [x29, #-0xc0]
100e11aa8:     	ldr	x8, [x21, #0x70]
100e11aac:     	stur	x8, [x29, #-0xb0]
100e11ab0:     	str	xzr, [x21, #0x70]
100e11ab4:     	mov	w26, #0x40              ; =64
100e11ab8:     	b	0x100e11c60 <_impl_backend$services$story_asset_local_extraction_route_service$$$function__4__parse_chunks+0x2320>
100e11abc:     	mov	x28, #0x0               ; =0
100e11ac0:     	ldur	q0, [x29, #-0xc0]
100e11ac4:     	stur	q0, [x29, #-0x80]
100e11ac8:     	ldur	x8, [x29, #-0xb0]
100e11acc:     	stur	x8, [x29, #-0x70]
100e11ad0:     	stp	xzr, xzr, [x29, #-0xb8]
100e11ad4:     	stur	xzr, [x29, #-0xc0]
100e11ad8:     	ldr	x8, [x19]
100e11adc:     	subs	x8, x8, #0x1
100e11ae0:     	str	x8, [x19]
100e11ae4:     	b.ne	0x100e11af8 <_impl_backend$services$story_asset_local_extraction_route_service$$$function__4__parse_chunks+0x21b8>
100e11ae8:     	ldr	x8, [x19, #0x8]
100e11aec:     	ldr	x8, [x8, #0x30]
100e11af0:     	mov	x0, x19
100e11af4:     	blr	x8
100e11af8:     	ldur	q0, [x29, #-0x80]
100e11afc:     	stur	q0, [x29, #-0xa0]
100e11b00:     	ldur	x8, [x29, #-0x70]
100e11b04:     	stur	x8, [x29, #-0x90]
100e11b08:     	stp	xzr, xzr, [x29, #-0xb8]
100e11b0c:     	stur	xzr, [x29, #-0xc0]
100e11b10:     	ldr	x8, [sp, #0x78]
100e11b14:     	cbz	x8, 0x100e11b3c <_impl_backend$services$story_asset_local_extraction_route_service$$$function__4__parse_chunks+0x21fc>
100e11b18:     	ldr	x9, [sp, #0x78]
100e11b1c:     	ldr	x8, [x9]
100e11b20:     	subs	x8, x8, #0x1
100e11b24:     	str	x8, [x9]
100e11b28:     	b.ne	0x100e11b3c <_impl_backend$services$story_asset_local_extraction_route_service$$$function__4__parse_chunks+0x21fc>
100e11b2c:     	ldr	x0, [sp, #0x78]
100e11b30:     	ldr	x8, [x0, #0x8]
100e11b34:     	ldr	x8, [x8, #0x30]
100e11b38:     	blr	x8
100e11b3c:     	cbz	x28, 0x100e11b60 <_impl_backend$services$story_asset_local_extraction_route_service$$$function__4__parse_chunks+0x2220>
100e11b40:     	ldr	x8, [x28]
100e11b44:     	subs	x8, x8, #0x1
100e11b48:     	str	x8, [x28]
100e11b4c:     	b.ne	0x100e11b60 <_impl_backend$services$story_asset_local_extraction_route_service$$$function__4__parse_chunks+0x2220>
100e11b50:     	ldr	x8, [x28, #0x8]
100e11b54:     	ldr	x8, [x8, #0x30]
100e11b58:     	mov	x0, x28
100e11b5c:     	blr	x8
100e11b60:     	ldur	q0, [x29, #-0xa0]
100e11b64:     	stur	q0, [x29, #-0xc0]
100e11b68:     	ldur	x8, [x29, #-0x90]
100e11b6c:     	stur	x8, [x29, #-0xb0]
100e11b70:     	mov	w26, #0x39              ; =57
100e11b74:     	b	0x100e11c74 <_impl_backend$services$story_asset_local_extraction_route_service$$$function__4__parse_chunks+0x2334>
100e11b78:     	ldr	q0, [x21, #0x60]
100e11b7c:     	stur	q0, [x29, #-0xc0]
100e11b80:     	ldr	x8, [x21, #0x70]
100e11b84:     	stur	x8, [x29, #-0xb0]
100e11b88:     	stp	xzr, xzr, [x21, #0x68]
100e11b8c:     	str	xzr, [x21, #0x60]
100e11b90:     	mov	w26, #0x46              ; =70
100e11b94:     	b	0x100e11c64 <_impl_backend$services$story_asset_local_extraction_route_service$$$function__4__parse_chunks+0x2324>
100e11b98:     	mov	x0, x21
100e11b9c:     	mov	w1, #0x2                ; =2
100e11ba0:     	bl	0x102416350 <_MAKE_TUPLE_EMPTY>
100e11ba4:     	mov	x25, x0
100e11ba8:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100e11bac:     	ldr	x8, [x8, #0x388]
100e11bb0:     	ldr	x9, [x8]
100e11bb4:     	add	x9, x9, #0x1
100e11bb8:     	str	x9, [x8]
100e11bbc:     	str	x8, [x0, #0x18]
100e11bc0:     	mov	w8, #0x3b               ; =59
100e11bc4:     	ldr	x9, [sp, #0x80]
100e11bc8:     	str	w8, [x9, #0x28]
100e11bcc:     	adrp	x8, 0x102622000 <__MergedGlobals.111+0x168>
100e11bd0:     	add	x8, x8, #0x5b8
100e11bd4:     	ldr	x2, [x8]
100e11bd8:     	ldr	x8, [x8, #0x50]
100e11bdc:     	add	x3, x8, #0x18
100e11be0:     	mov	x0, x21
100e11be4:     	ldr	x1, [sp, #0xb0]
100e11be8:     	bl	0x102575604 <_CALL_METHOD_WITH_ARGS2>
100e11bec:     	cbz	x0, 0x100e1205c <_impl_backend$services$story_asset_local_extraction_route_service$$$function__4__parse_chunks+0x271c>
100e11bf0:     	mov	x22, x0
100e11bf4:     	b	0x100e122e8 <_impl_backend$services$story_asset_local_extraction_route_service$$$function__4__parse_chunks+0x29a8>
100e11bf8:     	ldr	x8, [x19, #0x8]
100e11bfc:     	ldr	x8, [x8, #0x30]
100e11c00:     	mov	x0, x19
100e11c04:     	blr	x8
100e11c08:     	mov	w26, #0x4a              ; =74
100e11c0c:     	b	0x100e11c64 <_impl_backend$services$story_asset_local_extraction_route_service$$$function__4__parse_chunks+0x2324>
100e11c10:     	ldr	q0, [x21, #0x60]
100e11c14:     	stur	q0, [x29, #-0xc0]
100e11c18:     	ldr	x8, [x21, #0x70]
100e11c1c:     	stur	x8, [x29, #-0xb0]
100e11c20:     	stp	xzr, xzr, [x21, #0x68]
100e11c24:     	str	xzr, [x21, #0x60]
100e11c28:     	ldr	x8, [x19]
100e11c2c:     	subs	x8, x8, #0x1
100e11c30:     	str	x8, [x19]
100e11c34:     	b.ne	0x100e11ff0 <_impl_backend$services$story_asset_local_extraction_route_service$$$function__4__parse_chunks+0x26b0>
100e11c38:     	ldr	x8, [x19, #0x8]
100e11c3c:     	ldr	x8, [x8, #0x30]
100e11c40:     	mov	x0, x19
100e11c44:     	b	0x100e120e4 <_impl_backend$services$story_asset_local_extraction_route_service$$$function__4__parse_chunks+0x27a4>
100e11c48:     	ldr	q0, [x21, #0x60]
100e11c4c:     	stur	q0, [x29, #-0xc0]
100e11c50:     	ldr	x8, [x21, #0x70]
100e11c54:     	stur	x8, [x29, #-0xb0]
100e11c58:     	str	xzr, [x21, #0x70]
100e11c5c:     	mov	w26, #0x3e              ; =62
100e11c60:     	stp	xzr, xzr, [x21, #0x60]
100e11c64:     	str	x23, [sp, #0x68]
100e11c68:     	ldr	x24, [sp, #0x60]
100e11c6c:     	str	x28, [sp, #0xa8]
100e11c70:     	ldr	x22, [sp, #0x78]
100e11c74:     	ldur	q0, [x29, #-0xc0]
100e11c78:     	stur	q0, [x29, #-0xe0]
100e11c7c:     	ldur	x8, [x29, #-0xb0]
100e11c80:     	stur	x8, [x29, #-0xd0]
100e11c84:     	stp	xzr, xzr, [x29, #-0xb8]
100e11c88:     	stur	xzr, [x29, #-0xc0]
100e11c8c:     	b	0x100e12474 <_impl_backend$services$story_asset_local_extraction_route_service$$$function__4__parse_chunks+0x2b34>
100e11c90:     	mov	x0, x21
100e11c94:     	mov	w1, #0x2                ; =2
100e11c98:     	bl	0x102416350 <_MAKE_TUPLE_EMPTY>
100e11c9c:     	mov	x25, x0
100e11ca0:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100e11ca4:     	ldr	x8, [x8, #0x388]
100e11ca8:     	ldr	x9, [x8]
100e11cac:     	add	x9, x9, #0x1
100e11cb0:     	str	x9, [x8]
100e11cb4:     	str	x8, [x0, #0x18]
100e11cb8:     	adrp	x8, 0x102622000 <__MergedGlobals.111+0x168>
100e11cbc:     	ldr	x2, [x8, #0x5b8]
100e11cc0:     	mov	x0, x21
100e11cc4:     	ldr	x1, [sp, #0xb0]
100e11cc8:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
100e11ccc:     	cbz	x0, 0x100e12194 <_impl_backend$services$story_asset_local_extraction_route_service$$$function__4__parse_chunks+0x2854>
100e11cd0:     	mov	x27, x0
100e11cd4:     	adrp	x8, 0x102622000 <__MergedGlobals.111+0x168>
100e11cd8:     	add	x8, x8, #0x5f0
100e11cdc:     	ldr	x9, [x8]
100e11ce0:     	str	x9, [sp, #0xa8]
100e11ce4:     	ldr	x24, [x8, #0x40]
100e11ce8:     	mov	x0, x21
100e11cec:     	mov	w1, #0x3                ; =3
100e11cf0:     	bl	0x102416350 <_MAKE_TUPLE_EMPTY>
100e11cf4:     	mov	x22, x0
100e11cf8:     	ldr	x8, [x24]
100e11cfc:     	add	x8, x8, #0x1
100e11d00:     	str	x8, [x24]
100e11d04:     	str	x24, [x0, #0x18]
100e11d08:     	ldr	x2, [x26, #0x48]
100e11d0c:     	mov	x0, x21
100e11d10:     	ldr	x1, [sp, #0x60]
100e11d14:     	bl	0x10241882c <_BUILTIN_FORMAT>
100e11d18:     	cbz	x0, 0x100e120f0 <_impl_backend$services$story_asset_local_extraction_route_service$$$function__4__parse_chunks+0x27b0>
100e11d1c:     	str	x0, [x22, #0x20]
100e11d20:     	adrp	x8, 0x102622000 <__MergedGlobals.111+0x168>
100e11d24:     	ldr	x8, [x8, #0x638]
100e11d28:     	ldr	x9, [x8]
100e11d2c:     	add	x9, x9, #0x1
100e11d30:     	str	x9, [x8]
100e11d34:     	str	x8, [x22, #0x28]
100e11d38:     	ldr	x0, [x26, #0x48]
100e11d3c:     	mov	x1, x22
100e11d40:     	bl	0x102592ee0 <dyld_stub_binder+0x102592ee0>
100e11d44:     	mov	x24, x0
100e11d48:     	ldr	x8, [x22]
100e11d4c:     	subs	x8, x8, #0x1
100e11d50:     	str	x8, [x22]
100e11d54:     	b.ne	0x100e11d68 <_impl_backend$services$story_asset_local_extraction_route_service$$$function__4__parse_chunks+0x2428>
100e11d58:     	ldr	x8, [x22, #0x8]
100e11d5c:     	ldr	x8, [x8, #0x30]
100e11d60:     	mov	x0, x22
100e11d64:     	blr	x8
100e11d68:     	mov	w8, #0x3f               ; =63
100e11d6c:     	ldr	x9, [sp, #0x80]
100e11d70:     	str	w8, [x9, #0x28]
100e11d74:     	ldr	x8, [sp, #0xa8]
100e11d78:     	stp	x8, x24, [x29, #-0x80]
100e11d7c:     	sub	x2, x29, #0x80
100e11d80:     	mov	x0, x21
100e11d84:     	mov	x1, x27
100e11d88:     	bl	0x10256ac34 <_CALL_FUNCTION_WITH_ARGS2>
100e11d8c:     	mov	x22, x0
100e11d90:     	ldr	x8, [x27]
100e11d94:     	subs	x8, x8, #0x1
100e11d98:     	str	x8, [x27]
100e11d9c:     	b.eq	0x100e12160 <_impl_backend$services$story_asset_local_extraction_route_service$$$function__4__parse_chunks+0x2820>
100e11da0:     	ldr	x8, [x24]
100e11da4:     	subs	x8, x8, #0x1
100e11da8:     	str	x8, [x24]
100e11dac:     	b.eq	0x100e12180 <_impl_backend$services$story_asset_local_extraction_route_service$$$function__4__parse_chunks+0x2840>
100e11db0:     	cbnz	x22, 0x100e122e0 <_impl_backend$services$story_asset_local_extraction_route_service$$$function__4__parse_chunks+0x29a0>
100e11db4:     	b	0x100e12194 <_impl_backend$services$story_asset_local_extraction_route_service$$$function__4__parse_chunks+0x2854>
100e11db8:     	mov	x0, x21
100e11dbc:     	mov	w1, #0x2                ; =2
100e11dc0:     	bl	0x102416350 <_MAKE_TUPLE_EMPTY>
100e11dc4:     	mov	x25, x0
100e11dc8:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100e11dcc:     	ldr	x8, [x8, #0x388]
100e11dd0:     	ldr	x9, [x8]
100e11dd4:     	add	x9, x9, #0x1
100e11dd8:     	str	x9, [x8]
100e11ddc:     	str	x8, [x0, #0x18]
100e11de0:     	adrp	x8, 0x102622000 <__MergedGlobals.111+0x168>
100e11de4:     	ldr	x2, [x8, #0x5b8]
100e11de8:     	mov	x0, x21
100e11dec:     	ldr	x1, [sp, #0xb0]
100e11df0:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
100e11df4:     	cbz	x0, 0x100e1234c <_impl_backend$services$story_asset_local_extraction_route_service$$$function__4__parse_chunks+0x2a0c>
100e11df8:     	mov	x19, x0
100e11dfc:     	adrp	x8, 0x102622000 <__MergedGlobals.111+0x168>
100e11e00:     	add	x8, x8, #0x5f0
100e11e04:     	ldr	x9, [x8]
100e11e08:     	str	x9, [sp, #0xa8]
100e11e0c:     	ldr	x24, [x8, #0x40]
100e11e10:     	mov	x0, x21
100e11e14:     	mov	w1, #0x5                ; =5
100e11e18:     	bl	0x102416350 <_MAKE_TUPLE_EMPTY>
100e11e1c:     	mov	x22, x0
100e11e20:     	ldr	x8, [x24]
100e11e24:     	add	x8, x8, #0x1
100e11e28:     	str	x8, [x24]
100e11e2c:     	str	x24, [x0, #0x18]
100e11e30:     	ldr	x2, [x26, #0x48]
100e11e34:     	mov	x0, x21
100e11e38:     	ldr	x1, [sp, #0x60]
100e11e3c:     	bl	0x10241882c <_BUILTIN_FORMAT>
100e11e40:     	cbz	x0, 0x100e12140 <_impl_backend$services$story_asset_local_extraction_route_service$$$function__4__parse_chunks+0x2800>
100e11e44:     	str	x0, [x22, #0x20]
100e11e48:     	adrp	x8, 0x102622000 <__MergedGlobals.111+0x168>
100e11e4c:     	ldr	x8, [x8, #0x648]
100e11e50:     	ldr	x9, [x8]
100e11e54:     	add	x9, x9, #0x1
100e11e58:     	str	x9, [x8]
100e11e5c:     	str	x8, [x22, #0x28]
100e11e60:     	bl	0x100e130a8 <_module_var_accessor_backend$services$story_asset_local_extraction_route_service$STORY_ASSET_LOCAL_MAX_CHUNK_CHARACTERS>
100e11e64:     	cbz	x0, 0x100e128d8 <_impl_backend$services$story_asset_local_extraction_route_service$$$function__4__parse_chunks+0x2f98>
100e11e68:     	mov	x1, x0
100e11e6c:     	ldr	x2, [x26, #0x48]
100e11e70:     	mov	x0, x21
100e11e74:     	bl	0x10241882c <_BUILTIN_FORMAT>
100e11e78:     	cbz	x0, 0x100e121d4 <_impl_backend$services$story_asset_local_extraction_route_service$$$function__4__parse_chunks+0x2894>
100e11e7c:     	str	x0, [x22, #0x30]
100e11e80:     	adrp	x8, 0x102622000 <__MergedGlobals.111+0x168>
100e11e84:     	ldr	x8, [x8, #0x650]
100e11e88:     	ldr	x9, [x8]
100e11e8c:     	add	x9, x9, #0x1
100e11e90:     	str	x9, [x8]
100e11e94:     	str	x8, [x22, #0x38]
100e11e98:     	ldr	x0, [x26, #0x48]
100e11e9c:     	mov	x1, x22
100e11ea0:     	bl	0x102592ee0 <dyld_stub_binder+0x102592ee0>
100e11ea4:     	mov	x24, x0
100e11ea8:     	ldr	x8, [x22]
100e11eac:     	subs	x8, x8, #0x1
100e11eb0:     	str	x8, [x22]
100e11eb4:     	b.ne	0x100e11ec8 <_impl_backend$services$story_asset_local_extraction_route_service$$$function__4__parse_chunks+0x2588>
100e11eb8:     	ldr	x8, [x22, #0x8]
100e11ebc:     	ldr	x8, [x8, #0x30]
100e11ec0:     	mov	x0, x22
100e11ec4:     	blr	x8
100e11ec8:     	mov	w8, #0x41               ; =65
100e11ecc:     	ldr	x9, [sp, #0x80]
100e11ed0:     	str	w8, [x9, #0x28]
100e11ed4:     	ldr	x8, [sp, #0xa8]
100e11ed8:     	stp	x8, x24, [x29, #-0x80]
100e11edc:     	sub	x2, x29, #0x80
100e11ee0:     	mov	x0, x21
100e11ee4:     	mov	x1, x19
100e11ee8:     	bl	0x10256ac34 <_CALL_FUNCTION_WITH_ARGS2>
100e11eec:     	mov	x22, x0
100e11ef0:     	ldr	x8, [x19]
100e11ef4:     	subs	x8, x8, #0x1
100e11ef8:     	str	x8, [x19]
100e11efc:     	b.eq	0x100e122ac <_impl_backend$services$story_asset_local_extraction_route_service$$$function__4__parse_chunks+0x296c>
100e11f00:     	ldr	x8, [x24]
100e11f04:     	subs	x8, x8, #0x1
100e11f08:     	str	x8, [x24]
100e11f0c:     	b.eq	0x100e122cc <_impl_backend$services$story_asset_local_extraction_route_service$$$function__4__parse_chunks+0x298c>
100e11f10:     	cbnz	x22, 0x100e122e0 <_impl_backend$services$story_asset_local_extraction_route_service$$$function__4__parse_chunks+0x29a0>
100e11f14:     	b	0x100e1234c <_impl_backend$services$story_asset_local_extraction_route_service$$$function__4__parse_chunks+0x2a0c>
100e11f18:     	adrp	x8, 0x102622000 <__MergedGlobals.111+0x168>
100e11f1c:     	ldr	x2, [x8, #0x658]
100e11f20:     	sub	x1, x29, #0xc0
100e11f24:     	mov	x0, x21
100e11f28:     	bl	0x10240f32c <_FORMAT_UNBOUND_LOCAL_ERROR>
100e11f2c:     	ldur	x8, [x29, #-0xc0]
100e11f30:     	adrp	x9, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100e11f34:     	ldr	x9, [x9, #0x388]
100e11f38:     	cmp	x8, x9
100e11f3c:     	b.eq	0x100e11f5c <_impl_backend$services$story_asset_local_extraction_route_service$$$function__4__parse_chunks+0x261c>
100e11f40:     	cbz	x8, 0x100e11f5c <_impl_backend$services$story_asset_local_extraction_route_service$$$function__4__parse_chunks+0x261c>
100e11f44:     	sub	x8, x29, #0xc0
100e11f48:     	sub	x1, x29, #0xc0
100e11f4c:     	orr	x2, x8, #0x8
100e11f50:     	add	x3, x8, #0x10
100e11f54:     	mov	x0, x21
100e11f58:     	bl	0x10240f500 <_Nuitka_Err_NormalizeException>
100e11f5c:     	ldur	x1, [x29, #-0xb8]
100e11f60:     	ldr	x0, [x21, #0x140]
100e11f64:     	bl	0x100e131cc <_CHAIN_EXCEPTION>
100e11f68:     	mov	w26, #0x46              ; =70
100e11f6c:     	b	0x100e11c64 <_impl_backend$services$story_asset_local_extraction_route_service$$$function__4__parse_chunks+0x2324>
100e11f70:     	adrp	x8, 0x102622000 <__MergedGlobals.111+0x168>
100e11f74:     	ldr	x2, [x8, #0x660]
100e11f78:     	sub	x1, x29, #0xc0
100e11f7c:     	mov	x0, x21
100e11f80:     	bl	0x10240f32c <_FORMAT_UNBOUND_LOCAL_ERROR>
100e11f84:     	ldur	x8, [x29, #-0xc0]
100e11f88:     	adrp	x9, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100e11f8c:     	ldr	x9, [x9, #0x388]
100e11f90:     	cmp	x8, x9
100e11f94:     	b.eq	0x100e11fb4 <_impl_backend$services$story_asset_local_extraction_route_service$$$function__4__parse_chunks+0x2674>
100e11f98:     	cbz	x8, 0x100e11fb4 <_impl_backend$services$story_asset_local_extraction_route_service$$$function__4__parse_chunks+0x2674>
100e11f9c:     	sub	x8, x29, #0xc0
100e11fa0:     	sub	x1, x29, #0xc0
100e11fa4:     	orr	x2, x8, #0x8
100e11fa8:     	add	x3, x8, #0x10
100e11fac:     	mov	x0, x21
100e11fb0:     	bl	0x10240f500 <_Nuitka_Err_NormalizeException>
100e11fb4:     	ldur	x1, [x29, #-0xb8]
100e11fb8:     	ldr	x0, [x21, #0x140]
100e11fbc:     	bl	0x100e131cc <_CHAIN_EXCEPTION>
100e11fc0:     	mov	w26, #0x47              ; =71
100e11fc4:     	b	0x100e11c64 <_impl_backend$services$story_asset_local_extraction_route_service$$$function__4__parse_chunks+0x2324>
100e11fc8:     	ldr	q0, [x21, #0x60]
100e11fcc:     	stur	q0, [x29, #-0xc0]
100e11fd0:     	ldr	x8, [x21, #0x70]
100e11fd4:     	stur	x8, [x29, #-0xb0]
100e11fd8:     	stp	xzr, xzr, [x21, #0x68]
100e11fdc:     	str	xzr, [x21, #0x60]
100e11fe0:     	ldr	x8, [x22]
100e11fe4:     	subs	x8, x8, #0x1
100e11fe8:     	str	x8, [x22]
100e11fec:     	b.eq	0x100e120d8 <_impl_backend$services$story_asset_local_extraction_route_service$$$function__4__parse_chunks+0x2798>
100e11ff0:     	mov	w26, #0x3c              ; =60
100e11ff4:     	b	0x100e11c6c <_impl_backend$services$story_asset_local_extraction_route_service$$$function__4__parse_chunks+0x232c>
100e11ff8:     	adrp	x8, 0x102622000 <__MergedGlobals.111+0x168>
100e11ffc:     	ldr	x2, [x8, #0x5e8]
100e12000:     	sub	x1, x29, #0xc0
100e12004:     	ldr	x0, [sp, #0xc8]
100e12008:     	bl	0x10256ea78 <_RAISE_CURRENT_EXCEPTION_NAME_ERROR>
100e1200c:     	ldr	x8, [x20]
100e12010:     	subs	x8, x8, #0x1
100e12014:     	str	x8, [x20]
100e12018:     	b.ne	0x100e11020 <_impl_backend$services$story_asset_local_extraction_route_service$$$function__4__parse_chunks+0x16e0>
100e1201c:     	b	0x100e11010 <_impl_backend$services$story_asset_local_extraction_route_service$$$function__4__parse_chunks+0x16d0>
100e12020:     	ldr	q0, [x21, #0x60]
100e12024:     	stur	q0, [x29, #-0xc0]
100e12028:     	ldr	x8, [x21, #0x70]
100e1202c:     	stur	x8, [x29, #-0xb0]
100e12030:     	stp	xzr, xzr, [x21, #0x68]
100e12034:     	str	xzr, [x21, #0x60]
100e12038:     	ldr	x8, [x19]
100e1203c:     	subs	x8, x8, #0x1
100e12040:     	str	x8, [x19]
100e12044:     	b.ne	0x100e119c0 <_impl_backend$services$story_asset_local_extraction_route_service$$$function__4__parse_chunks+0x2080>
100e12048:     	ldr	x8, [x19, #0x8]
100e1204c:     	ldr	x8, [x8, #0x30]
100e12050:     	mov	x0, x19
100e12054:     	blr	x8
100e12058:     	b	0x100e119c0 <_impl_backend$services$story_asset_local_extraction_route_service$$$function__4__parse_chunks+0x2080>
100e1205c:     	ldr	q0, [x21, #0x60]
100e12060:     	stur	q0, [x29, #-0xc0]
100e12064:     	ldr	x8, [x21, #0x70]
100e12068:     	stur	x8, [x29, #-0xb0]
100e1206c:     	stp	xzr, xzr, [x21, #0x68]
100e12070:     	str	xzr, [x21, #0x60]
100e12074:     	ldr	x8, [x25]
100e12078:     	subs	x8, x8, #0x1
100e1207c:     	str	x8, [x25]
100e12080:     	b.ne	0x100e12094 <_impl_backend$services$story_asset_local_extraction_route_service$$$function__4__parse_chunks+0x2754>
100e12084:     	ldr	x8, [x25, #0x8]
100e12088:     	ldr	x8, [x8, #0x30]
100e1208c:     	mov	x0, x25
100e12090:     	blr	x8
100e12094:     	mov	w26, #0x3b              ; =59
100e12098:     	b	0x100e11c6c <_impl_backend$services$story_asset_local_extraction_route_service$$$function__4__parse_chunks+0x232c>
100e1209c:     	ldr	q0, [x21, #0x60]
100e120a0:     	stur	q0, [x29, #-0xc0]
100e120a4:     	ldr	x8, [x21, #0x70]
100e120a8:     	stur	x8, [x29, #-0xb0]
100e120ac:     	stp	xzr, xzr, [x21, #0x68]
100e120b0:     	str	xzr, [x21, #0x60]
100e120b4:     	ldr	x8, [x24]
100e120b8:     	subs	x8, x8, #0x1
100e120bc:     	str	x8, [x24]
100e120c0:     	b.ne	0x100e119e0 <_impl_backend$services$story_asset_local_extraction_route_service$$$function__4__parse_chunks+0x20a0>
100e120c4:     	ldr	x8, [x24, #0x8]
100e120c8:     	ldr	x8, [x8, #0x30]
100e120cc:     	mov	x0, x24
100e120d0:     	blr	x8
100e120d4:     	b	0x100e119e0 <_impl_backend$services$story_asset_local_extraction_route_service$$$function__4__parse_chunks+0x20a0>
100e120d8:     	ldr	x8, [x22, #0x8]
100e120dc:     	ldr	x8, [x8, #0x30]
100e120e0:     	mov	x0, x22
100e120e4:     	blr	x8
100e120e8:     	mov	w26, #0x3c              ; =60
100e120ec:     	b	0x100e11c6c <_impl_backend$services$story_asset_local_extraction_route_service$$$function__4__parse_chunks+0x232c>
100e120f0:     	ldr	q0, [x21, #0x60]
100e120f4:     	stur	q0, [x29, #-0xc0]
100e120f8:     	ldr	x8, [x21, #0x70]
100e120fc:     	stur	x8, [x29, #-0xb0]
100e12100:     	stp	xzr, xzr, [x21, #0x68]
100e12104:     	str	xzr, [x21, #0x60]
100e12108:     	ldr	x8, [x27]
100e1210c:     	subs	x8, x8, #0x1
100e12110:     	str	x8, [x27]
100e12114:     	b.eq	0x100e12268 <_impl_backend$services$story_asset_local_extraction_route_service$$$function__4__parse_chunks+0x2928>
100e12118:     	ldr	x8, [x22]
100e1211c:     	subs	x8, x8, #0x1
100e12120:     	str	x8, [x22]
100e12124:     	b.eq	0x100e12288 <_impl_backend$services$story_asset_local_extraction_route_service$$$function__4__parse_chunks+0x2948>
100e12128:     	ldr	x8, [x25]
100e1212c:     	subs	x8, x8, #0x1
100e12130:     	str	x8, [x25]
100e12134:     	b.eq	0x100e121bc <_impl_backend$services$story_asset_local_extraction_route_service$$$function__4__parse_chunks+0x287c>
100e12138:     	mov	w26, #0x3f              ; =63
100e1213c:     	b	0x100e11c64 <_impl_backend$services$story_asset_local_extraction_route_service$$$function__4__parse_chunks+0x2324>
100e12140:     	ldr	q0, [x21, #0x60]
100e12144:     	stur	q0, [x29, #-0xc0]
100e12148:     	ldr	x8, [x21, #0x70]
100e1214c:     	stur	x8, [x29, #-0xb0]
100e12150:     	stp	xzr, xzr, [x21, #0x68]
100e12154:     	str	xzr, [x21, #0x60]
100e12158:     	mov	w26, #0x43              ; =67
100e1215c:     	b	0x100e121f0 <_impl_backend$services$story_asset_local_extraction_route_service$$$function__4__parse_chunks+0x28b0>
100e12160:     	ldr	x8, [x27, #0x8]
100e12164:     	ldr	x8, [x8, #0x30]
100e12168:     	mov	x0, x27
100e1216c:     	blr	x8
100e12170:     	ldr	x8, [x24]
100e12174:     	subs	x8, x8, #0x1
100e12178:     	str	x8, [x24]
100e1217c:     	b.ne	0x100e11db0 <_impl_backend$services$story_asset_local_extraction_route_service$$$function__4__parse_chunks+0x2470>
100e12180:     	ldr	x8, [x24, #0x8]
100e12184:     	ldr	x8, [x8, #0x30]
100e12188:     	mov	x0, x24
100e1218c:     	blr	x8
100e12190:     	cbnz	x22, 0x100e122e0 <_impl_backend$services$story_asset_local_extraction_route_service$$$function__4__parse_chunks+0x29a0>
100e12194:     	ldr	q0, [x21, #0x60]
100e12198:     	stur	q0, [x29, #-0xc0]
100e1219c:     	ldr	x8, [x21, #0x70]
100e121a0:     	stur	x8, [x29, #-0xb0]
100e121a4:     	stp	xzr, xzr, [x21, #0x68]
100e121a8:     	str	xzr, [x21, #0x60]
100e121ac:     	ldr	x8, [x25]
100e121b0:     	subs	x8, x8, #0x1
100e121b4:     	str	x8, [x25]
100e121b8:     	b.ne	0x100e12138 <_impl_backend$services$story_asset_local_extraction_route_service$$$function__4__parse_chunks+0x27f8>
100e121bc:     	ldr	x8, [x25, #0x8]
100e121c0:     	ldr	x8, [x8, #0x30]
100e121c4:     	mov	x0, x25
100e121c8:     	blr	x8
100e121cc:     	mov	w26, #0x3f              ; =63
100e121d0:     	b	0x100e11c64 <_impl_backend$services$story_asset_local_extraction_route_service$$$function__4__parse_chunks+0x2324>
100e121d4:     	ldr	q0, [x21, #0x60]
100e121d8:     	stur	q0, [x29, #-0xc0]
100e121dc:     	ldr	x8, [x21, #0x70]
100e121e0:     	stur	x8, [x29, #-0xb0]
100e121e4:     	stp	xzr, xzr, [x21, #0x68]
100e121e8:     	str	xzr, [x21, #0x60]
100e121ec:     	mov	w26, #0x44              ; =68
100e121f0:     	ldr	x8, [x19]
100e121f4:     	subs	x8, x8, #0x1
100e121f8:     	str	x8, [x19]
100e121fc:     	b.eq	0x100e12224 <_impl_backend$services$story_asset_local_extraction_route_service$$$function__4__parse_chunks+0x28e4>
100e12200:     	ldr	x8, [x22]
100e12204:     	subs	x8, x8, #0x1
100e12208:     	str	x8, [x22]
100e1220c:     	b.eq	0x100e12244 <_impl_backend$services$story_asset_local_extraction_route_service$$$function__4__parse_chunks+0x2904>
100e12210:     	ldr	x8, [x25]
100e12214:     	subs	x8, x8, #0x1
100e12218:     	str	x8, [x25]
100e1221c:     	b.ne	0x100e11c64 <_impl_backend$services$story_asset_local_extraction_route_service$$$function__4__parse_chunks+0x2324>
100e12220:     	b	0x100e12378 <_impl_backend$services$story_asset_local_extraction_route_service$$$function__4__parse_chunks+0x2a38>
100e12224:     	ldr	x8, [x19, #0x8]
100e12228:     	ldr	x8, [x8, #0x30]
100e1222c:     	mov	x0, x19
100e12230:     	blr	x8
100e12234:     	ldr	x8, [x22]
100e12238:     	subs	x8, x8, #0x1
100e1223c:     	str	x8, [x22]
100e12240:     	b.ne	0x100e12210 <_impl_backend$services$story_asset_local_extraction_route_service$$$function__4__parse_chunks+0x28d0>
100e12244:     	ldr	x8, [x22, #0x8]
100e12248:     	ldr	x8, [x8, #0x30]
100e1224c:     	mov	x0, x22
100e12250:     	blr	x8
100e12254:     	ldr	x8, [x25]
100e12258:     	subs	x8, x8, #0x1
100e1225c:     	str	x8, [x25]
100e12260:     	b.ne	0x100e11c64 <_impl_backend$services$story_asset_local_extraction_route_service$$$function__4__parse_chunks+0x2324>
100e12264:     	b	0x100e12378 <_impl_backend$services$story_asset_local_extraction_route_service$$$function__4__parse_chunks+0x2a38>
100e12268:     	ldr	x8, [x27, #0x8]
100e1226c:     	ldr	x8, [x8, #0x30]
100e12270:     	mov	x0, x27
100e12274:     	blr	x8
100e12278:     	ldr	x8, [x22]
100e1227c:     	subs	x8, x8, #0x1
100e12280:     	str	x8, [x22]
100e12284:     	b.ne	0x100e12128 <_impl_backend$services$story_asset_local_extraction_route_service$$$function__4__parse_chunks+0x27e8>
100e12288:     	ldr	x8, [x22, #0x8]
100e1228c:     	ldr	x8, [x8, #0x30]
100e12290:     	mov	x0, x22
100e12294:     	blr	x8
100e12298:     	ldr	x8, [x25]
100e1229c:     	subs	x8, x8, #0x1
100e122a0:     	str	x8, [x25]
100e122a4:     	b.ne	0x100e12138 <_impl_backend$services$story_asset_local_extraction_route_service$$$function__4__parse_chunks+0x27f8>
100e122a8:     	b	0x100e121bc <_impl_backend$services$story_asset_local_extraction_route_service$$$function__4__parse_chunks+0x287c>
100e122ac:     	ldr	x8, [x19, #0x8]
100e122b0:     	ldr	x8, [x8, #0x30]
100e122b4:     	mov	x0, x19
100e122b8:     	blr	x8
100e122bc:     	ldr	x8, [x24]
100e122c0:     	subs	x8, x8, #0x1
100e122c4:     	str	x8, [x24]
100e122c8:     	b.ne	0x100e11f10 <_impl_backend$services$story_asset_local_extraction_route_service$$$function__4__parse_chunks+0x25d0>
100e122cc:     	ldr	x8, [x24, #0x8]
100e122d0:     	ldr	x8, [x8, #0x30]
100e122d4:     	mov	x0, x24
100e122d8:     	blr	x8
100e122dc:     	cbz	x22, 0x100e1234c <_impl_backend$services$story_asset_local_extraction_route_service$$$function__4__parse_chunks+0x2a0c>
100e122e0:     	str	x23, [sp, #0x68]
100e122e4:     	ldr	x24, [sp, #0x60]
100e122e8:     	str	x22, [x25, #0x20]
100e122ec:     	ldr	x9, [sp, #0x70]
100e122f0:     	ldr	x8, [x9]
100e122f4:     	subs	x8, x8, #0x1
100e122f8:     	str	x8, [x9]
100e122fc:     	b.ne	0x100e12310 <_impl_backend$services$story_asset_local_extraction_route_service$$$function__4__parse_chunks+0x29d0>
100e12300:     	ldr	x0, [sp, #0x70]
100e12304:     	ldr	x8, [x0, #0x8]
100e12308:     	ldr	x8, [x8, #0x30]
100e1230c:     	blr	x8
100e12310:     	ldr	x9, [sp, #0x88]
100e12314:     	ldr	x8, [x9]
100e12318:     	subs	x8, x8, #0x1
100e1231c:     	str	x8, [x9]
100e12320:     	b.ne	0x100e12334 <_impl_backend$services$story_asset_local_extraction_route_service$$$function__4__parse_chunks+0x29f4>
100e12324:     	ldr	x0, [sp, #0x88]
100e12328:     	ldr	x8, [x0, #0x8]
100e1232c:     	ldr	x8, [x8, #0x30]
100e12330:     	blr	x8
100e12334:     	ldr	x26, [sp, #0xb0]
100e12338:     	ldr	x27, [sp, #0x90]
100e1233c:     	ldr	x19, [sp, #0xc0]
100e12340:     	ldr	x22, [sp, #0x68]
100e12344:     	ldr	x23, [sp, #0x78]
100e12348:     	b	0x100e1051c <_impl_backend$services$story_asset_local_extraction_route_service$$$function__4__parse_chunks+0xbdc>
100e1234c:     	ldr	q0, [x21, #0x60]
100e12350:     	stur	q0, [x29, #-0xc0]
100e12354:     	ldr	x8, [x21, #0x70]
100e12358:     	stur	x8, [x29, #-0xb0]
100e1235c:     	stp	xzr, xzr, [x21, #0x68]
100e12360:     	str	xzr, [x21, #0x60]
100e12364:     	mov	w26, #0x41              ; =65
100e12368:     	ldr	x8, [x25]
100e1236c:     	subs	x8, x8, #0x1
100e12370:     	str	x8, [x25]
100e12374:     	b.ne	0x100e11c64 <_impl_backend$services$story_asset_local_extraction_route_service$$$function__4__parse_chunks+0x2324>
100e12378:     	ldr	x8, [x25, #0x8]
100e1237c:     	ldr	x8, [x8, #0x30]
100e12380:     	mov	x0, x25
100e12384:     	blr	x8
100e12388:     	b	0x100e11c64 <_impl_backend$services$story_asset_local_extraction_route_service$$$function__4__parse_chunks+0x2324>
100e1238c:     	adrp	x0, 0x102599000 <dyld_stub_binder+0x102599000>
100e12390:     	add	x0, x0, #0x9c7
100e12394:     	ldr	x1, [sp, #0x88]
100e12398:     	bl	0x102406f00 <_SET_CURRENT_EXCEPTION_TYPE_COMPLAINT>
100e1239c:     	mov	x0, x21
100e123a0:     	bl	0x100e12d9c <_CHECK_AND_CLEAR_STOP_ITERATION_OCCURRED>
100e123a4:     	tbz	w0, #0x0, 0x100e12440 <_impl_backend$services$story_asset_local_extraction_route_service$$$function__4__parse_chunks+0x2b00>
100e123a8:     	cbz	x19, 0x100e123cc <_impl_backend$services$story_asset_local_extraction_route_service$$$function__4__parse_chunks+0x2a8c>
100e123ac:     	ldr	x8, [x19]
100e123b0:     	subs	x8, x8, #0x1
100e123b4:     	str	x8, [x19]
100e123b8:     	b.ne	0x100e123cc <_impl_backend$services$story_asset_local_extraction_route_service$$$function__4__parse_chunks+0x2a8c>
100e123bc:     	ldr	x8, [x19, #0x8]
100e123c0:     	ldr	x8, [x8, #0x30]
100e123c4:     	mov	x0, x19
100e123c8:     	blr	x8
100e123cc:     	ldr	x9, [sp, #0x88]
100e123d0:     	ldr	x8, [x9]
100e123d4:     	subs	x8, x8, #0x1
100e123d8:     	str	x8, [x9]
100e123dc:     	b.ne	0x100e123f0 <_impl_backend$services$story_asset_local_extraction_route_service$$$function__4__parse_chunks+0x2ab0>
100e123e0:     	ldr	x0, [sp, #0x88]
100e123e4:     	ldr	x8, [x0, #0x8]
100e123e8:     	ldr	x8, [x8, #0x30]
100e123ec:     	blr	x8
100e123f0:     	ldr	x8, [sp, #0x98]
100e123f4:     	cbz	x8, 0x100e124f8 <_impl_backend$services$story_asset_local_extraction_route_service$$$function__4__parse_chunks+0x2bb8>
100e123f8:     	bl	0x100e13338 <_module_var_accessor_backend$services$story_asset_local_extraction_route_service$STORY_ASSET_LOCAL_MAX_TOTAL_CHARACTERS>
100e123fc:     	cbz	x0, 0x100e12898 <_impl_backend$services$story_asset_local_extraction_route_service$$$function__4__parse_chunks+0x2f58>
100e12400:     	mov	x1, x0
100e12404:     	ldr	x0, [sp, #0x98]
100e12408:     	bl	0x102587508 <_RICH_COMPARE_GT_NBOOL_OBJECT_OBJECT>
100e1240c:     	cmp	w0, #0x1
100e12410:     	b.eq	0x100e12574 <_impl_backend$services$story_asset_local_extraction_route_service$$$function__4__parse_chunks+0x2c34>
100e12414:     	cmn	w0, #0x1
100e12418:     	b.ne	0x100e126a0 <_impl_backend$services$story_asset_local_extraction_route_service$$$function__4__parse_chunks+0x2d60>
100e1241c:     	ldr	q0, [x21, #0x60]
100e12420:     	stur	q0, [x29, #-0xc0]
100e12424:     	ldr	x8, [x21, #0x70]
100e12428:     	stur	x8, [x29, #-0xb0]
100e1242c:     	stp	xzr, xzr, [x21, #0x68]
100e12430:     	str	xzr, [x21, #0x60]
100e12434:     	mov	w1, #0x4e               ; =78
100e12438:     	ldp	x10, x9, [sp, #0x98]
100e1243c:     	b	0x100e12554 <_impl_backend$services$story_asset_local_extraction_route_service$$$function__4__parse_chunks+0x2c14>
100e12440:     	ldr	q0, [x21, #0x60]
100e12444:     	stur	q0, [x29, #-0xc0]
100e12448:     	ldr	x8, [x21, #0x70]
100e1244c:     	stp	xzr, xzr, [x21, #0x68]
100e12450:     	str	xzr, [x21, #0x60]
100e12454:     	stur	x8, [x29, #-0xd0]
100e12458:     	ldur	q0, [x29, #-0xc0]
100e1245c:     	stur	q0, [x29, #-0xe0]
100e12460:     	stp	xzr, xzr, [x29, #-0xb8]
100e12464:     	stur	xzr, [x29, #-0xc0]
100e12468:     	mov	w26, #0x39              ; =57
100e1246c:     	str	x19, [sp, #0x70]
100e12470:     	cbz	x19, 0x100e12498 <_impl_backend$services$story_asset_local_extraction_route_service$$$function__4__parse_chunks+0x2b58>
100e12474:     	ldr	x9, [sp, #0x70]
100e12478:     	ldr	x8, [x9]
100e1247c:     	subs	x8, x8, #0x1
100e12480:     	str	x8, [x9]
100e12484:     	b.ne	0x100e12498 <_impl_backend$services$story_asset_local_extraction_route_service$$$function__4__parse_chunks+0x2b58>
100e12488:     	ldr	x0, [sp, #0x70]
100e1248c:     	ldr	x8, [x0, #0x8]
100e12490:     	ldr	x8, [x8, #0x30]
100e12494:     	blr	x8
100e12498:     	ldr	x9, [sp, #0x88]
100e1249c:     	ldr	x8, [x9]
100e124a0:     	subs	x8, x8, #0x1
100e124a4:     	str	x8, [x9]
100e124a8:     	b.ne	0x100e124bc <_impl_backend$services$story_asset_local_extraction_route_service$$$function__4__parse_chunks+0x2b7c>
100e124ac:     	ldr	x0, [sp, #0x88]
100e124b0:     	ldr	x8, [x0, #0x8]
100e124b4:     	ldr	x8, [x8, #0x30]
100e124b8:     	blr	x8
100e124bc:     	ldur	q0, [x29, #-0xe0]
100e124c0:     	stur	q0, [x29, #-0xc0]
100e124c4:     	ldur	x8, [x29, #-0xd0]
100e124c8:     	stur	x8, [x29, #-0xb0]
100e124cc:     	ldp	x10, x9, [sp, #0x98]
100e124d0:     	ldr	x27, [sp, #0x90]
100e124d4:     	ldr	x19, [sp, #0xc0]
100e124d8:     	mov	x11, x20
100e124dc:     	ldr	x12, [sp, #0x68]
100e124e0:     	mov	x13, x24
100e124e4:     	ldr	x14, [sp, #0xa8]
100e124e8:     	mov	x28, x22
100e124ec:     	ldr	x23, [sp, #0x80]
100e124f0:     	mov	x1, x26
100e124f4:     	b	0x100e10900 <_impl_backend$services$story_asset_local_extraction_route_service$$$function__4__parse_chunks+0xfc0>
100e124f8:     	adrp	x8, 0x102622000 <__MergedGlobals.111+0x168>
100e124fc:     	ldr	x2, [x8, #0x658]
100e12500:     	sub	x1, x29, #0xc0
100e12504:     	mov	x0, x21
100e12508:     	bl	0x10240f32c <_FORMAT_UNBOUND_LOCAL_ERROR>
100e1250c:     	ldur	x8, [x29, #-0xc0]
100e12510:     	adrp	x9, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100e12514:     	ldr	x9, [x9, #0x388]
100e12518:     	cmp	x8, x9
100e1251c:     	b.eq	0x100e1253c <_impl_backend$services$story_asset_local_extraction_route_service$$$function__4__parse_chunks+0x2bfc>
100e12520:     	cbz	x8, 0x100e1253c <_impl_backend$services$story_asset_local_extraction_route_service$$$function__4__parse_chunks+0x2bfc>
100e12524:     	sub	x8, x29, #0xc0
100e12528:     	sub	x1, x29, #0xc0
100e1252c:     	orr	x2, x8, #0x8
100e12530:     	add	x3, x8, #0x10
100e12534:     	mov	x0, x21
100e12538:     	bl	0x10240f500 <_Nuitka_Err_NormalizeException>
100e1253c:     	ldur	x1, [x29, #-0xb8]
100e12540:     	ldr	x0, [x21, #0x140]
100e12544:     	bl	0x100e131cc <_CHAIN_EXCEPTION>
100e12548:     	mov	x10, #0x0               ; =0
100e1254c:     	mov	w1, #0x4e               ; =78
100e12550:     	ldr	x9, [sp, #0xa0]
100e12554:     	ldr	x27, [sp, #0x90]
100e12558:     	ldr	x19, [sp, #0xc0]
100e1255c:     	mov	x11, x20
100e12560:     	ldr	x12, [sp, #0x68]
100e12564:     	mov	x13, x24
100e12568:     	ldr	x14, [sp, #0xa8]
100e1256c:     	mov	x28, x22
100e12570:     	b	0x100e1197c <_impl_backend$services$story_asset_local_extraction_route_service$$$function__4__parse_chunks+0x203c>
100e12574:     	mov	x0, x21
100e12578:     	mov	w1, #0x2                ; =2
100e1257c:     	bl	0x102416350 <_MAKE_TUPLE_EMPTY>
100e12580:     	mov	x25, x0
100e12584:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100e12588:     	ldr	x8, [x8, #0x388]
100e1258c:     	ldr	x9, [x8]
100e12590:     	add	x9, x9, #0x1
100e12594:     	str	x9, [x8]
100e12598:     	str	x8, [x0, #0x18]
100e1259c:     	adrp	x8, 0x102622000 <__MergedGlobals.111+0x168>
100e125a0:     	ldr	x2, [x8, #0x5b8]
100e125a4:     	mov	x0, x21
100e125a8:     	ldr	x1, [sp, #0xb0]
100e125ac:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
100e125b0:     	cbz	x0, 0x100e127ec <_impl_backend$services$story_asset_local_extraction_route_service$$$function__4__parse_chunks+0x2eac>
100e125b4:     	mov	x19, x0
100e125b8:     	adrp	x8, 0x102622000 <__MergedGlobals.111+0x168>
100e125bc:     	add	x8, x8, #0x5f0
100e125c0:     	ldr	x27, [x8]
100e125c4:     	ldr	x28, [x8, #0xa0]
100e125c8:     	mov	x0, x21
100e125cc:     	mov	w1, #0x3                ; =3
100e125d0:     	bl	0x102416350 <_MAKE_TUPLE_EMPTY>
100e125d4:     	mov	x23, x0
100e125d8:     	ldr	x8, [x28]
100e125dc:     	add	x8, x8, #0x1
100e125e0:     	str	x8, [x28]
100e125e4:     	str	x28, [x0, #0x18]
100e125e8:     	bl	0x100e13338 <_module_var_accessor_backend$services$story_asset_local_extraction_route_service$STORY_ASSET_LOCAL_MAX_TOTAL_CHARACTERS>
100e125ec:     	cbz	x0, 0x100e128b0 <_impl_backend$services$story_asset_local_extraction_route_service$$$function__4__parse_chunks+0x2f70>
100e125f0:     	mov	x1, x0
100e125f4:     	ldr	x2, [x26, #0x48]
100e125f8:     	mov	x0, x21
100e125fc:     	bl	0x10241882c <_BUILTIN_FORMAT>
100e12600:     	cbz	x0, 0x100e12758 <_impl_backend$services$story_asset_local_extraction_route_service$$$function__4__parse_chunks+0x2e18>
100e12604:     	str	x0, [x23, #0x20]
100e12608:     	adrp	x8, 0x102622000 <__MergedGlobals.111+0x168>
100e1260c:     	ldr	x8, [x8, #0x650]
100e12610:     	ldr	x9, [x8]
100e12614:     	add	x9, x9, #0x1
100e12618:     	str	x9, [x8]
100e1261c:     	str	x8, [x23, #0x28]
100e12620:     	ldr	x0, [x26, #0x48]
100e12624:     	mov	x1, x23
100e12628:     	bl	0x102592ee0 <dyld_stub_binder+0x102592ee0>
100e1262c:     	mov	x28, x0
100e12630:     	ldr	x8, [x23]
100e12634:     	subs	x8, x8, #0x1
100e12638:     	str	x8, [x23]
100e1263c:     	b.ne	0x100e12650 <_impl_backend$services$story_asset_local_extraction_route_service$$$function__4__parse_chunks+0x2d10>
100e12640:     	ldr	x8, [x23, #0x8]
100e12644:     	ldr	x8, [x8, #0x30]
100e12648:     	mov	x0, x23
100e1264c:     	blr	x8
100e12650:     	mov	w8, #0x4f               ; =79
100e12654:     	ldr	x9, [sp, #0x80]
100e12658:     	str	w8, [x9, #0x28]
100e1265c:     	stp	x27, x28, [x29, #-0x80]
100e12660:     	sub	x2, x29, #0x80
100e12664:     	mov	x0, x21
100e12668:     	mov	x1, x19
100e1266c:     	bl	0x10256ac34 <_CALL_FUNCTION_WITH_ARGS2>
100e12670:     	mov	x26, x0
100e12674:     	ldr	x8, [x19]
100e12678:     	subs	x8, x8, #0x1
100e1267c:     	str	x8, [x19]
100e12680:     	b.eq	0x100e127b8 <_impl_backend$services$story_asset_local_extraction_route_service$$$function__4__parse_chunks+0x2e78>
100e12684:     	ldr	x8, [x28]
100e12688:     	subs	x8, x8, #0x1
100e1268c:     	str	x8, [x28]
100e12690:     	b.eq	0x100e127d8 <_impl_backend$services$story_asset_local_extraction_route_service$$$function__4__parse_chunks+0x2e98>
100e12694:     	cbz	x26, 0x100e127ec <_impl_backend$services$story_asset_local_extraction_route_service$$$function__4__parse_chunks+0x2eac>
100e12698:     	str	x26, [x25, #0x20]
100e1269c:     	b	0x100e126d8 <_impl_backend$services$story_asset_local_extraction_route_service$$$function__4__parse_chunks+0x2d98>
100e126a0:     	cbz	x20, 0x100e126f0 <_impl_backend$services$story_asset_local_extraction_route_service$$$function__4__parse_chunks+0x2db0>
100e126a4:     	mov	x0, x21
100e126a8:     	mov	w1, #0x2                ; =2
100e126ac:     	bl	0x102416350 <_MAKE_TUPLE_EMPTY>
100e126b0:     	mov	x25, x0
100e126b4:     	ldr	x8, [x20]
100e126b8:     	add	x8, x8, #0x1
100e126bc:     	str	x8, [x20]
100e126c0:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100e126c4:     	ldr	x8, [x8, #0x388]
100e126c8:     	ldr	x9, [x8]
100e126cc:     	add	x9, x9, #0x1
100e126d0:     	str	x9, [x8]
100e126d4:     	stp	x20, x8, [x0, #0x18]
100e126d8:     	ldp	x28, x26, [sp, #0xa8]
100e126dc:     	mov	x23, x22
100e126e0:     	ldr	x27, [sp, #0x90]
100e126e4:     	ldr	x19, [sp, #0xc0]
100e126e8:     	ldr	x22, [sp, #0x68]
100e126ec:     	b	0x100e1051c <_impl_backend$services$story_asset_local_extraction_route_service$$$function__4__parse_chunks+0xbdc>
100e126f0:     	adrp	x8, 0x102622000 <__MergedGlobals.111+0x168>
100e126f4:     	ldr	x2, [x8, #0x660]
100e126f8:     	sub	x1, x29, #0xc0
100e126fc:     	mov	x0, x21
100e12700:     	bl	0x10240f32c <_FORMAT_UNBOUND_LOCAL_ERROR>
100e12704:     	ldur	x8, [x29, #-0xc0]
100e12708:     	adrp	x9, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100e1270c:     	ldr	x9, [x9, #0x388]
100e12710:     	cmp	x8, x9
100e12714:     	b.eq	0x100e12734 <_impl_backend$services$story_asset_local_extraction_route_service$$$function__4__parse_chunks+0x2df4>
100e12718:     	cbz	x8, 0x100e12734 <_impl_backend$services$story_asset_local_extraction_route_service$$$function__4__parse_chunks+0x2df4>
100e1271c:     	sub	x8, x29, #0xc0
100e12720:     	sub	x1, x29, #0xc0
100e12724:     	orr	x2, x8, #0x8
100e12728:     	add	x3, x8, #0x10
100e1272c:     	mov	x0, x21
100e12730:     	bl	0x10240f500 <_Nuitka_Err_NormalizeException>
100e12734:     	ldur	x1, [x29, #-0xb8]
100e12738:     	ldr	x0, [x21, #0x140]
100e1273c:     	bl	0x100e131cc <_CHAIN_EXCEPTION>
100e12740:     	mov	x11, #0x0               ; =0
100e12744:     	mov	w1, #0x54               ; =84
100e12748:     	ldp	x10, x9, [sp, #0x98]
100e1274c:     	ldr	x27, [sp, #0x90]
100e12750:     	ldr	x19, [sp, #0xc0]
100e12754:     	b	0x100e12560 <_impl_backend$services$story_asset_local_extraction_route_service$$$function__4__parse_chunks+0x2c20>
100e12758:     	ldr	q0, [x21, #0x60]
100e1275c:     	stur	q0, [x29, #-0xc0]
100e12760:     	ldr	x8, [x21, #0x70]
100e12764:     	stur	x8, [x29, #-0xb0]
100e12768:     	stp	xzr, xzr, [x21, #0x68]
100e1276c:     	str	xzr, [x21, #0x60]
100e12770:     	ldr	x8, [x19]
100e12774:     	subs	x8, x8, #0x1
100e12778:     	str	x8, [x19]
100e1277c:     	b.ne	0x100e12790 <_impl_backend$services$story_asset_local_extraction_route_service$$$function__4__parse_chunks+0x2e50>
100e12780:     	ldr	x8, [x19, #0x8]
100e12784:     	ldr	x8, [x8, #0x30]
100e12788:     	mov	x0, x19
100e1278c:     	blr	x8
100e12790:     	ldr	x8, [x23]
100e12794:     	subs	x8, x8, #0x1
100e12798:     	str	x8, [x23]
100e1279c:     	b.eq	0x100e1282c <_impl_backend$services$story_asset_local_extraction_route_service$$$function__4__parse_chunks+0x2eec>
100e127a0:     	mov	w26, #0x52              ; =82
100e127a4:     	ldr	x8, [x25]
100e127a8:     	subs	x8, x8, #0x1
100e127ac:     	str	x8, [x25]
100e127b0:     	b.ne	0x100e124cc <_impl_backend$services$story_asset_local_extraction_route_service$$$function__4__parse_chunks+0x2b8c>
100e127b4:     	b	0x100e12818 <_impl_backend$services$story_asset_local_extraction_route_service$$$function__4__parse_chunks+0x2ed8>
100e127b8:     	ldr	x8, [x19, #0x8]
100e127bc:     	ldr	x8, [x8, #0x30]
100e127c0:     	mov	x0, x19
100e127c4:     	blr	x8
100e127c8:     	ldr	x8, [x28]
100e127cc:     	subs	x8, x8, #0x1
100e127d0:     	str	x8, [x28]
100e127d4:     	b.ne	0x100e12694 <_impl_backend$services$story_asset_local_extraction_route_service$$$function__4__parse_chunks+0x2d54>
100e127d8:     	ldr	x8, [x28, #0x8]
100e127dc:     	ldr	x8, [x8, #0x30]
100e127e0:     	mov	x0, x28
100e127e4:     	blr	x8
100e127e8:     	cbnz	x26, 0x100e12698 <_impl_backend$services$story_asset_local_extraction_route_service$$$function__4__parse_chunks+0x2d58>
100e127ec:     	ldr	q0, [x21, #0x60]
100e127f0:     	stur	q0, [x29, #-0xc0]
100e127f4:     	ldr	x8, [x21, #0x70]
100e127f8:     	stur	x8, [x29, #-0xb0]
100e127fc:     	stp	xzr, xzr, [x21, #0x68]
100e12800:     	str	xzr, [x21, #0x60]
100e12804:     	mov	w26, #0x4f              ; =79
100e12808:     	ldr	x8, [x25]
100e1280c:     	subs	x8, x8, #0x1
100e12810:     	str	x8, [x25]
100e12814:     	b.ne	0x100e124cc <_impl_backend$services$story_asset_local_extraction_route_service$$$function__4__parse_chunks+0x2b8c>
100e12818:     	ldr	x8, [x25, #0x8]
100e1281c:     	ldr	x8, [x8, #0x30]
100e12820:     	mov	x0, x25
100e12824:     	blr	x8
100e12828:     	b	0x100e124cc <_impl_backend$services$story_asset_local_extraction_route_service$$$function__4__parse_chunks+0x2b8c>
100e1282c:     	ldr	x8, [x23, #0x8]
100e12830:     	ldr	x8, [x8, #0x30]
100e12834:     	mov	x0, x23
100e12838:     	blr	x8
100e1283c:     	mov	w26, #0x52              ; =82
100e12840:     	ldr	x8, [x25]
100e12844:     	subs	x8, x8, #0x1
100e12848:     	str	x8, [x25]
100e1284c:     	b.ne	0x100e124cc <_impl_backend$services$story_asset_local_extraction_route_service$$$function__4__parse_chunks+0x2b8c>
100e12850:     	b	0x100e12818 <_impl_backend$services$story_asset_local_extraction_route_service$$$function__4__parse_chunks+0x2ed8>
100e12854:     	adrp	x8, 0x102622000 <__MergedGlobals.111+0x168>
100e12858:     	ldr	x2, [x8, #0x640]
100e1285c:     	sub	x1, x29, #0xc0
100e12860:     	mov	x0, x21
100e12864:     	bl	0x10256ea78 <_RAISE_CURRENT_EXCEPTION_NAME_ERROR>
100e12868:     	ldr	x8, [x19]
100e1286c:     	subs	x8, x8, #0x1
100e12870:     	str	x8, [x19]
100e12874:     	b.eq	0x100e12880 <_impl_backend$services$story_asset_local_extraction_route_service$$$function__4__parse_chunks+0x2f40>
100e12878:     	mov	w26, #0x40              ; =64
100e1287c:     	b	0x100e11c64 <_impl_backend$services$story_asset_local_extraction_route_service$$$function__4__parse_chunks+0x2324>
100e12880:     	ldr	x8, [x19, #0x8]
100e12884:     	ldr	x8, [x8, #0x30]
100e12888:     	mov	x0, x19
100e1288c:     	blr	x8
100e12890:     	mov	w26, #0x40              ; =64
100e12894:     	b	0x100e11c64 <_impl_backend$services$story_asset_local_extraction_route_service$$$function__4__parse_chunks+0x2324>
100e12898:     	adrp	x8, 0x102622000 <__MergedGlobals.111+0x168>
100e1289c:     	ldr	x2, [x8, #0x688]
100e128a0:     	sub	x1, x29, #0xc0
100e128a4:     	mov	x0, x21
100e128a8:     	bl	0x10256ea78 <_RAISE_CURRENT_EXCEPTION_NAME_ERROR>
100e128ac:     	b	0x100e12434 <_impl_backend$services$story_asset_local_extraction_route_service$$$function__4__parse_chunks+0x2af4>
100e128b0:     	adrp	x8, 0x102622000 <__MergedGlobals.111+0x168>
100e128b4:     	ldr	x2, [x8, #0x688]
100e128b8:     	sub	x1, x29, #0xc0
100e128bc:     	mov	x0, x21
100e128c0:     	bl	0x10256ea78 <_RAISE_CURRENT_EXCEPTION_NAME_ERROR>
100e128c4:     	ldr	x8, [x19]
100e128c8:     	subs	x8, x8, #0x1
100e128cc:     	str	x8, [x19]
100e128d0:     	b.ne	0x100e12790 <_impl_backend$services$story_asset_local_extraction_route_service$$$function__4__parse_chunks+0x2e50>
100e128d4:     	b	0x100e12780 <_impl_backend$services$story_asset_local_extraction_route_service$$$function__4__parse_chunks+0x2e40>
100e128d8:     	adrp	x8, 0x102622000 <__MergedGlobals.111+0x168>
100e128dc:     	ldr	x2, [x8, #0x640]
100e128e0:     	sub	x1, x29, #0xc0
100e128e4:     	mov	x0, x21
100e128e8:     	bl	0x10256ea78 <_RAISE_CURRENT_EXCEPTION_NAME_ERROR>
100e128ec:     	b	0x100e121ec <_impl_backend$services$story_asset_local_extraction_route_service$$$function__4__parse_chunks+0x28ac>

0000000100e136c0 <_impl_backend$services$story_asset_local_extraction_route_service$$$function__5_handle_post>:
100e136c0:     	sub	sp, sp, #0x1f0
100e136c4:     	stp	x28, x27, [sp, #0x190]
100e136c8:     	stp	x26, x25, [sp, #0x1a0]
100e136cc:     	stp	x24, x23, [sp, #0x1b0]
100e136d0:     	stp	x22, x21, [sp, #0x1c0]
100e136d4:     	stp	x20, x19, [sp, #0x1d0]
100e136d8:     	stp	x29, x30, [sp, #0x1e0]
100e136dc:     	add	x29, sp, #0x1e0
100e136e0:     	mov	x22, x0
100e136e4:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100e136e8:     	ldr	x8, [x8, #0x10]
100e136ec:     	ldr	x8, [x8]
100e136f0:     	stur	x8, [x29, #-0x60]
100e136f4:     	ldp	x21, x27, [x2]
100e136f8:     	ldr	x19, [x2, #0x10]
100e136fc:     	stp	xzr, xzr, [x29, #-0xc0]
100e13700:     	stur	xzr, [x29, #-0xb0]
100e13704:     	adrp	x8, 0x102622000 <__MergedGlobals.111+0x168>
100e13708:     	ldr	x23, [x8, #0x530]
100e1370c:     	cbz	x23, 0x100e1374c <_impl_backend$services$story_asset_local_extraction_route_service$$$function__5_handle_post+0x8c>
100e13710:     	ldr	x8, [x23]
100e13714:     	cmp	x8, #0x2
100e13718:     	b.lt	0x100e13728 <_impl_backend$services$story_asset_local_extraction_route_service$$$function__5_handle_post+0x68>
100e1371c:     	sub	x8, x8, #0x1
100e13720:     	str	x8, [x23]
100e13724:     	b	0x100e1374c <_impl_backend$services$story_asset_local_extraction_route_service$$$function__5_handle_post+0x8c>
100e13728:     	ldr	x9, [x23, #0x10]
100e1372c:     	cbz	x9, 0x100e13774 <_impl_backend$services$story_asset_local_extraction_route_service$$$function__5_handle_post+0xb4>
100e13730:     	subs	x8, x8, #0x1
100e13734:     	str	x8, [x23]
100e13738:     	b.ne	0x100e1374c <_impl_backend$services$story_asset_local_extraction_route_service$$$function__5_handle_post+0x8c>
100e1373c:     	ldr	x8, [x23, #0x8]
100e13740:     	ldr	x8, [x8, #0x30]
100e13744:     	mov	x0, x23
100e13748:     	blr	x8
100e1374c:     	adrp	x20, 0x102622000 <__MergedGlobals.111+0x168>
100e13750:     	add	x20, x20, #0x4e8
100e13754:     	ldr	x1, [x20]
100e13758:     	adrp	x8, 0x1025d1000 <_global_constants+0x88>
100e1375c:     	ldr	x2, [x8, #0xdc0]
100e13760:     	mov	x0, x22
100e13764:     	mov	w3, #0x40               ; =64
100e13768:     	bl	0x102407d40 <_MAKE_FUNCTION_FRAME>
100e1376c:     	mov	x23, x0
100e13770:     	str	x0, [x20, #0x48]
100e13774:     	ldr	x9, [x22, #0x38]
100e13778:     	add	x10, x23, #0x58
100e1377c:     	ldr	x8, [x9, #0x8]
100e13780:     	str	x8, [x23, #0x88]
100e13784:     	str	x10, [x9, #0x8]
100e13788:     	cbz	x8, 0x100e137d4 <_impl_backend$services$story_asset_local_extraction_route_service$$$function__5_handle_post+0x114>
100e1378c:     	ldrb	w9, [x8, #0x45]
100e13790:     	cmp	w9, #0x1
100e13794:     	b.eq	0x100e137b4 <_impl_backend$services$story_asset_local_extraction_route_service$$$function__5_handle_post+0xf4>
100e13798:     	ldr	x9, [x8, #0x38]
100e1379c:     	ldr	x10, [x8, #0x20]
100e137a0:     	ldrsw	x11, [x10, #0xa8]
100e137a4:     	add	x10, x10, x11, lsl #1
100e137a8:     	add	x10, x10, #0xb8
100e137ac:     	cmp	x9, x10
100e137b0:     	b.lo	0x100e137d4 <_impl_backend$services$story_asset_local_extraction_route_service$$$function__5_handle_post+0x114>
100e137b4:     	ldr	x9, [x23, #0x80]
100e137b8:     	cbz	x9, 0x100e137d4 <_impl_backend$services$story_asset_local_extraction_route_service$$$function__5_handle_post+0x114>
100e137bc:     	ldr	x8, [x8, #0x28]
100e137c0:     	str	x8, [x9, #0x10]
100e137c4:     	cbz	x8, 0x100e137d4 <_impl_backend$services$story_asset_local_extraction_route_service$$$function__5_handle_post+0x114>
100e137c8:     	ldr	x9, [x8]
100e137cc:     	add	x9, x9, #0x1
100e137d0:     	str	x9, [x8]
100e137d4:     	str	wzr, [x23, #0x40]
100e137d8:     	ldr	x8, [x23]
100e137dc:     	add	x8, x8, #0x1
100e137e0:     	str	x8, [x23]
100e137e4:     	adrp	x8, 0x1025d1000 <_global_constants+0x88>
100e137e8:     	ldr	x0, [x8, #0xdc8]
100e137ec:     	ldr	x24, [x0, #0x20]
100e137f0:     	ldrb	w8, [x24, #0xa]
100e137f4:     	cbz	w8, 0x100e141c8 <_impl_backend$services$story_asset_local_extraction_route_service$$$function__5_handle_post+0xb08>
100e137f8:     	ldr	w8, [x24, #0xc]
100e137fc:     	cbz	w8, 0x100e13820 <_impl_backend$services$story_asset_local_extraction_route_service$$$function__5_handle_post+0x160>
100e13800:     	adrp	x9, 0x1025ca000 <__MergedGlobals+0x18>
100e13804:     	ldr	w10, [x9, #0x1d4]
100e13808:     	cmp	w8, w10
100e1380c:     	b.ne	0x100e13844 <_impl_backend$services$story_asset_local_extraction_route_service$$$function__5_handle_post+0x184>
100e13810:     	adrp	x8, 0x102622000 <__MergedGlobals.111+0x168>
100e13814:     	ldr	x0, [x8, #0x538]
100e13818:     	tbz	x0, #0x3f, 0x100e13868 <_impl_backend$services$story_asset_local_extraction_route_service$$$function__5_handle_post+0x1a8>
100e1381c:     	b	0x100e14208 <_impl_backend$services$story_asset_local_extraction_route_service$$$function__5_handle_post+0xb48>
100e13820:     	adrp	x9, 0x1025ca000 <__MergedGlobals+0x18>
100e13824:     	ldr	w8, [x9, #0x1c0]
100e13828:     	add	w10, w8, #0x1
100e1382c:     	str	w10, [x9, #0x1c0]
100e13830:     	str	w8, [x24, #0xc]
100e13834:     	adrp	x9, 0x1025ca000 <__MergedGlobals+0x18>
100e13838:     	ldr	w10, [x9, #0x1d4]
100e1383c:     	cmp	w8, w10
100e13840:     	b.eq	0x100e13810 <_impl_backend$services$story_asset_local_extraction_route_service$$$function__5_handle_post+0x150>
100e13844:     	str	w8, [x9, #0x1d4]
100e13848:     	adrp	x20, 0x102622000 <__MergedGlobals.111+0x168>
100e1384c:     	add	x20, x20, #0x538
100e13850:     	ldr	x1, [x20, #0x160]
100e13854:     	ldr	x2, [x1, #0x18]
100e13858:     	mov	x0, x24
100e1385c:     	bl	0x10240ecb4 <_Nuitka_Py_unicodekeys_lookup_unicode>
100e13860:     	str	x0, [x20]
100e13864:     	tbnz	x0, #0x3f, 0x100e14208 <_impl_backend$services$story_asset_local_extraction_route_service$$$function__5_handle_post+0xb48>
100e13868:     	ldrb	w8, [x24, #0x9]
100e1386c:     	mov	w9, #0x1                ; =1
100e13870:     	lsl	x8, x9, x8
100e13874:     	add	x8, x24, x8
100e13878:     	add	x25, x8, #0x20
100e1387c:     	add	x8, x25, x0, lsl #4
100e13880:     	ldr	x1, [x8, #0x8]
100e13884:     	cbz	x1, 0x100e141dc <_impl_backend$services$story_asset_local_extraction_route_service$$$function__5_handle_post+0xb1c>
100e13888:     	mov	x0, x19
100e1388c:     	bl	0x1025898b4 <_RICH_COMPARE_NE_NBOOL_OBJECT_OBJECT>
100e13890:     	cmp	w0, #0x1
100e13894:     	b.eq	0x100e138d8 <_impl_backend$services$story_asset_local_extraction_route_service$$$function__5_handle_post+0x218>
100e13898:     	cmn	w0, #0x1
100e1389c:     	str	x27, [sp, #0x98]
100e138a0:     	b.ne	0x100e139e8 <_impl_backend$services$story_asset_local_extraction_route_service$$$function__5_handle_post+0x328>
100e138a4:     	mov	x26, #0x0               ; =0
100e138a8:     	mov	x25, #0x0               ; =0
100e138ac:     	mov	x27, #0x0               ; =0
100e138b0:     	mov	x24, #0x0               ; =0
100e138b4:     	ldr	q0, [x22, #0x60]
100e138b8:     	stur	q0, [x29, #-0xc0]
100e138bc:     	ldr	x8, [x22, #0x70]
100e138c0:     	stur	x8, [x29, #-0xb0]
100e138c4:     	stp	xzr, xzr, [x22, #0x68]
100e138c8:     	str	xzr, [x22, #0x60]
100e138cc:     	mov	w28, #0x1               ; =1
100e138d0:     	mov	w1, #0x57               ; =87
100e138d4:     	b	0x100e13a58 <_impl_backend$services$story_asset_local_extraction_route_service$$$function__5_handle_post+0x398>
100e138d8:     	mov	x26, #0x0               ; =0
100e138dc:     	mov	x25, #0x0               ; =0
100e138e0:     	mov	x23, #0x0               ; =0
100e138e4:     	mov	x24, #0x0               ; =0
100e138e8:     	adrp	x28, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100e138ec:     	ldr	x28, [x28, #0x388]
100e138f0:     	ldr	x8, [x28]
100e138f4:     	add	x8, x8, #0x1
100e138f8:     	str	x8, [x28]
100e138fc:     	ldr	x8, [x22, #0x38]
100e13900:     	ldr	x9, [x8, #0x8]
100e13904:     	ldp	x22, x9, [x9, #0x28]
100e13908:     	str	x9, [x8, #0x8]
100e1390c:     	mov	w8, #-0x1               ; =-1
100e13910:     	str	w8, [x22, #0x40]
100e13914:     	ldr	x0, [x22, #0x10]
100e13918:     	cbz	x0, 0x100e13930 <_impl_backend$services$story_asset_local_extraction_route_service$$$function__5_handle_post+0x270>
100e1391c:     	str	xzr, [x22, #0x10]
100e13920:     	ldr	x8, [x0]
100e13924:     	subs	x8, x8, #0x1
100e13928:     	str	x8, [x0]
100e1392c:     	b.eq	0x100e13d48 <_impl_backend$services$story_asset_local_extraction_route_service$$$function__5_handle_post+0x688>
100e13930:     	ldr	x8, [x22]
100e13934:     	subs	x8, x8, #0x1
100e13938:     	str	x8, [x22]
100e1393c:     	b.ne	0x100e13950 <_impl_backend$services$story_asset_local_extraction_route_service$$$function__5_handle_post+0x290>
100e13940:     	ldr	x8, [x22, #0x8]
100e13944:     	ldr	x8, [x8, #0x30]
100e13948:     	mov	x0, x22
100e1394c:     	blr	x8
100e13950:     	str	xzr, [x22, #0x88]
100e13954:     	cbz	x24, 0x100e13978 <_impl_backend$services$story_asset_local_extraction_route_service$$$function__5_handle_post+0x2b8>
100e13958:     	ldr	x8, [x24]
100e1395c:     	subs	x8, x8, #0x1
100e13960:     	str	x8, [x24]
100e13964:     	b.ne	0x100e13978 <_impl_backend$services$story_asset_local_extraction_route_service$$$function__5_handle_post+0x2b8>
100e13968:     	ldr	x8, [x24, #0x8]
100e1396c:     	ldr	x8, [x8, #0x30]
100e13970:     	mov	x0, x24
100e13974:     	blr	x8
100e13978:     	cbz	x23, 0x100e1399c <_impl_backend$services$story_asset_local_extraction_route_service$$$function__5_handle_post+0x2dc>
100e1397c:     	ldr	x8, [x23]
100e13980:     	subs	x8, x8, #0x1
100e13984:     	str	x8, [x23]
100e13988:     	b.ne	0x100e1399c <_impl_backend$services$story_asset_local_extraction_route_service$$$function__5_handle_post+0x2dc>
100e1398c:     	ldr	x8, [x23, #0x8]
100e13990:     	ldr	x8, [x8, #0x30]
100e13994:     	mov	x0, x23
100e13998:     	blr	x8
100e1399c:     	cbz	x25, 0x100e139b0 <_impl_backend$services$story_asset_local_extraction_route_service$$$function__5_handle_post+0x2f0>
100e139a0:     	ldr	x8, [x25]
100e139a4:     	subs	x8, x8, #0x1
100e139a8:     	str	x8, [x25]
100e139ac:     	b.eq	0x100e13d68 <_impl_backend$services$story_asset_local_extraction_route_service$$$function__5_handle_post+0x6a8>
100e139b0:     	cbz	x26, 0x100e139c4 <_impl_backend$services$story_asset_local_extraction_route_service$$$function__5_handle_post+0x304>
100e139b4:     	ldr	x8, [x26]
100e139b8:     	subs	x8, x8, #0x1
100e139bc:     	str	x8, [x26]
100e139c0:     	b.eq	0x100e13d80 <_impl_backend$services$story_asset_local_extraction_route_service$$$function__5_handle_post+0x6c0>
100e139c4:     	ldr	x8, [x21]
100e139c8:     	subs	x8, x8, #0x1
100e139cc:     	str	x8, [x21]
100e139d0:     	b.eq	0x100e13da0 <_impl_backend$services$story_asset_local_extraction_route_service$$$function__5_handle_post+0x6e0>
100e139d4:     	ldr	x8, [x27]
100e139d8:     	subs	x8, x8, #0x1
100e139dc:     	str	x8, [x27]
100e139e0:     	b.ne	0x100e13dd0 <_impl_backend$services$story_asset_local_extraction_route_service$$$function__5_handle_post+0x710>
100e139e4:     	b	0x100e13dc0 <_impl_backend$services$story_asset_local_extraction_route_service$$$function__5_handle_post+0x700>
100e139e8:     	mov	w8, #0x59               ; =89
100e139ec:     	str	w8, [x23, #0x28]
100e139f0:     	adrp	x8, 0x102622000 <__MergedGlobals.111+0x168>
100e139f4:     	ldr	x2, [x8, #0x6a0]
100e139f8:     	mov	x0, x22
100e139fc:     	mov	x1, x21
100e13a00:     	mov	x3, x27
100e13a04:     	bl	0x102575514 <_CALL_METHOD_WITH_SINGLE_ARG>
100e13a08:     	cbnz	x0, 0x100e13e2c <_impl_backend$services$story_asset_local_extraction_route_service$$$function__5_handle_post+0x76c>
100e13a0c:     	ldr	q0, [x22, #0x60]
100e13a10:     	stur	q0, [x29, #-0xc0]
100e13a14:     	ldr	x8, [x22, #0x70]
100e13a18:     	stur	x8, [x29, #-0xb0]
100e13a1c:     	stp	xzr, xzr, [x22, #0x68]
100e13a20:     	str	xzr, [x22, #0x60]
100e13a24:     	stur	x8, [x29, #-0xd0]
100e13a28:     	ldur	q0, [x29, #-0xc0]
100e13a2c:     	stur	q0, [x29, #-0xe0]
100e13a30:     	mov	x26, #0x0               ; =0
100e13a34:     	mov	x25, #0x0               ; =0
100e13a38:     	mov	x27, #0x0               ; =0
100e13a3c:     	mov	x24, #0x0               ; =0
100e13a40:     	ldur	q0, [x29, #-0xe0]
100e13a44:     	stur	q0, [x29, #-0xc0]
100e13a48:     	ldur	x8, [x29, #-0xd0]
100e13a4c:     	stur	x8, [x29, #-0xb0]
100e13a50:     	mov	w28, #0x1               ; =1
100e13a54:     	mov	w1, #0x59               ; =89
100e13a58:     	ldur	x20, [x29, #-0xb0]
100e13a5c:     	cbz	x20, 0x100e13a90 <_impl_backend$services$story_asset_local_extraction_route_service$$$function__5_handle_post+0x3d0>
100e13a60:     	ldr	x8, [x20, #0x18]
100e13a64:     	cmp	x8, x23
100e13a68:     	b.eq	0x100e13acc <_impl_backend$services$story_asset_local_extraction_route_service$$$function__5_handle_post+0x40c>
100e13a6c:     	mov	x0, x23
100e13a70:     	bl	0x102443930 <_MAKE_TRACEBACK>
100e13a74:     	str	x20, [x0, #0x10]
100e13a78:     	ldr	x8, [x20]
100e13a7c:     	add	x8, x8, #0x1
100e13a80:     	str	x8, [x20]
100e13a84:     	ldur	x8, [x29, #-0xb0]
100e13a88:     	cbnz	x8, 0x100e13aa0 <_impl_backend$services$story_asset_local_extraction_route_service$$$function__5_handle_post+0x3e0>
100e13a8c:     	b	0x100e13ac8 <_impl_backend$services$story_asset_local_extraction_route_service$$$function__5_handle_post+0x408>
100e13a90:     	mov	x0, x23
100e13a94:     	bl	0x102443930 <_MAKE_TRACEBACK>
100e13a98:     	ldur	x8, [x29, #-0xb0]
100e13a9c:     	cbz	x8, 0x100e13ac8 <_impl_backend$services$story_asset_local_extraction_route_service$$$function__5_handle_post+0x408>
100e13aa0:     	ldr	x9, [x8]
100e13aa4:     	subs	x9, x9, #0x1
100e13aa8:     	str	x9, [x8]
100e13aac:     	b.ne	0x100e13ac8 <_impl_backend$services$story_asset_local_extraction_route_service$$$function__5_handle_post+0x408>
100e13ab0:     	ldr	x9, [x8, #0x8]
100e13ab4:     	ldr	x9, [x9, #0x30]
100e13ab8:     	mov	x20, x0
100e13abc:     	mov	x0, x8
100e13ac0:     	blr	x9
100e13ac4:     	mov	x0, x20
100e13ac8:     	stur	x0, [x29, #-0xb0]
100e13acc:     	stp	xzr, x26, [sp, #0x30]
100e13ad0:     	stp	x27, x25, [sp, #0x20]
100e13ad4:     	stp	x19, x24, [sp, #0x10]
100e13ad8:     	adrp	x1, 0x102599000 <dyld_stub_binder+0x102599000>
100e13adc:     	add	x1, x1, #0xbd2
100e13ae0:     	ldr	x8, [sp, #0x98]
100e13ae4:     	stp	x21, x8, [sp]
100e13ae8:     	mov	x0, x23
100e13aec:     	bl	0x102408294 <_Nuitka_Frame_AttachLocals>
100e13af0:     	adrp	x20, 0x102622000 <__MergedGlobals.111+0x168>
100e13af4:     	ldr	x0, [x20, #0x530]
100e13af8:     	cmp	x23, x0
100e13afc:     	b.ne	0x100e13b20 <_impl_backend$services$story_asset_local_extraction_route_service$$$function__5_handle_post+0x460>
100e13b00:     	ldr	x8, [x0]
100e13b04:     	subs	x8, x8, #0x1
100e13b08:     	str	x8, [x0]
100e13b0c:     	b.ne	0x100e13b1c <_impl_backend$services$story_asset_local_extraction_route_service$$$function__5_handle_post+0x45c>
100e13b10:     	ldr	x8, [x0, #0x8]
100e13b14:     	ldr	x8, [x8, #0x30]
100e13b18:     	blr	x8
100e13b1c:     	str	xzr, [x20, #0x530]
100e13b20:     	ldr	x8, [x22, #0x38]
100e13b24:     	ldr	x9, [x8, #0x8]
100e13b28:     	ldp	x23, x9, [x9, #0x28]
100e13b2c:     	str	x9, [x8, #0x8]
100e13b30:     	mov	w8, #-0x1               ; =-1
100e13b34:     	str	w8, [x23, #0x40]
100e13b38:     	ldr	x0, [x23, #0x10]
100e13b3c:     	cbz	x0, 0x100e13b54 <_impl_backend$services$story_asset_local_extraction_route_service$$$function__5_handle_post+0x494>
100e13b40:     	str	xzr, [x23, #0x10]
100e13b44:     	ldr	x8, [x0]
100e13b48:     	subs	x8, x8, #0x1
100e13b4c:     	str	x8, [x0]
100e13b50:     	b.eq	0x100e13bcc <_impl_backend$services$story_asset_local_extraction_route_service$$$function__5_handle_post+0x50c>
100e13b54:     	ldr	x8, [x23]
100e13b58:     	subs	x8, x8, #0x1
100e13b5c:     	str	x8, [x23]
100e13b60:     	b.ne	0x100e13b74 <_impl_backend$services$story_asset_local_extraction_route_service$$$function__5_handle_post+0x4b4>
100e13b64:     	ldr	x8, [x23, #0x8]
100e13b68:     	ldr	x8, [x8, #0x30]
100e13b6c:     	mov	x0, x23
100e13b70:     	blr	x8
100e13b74:     	str	xzr, [x23, #0x88]
100e13b78:     	ldur	q0, [x29, #-0xc0]
100e13b7c:     	str	q0, [sp, #0xa0]
100e13b80:     	ldur	x8, [x29, #-0xb0]
100e13b84:     	str	x8, [sp, #0xb0]
100e13b88:     	stp	xzr, xzr, [x29, #-0xc0]
100e13b8c:     	stur	xzr, [x29, #-0xb0]
100e13b90:     	cbz	x24, 0x100e13ba4 <_impl_backend$services$story_asset_local_extraction_route_service$$$function__5_handle_post+0x4e4>
100e13b94:     	ldr	x8, [x24]
100e13b98:     	subs	x8, x8, #0x1
100e13b9c:     	str	x8, [x24]
100e13ba0:     	b.eq	0x100e13bec <_impl_backend$services$story_asset_local_extraction_route_service$$$function__5_handle_post+0x52c>
100e13ba4:     	tbnz	w28, #0x0, 0x100e13c00 <_impl_backend$services$story_asset_local_extraction_route_service$$$function__5_handle_post+0x540>
100e13ba8:     	ldr	x8, [x27]
100e13bac:     	subs	x8, x8, #0x1
100e13bb0:     	str	x8, [x27]
100e13bb4:     	b.ne	0x100e13c00 <_impl_backend$services$story_asset_local_extraction_route_service$$$function__5_handle_post+0x540>
100e13bb8:     	ldr	x8, [x27, #0x8]
100e13bbc:     	ldr	x8, [x8, #0x30]
100e13bc0:     	mov	x0, x27
100e13bc4:     	blr	x8
100e13bc8:     	b	0x100e13c00 <_impl_backend$services$story_asset_local_extraction_route_service$$$function__5_handle_post+0x540>
100e13bcc:     	ldr	x8, [x0, #0x8]
100e13bd0:     	ldr	x8, [x8, #0x30]
100e13bd4:     	blr	x8
100e13bd8:     	ldr	x8, [x23]
100e13bdc:     	subs	x8, x8, #0x1
100e13be0:     	str	x8, [x23]
100e13be4:     	b.ne	0x100e13b74 <_impl_backend$services$story_asset_local_extraction_route_service$$$function__5_handle_post+0x4b4>
100e13be8:     	b	0x100e13b64 <_impl_backend$services$story_asset_local_extraction_route_service$$$function__5_handle_post+0x4a4>
100e13bec:     	ldr	x8, [x24, #0x8]
100e13bf0:     	ldr	x8, [x8, #0x30]
100e13bf4:     	mov	x0, x24
100e13bf8:     	blr	x8
100e13bfc:     	tbz	w28, #0x0, 0x100e13ba8 <_impl_backend$services$story_asset_local_extraction_route_service$$$function__5_handle_post+0x4e8>
100e13c00:     	cbz	x25, 0x100e13c24 <_impl_backend$services$story_asset_local_extraction_route_service$$$function__5_handle_post+0x564>
100e13c04:     	ldr	x8, [x25]
100e13c08:     	subs	x8, x8, #0x1
100e13c0c:     	str	x8, [x25]
100e13c10:     	b.ne	0x100e13c24 <_impl_backend$services$story_asset_local_extraction_route_service$$$function__5_handle_post+0x564>
100e13c14:     	ldr	x8, [x25, #0x8]
100e13c18:     	ldr	x8, [x8, #0x30]
100e13c1c:     	mov	x0, x25
100e13c20:     	blr	x8
100e13c24:     	ldr	x20, [sp, #0x98]
100e13c28:     	cbz	x26, 0x100e13c4c <_impl_backend$services$story_asset_local_extraction_route_service$$$function__5_handle_post+0x58c>
100e13c2c:     	ldr	x8, [x26]
100e13c30:     	subs	x8, x8, #0x1
100e13c34:     	str	x8, [x26]
100e13c38:     	b.ne	0x100e13c4c <_impl_backend$services$story_asset_local_extraction_route_service$$$function__5_handle_post+0x58c>
100e13c3c:     	ldr	x8, [x26, #0x8]
100e13c40:     	ldr	x8, [x8, #0x30]
100e13c44:     	mov	x0, x26
100e13c48:     	blr	x8
100e13c4c:     	ldr	q0, [sp, #0xa0]
100e13c50:     	stur	q0, [x29, #-0xc0]
100e13c54:     	ldr	x8, [sp, #0xb0]
100e13c58:     	stur	x8, [x29, #-0xb0]
100e13c5c:     	ldr	x8, [x21]
100e13c60:     	subs	x8, x8, #0x1
100e13c64:     	str	x8, [x21]
100e13c68:     	b.eq	0x100e13cf4 <_impl_backend$services$story_asset_local_extraction_route_service$$$function__5_handle_post+0x634>
100e13c6c:     	ldr	x8, [x20]
100e13c70:     	subs	x8, x8, #0x1
100e13c74:     	str	x8, [x20]
100e13c78:     	b.eq	0x100e13d14 <_impl_backend$services$story_asset_local_extraction_route_service$$$function__5_handle_post+0x654>
100e13c7c:     	ldr	x8, [x19]
100e13c80:     	subs	x8, x8, #0x1
100e13c84:     	str	x8, [x19]
100e13c88:     	b.eq	0x100e13d34 <_impl_backend$services$story_asset_local_extraction_route_service$$$function__5_handle_post+0x674>
100e13c8c:     	ldur	x8, [x29, #-0xb0]
100e13c90:     	ldp	x0, x20, [x22, #0x60]
100e13c94:     	ldr	x19, [x22, #0x70]
100e13c98:     	ldur	q0, [x29, #-0xc0]
100e13c9c:     	str	q0, [x22, #0x60]
100e13ca0:     	str	x8, [x22, #0x70]
100e13ca4:     	cbz	x0, 0x100e13cc4 <_impl_backend$services$story_asset_local_extraction_route_service$$$function__5_handle_post+0x604>
100e13ca8:     	ldr	x8, [x0]
100e13cac:     	subs	x8, x8, #0x1
100e13cb0:     	str	x8, [x0]
100e13cb4:     	b.ne	0x100e13cc4 <_impl_backend$services$story_asset_local_extraction_route_service$$$function__5_handle_post+0x604>
100e13cb8:     	ldr	x8, [x0, #0x8]
100e13cbc:     	ldr	x8, [x8, #0x30]
100e13cc0:     	blr	x8
100e13cc4:     	cbz	x20, 0x100e13ce8 <_impl_backend$services$story_asset_local_extraction_route_service$$$function__5_handle_post+0x628>
100e13cc8:     	ldr	x8, [x20]
100e13ccc:     	subs	x8, x8, #0x1
100e13cd0:     	str	x8, [x20]
100e13cd4:     	b.ne	0x100e13ce8 <_impl_backend$services$story_asset_local_extraction_route_service$$$function__5_handle_post+0x628>
100e13cd8:     	ldr	x8, [x20, #0x8]
100e13cdc:     	ldr	x8, [x8, #0x30]
100e13ce0:     	mov	x0, x20
100e13ce4:     	blr	x8
100e13ce8:     	mov	x28, #0x0               ; =0
100e13cec:     	cbnz	x19, 0x100e13dd0 <_impl_backend$services$story_asset_local_extraction_route_service$$$function__5_handle_post+0x710>
100e13cf0:     	b	0x100e13df0 <_impl_backend$services$story_asset_local_extraction_route_service$$$function__5_handle_post+0x730>
100e13cf4:     	ldr	x8, [x21, #0x8]
100e13cf8:     	ldr	x8, [x8, #0x30]
100e13cfc:     	mov	x0, x21
100e13d00:     	blr	x8
100e13d04:     	ldr	x8, [x20]
100e13d08:     	subs	x8, x8, #0x1
100e13d0c:     	str	x8, [x20]
100e13d10:     	b.ne	0x100e13c7c <_impl_backend$services$story_asset_local_extraction_route_service$$$function__5_handle_post+0x5bc>
100e13d14:     	ldr	x8, [x20, #0x8]
100e13d18:     	ldr	x8, [x8, #0x30]
100e13d1c:     	mov	x0, x20
100e13d20:     	blr	x8
100e13d24:     	ldr	x8, [x19]
100e13d28:     	subs	x8, x8, #0x1
100e13d2c:     	str	x8, [x19]
100e13d30:     	b.ne	0x100e13c8c <_impl_backend$services$story_asset_local_extraction_route_service$$$function__5_handle_post+0x5cc>
100e13d34:     	ldr	x8, [x19, #0x8]
100e13d38:     	ldr	x8, [x8, #0x30]
100e13d3c:     	mov	x0, x19
100e13d40:     	blr	x8
100e13d44:     	b	0x100e13c8c <_impl_backend$services$story_asset_local_extraction_route_service$$$function__5_handle_post+0x5cc>
100e13d48:     	ldr	x8, [x0, #0x8]
100e13d4c:     	ldr	x8, [x8, #0x30]
100e13d50:     	blr	x8
100e13d54:     	ldr	x8, [x22]
100e13d58:     	subs	x8, x8, #0x1
100e13d5c:     	str	x8, [x22]
100e13d60:     	b.ne	0x100e13950 <_impl_backend$services$story_asset_local_extraction_route_service$$$function__5_handle_post+0x290>
100e13d64:     	b	0x100e13940 <_impl_backend$services$story_asset_local_extraction_route_service$$$function__5_handle_post+0x280>
100e13d68:     	ldr	x8, [x25, #0x8]
100e13d6c:     	ldr	x8, [x8, #0x30]
100e13d70:     	mov	x0, x25
100e13d74:     	blr	x8
100e13d78:     	cbnz	x26, 0x100e139b4 <_impl_backend$services$story_asset_local_extraction_route_service$$$function__5_handle_post+0x2f4>
100e13d7c:     	b	0x100e139c4 <_impl_backend$services$story_asset_local_extraction_route_service$$$function__5_handle_post+0x304>
100e13d80:     	ldr	x8, [x26, #0x8]
100e13d84:     	ldr	x8, [x8, #0x30]
100e13d88:     	mov	x0, x26
100e13d8c:     	blr	x8
100e13d90:     	ldr	x8, [x21]
100e13d94:     	subs	x8, x8, #0x1
100e13d98:     	str	x8, [x21]
100e13d9c:     	b.ne	0x100e139d4 <_impl_backend$services$story_asset_local_extraction_route_service$$$function__5_handle_post+0x314>
100e13da0:     	ldr	x8, [x21, #0x8]
100e13da4:     	ldr	x8, [x8, #0x30]
100e13da8:     	mov	x0, x21
100e13dac:     	blr	x8
100e13db0:     	ldr	x8, [x27]
100e13db4:     	subs	x8, x8, #0x1
100e13db8:     	str	x8, [x27]
100e13dbc:     	b.ne	0x100e13dd0 <_impl_backend$services$story_asset_local_extraction_route_service$$$function__5_handle_post+0x710>
100e13dc0:     	ldr	x8, [x27, #0x8]
100e13dc4:     	ldr	x8, [x8, #0x30]
100e13dc8:     	mov	x0, x27
100e13dcc:     	blr	x8
100e13dd0:     	ldr	x8, [x19]
100e13dd4:     	subs	x8, x8, #0x1
100e13dd8:     	str	x8, [x19]
100e13ddc:     	b.ne	0x100e13df0 <_impl_backend$services$story_asset_local_extraction_route_service$$$function__5_handle_post+0x730>
100e13de0:     	ldr	x8, [x19, #0x8]
100e13de4:     	ldr	x8, [x8, #0x30]
100e13de8:     	mov	x0, x19
100e13dec:     	blr	x8
100e13df0:     	ldur	x8, [x29, #-0x60]
100e13df4:     	adrp	x9, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100e13df8:     	ldr	x9, [x9, #0x10]
100e13dfc:     	ldr	x9, [x9]
100e13e00:     	cmp	x9, x8
100e13e04:     	b.ne	0x100e14b84 <_impl_backend$services$story_asset_local_extraction_route_service$$$function__5_handle_post+0x14c4>
100e13e08:     	mov	x0, x28
100e13e0c:     	ldp	x29, x30, [sp, #0x1e0]
100e13e10:     	ldp	x20, x19, [sp, #0x1d0]
100e13e14:     	ldp	x22, x21, [sp, #0x1c0]
100e13e18:     	ldp	x24, x23, [sp, #0x1b0]
100e13e1c:     	ldp	x26, x25, [sp, #0x1a0]
100e13e20:     	ldp	x28, x27, [sp, #0x190]
100e13e24:     	add	sp, sp, #0x1f0
100e13e28:     	ret
100e13e2c:     	mov	x24, x0
100e13e30:     	bl	0x1024c19a8 <_MAKE_UNPACK_ITERATOR>
100e13e34:     	mov	x25, x0
100e13e38:     	ldr	x8, [x24]
100e13e3c:     	subs	x8, x8, #0x1
100e13e40:     	str	x8, [x24]
100e13e44:     	b.ne	0x100e13e58 <_impl_backend$services$story_asset_local_extraction_route_service$$$function__5_handle_post+0x798>
100e13e48:     	ldr	x8, [x24, #0x8]
100e13e4c:     	ldr	x8, [x8, #0x30]
100e13e50:     	mov	x0, x24
100e13e54:     	blr	x8
100e13e58:     	cbz	x25, 0x100e13a0c <_impl_backend$services$story_asset_local_extraction_route_service$$$function__5_handle_post+0x34c>
100e13e5c:     	ldr	x8, [x25, #0x8]
100e13e60:     	ldr	x8, [x8, #0xe0]
100e13e64:     	mov	x0, x25
100e13e68:     	blr	x8
100e13e6c:     	mov	x24, x0
100e13e70:     	cbz	x0, 0x100e14aa4 <_impl_backend$services$story_asset_local_extraction_route_service$$$function__5_handle_post+0x13e4>
100e13e74:     	ldr	x8, [x25, #0x8]
100e13e78:     	ldr	x8, [x8, #0xe0]
100e13e7c:     	mov	x0, x25
100e13e80:     	blr	x8
100e13e84:     	cbz	x0, 0x100e14ab8 <_impl_backend$services$story_asset_local_extraction_route_service$$$function__5_handle_post+0x13f8>
100e13e88:     	mov	x28, x0
100e13e8c:     	sub	x1, x29, #0xc0
100e13e90:     	mov	x0, x22
100e13e94:     	mov	x2, x25
100e13e98:     	bl	0x100e12f1c <_UNPACK_ITERATOR_CHECK>
100e13e9c:     	tbz	w0, #0x0, 0x100e14acc <_impl_backend$services$story_asset_local_extraction_route_service$$$function__5_handle_post+0x140c>
100e13ea0:     	ldr	x8, [x25]
100e13ea4:     	subs	x8, x8, #0x1
100e13ea8:     	str	x8, [x25]
100e13eac:     	b.eq	0x100e13eec <_impl_backend$services$story_asset_local_extraction_route_service$$$function__5_handle_post+0x82c>
100e13eb0:     	ldr	x8, [x24]
100e13eb4:     	cbz	x8, 0x100e13f04 <_impl_backend$services$story_asset_local_extraction_route_service$$$function__5_handle_post+0x844>
100e13eb8:     	ldr	x8, [x28]
100e13ebc:     	cbz	x8, 0x100e13f1c <_impl_backend$services$story_asset_local_extraction_route_service$$$function__5_handle_post+0x85c>
100e13ec0:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100e13ec4:     	ldr	x8, [x8, #0x388]
100e13ec8:     	cmp	x28, x8
100e13ecc:     	b.eq	0x100e13f3c <_impl_backend$services$story_asset_local_extraction_route_service$$$function__5_handle_post+0x87c>
100e13ed0:     	mov	x26, #0x0               ; =0
100e13ed4:     	mov	x25, #0x0               ; =0
100e13ed8:     	ldr	x8, [x28]
100e13edc:     	add	x8, x8, #0x1
100e13ee0:     	str	x8, [x28]
100e13ee4:     	mov	x23, x28
100e13ee8:     	b	0x100e138fc <_impl_backend$services$story_asset_local_extraction_route_service$$$function__5_handle_post+0x23c>
100e13eec:     	ldr	x8, [x25, #0x8]
100e13ef0:     	ldr	x8, [x8, #0x30]
100e13ef4:     	mov	x0, x25
100e13ef8:     	blr	x8
100e13efc:     	ldr	x8, [x24]
100e13f00:     	cbnz	x8, 0x100e13eb8 <_impl_backend$services$story_asset_local_extraction_route_service$$$function__5_handle_post+0x7f8>
100e13f04:     	ldr	x8, [x24, #0x8]
100e13f08:     	ldr	x8, [x8, #0x30]
100e13f0c:     	mov	x0, x24
100e13f10:     	blr	x8
100e13f14:     	ldr	x8, [x28]
100e13f18:     	cbnz	x8, 0x100e13ec0 <_impl_backend$services$story_asset_local_extraction_route_service$$$function__5_handle_post+0x800>
100e13f1c:     	ldr	x8, [x28, #0x8]
100e13f20:     	ldr	x8, [x8, #0x30]
100e13f24:     	mov	x0, x28
100e13f28:     	blr	x8
100e13f2c:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100e13f30:     	ldr	x8, [x8, #0x388]
100e13f34:     	cmp	x28, x8
100e13f38:     	b.ne	0x100e13ed0 <_impl_backend$services$story_asset_local_extraction_route_service$$$function__5_handle_post+0x810>
100e13f3c:     	adrp	x8, 0x102622000 <__MergedGlobals.111+0x168>
100e13f40:     	ldr	x2, [x8, #0x550]
100e13f44:     	mov	x0, x22
100e13f48:     	mov	x1, x21
100e13f4c:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
100e13f50:     	cbz	x0, 0x100e13f94 <_impl_backend$services$story_asset_local_extraction_route_service$$$function__5_handle_post+0x8d4>
100e13f54:     	mov	x25, x0
100e13f58:     	adrp	x8, 0x102622000 <__MergedGlobals.111+0x168>
100e13f5c:     	ldr	x2, [x8, #0x6a8]
100e13f60:     	mov	x0, x22
100e13f64:     	mov	x1, x25
100e13f68:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
100e13f6c:     	mov	x27, x0
100e13f70:     	ldr	x8, [x25]
100e13f74:     	subs	x8, x8, #0x1
100e13f78:     	str	x8, [x25]
100e13f7c:     	b.ne	0x100e13f90 <_impl_backend$services$story_asset_local_extraction_route_service$$$function__5_handle_post+0x8d0>
100e13f80:     	ldr	x8, [x25, #0x8]
100e13f84:     	ldr	x8, [x8, #0x30]
100e13f88:     	mov	x0, x25
100e13f8c:     	blr	x8
100e13f90:     	cbnz	x27, 0x100e144ac <_impl_backend$services$story_asset_local_extraction_route_service$$$function__5_handle_post+0xdec>
100e13f94:     	ldr	q0, [x22, #0x60]
100e13f98:     	stur	q0, [x29, #-0xc0]
100e13f9c:     	ldr	x8, [x22, #0x70]
100e13fa0:     	stur	x8, [x29, #-0xb0]
100e13fa4:     	stp	xzr, xzr, [x22, #0x68]
100e13fa8:     	str	xzr, [x22, #0x60]
100e13fac:     	mov	w1, #0x5d               ; =93
100e13fb0:     	ldur	q0, [x29, #-0xc0]
100e13fb4:     	str	q0, [sp, #0xe0]
100e13fb8:     	ldur	x8, [x29, #-0xb0]
100e13fbc:     	str	x8, [sp, #0xf0]
100e13fc0:     	stp	xzr, xzr, [x29, #-0xb8]
100e13fc4:     	stur	xzr, [x29, #-0xc0]
100e13fc8:     	ldr	x28, [x22, #0x140]
100e13fcc:     	cbz	x28, 0x100e13fdc <_impl_backend$services$story_asset_local_extraction_route_service$$$function__5_handle_post+0x91c>
100e13fd0:     	ldr	x8, [x28]
100e13fd4:     	add	x8, x8, #0x1
100e13fd8:     	str	x8, [x28]
100e13fdc:     	ldr	x20, [sp, #0xf0]
100e13fe0:     	mov	x0, x23
100e13fe4:     	bl	0x102443930 <_MAKE_TRACEBACK>
100e13fe8:     	cbz	x20, 0x100e13ffc <_impl_backend$services$story_asset_local_extraction_route_service$$$function__5_handle_post+0x93c>
100e13fec:     	str	x20, [x0, #0x10]
100e13ff0:     	ldr	x8, [x20]
100e13ff4:     	add	x8, x8, #0x1
100e13ff8:     	str	x8, [x20]
100e13ffc:     	ldr	x8, [sp, #0xf0]
100e14000:     	cbz	x8, 0x100e1402c <_impl_backend$services$story_asset_local_extraction_route_service$$$function__5_handle_post+0x96c>
100e14004:     	ldr	x9, [x8]
100e14008:     	subs	x9, x9, #0x1
100e1400c:     	str	x9, [x8]
100e14010:     	b.ne	0x100e1402c <_impl_backend$services$story_asset_local_extraction_route_service$$$function__5_handle_post+0x96c>
100e14014:     	ldr	x9, [x8, #0x8]
100e14018:     	ldr	x9, [x9, #0x30]
100e1401c:     	mov	x20, x0
100e14020:     	mov	x0, x8
100e14024:     	blr	x9
100e14028:     	mov	x0, x20
100e1402c:     	str	x0, [sp, #0xf0]
100e14030:     	add	x1, sp, #0xe0
100e14034:     	mov	x0, x22
100e14038:     	bl	0x100e12a14 <_PUBLISH_CURRENT_EXCEPTION>
100e1403c:     	ldr	x8, [x22, #0x140]
100e14040:     	ldr	x25, [x8, #0x8]
100e14044:     	bl	0x100e15f8c <_module_var_accessor_backend$services$story_asset_local_extraction_route_service$StoryAssetLocalWorkerUnavailable>
100e14048:     	cbz	x0, 0x100e14b68 <_impl_backend$services$story_asset_local_extraction_route_service$$$function__5_handle_post+0x14a8>
100e1404c:     	mov	x2, x0
100e14050:     	mov	x0, x22
100e14054:     	mov	x1, x25
100e14058:     	bl	0x100e12b54 <_EXCEPTION_MATCH_BOOL>
100e1405c:     	cbz	w0, 0x100e14088 <_impl_backend$services$story_asset_local_extraction_route_service$$$function__5_handle_post+0x9c8>
100e14060:     	cmn	w0, #0x1
100e14064:     	b.ne	0x100e14138 <_impl_backend$services$story_asset_local_extraction_route_service$$$function__5_handle_post+0xa78>
100e14068:     	ldr	q0, [x22, #0x60]
100e1406c:     	stur	q0, [x29, #-0xc0]
100e14070:     	ldr	x8, [x22, #0x70]
100e14074:     	stur	x8, [x29, #-0xb0]
100e14078:     	stp	xzr, xzr, [x22, #0x68]
100e1407c:     	str	xzr, [x22, #0x60]
100e14080:     	mov	w1, #0x60               ; =96
100e14084:     	b	0x100e14a10 <_impl_backend$services$story_asset_local_extraction_route_service$$$function__5_handle_post+0x1350>
100e14088:     	ldr	x8, [x22, #0x140]
100e1408c:     	ldr	x1, [x8, #0x8]
100e14090:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100e14094:     	ldr	x8, [x8, #0x1b8]
100e14098:     	ldr	x2, [x8]
100e1409c:     	mov	x0, x22
100e140a0:     	bl	0x100e12b54 <_EXCEPTION_MATCH_BOOL>
100e140a4:     	ldr	x25, [x22, #0x140]
100e140a8:     	cbz	w0, 0x100e1423c <_impl_backend$services$story_asset_local_extraction_route_service$$$function__5_handle_post+0xb7c>
100e140ac:     	ldr	x8, [x25]
100e140b0:     	add	x8, x8, #0x1
100e140b4:     	str	x8, [x25]
100e140b8:     	adrp	x8, 0x102622000 <__MergedGlobals.111+0x168>
100e140bc:     	ldr	x2, [x8, #0x5b8]
100e140c0:     	mov	x0, x22
100e140c4:     	mov	x1, x21
100e140c8:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
100e140cc:     	cbz	x0, 0x100e14344 <_impl_backend$services$story_asset_local_extraction_route_service$$$function__5_handle_post+0xc84>
100e140d0:     	mov	x26, x0
100e140d4:     	adrp	x8, 0x102622000 <__MergedGlobals.111+0x168>
100e140d8:     	ldr	x20, [x8, #0x6c0]
100e140dc:     	mov	x0, x25
100e140e0:     	bl	0x10256f3f4 <_BUILTIN_UNICODE1>
100e140e4:     	cbz	x0, 0x100e1439c <_impl_backend$services$story_asset_local_extraction_route_service$$$function__5_handle_post+0xcdc>
100e140e8:     	mov	x27, x0
100e140ec:     	str	x28, [sp, #0x90]
100e140f0:     	mov	w8, #0x63               ; =99
100e140f4:     	str	w8, [x23, #0x28]
100e140f8:     	stp	x20, x0, [x29, #-0xa0]
100e140fc:     	sub	x2, x29, #0xa0
100e14100:     	mov	x0, x22
100e14104:     	mov	x1, x26
100e14108:     	bl	0x10256ac34 <_CALL_FUNCTION_WITH_ARGS2>
100e1410c:     	mov	x28, x0
100e14110:     	ldr	x8, [x26]
100e14114:     	subs	x8, x8, #0x1
100e14118:     	str	x8, [x26]
100e1411c:     	b.eq	0x100e14634 <_impl_backend$services$story_asset_local_extraction_route_service$$$function__5_handle_post+0xf74>
100e14120:     	ldr	x8, [x27]
100e14124:     	subs	x8, x8, #0x1
100e14128:     	str	x8, [x27]
100e1412c:     	b.eq	0x100e14654 <_impl_backend$services$story_asset_local_extraction_route_service$$$function__5_handle_post+0xf94>
100e14130:     	cbnz	x28, 0x100e1484c <_impl_backend$services$story_asset_local_extraction_route_service$$$function__5_handle_post+0x118c>
100e14134:     	b	0x100e14668 <_impl_backend$services$story_asset_local_extraction_route_service$$$function__5_handle_post+0xfa8>
100e14138:     	ldr	x25, [x22, #0x140]
100e1413c:     	ldr	x8, [x25]
100e14140:     	add	x8, x8, #0x1
100e14144:     	str	x8, [x25]
100e14148:     	adrp	x8, 0x102622000 <__MergedGlobals.111+0x168>
100e1414c:     	ldr	x2, [x8, #0x5b8]
100e14150:     	mov	x0, x22
100e14154:     	mov	x1, x21
100e14158:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
100e1415c:     	cbz	x0, 0x100e14328 <_impl_backend$services$story_asset_local_extraction_route_service$$$function__5_handle_post+0xc68>
100e14160:     	mov	x26, x0
100e14164:     	adrp	x8, 0x102622000 <__MergedGlobals.111+0x168>
100e14168:     	ldr	x20, [x8, #0x6b8]
100e1416c:     	mov	x0, x25
100e14170:     	bl	0x10256f3f4 <_BUILTIN_UNICODE1>
100e14174:     	cbz	x0, 0x100e14360 <_impl_backend$services$story_asset_local_extraction_route_service$$$function__5_handle_post+0xca0>
100e14178:     	mov	x27, x0
100e1417c:     	str	x28, [sp, #0x90]
100e14180:     	mov	w8, #0x61               ; =97
100e14184:     	str	w8, [x23, #0x28]
100e14188:     	stp	x20, x0, [x29, #-0xa0]
100e1418c:     	sub	x2, x29, #0xa0
100e14190:     	mov	x0, x22
100e14194:     	mov	x1, x26
100e14198:     	bl	0x10256ac34 <_CALL_FUNCTION_WITH_ARGS2>
100e1419c:     	mov	x28, x0
100e141a0:     	ldr	x8, [x26]
100e141a4:     	subs	x8, x8, #0x1
100e141a8:     	str	x8, [x26]
100e141ac:     	b.eq	0x100e143d8 <_impl_backend$services$story_asset_local_extraction_route_service$$$function__5_handle_post+0xd18>
100e141b0:     	ldr	x8, [x27]
100e141b4:     	subs	x8, x8, #0x1
100e141b8:     	str	x8, [x27]
100e141bc:     	b.eq	0x100e143f8 <_impl_backend$services$story_asset_local_extraction_route_service$$$function__5_handle_post+0xd38>
100e141c0:     	cbnz	x28, 0x100e1484c <_impl_backend$services$story_asset_local_extraction_route_service$$$function__5_handle_post+0x118c>
100e141c4:     	b	0x100e1440c <_impl_backend$services$story_asset_local_extraction_route_service$$$function__5_handle_post+0xd4c>
100e141c8:     	adrp	x8, 0x102622000 <__MergedGlobals.111+0x168>
100e141cc:     	ldr	x1, [x8, #0x698]
100e141d0:     	bl	0x100e0ebb4 <_GET_STRING_DICT_VALUE>
100e141d4:     	mov	x1, x0
100e141d8:     	b	0x100e14204 <_impl_backend$services$story_asset_local_extraction_route_service$$$function__5_handle_post+0xb44>
100e141dc:     	adrp	x20, 0x102622000 <__MergedGlobals.111+0x168>
100e141e0:     	add	x20, x20, #0x538
100e141e4:     	ldr	x1, [x20, #0x160]
100e141e8:     	ldr	x2, [x1, #0x18]
100e141ec:     	mov	x0, x24
100e141f0:     	bl	0x10240ecb4 <_Nuitka_Py_unicodekeys_lookup_unicode>
100e141f4:     	str	x0, [x20]
100e141f8:     	tbnz	x0, #0x3f, 0x100e14208 <_impl_backend$services$story_asset_local_extraction_route_service$$$function__5_handle_post+0xb48>
100e141fc:     	add	x8, x25, x0, lsl #4
100e14200:     	ldr	x1, [x8, #0x8]
100e14204:     	cbnz	x1, 0x100e13888 <_impl_backend$services$story_asset_local_extraction_route_service$$$function__5_handle_post+0x1c8>
100e14208:     	sub	x1, x29, #0xc0
100e1420c:     	sub	x2, x29, #0x80
100e14210:     	mov	x0, x22
100e14214:     	bl	0x1024c1e38 <_impl_backend$services$story_asset_local_extraction_route_service$$$function__5_handle_post.cold.1>
100e14218:     	tbz	w0, #0x0, 0x100e14234 <_impl_backend$services$story_asset_local_extraction_route_service$$$function__5_handle_post+0xb74>
100e1421c:     	str	x27, [sp, #0x98]
100e14220:     	mov	x26, #0x0               ; =0
100e14224:     	mov	x25, #0x0               ; =0
100e14228:     	mov	x27, #0x0               ; =0
100e1422c:     	mov	x24, #0x0               ; =0
100e14230:     	b	0x100e138cc <_impl_backend$services$story_asset_local_extraction_route_service$$$function__5_handle_post+0x20c>
100e14234:     	ldur	x1, [x29, #-0x80]
100e14238:     	b	0x100e13888 <_impl_backend$services$story_asset_local_extraction_route_service$$$function__5_handle_post+0x1c8>
100e1423c:     	ldr	x1, [x25, #0x8]
100e14240:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100e14244:     	ldr	x8, [x8, #0xe0]
100e14248:     	ldr	x2, [x8]
100e1424c:     	mov	x0, x22
100e14250:     	bl	0x100e12b54 <_EXCEPTION_MATCH_BOOL>
100e14254:     	cbz	w0, 0x100e14478 <_impl_backend$services$story_asset_local_extraction_route_service$$$function__5_handle_post+0xdb8>
100e14258:     	ldr	x25, [x22, #0x140]
100e1425c:     	ldr	x8, [x25]
100e14260:     	add	x8, x8, #0x1
100e14264:     	str	x8, [x25]
100e14268:     	adrp	x8, 0x102622000 <__MergedGlobals.111+0x168>
100e1426c:     	ldr	x2, [x8, #0x5b8]
100e14270:     	mov	x0, x22
100e14274:     	mov	x1, x21
100e14278:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
100e1427c:     	cbz	x0, 0x100e146d4 <_impl_backend$services$story_asset_local_extraction_route_service$$$function__5_handle_post+0x1014>
100e14280:     	mov	x26, x0
100e14284:     	adrp	x8, 0x102622000 <__MergedGlobals.111+0x168>
100e14288:     	add	x8, x8, #0x6c8
100e1428c:     	ldp	x9, x20, [x8]
100e14290:     	stp	x9, x28, [sp, #0x88]
100e14294:     	mov	x0, x22
100e14298:     	mov	w1, #0x2                ; =2
100e1429c:     	bl	0x102416350 <_MAKE_TUPLE_EMPTY>
100e142a0:     	mov	x27, x0
100e142a4:     	ldr	x8, [x20]
100e142a8:     	add	x8, x8, #0x1
100e142ac:     	str	x8, [x20]
100e142b0:     	str	x20, [x0, #0x18]
100e142b4:     	mov	x0, x25
100e142b8:     	bl	0x10256f3f4 <_BUILTIN_UNICODE1>
100e142bc:     	cbz	x0, 0x100e148b0 <_impl_backend$services$story_asset_local_extraction_route_service$$$function__5_handle_post+0x11f0>
100e142c0:     	mov	x28, x0
100e142c4:     	bl	0x100e0f880 <_CHECK_IF_TRUE>
100e142c8:     	cmp	w0, #0x1
100e142cc:     	b.eq	0x100e14788 <_impl_backend$services$story_asset_local_extraction_route_service$$$function__5_handle_post+0x10c8>
100e142d0:     	cmn	w0, #0x1
100e142d4:     	b.ne	0x100e1471c <_impl_backend$services$story_asset_local_extraction_route_service$$$function__5_handle_post+0x105c>
100e142d8:     	ldr	q0, [x22, #0x60]
100e142dc:     	stur	q0, [x29, #-0xc0]
100e142e0:     	ldr	x8, [x22, #0x70]
100e142e4:     	stur	x8, [x29, #-0xb0]
100e142e8:     	stp	xzr, xzr, [x22, #0x68]
100e142ec:     	str	xzr, [x22, #0x60]
100e142f0:     	ldr	x8, [x28]
100e142f4:     	subs	x8, x8, #0x1
100e142f8:     	str	x8, [x28]
100e142fc:     	b.eq	0x100e14a80 <_impl_backend$services$story_asset_local_extraction_route_service$$$function__5_handle_post+0x13c0>
100e14300:     	ldr	x8, [x26]
100e14304:     	subs	x8, x8, #0x1
100e14308:     	str	x8, [x26]
100e1430c:     	b.eq	0x100e148d8 <_impl_backend$services$story_asset_local_extraction_route_service$$$function__5_handle_post+0x1218>
100e14310:     	ldr	x8, [x27]
100e14314:     	subs	x8, x8, #0x1
100e14318:     	str	x8, [x27]
100e1431c:     	b.eq	0x100e148f8 <_impl_backend$services$story_asset_local_extraction_route_service$$$function__5_handle_post+0x1238>
100e14320:     	mov	w1, #0x67               ; =103
100e14324:     	b	0x100e149bc <_impl_backend$services$story_asset_local_extraction_route_service$$$function__5_handle_post+0x12fc>
100e14328:     	ldr	q0, [x22, #0x60]
100e1432c:     	stur	q0, [x29, #-0xc0]
100e14330:     	ldr	x8, [x22, #0x70]
100e14334:     	stur	x8, [x29, #-0xb0]
100e14338:     	stp	xzr, xzr, [x22, #0x68]
100e1433c:     	str	xzr, [x22, #0x60]
100e14340:     	b	0x100e14428 <_impl_backend$services$story_asset_local_extraction_route_service$$$function__5_handle_post+0xd68>
100e14344:     	ldr	q0, [x22, #0x60]
100e14348:     	stur	q0, [x29, #-0xc0]
100e1434c:     	ldr	x8, [x22, #0x70]
100e14350:     	stur	x8, [x29, #-0xb0]
100e14354:     	stp	xzr, xzr, [x22, #0x68]
100e14358:     	str	xzr, [x22, #0x60]
100e1435c:     	b	0x100e14684 <_impl_backend$services$story_asset_local_extraction_route_service$$$function__5_handle_post+0xfc4>
100e14360:     	ldr	q0, [x22, #0x60]
100e14364:     	stur	q0, [x29, #-0xc0]
100e14368:     	ldr	x8, [x22, #0x70]
100e1436c:     	stur	x8, [x29, #-0xb0]
100e14370:     	stp	xzr, xzr, [x22, #0x68]
100e14374:     	str	xzr, [x22, #0x60]
100e14378:     	ldr	x8, [x26]
100e1437c:     	subs	x8, x8, #0x1
100e14380:     	str	x8, [x26]
100e14384:     	b.ne	0x100e14428 <_impl_backend$services$story_asset_local_extraction_route_service$$$function__5_handle_post+0xd68>
100e14388:     	ldr	x8, [x26, #0x8]
100e1438c:     	ldr	x8, [x8, #0x30]
100e14390:     	mov	x0, x26
100e14394:     	blr	x8
100e14398:     	b	0x100e14428 <_impl_backend$services$story_asset_local_extraction_route_service$$$function__5_handle_post+0xd68>
100e1439c:     	ldr	q0, [x22, #0x60]
100e143a0:     	stur	q0, [x29, #-0xc0]
100e143a4:     	ldr	x8, [x22, #0x70]
100e143a8:     	stur	x8, [x29, #-0xb0]
100e143ac:     	stp	xzr, xzr, [x22, #0x68]
100e143b0:     	str	xzr, [x22, #0x60]
100e143b4:     	ldr	x8, [x26]
100e143b8:     	subs	x8, x8, #0x1
100e143bc:     	str	x8, [x26]
100e143c0:     	b.ne	0x100e14684 <_impl_backend$services$story_asset_local_extraction_route_service$$$function__5_handle_post+0xfc4>
100e143c4:     	ldr	x8, [x26, #0x8]
100e143c8:     	ldr	x8, [x8, #0x30]
100e143cc:     	mov	x0, x26
100e143d0:     	blr	x8
100e143d4:     	b	0x100e14684 <_impl_backend$services$story_asset_local_extraction_route_service$$$function__5_handle_post+0xfc4>
100e143d8:     	ldr	x8, [x26, #0x8]
100e143dc:     	ldr	x8, [x8, #0x30]
100e143e0:     	mov	x0, x26
100e143e4:     	blr	x8
100e143e8:     	ldr	x8, [x27]
100e143ec:     	subs	x8, x8, #0x1
100e143f0:     	str	x8, [x27]
100e143f4:     	b.ne	0x100e141c0 <_impl_backend$services$story_asset_local_extraction_route_service$$$function__5_handle_post+0xb00>
100e143f8:     	ldr	x8, [x27, #0x8]
100e143fc:     	ldr	x8, [x8, #0x30]
100e14400:     	mov	x0, x27
100e14404:     	blr	x8
100e14408:     	cbnz	x28, 0x100e1484c <_impl_backend$services$story_asset_local_extraction_route_service$$$function__5_handle_post+0x118c>
100e1440c:     	ldr	q0, [x22, #0x60]
100e14410:     	stur	q0, [x29, #-0xc0]
100e14414:     	ldr	x8, [x22, #0x70]
100e14418:     	stur	x8, [x29, #-0xb0]
100e1441c:     	stp	xzr, xzr, [x22, #0x68]
100e14420:     	str	xzr, [x22, #0x60]
100e14424:     	ldr	x28, [sp, #0x90]
100e14428:     	ldur	q0, [x29, #-0xc0]
100e1442c:     	stur	q0, [x29, #-0xa0]
100e14430:     	ldur	x8, [x29, #-0xb0]
100e14434:     	stur	x8, [x29, #-0x90]
100e14438:     	stp	xzr, xzr, [x29, #-0xb8]
100e1443c:     	stur	xzr, [x29, #-0xc0]
100e14440:     	ldr	x8, [x25]
100e14444:     	subs	x8, x8, #0x1
100e14448:     	str	x8, [x25]
100e1444c:     	b.ne	0x100e14460 <_impl_backend$services$story_asset_local_extraction_route_service$$$function__5_handle_post+0xda0>
100e14450:     	ldr	x8, [x25, #0x8]
100e14454:     	ldr	x8, [x8, #0x30]
100e14458:     	mov	x0, x25
100e1445c:     	blr	x8
100e14460:     	ldur	q0, [x29, #-0xa0]
100e14464:     	stur	q0, [x29, #-0xc0]
100e14468:     	ldur	x8, [x29, #-0x90]
100e1446c:     	stur	x8, [x29, #-0xb0]
100e14470:     	mov	w1, #0x61               ; =97
100e14474:     	b	0x100e14a10 <_impl_backend$services$story_asset_local_extraction_route_service$$$function__5_handle_post+0x1350>
100e14478:     	sub	x1, x29, #0xc0
100e1447c:     	mov	x0, x22
100e14480:     	bl	0x10241475c <_RERAISE_EXCEPTION>
100e14484:     	tbz	w0, #0x0, 0x100e14f70 <_impl_backend$services$story_asset_local_extraction_route_service$$$function__5_handle_post+0x18b0>
100e14488:     	mov	w1, #0x0                ; =0
100e1448c:     	ldur	x8, [x29, #-0xb0]
100e14490:     	cbz	x8, 0x100e14a10 <_impl_backend$services$story_asset_local_extraction_route_service$$$function__5_handle_post+0x1350>
100e14494:     	ldr	x9, [x8, #0x18]
100e14498:     	cmp	x9, x23
100e1449c:     	b.ne	0x100e14a10 <_impl_backend$services$story_asset_local_extraction_route_service$$$function__5_handle_post+0x1350>
100e144a0:     	ldr	w8, [x8, #0x24]
100e144a4:     	str	w8, [x23, #0x28]
100e144a8:     	b	0x100e14a10 <_impl_backend$services$story_asset_local_extraction_route_service$$$function__5_handle_post+0x1350>
100e144ac:     	mov	x0, x24
100e144b0:     	bl	0x1024c18a8 <_MAKE_ITERATOR>
100e144b4:     	cbz	x0, 0x100e146f4 <_impl_backend$services$story_asset_local_extraction_route_service$$$function__5_handle_post+0x1034>
100e144b8:     	mov	x28, x0
100e144bc:     	mov	x0, x22
100e144c0:     	mov	x1, #0x0                ; =0
100e144c4:     	bl	0x102411438 <_MAKE_LIST_EMPTY>
100e144c8:     	mov	x20, x0
100e144cc:     	mov	x26, #0x0               ; =0
100e144d0:     	ldr	x8, [x28, #0x8]
100e144d4:     	ldr	x8, [x8, #0xe0]
100e144d8:     	cbz	x8, 0x100e14b88 <_impl_backend$services$story_asset_local_extraction_route_service$$$function__5_handle_post+0x14c8>
100e144dc:     	mov	x0, x28
100e144e0:     	blr	x8
100e144e4:     	cbz	x0, 0x100e14b98 <_impl_backend$services$story_asset_local_extraction_route_service$$$function__5_handle_post+0x14d8>
100e144e8:     	mov	x25, x0
100e144ec:     	cbz	x26, 0x100e14540 <_impl_backend$services$story_asset_local_extraction_route_service$$$function__5_handle_post+0xe80>
100e144f0:     	ldr	x8, [x26]
100e144f4:     	subs	x8, x8, #0x1
100e144f8:     	str	x8, [x26]
100e144fc:     	b.ne	0x100e14510 <_impl_backend$services$story_asset_local_extraction_route_service$$$function__5_handle_post+0xe50>
100e14500:     	ldr	x8, [x26, #0x8]
100e14504:     	ldr	x8, [x8, #0x30]
100e14508:     	mov	x0, x26
100e1450c:     	blr	x8
100e14510:     	ldr	x8, [x25]
100e14514:     	add	x8, x8, #0x1
100e14518:     	str	x8, [x25]
100e1451c:     	ldr	x8, [x26]
100e14520:     	subs	x8, x8, #0x1
100e14524:     	str	x8, [x26]
100e14528:     	b.ne	0x100e1454c <_impl_backend$services$story_asset_local_extraction_route_service$$$function__5_handle_post+0xe8c>
100e1452c:     	ldr	x8, [x26, #0x8]
100e14530:     	ldr	x8, [x8, #0x30]
100e14534:     	mov	x0, x26
100e14538:     	blr	x8
100e1453c:     	b	0x100e1454c <_impl_backend$services$story_asset_local_extraction_route_service$$$function__5_handle_post+0xe8c>
100e14540:     	ldr	x8, [x25]
100e14544:     	add	x8, x8, #0x1
100e14548:     	str	x8, [x25]
100e1454c:     	adrp	x8, 0x102622000 <__MergedGlobals.111+0x168>
100e14550:     	ldr	x2, [x8, #0x680]
100e14554:     	mov	x0, x22
100e14558:     	mov	x1, x25
100e1455c:     	bl	0x100e15d24 <_LOOKUP_SUBSCRIPT>
100e14560:     	cbz	x0, 0x100e14584 <_impl_backend$services$story_asset_local_extraction_route_service$$$function__5_handle_post+0xec4>
100e14564:     	mov	x1, x0
100e14568:     	mov	x0, x20
100e1456c:     	bl	0x10241197c <_LIST_APPEND1>
100e14570:     	tbz	w0, #0x0, 0x100e14584 <_impl_backend$services$story_asset_local_extraction_route_service$$$function__5_handle_post+0xec4>
100e14574:     	mov	x0, x22
100e14578:     	bl	0x100e1329c <_CONSIDER_THREADING>
100e1457c:     	mov	x26, x25
100e14580:     	tbnz	w0, #0x0, 0x100e144d0 <_impl_backend$services$story_asset_local_extraction_route_service$$$function__5_handle_post+0xe10>
100e14584:     	mov	x8, x22
100e14588:     	ldr	x9, [x8, #0x60]!
100e1458c:     	stur	x9, [x29, #-0xc0]
100e14590:     	mov	x26, x25
100e14594:     	ldp	x9, x10, [x22, #0x68]
100e14598:     	stp	xzr, xzr, [x8, #0x8]
100e1459c:     	str	xzr, [x8]
100e145a0:     	stur	x10, [x29, #-0x70]
100e145a4:     	stp	x9, xzr, [x29, #-0xb8]
100e145a8:     	ldur	q0, [x29, #-0xc0]
100e145ac:     	stur	q0, [x29, #-0x80]
100e145b0:     	stp	xzr, xzr, [x29, #-0xc0]
100e145b4:     	ldr	x8, [x28]
100e145b8:     	subs	x8, x8, #0x1
100e145bc:     	str	x8, [x28]
100e145c0:     	b.eq	0x100e14910 <_impl_backend$services$story_asset_local_extraction_route_service$$$function__5_handle_post+0x1250>
100e145c4:     	ldr	x8, [x20]
100e145c8:     	subs	x8, x8, #0x1
100e145cc:     	str	x8, [x20]
100e145d0:     	b.eq	0x100e14930 <_impl_backend$services$story_asset_local_extraction_route_service$$$function__5_handle_post+0x1270>
100e145d4:     	cbz	x26, 0x100e14944 <_impl_backend$services$story_asset_local_extraction_route_service$$$function__5_handle_post+0x1284>
100e145d8:     	ldr	x8, [x26]
100e145dc:     	subs	x8, x8, #0x1
100e145e0:     	str	x8, [x26]
100e145e4:     	b.ne	0x100e145f8 <_impl_backend$services$story_asset_local_extraction_route_service$$$function__5_handle_post+0xf38>
100e145e8:     	ldr	x8, [x26, #0x8]
100e145ec:     	ldr	x8, [x8, #0x30]
100e145f0:     	mov	x0, x26
100e145f4:     	blr	x8
100e145f8:     	ldur	q0, [x29, #-0x80]
100e145fc:     	stur	q0, [x29, #-0xe0]
100e14600:     	ldur	x8, [x29, #-0x70]
100e14604:     	stur	x8, [x29, #-0xd0]
100e14608:     	stp	xzr, xzr, [x29, #-0xb8]
100e1460c:     	stur	xzr, [x29, #-0xc0]
100e14610:     	ldr	x8, [x26]
100e14614:     	subs	x8, x8, #0x1
100e14618:     	str	x8, [x26]
100e1461c:     	b.ne	0x100e14954 <_impl_backend$services$story_asset_local_extraction_route_service$$$function__5_handle_post+0x1294>
100e14620:     	ldr	x8, [x26, #0x8]
100e14624:     	ldr	x8, [x8, #0x30]
100e14628:     	mov	x0, x26
100e1462c:     	blr	x8
100e14630:     	b	0x100e14954 <_impl_backend$services$story_asset_local_extraction_route_service$$$function__5_handle_post+0x1294>
100e14634:     	ldr	x8, [x26, #0x8]
100e14638:     	ldr	x8, [x8, #0x30]
100e1463c:     	mov	x0, x26
100e14640:     	blr	x8
100e14644:     	ldr	x8, [x27]
100e14648:     	subs	x8, x8, #0x1
100e1464c:     	str	x8, [x27]
100e14650:     	b.ne	0x100e14130 <_impl_backend$services$story_asset_local_extraction_route_service$$$function__5_handle_post+0xa70>
100e14654:     	ldr	x8, [x27, #0x8]
100e14658:     	ldr	x8, [x8, #0x30]
100e1465c:     	mov	x0, x27
100e14660:     	blr	x8
100e14664:     	cbnz	x28, 0x100e1484c <_impl_backend$services$story_asset_local_extraction_route_service$$$function__5_handle_post+0x118c>
100e14668:     	ldr	q0, [x22, #0x60]
100e1466c:     	stur	q0, [x29, #-0xc0]
100e14670:     	ldr	x8, [x22, #0x70]
100e14674:     	stur	x8, [x29, #-0xb0]
100e14678:     	stp	xzr, xzr, [x22, #0x68]
100e1467c:     	str	xzr, [x22, #0x60]
100e14680:     	ldr	x28, [sp, #0x90]
100e14684:     	ldur	q0, [x29, #-0xc0]
100e14688:     	stur	q0, [x29, #-0xa0]
100e1468c:     	ldur	x8, [x29, #-0xb0]
100e14690:     	stur	x8, [x29, #-0x90]
100e14694:     	stp	xzr, xzr, [x29, #-0xb8]
100e14698:     	stur	xzr, [x29, #-0xc0]
100e1469c:     	ldr	x8, [x25]
100e146a0:     	subs	x8, x8, #0x1
100e146a4:     	str	x8, [x25]
100e146a8:     	b.ne	0x100e146bc <_impl_backend$services$story_asset_local_extraction_route_service$$$function__5_handle_post+0xffc>
100e146ac:     	ldr	x8, [x25, #0x8]
100e146b0:     	ldr	x8, [x8, #0x30]
100e146b4:     	mov	x0, x25
100e146b8:     	blr	x8
100e146bc:     	ldur	q0, [x29, #-0xa0]
100e146c0:     	stur	q0, [x29, #-0xc0]
100e146c4:     	ldur	x8, [x29, #-0x90]
100e146c8:     	stur	x8, [x29, #-0xb0]
100e146cc:     	mov	w1, #0x63               ; =99
100e146d0:     	b	0x100e14a10 <_impl_backend$services$story_asset_local_extraction_route_service$$$function__5_handle_post+0x1350>
100e146d4:     	ldr	q0, [x22, #0x60]
100e146d8:     	stur	q0, [x29, #-0xc0]
100e146dc:     	ldr	x8, [x22, #0x70]
100e146e0:     	stur	x8, [x29, #-0xb0]
100e146e4:     	stp	xzr, xzr, [x22, #0x68]
100e146e8:     	str	xzr, [x22, #0x60]
100e146ec:     	mov	w1, #0x65               ; =101
100e146f0:     	b	0x100e149c0 <_impl_backend$services$story_asset_local_extraction_route_service$$$function__5_handle_post+0x1300>
100e146f4:     	ldr	q0, [x22, #0x60]
100e146f8:     	stur	q0, [x29, #-0xc0]
100e146fc:     	ldr	x8, [x22, #0x70]
100e14700:     	stur	x8, [x29, #-0xb0]
100e14704:     	stp	xzr, xzr, [x22, #0x68]
100e14708:     	str	xzr, [x22, #0x60]
100e1470c:     	stur	x8, [x29, #-0xd0]
100e14710:     	ldur	q0, [x29, #-0xc0]
100e14714:     	stur	q0, [x29, #-0xe0]
100e14718:     	b	0x100e14954 <_impl_backend$services$story_asset_local_extraction_route_service$$$function__5_handle_post+0x1294>
100e1471c:     	ldr	x8, [x28]
100e14720:     	subs	x8, x8, #0x1
100e14724:     	str	x8, [x28]
100e14728:     	b.ne	0x100e1473c <_impl_backend$services$story_asset_local_extraction_route_service$$$function__5_handle_post+0x107c>
100e1472c:     	ldr	x8, [x28, #0x8]
100e14730:     	ldr	x8, [x8, #0x30]
100e14734:     	mov	x0, x28
100e14738:     	blr	x8
100e1473c:     	mov	x0, x25
100e14740:     	bl	0x10240cddc <_BUILTIN_TYPE1>
100e14744:     	mov	x20, x0
100e14748:     	adrp	x8, 0x1025d0000 <_Nuitka_Loader_Type+0x30>
100e1474c:     	add	x8, x8, #0xf78
100e14750:     	ldr	x2, [x8, #0x68]
100e14754:     	mov	x0, x22
100e14758:     	mov	x1, x20
100e1475c:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
100e14760:     	mov	x28, x0
100e14764:     	ldr	x8, [x20]
100e14768:     	subs	x8, x8, #0x1
100e1476c:     	str	x8, [x20]
100e14770:     	b.ne	0x100e14784 <_impl_backend$services$story_asset_local_extraction_route_service$$$function__5_handle_post+0x10c4>
100e14774:     	ldr	x8, [x20, #0x8]
100e14778:     	ldr	x8, [x8, #0x30]
100e1477c:     	mov	x0, x20
100e14780:     	blr	x8
100e14784:     	cbz	x28, 0x100e148b0 <_impl_backend$services$story_asset_local_extraction_route_service$$$function__5_handle_post+0x11f0>
100e14788:     	adrp	x20, 0x1025d0000 <_Nuitka_Loader_Type+0x30>
100e1478c:     	add	x20, x20, #0xf78
100e14790:     	ldr	x2, [x20, #0x48]
100e14794:     	mov	x0, x22
100e14798:     	mov	x1, x28
100e1479c:     	bl	0x10241882c <_BUILTIN_FORMAT>
100e147a0:     	str	x0, [sp, #0x80]
100e147a4:     	ldr	x8, [x28]
100e147a8:     	subs	x8, x8, #0x1
100e147ac:     	str	x8, [x28]
100e147b0:     	b.ne	0x100e147c4 <_impl_backend$services$story_asset_local_extraction_route_service$$$function__5_handle_post+0x1104>
100e147b4:     	ldr	x8, [x28, #0x8]
100e147b8:     	ldr	x8, [x8, #0x30]
100e147bc:     	mov	x0, x28
100e147c0:     	blr	x8
100e147c4:     	ldr	x8, [sp, #0x80]
100e147c8:     	cbz	x8, 0x100e148b0 <_impl_backend$services$story_asset_local_extraction_route_service$$$function__5_handle_post+0x11f0>
100e147cc:     	ldr	x8, [sp, #0x80]
100e147d0:     	str	x8, [x27, #0x20]
100e147d4:     	ldr	x0, [x20, #0x48]
100e147d8:     	mov	x1, x27
100e147dc:     	bl	0x102592ee0 <dyld_stub_binder+0x102592ee0>
100e147e0:     	mov	x20, x0
100e147e4:     	ldr	x8, [x27]
100e147e8:     	subs	x8, x8, #0x1
100e147ec:     	str	x8, [x27]
100e147f0:     	b.ne	0x100e14804 <_impl_backend$services$story_asset_local_extraction_route_service$$$function__5_handle_post+0x1144>
100e147f4:     	ldr	x8, [x27, #0x8]
100e147f8:     	ldr	x8, [x8, #0x30]
100e147fc:     	mov	x0, x27
100e14800:     	blr	x8
100e14804:     	mov	w8, #0x65               ; =101
100e14808:     	str	w8, [x23, #0x28]
100e1480c:     	ldr	x8, [sp, #0x88]
100e14810:     	stp	x8, x20, [x29, #-0xa0]
100e14814:     	sub	x2, x29, #0xa0
100e14818:     	mov	x0, x22
100e1481c:     	mov	x1, x26
100e14820:     	bl	0x10256ac34 <_CALL_FUNCTION_WITH_ARGS2>
100e14824:     	mov	x28, x0
100e14828:     	ldr	x8, [x26]
100e1482c:     	subs	x8, x8, #0x1
100e14830:     	str	x8, [x26]
100e14834:     	b.eq	0x100e1496c <_impl_backend$services$story_asset_local_extraction_route_service$$$function__5_handle_post+0x12ac>
100e14838:     	ldr	x8, [x20]
100e1483c:     	subs	x8, x8, #0x1
100e14840:     	str	x8, [x20]
100e14844:     	b.eq	0x100e1498c <_impl_backend$services$story_asset_local_extraction_route_service$$$function__5_handle_post+0x12cc>
100e14848:     	cbz	x28, 0x100e149a0 <_impl_backend$services$story_asset_local_extraction_route_service$$$function__5_handle_post+0x12e0>
100e1484c:     	ldr	x8, [x25]
100e14850:     	subs	x8, x8, #0x1
100e14854:     	str	x8, [x25]
100e14858:     	ldr	x27, [sp, #0x98]
100e1485c:     	b.ne	0x100e14870 <_impl_backend$services$story_asset_local_extraction_route_service$$$function__5_handle_post+0x11b0>
100e14860:     	ldr	x8, [x25, #0x8]
100e14864:     	ldr	x8, [x8, #0x30]
100e14868:     	mov	x0, x25
100e1486c:     	blr	x8
100e14870:     	ldr	x0, [x22, #0x140]
100e14874:     	ldr	x8, [sp, #0x90]
100e14878:     	str	x8, [x22, #0x140]
100e1487c:     	cbz	x0, 0x100e1489c <_impl_backend$services$story_asset_local_extraction_route_service$$$function__5_handle_post+0x11dc>
100e14880:     	ldr	x8, [x0]
100e14884:     	subs	x8, x8, #0x1
100e14888:     	str	x8, [x0]
100e1488c:     	b.ne	0x100e1489c <_impl_backend$services$story_asset_local_extraction_route_service$$$function__5_handle_post+0x11dc>
100e14890:     	ldr	x8, [x0, #0x8]
100e14894:     	ldr	x8, [x8, #0x30]
100e14898:     	blr	x8
100e1489c:     	mov	x26, #0x0               ; =0
100e148a0:     	mov	x25, #0x0               ; =0
100e148a4:     	adrp	x23, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100e148a8:     	ldr	x23, [x23, #0x388]
100e148ac:     	b	0x100e138fc <_impl_backend$services$story_asset_local_extraction_route_service$$$function__5_handle_post+0x23c>
100e148b0:     	ldr	q0, [x22, #0x60]
100e148b4:     	stur	q0, [x29, #-0xc0]
100e148b8:     	ldr	x8, [x22, #0x70]
100e148bc:     	stur	x8, [x29, #-0xb0]
100e148c0:     	stp	xzr, xzr, [x22, #0x68]
100e148c4:     	str	xzr, [x22, #0x60]
100e148c8:     	ldr	x8, [x26]
100e148cc:     	subs	x8, x8, #0x1
100e148d0:     	str	x8, [x26]
100e148d4:     	b.ne	0x100e14310 <_impl_backend$services$story_asset_local_extraction_route_service$$$function__5_handle_post+0xc50>
100e148d8:     	ldr	x8, [x26, #0x8]
100e148dc:     	ldr	x8, [x8, #0x30]
100e148e0:     	mov	x0, x26
100e148e4:     	blr	x8
100e148e8:     	ldr	x8, [x27]
100e148ec:     	subs	x8, x8, #0x1
100e148f0:     	str	x8, [x27]
100e148f4:     	b.ne	0x100e14320 <_impl_backend$services$story_asset_local_extraction_route_service$$$function__5_handle_post+0xc60>
100e148f8:     	ldr	x8, [x27, #0x8]
100e148fc:     	ldr	x8, [x8, #0x30]
100e14900:     	mov	x0, x27
100e14904:     	blr	x8
100e14908:     	mov	w1, #0x67               ; =103
100e1490c:     	b	0x100e149bc <_impl_backend$services$story_asset_local_extraction_route_service$$$function__5_handle_post+0x12fc>
100e14910:     	ldr	x8, [x28, #0x8]
100e14914:     	ldr	x8, [x8, #0x30]
100e14918:     	mov	x0, x28
100e1491c:     	blr	x8
100e14920:     	ldr	x8, [x20]
100e14924:     	subs	x8, x8, #0x1
100e14928:     	str	x8, [x20]
100e1492c:     	b.ne	0x100e145d4 <_impl_backend$services$story_asset_local_extraction_route_service$$$function__5_handle_post+0xf14>
100e14930:     	ldr	x8, [x20, #0x8]
100e14934:     	ldr	x8, [x8, #0x30]
100e14938:     	mov	x0, x20
100e1493c:     	blr	x8
100e14940:     	cbnz	x26, 0x100e145d8 <_impl_backend$services$story_asset_local_extraction_route_service$$$function__5_handle_post+0xf18>
100e14944:     	ldur	q0, [x29, #-0x80]
100e14948:     	stur	q0, [x29, #-0xe0]
100e1494c:     	ldur	x8, [x29, #-0x70]
100e14950:     	stur	x8, [x29, #-0xd0]
100e14954:     	ldur	q0, [x29, #-0xe0]
100e14958:     	stur	q0, [x29, #-0xc0]
100e1495c:     	ldur	x8, [x29, #-0xd0]
100e14960:     	stur	x8, [x29, #-0xb0]
100e14964:     	mov	w1, #0x5e               ; =94
100e14968:     	b	0x100e13fb0 <_impl_backend$services$story_asset_local_extraction_route_service$$$function__5_handle_post+0x8f0>
100e1496c:     	ldr	x8, [x26, #0x8]
100e14970:     	ldr	x8, [x8, #0x30]
100e14974:     	mov	x0, x26
100e14978:     	blr	x8
100e1497c:     	ldr	x8, [x20]
100e14980:     	subs	x8, x8, #0x1
100e14984:     	str	x8, [x20]
100e14988:     	b.ne	0x100e14848 <_impl_backend$services$story_asset_local_extraction_route_service$$$function__5_handle_post+0x1188>
100e1498c:     	ldr	x8, [x20, #0x8]
100e14990:     	ldr	x8, [x8, #0x30]
100e14994:     	mov	x0, x20
100e14998:     	blr	x8
100e1499c:     	cbnz	x28, 0x100e1484c <_impl_backend$services$story_asset_local_extraction_route_service$$$function__5_handle_post+0x118c>
100e149a0:     	ldr	q0, [x22, #0x60]
100e149a4:     	stur	q0, [x29, #-0xc0]
100e149a8:     	ldr	x8, [x22, #0x70]
100e149ac:     	stur	x8, [x29, #-0xb0]
100e149b0:     	stp	xzr, xzr, [x22, #0x68]
100e149b4:     	str	xzr, [x22, #0x60]
100e149b8:     	mov	w1, #0x65               ; =101
100e149bc:     	ldr	x28, [sp, #0x90]
100e149c0:     	ldur	q0, [x29, #-0xc0]
100e149c4:     	stur	q0, [x29, #-0xa0]
100e149c8:     	ldur	x8, [x29, #-0xb0]
100e149cc:     	stur	x8, [x29, #-0x90]
100e149d0:     	stp	xzr, xzr, [x29, #-0xb8]
100e149d4:     	stur	xzr, [x29, #-0xc0]
100e149d8:     	ldr	x8, [x25]
100e149dc:     	subs	x8, x8, #0x1
100e149e0:     	str	x8, [x25]
100e149e4:     	b.ne	0x100e14a00 <_impl_backend$services$story_asset_local_extraction_route_service$$$function__5_handle_post+0x1340>
100e149e8:     	ldr	x8, [x25, #0x8]
100e149ec:     	ldr	x8, [x8, #0x30]
100e149f0:     	mov	x0, x25
100e149f4:     	mov	x20, x1
100e149f8:     	blr	x8
100e149fc:     	mov	x1, x20
100e14a00:     	ldur	q0, [x29, #-0xa0]
100e14a04:     	stur	q0, [x29, #-0xc0]
100e14a08:     	ldur	x8, [x29, #-0x90]
100e14a0c:     	stur	x8, [x29, #-0xb0]
100e14a10:     	ldur	q0, [x29, #-0xc0]
100e14a14:     	str	q0, [sp, #0xc0]
100e14a18:     	ldur	x8, [x29, #-0xb0]
100e14a1c:     	str	x8, [sp, #0xd0]
100e14a20:     	stp	xzr, xzr, [x29, #-0xb8]
100e14a24:     	stur	xzr, [x29, #-0xc0]
100e14a28:     	ldr	x0, [x22, #0x140]
100e14a2c:     	str	x28, [x22, #0x140]
100e14a30:     	cbz	x0, 0x100e14a58 <_impl_backend$services$story_asset_local_extraction_route_service$$$function__5_handle_post+0x1398>
100e14a34:     	ldr	x8, [x0]
100e14a38:     	subs	x8, x8, #0x1
100e14a3c:     	str	x8, [x0]
100e14a40:     	b.ne	0x100e14a58 <_impl_backend$services$story_asset_local_extraction_route_service$$$function__5_handle_post+0x1398>
100e14a44:     	ldr	x8, [x0, #0x8]
100e14a48:     	ldr	x8, [x8, #0x30]
100e14a4c:     	mov	x20, x1
100e14a50:     	blr	x8
100e14a54:     	mov	x1, x20
100e14a58:     	mov	x26, #0x0               ; =0
100e14a5c:     	mov	x25, #0x0               ; =0
100e14a60:     	mov	w28, #0x0               ; =0
100e14a64:     	ldr	q0, [sp, #0xc0]
100e14a68:     	stur	q0, [x29, #-0xc0]
100e14a6c:     	ldr	x8, [sp, #0xd0]
100e14a70:     	stur	x8, [x29, #-0xb0]
100e14a74:     	adrp	x27, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100e14a78:     	ldr	x27, [x27, #0x388]
100e14a7c:     	b	0x100e13a58 <_impl_backend$services$story_asset_local_extraction_route_service$$$function__5_handle_post+0x398>
100e14a80:     	ldr	x8, [x28, #0x8]
100e14a84:     	ldr	x8, [x8, #0x30]
100e14a88:     	mov	x0, x28
100e14a8c:     	blr	x8
100e14a90:     	ldr	x8, [x26]
100e14a94:     	subs	x8, x8, #0x1
100e14a98:     	str	x8, [x26]
100e14a9c:     	b.ne	0x100e14310 <_impl_backend$services$story_asset_local_extraction_route_service$$$function__5_handle_post+0xc50>
100e14aa0:     	b	0x100e148d8 <_impl_backend$services$story_asset_local_extraction_route_service$$$function__5_handle_post+0x1218>
100e14aa4:     	sub	x1, x29, #0xc0
100e14aa8:     	sub	x2, x29, #0x80
100e14aac:     	mov	x0, x22
100e14ab0:     	bl	0x1024c1f8c <_impl_backend$services$story_asset_local_extraction_route_service$$$function__5_handle_post.cold.3>
100e14ab4:     	b	0x100e14ac8 <_impl_backend$services$story_asset_local_extraction_route_service$$$function__5_handle_post+0x1408>
100e14ab8:     	sub	x1, x29, #0xc0
100e14abc:     	sub	x2, x29, #0x80
100e14ac0:     	mov	x0, x22
100e14ac4:     	bl	0x1024c1f0c <_impl_backend$services$story_asset_local_extraction_route_service$$$function__5_handle_post.cold.2>
100e14ac8:     	ldur	x28, [x29, #-0x80]
100e14acc:     	ldur	q0, [x29, #-0xc0]
100e14ad0:     	stur	q0, [x29, #-0x80]
100e14ad4:     	ldur	x8, [x29, #-0xb0]
100e14ad8:     	stur	x8, [x29, #-0x70]
100e14adc:     	stp	xzr, xzr, [x29, #-0xb8]
100e14ae0:     	stur	xzr, [x29, #-0xc0]
100e14ae4:     	ldr	x8, [x25]
100e14ae8:     	subs	x8, x8, #0x1
100e14aec:     	str	x8, [x25]
100e14af0:     	b.ne	0x100e14b04 <_impl_backend$services$story_asset_local_extraction_route_service$$$function__5_handle_post+0x1444>
100e14af4:     	ldr	x8, [x25, #0x8]
100e14af8:     	ldr	x8, [x8, #0x30]
100e14afc:     	mov	x0, x25
100e14b00:     	blr	x8
100e14b04:     	ldur	q0, [x29, #-0x80]
100e14b08:     	stur	q0, [x29, #-0xe0]
100e14b0c:     	ldur	x8, [x29, #-0x70]
100e14b10:     	stur	x8, [x29, #-0xd0]
100e14b14:     	stp	xzr, xzr, [x29, #-0xb8]
100e14b18:     	stur	xzr, [x29, #-0xc0]
100e14b1c:     	cbz	x24, 0x100e14b40 <_impl_backend$services$story_asset_local_extraction_route_service$$$function__5_handle_post+0x1480>
100e14b20:     	ldr	x8, [x24]
100e14b24:     	subs	x8, x8, #0x1
100e14b28:     	str	x8, [x24]
100e14b2c:     	b.ne	0x100e14b40 <_impl_backend$services$story_asset_local_extraction_route_service$$$function__5_handle_post+0x1480>
100e14b30:     	ldr	x8, [x24, #0x8]
100e14b34:     	ldr	x8, [x8, #0x30]
100e14b38:     	mov	x0, x24
100e14b3c:     	blr	x8
100e14b40:     	cbz	x28, 0x100e13a30 <_impl_backend$services$story_asset_local_extraction_route_service$$$function__5_handle_post+0x370>
100e14b44:     	ldr	x8, [x28]
100e14b48:     	subs	x8, x8, #0x1
100e14b4c:     	str	x8, [x28]
100e14b50:     	b.ne	0x100e13a30 <_impl_backend$services$story_asset_local_extraction_route_service$$$function__5_handle_post+0x370>
100e14b54:     	ldr	x8, [x28, #0x8]
100e14b58:     	ldr	x8, [x8, #0x30]
100e14b5c:     	mov	x0, x28
100e14b60:     	blr	x8
100e14b64:     	b	0x100e13a30 <_impl_backend$services$story_asset_local_extraction_route_service$$$function__5_handle_post+0x370>
100e14b68:     	adrp	x8, 0x102622000 <__MergedGlobals.111+0x168>
100e14b6c:     	ldr	x2, [x8, #0x6b0]
100e14b70:     	sub	x1, x29, #0xc0
100e14b74:     	mov	x0, x22
100e14b78:     	bl	0x10256ea78 <_RAISE_CURRENT_EXCEPTION_NAME_ERROR>
100e14b7c:     	mov	w1, #0x60               ; =96
100e14b80:     	b	0x100e14a10 <_impl_backend$services$story_asset_local_extraction_route_service$$$function__5_handle_post+0x1350>
100e14b84:     	bl	0x1025930f0 <dyld_stub_binder+0x1025930f0>
100e14b88:     	adrp	x0, 0x102599000 <dyld_stub_binder+0x102599000>
100e14b8c:     	add	x0, x0, #0x9c7
100e14b90:     	mov	x1, x28
100e14b94:     	bl	0x102406f00 <_SET_CURRENT_EXCEPTION_TYPE_COMPLAINT>
100e14b98:     	mov	x0, x22
100e14b9c:     	bl	0x100e12d9c <_CHECK_AND_CLEAR_STOP_ITERATION_OCCURRED>
100e14ba0:     	tbz	w0, #0x0, 0x100e14bd8 <_impl_backend$services$story_asset_local_extraction_route_service$$$function__5_handle_post+0x1518>
100e14ba4:     	ldr	x8, [x20]
100e14ba8:     	add	x8, x8, #0x1
100e14bac:     	str	x8, [x20]
100e14bb0:     	ldr	x8, [x28]
100e14bb4:     	subs	x8, x8, #0x1
100e14bb8:     	str	x8, [x28]
100e14bbc:     	b.eq	0x100e14be8 <_impl_backend$services$story_asset_local_extraction_route_service$$$function__5_handle_post+0x1528>
100e14bc0:     	ldr	x8, [x20]
100e14bc4:     	subs	x8, x8, #0x1
100e14bc8:     	str	x8, [x20]
100e14bcc:     	b.eq	0x100e14c08 <_impl_backend$services$story_asset_local_extraction_route_service$$$function__5_handle_post+0x1548>
100e14bd0:     	cbnz	x26, 0x100e14c1c <_impl_backend$services$story_asset_local_extraction_route_service$$$function__5_handle_post+0x155c>
100e14bd4:     	b	0x100e14c5c <_impl_backend$services$story_asset_local_extraction_route_service$$$function__5_handle_post+0x159c>
100e14bd8:     	mov	x8, x22
100e14bdc:     	ldr	x9, [x8, #0x60]!
100e14be0:     	stur	x9, [x29, #-0xc0]
100e14be4:     	b	0x100e14594 <_impl_backend$services$story_asset_local_extraction_route_service$$$function__5_handle_post+0xed4>
100e14be8:     	ldr	x8, [x28, #0x8]
100e14bec:     	ldr	x8, [x8, #0x30]
100e14bf0:     	mov	x0, x28
100e14bf4:     	blr	x8
100e14bf8:     	ldr	x8, [x20]
100e14bfc:     	subs	x8, x8, #0x1
100e14c00:     	str	x8, [x20]
100e14c04:     	b.ne	0x100e14bd0 <_impl_backend$services$story_asset_local_extraction_route_service$$$function__5_handle_post+0x1510>
100e14c08:     	ldr	x8, [x20, #0x8]
100e14c0c:     	ldr	x8, [x8, #0x30]
100e14c10:     	mov	x0, x20
100e14c14:     	blr	x8
100e14c18:     	cbz	x26, 0x100e14c5c <_impl_backend$services$story_asset_local_extraction_route_service$$$function__5_handle_post+0x159c>
100e14c1c:     	ldr	x8, [x26]
100e14c20:     	subs	x8, x8, #0x1
100e14c24:     	str	x8, [x26]
100e14c28:     	b.ne	0x100e14c40 <_impl_backend$services$story_asset_local_extraction_route_service$$$function__5_handle_post+0x1580>
100e14c2c:     	ldr	x8, [x26, #0x8]
100e14c30:     	ldr	x8, [x8, #0x30]
100e14c34:     	mov	x0, x26
100e14c38:     	blr	x8
100e14c3c:     	ldr	x8, [x26]
100e14c40:     	subs	x8, x8, #0x1
100e14c44:     	str	x8, [x26]
100e14c48:     	b.ne	0x100e14c5c <_impl_backend$services$story_asset_local_extraction_route_service$$$function__5_handle_post+0x159c>
100e14c4c:     	ldr	x8, [x26, #0x8]
100e14c50:     	ldr	x8, [x8, #0x30]
100e14c54:     	mov	x0, x26
100e14c58:     	blr	x8
100e14c5c:     	mov	w8, #0x5d               ; =93
100e14c60:     	str	w8, [x23, #0x28]
100e14c64:     	mov	x0, x22
100e14c68:     	mov	x1, x27
100e14c6c:     	mov	x2, x20
100e14c70:     	bl	0x10256a528 <_CALL_FUNCTION_WITH_SINGLE_ARG>
100e14c74:     	mov	x25, x0
100e14c78:     	ldr	x8, [x27]
100e14c7c:     	subs	x8, x8, #0x1
100e14c80:     	str	x8, [x27]
100e14c84:     	b.eq	0x100e14ca0 <_impl_backend$services$story_asset_local_extraction_route_service$$$function__5_handle_post+0x15e0>
100e14c88:     	ldr	x8, [x20]
100e14c8c:     	subs	x8, x8, #0x1
100e14c90:     	str	x8, [x20]
100e14c94:     	b.eq	0x100e14cc0 <_impl_backend$services$story_asset_local_extraction_route_service$$$function__5_handle_post+0x1600>
100e14c98:     	cbnz	x25, 0x100e14cd4 <_impl_backend$services$story_asset_local_extraction_route_service$$$function__5_handle_post+0x1614>
100e14c9c:     	b	0x100e13f94 <_impl_backend$services$story_asset_local_extraction_route_service$$$function__5_handle_post+0x8d4>
100e14ca0:     	ldr	x8, [x27, #0x8]
100e14ca4:     	ldr	x8, [x8, #0x30]
100e14ca8:     	mov	x0, x27
100e14cac:     	blr	x8
100e14cb0:     	ldr	x8, [x20]
100e14cb4:     	subs	x8, x8, #0x1
100e14cb8:     	str	x8, [x20]
100e14cbc:     	b.ne	0x100e14c98 <_impl_backend$services$story_asset_local_extraction_route_service$$$function__5_handle_post+0x15d8>
100e14cc0:     	ldr	x8, [x20, #0x8]
100e14cc4:     	ldr	x8, [x8, #0x30]
100e14cc8:     	mov	x0, x20
100e14ccc:     	blr	x8
100e14cd0:     	cbz	x25, 0x100e13f94 <_impl_backend$services$story_asset_local_extraction_route_service$$$function__5_handle_post+0x8d4>
100e14cd4:     	adrp	x8, 0x1025d0000 <_Nuitka_Loader_Type+0x30>
100e14cd8:     	add	x8, x8, #0xf78
100e14cdc:     	mov	x20, x8
100e14ce0:     	ldr	x2, [x8, #0x160]
100e14ce4:     	mov	x0, x22
100e14ce8:     	mov	x1, x25
100e14cec:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
100e14cf0:     	cbz	x0, 0x100e14ed4 <_impl_backend$services$story_asset_local_extraction_route_service$$$function__5_handle_post+0x1814>
100e14cf4:     	mov	x27, x0
100e14cf8:     	mov	w8, #0x69               ; =105
100e14cfc:     	str	w8, [x23, #0x28]
100e14d00:     	adrp	x8, 0x102622000 <__MergedGlobals.111+0x168>
100e14d04:     	ldr	x2, [x8, #0x6d8]
100e14d08:     	mov	x0, x22
100e14d0c:     	mov	x1, x27
100e14d10:     	bl	0x10257083c <_CALL_FUNCTION_WITH_POS_ARGS1>
100e14d14:     	mov	x26, x0
100e14d18:     	ldr	x8, [x27]
100e14d1c:     	subs	x8, x8, #0x1
100e14d20:     	str	x8, [x27]
100e14d24:     	b.ne	0x100e14d38 <_impl_backend$services$story_asset_local_extraction_route_service$$$function__5_handle_post+0x1678>
100e14d28:     	ldr	x8, [x27, #0x8]
100e14d2c:     	ldr	x8, [x8, #0x30]
100e14d30:     	mov	x0, x27
100e14d34:     	blr	x8
100e14d38:     	cbz	x26, 0x100e14ed8 <_impl_backend$services$story_asset_local_extraction_route_service$$$function__5_handle_post+0x1818>
100e14d3c:     	adrp	x1, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100e14d40:     	ldr	x1, [x1, #0x230]
100e14d44:     	mov	x0, x26
100e14d48:     	bl	0x102592cc4 <dyld_stub_binder+0x102592cc4>
100e14d4c:     	cmn	w0, #0x1
100e14d50:     	b.eq	0x100e14f04 <_impl_backend$services$story_asset_local_extraction_route_service$$$function__5_handle_post+0x1844>
100e14d54:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100e14d58:     	ldr	x8, [x8, #0x3a0]
100e14d5c:     	adrp	x9, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100e14d60:     	ldr	x9, [x9, #0x380]
100e14d64:     	cmp	w0, #0x0
100e14d68:     	csel	x0, x9, x8, eq
100e14d6c:     	bl	0x100e0f880 <_CHECK_IF_TRUE>
100e14d70:     	cbz	w0, 0x100e14fb8 <_impl_backend$services$story_asset_local_extraction_route_service$$$function__5_handle_post+0x18f8>
100e14d74:     	cmn	w0, #0x1
100e14d78:     	b.eq	0x100e14f04 <_impl_backend$services$story_asset_local_extraction_route_service$$$function__5_handle_post+0x1844>
100e14d7c:     	mov	x0, x22
100e14d80:     	mov	x1, x26
100e14d84:     	bl	0x10256fa2c <_BUILTIN_LEN>
100e14d88:     	cbz	x0, 0x100e14f04 <_impl_backend$services$story_asset_local_extraction_route_service$$$function__5_handle_post+0x1844>
100e14d8c:     	mov	x27, x0
100e14d90:     	mov	x0, x22
100e14d94:     	mov	x1, x24
100e14d98:     	bl	0x10256fa2c <_BUILTIN_LEN>
100e14d9c:     	cbz	x0, 0x100e14f30 <_impl_backend$services$story_asset_local_extraction_route_service$$$function__5_handle_post+0x1870>
100e14da0:     	mov	x28, x0
100e14da4:     	mov	x0, x27
100e14da8:     	mov	x1, x28
100e14dac:     	bl	0x102431db8 <_RICH_COMPARE_EQ_CBOOL_LONG_LONG>
100e14db0:     	str	w0, [sp, #0x90]
100e14db4:     	ldr	x8, [x27]
100e14db8:     	subs	x8, x8, #0x1
100e14dbc:     	str	x8, [x27]
100e14dc0:     	b.eq	0x100e14f80 <_impl_backend$services$story_asset_local_extraction_route_service$$$function__5_handle_post+0x18c0>
100e14dc4:     	ldr	x8, [x28]
100e14dc8:     	subs	x8, x8, #0x1
100e14dcc:     	str	x8, [x28]
100e14dd0:     	b.eq	0x100e14fa0 <_impl_backend$services$story_asset_local_extraction_route_service$$$function__5_handle_post+0x18e0>
100e14dd4:     	ldr	w8, [sp, #0x90]
100e14dd8:     	tbz	w8, #0x0, 0x100e14fb8 <_impl_backend$services$story_asset_local_extraction_route_service$$$function__5_handle_post+0x18f8>
100e14ddc:     	adrp	x8, 0x102622000 <__MergedGlobals.111+0x168>
100e14de0:     	ldr	x2, [x8, #0x6e8]
100e14de4:     	mov	x0, x22
100e14de8:     	mov	x1, x21
100e14dec:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
100e14df0:     	str	x0, [sp, #0x90]
100e14df4:     	cbz	x0, 0x100e15020 <_impl_backend$services$story_asset_local_extraction_route_service$$$function__5_handle_post+0x1960>
100e14df8:     	adrp	x8, 0x102622000 <__MergedGlobals.111+0x168>
100e14dfc:     	ldr	x8, [x8, #0x6f0]
100e14e00:     	str	x8, [sp, #0x88]
100e14e04:     	ldr	x2, [x20, #0x160]
100e14e08:     	mov	x0, x22
100e14e0c:     	mov	x1, x25
100e14e10:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
100e14e14:     	cbz	x0, 0x100e151a0 <_impl_backend$services$story_asset_local_extraction_route_service$$$function__5_handle_post+0x1ae0>
100e14e18:     	mov	x28, x0
100e14e1c:     	mov	w8, #0x6e               ; =110
100e14e20:     	str	w8, [x23, #0x28]
100e14e24:     	adrp	x8, 0x102622000 <__MergedGlobals.111+0x168>
100e14e28:     	ldr	x2, [x8, #0x6f8]
100e14e2c:     	mov	x0, x22
100e14e30:     	mov	x1, x28
100e14e34:     	bl	0x10257083c <_CALL_FUNCTION_WITH_POS_ARGS1>
100e14e38:     	mov	x27, x0
100e14e3c:     	ldr	x8, [x28]
100e14e40:     	subs	x8, x8, #0x1
100e14e44:     	str	x8, [x28]
100e14e48:     	b.ne	0x100e14e5c <_impl_backend$services$story_asset_local_extraction_route_service$$$function__5_handle_post+0x179c>
100e14e4c:     	ldr	x8, [x28, #0x8]
100e14e50:     	ldr	x8, [x8, #0x30]
100e14e54:     	mov	x0, x28
100e14e58:     	blr	x8
100e14e5c:     	cbz	x27, 0x100e151a0 <_impl_backend$services$story_asset_local_extraction_route_service$$$function__5_handle_post+0x1ae0>
100e14e60:     	mov	x0, x27
100e14e64:     	bl	0x100e0f880 <_CHECK_IF_TRUE>
100e14e68:     	cmp	w0, #0x1
100e14e6c:     	b.eq	0x100e1507c <_impl_backend$services$story_asset_local_extraction_route_service$$$function__5_handle_post+0x19bc>
100e14e70:     	cmn	w0, #0x1
100e14e74:     	b.ne	0x100e1504c <_impl_backend$services$story_asset_local_extraction_route_service$$$function__5_handle_post+0x198c>
100e14e78:     	ldr	q0, [x22, #0x60]
100e14e7c:     	stur	q0, [x29, #-0xc0]
100e14e80:     	ldr	x8, [x22, #0x70]
100e14e84:     	stur	x8, [x29, #-0xb0]
100e14e88:     	stp	xzr, xzr, [x22, #0x68]
100e14e8c:     	str	xzr, [x22, #0x60]
100e14e90:     	ldr	x9, [sp, #0x90]
100e14e94:     	ldr	x8, [x9]
100e14e98:     	subs	x8, x8, #0x1
100e14e9c:     	str	x8, [x9]
100e14ea0:     	b.ne	0x100e14eb4 <_impl_backend$services$story_asset_local_extraction_route_service$$$function__5_handle_post+0x17f4>
100e14ea4:     	ldr	x0, [sp, #0x90]
100e14ea8:     	ldr	x8, [x0, #0x8]
100e14eac:     	ldr	x8, [x8, #0x30]
100e14eb0:     	blr	x8
100e14eb4:     	ldr	x8, [x27]
100e14eb8:     	subs	x8, x8, #0x1
100e14ebc:     	str	x8, [x27]
100e14ec0:     	b.ne	0x100e151dc <_impl_backend$services$story_asset_local_extraction_route_service$$$function__5_handle_post+0x1b1c>
100e14ec4:     	ldr	x8, [x27, #0x8]
100e14ec8:     	ldr	x8, [x8, #0x30]
100e14ecc:     	mov	x0, x27
100e14ed0:     	b	0x100e151d8 <_impl_backend$services$story_asset_local_extraction_route_service$$$function__5_handle_post+0x1b18>
100e14ed4:     	mov	x26, #0x0               ; =0
100e14ed8:     	mov	w28, #0x0               ; =0
100e14edc:     	ldr	q0, [x22, #0x60]
100e14ee0:     	stur	q0, [x29, #-0xc0]
100e14ee4:     	ldr	x8, [x22, #0x70]
100e14ee8:     	stur	x8, [x29, #-0xb0]
100e14eec:     	stp	xzr, xzr, [x22, #0x68]
100e14ef0:     	str	xzr, [x22, #0x60]
100e14ef4:     	adrp	x27, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100e14ef8:     	ldr	x27, [x27, #0x388]
100e14efc:     	mov	w1, #0x69               ; =105
100e14f00:     	b	0x100e13a58 <_impl_backend$services$story_asset_local_extraction_route_service$$$function__5_handle_post+0x398>
100e14f04:     	mov	w28, #0x0               ; =0
100e14f08:     	ldr	q0, [x22, #0x60]
100e14f0c:     	stur	q0, [x29, #-0xc0]
100e14f10:     	ldr	x8, [x22, #0x70]
100e14f14:     	stur	x8, [x29, #-0xb0]
100e14f18:     	stp	xzr, xzr, [x22, #0x68]
100e14f1c:     	str	xzr, [x22, #0x60]
100e14f20:     	adrp	x27, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100e14f24:     	ldr	x27, [x27, #0x388]
100e14f28:     	mov	w1, #0x6a               ; =106
100e14f2c:     	b	0x100e13a58 <_impl_backend$services$story_asset_local_extraction_route_service$$$function__5_handle_post+0x398>
100e14f30:     	ldr	q0, [x22, #0x60]
100e14f34:     	stur	q0, [x29, #-0xc0]
100e14f38:     	ldr	x8, [x22, #0x70]
100e14f3c:     	stur	x8, [x29, #-0xb0]
100e14f40:     	stp	xzr, xzr, [x22, #0x68]
100e14f44:     	str	xzr, [x22, #0x60]
100e14f48:     	ldr	x8, [x27]
100e14f4c:     	subs	x8, x8, #0x1
100e14f50:     	str	x8, [x27]
100e14f54:     	b.ne	0x100e14f68 <_impl_backend$services$story_asset_local_extraction_route_service$$$function__5_handle_post+0x18a8>
100e14f58:     	ldr	x8, [x27, #0x8]
100e14f5c:     	ldr	x8, [x8, #0x30]
100e14f60:     	mov	x0, x27
100e14f64:     	blr	x8
100e14f68:     	mov	w28, #0x0               ; =0
100e14f6c:     	b	0x100e14f20 <_impl_backend$services$story_asset_local_extraction_route_service$$$function__5_handle_post+0x1860>
100e14f70:     	mov	w1, #0x5c               ; =92
100e14f74:     	ldur	x8, [x29, #-0xb0]
100e14f78:     	cbnz	x8, 0x100e14494 <_impl_backend$services$story_asset_local_extraction_route_service$$$function__5_handle_post+0xdd4>
100e14f7c:     	b	0x100e14a10 <_impl_backend$services$story_asset_local_extraction_route_service$$$function__5_handle_post+0x1350>
100e14f80:     	ldr	x8, [x27, #0x8]
100e14f84:     	ldr	x8, [x8, #0x30]
100e14f88:     	mov	x0, x27
100e14f8c:     	blr	x8
100e14f90:     	ldr	x8, [x28]
100e14f94:     	subs	x8, x8, #0x1
100e14f98:     	str	x8, [x28]
100e14f9c:     	b.ne	0x100e14dd4 <_impl_backend$services$story_asset_local_extraction_route_service$$$function__5_handle_post+0x1714>
100e14fa0:     	ldr	x8, [x28, #0x8]
100e14fa4:     	ldr	x8, [x8, #0x30]
100e14fa8:     	mov	x0, x28
100e14fac:     	blr	x8
100e14fb0:     	ldr	w8, [sp, #0x90]
100e14fb4:     	tbnz	w8, #0x0, 0x100e14ddc <_impl_backend$services$story_asset_local_extraction_route_service$$$function__5_handle_post+0x171c>
100e14fb8:     	mov	w8, #0x6b               ; =107
100e14fbc:     	str	w8, [x23, #0x28]
100e14fc0:     	adrp	x8, 0x102622000 <__MergedGlobals.111+0x168>
100e14fc4:     	add	x8, x8, #0x5b8
100e14fc8:     	ldr	x2, [x8]
100e14fcc:     	ldr	x8, [x8, #0x128]
100e14fd0:     	add	x3, x8, #0x18
100e14fd4:     	mov	x0, x22
100e14fd8:     	mov	x1, x21
100e14fdc:     	bl	0x102575604 <_CALL_METHOD_WITH_ARGS2>
100e14fe0:     	mov	x28, x0
100e14fe4:     	cbz	x0, 0x100e14ff8 <_impl_backend$services$story_asset_local_extraction_route_service$$$function__5_handle_post+0x1938>
100e14fe8:     	adrp	x23, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100e14fec:     	ldr	x23, [x23, #0x388]
100e14ff0:     	ldr	x27, [sp, #0x98]
100e14ff4:     	b	0x100e138fc <_impl_backend$services$story_asset_local_extraction_route_service$$$function__5_handle_post+0x23c>
100e14ff8:     	ldr	q0, [x22, #0x60]
100e14ffc:     	stur	q0, [x29, #-0xc0]
100e15000:     	ldr	x8, [x22, #0x70]
100e15004:     	stur	x8, [x29, #-0xb0]
100e15008:     	stp	xzr, xzr, [x22, #0x68]
100e1500c:     	str	xzr, [x22, #0x60]
100e15010:     	adrp	x27, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100e15014:     	ldr	x27, [x27, #0x388]
100e15018:     	mov	w1, #0x6b               ; =107
100e1501c:     	b	0x100e13a58 <_impl_backend$services$story_asset_local_extraction_route_service$$$function__5_handle_post+0x398>
100e15020:     	mov	w28, #0x0               ; =0
100e15024:     	ldr	q0, [x22, #0x60]
100e15028:     	stur	q0, [x29, #-0xc0]
100e1502c:     	ldr	x8, [x22, #0x70]
100e15030:     	stur	x8, [x29, #-0xb0]
100e15034:     	stp	xzr, xzr, [x22, #0x68]
100e15038:     	str	xzr, [x22, #0x60]
100e1503c:     	adrp	x27, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100e15040:     	ldr	x27, [x27, #0x388]
100e15044:     	mov	w1, #0x6c               ; =108
100e15048:     	b	0x100e13a58 <_impl_backend$services$story_asset_local_extraction_route_service$$$function__5_handle_post+0x398>
100e1504c:     	ldr	x8, [x27]
100e15050:     	subs	x8, x8, #0x1
100e15054:     	str	x8, [x27]
100e15058:     	b.ne	0x100e1506c <_impl_backend$services$story_asset_local_extraction_route_service$$$function__5_handle_post+0x19ac>
100e1505c:     	ldr	x8, [x27, #0x8]
100e15060:     	ldr	x8, [x8, #0x30]
100e15064:     	mov	x0, x27
100e15068:     	blr	x8
100e1506c:     	ldr	x27, [x20, #0x48]
100e15070:     	ldr	x8, [x27]
100e15074:     	add	x8, x8, #0x1
100e15078:     	str	x8, [x27]
100e1507c:     	mov	x0, x27
100e15080:     	bl	0x10256f3f4 <_BUILTIN_UNICODE1>
100e15084:     	mov	x28, x0
100e15088:     	ldr	x8, [x27]
100e1508c:     	subs	x8, x8, #0x1
100e15090:     	str	x8, [x27]
100e15094:     	b.ne	0x100e150a8 <_impl_backend$services$story_asset_local_extraction_route_service$$$function__5_handle_post+0x19e8>
100e15098:     	ldr	x8, [x27, #0x8]
100e1509c:     	ldr	x8, [x8, #0x30]
100e150a0:     	mov	x0, x27
100e150a4:     	blr	x8
100e150a8:     	cbz	x28, 0x100e151a0 <_impl_backend$services$story_asset_local_extraction_route_service$$$function__5_handle_post+0x1ae0>
100e150ac:     	mov	w0, #0x4                ; =4
100e150b0:     	bl	0x102592fd0 <dyld_stub_binder+0x102592fd0>
100e150b4:     	str	x0, [sp, #0x80]
100e150b8:     	ldr	x1, [sp, #0x88]
100e150bc:     	mov	x2, x28
100e150c0:     	bl	0x102592904 <dyld_stub_binder+0x102592904>
100e150c4:     	ldr	x8, [x28]
100e150c8:     	subs	x8, x8, #0x1
100e150cc:     	str	x8, [x28]
100e150d0:     	b.ne	0x100e150e4 <_impl_backend$services$story_asset_local_extraction_route_service$$$function__5_handle_post+0x1a24>
100e150d4:     	ldr	x8, [x28, #0x8]
100e150d8:     	ldr	x8, [x8, #0x30]
100e150dc:     	mov	x0, x28
100e150e0:     	blr	x8
100e150e4:     	adrp	x8, 0x102622000 <__MergedGlobals.111+0x168>
100e150e8:     	ldr	x8, [x8, #0x700]
100e150ec:     	str	x8, [sp, #0x88]
100e150f0:     	ldr	x2, [x20, #0x160]
100e150f4:     	mov	x0, x22
100e150f8:     	mov	x1, x25
100e150fc:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
100e15100:     	cbz	x0, 0x100e1532c <_impl_backend$services$story_asset_local_extraction_route_service$$$function__5_handle_post+0x1c6c>
100e15104:     	mov	x28, x0
100e15108:     	mov	w8, #0x6f               ; =111
100e1510c:     	str	w8, [x23, #0x28]
100e15110:     	adrp	x8, 0x102622000 <__MergedGlobals.111+0x168>
100e15114:     	ldr	x2, [x8, #0x708]
100e15118:     	mov	x0, x22
100e1511c:     	mov	x1, x28
100e15120:     	bl	0x10257083c <_CALL_FUNCTION_WITH_POS_ARGS1>
100e15124:     	mov	x27, x0
100e15128:     	ldr	x8, [x28]
100e1512c:     	subs	x8, x8, #0x1
100e15130:     	str	x8, [x28]
100e15134:     	b.ne	0x100e15148 <_impl_backend$services$story_asset_local_extraction_route_service$$$function__5_handle_post+0x1a88>
100e15138:     	ldr	x8, [x28, #0x8]
100e1513c:     	ldr	x8, [x8, #0x30]
100e15140:     	mov	x0, x28
100e15144:     	blr	x8
100e15148:     	cbz	x27, 0x100e1532c <_impl_backend$services$story_asset_local_extraction_route_service$$$function__5_handle_post+0x1c6c>
100e1514c:     	mov	x0, x27
100e15150:     	bl	0x100e0f880 <_CHECK_IF_TRUE>
100e15154:     	cmp	w0, #0x1
100e15158:     	b.eq	0x100e15220 <_impl_backend$services$story_asset_local_extraction_route_service$$$function__5_handle_post+0x1b60>
100e1515c:     	cmn	w0, #0x1
100e15160:     	b.ne	0x100e151f0 <_impl_backend$services$story_asset_local_extraction_route_service$$$function__5_handle_post+0x1b30>
100e15164:     	ldr	q0, [x22, #0x60]
100e15168:     	stur	q0, [x29, #-0xc0]
100e1516c:     	ldr	x8, [x22, #0x70]
100e15170:     	stur	x8, [x29, #-0xb0]
100e15174:     	stp	xzr, xzr, [x22, #0x68]
100e15178:     	str	xzr, [x22, #0x60]
100e1517c:     	ldr	x8, [x27]
100e15180:     	subs	x8, x8, #0x1
100e15184:     	str	x8, [x27]
100e15188:     	b.ne	0x100e15344 <_impl_backend$services$story_asset_local_extraction_route_service$$$function__5_handle_post+0x1c84>
100e1518c:     	ldr	x8, [x27, #0x8]
100e15190:     	ldr	x8, [x8, #0x30]
100e15194:     	mov	x0, x27
100e15198:     	blr	x8
100e1519c:     	b	0x100e15344 <_impl_backend$services$story_asset_local_extraction_route_service$$$function__5_handle_post+0x1c84>
100e151a0:     	ldr	q0, [x22, #0x60]
100e151a4:     	stur	q0, [x29, #-0xc0]
100e151a8:     	ldr	x8, [x22, #0x70]
100e151ac:     	stur	x8, [x29, #-0xb0]
100e151b0:     	stp	xzr, xzr, [x22, #0x68]
100e151b4:     	str	xzr, [x22, #0x60]
100e151b8:     	ldr	x9, [sp, #0x90]
100e151bc:     	ldr	x8, [x9]
100e151c0:     	subs	x8, x8, #0x1
100e151c4:     	str	x8, [x9]
100e151c8:     	b.ne	0x100e151dc <_impl_backend$services$story_asset_local_extraction_route_service$$$function__5_handle_post+0x1b1c>
100e151cc:     	ldr	x0, [sp, #0x90]
100e151d0:     	ldr	x8, [x0, #0x8]
100e151d4:     	ldr	x8, [x8, #0x30]
100e151d8:     	blr	x8
100e151dc:     	mov	w28, #0x0               ; =0
100e151e0:     	adrp	x27, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100e151e4:     	ldr	x27, [x27, #0x388]
100e151e8:     	mov	w1, #0x6e               ; =110
100e151ec:     	b	0x100e13a58 <_impl_backend$services$story_asset_local_extraction_route_service$$$function__5_handle_post+0x398>
100e151f0:     	ldr	x8, [x27]
100e151f4:     	subs	x8, x8, #0x1
100e151f8:     	str	x8, [x27]
100e151fc:     	b.ne	0x100e15210 <_impl_backend$services$story_asset_local_extraction_route_service$$$function__5_handle_post+0x1b50>
100e15200:     	ldr	x8, [x27, #0x8]
100e15204:     	ldr	x8, [x8, #0x30]
100e15208:     	mov	x0, x27
100e1520c:     	blr	x8
100e15210:     	ldr	x27, [x20, #0x48]
100e15214:     	ldr	x8, [x27]
100e15218:     	add	x8, x8, #0x1
100e1521c:     	str	x8, [x27]
100e15220:     	mov	x0, x27
100e15224:     	bl	0x10256f3f4 <_BUILTIN_UNICODE1>
100e15228:     	mov	x28, x0
100e1522c:     	ldr	x8, [x27]
100e15230:     	subs	x8, x8, #0x1
100e15234:     	str	x8, [x27]
100e15238:     	b.ne	0x100e1524c <_impl_backend$services$story_asset_local_extraction_route_service$$$function__5_handle_post+0x1b8c>
100e1523c:     	ldr	x8, [x27, #0x8]
100e15240:     	ldr	x8, [x8, #0x30]
100e15244:     	mov	x0, x27
100e15248:     	blr	x8
100e1524c:     	cbz	x28, 0x100e1532c <_impl_backend$services$story_asset_local_extraction_route_service$$$function__5_handle_post+0x1c6c>
100e15250:     	ldp	x0, x1, [sp, #0x80]
100e15254:     	mov	x2, x28
100e15258:     	bl	0x102592904 <dyld_stub_binder+0x102592904>
100e1525c:     	ldr	x8, [x28]
100e15260:     	subs	x8, x8, #0x1
100e15264:     	str	x8, [x28]
100e15268:     	b.ne	0x100e1527c <_impl_backend$services$story_asset_local_extraction_route_service$$$function__5_handle_post+0x1bbc>
100e1526c:     	ldr	x8, [x28, #0x8]
100e15270:     	ldr	x8, [x8, #0x30]
100e15274:     	mov	x0, x28
100e15278:     	blr	x8
100e1527c:     	adrp	x8, 0x102622000 <__MergedGlobals.111+0x168>
100e15280:     	ldr	x8, [x8, #0x710]
100e15284:     	str	x8, [sp, #0x88]
100e15288:     	ldr	x2, [x20, #0x160]
100e1528c:     	mov	x0, x22
100e15290:     	mov	x1, x25
100e15294:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
100e15298:     	cbz	x0, 0x100e154a0 <_impl_backend$services$story_asset_local_extraction_route_service$$$function__5_handle_post+0x1de0>
100e1529c:     	mov	x28, x0
100e152a0:     	mov	w8, #0x70               ; =112
100e152a4:     	str	w8, [x23, #0x28]
100e152a8:     	adrp	x8, 0x102622000 <__MergedGlobals.111+0x168>
100e152ac:     	ldr	x2, [x8, #0x718]
100e152b0:     	mov	x0, x22
100e152b4:     	mov	x1, x28
100e152b8:     	bl	0x10257083c <_CALL_FUNCTION_WITH_POS_ARGS1>
100e152bc:     	mov	x27, x0
100e152c0:     	ldr	x8, [x28]
100e152c4:     	subs	x8, x8, #0x1
100e152c8:     	str	x8, [x28]
100e152cc:     	b.ne	0x100e152e0 <_impl_backend$services$story_asset_local_extraction_route_service$$$function__5_handle_post+0x1c20>
100e152d0:     	ldr	x8, [x28, #0x8]
100e152d4:     	ldr	x8, [x8, #0x30]
100e152d8:     	mov	x0, x28
100e152dc:     	blr	x8
100e152e0:     	cbz	x27, 0x100e154a0 <_impl_backend$services$story_asset_local_extraction_route_service$$$function__5_handle_post+0x1de0>
100e152e4:     	mov	x0, x27
100e152e8:     	bl	0x100e0f880 <_CHECK_IF_TRUE>
100e152ec:     	cmp	w0, #0x1
100e152f0:     	b.eq	0x100e153d8 <_impl_backend$services$story_asset_local_extraction_route_service$$$function__5_handle_post+0x1d18>
100e152f4:     	cmn	w0, #0x1
100e152f8:     	b.ne	0x100e153a8 <_impl_backend$services$story_asset_local_extraction_route_service$$$function__5_handle_post+0x1ce8>
100e152fc:     	ldr	q0, [x22, #0x60]
100e15300:     	stur	q0, [x29, #-0xc0]
100e15304:     	ldr	x8, [x22, #0x70]
100e15308:     	stur	x8, [x29, #-0xb0]
100e1530c:     	stp	xzr, xzr, [x22, #0x68]
100e15310:     	str	xzr, [x22, #0x60]
100e15314:     	ldr	x8, [x27]
100e15318:     	subs	x8, x8, #0x1
100e1531c:     	str	x8, [x27]
100e15320:     	b.eq	0x100e154c0 <_impl_backend$services$story_asset_local_extraction_route_service$$$function__5_handle_post+0x1e00>
100e15324:     	mov	w8, #0x70               ; =112
100e15328:     	b	0x100e15348 <_impl_backend$services$story_asset_local_extraction_route_service$$$function__5_handle_post+0x1c88>
100e1532c:     	ldr	q0, [x22, #0x60]
100e15330:     	stur	q0, [x29, #-0xc0]
100e15334:     	ldr	x8, [x22, #0x70]
100e15338:     	stur	x8, [x29, #-0xb0]
100e1533c:     	stp	xzr, xzr, [x22, #0x68]
100e15340:     	str	xzr, [x22, #0x60]
100e15344:     	mov	w8, #0x6f               ; =111
100e15348:     	str	w8, [sp, #0x88]
100e1534c:     	ldr	x9, [sp, #0x90]
100e15350:     	ldr	x8, [x9]
100e15354:     	subs	x8, x8, #0x1
100e15358:     	str	x8, [x9]
100e1535c:     	b.ne	0x100e15370 <_impl_backend$services$story_asset_local_extraction_route_service$$$function__5_handle_post+0x1cb0>
100e15360:     	ldr	x0, [sp, #0x90]
100e15364:     	ldr	x8, [x0, #0x8]
100e15368:     	ldr	x8, [x8, #0x30]
100e1536c:     	blr	x8
100e15370:     	ldr	x9, [sp, #0x80]
100e15374:     	ldr	x8, [x9]
100e15378:     	subs	x8, x8, #0x1
100e1537c:     	str	x8, [x9]
100e15380:     	b.ne	0x100e15394 <_impl_backend$services$story_asset_local_extraction_route_service$$$function__5_handle_post+0x1cd4>
100e15384:     	ldr	x0, [sp, #0x80]
100e15388:     	ldr	x8, [x0, #0x8]
100e1538c:     	ldr	x8, [x8, #0x30]
100e15390:     	blr	x8
100e15394:     	mov	w28, #0x0               ; =0
100e15398:     	adrp	x27, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100e1539c:     	ldr	x27, [x27, #0x388]
100e153a0:     	ldr	w1, [sp, #0x88]
100e153a4:     	b	0x100e13a58 <_impl_backend$services$story_asset_local_extraction_route_service$$$function__5_handle_post+0x398>
100e153a8:     	ldr	x8, [x27]
100e153ac:     	subs	x8, x8, #0x1
100e153b0:     	str	x8, [x27]
100e153b4:     	b.ne	0x100e153c8 <_impl_backend$services$story_asset_local_extraction_route_service$$$function__5_handle_post+0x1d08>
100e153b8:     	ldr	x8, [x27, #0x8]
100e153bc:     	ldr	x8, [x8, #0x30]
100e153c0:     	mov	x0, x27
100e153c4:     	blr	x8
100e153c8:     	ldr	x27, [x20, #0x48]
100e153cc:     	ldr	x8, [x27]
100e153d0:     	add	x8, x8, #0x1
100e153d4:     	str	x8, [x27]
100e153d8:     	mov	x0, x27
100e153dc:     	bl	0x10256f3f4 <_BUILTIN_UNICODE1>
100e153e0:     	mov	x28, x0
100e153e4:     	ldr	x8, [x27]
100e153e8:     	subs	x8, x8, #0x1
100e153ec:     	str	x8, [x27]
100e153f0:     	b.ne	0x100e15404 <_impl_backend$services$story_asset_local_extraction_route_service$$$function__5_handle_post+0x1d44>
100e153f4:     	ldr	x8, [x27, #0x8]
100e153f8:     	ldr	x8, [x8, #0x30]
100e153fc:     	mov	x0, x27
100e15400:     	blr	x8
100e15404:     	cbz	x28, 0x100e154a0 <_impl_backend$services$story_asset_local_extraction_route_service$$$function__5_handle_post+0x1de0>
100e15408:     	ldp	x0, x1, [sp, #0x80]
100e1540c:     	mov	x2, x28
100e15410:     	bl	0x102592904 <dyld_stub_binder+0x102592904>
100e15414:     	ldr	x8, [x28]
100e15418:     	subs	x8, x8, #0x1
100e1541c:     	str	x8, [x28]
100e15420:     	b.ne	0x100e15434 <_impl_backend$services$story_asset_local_extraction_route_service$$$function__5_handle_post+0x1d74>
100e15424:     	ldr	x8, [x28, #0x8]
100e15428:     	ldr	x8, [x8, #0x30]
100e1542c:     	mov	x0, x28
100e15430:     	blr	x8
100e15434:     	adrp	x8, 0x102622000 <__MergedGlobals.111+0x168>
100e15438:     	ldr	x8, [x8, #0x720]
100e1543c:     	str	x8, [sp, #0x88]
100e15440:     	mov	w8, #0x7c               ; =124
100e15444:     	str	w8, [x23, #0x28]
100e15448:     	stp	x24, x26, [x29, #-0x80]
100e1544c:     	adrp	x1, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100e15450:     	ldr	x1, [x1, #0x2c8]
100e15454:     	sub	x2, x29, #0x80
100e15458:     	mov	x0, x22
100e1545c:     	bl	0x10256ac34 <_CALL_FUNCTION_WITH_ARGS2>
100e15460:     	cbnz	x0, 0x100e154d8 <_impl_backend$services$story_asset_local_extraction_route_service$$$function__5_handle_post+0x1e18>
100e15464:     	ldr	q0, [x22, #0x60]
100e15468:     	stur	q0, [x29, #-0xc0]
100e1546c:     	ldr	x8, [x22, #0x70]
100e15470:     	stur	x8, [x29, #-0xb0]
100e15474:     	stp	xzr, xzr, [x22, #0x68]
100e15478:     	str	xzr, [x22, #0x60]
100e1547c:     	stur	x8, [x29, #-0x90]
100e15480:     	ldur	q0, [x29, #-0xc0]
100e15484:     	stur	q0, [x29, #-0xa0]
100e15488:     	ldur	q0, [x29, #-0xa0]
100e1548c:     	stur	q0, [x29, #-0xc0]
100e15490:     	ldur	x8, [x29, #-0x90]
100e15494:     	stur	x8, [x29, #-0xb0]
100e15498:     	mov	w8, #0x71               ; =113
100e1549c:     	b	0x100e15348 <_impl_backend$services$story_asset_local_extraction_route_service$$$function__5_handle_post+0x1c88>
100e154a0:     	ldr	q0, [x22, #0x60]
100e154a4:     	stur	q0, [x29, #-0xc0]
100e154a8:     	ldr	x8, [x22, #0x70]
100e154ac:     	stur	x8, [x29, #-0xb0]
100e154b0:     	stp	xzr, xzr, [x22, #0x68]
100e154b4:     	str	xzr, [x22, #0x60]
100e154b8:     	mov	w8, #0x70               ; =112
100e154bc:     	b	0x100e15348 <_impl_backend$services$story_asset_local_extraction_route_service$$$function__5_handle_post+0x1c88>
100e154c0:     	ldr	x8, [x27, #0x8]
100e154c4:     	ldr	x8, [x8, #0x30]
100e154c8:     	mov	x0, x27
100e154cc:     	blr	x8
100e154d0:     	mov	w8, #0x70               ; =112
100e154d4:     	b	0x100e15348 <_impl_backend$services$story_asset_local_extraction_route_service$$$function__5_handle_post+0x1c88>
100e154d8:     	mov	x27, x0
100e154dc:     	bl	0x1024c18a8 <_MAKE_ITERATOR>
100e154e0:     	str	x0, [sp, #0x78]
100e154e4:     	ldr	x8, [x27]
100e154e8:     	subs	x8, x8, #0x1
100e154ec:     	str	x8, [x27]
100e154f0:     	b.ne	0x100e15504 <_impl_backend$services$story_asset_local_extraction_route_service$$$function__5_handle_post+0x1e44>
100e154f4:     	ldr	x8, [x27, #0x8]
100e154f8:     	ldr	x8, [x8, #0x30]
100e154fc:     	mov	x0, x27
100e15500:     	blr	x8
100e15504:     	ldr	x8, [sp, #0x78]
100e15508:     	cbz	x8, 0x100e15464 <_impl_backend$services$story_asset_local_extraction_route_service$$$function__5_handle_post+0x1da4>
100e1550c:     	mov	x0, x22
100e15510:     	mov	x1, #0x0                ; =0
100e15514:     	bl	0x102411438 <_MAKE_LIST_EMPTY>
100e15518:     	str	x0, [sp, #0x48]
100e1551c:     	mov	x28, #0x0               ; =0
100e15520:     	stp	xzr, xzr, [sp, #0x58]
100e15524:     	ldr	x8, [sp, #0x78]
100e15528:     	ldr	x8, [x8, #0x8]
100e1552c:     	ldr	x8, [x8, #0xe0]
100e15530:     	cbz	x8, 0x100e15a24 <_impl_backend$services$story_asset_local_extraction_route_service$$$function__5_handle_post+0x2364>
100e15534:     	ldr	x0, [sp, #0x78]
100e15538:     	blr	x8
100e1553c:     	str	x0, [sp, #0x50]
100e15540:     	cbz	x0, 0x100e15a34 <_impl_backend$services$story_asset_local_extraction_route_service$$$function__5_handle_post+0x2374>
100e15544:     	cbz	x28, 0x100e15568 <_impl_backend$services$story_asset_local_extraction_route_service$$$function__5_handle_post+0x1ea8>
100e15548:     	ldr	x8, [x28]
100e1554c:     	subs	x8, x8, #0x1
100e15550:     	str	x8, [x28]
100e15554:     	b.ne	0x100e15568 <_impl_backend$services$story_asset_local_extraction_route_service$$$function__5_handle_post+0x1ea8>
100e15558:     	ldr	x8, [x28, #0x8]
100e1555c:     	ldr	x8, [x8, #0x30]
100e15560:     	mov	x0, x28
100e15564:     	blr	x8
100e15568:     	ldr	x0, [sp, #0x50]
100e1556c:     	bl	0x1024c19a8 <_MAKE_UNPACK_ITERATOR>
100e15570:     	cbz	x0, 0x100e159ec <_impl_backend$services$story_asset_local_extraction_route_service$$$function__5_handle_post+0x232c>
100e15574:     	mov	x27, x0
100e15578:     	sub	x1, x29, #0xc0
100e1557c:     	mov	x0, x22
100e15580:     	mov	x2, x27
100e15584:     	mov	w3, #0x0                ; =0
100e15588:     	bl	0x100e12eb4 <_UNPACK_NEXT>
100e1558c:     	str	x0, [sp, #0x70]
100e15590:     	cbz	x0, 0x100e1593c <_impl_backend$services$story_asset_local_extraction_route_service$$$function__5_handle_post+0x227c>
100e15594:     	sub	x1, x29, #0xc0
100e15598:     	mov	x0, x22
100e1559c:     	mov	x2, x27
100e155a0:     	mov	w3, #0x1                ; =1
100e155a4:     	bl	0x100e12eb4 <_UNPACK_NEXT>
100e155a8:     	str	x0, [sp, #0x68]
100e155ac:     	cbz	x0, 0x100e1593c <_impl_backend$services$story_asset_local_extraction_route_service$$$function__5_handle_post+0x227c>
100e155b0:     	sub	x1, x29, #0xc0
100e155b4:     	mov	x0, x22
100e155b8:     	mov	x2, x27
100e155bc:     	bl	0x100e12f1c <_UNPACK_ITERATOR_CHECK>
100e155c0:     	tbz	w0, #0x0, 0x100e15940 <_impl_backend$services$story_asset_local_extraction_route_service$$$function__5_handle_post+0x2280>
100e155c4:     	ldr	x8, [x27]
100e155c8:     	subs	x8, x8, #0x1
100e155cc:     	str	x8, [x27]
100e155d0:     	b.ne	0x100e155e4 <_impl_backend$services$story_asset_local_extraction_route_service$$$function__5_handle_post+0x1f24>
100e155d4:     	ldr	x8, [x27, #0x8]
100e155d8:     	ldr	x8, [x8, #0x30]
100e155dc:     	mov	x0, x27
100e155e0:     	blr	x8
100e155e4:     	ldr	x9, [sp, #0x70]
100e155e8:     	ldr	x8, [x9]
100e155ec:     	add	x8, x8, #0x1
100e155f0:     	str	x8, [x9]
100e155f4:     	ldr	x8, [sp, #0x58]
100e155f8:     	cbz	x8, 0x100e15620 <_impl_backend$services$story_asset_local_extraction_route_service$$$function__5_handle_post+0x1f60>
100e155fc:     	ldr	x9, [sp, #0x58]
100e15600:     	ldr	x8, [x9]
100e15604:     	subs	x8, x8, #0x1
100e15608:     	str	x8, [x9]
100e1560c:     	b.ne	0x100e15620 <_impl_backend$services$story_asset_local_extraction_route_service$$$function__5_handle_post+0x1f60>
100e15610:     	ldr	x0, [sp, #0x58]
100e15614:     	ldr	x8, [x0, #0x8]
100e15618:     	ldr	x8, [x8, #0x30]
100e1561c:     	blr	x8
100e15620:     	ldr	x9, [sp, #0x70]
100e15624:     	ldr	x8, [x9]
100e15628:     	subs	x8, x8, #0x1
100e1562c:     	str	x8, [x9]
100e15630:     	b.ne	0x100e15644 <_impl_backend$services$story_asset_local_extraction_route_service$$$function__5_handle_post+0x1f84>
100e15634:     	ldr	x0, [sp, #0x70]
100e15638:     	ldr	x8, [x0, #0x8]
100e1563c:     	ldr	x8, [x8, #0x30]
100e15640:     	blr	x8
100e15644:     	ldr	x9, [sp, #0x68]
100e15648:     	ldr	x8, [x9]
100e1564c:     	add	x8, x8, #0x1
100e15650:     	str	x8, [x9]
100e15654:     	ldr	x8, [sp, #0x60]
100e15658:     	cbz	x8, 0x100e15680 <_impl_backend$services$story_asset_local_extraction_route_service$$$function__5_handle_post+0x1fc0>
100e1565c:     	ldr	x9, [sp, #0x60]
100e15660:     	ldr	x8, [x9]
100e15664:     	subs	x8, x8, #0x1
100e15668:     	str	x8, [x9]
100e1566c:     	b.ne	0x100e15680 <_impl_backend$services$story_asset_local_extraction_route_service$$$function__5_handle_post+0x1fc0>
100e15670:     	ldr	x0, [sp, #0x60]
100e15674:     	ldr	x8, [x0, #0x8]
100e15678:     	ldr	x8, [x8, #0x30]
100e1567c:     	blr	x8
100e15680:     	ldr	x9, [sp, #0x68]
100e15684:     	ldr	x8, [x9]
100e15688:     	subs	x8, x8, #0x1
100e1568c:     	str	x8, [x9]
100e15690:     	b.ne	0x100e156a4 <_impl_backend$services$story_asset_local_extraction_route_service$$$function__5_handle_post+0x1fe4>
100e15694:     	ldr	x0, [sp, #0x68]
100e15698:     	ldr	x8, [x0, #0x8]
100e1569c:     	ldr	x8, [x8, #0x30]
100e156a0:     	blr	x8
100e156a4:     	adrp	x8, 0x102622000 <__MergedGlobals.111+0x168>
100e156a8:     	ldr	x28, [x8, #0x668]
100e156ac:     	mov	x0, x22
100e156b0:     	ldr	x1, [sp, #0x70]
100e156b4:     	mov	x2, x28
100e156b8:     	bl	0x100e15d24 <_LOOKUP_SUBSCRIPT>
100e156bc:     	cbz	x0, 0x100e158d4 <_impl_backend$services$story_asset_local_extraction_route_service$$$function__5_handle_post+0x2214>
100e156c0:     	mov	x27, x0
100e156c4:     	mov	w0, #0x3                ; =3
100e156c8:     	bl	0x102592fd0 <dyld_stub_binder+0x102592fd0>
100e156cc:     	str	x0, [sp, #0x60]
100e156d0:     	mov	x1, x28
100e156d4:     	mov	x2, x27
100e156d8:     	bl	0x102592904 <dyld_stub_binder+0x102592904>
100e156dc:     	ldr	x8, [x27]
100e156e0:     	subs	x8, x8, #0x1
100e156e4:     	str	x8, [x27]
100e156e8:     	b.ne	0x100e156fc <_impl_backend$services$story_asset_local_extraction_route_service$$$function__5_handle_post+0x203c>
100e156ec:     	ldr	x8, [x27, #0x8]
100e156f0:     	ldr	x8, [x8, #0x30]
100e156f4:     	mov	x0, x27
100e156f8:     	blr	x8
100e156fc:     	adrp	x8, 0x102622000 <__MergedGlobals.111+0x168>
100e15700:     	ldr	x28, [x8, #0x670]
100e15704:     	mov	x0, x22
100e15708:     	ldr	x1, [sp, #0x70]
100e1570c:     	mov	x2, x28
100e15710:     	bl	0x100e15d24 <_LOOKUP_SUBSCRIPT>
100e15714:     	cbz	x0, 0x100e158f0 <_impl_backend$services$story_asset_local_extraction_route_service$$$function__5_handle_post+0x2230>
100e15718:     	mov	x27, x0
100e1571c:     	ldr	x0, [sp, #0x60]
100e15720:     	mov	x1, x28
100e15724:     	mov	x2, x27
100e15728:     	bl	0x102592904 <dyld_stub_binder+0x102592904>
100e1572c:     	ldr	x8, [x27]
100e15730:     	subs	x8, x8, #0x1
100e15734:     	str	x8, [x27]
100e15738:     	b.ne	0x100e1574c <_impl_backend$services$story_asset_local_extraction_route_service$$$function__5_handle_post+0x208c>
100e1573c:     	ldr	x8, [x27, #0x8]
100e15740:     	ldr	x8, [x8, #0x30]
100e15744:     	mov	x0, x27
100e15748:     	blr	x8
100e1574c:     	adrp	x8, 0x102622000 <__MergedGlobals.111+0x168>
100e15750:     	ldr	x8, [x8, #0x728]
100e15754:     	str	x8, [sp, #0x58]
100e15758:     	ldr	x0, [sp, #0x68]
100e1575c:     	adrp	x1, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100e15760:     	ldr	x1, [x1, #0x98]
100e15764:     	bl	0x102592cc4 <dyld_stub_binder+0x102592cc4>
100e15768:     	cbz	w0, 0x100e15870 <_impl_backend$services$story_asset_local_extraction_route_service$$$function__5_handle_post+0x21b0>
100e1576c:     	cmn	w0, #0x1
100e15770:     	b.eq	0x100e158f0 <_impl_backend$services$story_asset_local_extraction_route_service$$$function__5_handle_post+0x2230>
100e15774:     	ldr	x2, [x20, #0x160]
100e15778:     	mov	x0, x22
100e1577c:     	ldr	x1, [sp, #0x68]
100e15780:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
100e15784:     	cbz	x0, 0x100e158f0 <_impl_backend$services$story_asset_local_extraction_route_service$$$function__5_handle_post+0x2230>
100e15788:     	mov	x28, x0
100e1578c:     	mov	w8, #0x78               ; =120
100e15790:     	str	w8, [x23, #0x28]
100e15794:     	adrp	x8, 0x102622000 <__MergedGlobals.111+0x168>
100e15798:     	ldr	x2, [x8, #0x730]
100e1579c:     	mov	x0, x22
100e157a0:     	mov	x1, x28
100e157a4:     	bl	0x10257083c <_CALL_FUNCTION_WITH_POS_ARGS1>
100e157a8:     	mov	x27, x0
100e157ac:     	ldr	x8, [x28]
100e157b0:     	subs	x8, x8, #0x1
100e157b4:     	str	x8, [x28]
100e157b8:     	b.ne	0x100e157cc <_impl_backend$services$story_asset_local_extraction_route_service$$$function__5_handle_post+0x210c>
100e157bc:     	ldr	x8, [x28, #0x8]
100e157c0:     	ldr	x8, [x8, #0x30]
100e157c4:     	mov	x0, x28
100e157c8:     	blr	x8
100e157cc:     	cbz	x27, 0x100e158f0 <_impl_backend$services$story_asset_local_extraction_route_service$$$function__5_handle_post+0x2230>
100e157d0:     	mov	x0, x27
100e157d4:     	adrp	x1, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100e157d8:     	ldr	x1, [x1, #0x230]
100e157dc:     	bl	0x102592cc4 <dyld_stub_binder+0x102592cc4>
100e157e0:     	mov	x28, x0
100e157e4:     	ldr	x8, [x27]
100e157e8:     	subs	x8, x8, #0x1
100e157ec:     	str	x8, [x27]
100e157f0:     	b.ne	0x100e15804 <_impl_backend$services$story_asset_local_extraction_route_service$$$function__5_handle_post+0x2144>
100e157f4:     	ldr	x8, [x27, #0x8]
100e157f8:     	ldr	x8, [x8, #0x30]
100e157fc:     	mov	x0, x27
100e15800:     	blr	x8
100e15804:     	cbz	w28, 0x100e15870 <_impl_backend$services$story_asset_local_extraction_route_service$$$function__5_handle_post+0x21b0>
100e15808:     	cmn	w28, #0x1
100e1580c:     	b.eq	0x100e158f0 <_impl_backend$services$story_asset_local_extraction_route_service$$$function__5_handle_post+0x2230>
100e15810:     	ldr	x2, [x20, #0x160]
100e15814:     	mov	x0, x22
100e15818:     	ldr	x1, [sp, #0x68]
100e1581c:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
100e15820:     	cbz	x0, 0x100e158f0 <_impl_backend$services$story_asset_local_extraction_route_service$$$function__5_handle_post+0x2230>
100e15824:     	mov	x28, x0
100e15828:     	mov	w8, #0x76               ; =118
100e1582c:     	str	w8, [x23, #0x28]
100e15830:     	adrp	x8, 0x102622000 <__MergedGlobals.111+0x168>
100e15834:     	ldr	x2, [x8, #0x730]
100e15838:     	mov	x0, x22
100e1583c:     	mov	x1, x28
100e15840:     	bl	0x10257083c <_CALL_FUNCTION_WITH_POS_ARGS1>
100e15844:     	mov	x27, x0
100e15848:     	ldr	x8, [x28]
100e1584c:     	subs	x8, x8, #0x1
100e15850:     	str	x8, [x28]
100e15854:     	b.ne	0x100e15868 <_impl_backend$services$story_asset_local_extraction_route_service$$$function__5_handle_post+0x21a8>
100e15858:     	ldr	x8, [x28, #0x8]
100e1585c:     	ldr	x8, [x8, #0x30]
100e15860:     	mov	x0, x28
100e15864:     	blr	x8
100e15868:     	cbnz	x27, 0x100e15880 <_impl_backend$services$story_asset_local_extraction_route_service$$$function__5_handle_post+0x21c0>
100e1586c:     	b	0x100e158f0 <_impl_backend$services$story_asset_local_extraction_route_service$$$function__5_handle_post+0x2230>
100e15870:     	mov	x0, x22
100e15874:     	mov	x1, #0x0                ; =0
100e15878:     	bl	0x102411438 <_MAKE_LIST_EMPTY>
100e1587c:     	mov	x27, x0
100e15880:     	ldp	x1, x0, [sp, #0x58]
100e15884:     	mov	x2, x27
100e15888:     	bl	0x102592904 <dyld_stub_binder+0x102592904>
100e1588c:     	ldr	x8, [x27]
100e15890:     	subs	x8, x8, #0x1
100e15894:     	str	x8, [x27]
100e15898:     	b.ne	0x100e158ac <_impl_backend$services$story_asset_local_extraction_route_service$$$function__5_handle_post+0x21ec>
100e1589c:     	ldr	x8, [x27, #0x8]
100e158a0:     	ldr	x8, [x8, #0x30]
100e158a4:     	mov	x0, x27
100e158a8:     	blr	x8
100e158ac:     	ldr	x0, [sp, #0x48]
100e158b0:     	ldr	x1, [sp, #0x60]
100e158b4:     	bl	0x10241197c <_LIST_APPEND1>
100e158b8:     	tbz	w0, #0x0, 0x100e158d4 <_impl_backend$services$story_asset_local_extraction_route_service$$$function__5_handle_post+0x2214>
100e158bc:     	mov	x0, x22
100e158c0:     	bl	0x100e1329c <_CONSIDER_THREADING>
100e158c4:     	ldr	x28, [sp, #0x50]
100e158c8:     	ldp	x9, x8, [sp, #0x68]
100e158cc:     	stp	x8, x9, [sp, #0x58]
100e158d0:     	tbnz	w0, #0x0, 0x100e15524 <_impl_backend$services$story_asset_local_extraction_route_service$$$function__5_handle_post+0x1e64>
100e158d4:     	ldr	q0, [x22, #0x60]
100e158d8:     	stur	q0, [x29, #-0xc0]
100e158dc:     	ldr	x8, [x22, #0x70]
100e158e0:     	stur	x8, [x29, #-0xb0]
100e158e4:     	stp	xzr, xzr, [x22, #0x68]
100e158e8:     	str	xzr, [x22, #0x60]
100e158ec:     	b	0x100e15930 <_impl_backend$services$story_asset_local_extraction_route_service$$$function__5_handle_post+0x2270>
100e158f0:     	mov	x8, x22
100e158f4:     	ldr	x11, [x8, #0x60]!
100e158f8:     	ldp	x9, x10, [x22, #0x68]
100e158fc:     	stp	x11, x9, [x29, #-0xc0]
100e15900:     	stur	x10, [x29, #-0xb0]
100e15904:     	stp	xzr, xzr, [x8, #0x8]
100e15908:     	str	xzr, [x8]
100e1590c:     	ldr	x9, [sp, #0x60]
100e15910:     	ldr	x8, [x9]
100e15914:     	subs	x8, x8, #0x1
100e15918:     	str	x8, [x9]
100e1591c:     	b.ne	0x100e15930 <_impl_backend$services$story_asset_local_extraction_route_service$$$function__5_handle_post+0x2270>
100e15920:     	ldr	x0, [sp, #0x60]
100e15924:     	ldr	x8, [x0, #0x8]
100e15928:     	ldr	x8, [x8, #0x30]
100e1592c:     	blr	x8
100e15930:     	ldp	x9, x8, [sp, #0x68]
100e15934:     	stp	x8, x9, [sp, #0x58]
100e15938:     	b	0x100e15a9c <_impl_backend$services$story_asset_local_extraction_route_service$$$function__5_handle_post+0x23dc>
100e1593c:     	str	xzr, [sp, #0x68]
100e15940:     	ldur	q0, [x29, #-0xc0]
100e15944:     	stur	q0, [x29, #-0x80]
100e15948:     	ldur	x8, [x29, #-0xb0]
100e1594c:     	stur	x8, [x29, #-0x70]
100e15950:     	stp	xzr, xzr, [x29, #-0xb8]
100e15954:     	stur	xzr, [x29, #-0xc0]
100e15958:     	ldr	x8, [x27]
100e1595c:     	subs	x8, x8, #0x1
100e15960:     	str	x8, [x27]
100e15964:     	b.ne	0x100e15978 <_impl_backend$services$story_asset_local_extraction_route_service$$$function__5_handle_post+0x22b8>
100e15968:     	ldr	x8, [x27, #0x8]
100e1596c:     	ldr	x8, [x8, #0x30]
100e15970:     	mov	x0, x27
100e15974:     	blr	x8
100e15978:     	ldur	q0, [x29, #-0x80]
100e1597c:     	stur	q0, [x29, #-0xe0]
100e15980:     	ldur	x8, [x29, #-0x70]
100e15984:     	stur	x8, [x29, #-0xd0]
100e15988:     	stp	xzr, xzr, [x29, #-0xb8]
100e1598c:     	stur	xzr, [x29, #-0xc0]
100e15990:     	ldr	x8, [sp, #0x70]
100e15994:     	cbz	x8, 0x100e159bc <_impl_backend$services$story_asset_local_extraction_route_service$$$function__5_handle_post+0x22fc>
100e15998:     	ldr	x9, [sp, #0x70]
100e1599c:     	ldr	x8, [x9]
100e159a0:     	subs	x8, x8, #0x1
100e159a4:     	str	x8, [x9]
100e159a8:     	b.ne	0x100e159bc <_impl_backend$services$story_asset_local_extraction_route_service$$$function__5_handle_post+0x22fc>
100e159ac:     	ldr	x0, [sp, #0x70]
100e159b0:     	ldr	x8, [x0, #0x8]
100e159b4:     	ldr	x8, [x8, #0x30]
100e159b8:     	blr	x8
100e159bc:     	ldr	x8, [sp, #0x68]
100e159c0:     	cbz	x8, 0x100e15a10 <_impl_backend$services$story_asset_local_extraction_route_service$$$function__5_handle_post+0x2350>
100e159c4:     	ldr	x9, [sp, #0x68]
100e159c8:     	ldr	x8, [x9]
100e159cc:     	subs	x8, x8, #0x1
100e159d0:     	str	x8, [x9]
100e159d4:     	b.ne	0x100e15a10 <_impl_backend$services$story_asset_local_extraction_route_service$$$function__5_handle_post+0x2350>
100e159d8:     	ldr	x0, [sp, #0x68]
100e159dc:     	ldr	x8, [x0, #0x8]
100e159e0:     	ldr	x8, [x8, #0x30]
100e159e4:     	blr	x8
100e159e8:     	b	0x100e15a10 <_impl_backend$services$story_asset_local_extraction_route_service$$$function__5_handle_post+0x2350>
100e159ec:     	ldr	q0, [x22, #0x60]
100e159f0:     	stur	q0, [x29, #-0xc0]
100e159f4:     	ldr	x8, [x22, #0x70]
100e159f8:     	stur	x8, [x29, #-0xb0]
100e159fc:     	stp	xzr, xzr, [x22, #0x68]
100e15a00:     	str	xzr, [x22, #0x60]
100e15a04:     	stur	x8, [x29, #-0xd0]
100e15a08:     	ldur	q0, [x29, #-0xc0]
100e15a0c:     	stur	q0, [x29, #-0xe0]
100e15a10:     	ldur	q0, [x29, #-0xe0]
100e15a14:     	stur	q0, [x29, #-0xc0]
100e15a18:     	ldur	x8, [x29, #-0xd0]
100e15a1c:     	stur	x8, [x29, #-0xb0]
100e15a20:     	b	0x100e15a9c <_impl_backend$services$story_asset_local_extraction_route_service$$$function__5_handle_post+0x23dc>
100e15a24:     	adrp	x0, 0x102599000 <dyld_stub_binder+0x102599000>
100e15a28:     	add	x0, x0, #0x9c7
100e15a2c:     	ldr	x1, [sp, #0x78]
100e15a30:     	bl	0x102406f00 <_SET_CURRENT_EXCEPTION_TYPE_COMPLAINT>
100e15a34:     	mov	x0, x22
100e15a38:     	bl	0x100e12d9c <_CHECK_AND_CLEAR_STOP_ITERATION_OCCURRED>
100e15a3c:     	tbz	w0, #0x0, 0x100e15a80 <_impl_backend$services$story_asset_local_extraction_route_service$$$function__5_handle_post+0x23c0>
100e15a40:     	ldr	x9, [sp, #0x48]
100e15a44:     	ldr	x8, [x9]
100e15a48:     	add	x8, x8, #0x1
100e15a4c:     	str	x8, [x9]
100e15a50:     	ldr	x9, [sp, #0x78]
100e15a54:     	ldr	x8, [x9]
100e15a58:     	subs	x8, x8, #0x1
100e15a5c:     	str	x8, [x9]
100e15a60:     	b.eq	0x100e15bbc <_impl_backend$services$story_asset_local_extraction_route_service$$$function__5_handle_post+0x24fc>
100e15a64:     	ldr	x9, [sp, #0x48]
100e15a68:     	ldr	x8, [x9]
100e15a6c:     	subs	x8, x8, #0x1
100e15a70:     	str	x8, [x9]
100e15a74:     	b.eq	0x100e15be0 <_impl_backend$services$story_asset_local_extraction_route_service$$$function__5_handle_post+0x2520>
100e15a78:     	cbnz	x28, 0x100e15bf4 <_impl_backend$services$story_asset_local_extraction_route_service$$$function__5_handle_post+0x2534>
100e15a7c:     	b	0x100e15c14 <_impl_backend$services$story_asset_local_extraction_route_service$$$function__5_handle_post+0x2554>
100e15a80:     	ldr	q0, [x22, #0x60]
100e15a84:     	stur	q0, [x29, #-0xc0]
100e15a88:     	ldr	x8, [x22, #0x70]
100e15a8c:     	stur	x8, [x29, #-0xb0]
100e15a90:     	stp	xzr, xzr, [x22, #0x68]
100e15a94:     	str	xzr, [x22, #0x60]
100e15a98:     	str	x28, [sp, #0x50]
100e15a9c:     	ldur	q0, [x29, #-0xc0]
100e15aa0:     	str	q0, [sp, #0xe0]
100e15aa4:     	ldur	x8, [x29, #-0xb0]
100e15aa8:     	str	x8, [sp, #0xf0]
100e15aac:     	stp	xzr, xzr, [x29, #-0xb8]
100e15ab0:     	stur	xzr, [x29, #-0xc0]
100e15ab4:     	ldr	x9, [sp, #0x78]
100e15ab8:     	ldr	x8, [x9]
100e15abc:     	subs	x8, x8, #0x1
100e15ac0:     	str	x8, [x9]
100e15ac4:     	b.eq	0x100e15ae8 <_impl_backend$services$story_asset_local_extraction_route_service$$$function__5_handle_post+0x2428>
100e15ac8:     	ldr	x9, [sp, #0x48]
100e15acc:     	ldr	x8, [x9]
100e15ad0:     	subs	x8, x8, #0x1
100e15ad4:     	str	x8, [x9]
100e15ad8:     	b.eq	0x100e15b0c <_impl_backend$services$story_asset_local_extraction_route_service$$$function__5_handle_post+0x244c>
100e15adc:     	ldr	x8, [sp, #0x50]
100e15ae0:     	cbnz	x8, 0x100e15b24 <_impl_backend$services$story_asset_local_extraction_route_service$$$function__5_handle_post+0x2464>
100e15ae4:     	b	0x100e15b48 <_impl_backend$services$story_asset_local_extraction_route_service$$$function__5_handle_post+0x2488>
100e15ae8:     	ldr	x0, [sp, #0x78]
100e15aec:     	ldr	x8, [x0, #0x8]
100e15af0:     	ldr	x8, [x8, #0x30]
100e15af4:     	blr	x8
100e15af8:     	ldr	x9, [sp, #0x48]
100e15afc:     	ldr	x8, [x9]
100e15b00:     	subs	x8, x8, #0x1
100e15b04:     	str	x8, [x9]
100e15b08:     	b.ne	0x100e15adc <_impl_backend$services$story_asset_local_extraction_route_service$$$function__5_handle_post+0x241c>
100e15b0c:     	ldr	x0, [sp, #0x48]
100e15b10:     	ldr	x8, [x0, #0x8]
100e15b14:     	ldr	x8, [x8, #0x30]
100e15b18:     	blr	x8
100e15b1c:     	ldr	x8, [sp, #0x50]
100e15b20:     	cbz	x8, 0x100e15b48 <_impl_backend$services$story_asset_local_extraction_route_service$$$function__5_handle_post+0x2488>
100e15b24:     	ldr	x9, [sp, #0x50]
100e15b28:     	ldr	x8, [x9]
100e15b2c:     	subs	x8, x8, #0x1
100e15b30:     	str	x8, [x9]
100e15b34:     	b.ne	0x100e15b48 <_impl_backend$services$story_asset_local_extraction_route_service$$$function__5_handle_post+0x2488>
100e15b38:     	ldr	x0, [sp, #0x50]
100e15b3c:     	ldr	x8, [x0, #0x8]
100e15b40:     	ldr	x8, [x8, #0x30]
100e15b44:     	blr	x8
100e15b48:     	ldr	q0, [sp, #0xe0]
100e15b4c:     	stur	q0, [x29, #-0xa0]
100e15b50:     	ldr	x8, [sp, #0xf0]
100e15b54:     	stur	x8, [x29, #-0x90]
100e15b58:     	stp	xzr, xzr, [x29, #-0xb8]
100e15b5c:     	stur	xzr, [x29, #-0xc0]
100e15b60:     	ldr	x8, [sp, #0x58]
100e15b64:     	cbz	x8, 0x100e15b8c <_impl_backend$services$story_asset_local_extraction_route_service$$$function__5_handle_post+0x24cc>
100e15b68:     	ldr	x9, [sp, #0x58]
100e15b6c:     	ldr	x8, [x9]
100e15b70:     	subs	x8, x8, #0x1
100e15b74:     	str	x8, [x9]
100e15b78:     	b.ne	0x100e15b8c <_impl_backend$services$story_asset_local_extraction_route_service$$$function__5_handle_post+0x24cc>
100e15b7c:     	ldr	x0, [sp, #0x58]
100e15b80:     	ldr	x8, [x0, #0x8]
100e15b84:     	ldr	x8, [x8, #0x30]
100e15b88:     	blr	x8
100e15b8c:     	ldr	x8, [sp, #0x60]
100e15b90:     	cbz	x8, 0x100e15488 <_impl_backend$services$story_asset_local_extraction_route_service$$$function__5_handle_post+0x1dc8>
100e15b94:     	ldr	x9, [sp, #0x60]
100e15b98:     	ldr	x8, [x9]
100e15b9c:     	subs	x8, x8, #0x1
100e15ba0:     	str	x8, [x9]
100e15ba4:     	b.ne	0x100e15488 <_impl_backend$services$story_asset_local_extraction_route_service$$$function__5_handle_post+0x1dc8>
100e15ba8:     	ldr	x0, [sp, #0x60]
100e15bac:     	ldr	x8, [x0, #0x8]
100e15bb0:     	ldr	x8, [x8, #0x30]
100e15bb4:     	blr	x8
100e15bb8:     	b	0x100e15488 <_impl_backend$services$story_asset_local_extraction_route_service$$$function__5_handle_post+0x1dc8>
100e15bbc:     	ldr	x0, [sp, #0x78]
100e15bc0:     	ldr	x8, [x0, #0x8]
100e15bc4:     	ldr	x8, [x8, #0x30]
100e15bc8:     	blr	x8
100e15bcc:     	ldr	x9, [sp, #0x48]
100e15bd0:     	ldr	x8, [x9]
100e15bd4:     	subs	x8, x8, #0x1
100e15bd8:     	str	x8, [x9]
100e15bdc:     	b.ne	0x100e15a78 <_impl_backend$services$story_asset_local_extraction_route_service$$$function__5_handle_post+0x23b8>
100e15be0:     	ldr	x0, [sp, #0x48]
100e15be4:     	ldr	x8, [x0, #0x8]
100e15be8:     	ldr	x8, [x8, #0x30]
100e15bec:     	blr	x8
100e15bf0:     	cbz	x28, 0x100e15c14 <_impl_backend$services$story_asset_local_extraction_route_service$$$function__5_handle_post+0x2554>
100e15bf4:     	ldr	x8, [x28]
100e15bf8:     	subs	x8, x8, #0x1
100e15bfc:     	str	x8, [x28]
100e15c00:     	b.ne	0x100e15c14 <_impl_backend$services$story_asset_local_extraction_route_service$$$function__5_handle_post+0x2554>
100e15c04:     	ldr	x8, [x28, #0x8]
100e15c08:     	ldr	x8, [x8, #0x30]
100e15c0c:     	mov	x0, x28
100e15c10:     	blr	x8
100e15c14:     	ldr	x8, [sp, #0x58]
100e15c18:     	cbz	x8, 0x100e15c40 <_impl_backend$services$story_asset_local_extraction_route_service$$$function__5_handle_post+0x2580>
100e15c1c:     	ldr	x9, [sp, #0x58]
100e15c20:     	ldr	x8, [x9]
100e15c24:     	subs	x8, x8, #0x1
100e15c28:     	str	x8, [x9]
100e15c2c:     	b.ne	0x100e15c40 <_impl_backend$services$story_asset_local_extraction_route_service$$$function__5_handle_post+0x2580>
100e15c30:     	ldr	x0, [sp, #0x58]
100e15c34:     	ldr	x8, [x0, #0x8]
100e15c38:     	ldr	x8, [x8, #0x30]
100e15c3c:     	blr	x8
100e15c40:     	ldr	x8, [sp, #0x60]
100e15c44:     	cbz	x8, 0x100e15c6c <_impl_backend$services$story_asset_local_extraction_route_service$$$function__5_handle_post+0x25ac>
100e15c48:     	ldr	x9, [sp, #0x60]
100e15c4c:     	ldr	x8, [x9]
100e15c50:     	subs	x8, x8, #0x1
100e15c54:     	str	x8, [x9]
100e15c58:     	b.ne	0x100e15c6c <_impl_backend$services$story_asset_local_extraction_route_service$$$function__5_handle_post+0x25ac>
100e15c5c:     	ldr	x0, [sp, #0x60]
100e15c60:     	ldr	x8, [x0, #0x8]
100e15c64:     	ldr	x8, [x8, #0x30]
100e15c68:     	blr	x8
100e15c6c:     	ldp	x0, x1, [sp, #0x80]
100e15c70:     	ldr	x20, [sp, #0x48]
100e15c74:     	mov	x2, x20
100e15c78:     	bl	0x102592904 <dyld_stub_binder+0x102592904>
100e15c7c:     	ldr	x8, [x20]
100e15c80:     	subs	x8, x8, #0x1
100e15c84:     	str	x8, [x20]
100e15c88:     	b.ne	0x100e15c9c <_impl_backend$services$story_asset_local_extraction_route_service$$$function__5_handle_post+0x25dc>
100e15c8c:     	ldr	x0, [sp, #0x48]
100e15c90:     	ldr	x8, [x0, #0x8]
100e15c94:     	ldr	x8, [x8, #0x30]
100e15c98:     	blr	x8
100e15c9c:     	mov	w8, #0x6c               ; =108
100e15ca0:     	str	w8, [x23, #0x28]
100e15ca4:     	mov	x0, x22
100e15ca8:     	ldr	x20, [sp, #0x90]
100e15cac:     	mov	x1, x20
100e15cb0:     	ldr	x2, [sp, #0x80]
100e15cb4:     	bl	0x10256a528 <_CALL_FUNCTION_WITH_SINGLE_ARG>
100e15cb8:     	mov	x28, x0
100e15cbc:     	ldr	x8, [x20]
100e15cc0:     	subs	x8, x8, #0x1
100e15cc4:     	str	x8, [x20]
100e15cc8:     	b.eq	0x100e15ce8 <_impl_backend$services$story_asset_local_extraction_route_service$$$function__5_handle_post+0x2628>
100e15ccc:     	ldr	x9, [sp, #0x80]
100e15cd0:     	ldr	x8, [x9]
100e15cd4:     	subs	x8, x8, #0x1
100e15cd8:     	str	x8, [x9]
100e15cdc:     	b.eq	0x100e15d0c <_impl_backend$services$story_asset_local_extraction_route_service$$$function__5_handle_post+0x264c>
100e15ce0:     	cbnz	x28, 0x100e14fe8 <_impl_backend$services$story_asset_local_extraction_route_service$$$function__5_handle_post+0x1928>
100e15ce4:     	b	0x100e15024 <_impl_backend$services$story_asset_local_extraction_route_service$$$function__5_handle_post+0x1964>
100e15ce8:     	ldr	x0, [sp, #0x90]
100e15cec:     	ldr	x8, [x0, #0x8]
100e15cf0:     	ldr	x8, [x8, #0x30]
100e15cf4:     	blr	x8
100e15cf8:     	ldr	x9, [sp, #0x80]
100e15cfc:     	ldr	x8, [x9]
100e15d00:     	subs	x8, x8, #0x1
100e15d04:     	str	x8, [x9]
100e15d08:     	b.ne	0x100e15ce0 <_impl_backend$services$story_asset_local_extraction_route_service$$$function__5_handle_post+0x2620>
100e15d0c:     	ldr	x0, [sp, #0x80]
100e15d10:     	ldr	x8, [x0, #0x8]
100e15d14:     	ldr	x8, [x8, #0x30]
100e15d18:     	blr	x8
100e15d1c:     	cbnz	x28, 0x100e14fe8 <_impl_backend$services$story_asset_local_extraction_route_service$$$function__5_handle_post+0x1928>
100e15d20:     	b	0x100e15024 <_impl_backend$services$story_asset_local_extraction_route_service$$$function__5_handle_post+0x1964>

00000001024c1e38 <_impl_backend$services$story_asset_local_extraction_route_service$$$function__5_handle_post.cold.1>:
1024c1e38:     	sub	sp, sp, #0x50
1024c1e3c:     	stp	x24, x23, [sp, #0x10]
1024c1e40:     	stp	x22, x21, [sp, #0x20]
1024c1e44:     	stp	x20, x19, [sp, #0x30]
1024c1e48:     	stp	x29, x30, [sp, #0x40]
1024c1e4c:     	add	x29, sp, #0x40
1024c1e50:     	mov	x21, x2
1024c1e54:     	mov	x19, x1
1024c1e58:     	mov	x20, x0
1024c1e5c:     	adrp	x8, 0x1025d1000 <_global_constants+0x88>
1024c1e60:     	add	x8, x8, #0x390
1024c1e64:     	ldr	x22, [x8]
1024c1e68:     	adrp	x24, 0x102622000 <__MergedGlobals.111+0x168>
1024c1e6c:     	ldr	x23, [x24, #0x698]
1024c1e70:     	ldr	x2, [x23, #0x18]
1024c1e74:     	cmn	x2, #0x1
1024c1e78:     	b.ne	0x1024c1e94 <_impl_backend$services$story_asset_local_extraction_route_service$$$function__5_handle_post.cold.1+0x5c>
1024c1e7c:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
1024c1e80:     	ldr	x8, [x8, #0x2c0]
1024c1e84:     	ldr	x8, [x8, #0x78]
1024c1e88:     	mov	x0, x23
1024c1e8c:     	blr	x8
1024c1e90:     	mov	x2, x0
1024c1e94:     	ldr	x8, [x22, #0x20]
1024c1e98:     	ldrb	w8, [x8, #0xa]
1024c1e9c:     	cbz	w8, 0x1024c1ef8 <_impl_backend$services$story_asset_local_extraction_route_service$$$function__5_handle_post.cold.1+0xc0>
1024c1ea0:     	add	x3, sp, #0x8
1024c1ea4:     	mov	x0, x22
1024c1ea8:     	mov	x1, x23
1024c1eac:     	bl	0x10240ee48 <_Nuitka_PyDictLookupStr>
1024c1eb0:     	ldr	x8, [sp, #0x8]
1024c1eb4:     	cbz	x8, 0x1024c1ecc <_impl_backend$services$story_asset_local_extraction_route_service$$$function__5_handle_post.cold.1+0x94>
1024c1eb8:     	ldr	x8, [x8]
1024c1ebc:     	str	x8, [x21]
1024c1ec0:     	cbz	x8, 0x1024c1ecc <_impl_backend$services$story_asset_local_extraction_route_service$$$function__5_handle_post.cold.1+0x94>
1024c1ec4:     	mov	w0, #0x0                ; =0
1024c1ec8:     	b	0x1024c1ee0 <_impl_backend$services$story_asset_local_extraction_route_service$$$function__5_handle_post.cold.1+0xa8>
1024c1ecc:     	ldr	x2, [x24, #0x698]
1024c1ed0:     	mov	x0, x20
1024c1ed4:     	mov	x1, x19
1024c1ed8:     	bl	0x10256ea78 <_RAISE_CURRENT_EXCEPTION_NAME_ERROR>
1024c1edc:     	mov	w0, #0x1                ; =1
1024c1ee0:     	ldp	x29, x30, [sp, #0x40]
1024c1ee4:     	ldp	x20, x19, [sp, #0x30]
1024c1ee8:     	ldp	x22, x21, [sp, #0x20]
1024c1eec:     	ldp	x24, x23, [sp, #0x10]
1024c1ef0:     	add	sp, sp, #0x50
1024c1ef4:     	ret
1024c1ef8:     	add	x3, sp, #0x8
1024c1efc:     	mov	x0, x22
1024c1f00:     	mov	x1, x23
1024c1f04:     	bl	0x10256bc04 <_Nuitka_PyDictLookup>
1024c1f08:     	b	0x1024c1eb0 <_impl_backend$services$story_asset_local_extraction_route_service$$$function__5_handle_post.cold.1+0x78>

00000001024c1f0c <_impl_backend$services$story_asset_local_extraction_route_service$$$function__5_handle_post.cold.2>:
1024c1f0c:     	sub	sp, sp, #0x40
1024c1f10:     	stp	x22, x21, [sp, #0x10]
1024c1f14:     	stp	x20, x19, [sp, #0x20]
1024c1f18:     	stp	x29, x30, [sp, #0x30]
1024c1f1c:     	add	x29, sp, #0x30
1024c1f20:     	mov	x19, x2
1024c1f24:     	mov	x20, x1
1024c1f28:     	bl	0x100e1617c <_OUTLINED_FUNCTION_9>
1024c1f2c:     	cbz	x0, 0x1024c1f48 <_impl_backend$services$story_asset_local_extraction_route_service$$$function__5_handle_post.cold.2+0x3c>
1024c1f30:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
1024c1f34:     	ldr	x8, [x8, #0x198]
1024c1f38:     	ldr	x1, [x8]
1024c1f3c:     	bl	0x100e1352c <_EXCEPTION_MATCH_BOOL_SINGLE>
1024c1f40:     	cbz	w0, 0x1024c1f7c <_impl_backend$services$story_asset_local_extraction_route_service$$$function__5_handle_post.cold.2+0x70>
1024c1f44:     	bl	0x100e1618c <_OUTLINED_FUNCTION_10>
1024c1f48:     	mov	w8, #0x1                ; =1
1024c1f4c:     	mov	w9, #0x2                ; =2
1024c1f50:     	stp	x9, x8, [sp]
1024c1f54:     	adrp	x0, 0x102599000 <dyld_stub_binder+0x102599000>
1024c1f58:     	add	x0, x0, #0xa98
1024c1f5c:     	bl	0x102592e8c <dyld_stub_binder+0x102592e8c>
1024c1f60:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
1024c1f64:     	ldr	x8, [x8, #0x1e8]
1024c1f68:     	ldr	x8, [x8]
1024c1f6c:     	bl	0x100e16108 <_OUTLINED_FUNCTION_4>
1024c1f70:     	stp	x8, x0, [x20]
1024c1f74:     	str	xzr, [x20, #0x10]
1024c1f78:     	b	0x1024c1f80 <_impl_backend$services$story_asset_local_extraction_route_service$$$function__5_handle_post.cold.2+0x74>
1024c1f7c:     	bl	0x100e16144 <_OUTLINED_FUNCTION_7>
1024c1f80:     	str	xzr, [x19]
1024c1f84:     	ldp	x29, x30, [sp, #0x30]
1024c1f88:     	b	0x100e160b0 <_OUTLINED_FUNCTION_0>

00000001024c1f8c <_impl_backend$services$story_asset_local_extraction_route_service$$$function__5_handle_post.cold.3>:
1024c1f8c:     	sub	sp, sp, #0x40
1024c1f90:     	stp	x22, x21, [sp, #0x10]
1024c1f94:     	stp	x20, x19, [sp, #0x20]
1024c1f98:     	stp	x29, x30, [sp, #0x30]
1024c1f9c:     	add	x29, sp, #0x30
1024c1fa0:     	mov	x19, x2
1024c1fa4:     	mov	x20, x1
1024c1fa8:     	bl	0x100e1617c <_OUTLINED_FUNCTION_9>
1024c1fac:     	cbz	x0, 0x1024c1fc8 <_impl_backend$services$story_asset_local_extraction_route_service$$$function__5_handle_post.cold.3+0x3c>
1024c1fb0:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
1024c1fb4:     	ldr	x8, [x8, #0x198]
1024c1fb8:     	ldr	x1, [x8]
1024c1fbc:     	bl	0x100e1352c <_EXCEPTION_MATCH_BOOL_SINGLE>
1024c1fc0:     	cbz	w0, 0x1024c1ff8 <_impl_backend$services$story_asset_local_extraction_route_service$$$function__5_handle_post.cold.3+0x6c>
1024c1fc4:     	bl	0x100e1618c <_OUTLINED_FUNCTION_10>
1024c1fc8:     	mov	w8, #0x2                ; =2
1024c1fcc:     	stp	x8, xzr, [sp]
1024c1fd0:     	adrp	x0, 0x102599000 <dyld_stub_binder+0x102599000>
1024c1fd4:     	add	x0, x0, #0xa98
1024c1fd8:     	bl	0x102592e8c <dyld_stub_binder+0x102592e8c>
1024c1fdc:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
1024c1fe0:     	ldr	x8, [x8, #0x1e8]
1024c1fe4:     	ldr	x8, [x8]
1024c1fe8:     	bl	0x100e16108 <_OUTLINED_FUNCTION_4>
1024c1fec:     	stp	x8, x0, [x20]
1024c1ff0:     	str	xzr, [x20, #0x10]
1024c1ff4:     	b	0x1024c1ffc <_impl_backend$services$story_asset_local_extraction_route_service$$$function__5_handle_post.cold.3+0x70>
1024c1ff8:     	bl	0x100e16144 <_OUTLINED_FUNCTION_7>
1024c1ffc:     	str	xzr, [x19]
1024c2000:     	ldp	x29, x30, [sp, #0x30]
1024c2004:     	b	0x100e160b0 <_OUTLINED_FUNCTION_0>

