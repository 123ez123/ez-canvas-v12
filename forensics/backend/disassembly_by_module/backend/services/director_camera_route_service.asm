; ARM64/Nuitka disassembly recovered from shipped aicanvas-backend
; module: backend.services.director_camera_route_service
; NOT original source code.

0000000100a63bc8 <_impl_backend$services$director_camera_route_service$$$function__1___init__>:
100a63bc8:     	sub	sp, sp, #0x90
100a63bcc:     	stp	x26, x25, [sp, #0x40]
100a63bd0:     	stp	x24, x23, [sp, #0x50]
100a63bd4:     	stp	x22, x21, [sp, #0x60]
100a63bd8:     	stp	x20, x19, [sp, #0x70]
100a63bdc:     	stp	x29, x30, [sp, #0x80]
100a63be0:     	add	x29, sp, #0x80
100a63be4:     	mov	x21, x0
100a63be8:     	ldp	x22, x20, [x2]
100a63bec:     	ldr	x19, [x2, #0x10]
100a63bf0:     	stp	xzr, xzr, [sp, #0x20]
100a63bf4:     	str	xzr, [sp, #0x30]
100a63bf8:     	adrp	x26, 0x102610000 <__MergedGlobals.103+0x340>
100a63bfc:     	ldr	x23, [x26, #0x5d8]
100a63c00:     	cbz	x23, 0x100a63c40 <_impl_backend$services$director_camera_route_service$$$function__1___init__+0x78>
100a63c04:     	ldr	x8, [x23]
100a63c08:     	cmp	x8, #0x2
100a63c0c:     	b.lt	0x100a63c1c <_impl_backend$services$director_camera_route_service$$$function__1___init__+0x54>
100a63c10:     	sub	x8, x8, #0x1
100a63c14:     	str	x8, [x23]
100a63c18:     	b	0x100a63c40 <_impl_backend$services$director_camera_route_service$$$function__1___init__+0x78>
100a63c1c:     	ldr	x9, [x23, #0x10]
100a63c20:     	cbz	x9, 0x100a63c68 <_impl_backend$services$director_camera_route_service$$$function__1___init__+0xa0>
100a63c24:     	subs	x8, x8, #0x1
100a63c28:     	str	x8, [x23]
100a63c2c:     	b.ne	0x100a63c40 <_impl_backend$services$director_camera_route_service$$$function__1___init__+0x78>
100a63c30:     	ldr	x8, [x23, #0x8]
100a63c34:     	ldr	x8, [x8, #0x30]
100a63c38:     	mov	x0, x23
100a63c3c:     	blr	x8
100a63c40:     	adrp	x24, 0x102610000 <__MergedGlobals.103+0x340>
100a63c44:     	add	x24, x24, #0x580
100a63c48:     	ldr	x1, [x24]
100a63c4c:     	adrp	x8, 0x1025d1000 <_global_constants+0x88>
100a63c50:     	ldr	x2, [x8, #0xc20]
100a63c54:     	mov	x0, x21
100a63c58:     	mov	w3, #0x18               ; =24
100a63c5c:     	bl	0x102407d40 <_MAKE_FUNCTION_FRAME>
100a63c60:     	mov	x23, x0
100a63c64:     	str	x0, [x24, #0x58]
100a63c68:     	ldr	x9, [x21, #0x38]
100a63c6c:     	add	x10, x23, #0x58
100a63c70:     	ldr	x8, [x9, #0x8]
100a63c74:     	str	x8, [x23, #0x88]
100a63c78:     	str	x10, [x9, #0x8]
100a63c7c:     	cbz	x8, 0x100a63cc8 <_impl_backend$services$director_camera_route_service$$$function__1___init__+0x100>
100a63c80:     	ldrb	w9, [x8, #0x45]
100a63c84:     	cmp	w9, #0x1
100a63c88:     	b.eq	0x100a63ca8 <_impl_backend$services$director_camera_route_service$$$function__1___init__+0xe0>
100a63c8c:     	ldr	x9, [x8, #0x38]
100a63c90:     	ldr	x10, [x8, #0x20]
100a63c94:     	ldrsw	x11, [x10, #0xa8]
100a63c98:     	add	x10, x10, x11, lsl #1
100a63c9c:     	add	x10, x10, #0xb8
100a63ca0:     	cmp	x9, x10
100a63ca4:     	b.lo	0x100a63cc8 <_impl_backend$services$director_camera_route_service$$$function__1___init__+0x100>
100a63ca8:     	ldr	x9, [x23, #0x80]
100a63cac:     	cbz	x9, 0x100a63cc8 <_impl_backend$services$director_camera_route_service$$$function__1___init__+0x100>
100a63cb0:     	ldr	x8, [x8, #0x28]
100a63cb4:     	str	x8, [x9, #0x10]
100a63cb8:     	cbz	x8, 0x100a63cc8 <_impl_backend$services$director_camera_route_service$$$function__1___init__+0x100>
100a63cbc:     	ldr	x9, [x8]
100a63cc0:     	add	x9, x9, #0x1
100a63cc4:     	str	x9, [x8]
100a63cc8:     	str	wzr, [x23, #0x40]
100a63ccc:     	ldr	x8, [x23]
100a63cd0:     	add	x8, x8, #0x1
100a63cd4:     	str	x8, [x23]
100a63cd8:     	adrp	x8, 0x102610000 <__MergedGlobals.103+0x340>
100a63cdc:     	ldr	x2, [x8, #0x6a0]
100a63ce0:     	mov	x0, x21
100a63ce4:     	mov	x1, x22
100a63ce8:     	mov	x3, x20
100a63cec:     	bl	0x10240d244 <_SET_ATTRIBUTE>
100a63cf0:     	tbz	w0, #0x0, 0x100a63e20 <_impl_backend$services$director_camera_route_service$$$function__1___init__+0x258>
100a63cf4:     	adrp	x8, 0x102610000 <__MergedGlobals.103+0x340>
100a63cf8:     	ldr	x2, [x8, #0x6a8]
100a63cfc:     	mov	x0, x21
100a63d00:     	mov	x1, x22
100a63d04:     	mov	x3, x19
100a63d08:     	bl	0x10240d244 <_SET_ATTRIBUTE>
100a63d0c:     	tbz	w0, #0x0, 0x100a63e40 <_impl_backend$services$director_camera_route_service$$$function__1___init__+0x278>
100a63d10:     	bl	0x100a641cc <_module_var_accessor_backend$services$director_camera_route_service$threading>
100a63d14:     	cbz	x0, 0x100a641ac <_impl_backend$services$director_camera_route_service$$$function__1___init__+0x5e4>
100a63d18:     	mov	x1, x0
100a63d1c:     	mov	w8, #0x16               ; =22
100a63d20:     	str	w8, [x23, #0x28]
100a63d24:     	adrp	x8, 0x102610000 <__MergedGlobals.103+0x340>
100a63d28:     	ldr	x2, [x8, #0x6b8]
100a63d2c:     	mov	x0, x21
100a63d30:     	bl	0x1025753f4 <_CALL_METHOD_NO_ARGS>
100a63d34:     	cbz	x0, 0x100a63e74 <_impl_backend$services$director_camera_route_service$$$function__1___init__+0x2ac>
100a63d38:     	mov	x24, x0
100a63d3c:     	adrp	x8, 0x102610000 <__MergedGlobals.103+0x340>
100a63d40:     	ldr	x2, [x8, #0x6c0]
100a63d44:     	mov	x0, x21
100a63d48:     	mov	x1, x22
100a63d4c:     	mov	x3, x24
100a63d50:     	bl	0x10240d244 <_SET_ATTRIBUTE>
100a63d54:     	mov	x25, x0
100a63d58:     	ldr	x8, [x24]
100a63d5c:     	subs	x8, x8, #0x1
100a63d60:     	str	x8, [x24]
100a63d64:     	b.eq	0x100a63e60 <_impl_backend$services$director_camera_route_service$$$function__1___init__+0x298>
100a63d68:     	tbz	w25, #0x0, 0x100a63e74 <_impl_backend$services$director_camera_route_service$$$function__1___init__+0x2ac>
100a63d6c:     	adrp	x8, 0x102610000 <__MergedGlobals.103+0x340>
100a63d70:     	ldr	x2, [x8, #0x6c8]
100a63d74:     	adrp	x3, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100a63d78:     	ldr	x3, [x3, #0x388]
100a63d7c:     	mov	x0, x21
100a63d80:     	mov	x1, x22
100a63d84:     	bl	0x10240d244 <_SET_ATTRIBUTE>
100a63d88:     	tbz	w0, #0x0, 0x100a640f0 <_impl_backend$services$director_camera_route_service$$$function__1___init__+0x528>
100a63d8c:     	adrp	x8, 0x102610000 <__MergedGlobals.103+0x340>
100a63d90:     	ldr	x2, [x8, #0x6d0]
100a63d94:     	adrp	x3, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100a63d98:     	ldr	x3, [x3, #0x388]
100a63d9c:     	mov	x0, x21
100a63da0:     	mov	x1, x22
100a63da4:     	bl	0x10240d244 <_SET_ATTRIBUTE>
100a63da8:     	tbz	w0, #0x0, 0x100a64110 <_impl_backend$services$director_camera_route_service$$$function__1___init__+0x548>
100a63dac:     	adrp	x8, 0x102610000 <__MergedGlobals.103+0x340>
100a63db0:     	ldr	x2, [x8, #0x6d8]
100a63db4:     	adrp	x24, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100a63db8:     	ldr	x24, [x24, #0x388]
100a63dbc:     	mov	x0, x21
100a63dc0:     	mov	x1, x22
100a63dc4:     	mov	x3, x24
100a63dc8:     	bl	0x10240d244 <_SET_ATTRIBUTE>
100a63dcc:     	tbz	w0, #0x0, 0x100a64130 <_impl_backend$services$director_camera_route_service$$$function__1___init__+0x568>
100a63dd0:     	ldr	x0, [x21, #0x38]
100a63dd4:     	bl	0x100a63b30 <_popFrameStack>
100a63dd8:     	ldr	x8, [x24]
100a63ddc:     	add	x8, x8, #0x1
100a63de0:     	str	x8, [x24]
100a63de4:     	ldr	x8, [x22]
100a63de8:     	subs	x8, x8, #0x1
100a63dec:     	str	x8, [x22]
100a63df0:     	b.eq	0x100a64150 <_impl_backend$services$director_camera_route_service$$$function__1___init__+0x588>
100a63df4:     	ldr	x8, [x20]
100a63df8:     	subs	x8, x8, #0x1
100a63dfc:     	str	x8, [x20]
100a63e00:     	b.eq	0x100a64170 <_impl_backend$services$director_camera_route_service$$$function__1___init__+0x5a8>
100a63e04:     	ldr	x8, [x19]
100a63e08:     	subs	x8, x8, #0x1
100a63e0c:     	str	x8, [x19]
100a63e10:     	b.eq	0x100a64190 <_impl_backend$services$director_camera_route_service$$$function__1___init__+0x5c8>
100a63e14:     	adrp	x0, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100a63e18:     	ldr	x0, [x0, #0x388]
100a63e1c:     	b	0x100a64040 <_impl_backend$services$director_camera_route_service$$$function__1___init__+0x478>
100a63e20:     	ldr	q0, [x21, #0x60]
100a63e24:     	str	q0, [sp, #0x20]
100a63e28:     	ldr	x24, [x21, #0x70]
100a63e2c:     	str	x24, [sp, #0x30]
100a63e30:     	stp	xzr, xzr, [x21, #0x68]
100a63e34:     	str	xzr, [x21, #0x60]
100a63e38:     	mov	w1, #0x14               ; =20
100a63e3c:     	b	0x100a63e90 <_impl_backend$services$director_camera_route_service$$$function__1___init__+0x2c8>
100a63e40:     	ldr	q0, [x21, #0x60]
100a63e44:     	str	q0, [sp, #0x20]
100a63e48:     	ldr	x24, [x21, #0x70]
100a63e4c:     	str	x24, [sp, #0x30]
100a63e50:     	stp	xzr, xzr, [x21, #0x68]
100a63e54:     	str	xzr, [x21, #0x60]
100a63e58:     	mov	w1, #0x15               ; =21
100a63e5c:     	b	0x100a63e90 <_impl_backend$services$director_camera_route_service$$$function__1___init__+0x2c8>
100a63e60:     	ldr	x8, [x24, #0x8]
100a63e64:     	ldr	x8, [x8, #0x30]
100a63e68:     	mov	x0, x24
100a63e6c:     	blr	x8
100a63e70:     	tbnz	w25, #0x0, 0x100a63d6c <_impl_backend$services$director_camera_route_service$$$function__1___init__+0x1a4>
100a63e74:     	ldr	q0, [x21, #0x60]
100a63e78:     	str	q0, [sp, #0x20]
100a63e7c:     	ldr	x24, [x21, #0x70]
100a63e80:     	str	x24, [sp, #0x30]
100a63e84:     	stp	xzr, xzr, [x21, #0x68]
100a63e88:     	str	xzr, [x21, #0x60]
100a63e8c:     	mov	w1, #0x16               ; =22
100a63e90:     	cbz	x24, 0x100a63ec4 <_impl_backend$services$director_camera_route_service$$$function__1___init__+0x2fc>
100a63e94:     	ldr	x8, [x24, #0x18]
100a63e98:     	cmp	x8, x23
100a63e9c:     	b.eq	0x100a63f00 <_impl_backend$services$director_camera_route_service$$$function__1___init__+0x338>
100a63ea0:     	mov	x0, x23
100a63ea4:     	bl	0x102443930 <_MAKE_TRACEBACK>
100a63ea8:     	str	x24, [x0, #0x10]
100a63eac:     	ldr	x8, [x24]
100a63eb0:     	add	x8, x8, #0x1
100a63eb4:     	str	x8, [x24]
100a63eb8:     	ldr	x8, [sp, #0x30]
100a63ebc:     	cbnz	x8, 0x100a63ed4 <_impl_backend$services$director_camera_route_service$$$function__1___init__+0x30c>
100a63ec0:     	b	0x100a63efc <_impl_backend$services$director_camera_route_service$$$function__1___init__+0x334>
100a63ec4:     	mov	x0, x23
100a63ec8:     	bl	0x102443930 <_MAKE_TRACEBACK>
100a63ecc:     	ldr	x8, [sp, #0x30]
100a63ed0:     	cbz	x8, 0x100a63efc <_impl_backend$services$director_camera_route_service$$$function__1___init__+0x334>
100a63ed4:     	ldr	x9, [x8]
100a63ed8:     	subs	x9, x9, #0x1
100a63edc:     	str	x9, [x8]
100a63ee0:     	b.ne	0x100a63efc <_impl_backend$services$director_camera_route_service$$$function__1___init__+0x334>
100a63ee4:     	ldr	x9, [x8, #0x8]
100a63ee8:     	ldr	x9, [x9, #0x30]
100a63eec:     	mov	x24, x0
100a63ef0:     	mov	x0, x8
100a63ef4:     	blr	x9
100a63ef8:     	mov	x0, x24
100a63efc:     	str	x0, [sp, #0x30]
100a63f00:     	stp	x20, x19, [sp, #0x8]
100a63f04:     	str	x22, [sp]
100a63f08:     	adrp	x1, 0x102599000 <dyld_stub_binder+0x102599000>
100a63f0c:     	add	x1, x1, #0x97d
100a63f10:     	mov	x0, x23
100a63f14:     	bl	0x102408294 <_Nuitka_Frame_AttachLocals>
100a63f18:     	ldr	x0, [x26, #0x5d8]
100a63f1c:     	cmp	x23, x0
100a63f20:     	b.ne	0x100a63f44 <_impl_backend$services$director_camera_route_service$$$function__1___init__+0x37c>
100a63f24:     	ldr	x8, [x0]
100a63f28:     	subs	x8, x8, #0x1
100a63f2c:     	str	x8, [x0]
100a63f30:     	b.ne	0x100a63f40 <_impl_backend$services$director_camera_route_service$$$function__1___init__+0x378>
100a63f34:     	ldr	x8, [x0, #0x8]
100a63f38:     	ldr	x8, [x8, #0x30]
100a63f3c:     	blr	x8
100a63f40:     	str	xzr, [x26, #0x5d8]
100a63f44:     	ldr	x8, [x21, #0x38]
100a63f48:     	ldr	x9, [x8, #0x8]
100a63f4c:     	ldp	x23, x9, [x9, #0x28]
100a63f50:     	str	x9, [x8, #0x8]
100a63f54:     	mov	w8, #-0x1               ; =-1
100a63f58:     	str	w8, [x23, #0x40]
100a63f5c:     	ldr	x0, [x23, #0x10]
100a63f60:     	cbz	x0, 0x100a63f78 <_impl_backend$services$director_camera_route_service$$$function__1___init__+0x3b0>
100a63f64:     	str	xzr, [x23, #0x10]
100a63f68:     	ldr	x8, [x0]
100a63f6c:     	subs	x8, x8, #0x1
100a63f70:     	str	x8, [x0]
100a63f74:     	b.eq	0x100a6405c <_impl_backend$services$director_camera_route_service$$$function__1___init__+0x494>
100a63f78:     	ldr	x8, [x23]
100a63f7c:     	subs	x8, x8, #0x1
100a63f80:     	str	x8, [x23]
100a63f84:     	b.eq	0x100a64078 <_impl_backend$services$director_camera_route_service$$$function__1___init__+0x4b0>
100a63f88:     	str	xzr, [x23, #0x88]
100a63f8c:     	ldr	x8, [x22]
100a63f90:     	subs	x8, x8, #0x1
100a63f94:     	str	x8, [x22]
100a63f98:     	b.eq	0x100a6409c <_impl_backend$services$director_camera_route_service$$$function__1___init__+0x4d4>
100a63f9c:     	ldr	x8, [x20]
100a63fa0:     	subs	x8, x8, #0x1
100a63fa4:     	str	x8, [x20]
100a63fa8:     	b.eq	0x100a640bc <_impl_backend$services$director_camera_route_service$$$function__1___init__+0x4f4>
100a63fac:     	ldr	x8, [x19]
100a63fb0:     	subs	x8, x8, #0x1
100a63fb4:     	str	x8, [x19]
100a63fb8:     	b.eq	0x100a640dc <_impl_backend$services$director_camera_route_service$$$function__1___init__+0x514>
100a63fbc:     	ldr	x8, [sp, #0x30]
100a63fc0:     	ldp	x0, x20, [x21, #0x60]
100a63fc4:     	ldr	x19, [x21, #0x70]
100a63fc8:     	ldr	q0, [sp, #0x20]
100a63fcc:     	str	q0, [x21, #0x60]
100a63fd0:     	str	x8, [x21, #0x70]
100a63fd4:     	cbz	x0, 0x100a63ff4 <_impl_backend$services$director_camera_route_service$$$function__1___init__+0x42c>
100a63fd8:     	ldr	x8, [x0]
100a63fdc:     	subs	x8, x8, #0x1
100a63fe0:     	str	x8, [x0]
100a63fe4:     	b.ne	0x100a63ff4 <_impl_backend$services$director_camera_route_service$$$function__1___init__+0x42c>
100a63fe8:     	ldr	x8, [x0, #0x8]
100a63fec:     	ldr	x8, [x8, #0x30]
100a63ff0:     	blr	x8
100a63ff4:     	cbz	x20, 0x100a64018 <_impl_backend$services$director_camera_route_service$$$function__1___init__+0x450>
100a63ff8:     	ldr	x8, [x20]
100a63ffc:     	subs	x8, x8, #0x1
100a64000:     	str	x8, [x20]
100a64004:     	b.ne	0x100a64018 <_impl_backend$services$director_camera_route_service$$$function__1___init__+0x450>
100a64008:     	ldr	x8, [x20, #0x8]
100a6400c:     	ldr	x8, [x8, #0x30]
100a64010:     	mov	x0, x20
100a64014:     	blr	x8
100a64018:     	cbz	x19, 0x100a6403c <_impl_backend$services$director_camera_route_service$$$function__1___init__+0x474>
100a6401c:     	ldr	x8, [x19]
100a64020:     	subs	x8, x8, #0x1
100a64024:     	str	x8, [x19]
100a64028:     	b.ne	0x100a6403c <_impl_backend$services$director_camera_route_service$$$function__1___init__+0x474>
100a6402c:     	ldr	x8, [x19, #0x8]
100a64030:     	ldr	x8, [x8, #0x30]
100a64034:     	mov	x0, x19
100a64038:     	blr	x8
100a6403c:     	mov	x0, #0x0                ; =0
100a64040:     	ldp	x29, x30, [sp, #0x80]
100a64044:     	ldp	x20, x19, [sp, #0x70]
100a64048:     	ldp	x22, x21, [sp, #0x60]
100a6404c:     	ldp	x24, x23, [sp, #0x50]
100a64050:     	ldp	x26, x25, [sp, #0x40]
100a64054:     	add	sp, sp, #0x90
100a64058:     	ret
100a6405c:     	ldr	x8, [x0, #0x8]
100a64060:     	ldr	x8, [x8, #0x30]
100a64064:     	blr	x8
100a64068:     	ldr	x8, [x23]
100a6406c:     	subs	x8, x8, #0x1
100a64070:     	str	x8, [x23]
100a64074:     	b.ne	0x100a63f88 <_impl_backend$services$director_camera_route_service$$$function__1___init__+0x3c0>
100a64078:     	ldr	x8, [x23, #0x8]
100a6407c:     	ldr	x8, [x8, #0x30]
100a64080:     	mov	x0, x23
100a64084:     	blr	x8
100a64088:     	str	xzr, [x23, #0x88]
100a6408c:     	ldr	x8, [x22]
100a64090:     	subs	x8, x8, #0x1
100a64094:     	str	x8, [x22]
100a64098:     	b.ne	0x100a63f9c <_impl_backend$services$director_camera_route_service$$$function__1___init__+0x3d4>
100a6409c:     	ldr	x8, [x22, #0x8]
100a640a0:     	ldr	x8, [x8, #0x30]
100a640a4:     	mov	x0, x22
100a640a8:     	blr	x8
100a640ac:     	ldr	x8, [x20]
100a640b0:     	subs	x8, x8, #0x1
100a640b4:     	str	x8, [x20]
100a640b8:     	b.ne	0x100a63fac <_impl_backend$services$director_camera_route_service$$$function__1___init__+0x3e4>
100a640bc:     	ldr	x8, [x20, #0x8]
100a640c0:     	ldr	x8, [x8, #0x30]
100a640c4:     	mov	x0, x20
100a640c8:     	blr	x8
100a640cc:     	ldr	x8, [x19]
100a640d0:     	subs	x8, x8, #0x1
100a640d4:     	str	x8, [x19]
100a640d8:     	b.ne	0x100a63fbc <_impl_backend$services$director_camera_route_service$$$function__1___init__+0x3f4>
100a640dc:     	ldr	x8, [x19, #0x8]
100a640e0:     	ldr	x8, [x8, #0x30]
100a640e4:     	mov	x0, x19
100a640e8:     	blr	x8
100a640ec:     	b	0x100a63fbc <_impl_backend$services$director_camera_route_service$$$function__1___init__+0x3f4>
100a640f0:     	ldr	q0, [x21, #0x60]
100a640f4:     	str	q0, [sp, #0x20]
100a640f8:     	ldr	x24, [x21, #0x70]
100a640fc:     	str	x24, [sp, #0x30]
100a64100:     	stp	xzr, xzr, [x21, #0x68]
100a64104:     	str	xzr, [x21, #0x60]
100a64108:     	mov	w1, #0x17               ; =23
100a6410c:     	b	0x100a63e90 <_impl_backend$services$director_camera_route_service$$$function__1___init__+0x2c8>
100a64110:     	ldr	q0, [x21, #0x60]
100a64114:     	str	q0, [sp, #0x20]
100a64118:     	ldr	x24, [x21, #0x70]
100a6411c:     	str	x24, [sp, #0x30]
100a64120:     	stp	xzr, xzr, [x21, #0x68]
100a64124:     	str	xzr, [x21, #0x60]
100a64128:     	mov	w1, #0x18               ; =24
100a6412c:     	b	0x100a63e90 <_impl_backend$services$director_camera_route_service$$$function__1___init__+0x2c8>
100a64130:     	ldr	q0, [x21, #0x60]
100a64134:     	str	q0, [sp, #0x20]
100a64138:     	ldr	x24, [x21, #0x70]
100a6413c:     	str	x24, [sp, #0x30]
100a64140:     	stp	xzr, xzr, [x21, #0x68]
100a64144:     	str	xzr, [x21, #0x60]
100a64148:     	mov	w1, #0x19               ; =25
100a6414c:     	b	0x100a63e90 <_impl_backend$services$director_camera_route_service$$$function__1___init__+0x2c8>
100a64150:     	ldr	x8, [x22, #0x8]
100a64154:     	ldr	x8, [x8, #0x30]
100a64158:     	mov	x0, x22
100a6415c:     	blr	x8
100a64160:     	ldr	x8, [x20]
100a64164:     	subs	x8, x8, #0x1
100a64168:     	str	x8, [x20]
100a6416c:     	b.ne	0x100a63e04 <_impl_backend$services$director_camera_route_service$$$function__1___init__+0x23c>
100a64170:     	ldr	x8, [x20, #0x8]
100a64174:     	ldr	x8, [x8, #0x30]
100a64178:     	mov	x0, x20
100a6417c:     	blr	x8
100a64180:     	ldr	x8, [x19]
100a64184:     	subs	x8, x8, #0x1
100a64188:     	str	x8, [x19]
100a6418c:     	b.ne	0x100a63e14 <_impl_backend$services$director_camera_route_service$$$function__1___init__+0x24c>
100a64190:     	ldr	x8, [x19, #0x8]
100a64194:     	ldr	x8, [x8, #0x30]
100a64198:     	mov	x0, x19
100a6419c:     	blr	x8
100a641a0:     	adrp	x0, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100a641a4:     	ldr	x0, [x0, #0x388]
100a641a8:     	b	0x100a64040 <_impl_backend$services$director_camera_route_service$$$function__1___init__+0x478>
100a641ac:     	adrp	x8, 0x102610000 <__MergedGlobals.103+0x340>
100a641b0:     	ldr	x2, [x8, #0x6b0]
100a641b4:     	add	x1, sp, #0x20
100a641b8:     	mov	x0, x21
100a641bc:     	bl	0x10256ea78 <_RAISE_CURRENT_EXCEPTION_NAME_ERROR>
100a641c0:     	mov	w1, #0x16               ; =22
100a641c4:     	ldr	x24, [sp, #0x30]
100a641c8:     	b	0x100a63e90 <_impl_backend$services$director_camera_route_service$$$function__1___init__+0x2c8>

0000000100a642f0 <_impl_backend$services$director_camera_route_service$$$function__2__error>:
100a642f0:     	stp	x24, x23, [sp, #-0x40]!
100a642f4:     	stp	x22, x21, [sp, #0x10]
100a642f8:     	stp	x20, x19, [sp, #0x20]
100a642fc:     	stp	x29, x30, [sp, #0x30]
100a64300:     	add	x29, sp, #0x30
100a64304:     	ldp	x21, x19, [x2]
100a64308:     	adrp	x24, 0x102610000 <__MergedGlobals.103+0x340>
100a6430c:     	add	x24, x24, #0x6e0
100a64310:     	ldp	x22, x23, [x24]
100a64314:     	mov	w0, #0x3                ; =3
100a64318:     	bl	0x102592fd0 <dyld_stub_binder+0x102592fd0>
100a6431c:     	mov	x20, x0
100a64320:     	mov	x1, x22
100a64324:     	mov	x2, x23
100a64328:     	bl	0x102592904 <dyld_stub_binder+0x102592904>
100a6432c:     	ldr	x1, [x24, #0x10]
100a64330:     	mov	x0, x20
100a64334:     	mov	x2, x21
100a64338:     	bl	0x102592904 <dyld_stub_binder+0x102592904>
100a6433c:     	ldr	x1, [x24, #0x18]
100a64340:     	mov	x0, x20
100a64344:     	mov	x2, x19
100a64348:     	bl	0x102592904 <dyld_stub_binder+0x102592904>
100a6434c:     	ldr	x8, [x21]
100a64350:     	subs	x8, x8, #0x1
100a64354:     	str	x8, [x21]
100a64358:     	b.eq	0x100a64384 <_impl_backend$services$director_camera_route_service$$$function__2__error+0x94>
100a6435c:     	ldr	x8, [x19]
100a64360:     	subs	x8, x8, #0x1
100a64364:     	str	x8, [x19]
100a64368:     	b.eq	0x100a643a4 <_impl_backend$services$director_camera_route_service$$$function__2__error+0xb4>
100a6436c:     	mov	x0, x20
100a64370:     	ldp	x29, x30, [sp, #0x30]
100a64374:     	ldp	x20, x19, [sp, #0x20]
100a64378:     	ldp	x22, x21, [sp, #0x10]
100a6437c:     	ldp	x24, x23, [sp], #0x40
100a64380:     	ret
100a64384:     	ldr	x8, [x21, #0x8]
100a64388:     	ldr	x8, [x8, #0x30]
100a6438c:     	mov	x0, x21
100a64390:     	blr	x8
100a64394:     	ldr	x8, [x19]
100a64398:     	subs	x8, x8, #0x1
100a6439c:     	str	x8, [x19]
100a643a0:     	b.ne	0x100a6436c <_impl_backend$services$director_camera_route_service$$$function__2__error+0x7c>
100a643a4:     	ldr	x8, [x19, #0x8]
100a643a8:     	ldr	x8, [x8, #0x30]
100a643ac:     	mov	x0, x19
100a643b0:     	blr	x8
100a643b4:     	mov	x0, x20
100a643b8:     	ldp	x29, x30, [sp, #0x30]
100a643bc:     	ldp	x20, x19, [sp, #0x20]
100a643c0:     	ldp	x22, x21, [sp, #0x10]
100a643c4:     	ldp	x24, x23, [sp], #0x40
100a643c8:     	ret

0000000100a643cc <_impl_backend$services$director_camera_route_service$$$function__3_publish>:
100a643cc:     	stp	x28, x27, [sp, #-0x60]!
100a643d0:     	stp	x26, x25, [sp, #0x10]
100a643d4:     	stp	x24, x23, [sp, #0x20]
100a643d8:     	stp	x22, x21, [sp, #0x30]
100a643dc:     	stp	x20, x19, [sp, #0x40]
100a643e0:     	stp	x29, x30, [sp, #0x50]
100a643e4:     	add	x29, sp, #0x50
100a643e8:     	sub	sp, sp, #0x1d0
100a643ec:     	mov	x23, x0
100a643f0:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100a643f4:     	ldr	x8, [x8, #0x10]
100a643f8:     	ldr	x8, [x8]
100a643fc:     	stur	x8, [x29, #-0x60]
100a64400:     	ldp	x21, x24, [x2]
100a64404:     	ldr	x19, [x2, #0x10]
100a64408:     	bl	0x102408960 <_Nuitka_Cell_NewEmpty>
100a6440c:     	mov	x22, x0
100a64410:     	stp	xzr, xzr, [x29, #-0xc0]
100a64414:     	stur	xzr, [x29, #-0xb0]
100a64418:     	adrp	x8, 0x102610000 <__MergedGlobals.103+0x340>
100a6441c:     	ldr	x25, [x8, #0x5e8]
100a64420:     	cbz	x25, 0x100a64460 <_impl_backend$services$director_camera_route_service$$$function__3_publish+0x94>
100a64424:     	ldr	x8, [x25]
100a64428:     	cmp	x8, #0x2
100a6442c:     	b.lt	0x100a6443c <_impl_backend$services$director_camera_route_service$$$function__3_publish+0x70>
100a64430:     	sub	x8, x8, #0x1
100a64434:     	str	x8, [x25]
100a64438:     	b	0x100a64460 <_impl_backend$services$director_camera_route_service$$$function__3_publish+0x94>
100a6443c:     	ldr	x9, [x25, #0x10]
100a64440:     	cbz	x9, 0x100a64488 <_impl_backend$services$director_camera_route_service$$$function__3_publish+0xbc>
100a64444:     	subs	x8, x8, #0x1
100a64448:     	str	x8, [x25]
100a6444c:     	b.ne	0x100a64460 <_impl_backend$services$director_camera_route_service$$$function__3_publish+0x94>
100a64450:     	ldr	x8, [x25, #0x8]
100a64454:     	ldr	x8, [x8, #0x30]
100a64458:     	mov	x0, x25
100a6445c:     	blr	x8
100a64460:     	adrp	x20, 0x102610000 <__MergedGlobals.103+0x340>
100a64464:     	add	x20, x20, #0x5c0
100a64468:     	ldr	x1, [x20]
100a6446c:     	adrp	x8, 0x1025d1000 <_global_constants+0x88>
100a64470:     	ldr	x2, [x8, #0xc20]
100a64474:     	mov	x0, x23
100a64478:     	mov	w3, #0x48               ; =72
100a6447c:     	bl	0x102407d40 <_MAKE_FUNCTION_FRAME>
100a64480:     	mov	x25, x0
100a64484:     	str	x0, [x20, #0x28]
100a64488:     	ldr	x9, [x23, #0x38]
100a6448c:     	add	x10, x25, #0x58
100a64490:     	ldr	x8, [x9, #0x8]
100a64494:     	str	x8, [x25, #0x88]
100a64498:     	str	x10, [x9, #0x8]
100a6449c:     	cbz	x8, 0x100a644e8 <_impl_backend$services$director_camera_route_service$$$function__3_publish+0x11c>
100a644a0:     	ldrb	w9, [x8, #0x45]
100a644a4:     	cmp	w9, #0x1
100a644a8:     	b.eq	0x100a644c8 <_impl_backend$services$director_camera_route_service$$$function__3_publish+0xfc>
100a644ac:     	ldr	x9, [x8, #0x38]
100a644b0:     	ldr	x10, [x8, #0x20]
100a644b4:     	ldrsw	x11, [x10, #0xa8]
100a644b8:     	add	x10, x10, x11, lsl #1
100a644bc:     	add	x10, x10, #0xb8
100a644c0:     	cmp	x9, x10
100a644c4:     	b.lo	0x100a644e8 <_impl_backend$services$director_camera_route_service$$$function__3_publish+0x11c>
100a644c8:     	ldr	x9, [x25, #0x80]
100a644cc:     	cbz	x9, 0x100a644e8 <_impl_backend$services$director_camera_route_service$$$function__3_publish+0x11c>
100a644d0:     	ldr	x8, [x8, #0x28]
100a644d4:     	str	x8, [x9, #0x10]
100a644d8:     	cbz	x8, 0x100a644e8 <_impl_backend$services$director_camera_route_service$$$function__3_publish+0x11c>
100a644dc:     	ldr	x9, [x8]
100a644e0:     	add	x9, x9, #0x1
100a644e4:     	str	x9, [x8]
100a644e8:     	stp	x22, x21, [sp, #0x88]
100a644ec:     	str	wzr, [x25, #0x40]
100a644f0:     	ldr	x8, [x25]
100a644f4:     	add	x8, x8, #0x1
100a644f8:     	str	x8, [x25]
100a644fc:     	adrp	x8, 0x102610000 <__MergedGlobals.103+0x340>
100a64500:     	ldr	x2, [x8, #0x6c0]
100a64504:     	mov	x0, x23
100a64508:     	mov	x1, x21
100a6450c:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
100a64510:     	cbz	x0, 0x100a6456c <_impl_backend$services$director_camera_route_service$$$function__3_publish+0x1a0>
100a64514:     	mov	x8, x0
100a64518:     	adrp	x27, 0x1025d0000 <_Nuitka_Loader_Type+0x30>
100a6451c:     	add	x27, x27, #0xf78
100a64520:     	ldr	x2, [x27, #0xb0]
100a64524:     	mov	x0, x23
100a64528:     	str	x8, [sp, #0x80]
100a6452c:     	mov	x1, x8
100a64530:     	bl	0x102421048 <_LOOKUP_SPECIAL>
100a64534:     	cbz	x0, 0x100a645d4 <_impl_backend$services$director_camera_route_service$$$function__3_publish+0x208>
100a64538:     	mov	x20, x0
100a6453c:     	mov	w8, #0x20               ; =32
100a64540:     	str	w8, [x25, #0x28]
100a64544:     	mov	x0, x23
100a64548:     	mov	x1, x20
100a6454c:     	bl	0x102569fa0 <_CALL_FUNCTION_NO_ARGS>
100a64550:     	mov	x21, x0
100a64554:     	ldr	x8, [x20]
100a64558:     	subs	x8, x8, #0x1
100a6455c:     	str	x8, [x20]
100a64560:     	b.eq	0x100a645dc <_impl_backend$services$director_camera_route_service$$$function__3_publish+0x210>
100a64564:     	cbnz	x21, 0x100a645f0 <_impl_backend$services$director_camera_route_service$$$function__3_publish+0x224>
100a64568:     	b	0x100a64688 <_impl_backend$services$director_camera_route_service$$$function__3_publish+0x2bc>
100a6456c:     	str	xzr, [sp, #0x98]
100a64570:     	mov	x28, #0x0               ; =0
100a64574:     	mov	x20, #0x0               ; =0
100a64578:     	mov	x26, #0x0               ; =0
100a6457c:     	mov	x22, #0x0               ; =0
100a64580:     	ldr	q0, [x23, #0x60]
100a64584:     	stur	q0, [x29, #-0xc0]
100a64588:     	ldr	x8, [x23, #0x70]
100a6458c:     	stur	x8, [x29, #-0xb0]
100a64590:     	stp	xzr, xzr, [x23, #0x68]
100a64594:     	str	xzr, [x23, #0x60]
100a64598:     	str	x8, [sp, #0xd0]
100a6459c:     	ldur	q0, [x29, #-0xc0]
100a645a0:     	str	q0, [sp, #0xc0]
100a645a4:     	mov	w27, #0x20              ; =32
100a645a8:     	ldr	q0, [sp, #0xc0]
100a645ac:     	stur	q0, [x29, #-0xc0]
100a645b0:     	mov	x21, x8
100a645b4:     	stur	x8, [x29, #-0xb0]
100a645b8:     	cbnz	x8, 0x100a64790 <_impl_backend$services$director_camera_route_service$$$function__3_publish+0x3c4>
100a645bc:     	mov	x0, x25
100a645c0:     	mov	x1, x27
100a645c4:     	bl	0x102443930 <_MAKE_TRACEBACK>
100a645c8:     	ldur	x8, [x29, #-0xb0]
100a645cc:     	cbnz	x8, 0x100a647c0 <_impl_backend$services$director_camera_route_service$$$function__3_publish+0x3f4>
100a645d0:     	b	0x100a647e8 <_impl_backend$services$director_camera_route_service$$$function__3_publish+0x41c>
100a645d4:     	mov	x21, #0x0               ; =0
100a645d8:     	b	0x100a64688 <_impl_backend$services$director_camera_route_service$$$function__3_publish+0x2bc>
100a645dc:     	ldr	x8, [x20, #0x8]
100a645e0:     	ldr	x8, [x8, #0x30]
100a645e4:     	mov	x0, x20
100a645e8:     	blr	x8
100a645ec:     	cbz	x21, 0x100a64688 <_impl_backend$services$director_camera_route_service$$$function__3_publish+0x2bc>
100a645f0:     	ldr	x2, [x27, #0xb8]
100a645f4:     	mov	x0, x23
100a645f8:     	ldr	x1, [sp, #0x80]
100a645fc:     	bl	0x102421048 <_LOOKUP_SPECIAL>
100a64600:     	cbz	x0, 0x100a64688 <_impl_backend$services$director_camera_route_service$$$function__3_publish+0x2bc>
100a64604:     	stp	x0, x24, [sp, #0x70]
100a64608:     	adrp	x8, 0x102610000 <__MergedGlobals.103+0x340>
100a6460c:     	ldr	x2, [x8, #0x6d8]
100a64610:     	mov	x0, x23
100a64614:     	ldr	x1, [sp, #0x90]
100a64618:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
100a6461c:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100a64620:     	ldr	x8, [x8, #0x3a0]
100a64624:     	str	x21, [sp, #0x68]
100a64628:     	str	x0, [sp, #0x98]
100a6462c:     	cbz	x0, 0x100a64bac <_impl_backend$services$director_camera_route_service$$$function__3_publish+0x7e0>
100a64630:     	cmp	x0, x8
100a64634:     	b.eq	0x100a64c18 <_impl_backend$services$director_camera_route_service$$$function__3_publish+0x84c>
100a64638:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100a6463c:     	ldr	x8, [x8, #0x380]
100a64640:     	ldr	x9, [sp, #0x98]
100a64644:     	cmp	x9, x8
100a64648:     	b.eq	0x100a64e44 <_impl_backend$services$director_camera_route_service$$$function__3_publish+0xa78>
100a6464c:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100a64650:     	ldr	x8, [x8, #0x388]
100a64654:     	ldr	x9, [sp, #0x98]
100a64658:     	cmp	x9, x8
100a6465c:     	b.eq	0x100a64e44 <_impl_backend$services$director_camera_route_service$$$function__3_publish+0xa78>
100a64660:     	ldr	x8, [sp, #0x98]
100a64664:     	ldr	x8, [x8, #0x8]
100a64668:     	ldr	x9, [x8, #0x60]
100a6466c:     	cbz	x9, 0x100a64bdc <_impl_backend$services$director_camera_route_service$$$function__3_publish+0x810>
100a64670:     	ldr	x9, [x9, #0x48]
100a64674:     	cbz	x9, 0x100a64bdc <_impl_backend$services$director_camera_route_service$$$function__3_publish+0x810>
100a64678:     	ldr	x0, [sp, #0x98]
100a6467c:     	blr	x9
100a64680:     	sxtw	x0, w0
100a64684:     	b	0x100a64c10 <_impl_backend$services$director_camera_route_service$$$function__3_publish+0x844>
100a64688:     	mov	x8, x23
100a6468c:     	ldr	x9, [x8, #0x60]!
100a64690:     	stur	x9, [x29, #-0xc0]
100a64694:     	ldr	x11, [sp, #0x80]
100a64698:     	str	xzr, [sp, #0x98]
100a6469c:     	mov	x28, #0x0               ; =0
100a646a0:     	mov	x20, #0x0               ; =0
100a646a4:     	mov	x26, #0x0               ; =0
100a646a8:     	mov	x22, #0x0               ; =0
100a646ac:     	mov	x0, #0x0                ; =0
100a646b0:     	ldp	x9, x10, [x23, #0x68]
100a646b4:     	stp	x9, x10, [x29, #-0xb8]
100a646b8:     	stp	xzr, xzr, [x8, #0x8]
100a646bc:     	str	xzr, [x8]
100a646c0:     	mov	w27, #0x20              ; =32
100a646c4:     	ldur	q0, [x29, #-0xc0]
100a646c8:     	str	q0, [sp, #0xc0]
100a646cc:     	ldur	x8, [x29, #-0xb0]
100a646d0:     	str	x8, [sp, #0xd0]
100a646d4:     	stp	xzr, xzr, [x29, #-0xb8]
100a646d8:     	stur	xzr, [x29, #-0xc0]
100a646dc:     	ldr	x8, [x11]
100a646e0:     	subs	x8, x8, #0x1
100a646e4:     	str	x8, [x11]
100a646e8:     	b.ne	0x100a64754 <_impl_backend$services$director_camera_route_service$$$function__3_publish+0x388>
100a646ec:     	ldr	x8, [x11, #0x8]
100a646f0:     	ldr	x8, [x8, #0x30]
100a646f4:     	str	x24, [sp, #0x78]
100a646f8:     	mov	x24, x21
100a646fc:     	mov	x21, x27
100a64700:     	mov	x27, x23
100a64704:     	mov	x23, x25
100a64708:     	mov	x25, x22
100a6470c:     	mov	x22, x19
100a64710:     	mov	x19, x20
100a64714:     	mov	x20, x26
100a64718:     	mov	x26, x28
100a6471c:     	mov	x28, x0
100a64720:     	mov	x0, x11
100a64724:     	blr	x8
100a64728:     	mov	x0, x28
100a6472c:     	mov	x28, x26
100a64730:     	mov	x26, x20
100a64734:     	mov	x20, x19
100a64738:     	mov	x19, x22
100a6473c:     	mov	x22, x25
100a64740:     	mov	x25, x23
100a64744:     	mov	x23, x27
100a64748:     	mov	x27, x21
100a6474c:     	mov	x21, x24
100a64750:     	ldr	x24, [sp, #0x78]
100a64754:     	cbz	x21, 0x100a64768 <_impl_backend$services$director_camera_route_service$$$function__3_publish+0x39c>
100a64758:     	ldr	x8, [x21]
100a6475c:     	subs	x8, x8, #0x1
100a64760:     	str	x8, [x21]
100a64764:     	b.eq	0x100a64b24 <_impl_backend$services$director_camera_route_service$$$function__3_publish+0x758>
100a64768:     	cbz	x0, 0x100a6477c <_impl_backend$services$director_camera_route_service$$$function__3_publish+0x3b0>
100a6476c:     	ldr	x8, [x0]
100a64770:     	subs	x8, x8, #0x1
100a64774:     	str	x8, [x0]
100a64778:     	b.eq	0x100a64b88 <_impl_backend$services$director_camera_route_service$$$function__3_publish+0x7bc>
100a6477c:     	ldr	q0, [sp, #0xc0]
100a64780:     	stur	q0, [x29, #-0xc0]
100a64784:     	ldr	x21, [sp, #0xd0]
100a64788:     	stur	x21, [x29, #-0xb0]
100a6478c:     	cbz	x21, 0x100a645bc <_impl_backend$services$director_camera_route_service$$$function__3_publish+0x1f0>
100a64790:     	ldr	x8, [x21, #0x18]
100a64794:     	cmp	x8, x25
100a64798:     	b.eq	0x100a647ec <_impl_backend$services$director_camera_route_service$$$function__3_publish+0x420>
100a6479c:     	mov	x0, x25
100a647a0:     	mov	x1, x27
100a647a4:     	bl	0x102443930 <_MAKE_TRACEBACK>
100a647a8:     	str	x21, [x0, #0x10]
100a647ac:     	ldr	x8, [x21]
100a647b0:     	add	x8, x8, #0x1
100a647b4:     	str	x8, [x21]
100a647b8:     	ldur	x8, [x29, #-0xb0]
100a647bc:     	cbz	x8, 0x100a647e8 <_impl_backend$services$director_camera_route_service$$$function__3_publish+0x41c>
100a647c0:     	ldr	x9, [x8]
100a647c4:     	subs	x9, x9, #0x1
100a647c8:     	str	x9, [x8]
100a647cc:     	b.ne	0x100a647e8 <_impl_backend$services$director_camera_route_service$$$function__3_publish+0x41c>
100a647d0:     	ldr	x9, [x8, #0x8]
100a647d4:     	ldr	x9, [x9, #0x30]
100a647d8:     	mov	x21, x0
100a647dc:     	mov	x0, x8
100a647e0:     	blr	x9
100a647e4:     	mov	x0, x21
100a647e8:     	stur	x0, [x29, #-0xb0]
100a647ec:     	stp	x26, x22, [sp, #0x38]
100a647f0:     	ldp	x27, x21, [sp, #0x88]
100a647f4:     	stp	x20, x27, [sp, #0x28]
100a647f8:     	ldr	x8, [sp, #0x98]
100a647fc:     	stp	x8, x28, [sp, #0x18]
100a64800:     	stp	x24, x19, [sp, #0x8]
100a64804:     	adrp	x1, 0x10259a000 <dyld_stub_binder+0x10259a000>
100a64808:     	add	x1, x1, #0x6f0
100a6480c:     	str	x21, [sp]
100a64810:     	mov	x0, x25
100a64814:     	bl	0x102408294 <_Nuitka_Frame_AttachLocals>
100a64818:     	adrp	x9, 0x102610000 <__MergedGlobals.103+0x340>
100a6481c:     	ldr	x0, [x9, #0x5e8]
100a64820:     	cmp	x25, x0
100a64824:     	b.ne	0x100a6484c <_impl_backend$services$director_camera_route_service$$$function__3_publish+0x480>
100a64828:     	ldr	x8, [x0]
100a6482c:     	subs	x8, x8, #0x1
100a64830:     	str	x8, [x0]
100a64834:     	b.ne	0x100a64848 <_impl_backend$services$director_camera_route_service$$$function__3_publish+0x47c>
100a64838:     	ldr	x8, [x0, #0x8]
100a6483c:     	ldr	x8, [x8, #0x30]
100a64840:     	blr	x8
100a64844:     	adrp	x9, 0x102610000 <__MergedGlobals.103+0x340>
100a64848:     	str	xzr, [x9, #0x5e8]
100a6484c:     	ldr	x8, [x23, #0x38]
100a64850:     	ldr	x9, [x8, #0x8]
100a64854:     	ldp	x25, x9, [x9, #0x28]
100a64858:     	str	x9, [x8, #0x8]
100a6485c:     	mov	w8, #-0x1               ; =-1
100a64860:     	str	w8, [x25, #0x40]
100a64864:     	ldr	x0, [x25, #0x10]
100a64868:     	cbz	x0, 0x100a64880 <_impl_backend$services$director_camera_route_service$$$function__3_publish+0x4b4>
100a6486c:     	str	xzr, [x25, #0x10]
100a64870:     	ldr	x8, [x0]
100a64874:     	subs	x8, x8, #0x1
100a64878:     	str	x8, [x0]
100a6487c:     	b.eq	0x100a64ac8 <_impl_backend$services$director_camera_route_service$$$function__3_publish+0x6fc>
100a64880:     	ldr	x8, [x25]
100a64884:     	subs	x8, x8, #0x1
100a64888:     	str	x8, [x25]
100a6488c:     	b.ne	0x100a648a0 <_impl_backend$services$director_camera_route_service$$$function__3_publish+0x4d4>
100a64890:     	ldr	x8, [x25, #0x8]
100a64894:     	ldr	x8, [x8, #0x30]
100a64898:     	mov	x0, x25
100a6489c:     	blr	x8
100a648a0:     	str	xzr, [x25, #0x88]
100a648a4:     	ldur	q0, [x29, #-0xc0]
100a648a8:     	str	q0, [sp, #0xa0]
100a648ac:     	ldur	x8, [x29, #-0xb0]
100a648b0:     	str	x8, [sp, #0xb0]
100a648b4:     	stp	xzr, xzr, [x29, #-0xc0]
100a648b8:     	stur	xzr, [x29, #-0xb0]
100a648bc:     	ldr	x0, [sp, #0x98]
100a648c0:     	cbz	x0, 0x100a648e0 <_impl_backend$services$director_camera_route_service$$$function__3_publish+0x514>
100a648c4:     	ldr	x8, [x0]
100a648c8:     	subs	x8, x8, #0x1
100a648cc:     	str	x8, [x0]
100a648d0:     	b.ne	0x100a648e0 <_impl_backend$services$director_camera_route_service$$$function__3_publish+0x514>
100a648d4:     	ldr	x8, [x0, #0x8]
100a648d8:     	ldr	x8, [x8, #0x30]
100a648dc:     	blr	x8
100a648e0:     	cbz	x28, 0x100a648f4 <_impl_backend$services$director_camera_route_service$$$function__3_publish+0x528>
100a648e4:     	ldr	x8, [x28]
100a648e8:     	subs	x8, x8, #0x1
100a648ec:     	str	x8, [x28]
100a648f0:     	b.eq	0x100a64ae8 <_impl_backend$services$director_camera_route_service$$$function__3_publish+0x71c>
100a648f4:     	cbz	x20, 0x100a64908 <_impl_backend$services$director_camera_route_service$$$function__3_publish+0x53c>
100a648f8:     	ldr	x8, [x20]
100a648fc:     	subs	x8, x8, #0x1
100a64900:     	str	x8, [x20]
100a64904:     	b.eq	0x100a64b00 <_impl_backend$services$director_camera_route_service$$$function__3_publish+0x734>
100a64908:     	ldr	x8, [x27]
100a6490c:     	subs	x8, x8, #0x1
100a64910:     	str	x8, [x27]
100a64914:     	b.ne	0x100a64928 <_impl_backend$services$director_camera_route_service$$$function__3_publish+0x55c>
100a64918:     	ldr	x8, [x27, #0x8]
100a6491c:     	ldr	x8, [x8, #0x30]
100a64920:     	mov	x0, x27
100a64924:     	blr	x8
100a64928:     	cbz	x26, 0x100a6494c <_impl_backend$services$director_camera_route_service$$$function__3_publish+0x580>
100a6492c:     	ldr	x8, [x26]
100a64930:     	subs	x8, x8, #0x1
100a64934:     	str	x8, [x26]
100a64938:     	b.ne	0x100a6494c <_impl_backend$services$director_camera_route_service$$$function__3_publish+0x580>
100a6493c:     	ldr	x8, [x26, #0x8]
100a64940:     	ldr	x8, [x8, #0x30]
100a64944:     	mov	x0, x26
100a64948:     	blr	x8
100a6494c:     	cbz	x22, 0x100a64970 <_impl_backend$services$director_camera_route_service$$$function__3_publish+0x5a4>
100a64950:     	ldr	x8, [x22]
100a64954:     	subs	x8, x8, #0x1
100a64958:     	str	x8, [x22]
100a6495c:     	b.ne	0x100a64970 <_impl_backend$services$director_camera_route_service$$$function__3_publish+0x5a4>
100a64960:     	ldr	x8, [x22, #0x8]
100a64964:     	ldr	x8, [x8, #0x30]
100a64968:     	mov	x0, x22
100a6496c:     	blr	x8
100a64970:     	ldr	q0, [sp, #0xa0]
100a64974:     	stur	q0, [x29, #-0xc0]
100a64978:     	ldr	x8, [sp, #0xb0]
100a6497c:     	stur	x8, [x29, #-0xb0]
100a64980:     	ldr	x8, [x21]
100a64984:     	subs	x8, x8, #0x1
100a64988:     	str	x8, [x21]
100a6498c:     	b.eq	0x100a64a74 <_impl_backend$services$director_camera_route_service$$$function__3_publish+0x6a8>
100a64990:     	ldr	x8, [x24]
100a64994:     	subs	x8, x8, #0x1
100a64998:     	str	x8, [x24]
100a6499c:     	b.eq	0x100a64a94 <_impl_backend$services$director_camera_route_service$$$function__3_publish+0x6c8>
100a649a0:     	ldr	x8, [x19]
100a649a4:     	subs	x8, x8, #0x1
100a649a8:     	str	x8, [x19]
100a649ac:     	b.eq	0x100a64ab4 <_impl_backend$services$director_camera_route_service$$$function__3_publish+0x6e8>
100a649b0:     	ldur	x8, [x29, #-0xb0]
100a649b4:     	ldp	x0, x20, [x23, #0x60]
100a649b8:     	ldr	x19, [x23, #0x70]
100a649bc:     	ldur	q0, [x29, #-0xc0]
100a649c0:     	str	q0, [x23, #0x60]
100a649c4:     	str	x8, [x23, #0x70]
100a649c8:     	cbz	x0, 0x100a649e8 <_impl_backend$services$director_camera_route_service$$$function__3_publish+0x61c>
100a649cc:     	ldr	x8, [x0]
100a649d0:     	subs	x8, x8, #0x1
100a649d4:     	str	x8, [x0]
100a649d8:     	b.ne	0x100a649e8 <_impl_backend$services$director_camera_route_service$$$function__3_publish+0x61c>
100a649dc:     	ldr	x8, [x0, #0x8]
100a649e0:     	ldr	x8, [x8, #0x30]
100a649e4:     	blr	x8
100a649e8:     	cbz	x20, 0x100a64a0c <_impl_backend$services$director_camera_route_service$$$function__3_publish+0x640>
100a649ec:     	ldr	x8, [x20]
100a649f0:     	subs	x8, x8, #0x1
100a649f4:     	str	x8, [x20]
100a649f8:     	b.ne	0x100a64a0c <_impl_backend$services$director_camera_route_service$$$function__3_publish+0x640>
100a649fc:     	ldr	x8, [x20, #0x8]
100a64a00:     	ldr	x8, [x8, #0x30]
100a64a04:     	mov	x0, x20
100a64a08:     	blr	x8
100a64a0c:     	mov	x0, #0x0                ; =0
100a64a10:     	cbz	x19, 0x100a64a3c <_impl_backend$services$director_camera_route_service$$$function__3_publish+0x670>
100a64a14:     	ldr	x8, [x19]
100a64a18:     	subs	x8, x8, #0x1
100a64a1c:     	str	x8, [x19]
100a64a20:     	b.ne	0x100a64a3c <_impl_backend$services$director_camera_route_service$$$function__3_publish+0x670>
100a64a24:     	ldr	x8, [x19, #0x8]
100a64a28:     	ldr	x8, [x8, #0x30]
100a64a2c:     	mov	x20, x0
100a64a30:     	mov	x0, x19
100a64a34:     	blr	x8
100a64a38:     	mov	x0, x20
100a64a3c:     	ldur	x8, [x29, #-0x60]
100a64a40:     	adrp	x9, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100a64a44:     	ldr	x9, [x9, #0x10]
100a64a48:     	ldr	x9, [x9]
100a64a4c:     	cmp	x9, x8
100a64a50:     	b.ne	0x100a65e14 <_impl_backend$services$director_camera_route_service$$$function__3_publish+0x1a48>
100a64a54:     	add	sp, sp, #0x1d0
100a64a58:     	ldp	x29, x30, [sp, #0x50]
100a64a5c:     	ldp	x20, x19, [sp, #0x40]
100a64a60:     	ldp	x22, x21, [sp, #0x30]
100a64a64:     	ldp	x24, x23, [sp, #0x20]
100a64a68:     	ldp	x26, x25, [sp, #0x10]
100a64a6c:     	ldp	x28, x27, [sp], #0x60
100a64a70:     	ret
100a64a74:     	ldr	x8, [x21, #0x8]
100a64a78:     	ldr	x8, [x8, #0x30]
100a64a7c:     	mov	x0, x21
100a64a80:     	blr	x8
100a64a84:     	ldr	x8, [x24]
100a64a88:     	subs	x8, x8, #0x1
100a64a8c:     	str	x8, [x24]
100a64a90:     	b.ne	0x100a649a0 <_impl_backend$services$director_camera_route_service$$$function__3_publish+0x5d4>
100a64a94:     	ldr	x8, [x24, #0x8]
100a64a98:     	ldr	x8, [x8, #0x30]
100a64a9c:     	mov	x0, x24
100a64aa0:     	blr	x8
100a64aa4:     	ldr	x8, [x19]
100a64aa8:     	subs	x8, x8, #0x1
100a64aac:     	str	x8, [x19]
100a64ab0:     	b.ne	0x100a649b0 <_impl_backend$services$director_camera_route_service$$$function__3_publish+0x5e4>
100a64ab4:     	ldr	x8, [x19, #0x8]
100a64ab8:     	ldr	x8, [x8, #0x30]
100a64abc:     	mov	x0, x19
100a64ac0:     	blr	x8
100a64ac4:     	b	0x100a649b0 <_impl_backend$services$director_camera_route_service$$$function__3_publish+0x5e4>
100a64ac8:     	ldr	x8, [x0, #0x8]
100a64acc:     	ldr	x8, [x8, #0x30]
100a64ad0:     	blr	x8
100a64ad4:     	ldr	x8, [x25]
100a64ad8:     	subs	x8, x8, #0x1
100a64adc:     	str	x8, [x25]
100a64ae0:     	b.ne	0x100a648a0 <_impl_backend$services$director_camera_route_service$$$function__3_publish+0x4d4>
100a64ae4:     	b	0x100a64890 <_impl_backend$services$director_camera_route_service$$$function__3_publish+0x4c4>
100a64ae8:     	ldr	x8, [x28, #0x8]
100a64aec:     	ldr	x8, [x8, #0x30]
100a64af0:     	mov	x0, x28
100a64af4:     	blr	x8
100a64af8:     	cbnz	x20, 0x100a648f8 <_impl_backend$services$director_camera_route_service$$$function__3_publish+0x52c>
100a64afc:     	b	0x100a64908 <_impl_backend$services$director_camera_route_service$$$function__3_publish+0x53c>
100a64b00:     	ldr	x8, [x20, #0x8]
100a64b04:     	ldr	x8, [x8, #0x30]
100a64b08:     	mov	x0, x20
100a64b0c:     	blr	x8
100a64b10:     	ldr	x8, [x27]
100a64b14:     	subs	x8, x8, #0x1
100a64b18:     	str	x8, [x27]
100a64b1c:     	b.ne	0x100a64928 <_impl_backend$services$director_camera_route_service$$$function__3_publish+0x55c>
100a64b20:     	b	0x100a64918 <_impl_backend$services$director_camera_route_service$$$function__3_publish+0x54c>
100a64b24:     	ldr	x8, [x21, #0x8]
100a64b28:     	ldr	x8, [x8, #0x30]
100a64b2c:     	mov	x9, x21
100a64b30:     	mov	x21, x27
100a64b34:     	mov	x27, x23
100a64b38:     	mov	x23, x25
100a64b3c:     	mov	x25, x22
100a64b40:     	mov	x22, x19
100a64b44:     	mov	x19, x20
100a64b48:     	mov	x20, x26
100a64b4c:     	mov	x26, x28
100a64b50:     	mov	x28, x0
100a64b54:     	mov	x0, x9
100a64b58:     	blr	x8
100a64b5c:     	mov	x0, x28
100a64b60:     	mov	x28, x26
100a64b64:     	mov	x26, x20
100a64b68:     	mov	x20, x19
100a64b6c:     	mov	x19, x22
100a64b70:     	mov	x22, x25
100a64b74:     	mov	x25, x23
100a64b78:     	mov	x23, x27
100a64b7c:     	mov	x27, x21
100a64b80:     	cbnz	x0, 0x100a6476c <_impl_backend$services$director_camera_route_service$$$function__3_publish+0x3a0>
100a64b84:     	b	0x100a6477c <_impl_backend$services$director_camera_route_service$$$function__3_publish+0x3b0>
100a64b88:     	ldr	x8, [x0, #0x8]
100a64b8c:     	ldr	x8, [x8, #0x30]
100a64b90:     	blr	x8
100a64b94:     	ldr	q0, [sp, #0xc0]
100a64b98:     	stur	q0, [x29, #-0xc0]
100a64b9c:     	ldr	x21, [sp, #0xd0]
100a64ba0:     	stur	x21, [x29, #-0xb0]
100a64ba4:     	cbnz	x21, 0x100a64790 <_impl_backend$services$director_camera_route_service$$$function__3_publish+0x3c4>
100a64ba8:     	b	0x100a645bc <_impl_backend$services$director_camera_route_service$$$function__3_publish+0x1f0>
100a64bac:     	mov	x22, #0x0               ; =0
100a64bb0:     	mov	x26, #0x0               ; =0
100a64bb4:     	mov	x20, #0x0               ; =0
100a64bb8:     	mov	x28, #0x0               ; =0
100a64bbc:     	ldr	q0, [x23, #0x60]
100a64bc0:     	stur	q0, [x29, #-0xc0]
100a64bc4:     	ldr	x8, [x23, #0x70]
100a64bc8:     	stur	x8, [x29, #-0xb0]
100a64bcc:     	stp	xzr, xzr, [x23, #0x68]
100a64bd0:     	str	xzr, [x23, #0x60]
100a64bd4:     	mov	w1, #0x21               ; =33
100a64bd8:     	b	0x100a64f04 <_impl_backend$services$director_camera_route_service$$$function__3_publish+0xb38>
100a64bdc:     	ldr	x9, [x8, #0x70]
100a64be0:     	cbz	x9, 0x100a64bf8 <_impl_backend$services$director_camera_route_service$$$function__3_publish+0x82c>
100a64be4:     	ldr	x9, [x9]
100a64be8:     	cbz	x9, 0x100a64bf8 <_impl_backend$services$director_camera_route_service$$$function__3_publish+0x82c>
100a64bec:     	ldr	x0, [sp, #0x98]
100a64bf0:     	blr	x9
100a64bf4:     	b	0x100a64c10 <_impl_backend$services$director_camera_route_service$$$function__3_publish+0x844>
100a64bf8:     	ldr	x8, [x8, #0x68]
100a64bfc:     	cbz	x8, 0x100a64c18 <_impl_backend$services$director_camera_route_service$$$function__3_publish+0x84c>
100a64c00:     	ldr	x8, [x8]
100a64c04:     	cbz	x8, 0x100a64c18 <_impl_backend$services$director_camera_route_service$$$function__3_publish+0x84c>
100a64c08:     	ldr	x0, [sp, #0x98]
100a64c0c:     	blr	x8
100a64c10:     	cmp	x0, #0x0
100a64c14:     	b.le	0x100a64c9c <_impl_backend$services$director_camera_route_service$$$function__3_publish+0x8d0>
100a64c18:     	bl	0x100a66438 <_module_var_accessor_backend$services$director_camera_route_service$time>
100a64c1c:     	cbz	x0, 0x100a65a80 <_impl_backend$services$director_camera_route_service$$$function__3_publish+0x16b4>
100a64c20:     	mov	x1, x0
100a64c24:     	mov	w8, #0x22               ; =34
100a64c28:     	str	w8, [x25, #0x28]
100a64c2c:     	adrp	x8, 0x102610000 <__MergedGlobals.103+0x340>
100a64c30:     	ldr	x2, [x8, #0x708]
100a64c34:     	mov	x0, x23
100a64c38:     	bl	0x1025753f4 <_CALL_METHOD_NO_ARGS>
100a64c3c:     	mov	x20, x0
100a64c40:     	cbz	x0, 0x100a64e90 <_impl_backend$services$director_camera_route_service$$$function__3_publish+0xac4>
100a64c44:     	adrp	x8, 0x102610000 <__MergedGlobals.103+0x340>
100a64c48:     	ldr	x2, [x8, #0x710]
100a64c4c:     	mov	x0, x23
100a64c50:     	ldr	x1, [sp, #0x98]
100a64c54:     	bl	0x100a6655c <_LOOKUP_SUBSCRIPT>
100a64c58:     	cbz	x0, 0x100a64eb8 <_impl_backend$services$director_camera_route_service$$$function__3_publish+0xaec>
100a64c5c:     	mov	x22, x0
100a64c60:     	mov	x0, x20
100a64c64:     	mov	x1, x22
100a64c68:     	bl	0x102585120 <_RICH_COMPARE_GE_NBOOL_OBJECT_OBJECT>
100a64c6c:     	mov	x26, x0
100a64c70:     	ldr	x8, [x20]
100a64c74:     	subs	x8, x8, #0x1
100a64c78:     	str	x8, [x20]
100a64c7c:     	b.eq	0x100a64ca4 <_impl_backend$services$director_camera_route_service$$$function__3_publish+0x8d8>
100a64c80:     	ldr	x8, [x22]
100a64c84:     	subs	x8, x8, #0x1
100a64c88:     	str	x8, [x22]
100a64c8c:     	b.eq	0x100a64cc4 <_impl_backend$services$director_camera_route_service$$$function__3_publish+0x8f8>
100a64c90:     	cmp	w26, #0x1
100a64c94:     	b.ne	0x100a64cdc <_impl_backend$services$director_camera_route_service$$$function__3_publish+0x910>
100a64c98:     	b	0x100a64e44 <_impl_backend$services$director_camera_route_service$$$function__3_publish+0xa78>
100a64c9c:     	cbnz	x0, 0x100a64ce4 <_impl_backend$services$director_camera_route_service$$$function__3_publish+0x918>
100a64ca0:     	b	0x100a64e44 <_impl_backend$services$director_camera_route_service$$$function__3_publish+0xa78>
100a64ca4:     	ldr	x8, [x20, #0x8]
100a64ca8:     	ldr	x8, [x8, #0x30]
100a64cac:     	mov	x0, x20
100a64cb0:     	blr	x8
100a64cb4:     	ldr	x8, [x22]
100a64cb8:     	subs	x8, x8, #0x1
100a64cbc:     	str	x8, [x22]
100a64cc0:     	b.ne	0x100a64c90 <_impl_backend$services$director_camera_route_service$$$function__3_publish+0x8c4>
100a64cc4:     	ldr	x8, [x22, #0x8]
100a64cc8:     	ldr	x8, [x8, #0x30]
100a64ccc:     	mov	x0, x22
100a64cd0:     	blr	x8
100a64cd4:     	cmp	w26, #0x1
100a64cd8:     	b.eq	0x100a64e44 <_impl_backend$services$director_camera_route_service$$$function__3_publish+0xa78>
100a64cdc:     	cmn	w26, #0x1
100a64ce0:     	b.ne	0x100a64cf4 <_impl_backend$services$director_camera_route_service$$$function__3_publish+0x928>
100a64ce4:     	mov	x22, #0x0               ; =0
100a64ce8:     	mov	x26, #0x0               ; =0
100a64cec:     	mov	x20, #0x0               ; =0
100a64cf0:     	b	0x100a64e98 <_impl_backend$services$director_camera_route_service$$$function__3_publish+0xacc>
100a64cf4:     	bl	0x100a667c4 <_module_var_accessor_backend$services$director_camera_route_service$hmac>
100a64cf8:     	ldr	x21, [sp, #0x78]
100a64cfc:     	cbz	x0, 0x100a65cb8 <_impl_backend$services$director_camera_route_service$$$function__3_publish+0x18ec>
100a64d00:     	mov	x1, x0
100a64d04:     	adrp	x8, 0x102610000 <__MergedGlobals.103+0x340>
100a64d08:     	ldr	x2, [x8, #0x720]
100a64d0c:     	mov	x0, x23
100a64d10:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
100a64d14:     	mov	x20, x0
100a64d18:     	cbz	x0, 0x100a64e90 <_impl_backend$services$director_camera_route_service$$$function__3_publish+0xac4>
100a64d1c:     	mov	x0, x21
100a64d20:     	bl	0x10256f3f4 <_BUILTIN_UNICODE1>
100a64d24:     	cbz	x0, 0x100a64eb8 <_impl_backend$services$director_camera_route_service$$$function__3_publish+0xaec>
100a64d28:     	mov	x22, x0
100a64d2c:     	adrp	x8, 0x102610000 <__MergedGlobals.103+0x340>
100a64d30:     	ldr	x2, [x8, #0x728]
100a64d34:     	mov	x0, x23
100a64d38:     	ldr	x1, [sp, #0x98]
100a64d3c:     	bl	0x100a6655c <_LOOKUP_SUBSCRIPT>
100a64d40:     	cbz	x0, 0x100a65494 <_impl_backend$services$director_camera_route_service$$$function__3_publish+0x10c8>
100a64d44:     	mov	x28, x0
100a64d48:     	mov	w8, #0x22               ; =34
100a64d4c:     	str	w8, [x25, #0x28]
100a64d50:     	stp	x22, x0, [x29, #-0x80]
100a64d54:     	sub	x2, x29, #0x80
100a64d58:     	mov	x0, x23
100a64d5c:     	mov	x1, x20
100a64d60:     	bl	0x10256ac34 <_CALL_FUNCTION_WITH_ARGS2>
100a64d64:     	mov	x26, x0
100a64d68:     	ldr	x8, [x20]
100a64d6c:     	subs	x8, x8, #0x1
100a64d70:     	str	x8, [x20]
100a64d74:     	b.eq	0x100a654ec <_impl_backend$services$director_camera_route_service$$$function__3_publish+0x1120>
100a64d78:     	ldr	x8, [x22]
100a64d7c:     	subs	x8, x8, #0x1
100a64d80:     	str	x8, [x22]
100a64d84:     	b.eq	0x100a6550c <_impl_backend$services$director_camera_route_service$$$function__3_publish+0x1140>
100a64d88:     	ldr	x8, [x28]
100a64d8c:     	subs	x8, x8, #0x1
100a64d90:     	str	x8, [x28]
100a64d94:     	b.eq	0x100a6552c <_impl_backend$services$director_camera_route_service$$$function__3_publish+0x1160>
100a64d98:     	cbz	x26, 0x100a65540 <_impl_backend$services$director_camera_route_service$$$function__3_publish+0x1174>
100a64d9c:     	mov	x0, x26
100a64da0:     	bl	0x100a66378 <_CHECK_IF_TRUE>
100a64da4:     	mov	x20, x0
100a64da8:     	ldr	x8, [x26]
100a64dac:     	subs	x8, x8, #0x1
100a64db0:     	str	x8, [x26]
100a64db4:     	b.ne	0x100a64dc8 <_impl_backend$services$director_camera_route_service$$$function__3_publish+0x9fc>
100a64db8:     	ldr	x8, [x26, #0x8]
100a64dbc:     	ldr	x8, [x8, #0x30]
100a64dc0:     	mov	x0, x26
100a64dc4:     	blr	x8
100a64dc8:     	cbz	w20, 0x100a64e44 <_impl_backend$services$director_camera_route_service$$$function__3_publish+0xa78>
100a64dcc:     	cmn	w20, #0x1
100a64dd0:     	b.eq	0x100a64ce4 <_impl_backend$services$director_camera_route_service$$$function__3_publish+0x918>
100a64dd4:     	adrp	x1, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100a64dd8:     	ldr	x1, [x1, #0x98]
100a64ddc:     	mov	x0, x19
100a64de0:     	bl	0x102592cc4 <dyld_stub_binder+0x102592cc4>
100a64de4:     	cmn	w0, #0x1
100a64de8:     	b.eq	0x100a64e14 <_impl_backend$services$director_camera_route_service$$$function__3_publish+0xa48>
100a64dec:     	adrp	x9, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100a64df0:     	ldr	x9, [x9, #0x380]
100a64df4:     	cmp	w0, #0x0
100a64df8:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100a64dfc:     	ldr	x8, [x8, #0x3a0]
100a64e00:     	csel	x0, x9, x8, eq
100a64e04:     	bl	0x100a66378 <_CHECK_IF_TRUE>
100a64e08:     	cbz	w0, 0x100a65548 <_impl_backend$services$director_camera_route_service$$$function__3_publish+0x117c>
100a64e0c:     	cmn	w0, #0x1
100a64e10:     	b.ne	0x100a65584 <_impl_backend$services$director_camera_route_service$$$function__3_publish+0x11b8>
100a64e14:     	mov	x22, #0x0               ; =0
100a64e18:     	mov	x26, #0x0               ; =0
100a64e1c:     	mov	x20, #0x0               ; =0
100a64e20:     	mov	x28, #0x0               ; =0
100a64e24:     	ldr	q0, [x23, #0x60]
100a64e28:     	stur	q0, [x29, #-0xc0]
100a64e2c:     	ldr	x8, [x23, #0x70]
100a64e30:     	stur	x8, [x29, #-0xb0]
100a64e34:     	stp	xzr, xzr, [x23, #0x68]
100a64e38:     	str	xzr, [x23, #0x60]
100a64e3c:     	mov	w1, #0x24               ; =36
100a64e40:     	b	0x100a64f04 <_impl_backend$services$director_camera_route_service$$$function__3_publish+0xb38>
100a64e44:     	adrp	x8, 0x102610000 <__MergedGlobals.103+0x340>
100a64e48:     	ldr	x2, [x8, #0x730]
100a64e4c:     	mov	w8, #0x23               ; =35
100a64e50:     	str	w8, [x25, #0x28]
100a64e54:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100a64e58:     	ldr	x8, [x8, #0x170]
100a64e5c:     	ldr	x1, [x8]
100a64e60:     	mov	x0, x23
100a64e64:     	bl	0x10256a528 <_CALL_FUNCTION_WITH_SINGLE_ARG>
100a64e68:     	stur	x0, [x29, #-0xc0]
100a64e6c:     	sub	x1, x29, #0xc0
100a64e70:     	mov	x0, x23
100a64e74:     	bl	0x102413e7c <_RAISE_EXCEPTION_WITH_TYPE>
100a64e78:     	mov	w1, #0x23               ; =35
100a64e7c:     	mov	x22, #0x0               ; =0
100a64e80:     	mov	x26, #0x0               ; =0
100a64e84:     	mov	x20, #0x0               ; =0
100a64e88:     	mov	x28, #0x0               ; =0
100a64e8c:     	b	0x100a64f04 <_impl_backend$services$director_camera_route_service$$$function__3_publish+0xb38>
100a64e90:     	mov	x22, #0x0               ; =0
100a64e94:     	mov	x26, #0x0               ; =0
100a64e98:     	mov	x28, #0x0               ; =0
100a64e9c:     	ldr	q0, [x23, #0x60]
100a64ea0:     	stur	q0, [x29, #-0xc0]
100a64ea4:     	ldr	x8, [x23, #0x70]
100a64ea8:     	stur	x8, [x29, #-0xb0]
100a64eac:     	stp	xzr, xzr, [x23, #0x68]
100a64eb0:     	str	xzr, [x23, #0x60]
100a64eb4:     	b	0x100a64f00 <_impl_backend$services$director_camera_route_service$$$function__3_publish+0xb34>
100a64eb8:     	ldr	q0, [x23, #0x60]
100a64ebc:     	stur	q0, [x29, #-0xc0]
100a64ec0:     	ldr	x8, [x23, #0x70]
100a64ec4:     	stur	x8, [x29, #-0xb0]
100a64ec8:     	stp	xzr, xzr, [x23, #0x68]
100a64ecc:     	str	xzr, [x23, #0x60]
100a64ed0:     	ldr	x8, [x20]
100a64ed4:     	subs	x8, x8, #0x1
100a64ed8:     	str	x8, [x20]
100a64edc:     	b.ne	0x100a64ef0 <_impl_backend$services$director_camera_route_service$$$function__3_publish+0xb24>
100a64ee0:     	ldr	x8, [x20, #0x8]
100a64ee4:     	ldr	x8, [x8, #0x30]
100a64ee8:     	mov	x0, x20
100a64eec:     	blr	x8
100a64ef0:     	mov	x22, #0x0               ; =0
100a64ef4:     	mov	x26, #0x0               ; =0
100a64ef8:     	mov	x20, #0x0               ; =0
100a64efc:     	mov	x28, #0x0               ; =0
100a64f00:     	mov	w1, #0x22               ; =34
100a64f04:     	ldur	q0, [x29, #-0xc0]
100a64f08:     	str	q0, [sp, #0x100]
100a64f0c:     	ldur	x8, [x29, #-0xb0]
100a64f10:     	str	x8, [sp, #0x110]
100a64f14:     	stp	xzr, xzr, [x29, #-0xb8]
100a64f18:     	stur	xzr, [x29, #-0xc0]
100a64f1c:     	ldr	x24, [x23, #0x140]
100a64f20:     	cbz	x24, 0x100a64f30 <_impl_backend$services$director_camera_route_service$$$function__3_publish+0xb64>
100a64f24:     	ldr	x8, [x24]
100a64f28:     	add	x8, x8, #0x1
100a64f2c:     	str	x8, [x24]
100a64f30:     	ldr	x21, [sp, #0x110]
100a64f34:     	mov	x0, x25
100a64f38:     	bl	0x102443930 <_MAKE_TRACEBACK>
100a64f3c:     	cbz	x21, 0x100a64f50 <_impl_backend$services$director_camera_route_service$$$function__3_publish+0xb84>
100a64f40:     	str	x21, [x0, #0x10]
100a64f44:     	ldr	x8, [x21]
100a64f48:     	add	x8, x8, #0x1
100a64f4c:     	str	x8, [x21]
100a64f50:     	ldr	x8, [sp, #0x110]
100a64f54:     	cbz	x8, 0x100a64f80 <_impl_backend$services$director_camera_route_service$$$function__3_publish+0xbb4>
100a64f58:     	ldr	x9, [x8]
100a64f5c:     	subs	x9, x9, #0x1
100a64f60:     	str	x9, [x8]
100a64f64:     	b.ne	0x100a64f80 <_impl_backend$services$director_camera_route_service$$$function__3_publish+0xbb4>
100a64f68:     	ldr	x9, [x8, #0x8]
100a64f6c:     	ldr	x9, [x9, #0x30]
100a64f70:     	mov	x21, x0
100a64f74:     	mov	x0, x8
100a64f78:     	blr	x9
100a64f7c:     	mov	x0, x21
100a64f80:     	str	x0, [sp, #0x110]
100a64f84:     	add	x1, sp, #0x100
100a64f88:     	mov	x0, x23
100a64f8c:     	bl	0x100a66f9c <_PUBLISH_CURRENT_EXCEPTION>
100a64f90:     	ldr	x8, [x23, #0x140]
100a64f94:     	ldr	x1, [x8, #0x8]
100a64f98:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100a64f9c:     	ldr	x8, [x8, #0xc0]
100a64fa0:     	ldr	x2, [x8]
100a64fa4:     	mov	x0, x23
100a64fa8:     	bl	0x100a670dc <_EXCEPTION_MATCH_BOOL>
100a64fac:     	str	w0, [sp, #0x60]
100a64fb0:     	cbz	w0, 0x100a6504c <_impl_backend$services$director_camera_route_service$$$function__3_publish+0xc80>
100a64fb4:     	ldr	x8, [x23, #0x140]
100a64fb8:     	ldr	x9, [x8, #0x8]
100a64fbc:     	ldr	x10, [x8, #0x28]
100a64fc0:     	adrp	x21, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100a64fc4:     	ldr	x21, [x21, #0x388]
100a64fc8:     	cmp	x10, #0x0
100a64fcc:     	csel	x10, x21, x10, eq
100a64fd0:     	mov	w11, #0x20              ; =32
100a64fd4:     	str	w11, [x25, #0x28]
100a64fd8:     	stp	x9, x8, [x29, #-0xa0]
100a64fdc:     	stur	x10, [x29, #-0x90]
100a64fe0:     	sub	x2, x29, #0xa0
100a64fe4:     	mov	x0, x23
100a64fe8:     	ldr	x1, [sp, #0x70]
100a64fec:     	bl	0x10256b2c0 <_CALL_FUNCTION_WITH_ARGS3>
100a64ff0:     	cbz	x0, 0x100a65074 <_impl_backend$services$director_camera_route_service$$$function__3_publish+0xca8>
100a64ff4:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100a64ff8:     	ldr	x8, [x8, #0x3a0]
100a64ffc:     	cmp	x0, x8
100a65000:     	ldr	x11, [sp, #0x80]
100a65004:     	b.eq	0x100a6509c <_impl_backend$services$director_camera_route_service$$$function__3_publish+0xcd0>
100a65008:     	mov	w27, #0x0               ; =0
100a6500c:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100a65010:     	ldr	x8, [x8, #0x380]
100a65014:     	cmp	x0, x8
100a65018:     	b.eq	0x100a650c4 <_impl_backend$services$director_camera_route_service$$$function__3_publish+0xcf8>
100a6501c:     	cmp	x0, x21
100a65020:     	ldr	x21, [sp, #0x68]
100a65024:     	b.eq	0x100a65108 <_impl_backend$services$director_camera_route_service$$$function__3_publish+0xd3c>
100a65028:     	ldr	x8, [x0, #0x8]
100a6502c:     	ldr	x9, [x8, #0x60]
100a65030:     	cbz	x9, 0x100a650a8 <_impl_backend$services$director_camera_route_service$$$function__3_publish+0xcdc>
100a65034:     	ldr	x9, [x9, #0x48]
100a65038:     	cbz	x9, 0x100a650a8 <_impl_backend$services$director_camera_route_service$$$function__3_publish+0xcdc>
100a6503c:     	str	x0, [sp, #0x58]
100a65040:     	blr	x9
100a65044:     	sxtw	x0, w0
100a65048:     	b	0x100a650e4 <_impl_backend$services$director_camera_route_service$$$function__3_publish+0xd18>
100a6504c:     	sub	x1, x29, #0xc0
100a65050:     	mov	x0, x23
100a65054:     	bl	0x10241475c <_RERAISE_EXCEPTION>
100a65058:     	tbz	w0, #0x0, 0x100a65a68 <_impl_backend$services$director_camera_route_service$$$function__3_publish+0x169c>
100a6505c:     	mov	w27, #0x0               ; =0
100a65060:     	ldr	x21, [sp, #0x68]
100a65064:     	ldr	x11, [sp, #0x80]
100a65068:     	ldur	x8, [x29, #-0xb0]
100a6506c:     	cbnz	x8, 0x100a65174 <_impl_backend$services$director_camera_route_service$$$function__3_publish+0xda8>
100a65070:     	b	0x100a65188 <_impl_backend$services$director_camera_route_service$$$function__3_publish+0xdbc>
100a65074:     	ldr	q0, [x23, #0x60]
100a65078:     	stur	q0, [x29, #-0xc0]
100a6507c:     	ldr	x8, [x23, #0x70]
100a65080:     	stur	x8, [x29, #-0xb0]
100a65084:     	stp	xzr, xzr, [x23, #0x68]
100a65088:     	str	xzr, [x23, #0x60]
100a6508c:     	mov	w27, #0x20              ; =32
100a65090:     	ldr	x21, [sp, #0x68]
100a65094:     	ldr	x11, [sp, #0x80]
100a65098:     	b	0x100a65188 <_impl_backend$services$director_camera_route_service$$$function__3_publish+0xdbc>
100a6509c:     	mov	w27, #0x1               ; =1
100a650a0:     	ldr	x21, [sp, #0x68]
100a650a4:     	b	0x100a65108 <_impl_backend$services$director_camera_route_service$$$function__3_publish+0xd3c>
100a650a8:     	ldr	x9, [x8, #0x70]
100a650ac:     	cbz	x9, 0x100a650cc <_impl_backend$services$director_camera_route_service$$$function__3_publish+0xd00>
100a650b0:     	ldr	x9, [x9]
100a650b4:     	cbz	x9, 0x100a650cc <_impl_backend$services$director_camera_route_service$$$function__3_publish+0xd00>
100a650b8:     	str	x0, [sp, #0x58]
100a650bc:     	blr	x9
100a650c0:     	b	0x100a650e4 <_impl_backend$services$director_camera_route_service$$$function__3_publish+0xd18>
100a650c4:     	ldr	x21, [sp, #0x68]
100a650c8:     	b	0x100a65108 <_impl_backend$services$director_camera_route_service$$$function__3_publish+0xd3c>
100a650cc:     	ldr	x8, [x8, #0x68]
100a650d0:     	cbz	x8, 0x100a65104 <_impl_backend$services$director_camera_route_service$$$function__3_publish+0xd38>
100a650d4:     	ldr	x8, [x8]
100a650d8:     	cbz	x8, 0x100a65104 <_impl_backend$services$director_camera_route_service$$$function__3_publish+0xd38>
100a650dc:     	str	x0, [sp, #0x58]
100a650e0:     	blr	x8
100a650e4:     	cmp	x0, #0x0
100a650e8:     	ldr	x11, [sp, #0x80]
100a650ec:     	b.le	0x100a650f8 <_impl_backend$services$director_camera_route_service$$$function__3_publish+0xd2c>
100a650f0:     	mov	w27, #0x1               ; =1
100a650f4:     	b	0x100a650fc <_impl_backend$services$director_camera_route_service$$$function__3_publish+0xd30>
100a650f8:     	csetm	w27, ne
100a650fc:     	ldr	x0, [sp, #0x58]
100a65100:     	b	0x100a65108 <_impl_backend$services$director_camera_route_service$$$function__3_publish+0xd3c>
100a65104:     	mov	w27, #0x1               ; =1
100a65108:     	ldr	x8, [x0]
100a6510c:     	subs	x8, x8, #0x1
100a65110:     	str	x8, [x0]
100a65114:     	b.ne	0x100a65128 <_impl_backend$services$director_camera_route_service$$$function__3_publish+0xd5c>
100a65118:     	ldr	x8, [x0, #0x8]
100a6511c:     	ldr	x8, [x8, #0x30]
100a65120:     	blr	x8
100a65124:     	ldr	x11, [sp, #0x80]
100a65128:     	cbz	w27, 0x100a65154 <_impl_backend$services$director_camera_route_service$$$function__3_publish+0xd88>
100a6512c:     	cmn	w27, #0x1
100a65130:     	b.ne	0x100a65250 <_impl_backend$services$director_camera_route_service$$$function__3_publish+0xe84>
100a65134:     	ldr	q0, [x23, #0x60]
100a65138:     	stur	q0, [x29, #-0xc0]
100a6513c:     	ldr	x8, [x23, #0x70]
100a65140:     	stur	x8, [x29, #-0xb0]
100a65144:     	stp	xzr, xzr, [x23, #0x68]
100a65148:     	str	xzr, [x23, #0x60]
100a6514c:     	mov	w27, #0x20              ; =32
100a65150:     	b	0x100a65188 <_impl_backend$services$director_camera_route_service$$$function__3_publish+0xdbc>
100a65154:     	sub	x1, x29, #0xc0
100a65158:     	mov	x0, x23
100a6515c:     	bl	0x10241475c <_RERAISE_EXCEPTION>
100a65160:     	tbz	w0, #0x0, 0x100a65c28 <_impl_backend$services$director_camera_route_service$$$function__3_publish+0x185c>
100a65164:     	mov	w27, #0x0               ; =0
100a65168:     	ldr	x11, [sp, #0x80]
100a6516c:     	ldur	x8, [x29, #-0xb0]
100a65170:     	cbz	x8, 0x100a65188 <_impl_backend$services$director_camera_route_service$$$function__3_publish+0xdbc>
100a65174:     	ldr	x9, [x8, #0x18]
100a65178:     	cmp	x9, x25
100a6517c:     	b.ne	0x100a65188 <_impl_backend$services$director_camera_route_service$$$function__3_publish+0xdbc>
100a65180:     	ldr	w8, [x8, #0x24]
100a65184:     	str	w8, [x25, #0x28]
100a65188:     	ldur	q0, [x29, #-0xc0]
100a6518c:     	stur	q0, [x29, #-0xa0]
100a65190:     	ldur	x8, [x29, #-0xb0]
100a65194:     	stur	x8, [x29, #-0x90]
100a65198:     	stp	xzr, xzr, [x29, #-0xb8]
100a6519c:     	stur	xzr, [x29, #-0xc0]
100a651a0:     	ldr	x0, [x23, #0x140]
100a651a4:     	str	x24, [x23, #0x140]
100a651a8:     	cbz	x0, 0x100a651cc <_impl_backend$services$director_camera_route_service$$$function__3_publish+0xe00>
100a651ac:     	ldr	x8, [x0]
100a651b0:     	subs	x8, x8, #0x1
100a651b4:     	str	x8, [x0]
100a651b8:     	b.ne	0x100a651cc <_impl_backend$services$director_camera_route_service$$$function__3_publish+0xe00>
100a651bc:     	ldr	x8, [x0, #0x8]
100a651c0:     	ldr	x8, [x8, #0x30]
100a651c4:     	blr	x8
100a651c8:     	ldr	x11, [sp, #0x80]
100a651cc:     	ldur	q0, [x29, #-0xa0]
100a651d0:     	str	q0, [sp, #0xe0]
100a651d4:     	ldur	x8, [x29, #-0x90]
100a651d8:     	str	x8, [sp, #0xf0]
100a651dc:     	stp	xzr, xzr, [x29, #-0xb8]
100a651e0:     	stur	xzr, [x29, #-0xc0]
100a651e4:     	ldr	x24, [sp, #0x78]
100a651e8:     	ldr	w8, [sp, #0x60]
100a651ec:     	cbz	w8, 0x100a65208 <_impl_backend$services$director_camera_route_service$$$function__3_publish+0xe3c>
100a651f0:     	ldur	q0, [x29, #-0xa0]
100a651f4:     	stur	q0, [x29, #-0xc0]
100a651f8:     	ldur	x8, [x29, #-0x90]
100a651fc:     	stur	x8, [x29, #-0xb0]
100a65200:     	ldr	x0, [sp, #0x70]
100a65204:     	b	0x100a646c4 <_impl_backend$services$director_camera_route_service$$$function__3_publish+0x2f8>
100a65208:     	mov	w8, #0x20               ; =32
100a6520c:     	str	w8, [x25, #0x28]
100a65210:     	adrp	x8, 0x102610000 <__MergedGlobals.103+0x340>
100a65214:     	ldr	x2, [x8, #0x7a0]
100a65218:     	mov	x0, x23
100a6521c:     	ldr	x1, [sp, #0x70]
100a65220:     	bl	0x102570d5c <_CALL_FUNCTION_WITH_POS_ARGS3>
100a65224:     	cbz	x0, 0x100a65284 <_impl_backend$services$director_camera_route_service$$$function__3_publish+0xeb8>
100a65228:     	ldr	x8, [x0]
100a6522c:     	subs	x8, x8, #0x1
100a65230:     	str	x8, [x0]
100a65234:     	ldr	x11, [sp, #0x80]
100a65238:     	b.ne	0x100a651f0 <_impl_backend$services$director_camera_route_service$$$function__3_publish+0xe24>
100a6523c:     	ldr	x8, [x0, #0x8]
100a65240:     	ldr	x8, [x8, #0x30]
100a65244:     	blr	x8
100a65248:     	ldr	x11, [sp, #0x80]
100a6524c:     	b	0x100a651f0 <_impl_backend$services$director_camera_route_service$$$function__3_publish+0xe24>
100a65250:     	ldr	x0, [x23, #0x140]
100a65254:     	str	x24, [x23, #0x140]
100a65258:     	cbz	x0, 0x100a652b4 <_impl_backend$services$director_camera_route_service$$$function__3_publish+0xee8>
100a6525c:     	ldr	x8, [x0]
100a65260:     	subs	x8, x8, #0x1
100a65264:     	str	x8, [x0]
100a65268:     	ldr	x21, [sp, #0x78]
100a6526c:     	ldp	x25, x24, [sp, #0x88]
100a65270:     	b.ne	0x100a652bc <_impl_backend$services$director_camera_route_service$$$function__3_publish+0xef0>
100a65274:     	ldr	x8, [x0, #0x8]
100a65278:     	ldr	x8, [x8, #0x30]
100a6527c:     	blr	x8
100a65280:     	b	0x100a652bc <_impl_backend$services$director_camera_route_service$$$function__3_publish+0xef0>
100a65284:     	ldr	q0, [x23, #0x60]
100a65288:     	stur	q0, [x29, #-0xc0]
100a6528c:     	ldr	x8, [x23, #0x70]
100a65290:     	stur	x8, [x29, #-0xb0]
100a65294:     	stp	xzr, xzr, [x23, #0x68]
100a65298:     	str	xzr, [x23, #0x60]
100a6529c:     	add	x0, sp, #0xe0
100a652a0:     	bl	0x100a67210 <_RELEASE_ERROR_OCCURRED_STATE>
100a652a4:     	mov	w27, #0x20              ; =32
100a652a8:     	ldr	x11, [sp, #0x80]
100a652ac:     	ldr	x0, [sp, #0x70]
100a652b0:     	b	0x100a646c4 <_impl_backend$services$director_camera_route_service$$$function__3_publish+0x2f8>
100a652b4:     	ldr	x21, [sp, #0x78]
100a652b8:     	ldp	x25, x24, [sp, #0x88]
100a652bc:     	ldr	x0, [x23, #0x38]
100a652c0:     	bl	0x100a63b30 <_popFrameStack>
100a652c4:     	ldr	x0, [sp, #0x80]
100a652c8:     	ldr	x8, [x0]
100a652cc:     	subs	x8, x8, #0x1
100a652d0:     	str	x8, [x0]
100a652d4:     	b.eq	0x100a65444 <_impl_backend$services$director_camera_route_service$$$function__3_publish+0x1078>
100a652d8:     	ldr	x0, [sp, #0x68]
100a652dc:     	ldr	x8, [x0]
100a652e0:     	subs	x8, x8, #0x1
100a652e4:     	str	x8, [x0]
100a652e8:     	b.eq	0x100a65464 <_impl_backend$services$director_camera_route_service$$$function__3_publish+0x1098>
100a652ec:     	ldr	x0, [sp, #0x70]
100a652f0:     	ldr	x8, [x0]
100a652f4:     	subs	x8, x8, #0x1
100a652f8:     	str	x8, [x0]
100a652fc:     	b.eq	0x100a65484 <_impl_backend$services$director_camera_route_service$$$function__3_publish+0x10b8>
100a65300:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100a65304:     	ldr	x8, [x8, #0x388]
100a65308:     	ldr	x9, [x8]
100a6530c:     	add	x9, x9, #0x1
100a65310:     	str	x9, [x8]
100a65314:     	ldr	x0, [sp, #0x98]
100a65318:     	cbz	x0, 0x100a65338 <_impl_backend$services$director_camera_route_service$$$function__3_publish+0xf6c>
100a6531c:     	ldr	x8, [x0]
100a65320:     	subs	x8, x8, #0x1
100a65324:     	str	x8, [x0]
100a65328:     	b.ne	0x100a65338 <_impl_backend$services$director_camera_route_service$$$function__3_publish+0xf6c>
100a6532c:     	ldr	x8, [x0, #0x8]
100a65330:     	ldr	x8, [x8, #0x30]
100a65334:     	blr	x8
100a65338:     	cbz	x28, 0x100a6535c <_impl_backend$services$director_camera_route_service$$$function__3_publish+0xf90>
100a6533c:     	ldr	x8, [x28]
100a65340:     	subs	x8, x8, #0x1
100a65344:     	str	x8, [x28]
100a65348:     	b.ne	0x100a6535c <_impl_backend$services$director_camera_route_service$$$function__3_publish+0xf90>
100a6534c:     	ldr	x8, [x28, #0x8]
100a65350:     	ldr	x8, [x8, #0x30]
100a65354:     	mov	x0, x28
100a65358:     	blr	x8
100a6535c:     	cbz	x20, 0x100a65380 <_impl_backend$services$director_camera_route_service$$$function__3_publish+0xfb4>
100a65360:     	ldr	x8, [x20]
100a65364:     	subs	x8, x8, #0x1
100a65368:     	str	x8, [x20]
100a6536c:     	b.ne	0x100a65380 <_impl_backend$services$director_camera_route_service$$$function__3_publish+0xfb4>
100a65370:     	ldr	x8, [x20, #0x8]
100a65374:     	ldr	x8, [x8, #0x30]
100a65378:     	mov	x0, x20
100a6537c:     	blr	x8
100a65380:     	ldr	x8, [x25]
100a65384:     	subs	x8, x8, #0x1
100a65388:     	str	x8, [x25]
100a6538c:     	b.ne	0x100a653a0 <_impl_backend$services$director_camera_route_service$$$function__3_publish+0xfd4>
100a65390:     	ldr	x8, [x25, #0x8]
100a65394:     	ldr	x8, [x8, #0x30]
100a65398:     	mov	x0, x25
100a6539c:     	blr	x8
100a653a0:     	cbz	x26, 0x100a653c4 <_impl_backend$services$director_camera_route_service$$$function__3_publish+0xff8>
100a653a4:     	ldr	x8, [x26]
100a653a8:     	subs	x8, x8, #0x1
100a653ac:     	str	x8, [x26]
100a653b0:     	b.ne	0x100a653c4 <_impl_backend$services$director_camera_route_service$$$function__3_publish+0xff8>
100a653b4:     	ldr	x8, [x26, #0x8]
100a653b8:     	ldr	x8, [x8, #0x30]
100a653bc:     	mov	x0, x26
100a653c0:     	blr	x8
100a653c4:     	cbz	x22, 0x100a653e8 <_impl_backend$services$director_camera_route_service$$$function__3_publish+0x101c>
100a653c8:     	ldr	x8, [x22]
100a653cc:     	subs	x8, x8, #0x1
100a653d0:     	str	x8, [x22]
100a653d4:     	b.ne	0x100a653e8 <_impl_backend$services$director_camera_route_service$$$function__3_publish+0x101c>
100a653d8:     	ldr	x8, [x22, #0x8]
100a653dc:     	ldr	x8, [x8, #0x30]
100a653e0:     	mov	x0, x22
100a653e4:     	blr	x8
100a653e8:     	ldr	x8, [x24]
100a653ec:     	subs	x8, x8, #0x1
100a653f0:     	str	x8, [x24]
100a653f4:     	b.ne	0x100a65408 <_impl_backend$services$director_camera_route_service$$$function__3_publish+0x103c>
100a653f8:     	ldr	x8, [x24, #0x8]
100a653fc:     	ldr	x8, [x8, #0x30]
100a65400:     	mov	x0, x24
100a65404:     	blr	x8
100a65408:     	ldr	x8, [x21]
100a6540c:     	subs	x8, x8, #0x1
100a65410:     	str	x8, [x21]
100a65414:     	b.ne	0x100a65428 <_impl_backend$services$director_camera_route_service$$$function__3_publish+0x105c>
100a65418:     	ldr	x8, [x21, #0x8]
100a6541c:     	ldr	x8, [x8, #0x30]
100a65420:     	mov	x0, x21
100a65424:     	blr	x8
100a65428:     	ldr	x8, [x19]
100a6542c:     	adrp	x0, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100a65430:     	ldr	x0, [x0, #0x388]
100a65434:     	subs	x8, x8, #0x1
100a65438:     	str	x8, [x19]
100a6543c:     	b.ne	0x100a64a3c <_impl_backend$services$director_camera_route_service$$$function__3_publish+0x670>
100a65440:     	b	0x100a64a24 <_impl_backend$services$director_camera_route_service$$$function__3_publish+0x658>
100a65444:     	ldr	x8, [x0, #0x8]
100a65448:     	ldr	x8, [x8, #0x30]
100a6544c:     	blr	x8
100a65450:     	ldr	x0, [sp, #0x68]
100a65454:     	ldr	x8, [x0]
100a65458:     	subs	x8, x8, #0x1
100a6545c:     	str	x8, [x0]
100a65460:     	b.ne	0x100a652ec <_impl_backend$services$director_camera_route_service$$$function__3_publish+0xf20>
100a65464:     	ldr	x8, [x0, #0x8]
100a65468:     	ldr	x8, [x8, #0x30]
100a6546c:     	blr	x8
100a65470:     	ldr	x0, [sp, #0x70]
100a65474:     	ldr	x8, [x0]
100a65478:     	subs	x8, x8, #0x1
100a6547c:     	str	x8, [x0]
100a65480:     	b.ne	0x100a65300 <_impl_backend$services$director_camera_route_service$$$function__3_publish+0xf34>
100a65484:     	ldr	x8, [x0, #0x8]
100a65488:     	ldr	x8, [x8, #0x30]
100a6548c:     	blr	x8
100a65490:     	b	0x100a65300 <_impl_backend$services$director_camera_route_service$$$function__3_publish+0xf34>
100a65494:     	ldr	q0, [x23, #0x60]
100a65498:     	stur	q0, [x29, #-0xc0]
100a6549c:     	ldr	x8, [x23, #0x70]
100a654a0:     	stur	x8, [x29, #-0xb0]
100a654a4:     	stp	xzr, xzr, [x23, #0x68]
100a654a8:     	str	xzr, [x23, #0x60]
100a654ac:     	ldr	x8, [x20]
100a654b0:     	subs	x8, x8, #0x1
100a654b4:     	str	x8, [x20]
100a654b8:     	b.ne	0x100a654cc <_impl_backend$services$director_camera_route_service$$$function__3_publish+0x1100>
100a654bc:     	ldr	x8, [x20, #0x8]
100a654c0:     	ldr	x8, [x8, #0x30]
100a654c4:     	mov	x0, x20
100a654c8:     	blr	x8
100a654cc:     	ldr	x8, [x22]
100a654d0:     	subs	x8, x8, #0x1
100a654d4:     	str	x8, [x22]
100a654d8:     	b.ne	0x100a64ef0 <_impl_backend$services$director_camera_route_service$$$function__3_publish+0xb24>
100a654dc:     	ldr	x8, [x22, #0x8]
100a654e0:     	ldr	x8, [x8, #0x30]
100a654e4:     	mov	x0, x22
100a654e8:     	b	0x100a64eec <_impl_backend$services$director_camera_route_service$$$function__3_publish+0xb20>
100a654ec:     	ldr	x8, [x20, #0x8]
100a654f0:     	ldr	x8, [x8, #0x30]
100a654f4:     	mov	x0, x20
100a654f8:     	blr	x8
100a654fc:     	ldr	x8, [x22]
100a65500:     	subs	x8, x8, #0x1
100a65504:     	str	x8, [x22]
100a65508:     	b.ne	0x100a64d88 <_impl_backend$services$director_camera_route_service$$$function__3_publish+0x9bc>
100a6550c:     	ldr	x8, [x22, #0x8]
100a65510:     	ldr	x8, [x8, #0x30]
100a65514:     	mov	x0, x22
100a65518:     	blr	x8
100a6551c:     	ldr	x8, [x28]
100a65520:     	subs	x8, x8, #0x1
100a65524:     	str	x8, [x28]
100a65528:     	b.ne	0x100a64d98 <_impl_backend$services$director_camera_route_service$$$function__3_publish+0x9cc>
100a6552c:     	ldr	x8, [x28, #0x8]
100a65530:     	ldr	x8, [x8, #0x30]
100a65534:     	mov	x0, x28
100a65538:     	blr	x8
100a6553c:     	cbnz	x26, 0x100a64d9c <_impl_backend$services$director_camera_route_service$$$function__3_publish+0x9d0>
100a65540:     	mov	x22, #0x0               ; =0
100a65544:     	b	0x100a64cec <_impl_backend$services$director_camera_route_service$$$function__3_publish+0x920>
100a65548:     	adrp	x8, 0x102610000 <__MergedGlobals.103+0x340>
100a6554c:     	ldr	x2, [x8, #0x738]
100a65550:     	mov	w8, #0x25               ; =37
100a65554:     	str	w8, [x25, #0x28]
100a65558:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100a6555c:     	ldr	x8, [x8, #0x1e8]
100a65560:     	ldr	x1, [x8]
100a65564:     	mov	x0, x23
100a65568:     	bl	0x10256a528 <_CALL_FUNCTION_WITH_SINGLE_ARG>
100a6556c:     	stur	x0, [x29, #-0xc0]
100a65570:     	sub	x1, x29, #0xc0
100a65574:     	mov	x0, x23
100a65578:     	bl	0x102413e7c <_RAISE_EXCEPTION_WITH_TYPE>
100a6557c:     	mov	w1, #0x25               ; =37
100a65580:     	b	0x100a64e7c <_impl_backend$services$director_camera_route_service$$$function__3_publish+0xab0>
100a65584:     	mov	x0, x23
100a65588:     	bl	0x10240c230 <_MAKE_DICT_EMPTY>
100a6558c:     	str	x0, [sp, #0x60]
100a65590:     	adrp	x20, 0x102610000 <__MergedGlobals.103+0x340>
100a65594:     	add	x20, x20, #0x740
100a65598:     	ldr	x21, [x20]
100a6559c:     	mov	x0, x23
100a655a0:     	mov	w1, #0x2                ; =2
100a655a4:     	bl	0x102416350 <_MAKE_TUPLE_EMPTY>
100a655a8:     	mov	x24, x0
100a655ac:     	ldr	x8, [x21]
100a655b0:     	add	x8, x8, #0x1
100a655b4:     	str	x8, [x21]
100a655b8:     	str	x21, [x0, #0x18]
100a655bc:     	ldr	x20, [x20, #0x8]
100a655c0:     	mov	x0, x23
100a655c4:     	mov	w1, #0x2                ; =2
100a655c8:     	bl	0x102416350 <_MAKE_TUPLE_EMPTY>
100a655cc:     	mov	x22, x0
100a655d0:     	ldr	x8, [x20]
100a655d4:     	add	x8, x8, #0x1
100a655d8:     	str	x8, [x20]
100a655dc:     	str	x20, [x0, #0x18]
100a655e0:     	bl	0x100a668e8 <_module_var_accessor_backend$services$director_camera_route_service$math>
100a655e4:     	str	x23, [sp, #0x50]
100a655e8:     	cbz	x0, 0x100a6620c <_impl_backend$services$director_camera_route_service$$$function__3_publish+0x1e40>
100a655ec:     	mov	x1, x0
100a655f0:     	adrp	x8, 0x102610000 <__MergedGlobals.103+0x340>
100a655f4:     	ldr	x2, [x8, #0x758]
100a655f8:     	mov	x0, x23
100a655fc:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
100a65600:     	cbz	x0, 0x100a659f0 <_impl_backend$services$director_camera_route_service$$$function__3_publish+0x1624>
100a65604:     	mov	x26, x0
100a65608:     	adrp	x8, 0x102610000 <__MergedGlobals.103+0x340>
100a6560c:     	ldr	x1, [x8, #0x760]
100a65610:     	bl	0x102426d4c <_BINARY_OPERATION_MULT_OBJECT_OBJECT_LONG>
100a65614:     	mov	x20, x0
100a65618:     	ldr	x8, [x26]
100a6561c:     	subs	x8, x8, #0x1
100a65620:     	str	x8, [x26]
100a65624:     	b.ne	0x100a65638 <_impl_backend$services$director_camera_route_service$$$function__3_publish+0x126c>
100a65628:     	ldr	x8, [x26, #0x8]
100a6562c:     	ldr	x8, [x8, #0x30]
100a65630:     	mov	x0, x26
100a65634:     	blr	x8
100a65638:     	cbz	x20, 0x100a659f0 <_impl_backend$services$director_camera_route_service$$$function__3_publish+0x1624>
100a6563c:     	str	x20, [x22, #0x20]
100a65640:     	str	x22, [x24, #0x20]
100a65644:     	mov	x0, x24
100a65648:     	bl	0x100a66a0c <_MAKE_ITERATOR_INFALLIBLE>
100a6564c:     	mov	x21, x0
100a65650:     	ldr	x8, [x24]
100a65654:     	subs	x8, x8, #0x1
100a65658:     	str	x8, [x24]
100a6565c:     	b.ne	0x100a65670 <_impl_backend$services$director_camera_route_service$$$function__3_publish+0x12a4>
100a65660:     	ldr	x8, [x24, #0x8]
100a65664:     	ldr	x8, [x8, #0x30]
100a65668:     	mov	x0, x24
100a6566c:     	blr	x8
100a65670:     	mov	x22, #0x0               ; =0
100a65674:     	mov	x26, #0x0               ; =0
100a65678:     	mov	x20, #0x0               ; =0
100a6567c:     	ldr	x8, [x21, #0x8]
100a65680:     	ldr	x8, [x8, #0xe0]
100a65684:     	mov	x0, x21
100a65688:     	blr	x8
100a6568c:     	cbz	x0, 0x100a65a98 <_impl_backend$services$director_camera_route_service$$$function__3_publish+0x16cc>
100a65690:     	mov	x23, x0
100a65694:     	cbz	x22, 0x100a656b8 <_impl_backend$services$director_camera_route_service$$$function__3_publish+0x12ec>
100a65698:     	ldr	x8, [x22]
100a6569c:     	subs	x8, x8, #0x1
100a656a0:     	str	x8, [x22]
100a656a4:     	b.ne	0x100a656b8 <_impl_backend$services$director_camera_route_service$$$function__3_publish+0x12ec>
100a656a8:     	ldr	x8, [x22, #0x8]
100a656ac:     	ldr	x8, [x8, #0x30]
100a656b0:     	mov	x0, x22
100a656b4:     	blr	x8
100a656b8:     	mov	x0, x23
100a656bc:     	bl	0x1024b1794 <_MAKE_UNPACK_ITERATOR>
100a656c0:     	cbz	x0, 0x100a65e18 <_impl_backend$services$director_camera_route_service$$$function__3_publish+0x1a4c>
100a656c4:     	mov	x22, x0
100a656c8:     	sub	x1, x29, #0xc0
100a656cc:     	ldr	x0, [sp, #0x50]
100a656d0:     	mov	x2, x22
100a656d4:     	mov	w3, #0x0                ; =0
100a656d8:     	bl	0x100a66c08 <_UNPACK_NEXT>
100a656dc:     	mov	x24, x0
100a656e0:     	cbz	x0, 0x100a65e44 <_impl_backend$services$director_camera_route_service$$$function__3_publish+0x1a78>
100a656e4:     	sub	x1, x29, #0xc0
100a656e8:     	ldr	x0, [sp, #0x50]
100a656ec:     	mov	x2, x22
100a656f0:     	mov	w3, #0x1                ; =1
100a656f4:     	bl	0x100a66c08 <_UNPACK_NEXT>
100a656f8:     	mov	x28, x0
100a656fc:     	cbz	x0, 0x100a65e48 <_impl_backend$services$director_camera_route_service$$$function__3_publish+0x1a7c>
100a65700:     	sub	x1, x29, #0xc0
100a65704:     	ldr	x0, [sp, #0x50]
100a65708:     	mov	x2, x22
100a6570c:     	bl	0x100a66c70 <_UNPACK_ITERATOR_CHECK>
100a65710:     	tbz	w0, #0x0, 0x100a65e48 <_impl_backend$services$director_camera_route_service$$$function__3_publish+0x1a7c>
100a65714:     	ldr	x8, [x22]
100a65718:     	subs	x8, x8, #0x1
100a6571c:     	str	x8, [x22]
100a65720:     	b.ne	0x100a65734 <_impl_backend$services$director_camera_route_service$$$function__3_publish+0x1368>
100a65724:     	ldr	x8, [x22, #0x8]
100a65728:     	ldr	x8, [x8, #0x30]
100a6572c:     	mov	x0, x22
100a65730:     	blr	x8
100a65734:     	ldr	x8, [x24]
100a65738:     	add	x8, x8, #0x1
100a6573c:     	str	x8, [x24]
100a65740:     	cbz	x20, 0x100a65764 <_impl_backend$services$director_camera_route_service$$$function__3_publish+0x1398>
100a65744:     	ldr	x8, [x20]
100a65748:     	subs	x8, x8, #0x1
100a6574c:     	str	x8, [x20]
100a65750:     	b.ne	0x100a65764 <_impl_backend$services$director_camera_route_service$$$function__3_publish+0x1398>
100a65754:     	ldr	x8, [x20, #0x8]
100a65758:     	ldr	x8, [x8, #0x30]
100a6575c:     	mov	x0, x20
100a65760:     	blr	x8
100a65764:     	ldr	x8, [x24]
100a65768:     	subs	x8, x8, #0x1
100a6576c:     	str	x8, [x24]
100a65770:     	b.ne	0x100a65784 <_impl_backend$services$director_camera_route_service$$$function__3_publish+0x13b8>
100a65774:     	ldr	x8, [x24, #0x8]
100a65778:     	ldr	x8, [x8, #0x30]
100a6577c:     	mov	x0, x24
100a65780:     	blr	x8
100a65784:     	ldr	x8, [sp, #0x88]
100a65788:     	ldr	x0, [x8, #0x10]
100a6578c:     	str	x28, [x8, #0x10]
100a65790:     	ldr	x8, [x28]
100a65794:     	add	x8, x8, #0x1
100a65798:     	str	x8, [x28]
100a6579c:     	cbz	x0, 0x100a657bc <_impl_backend$services$director_camera_route_service$$$function__3_publish+0x13f0>
100a657a0:     	ldr	x8, [x0]
100a657a4:     	subs	x8, x8, #0x1
100a657a8:     	str	x8, [x0]
100a657ac:     	b.ne	0x100a657bc <_impl_backend$services$director_camera_route_service$$$function__3_publish+0x13f0>
100a657b0:     	ldr	x8, [x0, #0x8]
100a657b4:     	ldr	x8, [x8, #0x30]
100a657b8:     	blr	x8
100a657bc:     	ldr	x8, [x28]
100a657c0:     	subs	x8, x8, #0x1
100a657c4:     	str	x8, [x28]
100a657c8:     	b.ne	0x100a657dc <_impl_backend$services$director_camera_route_service$$$function__3_publish+0x1410>
100a657cc:     	ldr	x8, [x28, #0x8]
100a657d0:     	ldr	x8, [x8, #0x30]
100a657d4:     	mov	x0, x28
100a657d8:     	blr	x8
100a657dc:     	cbz	x19, 0x100a65ef8 <_impl_backend$services$director_camera_route_service$$$function__3_publish+0x1b2c>
100a657e0:     	ldr	x2, [x27, #0x160]
100a657e4:     	ldr	x0, [sp, #0x50]
100a657e8:     	mov	x1, x19
100a657ec:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
100a657f0:     	cbz	x0, 0x100a65df0 <_impl_backend$services$director_camera_route_service$$$function__3_publish+0x1a24>
100a657f4:     	mov	x20, x0
100a657f8:     	mov	w8, #0x28               ; =40
100a657fc:     	str	w8, [x25, #0x28]
100a65800:     	ldr	x0, [sp, #0x50]
100a65804:     	mov	x1, x20
100a65808:     	mov	x2, x24
100a6580c:     	bl	0x10256a528 <_CALL_FUNCTION_WITH_SINGLE_ARG>
100a65810:     	str	x0, [sp, #0x58]
100a65814:     	ldr	x8, [x20]
100a65818:     	subs	x8, x8, #0x1
100a6581c:     	str	x8, [x20]
100a65820:     	b.ne	0x100a65834 <_impl_backend$services$director_camera_route_service$$$function__3_publish+0x1468>
100a65824:     	ldr	x8, [x20, #0x8]
100a65828:     	ldr	x8, [x8, #0x30]
100a6582c:     	mov	x0, x20
100a65830:     	blr	x8
100a65834:     	ldr	x8, [sp, #0x58]
100a65838:     	cbz	x8, 0x100a65df0 <_impl_backend$services$director_camera_route_service$$$function__3_publish+0x1a24>
100a6583c:     	cbz	x26, 0x100a65860 <_impl_backend$services$director_camera_route_service$$$function__3_publish+0x1494>
100a65840:     	ldr	x8, [x26]
100a65844:     	subs	x8, x8, #0x1
100a65848:     	str	x8, [x26]
100a6584c:     	b.ne	0x100a65860 <_impl_backend$services$director_camera_route_service$$$function__3_publish+0x1494>
100a65850:     	ldr	x8, [x26, #0x8]
100a65854:     	ldr	x8, [x8, #0x30]
100a65858:     	mov	x0, x26
100a6585c:     	blr	x8
100a65860:     	ldr	x0, [sp, #0x58]
100a65864:     	adrp	x1, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100a65868:     	ldr	x1, [x1, #0x230]
100a6586c:     	bl	0x102592cc4 <dyld_stub_binder+0x102592cc4>
100a65870:     	cmn	w0, #0x1
100a65874:     	b.eq	0x100a65cc4 <_impl_backend$services$director_camera_route_service$$$function__3_publish+0x18f8>
100a65878:     	cmp	w0, #0x0
100a6587c:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100a65880:     	ldr	x8, [x8, #0x3a0]
100a65884:     	adrp	x9, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100a65888:     	ldr	x9, [x9, #0x380]
100a6588c:     	csel	x0, x9, x8, eq
100a65890:     	bl	0x100a66378 <_CHECK_IF_TRUE>
100a65894:     	cbz	w0, 0x100a65c3c <_impl_backend$services$director_camera_route_service$$$function__3_publish+0x1870>
100a65898:     	cmn	w0, #0x1
100a6589c:     	b.eq	0x100a65cc4 <_impl_backend$services$director_camera_route_service$$$function__3_publish+0x18f8>
100a658a0:     	ldp	x0, x1, [sp, #0x50]
100a658a4:     	bl	0x10256fa2c <_BUILTIN_LEN>
100a658a8:     	cbz	x0, 0x100a65cc4 <_impl_backend$services$director_camera_route_service$$$function__3_publish+0x18f8>
100a658ac:     	mov	x20, x0
100a658b0:     	mov	w1, #0x3                ; =3
100a658b4:     	bl	0x10243e9b4 <_RICH_COMPARE_NE_CBOOL_LONG_DIGIT>
100a658b8:     	mov	x22, x0
100a658bc:     	ldr	x8, [x20]
100a658c0:     	subs	x8, x8, #0x1
100a658c4:     	str	x8, [x20]
100a658c8:     	b.ne	0x100a658dc <_impl_backend$services$director_camera_route_service$$$function__3_publish+0x1510>
100a658cc:     	ldr	x8, [x20, #0x8]
100a658d0:     	ldr	x8, [x8, #0x30]
100a658d4:     	mov	x0, x20
100a658d8:     	blr	x8
100a658dc:     	tbnz	w22, #0x0, 0x100a65c3c <_impl_backend$services$director_camera_route_service$$$function__3_publish+0x1870>
100a658e0:     	ldr	x0, [sp, #0x58]
100a658e4:     	bl	0x1024b18bc <_MAKE_ITERATOR>
100a658e8:     	cbz	x0, 0x100a65cc4 <_impl_backend$services$director_camera_route_service$$$function__3_publish+0x18f8>
100a658ec:     	mov	x20, x0
100a658f0:     	bl	0x1024089e8 <_Nuitka_Cell_New0>
100a658f4:     	ldr	x9, [sp, #0x88]
100a658f8:     	stp	x0, x9, [x29, #-0x80]
100a658fc:     	ldr	x8, [x9]
100a65900:     	add	x8, x8, #0x1
100a65904:     	str	x8, [x9]
100a65908:     	sub	x0, x29, #0x80
100a6590c:     	bl	0x100a66ecc <_MAKE_GENERATOR_backend$services$director_camera_route_service$$$function__3_publish$$$genexpr__1_genexpr>
100a65910:     	mov	x22, x0
100a65914:     	ldr	x8, [x20]
100a65918:     	subs	x8, x8, #0x1
100a6591c:     	str	x8, [x20]
100a65920:     	b.ne	0x100a65934 <_impl_backend$services$director_camera_route_service$$$function__3_publish+0x1568>
100a65924:     	ldr	x8, [x20, #0x8]
100a65928:     	ldr	x8, [x8, #0x30]
100a6592c:     	mov	x0, x20
100a65930:     	blr	x8
100a65934:     	ldr	x0, [sp, #0x50]
100a65938:     	mov	x1, x22
100a6593c:     	bl	0x10256facc <_BUILTIN_ANY>
100a65940:     	mov	x20, x0
100a65944:     	ldr	x8, [x22]
100a65948:     	subs	x8, x8, #0x1
100a6594c:     	str	x8, [x22]
100a65950:     	b.ne	0x100a65964 <_impl_backend$services$director_camera_route_service$$$function__3_publish+0x1598>
100a65954:     	ldr	x8, [x22, #0x8]
100a65958:     	ldr	x8, [x8, #0x30]
100a6595c:     	mov	x0, x22
100a65960:     	blr	x8
100a65964:     	cbz	x20, 0x100a65cc4 <_impl_backend$services$director_camera_route_service$$$function__3_publish+0x18f8>
100a65968:     	mov	x0, x20
100a6596c:     	bl	0x100a66378 <_CHECK_IF_TRUE>
100a65970:     	mov	x22, x0
100a65974:     	ldr	x8, [x20]
100a65978:     	subs	x8, x8, #0x1
100a6597c:     	str	x8, [x20]
100a65980:     	b.ne	0x100a65994 <_impl_backend$services$director_camera_route_service$$$function__3_publish+0x15c8>
100a65984:     	ldr	x8, [x20, #0x8]
100a65988:     	ldr	x8, [x8, #0x30]
100a6598c:     	mov	x0, x20
100a65990:     	blr	x8
100a65994:     	cmp	w22, #0x1
100a65998:     	b.eq	0x100a65c3c <_impl_backend$services$director_camera_route_service$$$function__3_publish+0x1870>
100a6599c:     	ldr	x8, [sp, #0x60]
100a659a0:     	cbz	x8, 0x100a65fdc <_impl_backend$services$director_camera_route_service$$$function__3_publish+0x1c10>
100a659a4:     	ldp	x2, x0, [sp, #0x58]
100a659a8:     	mov	x1, x24
100a659ac:     	bl	0x102592904 <dyld_stub_binder+0x102592904>
100a659b0:     	cbnz	w0, 0x100a66038 <_impl_backend$services$director_camera_route_service$$$function__3_publish+0x1c6c>
100a659b4:     	ldr	x0, [sp, #0x50]
100a659b8:     	bl	0x100a66f00 <_CONSIDER_THREADING>
100a659bc:     	mov	x22, x23
100a659c0:     	ldr	x26, [sp, #0x58]
100a659c4:     	mov	x20, x24
100a659c8:     	tbnz	w0, #0x0, 0x100a6567c <_impl_backend$services$director_camera_route_service$$$function__3_publish+0x12b0>
100a659cc:     	ldr	x9, [sp, #0x50]
100a659d0:     	ldr	q0, [x9, #0x60]
100a659d4:     	stur	q0, [x29, #-0xc0]
100a659d8:     	ldr	x8, [x9, #0x70]
100a659dc:     	stur	x8, [x29, #-0xb0]
100a659e0:     	stp	xzr, xzr, [x9, #0x68]
100a659e4:     	str	xzr, [x9, #0x60]
100a659e8:     	mov	w27, #0x27              ; =39
100a659ec:     	b	0x100a65ce4 <_impl_backend$services$director_camera_route_service$$$function__3_publish+0x1918>
100a659f0:     	ldr	x9, [sp, #0x50]
100a659f4:     	ldr	q0, [x9, #0x60]
100a659f8:     	stur	q0, [x29, #-0xc0]
100a659fc:     	ldr	x8, [x9, #0x70]
100a65a00:     	stur	x8, [x29, #-0xb0]
100a65a04:     	stp	xzr, xzr, [x9, #0x68]
100a65a08:     	str	xzr, [x9, #0x60]
100a65a0c:     	ldr	x8, [x22]
100a65a10:     	subs	x8, x8, #0x1
100a65a14:     	str	x8, [x22]
100a65a18:     	b.ne	0x100a65a2c <_impl_backend$services$director_camera_route_service$$$function__3_publish+0x1660>
100a65a1c:     	ldr	x8, [x22, #0x8]
100a65a20:     	ldr	x8, [x8, #0x30]
100a65a24:     	mov	x0, x22
100a65a28:     	blr	x8
100a65a2c:     	ldr	x8, [x24]
100a65a30:     	subs	x8, x8, #0x1
100a65a34:     	str	x8, [x24]
100a65a38:     	b.ne	0x100a65a4c <_impl_backend$services$director_camera_route_service$$$function__3_publish+0x1680>
100a65a3c:     	ldr	x8, [x24, #0x8]
100a65a40:     	ldr	x8, [x8, #0x30]
100a65a44:     	mov	x0, x24
100a65a48:     	blr	x8
100a65a4c:     	mov	x22, #0x0               ; =0
100a65a50:     	mov	x26, #0x0               ; =0
100a65a54:     	mov	x20, #0x0               ; =0
100a65a58:     	mov	w1, #0x27               ; =39
100a65a5c:     	ldr	x28, [sp, #0x60]
100a65a60:     	ldr	x23, [sp, #0x50]
100a65a64:     	b	0x100a64f04 <_impl_backend$services$director_camera_route_service$$$function__3_publish+0xb38>
100a65a68:     	mov	w27, #0x20              ; =32
100a65a6c:     	ldr	x21, [sp, #0x68]
100a65a70:     	ldr	x11, [sp, #0x80]
100a65a74:     	ldur	x8, [x29, #-0xb0]
100a65a78:     	cbnz	x8, 0x100a65174 <_impl_backend$services$director_camera_route_service$$$function__3_publish+0xda8>
100a65a7c:     	b	0x100a65188 <_impl_backend$services$director_camera_route_service$$$function__3_publish+0xdbc>
100a65a80:     	adrp	x8, 0x102610000 <__MergedGlobals.103+0x340>
100a65a84:     	ldr	x2, [x8, #0x700]
100a65a88:     	sub	x1, x29, #0xc0
100a65a8c:     	mov	x0, x23
100a65a90:     	bl	0x10256ea78 <_RAISE_CURRENT_EXCEPTION_NAME_ERROR>
100a65a94:     	b	0x100a64ef0 <_impl_backend$services$director_camera_route_service$$$function__3_publish+0xb24>
100a65a98:     	ldr	x0, [sp, #0x50]
100a65a9c:     	bl	0x100a66af0 <_CHECK_AND_CLEAR_STOP_ITERATION_OCCURRED>
100a65aa0:     	tbz	w0, #0x0, 0x100a65c7c <_impl_backend$services$director_camera_route_service$$$function__3_publish+0x18b0>
100a65aa4:     	cbz	x22, 0x100a65ac8 <_impl_backend$services$director_camera_route_service$$$function__3_publish+0x16fc>
100a65aa8:     	ldr	x8, [x22]
100a65aac:     	subs	x8, x8, #0x1
100a65ab0:     	str	x8, [x22]
100a65ab4:     	b.ne	0x100a65ac8 <_impl_backend$services$director_camera_route_service$$$function__3_publish+0x16fc>
100a65ab8:     	ldr	x8, [x22, #0x8]
100a65abc:     	ldr	x8, [x8, #0x30]
100a65ac0:     	mov	x0, x22
100a65ac4:     	blr	x8
100a65ac8:     	ldr	x8, [x21]
100a65acc:     	subs	x8, x8, #0x1
100a65ad0:     	str	x8, [x21]
100a65ad4:     	b.ne	0x100a65ae8 <_impl_backend$services$director_camera_route_service$$$function__3_publish+0x171c>
100a65ad8:     	ldr	x8, [x21, #0x8]
100a65adc:     	ldr	x8, [x8, #0x30]
100a65ae0:     	mov	x0, x21
100a65ae4:     	blr	x8
100a65ae8:     	cbz	x19, 0x100a65d68 <_impl_backend$services$director_camera_route_service$$$function__3_publish+0x199c>
100a65aec:     	ldr	x2, [x27, #0x160]
100a65af0:     	ldr	x0, [sp, #0x50]
100a65af4:     	mov	x1, x19
100a65af8:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
100a65afc:     	cbz	x0, 0x100a65dc4 <_impl_backend$services$director_camera_route_service$$$function__3_publish+0x19f8>
100a65b00:     	mov	x27, x0
100a65b04:     	mov	w8, #0x2c               ; =44
100a65b08:     	str	w8, [x25, #0x28]
100a65b0c:     	adrp	x8, 0x102610000 <__MergedGlobals.103+0x340>
100a65b10:     	ldr	x2, [x8, #0x780]
100a65b14:     	ldr	x0, [sp, #0x50]
100a65b18:     	mov	x1, x27
100a65b1c:     	bl	0x10257083c <_CALL_FUNCTION_WITH_POS_ARGS1>
100a65b20:     	mov	x22, x0
100a65b24:     	ldr	x8, [x27]
100a65b28:     	subs	x8, x8, #0x1
100a65b2c:     	str	x8, [x27]
100a65b30:     	b.ne	0x100a65b44 <_impl_backend$services$director_camera_route_service$$$function__3_publish+0x1778>
100a65b34:     	ldr	x8, [x27, #0x8]
100a65b38:     	ldr	x8, [x8, #0x30]
100a65b3c:     	mov	x0, x27
100a65b40:     	blr	x8
100a65b44:     	cbz	x22, 0x100a65dc8 <_impl_backend$services$director_camera_route_service$$$function__3_publish+0x19fc>
100a65b48:     	mov	x0, x22
100a65b4c:     	bl	0x10240cddc <_BUILTIN_TYPE1>
100a65b50:     	mov	x27, x0
100a65b54:     	ldr	x8, [x0]
100a65b58:     	subs	x8, x8, #0x1
100a65b5c:     	str	x8, [x0]
100a65b60:     	b.ne	0x100a65b74 <_impl_backend$services$director_camera_route_service$$$function__3_publish+0x17a8>
100a65b64:     	ldr	x8, [x27, #0x8]
100a65b68:     	ldr	x8, [x8, #0x30]
100a65b6c:     	mov	x0, x27
100a65b70:     	blr	x8
100a65b74:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100a65b78:     	ldr	x8, [x8, #0x238]
100a65b7c:     	cmp	x27, x8
100a65b80:     	b.eq	0x100a65f58 <_impl_backend$services$director_camera_route_service$$$function__3_publish+0x1b8c>
100a65b84:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100a65b88:     	ldr	x8, [x8, #0x388]
100a65b8c:     	ldr	x9, [x8]
100a65b90:     	add	x9, x9, #0x1
100a65b94:     	str	x9, [x8]
100a65b98:     	mov	w8, #0x20               ; =32
100a65b9c:     	str	w8, [x25, #0x28]
100a65ba0:     	adrp	x8, 0x102610000 <__MergedGlobals.103+0x340>
100a65ba4:     	ldr	x2, [x8, #0x7a0]
100a65ba8:     	ldr	x0, [sp, #0x50]
100a65bac:     	ldr	x1, [sp, #0x70]
100a65bb0:     	bl	0x102570d5c <_CALL_FUNCTION_WITH_POS_ARGS3>
100a65bb4:     	cbz	x0, 0x100a661dc <_impl_backend$services$director_camera_route_service$$$function__3_publish+0x1e10>
100a65bb8:     	ldr	x8, [x0]
100a65bbc:     	subs	x8, x8, #0x1
100a65bc0:     	str	x8, [x0]
100a65bc4:     	b.eq	0x100a6605c <_impl_backend$services$director_camera_route_service$$$function__3_publish+0x1c90>
100a65bc8:     	ldr	x9, [sp, #0x80]
100a65bcc:     	ldr	x8, [x9]
100a65bd0:     	subs	x8, x8, #0x1
100a65bd4:     	str	x8, [x9]
100a65bd8:     	b.eq	0x100a6607c <_impl_backend$services$director_camera_route_service$$$function__3_publish+0x1cb0>
100a65bdc:     	ldr	x9, [sp, #0x68]
100a65be0:     	ldr	x8, [x9]
100a65be4:     	subs	x8, x8, #0x1
100a65be8:     	str	x8, [x9]
100a65bec:     	b.eq	0x100a660a0 <_impl_backend$services$director_camera_route_service$$$function__3_publish+0x1cd4>
100a65bf0:     	ldr	x9, [sp, #0x70]
100a65bf4:     	ldr	x8, [x9]
100a65bf8:     	subs	x8, x8, #0x1
100a65bfc:     	str	x8, [x9]
100a65c00:     	b.eq	0x100a660c4 <_impl_backend$services$director_camera_route_service$$$function__3_publish+0x1cf8>
100a65c04:     	ldr	x8, [sp, #0x50]
100a65c08:     	ldr	x0, [x8, #0x38]
100a65c0c:     	bl	0x100a63b30 <_popFrameStack>
100a65c10:     	ldr	x21, [sp, #0x78]
100a65c14:     	ldp	x25, x24, [sp, #0x88]
100a65c18:     	ldr	x28, [sp, #0x60]
100a65c1c:     	ldr	x0, [sp, #0x98]
100a65c20:     	cbnz	x0, 0x100a6531c <_impl_backend$services$director_camera_route_service$$$function__3_publish+0xf50>
100a65c24:     	b	0x100a65338 <_impl_backend$services$director_camera_route_service$$$function__3_publish+0xf6c>
100a65c28:     	mov	w27, #0x20              ; =32
100a65c2c:     	ldr	x11, [sp, #0x80]
100a65c30:     	ldur	x8, [x29, #-0xb0]
100a65c34:     	cbnz	x8, 0x100a65174 <_impl_backend$services$director_camera_route_service$$$function__3_publish+0xda8>
100a65c38:     	b	0x100a65188 <_impl_backend$services$director_camera_route_service$$$function__3_publish+0xdbc>
100a65c3c:     	adrp	x8, 0x102610000 <__MergedGlobals.103+0x340>
100a65c40:     	ldr	x2, [x8, #0x770]
100a65c44:     	mov	w8, #0x2a               ; =42
100a65c48:     	mov	w27, #0x2a              ; =42
100a65c4c:     	str	w8, [x25, #0x28]
100a65c50:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100a65c54:     	ldr	x8, [x8, #0x1e8]
100a65c58:     	ldr	x1, [x8]
100a65c5c:     	ldr	x20, [sp, #0x50]
100a65c60:     	mov	x0, x20
100a65c64:     	bl	0x10256a528 <_CALL_FUNCTION_WITH_SINGLE_ARG>
100a65c68:     	stur	x0, [x29, #-0xc0]
100a65c6c:     	sub	x1, x29, #0xc0
100a65c70:     	mov	x0, x20
100a65c74:     	bl	0x102413e7c <_RAISE_EXCEPTION_WITH_TYPE>
100a65c78:     	b	0x100a65ce4 <_impl_backend$services$director_camera_route_service$$$function__3_publish+0x1918>
100a65c7c:     	ldr	x9, [sp, #0x50]
100a65c80:     	ldr	q0, [x9, #0x60]
100a65c84:     	stur	q0, [x29, #-0xc0]
100a65c88:     	ldr	x8, [x9, #0x70]
100a65c8c:     	stp	xzr, xzr, [x9, #0x68]
100a65c90:     	str	xzr, [x9, #0x60]
100a65c94:     	stur	x8, [x29, #-0xf0]
100a65c98:     	ldur	q0, [x29, #-0xc0]
100a65c9c:     	stur	q0, [x29, #-0x100]
100a65ca0:     	stp	xzr, xzr, [x29, #-0xb8]
100a65ca4:     	stur	xzr, [x29, #-0xc0]
100a65ca8:     	mov	w27, #0x27              ; =39
100a65cac:     	mov	x23, x22
100a65cb0:     	cbnz	x22, 0x100a65d04 <_impl_backend$services$director_camera_route_service$$$function__3_publish+0x1938>
100a65cb4:     	b	0x100a65d24 <_impl_backend$services$director_camera_route_service$$$function__3_publish+0x1958>
100a65cb8:     	adrp	x8, 0x102610000 <__MergedGlobals.103+0x340>
100a65cbc:     	ldr	x2, [x8, #0x718]
100a65cc0:     	b	0x100a65a88 <_impl_backend$services$director_camera_route_service$$$function__3_publish+0x16bc>
100a65cc4:     	ldr	x9, [sp, #0x50]
100a65cc8:     	ldr	q0, [x9, #0x60]
100a65ccc:     	stur	q0, [x29, #-0xc0]
100a65cd0:     	ldr	x8, [x9, #0x70]
100a65cd4:     	stur	x8, [x29, #-0xb0]
100a65cd8:     	stp	xzr, xzr, [x9, #0x68]
100a65cdc:     	str	xzr, [x9, #0x60]
100a65ce0:     	mov	w27, #0x29              ; =41
100a65ce4:     	ldr	x26, [sp, #0x58]
100a65ce8:     	mov	x20, x24
100a65cec:     	ldur	q0, [x29, #-0xc0]
100a65cf0:     	stur	q0, [x29, #-0x100]
100a65cf4:     	ldur	x8, [x29, #-0xb0]
100a65cf8:     	stur	x8, [x29, #-0xf0]
100a65cfc:     	stp	xzr, xzr, [x29, #-0xb8]
100a65d00:     	stur	xzr, [x29, #-0xc0]
100a65d04:     	ldr	x8, [x23]
100a65d08:     	subs	x8, x8, #0x1
100a65d0c:     	str	x8, [x23]
100a65d10:     	b.ne	0x100a65d24 <_impl_backend$services$director_camera_route_service$$$function__3_publish+0x1958>
100a65d14:     	ldr	x8, [x23, #0x8]
100a65d18:     	ldr	x8, [x8, #0x30]
100a65d1c:     	mov	x0, x23
100a65d20:     	blr	x8
100a65d24:     	ldr	x8, [x21]
100a65d28:     	subs	x8, x8, #0x1
100a65d2c:     	str	x8, [x21]
100a65d30:     	b.ne	0x100a65d44 <_impl_backend$services$director_camera_route_service$$$function__3_publish+0x1978>
100a65d34:     	ldr	x8, [x21, #0x8]
100a65d38:     	ldr	x8, [x8, #0x30]
100a65d3c:     	mov	x0, x21
100a65d40:     	blr	x8
100a65d44:     	mov	x22, #0x0               ; =0
100a65d48:     	ldur	q0, [x29, #-0x100]
100a65d4c:     	stur	q0, [x29, #-0xc0]
100a65d50:     	ldur	x8, [x29, #-0xf0]
100a65d54:     	stur	x8, [x29, #-0xb0]
100a65d58:     	ldr	x28, [sp, #0x60]
100a65d5c:     	ldr	x23, [sp, #0x50]
100a65d60:     	mov	x1, x27
100a65d64:     	b	0x100a64f04 <_impl_backend$services$director_camera_route_service$$$function__3_publish+0xb38>
100a65d68:     	adrp	x8, 0x102610000 <__MergedGlobals.103+0x340>
100a65d6c:     	ldr	x2, [x8, #0x768]
100a65d70:     	sub	x1, x29, #0xc0
100a65d74:     	ldr	x0, [sp, #0x50]
100a65d78:     	bl	0x10240f32c <_FORMAT_UNBOUND_LOCAL_ERROR>
100a65d7c:     	ldur	x8, [x29, #-0xc0]
100a65d80:     	adrp	x9, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100a65d84:     	ldr	x9, [x9, #0x388]
100a65d88:     	cmp	x8, x9
100a65d8c:     	b.eq	0x100a65dac <_impl_backend$services$director_camera_route_service$$$function__3_publish+0x19e0>
100a65d90:     	cbz	x8, 0x100a65dac <_impl_backend$services$director_camera_route_service$$$function__3_publish+0x19e0>
100a65d94:     	sub	x8, x29, #0xc0
100a65d98:     	sub	x1, x29, #0xc0
100a65d9c:     	orr	x2, x8, #0x8
100a65da0:     	add	x3, x8, #0x10
100a65da4:     	ldr	x0, [sp, #0x50]
100a65da8:     	bl	0x10240f500 <_Nuitka_Err_NormalizeException>
100a65dac:     	ldur	x1, [x29, #-0xb8]
100a65db0:     	ldr	x23, [sp, #0x50]
100a65db4:     	ldr	x0, [x23, #0x140]
100a65db8:     	bl	0x100a66dfc <_CHAIN_EXCEPTION>
100a65dbc:     	mov	x22, #0x0               ; =0
100a65dc0:     	b	0x100a65de4 <_impl_backend$services$director_camera_route_service$$$function__3_publish+0x1a18>
100a65dc4:     	mov	x22, #0x0               ; =0
100a65dc8:     	ldr	x23, [sp, #0x50]
100a65dcc:     	ldr	q0, [x23, #0x60]
100a65dd0:     	stur	q0, [x29, #-0xc0]
100a65dd4:     	ldr	x8, [x23, #0x70]
100a65dd8:     	stur	x8, [x29, #-0xb0]
100a65ddc:     	stp	xzr, xzr, [x23, #0x68]
100a65de0:     	str	xzr, [x23, #0x60]
100a65de4:     	mov	w1, #0x2c               ; =44
100a65de8:     	ldr	x28, [sp, #0x60]
100a65dec:     	b	0x100a64f04 <_impl_backend$services$director_camera_route_service$$$function__3_publish+0xb38>
100a65df0:     	ldr	x9, [sp, #0x50]
100a65df4:     	ldr	q0, [x9, #0x60]
100a65df8:     	stur	q0, [x29, #-0xc0]
100a65dfc:     	ldr	x8, [x9, #0x70]
100a65e00:     	stur	x8, [x29, #-0xb0]
100a65e04:     	stp	xzr, xzr, [x9, #0x68]
100a65e08:     	str	xzr, [x9, #0x60]
100a65e0c:     	mov	w27, #0x28              ; =40
100a65e10:     	b	0x100a65ce8 <_impl_backend$services$director_camera_route_service$$$function__3_publish+0x191c>
100a65e14:     	bl	0x1025930f0 <dyld_stub_binder+0x1025930f0>
100a65e18:     	ldr	x9, [sp, #0x50]
100a65e1c:     	ldr	q0, [x9, #0x60]
100a65e20:     	stur	q0, [x29, #-0xc0]
100a65e24:     	ldr	x8, [x9, #0x70]
100a65e28:     	stur	x8, [x29, #-0xb0]
100a65e2c:     	stp	xzr, xzr, [x9, #0x68]
100a65e30:     	str	xzr, [x9, #0x60]
100a65e34:     	stur	x8, [x29, #-0xd0]
100a65e38:     	ldur	q0, [x29, #-0xc0]
100a65e3c:     	stur	q0, [x29, #-0xe0]
100a65e40:     	b	0x100a65ee0 <_impl_backend$services$director_camera_route_service$$$function__3_publish+0x1b14>
100a65e44:     	mov	x28, #0x0               ; =0
100a65e48:     	ldur	q0, [x29, #-0xc0]
100a65e4c:     	stur	q0, [x29, #-0x80]
100a65e50:     	ldur	x8, [x29, #-0xb0]
100a65e54:     	stur	x8, [x29, #-0x70]
100a65e58:     	stp	xzr, xzr, [x29, #-0xb8]
100a65e5c:     	stur	xzr, [x29, #-0xc0]
100a65e60:     	ldr	x8, [x22]
100a65e64:     	subs	x8, x8, #0x1
100a65e68:     	str	x8, [x22]
100a65e6c:     	b.ne	0x100a65e80 <_impl_backend$services$director_camera_route_service$$$function__3_publish+0x1ab4>
100a65e70:     	ldr	x8, [x22, #0x8]
100a65e74:     	ldr	x8, [x8, #0x30]
100a65e78:     	mov	x0, x22
100a65e7c:     	blr	x8
100a65e80:     	ldur	q0, [x29, #-0x80]
100a65e84:     	stur	q0, [x29, #-0xe0]
100a65e88:     	ldur	x8, [x29, #-0x70]
100a65e8c:     	stur	x8, [x29, #-0xd0]
100a65e90:     	stp	xzr, xzr, [x29, #-0xb8]
100a65e94:     	stur	xzr, [x29, #-0xc0]
100a65e98:     	cbz	x24, 0x100a65ebc <_impl_backend$services$director_camera_route_service$$$function__3_publish+0x1af0>
100a65e9c:     	ldr	x8, [x24]
100a65ea0:     	subs	x8, x8, #0x1
100a65ea4:     	str	x8, [x24]
100a65ea8:     	b.ne	0x100a65ebc <_impl_backend$services$director_camera_route_service$$$function__3_publish+0x1af0>
100a65eac:     	ldr	x8, [x24, #0x8]
100a65eb0:     	ldr	x8, [x8, #0x30]
100a65eb4:     	mov	x0, x24
100a65eb8:     	blr	x8
100a65ebc:     	cbz	x28, 0x100a65ee0 <_impl_backend$services$director_camera_route_service$$$function__3_publish+0x1b14>
100a65ec0:     	ldr	x8, [x28]
100a65ec4:     	subs	x8, x8, #0x1
100a65ec8:     	str	x8, [x28]
100a65ecc:     	b.ne	0x100a65ee0 <_impl_backend$services$director_camera_route_service$$$function__3_publish+0x1b14>
100a65ed0:     	ldr	x8, [x28, #0x8]
100a65ed4:     	ldr	x8, [x8, #0x30]
100a65ed8:     	mov	x0, x28
100a65edc:     	blr	x8
100a65ee0:     	ldur	q0, [x29, #-0xe0]
100a65ee4:     	stur	q0, [x29, #-0xc0]
100a65ee8:     	ldur	x8, [x29, #-0xd0]
100a65eec:     	stur	x8, [x29, #-0xb0]
100a65ef0:     	mov	w27, #0x27              ; =39
100a65ef4:     	b	0x100a65cec <_impl_backend$services$director_camera_route_service$$$function__3_publish+0x1920>
100a65ef8:     	adrp	x8, 0x102610000 <__MergedGlobals.103+0x340>
100a65efc:     	ldr	x2, [x8, #0x768]
100a65f00:     	sub	x1, x29, #0xc0
100a65f04:     	ldr	x0, [sp, #0x50]
100a65f08:     	bl	0x10240f32c <_FORMAT_UNBOUND_LOCAL_ERROR>
100a65f0c:     	ldur	x8, [x29, #-0xc0]
100a65f10:     	adrp	x9, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100a65f14:     	ldr	x9, [x9, #0x388]
100a65f18:     	cmp	x8, x9
100a65f1c:     	b.eq	0x100a65f3c <_impl_backend$services$director_camera_route_service$$$function__3_publish+0x1b70>
100a65f20:     	cbz	x8, 0x100a65f3c <_impl_backend$services$director_camera_route_service$$$function__3_publish+0x1b70>
100a65f24:     	sub	x8, x29, #0xc0
100a65f28:     	sub	x1, x29, #0xc0
100a65f2c:     	orr	x2, x8, #0x8
100a65f30:     	add	x3, x8, #0x10
100a65f34:     	ldr	x0, [sp, #0x50]
100a65f38:     	bl	0x10240f500 <_Nuitka_Err_NormalizeException>
100a65f3c:     	ldur	x1, [x29, #-0xb8]
100a65f40:     	ldr	x8, [sp, #0x50]
100a65f44:     	ldr	x0, [x8, #0x140]
100a65f48:     	bl	0x100a66dfc <_CHAIN_EXCEPTION>
100a65f4c:     	mov	x26, #0x0               ; =0
100a65f50:     	mov	w27, #0x28              ; =40
100a65f54:     	b	0x100a65ce8 <_impl_backend$services$director_camera_route_service$$$function__3_publish+0x191c>
100a65f58:     	adrp	x8, 0x102610000 <__MergedGlobals.103+0x340>
100a65f5c:     	ldr	x2, [x8, #0x788]
100a65f60:     	ldr	x0, [sp, #0x50]
100a65f64:     	ldr	x1, [sp, #0x98]
100a65f68:     	bl	0x100a6655c <_LOOKUP_SUBSCRIPT>
100a65f6c:     	cbz	x0, 0x100a65fb4 <_impl_backend$services$director_camera_route_service$$$function__3_publish+0x1be8>
100a65f70:     	mov	x27, x0
100a65f74:     	mov	x0, x22
100a65f78:     	mov	x1, x27
100a65f7c:     	bl	0x1025809d4 <_RICH_COMPARE_LE_NBOOL_OBJECT_OBJECT>
100a65f80:     	mov	x21, x0
100a65f84:     	ldr	x8, [x27]
100a65f88:     	subs	x8, x8, #0x1
100a65f8c:     	str	x8, [x27]
100a65f90:     	b.ne	0x100a65fa4 <_impl_backend$services$director_camera_route_service$$$function__3_publish+0x1bd8>
100a65f94:     	ldr	x8, [x27, #0x8]
100a65f98:     	ldr	x8, [x8, #0x30]
100a65f9c:     	mov	x0, x27
100a65fa0:     	blr	x8
100a65fa4:     	cmp	w21, #0x1
100a65fa8:     	b.eq	0x100a65b84 <_impl_backend$services$director_camera_route_service$$$function__3_publish+0x17b8>
100a65fac:     	cmn	w21, #0x1
100a65fb0:     	b.ne	0x100a660d8 <_impl_backend$services$director_camera_route_service$$$function__3_publish+0x1d0c>
100a65fb4:     	ldr	x23, [sp, #0x50]
100a65fb8:     	ldr	q0, [x23, #0x60]
100a65fbc:     	stur	q0, [x29, #-0xc0]
100a65fc0:     	ldr	x8, [x23, #0x70]
100a65fc4:     	stur	x8, [x29, #-0xb0]
100a65fc8:     	stp	xzr, xzr, [x23, #0x68]
100a65fcc:     	str	xzr, [x23, #0x60]
100a65fd0:     	mov	w1, #0x2d               ; =45
100a65fd4:     	ldr	x28, [sp, #0x60]
100a65fd8:     	b	0x100a64f04 <_impl_backend$services$director_camera_route_service$$$function__3_publish+0xb38>
100a65fdc:     	adrp	x8, 0x102610000 <__MergedGlobals.103+0x340>
100a65fe0:     	ldr	x2, [x8, #0x778]
100a65fe4:     	sub	x1, x29, #0xc0
100a65fe8:     	ldr	x0, [sp, #0x50]
100a65fec:     	bl	0x10240f32c <_FORMAT_UNBOUND_LOCAL_ERROR>
100a65ff0:     	ldur	x8, [x29, #-0xc0]
100a65ff4:     	adrp	x9, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100a65ff8:     	ldr	x9, [x9, #0x388]
100a65ffc:     	cmp	x8, x9
100a66000:     	b.eq	0x100a66020 <_impl_backend$services$director_camera_route_service$$$function__3_publish+0x1c54>
100a66004:     	cbz	x8, 0x100a66020 <_impl_backend$services$director_camera_route_service$$$function__3_publish+0x1c54>
100a66008:     	sub	x8, x29, #0xc0
100a6600c:     	sub	x1, x29, #0xc0
100a66010:     	orr	x2, x8, #0x8
100a66014:     	add	x3, x8, #0x10
100a66018:     	ldr	x0, [sp, #0x50]
100a6601c:     	bl	0x10240f500 <_Nuitka_Err_NormalizeException>
100a66020:     	ldur	x1, [x29, #-0xb8]
100a66024:     	ldr	x8, [sp, #0x50]
100a66028:     	ldr	x0, [x8, #0x140]
100a6602c:     	bl	0x100a66dfc <_CHAIN_EXCEPTION>
100a66030:     	mov	w27, #0x2b              ; =43
100a66034:     	b	0x100a65ce4 <_impl_backend$services$director_camera_route_service$$$function__3_publish+0x1918>
100a66038:     	ldr	x9, [sp, #0x50]
100a6603c:     	ldr	q0, [x9, #0x60]
100a66040:     	stur	q0, [x29, #-0xc0]
100a66044:     	ldr	x8, [x9, #0x70]
100a66048:     	stur	x8, [x29, #-0xb0]
100a6604c:     	stp	xzr, xzr, [x9, #0x68]
100a66050:     	str	xzr, [x9, #0x60]
100a66054:     	mov	w27, #0x2b              ; =43
100a66058:     	b	0x100a65ce4 <_impl_backend$services$director_camera_route_service$$$function__3_publish+0x1918>
100a6605c:     	ldr	x8, [x0, #0x8]
100a66060:     	ldr	x8, [x8, #0x30]
100a66064:     	blr	x8
100a66068:     	ldr	x9, [sp, #0x80]
100a6606c:     	ldr	x8, [x9]
100a66070:     	subs	x8, x8, #0x1
100a66074:     	str	x8, [x9]
100a66078:     	b.ne	0x100a65bdc <_impl_backend$services$director_camera_route_service$$$function__3_publish+0x1810>
100a6607c:     	ldr	x0, [sp, #0x80]
100a66080:     	ldr	x8, [x0, #0x8]
100a66084:     	ldr	x8, [x8, #0x30]
100a66088:     	blr	x8
100a6608c:     	ldr	x9, [sp, #0x68]
100a66090:     	ldr	x8, [x9]
100a66094:     	subs	x8, x8, #0x1
100a66098:     	str	x8, [x9]
100a6609c:     	b.ne	0x100a65bf0 <_impl_backend$services$director_camera_route_service$$$function__3_publish+0x1824>
100a660a0:     	ldr	x0, [sp, #0x68]
100a660a4:     	ldr	x8, [x0, #0x8]
100a660a8:     	ldr	x8, [x8, #0x30]
100a660ac:     	blr	x8
100a660b0:     	ldr	x9, [sp, #0x70]
100a660b4:     	ldr	x8, [x9]
100a660b8:     	subs	x8, x8, #0x1
100a660bc:     	str	x8, [x9]
100a660c0:     	b.ne	0x100a65c04 <_impl_backend$services$director_camera_route_service$$$function__3_publish+0x1838>
100a660c4:     	ldr	x0, [sp, #0x70]
100a660c8:     	ldr	x8, [x0, #0x8]
100a660cc:     	ldr	x8, [x8, #0x30]
100a660d0:     	blr	x8
100a660d4:     	b	0x100a65c04 <_impl_backend$services$director_camera_route_service$$$function__3_publish+0x1838>
100a660d8:     	adrp	x8, 0x102610000 <__MergedGlobals.103+0x340>
100a660dc:     	ldr	x2, [x8, #0x790]
100a660e0:     	ldr	x0, [sp, #0x50]
100a660e4:     	ldr	x1, [sp, #0x98]
100a660e8:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
100a660ec:     	cbz	x0, 0x100a6632c <_impl_backend$services$director_camera_route_service$$$function__3_publish+0x1f60>
100a660f0:     	mov	x27, x0
100a660f4:     	ldr	x8, [sp, #0x60]
100a660f8:     	cbz	x8, 0x100a66234 <_impl_backend$services$director_camera_route_service$$$function__3_publish+0x1e68>
100a660fc:     	bl	0x100a66438 <_module_var_accessor_backend$services$director_camera_route_service$time>
100a66100:     	adrp	x8, 0x102610000 <__MergedGlobals.103+0x340>
100a66104:     	cbz	x0, 0x100a66354 <_impl_backend$services$director_camera_route_service$$$function__3_publish+0x1f88>
100a66108:     	mov	x1, x0
100a6610c:     	mov	w21, #0x2f              ; =47
100a66110:     	str	w21, [x25, #0x28]
100a66114:     	ldr	x2, [x8, #0x700]
100a66118:     	ldr	x0, [sp, #0x50]
100a6611c:     	bl	0x1025753f4 <_CALL_METHOD_NO_ARGS>
100a66120:     	cbz	x0, 0x100a662b4 <_impl_backend$services$director_camera_route_service$$$function__3_publish+0x1ee8>
100a66124:     	mov	x23, x0
100a66128:     	str	w21, [x25, #0x28]
100a6612c:     	ldr	x8, [sp, #0x60]
100a66130:     	stp	x22, x8, [x29, #-0x80]
100a66134:     	stur	x0, [x29, #-0x70]
100a66138:     	adrp	x8, 0x102610000 <__MergedGlobals.103+0x340>
100a6613c:     	ldr	x3, [x8, #0x798]
100a66140:     	sub	x2, x29, #0x80
100a66144:     	ldr	x0, [sp, #0x50]
100a66148:     	mov	x1, x27
100a6614c:     	bl	0x10241b480 <_CALL_FUNCTION_WITH_NO_ARGS_KW_SPLIT>
100a66150:     	mov	x21, x0
100a66154:     	ldr	x8, [x27]
100a66158:     	subs	x8, x8, #0x1
100a6615c:     	str	x8, [x27]
100a66160:     	b.eq	0x100a662f8 <_impl_backend$services$director_camera_route_service$$$function__3_publish+0x1f2c>
100a66164:     	ldr	x8, [x23]
100a66168:     	subs	x8, x8, #0x1
100a6616c:     	str	x8, [x23]
100a66170:     	b.eq	0x100a66318 <_impl_backend$services$director_camera_route_service$$$function__3_publish+0x1f4c>
100a66174:     	cbz	x21, 0x100a6632c <_impl_backend$services$director_camera_route_service$$$function__3_publish+0x1f60>
100a66178:     	ldr	x8, [x21]
100a6617c:     	subs	x8, x8, #0x1
100a66180:     	str	x8, [x21]
100a66184:     	b.ne	0x100a66198 <_impl_backend$services$director_camera_route_service$$$function__3_publish+0x1dcc>
100a66188:     	ldr	x8, [x21, #0x8]
100a6618c:     	ldr	x8, [x8, #0x30]
100a66190:     	mov	x0, x21
100a66194:     	blr	x8
100a66198:     	mov	w8, #0x20               ; =32
100a6619c:     	str	w8, [x25, #0x28]
100a661a0:     	adrp	x8, 0x102610000 <__MergedGlobals.103+0x340>
100a661a4:     	ldr	x2, [x8, #0x7a0]
100a661a8:     	ldr	x0, [sp, #0x50]
100a661ac:     	ldr	x1, [sp, #0x70]
100a661b0:     	bl	0x102570d5c <_CALL_FUNCTION_WITH_POS_ARGS3>
100a661b4:     	cbz	x0, 0x100a661dc <_impl_backend$services$director_camera_route_service$$$function__3_publish+0x1e10>
100a661b8:     	ldr	x8, [x0]
100a661bc:     	subs	x8, x8, #0x1
100a661c0:     	str	x8, [x0]
100a661c4:     	ldr	x21, [sp, #0x78]
100a661c8:     	ldp	x25, x24, [sp, #0x88]
100a661cc:     	ldr	x28, [sp, #0x60]
100a661d0:     	ldr	x23, [sp, #0x50]
100a661d4:     	b.ne	0x100a652bc <_impl_backend$services$director_camera_route_service$$$function__3_publish+0xef0>
100a661d8:     	b	0x100a65274 <_impl_backend$services$director_camera_route_service$$$function__3_publish+0xea8>
100a661dc:     	ldr	x23, [sp, #0x50]
100a661e0:     	ldr	q0, [x23, #0x60]
100a661e4:     	stur	q0, [x29, #-0xc0]
100a661e8:     	ldr	x8, [x23, #0x70]
100a661ec:     	stur	x8, [x29, #-0xb0]
100a661f0:     	stp	xzr, xzr, [x23, #0x68]
100a661f4:     	str	xzr, [x23, #0x60]
100a661f8:     	mov	w27, #0x20              ; =32
100a661fc:     	ldp	x24, x11, [sp, #0x78]
100a66200:     	ldp	x21, x0, [sp, #0x68]
100a66204:     	ldr	x28, [sp, #0x60]
100a66208:     	b	0x100a646c4 <_impl_backend$services$director_camera_route_service$$$function__3_publish+0x2f8>
100a6620c:     	adrp	x8, 0x102610000 <__MergedGlobals.103+0x340>
100a66210:     	ldr	x2, [x8, #0x750]
100a66214:     	sub	x1, x29, #0xc0
100a66218:     	mov	x0, x23
100a6621c:     	bl	0x10256ea78 <_RAISE_CURRENT_EXCEPTION_NAME_ERROR>
100a66220:     	ldr	x8, [x22]
100a66224:     	subs	x8, x8, #0x1
100a66228:     	str	x8, [x22]
100a6622c:     	b.ne	0x100a65a2c <_impl_backend$services$director_camera_route_service$$$function__3_publish+0x1660>
100a66230:     	b	0x100a65a1c <_impl_backend$services$director_camera_route_service$$$function__3_publish+0x1650>
100a66234:     	ldr	x8, [x27]
100a66238:     	subs	x8, x8, #0x1
100a6623c:     	str	x8, [x27]
100a66240:     	b.ne	0x100a66254 <_impl_backend$services$director_camera_route_service$$$function__3_publish+0x1e88>
100a66244:     	ldr	x8, [x27, #0x8]
100a66248:     	ldr	x8, [x8, #0x30]
100a6624c:     	mov	x0, x27
100a66250:     	blr	x8
100a66254:     	adrp	x8, 0x102610000 <__MergedGlobals.103+0x340>
100a66258:     	ldr	x2, [x8, #0x778]
100a6625c:     	sub	x1, x29, #0xc0
100a66260:     	ldr	x0, [sp, #0x50]
100a66264:     	bl	0x10240f32c <_FORMAT_UNBOUND_LOCAL_ERROR>
100a66268:     	ldur	x8, [x29, #-0xc0]
100a6626c:     	adrp	x9, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100a66270:     	ldr	x9, [x9, #0x388]
100a66274:     	cmp	x8, x9
100a66278:     	b.eq	0x100a66298 <_impl_backend$services$director_camera_route_service$$$function__3_publish+0x1ecc>
100a6627c:     	cbz	x8, 0x100a66298 <_impl_backend$services$director_camera_route_service$$$function__3_publish+0x1ecc>
100a66280:     	sub	x8, x29, #0xc0
100a66284:     	sub	x1, x29, #0xc0
100a66288:     	orr	x2, x8, #0x8
100a6628c:     	add	x3, x8, #0x10
100a66290:     	ldr	x0, [sp, #0x50]
100a66294:     	bl	0x10240f500 <_Nuitka_Err_NormalizeException>
100a66298:     	ldur	x1, [x29, #-0xb8]
100a6629c:     	ldr	x23, [sp, #0x50]
100a662a0:     	ldr	x0, [x23, #0x140]
100a662a4:     	bl	0x100a66dfc <_CHAIN_EXCEPTION>
100a662a8:     	mov	x28, #0x0               ; =0
100a662ac:     	mov	w1, #0x2f               ; =47
100a662b0:     	b	0x100a64f04 <_impl_backend$services$director_camera_route_service$$$function__3_publish+0xb38>
100a662b4:     	ldr	x9, [sp, #0x50]
100a662b8:     	ldr	q0, [x9, #0x60]
100a662bc:     	stur	q0, [x29, #-0xc0]
100a662c0:     	ldr	x8, [x9, #0x70]
100a662c4:     	stur	x8, [x29, #-0xb0]
100a662c8:     	stp	xzr, xzr, [x9, #0x68]
100a662cc:     	str	xzr, [x9, #0x60]
100a662d0:     	ldr	x8, [x27]
100a662d4:     	subs	x8, x8, #0x1
100a662d8:     	str	x8, [x27]
100a662dc:     	b.ne	0x100a662f0 <_impl_backend$services$director_camera_route_service$$$function__3_publish+0x1f24>
100a662e0:     	ldr	x8, [x27, #0x8]
100a662e4:     	ldr	x8, [x8, #0x30]
100a662e8:     	mov	x0, x27
100a662ec:     	blr	x8
100a662f0:     	mov	w1, #0x2f               ; =47
100a662f4:     	b	0x100a65a5c <_impl_backend$services$director_camera_route_service$$$function__3_publish+0x1690>
100a662f8:     	ldr	x8, [x27, #0x8]
100a662fc:     	ldr	x8, [x8, #0x30]
100a66300:     	mov	x0, x27
100a66304:     	blr	x8
100a66308:     	ldr	x8, [x23]
100a6630c:     	subs	x8, x8, #0x1
100a66310:     	str	x8, [x23]
100a66314:     	b.ne	0x100a66174 <_impl_backend$services$director_camera_route_service$$$function__3_publish+0x1da8>
100a66318:     	ldr	x8, [x23, #0x8]
100a6631c:     	ldr	x8, [x8, #0x30]
100a66320:     	mov	x0, x23
100a66324:     	blr	x8
100a66328:     	cbnz	x21, 0x100a66178 <_impl_backend$services$director_camera_route_service$$$function__3_publish+0x1dac>
100a6632c:     	ldr	x23, [sp, #0x50]
100a66330:     	ldr	q0, [x23, #0x60]
100a66334:     	stur	q0, [x29, #-0xc0]
100a66338:     	ldr	x8, [x23, #0x70]
100a6633c:     	stur	x8, [x29, #-0xb0]
100a66340:     	stp	xzr, xzr, [x23, #0x68]
100a66344:     	str	xzr, [x23, #0x60]
100a66348:     	mov	w1, #0x2f               ; =47
100a6634c:     	ldr	x28, [sp, #0x60]
100a66350:     	b	0x100a64f04 <_impl_backend$services$director_camera_route_service$$$function__3_publish+0xb38>
100a66354:     	ldr	x2, [x8, #0x700]
100a66358:     	sub	x1, x29, #0xc0
100a6635c:     	ldr	x0, [sp, #0x50]
100a66360:     	bl	0x10256ea78 <_RAISE_CURRENT_EXCEPTION_NAME_ERROR>
100a66364:     	ldr	x8, [x27]
100a66368:     	subs	x8, x8, #0x1
100a6636c:     	str	x8, [x27]
100a66370:     	b.ne	0x100a662f0 <_impl_backend$services$director_camera_route_service$$$function__3_publish+0x1f24>
100a66374:     	b	0x100a662e0 <_impl_backend$services$director_camera_route_service$$$function__3_publish+0x1f14>

0000000100a680a8 <_impl_backend$services$director_camera_route_service$$$function__4_create>:
100a680a8:     	stp	x28, x27, [sp, #-0x60]!
100a680ac:     	stp	x26, x25, [sp, #0x10]
100a680b0:     	stp	x24, x23, [sp, #0x20]
100a680b4:     	stp	x22, x21, [sp, #0x30]
100a680b8:     	stp	x20, x19, [sp, #0x40]
100a680bc:     	stp	x29, x30, [sp, #0x50]
100a680c0:     	add	x29, sp, #0x50
100a680c4:     	sub	sp, sp, #0x280
100a680c8:     	mov	x20, x0
100a680cc:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100a680d0:     	ldr	x8, [x8, #0x10]
100a680d4:     	ldr	x8, [x8]
100a680d8:     	stur	x8, [x29, #-0x60]
100a680dc:     	ldr	x19, [x2]
100a680e0:     	bl	0x102408960 <_Nuitka_Cell_NewEmpty>
100a680e4:     	str	x0, [sp, #0xe8]
100a680e8:     	bl	0x102408960 <_Nuitka_Cell_NewEmpty>
100a680ec:     	mov	x22, x0
100a680f0:     	stp	xzr, xzr, [x29, #-0xc0]
100a680f4:     	stur	xzr, [x29, #-0xb0]
100a680f8:     	adrp	x8, 0x102610000 <__MergedGlobals.103+0x340>
100a680fc:     	ldr	x23, [x8, #0x618]
100a68100:     	cbz	x23, 0x100a68140 <_impl_backend$services$director_camera_route_service$$$function__4_create+0x98>
100a68104:     	ldr	x8, [x23]
100a68108:     	cmp	x8, #0x2
100a6810c:     	b.lt	0x100a6811c <_impl_backend$services$director_camera_route_service$$$function__4_create+0x74>
100a68110:     	sub	x8, x8, #0x1
100a68114:     	str	x8, [x23]
100a68118:     	b	0x100a68140 <_impl_backend$services$director_camera_route_service$$$function__4_create+0x98>
100a6811c:     	ldr	x9, [x23, #0x10]
100a68120:     	cbz	x9, 0x100a68168 <_impl_backend$services$director_camera_route_service$$$function__4_create+0xc0>
100a68124:     	subs	x8, x8, #0x1
100a68128:     	str	x8, [x23]
100a6812c:     	b.ne	0x100a68140 <_impl_backend$services$director_camera_route_service$$$function__4_create+0x98>
100a68130:     	ldr	x8, [x23, #0x8]
100a68134:     	ldr	x8, [x8, #0x30]
100a68138:     	mov	x0, x23
100a6813c:     	blr	x8
100a68140:     	adrp	x21, 0x102610000 <__MergedGlobals.103+0x340>
100a68144:     	add	x21, x21, #0x598
100a68148:     	ldr	x1, [x21]
100a6814c:     	adrp	x8, 0x1025d1000 <_global_constants+0x88>
100a68150:     	ldr	x2, [x8, #0xc20]
100a68154:     	mov	x0, x20
100a68158:     	mov	w3, #0x60               ; =96
100a6815c:     	bl	0x102407d40 <_MAKE_FUNCTION_FRAME>
100a68160:     	mov	x23, x0
100a68164:     	str	x0, [x21, #0x80]
100a68168:     	ldr	x9, [x20, #0x38]
100a6816c:     	add	x10, x23, #0x58
100a68170:     	ldr	x8, [x9, #0x8]
100a68174:     	str	x8, [x23, #0x88]
100a68178:     	str	x10, [x9, #0x8]
100a6817c:     	cbz	x8, 0x100a681c8 <_impl_backend$services$director_camera_route_service$$$function__4_create+0x120>
100a68180:     	ldrb	w9, [x8, #0x45]
100a68184:     	cmp	w9, #0x1
100a68188:     	b.eq	0x100a681a8 <_impl_backend$services$director_camera_route_service$$$function__4_create+0x100>
100a6818c:     	ldr	x9, [x8, #0x38]
100a68190:     	ldr	x10, [x8, #0x20]
100a68194:     	ldrsw	x11, [x10, #0xa8]
100a68198:     	add	x10, x10, x11, lsl #1
100a6819c:     	add	x10, x10, #0xb8
100a681a0:     	cmp	x9, x10
100a681a4:     	b.lo	0x100a681c8 <_impl_backend$services$director_camera_route_service$$$function__4_create+0x120>
100a681a8:     	ldr	x9, [x23, #0x80]
100a681ac:     	cbz	x9, 0x100a681c8 <_impl_backend$services$director_camera_route_service$$$function__4_create+0x120>
100a681b0:     	ldr	x8, [x8, #0x28]
100a681b4:     	str	x8, [x9, #0x10]
100a681b8:     	cbz	x8, 0x100a681c8 <_impl_backend$services$director_camera_route_service$$$function__4_create+0x120>
100a681bc:     	ldr	x9, [x8]
100a681c0:     	add	x9, x9, #0x1
100a681c4:     	str	x9, [x8]
100a681c8:     	str	wzr, [x23, #0x40]
100a681cc:     	ldr	x8, [x23]
100a681d0:     	add	x8, x8, #0x1
100a681d4:     	str	x8, [x23]
100a681d8:     	mov	w8, #0x32               ; =50
100a681dc:     	str	w8, [x23, #0x28]
100a681e0:     	adrp	x26, 0x1025d0000 <_Nuitka_Loader_Type+0x30>
100a681e4:     	add	x26, x26, #0xf78
100a681e8:     	ldr	x2, [x26, #0x230]
100a681ec:     	mov	x0, x20
100a681f0:     	mov	x1, x19
100a681f4:     	bl	0x1025753f4 <_CALL_METHOD_NO_ARGS>
100a681f8:     	str	x22, [sp, #0xc8]
100a681fc:     	stp	x19, x20, [sp, #0xd8]
100a68200:     	cbz	x0, 0x100a68278 <_impl_backend$services$director_camera_route_service$$$function__4_create+0x1d0>
100a68204:     	ldr	x8, [x0]
100a68208:     	subs	x8, x8, #0x1
100a6820c:     	str	x8, [x0]
100a68210:     	b.ne	0x100a68220 <_impl_backend$services$director_camera_route_service$$$function__4_create+0x178>
100a68214:     	ldr	x8, [x0, #0x8]
100a68218:     	ldr	x8, [x8, #0x30]
100a6821c:     	blr	x8
100a68220:     	bl	0x100a6caf0 <_module_var_accessor_backend$services$director_camera_route_service$Path>
100a68224:     	mov	x21, x0
100a68228:     	cbz	x0, 0x100a684f8 <_impl_backend$services$director_camera_route_service$$$function__4_create+0x450>
100a6822c:     	bl	0x1024101dc <_IMPORT_HARD_OS>
100a68230:     	mov	x1, x0
100a68234:     	adrp	x28, 0x102610000 <__MergedGlobals.103+0x340>
100a68238:     	ldr	x2, [x28, #0x7d8]
100a6823c:     	mov	x0, x20
100a68240:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
100a68244:     	mov	x22, x0
100a68248:     	cbz	x0, 0x100a68918 <_impl_backend$services$director_camera_route_service$$$function__4_create+0x870>
100a6824c:     	ldr	x2, [x26, #0x160]
100a68250:     	mov	x0, x20
100a68254:     	mov	x1, x22
100a68258:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
100a6825c:     	mov	x24, x0
100a68260:     	ldr	x8, [x22]
100a68264:     	subs	x8, x8, #0x1
100a68268:     	str	x8, [x22]
100a6826c:     	b.eq	0x100a682bc <_impl_backend$services$director_camera_route_service$$$function__4_create+0x214>
100a68270:     	cbnz	x24, 0x100a682d0 <_impl_backend$services$director_camera_route_service$$$function__4_create+0x228>
100a68274:     	b	0x100a68928 <_impl_backend$services$director_camera_route_service$$$function__4_create+0x880>
100a68278:     	mov	x24, #0x0               ; =0
100a6827c:     	mov	x25, #0x0               ; =0
100a68280:     	mov	x22, #0x0               ; =0
100a68284:     	mov	x21, #0x0               ; =0
100a68288:     	mov	x28, #0x0               ; =0
100a6828c:     	mov	x27, #0x0               ; =0
100a68290:     	mov	x11, #0x0               ; =0
100a68294:     	mov	x10, #0x0               ; =0
100a68298:     	mov	x9, #0x0                ; =0
100a6829c:     	ldr	q0, [x20, #0x60]
100a682a0:     	stur	q0, [x29, #-0xc0]
100a682a4:     	ldr	x8, [x20, #0x70]
100a682a8:     	stur	x8, [x29, #-0xb0]
100a682ac:     	stp	xzr, xzr, [x20, #0x68]
100a682b0:     	str	xzr, [x20, #0x60]
100a682b4:     	mov	w1, #0x32               ; =50
100a682b8:     	b	0x100a68964 <_impl_backend$services$director_camera_route_service$$$function__4_create+0x8bc>
100a682bc:     	ldr	x8, [x22, #0x8]
100a682c0:     	ldr	x8, [x8, #0x30]
100a682c4:     	mov	x0, x22
100a682c8:     	blr	x8
100a682cc:     	cbz	x24, 0x100a68928 <_impl_backend$services$director_camera_route_service$$$function__4_create+0x880>
100a682d0:     	mov	w8, #0x33               ; =51
100a682d4:     	str	w8, [x23, #0x28]
100a682d8:     	adrp	x8, 0x102610000 <__MergedGlobals.103+0x340>
100a682dc:     	ldr	x2, [x8, #0x7e0]
100a682e0:     	mov	x0, x20
100a682e4:     	mov	x1, x24
100a682e8:     	bl	0x10257083c <_CALL_FUNCTION_WITH_POS_ARGS1>
100a682ec:     	mov	x22, x0
100a682f0:     	ldr	x8, [x24]
100a682f4:     	subs	x8, x8, #0x1
100a682f8:     	str	x8, [x24]
100a682fc:     	b.eq	0x100a68308 <_impl_backend$services$director_camera_route_service$$$function__4_create+0x260>
100a68300:     	cbnz	x22, 0x100a6831c <_impl_backend$services$director_camera_route_service$$$function__4_create+0x274>
100a68304:     	b	0x100a68918 <_impl_backend$services$director_camera_route_service$$$function__4_create+0x870>
100a68308:     	ldr	x8, [x24, #0x8]
100a6830c:     	ldr	x8, [x8, #0x30]
100a68310:     	mov	x0, x24
100a68314:     	blr	x8
100a68318:     	cbz	x22, 0x100a68918 <_impl_backend$services$director_camera_route_service$$$function__4_create+0x870>
100a6831c:     	adrp	x27, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100a68320:     	ldr	x27, [x27, #0x3a0]
100a68324:     	cmp	x22, x27
100a68328:     	b.eq	0x100a68370 <_impl_backend$services$director_camera_route_service$$$function__4_create+0x2c8>
100a6832c:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100a68330:     	ldr	x8, [x8, #0x380]
100a68334:     	cmp	x22, x8
100a68338:     	b.eq	0x100a68418 <_impl_backend$services$director_camera_route_service$$$function__4_create+0x370>
100a6833c:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100a68340:     	ldr	x8, [x8, #0x388]
100a68344:     	cmp	x22, x8
100a68348:     	b.eq	0x100a68418 <_impl_backend$services$director_camera_route_service$$$function__4_create+0x370>
100a6834c:     	ldr	x8, [x22, #0x8]
100a68350:     	ldr	x9, [x8, #0x60]
100a68354:     	cbz	x9, 0x100a68378 <_impl_backend$services$director_camera_route_service$$$function__4_create+0x2d0>
100a68358:     	ldr	x9, [x9, #0x48]
100a6835c:     	cbz	x9, 0x100a68378 <_impl_backend$services$director_camera_route_service$$$function__4_create+0x2d0>
100a68360:     	mov	x0, x22
100a68364:     	blr	x9
100a68368:     	sxtw	x0, w0
100a6836c:     	b	0x100a683ac <_impl_backend$services$director_camera_route_service$$$function__4_create+0x304>
100a68370:     	mov	x22, x27
100a68374:     	b	0x100a6864c <_impl_backend$services$director_camera_route_service$$$function__4_create+0x5a4>
100a68378:     	ldr	x9, [x8, #0x70]
100a6837c:     	cbz	x9, 0x100a68394 <_impl_backend$services$director_camera_route_service$$$function__4_create+0x2ec>
100a68380:     	ldr	x9, [x9]
100a68384:     	cbz	x9, 0x100a68394 <_impl_backend$services$director_camera_route_service$$$function__4_create+0x2ec>
100a68388:     	mov	x0, x22
100a6838c:     	blr	x9
100a68390:     	b	0x100a683ac <_impl_backend$services$director_camera_route_service$$$function__4_create+0x304>
100a68394:     	ldr	x8, [x8, #0x68]
100a68398:     	cbz	x8, 0x100a6864c <_impl_backend$services$director_camera_route_service$$$function__4_create+0x5a4>
100a6839c:     	ldr	x8, [x8]
100a683a0:     	cbz	x8, 0x100a6864c <_impl_backend$services$director_camera_route_service$$$function__4_create+0x5a4>
100a683a4:     	mov	x0, x22
100a683a8:     	blr	x8
100a683ac:     	cmp	x0, #0x0
100a683b0:     	b.gt	0x100a6864c <_impl_backend$services$director_camera_route_service$$$function__4_create+0x5a4>
100a683b4:     	cbz	x0, 0x100a68418 <_impl_backend$services$director_camera_route_service$$$function__4_create+0x370>
100a683b8:     	ldr	q0, [x20, #0x60]
100a683bc:     	stur	q0, [x29, #-0xc0]
100a683c0:     	ldr	x8, [x20, #0x70]
100a683c4:     	stur	x8, [x29, #-0xb0]
100a683c8:     	stp	xzr, xzr, [x20, #0x68]
100a683cc:     	str	xzr, [x20, #0x60]
100a683d0:     	ldr	x8, [x22]
100a683d4:     	subs	x8, x8, #0x1
100a683d8:     	str	x8, [x22]
100a683dc:     	b.ne	0x100a683f0 <_impl_backend$services$director_camera_route_service$$$function__4_create+0x348>
100a683e0:     	ldr	x8, [x22, #0x8]
100a683e4:     	ldr	x8, [x8, #0x30]
100a683e8:     	mov	x0, x22
100a683ec:     	blr	x8
100a683f0:     	mov	x24, #0x0               ; =0
100a683f4:     	mov	x25, #0x0               ; =0
100a683f8:     	mov	x22, #0x0               ; =0
100a683fc:     	mov	x21, #0x0               ; =0
100a68400:     	mov	x28, #0x0               ; =0
100a68404:     	mov	x27, #0x0               ; =0
100a68408:     	mov	x11, #0x0               ; =0
100a6840c:     	mov	x10, #0x0               ; =0
100a68410:     	mov	x9, #0x0                ; =0
100a68414:     	b	0x100a68960 <_impl_backend$services$director_camera_route_service$$$function__4_create+0x8b8>
100a68418:     	ldr	x8, [x22]
100a6841c:     	subs	x8, x8, #0x1
100a68420:     	str	x8, [x22]
100a68424:     	b.ne	0x100a68438 <_impl_backend$services$director_camera_route_service$$$function__4_create+0x390>
100a68428:     	ldr	x8, [x22, #0x8]
100a6842c:     	ldr	x8, [x8, #0x30]
100a68430:     	mov	x0, x22
100a68434:     	blr	x8
100a68438:     	bl	0x100a6caf0 <_module_var_accessor_backend$services$director_camera_route_service$Path>
100a6843c:     	mov	x22, x0
100a68440:     	cbz	x0, 0x100a6851c <_impl_backend$services$director_camera_route_service$$$function__4_create+0x474>
100a68444:     	adrp	x8, 0x1025d1000 <_global_constants+0x88>
100a68448:     	ldr	x0, [x8, #0xc28]
100a6844c:     	ldr	x24, [x0, #0x20]
100a68450:     	ldrb	w8, [x24, #0xa]
100a68454:     	cbz	w8, 0x100a6853c <_impl_backend$services$director_camera_route_service$$$function__4_create+0x494>
100a68458:     	ldr	w8, [x24, #0xc]
100a6845c:     	cbnz	w8, 0x100a68474 <_impl_backend$services$director_camera_route_service$$$function__4_create+0x3cc>
100a68460:     	adrp	x9, 0x1025c9000 <__MergedGlobals+0x9c>
100a68464:     	ldr	w8, [x9, #0xcc0]
100a68468:     	add	w10, w8, #0x1
100a6846c:     	str	w10, [x9, #0xcc0]
100a68470:     	str	w8, [x24, #0xc]
100a68474:     	adrp	x9, 0x1025c9000 <__MergedGlobals+0x9c>
100a68478:     	ldr	w10, [x9, #0xcd4]
100a6847c:     	adrp	x25, 0x102610000 <__MergedGlobals.103+0x340>
100a68480:     	cmp	w8, w10
100a68484:     	b.ne	0x100a68494 <_impl_backend$services$director_camera_route_service$$$function__4_create+0x3ec>
100a68488:     	mov	x19, x26
100a6848c:     	ldr	x0, [x25, #0x628]
100a68490:     	b	0x100a684b0 <_impl_backend$services$director_camera_route_service$$$function__4_create+0x408>
100a68494:     	str	w8, [x9, #0xcd4]
100a68498:     	mov	x19, x26
100a6849c:     	ldr	x1, [x26, #0xa0]
100a684a0:     	ldr	x2, [x1, #0x18]
100a684a4:     	mov	x0, x24
100a684a8:     	bl	0x10240ecb4 <_Nuitka_Py_unicodekeys_lookup_unicode>
100a684ac:     	str	x0, [x25, #0x628]
100a684b0:     	tbnz	x0, #0x3f, 0x100a68554 <_impl_backend$services$director_camera_route_service$$$function__4_create+0x4ac>
100a684b4:     	ldrb	w8, [x24, #0x9]
100a684b8:     	mov	w9, #0x1                ; =1
100a684bc:     	lsl	x8, x9, x8
100a684c0:     	add	x8, x24, x8
100a684c4:     	add	x26, x8, #0x20
100a684c8:     	add	x8, x26, x0, lsl #4
100a684cc:     	ldr	x2, [x8, #0x8]
100a684d0:     	cbnz	x2, 0x100a68570 <_impl_backend$services$director_camera_route_service$$$function__4_create+0x4c8>
100a684d4:     	ldr	x1, [x19, #0xa0]
100a684d8:     	ldr	x2, [x1, #0x18]
100a684dc:     	mov	x0, x24
100a684e0:     	bl	0x10240ecb4 <_Nuitka_Py_unicodekeys_lookup_unicode>
100a684e4:     	str	x0, [x25, #0x628]
100a684e8:     	tbnz	x0, #0x3f, 0x100a68554 <_impl_backend$services$director_camera_route_service$$$function__4_create+0x4ac>
100a684ec:     	add	x8, x26, x0, lsl #4
100a684f0:     	ldr	x2, [x8, #0x8]
100a684f4:     	b	0x100a6854c <_impl_backend$services$director_camera_route_service$$$function__4_create+0x4a4>
100a684f8:     	adrp	x8, 0x102610000 <__MergedGlobals.103+0x340>
100a684fc:     	ldr	x2, [x8, #0x7d0]
100a68500:     	sub	x1, x29, #0xc0
100a68504:     	mov	x0, x20
100a68508:     	bl	0x10256ea78 <_RAISE_CURRENT_EXCEPTION_NAME_ERROR>
100a6850c:     	mov	x24, #0x0               ; =0
100a68510:     	mov	x25, #0x0               ; =0
100a68514:     	mov	x22, #0x0               ; =0
100a68518:     	b	0x100a68400 <_impl_backend$services$director_camera_route_service$$$function__4_create+0x358>
100a6851c:     	adrp	x8, 0x102610000 <__MergedGlobals.103+0x340>
100a68520:     	ldr	x2, [x8, #0x7d0]
100a68524:     	sub	x1, x29, #0xc0
100a68528:     	mov	x0, x20
100a6852c:     	bl	0x10256ea78 <_RAISE_CURRENT_EXCEPTION_NAME_ERROR>
100a68530:     	mov	x24, #0x0               ; =0
100a68534:     	mov	x25, #0x0               ; =0
100a68538:     	b	0x100a683fc <_impl_backend$services$director_camera_route_service$$$function__4_create+0x354>
100a6853c:     	mov	x19, x26
100a68540:     	ldr	x1, [x26, #0xa0]
100a68544:     	bl	0x100a634a4 <_GET_STRING_DICT_VALUE>
100a68548:     	mov	x2, x0
100a6854c:     	ldr	x20, [sp, #0xe0]
100a68550:     	cbnz	x2, 0x100a68570 <_impl_backend$services$director_camera_route_service$$$function__4_create+0x4c8>
100a68554:     	adrp	x8, 0x1025d1000 <_global_constants+0x88>
100a68558:     	add	x8, x8, #0x390
100a6855c:     	ldr	x0, [x8]
100a68560:     	ldr	x1, [x19, #0xa0]
100a68564:     	bl	0x100a634a4 <_GET_STRING_DICT_VALUE>
100a68568:     	mov	x2, x0
100a6856c:     	cbz	x0, 0x100a690e4 <_impl_backend$services$director_camera_route_service$$$function__4_create+0x103c>
100a68570:     	mov	w25, #0x33              ; =51
100a68574:     	str	w25, [x23, #0x28]
100a68578:     	mov	x0, x20
100a6857c:     	mov	x1, x22
100a68580:     	bl	0x10256a528 <_CALL_FUNCTION_WITH_SINGLE_ARG>
100a68584:     	mov	x24, x0
100a68588:     	cbz	x0, 0x100a68928 <_impl_backend$services$director_camera_route_service$$$function__4_create+0x880>
100a6858c:     	str	w25, [x23, #0x28]
100a68590:     	adrp	x8, 0x102610000 <__MergedGlobals.103+0x340>
100a68594:     	ldr	x2, [x8, #0x7e8]
100a68598:     	mov	x0, x20
100a6859c:     	mov	x1, x24
100a685a0:     	bl	0x1025753f4 <_CALL_METHOD_NO_ARGS>
100a685a4:     	mov	x22, x0
100a685a8:     	ldr	x8, [x24]
100a685ac:     	subs	x8, x8, #0x1
100a685b0:     	str	x8, [x24]
100a685b4:     	b.ne	0x100a685c8 <_impl_backend$services$director_camera_route_service$$$function__4_create+0x520>
100a685b8:     	ldr	x8, [x24, #0x8]
100a685bc:     	ldr	x8, [x8, #0x30]
100a685c0:     	mov	x0, x24
100a685c4:     	blr	x8
100a685c8:     	cbz	x22, 0x100a68918 <_impl_backend$services$director_camera_route_service$$$function__4_create+0x870>
100a685cc:     	mov	x26, x19
100a685d0:     	adrp	x8, 0x102610000 <__MergedGlobals.103+0x340>
100a685d4:     	ldr	x2, [x8, #0x7f0]
100a685d8:     	mov	x0, x20
100a685dc:     	mov	x1, x22
100a685e0:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
100a685e4:     	mov	x24, x0
100a685e8:     	ldr	x8, [x22]
100a685ec:     	subs	x8, x8, #0x1
100a685f0:     	str	x8, [x22]
100a685f4:     	b.ne	0x100a68608 <_impl_backend$services$director_camera_route_service$$$function__4_create+0x560>
100a685f8:     	ldr	x8, [x22, #0x8]
100a685fc:     	ldr	x8, [x8, #0x30]
100a68600:     	mov	x0, x22
100a68604:     	blr	x8
100a68608:     	cbz	x24, 0x100a68928 <_impl_backend$services$director_camera_route_service$$$function__4_create+0x880>
100a6860c:     	adrp	x8, 0x102610000 <__MergedGlobals.103+0x340>
100a68610:     	ldr	x2, [x8, #0x7f8]
100a68614:     	mov	x0, x20
100a68618:     	mov	x1, x24
100a6861c:     	mov	w3, #0x2                ; =2
100a68620:     	bl	0x100a6cc14 <_LOOKUP_SUBSCRIPT_CONST>
100a68624:     	mov	x22, x0
100a68628:     	ldr	x8, [x24]
100a6862c:     	subs	x8, x8, #0x1
100a68630:     	str	x8, [x24]
100a68634:     	b.ne	0x100a68648 <_impl_backend$services$director_camera_route_service$$$function__4_create+0x5a0>
100a68638:     	ldr	x8, [x24, #0x8]
100a6863c:     	ldr	x8, [x8, #0x30]
100a68640:     	mov	x0, x24
100a68644:     	blr	x8
100a68648:     	cbz	x22, 0x100a68918 <_impl_backend$services$director_camera_route_service$$$function__4_create+0x870>
100a6864c:     	mov	w8, #0x33               ; =51
100a68650:     	str	w8, [x23, #0x28]
100a68654:     	mov	x0, x20
100a68658:     	mov	x1, x21
100a6865c:     	mov	x2, x22
100a68660:     	bl	0x10256a528 <_CALL_FUNCTION_WITH_SINGLE_ARG>
100a68664:     	ldr	x8, [x22]
100a68668:     	subs	x8, x8, #0x1
100a6866c:     	str	x8, [x22]
100a68670:     	b.ne	0x100a6868c <_impl_backend$services$director_camera_route_service$$$function__4_create+0x5e4>
100a68674:     	ldr	x8, [x22, #0x8]
100a68678:     	ldr	x8, [x8, #0x30]
100a6867c:     	mov	x21, x0
100a68680:     	mov	x0, x22
100a68684:     	blr	x8
100a68688:     	mov	x0, x21
100a6868c:     	cbz	x0, 0x100a68924 <_impl_backend$services$director_camera_route_service$$$function__4_create+0x87c>
100a68690:     	ldr	x22, [x26, #0x1c0]
100a68694:     	adrp	x8, 0x102610000 <__MergedGlobals.103+0x340>
100a68698:     	ldr	x1, [x8, #0x800]
100a6869c:     	str	x0, [sp, #0xd0]
100a686a0:     	bl	0x10242c198 <_BINARY_OPERATION_TRUEDIV_OBJECT_OBJECT_OBJECT>
100a686a4:     	mov	x21, x0
100a686a8:     	cbz	x0, 0x100a68e00 <_impl_backend$services$director_camera_route_service$$$function__4_create+0xd58>
100a686ac:     	mov	x0, x20
100a686b0:     	mov	w1, #0x2                ; =2
100a686b4:     	bl	0x102416350 <_MAKE_TUPLE_EMPTY>
100a686b8:     	mov	x24, x0
100a686bc:     	str	x21, [x0, #0x18]
100a686c0:     	adrp	x8, 0x102610000 <__MergedGlobals.103+0x340>
100a686c4:     	ldr	x8, [x8, #0x808]
100a686c8:     	ldr	x9, [x8]
100a686cc:     	add	x9, x9, #0x1
100a686d0:     	str	x9, [x8]
100a686d4:     	str	x8, [x0, #0x20]
100a686d8:     	mov	w0, #0x6                ; =6
100a686dc:     	bl	0x102592fd0 <dyld_stub_binder+0x102592fd0>
100a686e0:     	mov	x21, x0
100a686e4:     	mov	x1, x22
100a686e8:     	mov	x2, x24
100a686ec:     	bl	0x102592904 <dyld_stub_binder+0x102592904>
100a686f0:     	ldr	x8, [x24]
100a686f4:     	subs	x8, x8, #0x1
100a686f8:     	str	x8, [x24]
100a686fc:     	b.ne	0x100a68710 <_impl_backend$services$director_camera_route_service$$$function__4_create+0x668>
100a68700:     	ldr	x8, [x24, #0x8]
100a68704:     	ldr	x8, [x8, #0x30]
100a68708:     	mov	x0, x24
100a6870c:     	blr	x8
100a68710:     	adrp	x8, 0x102610000 <__MergedGlobals.103+0x340>
100a68714:     	add	x8, x8, #0x810
100a68718:     	ldp	x22, x1, [x8]
100a6871c:     	ldr	x0, [sp, #0xd0]
100a68720:     	bl	0x10242c198 <_BINARY_OPERATION_TRUEDIV_OBJECT_OBJECT_OBJECT>
100a68724:     	cbz	x0, 0x100a68e40 <_impl_backend$services$director_camera_route_service$$$function__4_create+0xd98>
100a68728:     	mov	x24, x0
100a6872c:     	mov	x19, x26
100a68730:     	mov	x0, x20
100a68734:     	mov	w1, #0x2                ; =2
100a68738:     	bl	0x102416350 <_MAKE_TUPLE_EMPTY>
100a6873c:     	mov	x25, x0
100a68740:     	str	x24, [x0, #0x18]
100a68744:     	adrp	x26, 0x102610000 <__MergedGlobals.103+0x340>
100a68748:     	ldr	x8, [x26, #0x820]
100a6874c:     	ldr	x9, [x8]
100a68750:     	add	x9, x9, #0x1
100a68754:     	str	x9, [x8]
100a68758:     	str	x8, [x0, #0x20]
100a6875c:     	mov	x0, x21
100a68760:     	mov	x1, x22
100a68764:     	mov	x2, x25
100a68768:     	bl	0x102592904 <dyld_stub_binder+0x102592904>
100a6876c:     	ldr	x8, [x25]
100a68770:     	subs	x8, x8, #0x1
100a68774:     	str	x8, [x25]
100a68778:     	b.ne	0x100a6878c <_impl_backend$services$director_camera_route_service$$$function__4_create+0x6e4>
100a6877c:     	ldr	x8, [x25, #0x8]
100a68780:     	ldr	x8, [x8, #0x30]
100a68784:     	mov	x0, x25
100a68788:     	blr	x8
100a6878c:     	adrp	x8, 0x102610000 <__MergedGlobals.103+0x340>
100a68790:     	add	x8, x8, #0x828
100a68794:     	ldp	x22, x1, [x8]
100a68798:     	ldr	x0, [sp, #0xd0]
100a6879c:     	bl	0x10242c198 <_BINARY_OPERATION_TRUEDIV_OBJECT_OBJECT_OBJECT>
100a687a0:     	cbz	x0, 0x100a68e54 <_impl_backend$services$director_camera_route_service$$$function__4_create+0xdac>
100a687a4:     	mov	x24, x0
100a687a8:     	mov	x0, x20
100a687ac:     	mov	w1, #0x2                ; =2
100a687b0:     	bl	0x102416350 <_MAKE_TUPLE_EMPTY>
100a687b4:     	mov	x25, x0
100a687b8:     	str	x24, [x0, #0x18]
100a687bc:     	ldr	x8, [x26, #0x820]
100a687c0:     	ldr	x9, [x8]
100a687c4:     	add	x9, x9, #0x1
100a687c8:     	str	x9, [x8]
100a687cc:     	str	x8, [x0, #0x20]
100a687d0:     	mov	x0, x21
100a687d4:     	mov	x1, x22
100a687d8:     	mov	x2, x25
100a687dc:     	bl	0x102592904 <dyld_stub_binder+0x102592904>
100a687e0:     	ldr	x8, [x25]
100a687e4:     	subs	x8, x8, #0x1
100a687e8:     	str	x8, [x25]
100a687ec:     	b.ne	0x100a68800 <_impl_backend$services$director_camera_route_service$$$function__4_create+0x758>
100a687f0:     	ldr	x8, [x25, #0x8]
100a687f4:     	ldr	x8, [x8, #0x30]
100a687f8:     	mov	x0, x25
100a687fc:     	blr	x8
100a68800:     	adrp	x8, 0x102610000 <__MergedGlobals.103+0x340>
100a68804:     	add	x8, x8, #0x838
100a68808:     	ldp	x22, x1, [x8]
100a6880c:     	ldr	x0, [sp, #0xd0]
100a68810:     	bl	0x10242c198 <_BINARY_OPERATION_TRUEDIV_OBJECT_OBJECT_OBJECT>
100a68814:     	cbz	x0, 0x100a68e68 <_impl_backend$services$director_camera_route_service$$$function__4_create+0xdc0>
100a68818:     	mov	x24, x0
100a6881c:     	mov	x0, x20
100a68820:     	mov	w1, #0x2                ; =2
100a68824:     	bl	0x102416350 <_MAKE_TUPLE_EMPTY>
100a68828:     	mov	x25, x0
100a6882c:     	str	x24, [x0, #0x18]
100a68830:     	adrp	x26, 0x102610000 <__MergedGlobals.103+0x340>
100a68834:     	ldr	x8, [x26, #0x848]
100a68838:     	ldr	x9, [x8]
100a6883c:     	add	x9, x9, #0x1
100a68840:     	str	x9, [x8]
100a68844:     	str	x8, [x0, #0x20]
100a68848:     	mov	x0, x21
100a6884c:     	mov	x1, x22
100a68850:     	mov	x2, x25
100a68854:     	bl	0x102592904 <dyld_stub_binder+0x102592904>
100a68858:     	ldr	x8, [x25]
100a6885c:     	subs	x8, x8, #0x1
100a68860:     	str	x8, [x25]
100a68864:     	b.ne	0x100a68878 <_impl_backend$services$director_camera_route_service$$$function__4_create+0x7d0>
100a68868:     	ldr	x8, [x25, #0x8]
100a6886c:     	ldr	x8, [x8, #0x30]
100a68870:     	mov	x0, x25
100a68874:     	blr	x8
100a68878:     	adrp	x8, 0x102610000 <__MergedGlobals.103+0x340>
100a6887c:     	add	x8, x8, #0x850
100a68880:     	ldp	x22, x1, [x8]
100a68884:     	ldr	x0, [sp, #0xd0]
100a68888:     	bl	0x10242c198 <_BINARY_OPERATION_TRUEDIV_OBJECT_OBJECT_OBJECT>
100a6888c:     	cbz	x0, 0x100a68e7c <_impl_backend$services$director_camera_route_service$$$function__4_create+0xdd4>
100a68890:     	mov	x24, x0
100a68894:     	mov	x0, x20
100a68898:     	mov	w1, #0x2                ; =2
100a6889c:     	bl	0x102416350 <_MAKE_TUPLE_EMPTY>
100a688a0:     	mov	x25, x0
100a688a4:     	str	x24, [x0, #0x18]
100a688a8:     	ldr	x8, [x26, #0x848]
100a688ac:     	ldr	x9, [x8]
100a688b0:     	add	x9, x9, #0x1
100a688b4:     	str	x9, [x8]
100a688b8:     	str	x8, [x0, #0x20]
100a688bc:     	mov	x0, x21
100a688c0:     	mov	x1, x22
100a688c4:     	mov	x2, x25
100a688c8:     	bl	0x102592904 <dyld_stub_binder+0x102592904>
100a688cc:     	ldr	x8, [x25]
100a688d0:     	subs	x8, x8, #0x1
100a688d4:     	str	x8, [x25]
100a688d8:     	b.ne	0x100a688ec <_impl_backend$services$director_camera_route_service$$$function__4_create+0x844>
100a688dc:     	ldr	x8, [x25, #0x8]
100a688e0:     	ldr	x8, [x8, #0x30]
100a688e4:     	mov	x0, x25
100a688e8:     	blr	x8
100a688ec:     	adrp	x8, 0x102610000 <__MergedGlobals.103+0x340>
100a688f0:     	add	x8, x8, #0x860
100a688f4:     	ldp	x22, x1, [x8]
100a688f8:     	ldr	x0, [sp, #0xd0]
100a688fc:     	bl	0x10242c198 <_BINARY_OPERATION_TRUEDIV_OBJECT_OBJECT_OBJECT>
100a68900:     	cbnz	x0, 0x100a68eec <_impl_backend$services$director_camera_route_service$$$function__4_create+0xe44>
100a68904:     	mov	x8, x20
100a68908:     	ldr	x9, [x8, #0x60]!
100a6890c:     	stur	x9, [x29, #-0xc0]
100a68910:     	mov	w1, #0x3a               ; =58
100a68914:     	b	0x100a68e8c <_impl_backend$services$director_camera_route_service$$$function__4_create+0xde4>
100a68918:     	mov	x24, #0x0               ; =0
100a6891c:     	mov	x25, #0x0               ; =0
100a68920:     	b	0x100a68930 <_impl_backend$services$director_camera_route_service$$$function__4_create+0x888>
100a68924:     	mov	x24, #0x0               ; =0
100a68928:     	mov	x25, #0x0               ; =0
100a6892c:     	mov	x22, #0x0               ; =0
100a68930:     	mov	x21, #0x0               ; =0
100a68934:     	mov	x28, #0x0               ; =0
100a68938:     	mov	x27, #0x0               ; =0
100a6893c:     	mov	x11, #0x0               ; =0
100a68940:     	mov	x10, #0x0               ; =0
100a68944:     	mov	x9, #0x0                ; =0
100a68948:     	ldr	q0, [x20, #0x60]
100a6894c:     	stur	q0, [x29, #-0xc0]
100a68950:     	ldr	x8, [x20, #0x70]
100a68954:     	stur	x8, [x29, #-0xb0]
100a68958:     	stp	xzr, xzr, [x20, #0x68]
100a6895c:     	str	xzr, [x20, #0x60]
100a68960:     	mov	w1, #0x33               ; =51
100a68964:     	ldur	x26, [x29, #-0xb0]
100a68968:     	str	x24, [sp, #0xd0]
100a6896c:     	cbz	x26, 0x100a689c0 <_impl_backend$services$director_camera_route_service$$$function__4_create+0x918>
100a68970:     	ldr	x8, [x26, #0x18]
100a68974:     	cmp	x8, x23
100a68978:     	b.eq	0x100a68a40 <_impl_backend$services$director_camera_route_service$$$function__4_create+0x998>
100a6897c:     	mov	x0, x23
100a68980:     	mov	x20, x25
100a68984:     	mov	x24, x22
100a68988:     	mov	x25, x28
100a6898c:     	mov	x19, x21
100a68990:     	mov	x22, x11
100a68994:     	mov	x21, x27
100a68998:     	mov	x28, x10
100a6899c:     	mov	x27, x9
100a689a0:     	bl	0x102443930 <_MAKE_TRACEBACK>
100a689a4:     	str	x26, [x0, #0x10]
100a689a8:     	ldr	x8, [x26]
100a689ac:     	add	x8, x8, #0x1
100a689b0:     	str	x8, [x26]
100a689b4:     	ldur	x8, [x29, #-0xb0]
100a689b8:     	cbnz	x8, 0x100a689f0 <_impl_backend$services$director_camera_route_service$$$function__4_create+0x948>
100a689bc:     	b	0x100a68a18 <_impl_backend$services$director_camera_route_service$$$function__4_create+0x970>
100a689c0:     	mov	x0, x23
100a689c4:     	mov	x20, x25
100a689c8:     	mov	x24, x22
100a689cc:     	mov	x25, x28
100a689d0:     	mov	x19, x21
100a689d4:     	mov	x22, x11
100a689d8:     	mov	x21, x27
100a689dc:     	mov	x28, x10
100a689e0:     	mov	x27, x9
100a689e4:     	bl	0x102443930 <_MAKE_TRACEBACK>
100a689e8:     	ldur	x8, [x29, #-0xb0]
100a689ec:     	cbz	x8, 0x100a68a18 <_impl_backend$services$director_camera_route_service$$$function__4_create+0x970>
100a689f0:     	ldr	x9, [x8]
100a689f4:     	subs	x9, x9, #0x1
100a689f8:     	str	x9, [x8]
100a689fc:     	b.ne	0x100a68a18 <_impl_backend$services$director_camera_route_service$$$function__4_create+0x970>
100a68a00:     	ldr	x9, [x8, #0x8]
100a68a04:     	ldr	x9, [x9, #0x30]
100a68a08:     	mov	x26, x0
100a68a0c:     	mov	x0, x8
100a68a10:     	blr	x9
100a68a14:     	mov	x0, x26
100a68a18:     	stur	x0, [x29, #-0xb0]
100a68a1c:     	mov	x9, x27
100a68a20:     	mov	x10, x28
100a68a24:     	mov	x27, x21
100a68a28:     	mov	x11, x22
100a68a2c:     	mov	x21, x19
100a68a30:     	mov	x28, x25
100a68a34:     	mov	x22, x24
100a68a38:     	mov	x25, x20
100a68a3c:     	ldr	x24, [sp, #0xd0]
100a68a40:     	stp	x25, x24, [sp, #0x50]
100a68a44:     	mov	x20, x25
100a68a48:     	mov	x24, x22
100a68a4c:     	stp	x21, x22, [sp, #0x40]
100a68a50:     	mov	x19, x21
100a68a54:     	mov	x25, x28
100a68a58:     	stp	x27, x28, [sp, #0x30]
100a68a5c:     	mov	x21, x27
100a68a60:     	mov	x22, x11
100a68a64:     	stp	x10, x11, [sp, #0x20]
100a68a68:     	mov	x28, x10
100a68a6c:     	ldr	x26, [sp, #0xc8]
100a68a70:     	ldr	x8, [sp, #0xe8]
100a68a74:     	stp	x8, x26, [sp, #0x10]
100a68a78:     	adrp	x1, 0x10259a000 <dyld_stub_binder+0x10259a000>
100a68a7c:     	add	x1, x1, #0x6fa
100a68a80:     	mov	x27, x9
100a68a84:     	ldr	x8, [sp, #0xd8]
100a68a88:     	stp	x8, x9, [sp]
100a68a8c:     	mov	x0, x23
100a68a90:     	bl	0x102408294 <_Nuitka_Frame_AttachLocals>
100a68a94:     	adrp	x9, 0x102610000 <__MergedGlobals.103+0x340>
100a68a98:     	ldr	x0, [x9, #0x618]
100a68a9c:     	cmp	x23, x0
100a68aa0:     	b.ne	0x100a68ac8 <_impl_backend$services$director_camera_route_service$$$function__4_create+0xa20>
100a68aa4:     	ldr	x8, [x0]
100a68aa8:     	subs	x8, x8, #0x1
100a68aac:     	str	x8, [x0]
100a68ab0:     	b.ne	0x100a68ac4 <_impl_backend$services$director_camera_route_service$$$function__4_create+0xa1c>
100a68ab4:     	ldr	x8, [x0, #0x8]
100a68ab8:     	ldr	x8, [x8, #0x30]
100a68abc:     	blr	x8
100a68ac0:     	adrp	x9, 0x102610000 <__MergedGlobals.103+0x340>
100a68ac4:     	str	xzr, [x9, #0x618]
100a68ac8:     	ldr	x8, [sp, #0xe0]
100a68acc:     	ldr	x8, [x8, #0x38]
100a68ad0:     	ldr	x9, [x8, #0x8]
100a68ad4:     	ldp	x23, x9, [x9, #0x28]
100a68ad8:     	str	x9, [x8, #0x8]
100a68adc:     	mov	w8, #-0x1               ; =-1
100a68ae0:     	str	w8, [x23, #0x40]
100a68ae4:     	ldr	x0, [x23, #0x10]
100a68ae8:     	cbz	x0, 0x100a68b00 <_impl_backend$services$director_camera_route_service$$$function__4_create+0xa58>
100a68aec:     	str	xzr, [x23, #0x10]
100a68af0:     	ldr	x8, [x0]
100a68af4:     	subs	x8, x8, #0x1
100a68af8:     	str	x8, [x0]
100a68afc:     	b.eq	0x100a68b7c <_impl_backend$services$director_camera_route_service$$$function__4_create+0xad4>
100a68b00:     	ldr	x8, [x23]
100a68b04:     	subs	x8, x8, #0x1
100a68b08:     	str	x8, [x23]
100a68b0c:     	b.ne	0x100a68b20 <_impl_backend$services$director_camera_route_service$$$function__4_create+0xa78>
100a68b10:     	ldr	x8, [x23, #0x8]
100a68b14:     	ldr	x8, [x8, #0x30]
100a68b18:     	mov	x0, x23
100a68b1c:     	blr	x8
100a68b20:     	str	xzr, [x23, #0x88]
100a68b24:     	ldur	q0, [x29, #-0xc0]
100a68b28:     	str	q0, [sp, #0xf0]
100a68b2c:     	ldur	x8, [x29, #-0xb0]
100a68b30:     	str	x8, [sp, #0x100]
100a68b34:     	stp	xzr, xzr, [x29, #-0xc0]
100a68b38:     	stur	xzr, [x29, #-0xb0]
100a68b3c:     	cbz	x27, 0x100a68b50 <_impl_backend$services$director_camera_route_service$$$function__4_create+0xaa8>
100a68b40:     	ldr	x8, [x27]
100a68b44:     	subs	x8, x8, #0x1
100a68b48:     	str	x8, [x27]
100a68b4c:     	b.eq	0x100a68b9c <_impl_backend$services$director_camera_route_service$$$function__4_create+0xaf4>
100a68b50:     	ldr	x0, [sp, #0xe8]
100a68b54:     	ldr	x8, [x0]
100a68b58:     	subs	x8, x8, #0x1
100a68b5c:     	str	x8, [x0]
100a68b60:     	b.eq	0x100a68bc0 <_impl_backend$services$director_camera_route_service$$$function__4_create+0xb18>
100a68b64:     	ldr	x8, [x26]
100a68b68:     	subs	x8, x8, #0x1
100a68b6c:     	str	x8, [x26]
100a68b70:     	b.eq	0x100a68bdc <_impl_backend$services$director_camera_route_service$$$function__4_create+0xb34>
100a68b74:     	cbnz	x28, 0x100a68bf0 <_impl_backend$services$director_camera_route_service$$$function__4_create+0xb48>
100a68b78:     	b	0x100a68c10 <_impl_backend$services$director_camera_route_service$$$function__4_create+0xb68>
100a68b7c:     	ldr	x8, [x0, #0x8]
100a68b80:     	ldr	x8, [x8, #0x30]
100a68b84:     	blr	x8
100a68b88:     	ldr	x8, [x23]
100a68b8c:     	subs	x8, x8, #0x1
100a68b90:     	str	x8, [x23]
100a68b94:     	b.ne	0x100a68b20 <_impl_backend$services$director_camera_route_service$$$function__4_create+0xa78>
100a68b98:     	b	0x100a68b10 <_impl_backend$services$director_camera_route_service$$$function__4_create+0xa68>
100a68b9c:     	ldr	x8, [x27, #0x8]
100a68ba0:     	ldr	x8, [x8, #0x30]
100a68ba4:     	mov	x0, x27
100a68ba8:     	blr	x8
100a68bac:     	ldr	x0, [sp, #0xe8]
100a68bb0:     	ldr	x8, [x0]
100a68bb4:     	subs	x8, x8, #0x1
100a68bb8:     	str	x8, [x0]
100a68bbc:     	b.ne	0x100a68b64 <_impl_backend$services$director_camera_route_service$$$function__4_create+0xabc>
100a68bc0:     	ldr	x8, [x0, #0x8]
100a68bc4:     	ldr	x8, [x8, #0x30]
100a68bc8:     	blr	x8
100a68bcc:     	ldr	x8, [x26]
100a68bd0:     	subs	x8, x8, #0x1
100a68bd4:     	str	x8, [x26]
100a68bd8:     	b.ne	0x100a68b74 <_impl_backend$services$director_camera_route_service$$$function__4_create+0xacc>
100a68bdc:     	ldr	x8, [x26, #0x8]
100a68be0:     	ldr	x8, [x8, #0x30]
100a68be4:     	mov	x0, x26
100a68be8:     	blr	x8
100a68bec:     	cbz	x28, 0x100a68c10 <_impl_backend$services$director_camera_route_service$$$function__4_create+0xb68>
100a68bf0:     	ldr	x8, [x28]
100a68bf4:     	subs	x8, x8, #0x1
100a68bf8:     	str	x8, [x28]
100a68bfc:     	b.ne	0x100a68c10 <_impl_backend$services$director_camera_route_service$$$function__4_create+0xb68>
100a68c00:     	ldr	x8, [x28, #0x8]
100a68c04:     	ldr	x8, [x8, #0x30]
100a68c08:     	mov	x0, x28
100a68c0c:     	blr	x8
100a68c10:     	cbz	x22, 0x100a68c34 <_impl_backend$services$director_camera_route_service$$$function__4_create+0xb8c>
100a68c14:     	ldr	x8, [x22]
100a68c18:     	subs	x8, x8, #0x1
100a68c1c:     	str	x8, [x22]
100a68c20:     	b.ne	0x100a68c34 <_impl_backend$services$director_camera_route_service$$$function__4_create+0xb8c>
100a68c24:     	ldr	x8, [x22, #0x8]
100a68c28:     	ldr	x8, [x8, #0x30]
100a68c2c:     	mov	x0, x22
100a68c30:     	blr	x8
100a68c34:     	cbz	x21, 0x100a68c58 <_impl_backend$services$director_camera_route_service$$$function__4_create+0xbb0>
100a68c38:     	ldr	x8, [x21]
100a68c3c:     	subs	x8, x8, #0x1
100a68c40:     	str	x8, [x21]
100a68c44:     	b.ne	0x100a68c58 <_impl_backend$services$director_camera_route_service$$$function__4_create+0xbb0>
100a68c48:     	ldr	x8, [x21, #0x8]
100a68c4c:     	ldr	x8, [x8, #0x30]
100a68c50:     	mov	x0, x21
100a68c54:     	blr	x8
100a68c58:     	cbz	x25, 0x100a68c7c <_impl_backend$services$director_camera_route_service$$$function__4_create+0xbd4>
100a68c5c:     	ldr	x8, [x25]
100a68c60:     	subs	x8, x8, #0x1
100a68c64:     	str	x8, [x25]
100a68c68:     	b.ne	0x100a68c7c <_impl_backend$services$director_camera_route_service$$$function__4_create+0xbd4>
100a68c6c:     	ldr	x8, [x25, #0x8]
100a68c70:     	ldr	x8, [x8, #0x30]
100a68c74:     	mov	x0, x25
100a68c78:     	blr	x8
100a68c7c:     	cbz	x19, 0x100a68ca0 <_impl_backend$services$director_camera_route_service$$$function__4_create+0xbf8>
100a68c80:     	ldr	x8, [x19]
100a68c84:     	subs	x8, x8, #0x1
100a68c88:     	str	x8, [x19]
100a68c8c:     	b.ne	0x100a68ca0 <_impl_backend$services$director_camera_route_service$$$function__4_create+0xbf8>
100a68c90:     	ldr	x8, [x19, #0x8]
100a68c94:     	ldr	x8, [x8, #0x30]
100a68c98:     	mov	x0, x19
100a68c9c:     	blr	x8
100a68ca0:     	cbz	x24, 0x100a68cc4 <_impl_backend$services$director_camera_route_service$$$function__4_create+0xc1c>
100a68ca4:     	ldr	x8, [x24]
100a68ca8:     	subs	x8, x8, #0x1
100a68cac:     	str	x8, [x24]
100a68cb0:     	b.ne	0x100a68cc4 <_impl_backend$services$director_camera_route_service$$$function__4_create+0xc1c>
100a68cb4:     	ldr	x8, [x24, #0x8]
100a68cb8:     	ldr	x8, [x8, #0x30]
100a68cbc:     	mov	x0, x24
100a68cc0:     	blr	x8
100a68cc4:     	cbz	x20, 0x100a68ce8 <_impl_backend$services$director_camera_route_service$$$function__4_create+0xc40>
100a68cc8:     	ldr	x8, [x20]
100a68ccc:     	subs	x8, x8, #0x1
100a68cd0:     	str	x8, [x20]
100a68cd4:     	b.ne	0x100a68ce8 <_impl_backend$services$director_camera_route_service$$$function__4_create+0xc40>
100a68cd8:     	ldr	x8, [x20, #0x8]
100a68cdc:     	ldr	x8, [x8, #0x30]
100a68ce0:     	mov	x0, x20
100a68ce4:     	blr	x8
100a68ce8:     	ldr	x20, [sp, #0xe0]
100a68cec:     	ldr	x0, [sp, #0xd0]
100a68cf0:     	cbz	x0, 0x100a68d10 <_impl_backend$services$director_camera_route_service$$$function__4_create+0xc68>
100a68cf4:     	ldr	x8, [x0]
100a68cf8:     	subs	x8, x8, #0x1
100a68cfc:     	str	x8, [x0]
100a68d00:     	b.ne	0x100a68d10 <_impl_backend$services$director_camera_route_service$$$function__4_create+0xc68>
100a68d04:     	ldr	x8, [x0, #0x8]
100a68d08:     	ldr	x8, [x8, #0x30]
100a68d0c:     	blr	x8
100a68d10:     	ldr	q0, [sp, #0xf0]
100a68d14:     	stur	q0, [x29, #-0xc0]
100a68d18:     	ldr	x8, [sp, #0x100]
100a68d1c:     	stur	x8, [x29, #-0xb0]
100a68d20:     	ldr	x0, [sp, #0xd8]
100a68d24:     	ldr	x8, [x0]
100a68d28:     	subs	x8, x8, #0x1
100a68d2c:     	str	x8, [x0]
100a68d30:     	b.ne	0x100a68d40 <_impl_backend$services$director_camera_route_service$$$function__4_create+0xc98>
100a68d34:     	ldr	x8, [x0, #0x8]
100a68d38:     	ldr	x8, [x8, #0x30]
100a68d3c:     	blr	x8
100a68d40:     	ldur	x8, [x29, #-0xb0]
100a68d44:     	ldp	x0, x21, [x20, #0x60]
100a68d48:     	ldr	x19, [x20, #0x70]
100a68d4c:     	ldur	q0, [x29, #-0xc0]
100a68d50:     	str	q0, [x20, #0x60]
100a68d54:     	str	x8, [x20, #0x70]
100a68d58:     	cbz	x0, 0x100a68d78 <_impl_backend$services$director_camera_route_service$$$function__4_create+0xcd0>
100a68d5c:     	ldr	x8, [x0]
100a68d60:     	subs	x8, x8, #0x1
100a68d64:     	str	x8, [x0]
100a68d68:     	b.ne	0x100a68d78 <_impl_backend$services$director_camera_route_service$$$function__4_create+0xcd0>
100a68d6c:     	ldr	x8, [x0, #0x8]
100a68d70:     	ldr	x8, [x8, #0x30]
100a68d74:     	blr	x8
100a68d78:     	cbz	x21, 0x100a68d9c <_impl_backend$services$director_camera_route_service$$$function__4_create+0xcf4>
100a68d7c:     	ldr	x8, [x21]
100a68d80:     	subs	x8, x8, #0x1
100a68d84:     	str	x8, [x21]
100a68d88:     	b.ne	0x100a68d9c <_impl_backend$services$director_camera_route_service$$$function__4_create+0xcf4>
100a68d8c:     	ldr	x8, [x21, #0x8]
100a68d90:     	ldr	x8, [x8, #0x30]
100a68d94:     	mov	x0, x21
100a68d98:     	blr	x8
100a68d9c:     	mov	x26, #0x0               ; =0
100a68da0:     	cbz	x19, 0x100a68dc4 <_impl_backend$services$director_camera_route_service$$$function__4_create+0xd1c>
100a68da4:     	ldr	x8, [x19]
100a68da8:     	subs	x8, x8, #0x1
100a68dac:     	str	x8, [x19]
100a68db0:     	b.ne	0x100a68dc4 <_impl_backend$services$director_camera_route_service$$$function__4_create+0xd1c>
100a68db4:     	ldr	x8, [x19, #0x8]
100a68db8:     	ldr	x8, [x8, #0x30]
100a68dbc:     	mov	x0, x19
100a68dc0:     	blr	x8
100a68dc4:     	ldur	x8, [x29, #-0x60]
100a68dc8:     	adrp	x9, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100a68dcc:     	ldr	x9, [x9, #0x10]
100a68dd0:     	ldr	x9, [x9]
100a68dd4:     	cmp	x9, x8
100a68dd8:     	b.ne	0x100a6963c <_impl_backend$services$director_camera_route_service$$$function__4_create+0x1594>
100a68ddc:     	mov	x0, x26
100a68de0:     	add	sp, sp, #0x280
100a68de4:     	ldp	x29, x30, [sp, #0x50]
100a68de8:     	ldp	x20, x19, [sp, #0x40]
100a68dec:     	ldp	x22, x21, [sp, #0x30]
100a68df0:     	ldp	x24, x23, [sp, #0x20]
100a68df4:     	ldp	x26, x25, [sp, #0x10]
100a68df8:     	ldp	x28, x27, [sp], #0x60
100a68dfc:     	ret
100a68e00:     	mov	x24, #0x0               ; =0
100a68e04:     	mov	x25, #0x0               ; =0
100a68e08:     	mov	x22, #0x0               ; =0
100a68e0c:     	mov	x28, #0x0               ; =0
100a68e10:     	mov	x27, #0x0               ; =0
100a68e14:     	mov	x11, #0x0               ; =0
100a68e18:     	mov	x10, #0x0               ; =0
100a68e1c:     	ldr	q0, [x20, #0x60]
100a68e20:     	stur	q0, [x29, #-0xc0]
100a68e24:     	ldr	x8, [x20, #0x70]
100a68e28:     	stur	x8, [x29, #-0xb0]
100a68e2c:     	stp	xzr, xzr, [x20, #0x68]
100a68e30:     	str	xzr, [x20, #0x60]
100a68e34:     	mov	w1, #0x35               ; =53
100a68e38:     	ldr	x9, [sp, #0xd0]
100a68e3c:     	b	0x100a68964 <_impl_backend$services$director_camera_route_service$$$function__4_create+0x8bc>
100a68e40:     	mov	x8, x20
100a68e44:     	ldr	x9, [x8, #0x60]!
100a68e48:     	stur	x9, [x29, #-0xc0]
100a68e4c:     	mov	w1, #0x36               ; =54
100a68e50:     	b	0x100a68e8c <_impl_backend$services$director_camera_route_service$$$function__4_create+0xde4>
100a68e54:     	mov	x8, x20
100a68e58:     	ldr	x9, [x8, #0x60]!
100a68e5c:     	stur	x9, [x29, #-0xc0]
100a68e60:     	mov	w1, #0x37               ; =55
100a68e64:     	b	0x100a68e8c <_impl_backend$services$director_camera_route_service$$$function__4_create+0xde4>
100a68e68:     	mov	x8, x20
100a68e6c:     	ldr	x9, [x8, #0x60]!
100a68e70:     	stur	x9, [x29, #-0xc0]
100a68e74:     	mov	w1, #0x38               ; =56
100a68e78:     	b	0x100a68e8c <_impl_backend$services$director_camera_route_service$$$function__4_create+0xde4>
100a68e7c:     	mov	x8, x20
100a68e80:     	ldr	x9, [x8, #0x60]!
100a68e84:     	stur	x9, [x29, #-0xc0]
100a68e88:     	mov	w1, #0x39               ; =57
100a68e8c:     	ldp	x9, x10, [x20, #0x68]
100a68e90:     	stp	x9, x10, [x29, #-0xb8]
100a68e94:     	stp	xzr, xzr, [x8, #0x8]
100a68e98:     	str	xzr, [x8]
100a68e9c:     	ldr	x8, [x21]
100a68ea0:     	subs	x8, x8, #0x1
100a68ea4:     	str	x8, [x21]
100a68ea8:     	b.ne	0x100a68ec4 <_impl_backend$services$director_camera_route_service$$$function__4_create+0xe1c>
100a68eac:     	ldr	x8, [x21, #0x8]
100a68eb0:     	ldr	x8, [x8, #0x30]
100a68eb4:     	mov	x0, x21
100a68eb8:     	mov	x21, x1
100a68ebc:     	blr	x8
100a68ec0:     	mov	x1, x21
100a68ec4:     	mov	x24, #0x0               ; =0
100a68ec8:     	mov	x25, #0x0               ; =0
100a68ecc:     	mov	x22, #0x0               ; =0
100a68ed0:     	mov	x21, #0x0               ; =0
100a68ed4:     	mov	x28, #0x0               ; =0
100a68ed8:     	mov	x27, #0x0               ; =0
100a68edc:     	mov	x11, #0x0               ; =0
100a68ee0:     	mov	x10, #0x0               ; =0
100a68ee4:     	ldr	x9, [sp, #0xd0]
100a68ee8:     	b	0x100a68964 <_impl_backend$services$director_camera_route_service$$$function__4_create+0x8bc>
100a68eec:     	mov	x25, x0
100a68ef0:     	mov	x0, x20
100a68ef4:     	mov	w1, #0x2                ; =2
100a68ef8:     	bl	0x102416350 <_MAKE_TUPLE_EMPTY>
100a68efc:     	mov	x24, x0
100a68f00:     	str	x25, [x0, #0x18]
100a68f04:     	ldr	x8, [x26, #0x848]
100a68f08:     	ldr	x9, [x8]
100a68f0c:     	add	x9, x9, #0x1
100a68f10:     	str	x9, [x8]
100a68f14:     	str	x8, [x0, #0x20]
100a68f18:     	mov	x0, x21
100a68f1c:     	mov	x1, x22
100a68f20:     	mov	x2, x24
100a68f24:     	bl	0x102592904 <dyld_stub_binder+0x102592904>
100a68f28:     	ldr	x8, [x24]
100a68f2c:     	subs	x8, x8, #0x1
100a68f30:     	str	x8, [x24]
100a68f34:     	b.ne	0x100a68f48 <_impl_backend$services$director_camera_route_service$$$function__4_create+0xea0>
100a68f38:     	ldr	x8, [x24, #0x8]
100a68f3c:     	ldr	x8, [x8, #0x30]
100a68f40:     	mov	x0, x24
100a68f44:     	blr	x8
100a68f48:     	ldr	x8, [sp, #0xe8]
100a68f4c:     	ldr	x0, [x8, #0x10]
100a68f50:     	str	x21, [x8, #0x10]
100a68f54:     	cbz	x0, 0x100a68f7c <_impl_backend$services$director_camera_route_service$$$function__4_create+0xed4>
100a68f58:     	ldr	x8, [x0]
100a68f5c:     	subs	x8, x8, #0x1
100a68f60:     	str	x8, [x0]
100a68f64:     	b.ne	0x100a68f7c <_impl_backend$services$director_camera_route_service$$$function__4_create+0xed4>
100a68f68:     	ldr	x8, [x0, #0x8]
100a68f6c:     	ldr	x8, [x8, #0x30]
100a68f70:     	blr	x8
100a68f74:     	ldr	x8, [sp, #0xe8]
100a68f78:     	ldr	x21, [x8, #0x10]
100a68f7c:     	mov	x0, x20
100a68f80:     	mov	x1, x21
100a68f84:     	bl	0x10240df2c <_DICT_ITERVALUES>
100a68f88:     	mov	x22, x0
100a68f8c:     	bl	0x1024b18bc <_MAKE_ITERATOR>
100a68f90:     	mov	x21, x0
100a68f94:     	ldr	x8, [x22]
100a68f98:     	subs	x8, x8, #0x1
100a68f9c:     	str	x8, [x22]
100a68fa0:     	b.ne	0x100a68fb4 <_impl_backend$services$director_camera_route_service$$$function__4_create+0xf0c>
100a68fa4:     	ldr	x8, [x22, #0x8]
100a68fa8:     	ldr	x8, [x8, #0x30]
100a68fac:     	mov	x0, x22
100a68fb0:     	blr	x8
100a68fb4:     	cbz	x21, 0x100a690a4 <_impl_backend$services$director_camera_route_service$$$function__4_create+0xffc>
100a68fb8:     	mov	x0, x21
100a68fbc:     	bl	0x1024089e8 <_Nuitka_Cell_New0>
100a68fc0:     	stur	x0, [x29, #-0x80]
100a68fc4:     	adrp	x8, 0x1025d1000 <_global_constants+0x88>
100a68fc8:     	ldr	x1, [x8, #0xc20]
100a68fcc:     	adrp	x8, 0x102610000 <__MergedGlobals.103+0x340>
100a68fd0:     	add	x8, x8, #0x568
100a68fd4:     	ldr	x2, [x8, #0x258]
100a68fd8:     	ldr	x3, [x8, #0x500]
100a68fdc:     	ldr	x4, [x8]
100a68fe0:     	adrp	x0, 0x100a6d000 <_MAKE_FUNCTION_backend$services$director_camera_route_service$$$function__4_create$$$function__4_do_POST+0x14>
100a68fe4:     	add	x0, x0, #0x570
100a68fe8:     	sub	x5, x29, #0x80
100a68fec:     	mov	w6, #0x1                ; =1
100a68ff0:     	mov	w7, #0x4d8              ; =1240
100a68ff4:     	bl	0x102405f44 <_Nuitka_Generator_New>
100a68ff8:     	mov	x22, x0
100a68ffc:     	ldr	x8, [x21]
100a69000:     	subs	x8, x8, #0x1
100a69004:     	str	x8, [x21]
100a69008:     	b.ne	0x100a6901c <_impl_backend$services$director_camera_route_service$$$function__4_create+0xf74>
100a6900c:     	ldr	x8, [x21, #0x8]
100a69010:     	ldr	x8, [x8, #0x30]
100a69014:     	mov	x0, x21
100a69018:     	blr	x8
100a6901c:     	mov	x0, x20
100a69020:     	mov	x1, x22
100a69024:     	bl	0x10256facc <_BUILTIN_ANY>
100a69028:     	mov	x21, x0
100a6902c:     	ldr	x8, [x22]
100a69030:     	subs	x8, x8, #0x1
100a69034:     	str	x8, [x22]
100a69038:     	b.ne	0x100a6904c <_impl_backend$services$director_camera_route_service$$$function__4_create+0xfa4>
100a6903c:     	ldr	x8, [x22, #0x8]
100a69040:     	ldr	x8, [x8, #0x30]
100a69044:     	mov	x0, x22
100a69048:     	blr	x8
100a6904c:     	cbz	x21, 0x100a690a4 <_impl_backend$services$director_camera_route_service$$$function__4_create+0xffc>
100a69050:     	cmp	x21, x27
100a69054:     	str	x23, [sp, #0xc0]
100a69058:     	b.eq	0x100a69138 <_impl_backend$services$director_camera_route_service$$$function__4_create+0x1090>
100a6905c:     	mov	w22, #0x0               ; =0
100a69060:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100a69064:     	ldr	x8, [x8, #0x380]
100a69068:     	cmp	x21, x8
100a6906c:     	b.eq	0x100a6913c <_impl_backend$services$director_camera_route_service$$$function__4_create+0x1094>
100a69070:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100a69074:     	ldr	x8, [x8, #0x388]
100a69078:     	cmp	x21, x8
100a6907c:     	b.eq	0x100a6913c <_impl_backend$services$director_camera_route_service$$$function__4_create+0x1094>
100a69080:     	ldr	x8, [x21, #0x8]
100a69084:     	ldr	x9, [x8, #0x60]
100a69088:     	cbz	x9, 0x100a690f8 <_impl_backend$services$director_camera_route_service$$$function__4_create+0x1050>
100a6908c:     	ldr	x9, [x9, #0x48]
100a69090:     	cbz	x9, 0x100a690f8 <_impl_backend$services$director_camera_route_service$$$function__4_create+0x1050>
100a69094:     	mov	x0, x21
100a69098:     	blr	x9
100a6909c:     	sxtw	x0, w0
100a690a0:     	b	0x100a6912c <_impl_backend$services$director_camera_route_service$$$function__4_create+0x1084>
100a690a4:     	mov	x24, #0x0               ; =0
100a690a8:     	mov	x25, #0x0               ; =0
100a690ac:     	mov	x22, #0x0               ; =0
100a690b0:     	mov	x28, #0x0               ; =0
100a690b4:     	mov	x27, #0x0               ; =0
100a690b8:     	mov	x11, #0x0               ; =0
100a690bc:     	mov	x10, #0x0               ; =0
100a690c0:     	ldr	q0, [x20, #0x60]
100a690c4:     	stur	q0, [x29, #-0xc0]
100a690c8:     	ldr	x8, [x20, #0x70]
100a690cc:     	stur	x8, [x29, #-0xb0]
100a690d0:     	stp	xzr, xzr, [x20, #0x68]
100a690d4:     	str	xzr, [x20, #0x60]
100a690d8:     	mov	w1, #0x3c               ; =60
100a690dc:     	ldr	x9, [sp, #0xd0]
100a690e0:     	b	0x100a68964 <_impl_backend$services$director_camera_route_service$$$function__4_create+0x8bc>
100a690e4:     	ldr	x2, [x19, #0xa0]
100a690e8:     	sub	x1, x29, #0xc0
100a690ec:     	mov	x0, x20
100a690f0:     	bl	0x10256ea78 <_RAISE_CURRENT_EXCEPTION_NAME_ERROR>
100a690f4:     	b	0x100a683f0 <_impl_backend$services$director_camera_route_service$$$function__4_create+0x348>
100a690f8:     	ldr	x9, [x8, #0x70]
100a690fc:     	cbz	x9, 0x100a69114 <_impl_backend$services$director_camera_route_service$$$function__4_create+0x106c>
100a69100:     	ldr	x9, [x9]
100a69104:     	cbz	x9, 0x100a69114 <_impl_backend$services$director_camera_route_service$$$function__4_create+0x106c>
100a69108:     	mov	x0, x21
100a6910c:     	blr	x9
100a69110:     	b	0x100a6912c <_impl_backend$services$director_camera_route_service$$$function__4_create+0x1084>
100a69114:     	ldr	x8, [x8, #0x68]
100a69118:     	cbz	x8, 0x100a69138 <_impl_backend$services$director_camera_route_service$$$function__4_create+0x1090>
100a6911c:     	ldr	x8, [x8]
100a69120:     	cbz	x8, 0x100a69138 <_impl_backend$services$director_camera_route_service$$$function__4_create+0x1090>
100a69124:     	mov	x0, x21
100a69128:     	blr	x8
100a6912c:     	cmp	x0, #0x0
100a69130:     	cset	w22, gt
100a69134:     	b	0x100a6913c <_impl_backend$services$director_camera_route_service$$$function__4_create+0x1094>
100a69138:     	mov	w22, #0x1               ; =1
100a6913c:     	ldr	x8, [x21]
100a69140:     	subs	x8, x8, #0x1
100a69144:     	str	x8, [x21]
100a69148:     	b.ne	0x100a6915c <_impl_backend$services$director_camera_route_service$$$function__4_create+0x10b4>
100a6914c:     	ldr	x8, [x21, #0x8]
100a69150:     	ldr	x8, [x8, #0x30]
100a69154:     	mov	x0, x21
100a69158:     	blr	x8
100a6915c:     	cbz	w22, 0x100a691a4 <_impl_backend$services$director_camera_route_service$$$function__4_create+0x10fc>
100a69160:     	adrp	x8, 0x102610000 <__MergedGlobals.103+0x340>
100a69164:     	ldr	x2, [x8, #0x870]
100a69168:     	mov	w8, #0x3d               ; =61
100a6916c:     	ldr	x23, [sp, #0xc0]
100a69170:     	str	w8, [x23, #0x28]
100a69174:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100a69178:     	ldr	x8, [x8, #0x1e8]
100a6917c:     	ldr	x1, [x8]
100a69180:     	ldr	x19, [sp, #0xe0]
100a69184:     	mov	x0, x19
100a69188:     	bl	0x10256a528 <_CALL_FUNCTION_WITH_SINGLE_ARG>
100a6918c:     	stur	x0, [x29, #-0xc0]
100a69190:     	sub	x1, x29, #0xc0
100a69194:     	mov	x0, x19
100a69198:     	bl	0x102413e7c <_RAISE_EXCEPTION_WITH_TYPE>
100a6919c:     	mov	w1, #0x3d               ; =61
100a691a0:     	b	0x100a68ec4 <_impl_backend$services$director_camera_route_service$$$function__4_create+0xe1c>
100a691a4:     	ldr	x8, [sp, #0xc8]
100a691a8:     	ldr	x0, [x8, #0x10]
100a691ac:     	ldr	x9, [sp, #0xd8]
100a691b0:     	str	x9, [x8, #0x10]
100a691b4:     	ldr	x8, [x9]
100a691b8:     	add	x8, x8, #0x1
100a691bc:     	str	x8, [x9]
100a691c0:     	cbz	x0, 0x100a691e0 <_impl_backend$services$director_camera_route_service$$$function__4_create+0x1138>
100a691c4:     	ldr	x8, [x0]
100a691c8:     	subs	x8, x8, #0x1
100a691cc:     	str	x8, [x0]
100a691d0:     	b.ne	0x100a691e0 <_impl_backend$services$director_camera_route_service$$$function__4_create+0x1138>
100a691d4:     	ldr	x8, [x0, #0x8]
100a691d8:     	ldr	x8, [x8, #0x30]
100a691dc:     	blr	x8
100a691e0:     	adrp	x8, 0x1025d1000 <_global_constants+0x88>
100a691e4:     	ldr	x0, [x8, #0xc28]
100a691e8:     	ldr	x21, [x0, #0x20]
100a691ec:     	ldrb	w8, [x21, #0xa]
100a691f0:     	cbz	w8, 0x100a69b28 <_impl_backend$services$director_camera_route_service$$$function__4_create+0x1a80>
100a691f4:     	ldr	w8, [x21, #0xc]
100a691f8:     	cbnz	w8, 0x100a69210 <_impl_backend$services$director_camera_route_service$$$function__4_create+0x1168>
100a691fc:     	adrp	x9, 0x1025c9000 <__MergedGlobals+0x9c>
100a69200:     	ldr	w8, [x9, #0xcc0]
100a69204:     	add	w10, w8, #0x1
100a69208:     	str	w10, [x9, #0xcc0]
100a6920c:     	str	w8, [x21, #0xc]
100a69210:     	adrp	x9, 0x1025c9000 <__MergedGlobals+0x9c>
100a69214:     	ldr	w10, [x9, #0xcd8]
100a69218:     	cmp	w8, w10
100a6921c:     	b.ne	0x100a6922c <_impl_backend$services$director_camera_route_service$$$function__4_create+0x1184>
100a69220:     	adrp	x8, 0x102610000 <__MergedGlobals.103+0x340>
100a69224:     	ldr	x0, [x8, #0x638]
100a69228:     	b	0x100a6924c <_impl_backend$services$director_camera_route_service$$$function__4_create+0x11a4>
100a6922c:     	str	w8, [x9, #0xcd8]
100a69230:     	adrp	x22, 0x102610000 <__MergedGlobals.103+0x340>
100a69234:     	add	x22, x22, #0x638
100a69238:     	ldr	x1, [x22, #0x240]
100a6923c:     	ldr	x2, [x1, #0x18]
100a69240:     	mov	x0, x21
100a69244:     	bl	0x10240ecb4 <_Nuitka_Py_unicodekeys_lookup_unicode>
100a69248:     	str	x0, [x22]
100a6924c:     	tbnz	x0, #0x3f, 0x100a69b68 <_impl_backend$services$director_camera_route_service$$$function__4_create+0x1ac0>
100a69250:     	ldrb	w8, [x21, #0x9]
100a69254:     	mov	w9, #0x1                ; =1
100a69258:     	lsl	x8, x9, x8
100a6925c:     	add	x8, x21, x8
100a69260:     	add	x24, x8, #0x20
100a69264:     	add	x8, x24, x0, lsl #4
100a69268:     	ldr	x22, [x8, #0x8]
100a6926c:     	cbz	x22, 0x100a69b3c <_impl_backend$services$director_camera_route_service$$$function__4_create+0x1a94>
100a69270:     	ldr	x20, [sp, #0xe0]
100a69274:     	mov	x0, x20
100a69278:     	mov	w1, #0x1                ; =1
100a6927c:     	bl	0x102416350 <_MAKE_TUPLE_EMPTY>
100a69280:     	mov	x24, x0
100a69284:     	ldr	x8, [x22]
100a69288:     	add	x8, x8, #0x1
100a6928c:     	str	x8, [x22]
100a69290:     	str	x22, [x0, #0x18]
100a69294:     	ldr	x8, [x0]
100a69298:     	add	x8, x8, #0x1
100a6929c:     	str	x8, [x0]
100a692a0:     	stur	x0, [x29, #-0x80]
100a692a4:     	sub	x1, x29, #0x80
100a692a8:     	mov	x0, x20
100a692ac:     	bl	0x102489998 <_impl___main__$$$helper_function__mro_entries_conversion>
100a692b0:     	mov	x22, x0
100a692b4:     	cbz	x0, 0x100a69328 <_impl_backend$services$director_camera_route_service$$$function__4_create+0x1280>
100a692b8:     	mov	x0, x20
100a692bc:     	bl	0x10240c230 <_MAKE_DICT_EMPTY>
100a692c0:     	str	x0, [sp, #0xb8]
100a692c4:     	mov	x0, x22
100a692c8:     	bl	0x100a66378 <_CHECK_IF_TRUE>
100a692cc:     	cbz	w0, 0x100a6935c <_impl_backend$services$director_camera_route_service$$$function__4_create+0x12b4>
100a692d0:     	cmn	w0, #0x1
100a692d4:     	b.eq	0x100a69350 <_impl_backend$services$director_camera_route_service$$$function__4_create+0x12a8>
100a692d8:     	ldr	x2, [x19, #0x10]
100a692dc:     	ldr	x0, [sp, #0xe0]
100a692e0:     	mov	x1, x22
100a692e4:     	mov	x3, #0x0                ; =0
100a692e8:     	bl	0x100a6cc14 <_LOOKUP_SUBSCRIPT_CONST>
100a692ec:     	cbz	x0, 0x100a69350 <_impl_backend$services$director_camera_route_service$$$function__4_create+0x12a8>
100a692f0:     	mov	x25, x0
100a692f4:     	bl	0x10240cddc <_BUILTIN_TYPE1>
100a692f8:     	mov	x26, x0
100a692fc:     	ldr	x8, [x25]
100a69300:     	subs	x8, x8, #0x1
100a69304:     	str	x8, [x25]
100a69308:     	b.ne	0x100a6931c <_impl_backend$services$director_camera_route_service$$$function__4_create+0x1274>
100a6930c:     	ldr	x8, [x25, #0x8]
100a69310:     	ldr	x8, [x8, #0x30]
100a69314:     	mov	x0, x25
100a69318:     	blr	x8
100a6931c:     	cbnz	x26, 0x100a69370 <_impl_backend$services$director_camera_route_service$$$function__4_create+0x12c8>
100a69320:     	mov	x23, #0x0               ; =0
100a69324:     	b	0x100a69468 <_impl_backend$services$director_camera_route_service$$$function__4_create+0x13c0>
100a69328:     	mov	x26, #0x0               ; =0
100a6932c:     	mov	x23, #0x0               ; =0
100a69330:     	str	xzr, [sp, #0xb8]
100a69334:     	ldr	q0, [x20, #0x60]
100a69338:     	stur	q0, [x29, #-0xc0]
100a6933c:     	ldr	x8, [x20, #0x70]
100a69340:     	stur	x8, [x29, #-0xb0]
100a69344:     	stp	xzr, xzr, [x20, #0x68]
100a69348:     	str	xzr, [x20, #0x60]
100a6934c:     	b	0x100a69484 <_impl_backend$services$director_camera_route_service$$$function__4_create+0x13dc>
100a69350:     	mov	x26, #0x0               ; =0
100a69354:     	mov	x23, #0x0               ; =0
100a69358:     	b	0x100a69468 <_impl_backend$services$director_camera_route_service$$$function__4_create+0x13c0>
100a6935c:     	adrp	x26, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100a69360:     	ldr	x26, [x26, #0x2b8]
100a69364:     	ldr	x8, [x26]
100a69368:     	add	x8, x8, #0x1
100a6936c:     	str	x8, [x26]
100a69370:     	ldr	x0, [sp, #0xe0]
100a69374:     	mov	x1, x26
100a69378:     	mov	x2, x22
100a6937c:     	bl	0x10256b9fc <_SELECT_METACLASS>
100a69380:     	mov	x23, x0
100a69384:     	ldr	x8, [x26]
100a69388:     	subs	x8, x8, #0x1
100a6938c:     	str	x8, [x26]
100a69390:     	b.ne	0x100a693a4 <_impl_backend$services$director_camera_route_service$$$function__4_create+0x12fc>
100a69394:     	ldr	x8, [x26, #0x8]
100a69398:     	ldr	x8, [x8, #0x30]
100a6939c:     	mov	x0, x26
100a693a0:     	blr	x8
100a693a4:     	cbz	x23, 0x100a69464 <_impl_backend$services$director_camera_route_service$$$function__4_create+0x13bc>
100a693a8:     	adrp	x21, 0x102610000 <__MergedGlobals.103+0x340>
100a693ac:     	ldr	x2, [x21, #0x880]
100a693b0:     	ldr	x0, [sp, #0xe0]
100a693b4:     	mov	x1, x23
100a693b8:     	bl	0x10240f0f8 <_HAS_ATTR_BOOL2>
100a693bc:     	cbz	w0, 0x100a6958c <_impl_backend$services$director_camera_route_service$$$function__4_create+0x14e4>
100a693c0:     	cmn	w0, #0x1
100a693c4:     	b.eq	0x100a69464 <_impl_backend$services$director_camera_route_service$$$function__4_create+0x13bc>
100a693c8:     	ldr	x2, [x21, #0x880]
100a693cc:     	ldr	x0, [sp, #0xe0]
100a693d0:     	mov	x1, x23
100a693d4:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
100a693d8:     	cbz	x0, 0x100a69464 <_impl_backend$services$director_camera_route_service$$$function__4_create+0x13bc>
100a693dc:     	mov	x21, x0
100a693e0:     	adrp	x8, 0x102610000 <__MergedGlobals.103+0x340>
100a693e4:     	ldr	x26, [x8, #0x888]
100a693e8:     	ldr	x20, [sp, #0xe0]
100a693ec:     	mov	x0, x20
100a693f0:     	mov	w1, #0x2                ; =2
100a693f4:     	bl	0x102416350 <_MAKE_TUPLE_EMPTY>
100a693f8:     	mov	x25, x0
100a693fc:     	ldr	x8, [x26]
100a69400:     	add	x8, x8, #0x1
100a69404:     	str	x8, [x26]
100a69408:     	str	x26, [x0, #0x18]
100a6940c:     	ldr	x8, [x22]
100a69410:     	add	x8, x8, #0x1
100a69414:     	str	x8, [x22]
100a69418:     	str	x22, [x0, #0x20]
100a6941c:     	mov	w8, #0x40               ; =64
100a69420:     	ldp	x3, x9, [sp, #0xb8]
100a69424:     	str	w8, [x9, #0x28]
100a69428:     	mov	x0, x20
100a6942c:     	mov	x1, x21
100a69430:     	mov	x2, x25
100a69434:     	bl	0x100a6398c <_CALL_FUNCTION>
100a69438:     	mov	x26, x0
100a6943c:     	ldr	x8, [x21]
100a69440:     	subs	x8, x8, #0x1
100a69444:     	str	x8, [x21]
100a69448:     	b.eq	0x100a69640 <_impl_backend$services$director_camera_route_service$$$function__4_create+0x1598>
100a6944c:     	ldr	x8, [x25]
100a69450:     	subs	x8, x8, #0x1
100a69454:     	str	x8, [x25]
100a69458:     	b.eq	0x100a69660 <_impl_backend$services$director_camera_route_service$$$function__4_create+0x15b8>
100a6945c:     	cbnz	x26, 0x100a69674 <_impl_backend$services$director_camera_route_service$$$function__4_create+0x15cc>
100a69460:     	b	0x100a69468 <_impl_backend$services$director_camera_route_service$$$function__4_create+0x13c0>
100a69464:     	mov	x26, #0x0               ; =0
100a69468:     	ldr	x9, [sp, #0xe0]
100a6946c:     	ldr	q0, [x9, #0x60]
100a69470:     	stur	q0, [x29, #-0xc0]
100a69474:     	ldr	x8, [x9, #0x70]
100a69478:     	stur	x8, [x29, #-0xb0]
100a6947c:     	stp	xzr, xzr, [x9, #0x68]
100a69480:     	str	xzr, [x9, #0x60]
100a69484:     	ldur	q0, [x29, #-0xc0]
100a69488:     	stur	q0, [x29, #-0xe0]
100a6948c:     	ldur	x8, [x29, #-0xb0]
100a69490:     	stur	x8, [x29, #-0xd0]
100a69494:     	stp	xzr, xzr, [x29, #-0xb8]
100a69498:     	stur	xzr, [x29, #-0xc0]
100a6949c:     	ldr	x8, [x24]
100a694a0:     	subs	x8, x8, #0x1
100a694a4:     	str	x8, [x24]
100a694a8:     	b.ne	0x100a694bc <_impl_backend$services$director_camera_route_service$$$function__4_create+0x1414>
100a694ac:     	ldr	x8, [x24, #0x8]
100a694b0:     	ldr	x8, [x8, #0x30]
100a694b4:     	mov	x0, x24
100a694b8:     	blr	x8
100a694bc:     	cbz	x22, 0x100a694e0 <_impl_backend$services$director_camera_route_service$$$function__4_create+0x1438>
100a694c0:     	ldr	x8, [x22]
100a694c4:     	subs	x8, x8, #0x1
100a694c8:     	str	x8, [x22]
100a694cc:     	b.ne	0x100a694e0 <_impl_backend$services$director_camera_route_service$$$function__4_create+0x1438>
100a694d0:     	ldr	x8, [x22, #0x8]
100a694d4:     	ldr	x8, [x8, #0x30]
100a694d8:     	mov	x0, x22
100a694dc:     	blr	x8
100a694e0:     	ldr	x0, [sp, #0xb8]
100a694e4:     	cbz	x0, 0x100a69504 <_impl_backend$services$director_camera_route_service$$$function__4_create+0x145c>
100a694e8:     	ldr	x8, [x0]
100a694ec:     	subs	x8, x8, #0x1
100a694f0:     	str	x8, [x0]
100a694f4:     	b.ne	0x100a69504 <_impl_backend$services$director_camera_route_service$$$function__4_create+0x145c>
100a694f8:     	ldr	x8, [x0, #0x8]
100a694fc:     	ldr	x8, [x8, #0x30]
100a69500:     	blr	x8
100a69504:     	cbz	x23, 0x100a69528 <_impl_backend$services$director_camera_route_service$$$function__4_create+0x1480>
100a69508:     	ldr	x8, [x23]
100a6950c:     	subs	x8, x8, #0x1
100a69510:     	str	x8, [x23]
100a69514:     	b.ne	0x100a69528 <_impl_backend$services$director_camera_route_service$$$function__4_create+0x1480>
100a69518:     	ldr	x8, [x23, #0x8]
100a6951c:     	ldr	x8, [x8, #0x30]
100a69520:     	mov	x0, x23
100a69524:     	blr	x8
100a69528:     	cbz	x26, 0x100a6954c <_impl_backend$services$director_camera_route_service$$$function__4_create+0x14a4>
100a6952c:     	ldr	x8, [x26]
100a69530:     	subs	x8, x8, #0x1
100a69534:     	str	x8, [x26]
100a69538:     	b.ne	0x100a6954c <_impl_backend$services$director_camera_route_service$$$function__4_create+0x14a4>
100a6953c:     	ldr	x8, [x26, #0x8]
100a69540:     	ldr	x8, [x8, #0x30]
100a69544:     	mov	x0, x26
100a69548:     	blr	x8
100a6954c:     	mov	x24, #0x0               ; =0
100a69550:     	mov	x25, #0x0               ; =0
100a69554:     	mov	x22, #0x0               ; =0
100a69558:     	mov	x21, #0x0               ; =0
100a6955c:     	mov	x28, #0x0               ; =0
100a69560:     	mov	x27, #0x0               ; =0
100a69564:     	mov	x11, #0x0               ; =0
100a69568:     	mov	x10, #0x0               ; =0
100a6956c:     	ldur	q0, [x29, #-0xe0]
100a69570:     	stur	q0, [x29, #-0xc0]
100a69574:     	ldur	x8, [x29, #-0xd0]
100a69578:     	stur	x8, [x29, #-0xb0]
100a6957c:     	mov	w1, #0x40               ; =64
100a69580:     	ldr	x9, [sp, #0xd0]
100a69584:     	ldr	x23, [sp, #0xc0]
100a69588:     	b	0x100a68964 <_impl_backend$services$director_camera_route_service$$$function__4_create+0x8bc>
100a6958c:     	ldr	x0, [sp, #0xe0]
100a69590:     	bl	0x10240c230 <_MAKE_DICT_EMPTY>
100a69594:     	mov	x26, x0
100a69598:     	ldr	x8, [x26]
100a6959c:     	add	x8, x8, #0x1
100a695a0:     	str	x8, [x26]
100a695a4:     	adrp	x8, 0x102610000 <__MergedGlobals.103+0x340>
100a695a8:     	ldr	x2, [x8, #0x8a8]
100a695ac:     	ldr	x1, [x19, #0x58]
100a695b0:     	mov	x0, x26
100a695b4:     	bl	0x102592d3c <dyld_stub_binder+0x102592d3c>
100a695b8:     	cbnz	w0, 0x100a695d4 <_impl_backend$services$director_camera_route_service$$$function__4_create+0x152c>
100a695bc:     	adrp	x8, 0x102610000 <__MergedGlobals.103+0x340>
100a695c0:     	add	x8, x8, #0x8b0
100a695c4:     	ldp	x2, x1, [x8]
100a695c8:     	mov	x0, x26
100a695cc:     	bl	0x102592d3c <dyld_stub_binder+0x102592d3c>
100a695d0:     	cbz	w0, 0x100a697bc <_impl_backend$services$director_camera_route_service$$$function__4_create+0x1714>
100a695d4:     	ldr	x9, [sp, #0xe0]
100a695d8:     	ldr	q0, [x9, #0x60]
100a695dc:     	stur	q0, [x29, #-0xc0]
100a695e0:     	ldr	x8, [x9, #0x70]
100a695e4:     	stur	x8, [x29, #-0xb0]
100a695e8:     	stp	xzr, xzr, [x9, #0x68]
100a695ec:     	str	xzr, [x9, #0x60]
100a695f0:     	ldur	q0, [x29, #-0xc0]
100a695f4:     	stur	q0, [x29, #-0x80]
100a695f8:     	ldur	x8, [x29, #-0xb0]
100a695fc:     	stur	x8, [x29, #-0x70]
100a69600:     	stp	xzr, xzr, [x29, #-0xb8]
100a69604:     	stur	xzr, [x29, #-0xc0]
100a69608:     	ldr	x8, [x26]
100a6960c:     	subs	x8, x8, #0x1
100a69610:     	str	x8, [x26]
100a69614:     	b.ne	0x100a69628 <_impl_backend$services$director_camera_route_service$$$function__4_create+0x1580>
100a69618:     	ldr	x8, [x26, #0x8]
100a6961c:     	ldr	x8, [x8, #0x30]
100a69620:     	mov	x0, x26
100a69624:     	blr	x8
100a69628:     	ldur	q0, [x29, #-0x80]
100a6962c:     	stur	q0, [x29, #-0xc0]
100a69630:     	ldur	x8, [x29, #-0x70]
100a69634:     	stur	x8, [x29, #-0xb0]
100a69638:     	b	0x100a69484 <_impl_backend$services$director_camera_route_service$$$function__4_create+0x13dc>
100a6963c:     	bl	0x1025930f0 <dyld_stub_binder+0x1025930f0>
100a69640:     	ldr	x8, [x21, #0x8]
100a69644:     	ldr	x8, [x8, #0x30]
100a69648:     	mov	x0, x21
100a6964c:     	blr	x8
100a69650:     	ldr	x8, [x25]
100a69654:     	subs	x8, x8, #0x1
100a69658:     	str	x8, [x25]
100a6965c:     	b.ne	0x100a6945c <_impl_backend$services$director_camera_route_service$$$function__4_create+0x13b4>
100a69660:     	ldr	x8, [x25, #0x8]
100a69664:     	ldr	x8, [x8, #0x30]
100a69668:     	mov	x0, x25
100a6966c:     	blr	x8
100a69670:     	cbz	x26, 0x100a69468 <_impl_backend$services$director_camera_route_service$$$function__4_create+0x13c0>
100a69674:     	adrp	x8, 0x102610000 <__MergedGlobals.103+0x340>
100a69678:     	ldr	x2, [x8, #0x890]
100a6967c:     	ldr	x0, [sp, #0xe0]
100a69680:     	mov	x1, x26
100a69684:     	bl	0x10240f0f8 <_HAS_ATTR_BOOL2>
100a69688:     	cmn	w0, #0x1
100a6968c:     	b.eq	0x100a69468 <_impl_backend$services$director_camera_route_service$$$function__4_create+0x13c0>
100a69690:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100a69694:     	ldr	x8, [x8, #0x380]
100a69698:     	cmp	w0, #0x0
100a6969c:     	csel	x0, x8, x27, eq
100a696a0:     	bl	0x100a66378 <_CHECK_IF_TRUE>
100a696a4:     	cbnz	w0, 0x100a69598 <_impl_backend$services$director_camera_route_service$$$function__4_create+0x14f0>
100a696a8:     	adrp	x8, 0x102610000 <__MergedGlobals.103+0x340>
100a696ac:     	add	x8, x8, #0x898
100a696b0:     	ldr	x2, [x19, #0x68]
100a696b4:     	ldp	x21, x3, [x8]
100a696b8:     	ldr	x0, [sp, #0xe0]
100a696bc:     	mov	x1, x23
100a696c0:     	bl	0x10240d60c <_BUILTIN_GETATTR>
100a696c4:     	cbz	x0, 0x100a69468 <_impl_backend$services$director_camera_route_service$$$function__4_create+0x13c0>
100a696c8:     	mov	x28, x0
100a696cc:     	ldr	x20, [sp, #0xe0]
100a696d0:     	mov	x0, x20
100a696d4:     	mov	w1, #0x2                ; =2
100a696d8:     	bl	0x102416350 <_MAKE_TUPLE_EMPTY>
100a696dc:     	mov	x27, x0
100a696e0:     	str	x28, [x0, #0x18]
100a696e4:     	mov	x0, x26
100a696e8:     	bl	0x10240cddc <_BUILTIN_TYPE1>
100a696ec:     	mov	x28, x0
100a696f0:     	ldr	x2, [x19, #0x68]
100a696f4:     	mov	x0, x20
100a696f8:     	mov	x1, x28
100a696fc:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
100a69700:     	mov	x19, x0
100a69704:     	ldr	x8, [x28]
100a69708:     	subs	x8, x8, #0x1
100a6970c:     	str	x8, [x28]
100a69710:     	b.ne	0x100a69724 <_impl_backend$services$director_camera_route_service$$$function__4_create+0x167c>
100a69714:     	ldr	x8, [x28, #0x8]
100a69718:     	ldr	x8, [x8, #0x30]
100a6971c:     	mov	x0, x28
100a69720:     	blr	x8
100a69724:     	cbz	x19, 0x100a699b0 <_impl_backend$services$director_camera_route_service$$$function__4_create+0x1908>
100a69728:     	str	x19, [x27, #0x20]
100a6972c:     	mov	x0, x21
100a69730:     	mov	x1, x27
100a69734:     	bl	0x1024264dc <_BINARY_OPERATION_MOD_OBJECT_UNICODE_TUPLE>
100a69738:     	mov	x28, x0
100a6973c:     	ldr	x8, [x27]
100a69740:     	subs	x8, x8, #0x1
100a69744:     	str	x8, [x27]
100a69748:     	b.ne	0x100a6975c <_impl_backend$services$director_camera_route_service$$$function__4_create+0x16b4>
100a6974c:     	ldr	x8, [x27, #0x8]
100a69750:     	ldr	x8, [x8, #0x30]
100a69754:     	mov	x0, x27
100a69758:     	blr	x8
100a6975c:     	cbz	x28, 0x100a69468 <_impl_backend$services$director_camera_route_service$$$function__4_create+0x13c0>
100a69760:     	mov	w8, #0x40               ; =64
100a69764:     	ldr	x9, [sp, #0xc0]
100a69768:     	str	w8, [x9, #0x28]
100a6976c:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100a69770:     	ldr	x8, [x8, #0x1c0]
100a69774:     	ldr	x1, [x8]
100a69778:     	ldr	x0, [sp, #0xe0]
100a6977c:     	mov	x2, x28
100a69780:     	bl	0x10256a528 <_CALL_FUNCTION_WITH_SINGLE_ARG>
100a69784:     	mov	x27, x0
100a69788:     	ldr	x8, [x28]
100a6978c:     	subs	x8, x8, #0x1
100a69790:     	str	x8, [x28]
100a69794:     	b.ne	0x100a697a8 <_impl_backend$services$director_camera_route_service$$$function__4_create+0x1700>
100a69798:     	ldr	x8, [x28, #0x8]
100a6979c:     	ldr	x8, [x8, #0x30]
100a697a0:     	mov	x0, x28
100a697a4:     	blr	x8
100a697a8:     	stur	x27, [x29, #-0xc0]
100a697ac:     	sub	x1, x29, #0xc0
100a697b0:     	ldr	x0, [sp, #0xe0]
100a697b4:     	bl	0x102413e7c <_RAISE_EXCEPTION_WITH_TYPE>
100a697b8:     	b	0x100a69484 <_impl_backend$services$director_camera_route_service$$$function__4_create+0x13dc>
100a697bc:     	adrp	x25, 0x102610000 <__MergedGlobals.103+0x340>
100a697c0:     	ldr	x20, [x25, #0x610]
100a697c4:     	cbz	x20, 0x100a69804 <_impl_backend$services$director_camera_route_service$$$function__4_create+0x175c>
100a697c8:     	ldr	x8, [x20]
100a697cc:     	cmp	x8, #0x2
100a697d0:     	b.lt	0x100a697e0 <_impl_backend$services$director_camera_route_service$$$function__4_create+0x1738>
100a697d4:     	sub	x8, x8, #0x1
100a697d8:     	str	x8, [x20]
100a697dc:     	b	0x100a69804 <_impl_backend$services$director_camera_route_service$$$function__4_create+0x175c>
100a697e0:     	ldr	x9, [x20, #0x10]
100a697e4:     	cbz	x9, 0x100a69830 <_impl_backend$services$director_camera_route_service$$$function__4_create+0x1788>
100a697e8:     	subs	x8, x8, #0x1
100a697ec:     	str	x8, [x20]
100a697f0:     	b.ne	0x100a69804 <_impl_backend$services$director_camera_route_service$$$function__4_create+0x175c>
100a697f4:     	ldr	x8, [x20, #0x8]
100a697f8:     	ldr	x8, [x8, #0x30]
100a697fc:     	mov	x0, x20
100a69800:     	blr	x8
100a69804:     	adrp	x21, 0x102610000 <__MergedGlobals.103+0x340>
100a69808:     	add	x21, x21, #0x578
100a6980c:     	ldr	x1, [x21]
100a69810:     	adrp	x8, 0x1025d1000 <_global_constants+0x88>
100a69814:     	ldr	x2, [x8, #0xc20]
100a69818:     	ldr	x0, [sp, #0xe0]
100a6981c:     	mov	x3, #0x0                ; =0
100a69820:     	mov	w4, #0x8                ; =8
100a69824:     	bl	0x102407e94 <_MAKE_CLASS_FRAME>
100a69828:     	mov	x20, x0
100a6982c:     	str	x0, [x21, #0x98]
100a69830:     	mov	x0, x20
100a69834:     	mov	x1, x26
100a69838:     	bl	0x1024076ac <_Nuitka_Frame_AssignLocals>
100a6983c:     	ldr	x8, [sp, #0xe0]
100a69840:     	ldr	x0, [x8, #0x38]
100a69844:     	mov	x1, x20
100a69848:     	bl	0x100a63658 <_pushFrameStackCompiledFrame>
100a6984c:     	bl	0x100a6cef0 <_MAKE_FUNCTION_backend$services$director_camera_route_service$$$function__4_create$$$function__1_log_message>
100a69850:     	mov	x21, x0
100a69854:     	adrp	x8, 0x102610000 <__MergedGlobals.103+0x340>
100a69858:     	ldr	x1, [x8, #0x8c0]
100a6985c:     	mov	x0, x26
100a69860:     	mov	x2, x21
100a69864:     	bl	0x102592d3c <dyld_stub_binder+0x102592d3c>
100a69868:     	mov	x27, x0
100a6986c:     	ldr	x8, [x21]
100a69870:     	subs	x8, x8, #0x1
100a69874:     	str	x8, [x21]
100a69878:     	b.ne	0x100a6988c <_impl_backend$services$director_camera_route_service$$$function__4_create+0x17e4>
100a6987c:     	ldr	x8, [x21, #0x8]
100a69880:     	ldr	x8, [x8, #0x30]
100a69884:     	mov	x0, x21
100a69888:     	blr	x8
100a6988c:     	cbz	w27, 0x100a698b4 <_impl_backend$services$director_camera_route_service$$$function__4_create+0x180c>
100a69890:     	ldr	x8, [sp, #0xe0]
100a69894:     	ldr	q0, [x8, #0x60]
100a69898:     	stur	q0, [x29, #-0xc0]
100a6989c:     	ldr	x21, [x8, #0x70]
100a698a0:     	stur	x21, [x29, #-0xb0]
100a698a4:     	stp	xzr, xzr, [x8, #0x68]
100a698a8:     	str	xzr, [x8, #0x60]
100a698ac:     	mov	w1, #0x41               ; =65
100a698b0:     	b	0x100a69a6c <_impl_backend$services$director_camera_route_service$$$function__4_create+0x19c4>
100a698b4:     	adrp	x27, 0x102610000 <__MergedGlobals.103+0x340>
100a698b8:     	add	x27, x27, #0x8d0
100a698bc:     	ldr	x0, [x27]
100a698c0:     	ldr	x8, [x0]
100a698c4:     	add	x8, x8, #0x1
100a698c8:     	str	x8, [x0]
100a698cc:     	bl	0x100a6cf40 <_MAKE_FUNCTION_backend$services$director_camera_route_service$$$function__4_create$$$function__2_send_body>
100a698d0:     	mov	x21, x0
100a698d4:     	ldr	x1, [x27, #0x8]
100a698d8:     	mov	x0, x26
100a698dc:     	mov	x2, x21
100a698e0:     	bl	0x102592d3c <dyld_stub_binder+0x102592d3c>
100a698e4:     	mov	x27, x0
100a698e8:     	ldr	x8, [x21]
100a698ec:     	subs	x8, x8, #0x1
100a698f0:     	str	x8, [x21]
100a698f4:     	b.ne	0x100a69908 <_impl_backend$services$director_camera_route_service$$$function__4_create+0x1860>
100a698f8:     	ldr	x8, [x21, #0x8]
100a698fc:     	ldr	x8, [x8, #0x30]
100a69900:     	mov	x0, x21
100a69904:     	blr	x8
100a69908:     	cbz	w27, 0x100a69930 <_impl_backend$services$director_camera_route_service$$$function__4_create+0x1888>
100a6990c:     	ldr	x8, [sp, #0xe0]
100a69910:     	ldr	q0, [x8, #0x60]
100a69914:     	stur	q0, [x29, #-0xc0]
100a69918:     	ldr	x21, [x8, #0x70]
100a6991c:     	stur	x21, [x29, #-0xb0]
100a69920:     	stp	xzr, xzr, [x8, #0x68]
100a69924:     	str	xzr, [x8, #0x60]
100a69928:     	mov	w1, #0x44               ; =68
100a6992c:     	b	0x100a69a6c <_impl_backend$services$director_camera_route_service$$$function__4_create+0x19c4>
100a69930:     	ldr	x9, [sp, #0xe8]
100a69934:     	stur	x9, [x29, #-0x80]
100a69938:     	ldr	x8, [x9]
100a6993c:     	add	x8, x8, #0x1
100a69940:     	str	x8, [x9]
100a69944:     	sub	x0, x29, #0x80
100a69948:     	bl	0x100a6cf94 <_MAKE_FUNCTION_backend$services$director_camera_route_service$$$function__4_create$$$function__3_do_GET>
100a6994c:     	mov	x21, x0
100a69950:     	adrp	x8, 0x102610000 <__MergedGlobals.103+0x340>
100a69954:     	ldr	x1, [x8, #0x8e8]
100a69958:     	mov	x0, x26
100a6995c:     	mov	x2, x21
100a69960:     	bl	0x102592d3c <dyld_stub_binder+0x102592d3c>
100a69964:     	mov	x27, x0
100a69968:     	ldr	x8, [x21]
100a6996c:     	subs	x8, x8, #0x1
100a69970:     	str	x8, [x21]
100a69974:     	b.ne	0x100a69988 <_impl_backend$services$director_camera_route_service$$$function__4_create+0x18e0>
100a69978:     	ldr	x8, [x21, #0x8]
100a6997c:     	ldr	x8, [x8, #0x30]
100a69980:     	mov	x0, x21
100a69984:     	blr	x8
100a69988:     	cbz	w27, 0x100a699f0 <_impl_backend$services$director_camera_route_service$$$function__4_create+0x1948>
100a6998c:     	ldr	x8, [sp, #0xe0]
100a69990:     	ldr	q0, [x8, #0x60]
100a69994:     	stur	q0, [x29, #-0xc0]
100a69998:     	ldr	x21, [x8, #0x70]
100a6999c:     	stur	x21, [x29, #-0xb0]
100a699a0:     	stp	xzr, xzr, [x8, #0x68]
100a699a4:     	str	xzr, [x8, #0x60]
100a699a8:     	mov	w1, #0x4e               ; =78
100a699ac:     	b	0x100a69a6c <_impl_backend$services$director_camera_route_service$$$function__4_create+0x19c4>
100a699b0:     	ldr	x9, [sp, #0xe0]
100a699b4:     	ldr	q0, [x9, #0x60]
100a699b8:     	stur	q0, [x29, #-0xc0]
100a699bc:     	ldr	x8, [x9, #0x70]
100a699c0:     	stur	x8, [x29, #-0xb0]
100a699c4:     	stp	xzr, xzr, [x9, #0x68]
100a699c8:     	str	xzr, [x9, #0x60]
100a699cc:     	ldr	x8, [x27]
100a699d0:     	subs	x8, x8, #0x1
100a699d4:     	str	x8, [x27]
100a699d8:     	b.ne	0x100a69484 <_impl_backend$services$director_camera_route_service$$$function__4_create+0x13dc>
100a699dc:     	ldr	x8, [x27, #0x8]
100a699e0:     	ldr	x8, [x8, #0x30]
100a699e4:     	mov	x0, x27
100a699e8:     	blr	x8
100a699ec:     	b	0x100a69484 <_impl_backend$services$director_camera_route_service$$$function__4_create+0x13dc>
100a699f0:     	ldr	x9, [sp, #0xc8]
100a699f4:     	stur	x9, [x29, #-0x80]
100a699f8:     	ldr	x8, [x9]
100a699fc:     	add	x8, x8, #0x1
100a69a00:     	str	x8, [x9]
100a69a04:     	sub	x0, x29, #0x80
100a69a08:     	bl	0x100a6cfec <_MAKE_FUNCTION_backend$services$director_camera_route_service$$$function__4_create$$$function__4_do_POST>
100a69a0c:     	mov	x21, x0
100a69a10:     	adrp	x8, 0x102610000 <__MergedGlobals.103+0x340>
100a69a14:     	ldr	x1, [x8, #0x8f8]
100a69a18:     	mov	x0, x26
100a69a1c:     	mov	x2, x21
100a69a20:     	bl	0x102592d3c <dyld_stub_binder+0x102592d3c>
100a69a24:     	mov	x27, x0
100a69a28:     	ldr	x8, [x21]
100a69a2c:     	subs	x8, x8, #0x1
100a69a30:     	str	x8, [x21]
100a69a34:     	b.ne	0x100a69a48 <_impl_backend$services$director_camera_route_service$$$function__4_create+0x19a0>
100a69a38:     	ldr	x8, [x21, #0x8]
100a69a3c:     	ldr	x8, [x8, #0x30]
100a69a40:     	mov	x0, x21
100a69a44:     	blr	x8
100a69a48:     	cbz	w27, 0x100a69b88 <_impl_backend$services$director_camera_route_service$$$function__4_create+0x1ae0>
100a69a4c:     	ldr	x8, [sp, #0xe0]
100a69a50:     	ldr	q0, [x8, #0x60]
100a69a54:     	stur	q0, [x29, #-0xc0]
100a69a58:     	ldr	x21, [x8, #0x70]
100a69a5c:     	stur	x21, [x29, #-0xb0]
100a69a60:     	stp	xzr, xzr, [x8, #0x68]
100a69a64:     	str	xzr, [x8, #0x60]
100a69a68:     	mov	w1, #0x54               ; =84
100a69a6c:     	cbz	x21, 0x100a69a9c <_impl_backend$services$director_camera_route_service$$$function__4_create+0x19f4>
100a69a70:     	ldr	x8, [x21, #0x18]
100a69a74:     	cmp	x8, x20
100a69a78:     	b.eq	0x100a69ad0 <_impl_backend$services$director_camera_route_service$$$function__4_create+0x1a28>
100a69a7c:     	mov	x0, x20
100a69a80:     	bl	0x102443930 <_MAKE_TRACEBACK>
100a69a84:     	mov	x28, x0
100a69a88:     	str	x21, [x0, #0x10]
100a69a8c:     	ldr	x8, [x21]
100a69a90:     	add	x8, x8, #0x1
100a69a94:     	str	x8, [x21]
100a69a98:     	b	0x100a69aa8 <_impl_backend$services$director_camera_route_service$$$function__4_create+0x1a00>
100a69a9c:     	mov	x0, x20
100a69aa0:     	bl	0x102443930 <_MAKE_TRACEBACK>
100a69aa4:     	mov	x28, x0
100a69aa8:     	ldur	x0, [x29, #-0xb0]
100a69aac:     	cbz	x0, 0x100a69acc <_impl_backend$services$director_camera_route_service$$$function__4_create+0x1a24>
100a69ab0:     	ldr	x8, [x0]
100a69ab4:     	subs	x8, x8, #0x1
100a69ab8:     	str	x8, [x0]
100a69abc:     	b.ne	0x100a69acc <_impl_backend$services$director_camera_route_service$$$function__4_create+0x1a24>
100a69ac0:     	ldr	x8, [x0, #0x8]
100a69ac4:     	ldr	x8, [x8, #0x30]
100a69ac8:     	blr	x8
100a69acc:     	stur	x28, [x29, #-0xb0]
100a69ad0:     	str	xzr, [sp]
100a69ad4:     	adrp	x1, 0x102599000 <dyld_stub_binder+0x102599000>
100a69ad8:     	add	x1, x1, #0xb26
100a69adc:     	mov	x0, x20
100a69ae0:     	bl	0x102408294 <_Nuitka_Frame_AttachLocals>
100a69ae4:     	ldr	x0, [x25, #0x610]
100a69ae8:     	cmp	x20, x0
100a69aec:     	b.ne	0x100a69b10 <_impl_backend$services$director_camera_route_service$$$function__4_create+0x1a68>
100a69af0:     	ldr	x8, [x0]
100a69af4:     	subs	x8, x8, #0x1
100a69af8:     	str	x8, [x0]
100a69afc:     	b.ne	0x100a69b0c <_impl_backend$services$director_camera_route_service$$$function__4_create+0x1a64>
100a69b00:     	ldr	x8, [x0, #0x8]
100a69b04:     	ldr	x8, [x8, #0x30]
100a69b08:     	blr	x8
100a69b0c:     	str	xzr, [x25, #0x610]
100a69b10:     	ldr	x8, [sp, #0xe0]
100a69b14:     	ldr	x0, [x8, #0x38]
100a69b18:     	bl	0x100a63b30 <_popFrameStack>
100a69b1c:     	mov	x0, x20
100a69b20:     	bl	0x1024076c0 <_Nuitka_Frame_ClearLocals>
100a69b24:     	b	0x100a695f0 <_impl_backend$services$director_camera_route_service$$$function__4_create+0x1548>
100a69b28:     	adrp	x8, 0x102610000 <__MergedGlobals.103+0x340>
100a69b2c:     	ldr	x1, [x8, #0x878]
100a69b30:     	bl	0x100a634a4 <_GET_STRING_DICT_VALUE>
100a69b34:     	mov	x22, x0
100a69b38:     	b	0x100a69b64 <_impl_backend$services$director_camera_route_service$$$function__4_create+0x1abc>
100a69b3c:     	adrp	x22, 0x102610000 <__MergedGlobals.103+0x340>
100a69b40:     	add	x22, x22, #0x638
100a69b44:     	ldr	x1, [x22, #0x240]
100a69b48:     	ldr	x2, [x1, #0x18]
100a69b4c:     	mov	x0, x21
100a69b50:     	bl	0x10240ecb4 <_Nuitka_Py_unicodekeys_lookup_unicode>
100a69b54:     	str	x0, [x22]
100a69b58:     	tbnz	x0, #0x3f, 0x100a69b68 <_impl_backend$services$director_camera_route_service$$$function__4_create+0x1ac0>
100a69b5c:     	add	x8, x24, x0, lsl #4
100a69b60:     	ldr	x22, [x8, #0x8]
100a69b64:     	cbnz	x22, 0x100a69270 <_impl_backend$services$director_camera_route_service$$$function__4_create+0x11c8>
100a69b68:     	sub	x1, x29, #0xc0
100a69b6c:     	sub	x2, x29, #0xe0
100a69b70:     	sub	x3, x29, #0x80
100a69b74:     	ldr	x0, [sp, #0xe0]
100a69b78:     	bl	0x1024b1c1c <_impl_backend$services$director_camera_route_service$$$function__4_create.cold.1>
100a69b7c:     	tbz	w0, #0x0, 0x100a6954c <_impl_backend$services$director_camera_route_service$$$function__4_create+0x14a4>
100a69b80:     	ldur	x22, [x29, #-0x80]
100a69b84:     	b	0x100a69270 <_impl_backend$services$director_camera_route_service$$$function__4_create+0x11c8>
100a69b88:     	ldr	x8, [sp, #0xe0]
100a69b8c:     	ldr	x0, [x8, #0x38]
100a69b90:     	bl	0x100a63b30 <_popFrameStack>
100a69b94:     	mov	x0, x20
100a69b98:     	bl	0x1024076c0 <_Nuitka_Frame_ClearLocals>
100a69b9c:     	mov	x0, x22
100a69ba0:     	mov	x1, x24
100a69ba4:     	bl	0x10258a9e0 <_RICH_COMPARE_NE_NBOOL_OBJECT_TUPLE>
100a69ba8:     	cmn	w0, #0x1
100a69bac:     	b.eq	0x100a695d4 <_impl_backend$services$director_camera_route_service$$$function__4_create+0x152c>
100a69bb0:     	cmp	w0, #0x1
100a69bb4:     	b.ne	0x100a69bd0 <_impl_backend$services$director_camera_route_service$$$function__4_create+0x1b28>
100a69bb8:     	adrp	x8, 0x102610000 <__MergedGlobals.103+0x340>
100a69bbc:     	ldr	x1, [x8, #0x908]
100a69bc0:     	mov	x0, x26
100a69bc4:     	mov	x2, x24
100a69bc8:     	bl	0x102592d3c <dyld_stub_binder+0x102592d3c>
100a69bcc:     	cbnz	w0, 0x100a695d4 <_impl_backend$services$director_camera_route_service$$$function__4_create+0x152c>
100a69bd0:     	adrp	x8, 0x102610000 <__MergedGlobals.103+0x340>
100a69bd4:     	ldr	x1, [x8, #0x888]
100a69bd8:     	ldr	x20, [sp, #0xe0]
100a69bdc:     	mov	x0, x20
100a69be0:     	mov	x2, x22
100a69be4:     	mov	x3, x26
100a69be8:     	bl	0x100a6392c <_MAKE_TUPLE3>
100a69bec:     	mov	x27, x0
100a69bf0:     	mov	x0, x20
100a69bf4:     	mov	x1, x23
100a69bf8:     	mov	x2, x27
100a69bfc:     	ldr	x3, [sp, #0xb8]
100a69c00:     	bl	0x100a6398c <_CALL_FUNCTION>
100a69c04:     	str	x0, [sp, #0xb0]
100a69c08:     	ldr	x8, [x27]
100a69c0c:     	subs	x8, x8, #0x1
100a69c10:     	str	x8, [x27]
100a69c14:     	b.ne	0x100a69c28 <_impl_backend$services$director_camera_route_service$$$function__4_create+0x1b80>
100a69c18:     	ldr	x8, [x27, #0x8]
100a69c1c:     	ldr	x8, [x8, #0x30]
100a69c20:     	mov	x0, x27
100a69c24:     	blr	x8
100a69c28:     	ldr	x8, [sp, #0xb0]
100a69c2c:     	cbz	x8, 0x100a695d4 <_impl_backend$services$director_camera_route_service$$$function__4_create+0x152c>
100a69c30:     	ldr	x9, [sp, #0xb0]
100a69c34:     	ldr	x8, [x9]
100a69c38:     	add	x8, x8, #0x1
100a69c3c:     	str	x8, [x9]
100a69c40:     	ldr	x8, [x26]
100a69c44:     	subs	x8, x8, #0x1
100a69c48:     	str	x8, [x26]
100a69c4c:     	b.eq	0x100a69fac <_impl_backend$services$director_camera_route_service$$$function__4_create+0x1f04>
100a69c50:     	ldr	x9, [sp, #0xb0]
100a69c54:     	ldr	x8, [x9]
100a69c58:     	subs	x8, x8, #0x1
100a69c5c:     	str	x8, [x9]
100a69c60:     	b.eq	0x100a69fd0 <_impl_backend$services$director_camera_route_service$$$function__4_create+0x1f28>
100a69c64:     	ldr	x8, [x24]
100a69c68:     	subs	x8, x8, #0x1
100a69c6c:     	str	x8, [x24]
100a69c70:     	b.eq	0x100a69ff0 <_impl_backend$services$director_camera_route_service$$$function__4_create+0x1f48>
100a69c74:     	ldr	x8, [x22]
100a69c78:     	subs	x8, x8, #0x1
100a69c7c:     	str	x8, [x22]
100a69c80:     	b.eq	0x100a6a010 <_impl_backend$services$director_camera_route_service$$$function__4_create+0x1f68>
100a69c84:     	ldr	x9, [sp, #0xb8]
100a69c88:     	ldr	x8, [x9]
100a69c8c:     	subs	x8, x8, #0x1
100a69c90:     	str	x8, [x9]
100a69c94:     	b.eq	0x100a6a034 <_impl_backend$services$director_camera_route_service$$$function__4_create+0x1f8c>
100a69c98:     	ldr	x8, [x23]
100a69c9c:     	subs	x8, x8, #0x1
100a69ca0:     	str	x8, [x23]
100a69ca4:     	b.eq	0x100a6a054 <_impl_backend$services$director_camera_route_service$$$function__4_create+0x1fac>
100a69ca8:     	ldr	x8, [x26]
100a69cac:     	subs	x8, x8, #0x1
100a69cb0:     	str	x8, [x26]
100a69cb4:     	b.eq	0x100a6a074 <_impl_backend$services$director_camera_route_service$$$function__4_create+0x1fcc>
100a69cb8:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100a69cbc:     	ldr	x8, [x8, #0x388]
100a69cc0:     	ldr	x8, [x8]
100a69cc4:     	cbz	x8, 0x100a6a094 <_impl_backend$services$director_camera_route_service$$$function__4_create+0x1fec>
100a69cc8:     	bl	0x100a6d044 <_module_var_accessor_backend$services$director_camera_route_service$ThreadingHTTPServer>
100a69ccc:     	mov	x21, x0
100a69cd0:     	cbz	x0, 0x100a6a0b4 <_impl_backend$services$director_camera_route_service$$$function__4_create+0x200c>
100a69cd4:     	adrp	x8, 0x102610000 <__MergedGlobals.103+0x340>
100a69cd8:     	mov	x27, x8
100a69cdc:     	ldr	x2, [x8, #0x6a0]
100a69ce0:     	ldp	x1, x0, [sp, #0xd8]
100a69ce4:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
100a69ce8:     	mov	x24, x0
100a69cec:     	cbz	x0, 0x100a6a0e8 <_impl_backend$services$director_camera_route_service$$$function__4_create+0x2040>
100a69cf0:     	ldr	x20, [sp, #0xe0]
100a69cf4:     	mov	x0, x20
100a69cf8:     	mov	w1, #0x2                ; =2
100a69cfc:     	bl	0x102416350 <_MAKE_TUPLE_EMPTY>
100a69d00:     	mov	x22, x0
100a69d04:     	str	x24, [x0, #0x18]
100a69d08:     	ldr	x8, [x19, #0x10]
100a69d0c:     	ldr	x9, [x8]
100a69d10:     	add	x9, x9, #0x1
100a69d14:     	str	x9, [x8]
100a69d18:     	str	x8, [x0, #0x20]
100a69d1c:     	mov	w8, #0x63               ; =99
100a69d20:     	ldr	x9, [sp, #0xc0]
100a69d24:     	str	w8, [x9, #0x28]
100a69d28:     	ldr	x8, [sp, #0xb0]
100a69d2c:     	stp	x0, x8, [x29, #-0x80]
100a69d30:     	sub	x2, x29, #0x80
100a69d34:     	mov	x0, x20
100a69d38:     	mov	x1, x21
100a69d3c:     	bl	0x10256ac34 <_CALL_FUNCTION_WITH_ARGS2>
100a69d40:     	str	x0, [sp, #0xb8]
100a69d44:     	ldr	x8, [x22]
100a69d48:     	subs	x8, x8, #0x1
100a69d4c:     	str	x8, [x22]
100a69d50:     	b.ne	0x100a69d64 <_impl_backend$services$director_camera_route_service$$$function__4_create+0x1cbc>
100a69d54:     	ldr	x8, [x22, #0x8]
100a69d58:     	ldr	x8, [x8, #0x30]
100a69d5c:     	mov	x0, x22
100a69d60:     	blr	x8
100a69d64:     	ldr	x8, [sp, #0xb8]
100a69d68:     	cbz	x8, 0x100a6a0e4 <_impl_backend$services$director_camera_route_service$$$function__4_create+0x203c>
100a69d6c:     	adrp	x8, 0x102610000 <__MergedGlobals.103+0x340>
100a69d70:     	ldr	x2, [x8, #0x918]
100a69d74:     	adrp	x24, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100a69d78:     	ldr	x24, [x24, #0x3a0]
100a69d7c:     	ldr	x0, [sp, #0xe0]
100a69d80:     	ldr	x1, [sp, #0xb8]
100a69d84:     	mov	x3, x24
100a69d88:     	bl	0x10240d244 <_SET_ATTRIBUTE>
100a69d8c:     	tbz	w0, #0x0, 0x100a6a12c <_impl_backend$services$director_camera_route_service$$$function__4_create+0x2084>
100a69d90:     	adrp	x21, 0x102610000 <__MergedGlobals.103+0x340>
100a69d94:     	add	x21, x21, #0x7d8
100a69d98:     	ldr	x9, [x21, #0x148]
100a69d9c:     	ldr	x8, [x9]
100a69da0:     	add	x8, x8, #0x1
100a69da4:     	str	x9, [sp, #0xa8]
100a69da8:     	str	x8, [x9]
100a69dac:     	bl	0x1024101dc <_IMPORT_HARD_OS>
100a69db0:     	mov	x1, x0
100a69db4:     	ldr	x2, [x21]
100a69db8:     	ldr	x0, [sp, #0xe0]
100a69dbc:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
100a69dc0:     	cbz	x0, 0x100a6a170 <_impl_backend$services$director_camera_route_service$$$function__4_create+0x20c8>
100a69dc4:     	mov	x22, x0
100a69dc8:     	ldr	x2, [x19, #0x160]
100a69dcc:     	ldr	x0, [sp, #0xe0]
100a69dd0:     	mov	x1, x22
100a69dd4:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
100a69dd8:     	mov	x21, x0
100a69ddc:     	ldr	x8, [x22]
100a69de0:     	subs	x8, x8, #0x1
100a69de4:     	str	x8, [x22]
100a69de8:     	b.ne	0x100a69dfc <_impl_backend$services$director_camera_route_service$$$function__4_create+0x1d54>
100a69dec:     	ldr	x8, [x22, #0x8]
100a69df0:     	ldr	x8, [x8, #0x30]
100a69df4:     	mov	x0, x22
100a69df8:     	blr	x8
100a69dfc:     	cbz	x21, 0x100a6a170 <_impl_backend$services$director_camera_route_service$$$function__4_create+0x20c8>
100a69e00:     	mov	w8, #0x66               ; =102
100a69e04:     	ldr	x9, [sp, #0xc0]
100a69e08:     	str	w8, [x9, #0x28]
100a69e0c:     	adrp	x8, 0x102610000 <__MergedGlobals.103+0x340>
100a69e10:     	ldr	x2, [x8, #0x928]
100a69e14:     	ldr	x0, [sp, #0xe0]
100a69e18:     	mov	x1, x21
100a69e1c:     	bl	0x10257083c <_CALL_FUNCTION_WITH_POS_ARGS1>
100a69e20:     	mov	x22, x0
100a69e24:     	ldr	x8, [x21]
100a69e28:     	subs	x8, x8, #0x1
100a69e2c:     	str	x8, [x21]
100a69e30:     	b.ne	0x100a69e44 <_impl_backend$services$director_camera_route_service$$$function__4_create+0x1d9c>
100a69e34:     	ldr	x8, [x21, #0x8]
100a69e38:     	ldr	x8, [x8, #0x30]
100a69e3c:     	mov	x0, x21
100a69e40:     	blr	x8
100a69e44:     	cbz	x22, 0x100a6a170 <_impl_backend$services$director_camera_route_service$$$function__4_create+0x20c8>
100a69e48:     	ldr	x20, [sp, #0xe0]
100a69e4c:     	mov	x0, x20
100a69e50:     	mov	w1, #0x2                ; =2
100a69e54:     	bl	0x102416350 <_MAKE_TUPLE_EMPTY>
100a69e58:     	mov	x21, x0
100a69e5c:     	str	x22, [x0, #0x18]
100a69e60:     	bl	0x1024101dc <_IMPORT_HARD_OS>
100a69e64:     	mov	x1, x0
100a69e68:     	ldr	x2, [x28, #0x7d8]
100a69e6c:     	mov	x0, x20
100a69e70:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
100a69e74:     	cbz	x0, 0x100a6a1d4 <_impl_backend$services$director_camera_route_service$$$function__4_create+0x212c>
100a69e78:     	mov	x25, x0
100a69e7c:     	ldr	x2, [x19, #0x160]
100a69e80:     	ldr	x0, [sp, #0xe0]
100a69e84:     	mov	x1, x25
100a69e88:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
100a69e8c:     	mov	x22, x0
100a69e90:     	ldr	x8, [x25]
100a69e94:     	subs	x8, x8, #0x1
100a69e98:     	str	x8, [x25]
100a69e9c:     	b.ne	0x100a69eb0 <_impl_backend$services$director_camera_route_service$$$function__4_create+0x1e08>
100a69ea0:     	ldr	x8, [x25, #0x8]
100a69ea4:     	ldr	x8, [x8, #0x30]
100a69ea8:     	mov	x0, x25
100a69eac:     	blr	x8
100a69eb0:     	cbz	x22, 0x100a6a1d4 <_impl_backend$services$director_camera_route_service$$$function__4_create+0x212c>
100a69eb4:     	mov	w8, #0x66               ; =102
100a69eb8:     	ldr	x9, [sp, #0xc0]
100a69ebc:     	str	w8, [x9, #0x28]
100a69ec0:     	adrp	x8, 0x102610000 <__MergedGlobals.103+0x340>
100a69ec4:     	ldr	x2, [x8, #0x930]
100a69ec8:     	ldr	x0, [sp, #0xe0]
100a69ecc:     	mov	x1, x22
100a69ed0:     	bl	0x10257083c <_CALL_FUNCTION_WITH_POS_ARGS1>
100a69ed4:     	mov	x25, x0
100a69ed8:     	ldr	x8, [x22]
100a69edc:     	subs	x8, x8, #0x1
100a69ee0:     	str	x8, [x22]
100a69ee4:     	b.ne	0x100a69ef8 <_impl_backend$services$director_camera_route_service$$$function__4_create+0x1e50>
100a69ee8:     	ldr	x8, [x22, #0x8]
100a69eec:     	ldr	x8, [x8, #0x30]
100a69ef0:     	mov	x0, x22
100a69ef4:     	blr	x8
100a69ef8:     	cbz	x25, 0x100a6a1d4 <_impl_backend$services$director_camera_route_service$$$function__4_create+0x212c>
100a69efc:     	str	x25, [x21, #0x20]
100a69f00:     	mov	x0, x21
100a69f04:     	bl	0x100a66a0c <_MAKE_ITERATOR_INFALLIBLE>
100a69f08:     	mov	x22, x0
100a69f0c:     	ldr	x8, [x21]
100a69f10:     	subs	x8, x8, #0x1
100a69f14:     	str	x8, [x21]
100a69f18:     	b.ne	0x100a69f2c <_impl_backend$services$director_camera_route_service$$$function__4_create+0x1e84>
100a69f1c:     	ldr	x8, [x21, #0x8]
100a69f20:     	ldr	x8, [x8, #0x30]
100a69f24:     	mov	x0, x21
100a69f28:     	blr	x8
100a69f2c:     	sub	x1, x29, #0xc0
100a69f30:     	ldr	x0, [sp, #0xe0]
100a69f34:     	mov	x2, x22
100a69f38:     	mov	w3, #0x0                ; =0
100a69f3c:     	bl	0x100a66c08 <_UNPACK_NEXT>
100a69f40:     	mov	x28, x0
100a69f44:     	cbz	x0, 0x100a6a218 <_impl_backend$services$director_camera_route_service$$$function__4_create+0x2170>
100a69f48:     	sub	x1, x29, #0xc0
100a69f4c:     	ldr	x0, [sp, #0xe0]
100a69f50:     	mov	x2, x22
100a69f54:     	mov	w3, #0x1                ; =1
100a69f58:     	bl	0x100a66c08 <_UNPACK_NEXT>
100a69f5c:     	mov	x21, x0
100a69f60:     	cbz	x0, 0x100a6a21c <_impl_backend$services$director_camera_route_service$$$function__4_create+0x2174>
100a69f64:     	sub	x1, x29, #0xc0
100a69f68:     	ldr	x0, [sp, #0xe0]
100a69f6c:     	mov	x2, x22
100a69f70:     	bl	0x100a66c70 <_UNPACK_ITERATOR_CHECK>
100a69f74:     	tbz	w0, #0x0, 0x100a6a21c <_impl_backend$services$director_camera_route_service$$$function__4_create+0x2174>
100a69f78:     	ldr	x8, [x22]
100a69f7c:     	subs	x8, x8, #0x1
100a69f80:     	str	x8, [x22]
100a69f84:     	b.eq	0x100a6a2b8 <_impl_backend$services$director_camera_route_service$$$function__4_create+0x2210>
100a69f88:     	ldr	x8, [x28]
100a69f8c:     	cbz	x8, 0x100a6a2d0 <_impl_backend$services$director_camera_route_service$$$function__4_create+0x2228>
100a69f90:     	ldr	x8, [x21]
100a69f94:     	cbz	x8, 0x100a6a2e8 <_impl_backend$services$director_camera_route_service$$$function__4_create+0x2240>
100a69f98:     	mov	x0, x28
100a69f9c:     	bl	0x100a66378 <_CHECK_IF_TRUE>
100a69fa0:     	cmn	w0, #0x1
100a69fa4:     	b.ne	0x100a6a308 <_impl_backend$services$director_camera_route_service$$$function__4_create+0x2260>
100a69fa8:     	b	0x100a6a3e0 <_impl_backend$services$director_camera_route_service$$$function__4_create+0x2338>
100a69fac:     	ldr	x8, [x26, #0x8]
100a69fb0:     	ldr	x8, [x8, #0x30]
100a69fb4:     	mov	x0, x26
100a69fb8:     	blr	x8
100a69fbc:     	ldr	x9, [sp, #0xb0]
100a69fc0:     	ldr	x8, [x9]
100a69fc4:     	subs	x8, x8, #0x1
100a69fc8:     	str	x8, [x9]
100a69fcc:     	b.ne	0x100a69c64 <_impl_backend$services$director_camera_route_service$$$function__4_create+0x1bbc>
100a69fd0:     	ldr	x0, [sp, #0xb0]
100a69fd4:     	ldr	x8, [x0, #0x8]
100a69fd8:     	ldr	x8, [x8, #0x30]
100a69fdc:     	blr	x8
100a69fe0:     	ldr	x8, [x24]
100a69fe4:     	subs	x8, x8, #0x1
100a69fe8:     	str	x8, [x24]
100a69fec:     	b.ne	0x100a69c74 <_impl_backend$services$director_camera_route_service$$$function__4_create+0x1bcc>
100a69ff0:     	ldr	x8, [x24, #0x8]
100a69ff4:     	ldr	x8, [x8, #0x30]
100a69ff8:     	mov	x0, x24
100a69ffc:     	blr	x8
100a6a000:     	ldr	x8, [x22]
100a6a004:     	subs	x8, x8, #0x1
100a6a008:     	str	x8, [x22]
100a6a00c:     	b.ne	0x100a69c84 <_impl_backend$services$director_camera_route_service$$$function__4_create+0x1bdc>
100a6a010:     	ldr	x8, [x22, #0x8]
100a6a014:     	ldr	x8, [x8, #0x30]
100a6a018:     	mov	x0, x22
100a6a01c:     	blr	x8
100a6a020:     	ldr	x9, [sp, #0xb8]
100a6a024:     	ldr	x8, [x9]
100a6a028:     	subs	x8, x8, #0x1
100a6a02c:     	str	x8, [x9]
100a6a030:     	b.ne	0x100a69c98 <_impl_backend$services$director_camera_route_service$$$function__4_create+0x1bf0>
100a6a034:     	ldr	x0, [sp, #0xb8]
100a6a038:     	ldr	x8, [x0, #0x8]
100a6a03c:     	ldr	x8, [x8, #0x30]
100a6a040:     	blr	x8
100a6a044:     	ldr	x8, [x23]
100a6a048:     	subs	x8, x8, #0x1
100a6a04c:     	str	x8, [x23]
100a6a050:     	b.ne	0x100a69ca8 <_impl_backend$services$director_camera_route_service$$$function__4_create+0x1c00>
100a6a054:     	ldr	x8, [x23, #0x8]
100a6a058:     	ldr	x8, [x8, #0x30]
100a6a05c:     	mov	x0, x23
100a6a060:     	blr	x8
100a6a064:     	ldr	x8, [x26]
100a6a068:     	subs	x8, x8, #0x1
100a6a06c:     	str	x8, [x26]
100a6a070:     	b.ne	0x100a69cb8 <_impl_backend$services$director_camera_route_service$$$function__4_create+0x1c10>
100a6a074:     	ldr	x8, [x26, #0x8]
100a6a078:     	ldr	x8, [x8, #0x30]
100a6a07c:     	mov	x0, x26
100a6a080:     	blr	x8
100a6a084:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100a6a088:     	ldr	x8, [x8, #0x388]
100a6a08c:     	ldr	x8, [x8]
100a6a090:     	cbnz	x8, 0x100a69cc8 <_impl_backend$services$director_camera_route_service$$$function__4_create+0x1c20>
100a6a094:     	adrp	x0, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100a6a098:     	ldr	x0, [x0, #0x388]
100a6a09c:     	ldr	x8, [x0, #0x8]
100a6a0a0:     	ldr	x8, [x8, #0x30]
100a6a0a4:     	blr	x8
100a6a0a8:     	bl	0x100a6d044 <_module_var_accessor_backend$services$director_camera_route_service$ThreadingHTTPServer>
100a6a0ac:     	mov	x21, x0
100a6a0b0:     	cbnz	x0, 0x100a69cd4 <_impl_backend$services$director_camera_route_service$$$function__4_create+0x1c2c>
100a6a0b4:     	adrp	x8, 0x102610000 <__MergedGlobals.103+0x340>
100a6a0b8:     	ldr	x2, [x8, #0x910]
100a6a0bc:     	sub	x1, x29, #0xc0
100a6a0c0:     	ldr	x0, [sp, #0xe0]
100a6a0c4:     	bl	0x10256ea78 <_RAISE_CURRENT_EXCEPTION_NAME_ERROR>
100a6a0c8:     	mov	x24, #0x0               ; =0
100a6a0cc:     	mov	x25, #0x0               ; =0
100a6a0d0:     	mov	x22, #0x0               ; =0
100a6a0d4:     	mov	x28, #0x0               ; =0
100a6a0d8:     	mov	x27, #0x0               ; =0
100a6a0dc:     	mov	x11, #0x0               ; =0
100a6a0e0:     	b	0x100a6a11c <_impl_backend$services$director_camera_route_service$$$function__4_create+0x2074>
100a6a0e4:     	mov	x24, #0x0               ; =0
100a6a0e8:     	mov	x25, #0x0               ; =0
100a6a0ec:     	mov	x22, #0x0               ; =0
100a6a0f0:     	mov	x21, #0x0               ; =0
100a6a0f4:     	mov	x28, #0x0               ; =0
100a6a0f8:     	mov	x27, #0x0               ; =0
100a6a0fc:     	mov	x11, #0x0               ; =0
100a6a100:     	ldr	x9, [sp, #0xe0]
100a6a104:     	ldr	q0, [x9, #0x60]
100a6a108:     	stur	q0, [x29, #-0xc0]
100a6a10c:     	ldr	x8, [x9, #0x70]
100a6a110:     	stur	x8, [x29, #-0xb0]
100a6a114:     	stp	xzr, xzr, [x9, #0x68]
100a6a118:     	str	xzr, [x9, #0x60]
100a6a11c:     	mov	w1, #0x63               ; =99
100a6a120:     	ldr	x9, [sp, #0xd0]
100a6a124:     	ldr	x10, [sp, #0xb0]
100a6a128:     	b	0x100a69584 <_impl_backend$services$director_camera_route_service$$$function__4_create+0x14dc>
100a6a12c:     	mov	x24, #0x0               ; =0
100a6a130:     	mov	x25, #0x0               ; =0
100a6a134:     	mov	x22, #0x0               ; =0
100a6a138:     	mov	x21, #0x0               ; =0
100a6a13c:     	mov	x28, #0x0               ; =0
100a6a140:     	mov	x27, #0x0               ; =0
100a6a144:     	ldr	x9, [sp, #0xe0]
100a6a148:     	ldr	q0, [x9, #0x60]
100a6a14c:     	stur	q0, [x29, #-0xc0]
100a6a150:     	ldr	x8, [x9, #0x70]
100a6a154:     	stur	x8, [x29, #-0xb0]
100a6a158:     	stp	xzr, xzr, [x9, #0x68]
100a6a15c:     	str	xzr, [x9, #0x60]
100a6a160:     	mov	w1, #0x64               ; =100
100a6a164:     	ldr	x9, [sp, #0xd0]
100a6a168:     	ldp	x10, x11, [sp, #0xb0]
100a6a16c:     	b	0x100a69584 <_impl_backend$services$director_camera_route_service$$$function__4_create+0x14dc>
100a6a170:     	ldr	x9, [sp, #0xe0]
100a6a174:     	ldr	q0, [x9, #0x60]
100a6a178:     	stur	q0, [x29, #-0xc0]
100a6a17c:     	ldr	x8, [x9, #0x70]
100a6a180:     	stur	x8, [x29, #-0xb0]
100a6a184:     	stp	xzr, xzr, [x9, #0x68]
100a6a188:     	str	xzr, [x9, #0x60]
100a6a18c:     	ldur	q0, [x29, #-0xc0]
100a6a190:     	stur	q0, [x29, #-0x100]
100a6a194:     	ldur	x8, [x29, #-0xb0]
100a6a198:     	stur	x8, [x29, #-0xf0]
100a6a19c:     	mov	x24, #0x0               ; =0
100a6a1a0:     	mov	x25, #0x0               ; =0
100a6a1a4:     	mov	x22, #0x0               ; =0
100a6a1a8:     	mov	x21, #0x0               ; =0
100a6a1ac:     	mov	x28, #0x0               ; =0
100a6a1b0:     	ldur	q0, [x29, #-0x100]
100a6a1b4:     	stur	q0, [x29, #-0xc0]
100a6a1b8:     	ldur	x8, [x29, #-0xf0]
100a6a1bc:     	stur	x8, [x29, #-0xb0]
100a6a1c0:     	mov	w1, #0x66               ; =102
100a6a1c4:     	ldr	x9, [sp, #0xd0]
100a6a1c8:     	ldp	x27, x10, [sp, #0xa8]
100a6a1cc:     	ldr	x11, [sp, #0xb8]
100a6a1d0:     	b	0x100a69584 <_impl_backend$services$director_camera_route_service$$$function__4_create+0x14dc>
100a6a1d4:     	ldr	x8, [sp, #0xe0]
100a6a1d8:     	ldr	x11, [x8, #0x60]!
100a6a1dc:     	ldr	x10, [sp, #0xe0]
100a6a1e0:     	ldp	x9, x10, [x10, #0x68]
100a6a1e4:     	stp	x11, x9, [x29, #-0xc0]
100a6a1e8:     	stur	x10, [x29, #-0xb0]
100a6a1ec:     	stp	xzr, xzr, [x8, #0x8]
100a6a1f0:     	str	xzr, [x8]
100a6a1f4:     	ldr	x8, [x21]
100a6a1f8:     	subs	x8, x8, #0x1
100a6a1fc:     	str	x8, [x21]
100a6a200:     	b.ne	0x100a6a18c <_impl_backend$services$director_camera_route_service$$$function__4_create+0x20e4>
100a6a204:     	ldr	x8, [x21, #0x8]
100a6a208:     	ldr	x8, [x8, #0x30]
100a6a20c:     	mov	x0, x21
100a6a210:     	blr	x8
100a6a214:     	b	0x100a6a18c <_impl_backend$services$director_camera_route_service$$$function__4_create+0x20e4>
100a6a218:     	mov	x21, #0x0               ; =0
100a6a21c:     	ldur	q0, [x29, #-0xc0]
100a6a220:     	stur	q0, [x29, #-0x80]
100a6a224:     	ldur	x8, [x29, #-0xb0]
100a6a228:     	stur	x8, [x29, #-0x70]
100a6a22c:     	stp	xzr, xzr, [x29, #-0xb8]
100a6a230:     	stur	xzr, [x29, #-0xc0]
100a6a234:     	ldr	x8, [x22]
100a6a238:     	subs	x8, x8, #0x1
100a6a23c:     	str	x8, [x22]
100a6a240:     	b.ne	0x100a6a254 <_impl_backend$services$director_camera_route_service$$$function__4_create+0x21ac>
100a6a244:     	ldr	x8, [x22, #0x8]
100a6a248:     	ldr	x8, [x8, #0x30]
100a6a24c:     	mov	x0, x22
100a6a250:     	blr	x8
100a6a254:     	ldur	q0, [x29, #-0x80]
100a6a258:     	stur	q0, [x29, #-0x100]
100a6a25c:     	ldur	x8, [x29, #-0x70]
100a6a260:     	stur	x8, [x29, #-0xf0]
100a6a264:     	stp	xzr, xzr, [x29, #-0xb8]
100a6a268:     	stur	xzr, [x29, #-0xc0]
100a6a26c:     	cbz	x28, 0x100a6a290 <_impl_backend$services$director_camera_route_service$$$function__4_create+0x21e8>
100a6a270:     	ldr	x8, [x28]
100a6a274:     	subs	x8, x8, #0x1
100a6a278:     	str	x8, [x28]
100a6a27c:     	b.ne	0x100a6a290 <_impl_backend$services$director_camera_route_service$$$function__4_create+0x21e8>
100a6a280:     	ldr	x8, [x28, #0x8]
100a6a284:     	ldr	x8, [x8, #0x30]
100a6a288:     	mov	x0, x28
100a6a28c:     	blr	x8
100a6a290:     	cbz	x21, 0x100a6a19c <_impl_backend$services$director_camera_route_service$$$function__4_create+0x20f4>
100a6a294:     	ldr	x8, [x21]
100a6a298:     	subs	x8, x8, #0x1
100a6a29c:     	str	x8, [x21]
100a6a2a0:     	b.ne	0x100a6a19c <_impl_backend$services$director_camera_route_service$$$function__4_create+0x20f4>
100a6a2a4:     	ldr	x8, [x21, #0x8]
100a6a2a8:     	ldr	x8, [x8, #0x30]
100a6a2ac:     	mov	x0, x21
100a6a2b0:     	blr	x8
100a6a2b4:     	b	0x100a6a19c <_impl_backend$services$director_camera_route_service$$$function__4_create+0x20f4>
100a6a2b8:     	ldr	x8, [x22, #0x8]
100a6a2bc:     	ldr	x8, [x8, #0x30]
100a6a2c0:     	mov	x0, x22
100a6a2c4:     	blr	x8
100a6a2c8:     	ldr	x8, [x28]
100a6a2cc:     	cbnz	x8, 0x100a69f90 <_impl_backend$services$director_camera_route_service$$$function__4_create+0x1ee8>
100a6a2d0:     	mov	x0, x28
100a6a2d4:     	ldr	x8, [x28, #0x8]
100a6a2d8:     	ldr	x8, [x8, #0x30]
100a6a2dc:     	blr	x8
100a6a2e0:     	ldr	x8, [x21]
100a6a2e4:     	cbnz	x8, 0x100a69f98 <_impl_backend$services$director_camera_route_service$$$function__4_create+0x1ef0>
100a6a2e8:     	mov	x0, x21
100a6a2ec:     	ldr	x8, [x21, #0x8]
100a6a2f0:     	ldr	x8, [x8, #0x30]
100a6a2f4:     	blr	x8
100a6a2f8:     	mov	x0, x28
100a6a2fc:     	bl	0x100a66378 <_CHECK_IF_TRUE>
100a6a300:     	cmn	w0, #0x1
100a6a304:     	b.eq	0x100a6a3e0 <_impl_backend$services$director_camera_route_service$$$function__4_create+0x2338>
100a6a308:     	mov	x22, x0
100a6a30c:     	mov	x0, x21
100a6a310:     	bl	0x100a66378 <_CHECK_IF_TRUE>
100a6a314:     	cmn	w0, #0x1
100a6a318:     	b.eq	0x100a6a3e0 <_impl_backend$services$director_camera_route_service$$$function__4_create+0x2338>
100a6a31c:     	adrp	x9, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100a6a320:     	ldr	x9, [x9, #0x380]
100a6a324:     	cmp	w22, #0x0
100a6a328:     	csel	x8, x9, x24, eq
100a6a32c:     	cmp	w0, #0x0
100a6a330:     	mov	x20, x9
100a6a334:     	csel	x1, x9, x24, eq
100a6a338:     	mov	x0, x8
100a6a33c:     	bl	0x1025898b4 <_RICH_COMPARE_NE_NBOOL_OBJECT_OBJECT>
100a6a340:     	cmp	w0, #0x1
100a6a344:     	b.ne	0x100a6a410 <_impl_backend$services$director_camera_route_service$$$function__4_create+0x2368>
100a6a348:     	mov	w8, #0x68               ; =104
100a6a34c:     	ldp	x1, x9, [sp, #0xb8]
100a6a350:     	str	w8, [x9, #0x28]
100a6a354:     	adrp	x8, 0x102610000 <__MergedGlobals.103+0x340>
100a6a358:     	ldr	x2, [x8, #0x938]
100a6a35c:     	ldr	x0, [sp, #0xe0]
100a6a360:     	bl	0x1025753f4 <_CALL_METHOD_NO_ARGS>
100a6a364:     	cbz	x0, 0x100a6a7bc <_impl_backend$services$director_camera_route_service$$$function__4_create+0x2714>
100a6a368:     	ldr	x8, [x0]
100a6a36c:     	subs	x8, x8, #0x1
100a6a370:     	str	x8, [x0]
100a6a374:     	b.ne	0x100a6a384 <_impl_backend$services$director_camera_route_service$$$function__4_create+0x22dc>
100a6a378:     	ldr	x8, [x0, #0x8]
100a6a37c:     	ldr	x8, [x8, #0x30]
100a6a380:     	blr	x8
100a6a384:     	adrp	x8, 0x102610000 <__MergedGlobals.103+0x340>
100a6a388:     	ldr	x2, [x8, #0x940]
100a6a38c:     	mov	w8, #0x69               ; =105
100a6a390:     	ldr	x23, [sp, #0xc0]
100a6a394:     	str	w8, [x23, #0x28]
100a6a398:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100a6a39c:     	ldr	x8, [x8, #0x1e8]
100a6a3a0:     	ldr	x1, [x8]
100a6a3a4:     	ldr	x19, [sp, #0xe0]
100a6a3a8:     	mov	x0, x19
100a6a3ac:     	bl	0x10256a528 <_CALL_FUNCTION_WITH_SINGLE_ARG>
100a6a3b0:     	stur	x0, [x29, #-0xc0]
100a6a3b4:     	sub	x1, x29, #0xc0
100a6a3b8:     	mov	x0, x19
100a6a3bc:     	bl	0x102413e7c <_RAISE_EXCEPTION_WITH_TYPE>
100a6a3c0:     	mov	w1, #0x69               ; =105
100a6a3c4:     	mov	x24, #0x0               ; =0
100a6a3c8:     	mov	x25, #0x0               ; =0
100a6a3cc:     	mov	x22, #0x0               ; =0
100a6a3d0:     	ldr	x9, [sp, #0xd0]
100a6a3d4:     	ldp	x27, x10, [sp, #0xa8]
100a6a3d8:     	ldr	x11, [sp, #0xb8]
100a6a3dc:     	b	0x100a68964 <_impl_backend$services$director_camera_route_service$$$function__4_create+0x8bc>
100a6a3e0:     	mov	x24, #0x0               ; =0
100a6a3e4:     	mov	x25, #0x0               ; =0
100a6a3e8:     	mov	x22, #0x0               ; =0
100a6a3ec:     	ldr	x9, [sp, #0xe0]
100a6a3f0:     	ldr	q0, [x9, #0x60]
100a6a3f4:     	stur	q0, [x29, #-0xc0]
100a6a3f8:     	ldr	x8, [x9, #0x70]
100a6a3fc:     	stur	x8, [x29, #-0xb0]
100a6a400:     	stp	xzr, xzr, [x9, #0x68]
100a6a404:     	str	xzr, [x9, #0x60]
100a6a408:     	mov	w1, #0x67               ; =103
100a6a40c:     	b	0x100a6a1c4 <_impl_backend$services$director_camera_route_service$$$function__4_create+0x211c>
100a6a410:     	mov	x0, x28
100a6a414:     	bl	0x100a66378 <_CHECK_IF_TRUE>
100a6a418:     	cbz	w0, 0x100a6a468 <_impl_backend$services$director_camera_route_service$$$function__4_create+0x23c0>
100a6a41c:     	cmn	w0, #0x1
100a6a420:     	b.eq	0x100a6a438 <_impl_backend$services$director_camera_route_service$$$function__4_create+0x2390>
100a6a424:     	mov	x0, x21
100a6a428:     	bl	0x100a66378 <_CHECK_IF_TRUE>
100a6a42c:     	cbz	w0, 0x100a6a468 <_impl_backend$services$director_camera_route_service$$$function__4_create+0x23c0>
100a6a430:     	cmn	w0, #0x1
100a6a434:     	b.ne	0x100a6a8b8 <_impl_backend$services$director_camera_route_service$$$function__4_create+0x2810>
100a6a438:     	mov	x24, #0x0               ; =0
100a6a43c:     	mov	x25, #0x0               ; =0
100a6a440:     	mov	x22, #0x0               ; =0
100a6a444:     	ldr	x9, [sp, #0xe0]
100a6a448:     	ldr	q0, [x9, #0x60]
100a6a44c:     	stur	q0, [x29, #-0xc0]
100a6a450:     	ldr	x8, [x9, #0x70]
100a6a454:     	stur	x8, [x29, #-0xb0]
100a6a458:     	stp	xzr, xzr, [x9, #0x68]
100a6a45c:     	str	xzr, [x9, #0x60]
100a6a460:     	mov	w1, #0x6a               ; =106
100a6a464:     	b	0x100a6a1c4 <_impl_backend$services$director_camera_route_service$$$function__4_create+0x211c>
100a6a468:     	str	xzr, [sp, #0xa0]
100a6a46c:     	adrp	x8, 0x102610000 <__MergedGlobals.103+0x340>
100a6a470:     	ldr	x2, [x8, #0x6c0]
100a6a474:     	ldp	x1, x0, [sp, #0xd8]
100a6a478:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
100a6a47c:     	str	x0, [sp, #0x98]
100a6a480:     	cbz	x0, 0x100a6b270 <_impl_backend$services$director_camera_route_service$$$function__4_create+0x31c8>
100a6a484:     	ldr	x2, [x19, #0xb0]
100a6a488:     	ldr	x0, [sp, #0xe0]
100a6a48c:     	ldr	x1, [sp, #0x98]
100a6a490:     	bl	0x102421048 <_LOOKUP_SPECIAL>
100a6a494:     	cbz	x0, 0x100a6a7ec <_impl_backend$services$director_camera_route_service$$$function__4_create+0x2744>
100a6a498:     	mov	x25, x0
100a6a49c:     	mov	w8, #0x73               ; =115
100a6a4a0:     	ldr	x9, [sp, #0xc0]
100a6a4a4:     	str	w8, [x9, #0x28]
100a6a4a8:     	ldr	x0, [sp, #0xe0]
100a6a4ac:     	mov	x1, x25
100a6a4b0:     	bl	0x102569fa0 <_CALL_FUNCTION_NO_ARGS>
100a6a4b4:     	str	x0, [sp, #0x90]
100a6a4b8:     	ldr	x8, [x25]
100a6a4bc:     	subs	x8, x8, #0x1
100a6a4c0:     	str	x8, [x25]
100a6a4c4:     	b.ne	0x100a6a4d8 <_impl_backend$services$director_camera_route_service$$$function__4_create+0x2430>
100a6a4c8:     	ldr	x8, [x25, #0x8]
100a6a4cc:     	ldr	x8, [x8, #0x30]
100a6a4d0:     	mov	x0, x25
100a6a4d4:     	blr	x8
100a6a4d8:     	ldr	x8, [sp, #0x90]
100a6a4dc:     	cbz	x8, 0x100a6a7ec <_impl_backend$services$director_camera_route_service$$$function__4_create+0x2744>
100a6a4e0:     	ldr	x2, [x19, #0xb8]
100a6a4e4:     	ldr	x0, [sp, #0xe0]
100a6a4e8:     	ldr	x1, [sp, #0x98]
100a6a4ec:     	bl	0x102421048 <_LOOKUP_SPECIAL>
100a6a4f0:     	str	x0, [sp, #0x88]
100a6a4f4:     	cbz	x0, 0x100a6a7f0 <_impl_backend$services$director_camera_route_service$$$function__4_create+0x2748>
100a6a4f8:     	adrp	x8, 0x102610000 <__MergedGlobals.103+0x340>
100a6a4fc:     	ldr	x25, [x8, #0x990]
100a6a500:     	bl	0x100a6d28c <_module_var_accessor_backend$services$director_camera_route_service$secrets>
100a6a504:     	cbz	x0, 0x100a6b6a4 <_impl_backend$services$director_camera_route_service$$$function__4_create+0x35fc>
100a6a508:     	mov	x1, x0
100a6a50c:     	mov	w8, #0x74               ; =116
100a6a510:     	ldr	x9, [sp, #0xc0]
100a6a514:     	str	w8, [x9, #0x28]
100a6a518:     	adrp	x23, 0x102610000 <__MergedGlobals.103+0x340>
100a6a51c:     	add	x23, x23, #0x9a0
100a6a520:     	ldp	x2, x8, [x23]
100a6a524:     	ldr	x3, [x8, #0x18]
100a6a528:     	ldr	x0, [sp, #0xe0]
100a6a52c:     	bl	0x102575514 <_CALL_METHOD_WITH_SINGLE_ARG>
100a6a530:     	cbz	x0, 0x100a6aa24 <_impl_backend$services$director_camera_route_service$$$function__4_create+0x297c>
100a6a534:     	mov	x26, x0
100a6a538:     	mov	w0, #0x6                ; =6
100a6a53c:     	bl	0x102592fd0 <dyld_stub_binder+0x102592fd0>
100a6a540:     	mov	x22, x0
100a6a544:     	mov	x1, x25
100a6a548:     	mov	x2, x26
100a6a54c:     	bl	0x102592904 <dyld_stub_binder+0x102592904>
100a6a550:     	ldr	x8, [x26]
100a6a554:     	subs	x8, x8, #0x1
100a6a558:     	str	x8, [x26]
100a6a55c:     	b.ne	0x100a6a570 <_impl_backend$services$director_camera_route_service$$$function__4_create+0x24c8>
100a6a560:     	ldr	x8, [x26, #0x8]
100a6a564:     	ldr	x8, [x8, #0x30]
100a6a568:     	mov	x0, x26
100a6a56c:     	blr	x8
100a6a570:     	adrp	x8, 0x102610000 <__MergedGlobals.103+0x340>
100a6a574:     	ldr	x25, [x8, #0x728]
100a6a578:     	bl	0x100a6d28c <_module_var_accessor_backend$services$director_camera_route_service$secrets>
100a6a57c:     	cbz	x0, 0x100a6b6bc <_impl_backend$services$director_camera_route_service$$$function__4_create+0x3614>
100a6a580:     	mov	x1, x0
100a6a584:     	mov	w8, #0x74               ; =116
100a6a588:     	ldr	x9, [sp, #0xc0]
100a6a58c:     	str	w8, [x9, #0x28]
100a6a590:     	ldp	x2, x8, [x23]
100a6a594:     	ldr	x3, [x8, #0x18]
100a6a598:     	ldr	x0, [sp, #0xe0]
100a6a59c:     	bl	0x102575514 <_CALL_METHOD_WITH_SINGLE_ARG>
100a6a5a0:     	cbz	x0, 0x100a6abdc <_impl_backend$services$director_camera_route_service$$$function__4_create+0x2b34>
100a6a5a4:     	mov	x26, x0
100a6a5a8:     	mov	x0, x22
100a6a5ac:     	mov	x1, x25
100a6a5b0:     	mov	x2, x26
100a6a5b4:     	bl	0x102592904 <dyld_stub_binder+0x102592904>
100a6a5b8:     	ldr	x8, [x26]
100a6a5bc:     	subs	x8, x8, #0x1
100a6a5c0:     	str	x8, [x26]
100a6a5c4:     	b.ne	0x100a6a5d8 <_impl_backend$services$director_camera_route_service$$$function__4_create+0x2530>
100a6a5c8:     	ldr	x8, [x26, #0x8]
100a6a5cc:     	ldr	x8, [x8, #0x30]
100a6a5d0:     	mov	x0, x26
100a6a5d4:     	blr	x8
100a6a5d8:     	adrp	x8, 0x102610000 <__MergedGlobals.103+0x340>
100a6a5dc:     	ldr	x8, [x8, #0x710]
100a6a5e0:     	str	x8, [sp, #0x80]
100a6a5e4:     	bl	0x100a66438 <_module_var_accessor_backend$services$director_camera_route_service$time>
100a6a5e8:     	cbz	x0, 0x100a6b6c8 <_impl_backend$services$director_camera_route_service$$$function__4_create+0x3620>
100a6a5ec:     	mov	x1, x0
100a6a5f0:     	mov	w8, #0x74               ; =116
100a6a5f4:     	ldr	x9, [sp, #0xc0]
100a6a5f8:     	str	w8, [x9, #0x28]
100a6a5fc:     	adrp	x8, 0x102610000 <__MergedGlobals.103+0x340>
100a6a600:     	ldr	x2, [x8, #0x708]
100a6a604:     	ldr	x0, [sp, #0xe0]
100a6a608:     	bl	0x1025753f4 <_CALL_METHOD_NO_ARGS>
100a6a60c:     	cbz	x0, 0x100a6abdc <_impl_backend$services$director_camera_route_service$$$function__4_create+0x2b34>
100a6a610:     	mov	x25, x0
100a6a614:     	adrp	x8, 0x102610000 <__MergedGlobals.103+0x340>
100a6a618:     	ldr	x2, [x8, #0x6a8]
100a6a61c:     	ldp	x1, x0, [sp, #0xd8]
100a6a620:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
100a6a624:     	cbz	x0, 0x100a6ab18 <_impl_backend$services$director_camera_route_service$$$function__4_create+0x2a70>
100a6a628:     	mov	x26, x0
100a6a62c:     	mov	x0, x25
100a6a630:     	mov	x1, x26
100a6a634:     	bl	0x1024238a0 <_BINARY_OPERATION_ADD_OBJECT_OBJECT_OBJECT>
100a6a638:     	mov	x23, x0
100a6a63c:     	ldr	x8, [x25]
100a6a640:     	subs	x8, x8, #0x1
100a6a644:     	str	x8, [x25]
100a6a648:     	b.eq	0x100a6aba8 <_impl_backend$services$director_camera_route_service$$$function__4_create+0x2b00>
100a6a64c:     	ldr	x8, [x26]
100a6a650:     	subs	x8, x8, #0x1
100a6a654:     	str	x8, [x26]
100a6a658:     	b.eq	0x100a6abc8 <_impl_backend$services$director_camera_route_service$$$function__4_create+0x2b20>
100a6a65c:     	cbz	x23, 0x100a6abdc <_impl_backend$services$director_camera_route_service$$$function__4_create+0x2b34>
100a6a660:     	mov	x0, x22
100a6a664:     	ldr	x1, [sp, #0x80]
100a6a668:     	mov	x2, x23
100a6a66c:     	bl	0x102592904 <dyld_stub_binder+0x102592904>
100a6a670:     	ldr	x8, [x23]
100a6a674:     	subs	x8, x8, #0x1
100a6a678:     	str	x8, [x23]
100a6a67c:     	b.ne	0x100a6a690 <_impl_backend$services$director_camera_route_service$$$function__4_create+0x25e8>
100a6a680:     	ldr	x8, [x23, #0x8]
100a6a684:     	ldr	x8, [x8, #0x30]
100a6a688:     	mov	x0, x23
100a6a68c:     	blr	x8
100a6a690:     	adrp	x26, 0x102610000 <__MergedGlobals.103+0x340>
100a6a694:     	add	x26, x26, #0x6d8
100a6a698:     	ldr	x1, [x26, #0xb0]
100a6a69c:     	ldr	x2, [x19, #0x20]
100a6a6a0:     	mov	x0, x22
100a6a6a4:     	bl	0x102592904 <dyld_stub_binder+0x102592904>
100a6a6a8:     	ldr	x1, [x26, #0xa0]
100a6a6ac:     	adrp	x2, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100a6a6b0:     	ldr	x2, [x2, #0x388]
100a6a6b4:     	mov	x0, x22
100a6a6b8:     	bl	0x102592904 <dyld_stub_binder+0x102592904>
100a6a6bc:     	ldr	x1, [x26, #0x2d8]
100a6a6c0:     	ldr	x2, [x19, #0x10]
100a6a6c4:     	mov	x0, x22
100a6a6c8:     	bl	0x102592904 <dyld_stub_binder+0x102592904>
100a6a6cc:     	ldr	x2, [x26]
100a6a6d0:     	ldp	x1, x0, [sp, #0xd8]
100a6a6d4:     	mov	x3, x22
100a6a6d8:     	bl	0x10240d244 <_SET_ATTRIBUTE>
100a6a6dc:     	mov	x25, x0
100a6a6e0:     	ldr	x8, [x22]
100a6a6e4:     	subs	x8, x8, #0x1
100a6a6e8:     	str	x8, [x22]
100a6a6ec:     	b.ne	0x100a6a700 <_impl_backend$services$director_camera_route_service$$$function__4_create+0x2658>
100a6a6f0:     	ldr	x8, [x22, #0x8]
100a6a6f4:     	ldr	x8, [x8, #0x30]
100a6a6f8:     	mov	x0, x22
100a6a6fc:     	blr	x8
100a6a700:     	tbz	w25, #0x0, 0x100a6aa24 <_impl_backend$services$director_camera_route_service$$$function__4_create+0x297c>
100a6a704:     	adrp	x8, 0x102610000 <__MergedGlobals.103+0x340>
100a6a708:     	ldr	x2, [x8, #0x6c8]
100a6a70c:     	ldp	x1, x0, [sp, #0xd8]
100a6a710:     	ldr	x3, [sp, #0xb8]
100a6a714:     	bl	0x10240d244 <_SET_ATTRIBUTE>
100a6a718:     	tbz	w0, #0x0, 0x100a6b4ac <_impl_backend$services$director_camera_route_service$$$function__4_create+0x3404>
100a6a71c:     	bl	0x100a641cc <_module_var_accessor_backend$services$director_camera_route_service$threading>
100a6a720:     	cbz	x0, 0x100a6b6f0 <_impl_backend$services$director_camera_route_service$$$function__4_create+0x3648>
100a6a724:     	mov	x1, x0
100a6a728:     	adrp	x8, 0x102610000 <__MergedGlobals.103+0x340>
100a6a72c:     	ldr	x2, [x8, #0x9b8]
100a6a730:     	ldr	x0, [sp, #0xe0]
100a6a734:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
100a6a738:     	cbz	x0, 0x100a6b4d8 <_impl_backend$services$director_camera_route_service$$$function__4_create+0x3430>
100a6a73c:     	mov	x26, x0
100a6a740:     	adrp	x8, 0x102610000 <__MergedGlobals.103+0x340>
100a6a744:     	ldr	x2, [x8, #0x9c0]
100a6a748:     	ldr	x0, [sp, #0xe0]
100a6a74c:     	ldr	x1, [sp, #0xb8]
100a6a750:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
100a6a754:     	cbz	x0, 0x100a6b504 <_impl_backend$services$director_camera_route_service$$$function__4_create+0x345c>
100a6a758:     	mov	x25, x0
100a6a75c:     	adrp	x8, 0x102610000 <__MergedGlobals.103+0x340>
100a6a760:     	add	x8, x8, #0x9c8
100a6a764:     	ldr	x9, [x8]
100a6a768:     	mov	w10, #0x76              ; =118
100a6a76c:     	ldr	x11, [sp, #0xc0]
100a6a770:     	str	w10, [x11, #0x28]
100a6a774:     	stp	x0, x24, [x29, #-0x80]
100a6a778:     	stur	x9, [x29, #-0x70]
100a6a77c:     	ldr	x3, [x8, #0x8]
100a6a780:     	sub	x2, x29, #0x80
100a6a784:     	ldr	x0, [sp, #0xe0]
100a6a788:     	mov	x1, x26
100a6a78c:     	bl	0x10241b480 <_CALL_FUNCTION_WITH_NO_ARGS_KW_SPLIT>
100a6a790:     	mov	x24, x0
100a6a794:     	ldr	x8, [x26]
100a6a798:     	subs	x8, x8, #0x1
100a6a79c:     	str	x8, [x26]
100a6a7a0:     	b.eq	0x100a6b544 <_impl_backend$services$director_camera_route_service$$$function__4_create+0x349c>
100a6a7a4:     	ldr	x8, [x25]
100a6a7a8:     	subs	x8, x8, #0x1
100a6a7ac:     	str	x8, [x25]
100a6a7b0:     	b.eq	0x100a6b564 <_impl_backend$services$director_camera_route_service$$$function__4_create+0x34bc>
100a6a7b4:     	cbnz	x24, 0x100a6b578 <_impl_backend$services$director_camera_route_service$$$function__4_create+0x34d0>
100a6a7b8:     	b	0x100a6b4dc <_impl_backend$services$director_camera_route_service$$$function__4_create+0x3434>
100a6a7bc:     	mov	x24, #0x0               ; =0
100a6a7c0:     	mov	x25, #0x0               ; =0
100a6a7c4:     	mov	x22, #0x0               ; =0
100a6a7c8:     	ldr	x9, [sp, #0xe0]
100a6a7cc:     	ldr	q0, [x9, #0x60]
100a6a7d0:     	stur	q0, [x29, #-0xc0]
100a6a7d4:     	ldr	x8, [x9, #0x70]
100a6a7d8:     	stur	x8, [x29, #-0xb0]
100a6a7dc:     	stp	xzr, xzr, [x9, #0x68]
100a6a7e0:     	str	xzr, [x9, #0x60]
100a6a7e4:     	mov	w1, #0x68               ; =104
100a6a7e8:     	b	0x100a6a1c4 <_impl_backend$services$director_camera_route_service$$$function__4_create+0x211c>
100a6a7ec:     	str	xzr, [sp, #0x90]
100a6a7f0:     	ldr	x8, [sp, #0xe0]
100a6a7f4:     	ldr	x11, [x8, #0x60]!
100a6a7f8:     	mov	x25, #0x0               ; =0
100a6a7fc:     	mov	x24, #0x0               ; =0
100a6a800:     	str	xzr, [sp, #0x88]
100a6a804:     	ldr	x10, [sp, #0xe0]
100a6a808:     	ldp	x9, x10, [x10, #0x68]
100a6a80c:     	stp	x11, x9, [x29, #-0xc0]
100a6a810:     	stur	x10, [x29, #-0xb0]
100a6a814:     	stp	xzr, xzr, [x8, #0x8]
100a6a818:     	str	xzr, [x8]
100a6a81c:     	mov	w26, #0x73              ; =115
100a6a820:     	ldur	q0, [x29, #-0xc0]
100a6a824:     	str	q0, [sp, #0x110]
100a6a828:     	ldur	x8, [x29, #-0xb0]
100a6a82c:     	str	x8, [sp, #0x120]
100a6a830:     	stp	xzr, xzr, [x29, #-0xb8]
100a6a834:     	stur	xzr, [x29, #-0xc0]
100a6a838:     	ldr	x9, [sp, #0x98]
100a6a83c:     	ldr	x8, [x9]
100a6a840:     	subs	x8, x8, #0x1
100a6a844:     	str	x8, [x9]
100a6a848:     	b.ne	0x100a6a85c <_impl_backend$services$director_camera_route_service$$$function__4_create+0x27b4>
100a6a84c:     	ldr	x0, [sp, #0x98]
100a6a850:     	ldr	x8, [x0, #0x8]
100a6a854:     	ldr	x8, [x8, #0x30]
100a6a858:     	blr	x8
100a6a85c:     	ldr	x8, [sp, #0x90]
100a6a860:     	cbz	x8, 0x100a6a888 <_impl_backend$services$director_camera_route_service$$$function__4_create+0x27e0>
100a6a864:     	ldr	x9, [sp, #0x90]
100a6a868:     	ldr	x8, [x9]
100a6a86c:     	subs	x8, x8, #0x1
100a6a870:     	str	x8, [x9]
100a6a874:     	b.ne	0x100a6a888 <_impl_backend$services$director_camera_route_service$$$function__4_create+0x27e0>
100a6a878:     	ldr	x0, [sp, #0x90]
100a6a87c:     	ldr	x8, [x0, #0x8]
100a6a880:     	ldr	x8, [x8, #0x30]
100a6a884:     	blr	x8
100a6a888:     	ldr	x8, [sp, #0x88]
100a6a88c:     	cbz	x8, 0x100a6b2a4 <_impl_backend$services$director_camera_route_service$$$function__4_create+0x31fc>
100a6a890:     	ldr	x9, [sp, #0x88]
100a6a894:     	ldr	x8, [x9]
100a6a898:     	subs	x8, x8, #0x1
100a6a89c:     	str	x8, [x9]
100a6a8a0:     	b.ne	0x100a6b2a4 <_impl_backend$services$director_camera_route_service$$$function__4_create+0x31fc>
100a6a8a4:     	ldr	x0, [sp, #0x88]
100a6a8a8:     	ldr	x8, [x0, #0x8]
100a6a8ac:     	ldr	x8, [x8, #0x30]
100a6a8b0:     	blr	x8
100a6a8b4:     	b	0x100a6b2a4 <_impl_backend$services$director_camera_route_service$$$function__4_create+0x31fc>
100a6a8b8:     	bl	0x100a6d168 <_module_var_accessor_backend$services$director_camera_route_service$ssl>
100a6a8bc:     	cbz	x0, 0x100a6b714 <_impl_backend$services$director_camera_route_service$$$function__4_create+0x366c>
100a6a8c0:     	mov	x1, x0
100a6a8c4:     	adrp	x8, 0x102610000 <__MergedGlobals.103+0x340>
100a6a8c8:     	ldr	x2, [x8, #0x950]
100a6a8cc:     	ldr	x0, [sp, #0xe0]
100a6a8d0:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
100a6a8d4:     	cbz	x0, 0x100a6aacc <_impl_backend$services$director_camera_route_service$$$function__4_create+0x2a24>
100a6a8d8:     	mov	x25, x0
100a6a8dc:     	bl	0x100a6d168 <_module_var_accessor_backend$services$director_camera_route_service$ssl>
100a6a8e0:     	cbz	x0, 0x100a6b72c <_impl_backend$services$director_camera_route_service$$$function__4_create+0x3684>
100a6a8e4:     	mov	x1, x0
100a6a8e8:     	adrp	x8, 0x102610000 <__MergedGlobals.103+0x340>
100a6a8ec:     	ldr	x2, [x8, #0x958]
100a6a8f0:     	ldr	x0, [sp, #0xe0]
100a6a8f4:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
100a6a8f8:     	cbz	x0, 0x100a6aa4c <_impl_backend$services$director_camera_route_service$$$function__4_create+0x29a4>
100a6a8fc:     	mov	x26, x0
100a6a900:     	mov	w8, #0x6c               ; =108
100a6a904:     	ldr	x9, [sp, #0xc0]
100a6a908:     	str	w8, [x9, #0x28]
100a6a90c:     	ldr	x0, [sp, #0xe0]
100a6a910:     	mov	x1, x25
100a6a914:     	mov	x2, x26
100a6a918:     	bl	0x10256a528 <_CALL_FUNCTION_WITH_SINGLE_ARG>
100a6a91c:     	str	x0, [sp, #0xa0]
100a6a920:     	ldr	x8, [x25]
100a6a924:     	subs	x8, x8, #0x1
100a6a928:     	str	x8, [x25]
100a6a92c:     	b.eq	0x100a6aa94 <_impl_backend$services$director_camera_route_service$$$function__4_create+0x29ec>
100a6a930:     	ldr	x8, [x26]
100a6a934:     	subs	x8, x8, #0x1
100a6a938:     	str	x8, [x26]
100a6a93c:     	b.eq	0x100a6aab4 <_impl_backend$services$director_camera_route_service$$$function__4_create+0x2a0c>
100a6a940:     	ldr	x8, [sp, #0xa0]
100a6a944:     	cbz	x8, 0x100a6aacc <_impl_backend$services$director_camera_route_service$$$function__4_create+0x2a24>
100a6a948:     	mov	w8, #0x6d               ; =109
100a6a94c:     	ldr	x9, [sp, #0xc0]
100a6a950:     	str	w8, [x9, #0x28]
100a6a954:     	stp	x28, x21, [x29, #-0x80]
100a6a958:     	adrp	x8, 0x102610000 <__MergedGlobals.103+0x340>
100a6a95c:     	ldr	x2, [x8, #0x960]
100a6a960:     	sub	x3, x29, #0x80
100a6a964:     	ldr	x0, [sp, #0xe0]
100a6a968:     	ldr	x1, [sp, #0xa0]
100a6a96c:     	bl	0x102575604 <_CALL_METHOD_WITH_ARGS2>
100a6a970:     	cbz	x0, 0x100a6aaf4 <_impl_backend$services$director_camera_route_service$$$function__4_create+0x2a4c>
100a6a974:     	ldr	x8, [x0]
100a6a978:     	subs	x8, x8, #0x1
100a6a97c:     	str	x8, [x0]
100a6a980:     	b.ne	0x100a6a990 <_impl_backend$services$director_camera_route_service$$$function__4_create+0x28e8>
100a6a984:     	ldr	x8, [x0, #0x8]
100a6a988:     	ldr	x8, [x8, #0x30]
100a6a98c:     	blr	x8
100a6a990:     	adrp	x8, 0x102610000 <__MergedGlobals.103+0x340>
100a6a994:     	ldr	x2, [x8, #0x968]
100a6a998:     	ldr	x0, [sp, #0xe0]
100a6a99c:     	ldr	x1, [sp, #0xa0]
100a6a9a0:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
100a6a9a4:     	cbz	x0, 0x100a6b2cc <_impl_backend$services$director_camera_route_service$$$function__4_create+0x3224>
100a6a9a8:     	mov	x25, x0
100a6a9ac:     	adrp	x22, 0x102610000 <__MergedGlobals.103+0x340>
100a6a9b0:     	ldr	x2, [x22, #0x970]
100a6a9b4:     	ldr	x0, [sp, #0xe0]
100a6a9b8:     	ldr	x1, [sp, #0xb8]
100a6a9bc:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
100a6a9c0:     	cbz	x0, 0x100a6ab68 <_impl_backend$services$director_camera_route_service$$$function__4_create+0x2ac0>
100a6a9c4:     	mov	x26, x0
100a6a9c8:     	mov	w8, #0x6e               ; =110
100a6a9cc:     	ldr	x9, [sp, #0xc0]
100a6a9d0:     	str	w8, [x9, #0x28]
100a6a9d4:     	stur	x0, [x29, #-0x80]
100a6a9d8:     	adrp	x8, 0x102610000 <__MergedGlobals.103+0x340>
100a6a9dc:     	add	x8, x8, #0x978
100a6a9e0:     	ldp	x9, x4, [x8]
100a6a9e4:     	sub	x2, x29, #0x80
100a6a9e8:     	add	x3, x9, #0x18
100a6a9ec:     	ldr	x0, [sp, #0xe0]
100a6a9f0:     	mov	x1, x25
100a6a9f4:     	bl	0x10241b82c <_CALL_FUNCTION_WITH_ARGS1_KW_SPLIT>
100a6a9f8:     	mov	x23, x0
100a6a9fc:     	ldr	x8, [x25]
100a6aa00:     	subs	x8, x8, #0x1
100a6aa04:     	str	x8, [x25]
100a6aa08:     	b.eq	0x100a6b1ac <_impl_backend$services$director_camera_route_service$$$function__4_create+0x3104>
100a6aa0c:     	ldr	x8, [x26]
100a6aa10:     	subs	x8, x8, #0x1
100a6aa14:     	str	x8, [x26]
100a6aa18:     	b.eq	0x100a6b1cc <_impl_backend$services$director_camera_route_service$$$function__4_create+0x3124>
100a6aa1c:     	cbnz	x23, 0x100a6b1e0 <_impl_backend$services$director_camera_route_service$$$function__4_create+0x3138>
100a6aa20:     	b	0x100a6b2cc <_impl_backend$services$director_camera_route_service$$$function__4_create+0x3224>
100a6aa24:     	mov	x24, #0x0               ; =0
100a6aa28:     	mov	x25, #0x0               ; =0
100a6aa2c:     	ldr	x9, [sp, #0xe0]
100a6aa30:     	ldr	q0, [x9, #0x60]
100a6aa34:     	stur	q0, [x29, #-0xc0]
100a6aa38:     	ldr	x8, [x9, #0x70]
100a6aa3c:     	stur	x8, [x29, #-0xb0]
100a6aa40:     	stp	xzr, xzr, [x9, #0x68]
100a6aa44:     	str	xzr, [x9, #0x60]
100a6aa48:     	b	0x100a6ac20 <_impl_backend$services$director_camera_route_service$$$function__4_create+0x2b78>
100a6aa4c:     	ldr	x9, [sp, #0xe0]
100a6aa50:     	ldr	q0, [x9, #0x60]
100a6aa54:     	stur	q0, [x29, #-0xc0]
100a6aa58:     	ldr	x8, [x9, #0x70]
100a6aa5c:     	stur	x8, [x29, #-0xb0]
100a6aa60:     	stp	xzr, xzr, [x9, #0x68]
100a6aa64:     	str	xzr, [x9, #0x60]
100a6aa68:     	ldr	x8, [x25]
100a6aa6c:     	subs	x8, x8, #0x1
100a6aa70:     	str	x8, [x25]
100a6aa74:     	b.ne	0x100a6aa88 <_impl_backend$services$director_camera_route_service$$$function__4_create+0x29e0>
100a6aa78:     	ldr	x8, [x25, #0x8]
100a6aa7c:     	ldr	x8, [x8, #0x30]
100a6aa80:     	mov	x0, x25
100a6aa84:     	blr	x8
100a6aa88:     	str	xzr, [sp, #0xa0]
100a6aa8c:     	mov	w1, #0x6c               ; =108
100a6aa90:     	b	0x100a6b2ec <_impl_backend$services$director_camera_route_service$$$function__4_create+0x3244>
100a6aa94:     	ldr	x8, [x25, #0x8]
100a6aa98:     	ldr	x8, [x8, #0x30]
100a6aa9c:     	mov	x0, x25
100a6aaa0:     	blr	x8
100a6aaa4:     	ldr	x8, [x26]
100a6aaa8:     	subs	x8, x8, #0x1
100a6aaac:     	str	x8, [x26]
100a6aab0:     	b.ne	0x100a6a940 <_impl_backend$services$director_camera_route_service$$$function__4_create+0x2898>
100a6aab4:     	ldr	x8, [x26, #0x8]
100a6aab8:     	ldr	x8, [x8, #0x30]
100a6aabc:     	mov	x0, x26
100a6aac0:     	blr	x8
100a6aac4:     	ldr	x8, [sp, #0xa0]
100a6aac8:     	cbnz	x8, 0x100a6a948 <_impl_backend$services$director_camera_route_service$$$function__4_create+0x28a0>
100a6aacc:     	str	xzr, [sp, #0xa0]
100a6aad0:     	ldr	x9, [sp, #0xe0]
100a6aad4:     	ldr	q0, [x9, #0x60]
100a6aad8:     	stur	q0, [x29, #-0xc0]
100a6aadc:     	ldr	x8, [x9, #0x70]
100a6aae0:     	stur	x8, [x29, #-0xb0]
100a6aae4:     	stp	xzr, xzr, [x9, #0x68]
100a6aae8:     	str	xzr, [x9, #0x60]
100a6aaec:     	mov	w1, #0x6c               ; =108
100a6aaf0:     	b	0x100a6b2ec <_impl_backend$services$director_camera_route_service$$$function__4_create+0x3244>
100a6aaf4:     	ldr	x9, [sp, #0xe0]
100a6aaf8:     	ldr	q0, [x9, #0x60]
100a6aafc:     	stur	q0, [x29, #-0xc0]
100a6ab00:     	ldr	x8, [x9, #0x70]
100a6ab04:     	stur	x8, [x29, #-0xb0]
100a6ab08:     	stp	xzr, xzr, [x9, #0x68]
100a6ab0c:     	str	xzr, [x9, #0x60]
100a6ab10:     	mov	w1, #0x6d               ; =109
100a6ab14:     	b	0x100a6b2ec <_impl_backend$services$director_camera_route_service$$$function__4_create+0x3244>
100a6ab18:     	ldr	x9, [sp, #0xe0]
100a6ab1c:     	ldr	q0, [x9, #0x60]
100a6ab20:     	stur	q0, [x29, #-0xc0]
100a6ab24:     	ldr	x8, [x9, #0x70]
100a6ab28:     	stur	x8, [x29, #-0xb0]
100a6ab2c:     	stp	xzr, xzr, [x9, #0x68]
100a6ab30:     	str	xzr, [x9, #0x60]
100a6ab34:     	ldr	x8, [x25]
100a6ab38:     	subs	x8, x8, #0x1
100a6ab3c:     	str	x8, [x25]
100a6ab40:     	b.ne	0x100a6abf8 <_impl_backend$services$director_camera_route_service$$$function__4_create+0x2b50>
100a6ab44:     	ldr	x8, [x25, #0x8]
100a6ab48:     	ldr	x8, [x8, #0x30]
100a6ab4c:     	mov	x0, x25
100a6ab50:     	blr	x8
100a6ab54:     	ldr	x8, [x22]
100a6ab58:     	subs	x8, x8, #0x1
100a6ab5c:     	str	x8, [x22]
100a6ab60:     	b.ne	0x100a6ac18 <_impl_backend$services$director_camera_route_service$$$function__4_create+0x2b70>
100a6ab64:     	b	0x100a6ac08 <_impl_backend$services$director_camera_route_service$$$function__4_create+0x2b60>
100a6ab68:     	ldr	x9, [sp, #0xe0]
100a6ab6c:     	ldr	q0, [x9, #0x60]
100a6ab70:     	stur	q0, [x29, #-0xc0]
100a6ab74:     	ldr	x8, [x9, #0x70]
100a6ab78:     	stur	x8, [x29, #-0xb0]
100a6ab7c:     	stp	xzr, xzr, [x9, #0x68]
100a6ab80:     	str	xzr, [x9, #0x60]
100a6ab84:     	ldr	x8, [x25]
100a6ab88:     	subs	x8, x8, #0x1
100a6ab8c:     	str	x8, [x25]
100a6ab90:     	b.ne	0x100a6b2e8 <_impl_backend$services$director_camera_route_service$$$function__4_create+0x3240>
100a6ab94:     	ldr	x8, [x25, #0x8]
100a6ab98:     	ldr	x8, [x8, #0x30]
100a6ab9c:     	mov	x0, x25
100a6aba0:     	blr	x8
100a6aba4:     	b	0x100a6b2e8 <_impl_backend$services$director_camera_route_service$$$function__4_create+0x3240>
100a6aba8:     	ldr	x8, [x25, #0x8]
100a6abac:     	ldr	x8, [x8, #0x30]
100a6abb0:     	mov	x0, x25
100a6abb4:     	blr	x8
100a6abb8:     	ldr	x8, [x26]
100a6abbc:     	subs	x8, x8, #0x1
100a6abc0:     	str	x8, [x26]
100a6abc4:     	b.ne	0x100a6a65c <_impl_backend$services$director_camera_route_service$$$function__4_create+0x25b4>
100a6abc8:     	ldr	x8, [x26, #0x8]
100a6abcc:     	ldr	x8, [x8, #0x30]
100a6abd0:     	mov	x0, x26
100a6abd4:     	blr	x8
100a6abd8:     	cbnz	x23, 0x100a6a660 <_impl_backend$services$director_camera_route_service$$$function__4_create+0x25b8>
100a6abdc:     	ldr	x9, [sp, #0xe0]
100a6abe0:     	ldr	q0, [x9, #0x60]
100a6abe4:     	stur	q0, [x29, #-0xc0]
100a6abe8:     	ldr	x8, [x9, #0x70]
100a6abec:     	stur	x8, [x29, #-0xb0]
100a6abf0:     	stp	xzr, xzr, [x9, #0x68]
100a6abf4:     	str	xzr, [x9, #0x60]
100a6abf8:     	ldr	x8, [x22]
100a6abfc:     	subs	x8, x8, #0x1
100a6ac00:     	str	x8, [x22]
100a6ac04:     	b.ne	0x100a6ac18 <_impl_backend$services$director_camera_route_service$$$function__4_create+0x2b70>
100a6ac08:     	ldr	x8, [x22, #0x8]
100a6ac0c:     	ldr	x8, [x8, #0x30]
100a6ac10:     	mov	x0, x22
100a6ac14:     	blr	x8
100a6ac18:     	mov	x24, #0x0               ; =0
100a6ac1c:     	mov	x25, #0x0               ; =0
100a6ac20:     	mov	w19, #0x74              ; =116
100a6ac24:     	ldur	q0, [x29, #-0xc0]
100a6ac28:     	str	q0, [sp, #0x150]
100a6ac2c:     	ldur	x8, [x29, #-0xb0]
100a6ac30:     	str	x8, [sp, #0x160]
100a6ac34:     	stp	xzr, xzr, [x29, #-0xb8]
100a6ac38:     	stur	xzr, [x29, #-0xc0]
100a6ac3c:     	ldr	x8, [sp, #0xe0]
100a6ac40:     	ldr	x20, [x8, #0x140]
100a6ac44:     	cbz	x20, 0x100a6ac54 <_impl_backend$services$director_camera_route_service$$$function__4_create+0x2bac>
100a6ac48:     	ldr	x8, [x20]
100a6ac4c:     	add	x8, x8, #0x1
100a6ac50:     	str	x8, [x20]
100a6ac54:     	ldr	x26, [sp, #0x160]
100a6ac58:     	cbz	x26, 0x100a6ac84 <_impl_backend$services$director_camera_route_service$$$function__4_create+0x2bdc>
100a6ac5c:     	cbz	w19, 0x100a6acbc <_impl_backend$services$director_camera_route_service$$$function__4_create+0x2c14>
100a6ac60:     	ldr	x0, [sp, #0xc0]
100a6ac64:     	mov	x1, x19
100a6ac68:     	bl	0x102443930 <_MAKE_TRACEBACK>
100a6ac6c:     	mov	x19, x0
100a6ac70:     	str	x26, [x0, #0x10]
100a6ac74:     	ldr	x8, [x26]
100a6ac78:     	add	x8, x8, #0x1
100a6ac7c:     	str	x8, [x26]
100a6ac80:     	b	0x100a6ac94 <_impl_backend$services$director_camera_route_service$$$function__4_create+0x2bec>
100a6ac84:     	ldr	x0, [sp, #0xc0]
100a6ac88:     	mov	x1, x19
100a6ac8c:     	bl	0x102443930 <_MAKE_TRACEBACK>
100a6ac90:     	mov	x19, x0
100a6ac94:     	ldr	x0, [sp, #0x160]
100a6ac98:     	cbz	x0, 0x100a6acb8 <_impl_backend$services$director_camera_route_service$$$function__4_create+0x2c10>
100a6ac9c:     	ldr	x8, [x0]
100a6aca0:     	subs	x8, x8, #0x1
100a6aca4:     	str	x8, [x0]
100a6aca8:     	b.ne	0x100a6acb8 <_impl_backend$services$director_camera_route_service$$$function__4_create+0x2c10>
100a6acac:     	ldr	x8, [x0, #0x8]
100a6acb0:     	ldr	x8, [x8, #0x30]
100a6acb4:     	blr	x8
100a6acb8:     	str	x19, [sp, #0x160]
100a6acbc:     	add	x1, sp, #0x150
100a6acc0:     	ldr	x19, [sp, #0xe0]
100a6acc4:     	mov	x0, x19
100a6acc8:     	bl	0x100a66f9c <_PUBLISH_CURRENT_EXCEPTION>
100a6accc:     	ldr	x8, [x19, #0x140]
100a6acd0:     	ldr	x1, [x8, #0x8]
100a6acd4:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100a6acd8:     	ldr	x8, [x8, #0xc0]
100a6acdc:     	ldr	x2, [x8]
100a6ace0:     	mov	x0, x19
100a6ace4:     	bl	0x100a670dc <_EXCEPTION_MATCH_BOOL>
100a6ace8:     	mov	x19, x0
100a6acec:     	cbz	w0, 0x100a6ad90 <_impl_backend$services$director_camera_route_service$$$function__4_create+0x2ce8>
100a6acf0:     	ldr	x0, [sp, #0xe0]
100a6acf4:     	ldr	x8, [x0, #0x140]
100a6acf8:     	ldr	x9, [x8, #0x8]
100a6acfc:     	ldr	x10, [x8, #0x28]
100a6ad00:     	cmp	x10, #0x0
100a6ad04:     	adrp	x11, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100a6ad08:     	ldr	x11, [x11, #0x388]
100a6ad0c:     	csel	x10, x11, x10, eq
100a6ad10:     	mov	w11, #0x73              ; =115
100a6ad14:     	ldr	x12, [sp, #0xc0]
100a6ad18:     	str	w11, [x12, #0x28]
100a6ad1c:     	stp	x9, x8, [x29, #-0xa0]
100a6ad20:     	stur	x10, [x29, #-0x90]
100a6ad24:     	sub	x2, x29, #0xa0
100a6ad28:     	ldr	x1, [sp, #0x88]
100a6ad2c:     	bl	0x10256b2c0 <_CALL_FUNCTION_WITH_ARGS3>
100a6ad30:     	cbz	x0, 0x100a6ad6c <_impl_backend$services$director_camera_route_service$$$function__4_create+0x2cc4>
100a6ad34:     	mov	x26, x0
100a6ad38:     	bl	0x100a66378 <_CHECK_IF_TRUE>
100a6ad3c:     	mov	x22, x0
100a6ad40:     	ldr	x8, [x26]
100a6ad44:     	subs	x8, x8, #0x1
100a6ad48:     	str	x8, [x26]
100a6ad4c:     	b.ne	0x100a6ad60 <_impl_backend$services$director_camera_route_service$$$function__4_create+0x2cb8>
100a6ad50:     	ldr	x8, [x26, #0x8]
100a6ad54:     	ldr	x8, [x8, #0x30]
100a6ad58:     	mov	x0, x26
100a6ad5c:     	blr	x8
100a6ad60:     	cbz	w22, 0x100a6ad90 <_impl_backend$services$director_camera_route_service$$$function__4_create+0x2ce8>
100a6ad64:     	cmn	w22, #0x1
100a6ad68:     	b.ne	0x100a6ae80 <_impl_backend$services$director_camera_route_service$$$function__4_create+0x2dd8>
100a6ad6c:     	ldr	x9, [sp, #0xe0]
100a6ad70:     	ldr	q0, [x9, #0x60]
100a6ad74:     	stur	q0, [x29, #-0xc0]
100a6ad78:     	ldr	x8, [x9, #0x70]
100a6ad7c:     	stur	x8, [x29, #-0xb0]
100a6ad80:     	stp	xzr, xzr, [x9, #0x68]
100a6ad84:     	str	xzr, [x9, #0x60]
100a6ad88:     	mov	w26, #0x73              ; =115
100a6ad8c:     	b	0x100a6adc8 <_impl_backend$services$director_camera_route_service$$$function__4_create+0x2d20>
100a6ad90:     	sub	x1, x29, #0xc0
100a6ad94:     	ldr	x0, [sp, #0xe0]
100a6ad98:     	bl	0x10241475c <_RERAISE_EXCEPTION>
100a6ad9c:     	tbz	w0, #0x0, 0x100a6b754 <_impl_backend$services$director_camera_route_service$$$function__4_create+0x36ac>
100a6ada0:     	mov	w26, #0x0               ; =0
100a6ada4:     	ldur	x8, [x29, #-0xb0]
100a6ada8:     	cbz	x8, 0x100a6adc8 <_impl_backend$services$director_camera_route_service$$$function__4_create+0x2d20>
100a6adac:     	ldr	x9, [x8, #0x18]
100a6adb0:     	ldr	x10, [sp, #0xc0]
100a6adb4:     	cmp	x9, x10
100a6adb8:     	b.ne	0x100a6adc8 <_impl_backend$services$director_camera_route_service$$$function__4_create+0x2d20>
100a6adbc:     	ldr	w8, [x8, #0x24]
100a6adc0:     	ldr	x9, [sp, #0xc0]
100a6adc4:     	str	w8, [x9, #0x28]
100a6adc8:     	ldur	q0, [x29, #-0xc0]
100a6adcc:     	stur	q0, [x29, #-0xa0]
100a6add0:     	ldur	x8, [x29, #-0xb0]
100a6add4:     	stur	x8, [x29, #-0x90]
100a6add8:     	stp	xzr, xzr, [x29, #-0xb8]
100a6addc:     	stur	xzr, [x29, #-0xc0]
100a6ade0:     	ldr	x8, [sp, #0xe0]
100a6ade4:     	ldr	x0, [x8, #0x140]
100a6ade8:     	str	x20, [x8, #0x140]
100a6adec:     	cbz	x0, 0x100a6ae0c <_impl_backend$services$director_camera_route_service$$$function__4_create+0x2d64>
100a6adf0:     	ldr	x8, [x0]
100a6adf4:     	subs	x8, x8, #0x1
100a6adf8:     	str	x8, [x0]
100a6adfc:     	b.ne	0x100a6ae0c <_impl_backend$services$director_camera_route_service$$$function__4_create+0x2d64>
100a6ae00:     	ldr	x8, [x0, #0x8]
100a6ae04:     	ldr	x8, [x8, #0x30]
100a6ae08:     	blr	x8
100a6ae0c:     	ldur	q0, [x29, #-0xa0]
100a6ae10:     	str	q0, [sp, #0x130]
100a6ae14:     	ldur	x8, [x29, #-0x90]
100a6ae18:     	str	x8, [sp, #0x140]
100a6ae1c:     	stp	xzr, xzr, [x29, #-0xb8]
100a6ae20:     	stur	xzr, [x29, #-0xc0]
100a6ae24:     	cbz	w19, 0x100a6ae3c <_impl_backend$services$director_camera_route_service$$$function__4_create+0x2d94>
100a6ae28:     	ldur	q0, [x29, #-0xa0]
100a6ae2c:     	stur	q0, [x29, #-0xc0]
100a6ae30:     	ldur	x8, [x29, #-0x90]
100a6ae34:     	stur	x8, [x29, #-0xb0]
100a6ae38:     	b	0x100a6a820 <_impl_backend$services$director_camera_route_service$$$function__4_create+0x2778>
100a6ae3c:     	mov	w8, #0x73               ; =115
100a6ae40:     	ldr	x9, [sp, #0xc0]
100a6ae44:     	str	w8, [x9, #0x28]
100a6ae48:     	adrp	x8, 0x102610000 <__MergedGlobals.103+0x340>
100a6ae4c:     	ldr	x2, [x8, #0x7a0]
100a6ae50:     	ldr	x0, [sp, #0xe0]
100a6ae54:     	ldr	x1, [sp, #0x88]
100a6ae58:     	bl	0x102570d5c <_CALL_FUNCTION_WITH_POS_ARGS3>
100a6ae5c:     	cbz	x0, 0x100a6afbc <_impl_backend$services$director_camera_route_service$$$function__4_create+0x2f14>
100a6ae60:     	ldr	x8, [x0]
100a6ae64:     	subs	x8, x8, #0x1
100a6ae68:     	str	x8, [x0]
100a6ae6c:     	b.ne	0x100a6ae28 <_impl_backend$services$director_camera_route_service$$$function__4_create+0x2d80>
100a6ae70:     	ldr	x8, [x0, #0x8]
100a6ae74:     	ldr	x8, [x8, #0x30]
100a6ae78:     	blr	x8
100a6ae7c:     	b	0x100a6ae28 <_impl_backend$services$director_camera_route_service$$$function__4_create+0x2d80>
100a6ae80:     	ldr	x8, [sp, #0xe0]
100a6ae84:     	ldr	x0, [x8, #0x140]
100a6ae88:     	str	x20, [x8, #0x140]
100a6ae8c:     	cbz	x0, 0x100a6aeac <_impl_backend$services$director_camera_route_service$$$function__4_create+0x2e04>
100a6ae90:     	ldr	x8, [x0]
100a6ae94:     	subs	x8, x8, #0x1
100a6ae98:     	str	x8, [x0]
100a6ae9c:     	b.ne	0x100a6aeac <_impl_backend$services$director_camera_route_service$$$function__4_create+0x2e04>
100a6aea0:     	ldr	x8, [x0, #0x8]
100a6aea4:     	ldr	x8, [x8, #0x30]
100a6aea8:     	blr	x8
100a6aeac:     	ldr	x8, [sp, #0xe0]
100a6aeb0:     	ldr	x0, [x8, #0x38]
100a6aeb4:     	bl	0x100a63b30 <_popFrameStack>
100a6aeb8:     	ldr	x9, [sp, #0x98]
100a6aebc:     	ldr	x8, [x9]
100a6aec0:     	subs	x8, x8, #0x1
100a6aec4:     	str	x8, [x9]
100a6aec8:     	b.eq	0x100a6afe4 <_impl_backend$services$director_camera_route_service$$$function__4_create+0x2f3c>
100a6aecc:     	ldr	x9, [sp, #0x90]
100a6aed0:     	ldr	x8, [x9]
100a6aed4:     	subs	x8, x8, #0x1
100a6aed8:     	str	x8, [x9]
100a6aedc:     	b.eq	0x100a6b008 <_impl_backend$services$director_camera_route_service$$$function__4_create+0x2f60>
100a6aee0:     	ldr	x9, [sp, #0x88]
100a6aee4:     	ldr	x8, [x9]
100a6aee8:     	subs	x8, x8, #0x1
100a6aeec:     	str	x8, [x9]
100a6aef0:     	b.eq	0x100a6b02c <_impl_backend$services$director_camera_route_service$$$function__4_create+0x2f84>
100a6aef4:     	adrp	x26, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100a6aef8:     	ldr	x26, [x26, #0x388]
100a6aefc:     	ldr	x8, [x26]
100a6af00:     	add	x8, x8, #0x1
100a6af04:     	str	x8, [x26]
100a6af08:     	ldr	x9, [sp, #0xd0]
100a6af0c:     	ldr	x8, [x9]
100a6af10:     	subs	x8, x8, #0x1
100a6af14:     	str	x8, [x9]
100a6af18:     	b.ne	0x100a6af2c <_impl_backend$services$director_camera_route_service$$$function__4_create+0x2e84>
100a6af1c:     	ldr	x0, [sp, #0xd0]
100a6af20:     	ldr	x8, [x0, #0x8]
100a6af24:     	ldr	x8, [x8, #0x30]
100a6af28:     	blr	x8
100a6af2c:     	ldr	x9, [sp, #0xe8]
100a6af30:     	ldr	x8, [x9]
100a6af34:     	subs	x8, x8, #0x1
100a6af38:     	str	x8, [x9]
100a6af3c:     	b.eq	0x100a6b040 <_impl_backend$services$director_camera_route_service$$$function__4_create+0x2f98>
100a6af40:     	ldr	x9, [sp, #0xc8]
100a6af44:     	ldr	x8, [x9]
100a6af48:     	subs	x8, x8, #0x1
100a6af4c:     	str	x8, [x9]
100a6af50:     	b.eq	0x100a6b064 <_impl_backend$services$director_camera_route_service$$$function__4_create+0x2fbc>
100a6af54:     	ldr	x9, [sp, #0xb0]
100a6af58:     	ldr	x8, [x9]
100a6af5c:     	subs	x8, x8, #0x1
100a6af60:     	str	x8, [x9]
100a6af64:     	b.eq	0x100a6b088 <_impl_backend$services$director_camera_route_service$$$function__4_create+0x2fe0>
100a6af68:     	ldr	x9, [sp, #0xb8]
100a6af6c:     	ldr	x8, [x9]
100a6af70:     	subs	x8, x8, #0x1
100a6af74:     	str	x8, [x9]
100a6af78:     	b.eq	0x100a6b0ac <_impl_backend$services$director_camera_route_service$$$function__4_create+0x3004>
100a6af7c:     	ldr	x9, [sp, #0xa8]
100a6af80:     	ldr	x8, [x9]
100a6af84:     	subs	x8, x8, #0x1
100a6af88:     	str	x8, [x9]
100a6af8c:     	b.eq	0x100a6b0d0 <_impl_backend$services$director_camera_route_service$$$function__4_create+0x3028>
100a6af90:     	ldr	x8, [x28]
100a6af94:     	subs	x8, x8, #0x1
100a6af98:     	str	x8, [x28]
100a6af9c:     	b.eq	0x100a6b0f0 <_impl_backend$services$director_camera_route_service$$$function__4_create+0x3048>
100a6afa0:     	ldr	x8, [x21]
100a6afa4:     	subs	x8, x8, #0x1
100a6afa8:     	str	x8, [x21]
100a6afac:     	b.eq	0x100a6b110 <_impl_backend$services$director_camera_route_service$$$function__4_create+0x3068>
100a6afb0:     	ldr	x8, [sp, #0xa0]
100a6afb4:     	cbnz	x8, 0x100a6b128 <_impl_backend$services$director_camera_route_service$$$function__4_create+0x3080>
100a6afb8:     	b	0x100a6b14c <_impl_backend$services$director_camera_route_service$$$function__4_create+0x30a4>
100a6afbc:     	ldr	x9, [sp, #0xe0]
100a6afc0:     	ldr	q0, [x9, #0x60]
100a6afc4:     	stur	q0, [x29, #-0xc0]
100a6afc8:     	ldr	x8, [x9, #0x70]
100a6afcc:     	stur	x8, [x29, #-0xb0]
100a6afd0:     	stp	xzr, xzr, [x9, #0x68]
100a6afd4:     	str	xzr, [x9, #0x60]
100a6afd8:     	add	x0, sp, #0x130
100a6afdc:     	bl	0x100a67210 <_RELEASE_ERROR_OCCURRED_STATE>
100a6afe0:     	b	0x100a6a81c <_impl_backend$services$director_camera_route_service$$$function__4_create+0x2774>
100a6afe4:     	ldr	x0, [sp, #0x98]
100a6afe8:     	ldr	x8, [x0, #0x8]
100a6afec:     	ldr	x8, [x8, #0x30]
100a6aff0:     	blr	x8
100a6aff4:     	ldr	x9, [sp, #0x90]
100a6aff8:     	ldr	x8, [x9]
100a6affc:     	subs	x8, x8, #0x1
100a6b000:     	str	x8, [x9]
100a6b004:     	b.ne	0x100a6aee0 <_impl_backend$services$director_camera_route_service$$$function__4_create+0x2e38>
100a6b008:     	ldr	x0, [sp, #0x90]
100a6b00c:     	ldr	x8, [x0, #0x8]
100a6b010:     	ldr	x8, [x8, #0x30]
100a6b014:     	blr	x8
100a6b018:     	ldr	x9, [sp, #0x88]
100a6b01c:     	ldr	x8, [x9]
100a6b020:     	subs	x8, x8, #0x1
100a6b024:     	str	x8, [x9]
100a6b028:     	b.ne	0x100a6aef4 <_impl_backend$services$director_camera_route_service$$$function__4_create+0x2e4c>
100a6b02c:     	ldr	x0, [sp, #0x88]
100a6b030:     	ldr	x8, [x0, #0x8]
100a6b034:     	ldr	x8, [x8, #0x30]
100a6b038:     	blr	x8
100a6b03c:     	b	0x100a6aef4 <_impl_backend$services$director_camera_route_service$$$function__4_create+0x2e4c>
100a6b040:     	ldr	x0, [sp, #0xe8]
100a6b044:     	ldr	x8, [x0, #0x8]
100a6b048:     	ldr	x8, [x8, #0x30]
100a6b04c:     	blr	x8
100a6b050:     	ldr	x9, [sp, #0xc8]
100a6b054:     	ldr	x8, [x9]
100a6b058:     	subs	x8, x8, #0x1
100a6b05c:     	str	x8, [x9]
100a6b060:     	b.ne	0x100a6af54 <_impl_backend$services$director_camera_route_service$$$function__4_create+0x2eac>
100a6b064:     	ldr	x0, [sp, #0xc8]
100a6b068:     	ldr	x8, [x0, #0x8]
100a6b06c:     	ldr	x8, [x8, #0x30]
100a6b070:     	blr	x8
100a6b074:     	ldr	x9, [sp, #0xb0]
100a6b078:     	ldr	x8, [x9]
100a6b07c:     	subs	x8, x8, #0x1
100a6b080:     	str	x8, [x9]
100a6b084:     	b.ne	0x100a6af68 <_impl_backend$services$director_camera_route_service$$$function__4_create+0x2ec0>
100a6b088:     	ldr	x0, [sp, #0xb0]
100a6b08c:     	ldr	x8, [x0, #0x8]
100a6b090:     	ldr	x8, [x8, #0x30]
100a6b094:     	blr	x8
100a6b098:     	ldr	x9, [sp, #0xb8]
100a6b09c:     	ldr	x8, [x9]
100a6b0a0:     	subs	x8, x8, #0x1
100a6b0a4:     	str	x8, [x9]
100a6b0a8:     	b.ne	0x100a6af7c <_impl_backend$services$director_camera_route_service$$$function__4_create+0x2ed4>
100a6b0ac:     	ldr	x0, [sp, #0xb8]
100a6b0b0:     	ldr	x8, [x0, #0x8]
100a6b0b4:     	ldr	x8, [x8, #0x30]
100a6b0b8:     	blr	x8
100a6b0bc:     	ldr	x9, [sp, #0xa8]
100a6b0c0:     	ldr	x8, [x9]
100a6b0c4:     	subs	x8, x8, #0x1
100a6b0c8:     	str	x8, [x9]
100a6b0cc:     	b.ne	0x100a6af90 <_impl_backend$services$director_camera_route_service$$$function__4_create+0x2ee8>
100a6b0d0:     	ldr	x0, [sp, #0xa8]
100a6b0d4:     	ldr	x8, [x0, #0x8]
100a6b0d8:     	ldr	x8, [x8, #0x30]
100a6b0dc:     	blr	x8
100a6b0e0:     	ldr	x8, [x28]
100a6b0e4:     	subs	x8, x8, #0x1
100a6b0e8:     	str	x8, [x28]
100a6b0ec:     	b.ne	0x100a6afa0 <_impl_backend$services$director_camera_route_service$$$function__4_create+0x2ef8>
100a6b0f0:     	ldr	x8, [x28, #0x8]
100a6b0f4:     	ldr	x8, [x8, #0x30]
100a6b0f8:     	mov	x0, x28
100a6b0fc:     	blr	x8
100a6b100:     	ldr	x8, [x21]
100a6b104:     	subs	x8, x8, #0x1
100a6b108:     	str	x8, [x21]
100a6b10c:     	b.ne	0x100a6afb0 <_impl_backend$services$director_camera_route_service$$$function__4_create+0x2f08>
100a6b110:     	ldr	x8, [x21, #0x8]
100a6b114:     	ldr	x8, [x8, #0x30]
100a6b118:     	mov	x0, x21
100a6b11c:     	blr	x8
100a6b120:     	ldr	x8, [sp, #0xa0]
100a6b124:     	cbz	x8, 0x100a6b14c <_impl_backend$services$director_camera_route_service$$$function__4_create+0x30a4>
100a6b128:     	ldr	x9, [sp, #0xa0]
100a6b12c:     	ldr	x8, [x9]
100a6b130:     	subs	x8, x8, #0x1
100a6b134:     	str	x8, [x9]
100a6b138:     	b.ne	0x100a6b14c <_impl_backend$services$director_camera_route_service$$$function__4_create+0x30a4>
100a6b13c:     	ldr	x0, [sp, #0xa0]
100a6b140:     	ldr	x8, [x0, #0x8]
100a6b144:     	ldr	x8, [x8, #0x30]
100a6b148:     	blr	x8
100a6b14c:     	cbz	x25, 0x100a6b170 <_impl_backend$services$director_camera_route_service$$$function__4_create+0x30c8>
100a6b150:     	ldr	x8, [x25]
100a6b154:     	subs	x8, x8, #0x1
100a6b158:     	str	x8, [x25]
100a6b15c:     	b.ne	0x100a6b170 <_impl_backend$services$director_camera_route_service$$$function__4_create+0x30c8>
100a6b160:     	ldr	x8, [x25, #0x8]
100a6b164:     	ldr	x8, [x8, #0x30]
100a6b168:     	mov	x0, x25
100a6b16c:     	blr	x8
100a6b170:     	cbz	x24, 0x100a6b194 <_impl_backend$services$director_camera_route_service$$$function__4_create+0x30ec>
100a6b174:     	ldr	x8, [x24]
100a6b178:     	subs	x8, x8, #0x1
100a6b17c:     	str	x8, [x24]
100a6b180:     	b.ne	0x100a6b194 <_impl_backend$services$director_camera_route_service$$$function__4_create+0x30ec>
100a6b184:     	ldr	x8, [x24, #0x8]
100a6b188:     	ldr	x8, [x8, #0x30]
100a6b18c:     	mov	x0, x24
100a6b190:     	blr	x8
100a6b194:     	ldr	x19, [sp, #0xd8]
100a6b198:     	ldr	x8, [x19]
100a6b19c:     	subs	x8, x8, #0x1
100a6b1a0:     	str	x8, [x19]
100a6b1a4:     	b.ne	0x100a68dc4 <_impl_backend$services$director_camera_route_service$$$function__4_create+0xd1c>
100a6b1a8:     	b	0x100a68db4 <_impl_backend$services$director_camera_route_service$$$function__4_create+0xd0c>
100a6b1ac:     	ldr	x8, [x25, #0x8]
100a6b1b0:     	ldr	x8, [x8, #0x30]
100a6b1b4:     	mov	x0, x25
100a6b1b8:     	blr	x8
100a6b1bc:     	ldr	x8, [x26]
100a6b1c0:     	subs	x8, x8, #0x1
100a6b1c4:     	str	x8, [x26]
100a6b1c8:     	b.ne	0x100a6aa1c <_impl_backend$services$director_camera_route_service$$$function__4_create+0x2974>
100a6b1cc:     	ldr	x8, [x26, #0x8]
100a6b1d0:     	ldr	x8, [x8, #0x30]
100a6b1d4:     	mov	x0, x26
100a6b1d8:     	blr	x8
100a6b1dc:     	cbz	x23, 0x100a6b2cc <_impl_backend$services$director_camera_route_service$$$function__4_create+0x3224>
100a6b1e0:     	ldr	x2, [x22, #0x970]
100a6b1e4:     	ldr	x0, [sp, #0xe0]
100a6b1e8:     	ldr	x1, [sp, #0xb8]
100a6b1ec:     	mov	x3, x23
100a6b1f0:     	bl	0x10240d244 <_SET_ATTRIBUTE>
100a6b1f4:     	mov	x25, x0
100a6b1f8:     	ldr	x8, [x23]
100a6b1fc:     	subs	x8, x8, #0x1
100a6b200:     	str	x8, [x23]
100a6b204:     	b.ne	0x100a6b218 <_impl_backend$services$director_camera_route_service$$$function__4_create+0x3170>
100a6b208:     	ldr	x8, [x23, #0x8]
100a6b20c:     	ldr	x8, [x8, #0x30]
100a6b210:     	mov	x0, x23
100a6b214:     	blr	x8
100a6b218:     	tbz	w25, #0x0, 0x100a6b2cc <_impl_backend$services$director_camera_route_service$$$function__4_create+0x3224>
100a6b21c:     	adrp	x8, 0x102610000 <__MergedGlobals.103+0x340>
100a6b220:     	ldr	x25, [x8, #0x988]
100a6b224:     	ldr	x8, [x25]
100a6b228:     	add	x8, x8, #0x1
100a6b22c:     	str	x8, [x25]
100a6b230:     	ldr	x9, [sp, #0xa8]
100a6b234:     	ldr	x8, [x9]
100a6b238:     	subs	x8, x8, #0x1
100a6b23c:     	str	x8, [x9]
100a6b240:     	b.ne	0x100a6b254 <_impl_backend$services$director_camera_route_service$$$function__4_create+0x31ac>
100a6b244:     	ldr	x0, [sp, #0xa8]
100a6b248:     	ldr	x8, [x0, #0x8]
100a6b24c:     	ldr	x8, [x8, #0x30]
100a6b250:     	blr	x8
100a6b254:     	str	x25, [sp, #0xa8]
100a6b258:     	adrp	x8, 0x102610000 <__MergedGlobals.103+0x340>
100a6b25c:     	ldr	x2, [x8, #0x6c0]
100a6b260:     	ldp	x1, x0, [sp, #0xd8]
100a6b264:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
100a6b268:     	str	x0, [sp, #0x98]
100a6b26c:     	cbnz	x0, 0x100a6a484 <_impl_backend$services$director_camera_route_service$$$function__4_create+0x23dc>
100a6b270:     	mov	x25, #0x0               ; =0
100a6b274:     	mov	x24, #0x0               ; =0
100a6b278:     	ldr	x9, [sp, #0xe0]
100a6b27c:     	ldr	q0, [x9, #0x60]
100a6b280:     	stur	q0, [x29, #-0xc0]
100a6b284:     	ldr	x8, [x9, #0x70]
100a6b288:     	stur	x8, [x29, #-0xb0]
100a6b28c:     	stp	xzr, xzr, [x9, #0x68]
100a6b290:     	str	xzr, [x9, #0x60]
100a6b294:     	str	x8, [sp, #0x120]
100a6b298:     	ldur	q0, [x29, #-0xc0]
100a6b29c:     	str	q0, [sp, #0x110]
100a6b2a0:     	mov	w26, #0x73              ; =115
100a6b2a4:     	ldr	q0, [sp, #0x110]
100a6b2a8:     	stur	q0, [x29, #-0xc0]
100a6b2ac:     	ldr	x8, [sp, #0x120]
100a6b2b0:     	stur	x8, [x29, #-0xb0]
100a6b2b4:     	mov	x1, x26
100a6b2b8:     	ldr	x9, [sp, #0xd0]
100a6b2bc:     	ldp	x27, x10, [sp, #0xa8]
100a6b2c0:     	ldr	x11, [sp, #0xb8]
100a6b2c4:     	ldr	x22, [sp, #0xa0]
100a6b2c8:     	b	0x100a69584 <_impl_backend$services$director_camera_route_service$$$function__4_create+0x14dc>
100a6b2cc:     	ldr	x9, [sp, #0xe0]
100a6b2d0:     	ldr	q0, [x9, #0x60]
100a6b2d4:     	stur	q0, [x29, #-0xc0]
100a6b2d8:     	ldr	x8, [x9, #0x70]
100a6b2dc:     	stur	x8, [x29, #-0xb0]
100a6b2e0:     	stp	xzr, xzr, [x9, #0x68]
100a6b2e4:     	str	xzr, [x9, #0x60]
100a6b2e8:     	mov	w1, #0x6e               ; =110
100a6b2ec:     	ldur	q0, [x29, #-0xc0]
100a6b2f0:     	stur	q0, [x29, #-0x80]
100a6b2f4:     	ldur	x8, [x29, #-0xb0]
100a6b2f8:     	stur	x8, [x29, #-0x70]
100a6b2fc:     	stp	xzr, xzr, [x29, #-0xb8]
100a6b300:     	stur	xzr, [x29, #-0xc0]
100a6b304:     	ldr	x8, [sp, #0xe0]
100a6b308:     	ldr	x25, [x8, #0x140]
100a6b30c:     	cbz	x25, 0x100a6b31c <_impl_backend$services$director_camera_route_service$$$function__4_create+0x3274>
100a6b310:     	ldr	x8, [x25]
100a6b314:     	add	x8, x8, #0x1
100a6b318:     	str	x8, [x25]
100a6b31c:     	ldur	x26, [x29, #-0x70]
100a6b320:     	ldr	x0, [sp, #0xc0]
100a6b324:     	bl	0x102443930 <_MAKE_TRACEBACK>
100a6b328:     	mov	x24, x0
100a6b32c:     	cbz	x26, 0x100a6b340 <_impl_backend$services$director_camera_route_service$$$function__4_create+0x3298>
100a6b330:     	str	x26, [x24, #0x10]
100a6b334:     	ldr	x8, [x26]
100a6b338:     	add	x8, x8, #0x1
100a6b33c:     	str	x8, [x26]
100a6b340:     	ldur	x0, [x29, #-0x70]
100a6b344:     	cbz	x0, 0x100a6b364 <_impl_backend$services$director_camera_route_service$$$function__4_create+0x32bc>
100a6b348:     	ldr	x8, [x0]
100a6b34c:     	subs	x8, x8, #0x1
100a6b350:     	str	x8, [x0]
100a6b354:     	b.ne	0x100a6b364 <_impl_backend$services$director_camera_route_service$$$function__4_create+0x32bc>
100a6b358:     	ldr	x8, [x0, #0x8]
100a6b35c:     	ldr	x8, [x8, #0x30]
100a6b360:     	blr	x8
100a6b364:     	stur	x24, [x29, #-0x70]
100a6b368:     	sub	x1, x29, #0x80
100a6b36c:     	ldr	x19, [sp, #0xe0]
100a6b370:     	mov	x0, x19
100a6b374:     	bl	0x100a66f9c <_PUBLISH_CURRENT_EXCEPTION>
100a6b378:     	ldr	x8, [x19, #0x140]
100a6b37c:     	ldr	x1, [x8, #0x8]
100a6b380:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100a6b384:     	ldr	x8, [x8, #0xe0]
100a6b388:     	ldr	x2, [x8]
100a6b38c:     	mov	x0, x19
100a6b390:     	bl	0x100a670dc <_EXCEPTION_MATCH_BOOL>
100a6b394:     	cbz	w0, 0x100a6b3f4 <_impl_backend$services$director_camera_route_service$$$function__4_create+0x334c>
100a6b398:     	mov	w8, #0x71               ; =113
100a6b39c:     	ldp	x1, x9, [sp, #0xb8]
100a6b3a0:     	str	w8, [x9, #0x28]
100a6b3a4:     	adrp	x8, 0x102610000 <__MergedGlobals.103+0x340>
100a6b3a8:     	ldr	x2, [x8, #0x938]
100a6b3ac:     	ldr	x0, [sp, #0xe0]
100a6b3b0:     	bl	0x1025753f4 <_CALL_METHOD_NO_ARGS>
100a6b3b4:     	cbz	x0, 0x100a6b430 <_impl_backend$services$director_camera_route_service$$$function__4_create+0x3388>
100a6b3b8:     	ldr	x8, [x0]
100a6b3bc:     	subs	x8, x8, #0x1
100a6b3c0:     	str	x8, [x0]
100a6b3c4:     	b.ne	0x100a6b3d4 <_impl_backend$services$director_camera_route_service$$$function__4_create+0x332c>
100a6b3c8:     	ldr	x8, [x0, #0x8]
100a6b3cc:     	ldr	x8, [x8, #0x30]
100a6b3d0:     	blr	x8
100a6b3d4:     	sub	x1, x29, #0xc0
100a6b3d8:     	ldr	x0, [sp, #0xe0]
100a6b3dc:     	bl	0x10241475c <_RERAISE_EXCEPTION>
100a6b3e0:     	tbnz	w0, #0x0, 0x100a6b404 <_impl_backend$services$director_camera_route_service$$$function__4_create+0x335c>
100a6b3e4:     	mov	w26, #0x72              ; =114
100a6b3e8:     	ldur	x8, [x29, #-0xb0]
100a6b3ec:     	cbnz	x8, 0x100a6b410 <_impl_backend$services$director_camera_route_service$$$function__4_create+0x3368>
100a6b3f0:     	b	0x100a6b450 <_impl_backend$services$director_camera_route_service$$$function__4_create+0x33a8>
100a6b3f4:     	sub	x1, x29, #0xc0
100a6b3f8:     	ldr	x0, [sp, #0xe0]
100a6b3fc:     	bl	0x10241475c <_RERAISE_EXCEPTION>
100a6b400:     	tbz	w0, #0x0, 0x100a6b764 <_impl_backend$services$director_camera_route_service$$$function__4_create+0x36bc>
100a6b404:     	mov	w26, #0x0               ; =0
100a6b408:     	ldur	x8, [x29, #-0xb0]
100a6b40c:     	cbz	x8, 0x100a6b450 <_impl_backend$services$director_camera_route_service$$$function__4_create+0x33a8>
100a6b410:     	ldr	x9, [x8, #0x18]
100a6b414:     	ldr	x10, [sp, #0xc0]
100a6b418:     	cmp	x9, x10
100a6b41c:     	b.ne	0x100a6b450 <_impl_backend$services$director_camera_route_service$$$function__4_create+0x33a8>
100a6b420:     	ldr	w8, [x8, #0x24]
100a6b424:     	ldr	x9, [sp, #0xc0]
100a6b428:     	str	w8, [x9, #0x28]
100a6b42c:     	b	0x100a6b450 <_impl_backend$services$director_camera_route_service$$$function__4_create+0x33a8>
100a6b430:     	ldr	x9, [sp, #0xe0]
100a6b434:     	ldr	q0, [x9, #0x60]
100a6b438:     	stur	q0, [x29, #-0xc0]
100a6b43c:     	ldr	x8, [x9, #0x70]
100a6b440:     	stur	x8, [x29, #-0xb0]
100a6b444:     	stp	xzr, xzr, [x9, #0x68]
100a6b448:     	str	xzr, [x9, #0x60]
100a6b44c:     	mov	w26, #0x71              ; =113
100a6b450:     	ldur	q0, [x29, #-0xc0]
100a6b454:     	stur	q0, [x29, #-0x100]
100a6b458:     	ldur	x8, [x29, #-0xb0]
100a6b45c:     	stur	x8, [x29, #-0xf0]
100a6b460:     	stp	xzr, xzr, [x29, #-0xb8]
100a6b464:     	stur	xzr, [x29, #-0xc0]
100a6b468:     	ldr	x8, [sp, #0xe0]
100a6b46c:     	ldr	x0, [x8, #0x140]
100a6b470:     	str	x25, [x8, #0x140]
100a6b474:     	cbz	x0, 0x100a6b494 <_impl_backend$services$director_camera_route_service$$$function__4_create+0x33ec>
100a6b478:     	ldr	x8, [x0]
100a6b47c:     	subs	x8, x8, #0x1
100a6b480:     	str	x8, [x0]
100a6b484:     	b.ne	0x100a6b494 <_impl_backend$services$director_camera_route_service$$$function__4_create+0x33ec>
100a6b488:     	ldr	x8, [x0, #0x8]
100a6b48c:     	ldr	x8, [x8, #0x30]
100a6b490:     	blr	x8
100a6b494:     	mov	x24, #0x0               ; =0
100a6b498:     	mov	x25, #0x0               ; =0
100a6b49c:     	ldur	q0, [x29, #-0x100]
100a6b4a0:     	stur	q0, [x29, #-0xc0]
100a6b4a4:     	ldur	x8, [x29, #-0xf0]
100a6b4a8:     	b	0x100a6b2b0 <_impl_backend$services$director_camera_route_service$$$function__4_create+0x3208>
100a6b4ac:     	mov	x24, #0x0               ; =0
100a6b4b0:     	mov	x25, #0x0               ; =0
100a6b4b4:     	ldr	x9, [sp, #0xe0]
100a6b4b8:     	ldr	q0, [x9, #0x60]
100a6b4bc:     	stur	q0, [x29, #-0xc0]
100a6b4c0:     	ldr	x8, [x9, #0x70]
100a6b4c4:     	stur	x8, [x29, #-0xb0]
100a6b4c8:     	stp	xzr, xzr, [x9, #0x68]
100a6b4cc:     	str	xzr, [x9, #0x60]
100a6b4d0:     	mov	w19, #0x75              ; =117
100a6b4d4:     	b	0x100a6ac24 <_impl_backend$services$director_camera_route_service$$$function__4_create+0x2b7c>
100a6b4d8:     	mov	x24, #0x0               ; =0
100a6b4dc:     	mov	x25, #0x0               ; =0
100a6b4e0:     	ldr	x9, [sp, #0xe0]
100a6b4e4:     	ldr	q0, [x9, #0x60]
100a6b4e8:     	stur	q0, [x29, #-0xc0]
100a6b4ec:     	ldr	x8, [x9, #0x70]
100a6b4f0:     	stur	x8, [x29, #-0xb0]
100a6b4f4:     	stp	xzr, xzr, [x9, #0x68]
100a6b4f8:     	str	xzr, [x9, #0x60]
100a6b4fc:     	mov	w19, #0x76              ; =118
100a6b500:     	b	0x100a6ac24 <_impl_backend$services$director_camera_route_service$$$function__4_create+0x2b7c>
100a6b504:     	ldr	x9, [sp, #0xe0]
100a6b508:     	ldr	q0, [x9, #0x60]
100a6b50c:     	stur	q0, [x29, #-0xc0]
100a6b510:     	ldr	x8, [x9, #0x70]
100a6b514:     	stur	x8, [x29, #-0xb0]
100a6b518:     	stp	xzr, xzr, [x9, #0x68]
100a6b51c:     	str	xzr, [x9, #0x60]
100a6b520:     	ldr	x8, [x26]
100a6b524:     	subs	x8, x8, #0x1
100a6b528:     	str	x8, [x26]
100a6b52c:     	b.ne	0x100a6b704 <_impl_backend$services$director_camera_route_service$$$function__4_create+0x365c>
100a6b530:     	ldr	x8, [x26, #0x8]
100a6b534:     	ldr	x8, [x8, #0x30]
100a6b538:     	mov	x0, x26
100a6b53c:     	blr	x8
100a6b540:     	b	0x100a6b704 <_impl_backend$services$director_camera_route_service$$$function__4_create+0x365c>
100a6b544:     	ldr	x8, [x26, #0x8]
100a6b548:     	ldr	x8, [x8, #0x30]
100a6b54c:     	mov	x0, x26
100a6b550:     	blr	x8
100a6b554:     	ldr	x8, [x25]
100a6b558:     	subs	x8, x8, #0x1
100a6b55c:     	str	x8, [x25]
100a6b560:     	b.ne	0x100a6a7b4 <_impl_backend$services$director_camera_route_service$$$function__4_create+0x270c>
100a6b564:     	ldr	x8, [x25, #0x8]
100a6b568:     	ldr	x8, [x8, #0x30]
100a6b56c:     	mov	x0, x25
100a6b570:     	blr	x8
100a6b574:     	cbz	x24, 0x100a6b4dc <_impl_backend$services$director_camera_route_service$$$function__4_create+0x3434>
100a6b578:     	mov	w8, #0x76               ; =118
100a6b57c:     	ldr	x9, [sp, #0xc0]
100a6b580:     	str	w8, [x9, #0x28]
100a6b584:     	adrp	x22, 0x102610000 <__MergedGlobals.103+0x340>
100a6b588:     	ldr	x2, [x22, #0x9d8]
100a6b58c:     	ldr	x0, [sp, #0xe0]
100a6b590:     	mov	x1, x24
100a6b594:     	bl	0x1025753f4 <_CALL_METHOD_NO_ARGS>
100a6b598:     	mov	x25, x0
100a6b59c:     	ldr	x8, [x24]
100a6b5a0:     	subs	x8, x8, #0x1
100a6b5a4:     	str	x8, [x24]
100a6b5a8:     	b.ne	0x100a6b5bc <_impl_backend$services$director_camera_route_service$$$function__4_create+0x3514>
100a6b5ac:     	ldr	x8, [x24, #0x8]
100a6b5b0:     	ldr	x8, [x8, #0x30]
100a6b5b4:     	mov	x0, x24
100a6b5b8:     	blr	x8
100a6b5bc:     	cbz	x25, 0x100a6b69c <_impl_backend$services$director_camera_route_service$$$function__4_create+0x35f4>
100a6b5c0:     	ldr	x8, [x25]
100a6b5c4:     	subs	x8, x8, #0x1
100a6b5c8:     	str	x8, [x25]
100a6b5cc:     	b.ne	0x100a6b5e0 <_impl_backend$services$director_camera_route_service$$$function__4_create+0x3538>
100a6b5d0:     	ldr	x8, [x25, #0x8]
100a6b5d4:     	ldr	x8, [x8, #0x30]
100a6b5d8:     	mov	x0, x25
100a6b5dc:     	blr	x8
100a6b5e0:     	bl	0x100a641cc <_module_var_accessor_backend$services$director_camera_route_service$threading>
100a6b5e4:     	cbz	x0, 0x100a6b774 <_impl_backend$services$director_camera_route_service$$$function__4_create+0x36cc>
100a6b5e8:     	mov	x1, x0
100a6b5ec:     	adrp	x8, 0x102610000 <__MergedGlobals.103+0x340>
100a6b5f0:     	ldr	x2, [x8, #0x9e0]
100a6b5f4:     	ldr	x0, [sp, #0xe0]
100a6b5f8:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
100a6b5fc:     	mov	x24, x0
100a6b600:     	cbz	x0, 0x100a6ba88 <_impl_backend$services$director_camera_route_service$$$function__4_create+0x39e0>
100a6b604:     	adrp	x8, 0x102610000 <__MergedGlobals.103+0x340>
100a6b608:     	ldr	x2, [x8, #0x6a8]
100a6b60c:     	ldp	x1, x0, [sp, #0xd8]
100a6b610:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
100a6b614:     	cbz	x0, 0x100a6b78c <_impl_backend$services$director_camera_route_service$$$function__4_create+0x36e4>
100a6b618:     	mov	x26, x0
100a6b61c:     	ldr	x2, [x19, #0x230]
100a6b620:     	ldp	x1, x0, [sp, #0xd8]
100a6b624:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
100a6b628:     	cbz	x0, 0x100a6b7c8 <_impl_backend$services$director_camera_route_service$$$function__4_create+0x3720>
100a6b62c:     	mov	x25, x0
100a6b630:     	mov	w8, #0x77               ; =119
100a6b634:     	ldr	x9, [sp, #0xc0]
100a6b638:     	str	w8, [x9, #0x28]
100a6b63c:     	stp	x26, x0, [x29, #-0x80]
100a6b640:     	sub	x2, x29, #0x80
100a6b644:     	ldr	x0, [sp, #0xe0]
100a6b648:     	mov	x1, x24
100a6b64c:     	bl	0x10256ac34 <_CALL_FUNCTION_WITH_ARGS2>
100a6b650:     	mov	x23, x0
100a6b654:     	ldr	x8, [x24]
100a6b658:     	subs	x8, x8, #0x1
100a6b65c:     	str	x8, [x24]
100a6b660:     	b.eq	0x100a6b834 <_impl_backend$services$director_camera_route_service$$$function__4_create+0x378c>
100a6b664:     	ldr	x8, [x26]
100a6b668:     	subs	x8, x8, #0x1
100a6b66c:     	str	x8, [x26]
100a6b670:     	b.ne	0x100a6b854 <_impl_backend$services$director_camera_route_service$$$function__4_create+0x37ac>
100a6b674:     	ldr	x8, [x26, #0x8]
100a6b678:     	ldr	x8, [x8, #0x30]
100a6b67c:     	mov	x0, x26
100a6b680:     	blr	x8
100a6b684:     	ldr	x8, [x25]
100a6b688:     	subs	x8, x8, #0x1
100a6b68c:     	str	x8, [x25]
100a6b690:     	b.eq	0x100a6b864 <_impl_backend$services$director_camera_route_service$$$function__4_create+0x37bc>
100a6b694:     	cbnz	x23, 0x100a6b878 <_impl_backend$services$director_camera_route_service$$$function__4_create+0x37d0>
100a6b698:     	b	0x100a6ba84 <_impl_backend$services$director_camera_route_service$$$function__4_create+0x39dc>
100a6b69c:     	mov	x24, #0x0               ; =0
100a6b6a0:     	b	0x100a6b4e0 <_impl_backend$services$director_camera_route_service$$$function__4_create+0x3438>
100a6b6a4:     	adrp	x8, 0x102610000 <__MergedGlobals.103+0x340>
100a6b6a8:     	ldr	x2, [x8, #0x998]
100a6b6ac:     	sub	x1, x29, #0xc0
100a6b6b0:     	ldr	x0, [sp, #0xe0]
100a6b6b4:     	bl	0x10256ea78 <_RAISE_CURRENT_EXCEPTION_NAME_ERROR>
100a6b6b8:     	b	0x100a6ac18 <_impl_backend$services$director_camera_route_service$$$function__4_create+0x2b70>
100a6b6bc:     	adrp	x8, 0x102610000 <__MergedGlobals.103+0x340>
100a6b6c0:     	ldr	x2, [x8, #0x998]
100a6b6c4:     	b	0x100a6b6d0 <_impl_backend$services$director_camera_route_service$$$function__4_create+0x3628>
100a6b6c8:     	adrp	x8, 0x102610000 <__MergedGlobals.103+0x340>
100a6b6cc:     	ldr	x2, [x8, #0x700]
100a6b6d0:     	sub	x1, x29, #0xc0
100a6b6d4:     	ldr	x0, [sp, #0xe0]
100a6b6d8:     	bl	0x10256ea78 <_RAISE_CURRENT_EXCEPTION_NAME_ERROR>
100a6b6dc:     	ldr	x8, [x22]
100a6b6e0:     	subs	x8, x8, #0x1
100a6b6e4:     	str	x8, [x22]
100a6b6e8:     	b.ne	0x100a6ac18 <_impl_backend$services$director_camera_route_service$$$function__4_create+0x2b70>
100a6b6ec:     	b	0x100a6ac08 <_impl_backend$services$director_camera_route_service$$$function__4_create+0x2b60>
100a6b6f0:     	adrp	x8, 0x102610000 <__MergedGlobals.103+0x340>
100a6b6f4:     	ldr	x2, [x8, #0x6b0]
100a6b6f8:     	sub	x1, x29, #0xc0
100a6b6fc:     	ldr	x0, [sp, #0xe0]
100a6b700:     	bl	0x10256ea78 <_RAISE_CURRENT_EXCEPTION_NAME_ERROR>
100a6b704:     	mov	x24, #0x0               ; =0
100a6b708:     	mov	x25, #0x0               ; =0
100a6b70c:     	mov	w19, #0x76              ; =118
100a6b710:     	b	0x100a6ac24 <_impl_backend$services$director_camera_route_service$$$function__4_create+0x2b7c>
100a6b714:     	adrp	x8, 0x102610000 <__MergedGlobals.103+0x340>
100a6b718:     	ldr	x2, [x8, #0x948]
100a6b71c:     	sub	x1, x29, #0xc0
100a6b720:     	ldr	x0, [sp, #0xe0]
100a6b724:     	bl	0x10256ea78 <_RAISE_CURRENT_EXCEPTION_NAME_ERROR>
100a6b728:     	b	0x100a6aa88 <_impl_backend$services$director_camera_route_service$$$function__4_create+0x29e0>
100a6b72c:     	adrp	x8, 0x102610000 <__MergedGlobals.103+0x340>
100a6b730:     	ldr	x2, [x8, #0x948]
100a6b734:     	sub	x1, x29, #0xc0
100a6b738:     	ldr	x0, [sp, #0xe0]
100a6b73c:     	bl	0x10256ea78 <_RAISE_CURRENT_EXCEPTION_NAME_ERROR>
100a6b740:     	ldr	x8, [x25]
100a6b744:     	subs	x8, x8, #0x1
100a6b748:     	str	x8, [x25]
100a6b74c:     	b.ne	0x100a6aa88 <_impl_backend$services$director_camera_route_service$$$function__4_create+0x29e0>
100a6b750:     	b	0x100a6aa78 <_impl_backend$services$director_camera_route_service$$$function__4_create+0x29d0>
100a6b754:     	mov	w26, #0x73              ; =115
100a6b758:     	ldur	x8, [x29, #-0xb0]
100a6b75c:     	cbnz	x8, 0x100a6adac <_impl_backend$services$director_camera_route_service$$$function__4_create+0x2d04>
100a6b760:     	b	0x100a6adc8 <_impl_backend$services$director_camera_route_service$$$function__4_create+0x2d20>
100a6b764:     	mov	w26, #0x6b              ; =107
100a6b768:     	ldur	x8, [x29, #-0xb0]
100a6b76c:     	cbnz	x8, 0x100a6b410 <_impl_backend$services$director_camera_route_service$$$function__4_create+0x3368>
100a6b770:     	b	0x100a6b450 <_impl_backend$services$director_camera_route_service$$$function__4_create+0x33a8>
100a6b774:     	adrp	x8, 0x102610000 <__MergedGlobals.103+0x340>
100a6b778:     	ldr	x2, [x8, #0x6b0]
100a6b77c:     	sub	x1, x29, #0xc0
100a6b780:     	ldr	x0, [sp, #0xe0]
100a6b784:     	bl	0x10256ea78 <_RAISE_CURRENT_EXCEPTION_NAME_ERROR>
100a6b788:     	b	0x100a6b824 <_impl_backend$services$director_camera_route_service$$$function__4_create+0x377c>
100a6b78c:     	ldr	x9, [sp, #0xe0]
100a6b790:     	ldr	q0, [x9, #0x60]
100a6b794:     	stur	q0, [x29, #-0xc0]
100a6b798:     	ldr	x8, [x9, #0x70]
100a6b79c:     	stur	x8, [x29, #-0xb0]
100a6b7a0:     	stp	xzr, xzr, [x9, #0x68]
100a6b7a4:     	str	xzr, [x9, #0x60]
100a6b7a8:     	ldr	x8, [x24]
100a6b7ac:     	subs	x8, x8, #0x1
100a6b7b0:     	str	x8, [x24]
100a6b7b4:     	b.ne	0x100a6b824 <_impl_backend$services$director_camera_route_service$$$function__4_create+0x377c>
100a6b7b8:     	ldr	x8, [x24, #0x8]
100a6b7bc:     	ldr	x8, [x8, #0x30]
100a6b7c0:     	mov	x0, x24
100a6b7c4:     	b	0x100a6b820 <_impl_backend$services$director_camera_route_service$$$function__4_create+0x3778>
100a6b7c8:     	ldr	x9, [sp, #0xe0]
100a6b7cc:     	ldr	q0, [x9, #0x60]
100a6b7d0:     	stur	q0, [x29, #-0xc0]
100a6b7d4:     	ldr	x8, [x9, #0x70]
100a6b7d8:     	stur	x8, [x29, #-0xb0]
100a6b7dc:     	stp	xzr, xzr, [x9, #0x68]
100a6b7e0:     	str	xzr, [x9, #0x60]
100a6b7e4:     	ldr	x8, [x24]
100a6b7e8:     	subs	x8, x8, #0x1
100a6b7ec:     	str	x8, [x24]
100a6b7f0:     	b.ne	0x100a6b804 <_impl_backend$services$director_camera_route_service$$$function__4_create+0x375c>
100a6b7f4:     	ldr	x8, [x24, #0x8]
100a6b7f8:     	ldr	x8, [x8, #0x30]
100a6b7fc:     	mov	x0, x24
100a6b800:     	blr	x8
100a6b804:     	ldr	x8, [x26]
100a6b808:     	subs	x8, x8, #0x1
100a6b80c:     	str	x8, [x26]
100a6b810:     	b.ne	0x100a6b824 <_impl_backend$services$director_camera_route_service$$$function__4_create+0x377c>
100a6b814:     	ldr	x8, [x26, #0x8]
100a6b818:     	ldr	x8, [x8, #0x30]
100a6b81c:     	mov	x0, x26
100a6b820:     	blr	x8
100a6b824:     	mov	x24, #0x0               ; =0
100a6b828:     	mov	x25, #0x0               ; =0
100a6b82c:     	mov	w19, #0x77              ; =119
100a6b830:     	b	0x100a6ac24 <_impl_backend$services$director_camera_route_service$$$function__4_create+0x2b7c>
100a6b834:     	ldr	x8, [x24, #0x8]
100a6b838:     	ldr	x8, [x8, #0x30]
100a6b83c:     	mov	x0, x24
100a6b840:     	blr	x8
100a6b844:     	ldr	x8, [x26]
100a6b848:     	subs	x8, x8, #0x1
100a6b84c:     	str	x8, [x26]
100a6b850:     	b.eq	0x100a6b674 <_impl_backend$services$director_camera_route_service$$$function__4_create+0x35cc>
100a6b854:     	ldr	x8, [x25]
100a6b858:     	subs	x8, x8, #0x1
100a6b85c:     	str	x8, [x25]
100a6b860:     	b.ne	0x100a6b694 <_impl_backend$services$director_camera_route_service$$$function__4_create+0x35ec>
100a6b864:     	ldr	x8, [x25, #0x8]
100a6b868:     	ldr	x8, [x8, #0x30]
100a6b86c:     	mov	x0, x25
100a6b870:     	blr	x8
100a6b874:     	cbz	x23, 0x100a6ba84 <_impl_backend$services$director_camera_route_service$$$function__4_create+0x39dc>
100a6b878:     	adrp	x26, 0x102610000 <__MergedGlobals.103+0x340>
100a6b87c:     	ldr	x2, [x26, #0x6d0]
100a6b880:     	ldp	x1, x0, [sp, #0xd8]
100a6b884:     	mov	x3, x23
100a6b888:     	bl	0x10240d244 <_SET_ATTRIBUTE>
100a6b88c:     	mov	x24, x0
100a6b890:     	ldr	x8, [x23]
100a6b894:     	subs	x8, x8, #0x1
100a6b898:     	str	x8, [x23]
100a6b89c:     	b.ne	0x100a6b8b0 <_impl_backend$services$director_camera_route_service$$$function__4_create+0x3808>
100a6b8a0:     	ldr	x8, [x23, #0x8]
100a6b8a4:     	ldr	x8, [x8, #0x30]
100a6b8a8:     	mov	x0, x23
100a6b8ac:     	blr	x8
100a6b8b0:     	tbz	w24, #0x0, 0x100a6ba84 <_impl_backend$services$director_camera_route_service$$$function__4_create+0x39dc>
100a6b8b4:     	ldr	x2, [x26, #0x6d0]
100a6b8b8:     	ldp	x1, x0, [sp, #0xd8]
100a6b8bc:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
100a6b8c0:     	mov	x24, x0
100a6b8c4:     	cbz	x0, 0x100a6bab4 <_impl_backend$services$director_camera_route_service$$$function__4_create+0x3a0c>
100a6b8c8:     	adrp	x8, 0x102610000 <__MergedGlobals.103+0x340>
100a6b8cc:     	ldr	x2, [x8, #0x9e8]
100a6b8d0:     	adrp	x3, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100a6b8d4:     	ldr	x3, [x3, #0x3a0]
100a6b8d8:     	ldr	x0, [sp, #0xe0]
100a6b8dc:     	mov	x1, x24
100a6b8e0:     	bl	0x10240d244 <_SET_ATTRIBUTE>
100a6b8e4:     	mov	x25, x0
100a6b8e8:     	ldr	x8, [x24]
100a6b8ec:     	subs	x8, x8, #0x1
100a6b8f0:     	str	x8, [x24]
100a6b8f4:     	b.ne	0x100a6b908 <_impl_backend$services$director_camera_route_service$$$function__4_create+0x3860>
100a6b8f8:     	ldr	x8, [x24, #0x8]
100a6b8fc:     	ldr	x8, [x8, #0x30]
100a6b900:     	mov	x0, x24
100a6b904:     	blr	x8
100a6b908:     	tbz	w25, #0x0, 0x100a6bab0 <_impl_backend$services$director_camera_route_service$$$function__4_create+0x3a08>
100a6b90c:     	ldr	x2, [x26, #0x6d0]
100a6b910:     	ldp	x1, x0, [sp, #0xd8]
100a6b914:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
100a6b918:     	mov	x25, x0
100a6b91c:     	cbz	x0, 0x100a6badc <_impl_backend$services$director_camera_route_service$$$function__4_create+0x3a34>
100a6b920:     	mov	w8, #0x79               ; =121
100a6b924:     	ldr	x9, [sp, #0xc0]
100a6b928:     	str	w8, [x9, #0x28]
100a6b92c:     	ldr	x2, [x22, #0x9d8]
100a6b930:     	ldr	x0, [sp, #0xe0]
100a6b934:     	mov	x1, x25
100a6b938:     	bl	0x1025753f4 <_CALL_METHOD_NO_ARGS>
100a6b93c:     	mov	x24, x0
100a6b940:     	ldr	x8, [x25]
100a6b944:     	subs	x8, x8, #0x1
100a6b948:     	str	x8, [x25]
100a6b94c:     	b.ne	0x100a6b960 <_impl_backend$services$director_camera_route_service$$$function__4_create+0x38b8>
100a6b950:     	ldr	x8, [x25, #0x8]
100a6b954:     	ldr	x8, [x8, #0x30]
100a6b958:     	mov	x0, x25
100a6b95c:     	blr	x8
100a6b960:     	cbz	x24, 0x100a6bae4 <_impl_backend$services$director_camera_route_service$$$function__4_create+0x3a3c>
100a6b964:     	ldr	x8, [x24]
100a6b968:     	subs	x8, x8, #0x1
100a6b96c:     	str	x8, [x24]
100a6b970:     	b.ne	0x100a6b984 <_impl_backend$services$director_camera_route_service$$$function__4_create+0x38dc>
100a6b974:     	ldr	x8, [x24, #0x8]
100a6b978:     	ldr	x8, [x8, #0x30]
100a6b97c:     	mov	x0, x24
100a6b980:     	blr	x8
100a6b984:     	adrp	x8, 0x102610000 <__MergedGlobals.103+0x340>
100a6b988:     	ldr	x0, [x8, #0x9f0]
100a6b98c:     	bl	0x100a6d3b0 <_LOOKUP_BUILTIN>
100a6b990:     	str	x0, [sp, #0x80]
100a6b994:     	bl	0x100a6d44c <_module_var_accessor_backend$services$director_camera_route_service$socket>
100a6b998:     	cbz	x0, 0x100a6bb0c <_impl_backend$services$director_camera_route_service$$$function__4_create+0x3a64>
100a6b99c:     	mov	x1, x0
100a6b9a0:     	adrp	x8, 0x102610000 <__MergedGlobals.103+0x340>
100a6b9a4:     	ldr	x2, [x8, #0x9f8]
100a6b9a8:     	ldr	x0, [sp, #0xe0]
100a6b9ac:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
100a6b9b0:     	cbz	x0, 0x100a6bda8 <_impl_backend$services$director_camera_route_service$$$function__4_create+0x3d00>
100a6b9b4:     	mov	x24, x0
100a6b9b8:     	bl	0x100a6d44c <_module_var_accessor_backend$services$director_camera_route_service$socket>
100a6b9bc:     	cbz	x0, 0x100a6bb24 <_impl_backend$services$director_camera_route_service$$$function__4_create+0x3a7c>
100a6b9c0:     	mov	x1, x0
100a6b9c4:     	mov	w8, #0x7b               ; =123
100a6b9c8:     	ldr	x9, [sp, #0xc0]
100a6b9cc:     	str	w8, [x9, #0x28]
100a6b9d0:     	adrp	x8, 0x102610000 <__MergedGlobals.103+0x340>
100a6b9d4:     	ldr	x2, [x8, #0xa00]
100a6b9d8:     	ldr	x0, [sp, #0xe0]
100a6b9dc:     	bl	0x1025753f4 <_CALL_METHOD_NO_ARGS>
100a6b9e0:     	cbz	x0, 0x100a6bb38 <_impl_backend$services$director_camera_route_service$$$function__4_create+0x3a90>
100a6b9e4:     	mov	x26, x0
100a6b9e8:     	bl	0x100a6d44c <_module_var_accessor_backend$services$director_camera_route_service$socket>
100a6b9ec:     	cbz	x0, 0x100a6bb78 <_impl_backend$services$director_camera_route_service$$$function__4_create+0x3ad0>
100a6b9f0:     	mov	x1, x0
100a6b9f4:     	adrp	x8, 0x102610000 <__MergedGlobals.103+0x340>
100a6b9f8:     	ldr	x2, [x8, #0xa08]
100a6b9fc:     	ldr	x0, [sp, #0xe0]
100a6ba00:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
100a6ba04:     	cbz	x0, 0x100a6bb90 <_impl_backend$services$director_camera_route_service$$$function__4_create+0x3ae8>
100a6ba08:     	mov	x22, x0
100a6ba0c:     	mov	w8, #0x7b               ; =123
100a6ba10:     	ldr	x9, [sp, #0xc0]
100a6ba14:     	str	w8, [x9, #0x28]
100a6ba18:     	stur	x26, [x29, #-0x80]
100a6ba1c:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100a6ba20:     	ldr	x8, [x8, #0x388]
100a6ba24:     	stp	x8, x0, [x29, #-0x78]
100a6ba28:     	sub	x2, x29, #0x80
100a6ba2c:     	ldr	x0, [sp, #0xe0]
100a6ba30:     	mov	x1, x24
100a6ba34:     	bl	0x10256b2c0 <_CALL_FUNCTION_WITH_ARGS3>
100a6ba38:     	mov	x25, x0
100a6ba3c:     	ldr	x8, [x24]
100a6ba40:     	subs	x8, x8, #0x1
100a6ba44:     	str	x8, [x24]
100a6ba48:     	b.eq	0x100a6bbf0 <_impl_backend$services$director_camera_route_service$$$function__4_create+0x3b48>
100a6ba4c:     	ldr	x8, [x26]
100a6ba50:     	subs	x8, x8, #0x1
100a6ba54:     	str	x8, [x26]
100a6ba58:     	b.ne	0x100a6bc10 <_impl_backend$services$director_camera_route_service$$$function__4_create+0x3b68>
100a6ba5c:     	ldr	x8, [x26, #0x8]
100a6ba60:     	ldr	x8, [x8, #0x30]
100a6ba64:     	mov	x0, x26
100a6ba68:     	blr	x8
100a6ba6c:     	ldr	x8, [x22]
100a6ba70:     	subs	x8, x8, #0x1
100a6ba74:     	str	x8, [x22]
100a6ba78:     	b.eq	0x100a6bc20 <_impl_backend$services$director_camera_route_service$$$function__4_create+0x3b78>
100a6ba7c:     	cbz	x25, 0x100a6bda8 <_impl_backend$services$director_camera_route_service$$$function__4_create+0x3d00>
100a6ba80:     	b	0x100a6bc34 <_impl_backend$services$director_camera_route_service$$$function__4_create+0x3b8c>
100a6ba84:     	mov	x24, #0x0               ; =0
100a6ba88:     	mov	x25, #0x0               ; =0
100a6ba8c:     	ldr	x9, [sp, #0xe0]
100a6ba90:     	ldr	q0, [x9, #0x60]
100a6ba94:     	stur	q0, [x29, #-0xc0]
100a6ba98:     	ldr	x8, [x9, #0x70]
100a6ba9c:     	stur	x8, [x29, #-0xb0]
100a6baa0:     	stp	xzr, xzr, [x9, #0x68]
100a6baa4:     	str	xzr, [x9, #0x60]
100a6baa8:     	mov	w19, #0x77              ; =119
100a6baac:     	b	0x100a6ac24 <_impl_backend$services$director_camera_route_service$$$function__4_create+0x2b7c>
100a6bab0:     	mov	x24, #0x0               ; =0
100a6bab4:     	mov	x25, #0x0               ; =0
100a6bab8:     	ldr	x9, [sp, #0xe0]
100a6babc:     	ldr	q0, [x9, #0x60]
100a6bac0:     	stur	q0, [x29, #-0xc0]
100a6bac4:     	ldr	x8, [x9, #0x70]
100a6bac8:     	stur	x8, [x29, #-0xb0]
100a6bacc:     	stp	xzr, xzr, [x9, #0x68]
100a6bad0:     	str	xzr, [x9, #0x60]
100a6bad4:     	mov	w19, #0x78              ; =120
100a6bad8:     	b	0x100a6ac24 <_impl_backend$services$director_camera_route_service$$$function__4_create+0x2b7c>
100a6badc:     	mov	x24, #0x0               ; =0
100a6bae0:     	b	0x100a6bae8 <_impl_backend$services$director_camera_route_service$$$function__4_create+0x3a40>
100a6bae4:     	mov	x25, #0x0               ; =0
100a6bae8:     	ldr	x9, [sp, #0xe0]
100a6baec:     	ldr	q0, [x9, #0x60]
100a6baf0:     	stur	q0, [x29, #-0xc0]
100a6baf4:     	ldr	x8, [x9, #0x70]
100a6baf8:     	stur	x8, [x29, #-0xb0]
100a6bafc:     	stp	xzr, xzr, [x9, #0x68]
100a6bb00:     	str	xzr, [x9, #0x60]
100a6bb04:     	mov	w19, #0x79              ; =121
100a6bb08:     	b	0x100a6ac24 <_impl_backend$services$director_camera_route_service$$$function__4_create+0x2b7c>
100a6bb0c:     	adrp	x8, 0x102610000 <__MergedGlobals.103+0x340>
100a6bb10:     	ldr	x2, [x8, #0x970]
100a6bb14:     	sub	x1, x29, #0xc0
100a6bb18:     	ldr	x0, [sp, #0xe0]
100a6bb1c:     	bl	0x10256ea78 <_RAISE_CURRENT_EXCEPTION_NAME_ERROR>
100a6bb20:     	b	0x100a6bdc4 <_impl_backend$services$director_camera_route_service$$$function__4_create+0x3d1c>
100a6bb24:     	sub	x1, x29, #0xc0
100a6bb28:     	ldr	x0, [sp, #0xe0]
100a6bb2c:     	mov	x2, x24
100a6bb30:     	bl	0x1024b1cfc <_impl_backend$services$director_camera_route_service$$$function__4_create.cold.3>
100a6bb34:     	b	0x100a6bdc4 <_impl_backend$services$director_camera_route_service$$$function__4_create+0x3d1c>
100a6bb38:     	ldr	x9, [sp, #0xe0]
100a6bb3c:     	ldr	q0, [x9, #0x60]
100a6bb40:     	stur	q0, [x29, #-0xc0]
100a6bb44:     	ldr	x8, [x9, #0x70]
100a6bb48:     	stur	x8, [x29, #-0xb0]
100a6bb4c:     	stp	xzr, xzr, [x9, #0x68]
100a6bb50:     	str	xzr, [x9, #0x60]
100a6bb54:     	ldr	x8, [x24]
100a6bb58:     	subs	x8, x8, #0x1
100a6bb5c:     	str	x8, [x24]
100a6bb60:     	b.ne	0x100a6bdc4 <_impl_backend$services$director_camera_route_service$$$function__4_create+0x3d1c>
100a6bb64:     	ldr	x8, [x24, #0x8]
100a6bb68:     	ldr	x8, [x8, #0x30]
100a6bb6c:     	mov	x0, x24
100a6bb70:     	blr	x8
100a6bb74:     	b	0x100a6bdc4 <_impl_backend$services$director_camera_route_service$$$function__4_create+0x3d1c>
100a6bb78:     	sub	x1, x29, #0xc0
100a6bb7c:     	ldr	x0, [sp, #0xe0]
100a6bb80:     	mov	x2, x24
100a6bb84:     	mov	x3, x26
100a6bb88:     	bl	0x1024b1ca0 <_impl_backend$services$director_camera_route_service$$$function__4_create.cold.2>
100a6bb8c:     	b	0x100a6bdc4 <_impl_backend$services$director_camera_route_service$$$function__4_create+0x3d1c>
100a6bb90:     	ldr	x9, [sp, #0xe0]
100a6bb94:     	ldr	q0, [x9, #0x60]
100a6bb98:     	stur	q0, [x29, #-0xc0]
100a6bb9c:     	ldr	x8, [x9, #0x70]
100a6bba0:     	stur	x8, [x29, #-0xb0]
100a6bba4:     	stp	xzr, xzr, [x9, #0x68]
100a6bba8:     	str	xzr, [x9, #0x60]
100a6bbac:     	ldr	x8, [x24]
100a6bbb0:     	subs	x8, x8, #0x1
100a6bbb4:     	str	x8, [x24]
100a6bbb8:     	b.ne	0x100a6bbcc <_impl_backend$services$director_camera_route_service$$$function__4_create+0x3b24>
100a6bbbc:     	ldr	x8, [x24, #0x8]
100a6bbc0:     	ldr	x8, [x8, #0x30]
100a6bbc4:     	mov	x0, x24
100a6bbc8:     	blr	x8
100a6bbcc:     	ldr	x8, [x26]
100a6bbd0:     	subs	x8, x8, #0x1
100a6bbd4:     	str	x8, [x26]
100a6bbd8:     	b.ne	0x100a6bdc4 <_impl_backend$services$director_camera_route_service$$$function__4_create+0x3d1c>
100a6bbdc:     	ldr	x8, [x26, #0x8]
100a6bbe0:     	ldr	x8, [x8, #0x30]
100a6bbe4:     	mov	x0, x26
100a6bbe8:     	blr	x8
100a6bbec:     	b	0x100a6bdc4 <_impl_backend$services$director_camera_route_service$$$function__4_create+0x3d1c>
100a6bbf0:     	ldr	x8, [x24, #0x8]
100a6bbf4:     	ldr	x8, [x8, #0x30]
100a6bbf8:     	mov	x0, x24
100a6bbfc:     	blr	x8
100a6bc00:     	ldr	x8, [x26]
100a6bc04:     	subs	x8, x8, #0x1
100a6bc08:     	str	x8, [x26]
100a6bc0c:     	b.eq	0x100a6ba5c <_impl_backend$services$director_camera_route_service$$$function__4_create+0x39b4>
100a6bc10:     	ldr	x8, [x22]
100a6bc14:     	subs	x8, x8, #0x1
100a6bc18:     	str	x8, [x22]
100a6bc1c:     	b.ne	0x100a6ba7c <_impl_backend$services$director_camera_route_service$$$function__4_create+0x39d4>
100a6bc20:     	ldr	x8, [x22, #0x8]
100a6bc24:     	ldr	x8, [x8, #0x30]
100a6bc28:     	mov	x0, x22
100a6bc2c:     	blr	x8
100a6bc30:     	cbz	x25, 0x100a6bda8 <_impl_backend$services$director_camera_route_service$$$function__4_create+0x3d00>
100a6bc34:     	mov	x0, x25
100a6bc38:     	bl	0x1024b18bc <_MAKE_ITERATOR>
100a6bc3c:     	mov	x22, x0
100a6bc40:     	ldr	x8, [x25]
100a6bc44:     	subs	x8, x8, #0x1
100a6bc48:     	str	x8, [x25]
100a6bc4c:     	b.ne	0x100a6bc60 <_impl_backend$services$director_camera_route_service$$$function__4_create+0x3bb8>
100a6bc50:     	ldr	x8, [x25, #0x8]
100a6bc54:     	ldr	x8, [x8, #0x30]
100a6bc58:     	mov	x0, x25
100a6bc5c:     	blr	x8
100a6bc60:     	cbz	x22, 0x100a6bda8 <_impl_backend$services$director_camera_route_service$$$function__4_create+0x3d00>
100a6bc64:     	mov	x0, #0x0                ; =0
100a6bc68:     	bl	0x102592da8 <dyld_stub_binder+0x102592da8>
100a6bc6c:     	mov	x23, x0
100a6bc70:     	mov	x24, #0x0               ; =0
100a6bc74:     	ldr	x8, [x22, #0x8]
100a6bc78:     	ldr	x8, [x8, #0xe0]
100a6bc7c:     	cbz	x8, 0x100a6bdd4 <_impl_backend$services$director_camera_route_service$$$function__4_create+0x3d2c>
100a6bc80:     	mov	x0, x22
100a6bc84:     	blr	x8
100a6bc88:     	cbz	x0, 0x100a6bde4 <_impl_backend$services$director_camera_route_service$$$function__4_create+0x3d3c>
100a6bc8c:     	mov	x26, x0
100a6bc90:     	cbz	x24, 0x100a6bce4 <_impl_backend$services$director_camera_route_service$$$function__4_create+0x3c3c>
100a6bc94:     	ldr	x8, [x24]
100a6bc98:     	subs	x8, x8, #0x1
100a6bc9c:     	str	x8, [x24]
100a6bca0:     	b.ne	0x100a6bcb4 <_impl_backend$services$director_camera_route_service$$$function__4_create+0x3c0c>
100a6bca4:     	ldr	x8, [x24, #0x8]
100a6bca8:     	ldr	x8, [x8, #0x30]
100a6bcac:     	mov	x0, x24
100a6bcb0:     	blr	x8
100a6bcb4:     	ldr	x8, [x26]
100a6bcb8:     	add	x8, x8, #0x1
100a6bcbc:     	str	x8, [x26]
100a6bcc0:     	ldr	x8, [x24]
100a6bcc4:     	subs	x8, x8, #0x1
100a6bcc8:     	str	x8, [x24]
100a6bccc:     	b.ne	0x100a6bcf0 <_impl_backend$services$director_camera_route_service$$$function__4_create+0x3c48>
100a6bcd0:     	ldr	x8, [x24, #0x8]
100a6bcd4:     	ldr	x8, [x8, #0x30]
100a6bcd8:     	mov	x0, x24
100a6bcdc:     	blr	x8
100a6bce0:     	b	0x100a6bcf0 <_impl_backend$services$director_camera_route_service$$$function__4_create+0x3c48>
100a6bce4:     	ldr	x8, [x26]
100a6bce8:     	add	x8, x8, #0x1
100a6bcec:     	str	x8, [x26]
100a6bcf0:     	adrp	x8, 0x102610000 <__MergedGlobals.103+0x340>
100a6bcf4:     	ldr	x2, [x8, #0x760]
100a6bcf8:     	ldr	x0, [sp, #0xe0]
100a6bcfc:     	mov	x1, x26
100a6bd00:     	mov	w3, #0x4                ; =4
100a6bd04:     	bl	0x100a6cc14 <_LOOKUP_SUBSCRIPT_CONST>
100a6bd08:     	cbz	x0, 0x100a6bd94 <_impl_backend$services$director_camera_route_service$$$function__4_create+0x3cec>
100a6bd0c:     	mov	x25, x0
100a6bd10:     	ldr	x2, [x19, #0x10]
100a6bd14:     	ldr	x0, [sp, #0xe0]
100a6bd18:     	mov	x1, x25
100a6bd1c:     	mov	x3, #0x0                ; =0
100a6bd20:     	bl	0x100a6cc14 <_LOOKUP_SUBSCRIPT_CONST>
100a6bd24:     	mov	x24, x0
100a6bd28:     	ldr	x8, [x25]
100a6bd2c:     	subs	x8, x8, #0x1
100a6bd30:     	str	x8, [x25]
100a6bd34:     	b.ne	0x100a6bd48 <_impl_backend$services$director_camera_route_service$$$function__4_create+0x3ca0>
100a6bd38:     	ldr	x8, [x25, #0x8]
100a6bd3c:     	ldr	x8, [x8, #0x30]
100a6bd40:     	mov	x0, x25
100a6bd44:     	blr	x8
100a6bd48:     	cbz	x24, 0x100a6bd94 <_impl_backend$services$director_camera_route_service$$$function__4_create+0x3cec>
100a6bd4c:     	mov	x0, x23
100a6bd50:     	mov	x1, x24
100a6bd54:     	bl	0x102592d90 <dyld_stub_binder+0x102592d90>
100a6bd58:     	mov	x25, x0
100a6bd5c:     	ldr	x8, [x24]
100a6bd60:     	subs	x8, x8, #0x1
100a6bd64:     	str	x8, [x24]
100a6bd68:     	b.ne	0x100a6bd7c <_impl_backend$services$director_camera_route_service$$$function__4_create+0x3cd4>
100a6bd6c:     	ldr	x8, [x24, #0x8]
100a6bd70:     	ldr	x8, [x8, #0x30]
100a6bd74:     	mov	x0, x24
100a6bd78:     	blr	x8
100a6bd7c:     	cmn	w25, #0x1
100a6bd80:     	b.eq	0x100a6bd94 <_impl_backend$services$director_camera_route_service$$$function__4_create+0x3cec>
100a6bd84:     	ldr	x0, [sp, #0xe0]
100a6bd88:     	bl	0x100a66f00 <_CONSIDER_THREADING>
100a6bd8c:     	mov	x24, x26
100a6bd90:     	tbnz	w0, #0x0, 0x100a6bc74 <_impl_backend$services$director_camera_route_service$$$function__4_create+0x3bcc>
100a6bd94:     	ldr	x8, [sp, #0xe0]
100a6bd98:     	ldr	x9, [x8, #0x60]!
100a6bd9c:     	stur	x9, [x29, #-0xc0]
100a6bda0:     	mov	x24, x26
100a6bda4:     	b	0x100a6be40 <_impl_backend$services$director_camera_route_service$$$function__4_create+0x3d98>
100a6bda8:     	ldr	x9, [sp, #0xe0]
100a6bdac:     	ldr	q0, [x9, #0x60]
100a6bdb0:     	stur	q0, [x29, #-0xc0]
100a6bdb4:     	ldr	x8, [x9, #0x70]
100a6bdb8:     	stur	x8, [x29, #-0xb0]
100a6bdbc:     	stp	xzr, xzr, [x9, #0x68]
100a6bdc0:     	str	xzr, [x9, #0x60]
100a6bdc4:     	ldur	q0, [x29, #-0xc0]
100a6bdc8:     	stur	q0, [x29, #-0x100]
100a6bdcc:     	ldur	x8, [x29, #-0xb0]
100a6bdd0:     	b	0x100a6bfe0 <_impl_backend$services$director_camera_route_service$$$function__4_create+0x3f38>
100a6bdd4:     	adrp	x0, 0x102599000 <dyld_stub_binder+0x102599000>
100a6bdd8:     	add	x0, x0, #0x9c7
100a6bddc:     	mov	x1, x22
100a6bde0:     	bl	0x102406f00 <_SET_CURRENT_EXCEPTION_TYPE_COMPLAINT>
100a6bde4:     	ldr	x0, [sp, #0xe0]
100a6bde8:     	bl	0x100a66af0 <_CHECK_AND_CLEAR_STOP_ITERATION_OCCURRED>
100a6bdec:     	tbz	w0, #0x0, 0x100a6be34 <_impl_backend$services$director_camera_route_service$$$function__4_create+0x3d8c>
100a6bdf0:     	ldr	x8, [x23]
100a6bdf4:     	add	x8, x8, #0x1
100a6bdf8:     	str	x8, [x23]
100a6bdfc:     	ldr	x8, [x22]
100a6be00:     	subs	x8, x8, #0x1
100a6be04:     	str	x8, [x22]
100a6be08:     	b.eq	0x100a6bef4 <_impl_backend$services$director_camera_route_service$$$function__4_create+0x3e4c>
100a6be0c:     	ldr	x8, [x23]
100a6be10:     	subs	x8, x8, #0x1
100a6be14:     	str	x8, [x23]
100a6be18:     	b.ne	0x100a6bf14 <_impl_backend$services$director_camera_route_service$$$function__4_create+0x3e6c>
100a6be1c:     	ldr	x8, [x23, #0x8]
100a6be20:     	ldr	x8, [x8, #0x30]
100a6be24:     	mov	x0, x23
100a6be28:     	blr	x8
100a6be2c:     	cbnz	x24, 0x100a6bf18 <_impl_backend$services$director_camera_route_service$$$function__4_create+0x3e70>
100a6be30:     	b	0x100a6bf58 <_impl_backend$services$director_camera_route_service$$$function__4_create+0x3eb0>
100a6be34:     	ldr	x8, [sp, #0xe0]
100a6be38:     	ldr	x9, [x8, #0x60]!
100a6be3c:     	stur	x9, [x29, #-0xc0]
100a6be40:     	ldr	x10, [sp, #0xe0]
100a6be44:     	ldp	x9, x10, [x10, #0x68]
100a6be48:     	stp	xzr, xzr, [x8, #0x8]
100a6be4c:     	str	xzr, [x8]
100a6be50:     	stur	x10, [x29, #-0x70]
100a6be54:     	stp	x9, xzr, [x29, #-0xb8]
100a6be58:     	ldur	q0, [x29, #-0xc0]
100a6be5c:     	stur	q0, [x29, #-0x80]
100a6be60:     	stp	xzr, xzr, [x29, #-0xc0]
100a6be64:     	ldr	x8, [x22]
100a6be68:     	subs	x8, x8, #0x1
100a6be6c:     	str	x8, [x22]
100a6be70:     	b.eq	0x100a6bfb0 <_impl_backend$services$director_camera_route_service$$$function__4_create+0x3f08>
100a6be74:     	ldr	x8, [x23]
100a6be78:     	subs	x8, x8, #0x1
100a6be7c:     	str	x8, [x23]
100a6be80:     	b.ne	0x100a6bfd0 <_impl_backend$services$director_camera_route_service$$$function__4_create+0x3f28>
100a6be84:     	ldr	x8, [x23, #0x8]
100a6be88:     	ldr	x8, [x8, #0x30]
100a6be8c:     	mov	x0, x23
100a6be90:     	blr	x8
100a6be94:     	cbz	x24, 0x100a6bfd4 <_impl_backend$services$director_camera_route_service$$$function__4_create+0x3f2c>
100a6be98:     	ldr	x8, [x24]
100a6be9c:     	subs	x8, x8, #0x1
100a6bea0:     	str	x8, [x24]
100a6bea4:     	b.ne	0x100a6beb8 <_impl_backend$services$director_camera_route_service$$$function__4_create+0x3e10>
100a6bea8:     	ldr	x8, [x24, #0x8]
100a6beac:     	ldr	x8, [x8, #0x30]
100a6beb0:     	mov	x0, x24
100a6beb4:     	blr	x8
100a6beb8:     	ldur	q0, [x29, #-0x80]
100a6bebc:     	stur	q0, [x29, #-0x100]
100a6bec0:     	ldur	x8, [x29, #-0x70]
100a6bec4:     	stur	x8, [x29, #-0xf0]
100a6bec8:     	stp	xzr, xzr, [x29, #-0xb8]
100a6becc:     	stur	xzr, [x29, #-0xc0]
100a6bed0:     	ldr	x8, [x24]
100a6bed4:     	subs	x8, x8, #0x1
100a6bed8:     	str	x8, [x24]
100a6bedc:     	b.ne	0x100a6bfe4 <_impl_backend$services$director_camera_route_service$$$function__4_create+0x3f3c>
100a6bee0:     	ldr	x8, [x24, #0x8]
100a6bee4:     	ldr	x8, [x8, #0x30]
100a6bee8:     	mov	x0, x24
100a6beec:     	blr	x8
100a6bef0:     	b	0x100a6bfe4 <_impl_backend$services$director_camera_route_service$$$function__4_create+0x3f3c>
100a6bef4:     	ldr	x8, [x22, #0x8]
100a6bef8:     	ldr	x8, [x8, #0x30]
100a6befc:     	mov	x0, x22
100a6bf00:     	blr	x8
100a6bf04:     	ldr	x8, [x23]
100a6bf08:     	subs	x8, x8, #0x1
100a6bf0c:     	str	x8, [x23]
100a6bf10:     	b.eq	0x100a6be1c <_impl_backend$services$director_camera_route_service$$$function__4_create+0x3d74>
100a6bf14:     	cbz	x24, 0x100a6bf58 <_impl_backend$services$director_camera_route_service$$$function__4_create+0x3eb0>
100a6bf18:     	ldr	x8, [x24]
100a6bf1c:     	subs	x8, x8, #0x1
100a6bf20:     	str	x8, [x24]
100a6bf24:     	b.ne	0x100a6bf3c <_impl_backend$services$director_camera_route_service$$$function__4_create+0x3e94>
100a6bf28:     	ldr	x8, [x24, #0x8]
100a6bf2c:     	ldr	x8, [x8, #0x30]
100a6bf30:     	mov	x0, x24
100a6bf34:     	blr	x8
100a6bf38:     	ldr	x8, [x24]
100a6bf3c:     	subs	x8, x8, #0x1
100a6bf40:     	str	x8, [x24]
100a6bf44:     	b.ne	0x100a6bf58 <_impl_backend$services$director_camera_route_service$$$function__4_create+0x3eb0>
100a6bf48:     	ldr	x8, [x24, #0x8]
100a6bf4c:     	ldr	x8, [x8, #0x30]
100a6bf50:     	mov	x0, x24
100a6bf54:     	blr	x8
100a6bf58:     	adrp	x8, 0x102610000 <__MergedGlobals.103+0x340>
100a6bf5c:     	ldr	x0, [x8, #0xa10]
100a6bf60:     	bl	0x102592da8 <dyld_stub_binder+0x102592da8>
100a6bf64:     	mov	x26, x0
100a6bf68:     	mov	x0, x23
100a6bf6c:     	mov	x1, x26
100a6bf70:     	bl	0x10242baf4 <_BINARY_OPERATION_SUB_OBJECT_OBJECT_OBJECT>
100a6bf74:     	mov	x24, x0
100a6bf78:     	ldr	x8, [x23]
100a6bf7c:     	subs	x8, x8, #0x1
100a6bf80:     	str	x8, [x23]
100a6bf84:     	b.eq	0x100a6bff8 <_impl_backend$services$director_camera_route_service$$$function__4_create+0x3f50>
100a6bf88:     	ldr	x8, [x26]
100a6bf8c:     	subs	x8, x8, #0x1
100a6bf90:     	str	x8, [x26]
100a6bf94:     	b.ne	0x100a6c018 <_impl_backend$services$director_camera_route_service$$$function__4_create+0x3f70>
100a6bf98:     	ldr	x8, [x26, #0x8]
100a6bf9c:     	ldr	x8, [x8, #0x30]
100a6bfa0:     	mov	x0, x26
100a6bfa4:     	blr	x8
100a6bfa8:     	cbnz	x24, 0x100a6c01c <_impl_backend$services$director_camera_route_service$$$function__4_create+0x3f74>
100a6bfac:     	b	0x100a6c060 <_impl_backend$services$director_camera_route_service$$$function__4_create+0x3fb8>
100a6bfb0:     	ldr	x8, [x22, #0x8]
100a6bfb4:     	ldr	x8, [x8, #0x30]
100a6bfb8:     	mov	x0, x22
100a6bfbc:     	blr	x8
100a6bfc0:     	ldr	x8, [x23]
100a6bfc4:     	subs	x8, x8, #0x1
100a6bfc8:     	str	x8, [x23]
100a6bfcc:     	b.eq	0x100a6be84 <_impl_backend$services$director_camera_route_service$$$function__4_create+0x3ddc>
100a6bfd0:     	cbnz	x24, 0x100a6be98 <_impl_backend$services$director_camera_route_service$$$function__4_create+0x3df0>
100a6bfd4:     	ldur	q0, [x29, #-0x80]
100a6bfd8:     	stur	q0, [x29, #-0x100]
100a6bfdc:     	ldur	x8, [x29, #-0x70]
100a6bfe0:     	stur	x8, [x29, #-0xf0]
100a6bfe4:     	ldur	q0, [x29, #-0x100]
100a6bfe8:     	stur	q0, [x29, #-0xc0]
100a6bfec:     	ldur	x8, [x29, #-0xf0]
100a6bff0:     	stur	x8, [x29, #-0xb0]
100a6bff4:     	b	0x100a6c07c <_impl_backend$services$director_camera_route_service$$$function__4_create+0x3fd4>
100a6bff8:     	ldr	x8, [x23, #0x8]
100a6bffc:     	ldr	x8, [x8, #0x30]
100a6c000:     	mov	x0, x23
100a6c004:     	blr	x8
100a6c008:     	ldr	x8, [x26]
100a6c00c:     	subs	x8, x8, #0x1
100a6c010:     	str	x8, [x26]
100a6c014:     	b.eq	0x100a6bf98 <_impl_backend$services$director_camera_route_service$$$function__4_create+0x3ef0>
100a6c018:     	cbz	x24, 0x100a6c060 <_impl_backend$services$director_camera_route_service$$$function__4_create+0x3fb8>
100a6c01c:     	mov	w8, #0x7b               ; =123
100a6c020:     	ldr	x9, [sp, #0xc0]
100a6c024:     	str	w8, [x9, #0x28]
100a6c028:     	ldr	x0, [sp, #0xe0]
100a6c02c:     	ldr	x1, [sp, #0x80]
100a6c030:     	mov	x2, x24
100a6c034:     	bl	0x10256a528 <_CALL_FUNCTION_WITH_SINGLE_ARG>
100a6c038:     	mov	x25, x0
100a6c03c:     	ldr	x8, [x24]
100a6c040:     	subs	x8, x8, #0x1
100a6c044:     	str	x8, [x24]
100a6c048:     	b.ne	0x100a6c05c <_impl_backend$services$director_camera_route_service$$$function__4_create+0x3fb4>
100a6c04c:     	ldr	x8, [x24, #0x8]
100a6c050:     	ldr	x8, [x8, #0x30]
100a6c054:     	mov	x0, x24
100a6c058:     	blr	x8
100a6c05c:     	cbnz	x25, 0x100a6c168 <_impl_backend$services$director_camera_route_service$$$function__4_create+0x40c0>
100a6c060:     	ldr	x9, [sp, #0xe0]
100a6c064:     	ldr	q0, [x9, #0x60]
100a6c068:     	stur	q0, [x29, #-0xc0]
100a6c06c:     	ldr	x8, [x9, #0x70]
100a6c070:     	stur	x8, [x29, #-0xb0]
100a6c074:     	stp	xzr, xzr, [x9, #0x68]
100a6c078:     	str	xzr, [x9, #0x60]
100a6c07c:     	ldur	q0, [x29, #-0xc0]
100a6c080:     	str	q0, [sp, #0x1b0]
100a6c084:     	ldur	x8, [x29, #-0xb0]
100a6c088:     	str	x8, [sp, #0x1c0]
100a6c08c:     	stp	xzr, xzr, [x29, #-0xb8]
100a6c090:     	stur	xzr, [x29, #-0xc0]
100a6c094:     	ldr	x8, [sp, #0xe0]
100a6c098:     	ldr	x22, [x8, #0x140]
100a6c09c:     	cbz	x22, 0x100a6c0ac <_impl_backend$services$director_camera_route_service$$$function__4_create+0x4004>
100a6c0a0:     	ldr	x8, [x22]
100a6c0a4:     	add	x8, x8, #0x1
100a6c0a8:     	str	x8, [x22]
100a6c0ac:     	ldr	x25, [sp, #0x1c0]
100a6c0b0:     	ldr	x0, [sp, #0xc0]
100a6c0b4:     	mov	w1, #0x7b               ; =123
100a6c0b8:     	bl	0x102443930 <_MAKE_TRACEBACK>
100a6c0bc:     	mov	x24, x0
100a6c0c0:     	cbz	x25, 0x100a6c0d4 <_impl_backend$services$director_camera_route_service$$$function__4_create+0x402c>
100a6c0c4:     	str	x25, [x24, #0x10]
100a6c0c8:     	ldr	x8, [x25]
100a6c0cc:     	add	x8, x8, #0x1
100a6c0d0:     	str	x8, [x25]
100a6c0d4:     	ldr	x0, [sp, #0x1c0]
100a6c0d8:     	cbz	x0, 0x100a6c0f8 <_impl_backend$services$director_camera_route_service$$$function__4_create+0x4050>
100a6c0dc:     	ldr	x8, [x0]
100a6c0e0:     	subs	x8, x8, #0x1
100a6c0e4:     	str	x8, [x0]
100a6c0e8:     	b.ne	0x100a6c0f8 <_impl_backend$services$director_camera_route_service$$$function__4_create+0x4050>
100a6c0ec:     	ldr	x8, [x0, #0x8]
100a6c0f0:     	ldr	x8, [x8, #0x30]
100a6c0f4:     	blr	x8
100a6c0f8:     	str	x24, [sp, #0x1c0]
100a6c0fc:     	add	x1, sp, #0x1b0
100a6c100:     	ldr	x24, [sp, #0xe0]
100a6c104:     	mov	x0, x24
100a6c108:     	bl	0x100a66f9c <_PUBLISH_CURRENT_EXCEPTION>
100a6c10c:     	ldr	x8, [x24, #0x140]
100a6c110:     	ldr	x1, [x8, #0x8]
100a6c114:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100a6c118:     	ldr	x8, [x8, #0x160]
100a6c11c:     	ldr	x2, [x8]
100a6c120:     	mov	x0, x24
100a6c124:     	bl	0x100a670dc <_EXCEPTION_MATCH_BOOL>
100a6c128:     	cbz	w0, 0x100a6c1fc <_impl_backend$services$director_camera_route_service$$$function__4_create+0x4154>
100a6c12c:     	ldr	x24, [sp, #0xe0]
100a6c130:     	mov	x0, x24
100a6c134:     	mov	x1, #0x0                ; =0
100a6c138:     	bl	0x102411438 <_MAKE_LIST_EMPTY>
100a6c13c:     	mov	x25, x0
100a6c140:     	ldr	x0, [x24, #0x140]
100a6c144:     	str	x22, [x24, #0x140]
100a6c148:     	cbz	x0, 0x100a6c168 <_impl_backend$services$director_camera_route_service$$$function__4_create+0x40c0>
100a6c14c:     	ldr	x8, [x0]
100a6c150:     	subs	x8, x8, #0x1
100a6c154:     	str	x8, [x0]
100a6c158:     	b.ne	0x100a6c168 <_impl_backend$services$director_camera_route_service$$$function__4_create+0x40c0>
100a6c15c:     	ldr	x8, [x0, #0x8]
100a6c160:     	ldr	x8, [x8, #0x30]
100a6c164:     	blr	x8
100a6c168:     	ldr	x2, [x27, #0x6a0]
100a6c16c:     	ldp	x1, x0, [sp, #0xd8]
100a6c170:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
100a6c174:     	mov	x24, x0
100a6c178:     	cbz	x0, 0x100a6c1d8 <_impl_backend$services$director_camera_route_service$$$function__4_create+0x4130>
100a6c17c:     	adrp	x22, 0x102610000 <__MergedGlobals.103+0x340>
100a6c180:     	ldr	x1, [x22, #0xa18]
100a6c184:     	mov	x0, x24
100a6c188:     	bl	0x10257f2ac <_RICH_COMPARE_EQ_NBOOL_OBJECT_UNICODE>
100a6c18c:     	mov	x26, x0
100a6c190:     	ldr	x8, [x24]
100a6c194:     	subs	x8, x8, #0x1
100a6c198:     	str	x8, [x24]
100a6c19c:     	b.ne	0x100a6c1b0 <_impl_backend$services$director_camera_route_service$$$function__4_create+0x4108>
100a6c1a0:     	ldr	x8, [x24, #0x8]
100a6c1a4:     	ldr	x8, [x8, #0x30]
100a6c1a8:     	mov	x0, x24
100a6c1ac:     	blr	x8
100a6c1b0:     	cmp	w26, #0x1
100a6c1b4:     	b.eq	0x100a6c214 <_impl_backend$services$director_camera_route_service$$$function__4_create+0x416c>
100a6c1b8:     	cmn	w26, #0x1
100a6c1bc:     	b.eq	0x100a6c1d4 <_impl_backend$services$director_camera_route_service$$$function__4_create+0x412c>
100a6c1c0:     	mov	x0, x25
100a6c1c4:     	bl	0x100a66378 <_CHECK_IF_TRUE>
100a6c1c8:     	cbz	w0, 0x100a6c214 <_impl_backend$services$director_camera_route_service$$$function__4_create+0x416c>
100a6c1cc:     	cmn	w0, #0x1
100a6c1d0:     	b.ne	0x100a6c248 <_impl_backend$services$director_camera_route_service$$$function__4_create+0x41a0>
100a6c1d4:     	mov	x24, #0x0               ; =0
100a6c1d8:     	ldr	x9, [sp, #0xe0]
100a6c1dc:     	ldr	q0, [x9, #0x60]
100a6c1e0:     	stur	q0, [x29, #-0xc0]
100a6c1e4:     	ldr	x8, [x9, #0x70]
100a6c1e8:     	stur	x8, [x29, #-0xb0]
100a6c1ec:     	stp	xzr, xzr, [x9, #0x68]
100a6c1f0:     	str	xzr, [x9, #0x60]
100a6c1f4:     	mov	w19, #0x7e              ; =126
100a6c1f8:     	b	0x100a6ac24 <_impl_backend$services$director_camera_route_service$$$function__4_create+0x2b7c>
100a6c1fc:     	sub	x1, x29, #0xc0
100a6c200:     	ldr	x0, [sp, #0xe0]
100a6c204:     	bl	0x10241475c <_RERAISE_EXCEPTION>
100a6c208:     	tbz	w0, #0x0, 0x100a6c320 <_impl_backend$services$director_camera_route_service$$$function__4_create+0x4278>
100a6c20c:     	mov	w19, #0x0               ; =0
100a6c210:     	b	0x100a6c324 <_impl_backend$services$director_camera_route_service$$$function__4_create+0x427c>
100a6c214:     	ldr	x1, [x22, #0xa18]
100a6c218:     	ldr	x0, [sp, #0xe0]
100a6c21c:     	bl	0x1024129d4 <_MAKE_LIST1>
100a6c220:     	mov	x24, x0
100a6c224:     	ldr	x8, [x25]
100a6c228:     	subs	x8, x8, #0x1
100a6c22c:     	str	x8, [x25]
100a6c230:     	b.ne	0x100a6c244 <_impl_backend$services$director_camera_route_service$$$function__4_create+0x419c>
100a6c234:     	ldr	x8, [x25, #0x8]
100a6c238:     	ldr	x8, [x8, #0x30]
100a6c23c:     	mov	x0, x25
100a6c240:     	blr	x8
100a6c244:     	mov	x25, x24
100a6c248:     	adrp	x8, 0x102610000 <__MergedGlobals.103+0x340>
100a6c24c:     	ldr	x2, [x8, #0xa20]
100a6c250:     	ldr	x0, [sp, #0xe0]
100a6c254:     	ldr	x1, [sp, #0xb8]
100a6c258:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
100a6c25c:     	cbz	x0, 0x100a6c3a8 <_impl_backend$services$director_camera_route_service$$$function__4_create+0x4300>
100a6c260:     	mov	x26, x0
100a6c264:     	ldr	x2, [x19, #0x18]
100a6c268:     	ldr	x0, [sp, #0xe0]
100a6c26c:     	mov	x1, x26
100a6c270:     	mov	w3, #0x1                ; =1
100a6c274:     	bl	0x100a6cc14 <_LOOKUP_SUBSCRIPT_CONST>
100a6c278:     	mov	x24, x0
100a6c27c:     	ldr	x8, [x26]
100a6c280:     	subs	x8, x8, #0x1
100a6c284:     	str	x8, [x26]
100a6c288:     	b.ne	0x100a6c29c <_impl_backend$services$director_camera_route_service$$$function__4_create+0x41f4>
100a6c28c:     	ldr	x8, [x26, #0x8]
100a6c290:     	ldr	x8, [x8, #0x30]
100a6c294:     	mov	x0, x26
100a6c298:     	blr	x8
100a6c29c:     	cbz	x24, 0x100a6c3ac <_impl_backend$services$director_camera_route_service$$$function__4_create+0x4304>
100a6c2a0:     	adrp	x8, 0x102610000 <__MergedGlobals.103+0x340>
100a6c2a4:     	add	x8, x8, #0x6d8
100a6c2a8:     	ldr	x22, [x8, #0x2b8]
100a6c2ac:     	ldr	x2, [x8]
100a6c2b0:     	ldp	x1, x0, [sp, #0xd8]
100a6c2b4:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
100a6c2b8:     	cbz	x0, 0x100a6c2fc <_impl_backend$services$director_camera_route_service$$$function__4_create+0x4254>
100a6c2bc:     	mov	x26, x0
100a6c2c0:     	adrp	x8, 0x102610000 <__MergedGlobals.103+0x340>
100a6c2c4:     	ldr	x2, [x8, #0x990]
100a6c2c8:     	ldr	x0, [sp, #0xe0]
100a6c2cc:     	mov	x1, x26
100a6c2d0:     	bl	0x100a6655c <_LOOKUP_SUBSCRIPT>
100a6c2d4:     	mov	x23, x0
100a6c2d8:     	ldr	x8, [x26]
100a6c2dc:     	subs	x8, x8, #0x1
100a6c2e0:     	str	x8, [x26]
100a6c2e4:     	b.ne	0x100a6c2f8 <_impl_backend$services$director_camera_route_service$$$function__4_create+0x4250>
100a6c2e8:     	ldr	x8, [x26, #0x8]
100a6c2ec:     	ldr	x8, [x8, #0x30]
100a6c2f0:     	mov	x0, x26
100a6c2f4:     	blr	x8
100a6c2f8:     	cbnz	x23, 0x100a6c3d0 <_impl_backend$services$director_camera_route_service$$$function__4_create+0x4328>
100a6c2fc:     	ldr	x9, [sp, #0xe0]
100a6c300:     	ldr	q0, [x9, #0x60]
100a6c304:     	stur	q0, [x29, #-0xc0]
100a6c308:     	ldr	x8, [x9, #0x70]
100a6c30c:     	stur	x8, [x29, #-0xb0]
100a6c310:     	stp	xzr, xzr, [x9, #0x68]
100a6c314:     	str	xzr, [x9, #0x60]
100a6c318:     	mov	w19, #0x81              ; =129
100a6c31c:     	b	0x100a6ac24 <_impl_backend$services$director_camera_route_service$$$function__4_create+0x2b7c>
100a6c320:     	mov	w19, #0x7a              ; =122
100a6c324:     	ldur	x8, [x29, #-0xb0]
100a6c328:     	cbz	x8, 0x100a6c348 <_impl_backend$services$director_camera_route_service$$$function__4_create+0x42a0>
100a6c32c:     	ldr	x9, [x8, #0x18]
100a6c330:     	ldr	x10, [sp, #0xc0]
100a6c334:     	cmp	x9, x10
100a6c338:     	b.ne	0x100a6c348 <_impl_backend$services$director_camera_route_service$$$function__4_create+0x42a0>
100a6c33c:     	ldr	w8, [x8, #0x24]
100a6c340:     	ldr	x9, [sp, #0xc0]
100a6c344:     	str	w8, [x9, #0x28]
100a6c348:     	ldur	q0, [x29, #-0xc0]
100a6c34c:     	str	q0, [sp, #0x190]
100a6c350:     	ldur	x8, [x29, #-0xb0]
100a6c354:     	str	x8, [sp, #0x1a0]
100a6c358:     	stp	xzr, xzr, [x29, #-0xb8]
100a6c35c:     	stur	xzr, [x29, #-0xc0]
100a6c360:     	ldr	x8, [sp, #0xe0]
100a6c364:     	ldr	x0, [x8, #0x140]
100a6c368:     	str	x22, [x8, #0x140]
100a6c36c:     	cbz	x0, 0x100a6c38c <_impl_backend$services$director_camera_route_service$$$function__4_create+0x42e4>
100a6c370:     	ldr	x8, [x0]
100a6c374:     	subs	x8, x8, #0x1
100a6c378:     	str	x8, [x0]
100a6c37c:     	b.ne	0x100a6c38c <_impl_backend$services$director_camera_route_service$$$function__4_create+0x42e4>
100a6c380:     	ldr	x8, [x0, #0x8]
100a6c384:     	ldr	x8, [x8, #0x30]
100a6c388:     	blr	x8
100a6c38c:     	mov	x24, #0x0               ; =0
100a6c390:     	mov	x25, #0x0               ; =0
100a6c394:     	ldr	q0, [sp, #0x190]
100a6c398:     	stur	q0, [x29, #-0xc0]
100a6c39c:     	ldr	x8, [sp, #0x1a0]
100a6c3a0:     	stur	x8, [x29, #-0xb0]
100a6c3a4:     	b	0x100a6ac24 <_impl_backend$services$director_camera_route_service$$$function__4_create+0x2b7c>
100a6c3a8:     	mov	x24, #0x0               ; =0
100a6c3ac:     	ldr	x9, [sp, #0xe0]
100a6c3b0:     	ldr	q0, [x9, #0x60]
100a6c3b4:     	stur	q0, [x29, #-0xc0]
100a6c3b8:     	ldr	x8, [x9, #0x70]
100a6c3bc:     	stur	x8, [x29, #-0xb0]
100a6c3c0:     	stp	xzr, xzr, [x9, #0x68]
100a6c3c4:     	str	xzr, [x9, #0x60]
100a6c3c8:     	mov	w19, #0x80              ; =128
100a6c3cc:     	b	0x100a6ac24 <_impl_backend$services$director_camera_route_service$$$function__4_create+0x2b7c>
100a6c3d0:     	mov	w0, #0x4                ; =4
100a6c3d4:     	bl	0x102592fd0 <dyld_stub_binder+0x102592fd0>
100a6c3d8:     	mov	x26, x0
100a6c3dc:     	mov	x1, x22
100a6c3e0:     	mov	x2, x23
100a6c3e4:     	bl	0x102592904 <dyld_stub_binder+0x102592904>
100a6c3e8:     	ldr	x8, [x23]
100a6c3ec:     	subs	x8, x8, #0x1
100a6c3f0:     	str	x8, [x23]
100a6c3f4:     	b.ne	0x100a6c408 <_impl_backend$services$director_camera_route_service$$$function__4_create+0x4360>
100a6c3f8:     	ldr	x8, [x23, #0x8]
100a6c3fc:     	ldr	x8, [x8, #0x30]
100a6c400:     	mov	x0, x23
100a6c404:     	blr	x8
100a6c408:     	adrp	x8, 0x102610000 <__MergedGlobals.103+0x340>
100a6c40c:     	ldr	x8, [x8, #0xa28]
100a6c410:     	str	x8, [sp, #0x60]
100a6c414:     	mov	x0, x25
100a6c418:     	bl	0x1024b18bc <_MAKE_ITERATOR>
100a6c41c:     	str	x0, [sp, #0x70]
100a6c420:     	cbz	x0, 0x100a6c66c <_impl_backend$services$director_camera_route_service$$$function__4_create+0x45c4>
100a6c424:     	ldr	x0, [sp, #0xe0]
100a6c428:     	mov	x1, #0x0                ; =0
100a6c42c:     	bl	0x102411438 <_MAKE_LIST_EMPTY>
100a6c430:     	str	x0, [sp, #0x78]
100a6c434:     	mov	x22, #0x0               ; =0
100a6c438:     	ldr	x8, [sp, #0x70]
100a6c43c:     	ldr	x8, [x8, #0x8]
100a6c440:     	ldr	x8, [x8, #0xe0]
100a6c444:     	cbz	x8, 0x100a6c698 <_impl_backend$services$director_camera_route_service$$$function__4_create+0x45f0>
100a6c448:     	ldr	x0, [sp, #0x70]
100a6c44c:     	blr	x8
100a6c450:     	str	x0, [sp, #0x80]
100a6c454:     	cbz	x0, 0x100a6c6a8 <_impl_backend$services$director_camera_route_service$$$function__4_create+0x4600>
100a6c458:     	cbz	x22, 0x100a6c4b0 <_impl_backend$services$director_camera_route_service$$$function__4_create+0x4408>
100a6c45c:     	ldr	x8, [x22]
100a6c460:     	subs	x8, x8, #0x1
100a6c464:     	str	x8, [x22]
100a6c468:     	b.ne	0x100a6c47c <_impl_backend$services$director_camera_route_service$$$function__4_create+0x43d4>
100a6c46c:     	mov	x0, x22
100a6c470:     	ldr	x8, [x22, #0x8]
100a6c474:     	ldr	x8, [x8, #0x30]
100a6c478:     	blr	x8
100a6c47c:     	ldr	x9, [sp, #0x80]
100a6c480:     	ldr	x8, [x9]
100a6c484:     	add	x8, x8, #0x1
100a6c488:     	str	x8, [x9]
100a6c48c:     	ldr	x8, [x22]
100a6c490:     	subs	x8, x8, #0x1
100a6c494:     	str	x8, [x22]
100a6c498:     	b.ne	0x100a6c4c0 <_impl_backend$services$director_camera_route_service$$$function__4_create+0x4418>
100a6c49c:     	ldr	x8, [x22, #0x8]
100a6c4a0:     	ldr	x8, [x8, #0x30]
100a6c4a4:     	mov	x0, x22
100a6c4a8:     	blr	x8
100a6c4ac:     	b	0x100a6c4c0 <_impl_backend$services$director_camera_route_service$$$function__4_create+0x4418>
100a6c4b0:     	ldr	x9, [sp, #0x80]
100a6c4b4:     	ldr	x8, [x9]
100a6c4b8:     	add	x8, x8, #0x1
100a6c4bc:     	str	x8, [x9]
100a6c4c0:     	ldr	x23, [sp, #0xe0]
100a6c4c4:     	mov	x0, x23
100a6c4c8:     	mov	w1, #0x7                ; =7
100a6c4cc:     	bl	0x102416350 <_MAKE_TUPLE_EMPTY>
100a6c4d0:     	mov	x22, x0
100a6c4d4:     	ldr	x9, [sp, #0xa8]
100a6c4d8:     	ldr	x8, [x9]
100a6c4dc:     	add	x8, x8, #0x1
100a6c4e0:     	str	x8, [x9]
100a6c4e4:     	str	x9, [x0, #0x18]
100a6c4e8:     	adrp	x8, 0x102610000 <__MergedGlobals.103+0x340>
100a6c4ec:     	ldr	x8, [x8, #0xa30]
100a6c4f0:     	ldr	x9, [x8]
100a6c4f4:     	add	x9, x9, #0x1
100a6c4f8:     	str	x9, [x8]
100a6c4fc:     	str	x8, [x0, #0x20]
100a6c500:     	ldr	x2, [x19, #0x48]
100a6c504:     	mov	x0, x23
100a6c508:     	ldr	x1, [sp, #0x80]
100a6c50c:     	bl	0x10241882c <_BUILTIN_FORMAT>
100a6c510:     	cbz	x0, 0x100a6c700 <_impl_backend$services$director_camera_route_service$$$function__4_create+0x4658>
100a6c514:     	str	x0, [x22, #0x28]
100a6c518:     	adrp	x8, 0x102610000 <__MergedGlobals.103+0x340>
100a6c51c:     	ldr	x8, [x8, #0xa38]
100a6c520:     	ldr	x9, [x8]
100a6c524:     	add	x9, x9, #0x1
100a6c528:     	str	x9, [x8]
100a6c52c:     	str	x8, [x22, #0x30]
100a6c530:     	ldr	x2, [x19, #0x48]
100a6c534:     	ldr	x0, [sp, #0xe0]
100a6c538:     	mov	x1, x24
100a6c53c:     	bl	0x10241882c <_BUILTIN_FORMAT>
100a6c540:     	cbz	x0, 0x100a6c700 <_impl_backend$services$director_camera_route_service$$$function__4_create+0x4658>
100a6c544:     	str	x0, [x22, #0x38]
100a6c548:     	adrp	x10, 0x102610000 <__MergedGlobals.103+0x340>
100a6c54c:     	add	x10, x10, #0x6d8
100a6c550:     	ldr	x8, [x10, #0x368]
100a6c554:     	ldr	x9, [x8]
100a6c558:     	add	x9, x9, #0x1
100a6c55c:     	str	x9, [x8]
100a6c560:     	str	x8, [x22, #0x40]
100a6c564:     	ldr	x2, [x10]
100a6c568:     	ldp	x1, x0, [sp, #0xd8]
100a6c56c:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
100a6c570:     	cbz	x0, 0x100a6c700 <_impl_backend$services$director_camera_route_service$$$function__4_create+0x4658>
100a6c574:     	mov	x23, x0
100a6c578:     	adrp	x8, 0x102610000 <__MergedGlobals.103+0x340>
100a6c57c:     	ldr	x2, [x8, #0x728]
100a6c580:     	ldr	x0, [sp, #0xe0]
100a6c584:     	mov	x1, x23
100a6c588:     	bl	0x100a6655c <_LOOKUP_SUBSCRIPT>
100a6c58c:     	mov	x27, x0
100a6c590:     	ldr	x8, [x23]
100a6c594:     	subs	x8, x8, #0x1
100a6c598:     	str	x8, [x23]
100a6c59c:     	b.ne	0x100a6c5b0 <_impl_backend$services$director_camera_route_service$$$function__4_create+0x4508>
100a6c5a0:     	ldr	x8, [x23, #0x8]
100a6c5a4:     	ldr	x8, [x8, #0x30]
100a6c5a8:     	mov	x0, x23
100a6c5ac:     	blr	x8
100a6c5b0:     	cbz	x27, 0x100a6c700 <_impl_backend$services$director_camera_route_service$$$function__4_create+0x4658>
100a6c5b4:     	ldr	x2, [x19, #0x48]
100a6c5b8:     	ldr	x0, [sp, #0xe0]
100a6c5bc:     	mov	x1, x27
100a6c5c0:     	bl	0x10241882c <_BUILTIN_FORMAT>
100a6c5c4:     	str	x0, [sp, #0x68]
100a6c5c8:     	ldr	x8, [x27]
100a6c5cc:     	subs	x8, x8, #0x1
100a6c5d0:     	str	x8, [x27]
100a6c5d4:     	b.ne	0x100a6c5e8 <_impl_backend$services$director_camera_route_service$$$function__4_create+0x4540>
100a6c5d8:     	ldr	x8, [x27, #0x8]
100a6c5dc:     	ldr	x8, [x8, #0x30]
100a6c5e0:     	mov	x0, x27
100a6c5e4:     	blr	x8
100a6c5e8:     	ldr	x8, [sp, #0x68]
100a6c5ec:     	cbz	x8, 0x100a6c700 <_impl_backend$services$director_camera_route_service$$$function__4_create+0x4658>
100a6c5f0:     	ldr	x8, [sp, #0x68]
100a6c5f4:     	str	x8, [x22, #0x48]
100a6c5f8:     	ldr	x0, [x19, #0x48]
100a6c5fc:     	mov	x1, x22
100a6c600:     	bl	0x102592ee0 <dyld_stub_binder+0x102592ee0>
100a6c604:     	mov	x23, x0
100a6c608:     	ldr	x8, [x22]
100a6c60c:     	subs	x8, x8, #0x1
100a6c610:     	str	x8, [x22]
100a6c614:     	b.ne	0x100a6c628 <_impl_backend$services$director_camera_route_service$$$function__4_create+0x4580>
100a6c618:     	ldr	x8, [x22, #0x8]
100a6c61c:     	ldr	x8, [x8, #0x30]
100a6c620:     	mov	x0, x22
100a6c624:     	blr	x8
100a6c628:     	ldr	x0, [sp, #0x78]
100a6c62c:     	mov	x1, x23
100a6c630:     	bl	0x10241197c <_LIST_APPEND1>
100a6c634:     	tbz	w0, #0x0, 0x100a6c648 <_impl_backend$services$director_camera_route_service$$$function__4_create+0x45a0>
100a6c638:     	ldr	x0, [sp, #0xe0]
100a6c63c:     	bl	0x100a66f00 <_CONSIDER_THREADING>
100a6c640:     	ldr	x22, [sp, #0x80]
100a6c644:     	tbnz	w0, #0x0, 0x100a6c438 <_impl_backend$services$director_camera_route_service$$$function__4_create+0x4390>
100a6c648:     	ldr	x9, [sp, #0xe0]
100a6c64c:     	ldr	q0, [x9, #0x60]
100a6c650:     	stur	q0, [x29, #-0xc0]
100a6c654:     	ldr	x8, [x9, #0x70]
100a6c658:     	stur	x8, [x29, #-0xb0]
100a6c65c:     	stp	xzr, xzr, [x9, #0x68]
100a6c660:     	str	xzr, [x9, #0x60]
100a6c664:     	ldr	x22, [sp, #0x80]
100a6c668:     	b	0x100a6c764 <_impl_backend$services$director_camera_route_service$$$function__4_create+0x46bc>
100a6c66c:     	ldr	x9, [sp, #0xe0]
100a6c670:     	ldr	q0, [x9, #0x60]
100a6c674:     	stur	q0, [x29, #-0xc0]
100a6c678:     	ldr	x8, [x9, #0x70]
100a6c67c:     	stur	x8, [x29, #-0xb0]
100a6c680:     	stp	xzr, xzr, [x9, #0x68]
100a6c684:     	str	xzr, [x9, #0x60]
100a6c688:     	str	x8, [sp, #0x180]
100a6c68c:     	ldur	q0, [x29, #-0xc0]
100a6c690:     	str	q0, [sp, #0x170]
100a6c694:     	b	0x100a6ca1c <_impl_backend$services$director_camera_route_service$$$function__4_create+0x4974>
100a6c698:     	adrp	x0, 0x102599000 <dyld_stub_binder+0x102599000>
100a6c69c:     	add	x0, x0, #0x9c7
100a6c6a0:     	ldr	x1, [sp, #0x70]
100a6c6a4:     	bl	0x102406f00 <_SET_CURRENT_EXCEPTION_TYPE_COMPLAINT>
100a6c6a8:     	ldr	x0, [sp, #0xe0]
100a6c6ac:     	bl	0x100a66af0 <_CHECK_AND_CLEAR_STOP_ITERATION_OCCURRED>
100a6c6b0:     	tbz	w0, #0x0, 0x100a6c748 <_impl_backend$services$director_camera_route_service$$$function__4_create+0x46a0>
100a6c6b4:     	ldp	x9, x10, [sp, #0x70]
100a6c6b8:     	ldr	x8, [x10]
100a6c6bc:     	add	x8, x8, #0x1
100a6c6c0:     	str	x8, [x10]
100a6c6c4:     	ldr	x8, [x9]
100a6c6c8:     	subs	x8, x8, #0x1
100a6c6cc:     	str	x8, [x9]
100a6c6d0:     	b.eq	0x100a6c814 <_impl_backend$services$director_camera_route_service$$$function__4_create+0x476c>
100a6c6d4:     	ldr	x9, [sp, #0x78]
100a6c6d8:     	ldr	x8, [x9]
100a6c6dc:     	subs	x8, x8, #0x1
100a6c6e0:     	str	x8, [x9]
100a6c6e4:     	b.ne	0x100a6c838 <_impl_backend$services$director_camera_route_service$$$function__4_create+0x4790>
100a6c6e8:     	ldr	x0, [sp, #0x78]
100a6c6ec:     	ldr	x8, [x0, #0x8]
100a6c6f0:     	ldr	x8, [x8, #0x30]
100a6c6f4:     	blr	x8
100a6c6f8:     	cbnz	x22, 0x100a6c83c <_impl_backend$services$director_camera_route_service$$$function__4_create+0x4794>
100a6c6fc:     	b	0x100a6c87c <_impl_backend$services$director_camera_route_service$$$function__4_create+0x47d4>
100a6c700:     	ldr	x8, [sp, #0xe0]
100a6c704:     	ldr	x11, [x8, #0x60]!
100a6c708:     	ldr	x10, [sp, #0xe0]
100a6c70c:     	ldp	x9, x10, [x10, #0x68]
100a6c710:     	stp	x11, x9, [x29, #-0xc0]
100a6c714:     	stur	x10, [x29, #-0xb0]
100a6c718:     	stp	xzr, xzr, [x8, #0x8]
100a6c71c:     	str	xzr, [x8]
100a6c720:     	ldr	x8, [x22]
100a6c724:     	subs	x8, x8, #0x1
100a6c728:     	str	x8, [x22]
100a6c72c:     	b.ne	0x100a6c740 <_impl_backend$services$director_camera_route_service$$$function__4_create+0x4698>
100a6c730:     	ldr	x8, [x22, #0x8]
100a6c734:     	ldr	x8, [x8, #0x30]
100a6c738:     	mov	x0, x22
100a6c73c:     	blr	x8
100a6c740:     	ldr	x22, [sp, #0x80]
100a6c744:     	b	0x100a6c764 <_impl_backend$services$director_camera_route_service$$$function__4_create+0x46bc>
100a6c748:     	ldr	x9, [sp, #0xe0]
100a6c74c:     	ldr	q0, [x9, #0x60]
100a6c750:     	stur	q0, [x29, #-0xc0]
100a6c754:     	ldr	x8, [x9, #0x70]
100a6c758:     	stur	x8, [x29, #-0xb0]
100a6c75c:     	stp	xzr, xzr, [x9, #0x68]
100a6c760:     	str	xzr, [x9, #0x60]
100a6c764:     	ldur	q0, [x29, #-0xc0]
100a6c768:     	str	q0, [sp, #0x190]
100a6c76c:     	ldur	x8, [x29, #-0xb0]
100a6c770:     	str	x8, [sp, #0x1a0]
100a6c774:     	stp	xzr, xzr, [x29, #-0xb8]
100a6c778:     	stur	xzr, [x29, #-0xc0]
100a6c77c:     	ldr	x9, [sp, #0x70]
100a6c780:     	ldr	x8, [x9]
100a6c784:     	subs	x8, x8, #0x1
100a6c788:     	str	x8, [x9]
100a6c78c:     	b.eq	0x100a6c9e4 <_impl_backend$services$director_camera_route_service$$$function__4_create+0x493c>
100a6c790:     	ldr	x9, [sp, #0x78]
100a6c794:     	ldr	x8, [x9]
100a6c798:     	subs	x8, x8, #0x1
100a6c79c:     	str	x8, [x9]
100a6c7a0:     	b.ne	0x100a6ca08 <_impl_backend$services$director_camera_route_service$$$function__4_create+0x4960>
100a6c7a4:     	ldr	x0, [sp, #0x78]
100a6c7a8:     	ldr	x8, [x0, #0x8]
100a6c7ac:     	ldr	x8, [x8, #0x30]
100a6c7b0:     	blr	x8
100a6c7b4:     	cbz	x22, 0x100a6ca0c <_impl_backend$services$director_camera_route_service$$$function__4_create+0x4964>
100a6c7b8:     	ldr	x8, [x22]
100a6c7bc:     	subs	x8, x8, #0x1
100a6c7c0:     	str	x8, [x22]
100a6c7c4:     	b.ne	0x100a6c7d8 <_impl_backend$services$director_camera_route_service$$$function__4_create+0x4730>
100a6c7c8:     	mov	x0, x22
100a6c7cc:     	ldr	x8, [x22, #0x8]
100a6c7d0:     	ldr	x8, [x8, #0x30]
100a6c7d4:     	blr	x8
100a6c7d8:     	ldr	q0, [sp, #0x190]
100a6c7dc:     	str	q0, [sp, #0x170]
100a6c7e0:     	ldr	x8, [sp, #0x1a0]
100a6c7e4:     	str	x8, [sp, #0x180]
100a6c7e8:     	stp	xzr, xzr, [x29, #-0xb8]
100a6c7ec:     	stur	xzr, [x29, #-0xc0]
100a6c7f0:     	ldr	x8, [x22]
100a6c7f4:     	subs	x8, x8, #0x1
100a6c7f8:     	str	x8, [x22]
100a6c7fc:     	b.ne	0x100a6ca1c <_impl_backend$services$director_camera_route_service$$$function__4_create+0x4974>
100a6c800:     	ldr	x8, [x22, #0x8]
100a6c804:     	ldr	x8, [x8, #0x30]
100a6c808:     	mov	x0, x22
100a6c80c:     	blr	x8
100a6c810:     	b	0x100a6ca1c <_impl_backend$services$director_camera_route_service$$$function__4_create+0x4974>
100a6c814:     	ldr	x0, [sp, #0x70]
100a6c818:     	ldr	x8, [x0, #0x8]
100a6c81c:     	ldr	x8, [x8, #0x30]
100a6c820:     	blr	x8
100a6c824:     	ldr	x9, [sp, #0x78]
100a6c828:     	ldr	x8, [x9]
100a6c82c:     	subs	x8, x8, #0x1
100a6c830:     	str	x8, [x9]
100a6c834:     	b.eq	0x100a6c6e8 <_impl_backend$services$director_camera_route_service$$$function__4_create+0x4640>
100a6c838:     	cbz	x22, 0x100a6c87c <_impl_backend$services$director_camera_route_service$$$function__4_create+0x47d4>
100a6c83c:     	ldr	x8, [x22]
100a6c840:     	subs	x8, x8, #0x1
100a6c844:     	str	x8, [x22]
100a6c848:     	b.ne	0x100a6c860 <_impl_backend$services$director_camera_route_service$$$function__4_create+0x47b8>
100a6c84c:     	ldr	x8, [x22, #0x8]
100a6c850:     	ldr	x8, [x8, #0x30]
100a6c854:     	mov	x0, x22
100a6c858:     	blr	x8
100a6c85c:     	ldr	x8, [x22]
100a6c860:     	subs	x8, x8, #0x1
100a6c864:     	str	x8, [x22]
100a6c868:     	b.ne	0x100a6c87c <_impl_backend$services$director_camera_route_service$$$function__4_create+0x47d4>
100a6c86c:     	ldr	x8, [x22, #0x8]
100a6c870:     	ldr	x8, [x8, #0x30]
100a6c874:     	mov	x0, x22
100a6c878:     	blr	x8
100a6c87c:     	mov	x0, x26
100a6c880:     	ldr	x1, [sp, #0x60]
100a6c884:     	ldr	x19, [sp, #0x78]
100a6c888:     	mov	x2, x19
100a6c88c:     	bl	0x102592904 <dyld_stub_binder+0x102592904>
100a6c890:     	ldr	x8, [x19]
100a6c894:     	subs	x8, x8, #0x1
100a6c898:     	str	x8, [x19]
100a6c89c:     	b.ne	0x100a6c8b0 <_impl_backend$services$director_camera_route_service$$$function__4_create+0x4808>
100a6c8a0:     	ldr	x0, [sp, #0x78]
100a6c8a4:     	ldr	x8, [x0, #0x8]
100a6c8a8:     	ldr	x8, [x8, #0x30]
100a6c8ac:     	blr	x8
100a6c8b0:     	adrp	x8, 0x102610000 <__MergedGlobals.103+0x340>
100a6c8b4:     	add	x8, x8, #0x6a8
100a6c8b8:     	ldr	x22, [x8, #0x3a8]
100a6c8bc:     	ldr	x2, [x8]
100a6c8c0:     	ldp	x1, x0, [sp, #0xd8]
100a6c8c4:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
100a6c8c8:     	cbz	x0, 0x100a6ca30 <_impl_backend$services$director_camera_route_service$$$function__4_create+0x4988>
100a6c8cc:     	mov	x19, x0
100a6c8d0:     	mov	x0, x26
100a6c8d4:     	mov	x1, x22
100a6c8d8:     	mov	x2, x19
100a6c8dc:     	bl	0x102592904 <dyld_stub_binder+0x102592904>
100a6c8e0:     	ldr	x8, [x19]
100a6c8e4:     	subs	x8, x8, #0x1
100a6c8e8:     	str	x8, [x19]
100a6c8ec:     	b.ne	0x100a6c900 <_impl_backend$services$director_camera_route_service$$$function__4_create+0x4858>
100a6c8f0:     	ldr	x8, [x19, #0x8]
100a6c8f4:     	ldr	x8, [x8, #0x30]
100a6c8f8:     	mov	x0, x19
100a6c8fc:     	blr	x8
100a6c900:     	adrp	x19, 0x102610000 <__MergedGlobals.103+0x340>
100a6c904:     	add	x19, x19, #0x7a0
100a6c908:     	ldr	x22, [x19, #0x2b8]
100a6c90c:     	ldr	x1, [x19, #0x1e8]
100a6c910:     	ldr	x0, [sp, #0xa8]
100a6c914:     	bl	0x10240ee44 <_RICH_COMPARE_EQ_CBOOL_UNICODE_UNICODE>
100a6c918:     	cmp	w0, #0x0
100a6c91c:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100a6c920:     	ldr	x8, [x8, #0x3a0]
100a6c924:     	csel	x2, x8, x20, ne
100a6c928:     	mov	x0, x26
100a6c92c:     	mov	x1, x22
100a6c930:     	bl	0x102592904 <dyld_stub_binder+0x102592904>
100a6c934:     	mov	w8, #0x73               ; =115
100a6c938:     	ldr	x9, [sp, #0xc0]
100a6c93c:     	str	w8, [x9, #0x28]
100a6c940:     	ldr	x2, [x19]
100a6c944:     	ldr	x0, [sp, #0xe0]
100a6c948:     	ldr	x1, [sp, #0x88]
100a6c94c:     	bl	0x102570d5c <_CALL_FUNCTION_WITH_POS_ARGS3>
100a6c950:     	cbz	x0, 0x100a6ca74 <_impl_backend$services$director_camera_route_service$$$function__4_create+0x49cc>
100a6c954:     	ldr	x8, [x0]
100a6c958:     	subs	x8, x8, #0x1
100a6c95c:     	str	x8, [x0]
100a6c960:     	b.eq	0x100a6ca94 <_impl_backend$services$director_camera_route_service$$$function__4_create+0x49ec>
100a6c964:     	ldr	x9, [sp, #0x98]
100a6c968:     	ldr	x8, [x9]
100a6c96c:     	subs	x8, x8, #0x1
100a6c970:     	str	x8, [x9]
100a6c974:     	b.ne	0x100a6cab4 <_impl_backend$services$director_camera_route_service$$$function__4_create+0x4a0c>
100a6c978:     	ldr	x0, [sp, #0x98]
100a6c97c:     	ldr	x8, [x0, #0x8]
100a6c980:     	ldr	x8, [x8, #0x30]
100a6c984:     	blr	x8
100a6c988:     	ldr	x9, [sp, #0x90]
100a6c98c:     	ldr	x8, [x9]
100a6c990:     	subs	x8, x8, #0x1
100a6c994:     	str	x8, [x9]
100a6c998:     	b.eq	0x100a6cac8 <_impl_backend$services$director_camera_route_service$$$function__4_create+0x4a20>
100a6c99c:     	ldr	x9, [sp, #0x88]
100a6c9a0:     	ldr	x8, [x9]
100a6c9a4:     	subs	x8, x8, #0x1
100a6c9a8:     	str	x8, [x9]
100a6c9ac:     	b.ne	0x100a6c9c0 <_impl_backend$services$director_camera_route_service$$$function__4_create+0x4918>
100a6c9b0:     	ldr	x0, [sp, #0x88]
100a6c9b4:     	ldr	x8, [x0, #0x8]
100a6c9b8:     	ldr	x8, [x8, #0x30]
100a6c9bc:     	blr	x8
100a6c9c0:     	ldr	x8, [sp, #0xe0]
100a6c9c4:     	ldr	x0, [x8, #0x38]
100a6c9c8:     	bl	0x100a63b30 <_popFrameStack>
100a6c9cc:     	ldr	x9, [sp, #0xd0]
100a6c9d0:     	ldr	x8, [x9]
100a6c9d4:     	subs	x8, x8, #0x1
100a6c9d8:     	str	x8, [x9]
100a6c9dc:     	b.ne	0x100a6af2c <_impl_backend$services$director_camera_route_service$$$function__4_create+0x2e84>
100a6c9e0:     	b	0x100a6af1c <_impl_backend$services$director_camera_route_service$$$function__4_create+0x2e74>
100a6c9e4:     	ldr	x0, [sp, #0x70]
100a6c9e8:     	ldr	x8, [x0, #0x8]
100a6c9ec:     	ldr	x8, [x8, #0x30]
100a6c9f0:     	blr	x8
100a6c9f4:     	ldr	x9, [sp, #0x78]
100a6c9f8:     	ldr	x8, [x9]
100a6c9fc:     	subs	x8, x8, #0x1
100a6ca00:     	str	x8, [x9]
100a6ca04:     	b.eq	0x100a6c7a4 <_impl_backend$services$director_camera_route_service$$$function__4_create+0x46fc>
100a6ca08:     	cbnz	x22, 0x100a6c7b8 <_impl_backend$services$director_camera_route_service$$$function__4_create+0x4710>
100a6ca0c:     	ldr	q0, [sp, #0x190]
100a6ca10:     	str	q0, [sp, #0x170]
100a6ca14:     	ldr	x8, [sp, #0x1a0]
100a6ca18:     	str	x8, [sp, #0x180]
100a6ca1c:     	ldr	q0, [sp, #0x170]
100a6ca20:     	stur	q0, [x29, #-0xc0]
100a6ca24:     	ldr	x8, [sp, #0x180]
100a6ca28:     	stur	x8, [x29, #-0xb0]
100a6ca2c:     	b	0x100a6ca4c <_impl_backend$services$director_camera_route_service$$$function__4_create+0x49a4>
100a6ca30:     	ldr	x9, [sp, #0xe0]
100a6ca34:     	ldr	q0, [x9, #0x60]
100a6ca38:     	stur	q0, [x29, #-0xc0]
100a6ca3c:     	ldr	x8, [x9, #0x70]
100a6ca40:     	stur	x8, [x29, #-0xb0]
100a6ca44:     	stp	xzr, xzr, [x9, #0x68]
100a6ca48:     	str	xzr, [x9, #0x60]
100a6ca4c:     	ldr	x8, [x26]
100a6ca50:     	subs	x8, x8, #0x1
100a6ca54:     	str	x8, [x26]
100a6ca58:     	b.ne	0x100a6ca6c <_impl_backend$services$director_camera_route_service$$$function__4_create+0x49c4>
100a6ca5c:     	ldr	x8, [x26, #0x8]
100a6ca60:     	ldr	x8, [x8, #0x30]
100a6ca64:     	mov	x0, x26
100a6ca68:     	blr	x8
100a6ca6c:     	mov	w19, #0x81              ; =129
100a6ca70:     	b	0x100a6ac24 <_impl_backend$services$director_camera_route_service$$$function__4_create+0x2b7c>
100a6ca74:     	ldr	x9, [sp, #0xe0]
100a6ca78:     	ldr	q0, [x9, #0x60]
100a6ca7c:     	stur	q0, [x29, #-0xc0]
100a6ca80:     	ldr	x8, [x9, #0x70]
100a6ca84:     	stur	x8, [x29, #-0xb0]
100a6ca88:     	stp	xzr, xzr, [x9, #0x68]
100a6ca8c:     	str	xzr, [x9, #0x60]
100a6ca90:     	b	0x100a6a81c <_impl_backend$services$director_camera_route_service$$$function__4_create+0x2774>
100a6ca94:     	ldr	x8, [x0, #0x8]
100a6ca98:     	ldr	x8, [x8, #0x30]
100a6ca9c:     	blr	x8
100a6caa0:     	ldr	x9, [sp, #0x98]
100a6caa4:     	ldr	x8, [x9]
100a6caa8:     	subs	x8, x8, #0x1
100a6caac:     	str	x8, [x9]
100a6cab0:     	b.eq	0x100a6c978 <_impl_backend$services$director_camera_route_service$$$function__4_create+0x48d0>
100a6cab4:     	ldr	x9, [sp, #0x90]
100a6cab8:     	ldr	x8, [x9]
100a6cabc:     	subs	x8, x8, #0x1
100a6cac0:     	str	x8, [x9]
100a6cac4:     	b.ne	0x100a6c99c <_impl_backend$services$director_camera_route_service$$$function__4_create+0x48f4>
100a6cac8:     	ldr	x0, [sp, #0x90]
100a6cacc:     	ldr	x8, [x0, #0x8]
100a6cad0:     	ldr	x8, [x8, #0x30]
100a6cad4:     	blr	x8
100a6cad8:     	ldr	x9, [sp, #0x88]
100a6cadc:     	ldr	x8, [x9]
100a6cae0:     	subs	x8, x8, #0x1
100a6cae4:     	str	x8, [x9]
100a6cae8:     	b.ne	0x100a6c9c0 <_impl_backend$services$director_camera_route_service$$$function__4_create+0x4918>
100a6caec:     	b	0x100a6c9b0 <_impl_backend$services$director_camera_route_service$$$function__4_create+0x4908>

0000000100a6df38 <_impl_backend$services$director_camera_route_service$$$function__4_create$$$function__2_send_body>:
100a6df38:     	sub	sp, sp, #0xb0
100a6df3c:     	stp	x28, x27, [sp, #0x50]
100a6df40:     	stp	x26, x25, [sp, #0x60]
100a6df44:     	stp	x24, x23, [sp, #0x70]
100a6df48:     	stp	x22, x21, [sp, #0x80]
100a6df4c:     	stp	x20, x19, [sp, #0x90]
100a6df50:     	stp	x29, x30, [sp, #0xa0]
100a6df54:     	add	x29, sp, #0xa0
100a6df58:     	mov	x21, x0
100a6df5c:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100a6df60:     	ldr	x8, [x8, #0x10]
100a6df64:     	ldr	x8, [x8]
100a6df68:     	str	x8, [sp, #0x48]
100a6df6c:     	ldp	x23, x22, [x2]
100a6df70:     	ldp	x20, x19, [x2, #0x10]
100a6df74:     	adrp	x27, 0x102610000 <__MergedGlobals.103+0x340>
100a6df78:     	ldr	x24, [x27, #0x640]
100a6df7c:     	cbz	x24, 0x100a6dfbc <_impl_backend$services$director_camera_route_service$$$function__4_create$$$function__2_send_body+0x84>
100a6df80:     	ldr	x8, [x24]
100a6df84:     	cmp	x8, #0x2
100a6df88:     	b.lt	0x100a6df98 <_impl_backend$services$director_camera_route_service$$$function__4_create$$$function__2_send_body+0x60>
100a6df8c:     	sub	x8, x8, #0x1
100a6df90:     	str	x8, [x24]
100a6df94:     	b	0x100a6dfbc <_impl_backend$services$director_camera_route_service$$$function__4_create$$$function__2_send_body+0x84>
100a6df98:     	ldr	x9, [x24, #0x10]
100a6df9c:     	cbz	x9, 0x100a6dfe4 <_impl_backend$services$director_camera_route_service$$$function__4_create$$$function__2_send_body+0xac>
100a6dfa0:     	subs	x8, x8, #0x1
100a6dfa4:     	str	x8, [x24]
100a6dfa8:     	b.ne	0x100a6dfbc <_impl_backend$services$director_camera_route_service$$$function__4_create$$$function__2_send_body+0x84>
100a6dfac:     	ldr	x8, [x24, #0x8]
100a6dfb0:     	ldr	x8, [x8, #0x30]
100a6dfb4:     	mov	x0, x24
100a6dfb8:     	blr	x8
100a6dfbc:     	adrp	x25, 0x102610000 <__MergedGlobals.103+0x340>
100a6dfc0:     	add	x25, x25, #0x5d0
100a6dfc4:     	ldr	x1, [x25]
100a6dfc8:     	adrp	x8, 0x1025d1000 <_global_constants+0x88>
100a6dfcc:     	ldr	x2, [x8, #0xc20]
100a6dfd0:     	mov	x0, x21
100a6dfd4:     	mov	w3, #0x20               ; =32
100a6dfd8:     	bl	0x102407d40 <_MAKE_FUNCTION_FRAME>
100a6dfdc:     	mov	x24, x0
100a6dfe0:     	str	x0, [x25, #0x70]
100a6dfe4:     	ldr	x9, [x21, #0x38]
100a6dfe8:     	add	x10, x24, #0x58
100a6dfec:     	ldr	x8, [x9, #0x8]
100a6dff0:     	str	x8, [x24, #0x88]
100a6dff4:     	str	x10, [x9, #0x8]
100a6dff8:     	cbz	x8, 0x100a6e044 <_impl_backend$services$director_camera_route_service$$$function__4_create$$$function__2_send_body+0x10c>
100a6dffc:     	ldrb	w9, [x8, #0x45]
100a6e000:     	cmp	w9, #0x1
100a6e004:     	b.eq	0x100a6e024 <_impl_backend$services$director_camera_route_service$$$function__4_create$$$function__2_send_body+0xec>
100a6e008:     	ldr	x9, [x8, #0x38]
100a6e00c:     	ldr	x10, [x8, #0x20]
100a6e010:     	ldrsw	x11, [x10, #0xa8]
100a6e014:     	add	x10, x10, x11, lsl #1
100a6e018:     	add	x10, x10, #0xb8
100a6e01c:     	cmp	x9, x10
100a6e020:     	b.lo	0x100a6e044 <_impl_backend$services$director_camera_route_service$$$function__4_create$$$function__2_send_body+0x10c>
100a6e024:     	ldr	x9, [x24, #0x80]
100a6e028:     	cbz	x9, 0x100a6e044 <_impl_backend$services$director_camera_route_service$$$function__4_create$$$function__2_send_body+0x10c>
100a6e02c:     	ldr	x8, [x8, #0x28]
100a6e030:     	str	x8, [x9, #0x10]
100a6e034:     	cbz	x8, 0x100a6e044 <_impl_backend$services$director_camera_route_service$$$function__4_create$$$function__2_send_body+0x10c>
100a6e038:     	ldr	x9, [x8]
100a6e03c:     	add	x9, x9, #0x1
100a6e040:     	str	x9, [x8]
100a6e044:     	str	wzr, [x24, #0x40]
100a6e048:     	ldr	x8, [x24]
100a6e04c:     	add	x8, x8, #0x1
100a6e050:     	str	x8, [x24]
100a6e054:     	mov	w8, #0x45               ; =69
100a6e058:     	str	w8, [x24, #0x28]
100a6e05c:     	adrp	x8, 0x102610000 <__MergedGlobals.103+0x340>
100a6e060:     	ldr	x2, [x8, #0xa70]
100a6e064:     	mov	x0, x21
100a6e068:     	mov	x1, x23
100a6e06c:     	mov	x3, x22
100a6e070:     	bl	0x102575514 <_CALL_METHOD_WITH_SINGLE_ARG>
100a6e074:     	cbz	x0, 0x100a6e374 <_impl_backend$services$director_camera_route_service$$$function__4_create$$$function__2_send_body+0x43c>
100a6e078:     	ldr	x8, [x0]
100a6e07c:     	subs	x8, x8, #0x1
100a6e080:     	str	x8, [x0]
100a6e084:     	b.ne	0x100a6e094 <_impl_backend$services$director_camera_route_service$$$function__4_create$$$function__2_send_body+0x15c>
100a6e088:     	ldr	x8, [x0, #0x8]
100a6e08c:     	ldr	x8, [x8, #0x30]
100a6e090:     	blr	x8
100a6e094:     	adrp	x10, 0x102610000 <__MergedGlobals.103+0x340>
100a6e098:     	add	x10, x10, #0xa78
100a6e09c:     	ldr	x8, [x10, #0x8]
100a6e0a0:     	mov	w9, #0x46               ; =70
100a6e0a4:     	str	w9, [x24, #0x28]
100a6e0a8:     	stp	x8, x19, [sp, #0x38]
100a6e0ac:     	ldr	x2, [x10]
100a6e0b0:     	add	x3, sp, #0x38
100a6e0b4:     	mov	x0, x21
100a6e0b8:     	mov	x1, x23
100a6e0bc:     	bl	0x102575604 <_CALL_METHOD_WITH_ARGS2>
100a6e0c0:     	cbz	x0, 0x100a6e38c <_impl_backend$services$director_camera_route_service$$$function__4_create$$$function__2_send_body+0x454>
100a6e0c4:     	ldr	x8, [x0]
100a6e0c8:     	subs	x8, x8, #0x1
100a6e0cc:     	str	x8, [x0]
100a6e0d0:     	b.eq	0x100a6e3a4 <_impl_backend$services$director_camera_route_service$$$function__4_create$$$function__2_send_body+0x46c>
100a6e0d4:     	adrp	x8, 0x102610000 <__MergedGlobals.103+0x340>
100a6e0d8:     	ldr	x2, [x8, #0xa78]
100a6e0dc:     	mov	x0, x21
100a6e0e0:     	mov	x1, x23
100a6e0e4:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
100a6e0e8:     	cbz	x0, 0x100a6e3c8 <_impl_backend$services$director_camera_route_service$$$function__4_create$$$function__2_send_body+0x490>
100a6e0ec:     	mov	x26, x0
100a6e0f0:     	adrp	x8, 0x102610000 <__MergedGlobals.103+0x340>
100a6e0f4:     	ldr	x28, [x8, #0xa88]
100a6e0f8:     	mov	x0, x21
100a6e0fc:     	mov	x1, x20
100a6e100:     	bl	0x10256fa2c <_BUILTIN_LEN>
100a6e104:     	cbz	x0, 0x100a6e688 <_impl_backend$services$director_camera_route_service$$$function__4_create$$$function__2_send_body+0x750>
100a6e108:     	mov	x27, x0
100a6e10c:     	bl	0x10256f3f4 <_BUILTIN_UNICODE1>
100a6e110:     	mov	x25, x0
100a6e114:     	ldr	x8, [x27]
100a6e118:     	subs	x8, x8, #0x1
100a6e11c:     	str	x8, [x27]
100a6e120:     	b.eq	0x100a6e6c4 <_impl_backend$services$director_camera_route_service$$$function__4_create$$$function__2_send_body+0x78c>
100a6e124:     	cbz	x25, 0x100a6e6d8 <_impl_backend$services$director_camera_route_service$$$function__4_create$$$function__2_send_body+0x7a0>
100a6e128:     	mov	w8, #0x47               ; =71
100a6e12c:     	str	w8, [x24, #0x28]
100a6e130:     	stp	x28, x25, [sp, #0x38]
100a6e134:     	add	x2, sp, #0x38
100a6e138:     	mov	x0, x21
100a6e13c:     	mov	x1, x26
100a6e140:     	bl	0x10256ac34 <_CALL_FUNCTION_WITH_ARGS2>
100a6e144:     	mov	x27, x0
100a6e148:     	ldr	x8, [x26]
100a6e14c:     	subs	x8, x8, #0x1
100a6e150:     	str	x8, [x26]
100a6e154:     	b.eq	0x100a6e714 <_impl_backend$services$director_camera_route_service$$$function__4_create$$$function__2_send_body+0x7dc>
100a6e158:     	ldr	x8, [x25]
100a6e15c:     	subs	x8, x8, #0x1
100a6e160:     	str	x8, [x25]
100a6e164:     	b.eq	0x100a6e734 <_impl_backend$services$director_camera_route_service$$$function__4_create$$$function__2_send_body+0x7fc>
100a6e168:     	cbz	x27, 0x100a6e748 <_impl_backend$services$director_camera_route_service$$$function__4_create$$$function__2_send_body+0x810>
100a6e16c:     	ldr	x8, [x27]
100a6e170:     	subs	x8, x8, #0x1
100a6e174:     	str	x8, [x27]
100a6e178:     	b.ne	0x100a6e18c <_impl_backend$services$director_camera_route_service$$$function__4_create$$$function__2_send_body+0x254>
100a6e17c:     	ldr	x8, [x27, #0x8]
100a6e180:     	ldr	x8, [x8, #0x30]
100a6e184:     	mov	x0, x27
100a6e188:     	blr	x8
100a6e18c:     	mov	w8, #0x48               ; =72
100a6e190:     	str	w8, [x24, #0x28]
100a6e194:     	adrp	x25, 0x102610000 <__MergedGlobals.103+0x340>
100a6e198:     	add	x25, x25, #0xa78
100a6e19c:     	ldr	x2, [x25]
100a6e1a0:     	ldr	x8, [x25, #0x18]
100a6e1a4:     	add	x3, x8, #0x18
100a6e1a8:     	mov	x0, x21
100a6e1ac:     	mov	x1, x23
100a6e1b0:     	bl	0x102575604 <_CALL_METHOD_WITH_ARGS2>
100a6e1b4:     	adrp	x27, 0x102610000 <__MergedGlobals.103+0x340>
100a6e1b8:     	cbz	x0, 0x100a6e768 <_impl_backend$services$director_camera_route_service$$$function__4_create$$$function__2_send_body+0x830>
100a6e1bc:     	ldr	x8, [x0]
100a6e1c0:     	subs	x8, x8, #0x1
100a6e1c4:     	str	x8, [x0]
100a6e1c8:     	b.ne	0x100a6e1d8 <_impl_backend$services$director_camera_route_service$$$function__4_create$$$function__2_send_body+0x2a0>
100a6e1cc:     	ldr	x8, [x0, #0x8]
100a6e1d0:     	ldr	x8, [x8, #0x30]
100a6e1d4:     	blr	x8
100a6e1d8:     	mov	w8, #0x49               ; =73
100a6e1dc:     	str	w8, [x24, #0x28]
100a6e1e0:     	ldr	x2, [x25]
100a6e1e4:     	ldr	x8, [x25, #0x20]
100a6e1e8:     	add	x3, x8, #0x18
100a6e1ec:     	mov	x0, x21
100a6e1f0:     	mov	x1, x23
100a6e1f4:     	bl	0x102575604 <_CALL_METHOD_WITH_ARGS2>
100a6e1f8:     	cbz	x0, 0x100a6e780 <_impl_backend$services$director_camera_route_service$$$function__4_create$$$function__2_send_body+0x848>
100a6e1fc:     	ldr	x8, [x0]
100a6e200:     	subs	x8, x8, #0x1
100a6e204:     	str	x8, [x0]
100a6e208:     	b.ne	0x100a6e218 <_impl_backend$services$director_camera_route_service$$$function__4_create$$$function__2_send_body+0x2e0>
100a6e20c:     	ldr	x8, [x0, #0x8]
100a6e210:     	ldr	x8, [x8, #0x30]
100a6e214:     	blr	x8
100a6e218:     	mov	w8, #0x4a               ; =74
100a6e21c:     	str	w8, [x24, #0x28]
100a6e220:     	ldr	x2, [x25]
100a6e224:     	ldr	x8, [x25, #0x28]
100a6e228:     	add	x3, x8, #0x18
100a6e22c:     	mov	x0, x21
100a6e230:     	mov	x1, x23
100a6e234:     	bl	0x102575604 <_CALL_METHOD_WITH_ARGS2>
100a6e238:     	cbz	x0, 0x100a6e798 <_impl_backend$services$director_camera_route_service$$$function__4_create$$$function__2_send_body+0x860>
100a6e23c:     	ldr	x8, [x0]
100a6e240:     	subs	x8, x8, #0x1
100a6e244:     	str	x8, [x0]
100a6e248:     	b.ne	0x100a6e258 <_impl_backend$services$director_camera_route_service$$$function__4_create$$$function__2_send_body+0x320>
100a6e24c:     	ldr	x8, [x0, #0x8]
100a6e250:     	ldr	x8, [x8, #0x30]
100a6e254:     	blr	x8
100a6e258:     	mov	w8, #0x4b               ; =75
100a6e25c:     	str	w8, [x24, #0x28]
100a6e260:     	adrp	x8, 0x102610000 <__MergedGlobals.103+0x340>
100a6e264:     	ldr	x2, [x8, #0xaa8]
100a6e268:     	mov	x0, x21
100a6e26c:     	mov	x1, x23
100a6e270:     	bl	0x1025753f4 <_CALL_METHOD_NO_ARGS>
100a6e274:     	cbz	x0, 0x100a6e7c8 <_impl_backend$services$director_camera_route_service$$$function__4_create$$$function__2_send_body+0x890>
100a6e278:     	ldr	x8, [x0]
100a6e27c:     	subs	x8, x8, #0x1
100a6e280:     	str	x8, [x0]
100a6e284:     	b.ne	0x100a6e294 <_impl_backend$services$director_camera_route_service$$$function__4_create$$$function__2_send_body+0x35c>
100a6e288:     	ldr	x8, [x0, #0x8]
100a6e28c:     	ldr	x8, [x8, #0x30]
100a6e290:     	blr	x8
100a6e294:     	adrp	x8, 0x102610000 <__MergedGlobals.103+0x340>
100a6e298:     	ldr	x2, [x8, #0xab0]
100a6e29c:     	mov	x0, x21
100a6e2a0:     	mov	x1, x23
100a6e2a4:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
100a6e2a8:     	cbz	x0, 0x100a6e7b0 <_impl_backend$services$director_camera_route_service$$$function__4_create$$$function__2_send_body+0x878>
100a6e2ac:     	mov	x25, x0
100a6e2b0:     	mov	w8, #0x4c               ; =76
100a6e2b4:     	str	w8, [x24, #0x28]
100a6e2b8:     	adrp	x8, 0x102610000 <__MergedGlobals.103+0x340>
100a6e2bc:     	ldr	x2, [x8, #0xab8]
100a6e2c0:     	mov	x0, x21
100a6e2c4:     	mov	x1, x25
100a6e2c8:     	mov	x3, x20
100a6e2cc:     	bl	0x102575514 <_CALL_METHOD_WITH_SINGLE_ARG>
100a6e2d0:     	ldr	x8, [x25]
100a6e2d4:     	subs	x8, x8, #0x1
100a6e2d8:     	str	x8, [x25]
100a6e2dc:     	b.ne	0x100a6e2f8 <_impl_backend$services$director_camera_route_service$$$function__4_create$$$function__2_send_body+0x3c0>
100a6e2e0:     	ldr	x8, [x25, #0x8]
100a6e2e4:     	ldr	x8, [x8, #0x30]
100a6e2e8:     	mov	x26, x0
100a6e2ec:     	mov	x0, x25
100a6e2f0:     	blr	x8
100a6e2f4:     	mov	x0, x26
100a6e2f8:     	cbz	x0, 0x100a6e7b0 <_impl_backend$services$director_camera_route_service$$$function__4_create$$$function__2_send_body+0x878>
100a6e2fc:     	ldr	x8, [x0]
100a6e300:     	subs	x8, x8, #0x1
100a6e304:     	str	x8, [x0]
100a6e308:     	b.ne	0x100a6e318 <_impl_backend$services$director_camera_route_service$$$function__4_create$$$function__2_send_body+0x3e0>
100a6e30c:     	ldr	x8, [x0, #0x8]
100a6e310:     	ldr	x8, [x8, #0x30]
100a6e314:     	blr	x8
100a6e318:     	ldr	x0, [x21, #0x38]
100a6e31c:     	bl	0x100a63b30 <_popFrameStack>
100a6e320:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100a6e324:     	ldr	x8, [x8, #0x388]
100a6e328:     	ldr	x9, [x8]
100a6e32c:     	add	x9, x9, #0x1
100a6e330:     	str	x9, [x8]
100a6e334:     	ldr	x8, [x23]
100a6e338:     	subs	x8, x8, #0x1
100a6e33c:     	str	x8, [x23]
100a6e340:     	b.eq	0x100a6e7e0 <_impl_backend$services$director_camera_route_service$$$function__4_create$$$function__2_send_body+0x8a8>
100a6e344:     	ldr	x8, [x22]
100a6e348:     	subs	x8, x8, #0x1
100a6e34c:     	str	x8, [x22]
100a6e350:     	b.eq	0x100a6e800 <_impl_backend$services$director_camera_route_service$$$function__4_create$$$function__2_send_body+0x8c8>
100a6e354:     	ldr	x8, [x20]
100a6e358:     	subs	x8, x8, #0x1
100a6e35c:     	str	x8, [x20]
100a6e360:     	b.eq	0x100a6e820 <_impl_backend$services$director_camera_route_service$$$function__4_create$$$function__2_send_body+0x8e8>
100a6e364:     	ldr	x8, [x19]
100a6e368:     	adrp	x0, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100a6e36c:     	ldr	x0, [x0, #0x388]
100a6e370:     	b	0x100a6e62c <_impl_backend$services$director_camera_route_service$$$function__4_create$$$function__2_send_body+0x6f4>
100a6e374:     	ldr	q0, [x21, #0x60]
100a6e378:     	str	q0, [sp, #0x20]
100a6e37c:     	ldr	x25, [x21, #0x70]
100a6e380:     	str	xzr, [x21, #0x70]
100a6e384:     	mov	w1, #0x45               ; =69
100a6e388:     	b	0x100a6e3dc <_impl_backend$services$director_camera_route_service$$$function__4_create$$$function__2_send_body+0x4a4>
100a6e38c:     	ldr	q0, [x21, #0x60]
100a6e390:     	str	q0, [sp, #0x20]
100a6e394:     	ldr	x25, [x21, #0x70]
100a6e398:     	str	xzr, [x21, #0x70]
100a6e39c:     	mov	w1, #0x46               ; =70
100a6e3a0:     	b	0x100a6e3dc <_impl_backend$services$director_camera_route_service$$$function__4_create$$$function__2_send_body+0x4a4>
100a6e3a4:     	ldr	x8, [x0, #0x8]
100a6e3a8:     	ldr	x8, [x8, #0x30]
100a6e3ac:     	blr	x8
100a6e3b0:     	adrp	x8, 0x102610000 <__MergedGlobals.103+0x340>
100a6e3b4:     	ldr	x2, [x8, #0xa78]
100a6e3b8:     	mov	x0, x21
100a6e3bc:     	mov	x1, x23
100a6e3c0:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
100a6e3c4:     	cbnz	x0, 0x100a6e0ec <_impl_backend$services$director_camera_route_service$$$function__4_create$$$function__2_send_body+0x1b4>
100a6e3c8:     	ldr	q0, [x21, #0x60]
100a6e3cc:     	str	q0, [sp, #0x20]
100a6e3d0:     	ldr	x25, [x21, #0x70]
100a6e3d4:     	str	xzr, [x21, #0x70]
100a6e3d8:     	mov	w1, #0x47               ; =71
100a6e3dc:     	stp	xzr, xzr, [x21, #0x60]
100a6e3e0:     	cbz	x25, 0x100a6e41c <_impl_backend$services$director_camera_route_service$$$function__4_create$$$function__2_send_body+0x4e4>
100a6e3e4:     	ldr	x8, [x25, #0x18]
100a6e3e8:     	cmp	x8, x24
100a6e3ec:     	b.eq	0x100a6e42c <_impl_backend$services$director_camera_route_service$$$function__4_create$$$function__2_send_body+0x4f4>
100a6e3f0:     	mov	x0, x24
100a6e3f4:     	bl	0x102443930 <_MAKE_TRACEBACK>
100a6e3f8:     	mov	x26, x0
100a6e3fc:     	str	x25, [x0, #0x10]
100a6e400:     	ldr	x8, [x25]
100a6e404:     	cbnz	x8, 0x100a6e430 <_impl_backend$services$director_camera_route_service$$$function__4_create$$$function__2_send_body+0x4f8>
100a6e408:     	ldr	x8, [x25, #0x8]
100a6e40c:     	ldr	x8, [x8, #0x30]
100a6e410:     	mov	x0, x25
100a6e414:     	blr	x8
100a6e418:     	b	0x100a6e430 <_impl_backend$services$director_camera_route_service$$$function__4_create$$$function__2_send_body+0x4f8>
100a6e41c:     	mov	x0, x24
100a6e420:     	bl	0x102443930 <_MAKE_TRACEBACK>
100a6e424:     	mov	x26, x0
100a6e428:     	b	0x100a6e430 <_impl_backend$services$director_camera_route_service$$$function__4_create$$$function__2_send_body+0x4f8>
100a6e42c:     	mov	x26, x25
100a6e430:     	stp	x20, x19, [sp, #0x10]
100a6e434:     	stp	x23, x22, [sp]
100a6e438:     	adrp	x1, 0x102599000 <dyld_stub_binder+0x102599000>
100a6e43c:     	add	x1, x1, #0xc2b
100a6e440:     	mov	x0, x24
100a6e444:     	bl	0x102408294 <_Nuitka_Frame_AttachLocals>
100a6e448:     	ldr	x0, [x27, #0x640]
100a6e44c:     	cmp	x24, x0
100a6e450:     	b.ne	0x100a6e474 <_impl_backend$services$director_camera_route_service$$$function__4_create$$$function__2_send_body+0x53c>
100a6e454:     	ldr	x8, [x0]
100a6e458:     	subs	x8, x8, #0x1
100a6e45c:     	str	x8, [x0]
100a6e460:     	b.ne	0x100a6e470 <_impl_backend$services$director_camera_route_service$$$function__4_create$$$function__2_send_body+0x538>
100a6e464:     	ldr	x8, [x0, #0x8]
100a6e468:     	ldr	x8, [x8, #0x30]
100a6e46c:     	blr	x8
100a6e470:     	str	xzr, [x27, #0x640]
100a6e474:     	ldr	x8, [x21, #0x38]
100a6e478:     	ldr	x9, [x8, #0x8]
100a6e47c:     	ldp	x24, x9, [x9, #0x28]
100a6e480:     	str	x9, [x8, #0x8]
100a6e484:     	mov	w8, #-0x1               ; =-1
100a6e488:     	str	w8, [x24, #0x40]
100a6e48c:     	ldr	x0, [x24, #0x10]
100a6e490:     	cbz	x0, 0x100a6e4a8 <_impl_backend$services$director_camera_route_service$$$function__4_create$$$function__2_send_body+0x570>
100a6e494:     	str	xzr, [x24, #0x10]
100a6e498:     	ldr	x8, [x0]
100a6e49c:     	subs	x8, x8, #0x1
100a6e4a0:     	str	x8, [x0]
100a6e4a4:     	b.eq	0x100a6e518 <_impl_backend$services$director_camera_route_service$$$function__4_create$$$function__2_send_body+0x5e0>
100a6e4a8:     	ldr	x8, [x24]
100a6e4ac:     	subs	x8, x8, #0x1
100a6e4b0:     	str	x8, [x24]
100a6e4b4:     	b.eq	0x100a6e534 <_impl_backend$services$director_camera_route_service$$$function__4_create$$$function__2_send_body+0x5fc>
100a6e4b8:     	str	xzr, [x24, #0x88]
100a6e4bc:     	ldr	x8, [x23]
100a6e4c0:     	subs	x8, x8, #0x1
100a6e4c4:     	str	x8, [x23]
100a6e4c8:     	b.eq	0x100a6e558 <_impl_backend$services$director_camera_route_service$$$function__4_create$$$function__2_send_body+0x620>
100a6e4cc:     	ldr	x8, [x22]
100a6e4d0:     	subs	x8, x8, #0x1
100a6e4d4:     	str	x8, [x22]
100a6e4d8:     	b.eq	0x100a6e578 <_impl_backend$services$director_camera_route_service$$$function__4_create$$$function__2_send_body+0x640>
100a6e4dc:     	ldr	x8, [x20]
100a6e4e0:     	subs	x8, x8, #0x1
100a6e4e4:     	str	x8, [x20]
100a6e4e8:     	b.eq	0x100a6e598 <_impl_backend$services$director_camera_route_service$$$function__4_create$$$function__2_send_body+0x660>
100a6e4ec:     	ldr	x8, [x19]
100a6e4f0:     	subs	x8, x8, #0x1
100a6e4f4:     	str	x8, [x19]
100a6e4f8:     	b.eq	0x100a6e5b8 <_impl_backend$services$director_camera_route_service$$$function__4_create$$$function__2_send_body+0x680>
100a6e4fc:     	ldp	x0, x20, [x21, #0x60]
100a6e500:     	ldr	x19, [x21, #0x70]
100a6e504:     	ldr	q0, [sp, #0x20]
100a6e508:     	str	q0, [x21, #0x60]
100a6e50c:     	str	x26, [x21, #0x70]
100a6e510:     	cbnz	x0, 0x100a6e5e0 <_impl_backend$services$director_camera_route_service$$$function__4_create$$$function__2_send_body+0x6a8>
100a6e514:     	b	0x100a6e5fc <_impl_backend$services$director_camera_route_service$$$function__4_create$$$function__2_send_body+0x6c4>
100a6e518:     	ldr	x8, [x0, #0x8]
100a6e51c:     	ldr	x8, [x8, #0x30]
100a6e520:     	blr	x8
100a6e524:     	ldr	x8, [x24]
100a6e528:     	subs	x8, x8, #0x1
100a6e52c:     	str	x8, [x24]
100a6e530:     	b.ne	0x100a6e4b8 <_impl_backend$services$director_camera_route_service$$$function__4_create$$$function__2_send_body+0x580>
100a6e534:     	ldr	x8, [x24, #0x8]
100a6e538:     	ldr	x8, [x8, #0x30]
100a6e53c:     	mov	x0, x24
100a6e540:     	blr	x8
100a6e544:     	str	xzr, [x24, #0x88]
100a6e548:     	ldr	x8, [x23]
100a6e54c:     	subs	x8, x8, #0x1
100a6e550:     	str	x8, [x23]
100a6e554:     	b.ne	0x100a6e4cc <_impl_backend$services$director_camera_route_service$$$function__4_create$$$function__2_send_body+0x594>
100a6e558:     	ldr	x8, [x23, #0x8]
100a6e55c:     	ldr	x8, [x8, #0x30]
100a6e560:     	mov	x0, x23
100a6e564:     	blr	x8
100a6e568:     	ldr	x8, [x22]
100a6e56c:     	subs	x8, x8, #0x1
100a6e570:     	str	x8, [x22]
100a6e574:     	b.ne	0x100a6e4dc <_impl_backend$services$director_camera_route_service$$$function__4_create$$$function__2_send_body+0x5a4>
100a6e578:     	ldr	x8, [x22, #0x8]
100a6e57c:     	ldr	x8, [x8, #0x30]
100a6e580:     	mov	x0, x22
100a6e584:     	blr	x8
100a6e588:     	ldr	x8, [x20]
100a6e58c:     	subs	x8, x8, #0x1
100a6e590:     	str	x8, [x20]
100a6e594:     	b.ne	0x100a6e4ec <_impl_backend$services$director_camera_route_service$$$function__4_create$$$function__2_send_body+0x5b4>
100a6e598:     	ldr	x8, [x20, #0x8]
100a6e59c:     	ldr	x8, [x8, #0x30]
100a6e5a0:     	mov	x0, x20
100a6e5a4:     	blr	x8
100a6e5a8:     	ldr	x8, [x19]
100a6e5ac:     	subs	x8, x8, #0x1
100a6e5b0:     	str	x8, [x19]
100a6e5b4:     	b.ne	0x100a6e4fc <_impl_backend$services$director_camera_route_service$$$function__4_create$$$function__2_send_body+0x5c4>
100a6e5b8:     	ldr	x8, [x19, #0x8]
100a6e5bc:     	ldr	x8, [x8, #0x30]
100a6e5c0:     	mov	x0, x19
100a6e5c4:     	blr	x8
100a6e5c8:     	ldp	x0, x20, [x21, #0x60]
100a6e5cc:     	ldr	x19, [x21, #0x70]
100a6e5d0:     	ldr	q0, [sp, #0x20]
100a6e5d4:     	str	q0, [x21, #0x60]
100a6e5d8:     	str	x26, [x21, #0x70]
100a6e5dc:     	cbz	x0, 0x100a6e5fc <_impl_backend$services$director_camera_route_service$$$function__4_create$$$function__2_send_body+0x6c4>
100a6e5e0:     	ldr	x8, [x0]
100a6e5e4:     	subs	x8, x8, #0x1
100a6e5e8:     	str	x8, [x0]
100a6e5ec:     	b.ne	0x100a6e5fc <_impl_backend$services$director_camera_route_service$$$function__4_create$$$function__2_send_body+0x6c4>
100a6e5f0:     	ldr	x8, [x0, #0x8]
100a6e5f4:     	ldr	x8, [x8, #0x30]
100a6e5f8:     	blr	x8
100a6e5fc:     	cbz	x20, 0x100a6e620 <_impl_backend$services$director_camera_route_service$$$function__4_create$$$function__2_send_body+0x6e8>
100a6e600:     	ldr	x8, [x20]
100a6e604:     	subs	x8, x8, #0x1
100a6e608:     	str	x8, [x20]
100a6e60c:     	b.ne	0x100a6e620 <_impl_backend$services$director_camera_route_service$$$function__4_create$$$function__2_send_body+0x6e8>
100a6e610:     	ldr	x8, [x20, #0x8]
100a6e614:     	ldr	x8, [x8, #0x30]
100a6e618:     	mov	x0, x20
100a6e61c:     	blr	x8
100a6e620:     	mov	x0, #0x0                ; =0
100a6e624:     	cbz	x19, 0x100a6e650 <_impl_backend$services$director_camera_route_service$$$function__4_create$$$function__2_send_body+0x718>
100a6e628:     	ldr	x8, [x19]
100a6e62c:     	subs	x8, x8, #0x1
100a6e630:     	str	x8, [x19]
100a6e634:     	b.ne	0x100a6e650 <_impl_backend$services$director_camera_route_service$$$function__4_create$$$function__2_send_body+0x718>
100a6e638:     	ldr	x8, [x19, #0x8]
100a6e63c:     	ldr	x8, [x8, #0x30]
100a6e640:     	mov	x20, x0
100a6e644:     	mov	x0, x19
100a6e648:     	blr	x8
100a6e64c:     	mov	x0, x20
100a6e650:     	ldr	x8, [sp, #0x48]
100a6e654:     	adrp	x9, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100a6e658:     	ldr	x9, [x9, #0x10]
100a6e65c:     	ldr	x9, [x9]
100a6e660:     	cmp	x9, x8
100a6e664:     	b.ne	0x100a6e834 <_impl_backend$services$director_camera_route_service$$$function__4_create$$$function__2_send_body+0x8fc>
100a6e668:     	ldp	x29, x30, [sp, #0xa0]
100a6e66c:     	ldp	x20, x19, [sp, #0x90]
100a6e670:     	ldp	x22, x21, [sp, #0x80]
100a6e674:     	ldp	x24, x23, [sp, #0x70]
100a6e678:     	ldp	x26, x25, [sp, #0x60]
100a6e67c:     	ldp	x28, x27, [sp, #0x50]
100a6e680:     	add	sp, sp, #0xb0
100a6e684:     	ret
100a6e688:     	ldr	q0, [x21, #0x60]
100a6e68c:     	str	q0, [sp, #0x20]
100a6e690:     	ldr	x25, [x21, #0x70]
100a6e694:     	stp	xzr, xzr, [x21, #0x68]
100a6e698:     	str	xzr, [x21, #0x60]
100a6e69c:     	ldr	x8, [x26]
100a6e6a0:     	subs	x8, x8, #0x1
100a6e6a4:     	str	x8, [x26]
100a6e6a8:     	b.ne	0x100a6e6bc <_impl_backend$services$director_camera_route_service$$$function__4_create$$$function__2_send_body+0x784>
100a6e6ac:     	ldr	x8, [x26, #0x8]
100a6e6b0:     	ldr	x8, [x8, #0x30]
100a6e6b4:     	mov	x0, x26
100a6e6b8:     	blr	x8
100a6e6bc:     	mov	w1, #0x47               ; =71
100a6e6c0:     	b	0x100a6e3e0 <_impl_backend$services$director_camera_route_service$$$function__4_create$$$function__2_send_body+0x4a8>
100a6e6c4:     	ldr	x8, [x27, #0x8]
100a6e6c8:     	ldr	x8, [x8, #0x30]
100a6e6cc:     	mov	x0, x27
100a6e6d0:     	blr	x8
100a6e6d4:     	cbnz	x25, 0x100a6e128 <_impl_backend$services$director_camera_route_service$$$function__4_create$$$function__2_send_body+0x1f0>
100a6e6d8:     	ldr	q0, [x21, #0x60]
100a6e6dc:     	str	q0, [sp, #0x20]
100a6e6e0:     	ldr	x25, [x21, #0x70]
100a6e6e4:     	stp	xzr, xzr, [x21, #0x68]
100a6e6e8:     	str	xzr, [x21, #0x60]
100a6e6ec:     	ldr	x8, [x26]
100a6e6f0:     	subs	x8, x8, #0x1
100a6e6f4:     	str	x8, [x26]
100a6e6f8:     	b.ne	0x100a6e70c <_impl_backend$services$director_camera_route_service$$$function__4_create$$$function__2_send_body+0x7d4>
100a6e6fc:     	ldr	x8, [x26, #0x8]
100a6e700:     	ldr	x8, [x8, #0x30]
100a6e704:     	mov	x0, x26
100a6e708:     	blr	x8
100a6e70c:     	mov	w1, #0x47               ; =71
100a6e710:     	b	0x100a6e760 <_impl_backend$services$director_camera_route_service$$$function__4_create$$$function__2_send_body+0x828>
100a6e714:     	ldr	x8, [x26, #0x8]
100a6e718:     	ldr	x8, [x8, #0x30]
100a6e71c:     	mov	x0, x26
100a6e720:     	blr	x8
100a6e724:     	ldr	x8, [x25]
100a6e728:     	subs	x8, x8, #0x1
100a6e72c:     	str	x8, [x25]
100a6e730:     	b.ne	0x100a6e168 <_impl_backend$services$director_camera_route_service$$$function__4_create$$$function__2_send_body+0x230>
100a6e734:     	ldr	x8, [x25, #0x8]
100a6e738:     	ldr	x8, [x8, #0x30]
100a6e73c:     	mov	x0, x25
100a6e740:     	blr	x8
100a6e744:     	cbnz	x27, 0x100a6e16c <_impl_backend$services$director_camera_route_service$$$function__4_create$$$function__2_send_body+0x234>
100a6e748:     	ldr	q0, [x21, #0x60]
100a6e74c:     	str	q0, [sp, #0x20]
100a6e750:     	ldr	x25, [x21, #0x70]
100a6e754:     	stp	xzr, xzr, [x21, #0x68]
100a6e758:     	mov	w1, #0x47               ; =71
100a6e75c:     	str	xzr, [x21, #0x60]
100a6e760:     	adrp	x27, 0x102610000 <__MergedGlobals.103+0x340>
100a6e764:     	b	0x100a6e3e0 <_impl_backend$services$director_camera_route_service$$$function__4_create$$$function__2_send_body+0x4a8>
100a6e768:     	ldr	q0, [x21, #0x60]
100a6e76c:     	str	q0, [sp, #0x20]
100a6e770:     	ldr	x25, [x21, #0x70]
100a6e774:     	str	xzr, [x21, #0x70]
100a6e778:     	mov	w1, #0x48               ; =72
100a6e77c:     	b	0x100a6e3dc <_impl_backend$services$director_camera_route_service$$$function__4_create$$$function__2_send_body+0x4a4>
100a6e780:     	ldr	q0, [x21, #0x60]
100a6e784:     	str	q0, [sp, #0x20]
100a6e788:     	ldr	x25, [x21, #0x70]
100a6e78c:     	str	xzr, [x21, #0x70]
100a6e790:     	mov	w1, #0x49               ; =73
100a6e794:     	b	0x100a6e3dc <_impl_backend$services$director_camera_route_service$$$function__4_create$$$function__2_send_body+0x4a4>
100a6e798:     	ldr	q0, [x21, #0x60]
100a6e79c:     	str	q0, [sp, #0x20]
100a6e7a0:     	ldr	x25, [x21, #0x70]
100a6e7a4:     	str	xzr, [x21, #0x70]
100a6e7a8:     	mov	w1, #0x4a               ; =74
100a6e7ac:     	b	0x100a6e3dc <_impl_backend$services$director_camera_route_service$$$function__4_create$$$function__2_send_body+0x4a4>
100a6e7b0:     	ldr	q0, [x21, #0x60]
100a6e7b4:     	str	q0, [sp, #0x20]
100a6e7b8:     	ldr	x25, [x21, #0x70]
100a6e7bc:     	str	xzr, [x21, #0x70]
100a6e7c0:     	mov	w1, #0x4c               ; =76
100a6e7c4:     	b	0x100a6e3dc <_impl_backend$services$director_camera_route_service$$$function__4_create$$$function__2_send_body+0x4a4>
100a6e7c8:     	ldr	q0, [x21, #0x60]
100a6e7cc:     	str	q0, [sp, #0x20]
100a6e7d0:     	ldr	x25, [x21, #0x70]
100a6e7d4:     	str	xzr, [x21, #0x70]
100a6e7d8:     	mov	w1, #0x4b               ; =75
100a6e7dc:     	b	0x100a6e3dc <_impl_backend$services$director_camera_route_service$$$function__4_create$$$function__2_send_body+0x4a4>
100a6e7e0:     	ldr	x8, [x23, #0x8]
100a6e7e4:     	ldr	x8, [x8, #0x30]
100a6e7e8:     	mov	x0, x23
100a6e7ec:     	blr	x8
100a6e7f0:     	ldr	x8, [x22]
100a6e7f4:     	subs	x8, x8, #0x1
100a6e7f8:     	str	x8, [x22]
100a6e7fc:     	b.ne	0x100a6e354 <_impl_backend$services$director_camera_route_service$$$function__4_create$$$function__2_send_body+0x41c>
100a6e800:     	ldr	x8, [x22, #0x8]
100a6e804:     	ldr	x8, [x8, #0x30]
100a6e808:     	mov	x0, x22
100a6e80c:     	blr	x8
100a6e810:     	ldr	x8, [x20]
100a6e814:     	subs	x8, x8, #0x1
100a6e818:     	str	x8, [x20]
100a6e81c:     	b.ne	0x100a6e364 <_impl_backend$services$director_camera_route_service$$$function__4_create$$$function__2_send_body+0x42c>
100a6e820:     	ldr	x8, [x20, #0x8]
100a6e824:     	ldr	x8, [x8, #0x30]
100a6e828:     	mov	x0, x20
100a6e82c:     	blr	x8
100a6e830:     	b	0x100a6e364 <_impl_backend$services$director_camera_route_service$$$function__4_create$$$function__2_send_body+0x42c>
100a6e834:     	bl	0x1025930f0 <dyld_stub_binder+0x1025930f0>

0000000100a6e838 <_impl_backend$services$director_camera_route_service$$$function__4_create$$$function__3_do_GET>:
100a6e838:     	sub	sp, sp, #0xc0
100a6e83c:     	stp	x28, x27, [sp, #0x60]
100a6e840:     	stp	x26, x25, [sp, #0x70]
100a6e844:     	stp	x24, x23, [sp, #0x80]
100a6e848:     	stp	x22, x21, [sp, #0x90]
100a6e84c:     	stp	x20, x19, [sp, #0xa0]
100a6e850:     	stp	x29, x30, [sp, #0xb0]
100a6e854:     	add	x29, sp, #0xb0
100a6e858:     	mov	x21, x1
100a6e85c:     	mov	x20, x0
100a6e860:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100a6e864:     	ldr	x8, [x8, #0x10]
100a6e868:     	ldr	x8, [x8]
100a6e86c:     	str	x8, [sp, #0x58]
100a6e870:     	ldr	x19, [x2]
100a6e874:     	stp	xzr, xzr, [sp, #0x20]
100a6e878:     	str	xzr, [sp, #0x30]
100a6e87c:     	adrp	x28, 0x102610000 <__MergedGlobals.103+0x340>
100a6e880:     	ldr	x22, [x28, #0x648]
100a6e884:     	cbz	x22, 0x100a6e8c4 <_impl_backend$services$director_camera_route_service$$$function__4_create$$$function__3_do_GET+0x8c>
100a6e888:     	ldr	x8, [x22]
100a6e88c:     	cmp	x8, #0x2
100a6e890:     	b.lt	0x100a6e8a0 <_impl_backend$services$director_camera_route_service$$$function__4_create$$$function__3_do_GET+0x68>
100a6e894:     	sub	x8, x8, #0x1
100a6e898:     	str	x8, [x22]
100a6e89c:     	b	0x100a6e8c4 <_impl_backend$services$director_camera_route_service$$$function__4_create$$$function__3_do_GET+0x8c>
100a6e8a0:     	ldr	x9, [x22, #0x10]
100a6e8a4:     	cbz	x9, 0x100a6e8ec <_impl_backend$services$director_camera_route_service$$$function__4_create$$$function__3_do_GET+0xb4>
100a6e8a8:     	subs	x8, x8, #0x1
100a6e8ac:     	str	x8, [x22]
100a6e8b0:     	b.ne	0x100a6e8c4 <_impl_backend$services$director_camera_route_service$$$function__4_create$$$function__3_do_GET+0x8c>
100a6e8b4:     	ldr	x8, [x22, #0x8]
100a6e8b8:     	ldr	x8, [x8, #0x30]
100a6e8bc:     	mov	x0, x22
100a6e8c0:     	blr	x8
100a6e8c4:     	adrp	x23, 0x102610000 <__MergedGlobals.103+0x340>
100a6e8c8:     	add	x23, x23, #0x5a0
100a6e8cc:     	ldr	x1, [x23]
100a6e8d0:     	adrp	x8, 0x1025d1000 <_global_constants+0x88>
100a6e8d4:     	ldr	x2, [x8, #0xc20]
100a6e8d8:     	mov	x0, x20
100a6e8dc:     	mov	w3, #0x18               ; =24
100a6e8e0:     	bl	0x102407d40 <_MAKE_FUNCTION_FRAME>
100a6e8e4:     	mov	x22, x0
100a6e8e8:     	str	x0, [x23, #0xa8]
100a6e8ec:     	ldr	x9, [x20, #0x38]
100a6e8f0:     	add	x10, x22, #0x58
100a6e8f4:     	ldr	x8, [x9, #0x8]
100a6e8f8:     	str	x8, [x22, #0x88]
100a6e8fc:     	str	x10, [x9, #0x8]
100a6e900:     	cbz	x8, 0x100a6e94c <_impl_backend$services$director_camera_route_service$$$function__4_create$$$function__3_do_GET+0x114>
100a6e904:     	ldrb	w9, [x8, #0x45]
100a6e908:     	cmp	w9, #0x1
100a6e90c:     	b.eq	0x100a6e92c <_impl_backend$services$director_camera_route_service$$$function__4_create$$$function__3_do_GET+0xf4>
100a6e910:     	ldr	x9, [x8, #0x38]
100a6e914:     	ldr	x10, [x8, #0x20]
100a6e918:     	ldrsw	x11, [x10, #0xa8]
100a6e91c:     	add	x10, x10, x11, lsl #1
100a6e920:     	add	x10, x10, #0xb8
100a6e924:     	cmp	x9, x10
100a6e928:     	b.lo	0x100a6e94c <_impl_backend$services$director_camera_route_service$$$function__4_create$$$function__3_do_GET+0x114>
100a6e92c:     	ldr	x9, [x22, #0x80]
100a6e930:     	cbz	x9, 0x100a6e94c <_impl_backend$services$director_camera_route_service$$$function__4_create$$$function__3_do_GET+0x114>
100a6e934:     	ldr	x8, [x8, #0x28]
100a6e938:     	str	x8, [x9, #0x10]
100a6e93c:     	cbz	x8, 0x100a6e94c <_impl_backend$services$director_camera_route_service$$$function__4_create$$$function__3_do_GET+0x114>
100a6e940:     	ldr	x9, [x8]
100a6e944:     	add	x9, x9, #0x1
100a6e948:     	str	x9, [x8]
100a6e94c:     	str	wzr, [x22, #0x40]
100a6e950:     	ldr	x8, [x22]
100a6e954:     	add	x8, x8, #0x1
100a6e958:     	str	x8, [x22]
100a6e95c:     	ldr	x8, [x21, #0xd8]
100a6e960:     	ldr	x1, [x8, #0x10]
100a6e964:     	cbz	x1, 0x100a6e9e0 <_impl_backend$services$director_camera_route_service$$$function__4_create$$$function__3_do_GET+0x1a8>
100a6e968:     	adrp	x27, 0x1025d0000 <_Nuitka_Loader_Type+0x30>
100a6e96c:     	add	x27, x27, #0xf78
100a6e970:     	ldr	x2, [x27, #0x160]
100a6e974:     	mov	x0, x20
100a6e978:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
100a6e97c:     	cbz	x0, 0x100a6eab4 <_impl_backend$services$director_camera_route_service$$$function__4_create$$$function__3_do_GET+0x27c>
100a6e980:     	mov	x24, x0
100a6e984:     	ldr	x2, [x27, #0x1d0]
100a6e988:     	mov	x0, x20
100a6e98c:     	mov	x1, x19
100a6e990:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
100a6e994:     	cbz	x0, 0x100a6ead4 <_impl_backend$services$director_camera_route_service$$$function__4_create$$$function__3_do_GET+0x29c>
100a6e998:     	mov	x25, x0
100a6e99c:     	mov	w8, #0x4f               ; =79
100a6e9a0:     	str	w8, [x22, #0x28]
100a6e9a4:     	mov	x0, x20
100a6e9a8:     	mov	x1, x24
100a6e9ac:     	mov	x2, x25
100a6e9b0:     	bl	0x10256a528 <_CALL_FUNCTION_WITH_SINGLE_ARG>
100a6e9b4:     	mov	x23, x0
100a6e9b8:     	ldr	x8, [x24]
100a6e9bc:     	subs	x8, x8, #0x1
100a6e9c0:     	str	x8, [x24]
100a6e9c4:     	b.eq	0x100a6ed78 <_impl_backend$services$director_camera_route_service$$$function__4_create$$$function__3_do_GET+0x540>
100a6e9c8:     	ldr	x8, [x25]
100a6e9cc:     	subs	x8, x8, #0x1
100a6e9d0:     	str	x8, [x25]
100a6e9d4:     	b.eq	0x100a6ed98 <_impl_backend$services$director_camera_route_service$$$function__4_create$$$function__3_do_GET+0x560>
100a6e9d8:     	cbnz	x23, 0x100a6edac <_impl_backend$services$director_camera_route_service$$$function__4_create$$$function__3_do_GET+0x574>
100a6e9dc:     	b	0x100a6eab8 <_impl_backend$services$director_camera_route_service$$$function__4_create$$$function__3_do_GET+0x280>
100a6e9e0:     	adrp	x8, 0x102610000 <__MergedGlobals.103+0x340>
100a6e9e4:     	ldr	x2, [x8, #0xac0]
100a6e9e8:     	add	x1, sp, #0x20
100a6e9ec:     	mov	x0, x20
100a6e9f0:     	bl	0x10240f380 <_FORMAT_UNBOUND_CLOSURE_ERROR>
100a6e9f4:     	ldr	x8, [sp, #0x20]
100a6e9f8:     	adrp	x26, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100a6e9fc:     	ldr	x26, [x26, #0x388]
100a6ea00:     	cmp	x8, x26
100a6ea04:     	b.eq	0x100a6ea24 <_impl_backend$services$director_camera_route_service$$$function__4_create$$$function__3_do_GET+0x1ec>
100a6ea08:     	cbz	x8, 0x100a6ea24 <_impl_backend$services$director_camera_route_service$$$function__4_create$$$function__3_do_GET+0x1ec>
100a6ea0c:     	add	x8, sp, #0x20
100a6ea10:     	add	x1, sp, #0x20
100a6ea14:     	orr	x2, x8, #0x8
100a6ea18:     	add	x3, x8, #0x10
100a6ea1c:     	mov	x0, x20
100a6ea20:     	bl	0x10240f500 <_Nuitka_Err_NormalizeException>
100a6ea24:     	mov	x23, #0x0               ; =0
100a6ea28:     	ldr	x24, [sp, #0x28]
100a6ea2c:     	ldr	x25, [x20, #0x140]
100a6ea30:     	mov	w1, #0x4f               ; =79
100a6ea34:     	cmp	x25, x24
100a6ea38:     	b.eq	0x100a6eb14 <_impl_backend$services$director_camera_route_service$$$function__4_create$$$function__3_do_GET+0x2dc>
100a6ea3c:     	cbz	x25, 0x100a6eb14 <_impl_backend$services$director_camera_route_service$$$function__4_create$$$function__3_do_GET+0x2dc>
100a6ea40:     	cmp	x25, x26
100a6ea44:     	b.eq	0x100a6eb14 <_impl_backend$services$director_camera_route_service$$$function__4_create$$$function__3_do_GET+0x2dc>
100a6ea48:     	mov	x0, x25
100a6ea4c:     	mov	x8, x0
100a6ea50:     	ldr	x0, [x0, #0x30]
100a6ea54:     	cbz	x0, 0x100a6ea80 <_impl_backend$services$director_camera_route_service$$$function__4_create$$$function__3_do_GET+0x248>
100a6ea58:     	cmp	x0, x24
100a6ea5c:     	b.ne	0x100a6ea4c <_impl_backend$services$director_camera_route_service$$$function__4_create$$$function__3_do_GET+0x214>
100a6ea60:     	str	xzr, [x8, #0x30]
100a6ea64:     	ldr	x8, [x0]
100a6ea68:     	subs	x8, x8, #0x1
100a6ea6c:     	str	x8, [x0]
100a6ea70:     	b.ne	0x100a6ea80 <_impl_backend$services$director_camera_route_service$$$function__4_create$$$function__3_do_GET+0x248>
100a6ea74:     	ldr	x8, [x0, #0x8]
100a6ea78:     	ldr	x8, [x8, #0x30]
100a6ea7c:     	blr	x8
100a6ea80:     	ldr	x8, [x25]
100a6ea84:     	add	x8, x8, #0x1
100a6ea88:     	str	x8, [x25]
100a6ea8c:     	ldr	x0, [x24, #0x30]
100a6ea90:     	str	x25, [x24, #0x30]
100a6ea94:     	cbz	x0, 0x100a6eb0c <_impl_backend$services$director_camera_route_service$$$function__4_create$$$function__3_do_GET+0x2d4>
100a6ea98:     	ldr	x8, [x0]
100a6ea9c:     	subs	x8, x8, #0x1
100a6eaa0:     	str	x8, [x0]
100a6eaa4:     	b.ne	0x100a6eb0c <_impl_backend$services$director_camera_route_service$$$function__4_create$$$function__3_do_GET+0x2d4>
100a6eaa8:     	ldr	x8, [x0, #0x8]
100a6eaac:     	ldr	x8, [x8, #0x30]
100a6eab0:     	b	0x100a6eb08 <_impl_backend$services$director_camera_route_service$$$function__4_create$$$function__3_do_GET+0x2d0>
100a6eab4:     	mov	x23, #0x0               ; =0
100a6eab8:     	ldr	q0, [x20, #0x60]
100a6eabc:     	str	q0, [sp, #0x20]
100a6eac0:     	ldr	x8, [x20, #0x70]
100a6eac4:     	str	x8, [sp, #0x30]
100a6eac8:     	stp	xzr, xzr, [x20, #0x68]
100a6eacc:     	str	xzr, [x20, #0x60]
100a6ead0:     	b	0x100a6eb10 <_impl_backend$services$director_camera_route_service$$$function__4_create$$$function__3_do_GET+0x2d8>
100a6ead4:     	ldr	q0, [x20, #0x60]
100a6ead8:     	str	q0, [sp, #0x20]
100a6eadc:     	ldr	x8, [x20, #0x70]
100a6eae0:     	str	x8, [sp, #0x30]
100a6eae4:     	stp	xzr, xzr, [x20, #0x68]
100a6eae8:     	str	xzr, [x20, #0x60]
100a6eaec:     	ldr	x8, [x24]
100a6eaf0:     	subs	x8, x8, #0x1
100a6eaf4:     	str	x8, [x24]
100a6eaf8:     	b.ne	0x100a6eb0c <_impl_backend$services$director_camera_route_service$$$function__4_create$$$function__3_do_GET+0x2d4>
100a6eafc:     	ldr	x8, [x24, #0x8]
100a6eb00:     	ldr	x8, [x8, #0x30]
100a6eb04:     	mov	x0, x24
100a6eb08:     	blr	x8
100a6eb0c:     	mov	x23, #0x0               ; =0
100a6eb10:     	mov	w1, #0x4f               ; =79
100a6eb14:     	ldr	x24, [sp, #0x30]
100a6eb18:     	cbz	x24, 0x100a6eb4c <_impl_backend$services$director_camera_route_service$$$function__4_create$$$function__3_do_GET+0x314>
100a6eb1c:     	ldr	x8, [x24, #0x18]
100a6eb20:     	cmp	x8, x22
100a6eb24:     	b.eq	0x100a6eb88 <_impl_backend$services$director_camera_route_service$$$function__4_create$$$function__3_do_GET+0x350>
100a6eb28:     	mov	x0, x22
100a6eb2c:     	bl	0x102443930 <_MAKE_TRACEBACK>
100a6eb30:     	str	x24, [x0, #0x10]
100a6eb34:     	ldr	x8, [x24]
100a6eb38:     	add	x8, x8, #0x1
100a6eb3c:     	str	x8, [x24]
100a6eb40:     	ldr	x8, [sp, #0x30]
100a6eb44:     	cbnz	x8, 0x100a6eb5c <_impl_backend$services$director_camera_route_service$$$function__4_create$$$function__3_do_GET+0x324>
100a6eb48:     	b	0x100a6eb84 <_impl_backend$services$director_camera_route_service$$$function__4_create$$$function__3_do_GET+0x34c>
100a6eb4c:     	mov	x0, x22
100a6eb50:     	bl	0x102443930 <_MAKE_TRACEBACK>
100a6eb54:     	ldr	x8, [sp, #0x30]
100a6eb58:     	cbz	x8, 0x100a6eb84 <_impl_backend$services$director_camera_route_service$$$function__4_create$$$function__3_do_GET+0x34c>
100a6eb5c:     	ldr	x9, [x8]
100a6eb60:     	subs	x9, x9, #0x1
100a6eb64:     	str	x9, [x8]
100a6eb68:     	b.ne	0x100a6eb84 <_impl_backend$services$director_camera_route_service$$$function__4_create$$$function__3_do_GET+0x34c>
100a6eb6c:     	ldr	x9, [x8, #0x8]
100a6eb70:     	ldr	x9, [x9, #0x30]
100a6eb74:     	mov	x24, x0
100a6eb78:     	mov	x0, x8
100a6eb7c:     	blr	x9
100a6eb80:     	mov	x0, x24
100a6eb84:     	str	x0, [sp, #0x30]
100a6eb88:     	ldr	x8, [x21, #0xd8]
100a6eb8c:     	stp	x23, x8, [sp, #0x8]
100a6eb90:     	str	x19, [sp]
100a6eb94:     	adrp	x1, 0x102599000 <dyld_stub_binder+0x102599000>
100a6eb98:     	add	x1, x1, #0xd0c
100a6eb9c:     	mov	x0, x22
100a6eba0:     	bl	0x102408294 <_Nuitka_Frame_AttachLocals>
100a6eba4:     	ldr	x0, [x28, #0x648]
100a6eba8:     	cmp	x22, x0
100a6ebac:     	b.ne	0x100a6ebd0 <_impl_backend$services$director_camera_route_service$$$function__4_create$$$function__3_do_GET+0x398>
100a6ebb0:     	ldr	x8, [x0]
100a6ebb4:     	subs	x8, x8, #0x1
100a6ebb8:     	str	x8, [x0]
100a6ebbc:     	b.ne	0x100a6ebcc <_impl_backend$services$director_camera_route_service$$$function__4_create$$$function__3_do_GET+0x394>
100a6ebc0:     	ldr	x8, [x0, #0x8]
100a6ebc4:     	ldr	x8, [x8, #0x30]
100a6ebc8:     	blr	x8
100a6ebcc:     	str	xzr, [x28, #0x648]
100a6ebd0:     	ldr	x8, [x20, #0x38]
100a6ebd4:     	ldr	x9, [x8, #0x8]
100a6ebd8:     	ldp	x21, x9, [x9, #0x28]
100a6ebdc:     	str	x9, [x8, #0x8]
100a6ebe0:     	mov	w8, #-0x1               ; =-1
100a6ebe4:     	str	w8, [x21, #0x40]
100a6ebe8:     	ldr	x0, [x21, #0x10]
100a6ebec:     	cbz	x0, 0x100a6ec04 <_impl_backend$services$director_camera_route_service$$$function__4_create$$$function__3_do_GET+0x3cc>
100a6ebf0:     	str	xzr, [x21, #0x10]
100a6ebf4:     	ldr	x8, [x0]
100a6ebf8:     	subs	x8, x8, #0x1
100a6ebfc:     	str	x8, [x0]
100a6ec00:     	b.eq	0x100a6ed58 <_impl_backend$services$director_camera_route_service$$$function__4_create$$$function__3_do_GET+0x520>
100a6ec04:     	ldr	x8, [x21]
100a6ec08:     	subs	x8, x8, #0x1
100a6ec0c:     	str	x8, [x21]
100a6ec10:     	b.ne	0x100a6ec24 <_impl_backend$services$director_camera_route_service$$$function__4_create$$$function__3_do_GET+0x3ec>
100a6ec14:     	ldr	x8, [x21, #0x8]
100a6ec18:     	ldr	x8, [x8, #0x30]
100a6ec1c:     	mov	x0, x21
100a6ec20:     	blr	x8
100a6ec24:     	str	xzr, [x21, #0x88]
100a6ec28:     	ldr	q0, [sp, #0x20]
100a6ec2c:     	str	q0, [sp, #0x40]
100a6ec30:     	ldr	x8, [sp, #0x30]
100a6ec34:     	str	x8, [sp, #0x50]
100a6ec38:     	stp	xzr, xzr, [sp, #0x20]
100a6ec3c:     	str	xzr, [sp, #0x30]
100a6ec40:     	cbz	x23, 0x100a6ec64 <_impl_backend$services$director_camera_route_service$$$function__4_create$$$function__3_do_GET+0x42c>
100a6ec44:     	ldr	x8, [x23]
100a6ec48:     	subs	x8, x8, #0x1
100a6ec4c:     	str	x8, [x23]
100a6ec50:     	b.ne	0x100a6ec64 <_impl_backend$services$director_camera_route_service$$$function__4_create$$$function__3_do_GET+0x42c>
100a6ec54:     	ldr	x8, [x23, #0x8]
100a6ec58:     	ldr	x8, [x8, #0x30]
100a6ec5c:     	mov	x0, x23
100a6ec60:     	blr	x8
100a6ec64:     	ldr	q0, [sp, #0x40]
100a6ec68:     	str	q0, [sp, #0x20]
100a6ec6c:     	ldr	x8, [sp, #0x50]
100a6ec70:     	str	x8, [sp, #0x30]
100a6ec74:     	ldr	x8, [x19]
100a6ec78:     	subs	x8, x8, #0x1
100a6ec7c:     	str	x8, [x19]
100a6ec80:     	b.ne	0x100a6ec94 <_impl_backend$services$director_camera_route_service$$$function__4_create$$$function__3_do_GET+0x45c>
100a6ec84:     	ldr	x8, [x19, #0x8]
100a6ec88:     	ldr	x8, [x8, #0x30]
100a6ec8c:     	mov	x0, x19
100a6ec90:     	blr	x8
100a6ec94:     	ldr	x8, [sp, #0x30]
100a6ec98:     	ldp	x0, x21, [x20, #0x60]
100a6ec9c:     	ldr	x19, [x20, #0x70]
100a6eca0:     	ldr	q0, [sp, #0x20]
100a6eca4:     	str	q0, [x20, #0x60]
100a6eca8:     	str	x8, [x20, #0x70]
100a6ecac:     	cbz	x0, 0x100a6eccc <_impl_backend$services$director_camera_route_service$$$function__4_create$$$function__3_do_GET+0x494>
100a6ecb0:     	ldr	x8, [x0]
100a6ecb4:     	subs	x8, x8, #0x1
100a6ecb8:     	str	x8, [x0]
100a6ecbc:     	b.ne	0x100a6eccc <_impl_backend$services$director_camera_route_service$$$function__4_create$$$function__3_do_GET+0x494>
100a6ecc0:     	ldr	x8, [x0, #0x8]
100a6ecc4:     	ldr	x8, [x8, #0x30]
100a6ecc8:     	blr	x8
100a6eccc:     	cbz	x21, 0x100a6ecf0 <_impl_backend$services$director_camera_route_service$$$function__4_create$$$function__3_do_GET+0x4b8>
100a6ecd0:     	ldr	x8, [x21]
100a6ecd4:     	subs	x8, x8, #0x1
100a6ecd8:     	str	x8, [x21]
100a6ecdc:     	b.ne	0x100a6ecf0 <_impl_backend$services$director_camera_route_service$$$function__4_create$$$function__3_do_GET+0x4b8>
100a6ece0:     	ldr	x8, [x21, #0x8]
100a6ece4:     	ldr	x8, [x8, #0x30]
100a6ece8:     	mov	x0, x21
100a6ecec:     	blr	x8
100a6ecf0:     	mov	x0, #0x0                ; =0
100a6ecf4:     	cbz	x19, 0x100a6ed20 <_impl_backend$services$director_camera_route_service$$$function__4_create$$$function__3_do_GET+0x4e8>
100a6ecf8:     	ldr	x8, [x19]
100a6ecfc:     	subs	x8, x8, #0x1
100a6ed00:     	str	x8, [x19]
100a6ed04:     	b.ne	0x100a6ed20 <_impl_backend$services$director_camera_route_service$$$function__4_create$$$function__3_do_GET+0x4e8>
100a6ed08:     	ldr	x8, [x19, #0x8]
100a6ed0c:     	ldr	x8, [x8, #0x30]
100a6ed10:     	mov	x20, x0
100a6ed14:     	mov	x0, x19
100a6ed18:     	blr	x8
100a6ed1c:     	mov	x0, x20
100a6ed20:     	ldr	x8, [sp, #0x58]
100a6ed24:     	adrp	x9, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100a6ed28:     	ldr	x9, [x9, #0x10]
100a6ed2c:     	ldr	x9, [x9]
100a6ed30:     	cmp	x9, x8
100a6ed34:     	b.ne	0x100a6f224 <_impl_backend$services$director_camera_route_service$$$function__4_create$$$function__3_do_GET+0x9ec>
100a6ed38:     	ldp	x29, x30, [sp, #0xb0]
100a6ed3c:     	ldp	x20, x19, [sp, #0xa0]
100a6ed40:     	ldp	x22, x21, [sp, #0x90]
100a6ed44:     	ldp	x24, x23, [sp, #0x80]
100a6ed48:     	ldp	x26, x25, [sp, #0x70]
100a6ed4c:     	ldp	x28, x27, [sp, #0x60]
100a6ed50:     	add	sp, sp, #0xc0
100a6ed54:     	ret
100a6ed58:     	ldr	x8, [x0, #0x8]
100a6ed5c:     	ldr	x8, [x8, #0x30]
100a6ed60:     	blr	x8
100a6ed64:     	ldr	x8, [x21]
100a6ed68:     	subs	x8, x8, #0x1
100a6ed6c:     	str	x8, [x21]
100a6ed70:     	b.ne	0x100a6ec24 <_impl_backend$services$director_camera_route_service$$$function__4_create$$$function__3_do_GET+0x3ec>
100a6ed74:     	b	0x100a6ec14 <_impl_backend$services$director_camera_route_service$$$function__4_create$$$function__3_do_GET+0x3dc>
100a6ed78:     	ldr	x8, [x24, #0x8]
100a6ed7c:     	ldr	x8, [x8, #0x30]
100a6ed80:     	mov	x0, x24
100a6ed84:     	blr	x8
100a6ed88:     	ldr	x8, [x25]
100a6ed8c:     	subs	x8, x8, #0x1
100a6ed90:     	str	x8, [x25]
100a6ed94:     	b.ne	0x100a6e9d8 <_impl_backend$services$director_camera_route_service$$$function__4_create$$$function__3_do_GET+0x1a0>
100a6ed98:     	ldr	x8, [x25, #0x8]
100a6ed9c:     	ldr	x8, [x8, #0x30]
100a6eda0:     	mov	x0, x25
100a6eda4:     	blr	x8
100a6eda8:     	cbz	x23, 0x100a6eab8 <_impl_backend$services$director_camera_route_service$$$function__4_create$$$function__3_do_GET+0x280>
100a6edac:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100a6edb0:     	ldr	x8, [x8, #0x3a0]
100a6edb4:     	cmp	x23, x8
100a6edb8:     	b.eq	0x100a6ee3c <_impl_backend$services$director_camera_route_service$$$function__4_create$$$function__3_do_GET+0x604>
100a6edbc:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100a6edc0:     	ldr	x8, [x8, #0x380]
100a6edc4:     	adrp	x24, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100a6edc8:     	ldr	x24, [x24, #0x388]
100a6edcc:     	cmp	x23, x8
100a6edd0:     	b.eq	0x100a6f02c <_impl_backend$services$director_camera_route_service$$$function__4_create$$$function__3_do_GET+0x7f4>
100a6edd4:     	cmp	x23, x24
100a6edd8:     	b.eq	0x100a6f02c <_impl_backend$services$director_camera_route_service$$$function__4_create$$$function__3_do_GET+0x7f4>
100a6eddc:     	ldr	x8, [x23, #0x8]
100a6ede0:     	ldr	x9, [x8, #0x60]
100a6ede4:     	cbz	x9, 0x100a6ee00 <_impl_backend$services$director_camera_route_service$$$function__4_create$$$function__3_do_GET+0x5c8>
100a6ede8:     	ldr	x9, [x9, #0x48]
100a6edec:     	cbz	x9, 0x100a6ee00 <_impl_backend$services$director_camera_route_service$$$function__4_create$$$function__3_do_GET+0x5c8>
100a6edf0:     	mov	x0, x23
100a6edf4:     	blr	x9
100a6edf8:     	sxtw	x0, w0
100a6edfc:     	b	0x100a6ee34 <_impl_backend$services$director_camera_route_service$$$function__4_create$$$function__3_do_GET+0x5fc>
100a6ee00:     	ldr	x9, [x8, #0x70]
100a6ee04:     	cbz	x9, 0x100a6ee1c <_impl_backend$services$director_camera_route_service$$$function__4_create$$$function__3_do_GET+0x5e4>
100a6ee08:     	ldr	x9, [x9]
100a6ee0c:     	cbz	x9, 0x100a6ee1c <_impl_backend$services$director_camera_route_service$$$function__4_create$$$function__3_do_GET+0x5e4>
100a6ee10:     	mov	x0, x23
100a6ee14:     	blr	x9
100a6ee18:     	b	0x100a6ee34 <_impl_backend$services$director_camera_route_service$$$function__4_create$$$function__3_do_GET+0x5fc>
100a6ee1c:     	ldr	x8, [x8, #0x68]
100a6ee20:     	cbz	x8, 0x100a6ee3c <_impl_backend$services$director_camera_route_service$$$function__4_create$$$function__3_do_GET+0x604>
100a6ee24:     	ldr	x8, [x8]
100a6ee28:     	cbz	x8, 0x100a6ee3c <_impl_backend$services$director_camera_route_service$$$function__4_create$$$function__3_do_GET+0x604>
100a6ee2c:     	mov	x0, x23
100a6ee30:     	blr	x8
100a6ee34:     	cmp	x0, #0x0
100a6ee38:     	b.le	0x100a6f008 <_impl_backend$services$director_camera_route_service$$$function__4_create$$$function__3_do_GET+0x7d0>
100a6ee3c:     	adrp	x8, 0x102610000 <__MergedGlobals.103+0x340>
100a6ee40:     	ldr	x2, [x8, #0x8d8]
100a6ee44:     	mov	x0, x20
100a6ee48:     	mov	x1, x19
100a6ee4c:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
100a6ee50:     	cbz	x0, 0x100a6f204 <_impl_backend$services$director_camera_route_service$$$function__4_create$$$function__3_do_GET+0x9cc>
100a6ee54:     	mov	x24, x0
100a6ee58:     	adrp	x8, 0x102610000 <__MergedGlobals.103+0x340>
100a6ee5c:     	ldr	x25, [x8, #0xad0]
100a6ee60:     	ldr	x2, [x27, #0x10]
100a6ee64:     	mov	x0, x20
100a6ee68:     	mov	x1, x23
100a6ee6c:     	mov	x3, #0x0                ; =0
100a6ee70:     	bl	0x100a6cc14 <_LOOKUP_SUBSCRIPT_CONST>
100a6ee74:     	cbz	x0, 0x100a6efd8 <_impl_backend$services$director_camera_route_service$$$function__4_create$$$function__3_do_GET+0x7a0>
100a6ee78:     	mov	x26, x0
100a6ee7c:     	str	x25, [sp, #0x18]
100a6ee80:     	mov	w8, #0x52               ; =82
100a6ee84:     	str	w8, [x22, #0x28]
100a6ee88:     	adrp	x8, 0x102610000 <__MergedGlobals.103+0x340>
100a6ee8c:     	ldr	x2, [x8, #0xad8]
100a6ee90:     	mov	x0, x20
100a6ee94:     	mov	x1, x26
100a6ee98:     	bl	0x1025753f4 <_CALL_METHOD_NO_ARGS>
100a6ee9c:     	mov	x25, x0
100a6eea0:     	ldr	x8, [x26]
100a6eea4:     	subs	x8, x8, #0x1
100a6eea8:     	str	x8, [x26]
100a6eeac:     	b.ne	0x100a6eec0 <_impl_backend$services$director_camera_route_service$$$function__4_create$$$function__3_do_GET+0x688>
100a6eeb0:     	ldr	x8, [x26, #0x8]
100a6eeb4:     	ldr	x8, [x8, #0x30]
100a6eeb8:     	mov	x0, x26
100a6eebc:     	blr	x8
100a6eec0:     	cbz	x25, 0x100a6efd8 <_impl_backend$services$director_camera_route_service$$$function__4_create$$$function__3_do_GET+0x7a0>
100a6eec4:     	ldr	x2, [x27, #0x18]
100a6eec8:     	mov	x0, x20
100a6eecc:     	mov	x1, x23
100a6eed0:     	mov	w3, #0x1                ; =1
100a6eed4:     	bl	0x100a6cc14 <_LOOKUP_SUBSCRIPT_CONST>
100a6eed8:     	cbz	x0, 0x100a6f158 <_impl_backend$services$director_camera_route_service$$$function__4_create$$$function__3_do_GET+0x920>
100a6eedc:     	mov	x26, x0
100a6eee0:     	mov	w8, #0x52               ; =82
100a6eee4:     	str	w8, [x22, #0x28]
100a6eee8:     	ldr	x8, [sp, #0x18]
100a6eeec:     	stp	x8, x25, [sp, #0x40]
100a6eef0:     	str	x0, [sp, #0x50]
100a6eef4:     	add	x2, sp, #0x40
100a6eef8:     	mov	x0, x20
100a6eefc:     	mov	x1, x24
100a6ef00:     	bl	0x10256b2c0 <_CALL_FUNCTION_WITH_ARGS3>
100a6ef04:     	mov	x27, x0
100a6ef08:     	ldr	x8, [x24]
100a6ef0c:     	subs	x8, x8, #0x1
100a6ef10:     	str	x8, [x24]
100a6ef14:     	b.eq	0x100a6f1b0 <_impl_backend$services$director_camera_route_service$$$function__4_create$$$function__3_do_GET+0x978>
100a6ef18:     	ldr	x8, [x25]
100a6ef1c:     	subs	x8, x8, #0x1
100a6ef20:     	str	x8, [x25]
100a6ef24:     	b.eq	0x100a6f1d0 <_impl_backend$services$director_camera_route_service$$$function__4_create$$$function__3_do_GET+0x998>
100a6ef28:     	ldr	x8, [x26]
100a6ef2c:     	subs	x8, x8, #0x1
100a6ef30:     	str	x8, [x26]
100a6ef34:     	b.eq	0x100a6f1f0 <_impl_backend$services$director_camera_route_service$$$function__4_create$$$function__3_do_GET+0x9b8>
100a6ef38:     	cbz	x27, 0x100a6f204 <_impl_backend$services$director_camera_route_service$$$function__4_create$$$function__3_do_GET+0x9cc>
100a6ef3c:     	ldr	x8, [x27]
100a6ef40:     	subs	x8, x8, #0x1
100a6ef44:     	str	x8, [x27]
100a6ef48:     	b.ne	0x100a6ef5c <_impl_backend$services$director_camera_route_service$$$function__4_create$$$function__3_do_GET+0x724>
100a6ef4c:     	ldr	x8, [x27, #0x8]
100a6ef50:     	ldr	x8, [x8, #0x30]
100a6ef54:     	mov	x0, x27
100a6ef58:     	blr	x8
100a6ef5c:     	ldr	x8, [x20, #0x38]
100a6ef60:     	ldr	x9, [x8, #0x8]
100a6ef64:     	ldp	x20, x9, [x9, #0x28]
100a6ef68:     	str	x9, [x8, #0x8]
100a6ef6c:     	mov	w8, #-0x1               ; =-1
100a6ef70:     	str	w8, [x20, #0x40]
100a6ef74:     	ldr	x0, [x20, #0x10]
100a6ef78:     	cbz	x0, 0x100a6ef9c <_impl_backend$services$director_camera_route_service$$$function__4_create$$$function__3_do_GET+0x764>
100a6ef7c:     	str	xzr, [x20, #0x10]
100a6ef80:     	ldr	x8, [x0]
100a6ef84:     	subs	x8, x8, #0x1
100a6ef88:     	str	x8, [x0]
100a6ef8c:     	b.ne	0x100a6ef9c <_impl_backend$services$director_camera_route_service$$$function__4_create$$$function__3_do_GET+0x764>
100a6ef90:     	ldr	x8, [x0, #0x8]
100a6ef94:     	ldr	x8, [x8, #0x30]
100a6ef98:     	blr	x8
100a6ef9c:     	ldr	x8, [x20]
100a6efa0:     	subs	x8, x8, #0x1
100a6efa4:     	str	x8, [x20]
100a6efa8:     	b.ne	0x100a6efbc <_impl_backend$services$director_camera_route_service$$$function__4_create$$$function__3_do_GET+0x784>
100a6efac:     	ldr	x8, [x20, #0x8]
100a6efb0:     	ldr	x8, [x8, #0x30]
100a6efb4:     	mov	x0, x20
100a6efb8:     	blr	x8
100a6efbc:     	str	xzr, [x20, #0x88]
100a6efc0:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100a6efc4:     	ldr	x8, [x8, #0x388]
100a6efc8:     	ldr	x9, [x8]
100a6efcc:     	add	x9, x9, #0x1
100a6efd0:     	str	x9, [x8]
100a6efd4:     	b	0x100a6f0e4 <_impl_backend$services$director_camera_route_service$$$function__4_create$$$function__3_do_GET+0x8ac>
100a6efd8:     	ldr	q0, [x20, #0x60]
100a6efdc:     	str	q0, [sp, #0x20]
100a6efe0:     	ldr	x8, [x20, #0x70]
100a6efe4:     	str	x8, [sp, #0x30]
100a6efe8:     	stp	xzr, xzr, [x20, #0x68]
100a6efec:     	str	xzr, [x20, #0x60]
100a6eff0:     	ldr	x8, [x24]
100a6eff4:     	subs	x8, x8, #0x1
100a6eff8:     	str	x8, [x24]
100a6effc:     	b.eq	0x100a6f140 <_impl_backend$services$director_camera_route_service$$$function__4_create$$$function__3_do_GET+0x908>
100a6f000:     	mov	w1, #0x52               ; =82
100a6f004:     	b	0x100a6eb14 <_impl_backend$services$director_camera_route_service$$$function__4_create$$$function__3_do_GET+0x2dc>
100a6f008:     	cbz	x0, 0x100a6f02c <_impl_backend$services$director_camera_route_service$$$function__4_create$$$function__3_do_GET+0x7f4>
100a6f00c:     	ldr	q0, [x20, #0x60]
100a6f010:     	str	q0, [sp, #0x20]
100a6f014:     	ldr	x8, [x20, #0x70]
100a6f018:     	str	x8, [sp, #0x30]
100a6f01c:     	stp	xzr, xzr, [x20, #0x68]
100a6f020:     	str	xzr, [x20, #0x60]
100a6f024:     	mov	w1, #0x50               ; =80
100a6f028:     	b	0x100a6eb14 <_impl_backend$services$director_camera_route_service$$$function__4_create$$$function__3_do_GET+0x2dc>
100a6f02c:     	mov	w8, #0x51               ; =81
100a6f030:     	str	w8, [x22, #0x28]
100a6f034:     	adrp	x8, 0x102610000 <__MergedGlobals.103+0x340>
100a6f038:     	add	x8, x8, #0x8d8
100a6f03c:     	ldr	x2, [x8]
100a6f040:     	ldr	x8, [x8, #0x1f0]
100a6f044:     	add	x3, x8, #0x18
100a6f048:     	mov	x0, x20
100a6f04c:     	mov	x1, x19
100a6f050:     	bl	0x102575604 <_CALL_METHOD_WITH_ARGS2>
100a6f054:     	cbz	x0, 0x100a6f120 <_impl_backend$services$director_camera_route_service$$$function__4_create$$$function__3_do_GET+0x8e8>
100a6f058:     	ldr	x8, [x0]
100a6f05c:     	subs	x8, x8, #0x1
100a6f060:     	str	x8, [x0]
100a6f064:     	b.ne	0x100a6f074 <_impl_backend$services$director_camera_route_service$$$function__4_create$$$function__3_do_GET+0x83c>
100a6f068:     	ldr	x8, [x0, #0x8]
100a6f06c:     	ldr	x8, [x8, #0x30]
100a6f070:     	blr	x8
100a6f074:     	ldr	x8, [x24]
100a6f078:     	add	x8, x8, #0x1
100a6f07c:     	str	x8, [x24]
100a6f080:     	ldr	x8, [x20, #0x38]
100a6f084:     	ldr	x9, [x8, #0x8]
100a6f088:     	ldp	x20, x9, [x9, #0x28]
100a6f08c:     	str	x9, [x8, #0x8]
100a6f090:     	mov	w8, #-0x1               ; =-1
100a6f094:     	str	w8, [x20, #0x40]
100a6f098:     	ldr	x0, [x20, #0x10]
100a6f09c:     	cbz	x0, 0x100a6f0c0 <_impl_backend$services$director_camera_route_service$$$function__4_create$$$function__3_do_GET+0x888>
100a6f0a0:     	str	xzr, [x20, #0x10]
100a6f0a4:     	ldr	x8, [x0]
100a6f0a8:     	subs	x8, x8, #0x1
100a6f0ac:     	str	x8, [x0]
100a6f0b0:     	b.ne	0x100a6f0c0 <_impl_backend$services$director_camera_route_service$$$function__4_create$$$function__3_do_GET+0x888>
100a6f0b4:     	ldr	x8, [x0, #0x8]
100a6f0b8:     	ldr	x8, [x8, #0x30]
100a6f0bc:     	blr	x8
100a6f0c0:     	ldr	x8, [x20]
100a6f0c4:     	subs	x8, x8, #0x1
100a6f0c8:     	str	x8, [x20]
100a6f0cc:     	b.ne	0x100a6f0e0 <_impl_backend$services$director_camera_route_service$$$function__4_create$$$function__3_do_GET+0x8a8>
100a6f0d0:     	ldr	x8, [x20, #0x8]
100a6f0d4:     	ldr	x8, [x8, #0x30]
100a6f0d8:     	mov	x0, x20
100a6f0dc:     	blr	x8
100a6f0e0:     	str	xzr, [x20, #0x88]
100a6f0e4:     	ldr	x8, [x23]
100a6f0e8:     	subs	x8, x8, #0x1
100a6f0ec:     	str	x8, [x23]
100a6f0f0:     	b.ne	0x100a6f104 <_impl_backend$services$director_camera_route_service$$$function__4_create$$$function__3_do_GET+0x8cc>
100a6f0f4:     	ldr	x8, [x23, #0x8]
100a6f0f8:     	ldr	x8, [x8, #0x30]
100a6f0fc:     	mov	x0, x23
100a6f100:     	blr	x8
100a6f104:     	ldr	x8, [x19]
100a6f108:     	adrp	x0, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100a6f10c:     	ldr	x0, [x0, #0x388]
100a6f110:     	subs	x8, x8, #0x1
100a6f114:     	str	x8, [x19]
100a6f118:     	b.ne	0x100a6ed20 <_impl_backend$services$director_camera_route_service$$$function__4_create$$$function__3_do_GET+0x4e8>
100a6f11c:     	b	0x100a6ed08 <_impl_backend$services$director_camera_route_service$$$function__4_create$$$function__3_do_GET+0x4d0>
100a6f120:     	ldr	q0, [x20, #0x60]
100a6f124:     	str	q0, [sp, #0x20]
100a6f128:     	ldr	x8, [x20, #0x70]
100a6f12c:     	str	x8, [sp, #0x30]
100a6f130:     	stp	xzr, xzr, [x20, #0x68]
100a6f134:     	str	xzr, [x20, #0x60]
100a6f138:     	mov	w1, #0x51               ; =81
100a6f13c:     	b	0x100a6eb14 <_impl_backend$services$director_camera_route_service$$$function__4_create$$$function__3_do_GET+0x2dc>
100a6f140:     	ldr	x8, [x24, #0x8]
100a6f144:     	ldr	x8, [x8, #0x30]
100a6f148:     	mov	x0, x24
100a6f14c:     	blr	x8
100a6f150:     	mov	w1, #0x52               ; =82
100a6f154:     	b	0x100a6eb14 <_impl_backend$services$director_camera_route_service$$$function__4_create$$$function__3_do_GET+0x2dc>
100a6f158:     	ldr	q0, [x20, #0x60]
100a6f15c:     	str	q0, [sp, #0x20]
100a6f160:     	ldr	x8, [x20, #0x70]
100a6f164:     	str	x8, [sp, #0x30]
100a6f168:     	stp	xzr, xzr, [x20, #0x68]
100a6f16c:     	str	xzr, [x20, #0x60]
100a6f170:     	ldr	x8, [x24]
100a6f174:     	subs	x8, x8, #0x1
100a6f178:     	str	x8, [x24]
100a6f17c:     	b.ne	0x100a6f190 <_impl_backend$services$director_camera_route_service$$$function__4_create$$$function__3_do_GET+0x958>
100a6f180:     	ldr	x8, [x24, #0x8]
100a6f184:     	ldr	x8, [x8, #0x30]
100a6f188:     	mov	x0, x24
100a6f18c:     	blr	x8
100a6f190:     	ldr	x8, [x25]
100a6f194:     	subs	x8, x8, #0x1
100a6f198:     	str	x8, [x25]
100a6f19c:     	b.ne	0x100a6f000 <_impl_backend$services$director_camera_route_service$$$function__4_create$$$function__3_do_GET+0x7c8>
100a6f1a0:     	ldr	x8, [x25, #0x8]
100a6f1a4:     	ldr	x8, [x8, #0x30]
100a6f1a8:     	mov	x0, x25
100a6f1ac:     	b	0x100a6f14c <_impl_backend$services$director_camera_route_service$$$function__4_create$$$function__3_do_GET+0x914>
100a6f1b0:     	ldr	x8, [x24, #0x8]
100a6f1b4:     	ldr	x8, [x8, #0x30]
100a6f1b8:     	mov	x0, x24
100a6f1bc:     	blr	x8
100a6f1c0:     	ldr	x8, [x25]
100a6f1c4:     	subs	x8, x8, #0x1
100a6f1c8:     	str	x8, [x25]
100a6f1cc:     	b.ne	0x100a6ef28 <_impl_backend$services$director_camera_route_service$$$function__4_create$$$function__3_do_GET+0x6f0>
100a6f1d0:     	ldr	x8, [x25, #0x8]
100a6f1d4:     	ldr	x8, [x8, #0x30]
100a6f1d8:     	mov	x0, x25
100a6f1dc:     	blr	x8
100a6f1e0:     	ldr	x8, [x26]
100a6f1e4:     	subs	x8, x8, #0x1
100a6f1e8:     	str	x8, [x26]
100a6f1ec:     	b.ne	0x100a6ef38 <_impl_backend$services$director_camera_route_service$$$function__4_create$$$function__3_do_GET+0x700>
100a6f1f0:     	ldr	x8, [x26, #0x8]
100a6f1f4:     	ldr	x8, [x8, #0x30]
100a6f1f8:     	mov	x0, x26
100a6f1fc:     	blr	x8
100a6f200:     	cbnz	x27, 0x100a6ef3c <_impl_backend$services$director_camera_route_service$$$function__4_create$$$function__3_do_GET+0x704>
100a6f204:     	ldr	q0, [x20, #0x60]
100a6f208:     	str	q0, [sp, #0x20]
100a6f20c:     	ldr	x8, [x20, #0x70]
100a6f210:     	str	x8, [sp, #0x30]
100a6f214:     	stp	xzr, xzr, [x20, #0x68]
100a6f218:     	str	xzr, [x20, #0x60]
100a6f21c:     	mov	w1, #0x52               ; =82
100a6f220:     	b	0x100a6eb14 <_impl_backend$services$director_camera_route_service$$$function__4_create$$$function__3_do_GET+0x2dc>
100a6f224:     	bl	0x1025930f0 <dyld_stub_binder+0x1025930f0>

0000000100a6f228 <_impl_backend$services$director_camera_route_service$$$function__4_create$$$function__4_do_POST>:
100a6f228:     	sub	sp, sp, #0x140
100a6f22c:     	stp	x28, x27, [sp, #0xe0]
100a6f230:     	stp	x26, x25, [sp, #0xf0]
100a6f234:     	stp	x24, x23, [sp, #0x100]
100a6f238:     	stp	x22, x21, [sp, #0x110]
100a6f23c:     	stp	x20, x19, [sp, #0x120]
100a6f240:     	stp	x29, x30, [sp, #0x130]
100a6f244:     	add	x29, sp, #0x130
100a6f248:     	mov	x21, x1
100a6f24c:     	mov	x20, x0
100a6f250:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100a6f254:     	ldr	x8, [x8, #0x10]
100a6f258:     	ldr	x8, [x8]
100a6f25c:     	stur	x8, [x29, #-0x60]
100a6f260:     	ldr	x19, [x2]
100a6f264:     	stp	xzr, xzr, [sp, #0x90]
100a6f268:     	str	xzr, [sp, #0xa0]
100a6f26c:     	adrp	x28, 0x102610000 <__MergedGlobals.103+0x340>
100a6f270:     	ldr	x22, [x28, #0x650]
100a6f274:     	cbz	x22, 0x100a6f2b4 <_impl_backend$services$director_camera_route_service$$$function__4_create$$$function__4_do_POST+0x8c>
100a6f278:     	ldr	x8, [x22]
100a6f27c:     	cmp	x8, #0x2
100a6f280:     	b.lt	0x100a6f290 <_impl_backend$services$director_camera_route_service$$$function__4_create$$$function__4_do_POST+0x68>
100a6f284:     	sub	x8, x8, #0x1
100a6f288:     	str	x8, [x22]
100a6f28c:     	b	0x100a6f2b4 <_impl_backend$services$director_camera_route_service$$$function__4_create$$$function__4_do_POST+0x8c>
100a6f290:     	ldr	x9, [x22, #0x10]
100a6f294:     	cbz	x9, 0x100a6f2dc <_impl_backend$services$director_camera_route_service$$$function__4_create$$$function__4_do_POST+0xb4>
100a6f298:     	subs	x8, x8, #0x1
100a6f29c:     	str	x8, [x22]
100a6f2a0:     	b.ne	0x100a6f2b4 <_impl_backend$services$director_camera_route_service$$$function__4_create$$$function__4_do_POST+0x8c>
100a6f2a4:     	ldr	x8, [x22, #0x8]
100a6f2a8:     	ldr	x8, [x8, #0x30]
100a6f2ac:     	mov	x0, x22
100a6f2b0:     	blr	x8
100a6f2b4:     	adrp	x23, 0x102610000 <__MergedGlobals.103+0x340>
100a6f2b8:     	add	x23, x23, #0x5a8
100a6f2bc:     	ldr	x1, [x23]
100a6f2c0:     	adrp	x8, 0x1025d1000 <_global_constants+0x88>
100a6f2c4:     	ldr	x2, [x8, #0xc20]
100a6f2c8:     	mov	x0, x20
100a6f2cc:     	mov	w3, #0x20               ; =32
100a6f2d0:     	bl	0x102407d40 <_MAKE_FUNCTION_FRAME>
100a6f2d4:     	mov	x22, x0
100a6f2d8:     	str	x0, [x23, #0xa8]
100a6f2dc:     	ldr	x9, [x20, #0x38]
100a6f2e0:     	add	x10, x22, #0x58
100a6f2e4:     	ldr	x8, [x9, #0x8]
100a6f2e8:     	str	x8, [x22, #0x88]
100a6f2ec:     	str	x10, [x9, #0x8]
100a6f2f0:     	cbz	x8, 0x100a6f33c <_impl_backend$services$director_camera_route_service$$$function__4_create$$$function__4_do_POST+0x114>
100a6f2f4:     	ldrb	w9, [x8, #0x45]
100a6f2f8:     	cmp	w9, #0x1
100a6f2fc:     	b.eq	0x100a6f31c <_impl_backend$services$director_camera_route_service$$$function__4_create$$$function__4_do_POST+0xf4>
100a6f300:     	ldr	x9, [x8, #0x38]
100a6f304:     	ldr	x10, [x8, #0x20]
100a6f308:     	ldrsw	x11, [x10, #0xa8]
100a6f30c:     	add	x10, x10, x11, lsl #1
100a6f310:     	add	x10, x10, #0xb8
100a6f314:     	cmp	x9, x10
100a6f318:     	b.lo	0x100a6f33c <_impl_backend$services$director_camera_route_service$$$function__4_create$$$function__4_do_POST+0x114>
100a6f31c:     	ldr	x9, [x22, #0x80]
100a6f320:     	cbz	x9, 0x100a6f33c <_impl_backend$services$director_camera_route_service$$$function__4_create$$$function__4_do_POST+0x114>
100a6f324:     	ldr	x8, [x8, #0x28]
100a6f328:     	str	x8, [x9, #0x10]
100a6f32c:     	cbz	x8, 0x100a6f33c <_impl_backend$services$director_camera_route_service$$$function__4_create$$$function__4_do_POST+0x114>
100a6f330:     	ldr	x9, [x8]
100a6f334:     	add	x9, x9, #0x1
100a6f338:     	str	x9, [x8]
100a6f33c:     	str	wzr, [x22, #0x40]
100a6f340:     	ldr	x8, [x22]
100a6f344:     	add	x8, x8, #0x1
100a6f348:     	str	x8, [x22]
100a6f34c:     	adrp	x27, 0x1025d0000 <_Nuitka_Loader_Type+0x30>
100a6f350:     	add	x27, x27, #0xf78
100a6f354:     	ldr	x2, [x27, #0x1d0]
100a6f358:     	mov	x0, x20
100a6f35c:     	mov	x1, x19
100a6f360:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
100a6f364:     	mov	x23, x0
100a6f368:     	cbz	x0, 0x100a6f3ac <_impl_backend$services$director_camera_route_service$$$function__4_create$$$function__4_do_POST+0x184>
100a6f36c:     	adrp	x8, 0x102610000 <__MergedGlobals.103+0x340>
100a6f370:     	ldr	x1, [x8, #0xae0]
100a6f374:     	mov	x0, x23
100a6f378:     	bl	0x102589ab0 <_RICH_COMPARE_NE_NBOOL_OBJECT_UNICODE>
100a6f37c:     	mov	x24, x0
100a6f380:     	ldr	x8, [x23]
100a6f384:     	subs	x8, x8, #0x1
100a6f388:     	str	x8, [x23]
100a6f38c:     	b.eq	0x100a6f630 <_impl_backend$services$director_camera_route_service$$$function__4_create$$$function__4_do_POST+0x408>
100a6f390:     	cmp	w24, #0x1
100a6f394:     	b.eq	0x100a6f648 <_impl_backend$services$director_camera_route_service$$$function__4_create$$$function__4_do_POST+0x420>
100a6f398:     	cmn	w24, #0x1
100a6f39c:     	b.ne	0x100a6f70c <_impl_backend$services$director_camera_route_service$$$function__4_create$$$function__4_do_POST+0x4e4>
100a6f3a0:     	mov	x24, #0x0               ; =0
100a6f3a4:     	mov	x23, #0x0               ; =0
100a6f3a8:     	b	0x100a6f3b0 <_impl_backend$services$director_camera_route_service$$$function__4_create$$$function__4_do_POST+0x188>
100a6f3ac:     	mov	x24, #0x0               ; =0
100a6f3b0:     	ldr	q0, [x20, #0x60]
100a6f3b4:     	str	q0, [sp, #0x90]
100a6f3b8:     	ldr	x25, [x20, #0x70]
100a6f3bc:     	str	x25, [sp, #0xa0]
100a6f3c0:     	stp	xzr, xzr, [x20, #0x68]
100a6f3c4:     	str	xzr, [x20, #0x60]
100a6f3c8:     	mov	w1, #0x55               ; =85
100a6f3cc:     	cbz	x25, 0x100a6f400 <_impl_backend$services$director_camera_route_service$$$function__4_create$$$function__4_do_POST+0x1d8>
100a6f3d0:     	ldr	x8, [x25, #0x18]
100a6f3d4:     	cmp	x8, x22
100a6f3d8:     	b.eq	0x100a6f43c <_impl_backend$services$director_camera_route_service$$$function__4_create$$$function__4_do_POST+0x214>
100a6f3dc:     	mov	x0, x22
100a6f3e0:     	bl	0x102443930 <_MAKE_TRACEBACK>
100a6f3e4:     	str	x25, [x0, #0x10]
100a6f3e8:     	ldr	x8, [x25]
100a6f3ec:     	add	x8, x8, #0x1
100a6f3f0:     	str	x8, [x25]
100a6f3f4:     	ldr	x8, [sp, #0xa0]
100a6f3f8:     	cbnz	x8, 0x100a6f410 <_impl_backend$services$director_camera_route_service$$$function__4_create$$$function__4_do_POST+0x1e8>
100a6f3fc:     	b	0x100a6f438 <_impl_backend$services$director_camera_route_service$$$function__4_create$$$function__4_do_POST+0x210>
100a6f400:     	mov	x0, x22
100a6f404:     	bl	0x102443930 <_MAKE_TRACEBACK>
100a6f408:     	ldr	x8, [sp, #0xa0]
100a6f40c:     	cbz	x8, 0x100a6f438 <_impl_backend$services$director_camera_route_service$$$function__4_create$$$function__4_do_POST+0x210>
100a6f410:     	ldr	x9, [x8]
100a6f414:     	subs	x9, x9, #0x1
100a6f418:     	str	x9, [x8]
100a6f41c:     	b.ne	0x100a6f438 <_impl_backend$services$director_camera_route_service$$$function__4_create$$$function__4_do_POST+0x210>
100a6f420:     	ldr	x9, [x8, #0x8]
100a6f424:     	ldr	x9, [x9, #0x30]
100a6f428:     	mov	x25, x0
100a6f42c:     	mov	x0, x8
100a6f430:     	blr	x9
100a6f434:     	mov	x0, x25
100a6f438:     	str	x0, [sp, #0xa0]
100a6f43c:     	ldr	x8, [x21, #0xd8]
100a6f440:     	stp	x24, x8, [sp, #0x10]
100a6f444:     	stp	x19, x23, [sp]
100a6f448:     	adrp	x1, 0x102599000 <dyld_stub_binder+0x102599000>
100a6f44c:     	add	x1, x1, #0xd38
100a6f450:     	mov	x0, x22
100a6f454:     	bl	0x102408294 <_Nuitka_Frame_AttachLocals>
100a6f458:     	ldr	x0, [x28, #0x650]
100a6f45c:     	cmp	x22, x0
100a6f460:     	b.ne	0x100a6f484 <_impl_backend$services$director_camera_route_service$$$function__4_create$$$function__4_do_POST+0x25c>
100a6f464:     	ldr	x8, [x0]
100a6f468:     	subs	x8, x8, #0x1
100a6f46c:     	str	x8, [x0]
100a6f470:     	b.ne	0x100a6f480 <_impl_backend$services$director_camera_route_service$$$function__4_create$$$function__4_do_POST+0x258>
100a6f474:     	ldr	x8, [x0, #0x8]
100a6f478:     	ldr	x8, [x8, #0x30]
100a6f47c:     	blr	x8
100a6f480:     	str	xzr, [x28, #0x650]
100a6f484:     	ldr	x8, [x20, #0x38]
100a6f488:     	ldr	x9, [x8, #0x8]
100a6f48c:     	ldp	x21, x9, [x9, #0x28]
100a6f490:     	str	x9, [x8, #0x8]
100a6f494:     	mov	w8, #-0x1               ; =-1
100a6f498:     	str	w8, [x21, #0x40]
100a6f49c:     	ldr	x0, [x21, #0x10]
100a6f4a0:     	cbz	x0, 0x100a6f4b8 <_impl_backend$services$director_camera_route_service$$$function__4_create$$$function__4_do_POST+0x290>
100a6f4a4:     	str	xzr, [x21, #0x10]
100a6f4a8:     	ldr	x8, [x0]
100a6f4ac:     	subs	x8, x8, #0x1
100a6f4b0:     	str	x8, [x0]
100a6f4b4:     	b.eq	0x100a6f754 <_impl_backend$services$director_camera_route_service$$$function__4_create$$$function__4_do_POST+0x52c>
100a6f4b8:     	ldr	x8, [x21]
100a6f4bc:     	subs	x8, x8, #0x1
100a6f4c0:     	str	x8, [x21]
100a6f4c4:     	b.ne	0x100a6f4d8 <_impl_backend$services$director_camera_route_service$$$function__4_create$$$function__4_do_POST+0x2b0>
100a6f4c8:     	ldr	x8, [x21, #0x8]
100a6f4cc:     	ldr	x8, [x8, #0x30]
100a6f4d0:     	mov	x0, x21
100a6f4d4:     	blr	x8
100a6f4d8:     	str	xzr, [x21, #0x88]
100a6f4dc:     	ldr	q0, [sp, #0x90]
100a6f4e0:     	str	q0, [sp, #0x30]
100a6f4e4:     	ldr	x8, [sp, #0xa0]
100a6f4e8:     	str	x8, [sp, #0x40]
100a6f4ec:     	stp	xzr, xzr, [sp, #0x90]
100a6f4f0:     	str	xzr, [sp, #0xa0]
100a6f4f4:     	cbz	x23, 0x100a6f518 <_impl_backend$services$director_camera_route_service$$$function__4_create$$$function__4_do_POST+0x2f0>
100a6f4f8:     	ldr	x8, [x23]
100a6f4fc:     	subs	x8, x8, #0x1
100a6f500:     	str	x8, [x23]
100a6f504:     	b.ne	0x100a6f518 <_impl_backend$services$director_camera_route_service$$$function__4_create$$$function__4_do_POST+0x2f0>
100a6f508:     	ldr	x8, [x23, #0x8]
100a6f50c:     	ldr	x8, [x8, #0x30]
100a6f510:     	mov	x0, x23
100a6f514:     	blr	x8
100a6f518:     	cbz	x24, 0x100a6f53c <_impl_backend$services$director_camera_route_service$$$function__4_create$$$function__4_do_POST+0x314>
100a6f51c:     	ldr	x8, [x24]
100a6f520:     	subs	x8, x8, #0x1
100a6f524:     	str	x8, [x24]
100a6f528:     	b.ne	0x100a6f53c <_impl_backend$services$director_camera_route_service$$$function__4_create$$$function__4_do_POST+0x314>
100a6f52c:     	ldr	x8, [x24, #0x8]
100a6f530:     	ldr	x8, [x8, #0x30]
100a6f534:     	mov	x0, x24
100a6f538:     	blr	x8
100a6f53c:     	ldr	q0, [sp, #0x30]
100a6f540:     	str	q0, [sp, #0x90]
100a6f544:     	ldr	x8, [sp, #0x40]
100a6f548:     	str	x8, [sp, #0xa0]
100a6f54c:     	ldr	x8, [x19]
100a6f550:     	subs	x8, x8, #0x1
100a6f554:     	str	x8, [x19]
100a6f558:     	b.ne	0x100a6f56c <_impl_backend$services$director_camera_route_service$$$function__4_create$$$function__4_do_POST+0x344>
100a6f55c:     	ldr	x8, [x19, #0x8]
100a6f560:     	ldr	x8, [x8, #0x30]
100a6f564:     	mov	x0, x19
100a6f568:     	blr	x8
100a6f56c:     	ldr	x8, [sp, #0xa0]
100a6f570:     	ldp	x0, x21, [x20, #0x60]
100a6f574:     	ldr	x19, [x20, #0x70]
100a6f578:     	ldr	q0, [sp, #0x90]
100a6f57c:     	str	q0, [x20, #0x60]
100a6f580:     	str	x8, [x20, #0x70]
100a6f584:     	cbz	x0, 0x100a6f5a4 <_impl_backend$services$director_camera_route_service$$$function__4_create$$$function__4_do_POST+0x37c>
100a6f588:     	ldr	x8, [x0]
100a6f58c:     	subs	x8, x8, #0x1
100a6f590:     	str	x8, [x0]
100a6f594:     	b.ne	0x100a6f5a4 <_impl_backend$services$director_camera_route_service$$$function__4_create$$$function__4_do_POST+0x37c>
100a6f598:     	ldr	x8, [x0, #0x8]
100a6f59c:     	ldr	x8, [x8, #0x30]
100a6f5a0:     	blr	x8
100a6f5a4:     	cbz	x21, 0x100a6f5c8 <_impl_backend$services$director_camera_route_service$$$function__4_create$$$function__4_do_POST+0x3a0>
100a6f5a8:     	ldr	x8, [x21]
100a6f5ac:     	subs	x8, x8, #0x1
100a6f5b0:     	str	x8, [x21]
100a6f5b4:     	b.ne	0x100a6f5c8 <_impl_backend$services$director_camera_route_service$$$function__4_create$$$function__4_do_POST+0x3a0>
100a6f5b8:     	ldr	x8, [x21, #0x8]
100a6f5bc:     	ldr	x8, [x8, #0x30]
100a6f5c0:     	mov	x0, x21
100a6f5c4:     	blr	x8
100a6f5c8:     	mov	x0, #0x0                ; =0
100a6f5cc:     	cbz	x19, 0x100a6f5f8 <_impl_backend$services$director_camera_route_service$$$function__4_create$$$function__4_do_POST+0x3d0>
100a6f5d0:     	ldr	x8, [x19]
100a6f5d4:     	subs	x8, x8, #0x1
100a6f5d8:     	str	x8, [x19]
100a6f5dc:     	b.ne	0x100a6f5f8 <_impl_backend$services$director_camera_route_service$$$function__4_create$$$function__4_do_POST+0x3d0>
100a6f5e0:     	ldr	x8, [x19, #0x8]
100a6f5e4:     	ldr	x8, [x8, #0x30]
100a6f5e8:     	mov	x20, x0
100a6f5ec:     	mov	x0, x19
100a6f5f0:     	blr	x8
100a6f5f4:     	mov	x0, x20
100a6f5f8:     	ldur	x8, [x29, #-0x60]
100a6f5fc:     	adrp	x9, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100a6f600:     	ldr	x9, [x9, #0x10]
100a6f604:     	ldr	x9, [x9]
100a6f608:     	cmp	x9, x8
100a6f60c:     	b.ne	0x100a701c0 <_impl_backend$services$director_camera_route_service$$$function__4_create$$$function__4_do_POST+0xf98>
100a6f610:     	ldp	x29, x30, [sp, #0x130]
100a6f614:     	ldp	x20, x19, [sp, #0x120]
100a6f618:     	ldp	x22, x21, [sp, #0x110]
100a6f61c:     	ldp	x24, x23, [sp, #0x100]
100a6f620:     	ldp	x26, x25, [sp, #0xf0]
100a6f624:     	ldp	x28, x27, [sp, #0xe0]
100a6f628:     	add	sp, sp, #0x140
100a6f62c:     	ret
100a6f630:     	ldr	x8, [x23, #0x8]
100a6f634:     	ldr	x8, [x8, #0x30]
100a6f638:     	mov	x0, x23
100a6f63c:     	blr	x8
100a6f640:     	cmp	w24, #0x1
100a6f644:     	b.ne	0x100a6f398 <_impl_backend$services$director_camera_route_service$$$function__4_create$$$function__4_do_POST+0x170>
100a6f648:     	mov	w8, #0x56               ; =86
100a6f64c:     	str	w8, [x22, #0x28]
100a6f650:     	adrp	x8, 0x102610000 <__MergedGlobals.103+0x340>
100a6f654:     	add	x8, x8, #0x8d8
100a6f658:     	ldr	x2, [x8]
100a6f65c:     	ldr	x8, [x8, #0x1f0]
100a6f660:     	add	x3, x8, #0x18
100a6f664:     	mov	x0, x20
100a6f668:     	mov	x1, x19
100a6f66c:     	bl	0x102575604 <_CALL_METHOD_WITH_ARGS2>
100a6f670:     	cbz	x0, 0x100a6f774 <_impl_backend$services$director_camera_route_service$$$function__4_create$$$function__4_do_POST+0x54c>
100a6f674:     	ldr	x8, [x0]
100a6f678:     	subs	x8, x8, #0x1
100a6f67c:     	str	x8, [x0]
100a6f680:     	b.ne	0x100a6f690 <_impl_backend$services$director_camera_route_service$$$function__4_create$$$function__4_do_POST+0x468>
100a6f684:     	ldr	x8, [x0, #0x8]
100a6f688:     	ldr	x8, [x8, #0x30]
100a6f68c:     	blr	x8
100a6f690:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100a6f694:     	ldr	x8, [x8, #0x388]
100a6f698:     	ldr	x9, [x8]
100a6f69c:     	add	x9, x9, #0x1
100a6f6a0:     	str	x9, [x8]
100a6f6a4:     	ldr	x8, [x20, #0x38]
100a6f6a8:     	ldr	x9, [x8, #0x8]
100a6f6ac:     	ldp	x20, x9, [x9, #0x28]
100a6f6b0:     	str	x9, [x8, #0x8]
100a6f6b4:     	mov	w8, #-0x1               ; =-1
100a6f6b8:     	str	w8, [x20, #0x40]
100a6f6bc:     	ldr	x0, [x20, #0x10]
100a6f6c0:     	cbz	x0, 0x100a6f6e4 <_impl_backend$services$director_camera_route_service$$$function__4_create$$$function__4_do_POST+0x4bc>
100a6f6c4:     	str	xzr, [x20, #0x10]
100a6f6c8:     	ldr	x8, [x0]
100a6f6cc:     	subs	x8, x8, #0x1
100a6f6d0:     	str	x8, [x0]
100a6f6d4:     	b.ne	0x100a6f6e4 <_impl_backend$services$director_camera_route_service$$$function__4_create$$$function__4_do_POST+0x4bc>
100a6f6d8:     	ldr	x8, [x0, #0x8]
100a6f6dc:     	ldr	x8, [x8, #0x30]
100a6f6e0:     	blr	x8
100a6f6e4:     	ldr	x8, [x20]
100a6f6e8:     	subs	x8, x8, #0x1
100a6f6ec:     	str	x8, [x20]
100a6f6f0:     	b.ne	0x100a6f704 <_impl_backend$services$director_camera_route_service$$$function__4_create$$$function__4_do_POST+0x4dc>
100a6f6f4:     	ldr	x8, [x20, #0x8]
100a6f6f8:     	ldr	x8, [x8, #0x30]
100a6f6fc:     	mov	x0, x20
100a6f700:     	blr	x8
100a6f704:     	str	xzr, [x20, #0x88]
100a6f708:     	b	0x100a6fa9c <_impl_backend$services$director_camera_route_service$$$function__4_create$$$function__4_do_POST+0x874>
100a6f70c:     	adrp	x26, 0x102610000 <__MergedGlobals.103+0x340>
100a6f710:     	ldr	x2, [x26, #0xae8]
100a6f714:     	mov	x0, x20
100a6f718:     	mov	x1, x19
100a6f71c:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
100a6f720:     	mov	x24, x0
100a6f724:     	cbz	x0, 0x100a6f898 <_impl_backend$services$director_camera_route_service$$$function__4_create$$$function__4_do_POST+0x670>
100a6f728:     	ldr	x2, [x27, #0x160]
100a6f72c:     	mov	x0, x20
100a6f730:     	mov	x1, x24
100a6f734:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
100a6f738:     	mov	x23, x0
100a6f73c:     	ldr	x8, [x24]
100a6f740:     	subs	x8, x8, #0x1
100a6f744:     	str	x8, [x24]
100a6f748:     	b.eq	0x100a6f79c <_impl_backend$services$director_camera_route_service$$$function__4_create$$$function__4_do_POST+0x574>
100a6f74c:     	cbnz	x23, 0x100a6f7b0 <_impl_backend$services$director_camera_route_service$$$function__4_create$$$function__4_do_POST+0x588>
100a6f750:     	b	0x100a6f8a0 <_impl_backend$services$director_camera_route_service$$$function__4_create$$$function__4_do_POST+0x678>
100a6f754:     	ldr	x8, [x0, #0x8]
100a6f758:     	ldr	x8, [x8, #0x30]
100a6f75c:     	blr	x8
100a6f760:     	ldr	x8, [x21]
100a6f764:     	subs	x8, x8, #0x1
100a6f768:     	str	x8, [x21]
100a6f76c:     	b.ne	0x100a6f4d8 <_impl_backend$services$director_camera_route_service$$$function__4_create$$$function__4_do_POST+0x2b0>
100a6f770:     	b	0x100a6f4c8 <_impl_backend$services$director_camera_route_service$$$function__4_create$$$function__4_do_POST+0x2a0>
100a6f774:     	mov	x24, #0x0               ; =0
100a6f778:     	mov	x23, #0x0               ; =0
100a6f77c:     	ldr	q0, [x20, #0x60]
100a6f780:     	str	q0, [sp, #0x90]
100a6f784:     	ldr	x25, [x20, #0x70]
100a6f788:     	str	x25, [sp, #0xa0]
100a6f78c:     	stp	xzr, xzr, [x20, #0x68]
100a6f790:     	str	xzr, [x20, #0x60]
100a6f794:     	mov	w1, #0x56               ; =86
100a6f798:     	b	0x100a6f3cc <_impl_backend$services$director_camera_route_service$$$function__4_create$$$function__4_do_POST+0x1a4>
100a6f79c:     	ldr	x8, [x24, #0x8]
100a6f7a0:     	ldr	x8, [x8, #0x30]
100a6f7a4:     	mov	x0, x24
100a6f7a8:     	blr	x8
100a6f7ac:     	cbz	x23, 0x100a6f8a0 <_impl_backend$services$director_camera_route_service$$$function__4_create$$$function__4_do_POST+0x678>
100a6f7b0:     	mov	w8, #0x58               ; =88
100a6f7b4:     	str	w8, [x22, #0x28]
100a6f7b8:     	adrp	x8, 0x102610000 <__MergedGlobals.103+0x340>
100a6f7bc:     	ldr	x2, [x8, #0xaf0]
100a6f7c0:     	mov	x0, x20
100a6f7c4:     	mov	x1, x23
100a6f7c8:     	bl	0x1025700ec <_CALL_FUNCTION_WITH_POS_ARGS2>
100a6f7cc:     	mov	x24, x0
100a6f7d0:     	ldr	x8, [x23]
100a6f7d4:     	subs	x8, x8, #0x1
100a6f7d8:     	str	x8, [x23]
100a6f7dc:     	b.ne	0x100a6f7f0 <_impl_backend$services$director_camera_route_service$$$function__4_create$$$function__4_do_POST+0x5c8>
100a6f7e0:     	ldr	x8, [x23, #0x8]
100a6f7e4:     	ldr	x8, [x8, #0x30]
100a6f7e8:     	mov	x0, x23
100a6f7ec:     	blr	x8
100a6f7f0:     	cbz	x24, 0x100a6f898 <_impl_backend$services$director_camera_route_service$$$function__4_create$$$function__4_do_POST+0x670>
100a6f7f4:     	mov	x0, x24
100a6f7f8:     	bl	0x102592bbc <dyld_stub_binder+0x102592bbc>
100a6f7fc:     	mov	x23, x0
100a6f800:     	ldr	x8, [x24]
100a6f804:     	subs	x8, x8, #0x1
100a6f808:     	str	x8, [x24]
100a6f80c:     	b.ne	0x100a6f820 <_impl_backend$services$director_camera_route_service$$$function__4_create$$$function__4_do_POST+0x5f8>
100a6f810:     	ldr	x8, [x24, #0x8]
100a6f814:     	ldr	x8, [x8, #0x30]
100a6f818:     	mov	x0, x24
100a6f81c:     	blr	x8
100a6f820:     	cbz	x23, 0x100a6f8a0 <_impl_backend$services$director_camera_route_service$$$function__4_create$$$function__4_do_POST+0x678>
100a6f824:     	ldr	x8, [x23]
100a6f828:     	add	x8, x8, #0x1
100a6f82c:     	str	x8, [x23]
100a6f830:     	ldr	x0, [x27, #0x10]
100a6f834:     	mov	x1, x23
100a6f838:     	bl	0x102436814 <_RICH_COMPARE_LT_OBJECT_LONG_OBJECT>
100a6f83c:     	mov	x24, x0
100a6f840:     	cbz	x0, 0x100a6fc50 <_impl_backend$services$director_camera_route_service$$$function__4_create$$$function__4_do_POST+0xa28>
100a6f844:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100a6f848:     	ldr	x8, [x8, #0x3a0]
100a6f84c:     	cmp	x24, x8
100a6f850:     	b.eq	0x100a6fc30 <_impl_backend$services$director_camera_route_service$$$function__4_create$$$function__4_do_POST+0xa08>
100a6f854:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100a6f858:     	ldr	x8, [x8, #0x380]
100a6f85c:     	cmp	x24, x8
100a6f860:     	b.eq	0x100a6fcdc <_impl_backend$services$director_camera_route_service$$$function__4_create$$$function__4_do_POST+0xab4>
100a6f864:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100a6f868:     	ldr	x8, [x8, #0x388]
100a6f86c:     	cmp	x24, x8
100a6f870:     	b.eq	0x100a6fcdc <_impl_backend$services$director_camera_route_service$$$function__4_create$$$function__4_do_POST+0xab4>
100a6f874:     	ldr	x8, [x24, #0x8]
100a6f878:     	ldr	x9, [x8, #0x60]
100a6f87c:     	cbz	x9, 0x100a6fbf4 <_impl_backend$services$director_camera_route_service$$$function__4_create$$$function__4_do_POST+0x9cc>
100a6f880:     	ldr	x9, [x9, #0x48]
100a6f884:     	cbz	x9, 0x100a6fbf4 <_impl_backend$services$director_camera_route_service$$$function__4_create$$$function__4_do_POST+0x9cc>
100a6f888:     	mov	x0, x24
100a6f88c:     	blr	x9
100a6f890:     	sxtw	x0, w0
100a6f894:     	b	0x100a6fc28 <_impl_backend$services$director_camera_route_service$$$function__4_create$$$function__4_do_POST+0xa00>
100a6f898:     	mov	x23, #0x0               ; =0
100a6f89c:     	b	0x100a6f8a4 <_impl_backend$services$director_camera_route_service$$$function__4_create$$$function__4_do_POST+0x67c>
100a6f8a0:     	mov	x24, #0x0               ; =0
100a6f8a4:     	ldr	q0, [x20, #0x60]
100a6f8a8:     	str	q0, [sp, #0x90]
100a6f8ac:     	ldr	x8, [x20, #0x70]
100a6f8b0:     	str	x8, [sp, #0xa0]
100a6f8b4:     	stp	xzr, xzr, [x20, #0x68]
100a6f8b8:     	str	xzr, [x20, #0x60]
100a6f8bc:     	mov	w1, #0x58               ; =88
100a6f8c0:     	ldr	q0, [sp, #0x90]
100a6f8c4:     	str	q0, [sp, #0x70]
100a6f8c8:     	ldr	x8, [sp, #0xa0]
100a6f8cc:     	str	x8, [sp, #0x80]
100a6f8d0:     	stp	xzr, xzr, [sp, #0x98]
100a6f8d4:     	str	xzr, [sp, #0x90]
100a6f8d8:     	ldr	x25, [x20, #0x140]
100a6f8dc:     	cbz	x25, 0x100a6f8ec <_impl_backend$services$director_camera_route_service$$$function__4_create$$$function__4_do_POST+0x6c4>
100a6f8e0:     	ldr	x8, [x25]
100a6f8e4:     	add	x8, x8, #0x1
100a6f8e8:     	str	x8, [x25]
100a6f8ec:     	ldr	x26, [sp, #0x80]
100a6f8f0:     	mov	x0, x22
100a6f8f4:     	bl	0x102443930 <_MAKE_TRACEBACK>
100a6f8f8:     	cbz	x26, 0x100a6f90c <_impl_backend$services$director_camera_route_service$$$function__4_create$$$function__4_do_POST+0x6e4>
100a6f8fc:     	str	x26, [x0, #0x10]
100a6f900:     	ldr	x8, [x26]
100a6f904:     	add	x8, x8, #0x1
100a6f908:     	str	x8, [x26]
100a6f90c:     	ldr	x8, [sp, #0x80]
100a6f910:     	cbz	x8, 0x100a6f93c <_impl_backend$services$director_camera_route_service$$$function__4_create$$$function__4_do_POST+0x714>
100a6f914:     	ldr	x9, [x8]
100a6f918:     	subs	x9, x9, #0x1
100a6f91c:     	str	x9, [x8]
100a6f920:     	b.ne	0x100a6f93c <_impl_backend$services$director_camera_route_service$$$function__4_create$$$function__4_do_POST+0x714>
100a6f924:     	ldr	x9, [x8, #0x8]
100a6f928:     	ldr	x9, [x9, #0x30]
100a6f92c:     	mov	x26, x0
100a6f930:     	mov	x0, x8
100a6f934:     	blr	x9
100a6f938:     	mov	x0, x26
100a6f93c:     	str	x0, [sp, #0x80]
100a6f940:     	add	x1, sp, #0x70
100a6f944:     	mov	x0, x20
100a6f948:     	bl	0x100a66f9c <_PUBLISH_CURRENT_EXCEPTION>
100a6f94c:     	ldr	x8, [x20, #0x140]
100a6f950:     	ldr	x1, [x8, #0x8]
100a6f954:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100a6f958:     	ldr	x8, [x8, #0x170]
100a6f95c:     	ldr	x2, [x8]
100a6f960:     	mov	x0, x20
100a6f964:     	bl	0x100a670dc <_EXCEPTION_MATCH_BOOL>
100a6f968:     	cbz	w0, 0x100a6fab8 <_impl_backend$services$director_camera_route_service$$$function__4_create$$$function__4_do_POST+0x890>
100a6f96c:     	mov	w8, #0x5f               ; =95
100a6f970:     	str	w8, [x22, #0x28]
100a6f974:     	adrp	x8, 0x102610000 <__MergedGlobals.103+0x340>
100a6f978:     	add	x8, x8, #0x8d8
100a6f97c:     	ldr	x2, [x8]
100a6f980:     	ldr	x8, [x8, #0x268]
100a6f984:     	add	x3, x8, #0x18
100a6f988:     	mov	x0, x20
100a6f98c:     	mov	x1, x19
100a6f990:     	bl	0x102575604 <_CALL_METHOD_WITH_ARGS2>
100a6f994:     	cbz	x0, 0x100a6fafc <_impl_backend$services$director_camera_route_service$$$function__4_create$$$function__4_do_POST+0x8d4>
100a6f998:     	ldr	x8, [x0]
100a6f99c:     	subs	x8, x8, #0x1
100a6f9a0:     	str	x8, [x0]
100a6f9a4:     	b.ne	0x100a6f9b4 <_impl_backend$services$director_camera_route_service$$$function__4_create$$$function__4_do_POST+0x78c>
100a6f9a8:     	ldr	x8, [x0, #0x8]
100a6f9ac:     	ldr	x8, [x8, #0x30]
100a6f9b0:     	blr	x8
100a6f9b4:     	ldr	x0, [x20, #0x140]
100a6f9b8:     	str	x25, [x20, #0x140]
100a6f9bc:     	cbz	x0, 0x100a6f9dc <_impl_backend$services$director_camera_route_service$$$function__4_create$$$function__4_do_POST+0x7b4>
100a6f9c0:     	ldr	x8, [x0]
100a6f9c4:     	subs	x8, x8, #0x1
100a6f9c8:     	str	x8, [x0]
100a6f9cc:     	b.ne	0x100a6f9dc <_impl_backend$services$director_camera_route_service$$$function__4_create$$$function__4_do_POST+0x7b4>
100a6f9d0:     	ldr	x8, [x0, #0x8]
100a6f9d4:     	ldr	x8, [x8, #0x30]
100a6f9d8:     	blr	x8
100a6f9dc:     	ldr	x8, [x20, #0x38]
100a6f9e0:     	ldr	x9, [x8, #0x8]
100a6f9e4:     	ldp	x20, x9, [x9, #0x28]
100a6f9e8:     	str	x9, [x8, #0x8]
100a6f9ec:     	mov	w8, #-0x1               ; =-1
100a6f9f0:     	str	w8, [x20, #0x40]
100a6f9f4:     	ldr	x0, [x20, #0x10]
100a6f9f8:     	cbz	x0, 0x100a6fa1c <_impl_backend$services$director_camera_route_service$$$function__4_create$$$function__4_do_POST+0x7f4>
100a6f9fc:     	str	xzr, [x20, #0x10]
100a6fa00:     	ldr	x8, [x0]
100a6fa04:     	subs	x8, x8, #0x1
100a6fa08:     	str	x8, [x0]
100a6fa0c:     	b.ne	0x100a6fa1c <_impl_backend$services$director_camera_route_service$$$function__4_create$$$function__4_do_POST+0x7f4>
100a6fa10:     	ldr	x8, [x0, #0x8]
100a6fa14:     	ldr	x8, [x8, #0x30]
100a6fa18:     	blr	x8
100a6fa1c:     	ldr	x8, [x20]
100a6fa20:     	subs	x8, x8, #0x1
100a6fa24:     	str	x8, [x20]
100a6fa28:     	b.ne	0x100a6fa3c <_impl_backend$services$director_camera_route_service$$$function__4_create$$$function__4_do_POST+0x814>
100a6fa2c:     	ldr	x8, [x20, #0x8]
100a6fa30:     	ldr	x8, [x8, #0x30]
100a6fa34:     	mov	x0, x20
100a6fa38:     	blr	x8
100a6fa3c:     	str	xzr, [x20, #0x88]
100a6fa40:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100a6fa44:     	ldr	x8, [x8, #0x388]
100a6fa48:     	ldr	x9, [x8]
100a6fa4c:     	add	x9, x9, #0x1
100a6fa50:     	str	x9, [x8]
100a6fa54:     	cbz	x23, 0x100a6fa78 <_impl_backend$services$director_camera_route_service$$$function__4_create$$$function__4_do_POST+0x850>
100a6fa58:     	ldr	x8, [x23]
100a6fa5c:     	subs	x8, x8, #0x1
100a6fa60:     	str	x8, [x23]
100a6fa64:     	b.ne	0x100a6fa78 <_impl_backend$services$director_camera_route_service$$$function__4_create$$$function__4_do_POST+0x850>
100a6fa68:     	ldr	x8, [x23, #0x8]
100a6fa6c:     	ldr	x8, [x8, #0x30]
100a6fa70:     	mov	x0, x23
100a6fa74:     	blr	x8
100a6fa78:     	cbz	x24, 0x100a6fa9c <_impl_backend$services$director_camera_route_service$$$function__4_create$$$function__4_do_POST+0x874>
100a6fa7c:     	ldr	x8, [x24]
100a6fa80:     	subs	x8, x8, #0x1
100a6fa84:     	str	x8, [x24]
100a6fa88:     	b.ne	0x100a6fa9c <_impl_backend$services$director_camera_route_service$$$function__4_create$$$function__4_do_POST+0x874>
100a6fa8c:     	ldr	x8, [x24, #0x8]
100a6fa90:     	ldr	x8, [x8, #0x30]
100a6fa94:     	mov	x0, x24
100a6fa98:     	blr	x8
100a6fa9c:     	ldr	x8, [x19]
100a6faa0:     	adrp	x0, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100a6faa4:     	ldr	x0, [x0, #0x388]
100a6faa8:     	subs	x8, x8, #0x1
100a6faac:     	str	x8, [x19]
100a6fab0:     	b.ne	0x100a6f5f8 <_impl_backend$services$director_camera_route_service$$$function__4_create$$$function__4_do_POST+0x3d0>
100a6fab4:     	b	0x100a6f5e0 <_impl_backend$services$director_camera_route_service$$$function__4_create$$$function__4_do_POST+0x3b8>
100a6fab8:     	ldr	x8, [x20, #0x140]
100a6fabc:     	ldr	x1, [x8, #0x8]
100a6fac0:     	adrp	x8, 0x102610000 <__MergedGlobals.103+0x340>
100a6fac4:     	ldr	x2, [x8, #0xb48]
100a6fac8:     	mov	x0, x20
100a6facc:     	bl	0x100a670dc <_EXCEPTION_MATCH_BOOL>
100a6fad0:     	cbz	w0, 0x100a6fb74 <_impl_backend$services$director_camera_route_service$$$function__4_create$$$function__4_do_POST+0x94c>
100a6fad4:     	cmn	w0, #0x1
100a6fad8:     	b.ne	0x100a6fba8 <_impl_backend$services$director_camera_route_service$$$function__4_create$$$function__4_do_POST+0x980>
100a6fadc:     	ldr	q0, [x20, #0x60]
100a6fae0:     	str	q0, [sp, #0x90]
100a6fae4:     	ldr	x8, [x20, #0x70]
100a6fae8:     	str	x8, [sp, #0xa0]
100a6faec:     	stp	xzr, xzr, [x20, #0x68]
100a6faf0:     	str	xzr, [x20, #0x60]
100a6faf4:     	mov	w1, #0x60               ; =96
100a6faf8:     	b	0x100a6fb18 <_impl_backend$services$director_camera_route_service$$$function__4_create$$$function__4_do_POST+0x8f0>
100a6fafc:     	ldr	q0, [x20, #0x60]
100a6fb00:     	str	q0, [sp, #0x90]
100a6fb04:     	ldr	x8, [x20, #0x70]
100a6fb08:     	str	x8, [sp, #0xa0]
100a6fb0c:     	stp	xzr, xzr, [x20, #0x68]
100a6fb10:     	str	xzr, [x20, #0x60]
100a6fb14:     	mov	w1, #0x5f               ; =95
100a6fb18:     	ldr	q0, [sp, #0x90]
100a6fb1c:     	str	q0, [sp, #0x50]
100a6fb20:     	ldr	x8, [sp, #0xa0]
100a6fb24:     	str	x8, [sp, #0x60]
100a6fb28:     	stp	xzr, xzr, [sp, #0x98]
100a6fb2c:     	str	xzr, [sp, #0x90]
100a6fb30:     	ldr	x0, [x20, #0x140]
100a6fb34:     	str	x25, [x20, #0x140]
100a6fb38:     	cbz	x0, 0x100a6fb60 <_impl_backend$services$director_camera_route_service$$$function__4_create$$$function__4_do_POST+0x938>
100a6fb3c:     	ldr	x8, [x0]
100a6fb40:     	subs	x8, x8, #0x1
100a6fb44:     	str	x8, [x0]
100a6fb48:     	b.ne	0x100a6fb60 <_impl_backend$services$director_camera_route_service$$$function__4_create$$$function__4_do_POST+0x938>
100a6fb4c:     	ldr	x8, [x0, #0x8]
100a6fb50:     	ldr	x8, [x8, #0x30]
100a6fb54:     	mov	x25, x1
100a6fb58:     	blr	x8
100a6fb5c:     	mov	x1, x25
100a6fb60:     	ldr	q0, [sp, #0x50]
100a6fb64:     	str	q0, [sp, #0x90]
100a6fb68:     	ldr	x25, [sp, #0x60]
100a6fb6c:     	str	x25, [sp, #0xa0]
100a6fb70:     	b	0x100a6f3cc <_impl_backend$services$director_camera_route_service$$$function__4_create$$$function__4_do_POST+0x1a4>
100a6fb74:     	add	x1, sp, #0x90
100a6fb78:     	mov	x0, x20
100a6fb7c:     	bl	0x10241475c <_RERAISE_EXCEPTION>
100a6fb80:     	tbz	w0, #0x0, 0x100a70198 <_impl_backend$services$director_camera_route_service$$$function__4_create$$$function__4_do_POST+0xf70>
100a6fb84:     	mov	w1, #0x0                ; =0
100a6fb88:     	ldr	x8, [sp, #0xa0]
100a6fb8c:     	cbz	x8, 0x100a6fb18 <_impl_backend$services$director_camera_route_service$$$function__4_create$$$function__4_do_POST+0x8f0>
100a6fb90:     	ldr	x9, [x8, #0x18]
100a6fb94:     	cmp	x9, x22
100a6fb98:     	b.ne	0x100a6fb18 <_impl_backend$services$director_camera_route_service$$$function__4_create$$$function__4_do_POST+0x8f0>
100a6fb9c:     	ldr	w8, [x8, #0x24]
100a6fba0:     	str	w8, [x22, #0x28]
100a6fba4:     	b	0x100a6fb18 <_impl_backend$services$director_camera_route_service$$$function__4_create$$$function__4_do_POST+0x8f0>
100a6fba8:     	mov	w8, #0x61               ; =97
100a6fbac:     	str	w8, [x22, #0x28]
100a6fbb0:     	adrp	x8, 0x102610000 <__MergedGlobals.103+0x340>
100a6fbb4:     	add	x8, x8, #0x8d8
100a6fbb8:     	ldr	x2, [x8]
100a6fbbc:     	ldr	x8, [x8, #0x278]
100a6fbc0:     	add	x3, x8, #0x18
100a6fbc4:     	mov	x0, x20
100a6fbc8:     	mov	x1, x19
100a6fbcc:     	bl	0x102575604 <_CALL_METHOD_WITH_ARGS2>
100a6fbd0:     	cbnz	x0, 0x100a6f998 <_impl_backend$services$director_camera_route_service$$$function__4_create$$$function__4_do_POST+0x770>
100a6fbd4:     	ldr	q0, [x20, #0x60]
100a6fbd8:     	str	q0, [sp, #0x90]
100a6fbdc:     	ldr	x8, [x20, #0x70]
100a6fbe0:     	str	x8, [sp, #0xa0]
100a6fbe4:     	stp	xzr, xzr, [x20, #0x68]
100a6fbe8:     	str	xzr, [x20, #0x60]
100a6fbec:     	mov	w1, #0x61               ; =97
100a6fbf0:     	b	0x100a6fb18 <_impl_backend$services$director_camera_route_service$$$function__4_create$$$function__4_do_POST+0x8f0>
100a6fbf4:     	ldr	x9, [x8, #0x70]
100a6fbf8:     	cbz	x9, 0x100a6fc10 <_impl_backend$services$director_camera_route_service$$$function__4_create$$$function__4_do_POST+0x9e8>
100a6fbfc:     	ldr	x9, [x9]
100a6fc00:     	cbz	x9, 0x100a6fc10 <_impl_backend$services$director_camera_route_service$$$function__4_create$$$function__4_do_POST+0x9e8>
100a6fc04:     	mov	x0, x24
100a6fc08:     	blr	x9
100a6fc0c:     	b	0x100a6fc28 <_impl_backend$services$director_camera_route_service$$$function__4_create$$$function__4_do_POST+0xa00>
100a6fc10:     	ldr	x8, [x8, #0x68]
100a6fc14:     	cbz	x8, 0x100a6fc30 <_impl_backend$services$director_camera_route_service$$$function__4_create$$$function__4_do_POST+0xa08>
100a6fc18:     	ldr	x8, [x8]
100a6fc1c:     	cbz	x8, 0x100a6fc30 <_impl_backend$services$director_camera_route_service$$$function__4_create$$$function__4_do_POST+0xa08>
100a6fc20:     	mov	x0, x24
100a6fc24:     	blr	x8
100a6fc28:     	cmp	x0, #0x0
100a6fc2c:     	b.le	0x100a6fc4c <_impl_backend$services$director_camera_route_service$$$function__4_create$$$function__4_do_POST+0xa24>
100a6fc30:     	adrp	x8, 0x102610000 <__MergedGlobals.103+0x340>
100a6fc34:     	ldr	x1, [x8, #0xaf8]
100a6fc38:     	mov	x0, x23
100a6fc3c:     	bl	0x102433eb0 <_RICH_COMPARE_LE_OBJECT_OBJECT_LONG>
100a6fc40:     	mov	x25, x0
100a6fc44:     	cbnz	x0, 0x100a6fcec <_impl_backend$services$director_camera_route_service$$$function__4_create$$$function__4_do_POST+0xac4>
100a6fc48:     	b	0x100a6fc50 <_impl_backend$services$director_camera_route_service$$$function__4_create$$$function__4_do_POST+0xa28>
100a6fc4c:     	cbz	x0, 0x100a6fcdc <_impl_backend$services$director_camera_route_service$$$function__4_create$$$function__4_do_POST+0xab4>
100a6fc50:     	mov	x8, x20
100a6fc54:     	ldr	x11, [x8, #0x60]!
100a6fc58:     	ldp	x9, x10, [x20, #0x68]
100a6fc5c:     	stp	xzr, xzr, [x8, #0x8]
100a6fc60:     	str	xzr, [x8]
100a6fc64:     	stur	x10, [x29, #-0x70]
100a6fc68:     	stp	x11, x9, [sp, #0x90]
100a6fc6c:     	ldr	q0, [sp, #0x90]
100a6fc70:     	stur	q0, [x29, #-0x80]
100a6fc74:     	stp	xzr, xzr, [sp, #0x98]
100a6fc78:     	str	xzr, [sp, #0x90]
100a6fc7c:     	ldr	x8, [x23]
100a6fc80:     	subs	x8, x8, #0x1
100a6fc84:     	str	x8, [x23]
100a6fc88:     	b.ne	0x100a6fc9c <_impl_backend$services$director_camera_route_service$$$function__4_create$$$function__4_do_POST+0xa74>
100a6fc8c:     	ldr	x8, [x23, #0x8]
100a6fc90:     	ldr	x8, [x8, #0x30]
100a6fc94:     	mov	x0, x23
100a6fc98:     	blr	x8
100a6fc9c:     	cbz	x24, 0x100a6fcc0 <_impl_backend$services$director_camera_route_service$$$function__4_create$$$function__4_do_POST+0xa98>
100a6fca0:     	ldr	x8, [x24]
100a6fca4:     	subs	x8, x8, #0x1
100a6fca8:     	str	x8, [x24]
100a6fcac:     	b.ne	0x100a6fcc0 <_impl_backend$services$director_camera_route_service$$$function__4_create$$$function__4_do_POST+0xa98>
100a6fcb0:     	ldr	x8, [x24, #0x8]
100a6fcb4:     	ldr	x8, [x8, #0x30]
100a6fcb8:     	mov	x0, x24
100a6fcbc:     	blr	x8
100a6fcc0:     	mov	x24, #0x0               ; =0
100a6fcc4:     	ldur	q0, [x29, #-0x80]
100a6fcc8:     	str	q0, [sp, #0x90]
100a6fccc:     	ldur	x8, [x29, #-0x70]
100a6fcd0:     	str	x8, [sp, #0xa0]
100a6fcd4:     	mov	w1, #0x59               ; =89
100a6fcd8:     	b	0x100a6f8c0 <_impl_backend$services$director_camera_route_service$$$function__4_create$$$function__4_do_POST+0x698>
100a6fcdc:     	ldr	x8, [x24]
100a6fce0:     	add	x8, x8, #0x1
100a6fce4:     	str	x8, [x24]
100a6fce8:     	mov	x25, x24
100a6fcec:     	ldr	x8, [x23]
100a6fcf0:     	subs	x8, x8, #0x1
100a6fcf4:     	str	x8, [x23]
100a6fcf8:     	b.ne	0x100a6fd0c <_impl_backend$services$director_camera_route_service$$$function__4_create$$$function__4_do_POST+0xae4>
100a6fcfc:     	ldr	x8, [x23, #0x8]
100a6fd00:     	ldr	x8, [x8, #0x30]
100a6fd04:     	mov	x0, x23
100a6fd08:     	blr	x8
100a6fd0c:     	ldr	x8, [x24]
100a6fd10:     	subs	x8, x8, #0x1
100a6fd14:     	str	x8, [x24]
100a6fd18:     	b.ne	0x100a6fd2c <_impl_backend$services$director_camera_route_service$$$function__4_create$$$function__4_do_POST+0xb04>
100a6fd1c:     	ldr	x8, [x24, #0x8]
100a6fd20:     	ldr	x8, [x8, #0x30]
100a6fd24:     	mov	x0, x24
100a6fd28:     	blr	x8
100a6fd2c:     	mov	x0, x25
100a6fd30:     	bl	0x100a66378 <_CHECK_IF_TRUE>
100a6fd34:     	mov	x24, x0
100a6fd38:     	ldr	x8, [x25]
100a6fd3c:     	subs	x8, x8, #0x1
100a6fd40:     	str	x8, [x25]
100a6fd44:     	b.ne	0x100a6fd58 <_impl_backend$services$director_camera_route_service$$$function__4_create$$$function__4_do_POST+0xb30>
100a6fd48:     	ldr	x8, [x25, #0x8]
100a6fd4c:     	ldr	x8, [x8, #0x30]
100a6fd50:     	mov	x0, x25
100a6fd54:     	blr	x8
100a6fd58:     	cmn	w24, #0x1
100a6fd5c:     	b.eq	0x100a6fda4 <_impl_backend$services$director_camera_route_service$$$function__4_create$$$function__4_do_POST+0xb7c>
100a6fd60:     	cbnz	w24, 0x100a6fdc8 <_impl_backend$services$director_camera_route_service$$$function__4_create$$$function__4_do_POST+0xba0>
100a6fd64:     	adrp	x8, 0x102610000 <__MergedGlobals.103+0x340>
100a6fd68:     	ldr	x2, [x8, #0xb00]
100a6fd6c:     	mov	w8, #0x5a               ; =90
100a6fd70:     	str	w8, [x22, #0x28]
100a6fd74:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100a6fd78:     	ldr	x8, [x8, #0x1e8]
100a6fd7c:     	ldr	x1, [x8]
100a6fd80:     	mov	x0, x20
100a6fd84:     	bl	0x10256a528 <_CALL_FUNCTION_WITH_SINGLE_ARG>
100a6fd88:     	str	x0, [sp, #0x90]
100a6fd8c:     	add	x1, sp, #0x90
100a6fd90:     	mov	x0, x20
100a6fd94:     	bl	0x102413e7c <_RAISE_EXCEPTION_WITH_TYPE>
100a6fd98:     	mov	w1, #0x5a               ; =90
100a6fd9c:     	mov	x24, #0x0               ; =0
100a6fda0:     	b	0x100a6f8c0 <_impl_backend$services$director_camera_route_service$$$function__4_create$$$function__4_do_POST+0x698>
100a6fda4:     	mov	x24, #0x0               ; =0
100a6fda8:     	ldr	q0, [x20, #0x60]
100a6fdac:     	str	q0, [sp, #0x90]
100a6fdb0:     	ldr	x8, [x20, #0x70]
100a6fdb4:     	str	x8, [sp, #0xa0]
100a6fdb8:     	stp	xzr, xzr, [x20, #0x68]
100a6fdbc:     	str	xzr, [x20, #0x60]
100a6fdc0:     	mov	w1, #0x59               ; =89
100a6fdc4:     	b	0x100a6f8c0 <_impl_backend$services$director_camera_route_service$$$function__4_create$$$function__4_do_POST+0x698>
100a6fdc8:     	bl	0x100a701c4 <_module_var_accessor_backend$services$director_camera_route_service$json>
100a6fdcc:     	cbz	x0, 0x100a701a8 <_impl_backend$services$director_camera_route_service$$$function__4_create$$$function__4_do_POST+0xf80>
100a6fdd0:     	mov	x1, x0
100a6fdd4:     	adrp	x8, 0x102610000 <__MergedGlobals.103+0x340>
100a6fdd8:     	ldr	x2, [x8, #0xb10]
100a6fddc:     	mov	x0, x20
100a6fde0:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
100a6fde4:     	cbz	x0, 0x100a6fee4 <_impl_backend$services$director_camera_route_service$$$function__4_create$$$function__4_do_POST+0xcbc>
100a6fde8:     	mov	x25, x0
100a6fdec:     	adrp	x8, 0x102610000 <__MergedGlobals.103+0x340>
100a6fdf0:     	ldr	x2, [x8, #0xb18]
100a6fdf4:     	mov	x0, x20
100a6fdf8:     	mov	x1, x19
100a6fdfc:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
100a6fe00:     	cbz	x0, 0x100a6fea0 <_impl_backend$services$director_camera_route_service$$$function__4_create$$$function__4_do_POST+0xc78>
100a6fe04:     	mov	x24, x0
100a6fe08:     	mov	w8, #0x5b               ; =91
100a6fe0c:     	str	w8, [x22, #0x28]
100a6fe10:     	ldr	x2, [x27, #0x190]
100a6fe14:     	mov	x0, x20
100a6fe18:     	mov	x1, x24
100a6fe1c:     	mov	x3, x23
100a6fe20:     	bl	0x102575514 <_CALL_METHOD_WITH_SINGLE_ARG>
100a6fe24:     	mov	x9, x0
100a6fe28:     	ldr	x8, [x24]
100a6fe2c:     	subs	x8, x8, #0x1
100a6fe30:     	str	x8, [x24]
100a6fe34:     	b.ne	0x100a6fe50 <_impl_backend$services$director_camera_route_service$$$function__4_create$$$function__4_do_POST+0xc28>
100a6fe38:     	ldr	x8, [x24, #0x8]
100a6fe3c:     	ldr	x8, [x8, #0x30]
100a6fe40:     	mov	x0, x24
100a6fe44:     	mov	x24, x9
100a6fe48:     	blr	x8
100a6fe4c:     	mov	x9, x24
100a6fe50:     	cbz	x9, 0x100a6fea0 <_impl_backend$services$director_camera_route_service$$$function__4_create$$$function__4_do_POST+0xc78>
100a6fe54:     	mov	w8, #0x5b               ; =91
100a6fe58:     	str	w8, [x22, #0x28]
100a6fe5c:     	mov	x0, x20
100a6fe60:     	mov	x1, x25
100a6fe64:     	str	x9, [sp, #0x28]
100a6fe68:     	mov	x2, x9
100a6fe6c:     	bl	0x10256a528 <_CALL_FUNCTION_WITH_SINGLE_ARG>
100a6fe70:     	mov	x24, x0
100a6fe74:     	ldr	x8, [x25]
100a6fe78:     	subs	x8, x8, #0x1
100a6fe7c:     	str	x8, [x25]
100a6fe80:     	b.eq	0x100a6ff08 <_impl_backend$services$director_camera_route_service$$$function__4_create$$$function__4_do_POST+0xce0>
100a6fe84:     	ldr	x0, [sp, #0x28]
100a6fe88:     	ldr	x8, [x0]
100a6fe8c:     	subs	x8, x8, #0x1
100a6fe90:     	str	x8, [x0]
100a6fe94:     	b.eq	0x100a6ff2c <_impl_backend$services$director_camera_route_service$$$function__4_create$$$function__4_do_POST+0xd04>
100a6fe98:     	cbnz	x24, 0x100a6ff3c <_impl_backend$services$director_camera_route_service$$$function__4_create$$$function__4_do_POST+0xd14>
100a6fe9c:     	b	0x100a6fee8 <_impl_backend$services$director_camera_route_service$$$function__4_create$$$function__4_do_POST+0xcc0>
100a6fea0:     	ldr	q0, [x20, #0x60]
100a6fea4:     	str	q0, [sp, #0x90]
100a6fea8:     	ldr	x8, [x20, #0x70]
100a6feac:     	str	x8, [sp, #0xa0]
100a6feb0:     	stp	xzr, xzr, [x20, #0x68]
100a6feb4:     	str	xzr, [x20, #0x60]
100a6feb8:     	ldr	x8, [x25]
100a6febc:     	subs	x8, x8, #0x1
100a6fec0:     	str	x8, [x25]
100a6fec4:     	b.ne	0x100a6fed8 <_impl_backend$services$director_camera_route_service$$$function__4_create$$$function__4_do_POST+0xcb0>
100a6fec8:     	ldr	x8, [x25, #0x8]
100a6fecc:     	ldr	x8, [x8, #0x30]
100a6fed0:     	mov	x0, x25
100a6fed4:     	blr	x8
100a6fed8:     	mov	x24, #0x0               ; =0
100a6fedc:     	mov	w1, #0x5b               ; =91
100a6fee0:     	b	0x100a6f8c0 <_impl_backend$services$director_camera_route_service$$$function__4_create$$$function__4_do_POST+0x698>
100a6fee4:     	mov	x24, #0x0               ; =0
100a6fee8:     	ldr	q0, [x20, #0x60]
100a6feec:     	str	q0, [sp, #0x90]
100a6fef0:     	ldr	x8, [x20, #0x70]
100a6fef4:     	str	x8, [sp, #0xa0]
100a6fef8:     	stp	xzr, xzr, [x20, #0x68]
100a6fefc:     	str	xzr, [x20, #0x60]
100a6ff00:     	mov	w1, #0x5b               ; =91
100a6ff04:     	b	0x100a6f8c0 <_impl_backend$services$director_camera_route_service$$$function__4_create$$$function__4_do_POST+0x698>
100a6ff08:     	ldr	x8, [x25, #0x8]
100a6ff0c:     	ldr	x8, [x8, #0x30]
100a6ff10:     	mov	x0, x25
100a6ff14:     	blr	x8
100a6ff18:     	ldr	x0, [sp, #0x28]
100a6ff1c:     	ldr	x8, [x0]
100a6ff20:     	subs	x8, x8, #0x1
100a6ff24:     	str	x8, [x0]
100a6ff28:     	b.ne	0x100a6fe98 <_impl_backend$services$director_camera_route_service$$$function__4_create$$$function__4_do_POST+0xc70>
100a6ff2c:     	ldr	x8, [x0, #0x8]
100a6ff30:     	ldr	x8, [x8, #0x30]
100a6ff34:     	blr	x8
100a6ff38:     	cbz	x24, 0x100a6fee8 <_impl_backend$services$director_camera_route_service$$$function__4_create$$$function__4_do_POST+0xcc0>
100a6ff3c:     	ldr	x8, [x21, #0xd8]
100a6ff40:     	ldr	x1, [x8, #0x10]
100a6ff44:     	cbz	x1, 0x100a700a4 <_impl_backend$services$director_camera_route_service$$$function__4_create$$$function__4_do_POST+0xe7c>
100a6ff48:     	adrp	x8, 0x102610000 <__MergedGlobals.103+0x340>
100a6ff4c:     	ldr	x2, [x8, #0xb28]
100a6ff50:     	mov	x0, x20
100a6ff54:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
100a6ff58:     	cbz	x0, 0x100a70178 <_impl_backend$services$director_camera_route_service$$$function__4_create$$$function__4_do_POST+0xf50>
100a6ff5c:     	mov	x25, x0
100a6ff60:     	ldr	x2, [x26, #0xae8]
100a6ff64:     	mov	x0, x20
100a6ff68:     	mov	x1, x19
100a6ff6c:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
100a6ff70:     	cbz	x0, 0x100a700fc <_impl_backend$services$director_camera_route_service$$$function__4_create$$$function__4_do_POST+0xed4>
100a6ff74:     	mov	x26, x0
100a6ff78:     	ldr	x2, [x27, #0x160]
100a6ff7c:     	mov	x0, x20
100a6ff80:     	mov	x1, x26
100a6ff84:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
100a6ff88:     	mov	x27, x0
100a6ff8c:     	ldr	x8, [x26]
100a6ff90:     	subs	x8, x8, #0x1
100a6ff94:     	str	x8, [x26]
100a6ff98:     	b.ne	0x100a6ffac <_impl_backend$services$director_camera_route_service$$$function__4_create$$$function__4_do_POST+0xd84>
100a6ff9c:     	ldr	x8, [x26, #0x8]
100a6ffa0:     	ldr	x8, [x8, #0x30]
100a6ffa4:     	mov	x0, x26
100a6ffa8:     	blr	x8
100a6ffac:     	cbz	x27, 0x100a700fc <_impl_backend$services$director_camera_route_service$$$function__4_create$$$function__4_do_POST+0xed4>
100a6ffb0:     	mov	w8, #0x5c               ; =92
100a6ffb4:     	str	w8, [x22, #0x28]
100a6ffb8:     	adrp	x8, 0x102610000 <__MergedGlobals.103+0x340>
100a6ffbc:     	ldr	x2, [x8, #0xb30]
100a6ffc0:     	mov	x0, x20
100a6ffc4:     	mov	x1, x27
100a6ffc8:     	bl	0x1025700ec <_CALL_FUNCTION_WITH_POS_ARGS2>
100a6ffcc:     	mov	x26, x0
100a6ffd0:     	ldr	x8, [x27]
100a6ffd4:     	subs	x8, x8, #0x1
100a6ffd8:     	str	x8, [x27]
100a6ffdc:     	b.ne	0x100a6fff0 <_impl_backend$services$director_camera_route_service$$$function__4_create$$$function__4_do_POST+0xdc8>
100a6ffe0:     	ldr	x8, [x27, #0x8]
100a6ffe4:     	ldr	x8, [x8, #0x30]
100a6ffe8:     	mov	x0, x27
100a6ffec:     	blr	x8
100a6fff0:     	cbz	x26, 0x100a700fc <_impl_backend$services$director_camera_route_service$$$function__4_create$$$function__4_do_POST+0xed4>
100a6fff4:     	mov	w8, #0x5c               ; =92
100a6fff8:     	str	w8, [x22, #0x28]
100a6fffc:     	stp	x26, x24, [x29, #-0x80]
100a70000:     	sub	x2, x29, #0x80
100a70004:     	mov	x0, x20
100a70008:     	mov	x1, x25
100a7000c:     	bl	0x10256ac34 <_CALL_FUNCTION_WITH_ARGS2>
100a70010:     	mov	x27, x0
100a70014:     	ldr	x8, [x25]
100a70018:     	subs	x8, x8, #0x1
100a7001c:     	str	x8, [x25]
100a70020:     	b.eq	0x100a70144 <_impl_backend$services$director_camera_route_service$$$function__4_create$$$function__4_do_POST+0xf1c>
100a70024:     	ldr	x8, [x26]
100a70028:     	subs	x8, x8, #0x1
100a7002c:     	str	x8, [x26]
100a70030:     	b.eq	0x100a70164 <_impl_backend$services$director_camera_route_service$$$function__4_create$$$function__4_do_POST+0xf3c>
100a70034:     	cbz	x27, 0x100a70178 <_impl_backend$services$director_camera_route_service$$$function__4_create$$$function__4_do_POST+0xf50>
100a70038:     	ldr	x8, [x27]
100a7003c:     	subs	x8, x8, #0x1
100a70040:     	str	x8, [x27]
100a70044:     	b.ne	0x100a70058 <_impl_backend$services$director_camera_route_service$$$function__4_create$$$function__4_do_POST+0xe30>
100a70048:     	ldr	x8, [x27, #0x8]
100a7004c:     	ldr	x8, [x8, #0x30]
100a70050:     	mov	x0, x27
100a70054:     	blr	x8
100a70058:     	mov	w8, #0x5d               ; =93
100a7005c:     	str	w8, [x22, #0x28]
100a70060:     	adrp	x8, 0x102610000 <__MergedGlobals.103+0x340>
100a70064:     	add	x8, x8, #0x8d8
100a70068:     	ldr	x2, [x8]
100a7006c:     	ldr	x8, [x8, #0x260]
100a70070:     	add	x3, x8, #0x18
100a70074:     	mov	x0, x20
100a70078:     	mov	x1, x19
100a7007c:     	bl	0x102575604 <_CALL_METHOD_WITH_ARGS2>
100a70080:     	cbnz	x0, 0x100a6f9c0 <_impl_backend$services$director_camera_route_service$$$function__4_create$$$function__4_do_POST+0x798>
100a70084:     	ldr	q0, [x20, #0x60]
100a70088:     	str	q0, [sp, #0x90]
100a7008c:     	ldr	x8, [x20, #0x70]
100a70090:     	str	x8, [sp, #0xa0]
100a70094:     	stp	xzr, xzr, [x20, #0x68]
100a70098:     	str	xzr, [x20, #0x60]
100a7009c:     	mov	w1, #0x5d               ; =93
100a700a0:     	b	0x100a6f8c0 <_impl_backend$services$director_camera_route_service$$$function__4_create$$$function__4_do_POST+0x698>
100a700a4:     	adrp	x8, 0x102610000 <__MergedGlobals.103+0x340>
100a700a8:     	ldr	x2, [x8, #0xb20]
100a700ac:     	add	x1, sp, #0x90
100a700b0:     	mov	x0, x20
100a700b4:     	bl	0x10240f380 <_FORMAT_UNBOUND_CLOSURE_ERROR>
100a700b8:     	ldr	x8, [sp, #0x90]
100a700bc:     	adrp	x9, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100a700c0:     	ldr	x9, [x9, #0x388]
100a700c4:     	cmp	x8, x9
100a700c8:     	b.eq	0x100a700e8 <_impl_backend$services$director_camera_route_service$$$function__4_create$$$function__4_do_POST+0xec0>
100a700cc:     	cbz	x8, 0x100a700e8 <_impl_backend$services$director_camera_route_service$$$function__4_create$$$function__4_do_POST+0xec0>
100a700d0:     	add	x8, sp, #0x90
100a700d4:     	add	x1, sp, #0x90
100a700d8:     	orr	x2, x8, #0x8
100a700dc:     	add	x3, x8, #0x10
100a700e0:     	mov	x0, x20
100a700e4:     	bl	0x10240f500 <_Nuitka_Err_NormalizeException>
100a700e8:     	ldr	x1, [sp, #0x98]
100a700ec:     	ldr	x0, [x20, #0x140]
100a700f0:     	bl	0x100a66dfc <_CHAIN_EXCEPTION>
100a700f4:     	mov	w1, #0x5c               ; =92
100a700f8:     	b	0x100a6f8c0 <_impl_backend$services$director_camera_route_service$$$function__4_create$$$function__4_do_POST+0x698>
100a700fc:     	ldr	q0, [x20, #0x60]
100a70100:     	str	q0, [sp, #0x90]
100a70104:     	ldr	x8, [x20, #0x70]
100a70108:     	str	x8, [sp, #0xa0]
100a7010c:     	stp	xzr, xzr, [x20, #0x68]
100a70110:     	str	xzr, [x20, #0x60]
100a70114:     	ldr	x8, [x25]
100a70118:     	subs	x8, x8, #0x1
100a7011c:     	str	x8, [x25]
100a70120:     	b.eq	0x100a7012c <_impl_backend$services$director_camera_route_service$$$function__4_create$$$function__4_do_POST+0xf04>
100a70124:     	mov	w1, #0x5c               ; =92
100a70128:     	b	0x100a6f8c0 <_impl_backend$services$director_camera_route_service$$$function__4_create$$$function__4_do_POST+0x698>
100a7012c:     	ldr	x8, [x25, #0x8]
100a70130:     	ldr	x8, [x8, #0x30]
100a70134:     	mov	x0, x25
100a70138:     	blr	x8
100a7013c:     	mov	w1, #0x5c               ; =92
100a70140:     	b	0x100a6f8c0 <_impl_backend$services$director_camera_route_service$$$function__4_create$$$function__4_do_POST+0x698>
100a70144:     	ldr	x8, [x25, #0x8]
100a70148:     	ldr	x8, [x8, #0x30]
100a7014c:     	mov	x0, x25
100a70150:     	blr	x8
100a70154:     	ldr	x8, [x26]
100a70158:     	subs	x8, x8, #0x1
100a7015c:     	str	x8, [x26]
100a70160:     	b.ne	0x100a70034 <_impl_backend$services$director_camera_route_service$$$function__4_create$$$function__4_do_POST+0xe0c>
100a70164:     	ldr	x8, [x26, #0x8]
100a70168:     	ldr	x8, [x8, #0x30]
100a7016c:     	mov	x0, x26
100a70170:     	blr	x8
100a70174:     	cbnz	x27, 0x100a70038 <_impl_backend$services$director_camera_route_service$$$function__4_create$$$function__4_do_POST+0xe10>
100a70178:     	ldr	q0, [x20, #0x60]
100a7017c:     	str	q0, [sp, #0x90]
100a70180:     	ldr	x8, [x20, #0x70]
100a70184:     	str	x8, [sp, #0xa0]
100a70188:     	stp	xzr, xzr, [x20, #0x68]
100a7018c:     	str	xzr, [x20, #0x60]
100a70190:     	mov	w1, #0x5c               ; =92
100a70194:     	b	0x100a6f8c0 <_impl_backend$services$director_camera_route_service$$$function__4_create$$$function__4_do_POST+0x698>
100a70198:     	mov	w1, #0x57               ; =87
100a7019c:     	ldr	x8, [sp, #0xa0]
100a701a0:     	cbnz	x8, 0x100a6fb90 <_impl_backend$services$director_camera_route_service$$$function__4_create$$$function__4_do_POST+0x968>
100a701a4:     	b	0x100a6fb18 <_impl_backend$services$director_camera_route_service$$$function__4_create$$$function__4_do_POST+0x8f0>
100a701a8:     	adrp	x8, 0x102610000 <__MergedGlobals.103+0x340>
100a701ac:     	ldr	x2, [x8, #0xb08]
100a701b0:     	add	x1, sp, #0x90
100a701b4:     	mov	x0, x20
100a701b8:     	bl	0x10256ea78 <_RAISE_CURRENT_EXCEPTION_NAME_ERROR>
100a701bc:     	b	0x100a6fed8 <_impl_backend$services$director_camera_route_service$$$function__4_create$$$function__4_do_POST+0xcb0>
100a701c0:     	bl	0x1025930f0 <dyld_stub_binder+0x1025930f0>

0000000100a702e8 <_impl_backend$services$director_camera_route_service$$$function__5_read>:
100a702e8:     	sub	sp, sp, #0x170
100a702ec:     	stp	x28, x27, [sp, #0x110]
100a702f0:     	stp	x26, x25, [sp, #0x120]
100a702f4:     	stp	x24, x23, [sp, #0x130]
100a702f8:     	stp	x22, x21, [sp, #0x140]
100a702fc:     	stp	x20, x19, [sp, #0x150]
100a70300:     	stp	x29, x30, [sp, #0x160]
100a70304:     	add	x29, sp, #0x160
100a70308:     	mov	x21, x0
100a7030c:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100a70310:     	ldr	x8, [x8, #0x10]
100a70314:     	ldr	x8, [x8]
100a70318:     	stur	x8, [x29, #-0x60]
100a7031c:     	ldp	x20, x19, [x2]
100a70320:     	stp	xzr, xzr, [sp, #0xa0]
100a70324:     	str	xzr, [sp, #0xb0]
100a70328:     	adrp	x27, 0x102610000 <__MergedGlobals.103+0x340>
100a7032c:     	ldr	x22, [x27, #0x680]
100a70330:     	cbz	x22, 0x100a70370 <_impl_backend$services$director_camera_route_service$$$function__5_read+0x88>
100a70334:     	ldr	x8, [x22]
100a70338:     	cmp	x8, #0x2
100a7033c:     	b.lt	0x100a7034c <_impl_backend$services$director_camera_route_service$$$function__5_read+0x64>
100a70340:     	sub	x8, x8, #0x1
100a70344:     	str	x8, [x22]
100a70348:     	b	0x100a70370 <_impl_backend$services$director_camera_route_service$$$function__5_read+0x88>
100a7034c:     	ldr	x9, [x22, #0x10]
100a70350:     	cbz	x9, 0x100a70398 <_impl_backend$services$director_camera_route_service$$$function__5_read+0xb0>
100a70354:     	subs	x8, x8, #0x1
100a70358:     	str	x8, [x22]
100a7035c:     	b.ne	0x100a70370 <_impl_backend$services$director_camera_route_service$$$function__5_read+0x88>
100a70360:     	ldr	x8, [x22, #0x8]
100a70364:     	ldr	x8, [x8, #0x30]
100a70368:     	mov	x0, x22
100a7036c:     	blr	x8
100a70370:     	adrp	x23, 0x102610000 <__MergedGlobals.103+0x340>
100a70374:     	add	x23, x23, #0x5c8
100a70378:     	ldr	x1, [x23]
100a7037c:     	adrp	x8, 0x1025d1000 <_global_constants+0x88>
100a70380:     	ldr	x2, [x8, #0xc20]
100a70384:     	mov	x0, x21
100a70388:     	mov	w3, #0x10               ; =16
100a7038c:     	bl	0x102407d40 <_MAKE_FUNCTION_FRAME>
100a70390:     	mov	x22, x0
100a70394:     	str	x0, [x23, #0xb8]
100a70398:     	ldr	x9, [x21, #0x38]
100a7039c:     	add	x10, x22, #0x58
100a703a0:     	ldr	x8, [x9, #0x8]
100a703a4:     	str	x8, [x22, #0x88]
100a703a8:     	str	x10, [x9, #0x8]
100a703ac:     	cbz	x8, 0x100a703f8 <_impl_backend$services$director_camera_route_service$$$function__5_read+0x110>
100a703b0:     	ldrb	w9, [x8, #0x45]
100a703b4:     	cmp	w9, #0x1
100a703b8:     	b.eq	0x100a703d8 <_impl_backend$services$director_camera_route_service$$$function__5_read+0xf0>
100a703bc:     	ldr	x9, [x8, #0x38]
100a703c0:     	ldr	x10, [x8, #0x20]
100a703c4:     	ldrsw	x11, [x10, #0xa8]
100a703c8:     	add	x10, x10, x11, lsl #1
100a703cc:     	add	x10, x10, #0xb8
100a703d0:     	cmp	x9, x10
100a703d4:     	b.lo	0x100a703f8 <_impl_backend$services$director_camera_route_service$$$function__5_read+0x110>
100a703d8:     	ldr	x9, [x22, #0x80]
100a703dc:     	cbz	x9, 0x100a703f8 <_impl_backend$services$director_camera_route_service$$$function__5_read+0x110>
100a703e0:     	ldr	x8, [x8, #0x28]
100a703e4:     	str	x8, [x9, #0x10]
100a703e8:     	cbz	x8, 0x100a703f8 <_impl_backend$services$director_camera_route_service$$$function__5_read+0x110>
100a703ec:     	ldr	x9, [x8]
100a703f0:     	add	x9, x9, #0x1
100a703f4:     	str	x9, [x8]
100a703f8:     	str	wzr, [x22, #0x40]
100a703fc:     	ldr	x8, [x22]
100a70400:     	add	x8, x8, #0x1
100a70404:     	str	x8, [x22]
100a70408:     	adrp	x8, 0x102610000 <__MergedGlobals.103+0x340>
100a7040c:     	ldr	x2, [x8, #0x6c0]
100a70410:     	mov	x0, x21
100a70414:     	mov	x1, x20
100a70418:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
100a7041c:     	cbz	x0, 0x100a70474 <_impl_backend$services$director_camera_route_service$$$function__5_read+0x18c>
100a70420:     	mov	x25, x0
100a70424:     	adrp	x26, 0x1025d0000 <_Nuitka_Loader_Type+0x30>
100a70428:     	add	x26, x26, #0xf78
100a7042c:     	ldr	x2, [x26, #0xb0]
100a70430:     	mov	x0, x21
100a70434:     	mov	x1, x25
100a70438:     	bl	0x102421048 <_LOOKUP_SPECIAL>
100a7043c:     	cbz	x0, 0x100a704c8 <_impl_backend$services$director_camera_route_service$$$function__5_read+0x1e0>
100a70440:     	mov	x24, x0
100a70444:     	mov	w8, #0x84               ; =132
100a70448:     	str	w8, [x22, #0x28]
100a7044c:     	mov	x0, x21
100a70450:     	mov	x1, x24
100a70454:     	bl	0x102569fa0 <_CALL_FUNCTION_NO_ARGS>
100a70458:     	mov	x23, x0
100a7045c:     	ldr	x8, [x24]
100a70460:     	subs	x8, x8, #0x1
100a70464:     	str	x8, [x24]
100a70468:     	b.eq	0x100a704d0 <_impl_backend$services$director_camera_route_service$$$function__5_read+0x1e8>
100a7046c:     	cbnz	x23, 0x100a704e4 <_impl_backend$services$director_camera_route_service$$$function__5_read+0x1fc>
100a70470:     	b	0x100a70570 <_impl_backend$services$director_camera_route_service$$$function__5_read+0x288>
100a70474:     	ldr	q0, [x21, #0x60]
100a70478:     	str	q0, [sp, #0xa0]
100a7047c:     	ldr	x8, [x21, #0x70]
100a70480:     	str	x8, [sp, #0xb0]
100a70484:     	stp	xzr, xzr, [x21, #0x68]
100a70488:     	str	xzr, [x21, #0x60]
100a7048c:     	str	x8, [sp, #0x30]
100a70490:     	ldr	q0, [sp, #0xa0]
100a70494:     	str	q0, [sp, #0x20]
100a70498:     	mov	w26, #0x84              ; =132
100a7049c:     	ldr	q0, [sp, #0x20]
100a704a0:     	str	q0, [sp, #0xa0]
100a704a4:     	mov	x23, x8
100a704a8:     	str	x8, [sp, #0xb0]
100a704ac:     	cbnz	x8, 0x100a70608 <_impl_backend$services$director_camera_route_service$$$function__5_read+0x320>
100a704b0:     	mov	x0, x22
100a704b4:     	mov	x1, x26
100a704b8:     	bl	0x102443930 <_MAKE_TRACEBACK>
100a704bc:     	ldr	x8, [sp, #0xb0]
100a704c0:     	cbnz	x8, 0x100a70638 <_impl_backend$services$director_camera_route_service$$$function__5_read+0x350>
100a704c4:     	b	0x100a70660 <_impl_backend$services$director_camera_route_service$$$function__5_read+0x378>
100a704c8:     	mov	x23, #0x0               ; =0
100a704cc:     	b	0x100a70570 <_impl_backend$services$director_camera_route_service$$$function__5_read+0x288>
100a704d0:     	ldr	x8, [x24, #0x8]
100a704d4:     	ldr	x8, [x8, #0x30]
100a704d8:     	mov	x0, x24
100a704dc:     	blr	x8
100a704e0:     	cbz	x23, 0x100a70570 <_impl_backend$services$director_camera_route_service$$$function__5_read+0x288>
100a704e4:     	ldr	x2, [x26, #0xb8]
100a704e8:     	mov	x0, x21
100a704ec:     	mov	x1, x25
100a704f0:     	bl	0x102421048 <_LOOKUP_SPECIAL>
100a704f4:     	cbz	x0, 0x100a70570 <_impl_backend$services$director_camera_route_service$$$function__5_read+0x288>
100a704f8:     	mov	x24, x0
100a704fc:     	adrp	x8, 0x102610000 <__MergedGlobals.103+0x340>
100a70500:     	ldr	x2, [x8, #0x6d8]
100a70504:     	mov	x0, x21
100a70508:     	mov	x1, x20
100a7050c:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
100a70510:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100a70514:     	ldr	x8, [x8, #0x3a0]
100a70518:     	cbz	x0, 0x100a70c9c <_impl_backend$services$director_camera_route_service$$$function__5_read+0x9b4>
100a7051c:     	cmp	x0, x8
100a70520:     	b.eq	0x100a708cc <_impl_backend$services$director_camera_route_service$$$function__5_read+0x5e4>
100a70524:     	mov	w26, #0x0               ; =0
100a70528:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100a7052c:     	ldr	x8, [x8, #0x380]
100a70530:     	cmp	x0, x8
100a70534:     	b.eq	0x100a708d0 <_impl_backend$services$director_camera_route_service$$$function__5_read+0x5e8>
100a70538:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100a7053c:     	ldr	x8, [x8, #0x388]
100a70540:     	cmp	x0, x8
100a70544:     	b.eq	0x100a708d0 <_impl_backend$services$director_camera_route_service$$$function__5_read+0x5e8>
100a70548:     	ldr	x8, [x0, #0x8]
100a7054c:     	ldr	x9, [x8, #0x60]
100a70550:     	cbz	x9, 0x100a70880 <_impl_backend$services$director_camera_route_service$$$function__5_read+0x598>
100a70554:     	ldr	x9, [x9, #0x48]
100a70558:     	cbz	x9, 0x100a70880 <_impl_backend$services$director_camera_route_service$$$function__5_read+0x598>
100a7055c:     	mov	x28, x27
100a70560:     	mov	x27, x0
100a70564:     	blr	x9
100a70568:     	sxtw	x0, w0
100a7056c:     	b	0x100a708bc <_impl_backend$services$director_camera_route_service$$$function__5_read+0x5d4>
100a70570:     	mov	x8, x21
100a70574:     	ldr	x11, [x8, #0x60]!
100a70578:     	mov	x24, #0x0               ; =0
100a7057c:     	ldp	x9, x10, [x21, #0x68]
100a70580:     	stp	x11, x9, [sp, #0xa0]
100a70584:     	str	x10, [sp, #0xb0]
100a70588:     	stp	xzr, xzr, [x8, #0x8]
100a7058c:     	str	xzr, [x8]
100a70590:     	mov	w26, #0x84              ; =132
100a70594:     	ldr	q0, [sp, #0xa0]
100a70598:     	str	q0, [sp, #0x20]
100a7059c:     	ldr	x8, [sp, #0xb0]
100a705a0:     	str	x8, [sp, #0x30]
100a705a4:     	stp	xzr, xzr, [sp, #0xa8]
100a705a8:     	str	xzr, [sp, #0xa0]
100a705ac:     	ldr	x8, [x25]
100a705b0:     	subs	x8, x8, #0x1
100a705b4:     	str	x8, [x25]
100a705b8:     	b.ne	0x100a705cc <_impl_backend$services$director_camera_route_service$$$function__5_read+0x2e4>
100a705bc:     	ldr	x8, [x25, #0x8]
100a705c0:     	ldr	x8, [x8, #0x30]
100a705c4:     	mov	x0, x25
100a705c8:     	blr	x8
100a705cc:     	cbz	x23, 0x100a705e0 <_impl_backend$services$director_camera_route_service$$$function__5_read+0x2f8>
100a705d0:     	ldr	x8, [x23]
100a705d4:     	subs	x8, x8, #0x1
100a705d8:     	str	x8, [x23]
100a705dc:     	b.eq	0x100a70840 <_impl_backend$services$director_camera_route_service$$$function__5_read+0x558>
100a705e0:     	cbz	x24, 0x100a705f4 <_impl_backend$services$director_camera_route_service$$$function__5_read+0x30c>
100a705e4:     	ldr	x8, [x24]
100a705e8:     	subs	x8, x8, #0x1
100a705ec:     	str	x8, [x24]
100a705f0:     	b.eq	0x100a70858 <_impl_backend$services$director_camera_route_service$$$function__5_read+0x570>
100a705f4:     	ldr	q0, [sp, #0x20]
100a705f8:     	str	q0, [sp, #0xa0]
100a705fc:     	ldr	x23, [sp, #0x30]
100a70600:     	str	x23, [sp, #0xb0]
100a70604:     	cbz	x23, 0x100a704b0 <_impl_backend$services$director_camera_route_service$$$function__5_read+0x1c8>
100a70608:     	ldr	x8, [x23, #0x18]
100a7060c:     	cmp	x8, x22
100a70610:     	b.eq	0x100a70664 <_impl_backend$services$director_camera_route_service$$$function__5_read+0x37c>
100a70614:     	mov	x0, x22
100a70618:     	mov	x1, x26
100a7061c:     	bl	0x102443930 <_MAKE_TRACEBACK>
100a70620:     	str	x23, [x0, #0x10]
100a70624:     	ldr	x8, [x23]
100a70628:     	add	x8, x8, #0x1
100a7062c:     	str	x8, [x23]
100a70630:     	ldr	x8, [sp, #0xb0]
100a70634:     	cbz	x8, 0x100a70660 <_impl_backend$services$director_camera_route_service$$$function__5_read+0x378>
100a70638:     	ldr	x9, [x8]
100a7063c:     	subs	x9, x9, #0x1
100a70640:     	str	x9, [x8]
100a70644:     	b.ne	0x100a70660 <_impl_backend$services$director_camera_route_service$$$function__5_read+0x378>
100a70648:     	ldr	x9, [x8, #0x8]
100a7064c:     	ldr	x9, [x9, #0x30]
100a70650:     	mov	x23, x0
100a70654:     	mov	x0, x8
100a70658:     	blr	x9
100a7065c:     	mov	x0, x23
100a70660:     	str	x0, [sp, #0xb0]
100a70664:     	stp	x20, x19, [sp]
100a70668:     	adrp	x1, 0x102599000 <dyld_stub_binder+0x102599000>
100a7066c:     	add	x1, x1, #0x9e6
100a70670:     	mov	x0, x22
100a70674:     	bl	0x102408294 <_Nuitka_Frame_AttachLocals>
100a70678:     	ldr	x0, [x27, #0x680]
100a7067c:     	cmp	x22, x0
100a70680:     	b.ne	0x100a706a4 <_impl_backend$services$director_camera_route_service$$$function__5_read+0x3bc>
100a70684:     	ldr	x8, [x0]
100a70688:     	subs	x8, x8, #0x1
100a7068c:     	str	x8, [x0]
100a70690:     	b.ne	0x100a706a0 <_impl_backend$services$director_camera_route_service$$$function__5_read+0x3b8>
100a70694:     	ldr	x8, [x0, #0x8]
100a70698:     	ldr	x8, [x8, #0x30]
100a7069c:     	blr	x8
100a706a0:     	str	xzr, [x27, #0x680]
100a706a4:     	ldr	x8, [x21, #0x38]
100a706a8:     	ldr	x9, [x8, #0x8]
100a706ac:     	ldp	x22, x9, [x9, #0x28]
100a706b0:     	str	x9, [x8, #0x8]
100a706b4:     	mov	w8, #-0x1               ; =-1
100a706b8:     	str	w8, [x22, #0x40]
100a706bc:     	ldr	x0, [x22, #0x10]
100a706c0:     	cbz	x0, 0x100a706d8 <_impl_backend$services$director_camera_route_service$$$function__5_read+0x3f0>
100a706c4:     	str	xzr, [x22, #0x10]
100a706c8:     	ldr	x8, [x0]
100a706cc:     	subs	x8, x8, #0x1
100a706d0:     	str	x8, [x0]
100a706d4:     	b.eq	0x100a707cc <_impl_backend$services$director_camera_route_service$$$function__5_read+0x4e4>
100a706d8:     	ldr	x8, [x22]
100a706dc:     	subs	x8, x8, #0x1
100a706e0:     	str	x8, [x22]
100a706e4:     	b.eq	0x100a707e8 <_impl_backend$services$director_camera_route_service$$$function__5_read+0x500>
100a706e8:     	str	xzr, [x22, #0x88]
100a706ec:     	ldr	x8, [x20]
100a706f0:     	subs	x8, x8, #0x1
100a706f4:     	str	x8, [x20]
100a706f8:     	b.eq	0x100a7080c <_impl_backend$services$director_camera_route_service$$$function__5_read+0x524>
100a706fc:     	ldr	x8, [x19]
100a70700:     	subs	x8, x8, #0x1
100a70704:     	str	x8, [x19]
100a70708:     	b.eq	0x100a7082c <_impl_backend$services$director_camera_route_service$$$function__5_read+0x544>
100a7070c:     	ldr	x8, [sp, #0xb0]
100a70710:     	ldp	x0, x20, [x21, #0x60]
100a70714:     	ldr	x19, [x21, #0x70]
100a70718:     	ldr	q0, [sp, #0xa0]
100a7071c:     	str	q0, [x21, #0x60]
100a70720:     	str	x8, [x21, #0x70]
100a70724:     	cbz	x0, 0x100a70744 <_impl_backend$services$director_camera_route_service$$$function__5_read+0x45c>
100a70728:     	ldr	x8, [x0]
100a7072c:     	subs	x8, x8, #0x1
100a70730:     	str	x8, [x0]
100a70734:     	b.ne	0x100a70744 <_impl_backend$services$director_camera_route_service$$$function__5_read+0x45c>
100a70738:     	ldr	x8, [x0, #0x8]
100a7073c:     	ldr	x8, [x8, #0x30]
100a70740:     	blr	x8
100a70744:     	cbz	x20, 0x100a70768 <_impl_backend$services$director_camera_route_service$$$function__5_read+0x480>
100a70748:     	ldr	x8, [x20]
100a7074c:     	subs	x8, x8, #0x1
100a70750:     	str	x8, [x20]
100a70754:     	b.ne	0x100a70768 <_impl_backend$services$director_camera_route_service$$$function__5_read+0x480>
100a70758:     	ldr	x8, [x20, #0x8]
100a7075c:     	ldr	x8, [x8, #0x30]
100a70760:     	mov	x0, x20
100a70764:     	blr	x8
100a70768:     	mov	x26, #0x0               ; =0
100a7076c:     	cbz	x19, 0x100a70790 <_impl_backend$services$director_camera_route_service$$$function__5_read+0x4a8>
100a70770:     	ldr	x8, [x19]
100a70774:     	subs	x8, x8, #0x1
100a70778:     	str	x8, [x19]
100a7077c:     	b.ne	0x100a70790 <_impl_backend$services$director_camera_route_service$$$function__5_read+0x4a8>
100a70780:     	ldr	x8, [x19, #0x8]
100a70784:     	ldr	x8, [x8, #0x30]
100a70788:     	mov	x0, x19
100a7078c:     	blr	x8
100a70790:     	ldur	x8, [x29, #-0x60]
100a70794:     	adrp	x9, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100a70798:     	ldr	x9, [x9, #0x10]
100a7079c:     	ldr	x9, [x9]
100a707a0:     	cmp	x9, x8
100a707a4:     	b.ne	0x100a717c8 <_impl_backend$services$director_camera_route_service$$$function__5_read+0x14e0>
100a707a8:     	mov	x0, x26
100a707ac:     	ldp	x29, x30, [sp, #0x160]
100a707b0:     	ldp	x20, x19, [sp, #0x150]
100a707b4:     	ldp	x22, x21, [sp, #0x140]
100a707b8:     	ldp	x24, x23, [sp, #0x130]
100a707bc:     	ldp	x26, x25, [sp, #0x120]
100a707c0:     	ldp	x28, x27, [sp, #0x110]
100a707c4:     	add	sp, sp, #0x170
100a707c8:     	ret
100a707cc:     	ldr	x8, [x0, #0x8]
100a707d0:     	ldr	x8, [x8, #0x30]
100a707d4:     	blr	x8
100a707d8:     	ldr	x8, [x22]
100a707dc:     	subs	x8, x8, #0x1
100a707e0:     	str	x8, [x22]
100a707e4:     	b.ne	0x100a706e8 <_impl_backend$services$director_camera_route_service$$$function__5_read+0x400>
100a707e8:     	ldr	x8, [x22, #0x8]
100a707ec:     	ldr	x8, [x8, #0x30]
100a707f0:     	mov	x0, x22
100a707f4:     	blr	x8
100a707f8:     	str	xzr, [x22, #0x88]
100a707fc:     	ldr	x8, [x20]
100a70800:     	subs	x8, x8, #0x1
100a70804:     	str	x8, [x20]
100a70808:     	b.ne	0x100a706fc <_impl_backend$services$director_camera_route_service$$$function__5_read+0x414>
100a7080c:     	ldr	x8, [x20, #0x8]
100a70810:     	ldr	x8, [x8, #0x30]
100a70814:     	mov	x0, x20
100a70818:     	blr	x8
100a7081c:     	ldr	x8, [x19]
100a70820:     	subs	x8, x8, #0x1
100a70824:     	str	x8, [x19]
100a70828:     	b.ne	0x100a7070c <_impl_backend$services$director_camera_route_service$$$function__5_read+0x424>
100a7082c:     	ldr	x8, [x19, #0x8]
100a70830:     	ldr	x8, [x8, #0x30]
100a70834:     	mov	x0, x19
100a70838:     	blr	x8
100a7083c:     	b	0x100a7070c <_impl_backend$services$director_camera_route_service$$$function__5_read+0x424>
100a70840:     	ldr	x8, [x23, #0x8]
100a70844:     	ldr	x8, [x8, #0x30]
100a70848:     	mov	x0, x23
100a7084c:     	blr	x8
100a70850:     	cbnz	x24, 0x100a705e4 <_impl_backend$services$director_camera_route_service$$$function__5_read+0x2fc>
100a70854:     	b	0x100a705f4 <_impl_backend$services$director_camera_route_service$$$function__5_read+0x30c>
100a70858:     	ldr	x8, [x24, #0x8]
100a7085c:     	ldr	x8, [x8, #0x30]
100a70860:     	mov	x0, x24
100a70864:     	blr	x8
100a70868:     	ldr	q0, [sp, #0x20]
100a7086c:     	str	q0, [sp, #0xa0]
100a70870:     	ldr	x23, [sp, #0x30]
100a70874:     	str	x23, [sp, #0xb0]
100a70878:     	cbnz	x23, 0x100a70608 <_impl_backend$services$director_camera_route_service$$$function__5_read+0x320>
100a7087c:     	b	0x100a704b0 <_impl_backend$services$director_camera_route_service$$$function__5_read+0x1c8>
100a70880:     	ldr	x9, [x8, #0x70]
100a70884:     	cbz	x9, 0x100a708a0 <_impl_backend$services$director_camera_route_service$$$function__5_read+0x5b8>
100a70888:     	ldr	x9, [x9]
100a7088c:     	cbz	x9, 0x100a708a0 <_impl_backend$services$director_camera_route_service$$$function__5_read+0x5b8>
100a70890:     	mov	x28, x27
100a70894:     	mov	x27, x0
100a70898:     	blr	x9
100a7089c:     	b	0x100a708bc <_impl_backend$services$director_camera_route_service$$$function__5_read+0x5d4>
100a708a0:     	ldr	x8, [x8, #0x68]
100a708a4:     	cbz	x8, 0x100a708cc <_impl_backend$services$director_camera_route_service$$$function__5_read+0x5e4>
100a708a8:     	ldr	x8, [x8]
100a708ac:     	cbz	x8, 0x100a708cc <_impl_backend$services$director_camera_route_service$$$function__5_read+0x5e4>
100a708b0:     	mov	x28, x27
100a708b4:     	mov	x27, x0
100a708b8:     	blr	x8
100a708bc:     	cmp	x0, #0x0
100a708c0:     	b.le	0x100a709bc <_impl_backend$services$director_camera_route_service$$$function__5_read+0x6d4>
100a708c4:     	mov	w26, #0x1               ; =1
100a708c8:     	b	0x100a709c0 <_impl_backend$services$director_camera_route_service$$$function__5_read+0x6d8>
100a708cc:     	mov	w26, #0x1               ; =1
100a708d0:     	ldr	x8, [x0]
100a708d4:     	subs	x8, x8, #0x1
100a708d8:     	str	x8, [x0]
100a708dc:     	b.ne	0x100a708ec <_impl_backend$services$director_camera_route_service$$$function__5_read+0x604>
100a708e0:     	ldr	x8, [x0, #0x8]
100a708e4:     	ldr	x8, [x8, #0x30]
100a708e8:     	blr	x8
100a708ec:     	cbz	w26, 0x100a70cbc <_impl_backend$services$director_camera_route_service$$$function__5_read+0x9d4>
100a708f0:     	cmn	w26, #0x1
100a708f4:     	b.eq	0x100a70c9c <_impl_backend$services$director_camera_route_service$$$function__5_read+0x9b4>
100a708f8:     	bl	0x100a66438 <_module_var_accessor_backend$services$director_camera_route_service$time>
100a708fc:     	cbz	x0, 0x100a71488 <_impl_backend$services$director_camera_route_service$$$function__5_read+0x11a0>
100a70900:     	mov	x1, x0
100a70904:     	mov	w8, #0x85               ; =133
100a70908:     	str	w8, [x22, #0x28]
100a7090c:     	adrp	x8, 0x102610000 <__MergedGlobals.103+0x340>
100a70910:     	ldr	x2, [x8, #0x708]
100a70914:     	mov	x0, x21
100a70918:     	bl	0x1025753f4 <_CALL_METHOD_NO_ARGS>
100a7091c:     	cbz	x0, 0x100a70c9c <_impl_backend$services$director_camera_route_service$$$function__5_read+0x9b4>
100a70920:     	mov	x26, x0
100a70924:     	adrp	x8, 0x102610000 <__MergedGlobals.103+0x340>
100a70928:     	ldr	x2, [x8, #0x6d8]
100a7092c:     	mov	x0, x21
100a70930:     	mov	x1, x20
100a70934:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
100a70938:     	cbz	x0, 0x100a709dc <_impl_backend$services$director_camera_route_service$$$function__5_read+0x6f4>
100a7093c:     	mov	x28, x0
100a70940:     	adrp	x8, 0x102610000 <__MergedGlobals.103+0x340>
100a70944:     	ldr	x2, [x8, #0x710]
100a70948:     	mov	x0, x21
100a7094c:     	mov	x1, x28
100a70950:     	bl	0x100a6655c <_LOOKUP_SUBSCRIPT>
100a70954:     	mov	x27, x0
100a70958:     	ldr	x8, [x28]
100a7095c:     	subs	x8, x8, #0x1
100a70960:     	str	x8, [x28]
100a70964:     	b.ne	0x100a70978 <_impl_backend$services$director_camera_route_service$$$function__5_read+0x690>
100a70968:     	ldr	x8, [x28, #0x8]
100a7096c:     	ldr	x8, [x8, #0x30]
100a70970:     	mov	x0, x28
100a70974:     	blr	x8
100a70978:     	cbz	x27, 0x100a70a18 <_impl_backend$services$director_camera_route_service$$$function__5_read+0x730>
100a7097c:     	mov	x0, x26
100a70980:     	mov	x1, x27
100a70984:     	bl	0x102585120 <_RICH_COMPARE_GE_NBOOL_OBJECT_OBJECT>
100a70988:     	mov	x28, x0
100a7098c:     	ldr	x8, [x26]
100a70990:     	subs	x8, x8, #0x1
100a70994:     	str	x8, [x26]
100a70998:     	b.eq	0x100a70a5c <_impl_backend$services$director_camera_route_service$$$function__5_read+0x774>
100a7099c:     	ldr	x8, [x27]
100a709a0:     	subs	x8, x8, #0x1
100a709a4:     	str	x8, [x27]
100a709a8:     	b.eq	0x100a70a7c <_impl_backend$services$director_camera_route_service$$$function__5_read+0x794>
100a709ac:     	cmp	w28, #0x1
100a709b0:     	adrp	x27, 0x102610000 <__MergedGlobals.103+0x340>
100a709b4:     	b.ne	0x100a70a98 <_impl_backend$services$director_camera_route_service$$$function__5_read+0x7b0>
100a709b8:     	b	0x100a70cbc <_impl_backend$services$director_camera_route_service$$$function__5_read+0x9d4>
100a709bc:     	csetm	w26, ne
100a709c0:     	mov	x0, x27
100a709c4:     	mov	x27, x28
100a709c8:     	ldr	x8, [x0]
100a709cc:     	subs	x8, x8, #0x1
100a709d0:     	str	x8, [x0]
100a709d4:     	b.ne	0x100a708ec <_impl_backend$services$director_camera_route_service$$$function__5_read+0x604>
100a709d8:     	b	0x100a708e0 <_impl_backend$services$director_camera_route_service$$$function__5_read+0x5f8>
100a709dc:     	ldr	q0, [x21, #0x60]
100a709e0:     	str	q0, [sp, #0xa0]
100a709e4:     	ldr	x8, [x21, #0x70]
100a709e8:     	str	x8, [sp, #0xb0]
100a709ec:     	stp	xzr, xzr, [x21, #0x68]
100a709f0:     	str	xzr, [x21, #0x60]
100a709f4:     	ldr	x8, [x26]
100a709f8:     	subs	x8, x8, #0x1
100a709fc:     	str	x8, [x26]
100a70a00:     	b.ne	0x100a70cb4 <_impl_backend$services$director_camera_route_service$$$function__5_read+0x9cc>
100a70a04:     	ldr	x8, [x26, #0x8]
100a70a08:     	ldr	x8, [x8, #0x30]
100a70a0c:     	mov	x0, x26
100a70a10:     	blr	x8
100a70a14:     	b	0x100a70cb4 <_impl_backend$services$director_camera_route_service$$$function__5_read+0x9cc>
100a70a18:     	ldr	q0, [x21, #0x60]
100a70a1c:     	str	q0, [sp, #0xa0]
100a70a20:     	ldr	x8, [x21, #0x70]
100a70a24:     	str	x8, [sp, #0xb0]
100a70a28:     	stp	xzr, xzr, [x21, #0x68]
100a70a2c:     	str	xzr, [x21, #0x60]
100a70a30:     	ldr	x8, [x26]
100a70a34:     	subs	x8, x8, #0x1
100a70a38:     	str	x8, [x26]
100a70a3c:     	b.ne	0x100a70a50 <_impl_backend$services$director_camera_route_service$$$function__5_read+0x768>
100a70a40:     	ldr	x8, [x26, #0x8]
100a70a44:     	ldr	x8, [x8, #0x30]
100a70a48:     	mov	x0, x26
100a70a4c:     	blr	x8
100a70a50:     	mov	w1, #0x85               ; =133
100a70a54:     	adrp	x27, 0x102610000 <__MergedGlobals.103+0x340>
100a70a58:     	b	0x100a70cf4 <_impl_backend$services$director_camera_route_service$$$function__5_read+0xa0c>
100a70a5c:     	ldr	x8, [x26, #0x8]
100a70a60:     	ldr	x8, [x8, #0x30]
100a70a64:     	mov	x0, x26
100a70a68:     	blr	x8
100a70a6c:     	ldr	x8, [x27]
100a70a70:     	subs	x8, x8, #0x1
100a70a74:     	str	x8, [x27]
100a70a78:     	b.ne	0x100a709ac <_impl_backend$services$director_camera_route_service$$$function__5_read+0x6c4>
100a70a7c:     	ldr	x8, [x27, #0x8]
100a70a80:     	ldr	x8, [x8, #0x30]
100a70a84:     	mov	x0, x27
100a70a88:     	blr	x8
100a70a8c:     	cmp	w28, #0x1
100a70a90:     	adrp	x27, 0x102610000 <__MergedGlobals.103+0x340>
100a70a94:     	b.eq	0x100a70cbc <_impl_backend$services$director_camera_route_service$$$function__5_read+0x9d4>
100a70a98:     	cmn	w28, #0x1
100a70a9c:     	b.eq	0x100a70c9c <_impl_backend$services$director_camera_route_service$$$function__5_read+0x9b4>
100a70aa0:     	bl	0x100a667c4 <_module_var_accessor_backend$services$director_camera_route_service$hmac>
100a70aa4:     	cbz	x0, 0x100a717bc <_impl_backend$services$director_camera_route_service$$$function__5_read+0x14d4>
100a70aa8:     	mov	x1, x0
100a70aac:     	adrp	x8, 0x102610000 <__MergedGlobals.103+0x340>
100a70ab0:     	ldr	x2, [x8, #0x720]
100a70ab4:     	mov	x0, x21
100a70ab8:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
100a70abc:     	cbz	x0, 0x100a70c9c <_impl_backend$services$director_camera_route_service$$$function__5_read+0x9b4>
100a70ac0:     	mov	x27, x0
100a70ac4:     	mov	x0, x19
100a70ac8:     	bl	0x10256f3f4 <_BUILTIN_UNICODE1>
100a70acc:     	cbz	x0, 0x100a70bd0 <_impl_backend$services$director_camera_route_service$$$function__5_read+0x8e8>
100a70ad0:     	mov	x26, x0
100a70ad4:     	adrp	x8, 0x102610000 <__MergedGlobals.103+0x340>
100a70ad8:     	ldr	x2, [x8, #0x6d8]
100a70adc:     	mov	x0, x21
100a70ae0:     	mov	x1, x20
100a70ae4:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
100a70ae8:     	cbz	x0, 0x100a70b94 <_impl_backend$services$director_camera_route_service$$$function__5_read+0x8ac>
100a70aec:     	mov	x28, x0
100a70af0:     	adrp	x8, 0x102610000 <__MergedGlobals.103+0x340>
100a70af4:     	ldr	x2, [x8, #0x990]
100a70af8:     	mov	x0, x21
100a70afc:     	mov	x1, x28
100a70b00:     	bl	0x100a6655c <_LOOKUP_SUBSCRIPT>
100a70b04:     	ldr	x8, [x28]
100a70b08:     	subs	x8, x8, #0x1
100a70b0c:     	str	x8, [x28]
100a70b10:     	b.ne	0x100a70b2c <_impl_backend$services$director_camera_route_service$$$function__5_read+0x844>
100a70b14:     	ldr	x8, [x28, #0x8]
100a70b18:     	ldr	x8, [x8, #0x30]
100a70b1c:     	str	x0, [sp, #0x18]
100a70b20:     	mov	x0, x28
100a70b24:     	blr	x8
100a70b28:     	ldr	x0, [sp, #0x18]
100a70b2c:     	cbz	x0, 0x100a70b94 <_impl_backend$services$director_camera_route_service$$$function__5_read+0x8ac>
100a70b30:     	mov	w8, #0x85               ; =133
100a70b34:     	str	w8, [x22, #0x28]
100a70b38:     	stp	x26, x0, [x29, #-0x80]
100a70b3c:     	mov	x28, x0
100a70b40:     	sub	x2, x29, #0x80
100a70b44:     	mov	x0, x21
100a70b48:     	mov	x1, x27
100a70b4c:     	bl	0x10256ac34 <_CALL_FUNCTION_WITH_ARGS2>
100a70b50:     	str	x0, [sp, #0x18]
100a70b54:     	ldr	x8, [x27]
100a70b58:     	subs	x8, x8, #0x1
100a70b5c:     	str	x8, [x27]
100a70b60:     	b.eq	0x100a70c08 <_impl_backend$services$director_camera_route_service$$$function__5_read+0x920>
100a70b64:     	ldr	x8, [x26]
100a70b68:     	subs	x8, x8, #0x1
100a70b6c:     	str	x8, [x26]
100a70b70:     	b.eq	0x100a70c28 <_impl_backend$services$director_camera_route_service$$$function__5_read+0x940>
100a70b74:     	ldr	x8, [x28]
100a70b78:     	subs	x8, x8, #0x1
100a70b7c:     	str	x8, [x28]
100a70b80:     	adrp	x27, 0x102610000 <__MergedGlobals.103+0x340>
100a70b84:     	b.eq	0x100a70c4c <_impl_backend$services$director_camera_route_service$$$function__5_read+0x964>
100a70b88:     	ldr	x28, [sp, #0x18]
100a70b8c:     	cbnz	x28, 0x100a70c64 <_impl_backend$services$director_camera_route_service$$$function__5_read+0x97c>
100a70b90:     	b	0x100a70c9c <_impl_backend$services$director_camera_route_service$$$function__5_read+0x9b4>
100a70b94:     	ldr	q0, [x21, #0x60]
100a70b98:     	str	q0, [sp, #0xa0]
100a70b9c:     	ldr	x8, [x21, #0x70]
100a70ba0:     	str	x8, [sp, #0xb0]
100a70ba4:     	stp	xzr, xzr, [x21, #0x68]
100a70ba8:     	str	xzr, [x21, #0x60]
100a70bac:     	ldr	x8, [x27]
100a70bb0:     	subs	x8, x8, #0x1
100a70bb4:     	str	x8, [x27]
100a70bb8:     	b.ne	0x100a70a30 <_impl_backend$services$director_camera_route_service$$$function__5_read+0x748>
100a70bbc:     	ldr	x8, [x27, #0x8]
100a70bc0:     	ldr	x8, [x8, #0x30]
100a70bc4:     	mov	x0, x27
100a70bc8:     	blr	x8
100a70bcc:     	b	0x100a70a30 <_impl_backend$services$director_camera_route_service$$$function__5_read+0x748>
100a70bd0:     	ldr	q0, [x21, #0x60]
100a70bd4:     	str	q0, [sp, #0xa0]
100a70bd8:     	ldr	x8, [x21, #0x70]
100a70bdc:     	str	x8, [sp, #0xb0]
100a70be0:     	stp	xzr, xzr, [x21, #0x68]
100a70be4:     	str	xzr, [x21, #0x60]
100a70be8:     	ldr	x8, [x27]
100a70bec:     	subs	x8, x8, #0x1
100a70bf0:     	str	x8, [x27]
100a70bf4:     	b.ne	0x100a70a50 <_impl_backend$services$director_camera_route_service$$$function__5_read+0x768>
100a70bf8:     	ldr	x8, [x27, #0x8]
100a70bfc:     	ldr	x8, [x8, #0x30]
100a70c00:     	mov	x0, x27
100a70c04:     	b	0x100a70a4c <_impl_backend$services$director_camera_route_service$$$function__5_read+0x764>
100a70c08:     	ldr	x8, [x27, #0x8]
100a70c0c:     	ldr	x8, [x8, #0x30]
100a70c10:     	mov	x0, x27
100a70c14:     	blr	x8
100a70c18:     	ldr	x8, [x26]
100a70c1c:     	subs	x8, x8, #0x1
100a70c20:     	str	x8, [x26]
100a70c24:     	b.ne	0x100a70b74 <_impl_backend$services$director_camera_route_service$$$function__5_read+0x88c>
100a70c28:     	ldr	x8, [x26, #0x8]
100a70c2c:     	ldr	x8, [x8, #0x30]
100a70c30:     	mov	x0, x26
100a70c34:     	blr	x8
100a70c38:     	ldr	x8, [x28]
100a70c3c:     	subs	x8, x8, #0x1
100a70c40:     	str	x8, [x28]
100a70c44:     	adrp	x27, 0x102610000 <__MergedGlobals.103+0x340>
100a70c48:     	b.ne	0x100a70b88 <_impl_backend$services$director_camera_route_service$$$function__5_read+0x8a0>
100a70c4c:     	mov	x0, x28
100a70c50:     	ldr	x8, [x28, #0x8]
100a70c54:     	ldr	x8, [x8, #0x30]
100a70c58:     	blr	x8
100a70c5c:     	ldr	x28, [sp, #0x18]
100a70c60:     	cbz	x28, 0x100a70c9c <_impl_backend$services$director_camera_route_service$$$function__5_read+0x9b4>
100a70c64:     	mov	x0, x28
100a70c68:     	bl	0x100a66378 <_CHECK_IF_TRUE>
100a70c6c:     	mov	x26, x0
100a70c70:     	ldr	x8, [x28]
100a70c74:     	subs	x8, x8, #0x1
100a70c78:     	str	x8, [x28]
100a70c7c:     	b.ne	0x100a70c90 <_impl_backend$services$director_camera_route_service$$$function__5_read+0x9a8>
100a70c80:     	ldr	x8, [x28, #0x8]
100a70c84:     	ldr	x8, [x8, #0x30]
100a70c88:     	mov	x0, x28
100a70c8c:     	blr	x8
100a70c90:     	cbz	w26, 0x100a70cbc <_impl_backend$services$director_camera_route_service$$$function__5_read+0x9d4>
100a70c94:     	cmn	w26, #0x1
100a70c98:     	b.ne	0x100a71114 <_impl_backend$services$director_camera_route_service$$$function__5_read+0xe2c>
100a70c9c:     	ldr	q0, [x21, #0x60]
100a70ca0:     	str	q0, [sp, #0xa0]
100a70ca4:     	ldr	x8, [x21, #0x70]
100a70ca8:     	str	x8, [sp, #0xb0]
100a70cac:     	stp	xzr, xzr, [x21, #0x68]
100a70cb0:     	str	xzr, [x21, #0x60]
100a70cb4:     	mov	w1, #0x85               ; =133
100a70cb8:     	b	0x100a70cf4 <_impl_backend$services$director_camera_route_service$$$function__5_read+0xa0c>
100a70cbc:     	adrp	x8, 0x102610000 <__MergedGlobals.103+0x340>
100a70cc0:     	ldr	x2, [x8, #0x730]
100a70cc4:     	mov	w8, #0x86               ; =134
100a70cc8:     	str	w8, [x22, #0x28]
100a70ccc:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100a70cd0:     	ldr	x8, [x8, #0x170]
100a70cd4:     	ldr	x1, [x8]
100a70cd8:     	mov	x0, x21
100a70cdc:     	bl	0x10256a528 <_CALL_FUNCTION_WITH_SINGLE_ARG>
100a70ce0:     	str	x0, [sp, #0xa0]
100a70ce4:     	add	x1, sp, #0xa0
100a70ce8:     	mov	x0, x21
100a70cec:     	bl	0x102413e7c <_RAISE_EXCEPTION_WITH_TYPE>
100a70cf0:     	mov	w1, #0x86               ; =134
100a70cf4:     	ldr	q0, [sp, #0xa0]
100a70cf8:     	str	q0, [sp, #0x60]
100a70cfc:     	ldr	x8, [sp, #0xb0]
100a70d00:     	str	x8, [sp, #0x70]
100a70d04:     	stp	xzr, xzr, [sp, #0xa8]
100a70d08:     	str	xzr, [sp, #0xa0]
100a70d0c:     	ldr	x28, [x21, #0x140]
100a70d10:     	cbz	x28, 0x100a70d20 <_impl_backend$services$director_camera_route_service$$$function__5_read+0xa38>
100a70d14:     	ldr	x8, [x28]
100a70d18:     	add	x8, x8, #0x1
100a70d1c:     	str	x8, [x28]
100a70d20:     	ldr	x26, [sp, #0x70]
100a70d24:     	mov	x0, x22
100a70d28:     	bl	0x102443930 <_MAKE_TRACEBACK>
100a70d2c:     	cbz	x26, 0x100a70d40 <_impl_backend$services$director_camera_route_service$$$function__5_read+0xa58>
100a70d30:     	str	x26, [x0, #0x10]
100a70d34:     	ldr	x8, [x26]
100a70d38:     	add	x8, x8, #0x1
100a70d3c:     	str	x8, [x26]
100a70d40:     	ldr	x8, [sp, #0x70]
100a70d44:     	cbz	x8, 0x100a70d70 <_impl_backend$services$director_camera_route_service$$$function__5_read+0xa88>
100a70d48:     	ldr	x9, [x8]
100a70d4c:     	subs	x9, x9, #0x1
100a70d50:     	str	x9, [x8]
100a70d54:     	b.ne	0x100a70d70 <_impl_backend$services$director_camera_route_service$$$function__5_read+0xa88>
100a70d58:     	ldr	x9, [x8, #0x8]
100a70d5c:     	ldr	x9, [x9, #0x30]
100a70d60:     	mov	x26, x0
100a70d64:     	mov	x0, x8
100a70d68:     	blr	x9
100a70d6c:     	mov	x0, x26
100a70d70:     	str	x0, [sp, #0x70]
100a70d74:     	add	x1, sp, #0x60
100a70d78:     	mov	x0, x21
100a70d7c:     	bl	0x100a66f9c <_PUBLISH_CURRENT_EXCEPTION>
100a70d80:     	ldr	x8, [x21, #0x140]
100a70d84:     	ldr	x1, [x8, #0x8]
100a70d88:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100a70d8c:     	ldr	x8, [x8, #0xc0]
100a70d90:     	ldr	x2, [x8]
100a70d94:     	mov	x0, x21
100a70d98:     	bl	0x100a670dc <_EXCEPTION_MATCH_BOOL>
100a70d9c:     	str	w0, [sp, #0x18]
100a70da0:     	cbz	w0, 0x100a70e34 <_impl_backend$services$director_camera_route_service$$$function__5_read+0xb4c>
100a70da4:     	ldr	x8, [x21, #0x140]
100a70da8:     	ldr	x9, [x8, #0x8]
100a70dac:     	ldr	x10, [x8, #0x28]
100a70db0:     	adrp	x26, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100a70db4:     	ldr	x26, [x26, #0x388]
100a70db8:     	cmp	x10, #0x0
100a70dbc:     	csel	x10, x26, x10, eq
100a70dc0:     	mov	w11, #0x84              ; =132
100a70dc4:     	str	w11, [x22, #0x28]
100a70dc8:     	stp	x9, x8, [x29, #-0xa0]
100a70dcc:     	stur	x10, [x29, #-0x90]
100a70dd0:     	sub	x2, x29, #0xa0
100a70dd4:     	mov	x0, x21
100a70dd8:     	mov	x1, x24
100a70ddc:     	bl	0x10256b2c0 <_CALL_FUNCTION_WITH_ARGS3>
100a70de0:     	cbz	x0, 0x100a70e54 <_impl_backend$services$director_camera_route_service$$$function__5_read+0xb6c>
100a70de4:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100a70de8:     	ldr	x8, [x8, #0x3a0]
100a70dec:     	cmp	x0, x8
100a70df0:     	b.eq	0x100a70eb8 <_impl_backend$services$director_camera_route_service$$$function__5_read+0xbd0>
100a70df4:     	mov	w27, #0x0               ; =0
100a70df8:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100a70dfc:     	ldr	x8, [x8, #0x380]
100a70e00:     	cmp	x0, x8
100a70e04:     	b.eq	0x100a70ebc <_impl_backend$services$director_camera_route_service$$$function__5_read+0xbd4>
100a70e08:     	cmp	x0, x26
100a70e0c:     	b.eq	0x100a70ebc <_impl_backend$services$director_camera_route_service$$$function__5_read+0xbd4>
100a70e10:     	ldr	x8, [x0, #0x8]
100a70e14:     	ldr	x9, [x8, #0x60]
100a70e18:     	cbz	x9, 0x100a70e74 <_impl_backend$services$director_camera_route_service$$$function__5_read+0xb8c>
100a70e1c:     	ldr	x9, [x9, #0x48]
100a70e20:     	cbz	x9, 0x100a70e74 <_impl_backend$services$director_camera_route_service$$$function__5_read+0xb8c>
100a70e24:     	str	x0, [sp, #0x10]
100a70e28:     	blr	x9
100a70e2c:     	sxtw	x0, w0
100a70e30:     	b	0x100a70ea8 <_impl_backend$services$director_camera_route_service$$$function__5_read+0xbc0>
100a70e34:     	add	x1, sp, #0xa0
100a70e38:     	mov	x0, x21
100a70e3c:     	bl	0x10241475c <_RERAISE_EXCEPTION>
100a70e40:     	tbz	w0, #0x0, 0x100a71478 <_impl_backend$services$director_camera_route_service$$$function__5_read+0x1190>
100a70e44:     	mov	w26, #0x0               ; =0
100a70e48:     	ldr	x8, [sp, #0xb0]
100a70e4c:     	cbnz	x8, 0x100a70f28 <_impl_backend$services$director_camera_route_service$$$function__5_read+0xc40>
100a70e50:     	b	0x100a70f3c <_impl_backend$services$director_camera_route_service$$$function__5_read+0xc54>
100a70e54:     	ldr	q0, [x21, #0x60]
100a70e58:     	str	q0, [sp, #0xa0]
100a70e5c:     	ldr	x8, [x21, #0x70]
100a70e60:     	str	x8, [sp, #0xb0]
100a70e64:     	stp	xzr, xzr, [x21, #0x68]
100a70e68:     	str	xzr, [x21, #0x60]
100a70e6c:     	mov	w26, #0x84              ; =132
100a70e70:     	b	0x100a70f3c <_impl_backend$services$director_camera_route_service$$$function__5_read+0xc54>
100a70e74:     	ldr	x9, [x8, #0x70]
100a70e78:     	cbz	x9, 0x100a70e90 <_impl_backend$services$director_camera_route_service$$$function__5_read+0xba8>
100a70e7c:     	ldr	x9, [x9]
100a70e80:     	cbz	x9, 0x100a70e90 <_impl_backend$services$director_camera_route_service$$$function__5_read+0xba8>
100a70e84:     	str	x0, [sp, #0x10]
100a70e88:     	blr	x9
100a70e8c:     	b	0x100a70ea8 <_impl_backend$services$director_camera_route_service$$$function__5_read+0xbc0>
100a70e90:     	ldr	x8, [x8, #0x68]
100a70e94:     	cbz	x8, 0x100a70eb8 <_impl_backend$services$director_camera_route_service$$$function__5_read+0xbd0>
100a70e98:     	ldr	x8, [x8]
100a70e9c:     	cbz	x8, 0x100a70eb8 <_impl_backend$services$director_camera_route_service$$$function__5_read+0xbd0>
100a70ea0:     	str	x0, [sp, #0x10]
100a70ea4:     	blr	x8
100a70ea8:     	cmp	x0, #0x0
100a70eac:     	b.le	0x100a710f8 <_impl_backend$services$director_camera_route_service$$$function__5_read+0xe10>
100a70eb0:     	mov	w27, #0x1               ; =1
100a70eb4:     	b	0x100a710fc <_impl_backend$services$director_camera_route_service$$$function__5_read+0xe14>
100a70eb8:     	mov	w27, #0x1               ; =1
100a70ebc:     	ldr	x8, [x0]
100a70ec0:     	subs	x8, x8, #0x1
100a70ec4:     	str	x8, [x0]
100a70ec8:     	b.ne	0x100a70ed8 <_impl_backend$services$director_camera_route_service$$$function__5_read+0xbf0>
100a70ecc:     	ldr	x8, [x0, #0x8]
100a70ed0:     	ldr	x8, [x8, #0x30]
100a70ed4:     	blr	x8
100a70ed8:     	cbz	w27, 0x100a70f08 <_impl_backend$services$director_camera_route_service$$$function__5_read+0xc20>
100a70edc:     	cmn	w27, #0x1
100a70ee0:     	b.ne	0x100a70ff0 <_impl_backend$services$director_camera_route_service$$$function__5_read+0xd08>
100a70ee4:     	ldr	q0, [x21, #0x60]
100a70ee8:     	str	q0, [sp, #0xa0]
100a70eec:     	ldr	x8, [x21, #0x70]
100a70ef0:     	str	x8, [sp, #0xb0]
100a70ef4:     	stp	xzr, xzr, [x21, #0x68]
100a70ef8:     	str	xzr, [x21, #0x60]
100a70efc:     	mov	w26, #0x84              ; =132
100a70f00:     	adrp	x27, 0x102610000 <__MergedGlobals.103+0x340>
100a70f04:     	b	0x100a70f3c <_impl_backend$services$director_camera_route_service$$$function__5_read+0xc54>
100a70f08:     	add	x1, sp, #0xa0
100a70f0c:     	mov	x0, x21
100a70f10:     	bl	0x10241475c <_RERAISE_EXCEPTION>
100a70f14:     	tbz	w0, #0x0, 0x100a71614 <_impl_backend$services$director_camera_route_service$$$function__5_read+0x132c>
100a70f18:     	mov	w26, #0x0               ; =0
100a70f1c:     	adrp	x27, 0x102610000 <__MergedGlobals.103+0x340>
100a70f20:     	ldr	x8, [sp, #0xb0]
100a70f24:     	cbz	x8, 0x100a70f3c <_impl_backend$services$director_camera_route_service$$$function__5_read+0xc54>
100a70f28:     	ldr	x9, [x8, #0x18]
100a70f2c:     	cmp	x9, x22
100a70f30:     	b.ne	0x100a70f3c <_impl_backend$services$director_camera_route_service$$$function__5_read+0xc54>
100a70f34:     	ldr	w8, [x8, #0x24]
100a70f38:     	str	w8, [x22, #0x28]
100a70f3c:     	ldr	q0, [sp, #0xa0]
100a70f40:     	stur	q0, [x29, #-0xa0]
100a70f44:     	ldr	x8, [sp, #0xb0]
100a70f48:     	stur	x8, [x29, #-0x90]
100a70f4c:     	stp	xzr, xzr, [sp, #0xa8]
100a70f50:     	str	xzr, [sp, #0xa0]
100a70f54:     	ldr	x0, [x21, #0x140]
100a70f58:     	str	x28, [x21, #0x140]
100a70f5c:     	cbz	x0, 0x100a70f7c <_impl_backend$services$director_camera_route_service$$$function__5_read+0xc94>
100a70f60:     	ldr	x8, [x0]
100a70f64:     	subs	x8, x8, #0x1
100a70f68:     	str	x8, [x0]
100a70f6c:     	b.ne	0x100a70f7c <_impl_backend$services$director_camera_route_service$$$function__5_read+0xc94>
100a70f70:     	ldr	x8, [x0, #0x8]
100a70f74:     	ldr	x8, [x8, #0x30]
100a70f78:     	blr	x8
100a70f7c:     	ldur	q0, [x29, #-0xa0]
100a70f80:     	str	q0, [sp, #0x40]
100a70f84:     	ldur	x8, [x29, #-0x90]
100a70f88:     	str	x8, [sp, #0x50]
100a70f8c:     	stp	xzr, xzr, [sp, #0xa8]
100a70f90:     	str	xzr, [sp, #0xa0]
100a70f94:     	ldr	w8, [sp, #0x18]
100a70f98:     	cbz	w8, 0x100a70fb0 <_impl_backend$services$director_camera_route_service$$$function__5_read+0xcc8>
100a70f9c:     	ldur	q0, [x29, #-0xa0]
100a70fa0:     	str	q0, [sp, #0xa0]
100a70fa4:     	ldur	x8, [x29, #-0x90]
100a70fa8:     	str	x8, [sp, #0xb0]
100a70fac:     	b	0x100a70594 <_impl_backend$services$director_camera_route_service$$$function__5_read+0x2ac>
100a70fb0:     	mov	w8, #0x84               ; =132
100a70fb4:     	str	w8, [x22, #0x28]
100a70fb8:     	adrp	x8, 0x102610000 <__MergedGlobals.103+0x340>
100a70fbc:     	ldr	x2, [x8, #0x7a0]
100a70fc0:     	mov	x0, x21
100a70fc4:     	mov	x1, x24
100a70fc8:     	bl	0x102570d5c <_CALL_FUNCTION_WITH_POS_ARGS3>
100a70fcc:     	cbz	x0, 0x100a71080 <_impl_backend$services$director_camera_route_service$$$function__5_read+0xd98>
100a70fd0:     	ldr	x8, [x0]
100a70fd4:     	subs	x8, x8, #0x1
100a70fd8:     	str	x8, [x0]
100a70fdc:     	b.ne	0x100a70f9c <_impl_backend$services$director_camera_route_service$$$function__5_read+0xcb4>
100a70fe0:     	ldr	x8, [x0, #0x8]
100a70fe4:     	ldr	x8, [x8, #0x30]
100a70fe8:     	blr	x8
100a70fec:     	b	0x100a70f9c <_impl_backend$services$director_camera_route_service$$$function__5_read+0xcb4>
100a70ff0:     	ldr	x0, [x21, #0x140]
100a70ff4:     	str	x28, [x21, #0x140]
100a70ff8:     	cbz	x0, 0x100a71018 <_impl_backend$services$director_camera_route_service$$$function__5_read+0xd30>
100a70ffc:     	ldr	x8, [x0]
100a71000:     	subs	x8, x8, #0x1
100a71004:     	str	x8, [x0]
100a71008:     	b.ne	0x100a71018 <_impl_backend$services$director_camera_route_service$$$function__5_read+0xd30>
100a7100c:     	ldr	x8, [x0, #0x8]
100a71010:     	ldr	x8, [x8, #0x30]
100a71014:     	blr	x8
100a71018:     	ldr	x0, [x21, #0x38]
100a7101c:     	bl	0x100a63b30 <_popFrameStack>
100a71020:     	ldr	x8, [x25]
100a71024:     	subs	x8, x8, #0x1
100a71028:     	str	x8, [x25]
100a7102c:     	b.eq	0x100a710a4 <_impl_backend$services$director_camera_route_service$$$function__5_read+0xdbc>
100a71030:     	ldr	x8, [x23]
100a71034:     	subs	x8, x8, #0x1
100a71038:     	str	x8, [x23]
100a7103c:     	b.eq	0x100a710c4 <_impl_backend$services$director_camera_route_service$$$function__5_read+0xddc>
100a71040:     	ldr	x8, [x24]
100a71044:     	subs	x8, x8, #0x1
100a71048:     	str	x8, [x24]
100a7104c:     	b.eq	0x100a710e4 <_impl_backend$services$director_camera_route_service$$$function__5_read+0xdfc>
100a71050:     	ldr	x8, [x26]
100a71054:     	add	x8, x8, #0x1
100a71058:     	str	x8, [x26]
100a7105c:     	ldr	x8, [x20]
100a71060:     	subs	x8, x8, #0x1
100a71064:     	str	x8, [x20]
100a71068:     	b.ne	0x100a70770 <_impl_backend$services$director_camera_route_service$$$function__5_read+0x488>
100a7106c:     	ldr	x8, [x20, #0x8]
100a71070:     	ldr	x8, [x8, #0x30]
100a71074:     	mov	x0, x20
100a71078:     	blr	x8
100a7107c:     	b	0x100a70770 <_impl_backend$services$director_camera_route_service$$$function__5_read+0x488>
100a71080:     	ldr	q0, [x21, #0x60]
100a71084:     	str	q0, [sp, #0xa0]
100a71088:     	ldr	x8, [x21, #0x70]
100a7108c:     	str	x8, [sp, #0xb0]
100a71090:     	stp	xzr, xzr, [x21, #0x68]
100a71094:     	str	xzr, [x21, #0x60]
100a71098:     	add	x0, sp, #0x40
100a7109c:     	bl	0x100a67210 <_RELEASE_ERROR_OCCURRED_STATE>
100a710a0:     	b	0x100a70590 <_impl_backend$services$director_camera_route_service$$$function__5_read+0x2a8>
100a710a4:     	ldr	x8, [x25, #0x8]
100a710a8:     	ldr	x8, [x8, #0x30]
100a710ac:     	mov	x0, x25
100a710b0:     	blr	x8
100a710b4:     	ldr	x8, [x23]
100a710b8:     	subs	x8, x8, #0x1
100a710bc:     	str	x8, [x23]
100a710c0:     	b.ne	0x100a71040 <_impl_backend$services$director_camera_route_service$$$function__5_read+0xd58>
100a710c4:     	ldr	x8, [x23, #0x8]
100a710c8:     	ldr	x8, [x8, #0x30]
100a710cc:     	mov	x0, x23
100a710d0:     	blr	x8
100a710d4:     	ldr	x8, [x24]
100a710d8:     	subs	x8, x8, #0x1
100a710dc:     	str	x8, [x24]
100a710e0:     	b.ne	0x100a71050 <_impl_backend$services$director_camera_route_service$$$function__5_read+0xd68>
100a710e4:     	ldr	x8, [x24, #0x8]
100a710e8:     	ldr	x8, [x8, #0x30]
100a710ec:     	mov	x0, x24
100a710f0:     	blr	x8
100a710f4:     	b	0x100a71050 <_impl_backend$services$director_camera_route_service$$$function__5_read+0xd68>
100a710f8:     	csetm	w27, ne
100a710fc:     	ldr	x0, [sp, #0x10]
100a71100:     	ldr	x8, [x0]
100a71104:     	subs	x8, x8, #0x1
100a71108:     	str	x8, [x0]
100a7110c:     	b.ne	0x100a70ed8 <_impl_backend$services$director_camera_route_service$$$function__5_read+0xbf0>
100a71110:     	b	0x100a70ecc <_impl_backend$services$director_camera_route_service$$$function__5_read+0xbe4>
100a71114:     	adrp	x8, 0x102610000 <__MergedGlobals.103+0x340>
100a71118:     	ldr	x26, [x8, #0x798]
100a7111c:     	ldr	x8, [x26, #0x8]
100a71120:     	ldr	x8, [x8, #0xd8]
100a71124:     	cbz	x8, 0x100a71138 <_impl_backend$services$director_camera_route_service$$$function__5_read+0xe50>
100a71128:     	mov	x0, x26
100a7112c:     	blr	x8
100a71130:     	str	x0, [sp, #0x10]
100a71134:     	b	0x100a711f0 <_impl_backend$services$director_camera_route_service$$$function__5_read+0xf08>
100a71138:     	adrp	x27, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100a7113c:     	ldr	x27, [x27, #0x288]
100a71140:     	ldr	x8, [x27, #0xa8]
100a71144:     	lsr	x9, x8, #10
100a71148:     	and	x9, x9, #0x10
100a7114c:     	and	x8, x8, #0x10
100a71150:     	add	x28, x9, x8
100a71154:     	ldr	x8, [x27, #0x20]
100a71158:     	adrp	x9, 0x1025d1000 <_global_constants+0x88>
100a7115c:     	add	x9, x9, #0x308
100a71160:     	ldr	x9, [x9]
100a71164:     	add	x1, x28, x8
100a71168:     	mov	x0, #0x0                ; =0
100a7116c:     	blr	x9
100a71170:     	add	x28, x0, x28
100a71174:     	stp	xzr, xzr, [x0]
100a71178:     	mov	x0, x28
100a7117c:     	bl	0x10240be8c <_Nuitka_PyObject_GC_Link>
100a71180:     	str	x28, [sp, #0x10]
100a71184:     	str	x27, [x28, #0x8]
100a71188:     	ldrb	w8, [x27, #0xa9]
100a7118c:     	tbz	w8, #0x1, 0x100a7119c <_impl_backend$services$director_camera_route_service$$$function__5_read+0xeb4>
100a71190:     	ldr	x8, [x27]
100a71194:     	add	x8, x8, #0x1
100a71198:     	str	x8, [x27]
100a7119c:     	mov	w8, #0x1                ; =1
100a711a0:     	ldr	x12, [sp, #0x10]
100a711a4:     	str	x8, [x12]
100a711a8:     	str	xzr, [x12, #0x10]
100a711ac:     	ldr	x8, [x26]
100a711b0:     	add	x8, x8, #0x1
100a711b4:     	str	x8, [x26]
100a711b8:     	str	x26, [x12, #0x18]
100a711bc:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100a711c0:     	ldr	x8, [x8, #0x358]
100a711c4:     	sub	x9, x12, #0x10
100a711c8:     	ldr	x8, [x8, #0x270]
100a711cc:     	ldr	x8, [x8, #0x10]
100a711d0:     	ldr	x8, [x8, #0x2e8]
100a711d4:     	ldr	x10, [x8, #0x8]
100a711d8:     	str	x9, [x10]
100a711dc:     	ldur	x11, [x12, #-0x8]
100a711e0:     	and	x11, x11, #0x3
100a711e4:     	orr	x10, x11, x10
100a711e8:     	stp	x8, x10, [x12, #-0x10]
100a711ec:     	str	x9, [x8, #0x8]
100a711f0:     	mov	x0, x21
100a711f4:     	bl	0x10240c230 <_MAKE_DICT_EMPTY>
100a711f8:     	mov	x26, x0
100a711fc:     	cbz	x20, 0x100a71378 <_impl_backend$services$director_camera_route_service$$$function__5_read+0x1090>
100a71200:     	mov	x27, #0x0               ; =0
100a71204:     	b	0x100a71214 <_impl_backend$services$director_camera_route_service$$$function__5_read+0xf2c>
100a71208:     	ldr	x1, [x21, #0x90]
100a7120c:     	mov	x27, x28
100a71210:     	cbnz	x1, 0x100a717cc <_impl_backend$services$director_camera_route_service$$$function__5_read+0x14e4>
100a71214:     	ldr	x0, [sp, #0x10]
100a71218:     	ldr	x8, [x0, #0x8]
100a7121c:     	ldr	x8, [x8, #0xe0]
100a71220:     	blr	x8
100a71224:     	cbz	x0, 0x100a714a0 <_impl_backend$services$director_camera_route_service$$$function__5_read+0x11b8>
100a71228:     	str	x0, [sp, #0x18]
100a7122c:     	cbz	x27, 0x100a71288 <_impl_backend$services$director_camera_route_service$$$function__5_read+0xfa0>
100a71230:     	ldr	x8, [x27]
100a71234:     	subs	x8, x8, #0x1
100a71238:     	str	x8, [x27]
100a7123c:     	b.ne	0x100a71258 <_impl_backend$services$director_camera_route_service$$$function__5_read+0xf70>
100a71240:     	ldr	x8, [x27, #0x8]
100a71244:     	ldr	x8, [x8, #0x30]
100a71248:     	mov	x28, x0
100a7124c:     	mov	x0, x27
100a71250:     	blr	x8
100a71254:     	mov	x0, x28
100a71258:     	ldr	x8, [x0]
100a7125c:     	add	x8, x8, #0x1
100a71260:     	str	x8, [x0]
100a71264:     	ldr	x8, [x27]
100a71268:     	subs	x8, x8, #0x1
100a7126c:     	str	x8, [x27]
100a71270:     	b.ne	0x100a71294 <_impl_backend$services$director_camera_route_service$$$function__5_read+0xfac>
100a71274:     	ldr	x8, [x27, #0x8]
100a71278:     	ldr	x8, [x8, #0x30]
100a7127c:     	mov	x0, x27
100a71280:     	blr	x8
100a71284:     	b	0x100a71294 <_impl_backend$services$director_camera_route_service$$$function__5_read+0xfac>
100a71288:     	ldr	x8, [x0]
100a7128c:     	add	x8, x8, #0x1
100a71290:     	str	x8, [x0]
100a71294:     	adrp	x8, 0x102610000 <__MergedGlobals.103+0x340>
100a71298:     	ldr	x2, [x8, #0x6d8]
100a7129c:     	mov	x0, x21
100a712a0:     	mov	x1, x20
100a712a4:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
100a712a8:     	cbz	x0, 0x100a714f4 <_impl_backend$services$director_camera_route_service$$$function__5_read+0x120c>
100a712ac:     	mov	x28, x0
100a712b0:     	mov	x0, x21
100a712b4:     	mov	x1, x28
100a712b8:     	ldr	x2, [sp, #0x18]
100a712bc:     	bl	0x100a6655c <_LOOKUP_SUBSCRIPT>
100a712c0:     	mov	x27, x0
100a712c4:     	ldr	x8, [x28]
100a712c8:     	subs	x8, x8, #0x1
100a712cc:     	str	x8, [x28]
100a712d0:     	b.ne	0x100a712e4 <_impl_backend$services$director_camera_route_service$$$function__5_read+0xffc>
100a712d4:     	ldr	x8, [x28, #0x8]
100a712d8:     	ldr	x8, [x8, #0x30]
100a712dc:     	mov	x0, x28
100a712e0:     	blr	x8
100a712e4:     	cbz	x27, 0x100a714f4 <_impl_backend$services$director_camera_route_service$$$function__5_read+0x120c>
100a712e8:     	mov	x0, x26
100a712ec:     	ldr	x28, [sp, #0x18]
100a712f0:     	mov	x1, x28
100a712f4:     	mov	x2, x27
100a712f8:     	bl	0x102592904 <dyld_stub_binder+0x102592904>
100a712fc:     	ldr	x8, [x27]
100a71300:     	subs	x8, x8, #0x1
100a71304:     	str	x8, [x27]
100a71308:     	b.ne	0x100a71328 <_impl_backend$services$director_camera_route_service$$$function__5_read+0x1040>
100a7130c:     	ldr	x8, [x27, #0x8]
100a71310:     	ldr	x8, [x8, #0x30]
100a71314:     	mov	x28, x0
100a71318:     	mov	x0, x27
100a7131c:     	blr	x8
100a71320:     	mov	x0, x28
100a71324:     	ldr	x28, [sp, #0x18]
100a71328:     	cbnz	w0, 0x100a714f4 <_impl_backend$services$director_camera_route_service$$$function__5_read+0x120c>
100a7132c:     	ldr	x27, [x21, #0x10]
100a71330:     	ldr	x8, [x27, #0x28]
100a71334:     	add	x8, x8, #0x160
100a71338:     	ldar	w8, [x8]
100a7133c:     	cbnz	w8, 0x100a7134c <_impl_backend$services$director_camera_route_service$$$function__5_read+0x1064>
100a71340:     	add	x8, x27, #0x78
100a71344:     	ldar	w8, [x8]
100a71348:     	cbz	w8, 0x100a7135c <_impl_backend$services$director_camera_route_service$$$function__5_read+0x1074>
100a7134c:     	bl	0x102592f7c <dyld_stub_binder+0x102592f7c>
100a71350:     	tbz	w0, #0x1f, 0x100a7135c <_impl_backend$services$director_camera_route_service$$$function__5_read+0x1074>
100a71354:     	ldur	x8, [x21, #0x60]
100a71358:     	cbnz	x8, 0x100a717dc <_impl_backend$services$director_camera_route_service$$$function__5_read+0x14f4>
100a7135c:     	add	x8, x27, #0x68
100a71360:     	ldar	w8, [x8]
100a71364:     	cbz	w8, 0x100a71208 <_impl_backend$services$director_camera_route_service$$$function__5_read+0xf20>
100a71368:     	bl	0x1025929b8 <dyld_stub_binder+0x1025929b8>
100a7136c:     	mov	x0, x21
100a71370:     	bl	0x102592994 <dyld_stub_binder+0x102592994>
100a71374:     	b	0x100a71208 <_impl_backend$services$director_camera_route_service$$$function__5_read+0xf20>
100a71378:     	ldr	x0, [sp, #0x10]
100a7137c:     	ldr	x8, [x0, #0x8]
100a71380:     	ldr	x8, [x8, #0xe0]
100a71384:     	blr	x8
100a71388:     	str	x0, [sp, #0x18]
100a7138c:     	cbz	x0, 0x100a714a8 <_impl_backend$services$director_camera_route_service$$$function__5_read+0x11c0>
100a71390:     	ldr	x9, [sp, #0x18]
100a71394:     	ldr	x8, [x9]
100a71398:     	add	x8, x8, #0x1
100a7139c:     	str	x8, [x9]
100a713a0:     	adrp	x8, 0x102610000 <__MergedGlobals.103+0x340>
100a713a4:     	ldr	x2, [x8, #0xa48]
100a713a8:     	add	x1, sp, #0xa0
100a713ac:     	mov	x0, x21
100a713b0:     	bl	0x10240f380 <_FORMAT_UNBOUND_CLOSURE_ERROR>
100a713b4:     	ldr	x8, [sp, #0xa0]
100a713b8:     	adrp	x9, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100a713bc:     	ldr	x9, [x9, #0x388]
100a713c0:     	cmp	x8, x9
100a713c4:     	b.eq	0x100a713e4 <_impl_backend$services$director_camera_route_service$$$function__5_read+0x10fc>
100a713c8:     	cbz	x8, 0x100a713e4 <_impl_backend$services$director_camera_route_service$$$function__5_read+0x10fc>
100a713cc:     	add	x8, sp, #0xa0
100a713d0:     	add	x1, sp, #0xa0
100a713d4:     	orr	x2, x8, #0x8
100a713d8:     	add	x3, x8, #0x10
100a713dc:     	mov	x0, x21
100a713e0:     	bl	0x10240f500 <_Nuitka_Err_NormalizeException>
100a713e4:     	ldr	x27, [sp, #0xa8]
100a713e8:     	ldr	x28, [x21, #0x140]
100a713ec:     	cmp	x28, x27
100a713f0:     	b.eq	0x100a7150c <_impl_backend$services$director_camera_route_service$$$function__5_read+0x1224>
100a713f4:     	cbz	x28, 0x100a7150c <_impl_backend$services$director_camera_route_service$$$function__5_read+0x1224>
100a713f8:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100a713fc:     	ldr	x8, [x8, #0x388]
100a71400:     	cmp	x28, x8
100a71404:     	b.eq	0x100a7150c <_impl_backend$services$director_camera_route_service$$$function__5_read+0x1224>
100a71408:     	mov	x0, x28
100a7140c:     	mov	x8, x0
100a71410:     	ldr	x0, [x0, #0x30]
100a71414:     	cbz	x0, 0x100a71440 <_impl_backend$services$director_camera_route_service$$$function__5_read+0x1158>
100a71418:     	cmp	x0, x27
100a7141c:     	b.ne	0x100a7140c <_impl_backend$services$director_camera_route_service$$$function__5_read+0x1124>
100a71420:     	str	xzr, [x8, #0x30]
100a71424:     	ldr	x8, [x0]
100a71428:     	subs	x8, x8, #0x1
100a7142c:     	str	x8, [x0]
100a71430:     	b.ne	0x100a71440 <_impl_backend$services$director_camera_route_service$$$function__5_read+0x1158>
100a71434:     	ldr	x8, [x0, #0x8]
100a71438:     	ldr	x8, [x8, #0x30]
100a7143c:     	blr	x8
100a71440:     	ldr	x8, [x28]
100a71444:     	add	x8, x8, #0x1
100a71448:     	str	x8, [x28]
100a7144c:     	ldr	x0, [x27, #0x30]
100a71450:     	str	x28, [x27, #0x30]
100a71454:     	cbz	x0, 0x100a7150c <_impl_backend$services$director_camera_route_service$$$function__5_read+0x1224>
100a71458:     	ldr	x8, [x0]
100a7145c:     	subs	x8, x8, #0x1
100a71460:     	str	x8, [x0]
100a71464:     	b.ne	0x100a7150c <_impl_backend$services$director_camera_route_service$$$function__5_read+0x1224>
100a71468:     	ldr	x8, [x0, #0x8]
100a7146c:     	ldr	x8, [x8, #0x30]
100a71470:     	blr	x8
100a71474:     	b	0x100a7150c <_impl_backend$services$director_camera_route_service$$$function__5_read+0x1224>
100a71478:     	mov	w26, #0x84              ; =132
100a7147c:     	ldr	x8, [sp, #0xb0]
100a71480:     	cbnz	x8, 0x100a70f28 <_impl_backend$services$director_camera_route_service$$$function__5_read+0xc40>
100a71484:     	b	0x100a70f3c <_impl_backend$services$director_camera_route_service$$$function__5_read+0xc54>
100a71488:     	adrp	x8, 0x102610000 <__MergedGlobals.103+0x340>
100a7148c:     	ldr	x2, [x8, #0x700]
100a71490:     	add	x1, sp, #0xa0
100a71494:     	mov	x0, x21
100a71498:     	bl	0x10256ea78 <_RAISE_CURRENT_EXCEPTION_NAME_ERROR>
100a7149c:     	b	0x100a70cb4 <_impl_backend$services$director_camera_route_service$$$function__5_read+0x9cc>
100a714a0:     	str	x27, [sp, #0x18]
100a714a4:     	b	0x100a714ac <_impl_backend$services$director_camera_route_service$$$function__5_read+0x11c4>
100a714a8:     	str	xzr, [sp, #0x18]
100a714ac:     	mov	x0, x21
100a714b0:     	bl	0x100a66af0 <_CHECK_AND_CLEAR_STOP_ITERATION_OCCURRED>
100a714b4:     	tbz	w0, #0x0, 0x100a714f4 <_impl_backend$services$director_camera_route_service$$$function__5_read+0x120c>
100a714b8:     	ldr	x8, [x26]
100a714bc:     	add	x8, x8, #0x1
100a714c0:     	str	x8, [x26]
100a714c4:     	ldr	x9, [sp, #0x10]
100a714c8:     	ldr	x8, [x9]
100a714cc:     	subs	x8, x8, #0x1
100a714d0:     	str	x8, [x9]
100a714d4:     	b.eq	0x100a71628 <_impl_backend$services$director_camera_route_service$$$function__5_read+0x1340>
100a714d8:     	ldr	x8, [x26]
100a714dc:     	subs	x8, x8, #0x1
100a714e0:     	str	x8, [x26]
100a714e4:     	b.eq	0x100a71648 <_impl_backend$services$director_camera_route_service$$$function__5_read+0x1360>
100a714e8:     	ldr	x8, [sp, #0x18]
100a714ec:     	cbnz	x8, 0x100a71660 <_impl_backend$services$director_camera_route_service$$$function__5_read+0x1378>
100a714f0:     	b	0x100a716ac <_impl_backend$services$director_camera_route_service$$$function__5_read+0x13c4>
100a714f4:     	ldr	q0, [x21, #0x60]
100a714f8:     	str	q0, [sp, #0xa0]
100a714fc:     	ldr	x8, [x21, #0x70]
100a71500:     	str	x8, [sp, #0xb0]
100a71504:     	stp	xzr, xzr, [x21, #0x68]
100a71508:     	stur	xzr, [x21, #0x60]
100a7150c:     	ldr	q0, [sp, #0xa0]
100a71510:     	stur	q0, [x29, #-0x80]
100a71514:     	ldr	x8, [sp, #0xb0]
100a71518:     	stur	x8, [x29, #-0x70]
100a7151c:     	stp	xzr, xzr, [sp, #0xa8]
100a71520:     	str	xzr, [sp, #0xa0]
100a71524:     	ldr	x9, [sp, #0x10]
100a71528:     	ldr	x8, [x9]
100a7152c:     	subs	x8, x8, #0x1
100a71530:     	str	x8, [x9]
100a71534:     	b.eq	0x100a715b4 <_impl_backend$services$director_camera_route_service$$$function__5_read+0x12cc>
100a71538:     	ldr	x8, [x26]
100a7153c:     	subs	x8, x8, #0x1
100a71540:     	str	x8, [x26]
100a71544:     	b.eq	0x100a715d4 <_impl_backend$services$director_camera_route_service$$$function__5_read+0x12ec>
100a71548:     	ldr	x8, [sp, #0x18]
100a7154c:     	cbz	x8, 0x100a715ec <_impl_backend$services$director_camera_route_service$$$function__5_read+0x1304>
100a71550:     	ldr	x9, [sp, #0x18]
100a71554:     	ldr	x8, [x9]
100a71558:     	subs	x8, x8, #0x1
100a7155c:     	str	x8, [x9]
100a71560:     	b.ne	0x100a71574 <_impl_backend$services$director_camera_route_service$$$function__5_read+0x128c>
100a71564:     	ldr	x0, [sp, #0x18]
100a71568:     	ldr	x8, [x0, #0x8]
100a7156c:     	ldr	x8, [x8, #0x30]
100a71570:     	blr	x8
100a71574:     	ldur	q0, [x29, #-0x80]
100a71578:     	str	q0, [sp, #0x80]
100a7157c:     	ldur	x8, [x29, #-0x70]
100a71580:     	str	x8, [sp, #0x90]
100a71584:     	stp	xzr, xzr, [sp, #0xa8]
100a71588:     	str	xzr, [sp, #0xa0]
100a7158c:     	ldr	x9, [sp, #0x18]
100a71590:     	ldr	x8, [x9]
100a71594:     	subs	x8, x8, #0x1
100a71598:     	str	x8, [x9]
100a7159c:     	b.ne	0x100a715fc <_impl_backend$services$director_camera_route_service$$$function__5_read+0x1314>
100a715a0:     	ldr	x0, [sp, #0x18]
100a715a4:     	ldr	x8, [x0, #0x8]
100a715a8:     	ldr	x8, [x8, #0x30]
100a715ac:     	blr	x8
100a715b0:     	b	0x100a715fc <_impl_backend$services$director_camera_route_service$$$function__5_read+0x1314>
100a715b4:     	ldr	x0, [sp, #0x10]
100a715b8:     	ldr	x8, [x0, #0x8]
100a715bc:     	ldr	x8, [x8, #0x30]
100a715c0:     	blr	x8
100a715c4:     	ldr	x8, [x26]
100a715c8:     	subs	x8, x8, #0x1
100a715cc:     	str	x8, [x26]
100a715d0:     	b.ne	0x100a71548 <_impl_backend$services$director_camera_route_service$$$function__5_read+0x1260>
100a715d4:     	ldr	x8, [x26, #0x8]
100a715d8:     	ldr	x8, [x8, #0x30]
100a715dc:     	mov	x0, x26
100a715e0:     	blr	x8
100a715e4:     	ldr	x8, [sp, #0x18]
100a715e8:     	cbnz	x8, 0x100a71550 <_impl_backend$services$director_camera_route_service$$$function__5_read+0x1268>
100a715ec:     	ldur	q0, [x29, #-0x80]
100a715f0:     	str	q0, [sp, #0x80]
100a715f4:     	ldur	x8, [x29, #-0x70]
100a715f8:     	str	x8, [sp, #0x90]
100a715fc:     	ldr	q0, [sp, #0x80]
100a71600:     	str	q0, [sp, #0xa0]
100a71604:     	ldr	x8, [sp, #0x90]
100a71608:     	str	x8, [sp, #0xb0]
100a7160c:     	mov	w1, #0x87               ; =135
100a71610:     	b	0x100a70a54 <_impl_backend$services$director_camera_route_service$$$function__5_read+0x76c>
100a71614:     	mov	w26, #0x84              ; =132
100a71618:     	adrp	x27, 0x102610000 <__MergedGlobals.103+0x340>
100a7161c:     	ldr	x8, [sp, #0xb0]
100a71620:     	cbnz	x8, 0x100a70f28 <_impl_backend$services$director_camera_route_service$$$function__5_read+0xc40>
100a71624:     	b	0x100a70f3c <_impl_backend$services$director_camera_route_service$$$function__5_read+0xc54>
100a71628:     	ldr	x0, [sp, #0x10]
100a7162c:     	ldr	x8, [x0, #0x8]
100a71630:     	ldr	x8, [x8, #0x30]
100a71634:     	blr	x8
100a71638:     	ldr	x8, [x26]
100a7163c:     	subs	x8, x8, #0x1
100a71640:     	str	x8, [x26]
100a71644:     	b.ne	0x100a714e8 <_impl_backend$services$director_camera_route_service$$$function__5_read+0x1200>
100a71648:     	ldr	x8, [x26, #0x8]
100a7164c:     	ldr	x8, [x8, #0x30]
100a71650:     	mov	x0, x26
100a71654:     	blr	x8
100a71658:     	ldr	x8, [sp, #0x18]
100a7165c:     	cbz	x8, 0x100a716ac <_impl_backend$services$director_camera_route_service$$$function__5_read+0x13c4>
100a71660:     	ldr	x9, [sp, #0x18]
100a71664:     	ldr	x8, [x9]
100a71668:     	subs	x8, x8, #0x1
100a7166c:     	str	x8, [x9]
100a71670:     	b.ne	0x100a7168c <_impl_backend$services$director_camera_route_service$$$function__5_read+0x13a4>
100a71674:     	ldr	x27, [sp, #0x18]
100a71678:     	ldr	x8, [x27, #0x8]
100a7167c:     	ldr	x8, [x8, #0x30]
100a71680:     	mov	x0, x27
100a71684:     	blr	x8
100a71688:     	ldr	x8, [x27]
100a7168c:     	subs	x8, x8, #0x1
100a71690:     	ldr	x9, [sp, #0x18]
100a71694:     	str	x8, [x9]
100a71698:     	b.ne	0x100a716ac <_impl_backend$services$director_camera_route_service$$$function__5_read+0x13c4>
100a7169c:     	ldr	x0, [sp, #0x18]
100a716a0:     	ldr	x8, [x0, #0x8]
100a716a4:     	ldr	x8, [x8, #0x30]
100a716a8:     	blr	x8
100a716ac:     	mov	w8, #0x84               ; =132
100a716b0:     	str	w8, [x22, #0x28]
100a716b4:     	adrp	x8, 0x102610000 <__MergedGlobals.103+0x340>
100a716b8:     	ldr	x2, [x8, #0x7a0]
100a716bc:     	mov	x0, x21
100a716c0:     	mov	x1, x24
100a716c4:     	bl	0x102570d5c <_CALL_FUNCTION_WITH_POS_ARGS3>
100a716c8:     	cbz	x0, 0x100a71728 <_impl_backend$services$director_camera_route_service$$$function__5_read+0x1440>
100a716cc:     	ldr	x8, [x0]
100a716d0:     	subs	x8, x8, #0x1
100a716d4:     	str	x8, [x0]
100a716d8:     	b.eq	0x100a7174c <_impl_backend$services$director_camera_route_service$$$function__5_read+0x1464>
100a716dc:     	ldr	x8, [x25]
100a716e0:     	subs	x8, x8, #0x1
100a716e4:     	str	x8, [x25]
100a716e8:     	b.eq	0x100a71768 <_impl_backend$services$director_camera_route_service$$$function__5_read+0x1480>
100a716ec:     	ldr	x8, [x23]
100a716f0:     	subs	x8, x8, #0x1
100a716f4:     	str	x8, [x23]
100a716f8:     	b.eq	0x100a71788 <_impl_backend$services$director_camera_route_service$$$function__5_read+0x14a0>
100a716fc:     	ldr	x8, [x24]
100a71700:     	subs	x8, x8, #0x1
100a71704:     	str	x8, [x24]
100a71708:     	b.eq	0x100a717a8 <_impl_backend$services$director_camera_route_service$$$function__5_read+0x14c0>
100a7170c:     	ldr	x0, [x21, #0x38]
100a71710:     	bl	0x100a63b30 <_popFrameStack>
100a71714:     	ldr	x8, [x20]
100a71718:     	subs	x8, x8, #0x1
100a7171c:     	str	x8, [x20]
100a71720:     	b.ne	0x100a70770 <_impl_backend$services$director_camera_route_service$$$function__5_read+0x488>
100a71724:     	b	0x100a7106c <_impl_backend$services$director_camera_route_service$$$function__5_read+0xd84>
100a71728:     	ldr	q0, [x21, #0x60]
100a7172c:     	str	q0, [sp, #0xa0]
100a71730:     	ldr	x8, [x21, #0x70]
100a71734:     	str	x8, [sp, #0xb0]
100a71738:     	stp	xzr, xzr, [x21, #0x68]
100a7173c:     	stur	xzr, [x21, #0x60]
100a71740:     	mov	w26, #0x84              ; =132
100a71744:     	adrp	x27, 0x102610000 <__MergedGlobals.103+0x340>
100a71748:     	b	0x100a70594 <_impl_backend$services$director_camera_route_service$$$function__5_read+0x2ac>
100a7174c:     	ldr	x8, [x0, #0x8]
100a71750:     	ldr	x8, [x8, #0x30]
100a71754:     	blr	x8
100a71758:     	ldr	x8, [x25]
100a7175c:     	subs	x8, x8, #0x1
100a71760:     	str	x8, [x25]
100a71764:     	b.ne	0x100a716ec <_impl_backend$services$director_camera_route_service$$$function__5_read+0x1404>
100a71768:     	ldr	x8, [x25, #0x8]
100a7176c:     	ldr	x8, [x8, #0x30]
100a71770:     	mov	x0, x25
100a71774:     	blr	x8
100a71778:     	ldr	x8, [x23]
100a7177c:     	subs	x8, x8, #0x1
100a71780:     	str	x8, [x23]
100a71784:     	b.ne	0x100a716fc <_impl_backend$services$director_camera_route_service$$$function__5_read+0x1414>
100a71788:     	ldr	x8, [x23, #0x8]
100a7178c:     	ldr	x8, [x8, #0x30]
100a71790:     	mov	x0, x23
100a71794:     	blr	x8
100a71798:     	ldr	x8, [x24]
100a7179c:     	subs	x8, x8, #0x1
100a717a0:     	str	x8, [x24]
100a717a4:     	b.ne	0x100a7170c <_impl_backend$services$director_camera_route_service$$$function__5_read+0x1424>
100a717a8:     	ldr	x8, [x24, #0x8]
100a717ac:     	ldr	x8, [x8, #0x30]
100a717b0:     	mov	x0, x24
100a717b4:     	blr	x8
100a717b8:     	b	0x100a7170c <_impl_backend$services$director_camera_route_service$$$function__5_read+0x1424>
100a717bc:     	adrp	x8, 0x102610000 <__MergedGlobals.103+0x340>
100a717c0:     	ldr	x2, [x8, #0x718]
100a717c4:     	b	0x100a71490 <_impl_backend$services$director_camera_route_service$$$function__5_read+0x11a8>
100a717c8:     	bl	0x1025930f0 <dyld_stub_binder+0x1025930f0>
100a717cc:     	str	xzr, [x21, #0x90]
100a717d0:     	mov	x0, x21
100a717d4:     	bl	0x100a67f2c <_SET_CURRENT_EXCEPTION_TYPE0>
100a717d8:     	ldr	x8, [x21, #0x60]
100a717dc:     	str	x8, [sp, #0xa0]
100a717e0:     	ldur	q0, [x21, #0x68]
100a717e4:     	stur	q0, [sp, #0xa8]
100a717e8:     	stp	xzr, xzr, [x21, #0x60]
100a717ec:     	stur	xzr, [x21, #0x70]
100a717f0:     	b	0x100a7150c <_impl_backend$services$director_camera_route_service$$$function__5_read+0x1224>

0000000100a717f4 <_impl_backend$services$director_camera_route_service$$$function__6_close>:
100a717f4:     	sub	sp, sp, #0x190
100a717f8:     	stp	x28, x27, [sp, #0x130]
100a717fc:     	stp	x26, x25, [sp, #0x140]
100a71800:     	stp	x24, x23, [sp, #0x150]
100a71804:     	stp	x22, x21, [sp, #0x160]
100a71808:     	stp	x20, x19, [sp, #0x170]
100a7180c:     	stp	x29, x30, [sp, #0x180]
100a71810:     	add	x29, sp, #0x180
100a71814:     	mov	x20, x0
100a71818:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100a7181c:     	ldr	x8, [x8, #0x10]
100a71820:     	ldr	x8, [x8]
100a71824:     	stur	x8, [x29, #-0x60]
100a71828:     	ldr	x19, [x2]
100a7182c:     	stp	xzr, xzr, [x29, #-0xa0]
100a71830:     	stur	xzr, [x29, #-0x90]
100a71834:     	adrp	x26, 0x102610000 <__MergedGlobals.103+0x340>
100a71838:     	ldr	x21, [x26, #0x688]
100a7183c:     	cbz	x21, 0x100a7187c <_impl_backend$services$director_camera_route_service$$$function__6_close+0x88>
100a71840:     	ldr	x8, [x21]
100a71844:     	cmp	x8, #0x2
100a71848:     	b.lt	0x100a71858 <_impl_backend$services$director_camera_route_service$$$function__6_close+0x64>
100a7184c:     	sub	x8, x8, #0x1
100a71850:     	str	x8, [x21]
100a71854:     	b	0x100a7187c <_impl_backend$services$director_camera_route_service$$$function__6_close+0x88>
100a71858:     	ldr	x9, [x21, #0x10]
100a7185c:     	cbz	x9, 0x100a718a4 <_impl_backend$services$director_camera_route_service$$$function__6_close+0xb0>
100a71860:     	subs	x8, x8, #0x1
100a71864:     	str	x8, [x21]
100a71868:     	b.ne	0x100a7187c <_impl_backend$services$director_camera_route_service$$$function__6_close+0x88>
100a7186c:     	ldr	x8, [x21, #0x8]
100a71870:     	ldr	x8, [x8, #0x30]
100a71874:     	mov	x0, x21
100a71878:     	blr	x8
100a7187c:     	adrp	x22, 0x102610000 <__MergedGlobals.103+0x340>
100a71880:     	add	x22, x22, #0x590
100a71884:     	ldr	x1, [x22]
100a71888:     	adrp	x8, 0x1025d1000 <_global_constants+0x88>
100a7188c:     	ldr	x2, [x8, #0xc20]
100a71890:     	mov	x0, x20
100a71894:     	mov	w3, #0x10               ; =16
100a71898:     	bl	0x102407d40 <_MAKE_FUNCTION_FRAME>
100a7189c:     	mov	x21, x0
100a718a0:     	str	x0, [x22, #0xf8]
100a718a4:     	ldr	x9, [x20, #0x38]
100a718a8:     	add	x10, x21, #0x58
100a718ac:     	ldr	x8, [x9, #0x8]
100a718b0:     	str	x8, [x21, #0x88]
100a718b4:     	str	x10, [x9, #0x8]
100a718b8:     	cbz	x8, 0x100a71904 <_impl_backend$services$director_camera_route_service$$$function__6_close+0x110>
100a718bc:     	ldrb	w9, [x8, #0x45]
100a718c0:     	cmp	w9, #0x1
100a718c4:     	b.eq	0x100a718e4 <_impl_backend$services$director_camera_route_service$$$function__6_close+0xf0>
100a718c8:     	ldr	x9, [x8, #0x38]
100a718cc:     	ldr	x10, [x8, #0x20]
100a718d0:     	ldrsw	x11, [x10, #0xa8]
100a718d4:     	add	x10, x10, x11, lsl #1
100a718d8:     	add	x10, x10, #0xb8
100a718dc:     	cmp	x9, x10
100a718e0:     	b.lo	0x100a71904 <_impl_backend$services$director_camera_route_service$$$function__6_close+0x110>
100a718e4:     	ldr	x9, [x21, #0x80]
100a718e8:     	cbz	x9, 0x100a71904 <_impl_backend$services$director_camera_route_service$$$function__6_close+0x110>
100a718ec:     	ldr	x8, [x8, #0x28]
100a718f0:     	str	x8, [x9, #0x10]
100a718f4:     	cbz	x8, 0x100a71904 <_impl_backend$services$director_camera_route_service$$$function__6_close+0x110>
100a718f8:     	ldr	x9, [x8]
100a718fc:     	add	x9, x9, #0x1
100a71900:     	str	x9, [x8]
100a71904:     	str	wzr, [x21, #0x40]
100a71908:     	ldr	x8, [x21]
100a7190c:     	add	x8, x8, #0x1
100a71910:     	str	x8, [x21]
100a71914:     	adrp	x8, 0x102610000 <__MergedGlobals.103+0x340>
100a71918:     	ldr	x2, [x8, #0x6c0]
100a7191c:     	mov	x0, x20
100a71920:     	mov	x1, x19
100a71924:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
100a71928:     	cbz	x0, 0x100a71a88 <_impl_backend$services$director_camera_route_service$$$function__6_close+0x294>
100a7192c:     	mov	x24, x0
100a71930:     	adrp	x23, 0x1025d0000 <_Nuitka_Loader_Type+0x30>
100a71934:     	add	x23, x23, #0xf78
100a71938:     	ldr	x2, [x23, #0xb0]
100a7193c:     	mov	x0, x20
100a71940:     	mov	x1, x24
100a71944:     	bl	0x102421048 <_LOOKUP_SPECIAL>
100a71948:     	mov	x22, x0
100a7194c:     	cbz	x0, 0x100a71ab8 <_impl_backend$services$director_camera_route_service$$$function__6_close+0x2c4>
100a71950:     	mov	w8, #0x8a               ; =138
100a71954:     	str	w8, [x21, #0x28]
100a71958:     	mov	x0, x20
100a7195c:     	mov	x1, x22
100a71960:     	bl	0x102569fa0 <_CALL_FUNCTION_NO_ARGS>
100a71964:     	mov	x25, x0
100a71968:     	ldr	x8, [x22]
100a7196c:     	subs	x8, x8, #0x1
100a71970:     	str	x8, [x22]
100a71974:     	b.eq	0x100a71ac4 <_impl_backend$services$director_camera_route_service$$$function__6_close+0x2d0>
100a71978:     	cbz	x25, 0x100a71ad8 <_impl_backend$services$director_camera_route_service$$$function__6_close+0x2e4>
100a7197c:     	ldr	x2, [x23, #0xb8]
100a71980:     	mov	x0, x20
100a71984:     	mov	x1, x24
100a71988:     	bl	0x102421048 <_LOOKUP_SPECIAL>
100a7198c:     	mov	x23, x0
100a71990:     	cbz	x0, 0x100a71adc <_impl_backend$services$director_camera_route_service$$$function__6_close+0x2e8>
100a71994:     	adrp	x28, 0x102610000 <__MergedGlobals.103+0x340>
100a71998:     	ldr	x2, [x28, #0x6c8]
100a7199c:     	mov	x0, x20
100a719a0:     	mov	x1, x19
100a719a4:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
100a719a8:     	mov	x26, x0
100a719ac:     	adrp	x27, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100a719b0:     	ldr	x27, [x27, #0x388]
100a719b4:     	cbz	x0, 0x100a71b00 <_impl_backend$services$director_camera_route_service$$$function__6_close+0x30c>
100a719b8:     	mov	x0, x20
100a719bc:     	mov	w1, #0x2                ; =2
100a719c0:     	bl	0x102416350 <_MAKE_TUPLE_EMPTY>
100a719c4:     	mov	x22, x0
100a719c8:     	ldr	x8, [x27]
100a719cc:     	add	x8, x8, #0x1
100a719d0:     	str	x8, [x27]
100a719d4:     	stp	x26, x27, [x0, #0x18]
100a719d8:     	ldr	x8, [x0, #0x8]
100a719dc:     	ldr	x8, [x8, #0xd8]
100a719e0:     	cbz	x8, 0x100a71b30 <_impl_backend$services$director_camera_route_service$$$function__6_close+0x33c>
100a719e4:     	mov	x0, x22
100a719e8:     	blr	x8
100a719ec:     	mov	x27, x0
100a719f0:     	ldr	x8, [x22]
100a719f4:     	subs	x8, x8, #0x1
100a719f8:     	str	x8, [x22]
100a719fc:     	b.ne	0x100a71a10 <_impl_backend$services$director_camera_route_service$$$function__6_close+0x21c>
100a71a00:     	ldr	x8, [x22, #0x8]
100a71a04:     	ldr	x8, [x8, #0x30]
100a71a08:     	mov	x0, x22
100a71a0c:     	blr	x8
100a71a10:     	ldr	x8, [x27, #0x8]
100a71a14:     	ldr	x8, [x8, #0xe0]
100a71a18:     	mov	x0, x27
100a71a1c:     	blr	x8
100a71a20:     	mov	x22, x0
100a71a24:     	cbz	x0, 0x100a71ea0 <_impl_backend$services$director_camera_route_service$$$function__6_close+0x6ac>
100a71a28:     	ldr	x8, [x27, #0x8]
100a71a2c:     	ldr	x8, [x8, #0xe0]
100a71a30:     	mov	x0, x27
100a71a34:     	blr	x8
100a71a38:     	cbz	x0, 0x100a71eb4 <_impl_backend$services$director_camera_route_service$$$function__6_close+0x6c0>
100a71a3c:     	mov	x26, x0
100a71a40:     	sub	x1, x29, #0xa0
100a71a44:     	mov	x0, x20
100a71a48:     	mov	x2, x27
100a71a4c:     	bl	0x100a66c70 <_UNPACK_ITERATOR_CHECK>
100a71a50:     	tbz	w0, #0x0, 0x100a71ec8 <_impl_backend$services$director_camera_route_service$$$function__6_close+0x6d4>
100a71a54:     	ldr	x8, [x27]
100a71a58:     	subs	x8, x8, #0x1
100a71a5c:     	str	x8, [x27]
100a71a60:     	b.eq	0x100a71bf0 <_impl_backend$services$director_camera_route_service$$$function__6_close+0x3fc>
100a71a64:     	ldr	x8, [x22]
100a71a68:     	cbz	x8, 0x100a71c08 <_impl_backend$services$director_camera_route_service$$$function__6_close+0x414>
100a71a6c:     	ldr	x2, [x28, #0x6c8]
100a71a70:     	mov	x0, x20
100a71a74:     	mov	x1, x19
100a71a78:     	mov	x3, x26
100a71a7c:     	bl	0x10240d244 <_SET_ATTRIBUTE>
100a71a80:     	tbz	w0, #0x0, 0x100a71b04 <_impl_backend$services$director_camera_route_service$$$function__6_close+0x310>
100a71a84:     	b	0x100a71c30 <_impl_backend$services$director_camera_route_service$$$function__6_close+0x43c>
100a71a88:     	mov	x22, #0x0               ; =0
100a71a8c:     	ldr	q0, [x20, #0x60]
100a71a90:     	stur	q0, [x29, #-0xa0]
100a71a94:     	ldr	x8, [x20, #0x70]
100a71a98:     	stur	x8, [x29, #-0x90]
100a71a9c:     	stp	xzr, xzr, [x20, #0x68]
100a71aa0:     	str	xzr, [x20, #0x60]
100a71aa4:     	str	x8, [sp, #0x50]
100a71aa8:     	ldur	q0, [x29, #-0xa0]
100a71aac:     	str	q0, [sp, #0x40]
100a71ab0:     	mov	w27, #0x8a              ; =138
100a71ab4:     	b	0x100a72254 <_impl_backend$services$director_camera_route_service$$$function__6_close+0xa60>
100a71ab8:     	mov	x23, #0x0               ; =0
100a71abc:     	mov	x25, #0x0               ; =0
100a71ac0:     	b	0x100a71ae0 <_impl_backend$services$director_camera_route_service$$$function__6_close+0x2ec>
100a71ac4:     	ldr	x8, [x22, #0x8]
100a71ac8:     	ldr	x8, [x8, #0x30]
100a71acc:     	mov	x0, x22
100a71ad0:     	blr	x8
100a71ad4:     	cbnz	x25, 0x100a7197c <_impl_backend$services$director_camera_route_service$$$function__6_close+0x188>
100a71ad8:     	mov	x23, #0x0               ; =0
100a71adc:     	mov	x22, #0x0               ; =0
100a71ae0:     	ldr	q0, [x20, #0x60]
100a71ae4:     	stur	q0, [x29, #-0xa0]
100a71ae8:     	ldr	x8, [x20, #0x70]
100a71aec:     	stur	x8, [x29, #-0x90]
100a71af0:     	stp	xzr, xzr, [x20, #0x68]
100a71af4:     	str	xzr, [x20, #0x60]
100a71af8:     	mov	w27, #0x8a              ; =138
100a71afc:     	b	0x100a721d4 <_impl_backend$services$director_camera_route_service$$$function__6_close+0x9e0>
100a71b00:     	mov	x22, #0x0               ; =0
100a71b04:     	ldr	q0, [x20, #0x60]
100a71b08:     	stur	q0, [x29, #-0xa0]
100a71b0c:     	ldr	x8, [x20, #0x70]
100a71b10:     	stp	xzr, xzr, [x20, #0x68]
100a71b14:     	str	xzr, [x20, #0x60]
100a71b18:     	str	x8, [sp, #0xb0]
100a71b1c:     	ldur	q0, [x29, #-0xa0]
100a71b20:     	str	q0, [sp, #0xa0]
100a71b24:     	stp	xzr, xzr, [x29, #-0x98]
100a71b28:     	stur	xzr, [x29, #-0xa0]
100a71b2c:     	b	0x100a71f40 <_impl_backend$services$director_camera_route_service$$$function__6_close+0x74c>
100a71b30:     	adrp	x26, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100a71b34:     	ldr	x26, [x26, #0x288]
100a71b38:     	ldr	x8, [x26, #0xa8]
100a71b3c:     	lsr	x9, x8, #10
100a71b40:     	and	x9, x9, #0x10
100a71b44:     	and	x8, x8, #0x10
100a71b48:     	add	x27, x9, x8
100a71b4c:     	ldr	x8, [x26, #0x20]
100a71b50:     	adrp	x9, 0x1025d1000 <_global_constants+0x88>
100a71b54:     	add	x9, x9, #0x308
100a71b58:     	ldr	x9, [x9]
100a71b5c:     	add	x1, x27, x8
100a71b60:     	mov	x0, #0x0                ; =0
100a71b64:     	blr	x9
100a71b68:     	add	x27, x0, x27
100a71b6c:     	stp	xzr, xzr, [x0]
100a71b70:     	mov	x0, x27
100a71b74:     	bl	0x10240be8c <_Nuitka_PyObject_GC_Link>
100a71b78:     	str	x26, [x27, #0x8]
100a71b7c:     	ldrb	w8, [x26, #0xa9]
100a71b80:     	tbz	w8, #0x1, 0x100a71b90 <_impl_backend$services$director_camera_route_service$$$function__6_close+0x39c>
100a71b84:     	ldr	x8, [x26]
100a71b88:     	add	x8, x8, #0x1
100a71b8c:     	str	x8, [x26]
100a71b90:     	mov	w8, #0x1                ; =1
100a71b94:     	str	x8, [x27]
100a71b98:     	str	xzr, [x27, #0x10]
100a71b9c:     	ldr	x8, [x22]
100a71ba0:     	add	x8, x8, #0x1
100a71ba4:     	str	x8, [x22]
100a71ba8:     	str	x22, [x27, #0x18]
100a71bac:     	adrp	x9, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100a71bb0:     	ldr	x9, [x9, #0x358]
100a71bb4:     	sub	x10, x27, #0x10
100a71bb8:     	ldr	x9, [x9, #0x270]
100a71bbc:     	ldr	x9, [x9, #0x10]
100a71bc0:     	ldr	x9, [x9, #0x2e8]
100a71bc4:     	ldr	x11, [x9, #0x8]
100a71bc8:     	str	x10, [x11]
100a71bcc:     	ldur	x12, [x27, #-0x8]
100a71bd0:     	and	x12, x12, #0x3
100a71bd4:     	orr	x11, x12, x11
100a71bd8:     	stp	x9, x11, [x27, #-0x10]
100a71bdc:     	str	x10, [x9, #0x8]
100a71be0:     	subs	x8, x8, #0x1
100a71be4:     	str	x8, [x22]
100a71be8:     	b.ne	0x100a71a10 <_impl_backend$services$director_camera_route_service$$$function__6_close+0x21c>
100a71bec:     	b	0x100a71a00 <_impl_backend$services$director_camera_route_service$$$function__6_close+0x20c>
100a71bf0:     	ldr	x8, [x27, #0x8]
100a71bf4:     	ldr	x8, [x8, #0x30]
100a71bf8:     	mov	x0, x27
100a71bfc:     	blr	x8
100a71c00:     	ldr	x8, [x22]
100a71c04:     	cbnz	x8, 0x100a71a6c <_impl_backend$services$director_camera_route_service$$$function__6_close+0x278>
100a71c08:     	ldr	x8, [x22, #0x8]
100a71c0c:     	ldr	x8, [x8, #0x30]
100a71c10:     	mov	x0, x22
100a71c14:     	blr	x8
100a71c18:     	ldr	x2, [x28, #0x6c8]
100a71c1c:     	mov	x0, x20
100a71c20:     	mov	x1, x19
100a71c24:     	mov	x3, x26
100a71c28:     	bl	0x10240d244 <_SET_ATTRIBUTE>
100a71c2c:     	tbz	w0, #0x0, 0x100a71b04 <_impl_backend$services$director_camera_route_service$$$function__6_close+0x310>
100a71c30:     	ldr	x8, [x26]
100a71c34:     	subs	x8, x8, #0x1
100a71c38:     	str	x8, [x26]
100a71c3c:     	b.ne	0x100a71c50 <_impl_backend$services$director_camera_route_service$$$function__6_close+0x45c>
100a71c40:     	ldr	x8, [x26, #0x8]
100a71c44:     	ldr	x8, [x8, #0x30]
100a71c48:     	mov	x0, x26
100a71c4c:     	blr	x8
100a71c50:     	adrp	x27, 0x102610000 <__MergedGlobals.103+0x340>
100a71c54:     	ldr	x2, [x27, #0x6d0]
100a71c58:     	mov	x0, x20
100a71c5c:     	mov	x1, x19
100a71c60:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
100a71c64:     	cbz	x0, 0x100a71dbc <_impl_backend$services$director_camera_route_service$$$function__6_close+0x5c8>
100a71c68:     	mov	x26, x0
100a71c6c:     	bl	0x100a66378 <_CHECK_IF_TRUE>
100a71c70:     	cmn	w0, #0x1
100a71c74:     	b.eq	0x100a71ddc <_impl_backend$services$director_camera_route_service$$$function__6_close+0x5e8>
100a71c78:     	ldr	x8, [x26]
100a71c7c:     	subs	x8, x8, #0x1
100a71c80:     	str	x8, [x26]
100a71c84:     	b.ne	0x100a71ca0 <_impl_backend$services$director_camera_route_service$$$function__6_close+0x4ac>
100a71c88:     	ldr	x8, [x26, #0x8]
100a71c8c:     	ldr	x8, [x8, #0x30]
100a71c90:     	mov	x28, x0
100a71c94:     	mov	x0, x26
100a71c98:     	blr	x8
100a71c9c:     	mov	x0, x28
100a71ca0:     	cbz	w0, 0x100a71d3c <_impl_backend$services$director_camera_route_service$$$function__6_close+0x548>
100a71ca4:     	ldr	x2, [x27, #0x6d0]
100a71ca8:     	mov	x0, x20
100a71cac:     	mov	x1, x19
100a71cb0:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
100a71cb4:     	cbz	x0, 0x100a71e0c <_impl_backend$services$director_camera_route_service$$$function__6_close+0x618>
100a71cb8:     	mov	x26, x0
100a71cbc:     	mov	w8, #0x8d               ; =141
100a71cc0:     	str	w8, [x21, #0x28]
100a71cc4:     	adrp	x8, 0x102610000 <__MergedGlobals.103+0x340>
100a71cc8:     	ldr	x2, [x8, #0xb58]
100a71ccc:     	mov	x0, x20
100a71cd0:     	mov	x1, x26
100a71cd4:     	bl	0x1025753f4 <_CALL_METHOD_NO_ARGS>
100a71cd8:     	ldr	x8, [x26]
100a71cdc:     	subs	x8, x8, #0x1
100a71ce0:     	str	x8, [x26]
100a71ce4:     	b.ne	0x100a71d00 <_impl_backend$services$director_camera_route_service$$$function__6_close+0x50c>
100a71ce8:     	ldr	x8, [x26, #0x8]
100a71cec:     	ldr	x8, [x8, #0x30]
100a71cf0:     	mov	x28, x0
100a71cf4:     	mov	x0, x26
100a71cf8:     	blr	x8
100a71cfc:     	mov	x0, x28
100a71d00:     	cbz	x0, 0x100a71e0c <_impl_backend$services$director_camera_route_service$$$function__6_close+0x618>
100a71d04:     	ldr	x8, [x0]
100a71d08:     	subs	x8, x8, #0x1
100a71d0c:     	str	x8, [x0]
100a71d10:     	b.ne	0x100a71d20 <_impl_backend$services$director_camera_route_service$$$function__6_close+0x52c>
100a71d14:     	ldr	x8, [x0, #0x8]
100a71d18:     	ldr	x8, [x8, #0x30]
100a71d1c:     	blr	x8
100a71d20:     	ldr	x2, [x27, #0x6d0]
100a71d24:     	adrp	x3, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100a71d28:     	ldr	x3, [x3, #0x388]
100a71d2c:     	mov	x0, x20
100a71d30:     	mov	x1, x19
100a71d34:     	bl	0x10240d244 <_SET_ATTRIBUTE>
100a71d38:     	tbz	w0, #0x0, 0x100a71e64 <_impl_backend$services$director_camera_route_service$$$function__6_close+0x670>
100a71d3c:     	adrp	x8, 0x102610000 <__MergedGlobals.103+0x340>
100a71d40:     	ldr	x2, [x8, #0x6d8]
100a71d44:     	adrp	x3, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100a71d48:     	ldr	x3, [x3, #0x388]
100a71d4c:     	mov	x0, x20
100a71d50:     	mov	x1, x19
100a71d54:     	bl	0x10240d244 <_SET_ATTRIBUTE>
100a71d58:     	tbz	w0, #0x0, 0x100a71e2c <_impl_backend$services$director_camera_route_service$$$function__6_close+0x638>
100a71d5c:     	mov	w8, #0x8a               ; =138
100a71d60:     	str	w8, [x21, #0x28]
100a71d64:     	adrp	x8, 0x102610000 <__MergedGlobals.103+0x340>
100a71d68:     	ldr	x2, [x8, #0x7a0]
100a71d6c:     	mov	x0, x20
100a71d70:     	mov	x1, x23
100a71d74:     	bl	0x102570d5c <_CALL_FUNCTION_WITH_POS_ARGS3>
100a71d78:     	cbz	x0, 0x100a71e84 <_impl_backend$services$director_camera_route_service$$$function__6_close+0x690>
100a71d7c:     	ldr	x8, [x0]
100a71d80:     	subs	x8, x8, #0x1
100a71d84:     	str	x8, [x0]
100a71d88:     	adrp	x26, 0x102610000 <__MergedGlobals.103+0x340>
100a71d8c:     	adrp	x27, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100a71d90:     	ldr	x27, [x27, #0x388]
100a71d94:     	b.ne	0x100a71da4 <_impl_backend$services$director_camera_route_service$$$function__6_close+0x5b0>
100a71d98:     	ldr	x8, [x0, #0x8]
100a71d9c:     	ldr	x8, [x8, #0x30]
100a71da0:     	blr	x8
100a71da4:     	adrp	x28, 0x102610000 <__MergedGlobals.103+0x340>
100a71da8:     	ldr	x8, [x24]
100a71dac:     	subs	x8, x8, #0x1
100a71db0:     	str	x8, [x24]
100a71db4:     	b.ne	0x100a72544 <_impl_backend$services$director_camera_route_service$$$function__6_close+0xd50>
100a71db8:     	b	0x100a725e4 <_impl_backend$services$director_camera_route_service$$$function__6_close+0xdf0>
100a71dbc:     	ldr	q0, [x20, #0x60]
100a71dc0:     	stur	q0, [x29, #-0xa0]
100a71dc4:     	ldr	x8, [x20, #0x70]
100a71dc8:     	stur	x8, [x29, #-0x90]
100a71dcc:     	stp	xzr, xzr, [x20, #0x68]
100a71dd0:     	str	xzr, [x20, #0x60]
100a71dd4:     	mov	w1, #0x8c               ; =140
100a71dd8:     	b	0x100a71f78 <_impl_backend$services$director_camera_route_service$$$function__6_close+0x784>
100a71ddc:     	ldr	q0, [x20, #0x60]
100a71de0:     	stur	q0, [x29, #-0xa0]
100a71de4:     	ldr	x8, [x20, #0x70]
100a71de8:     	stur	x8, [x29, #-0x90]
100a71dec:     	stp	xzr, xzr, [x20, #0x68]
100a71df0:     	str	xzr, [x20, #0x60]
100a71df4:     	ldr	x8, [x26]
100a71df8:     	subs	x8, x8, #0x1
100a71dfc:     	str	x8, [x26]
100a71e00:     	b.eq	0x100a71e4c <_impl_backend$services$director_camera_route_service$$$function__6_close+0x658>
100a71e04:     	mov	w1, #0x8c               ; =140
100a71e08:     	b	0x100a71f78 <_impl_backend$services$director_camera_route_service$$$function__6_close+0x784>
100a71e0c:     	ldr	q0, [x20, #0x60]
100a71e10:     	stur	q0, [x29, #-0xa0]
100a71e14:     	ldr	x8, [x20, #0x70]
100a71e18:     	stur	x8, [x29, #-0x90]
100a71e1c:     	stp	xzr, xzr, [x20, #0x68]
100a71e20:     	str	xzr, [x20, #0x60]
100a71e24:     	mov	w1, #0x8d               ; =141
100a71e28:     	b	0x100a71f78 <_impl_backend$services$director_camera_route_service$$$function__6_close+0x784>
100a71e2c:     	ldr	q0, [x20, #0x60]
100a71e30:     	stur	q0, [x29, #-0xa0]
100a71e34:     	ldr	x8, [x20, #0x70]
100a71e38:     	stur	x8, [x29, #-0x90]
100a71e3c:     	stp	xzr, xzr, [x20, #0x68]
100a71e40:     	str	xzr, [x20, #0x60]
100a71e44:     	mov	w1, #0x8f               ; =143
100a71e48:     	b	0x100a71f78 <_impl_backend$services$director_camera_route_service$$$function__6_close+0x784>
100a71e4c:     	ldr	x8, [x26, #0x8]
100a71e50:     	ldr	x8, [x8, #0x30]
100a71e54:     	mov	x0, x26
100a71e58:     	blr	x8
100a71e5c:     	mov	w1, #0x8c               ; =140
100a71e60:     	b	0x100a71f78 <_impl_backend$services$director_camera_route_service$$$function__6_close+0x784>
100a71e64:     	ldr	q0, [x20, #0x60]
100a71e68:     	stur	q0, [x29, #-0xa0]
100a71e6c:     	ldr	x8, [x20, #0x70]
100a71e70:     	stur	x8, [x29, #-0x90]
100a71e74:     	stp	xzr, xzr, [x20, #0x68]
100a71e78:     	str	xzr, [x20, #0x60]
100a71e7c:     	mov	w1, #0x8e               ; =142
100a71e80:     	b	0x100a71f78 <_impl_backend$services$director_camera_route_service$$$function__6_close+0x784>
100a71e84:     	ldr	q0, [x20, #0x60]
100a71e88:     	stur	q0, [x29, #-0xa0]
100a71e8c:     	ldr	x8, [x20, #0x70]
100a71e90:     	stur	x8, [x29, #-0x90]
100a71e94:     	stp	xzr, xzr, [x20, #0x68]
100a71e98:     	str	xzr, [x20, #0x60]
100a71e9c:     	b	0x100a725bc <_impl_backend$services$director_camera_route_service$$$function__6_close+0xdc8>
100a71ea0:     	sub	x1, x29, #0xa0
100a71ea4:     	add	x2, sp, #0xc0
100a71ea8:     	mov	x0, x20
100a71eac:     	bl	0x1024b1ea8 <_impl_backend$services$director_camera_route_service$$$function__6_close.cold.2>
100a71eb0:     	b	0x100a71ec4 <_impl_backend$services$director_camera_route_service$$$function__6_close+0x6d0>
100a71eb4:     	sub	x1, x29, #0xa0
100a71eb8:     	add	x2, sp, #0xc0
100a71ebc:     	mov	x0, x20
100a71ec0:     	bl	0x1024b1e30 <_impl_backend$services$director_camera_route_service$$$function__6_close.cold.1>
100a71ec4:     	ldr	x26, [sp, #0xc0]
100a71ec8:     	ldur	q0, [x29, #-0xa0]
100a71ecc:     	str	q0, [sp, #0xc0]
100a71ed0:     	ldur	x8, [x29, #-0x90]
100a71ed4:     	str	x8, [sp, #0xd0]
100a71ed8:     	stp	xzr, xzr, [x29, #-0x98]
100a71edc:     	stur	xzr, [x29, #-0xa0]
100a71ee0:     	ldr	x8, [x27]
100a71ee4:     	subs	x8, x8, #0x1
100a71ee8:     	str	x8, [x27]
100a71eec:     	b.ne	0x100a71f00 <_impl_backend$services$director_camera_route_service$$$function__6_close+0x70c>
100a71ef0:     	ldr	x8, [x27, #0x8]
100a71ef4:     	ldr	x8, [x8, #0x30]
100a71ef8:     	mov	x0, x27
100a71efc:     	blr	x8
100a71f00:     	ldr	q0, [sp, #0xc0]
100a71f04:     	str	q0, [sp, #0xa0]
100a71f08:     	ldr	x8, [sp, #0xd0]
100a71f0c:     	str	x8, [sp, #0xb0]
100a71f10:     	stp	xzr, xzr, [x29, #-0x98]
100a71f14:     	stur	xzr, [x29, #-0xa0]
100a71f18:     	cbz	x22, 0x100a71f40 <_impl_backend$services$director_camera_route_service$$$function__6_close+0x74c>
100a71f1c:     	ldr	x8, [x22]
100a71f20:     	subs	x8, x8, #0x1
100a71f24:     	str	x8, [x22]
100a71f28:     	b.ne	0x100a71f3c <_impl_backend$services$director_camera_route_service$$$function__6_close+0x748>
100a71f2c:     	ldr	x8, [x22, #0x8]
100a71f30:     	ldr	x8, [x8, #0x30]
100a71f34:     	mov	x0, x22
100a71f38:     	blr	x8
100a71f3c:     	mov	x22, #0x0               ; =0
100a71f40:     	cbz	x26, 0x100a71f64 <_impl_backend$services$director_camera_route_service$$$function__6_close+0x770>
100a71f44:     	ldr	x8, [x26]
100a71f48:     	subs	x8, x8, #0x1
100a71f4c:     	str	x8, [x26]
100a71f50:     	b.ne	0x100a71f64 <_impl_backend$services$director_camera_route_service$$$function__6_close+0x770>
100a71f54:     	ldr	x8, [x26, #0x8]
100a71f58:     	ldr	x8, [x8, #0x30]
100a71f5c:     	mov	x0, x26
100a71f60:     	blr	x8
100a71f64:     	ldr	q0, [sp, #0xa0]
100a71f68:     	stur	q0, [x29, #-0xa0]
100a71f6c:     	ldr	x8, [sp, #0xb0]
100a71f70:     	stur	x8, [x29, #-0x90]
100a71f74:     	mov	w1, #0x8b               ; =139
100a71f78:     	ldur	q0, [x29, #-0xa0]
100a71f7c:     	str	q0, [sp, #0x80]
100a71f80:     	ldur	x8, [x29, #-0x90]
100a71f84:     	str	x8, [sp, #0x90]
100a71f88:     	stp	xzr, xzr, [x29, #-0x98]
100a71f8c:     	stur	xzr, [x29, #-0xa0]
100a71f90:     	ldr	x28, [x20, #0x140]
100a71f94:     	cbz	x28, 0x100a71fa4 <_impl_backend$services$director_camera_route_service$$$function__6_close+0x7b0>
100a71f98:     	ldr	x8, [x28]
100a71f9c:     	add	x8, x8, #0x1
100a71fa0:     	str	x8, [x28]
100a71fa4:     	ldr	x26, [sp, #0x90]
100a71fa8:     	mov	x0, x21
100a71fac:     	bl	0x102443930 <_MAKE_TRACEBACK>
100a71fb0:     	cbz	x26, 0x100a71fd8 <_impl_backend$services$director_camera_route_service$$$function__6_close+0x7e4>
100a71fb4:     	str	x26, [x0, #0x10]
100a71fb8:     	ldr	x8, [x26]
100a71fbc:     	cbnz	x8, 0x100a71fd8 <_impl_backend$services$director_camera_route_service$$$function__6_close+0x7e4>
100a71fc0:     	ldr	x8, [x26, #0x8]
100a71fc4:     	ldr	x8, [x8, #0x30]
100a71fc8:     	mov	x27, x0
100a71fcc:     	mov	x0, x26
100a71fd0:     	blr	x8
100a71fd4:     	mov	x0, x27
100a71fd8:     	str	x0, [sp, #0x90]
100a71fdc:     	add	x1, sp, #0x80
100a71fe0:     	mov	x0, x20
100a71fe4:     	bl	0x100a66f9c <_PUBLISH_CURRENT_EXCEPTION>
100a71fe8:     	ldr	x8, [x20, #0x140]
100a71fec:     	ldr	x1, [x8, #0x8]
100a71ff0:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100a71ff4:     	ldr	x8, [x8, #0xc0]
100a71ff8:     	ldr	x2, [x8]
100a71ffc:     	mov	x0, x20
100a72000:     	bl	0x100a670dc <_EXCEPTION_MATCH_BOOL>
100a72004:     	mov	x26, x0
100a72008:     	cbz	w0, 0x100a72134 <_impl_backend$services$director_camera_route_service$$$function__6_close+0x940>
100a7200c:     	ldr	x8, [x20, #0x140]
100a72010:     	ldr	x9, [x8, #0x8]
100a72014:     	ldr	x10, [x8, #0x28]
100a72018:     	cmp	x10, #0x0
100a7201c:     	adrp	x11, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100a72020:     	ldr	x11, [x11, #0x388]
100a72024:     	csel	x10, x11, x10, eq
100a72028:     	mov	w11, #0x8a              ; =138
100a7202c:     	str	w11, [x21, #0x28]
100a72030:     	stp	x9, x8, [x29, #-0x80]
100a72034:     	stur	x10, [x29, #-0x70]
100a72038:     	sub	x2, x29, #0x80
100a7203c:     	mov	x0, x20
100a72040:     	mov	x1, x23
100a72044:     	bl	0x10256b2c0 <_CALL_FUNCTION_WITH_ARGS3>
100a72048:     	cbz	x0, 0x100a72114 <_impl_backend$services$director_camera_route_service$$$function__6_close+0x920>
100a7204c:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100a72050:     	ldr	x8, [x8, #0x3a0]
100a72054:     	cmp	x0, x8
100a72058:     	b.eq	0x100a720e8 <_impl_backend$services$director_camera_route_service$$$function__6_close+0x8f4>
100a7205c:     	mov	w27, #0x0               ; =0
100a72060:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100a72064:     	ldr	x8, [x8, #0x380]
100a72068:     	cmp	x0, x8
100a7206c:     	b.eq	0x100a720ec <_impl_backend$services$director_camera_route_service$$$function__6_close+0x8f8>
100a72070:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100a72074:     	ldr	x8, [x8, #0x388]
100a72078:     	cmp	x0, x8
100a7207c:     	b.eq	0x100a720ec <_impl_backend$services$director_camera_route_service$$$function__6_close+0x8f8>
100a72080:     	ldr	x8, [x0, #0x8]
100a72084:     	ldr	x9, [x8, #0x60]
100a72088:     	cbz	x9, 0x100a720a4 <_impl_backend$services$director_camera_route_service$$$function__6_close+0x8b0>
100a7208c:     	ldr	x9, [x9, #0x48]
100a72090:     	cbz	x9, 0x100a720a4 <_impl_backend$services$director_camera_route_service$$$function__6_close+0x8b0>
100a72094:     	str	x0, [sp, #0x18]
100a72098:     	blr	x9
100a7209c:     	sxtw	x0, w0
100a720a0:     	b	0x100a720d8 <_impl_backend$services$director_camera_route_service$$$function__6_close+0x8e4>
100a720a4:     	ldr	x9, [x8, #0x70]
100a720a8:     	cbz	x9, 0x100a720c0 <_impl_backend$services$director_camera_route_service$$$function__6_close+0x8cc>
100a720ac:     	ldr	x9, [x9]
100a720b0:     	cbz	x9, 0x100a720c0 <_impl_backend$services$director_camera_route_service$$$function__6_close+0x8cc>
100a720b4:     	str	x0, [sp, #0x18]
100a720b8:     	blr	x9
100a720bc:     	b	0x100a720d8 <_impl_backend$services$director_camera_route_service$$$function__6_close+0x8e4>
100a720c0:     	ldr	x8, [x8, #0x68]
100a720c4:     	cbz	x8, 0x100a720e8 <_impl_backend$services$director_camera_route_service$$$function__6_close+0x8f4>
100a720c8:     	ldr	x8, [x8]
100a720cc:     	cbz	x8, 0x100a720e8 <_impl_backend$services$director_camera_route_service$$$function__6_close+0x8f4>
100a720d0:     	str	x0, [sp, #0x18]
100a720d4:     	blr	x8
100a720d8:     	cmp	x0, #0x0
100a720dc:     	b.le	0x100a72688 <_impl_backend$services$director_camera_route_service$$$function__6_close+0xe94>
100a720e0:     	mov	w27, #0x1               ; =1
100a720e4:     	b	0x100a7268c <_impl_backend$services$director_camera_route_service$$$function__6_close+0xe98>
100a720e8:     	mov	w27, #0x1               ; =1
100a720ec:     	ldr	x8, [x0]
100a720f0:     	subs	x8, x8, #0x1
100a720f4:     	str	x8, [x0]
100a720f8:     	b.ne	0x100a72108 <_impl_backend$services$director_camera_route_service$$$function__6_close+0x914>
100a720fc:     	ldr	x8, [x0, #0x8]
100a72100:     	ldr	x8, [x8, #0x30]
100a72104:     	blr	x8
100a72108:     	cbz	w27, 0x100a72134 <_impl_backend$services$director_camera_route_service$$$function__6_close+0x940>
100a7210c:     	cmn	w27, #0x1
100a72110:     	b.ne	0x100a72508 <_impl_backend$services$director_camera_route_service$$$function__6_close+0xd14>
100a72114:     	ldr	q0, [x20, #0x60]
100a72118:     	stur	q0, [x29, #-0xa0]
100a7211c:     	ldr	x8, [x20, #0x70]
100a72120:     	stur	x8, [x29, #-0x90]
100a72124:     	stp	xzr, xzr, [x20, #0x68]
100a72128:     	str	xzr, [x20, #0x60]
100a7212c:     	mov	w27, #0x8a              ; =138
100a72130:     	b	0x100a72164 <_impl_backend$services$director_camera_route_service$$$function__6_close+0x970>
100a72134:     	sub	x1, x29, #0xa0
100a72138:     	mov	x0, x20
100a7213c:     	bl	0x10241475c <_RERAISE_EXCEPTION>
100a72140:     	tbz	w0, #0x0, 0x100a727cc <_impl_backend$services$director_camera_route_service$$$function__6_close+0xfd8>
100a72144:     	mov	w27, #0x0               ; =0
100a72148:     	ldur	x8, [x29, #-0x90]
100a7214c:     	cbz	x8, 0x100a72164 <_impl_backend$services$director_camera_route_service$$$function__6_close+0x970>
100a72150:     	ldr	x9, [x8, #0x18]
100a72154:     	cmp	x9, x21
100a72158:     	b.ne	0x100a72164 <_impl_backend$services$director_camera_route_service$$$function__6_close+0x970>
100a7215c:     	ldr	w8, [x8, #0x24]
100a72160:     	str	w8, [x21, #0x28]
100a72164:     	ldur	q0, [x29, #-0xa0]
100a72168:     	stur	q0, [x29, #-0x80]
100a7216c:     	ldur	x8, [x29, #-0x90]
100a72170:     	stur	x8, [x29, #-0x70]
100a72174:     	stp	xzr, xzr, [x29, #-0x98]
100a72178:     	stur	xzr, [x29, #-0xa0]
100a7217c:     	ldr	x0, [x20, #0x140]
100a72180:     	str	x28, [x20, #0x140]
100a72184:     	cbz	x0, 0x100a721a4 <_impl_backend$services$director_camera_route_service$$$function__6_close+0x9b0>
100a72188:     	ldr	x8, [x0]
100a7218c:     	subs	x8, x8, #0x1
100a72190:     	str	x8, [x0]
100a72194:     	b.ne	0x100a721a4 <_impl_backend$services$director_camera_route_service$$$function__6_close+0x9b0>
100a72198:     	ldr	x8, [x0, #0x8]
100a7219c:     	ldr	x8, [x8, #0x30]
100a721a0:     	blr	x8
100a721a4:     	ldur	q0, [x29, #-0x80]
100a721a8:     	str	q0, [sp, #0x60]
100a721ac:     	ldur	x8, [x29, #-0x70]
100a721b0:     	str	x8, [sp, #0x70]
100a721b4:     	stp	xzr, xzr, [x29, #-0x98]
100a721b8:     	stur	xzr, [x29, #-0xa0]
100a721bc:     	cbz	w26, 0x100a724c8 <_impl_backend$services$director_camera_route_service$$$function__6_close+0xcd4>
100a721c0:     	ldur	q0, [x29, #-0x80]
100a721c4:     	stur	q0, [x29, #-0xa0]
100a721c8:     	ldur	x8, [x29, #-0x70]
100a721cc:     	stur	x8, [x29, #-0x90]
100a721d0:     	adrp	x26, 0x102610000 <__MergedGlobals.103+0x340>
100a721d4:     	ldur	q0, [x29, #-0xa0]
100a721d8:     	str	q0, [sp, #0x40]
100a721dc:     	ldur	x8, [x29, #-0x90]
100a721e0:     	str	x8, [sp, #0x50]
100a721e4:     	stp	xzr, xzr, [x29, #-0x98]
100a721e8:     	stur	xzr, [x29, #-0xa0]
100a721ec:     	ldr	x8, [x24]
100a721f0:     	subs	x8, x8, #0x1
100a721f4:     	str	x8, [x24]
100a721f8:     	b.ne	0x100a7220c <_impl_backend$services$director_camera_route_service$$$function__6_close+0xa18>
100a721fc:     	ldr	x8, [x24, #0x8]
100a72200:     	ldr	x8, [x8, #0x30]
100a72204:     	mov	x0, x24
100a72208:     	blr	x8
100a7220c:     	cbz	x25, 0x100a72230 <_impl_backend$services$director_camera_route_service$$$function__6_close+0xa3c>
100a72210:     	ldr	x8, [x25]
100a72214:     	subs	x8, x8, #0x1
100a72218:     	str	x8, [x25]
100a7221c:     	b.ne	0x100a72230 <_impl_backend$services$director_camera_route_service$$$function__6_close+0xa3c>
100a72220:     	ldr	x8, [x25, #0x8]
100a72224:     	ldr	x8, [x8, #0x30]
100a72228:     	mov	x0, x25
100a7222c:     	blr	x8
100a72230:     	cbz	x23, 0x100a72254 <_impl_backend$services$director_camera_route_service$$$function__6_close+0xa60>
100a72234:     	ldr	x8, [x23]
100a72238:     	subs	x8, x8, #0x1
100a7223c:     	str	x8, [x23]
100a72240:     	b.ne	0x100a72254 <_impl_backend$services$director_camera_route_service$$$function__6_close+0xa60>
100a72244:     	ldr	x8, [x23, #0x8]
100a72248:     	ldr	x8, [x8, #0x30]
100a7224c:     	mov	x0, x23
100a72250:     	blr	x8
100a72254:     	ldr	q0, [sp, #0x40]
100a72258:     	stur	q0, [x29, #-0xa0]
100a7225c:     	ldr	x8, [sp, #0x50]
100a72260:     	stur	x8, [x29, #-0x90]
100a72264:     	ldur	x23, [x29, #-0x90]
100a72268:     	cbz	x23, 0x100a722a0 <_impl_backend$services$director_camera_route_service$$$function__6_close+0xaac>
100a7226c:     	ldr	x8, [x23, #0x18]
100a72270:     	cmp	x8, x21
100a72274:     	b.eq	0x100a722e0 <_impl_backend$services$director_camera_route_service$$$function__6_close+0xaec>
100a72278:     	mov	x0, x21
100a7227c:     	mov	x1, x27
100a72280:     	bl	0x102443930 <_MAKE_TRACEBACK>
100a72284:     	str	x23, [x0, #0x10]
100a72288:     	ldr	x8, [x23]
100a7228c:     	add	x8, x8, #0x1
100a72290:     	str	x8, [x23]
100a72294:     	ldur	x8, [x29, #-0x90]
100a72298:     	cbnz	x8, 0x100a722b4 <_impl_backend$services$director_camera_route_service$$$function__6_close+0xac0>
100a7229c:     	b	0x100a722dc <_impl_backend$services$director_camera_route_service$$$function__6_close+0xae8>
100a722a0:     	mov	x0, x21
100a722a4:     	mov	x1, x27
100a722a8:     	bl	0x102443930 <_MAKE_TRACEBACK>
100a722ac:     	ldur	x8, [x29, #-0x90]
100a722b0:     	cbz	x8, 0x100a722dc <_impl_backend$services$director_camera_route_service$$$function__6_close+0xae8>
100a722b4:     	ldr	x9, [x8]
100a722b8:     	subs	x9, x9, #0x1
100a722bc:     	str	x9, [x8]
100a722c0:     	b.ne	0x100a722dc <_impl_backend$services$director_camera_route_service$$$function__6_close+0xae8>
100a722c4:     	ldr	x9, [x8, #0x8]
100a722c8:     	ldr	x9, [x9, #0x30]
100a722cc:     	mov	x23, x0
100a722d0:     	mov	x0, x8
100a722d4:     	blr	x9
100a722d8:     	mov	x0, x23
100a722dc:     	stur	x0, [x29, #-0x90]
100a722e0:     	stp	x19, x22, [sp]
100a722e4:     	adrp	x1, 0x102599000 <dyld_stub_binder+0x102599000>
100a722e8:     	add	x1, x1, #0x9e6
100a722ec:     	mov	x0, x21
100a722f0:     	bl	0x102408294 <_Nuitka_Frame_AttachLocals>
100a722f4:     	ldr	x0, [x26, #0x688]
100a722f8:     	cmp	x21, x0
100a722fc:     	b.ne	0x100a72320 <_impl_backend$services$director_camera_route_service$$$function__6_close+0xb2c>
100a72300:     	ldr	x8, [x0]
100a72304:     	subs	x8, x8, #0x1
100a72308:     	str	x8, [x0]
100a7230c:     	b.ne	0x100a7231c <_impl_backend$services$director_camera_route_service$$$function__6_close+0xb28>
100a72310:     	ldr	x8, [x0, #0x8]
100a72314:     	ldr	x8, [x8, #0x30]
100a72318:     	blr	x8
100a7231c:     	str	xzr, [x26, #0x688]
100a72320:     	ldr	x8, [x20, #0x38]
100a72324:     	ldr	x9, [x8, #0x8]
100a72328:     	ldp	x21, x9, [x9, #0x28]
100a7232c:     	str	x9, [x8, #0x8]
100a72330:     	mov	w8, #-0x1               ; =-1
100a72334:     	str	w8, [x21, #0x40]
100a72338:     	ldr	x0, [x21, #0x10]
100a7233c:     	cbz	x0, 0x100a72354 <_impl_backend$services$director_camera_route_service$$$function__6_close+0xb60>
100a72340:     	str	xzr, [x21, #0x10]
100a72344:     	ldr	x8, [x0]
100a72348:     	subs	x8, x8, #0x1
100a7234c:     	str	x8, [x0]
100a72350:     	b.eq	0x100a724a8 <_impl_backend$services$director_camera_route_service$$$function__6_close+0xcb4>
100a72354:     	ldr	x8, [x21]
100a72358:     	subs	x8, x8, #0x1
100a7235c:     	str	x8, [x21]
100a72360:     	b.ne	0x100a72374 <_impl_backend$services$director_camera_route_service$$$function__6_close+0xb80>
100a72364:     	ldr	x8, [x21, #0x8]
100a72368:     	ldr	x8, [x8, #0x30]
100a7236c:     	mov	x0, x21
100a72370:     	blr	x8
100a72374:     	str	xzr, [x21, #0x88]
100a72378:     	ldur	q0, [x29, #-0xa0]
100a7237c:     	str	q0, [sp, #0x20]
100a72380:     	ldur	x8, [x29, #-0x90]
100a72384:     	str	x8, [sp, #0x30]
100a72388:     	stp	xzr, xzr, [x29, #-0xa0]
100a7238c:     	stur	xzr, [x29, #-0x90]
100a72390:     	cbz	x22, 0x100a723b4 <_impl_backend$services$director_camera_route_service$$$function__6_close+0xbc0>
100a72394:     	ldr	x8, [x22]
100a72398:     	subs	x8, x8, #0x1
100a7239c:     	str	x8, [x22]
100a723a0:     	b.ne	0x100a723b4 <_impl_backend$services$director_camera_route_service$$$function__6_close+0xbc0>
100a723a4:     	ldr	x8, [x22, #0x8]
100a723a8:     	ldr	x8, [x8, #0x30]
100a723ac:     	mov	x0, x22
100a723b0:     	blr	x8
100a723b4:     	ldr	q0, [sp, #0x20]
100a723b8:     	stur	q0, [x29, #-0xa0]
100a723bc:     	ldr	x8, [sp, #0x30]
100a723c0:     	stur	x8, [x29, #-0x90]
100a723c4:     	ldr	x8, [x19]
100a723c8:     	subs	x8, x8, #0x1
100a723cc:     	str	x8, [x19]
100a723d0:     	b.ne	0x100a723e4 <_impl_backend$services$director_camera_route_service$$$function__6_close+0xbf0>
100a723d4:     	ldr	x8, [x19, #0x8]
100a723d8:     	ldr	x8, [x8, #0x30]
100a723dc:     	mov	x0, x19
100a723e0:     	blr	x8
100a723e4:     	ldur	x8, [x29, #-0x90]
100a723e8:     	ldp	x0, x21, [x20, #0x60]
100a723ec:     	ldr	x19, [x20, #0x70]
100a723f0:     	ldur	q0, [x29, #-0xa0]
100a723f4:     	str	q0, [x20, #0x60]
100a723f8:     	str	x8, [x20, #0x70]
100a723fc:     	cbz	x0, 0x100a7241c <_impl_backend$services$director_camera_route_service$$$function__6_close+0xc28>
100a72400:     	ldr	x8, [x0]
100a72404:     	subs	x8, x8, #0x1
100a72408:     	str	x8, [x0]
100a7240c:     	b.ne	0x100a7241c <_impl_backend$services$director_camera_route_service$$$function__6_close+0xc28>
100a72410:     	ldr	x8, [x0, #0x8]
100a72414:     	ldr	x8, [x8, #0x30]
100a72418:     	blr	x8
100a7241c:     	cbz	x21, 0x100a72440 <_impl_backend$services$director_camera_route_service$$$function__6_close+0xc4c>
100a72420:     	ldr	x8, [x21]
100a72424:     	subs	x8, x8, #0x1
100a72428:     	str	x8, [x21]
100a7242c:     	b.ne	0x100a72440 <_impl_backend$services$director_camera_route_service$$$function__6_close+0xc4c>
100a72430:     	ldr	x8, [x21, #0x8]
100a72434:     	ldr	x8, [x8, #0x30]
100a72438:     	mov	x0, x21
100a7243c:     	blr	x8
100a72440:     	mov	x0, #0x0                ; =0
100a72444:     	cbz	x19, 0x100a72470 <_impl_backend$services$director_camera_route_service$$$function__6_close+0xc7c>
100a72448:     	ldr	x8, [x19]
100a7244c:     	subs	x8, x8, #0x1
100a72450:     	str	x8, [x19]
100a72454:     	b.ne	0x100a72470 <_impl_backend$services$director_camera_route_service$$$function__6_close+0xc7c>
100a72458:     	ldr	x8, [x19, #0x8]
100a7245c:     	ldr	x8, [x8, #0x30]
100a72460:     	mov	x20, x0
100a72464:     	mov	x0, x19
100a72468:     	blr	x8
100a7246c:     	mov	x0, x20
100a72470:     	ldur	x8, [x29, #-0x60]
100a72474:     	adrp	x9, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100a72478:     	ldr	x9, [x9, #0x10]
100a7247c:     	ldr	x9, [x9]
100a72480:     	cmp	x9, x8
100a72484:     	b.ne	0x100a727dc <_impl_backend$services$director_camera_route_service$$$function__6_close+0xfe8>
100a72488:     	ldp	x29, x30, [sp, #0x180]
100a7248c:     	ldp	x20, x19, [sp, #0x170]
100a72490:     	ldp	x22, x21, [sp, #0x160]
100a72494:     	ldp	x24, x23, [sp, #0x150]
100a72498:     	ldp	x26, x25, [sp, #0x140]
100a7249c:     	ldp	x28, x27, [sp, #0x130]
100a724a0:     	add	sp, sp, #0x190
100a724a4:     	ret
100a724a8:     	ldr	x8, [x0, #0x8]
100a724ac:     	ldr	x8, [x8, #0x30]
100a724b0:     	blr	x8
100a724b4:     	ldr	x8, [x21]
100a724b8:     	subs	x8, x8, #0x1
100a724bc:     	str	x8, [x21]
100a724c0:     	b.ne	0x100a72374 <_impl_backend$services$director_camera_route_service$$$function__6_close+0xb80>
100a724c4:     	b	0x100a72364 <_impl_backend$services$director_camera_route_service$$$function__6_close+0xb70>
100a724c8:     	mov	w8, #0x8a               ; =138
100a724cc:     	str	w8, [x21, #0x28]
100a724d0:     	adrp	x8, 0x102610000 <__MergedGlobals.103+0x340>
100a724d4:     	ldr	x2, [x8, #0x7a0]
100a724d8:     	mov	x0, x20
100a724dc:     	mov	x1, x23
100a724e0:     	bl	0x102570d5c <_CALL_FUNCTION_WITH_POS_ARGS3>
100a724e4:     	cbz	x0, 0x100a7259c <_impl_backend$services$director_camera_route_service$$$function__6_close+0xda8>
100a724e8:     	ldr	x8, [x0]
100a724ec:     	subs	x8, x8, #0x1
100a724f0:     	str	x8, [x0]
100a724f4:     	b.ne	0x100a721c0 <_impl_backend$services$director_camera_route_service$$$function__6_close+0x9cc>
100a724f8:     	ldr	x8, [x0, #0x8]
100a724fc:     	ldr	x8, [x8, #0x30]
100a72500:     	blr	x8
100a72504:     	b	0x100a721c0 <_impl_backend$services$director_camera_route_service$$$function__6_close+0x9cc>
100a72508:     	ldr	x0, [x20, #0x140]
100a7250c:     	str	x28, [x20, #0x140]
100a72510:     	cbz	x0, 0x100a725c4 <_impl_backend$services$director_camera_route_service$$$function__6_close+0xdd0>
100a72514:     	ldr	x8, [x0]
100a72518:     	subs	x8, x8, #0x1
100a7251c:     	str	x8, [x0]
100a72520:     	adrp	x26, 0x102610000 <__MergedGlobals.103+0x340>
100a72524:     	adrp	x27, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100a72528:     	ldr	x27, [x27, #0x388]
100a7252c:     	adrp	x28, 0x102610000 <__MergedGlobals.103+0x340>
100a72530:     	b.eq	0x100a726a4 <_impl_backend$services$director_camera_route_service$$$function__6_close+0xeb0>
100a72534:     	ldr	x8, [x24]
100a72538:     	subs	x8, x8, #0x1
100a7253c:     	str	x8, [x24]
100a72540:     	b.eq	0x100a725e4 <_impl_backend$services$director_camera_route_service$$$function__6_close+0xdf0>
100a72544:     	ldr	x8, [x25]
100a72548:     	subs	x8, x8, #0x1
100a7254c:     	str	x8, [x25]
100a72550:     	b.eq	0x100a72604 <_impl_backend$services$director_camera_route_service$$$function__6_close+0xe10>
100a72554:     	ldr	x8, [x23]
100a72558:     	subs	x8, x8, #0x1
100a7255c:     	str	x8, [x23]
100a72560:     	b.eq	0x100a72624 <_impl_backend$services$director_camera_route_service$$$function__6_close+0xe30>
100a72564:     	cbz	x22, 0x100a72638 <_impl_backend$services$director_camera_route_service$$$function__6_close+0xe44>
100a72568:     	mov	x0, x22
100a7256c:     	bl	0x100a66378 <_CHECK_IF_TRUE>
100a72570:     	cbz	w0, 0x100a7273c <_impl_backend$services$director_camera_route_service$$$function__6_close+0xf48>
100a72574:     	cmn	w0, #0x1
100a72578:     	b.ne	0x100a726c4 <_impl_backend$services$director_camera_route_service$$$function__6_close+0xed0>
100a7257c:     	ldr	q0, [x20, #0x60]
100a72580:     	stur	q0, [x29, #-0xa0]
100a72584:     	ldr	x8, [x20, #0x70]
100a72588:     	stur	x8, [x29, #-0x90]
100a7258c:     	stp	xzr, xzr, [x20, #0x68]
100a72590:     	str	xzr, [x20, #0x60]
100a72594:     	mov	w27, #0x90              ; =144
100a72598:     	b	0x100a72264 <_impl_backend$services$director_camera_route_service$$$function__6_close+0xa70>
100a7259c:     	ldr	q0, [x20, #0x60]
100a725a0:     	stur	q0, [x29, #-0xa0]
100a725a4:     	ldr	x8, [x20, #0x70]
100a725a8:     	stur	x8, [x29, #-0x90]
100a725ac:     	stp	xzr, xzr, [x20, #0x68]
100a725b0:     	str	xzr, [x20, #0x60]
100a725b4:     	add	x0, sp, #0x60
100a725b8:     	bl	0x100a67210 <_RELEASE_ERROR_OCCURRED_STATE>
100a725bc:     	mov	w27, #0x8a              ; =138
100a725c0:     	b	0x100a721d0 <_impl_backend$services$director_camera_route_service$$$function__6_close+0x9dc>
100a725c4:     	adrp	x26, 0x102610000 <__MergedGlobals.103+0x340>
100a725c8:     	adrp	x27, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100a725cc:     	ldr	x27, [x27, #0x388]
100a725d0:     	adrp	x28, 0x102610000 <__MergedGlobals.103+0x340>
100a725d4:     	ldr	x8, [x24]
100a725d8:     	subs	x8, x8, #0x1
100a725dc:     	str	x8, [x24]
100a725e0:     	b.ne	0x100a72544 <_impl_backend$services$director_camera_route_service$$$function__6_close+0xd50>
100a725e4:     	ldr	x8, [x24, #0x8]
100a725e8:     	ldr	x8, [x8, #0x30]
100a725ec:     	mov	x0, x24
100a725f0:     	blr	x8
100a725f4:     	ldr	x8, [x25]
100a725f8:     	subs	x8, x8, #0x1
100a725fc:     	str	x8, [x25]
100a72600:     	b.ne	0x100a72554 <_impl_backend$services$director_camera_route_service$$$function__6_close+0xd60>
100a72604:     	ldr	x8, [x25, #0x8]
100a72608:     	ldr	x8, [x8, #0x30]
100a7260c:     	mov	x0, x25
100a72610:     	blr	x8
100a72614:     	ldr	x8, [x23]
100a72618:     	subs	x8, x8, #0x1
100a7261c:     	str	x8, [x23]
100a72620:     	b.ne	0x100a72564 <_impl_backend$services$director_camera_route_service$$$function__6_close+0xd70>
100a72624:     	ldr	x8, [x23, #0x8]
100a72628:     	ldr	x8, [x8, #0x30]
100a7262c:     	mov	x0, x23
100a72630:     	blr	x8
100a72634:     	cbnz	x22, 0x100a72568 <_impl_backend$services$director_camera_route_service$$$function__6_close+0xd74>
100a72638:     	ldr	x2, [x28, #0x6c8]
100a7263c:     	sub	x1, x29, #0xa0
100a72640:     	mov	x0, x20
100a72644:     	bl	0x10240f32c <_FORMAT_UNBOUND_LOCAL_ERROR>
100a72648:     	ldur	x8, [x29, #-0xa0]
100a7264c:     	cmp	x8, x27
100a72650:     	b.eq	0x100a72670 <_impl_backend$services$director_camera_route_service$$$function__6_close+0xe7c>
100a72654:     	cbz	x8, 0x100a72670 <_impl_backend$services$director_camera_route_service$$$function__6_close+0xe7c>
100a72658:     	sub	x8, x29, #0xa0
100a7265c:     	sub	x1, x29, #0xa0
100a72660:     	orr	x2, x8, #0x8
100a72664:     	add	x3, x8, #0x10
100a72668:     	mov	x0, x20
100a7266c:     	bl	0x10240f500 <_Nuitka_Err_NormalizeException>
100a72670:     	ldur	x1, [x29, #-0x98]
100a72674:     	ldr	x0, [x20, #0x140]
100a72678:     	bl	0x100a66dfc <_CHAIN_EXCEPTION>
100a7267c:     	mov	x22, #0x0               ; =0
100a72680:     	mov	w27, #0x90              ; =144
100a72684:     	b	0x100a72264 <_impl_backend$services$director_camera_route_service$$$function__6_close+0xa70>
100a72688:     	csetm	w27, ne
100a7268c:     	ldr	x0, [sp, #0x18]
100a72690:     	ldr	x8, [x0]
100a72694:     	subs	x8, x8, #0x1
100a72698:     	str	x8, [x0]
100a7269c:     	b.ne	0x100a72108 <_impl_backend$services$director_camera_route_service$$$function__6_close+0x914>
100a726a0:     	b	0x100a720fc <_impl_backend$services$director_camera_route_service$$$function__6_close+0x908>
100a726a4:     	ldr	x8, [x0, #0x8]
100a726a8:     	ldr	x8, [x8, #0x30]
100a726ac:     	blr	x8
100a726b0:     	ldr	x8, [x24]
100a726b4:     	subs	x8, x8, #0x1
100a726b8:     	str	x8, [x24]
100a726bc:     	b.ne	0x100a72544 <_impl_backend$services$director_camera_route_service$$$function__6_close+0xd50>
100a726c0:     	b	0x100a725e4 <_impl_backend$services$director_camera_route_service$$$function__6_close+0xdf0>
100a726c4:     	mov	w8, #0x91               ; =145
100a726c8:     	str	w8, [x21, #0x28]
100a726cc:     	adrp	x8, 0x102610000 <__MergedGlobals.103+0x340>
100a726d0:     	ldr	x2, [x8, #0xb60]
100a726d4:     	mov	x0, x20
100a726d8:     	mov	x1, x22
100a726dc:     	bl	0x1025753f4 <_CALL_METHOD_NO_ARGS>
100a726e0:     	cbz	x0, 0x100a7278c <_impl_backend$services$director_camera_route_service$$$function__6_close+0xf98>
100a726e4:     	ldr	x8, [x0]
100a726e8:     	subs	x8, x8, #0x1
100a726ec:     	str	x8, [x0]
100a726f0:     	b.ne	0x100a72700 <_impl_backend$services$director_camera_route_service$$$function__6_close+0xf0c>
100a726f4:     	ldr	x8, [x0, #0x8]
100a726f8:     	ldr	x8, [x8, #0x30]
100a726fc:     	blr	x8
100a72700:     	mov	w8, #0x92               ; =146
100a72704:     	str	w8, [x21, #0x28]
100a72708:     	adrp	x8, 0x102610000 <__MergedGlobals.103+0x340>
100a7270c:     	ldr	x2, [x8, #0x938]
100a72710:     	mov	x0, x20
100a72714:     	mov	x1, x22
100a72718:     	bl	0x1025753f4 <_CALL_METHOD_NO_ARGS>
100a7271c:     	cbz	x0, 0x100a727ac <_impl_backend$services$director_camera_route_service$$$function__6_close+0xfb8>
100a72720:     	ldr	x8, [x0]
100a72724:     	subs	x8, x8, #0x1
100a72728:     	str	x8, [x0]
100a7272c:     	b.ne	0x100a7273c <_impl_backend$services$director_camera_route_service$$$function__6_close+0xf48>
100a72730:     	ldr	x8, [x0, #0x8]
100a72734:     	ldr	x8, [x8, #0x30]
100a72738:     	blr	x8
100a7273c:     	ldr	x0, [x20, #0x38]
100a72740:     	bl	0x100a63b30 <_popFrameStack>
100a72744:     	ldr	x8, [x27]
100a72748:     	add	x8, x8, #0x1
100a7274c:     	str	x8, [x27]
100a72750:     	ldr	x8, [x22]
100a72754:     	subs	x8, x8, #0x1
100a72758:     	str	x8, [x22]
100a7275c:     	b.ne	0x100a72770 <_impl_backend$services$director_camera_route_service$$$function__6_close+0xf7c>
100a72760:     	ldr	x8, [x22, #0x8]
100a72764:     	ldr	x8, [x8, #0x30]
100a72768:     	mov	x0, x22
100a7276c:     	blr	x8
100a72770:     	ldr	x8, [x19]
100a72774:     	adrp	x0, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100a72778:     	ldr	x0, [x0, #0x388]
100a7277c:     	subs	x8, x8, #0x1
100a72780:     	str	x8, [x19]
100a72784:     	b.ne	0x100a72470 <_impl_backend$services$director_camera_route_service$$$function__6_close+0xc7c>
100a72788:     	b	0x100a72458 <_impl_backend$services$director_camera_route_service$$$function__6_close+0xc64>
100a7278c:     	ldr	q0, [x20, #0x60]
100a72790:     	stur	q0, [x29, #-0xa0]
100a72794:     	ldr	x8, [x20, #0x70]
100a72798:     	stur	x8, [x29, #-0x90]
100a7279c:     	stp	xzr, xzr, [x20, #0x68]
100a727a0:     	str	xzr, [x20, #0x60]
100a727a4:     	mov	w27, #0x91              ; =145
100a727a8:     	b	0x100a72264 <_impl_backend$services$director_camera_route_service$$$function__6_close+0xa70>
100a727ac:     	ldr	q0, [x20, #0x60]
100a727b0:     	stur	q0, [x29, #-0xa0]
100a727b4:     	ldr	x8, [x20, #0x70]
100a727b8:     	stur	x8, [x29, #-0x90]
100a727bc:     	stp	xzr, xzr, [x20, #0x68]
100a727c0:     	str	xzr, [x20, #0x60]
100a727c4:     	mov	w27, #0x92              ; =146
100a727c8:     	b	0x100a72264 <_impl_backend$services$director_camera_route_service$$$function__6_close+0xa70>
100a727cc:     	mov	w27, #0x8a              ; =138
100a727d0:     	ldur	x8, [x29, #-0x90]
100a727d4:     	cbnz	x8, 0x100a72150 <_impl_backend$services$director_camera_route_service$$$function__6_close+0x95c>
100a727d8:     	b	0x100a72164 <_impl_backend$services$director_camera_route_service$$$function__6_close+0x970>
100a727dc:     	bl	0x1025930f0 <dyld_stub_binder+0x1025930f0>

0000000100a727e0 <_impl_backend$services$director_camera_route_service$$$function__7_handle_post>:
100a727e0:     	sub	sp, sp, #0x170
100a727e4:     	stp	x28, x27, [sp, #0x110]
100a727e8:     	stp	x26, x25, [sp, #0x120]
100a727ec:     	stp	x24, x23, [sp, #0x130]
100a727f0:     	stp	x22, x21, [sp, #0x140]
100a727f4:     	stp	x20, x19, [sp, #0x150]
100a727f8:     	stp	x29, x30, [sp, #0x160]
100a727fc:     	add	x29, sp, #0x160
100a72800:     	mov	x23, x0
100a72804:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100a72808:     	ldr	x8, [x8, #0x10]
100a7280c:     	ldr	x8, [x8]
100a72810:     	stur	x8, [x29, #-0x60]
100a72814:     	ldp	x22, x28, [x2]
100a72818:     	ldp	x27, x19, [x2, #0x10]
100a7281c:     	stp	xzr, xzr, [x29, #-0xa0]
100a72820:     	stur	xzr, [x29, #-0x90]
100a72824:     	adrp	x21, 0x102610000 <__MergedGlobals.103+0x340>
100a72828:     	ldr	x24, [x21, #0x690]
100a7282c:     	cbz	x24, 0x100a7286c <_impl_backend$services$director_camera_route_service$$$function__7_handle_post+0x8c>
100a72830:     	ldr	x8, [x24]
100a72834:     	cmp	x8, #0x2
100a72838:     	b.lt	0x100a72848 <_impl_backend$services$director_camera_route_service$$$function__7_handle_post+0x68>
100a7283c:     	sub	x8, x8, #0x1
100a72840:     	str	x8, [x24]
100a72844:     	b	0x100a7286c <_impl_backend$services$director_camera_route_service$$$function__7_handle_post+0x8c>
100a72848:     	ldr	x9, [x24, #0x10]
100a7284c:     	cbz	x9, 0x100a72894 <_impl_backend$services$director_camera_route_service$$$function__7_handle_post+0xb4>
100a72850:     	subs	x8, x8, #0x1
100a72854:     	str	x8, [x24]
100a72858:     	b.ne	0x100a7286c <_impl_backend$services$director_camera_route_service$$$function__7_handle_post+0x8c>
100a7285c:     	ldr	x8, [x24, #0x8]
100a72860:     	ldr	x8, [x8, #0x30]
100a72864:     	mov	x0, x24
100a72868:     	blr	x8
100a7286c:     	adrp	x20, 0x102610000 <__MergedGlobals.103+0x340>
100a72870:     	add	x20, x20, #0x5b0
100a72874:     	ldr	x1, [x20]
100a72878:     	adrp	x8, 0x1025d1000 <_global_constants+0x88>
100a7287c:     	ldr	x2, [x8, #0xc20]
100a72880:     	mov	x0, x23
100a72884:     	mov	w3, #0x40               ; =64
100a72888:     	bl	0x102407d40 <_MAKE_FUNCTION_FRAME>
100a7288c:     	mov	x24, x0
100a72890:     	str	x0, [x20, #0xe0]
100a72894:     	ldr	x9, [x23, #0x38]
100a72898:     	add	x10, x24, #0x58
100a7289c:     	ldr	x8, [x9, #0x8]
100a728a0:     	str	x8, [x24, #0x88]
100a728a4:     	str	x10, [x9, #0x8]
100a728a8:     	cbz	x8, 0x100a728f4 <_impl_backend$services$director_camera_route_service$$$function__7_handle_post+0x114>
100a728ac:     	ldrb	w9, [x8, #0x45]
100a728b0:     	cmp	w9, #0x1
100a728b4:     	b.eq	0x100a728d4 <_impl_backend$services$director_camera_route_service$$$function__7_handle_post+0xf4>
100a728b8:     	ldr	x9, [x8, #0x38]
100a728bc:     	ldr	x10, [x8, #0x20]
100a728c0:     	ldrsw	x11, [x10, #0xa8]
100a728c4:     	add	x10, x10, x11, lsl #1
100a728c8:     	add	x10, x10, #0xb8
100a728cc:     	cmp	x9, x10
100a728d0:     	b.lo	0x100a728f4 <_impl_backend$services$director_camera_route_service$$$function__7_handle_post+0x114>
100a728d4:     	ldr	x9, [x24, #0x80]
100a728d8:     	cbz	x9, 0x100a728f4 <_impl_backend$services$director_camera_route_service$$$function__7_handle_post+0x114>
100a728dc:     	ldr	x8, [x8, #0x28]
100a728e0:     	str	x8, [x9, #0x10]
100a728e4:     	cbz	x8, 0x100a728f4 <_impl_backend$services$director_camera_route_service$$$function__7_handle_post+0x114>
100a728e8:     	ldr	x9, [x8]
100a728ec:     	add	x9, x9, #0x1
100a728f0:     	str	x9, [x8]
100a728f4:     	str	wzr, [x24, #0x40]
100a728f8:     	ldr	x8, [x24]
100a728fc:     	add	x8, x8, #0x1
100a72900:     	str	x8, [x24]
100a72904:     	adrp	x8, 0x102610000 <__MergedGlobals.103+0x340>
100a72908:     	ldr	x2, [x8, #0xb68]
100a7290c:     	mov	x0, x23
100a72910:     	mov	x1, x22
100a72914:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
100a72918:     	cbz	x0, 0x100a72990 <_impl_backend$services$director_camera_route_service$$$function__7_handle_post+0x1b0>
100a7291c:     	mov	x20, x0
100a72920:     	mov	x0, x27
100a72924:     	mov	x1, x20
100a72928:     	bl	0x1025898b4 <_RICH_COMPARE_NE_NBOOL_OBJECT_OBJECT>
100a7292c:     	mov	x21, x0
100a72930:     	ldr	x8, [x20]
100a72934:     	subs	x8, x8, #0x1
100a72938:     	str	x8, [x20]
100a7293c:     	b.eq	0x100a72c40 <_impl_backend$services$director_camera_route_service$$$function__7_handle_post+0x460>
100a72940:     	cmp	w21, #0x1
100a72944:     	b.eq	0x100a72c58 <_impl_backend$services$director_camera_route_service$$$function__7_handle_post+0x478>
100a72948:     	cmn	w21, #0x1
100a7294c:     	b.ne	0x100a72dd4 <_impl_backend$services$director_camera_route_service$$$function__7_handle_post+0x5f4>
100a72950:     	mov	x26, #0x0               ; =0
100a72954:     	mov	x25, #0x0               ; =0
100a72958:     	ldr	q0, [x23, #0x60]
100a7295c:     	stur	q0, [x29, #-0xa0]
100a72960:     	ldr	x20, [x23, #0x70]
100a72964:     	stur	x20, [x29, #-0x90]
100a72968:     	stp	xzr, xzr, [x23, #0x68]
100a7296c:     	str	xzr, [x23, #0x60]
100a72970:     	mov	w1, #0x95               ; =149
100a72974:     	adrp	x21, 0x102610000 <__MergedGlobals.103+0x340>
100a72978:     	cbnz	x20, 0x100a729b8 <_impl_backend$services$director_camera_route_service$$$function__7_handle_post+0x1d8>
100a7297c:     	mov	x0, x24
100a72980:     	bl	0x102443930 <_MAKE_TRACEBACK>
100a72984:     	ldur	x8, [x29, #-0x90]
100a72988:     	cbnz	x8, 0x100a729e4 <_impl_backend$services$director_camera_route_service$$$function__7_handle_post+0x204>
100a7298c:     	b	0x100a72a0c <_impl_backend$services$director_camera_route_service$$$function__7_handle_post+0x22c>
100a72990:     	mov	x26, #0x0               ; =0
100a72994:     	mov	x25, #0x0               ; =0
100a72998:     	ldr	q0, [x23, #0x60]
100a7299c:     	stur	q0, [x29, #-0xa0]
100a729a0:     	ldr	x20, [x23, #0x70]
100a729a4:     	stur	x20, [x29, #-0x90]
100a729a8:     	stp	xzr, xzr, [x23, #0x68]
100a729ac:     	str	xzr, [x23, #0x60]
100a729b0:     	mov	w1, #0x95               ; =149
100a729b4:     	cbz	x20, 0x100a7297c <_impl_backend$services$director_camera_route_service$$$function__7_handle_post+0x19c>
100a729b8:     	ldr	x8, [x20, #0x18]
100a729bc:     	cmp	x8, x24
100a729c0:     	b.eq	0x100a72a10 <_impl_backend$services$director_camera_route_service$$$function__7_handle_post+0x230>
100a729c4:     	mov	x0, x24
100a729c8:     	bl	0x102443930 <_MAKE_TRACEBACK>
100a729cc:     	str	x20, [x0, #0x10]
100a729d0:     	ldr	x8, [x20]
100a729d4:     	add	x8, x8, #0x1
100a729d8:     	str	x8, [x20]
100a729dc:     	ldur	x8, [x29, #-0x90]
100a729e0:     	cbz	x8, 0x100a72a0c <_impl_backend$services$director_camera_route_service$$$function__7_handle_post+0x22c>
100a729e4:     	ldr	x9, [x8]
100a729e8:     	subs	x9, x9, #0x1
100a729ec:     	str	x9, [x8]
100a729f0:     	b.ne	0x100a72a0c <_impl_backend$services$director_camera_route_service$$$function__7_handle_post+0x22c>
100a729f4:     	ldr	x9, [x8, #0x8]
100a729f8:     	ldr	x9, [x9, #0x30]
100a729fc:     	mov	x20, x0
100a72a00:     	mov	x0, x8
100a72a04:     	blr	x9
100a72a08:     	mov	x0, x20
100a72a0c:     	stur	x0, [x29, #-0x90]
100a72a10:     	stp	xzr, xzr, [sp, #0x30]
100a72a14:     	stp	x25, x26, [sp, #0x20]
100a72a18:     	stp	x27, x19, [sp, #0x10]
100a72a1c:     	adrp	x1, 0x102599000 <dyld_stub_binder+0x102599000>
100a72a20:     	add	x1, x1, #0xbd2
100a72a24:     	stp	x22, x28, [sp]
100a72a28:     	mov	x0, x24
100a72a2c:     	bl	0x102408294 <_Nuitka_Frame_AttachLocals>
100a72a30:     	ldr	x0, [x21, #0x690]
100a72a34:     	cmp	x24, x0
100a72a38:     	b.ne	0x100a72a5c <_impl_backend$services$director_camera_route_service$$$function__7_handle_post+0x27c>
100a72a3c:     	ldr	x8, [x0]
100a72a40:     	subs	x8, x8, #0x1
100a72a44:     	str	x8, [x0]
100a72a48:     	b.ne	0x100a72a58 <_impl_backend$services$director_camera_route_service$$$function__7_handle_post+0x278>
100a72a4c:     	ldr	x8, [x0, #0x8]
100a72a50:     	ldr	x8, [x8, #0x30]
100a72a54:     	blr	x8
100a72a58:     	str	xzr, [x21, #0x690]
100a72a5c:     	ldr	x8, [x23, #0x38]
100a72a60:     	ldr	x9, [x8, #0x8]
100a72a64:     	ldp	x20, x9, [x9, #0x28]
100a72a68:     	str	x9, [x8, #0x8]
100a72a6c:     	mov	w8, #-0x1               ; =-1
100a72a70:     	str	w8, [x20, #0x40]
100a72a74:     	ldr	x0, [x20, #0x10]
100a72a78:     	cbz	x0, 0x100a72a90 <_impl_backend$services$director_camera_route_service$$$function__7_handle_post+0x2b0>
100a72a7c:     	str	xzr, [x20, #0x10]
100a72a80:     	ldr	x8, [x0]
100a72a84:     	subs	x8, x8, #0x1
100a72a88:     	str	x8, [x0]
100a72a8c:     	b.eq	0x100a72e14 <_impl_backend$services$director_camera_route_service$$$function__7_handle_post+0x634>
100a72a90:     	ldr	x8, [x20]
100a72a94:     	subs	x8, x8, #0x1
100a72a98:     	str	x8, [x20]
100a72a9c:     	b.ne	0x100a72ab0 <_impl_backend$services$director_camera_route_service$$$function__7_handle_post+0x2d0>
100a72aa0:     	ldr	x8, [x20, #0x8]
100a72aa4:     	ldr	x8, [x8, #0x30]
100a72aa8:     	mov	x0, x20
100a72aac:     	blr	x8
100a72ab0:     	str	xzr, [x20, #0x88]
100a72ab4:     	ldur	q0, [x29, #-0xa0]
100a72ab8:     	str	q0, [sp, #0x60]
100a72abc:     	ldur	x8, [x29, #-0x90]
100a72ac0:     	str	x8, [sp, #0x70]
100a72ac4:     	stp	xzr, xzr, [x29, #-0xa0]
100a72ac8:     	stur	xzr, [x29, #-0x90]
100a72acc:     	cbz	x25, 0x100a72af0 <_impl_backend$services$director_camera_route_service$$$function__7_handle_post+0x310>
100a72ad0:     	ldr	x8, [x25]
100a72ad4:     	subs	x8, x8, #0x1
100a72ad8:     	str	x8, [x25]
100a72adc:     	b.ne	0x100a72af0 <_impl_backend$services$director_camera_route_service$$$function__7_handle_post+0x310>
100a72ae0:     	ldr	x8, [x25, #0x8]
100a72ae4:     	ldr	x8, [x8, #0x30]
100a72ae8:     	mov	x0, x25
100a72aec:     	blr	x8
100a72af0:     	cbz	x26, 0x100a72b14 <_impl_backend$services$director_camera_route_service$$$function__7_handle_post+0x334>
100a72af4:     	ldr	x8, [x26]
100a72af8:     	subs	x8, x8, #0x1
100a72afc:     	str	x8, [x26]
100a72b00:     	b.ne	0x100a72b14 <_impl_backend$services$director_camera_route_service$$$function__7_handle_post+0x334>
100a72b04:     	ldr	x8, [x26, #0x8]
100a72b08:     	ldr	x8, [x8, #0x30]
100a72b0c:     	mov	x0, x26
100a72b10:     	blr	x8
100a72b14:     	ldr	q0, [sp, #0x60]
100a72b18:     	stur	q0, [x29, #-0xa0]
100a72b1c:     	ldr	x8, [sp, #0x70]
100a72b20:     	stur	x8, [x29, #-0x90]
100a72b24:     	ldr	x8, [x22]
100a72b28:     	subs	x8, x8, #0x1
100a72b2c:     	str	x8, [x22]
100a72b30:     	b.eq	0x100a72bcc <_impl_backend$services$director_camera_route_service$$$function__7_handle_post+0x3ec>
100a72b34:     	ldr	x8, [x28]
100a72b38:     	subs	x8, x8, #0x1
100a72b3c:     	str	x8, [x28]
100a72b40:     	b.eq	0x100a72bec <_impl_backend$services$director_camera_route_service$$$function__7_handle_post+0x40c>
100a72b44:     	ldr	x8, [x27]
100a72b48:     	subs	x8, x8, #0x1
100a72b4c:     	str	x8, [x27]
100a72b50:     	b.eq	0x100a72c0c <_impl_backend$services$director_camera_route_service$$$function__7_handle_post+0x42c>
100a72b54:     	ldr	x8, [x19]
100a72b58:     	subs	x8, x8, #0x1
100a72b5c:     	str	x8, [x19]
100a72b60:     	b.eq	0x100a72c2c <_impl_backend$services$director_camera_route_service$$$function__7_handle_post+0x44c>
100a72b64:     	ldur	x8, [x29, #-0x90]
100a72b68:     	ldp	x0, x20, [x23, #0x60]
100a72b6c:     	ldr	x19, [x23, #0x70]
100a72b70:     	ldur	q0, [x29, #-0xa0]
100a72b74:     	str	q0, [x23, #0x60]
100a72b78:     	str	x8, [x23, #0x70]
100a72b7c:     	cbz	x0, 0x100a72b9c <_impl_backend$services$director_camera_route_service$$$function__7_handle_post+0x3bc>
100a72b80:     	ldr	x8, [x0]
100a72b84:     	subs	x8, x8, #0x1
100a72b88:     	str	x8, [x0]
100a72b8c:     	b.ne	0x100a72b9c <_impl_backend$services$director_camera_route_service$$$function__7_handle_post+0x3bc>
100a72b90:     	ldr	x8, [x0, #0x8]
100a72b94:     	ldr	x8, [x8, #0x30]
100a72b98:     	blr	x8
100a72b9c:     	cbz	x20, 0x100a72bc0 <_impl_backend$services$director_camera_route_service$$$function__7_handle_post+0x3e0>
100a72ba0:     	ldr	x8, [x20]
100a72ba4:     	subs	x8, x8, #0x1
100a72ba8:     	str	x8, [x20]
100a72bac:     	b.ne	0x100a72bc0 <_impl_backend$services$director_camera_route_service$$$function__7_handle_post+0x3e0>
100a72bb0:     	ldr	x8, [x20, #0x8]
100a72bb4:     	ldr	x8, [x8, #0x30]
100a72bb8:     	mov	x0, x20
100a72bbc:     	blr	x8
100a72bc0:     	mov	x27, #0x0               ; =0
100a72bc4:     	cbnz	x19, 0x100a72d78 <_impl_backend$services$director_camera_route_service$$$function__7_handle_post+0x598>
100a72bc8:     	b	0x100a72d98 <_impl_backend$services$director_camera_route_service$$$function__7_handle_post+0x5b8>
100a72bcc:     	ldr	x8, [x22, #0x8]
100a72bd0:     	ldr	x8, [x8, #0x30]
100a72bd4:     	mov	x0, x22
100a72bd8:     	blr	x8
100a72bdc:     	ldr	x8, [x28]
100a72be0:     	subs	x8, x8, #0x1
100a72be4:     	str	x8, [x28]
100a72be8:     	b.ne	0x100a72b44 <_impl_backend$services$director_camera_route_service$$$function__7_handle_post+0x364>
100a72bec:     	ldr	x8, [x28, #0x8]
100a72bf0:     	ldr	x8, [x8, #0x30]
100a72bf4:     	mov	x0, x28
100a72bf8:     	blr	x8
100a72bfc:     	ldr	x8, [x27]
100a72c00:     	subs	x8, x8, #0x1
100a72c04:     	str	x8, [x27]
100a72c08:     	b.ne	0x100a72b54 <_impl_backend$services$director_camera_route_service$$$function__7_handle_post+0x374>
100a72c0c:     	ldr	x8, [x27, #0x8]
100a72c10:     	ldr	x8, [x8, #0x30]
100a72c14:     	mov	x0, x27
100a72c18:     	blr	x8
100a72c1c:     	ldr	x8, [x19]
100a72c20:     	subs	x8, x8, #0x1
100a72c24:     	str	x8, [x19]
100a72c28:     	b.ne	0x100a72b64 <_impl_backend$services$director_camera_route_service$$$function__7_handle_post+0x384>
100a72c2c:     	ldr	x8, [x19, #0x8]
100a72c30:     	ldr	x8, [x8, #0x30]
100a72c34:     	mov	x0, x19
100a72c38:     	blr	x8
100a72c3c:     	b	0x100a72b64 <_impl_backend$services$director_camera_route_service$$$function__7_handle_post+0x384>
100a72c40:     	ldr	x8, [x20, #0x8]
100a72c44:     	ldr	x8, [x8, #0x30]
100a72c48:     	mov	x0, x20
100a72c4c:     	blr	x8
100a72c50:     	cmp	w21, #0x1
100a72c54:     	b.ne	0x100a72948 <_impl_backend$services$director_camera_route_service$$$function__7_handle_post+0x168>
100a72c58:     	str	x27, [sp, #0x50]
100a72c5c:     	mov	x26, #0x0               ; =0
100a72c60:     	mov	x25, #0x0               ; =0
100a72c64:     	adrp	x27, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100a72c68:     	ldr	x27, [x27, #0x388]
100a72c6c:     	ldr	x8, [x27]
100a72c70:     	add	x8, x8, #0x1
100a72c74:     	str	x8, [x27]
100a72c78:     	ldr	x8, [x23, #0x38]
100a72c7c:     	ldr	x9, [x8, #0x8]
100a72c80:     	ldp	x21, x9, [x9, #0x28]
100a72c84:     	str	x9, [x8, #0x8]
100a72c88:     	mov	w8, #-0x1               ; =-1
100a72c8c:     	str	w8, [x21, #0x40]
100a72c90:     	ldr	x0, [x21, #0x10]
100a72c94:     	cbz	x0, 0x100a72cb8 <_impl_backend$services$director_camera_route_service$$$function__7_handle_post+0x4d8>
100a72c98:     	str	xzr, [x21, #0x10]
100a72c9c:     	ldr	x8, [x0]
100a72ca0:     	subs	x8, x8, #0x1
100a72ca4:     	str	x8, [x0]
100a72ca8:     	b.ne	0x100a72cb8 <_impl_backend$services$director_camera_route_service$$$function__7_handle_post+0x4d8>
100a72cac:     	ldr	x8, [x0, #0x8]
100a72cb0:     	ldr	x8, [x8, #0x30]
100a72cb4:     	blr	x8
100a72cb8:     	str	x28, [sp, #0x58]
100a72cbc:     	ldr	x8, [x21]
100a72cc0:     	subs	x8, x8, #0x1
100a72cc4:     	str	x8, [x21]
100a72cc8:     	b.ne	0x100a72cdc <_impl_backend$services$director_camera_route_service$$$function__7_handle_post+0x4fc>
100a72ccc:     	ldr	x8, [x21, #0x8]
100a72cd0:     	ldr	x8, [x8, #0x30]
100a72cd4:     	mov	x0, x21
100a72cd8:     	blr	x8
100a72cdc:     	mov	x28, #0x0               ; =0
100a72ce0:     	str	xzr, [x21, #0x88]
100a72ce4:     	cbz	x25, 0x100a72d08 <_impl_backend$services$director_camera_route_service$$$function__7_handle_post+0x528>
100a72ce8:     	ldr	x8, [x25]
100a72cec:     	subs	x8, x8, #0x1
100a72cf0:     	str	x8, [x25]
100a72cf4:     	b.ne	0x100a72d08 <_impl_backend$services$director_camera_route_service$$$function__7_handle_post+0x528>
100a72cf8:     	ldr	x8, [x25, #0x8]
100a72cfc:     	ldr	x8, [x8, #0x30]
100a72d00:     	mov	x0, x25
100a72d04:     	blr	x8
100a72d08:     	cbz	x26, 0x100a72d2c <_impl_backend$services$director_camera_route_service$$$function__7_handle_post+0x54c>
100a72d0c:     	ldr	x8, [x26]
100a72d10:     	subs	x8, x8, #0x1
100a72d14:     	str	x8, [x26]
100a72d18:     	b.ne	0x100a72d2c <_impl_backend$services$director_camera_route_service$$$function__7_handle_post+0x54c>
100a72d1c:     	ldr	x8, [x26, #0x8]
100a72d20:     	ldr	x8, [x8, #0x30]
100a72d24:     	mov	x0, x26
100a72d28:     	blr	x8
100a72d2c:     	cbz	x28, 0x100a72d40 <_impl_backend$services$director_camera_route_service$$$function__7_handle_post+0x560>
100a72d30:     	ldr	x8, [x28]
100a72d34:     	subs	x8, x8, #0x1
100a72d38:     	str	x8, [x28]
100a72d3c:     	b.eq	0x100a73010 <_impl_backend$services$director_camera_route_service$$$function__7_handle_post+0x830>
100a72d40:     	ldr	x8, [x22]
100a72d44:     	subs	x8, x8, #0x1
100a72d48:     	str	x8, [x22]
100a72d4c:     	b.eq	0x100a73030 <_impl_backend$services$director_camera_route_service$$$function__7_handle_post+0x850>
100a72d50:     	ldr	x0, [sp, #0x58]
100a72d54:     	ldr	x8, [x0]
100a72d58:     	subs	x8, x8, #0x1
100a72d5c:     	str	x8, [x0]
100a72d60:     	b.eq	0x100a73054 <_impl_backend$services$director_camera_route_service$$$function__7_handle_post+0x874>
100a72d64:     	ldr	x0, [sp, #0x50]
100a72d68:     	ldr	x8, [x0]
100a72d6c:     	subs	x8, x8, #0x1
100a72d70:     	str	x8, [x0]
100a72d74:     	b.eq	0x100a73074 <_impl_backend$services$director_camera_route_service$$$function__7_handle_post+0x894>
100a72d78:     	ldr	x8, [x19]
100a72d7c:     	subs	x8, x8, #0x1
100a72d80:     	str	x8, [x19]
100a72d84:     	b.ne	0x100a72d98 <_impl_backend$services$director_camera_route_service$$$function__7_handle_post+0x5b8>
100a72d88:     	ldr	x8, [x19, #0x8]
100a72d8c:     	ldr	x8, [x8, #0x30]
100a72d90:     	mov	x0, x19
100a72d94:     	blr	x8
100a72d98:     	ldur	x8, [x29, #-0x60]
100a72d9c:     	adrp	x9, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100a72da0:     	ldr	x9, [x9, #0x10]
100a72da4:     	ldr	x9, [x9]
100a72da8:     	cmp	x9, x8
100a72dac:     	b.ne	0x100a73f84 <_impl_backend$services$director_camera_route_service$$$function__7_handle_post+0x17a4>
100a72db0:     	mov	x0, x27
100a72db4:     	ldp	x29, x30, [sp, #0x160]
100a72db8:     	ldp	x20, x19, [sp, #0x150]
100a72dbc:     	ldp	x22, x21, [sp, #0x140]
100a72dc0:     	ldp	x24, x23, [sp, #0x130]
100a72dc4:     	ldp	x26, x25, [sp, #0x120]
100a72dc8:     	ldp	x28, x27, [sp, #0x110]
100a72dcc:     	add	sp, sp, #0x170
100a72dd0:     	ret
100a72dd4:     	adrp	x8, 0x1025d1000 <_global_constants+0x88>
100a72dd8:     	ldr	x0, [x8, #0xc28]
100a72ddc:     	ldr	x25, [x0, #0x20]
100a72de0:     	ldrb	w8, [x25, #0xa]
100a72de4:     	adrp	x21, 0x102610000 <__MergedGlobals.103+0x340>
100a72de8:     	str	x28, [sp, #0x58]
100a72dec:     	cbz	w8, 0x100a7351c <_impl_backend$services$director_camera_route_service$$$function__7_handle_post+0xd3c>
100a72df0:     	ldr	w8, [x25, #0xc]
100a72df4:     	cbz	w8, 0x100a72e34 <_impl_backend$services$director_camera_route_service$$$function__7_handle_post+0x654>
100a72df8:     	adrp	x9, 0x1025c9000 <__MergedGlobals+0x9c>
100a72dfc:     	ldr	w10, [x9, #0xcf0]
100a72e00:     	cmp	w8, w10
100a72e04:     	b.ne	0x100a72e58 <_impl_backend$services$director_camera_route_service$$$function__7_handle_post+0x678>
100a72e08:     	adrp	x8, 0x102610000 <__MergedGlobals.103+0x340>
100a72e0c:     	ldr	x0, [x8, #0x698]
100a72e10:     	b	0x100a72e78 <_impl_backend$services$director_camera_route_service$$$function__7_handle_post+0x698>
100a72e14:     	ldr	x8, [x0, #0x8]
100a72e18:     	ldr	x8, [x8, #0x30]
100a72e1c:     	blr	x8
100a72e20:     	ldr	x8, [x20]
100a72e24:     	subs	x8, x8, #0x1
100a72e28:     	str	x8, [x20]
100a72e2c:     	b.ne	0x100a72ab0 <_impl_backend$services$director_camera_route_service$$$function__7_handle_post+0x2d0>
100a72e30:     	b	0x100a72aa0 <_impl_backend$services$director_camera_route_service$$$function__7_handle_post+0x2c0>
100a72e34:     	adrp	x9, 0x1025c9000 <__MergedGlobals+0x9c>
100a72e38:     	ldr	w8, [x9, #0xcc0]
100a72e3c:     	add	w10, w8, #0x1
100a72e40:     	str	w10, [x9, #0xcc0]
100a72e44:     	str	w8, [x25, #0xc]
100a72e48:     	adrp	x9, 0x1025c9000 <__MergedGlobals+0x9c>
100a72e4c:     	ldr	w10, [x9, #0xcf0]
100a72e50:     	cmp	w8, w10
100a72e54:     	b.eq	0x100a72e08 <_impl_backend$services$director_camera_route_service$$$function__7_handle_post+0x628>
100a72e58:     	str	w8, [x9, #0xcf0]
100a72e5c:     	adrp	x20, 0x102610000 <__MergedGlobals.103+0x340>
100a72e60:     	add	x20, x20, #0x698
100a72e64:     	ldr	x1, [x20, #0x4d8]
100a72e68:     	ldr	x2, [x1, #0x18]
100a72e6c:     	mov	x0, x25
100a72e70:     	bl	0x10240ecb4 <_Nuitka_Py_unicodekeys_lookup_unicode>
100a72e74:     	str	x0, [x20]
100a72e78:     	tbnz	x0, #0x3f, 0x100a73588 <_impl_backend$services$director_camera_route_service$$$function__7_handle_post+0xda8>
100a72e7c:     	ldrb	w8, [x25, #0x9]
100a72e80:     	mov	w9, #0x1                ; =1
100a72e84:     	lsl	x8, x9, x8
100a72e88:     	add	x8, x25, x8
100a72e8c:     	add	x20, x8, #0x20
100a72e90:     	add	x8, x20, x0, lsl #4
100a72e94:     	ldr	x1, [x8, #0x8]
100a72e98:     	cbz	x1, 0x100a73558 <_impl_backend$services$director_camera_route_service$$$function__7_handle_post+0xd78>
100a72e9c:     	adrp	x8, 0x102610000 <__MergedGlobals.103+0x340>
100a72ea0:     	ldr	x2, [x8, #0xb78]
100a72ea4:     	mov	x0, x23
100a72ea8:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
100a72eac:     	mov	x25, x0
100a72eb0:     	cbz	x0, 0x100a72ff0 <_impl_backend$services$director_camera_route_service$$$function__7_handle_post+0x810>
100a72eb4:     	adrp	x8, 0x102610000 <__MergedGlobals.103+0x340>
100a72eb8:     	ldr	x2, [x8, #0xb80]
100a72ebc:     	mov	x0, x23
100a72ec0:     	mov	x1, x28
100a72ec4:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
100a72ec8:     	cbz	x0, 0x100a73094 <_impl_backend$services$director_camera_route_service$$$function__7_handle_post+0x8b4>
100a72ecc:     	mov	x20, x0
100a72ed0:     	adrp	x28, 0x1025d0000 <_Nuitka_Loader_Type+0x30>
100a72ed4:     	add	x28, x28, #0xf78
100a72ed8:     	ldr	x2, [x28, #0x10]
100a72edc:     	mov	x0, x23
100a72ee0:     	mov	x1, x20
100a72ee4:     	mov	x3, #0x0                ; =0
100a72ee8:     	bl	0x100a6cc14 <_LOOKUP_SUBSCRIPT_CONST>
100a72eec:     	mov	x21, x0
100a72ef0:     	ldr	x8, [x20]
100a72ef4:     	subs	x8, x8, #0x1
100a72ef8:     	str	x8, [x20]
100a72efc:     	b.ne	0x100a72f10 <_impl_backend$services$director_camera_route_service$$$function__7_handle_post+0x730>
100a72f00:     	ldr	x8, [x20, #0x8]
100a72f04:     	ldr	x8, [x8, #0x30]
100a72f08:     	mov	x0, x20
100a72f0c:     	blr	x8
100a72f10:     	cbz	x21, 0x100a730d0 <_impl_backend$services$director_camera_route_service$$$function__7_handle_post+0x8f0>
100a72f14:     	mov	w8, #0x98               ; =152
100a72f18:     	str	w8, [x24, #0x28]
100a72f1c:     	mov	x0, x23
100a72f20:     	mov	x1, x25
100a72f24:     	mov	x2, x21
100a72f28:     	bl	0x10256a528 <_CALL_FUNCTION_WITH_SINGLE_ARG>
100a72f2c:     	mov	x26, x0
100a72f30:     	ldr	x8, [x25]
100a72f34:     	subs	x8, x8, #0x1
100a72f38:     	str	x8, [x25]
100a72f3c:     	b.eq	0x100a73114 <_impl_backend$services$director_camera_route_service$$$function__7_handle_post+0x934>
100a72f40:     	ldr	x8, [x21]
100a72f44:     	subs	x8, x8, #0x1
100a72f48:     	str	x8, [x21]
100a72f4c:     	b.eq	0x100a73134 <_impl_backend$services$director_camera_route_service$$$function__7_handle_post+0x954>
100a72f50:     	cbz	x26, 0x100a73148 <_impl_backend$services$director_camera_route_service$$$function__7_handle_post+0x968>
100a72f54:     	adrp	x8, 0x102610000 <__MergedGlobals.103+0x340>
100a72f58:     	ldr	x2, [x8, #0xb88]
100a72f5c:     	mov	x0, x23
100a72f60:     	mov	x1, x26
100a72f64:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
100a72f68:     	mov	x25, x0
100a72f6c:     	ldr	x8, [x26]
100a72f70:     	subs	x8, x8, #0x1
100a72f74:     	str	x8, [x26]
100a72f78:     	adrp	x21, 0x102610000 <__MergedGlobals.103+0x340>
100a72f7c:     	b.ne	0x100a72f90 <_impl_backend$services$director_camera_route_service$$$function__7_handle_post+0x7b0>
100a72f80:     	ldr	x8, [x26, #0x8]
100a72f84:     	ldr	x8, [x8, #0x30]
100a72f88:     	mov	x0, x26
100a72f8c:     	blr	x8
100a72f90:     	cbz	x25, 0x100a72ff0 <_impl_backend$services$director_camera_route_service$$$function__7_handle_post+0x810>
100a72f94:     	str	x27, [sp, #0x50]
100a72f98:     	adrp	x27, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100a72f9c:     	ldr	x27, [x27, #0x3a0]
100a72fa0:     	cmp	x25, x27
100a72fa4:     	b.eq	0x100a731ac <_impl_backend$services$director_camera_route_service$$$function__7_handle_post+0x9cc>
100a72fa8:     	mov	w20, #0x0               ; =0
100a72fac:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100a72fb0:     	ldr	x8, [x8, #0x380]
100a72fb4:     	cmp	x25, x8
100a72fb8:     	b.eq	0x100a731b0 <_impl_backend$services$director_camera_route_service$$$function__7_handle_post+0x9d0>
100a72fbc:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100a72fc0:     	ldr	x8, [x8, #0x388]
100a72fc4:     	cmp	x25, x8
100a72fc8:     	b.eq	0x100a731b0 <_impl_backend$services$director_camera_route_service$$$function__7_handle_post+0x9d0>
100a72fcc:     	ldr	x8, [x25, #0x8]
100a72fd0:     	ldr	x9, [x8, #0x60]
100a72fd4:     	cbz	x9, 0x100a73170 <_impl_backend$services$director_camera_route_service$$$function__7_handle_post+0x990>
100a72fd8:     	ldr	x9, [x9, #0x48]
100a72fdc:     	cbz	x9, 0x100a73170 <_impl_backend$services$director_camera_route_service$$$function__7_handle_post+0x990>
100a72fe0:     	mov	x0, x25
100a72fe4:     	blr	x9
100a72fe8:     	sxtw	x0, w0
100a72fec:     	b	0x100a731a4 <_impl_backend$services$director_camera_route_service$$$function__7_handle_post+0x9c4>
100a72ff0:     	mov	x26, #0x0               ; =0
100a72ff4:     	ldr	q0, [x23, #0x60]
100a72ff8:     	stur	q0, [x29, #-0xa0]
100a72ffc:     	ldr	x8, [x23, #0x70]
100a73000:     	stur	x8, [x29, #-0x90]
100a73004:     	stp	xzr, xzr, [x23, #0x68]
100a73008:     	str	xzr, [x23, #0x60]
100a7300c:     	b	0x100a735a4 <_impl_backend$services$director_camera_route_service$$$function__7_handle_post+0xdc4>
100a73010:     	ldr	x8, [x28, #0x8]
100a73014:     	ldr	x8, [x8, #0x30]
100a73018:     	mov	x0, x28
100a7301c:     	blr	x8
100a73020:     	ldr	x8, [x22]
100a73024:     	subs	x8, x8, #0x1
100a73028:     	str	x8, [x22]
100a7302c:     	b.ne	0x100a72d50 <_impl_backend$services$director_camera_route_service$$$function__7_handle_post+0x570>
100a73030:     	ldr	x8, [x22, #0x8]
100a73034:     	ldr	x8, [x8, #0x30]
100a73038:     	mov	x0, x22
100a7303c:     	blr	x8
100a73040:     	ldr	x0, [sp, #0x58]
100a73044:     	ldr	x8, [x0]
100a73048:     	subs	x8, x8, #0x1
100a7304c:     	str	x8, [x0]
100a73050:     	b.ne	0x100a72d64 <_impl_backend$services$director_camera_route_service$$$function__7_handle_post+0x584>
100a73054:     	ldr	x8, [x0, #0x8]
100a73058:     	ldr	x8, [x8, #0x30]
100a7305c:     	blr	x8
100a73060:     	ldr	x0, [sp, #0x50]
100a73064:     	ldr	x8, [x0]
100a73068:     	subs	x8, x8, #0x1
100a7306c:     	str	x8, [x0]
100a73070:     	b.ne	0x100a72d78 <_impl_backend$services$director_camera_route_service$$$function__7_handle_post+0x598>
100a73074:     	ldr	x8, [x0, #0x8]
100a73078:     	ldr	x8, [x8, #0x30]
100a7307c:     	blr	x8
100a73080:     	ldr	x8, [x19]
100a73084:     	subs	x8, x8, #0x1
100a73088:     	str	x8, [x19]
100a7308c:     	b.ne	0x100a72d98 <_impl_backend$services$director_camera_route_service$$$function__7_handle_post+0x5b8>
100a73090:     	b	0x100a72d88 <_impl_backend$services$director_camera_route_service$$$function__7_handle_post+0x5a8>
100a73094:     	ldr	q0, [x23, #0x60]
100a73098:     	stur	q0, [x29, #-0xa0]
100a7309c:     	ldr	x8, [x23, #0x70]
100a730a0:     	stur	x8, [x29, #-0x90]
100a730a4:     	stp	xzr, xzr, [x23, #0x68]
100a730a8:     	str	xzr, [x23, #0x60]
100a730ac:     	ldr	x8, [x25]
100a730b0:     	subs	x8, x8, #0x1
100a730b4:     	str	x8, [x25]
100a730b8:     	b.ne	0x100a7359c <_impl_backend$services$director_camera_route_service$$$function__7_handle_post+0xdbc>
100a730bc:     	ldr	x8, [x25, #0x8]
100a730c0:     	ldr	x8, [x8, #0x30]
100a730c4:     	mov	x0, x25
100a730c8:     	blr	x8
100a730cc:     	b	0x100a7359c <_impl_backend$services$director_camera_route_service$$$function__7_handle_post+0xdbc>
100a730d0:     	ldr	q0, [x23, #0x60]
100a730d4:     	stur	q0, [x29, #-0xa0]
100a730d8:     	ldr	x8, [x23, #0x70]
100a730dc:     	stur	x8, [x29, #-0x90]
100a730e0:     	stp	xzr, xzr, [x23, #0x68]
100a730e4:     	str	xzr, [x23, #0x60]
100a730e8:     	ldr	x8, [x25]
100a730ec:     	subs	x8, x8, #0x1
100a730f0:     	str	x8, [x25]
100a730f4:     	b.ne	0x100a73108 <_impl_backend$services$director_camera_route_service$$$function__7_handle_post+0x928>
100a730f8:     	ldr	x8, [x25, #0x8]
100a730fc:     	ldr	x8, [x8, #0x30]
100a73100:     	mov	x0, x25
100a73104:     	blr	x8
100a73108:     	mov	x26, #0x0               ; =0
100a7310c:     	mov	x25, #0x0               ; =0
100a73110:     	b	0x100a73164 <_impl_backend$services$director_camera_route_service$$$function__7_handle_post+0x984>
100a73114:     	ldr	x8, [x25, #0x8]
100a73118:     	ldr	x8, [x8, #0x30]
100a7311c:     	mov	x0, x25
100a73120:     	blr	x8
100a73124:     	ldr	x8, [x21]
100a73128:     	subs	x8, x8, #0x1
100a7312c:     	str	x8, [x21]
100a73130:     	b.ne	0x100a72f50 <_impl_backend$services$director_camera_route_service$$$function__7_handle_post+0x770>
100a73134:     	ldr	x8, [x21, #0x8]
100a73138:     	ldr	x8, [x8, #0x30]
100a7313c:     	mov	x0, x21
100a73140:     	blr	x8
100a73144:     	cbnz	x26, 0x100a72f54 <_impl_backend$services$director_camera_route_service$$$function__7_handle_post+0x774>
100a73148:     	mov	x25, #0x0               ; =0
100a7314c:     	ldr	q0, [x23, #0x60]
100a73150:     	stur	q0, [x29, #-0xa0]
100a73154:     	ldr	x8, [x23, #0x70]
100a73158:     	stur	x8, [x29, #-0x90]
100a7315c:     	stp	xzr, xzr, [x23, #0x68]
100a73160:     	str	xzr, [x23, #0x60]
100a73164:     	mov	w1, #0x98               ; =152
100a73168:     	adrp	x21, 0x102610000 <__MergedGlobals.103+0x340>
100a7316c:     	b	0x100a735a8 <_impl_backend$services$director_camera_route_service$$$function__7_handle_post+0xdc8>
100a73170:     	ldr	x9, [x8, #0x70]
100a73174:     	cbz	x9, 0x100a7318c <_impl_backend$services$director_camera_route_service$$$function__7_handle_post+0x9ac>
100a73178:     	ldr	x9, [x9]
100a7317c:     	cbz	x9, 0x100a7318c <_impl_backend$services$director_camera_route_service$$$function__7_handle_post+0x9ac>
100a73180:     	mov	x0, x25
100a73184:     	blr	x9
100a73188:     	b	0x100a731a4 <_impl_backend$services$director_camera_route_service$$$function__7_handle_post+0x9c4>
100a7318c:     	ldr	x8, [x8, #0x68]
100a73190:     	cbz	x8, 0x100a731ac <_impl_backend$services$director_camera_route_service$$$function__7_handle_post+0x9cc>
100a73194:     	ldr	x8, [x8]
100a73198:     	cbz	x8, 0x100a731ac <_impl_backend$services$director_camera_route_service$$$function__7_handle_post+0x9cc>
100a7319c:     	mov	x0, x25
100a731a0:     	blr	x8
100a731a4:     	cmp	x0, #0x0
100a731a8:     	b.le	0x100a733b4 <_impl_backend$services$director_camera_route_service$$$function__7_handle_post+0xbd4>
100a731ac:     	mov	w20, #0x1               ; =1
100a731b0:     	ldr	x8, [x25]
100a731b4:     	subs	x8, x8, #0x1
100a731b8:     	str	x8, [x25]
100a731bc:     	b.ne	0x100a731d0 <_impl_backend$services$director_camera_route_service$$$function__7_handle_post+0x9f0>
100a731c0:     	ldr	x8, [x25, #0x8]
100a731c4:     	ldr	x8, [x8, #0x30]
100a731c8:     	mov	x0, x25
100a731cc:     	blr	x8
100a731d0:     	cbz	w20, 0x100a73208 <_impl_backend$services$director_camera_route_service$$$function__7_handle_post+0xa28>
100a731d4:     	cmn	w20, #0x1
100a731d8:     	b.ne	0x100a73244 <_impl_backend$services$director_camera_route_service$$$function__7_handle_post+0xa64>
100a731dc:     	mov	x26, #0x0               ; =0
100a731e0:     	mov	x25, #0x0               ; =0
100a731e4:     	ldr	q0, [x23, #0x60]
100a731e8:     	stur	q0, [x29, #-0xa0]
100a731ec:     	ldr	x8, [x23, #0x70]
100a731f0:     	stur	x8, [x29, #-0x90]
100a731f4:     	stp	xzr, xzr, [x23, #0x68]
100a731f8:     	str	xzr, [x23, #0x60]
100a731fc:     	mov	w1, #0x98               ; =152
100a73200:     	ldr	x27, [sp, #0x50]
100a73204:     	b	0x100a735a8 <_impl_backend$services$director_camera_route_service$$$function__7_handle_post+0xdc8>
100a73208:     	mov	w8, #0x99               ; =153
100a7320c:     	str	w8, [x24, #0x28]
100a73210:     	adrp	x8, 0x102610000 <__MergedGlobals.103+0x340>
100a73214:     	add	x8, x8, #0xb90
100a73218:     	ldp	x2, x8, [x8]
100a7321c:     	add	x3, x8, #0x18
100a73220:     	mov	x0, x23
100a73224:     	mov	x1, x22
100a73228:     	bl	0x102575604 <_CALL_METHOD_WITH_ARGS2>
100a7322c:     	ldr	x28, [sp, #0x58]
100a73230:     	cbz	x0, 0x100a732c8 <_impl_backend$services$director_camera_route_service$$$function__7_handle_post+0xae8>
100a73234:     	mov	x27, x0
100a73238:     	mov	x26, #0x0               ; =0
100a7323c:     	mov	x25, #0x0               ; =0
100a73240:     	b	0x100a72c78 <_impl_backend$services$director_camera_route_service$$$function__7_handle_post+0x498>
100a73244:     	mov	x0, x23
100a73248:     	mov	x1, x19
100a7324c:     	bl	0x10256fa2c <_BUILTIN_LEN>
100a73250:     	cbz	x0, 0x100a732f4 <_impl_backend$services$director_camera_route_service$$$function__7_handle_post+0xb14>
100a73254:     	mov	x20, x0
100a73258:     	mov	w1, #0x800              ; =2048
100a7325c:     	bl	0x10243c5dc <_RICH_COMPARE_GT_CBOOL_LONG_DIGIT>
100a73260:     	mov	x21, x0
100a73264:     	ldr	x8, [x20]
100a73268:     	subs	x8, x8, #0x1
100a7326c:     	str	x8, [x20]
100a73270:     	b.ne	0x100a73284 <_impl_backend$services$director_camera_route_service$$$function__7_handle_post+0xaa4>
100a73274:     	ldr	x8, [x20, #0x8]
100a73278:     	ldr	x8, [x8, #0x30]
100a7327c:     	mov	x0, x20
100a73280:     	blr	x8
100a73284:     	tbz	w21, #0x0, 0x100a73320 <_impl_backend$services$director_camera_route_service$$$function__7_handle_post+0xb40>
100a73288:     	mov	w8, #0x9b               ; =155
100a7328c:     	str	w8, [x24, #0x28]
100a73290:     	adrp	x8, 0x102610000 <__MergedGlobals.103+0x340>
100a73294:     	add	x8, x8, #0xb90
100a73298:     	ldr	x2, [x8]
100a7329c:     	ldr	x8, [x8, #0x10]
100a732a0:     	add	x3, x8, #0x18
100a732a4:     	mov	x0, x23
100a732a8:     	mov	x1, x22
100a732ac:     	bl	0x102575604 <_CALL_METHOD_WITH_ARGS2>
100a732b0:     	cbz	x0, 0x100a733cc <_impl_backend$services$director_camera_route_service$$$function__7_handle_post+0xbec>
100a732b4:     	mov	x27, x0
100a732b8:     	mov	x26, #0x0               ; =0
100a732bc:     	mov	x25, #0x0               ; =0
100a732c0:     	ldr	x28, [sp, #0x58]
100a732c4:     	b	0x100a72c78 <_impl_backend$services$director_camera_route_service$$$function__7_handle_post+0x498>
100a732c8:     	mov	x26, #0x0               ; =0
100a732cc:     	mov	x25, #0x0               ; =0
100a732d0:     	ldr	q0, [x23, #0x60]
100a732d4:     	stur	q0, [x29, #-0xa0]
100a732d8:     	ldr	x8, [x23, #0x70]
100a732dc:     	stur	x8, [x29, #-0x90]
100a732e0:     	stp	xzr, xzr, [x23, #0x68]
100a732e4:     	str	xzr, [x23, #0x60]
100a732e8:     	mov	w1, #0x99               ; =153
100a732ec:     	ldr	x27, [sp, #0x50]
100a732f0:     	b	0x100a735a8 <_impl_backend$services$director_camera_route_service$$$function__7_handle_post+0xdc8>
100a732f4:     	mov	x26, #0x0               ; =0
100a732f8:     	mov	x25, #0x0               ; =0
100a732fc:     	ldr	q0, [x23, #0x60]
100a73300:     	stur	q0, [x29, #-0xa0]
100a73304:     	ldr	x8, [x23, #0x70]
100a73308:     	stur	x8, [x29, #-0x90]
100a7330c:     	stp	xzr, xzr, [x23, #0x68]
100a73310:     	str	xzr, [x23, #0x60]
100a73314:     	mov	w1, #0x9a               ; =154
100a73318:     	ldr	x27, [sp, #0x50]
100a7331c:     	b	0x100a735a8 <_impl_backend$services$director_camera_route_service$$$function__7_handle_post+0xdc8>
100a73320:     	bl	0x100a701c4 <_module_var_accessor_backend$services$director_camera_route_service$json>
100a73324:     	cbz	x0, 0x100a73f60 <_impl_backend$services$director_camera_route_service$$$function__7_handle_post+0x1780>
100a73328:     	mov	x1, x0
100a7332c:     	mov	w8, #0x9c               ; =156
100a73330:     	str	w8, [x24, #0x28]
100a73334:     	adrp	x8, 0x102610000 <__MergedGlobals.103+0x340>
100a73338:     	ldr	x2, [x8, #0xb10]
100a7333c:     	mov	x0, x23
100a73340:     	mov	x3, x19
100a73344:     	bl	0x102575514 <_CALL_METHOD_WITH_SINGLE_ARG>
100a73348:     	mov	x25, x0
100a7334c:     	adrp	x21, 0x102610000 <__MergedGlobals.103+0x340>
100a73350:     	cbz	x0, 0x100a733f8 <_impl_backend$services$director_camera_route_service$$$function__7_handle_post+0xc18>
100a73354:     	adrp	x1, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100a73358:     	ldr	x1, [x1, #0x98]
100a7335c:     	mov	x0, x25
100a73360:     	bl	0x102592cc4 <dyld_stub_binder+0x102592cc4>
100a73364:     	cmn	w0, #0x1
100a73368:     	b.eq	0x100a7338c <_impl_backend$services$director_camera_route_service$$$function__7_handle_post+0xbac>
100a7336c:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100a73370:     	ldr	x8, [x8, #0x380]
100a73374:     	cmp	w0, #0x0
100a73378:     	csel	x0, x8, x27, eq
100a7337c:     	bl	0x100a66378 <_CHECK_IF_TRUE>
100a73380:     	cbz	w0, 0x100a73420 <_impl_backend$services$director_camera_route_service$$$function__7_handle_post+0xc40>
100a73384:     	cmn	w0, #0x1
100a73388:     	b.ne	0x100a73464 <_impl_backend$services$director_camera_route_service$$$function__7_handle_post+0xc84>
100a7338c:     	mov	x26, #0x0               ; =0
100a73390:     	ldr	q0, [x23, #0x60]
100a73394:     	stur	q0, [x29, #-0xa0]
100a73398:     	ldr	x8, [x23, #0x70]
100a7339c:     	stur	x8, [x29, #-0x90]
100a733a0:     	stp	xzr, xzr, [x23, #0x68]
100a733a4:     	str	xzr, [x23, #0x60]
100a733a8:     	mov	w1, #0x9d               ; =157
100a733ac:     	ldr	x27, [sp, #0x50]
100a733b0:     	b	0x100a735a8 <_impl_backend$services$director_camera_route_service$$$function__7_handle_post+0xdc8>
100a733b4:     	csetm	w20, ne
100a733b8:     	ldr	x8, [x25]
100a733bc:     	subs	x8, x8, #0x1
100a733c0:     	str	x8, [x25]
100a733c4:     	b.ne	0x100a731d0 <_impl_backend$services$director_camera_route_service$$$function__7_handle_post+0x9f0>
100a733c8:     	b	0x100a731c0 <_impl_backend$services$director_camera_route_service$$$function__7_handle_post+0x9e0>
100a733cc:     	mov	x26, #0x0               ; =0
100a733d0:     	mov	x25, #0x0               ; =0
100a733d4:     	ldr	q0, [x23, #0x60]
100a733d8:     	stur	q0, [x29, #-0xa0]
100a733dc:     	ldr	x8, [x23, #0x70]
100a733e0:     	stur	x8, [x29, #-0x90]
100a733e4:     	stp	xzr, xzr, [x23, #0x68]
100a733e8:     	str	xzr, [x23, #0x60]
100a733ec:     	mov	w1, #0x9b               ; =155
100a733f0:     	ldr	x27, [sp, #0x50]
100a733f4:     	b	0x100a73168 <_impl_backend$services$director_camera_route_service$$$function__7_handle_post+0x988>
100a733f8:     	mov	x26, #0x0               ; =0
100a733fc:     	ldr	q0, [x23, #0x60]
100a73400:     	stur	q0, [x29, #-0xa0]
100a73404:     	ldr	x8, [x23, #0x70]
100a73408:     	stur	x8, [x29, #-0x90]
100a7340c:     	stp	xzr, xzr, [x23, #0x68]
100a73410:     	str	xzr, [x23, #0x60]
100a73414:     	mov	w1, #0x9c               ; =156
100a73418:     	ldr	x27, [sp, #0x50]
100a7341c:     	b	0x100a735a8 <_impl_backend$services$director_camera_route_service$$$function__7_handle_post+0xdc8>
100a73420:     	adrp	x8, 0x102610000 <__MergedGlobals.103+0x340>
100a73424:     	ldr	x2, [x8, #0xba8]
100a73428:     	mov	w8, #0x9e               ; =158
100a7342c:     	str	w8, [x24, #0x28]
100a73430:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100a73434:     	ldr	x8, [x8, #0x1e8]
100a73438:     	ldr	x1, [x8]
100a7343c:     	mov	x0, x23
100a73440:     	bl	0x10256a528 <_CALL_FUNCTION_WITH_SINGLE_ARG>
100a73444:     	stur	x0, [x29, #-0xa0]
100a73448:     	sub	x1, x29, #0xa0
100a7344c:     	mov	x0, x23
100a73450:     	bl	0x102413e7c <_RAISE_EXCEPTION_WITH_TYPE>
100a73454:     	mov	w1, #0x9e               ; =158
100a73458:     	mov	x26, #0x0               ; =0
100a7345c:     	ldr	x27, [sp, #0x50]
100a73460:     	b	0x100a735a8 <_impl_backend$services$director_camera_route_service$$$function__7_handle_post+0xdc8>
100a73464:     	ldr	x2, [x28, #0x160]
100a73468:     	mov	x0, x23
100a7346c:     	mov	x1, x25
100a73470:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
100a73474:     	cbz	x0, 0x100a73530 <_impl_backend$services$director_camera_route_service$$$function__7_handle_post+0xd50>
100a73478:     	mov	x20, x0
100a7347c:     	mov	w8, #0x9f               ; =159
100a73480:     	str	w8, [x24, #0x28]
100a73484:     	adrp	x8, 0x102610000 <__MergedGlobals.103+0x340>
100a73488:     	ldr	x2, [x8, #0xbb0]
100a7348c:     	mov	x0, x23
100a73490:     	mov	x1, x20
100a73494:     	bl	0x10257083c <_CALL_FUNCTION_WITH_POS_ARGS1>
100a73498:     	mov	x26, x0
100a7349c:     	ldr	x8, [x20]
100a734a0:     	subs	x8, x8, #0x1
100a734a4:     	str	x8, [x20]
100a734a8:     	b.ne	0x100a734bc <_impl_backend$services$director_camera_route_service$$$function__7_handle_post+0xcdc>
100a734ac:     	ldr	x8, [x20, #0x8]
100a734b0:     	ldr	x8, [x8, #0x30]
100a734b4:     	mov	x0, x20
100a734b8:     	blr	x8
100a734bc:     	cbz	x26, 0x100a73534 <_impl_backend$services$director_camera_route_service$$$function__7_handle_post+0xd54>
100a734c0:     	adrp	x8, 0x102610000 <__MergedGlobals.103+0x340>
100a734c4:     	ldr	x1, [x8, #0xbb8]
100a734c8:     	mov	x0, x26
100a734cc:     	bl	0x10257f2ac <_RICH_COMPARE_EQ_NBOOL_OBJECT_UNICODE>
100a734d0:     	cmp	w0, #0x1
100a734d4:     	b.eq	0x100a73ad0 <_impl_backend$services$director_camera_route_service$$$function__7_handle_post+0x12f0>
100a734d8:     	cmn	w0, #0x1
100a734dc:     	b.eq	0x100a73b98 <_impl_backend$services$director_camera_route_service$$$function__7_handle_post+0x13b8>
100a734e0:     	ldr	x1, [x28, #0x190]
100a734e4:     	mov	x0, x26
100a734e8:     	bl	0x10257f2ac <_RICH_COMPARE_EQ_NBOOL_OBJECT_UNICODE>
100a734ec:     	cmp	w0, #0x1
100a734f0:     	b.eq	0x100a73bbc <_impl_backend$services$director_camera_route_service$$$function__7_handle_post+0x13dc>
100a734f4:     	cmn	w0, #0x1
100a734f8:     	b.ne	0x100a73c74 <_impl_backend$services$director_camera_route_service$$$function__7_handle_post+0x1494>
100a734fc:     	ldr	q0, [x23, #0x60]
100a73500:     	stur	q0, [x29, #-0xa0]
100a73504:     	ldr	x8, [x23, #0x70]
100a73508:     	stur	x8, [x29, #-0x90]
100a7350c:     	stp	xzr, xzr, [x23, #0x68]
100a73510:     	str	xzr, [x23, #0x60]
100a73514:     	mov	w1, #0xa2               ; =162
100a73518:     	b	0x100a733f0 <_impl_backend$services$director_camera_route_service$$$function__7_handle_post+0xc10>
100a7351c:     	adrp	x8, 0x102610000 <__MergedGlobals.103+0x340>
100a73520:     	ldr	x1, [x8, #0xb70]
100a73524:     	bl	0x100a634a4 <_GET_STRING_DICT_VALUE>
100a73528:     	mov	x1, x0
100a7352c:     	b	0x100a73584 <_impl_backend$services$director_camera_route_service$$$function__7_handle_post+0xda4>
100a73530:     	mov	x26, #0x0               ; =0
100a73534:     	ldr	q0, [x23, #0x60]
100a73538:     	stur	q0, [x29, #-0xa0]
100a7353c:     	ldr	x8, [x23, #0x70]
100a73540:     	stur	x8, [x29, #-0x90]
100a73544:     	stp	xzr, xzr, [x23, #0x68]
100a73548:     	str	xzr, [x23, #0x60]
100a7354c:     	mov	w1, #0x9f               ; =159
100a73550:     	ldr	x27, [sp, #0x50]
100a73554:     	b	0x100a735a8 <_impl_backend$services$director_camera_route_service$$$function__7_handle_post+0xdc8>
100a73558:     	adrp	x21, 0x102610000 <__MergedGlobals.103+0x340>
100a7355c:     	add	x21, x21, #0x698
100a73560:     	ldr	x1, [x21, #0x4d8]
100a73564:     	ldr	x2, [x1, #0x18]
100a73568:     	mov	x0, x25
100a7356c:     	bl	0x10240ecb4 <_Nuitka_Py_unicodekeys_lookup_unicode>
100a73570:     	str	x0, [x21]
100a73574:     	adrp	x21, 0x102610000 <__MergedGlobals.103+0x340>
100a73578:     	tbnz	x0, #0x3f, 0x100a73588 <_impl_backend$services$director_camera_route_service$$$function__7_handle_post+0xda8>
100a7357c:     	add	x8, x20, x0, lsl #4
100a73580:     	ldr	x1, [x8, #0x8]
100a73584:     	cbnz	x1, 0x100a72e9c <_impl_backend$services$director_camera_route_service$$$function__7_handle_post+0x6bc>
100a73588:     	sub	x1, x29, #0xa0
100a7358c:     	add	x2, sp, #0xa0
100a73590:     	mov	x0, x23
100a73594:     	bl	0x1024b1f1c <_impl_backend$services$director_camera_route_service$$$function__7_handle_post.cold.1>
100a73598:     	tbz	w0, #0x0, 0x100a739e8 <_impl_backend$services$director_camera_route_service$$$function__7_handle_post+0x1208>
100a7359c:     	mov	x26, #0x0               ; =0
100a735a0:     	mov	x25, #0x0               ; =0
100a735a4:     	mov	w1, #0x98               ; =152
100a735a8:     	ldur	q0, [x29, #-0xa0]
100a735ac:     	str	q0, [sp, #0xa0]
100a735b0:     	ldur	x8, [x29, #-0x90]
100a735b4:     	str	x8, [sp, #0xb0]
100a735b8:     	stp	xzr, xzr, [x29, #-0x98]
100a735bc:     	stur	xzr, [x29, #-0xa0]
100a735c0:     	ldr	x9, [x23, #0x140]
100a735c4:     	cbz	x9, 0x100a735d4 <_impl_backend$services$director_camera_route_service$$$function__7_handle_post+0xdf4>
100a735c8:     	ldr	x8, [x9]
100a735cc:     	add	x8, x8, #0x1
100a735d0:     	str	x8, [x9]
100a735d4:     	str	x9, [sp, #0x48]
100a735d8:     	ldr	x20, [sp, #0xb0]
100a735dc:     	mov	x0, x24
100a735e0:     	bl	0x102443930 <_MAKE_TRACEBACK>
100a735e4:     	cbz	x20, 0x100a735f8 <_impl_backend$services$director_camera_route_service$$$function__7_handle_post+0xe18>
100a735e8:     	str	x20, [x0, #0x10]
100a735ec:     	ldr	x8, [x20]
100a735f0:     	add	x8, x8, #0x1
100a735f4:     	str	x8, [x20]
100a735f8:     	ldr	x8, [sp, #0xb0]
100a735fc:     	cbz	x8, 0x100a73628 <_impl_backend$services$director_camera_route_service$$$function__7_handle_post+0xe48>
100a73600:     	ldr	x9, [x8]
100a73604:     	subs	x9, x9, #0x1
100a73608:     	str	x9, [x8]
100a7360c:     	b.ne	0x100a73628 <_impl_backend$services$director_camera_route_service$$$function__7_handle_post+0xe48>
100a73610:     	ldr	x9, [x8, #0x8]
100a73614:     	ldr	x9, [x9, #0x30]
100a73618:     	mov	x20, x0
100a7361c:     	mov	x0, x8
100a73620:     	blr	x9
100a73624:     	mov	x0, x20
100a73628:     	str	x0, [sp, #0xb0]
100a7362c:     	add	x1, sp, #0xa0
100a73630:     	mov	x0, x23
100a73634:     	bl	0x100a66f9c <_PUBLISH_CURRENT_EXCEPTION>
100a73638:     	ldr	x8, [x23, #0x140]
100a7363c:     	ldr	x1, [x8, #0x8]
100a73640:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100a73644:     	ldr	x8, [x8, #0x170]
100a73648:     	ldr	x2, [x8]
100a7364c:     	mov	x0, x23
100a73650:     	bl	0x100a670dc <_EXCEPTION_MATCH_BOOL>
100a73654:     	ldr	x28, [x23, #0x140]
100a73658:     	cbz	w0, 0x100a736e8 <_impl_backend$services$director_camera_route_service$$$function__7_handle_post+0xf08>
100a7365c:     	ldr	x8, [x28]
100a73660:     	add	x8, x8, #0x1
100a73664:     	str	x8, [x28]
100a73668:     	adrp	x8, 0x102610000 <__MergedGlobals.103+0x340>
100a7366c:     	ldr	x2, [x8, #0xb90]
100a73670:     	mov	x0, x23
100a73674:     	mov	x1, x22
100a73678:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
100a7367c:     	cbz	x0, 0x100a7372c <_impl_backend$services$director_camera_route_service$$$function__7_handle_post+0xf4c>
100a73680:     	mov	x21, x0
100a73684:     	str	x27, [sp, #0x50]
100a73688:     	adrp	x8, 0x102610000 <__MergedGlobals.103+0x340>
100a7368c:     	ldr	x27, [x8, #0xbe0]
100a73690:     	mov	x0, x28
100a73694:     	bl	0x10256f3f4 <_BUILTIN_UNICODE1>
100a73698:     	cbz	x0, 0x100a73748 <_impl_backend$services$director_camera_route_service$$$function__7_handle_post+0xf68>
100a7369c:     	mov	x20, x0
100a736a0:     	mov	w8, #0xac               ; =172
100a736a4:     	str	w8, [x24, #0x28]
100a736a8:     	stp	x27, x0, [x29, #-0x80]
100a736ac:     	sub	x2, x29, #0x80
100a736b0:     	mov	x0, x23
100a736b4:     	mov	x1, x21
100a736b8:     	bl	0x10256ac34 <_CALL_FUNCTION_WITH_ARGS2>
100a736bc:     	mov	x27, x0
100a736c0:     	ldr	x8, [x21]
100a736c4:     	subs	x8, x8, #0x1
100a736c8:     	str	x8, [x21]
100a736cc:     	b.eq	0x100a73850 <_impl_backend$services$director_camera_route_service$$$function__7_handle_post+0x1070>
100a736d0:     	ldr	x8, [x20]
100a736d4:     	subs	x8, x8, #0x1
100a736d8:     	str	x8, [x20]
100a736dc:     	b.eq	0x100a73870 <_impl_backend$services$director_camera_route_service$$$function__7_handle_post+0x1090>
100a736e0:     	cbnz	x27, 0x100a73884 <_impl_backend$services$director_camera_route_service$$$function__7_handle_post+0x10a4>
100a736e4:     	b	0x100a738d8 <_impl_backend$services$director_camera_route_service$$$function__7_handle_post+0x10f8>
100a736e8:     	ldr	x1, [x28, #0x8]
100a736ec:     	adrp	x8, 0x102610000 <__MergedGlobals.103+0x340>
100a736f0:     	ldr	x2, [x8, #0xbe8]
100a736f4:     	mov	x0, x23
100a736f8:     	bl	0x100a670dc <_EXCEPTION_MATCH_BOOL>
100a736fc:     	cbz	w0, 0x100a73788 <_impl_backend$services$director_camera_route_service$$$function__7_handle_post+0xfa8>
100a73700:     	cmn	w0, #0x1
100a73704:     	b.ne	0x100a737c0 <_impl_backend$services$director_camera_route_service$$$function__7_handle_post+0xfe0>
100a73708:     	ldr	q0, [x23, #0x60]
100a7370c:     	stur	q0, [x29, #-0xa0]
100a73710:     	ldr	x8, [x23, #0x70]
100a73714:     	stur	x8, [x29, #-0x90]
100a73718:     	stp	xzr, xzr, [x23, #0x68]
100a7371c:     	str	xzr, [x23, #0x60]
100a73720:     	mov	w1, #0xad               ; =173
100a73724:     	ldr	x28, [sp, #0x58]
100a73728:     	b	0x100a73948 <_impl_backend$services$director_camera_route_service$$$function__7_handle_post+0x1168>
100a7372c:     	ldr	q0, [x23, #0x60]
100a73730:     	stur	q0, [x29, #-0xa0]
100a73734:     	ldr	x8, [x23, #0x70]
100a73738:     	stur	x8, [x29, #-0x90]
100a7373c:     	stp	xzr, xzr, [x23, #0x68]
100a73740:     	str	xzr, [x23, #0x60]
100a73744:     	b	0x100a738f4 <_impl_backend$services$director_camera_route_service$$$function__7_handle_post+0x1114>
100a73748:     	ldr	q0, [x23, #0x60]
100a7374c:     	stur	q0, [x29, #-0xa0]
100a73750:     	ldr	x8, [x23, #0x70]
100a73754:     	stur	x8, [x29, #-0x90]
100a73758:     	stp	xzr, xzr, [x23, #0x68]
100a7375c:     	str	xzr, [x23, #0x60]
100a73760:     	ldr	x8, [x21]
100a73764:     	subs	x8, x8, #0x1
100a73768:     	str	x8, [x21]
100a7376c:     	ldr	x27, [sp, #0x50]
100a73770:     	b.ne	0x100a738f4 <_impl_backend$services$director_camera_route_service$$$function__7_handle_post+0x1114>
100a73774:     	ldr	x8, [x21, #0x8]
100a73778:     	ldr	x8, [x8, #0x30]
100a7377c:     	mov	x0, x21
100a73780:     	blr	x8
100a73784:     	b	0x100a738f4 <_impl_backend$services$director_camera_route_service$$$function__7_handle_post+0x1114>
100a73788:     	sub	x1, x29, #0xa0
100a7378c:     	mov	x0, x23
100a73790:     	bl	0x10241475c <_RERAISE_EXCEPTION>
100a73794:     	ldr	x28, [sp, #0x58]
100a73798:     	tbz	w0, #0x0, 0x100a73cb0 <_impl_backend$services$director_camera_route_service$$$function__7_handle_post+0x14d0>
100a7379c:     	mov	w1, #0x0                ; =0
100a737a0:     	ldur	x8, [x29, #-0x90]
100a737a4:     	cbz	x8, 0x100a73948 <_impl_backend$services$director_camera_route_service$$$function__7_handle_post+0x1168>
100a737a8:     	ldr	x9, [x8, #0x18]
100a737ac:     	cmp	x9, x24
100a737b0:     	b.ne	0x100a73948 <_impl_backend$services$director_camera_route_service$$$function__7_handle_post+0x1168>
100a737b4:     	ldr	w8, [x8, #0x24]
100a737b8:     	str	w8, [x24, #0x28]
100a737bc:     	b	0x100a73948 <_impl_backend$services$director_camera_route_service$$$function__7_handle_post+0x1168>
100a737c0:     	ldr	x28, [x23, #0x140]
100a737c4:     	ldr	x8, [x28]
100a737c8:     	add	x8, x8, #0x1
100a737cc:     	str	x8, [x28]
100a737d0:     	adrp	x8, 0x102610000 <__MergedGlobals.103+0x340>
100a737d4:     	ldr	x2, [x8, #0xb90]
100a737d8:     	mov	x0, x23
100a737dc:     	mov	x1, x22
100a737e0:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
100a737e4:     	cbz	x0, 0x100a739cc <_impl_backend$services$director_camera_route_service$$$function__7_handle_post+0x11ec>
100a737e8:     	mov	x21, x0
100a737ec:     	str	x27, [sp, #0x50]
100a737f0:     	adrp	x8, 0x102610000 <__MergedGlobals.103+0x340>
100a737f4:     	ldr	x27, [x8, #0xbf0]
100a737f8:     	mov	x0, x28
100a737fc:     	bl	0x10256f3f4 <_BUILTIN_UNICODE1>
100a73800:     	cbz	x0, 0x100a739f0 <_impl_backend$services$director_camera_route_service$$$function__7_handle_post+0x1210>
100a73804:     	mov	x20, x0
100a73808:     	mov	w8, #0xae               ; =174
100a7380c:     	str	w8, [x24, #0x28]
100a73810:     	stp	x27, x0, [x29, #-0x80]
100a73814:     	sub	x2, x29, #0x80
100a73818:     	mov	x0, x23
100a7381c:     	mov	x1, x21
100a73820:     	bl	0x10256ac34 <_CALL_FUNCTION_WITH_ARGS2>
100a73824:     	mov	x27, x0
100a73828:     	ldr	x8, [x21]
100a7382c:     	subs	x8, x8, #0x1
100a73830:     	str	x8, [x21]
100a73834:     	b.eq	0x100a73a30 <_impl_backend$services$director_camera_route_service$$$function__7_handle_post+0x1250>
100a73838:     	ldr	x8, [x20]
100a7383c:     	subs	x8, x8, #0x1
100a73840:     	str	x8, [x20]
100a73844:     	b.eq	0x100a73a50 <_impl_backend$services$director_camera_route_service$$$function__7_handle_post+0x1270>
100a73848:     	cbnz	x27, 0x100a73884 <_impl_backend$services$director_camera_route_service$$$function__7_handle_post+0x10a4>
100a7384c:     	b	0x100a73a64 <_impl_backend$services$director_camera_route_service$$$function__7_handle_post+0x1284>
100a73850:     	ldr	x8, [x21, #0x8]
100a73854:     	ldr	x8, [x8, #0x30]
100a73858:     	mov	x0, x21
100a7385c:     	blr	x8
100a73860:     	ldr	x8, [x20]
100a73864:     	subs	x8, x8, #0x1
100a73868:     	str	x8, [x20]
100a7386c:     	b.ne	0x100a736e0 <_impl_backend$services$director_camera_route_service$$$function__7_handle_post+0xf00>
100a73870:     	ldr	x8, [x20, #0x8]
100a73874:     	ldr	x8, [x8, #0x30]
100a73878:     	mov	x0, x20
100a7387c:     	blr	x8
100a73880:     	cbz	x27, 0x100a738d8 <_impl_backend$services$director_camera_route_service$$$function__7_handle_post+0x10f8>
100a73884:     	ldr	x8, [x28]
100a73888:     	subs	x8, x8, #0x1
100a7388c:     	str	x8, [x28]
100a73890:     	b.ne	0x100a738a4 <_impl_backend$services$director_camera_route_service$$$function__7_handle_post+0x10c4>
100a73894:     	ldr	x8, [x28, #0x8]
100a73898:     	ldr	x8, [x8, #0x30]
100a7389c:     	mov	x0, x28
100a738a0:     	blr	x8
100a738a4:     	ldr	x0, [x23, #0x140]
100a738a8:     	ldr	x8, [sp, #0x48]
100a738ac:     	str	x8, [x23, #0x140]
100a738b0:     	cbz	x0, 0x100a739c4 <_impl_backend$services$director_camera_route_service$$$function__7_handle_post+0x11e4>
100a738b4:     	ldr	x8, [x0]
100a738b8:     	subs	x8, x8, #0x1
100a738bc:     	str	x8, [x0]
100a738c0:     	ldr	x28, [sp, #0x58]
100a738c4:     	b.ne	0x100a72c78 <_impl_backend$services$director_camera_route_service$$$function__7_handle_post+0x498>
100a738c8:     	ldr	x8, [x0, #0x8]
100a738cc:     	ldr	x8, [x8, #0x30]
100a738d0:     	blr	x8
100a738d4:     	b	0x100a72c78 <_impl_backend$services$director_camera_route_service$$$function__7_handle_post+0x498>
100a738d8:     	ldr	q0, [x23, #0x60]
100a738dc:     	stur	q0, [x29, #-0xa0]
100a738e0:     	ldr	x8, [x23, #0x70]
100a738e4:     	stur	x8, [x29, #-0x90]
100a738e8:     	stp	xzr, xzr, [x23, #0x68]
100a738ec:     	str	xzr, [x23, #0x60]
100a738f0:     	ldr	x27, [sp, #0x50]
100a738f4:     	ldur	q0, [x29, #-0xa0]
100a738f8:     	stur	q0, [x29, #-0x80]
100a738fc:     	ldur	x8, [x29, #-0x90]
100a73900:     	stur	x8, [x29, #-0x70]
100a73904:     	stp	xzr, xzr, [x29, #-0x98]
100a73908:     	stur	xzr, [x29, #-0xa0]
100a7390c:     	ldr	x8, [x28]
100a73910:     	subs	x8, x8, #0x1
100a73914:     	str	x8, [x28]
100a73918:     	b.ne	0x100a7392c <_impl_backend$services$director_camera_route_service$$$function__7_handle_post+0x114c>
100a7391c:     	ldr	x8, [x28, #0x8]
100a73920:     	ldr	x8, [x8, #0x30]
100a73924:     	mov	x0, x28
100a73928:     	blr	x8
100a7392c:     	ldur	q0, [x29, #-0x80]
100a73930:     	stur	q0, [x29, #-0xa0]
100a73934:     	ldur	x8, [x29, #-0x70]
100a73938:     	stur	x8, [x29, #-0x90]
100a7393c:     	mov	w1, #0xac               ; =172
100a73940:     	ldr	x28, [sp, #0x58]
100a73944:     	adrp	x21, 0x102610000 <__MergedGlobals.103+0x340>
100a73948:     	ldr	x9, [sp, #0x48]
100a7394c:     	ldur	q0, [x29, #-0xa0]
100a73950:     	str	q0, [sp, #0x80]
100a73954:     	ldur	x8, [x29, #-0x90]
100a73958:     	str	x8, [sp, #0x90]
100a7395c:     	stp	xzr, xzr, [x29, #-0x98]
100a73960:     	stur	xzr, [x29, #-0xa0]
100a73964:     	ldr	x0, [x23, #0x140]
100a73968:     	str	x9, [x23, #0x140]
100a7396c:     	cbz	x0, 0x100a73980 <_impl_backend$services$director_camera_route_service$$$function__7_handle_post+0x11a0>
100a73970:     	ldr	x8, [x0]
100a73974:     	subs	x8, x8, #0x1
100a73978:     	str	x8, [x0]
100a7397c:     	b.eq	0x100a73998 <_impl_backend$services$director_camera_route_service$$$function__7_handle_post+0x11b8>
100a73980:     	ldr	q0, [sp, #0x80]
100a73984:     	stur	q0, [x29, #-0xa0]
100a73988:     	ldr	x20, [sp, #0x90]
100a7398c:     	stur	x20, [x29, #-0x90]
100a73990:     	cbnz	x20, 0x100a729b8 <_impl_backend$services$director_camera_route_service$$$function__7_handle_post+0x1d8>
100a73994:     	b	0x100a7297c <_impl_backend$services$director_camera_route_service$$$function__7_handle_post+0x19c>
100a73998:     	ldr	x8, [x0, #0x8]
100a7399c:     	ldr	x8, [x8, #0x30]
100a739a0:     	mov	x20, x1
100a739a4:     	blr	x8
100a739a8:     	mov	x1, x20
100a739ac:     	ldr	q0, [sp, #0x80]
100a739b0:     	stur	q0, [x29, #-0xa0]
100a739b4:     	ldr	x20, [sp, #0x90]
100a739b8:     	stur	x20, [x29, #-0x90]
100a739bc:     	cbnz	x20, 0x100a729b8 <_impl_backend$services$director_camera_route_service$$$function__7_handle_post+0x1d8>
100a739c0:     	b	0x100a7297c <_impl_backend$services$director_camera_route_service$$$function__7_handle_post+0x19c>
100a739c4:     	ldr	x28, [sp, #0x58]
100a739c8:     	b	0x100a72c78 <_impl_backend$services$director_camera_route_service$$$function__7_handle_post+0x498>
100a739cc:     	ldr	q0, [x23, #0x60]
100a739d0:     	stur	q0, [x29, #-0xa0]
100a739d4:     	ldr	x8, [x23, #0x70]
100a739d8:     	stur	x8, [x29, #-0x90]
100a739dc:     	stp	xzr, xzr, [x23, #0x68]
100a739e0:     	str	xzr, [x23, #0x60]
100a739e4:     	b	0x100a73a80 <_impl_backend$services$director_camera_route_service$$$function__7_handle_post+0x12a0>
100a739e8:     	ldr	x1, [sp, #0xa0]
100a739ec:     	b	0x100a72e9c <_impl_backend$services$director_camera_route_service$$$function__7_handle_post+0x6bc>
100a739f0:     	ldr	q0, [x23, #0x60]
100a739f4:     	stur	q0, [x29, #-0xa0]
100a739f8:     	ldr	x8, [x23, #0x70]
100a739fc:     	stur	x8, [x29, #-0x90]
100a73a00:     	stp	xzr, xzr, [x23, #0x68]
100a73a04:     	str	xzr, [x23, #0x60]
100a73a08:     	ldr	x8, [x21]
100a73a0c:     	subs	x8, x8, #0x1
100a73a10:     	str	x8, [x21]
100a73a14:     	ldr	x27, [sp, #0x50]
100a73a18:     	b.ne	0x100a73a80 <_impl_backend$services$director_camera_route_service$$$function__7_handle_post+0x12a0>
100a73a1c:     	ldr	x8, [x21, #0x8]
100a73a20:     	ldr	x8, [x8, #0x30]
100a73a24:     	mov	x0, x21
100a73a28:     	blr	x8
100a73a2c:     	b	0x100a73a80 <_impl_backend$services$director_camera_route_service$$$function__7_handle_post+0x12a0>
100a73a30:     	ldr	x8, [x21, #0x8]
100a73a34:     	ldr	x8, [x8, #0x30]
100a73a38:     	mov	x0, x21
100a73a3c:     	blr	x8
100a73a40:     	ldr	x8, [x20]
100a73a44:     	subs	x8, x8, #0x1
100a73a48:     	str	x8, [x20]
100a73a4c:     	b.ne	0x100a73848 <_impl_backend$services$director_camera_route_service$$$function__7_handle_post+0x1068>
100a73a50:     	ldr	x8, [x20, #0x8]
100a73a54:     	ldr	x8, [x8, #0x30]
100a73a58:     	mov	x0, x20
100a73a5c:     	blr	x8
100a73a60:     	cbnz	x27, 0x100a73884 <_impl_backend$services$director_camera_route_service$$$function__7_handle_post+0x10a4>
100a73a64:     	ldr	q0, [x23, #0x60]
100a73a68:     	stur	q0, [x29, #-0xa0]
100a73a6c:     	ldr	x8, [x23, #0x70]
100a73a70:     	stur	x8, [x29, #-0x90]
100a73a74:     	stp	xzr, xzr, [x23, #0x68]
100a73a78:     	str	xzr, [x23, #0x60]
100a73a7c:     	ldr	x27, [sp, #0x50]
100a73a80:     	ldur	q0, [x29, #-0xa0]
100a73a84:     	stur	q0, [x29, #-0x80]
100a73a88:     	ldur	x8, [x29, #-0x90]
100a73a8c:     	stur	x8, [x29, #-0x70]
100a73a90:     	stp	xzr, xzr, [x29, #-0x98]
100a73a94:     	stur	xzr, [x29, #-0xa0]
100a73a98:     	ldr	x8, [x28]
100a73a9c:     	subs	x8, x8, #0x1
100a73aa0:     	str	x8, [x28]
100a73aa4:     	b.ne	0x100a73ab8 <_impl_backend$services$director_camera_route_service$$$function__7_handle_post+0x12d8>
100a73aa8:     	ldr	x8, [x28, #0x8]
100a73aac:     	ldr	x8, [x8, #0x30]
100a73ab0:     	mov	x0, x28
100a73ab4:     	blr	x8
100a73ab8:     	ldur	q0, [x29, #-0x80]
100a73abc:     	stur	q0, [x29, #-0xa0]
100a73ac0:     	ldur	x8, [x29, #-0x70]
100a73ac4:     	stur	x8, [x29, #-0x90]
100a73ac8:     	mov	w1, #0xae               ; =174
100a73acc:     	b	0x100a73940 <_impl_backend$services$director_camera_route_service$$$function__7_handle_post+0x1160>
100a73ad0:     	ldr	x2, [x28, #0x160]
100a73ad4:     	mov	x0, x23
100a73ad8:     	mov	x1, x25
100a73adc:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
100a73ae0:     	cbz	x0, 0x100a73b98 <_impl_backend$services$director_camera_route_service$$$function__7_handle_post+0x13b8>
100a73ae4:     	mov	x21, x0
100a73ae8:     	mov	w8, #0xa0               ; =160
100a73aec:     	str	w8, [x24, #0x28]
100a73af0:     	adrp	x8, 0x102610000 <__MergedGlobals.103+0x340>
100a73af4:     	ldr	x2, [x8, #0xbc0]
100a73af8:     	mov	x0, x23
100a73afc:     	mov	x1, x21
100a73b00:     	bl	0x10257083c <_CALL_FUNCTION_WITH_POS_ARGS1>
100a73b04:     	mov	x20, x0
100a73b08:     	ldr	x8, [x21]
100a73b0c:     	subs	x8, x8, #0x1
100a73b10:     	str	x8, [x21]
100a73b14:     	b.ne	0x100a73b28 <_impl_backend$services$director_camera_route_service$$$function__7_handle_post+0x1348>
100a73b18:     	ldr	x8, [x21, #0x8]
100a73b1c:     	ldr	x8, [x8, #0x30]
100a73b20:     	mov	x0, x21
100a73b24:     	blr	x8
100a73b28:     	cbz	x20, 0x100a73cc0 <_impl_backend$services$director_camera_route_service$$$function__7_handle_post+0x14e0>
100a73b2c:     	ldr	x8, [x20]
100a73b30:     	subs	x8, x8, #0x1
100a73b34:     	str	x8, [x20]
100a73b38:     	b.ne	0x100a73b4c <_impl_backend$services$director_camera_route_service$$$function__7_handle_post+0x136c>
100a73b3c:     	ldr	x8, [x20, #0x8]
100a73b40:     	ldr	x8, [x8, #0x30]
100a73b44:     	mov	x0, x20
100a73b48:     	blr	x8
100a73b4c:     	cmp	x20, x27
100a73b50:     	b.ne	0x100a734e0 <_impl_backend$services$director_camera_route_service$$$function__7_handle_post+0xd00>
100a73b54:     	mov	w8, #0xa1               ; =161
100a73b58:     	str	w8, [x24, #0x28]
100a73b5c:     	adrp	x8, 0x102610000 <__MergedGlobals.103+0x340>
100a73b60:     	ldr	x2, [x8, #0xbb8]
100a73b64:     	mov	x0, x23
100a73b68:     	mov	x1, x22
100a73b6c:     	bl	0x1025753f4 <_CALL_METHOD_NO_ARGS>
100a73b70:     	mov	x28, x0
100a73b74:     	cbnz	x0, 0x100a73eec <_impl_backend$services$director_camera_route_service$$$function__7_handle_post+0x170c>
100a73b78:     	ldr	q0, [x23, #0x60]
100a73b7c:     	stur	q0, [x29, #-0xa0]
100a73b80:     	ldr	x8, [x23, #0x70]
100a73b84:     	stur	x8, [x29, #-0x90]
100a73b88:     	stp	xzr, xzr, [x23, #0x68]
100a73b8c:     	str	xzr, [x23, #0x60]
100a73b90:     	mov	w1, #0xa1               ; =161
100a73b94:     	b	0x100a733f0 <_impl_backend$services$director_camera_route_service$$$function__7_handle_post+0xc10>
100a73b98:     	ldr	q0, [x23, #0x60]
100a73b9c:     	stur	q0, [x29, #-0xa0]
100a73ba0:     	ldr	x8, [x23, #0x70]
100a73ba4:     	stur	x8, [x29, #-0x90]
100a73ba8:     	stp	xzr, xzr, [x23, #0x68]
100a73bac:     	str	xzr, [x23, #0x60]
100a73bb0:     	mov	w1, #0xa0               ; =160
100a73bb4:     	ldr	x27, [sp, #0x50]
100a73bb8:     	b	0x100a735a8 <_impl_backend$services$director_camera_route_service$$$function__7_handle_post+0xdc8>
100a73bbc:     	ldr	x2, [x28, #0x190]
100a73bc0:     	mov	x0, x23
100a73bc4:     	mov	x1, x22
100a73bc8:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
100a73bcc:     	cbz	x0, 0x100a73f40 <_impl_backend$services$director_camera_route_service$$$function__7_handle_post+0x1760>
100a73bd0:     	mov	x27, x0
100a73bd4:     	ldr	x2, [x28, #0x160]
100a73bd8:     	mov	x0, x23
100a73bdc:     	mov	x1, x25
100a73be0:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
100a73be4:     	cbz	x0, 0x100a73ce0 <_impl_backend$services$director_camera_route_service$$$function__7_handle_post+0x1500>
100a73be8:     	mov	x20, x0
100a73bec:     	mov	w8, #0xa3               ; =163
100a73bf0:     	str	w8, [x24, #0x28]
100a73bf4:     	adrp	x8, 0x102610000 <__MergedGlobals.103+0x340>
100a73bf8:     	ldr	x2, [x8, #0xbc8]
100a73bfc:     	mov	x0, x23
100a73c00:     	mov	x1, x20
100a73c04:     	bl	0x10257083c <_CALL_FUNCTION_WITH_POS_ARGS1>
100a73c08:     	mov	x21, x0
100a73c0c:     	ldr	x8, [x20]
100a73c10:     	subs	x8, x8, #0x1
100a73c14:     	str	x8, [x20]
100a73c18:     	b.ne	0x100a73c2c <_impl_backend$services$director_camera_route_service$$$function__7_handle_post+0x144c>
100a73c1c:     	ldr	x8, [x20, #0x8]
100a73c20:     	ldr	x8, [x8, #0x30]
100a73c24:     	mov	x0, x20
100a73c28:     	blr	x8
100a73c2c:     	cbz	x21, 0x100a73ce0 <_impl_backend$services$director_camera_route_service$$$function__7_handle_post+0x1500>
100a73c30:     	mov	w8, #0xa3               ; =163
100a73c34:     	str	w8, [x24, #0x28]
100a73c38:     	mov	x0, x23
100a73c3c:     	mov	x1, x27
100a73c40:     	mov	x2, x21
100a73c44:     	bl	0x10256a528 <_CALL_FUNCTION_WITH_SINGLE_ARG>
100a73c48:     	mov	x28, x0
100a73c4c:     	ldr	x8, [x27]
100a73c50:     	subs	x8, x8, #0x1
100a73c54:     	str	x8, [x27]
100a73c58:     	b.eq	0x100a73eb8 <_impl_backend$services$director_camera_route_service$$$function__7_handle_post+0x16d8>
100a73c5c:     	ldr	x8, [x21]
100a73c60:     	subs	x8, x8, #0x1
100a73c64:     	str	x8, [x21]
100a73c68:     	b.eq	0x100a73ed8 <_impl_backend$services$director_camera_route_service$$$function__7_handle_post+0x16f8>
100a73c6c:     	cbnz	x28, 0x100a73eec <_impl_backend$services$director_camera_route_service$$$function__7_handle_post+0x170c>
100a73c70:     	b	0x100a73f40 <_impl_backend$services$director_camera_route_service$$$function__7_handle_post+0x1760>
100a73c74:     	ldr	x1, [x28, #0x230]
100a73c78:     	mov	x0, x26
100a73c7c:     	bl	0x10257f2ac <_RICH_COMPARE_EQ_NBOOL_OBJECT_UNICODE>
100a73c80:     	cmp	w0, #0x1
100a73c84:     	b.eq	0x100a73d10 <_impl_backend$services$director_camera_route_service$$$function__7_handle_post+0x1530>
100a73c88:     	cmn	w0, #0x1
100a73c8c:     	b.ne	0x100a73e34 <_impl_backend$services$director_camera_route_service$$$function__7_handle_post+0x1654>
100a73c90:     	ldr	q0, [x23, #0x60]
100a73c94:     	stur	q0, [x29, #-0xa0]
100a73c98:     	ldr	x8, [x23, #0x70]
100a73c9c:     	stur	x8, [x29, #-0x90]
100a73ca0:     	stp	xzr, xzr, [x23, #0x68]
100a73ca4:     	str	xzr, [x23, #0x60]
100a73ca8:     	mov	w1, #0xa4               ; =164
100a73cac:     	b	0x100a733f0 <_impl_backend$services$director_camera_route_service$$$function__7_handle_post+0xc10>
100a73cb0:     	mov	w1, #0x97               ; =151
100a73cb4:     	ldur	x8, [x29, #-0x90]
100a73cb8:     	cbnz	x8, 0x100a737a8 <_impl_backend$services$director_camera_route_service$$$function__7_handle_post+0xfc8>
100a73cbc:     	b	0x100a73948 <_impl_backend$services$director_camera_route_service$$$function__7_handle_post+0x1168>
100a73cc0:     	ldr	q0, [x23, #0x60]
100a73cc4:     	stur	q0, [x29, #-0xa0]
100a73cc8:     	ldr	x8, [x23, #0x70]
100a73ccc:     	stur	x8, [x29, #-0x90]
100a73cd0:     	stp	xzr, xzr, [x23, #0x68]
100a73cd4:     	str	xzr, [x23, #0x60]
100a73cd8:     	mov	w1, #0xa0               ; =160
100a73cdc:     	b	0x100a733f0 <_impl_backend$services$director_camera_route_service$$$function__7_handle_post+0xc10>
100a73ce0:     	ldr	q0, [x23, #0x60]
100a73ce4:     	stur	q0, [x29, #-0xa0]
100a73ce8:     	ldr	x8, [x23, #0x70]
100a73cec:     	stur	x8, [x29, #-0x90]
100a73cf0:     	stp	xzr, xzr, [x23, #0x68]
100a73cf4:     	str	xzr, [x23, #0x60]
100a73cf8:     	ldr	x8, [x27]
100a73cfc:     	subs	x8, x8, #0x1
100a73d00:     	str	x8, [x27]
100a73d04:     	b.eq	0x100a73e70 <_impl_backend$services$director_camera_route_service$$$function__7_handle_post+0x1690>
100a73d08:     	mov	w1, #0xa3               ; =163
100a73d0c:     	b	0x100a733f0 <_impl_backend$services$director_camera_route_service$$$function__7_handle_post+0xc10>
100a73d10:     	ldr	x2, [x28, #0x190]
100a73d14:     	mov	x0, x23
100a73d18:     	mov	x1, x22
100a73d1c:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
100a73d20:     	cbz	x0, 0x100a73fd4 <_impl_backend$services$director_camera_route_service$$$function__7_handle_post+0x17f4>
100a73d24:     	mov	x27, x0
100a73d28:     	ldr	x2, [x28, #0x160]
100a73d2c:     	mov	x0, x23
100a73d30:     	mov	x1, x25
100a73d34:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
100a73d38:     	cbz	x0, 0x100a73e88 <_impl_backend$services$director_camera_route_service$$$function__7_handle_post+0x16a8>
100a73d3c:     	mov	x20, x0
100a73d40:     	mov	w8, #0xa5               ; =165
100a73d44:     	str	w8, [x24, #0x28]
100a73d48:     	adrp	x8, 0x102610000 <__MergedGlobals.103+0x340>
100a73d4c:     	ldr	x2, [x8, #0xbc8]
100a73d50:     	mov	x0, x23
100a73d54:     	mov	x1, x20
100a73d58:     	bl	0x10257083c <_CALL_FUNCTION_WITH_POS_ARGS1>
100a73d5c:     	mov	x21, x0
100a73d60:     	ldr	x8, [x20]
100a73d64:     	subs	x8, x8, #0x1
100a73d68:     	str	x8, [x20]
100a73d6c:     	b.ne	0x100a73d80 <_impl_backend$services$director_camera_route_service$$$function__7_handle_post+0x15a0>
100a73d70:     	ldr	x8, [x20, #0x8]
100a73d74:     	ldr	x8, [x8, #0x30]
100a73d78:     	mov	x0, x20
100a73d7c:     	blr	x8
100a73d80:     	cbz	x21, 0x100a73e88 <_impl_backend$services$director_camera_route_service$$$function__7_handle_post+0x16a8>
100a73d84:     	mov	w8, #0xa5               ; =165
100a73d88:     	str	w8, [x24, #0x28]
100a73d8c:     	mov	x0, x23
100a73d90:     	mov	x1, x27
100a73d94:     	mov	x2, x21
100a73d98:     	bl	0x10256a528 <_CALL_FUNCTION_WITH_SINGLE_ARG>
100a73d9c:     	mov	x20, x0
100a73da0:     	ldr	x8, [x27]
100a73da4:     	subs	x8, x8, #0x1
100a73da8:     	str	x8, [x27]
100a73dac:     	b.eq	0x100a73fa0 <_impl_backend$services$director_camera_route_service$$$function__7_handle_post+0x17c0>
100a73db0:     	ldr	x8, [x21]
100a73db4:     	subs	x8, x8, #0x1
100a73db8:     	str	x8, [x21]
100a73dbc:     	b.eq	0x100a73fc0 <_impl_backend$services$director_camera_route_service$$$function__7_handle_post+0x17e0>
100a73dc0:     	cbz	x20, 0x100a73fd4 <_impl_backend$services$director_camera_route_service$$$function__7_handle_post+0x17f4>
100a73dc4:     	ldr	x8, [x20]
100a73dc8:     	subs	x8, x8, #0x1
100a73dcc:     	str	x8, [x20]
100a73dd0:     	b.ne	0x100a73de4 <_impl_backend$services$director_camera_route_service$$$function__7_handle_post+0x1604>
100a73dd4:     	ldr	x8, [x20, #0x8]
100a73dd8:     	ldr	x8, [x8, #0x30]
100a73ddc:     	mov	x0, x20
100a73de0:     	blr	x8
100a73de4:     	mov	w8, #0xa6               ; =166
100a73de8:     	str	w8, [x24, #0x28]
100a73dec:     	ldr	x2, [x28, #0x230]
100a73df0:     	mov	x0, x23
100a73df4:     	mov	x1, x22
100a73df8:     	bl	0x1025753f4 <_CALL_METHOD_NO_ARGS>
100a73dfc:     	cbz	x0, 0x100a73ff4 <_impl_backend$services$director_camera_route_service$$$function__7_handle_post+0x1814>
100a73e00:     	ldr	x8, [x0]
100a73e04:     	subs	x8, x8, #0x1
100a73e08:     	str	x8, [x0]
100a73e0c:     	b.ne	0x100a73e1c <_impl_backend$services$director_camera_route_service$$$function__7_handle_post+0x163c>
100a73e10:     	ldr	x8, [x0, #0x8]
100a73e14:     	ldr	x8, [x8, #0x30]
100a73e18:     	blr	x8
100a73e1c:     	adrp	x8, 0x102610000 <__MergedGlobals.103+0x340>
100a73e20:     	ldr	x1, [x8, #0xbd0]
100a73e24:     	mov	x0, x23
100a73e28:     	bl	0x10240e0dc <_DICT_COPY>
100a73e2c:     	mov	x28, x0
100a73e30:     	b	0x100a73eec <_impl_backend$services$director_camera_route_service$$$function__7_handle_post+0x170c>
100a73e34:     	adrp	x8, 0x102610000 <__MergedGlobals.103+0x340>
100a73e38:     	ldr	x2, [x8, #0xbd8]
100a73e3c:     	mov	w8, #0xa9               ; =169
100a73e40:     	str	w8, [x24, #0x28]
100a73e44:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100a73e48:     	ldr	x8, [x8, #0x1e8]
100a73e4c:     	ldr	x1, [x8]
100a73e50:     	mov	x0, x23
100a73e54:     	bl	0x10256a528 <_CALL_FUNCTION_WITH_SINGLE_ARG>
100a73e58:     	stur	x0, [x29, #-0xa0]
100a73e5c:     	sub	x1, x29, #0xa0
100a73e60:     	mov	x0, x23
100a73e64:     	bl	0x102413e7c <_RAISE_EXCEPTION_WITH_TYPE>
100a73e68:     	mov	w1, #0xa9               ; =169
100a73e6c:     	b	0x100a733f0 <_impl_backend$services$director_camera_route_service$$$function__7_handle_post+0xc10>
100a73e70:     	ldr	x8, [x27, #0x8]
100a73e74:     	ldr	x8, [x8, #0x30]
100a73e78:     	mov	x0, x27
100a73e7c:     	blr	x8
100a73e80:     	mov	w1, #0xa3               ; =163
100a73e84:     	b	0x100a733f0 <_impl_backend$services$director_camera_route_service$$$function__7_handle_post+0xc10>
100a73e88:     	ldr	q0, [x23, #0x60]
100a73e8c:     	stur	q0, [x29, #-0xa0]
100a73e90:     	ldr	x8, [x23, #0x70]
100a73e94:     	stur	x8, [x29, #-0x90]
100a73e98:     	stp	xzr, xzr, [x23, #0x68]
100a73e9c:     	str	xzr, [x23, #0x60]
100a73ea0:     	ldr	x8, [x27]
100a73ea4:     	subs	x8, x8, #0x1
100a73ea8:     	str	x8, [x27]
100a73eac:     	b.eq	0x100a73f88 <_impl_backend$services$director_camera_route_service$$$function__7_handle_post+0x17a8>
100a73eb0:     	mov	w1, #0xa5               ; =165
100a73eb4:     	b	0x100a733f0 <_impl_backend$services$director_camera_route_service$$$function__7_handle_post+0xc10>
100a73eb8:     	ldr	x8, [x27, #0x8]
100a73ebc:     	ldr	x8, [x8, #0x30]
100a73ec0:     	mov	x0, x27
100a73ec4:     	blr	x8
100a73ec8:     	ldr	x8, [x21]
100a73ecc:     	subs	x8, x8, #0x1
100a73ed0:     	str	x8, [x21]
100a73ed4:     	b.ne	0x100a73c6c <_impl_backend$services$director_camera_route_service$$$function__7_handle_post+0x148c>
100a73ed8:     	ldr	x8, [x21, #0x8]
100a73edc:     	ldr	x8, [x8, #0x30]
100a73ee0:     	mov	x0, x21
100a73ee4:     	blr	x8
100a73ee8:     	cbz	x28, 0x100a73f40 <_impl_backend$services$director_camera_route_service$$$function__7_handle_post+0x1760>
100a73eec:     	ldr	x0, [x23, #0x38]
100a73ef0:     	bl	0x100a63b30 <_popFrameStack>
100a73ef4:     	adrp	x23, 0x102610000 <__MergedGlobals.103+0x340>
100a73ef8:     	add	x23, x23, #0x6e0
100a73efc:     	ldr	x20, [x23]
100a73f00:     	ldr	x21, [x23, #0x518]
100a73f04:     	mov	w0, #0x2                ; =2
100a73f08:     	bl	0x102592fd0 <dyld_stub_binder+0x102592fd0>
100a73f0c:     	mov	x27, x0
100a73f10:     	mov	x1, x20
100a73f14:     	mov	x2, x21
100a73f18:     	bl	0x102592904 <dyld_stub_binder+0x102592904>
100a73f1c:     	ldr	x1, [x23, #0x520]
100a73f20:     	mov	x0, x27
100a73f24:     	mov	x2, x28
100a73f28:     	bl	0x102592904 <dyld_stub_binder+0x102592904>
100a73f2c:     	ldr	x8, [x25]
100a73f30:     	subs	x8, x8, #0x1
100a73f34:     	str	x8, [x25]
100a73f38:     	b.ne	0x100a72d08 <_impl_backend$services$director_camera_route_service$$$function__7_handle_post+0x528>
100a73f3c:     	b	0x100a72cf8 <_impl_backend$services$director_camera_route_service$$$function__7_handle_post+0x518>
100a73f40:     	ldr	q0, [x23, #0x60]
100a73f44:     	stur	q0, [x29, #-0xa0]
100a73f48:     	ldr	x8, [x23, #0x70]
100a73f4c:     	stur	x8, [x29, #-0x90]
100a73f50:     	stp	xzr, xzr, [x23, #0x68]
100a73f54:     	str	xzr, [x23, #0x60]
100a73f58:     	mov	w1, #0xa3               ; =163
100a73f5c:     	b	0x100a733f0 <_impl_backend$services$director_camera_route_service$$$function__7_handle_post+0xc10>
100a73f60:     	adrp	x8, 0x102610000 <__MergedGlobals.103+0x340>
100a73f64:     	ldr	x2, [x8, #0xb08]
100a73f68:     	sub	x1, x29, #0xa0
100a73f6c:     	mov	x0, x23
100a73f70:     	bl	0x10256ea78 <_RAISE_CURRENT_EXCEPTION_NAME_ERROR>
100a73f74:     	mov	x26, #0x0               ; =0
100a73f78:     	mov	x25, #0x0               ; =0
100a73f7c:     	mov	w1, #0x9c               ; =156
100a73f80:     	b	0x100a733f0 <_impl_backend$services$director_camera_route_service$$$function__7_handle_post+0xc10>
100a73f84:     	bl	0x1025930f0 <dyld_stub_binder+0x1025930f0>
100a73f88:     	ldr	x8, [x27, #0x8]
100a73f8c:     	ldr	x8, [x8, #0x30]
100a73f90:     	mov	x0, x27
100a73f94:     	blr	x8
100a73f98:     	mov	w1, #0xa5               ; =165
100a73f9c:     	b	0x100a733f0 <_impl_backend$services$director_camera_route_service$$$function__7_handle_post+0xc10>
100a73fa0:     	ldr	x8, [x27, #0x8]
100a73fa4:     	ldr	x8, [x8, #0x30]
100a73fa8:     	mov	x0, x27
100a73fac:     	blr	x8
100a73fb0:     	ldr	x8, [x21]
100a73fb4:     	subs	x8, x8, #0x1
100a73fb8:     	str	x8, [x21]
100a73fbc:     	b.ne	0x100a73dc0 <_impl_backend$services$director_camera_route_service$$$function__7_handle_post+0x15e0>
100a73fc0:     	ldr	x8, [x21, #0x8]
100a73fc4:     	ldr	x8, [x8, #0x30]
100a73fc8:     	mov	x0, x21
100a73fcc:     	blr	x8
100a73fd0:     	cbnz	x20, 0x100a73dc4 <_impl_backend$services$director_camera_route_service$$$function__7_handle_post+0x15e4>
100a73fd4:     	ldr	q0, [x23, #0x60]
100a73fd8:     	stur	q0, [x29, #-0xa0]
100a73fdc:     	ldr	x8, [x23, #0x70]
100a73fe0:     	stur	x8, [x29, #-0x90]
100a73fe4:     	stp	xzr, xzr, [x23, #0x68]
100a73fe8:     	str	xzr, [x23, #0x60]
100a73fec:     	mov	w1, #0xa5               ; =165
100a73ff0:     	b	0x100a733f0 <_impl_backend$services$director_camera_route_service$$$function__7_handle_post+0xc10>
100a73ff4:     	ldr	q0, [x23, #0x60]
100a73ff8:     	stur	q0, [x29, #-0xa0]
100a73ffc:     	ldr	x8, [x23, #0x70]
100a74000:     	stur	x8, [x29, #-0x90]
100a74004:     	stp	xzr, xzr, [x23, #0x68]
100a74008:     	str	xzr, [x23, #0x60]
100a7400c:     	mov	w1, #0xa6               ; =166
100a74010:     	b	0x100a733f0 <_impl_backend$services$director_camera_route_service$$$function__7_handle_post+0xc10>

00000001024b1c1c <_impl_backend$services$director_camera_route_service$$$function__4_create.cold.1>:
1024b1c1c:     	stp	x24, x23, [sp, #-0x40]!
1024b1c20:     	stp	x22, x21, [sp, #0x10]
1024b1c24:     	stp	x20, x19, [sp, #0x20]
1024b1c28:     	stp	x29, x30, [sp, #0x30]
1024b1c2c:     	add	x29, sp, #0x30
1024b1c30:     	mov	x22, x3
1024b1c34:     	mov	x19, x2
1024b1c38:     	mov	x20, x1
1024b1c3c:     	mov	x21, x0
1024b1c40:     	adrp	x8, 0x1025d1000 <_global_constants+0x88>
1024b1c44:     	add	x8, x8, #0x390
1024b1c48:     	ldr	x0, [x8]
1024b1c4c:     	adrp	x23, 0x102610000 <__MergedGlobals.103+0x340>
1024b1c50:     	ldr	x1, [x23, #0x878]
1024b1c54:     	bl	0x100a634a4 <_GET_STRING_DICT_VALUE>
1024b1c58:     	str	x0, [x22]
1024b1c5c:     	cbz	x0, 0x1024b1c78 <_impl_backend$services$director_camera_route_service$$$function__4_create.cold.1+0x5c>
1024b1c60:     	mov	w0, #0x1                ; =1
1024b1c64:     	ldp	x29, x30, [sp, #0x30]
1024b1c68:     	ldp	x20, x19, [sp, #0x20]
1024b1c6c:     	ldp	x22, x21, [sp, #0x10]
1024b1c70:     	ldp	x24, x23, [sp], #0x40
1024b1c74:     	ret
1024b1c78:     	ldr	x2, [x23, #0x878]
1024b1c7c:     	mov	x0, x21
1024b1c80:     	mov	x1, x20
1024b1c84:     	bl	0x10256ea78 <_RAISE_CURRENT_EXCEPTION_NAME_ERROR>
1024b1c88:     	mov	w0, #0x0                ; =0
1024b1c8c:     	ldr	q0, [x20]
1024b1c90:     	ldr	x8, [x20, #0x10]
1024b1c94:     	str	x8, [x19, #0x10]
1024b1c98:     	str	q0, [x19]
1024b1c9c:     	b	0x1024b1c64 <_impl_backend$services$director_camera_route_service$$$function__4_create.cold.1+0x48>

00000001024b1ca0 <_impl_backend$services$director_camera_route_service$$$function__4_create.cold.2>:
1024b1ca0:     	stp	x20, x19, [sp, #-0x20]!
1024b1ca4:     	stp	x29, x30, [sp, #0x10]
1024b1ca8:     	add	x29, sp, #0x10
1024b1cac:     	mov	x19, x3
1024b1cb0:     	mov	x20, x2
1024b1cb4:     	adrp	x8, 0x102610000 <__MergedGlobals.103+0x340>
1024b1cb8:     	ldr	x2, [x8, #0x970]
1024b1cbc:     	bl	0x10256ea78 <_RAISE_CURRENT_EXCEPTION_NAME_ERROR>
1024b1cc0:     	ldr	x8, [x20]
1024b1cc4:     	subs	x8, x8, #0x1
1024b1cc8:     	str	x8, [x20]
1024b1ccc:     	b.ne	0x1024b1ce0 <_impl_backend$services$director_camera_route_service$$$function__4_create.cold.2+0x40>
1024b1cd0:     	ldr	x8, [x20, #0x8]
1024b1cd4:     	ldr	x8, [x8, #0x30]
1024b1cd8:     	mov	x0, x20
1024b1cdc:     	blr	x8
1024b1ce0:     	bl	0x100a74130 <_OUTLINED_FUNCTION_13>
1024b1ce4:     	str	x8, [x19]
1024b1ce8:     	b.ne	0x1024b1cf0 <_impl_backend$services$director_camera_route_service$$$function__4_create.cold.2+0x50>
1024b1cec:     	bl	0x100a7403c <_OUTLINED_FUNCTION_2>
1024b1cf0:     	ldp	x29, x30, [sp, #0x10]
1024b1cf4:     	ldp	x20, x19, [sp], #0x20
1024b1cf8:     	ret

00000001024b1cfc <_impl_backend$services$director_camera_route_service$$$function__4_create.cold.3>:
1024b1cfc:     	stp	x20, x19, [sp, #-0x20]!
1024b1d00:     	stp	x29, x30, [sp, #0x10]
1024b1d04:     	add	x29, sp, #0x10
1024b1d08:     	mov	x19, x2
1024b1d0c:     	adrp	x8, 0x102610000 <__MergedGlobals.103+0x340>
1024b1d10:     	ldr	x2, [x8, #0x970]
1024b1d14:     	bl	0x10256ea78 <_RAISE_CURRENT_EXCEPTION_NAME_ERROR>
1024b1d18:     	bl	0x100a74130 <_OUTLINED_FUNCTION_13>
1024b1d1c:     	str	x8, [x19]
1024b1d20:     	b.ne	0x1024b1d28 <_impl_backend$services$director_camera_route_service$$$function__4_create.cold.3+0x2c>
1024b1d24:     	bl	0x100a7403c <_OUTLINED_FUNCTION_2>
1024b1d28:     	ldp	x29, x30, [sp, #0x10]
1024b1d2c:     	ldp	x20, x19, [sp], #0x20
1024b1d30:     	ret

00000001024b1e30 <_impl_backend$services$director_camera_route_service$$$function__6_close.cold.1>:
1024b1e30:     	sub	sp, sp, #0x40
1024b1e34:     	stp	x22, x21, [sp, #0x10]
1024b1e38:     	stp	x20, x19, [sp, #0x20]
1024b1e3c:     	stp	x29, x30, [sp, #0x30]
1024b1e40:     	add	x29, sp, #0x30
1024b1e44:     	bl	0x100a74024 <_OUTLINED_FUNCTION_1>
1024b1e48:     	cbz	x0, 0x1024b1e64 <_impl_backend$services$director_camera_route_service$$$function__6_close.cold.1+0x34>
1024b1e4c:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
1024b1e50:     	ldr	x8, [x8, #0x198]
1024b1e54:     	ldr	x1, [x8]
1024b1e58:     	bl	0x100a672a8 <_EXCEPTION_MATCH_BOOL_SINGLE>
1024b1e5c:     	cbz	w0, 0x1024b1e98 <_impl_backend$services$director_camera_route_service$$$function__6_close.cold.1+0x68>
1024b1e60:     	bl	0x100a740b8 <_OUTLINED_FUNCTION_7>
1024b1e64:     	mov	w8, #0x1                ; =1
1024b1e68:     	mov	w9, #0x2                ; =2
1024b1e6c:     	stp	x9, x8, [sp]
1024b1e70:     	adrp	x0, 0x102599000 <dyld_stub_binder+0x102599000>
1024b1e74:     	add	x0, x0, #0xa98
1024b1e78:     	bl	0x102592e8c <dyld_stub_binder+0x102592e8c>
1024b1e7c:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
1024b1e80:     	ldr	x8, [x8, #0x1e8]
1024b1e84:     	ldr	x8, [x8]
1024b1e88:     	bl	0x100a7404c <_OUTLINED_FUNCTION_3>
1024b1e8c:     	stp	x8, x0, [x20]
1024b1e90:     	str	xzr, [x20, #0x10]
1024b1e94:     	b	0x1024b1e9c <_impl_backend$services$director_camera_route_service$$$function__6_close.cold.1+0x6c>
1024b1e98:     	bl	0x100a740c0 <_OUTLINED_FUNCTION_8>
1024b1e9c:     	str	xzr, [x19]
1024b1ea0:     	ldp	x29, x30, [sp, #0x30]
1024b1ea4:     	b	0x100a74014 <_OUTLINED_FUNCTION_0>

00000001024b1ea8 <_impl_backend$services$director_camera_route_service$$$function__6_close.cold.2>:
1024b1ea8:     	sub	sp, sp, #0x40
1024b1eac:     	stp	x22, x21, [sp, #0x10]
1024b1eb0:     	stp	x20, x19, [sp, #0x20]
1024b1eb4:     	stp	x29, x30, [sp, #0x30]
1024b1eb8:     	add	x29, sp, #0x30
1024b1ebc:     	bl	0x100a74024 <_OUTLINED_FUNCTION_1>
1024b1ec0:     	cbz	x0, 0x1024b1edc <_impl_backend$services$director_camera_route_service$$$function__6_close.cold.2+0x34>
1024b1ec4:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
1024b1ec8:     	ldr	x8, [x8, #0x198]
1024b1ecc:     	ldr	x1, [x8]
1024b1ed0:     	bl	0x100a672a8 <_EXCEPTION_MATCH_BOOL_SINGLE>
1024b1ed4:     	cbz	w0, 0x1024b1f0c <_impl_backend$services$director_camera_route_service$$$function__6_close.cold.2+0x64>
1024b1ed8:     	bl	0x100a740b8 <_OUTLINED_FUNCTION_7>
1024b1edc:     	mov	w8, #0x2                ; =2
1024b1ee0:     	stp	x8, xzr, [sp]
1024b1ee4:     	adrp	x0, 0x102599000 <dyld_stub_binder+0x102599000>
1024b1ee8:     	add	x0, x0, #0xa98
1024b1eec:     	bl	0x102592e8c <dyld_stub_binder+0x102592e8c>
1024b1ef0:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
1024b1ef4:     	ldr	x8, [x8, #0x1e8]
1024b1ef8:     	ldr	x8, [x8]
1024b1efc:     	bl	0x100a7404c <_OUTLINED_FUNCTION_3>
1024b1f00:     	stp	x8, x0, [x20]
1024b1f04:     	str	xzr, [x20, #0x10]
1024b1f08:     	b	0x1024b1f10 <_impl_backend$services$director_camera_route_service$$$function__6_close.cold.2+0x68>
1024b1f0c:     	bl	0x100a740c0 <_OUTLINED_FUNCTION_8>
1024b1f10:     	str	xzr, [x19]
1024b1f14:     	ldp	x29, x30, [sp, #0x30]
1024b1f18:     	b	0x100a74014 <_OUTLINED_FUNCTION_0>

00000001024b1f1c <_impl_backend$services$director_camera_route_service$$$function__7_handle_post.cold.1>:
1024b1f1c:     	sub	sp, sp, #0x50
1024b1f20:     	stp	x24, x23, [sp, #0x10]
1024b1f24:     	stp	x22, x21, [sp, #0x20]
1024b1f28:     	stp	x20, x19, [sp, #0x30]
1024b1f2c:     	stp	x29, x30, [sp, #0x40]
1024b1f30:     	add	x29, sp, #0x40
1024b1f34:     	mov	x21, x2
1024b1f38:     	mov	x19, x1
1024b1f3c:     	mov	x20, x0
1024b1f40:     	adrp	x8, 0x1025d1000 <_global_constants+0x88>
1024b1f44:     	add	x8, x8, #0x390
1024b1f48:     	ldr	x22, [x8]
1024b1f4c:     	adrp	x24, 0x102610000 <__MergedGlobals.103+0x340>
1024b1f50:     	ldr	x23, [x24, #0xb70]
1024b1f54:     	ldr	x2, [x23, #0x18]
1024b1f58:     	cmn	x2, #0x1
1024b1f5c:     	b.ne	0x1024b1f78 <_impl_backend$services$director_camera_route_service$$$function__7_handle_post.cold.1+0x5c>
1024b1f60:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
1024b1f64:     	ldr	x8, [x8, #0x2c0]
1024b1f68:     	ldr	x8, [x8, #0x78]
1024b1f6c:     	mov	x0, x23
1024b1f70:     	blr	x8
1024b1f74:     	mov	x2, x0
1024b1f78:     	ldr	x8, [x22, #0x20]
1024b1f7c:     	ldrb	w8, [x8, #0xa]
1024b1f80:     	cbz	w8, 0x1024b1fdc <_impl_backend$services$director_camera_route_service$$$function__7_handle_post.cold.1+0xc0>
1024b1f84:     	add	x3, sp, #0x8
1024b1f88:     	mov	x0, x22
1024b1f8c:     	mov	x1, x23
1024b1f90:     	bl	0x10240ee48 <_Nuitka_PyDictLookupStr>
1024b1f94:     	ldr	x8, [sp, #0x8]
1024b1f98:     	cbz	x8, 0x1024b1fb0 <_impl_backend$services$director_camera_route_service$$$function__7_handle_post.cold.1+0x94>
1024b1f9c:     	ldr	x8, [x8]
1024b1fa0:     	str	x8, [x21]
1024b1fa4:     	cbz	x8, 0x1024b1fb0 <_impl_backend$services$director_camera_route_service$$$function__7_handle_post.cold.1+0x94>
1024b1fa8:     	mov	w0, #0x0                ; =0
1024b1fac:     	b	0x1024b1fc4 <_impl_backend$services$director_camera_route_service$$$function__7_handle_post.cold.1+0xa8>
1024b1fb0:     	ldr	x2, [x24, #0xb70]
1024b1fb4:     	mov	x0, x20
1024b1fb8:     	mov	x1, x19
1024b1fbc:     	bl	0x10256ea78 <_RAISE_CURRENT_EXCEPTION_NAME_ERROR>
1024b1fc0:     	mov	w0, #0x1                ; =1
1024b1fc4:     	ldp	x29, x30, [sp, #0x40]
1024b1fc8:     	ldp	x20, x19, [sp, #0x30]
1024b1fcc:     	ldp	x22, x21, [sp, #0x20]
1024b1fd0:     	ldp	x24, x23, [sp, #0x10]
1024b1fd4:     	add	sp, sp, #0x50
1024b1fd8:     	ret
1024b1fdc:     	add	x3, sp, #0x8
1024b1fe0:     	mov	x0, x22
1024b1fe4:     	mov	x1, x23
1024b1fe8:     	bl	0x10256bc04 <_Nuitka_PyDictLookup>
1024b1fec:     	b	0x1024b1f94 <_impl_backend$services$director_camera_route_service$$$function__7_handle_post.cold.1+0x78>

