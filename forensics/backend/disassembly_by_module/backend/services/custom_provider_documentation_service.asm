; ARM64/Nuitka disassembly recovered from shipped aicanvas-backend
; module: backend.services.custom_provider_documentation_service
; NOT original source code.

0000000100955aac <_impl_backend$services$custom_provider_documentation_service$$$function__1___init__>:
100955aac:     	sub	sp, sp, #0x80
100955ab0:     	stp	x26, x25, [sp, #0x30]
100955ab4:     	stp	x24, x23, [sp, #0x40]
100955ab8:     	stp	x22, x21, [sp, #0x50]
100955abc:     	stp	x20, x19, [sp, #0x60]
100955ac0:     	stp	x29, x30, [sp, #0x70]
100955ac4:     	add	x29, sp, #0x70
100955ac8:     	mov	x22, x0
100955acc:     	ldp	x21, x20, [x2]
100955ad0:     	ldr	x19, [x2, #0x10]
100955ad4:     	adrp	x26, 0x10260b000 <__MergedGlobals.147+0xe18>
100955ad8:     	ldr	x23, [x26, #0x78]
100955adc:     	cbz	x23, 0x100955b1c <_impl_backend$services$custom_provider_documentation_service$$$function__1___init__+0x70>
100955ae0:     	ldr	x8, [x23]
100955ae4:     	cmp	x8, #0x2
100955ae8:     	b.lt	0x100955af8 <_impl_backend$services$custom_provider_documentation_service$$$function__1___init__+0x4c>
100955aec:     	sub	x8, x8, #0x1
100955af0:     	str	x8, [x23]
100955af4:     	b	0x100955b1c <_impl_backend$services$custom_provider_documentation_service$$$function__1___init__+0x70>
100955af8:     	ldr	x9, [x23, #0x10]
100955afc:     	cbz	x9, 0x100955b44 <_impl_backend$services$custom_provider_documentation_service$$$function__1___init__+0x98>
100955b00:     	subs	x8, x8, #0x1
100955b04:     	str	x8, [x23]
100955b08:     	b.ne	0x100955b1c <_impl_backend$services$custom_provider_documentation_service$$$function__1___init__+0x70>
100955b0c:     	ldr	x8, [x23, #0x8]
100955b10:     	ldr	x8, [x8, #0x30]
100955b14:     	mov	x0, x23
100955b18:     	blr	x8
100955b1c:     	adrp	x24, 0x10260b000 <__MergedGlobals.147+0xe18>
100955b20:     	add	x24, x24, #0x58
100955b24:     	ldr	x1, [x24]
100955b28:     	adrp	x8, 0x1025d1000 <_global_constants+0x88>
100955b2c:     	ldr	x2, [x8, #0xb80]
100955b30:     	mov	x0, x22
100955b34:     	mov	w3, #0x18               ; =24
100955b38:     	bl	0x102407d40 <_MAKE_FUNCTION_FRAME>
100955b3c:     	mov	x23, x0
100955b40:     	str	x0, [x24, #0x20]
100955b44:     	ldr	x9, [x22, #0x38]
100955b48:     	add	x10, x23, #0x58
100955b4c:     	ldr	x8, [x9, #0x8]
100955b50:     	str	x8, [x23, #0x88]
100955b54:     	str	x10, [x9, #0x8]
100955b58:     	cbz	x8, 0x100955ba4 <_impl_backend$services$custom_provider_documentation_service$$$function__1___init__+0xf8>
100955b5c:     	ldrb	w9, [x8, #0x45]
100955b60:     	cmp	w9, #0x1
100955b64:     	b.eq	0x100955b84 <_impl_backend$services$custom_provider_documentation_service$$$function__1___init__+0xd8>
100955b68:     	ldr	x9, [x8, #0x38]
100955b6c:     	ldr	x10, [x8, #0x20]
100955b70:     	ldrsw	x11, [x10, #0xa8]
100955b74:     	add	x10, x10, x11, lsl #1
100955b78:     	add	x10, x10, #0xb8
100955b7c:     	cmp	x9, x10
100955b80:     	b.lo	0x100955ba4 <_impl_backend$services$custom_provider_documentation_service$$$function__1___init__+0xf8>
100955b84:     	ldr	x9, [x23, #0x80]
100955b88:     	cbz	x9, 0x100955ba4 <_impl_backend$services$custom_provider_documentation_service$$$function__1___init__+0xf8>
100955b8c:     	ldr	x8, [x8, #0x28]
100955b90:     	str	x8, [x9, #0x10]
100955b94:     	cbz	x8, 0x100955ba4 <_impl_backend$services$custom_provider_documentation_service$$$function__1___init__+0xf8>
100955b98:     	ldr	x9, [x8]
100955b9c:     	add	x9, x9, #0x1
100955ba0:     	str	x9, [x8]
100955ba4:     	str	wzr, [x23, #0x40]
100955ba8:     	ldr	x8, [x23]
100955bac:     	add	x8, x8, #0x1
100955bb0:     	str	x8, [x23]
100955bb4:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100955bb8:     	ldr	x8, [x8, #0x3a0]
100955bbc:     	cmp	x20, x8
100955bc0:     	b.eq	0x100955c54 <_impl_backend$services$custom_provider_documentation_service$$$function__1___init__+0x1a8>
100955bc4:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100955bc8:     	ldr	x8, [x8, #0x380]
100955bcc:     	cmp	x20, x8
100955bd0:     	b.eq	0x100955c6c <_impl_backend$services$custom_provider_documentation_service$$$function__1___init__+0x1c0>
100955bd4:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100955bd8:     	ldr	x8, [x8, #0x388]
100955bdc:     	cmp	x20, x8
100955be0:     	b.eq	0x100955c6c <_impl_backend$services$custom_provider_documentation_service$$$function__1___init__+0x1c0>
100955be4:     	ldr	x8, [x20, #0x8]
100955be8:     	ldr	x9, [x8, #0x60]
100955bec:     	cbz	x9, 0x100955c10 <_impl_backend$services$custom_provider_documentation_service$$$function__1___init__+0x164>
100955bf0:     	ldr	x9, [x9, #0x48]
100955bf4:     	cbz	x9, 0x100955c10 <_impl_backend$services$custom_provider_documentation_service$$$function__1___init__+0x164>
100955bf8:     	mov	x0, x20
100955bfc:     	blr	x9
100955c00:     	sxtw	x0, w0
100955c04:     	cmp	x0, #0x0
100955c08:     	b.gt	0x100955c54 <_impl_backend$services$custom_provider_documentation_service$$$function__1___init__+0x1a8>
100955c0c:     	b	0x100955c68 <_impl_backend$services$custom_provider_documentation_service$$$function__1___init__+0x1bc>
100955c10:     	ldr	x9, [x8, #0x70]
100955c14:     	cbz	x9, 0x100955c34 <_impl_backend$services$custom_provider_documentation_service$$$function__1___init__+0x188>
100955c18:     	ldr	x9, [x9]
100955c1c:     	cbz	x9, 0x100955c34 <_impl_backend$services$custom_provider_documentation_service$$$function__1___init__+0x188>
100955c20:     	mov	x0, x20
100955c24:     	blr	x9
100955c28:     	cmp	x0, #0x0
100955c2c:     	b.gt	0x100955c54 <_impl_backend$services$custom_provider_documentation_service$$$function__1___init__+0x1a8>
100955c30:     	b	0x100955c68 <_impl_backend$services$custom_provider_documentation_service$$$function__1___init__+0x1bc>
100955c34:     	ldr	x8, [x8, #0x68]
100955c38:     	cbz	x8, 0x100955c54 <_impl_backend$services$custom_provider_documentation_service$$$function__1___init__+0x1a8>
100955c3c:     	ldr	x8, [x8]
100955c40:     	cbz	x8, 0x100955c54 <_impl_backend$services$custom_provider_documentation_service$$$function__1___init__+0x1a8>
100955c44:     	mov	x0, x20
100955c48:     	blr	x8
100955c4c:     	cmp	x0, #0x0
100955c50:     	b.le	0x100955c68 <_impl_backend$services$custom_provider_documentation_service$$$function__1___init__+0x1bc>
100955c54:     	ldr	x8, [x20]
100955c58:     	add	x8, x8, #0x1
100955c5c:     	str	x8, [x20]
100955c60:     	mov	x24, x20
100955c64:     	b	0x100955c88 <_impl_backend$services$custom_provider_documentation_service$$$function__1___init__+0x1dc>
100955c68:     	cbnz	x0, 0x100955da0 <_impl_backend$services$custom_provider_documentation_service$$$function__1___init__+0x2f4>
100955c6c:     	adrp	x8, 0x10260b000 <__MergedGlobals.147+0xe18>
100955c70:     	ldr	x2, [x8, #0xb8]
100955c74:     	mov	x0, x22
100955c78:     	mov	x1, x21
100955c7c:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
100955c80:     	mov	x24, x0
100955c84:     	cbz	x0, 0x100955da0 <_impl_backend$services$custom_provider_documentation_service$$$function__1___init__+0x2f4>
100955c88:     	adrp	x8, 0x10260b000 <__MergedGlobals.147+0xe18>
100955c8c:     	ldr	x2, [x8, #0xc0]
100955c90:     	mov	x0, x22
100955c94:     	mov	x1, x21
100955c98:     	mov	x3, x24
100955c9c:     	bl	0x10240d244 <_SET_ATTRIBUTE>
100955ca0:     	ldr	x8, [x24]
100955ca4:     	subs	x8, x8, #0x1
100955ca8:     	str	x8, [x24]
100955cac:     	b.eq	0x100955d84 <_impl_backend$services$custom_provider_documentation_service$$$function__1___init__+0x2d8>
100955cb0:     	cbz	w0, 0x100955da0 <_impl_backend$services$custom_provider_documentation_service$$$function__1___init__+0x2f4>
100955cb4:     	adrp	x8, 0x10260b000 <__MergedGlobals.147+0xe18>
100955cb8:     	ldr	x2, [x8, #0xc8]
100955cbc:     	mov	x0, x22
100955cc0:     	mov	x1, x21
100955cc4:     	mov	x3, x19
100955cc8:     	bl	0x10240d244 <_SET_ATTRIBUTE>
100955ccc:     	cbz	w0, 0x100955df4 <_impl_backend$services$custom_provider_documentation_service$$$function__1___init__+0x348>
100955cd0:     	ldr	x8, [x22, #0x38]
100955cd4:     	ldr	x9, [x8, #0x8]
100955cd8:     	ldp	x22, x9, [x9, #0x28]
100955cdc:     	str	x9, [x8, #0x8]
100955ce0:     	mov	w8, #-0x1               ; =-1
100955ce4:     	str	w8, [x22, #0x40]
100955ce8:     	ldr	x0, [x22, #0x10]
100955cec:     	cbz	x0, 0x100955d10 <_impl_backend$services$custom_provider_documentation_service$$$function__1___init__+0x264>
100955cf0:     	str	xzr, [x22, #0x10]
100955cf4:     	ldr	x8, [x0]
100955cf8:     	subs	x8, x8, #0x1
100955cfc:     	str	x8, [x0]
100955d00:     	b.ne	0x100955d10 <_impl_backend$services$custom_provider_documentation_service$$$function__1___init__+0x264>
100955d04:     	ldr	x8, [x0, #0x8]
100955d08:     	ldr	x8, [x8, #0x30]
100955d0c:     	blr	x8
100955d10:     	ldr	x8, [x22]
100955d14:     	subs	x8, x8, #0x1
100955d18:     	str	x8, [x22]
100955d1c:     	b.ne	0x100955d30 <_impl_backend$services$custom_provider_documentation_service$$$function__1___init__+0x284>
100955d20:     	ldr	x8, [x22, #0x8]
100955d24:     	ldr	x8, [x8, #0x30]
100955d28:     	mov	x0, x22
100955d2c:     	blr	x8
100955d30:     	str	xzr, [x22, #0x88]
100955d34:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100955d38:     	ldr	x8, [x8, #0x388]
100955d3c:     	ldr	x9, [x8]
100955d40:     	add	x9, x9, #0x1
100955d44:     	str	x9, [x8]
100955d48:     	ldr	x8, [x21]
100955d4c:     	subs	x8, x8, #0x1
100955d50:     	str	x8, [x21]
100955d54:     	b.eq	0x100956030 <_impl_backend$services$custom_provider_documentation_service$$$function__1___init__+0x584>
100955d58:     	ldr	x8, [x20]
100955d5c:     	subs	x8, x8, #0x1
100955d60:     	str	x8, [x20]
100955d64:     	b.eq	0x100956050 <_impl_backend$services$custom_provider_documentation_service$$$function__1___init__+0x5a4>
100955d68:     	ldr	x8, [x19]
100955d6c:     	adrp	x0, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100955d70:     	ldr	x0, [x0, #0x388]
100955d74:     	subs	x8, x8, #0x1
100955d78:     	str	x8, [x19]
100955d7c:     	b.ne	0x100956014 <_impl_backend$services$custom_provider_documentation_service$$$function__1___init__+0x568>
100955d80:     	b	0x100955ffc <_impl_backend$services$custom_provider_documentation_service$$$function__1___init__+0x550>
100955d84:     	ldr	x8, [x24, #0x8]
100955d88:     	ldr	x8, [x8, #0x30]
100955d8c:     	mov	x25, x0
100955d90:     	mov	x0, x24
100955d94:     	blr	x8
100955d98:     	mov	x0, x25
100955d9c:     	cbnz	w0, 0x100955cb4 <_impl_backend$services$custom_provider_documentation_service$$$function__1___init__+0x208>
100955da0:     	mov	w1, #0x109              ; =265
100955da4:     	ldr	q0, [x22, #0x60]
100955da8:     	str	q0, [sp, #0x20]
100955dac:     	ldr	x25, [x22, #0x70]
100955db0:     	stp	xzr, xzr, [x22, #0x68]
100955db4:     	str	xzr, [x22, #0x60]
100955db8:     	cbz	x25, 0x100955e10 <_impl_backend$services$custom_provider_documentation_service$$$function__1___init__+0x364>
100955dbc:     	ldr	x8, [x25, #0x18]
100955dc0:     	cmp	x8, x23
100955dc4:     	b.eq	0x100955e20 <_impl_backend$services$custom_provider_documentation_service$$$function__1___init__+0x374>
100955dc8:     	mov	x0, x23
100955dcc:     	bl	0x102443930 <_MAKE_TRACEBACK>
100955dd0:     	mov	x24, x0
100955dd4:     	str	x25, [x0, #0x10]
100955dd8:     	ldr	x8, [x25]
100955ddc:     	cbnz	x8, 0x100955e24 <_impl_backend$services$custom_provider_documentation_service$$$function__1___init__+0x378>
100955de0:     	ldr	x8, [x25, #0x8]
100955de4:     	ldr	x8, [x8, #0x30]
100955de8:     	mov	x0, x25
100955dec:     	blr	x8
100955df0:     	b	0x100955e24 <_impl_backend$services$custom_provider_documentation_service$$$function__1___init__+0x378>
100955df4:     	mov	w1, #0x10a              ; =266
100955df8:     	ldr	q0, [x22, #0x60]
100955dfc:     	str	q0, [sp, #0x20]
100955e00:     	ldr	x25, [x22, #0x70]
100955e04:     	stp	xzr, xzr, [x22, #0x68]
100955e08:     	str	xzr, [x22, #0x60]
100955e0c:     	cbnz	x25, 0x100955dbc <_impl_backend$services$custom_provider_documentation_service$$$function__1___init__+0x310>
100955e10:     	mov	x0, x23
100955e14:     	bl	0x102443930 <_MAKE_TRACEBACK>
100955e18:     	mov	x24, x0
100955e1c:     	b	0x100955e24 <_impl_backend$services$custom_provider_documentation_service$$$function__1___init__+0x378>
100955e20:     	mov	x24, x25
100955e24:     	stp	x20, x19, [sp, #0x8]
100955e28:     	str	x21, [sp]
100955e2c:     	adrp	x1, 0x102599000 <dyld_stub_binder+0x102599000>
100955e30:     	add	x1, x1, #0x97d
100955e34:     	mov	x0, x23
100955e38:     	bl	0x102408294 <_Nuitka_Frame_AttachLocals>
100955e3c:     	ldr	x0, [x26, #0x78]
100955e40:     	cmp	x23, x0
100955e44:     	b.ne	0x100955e68 <_impl_backend$services$custom_provider_documentation_service$$$function__1___init__+0x3bc>
100955e48:     	ldr	x8, [x0]
100955e4c:     	subs	x8, x8, #0x1
100955e50:     	str	x8, [x0]
100955e54:     	b.ne	0x100955e64 <_impl_backend$services$custom_provider_documentation_service$$$function__1___init__+0x3b8>
100955e58:     	ldr	x8, [x0, #0x8]
100955e5c:     	ldr	x8, [x8, #0x30]
100955e60:     	blr	x8
100955e64:     	str	xzr, [x26, #0x78]
100955e68:     	ldr	x8, [x22, #0x38]
100955e6c:     	ldr	x9, [x8, #0x8]
100955e70:     	ldp	x23, x9, [x9, #0x28]
100955e74:     	str	x9, [x8, #0x8]
100955e78:     	mov	w8, #-0x1               ; =-1
100955e7c:     	str	w8, [x23, #0x40]
100955e80:     	ldr	x0, [x23, #0x10]
100955e84:     	cbz	x0, 0x100955e9c <_impl_backend$services$custom_provider_documentation_service$$$function__1___init__+0x3f0>
100955e88:     	str	xzr, [x23, #0x10]
100955e8c:     	ldr	x8, [x0]
100955e90:     	subs	x8, x8, #0x1
100955e94:     	str	x8, [x0]
100955e98:     	b.eq	0x100955efc <_impl_backend$services$custom_provider_documentation_service$$$function__1___init__+0x450>
100955e9c:     	ldr	x8, [x23]
100955ea0:     	subs	x8, x8, #0x1
100955ea4:     	str	x8, [x23]
100955ea8:     	b.eq	0x100955f18 <_impl_backend$services$custom_provider_documentation_service$$$function__1___init__+0x46c>
100955eac:     	str	xzr, [x23, #0x88]
100955eb0:     	ldr	x8, [x21]
100955eb4:     	subs	x8, x8, #0x1
100955eb8:     	str	x8, [x21]
100955ebc:     	b.eq	0x100955f3c <_impl_backend$services$custom_provider_documentation_service$$$function__1___init__+0x490>
100955ec0:     	ldr	x8, [x20]
100955ec4:     	subs	x8, x8, #0x1
100955ec8:     	str	x8, [x20]
100955ecc:     	b.eq	0x100955f5c <_impl_backend$services$custom_provider_documentation_service$$$function__1___init__+0x4b0>
100955ed0:     	ldr	x8, [x19]
100955ed4:     	subs	x8, x8, #0x1
100955ed8:     	str	x8, [x19]
100955edc:     	b.eq	0x100955f7c <_impl_backend$services$custom_provider_documentation_service$$$function__1___init__+0x4d0>
100955ee0:     	ldp	x0, x20, [x22, #0x60]
100955ee4:     	ldr	x19, [x22, #0x70]
100955ee8:     	ldr	q0, [sp, #0x20]
100955eec:     	str	q0, [x22, #0x60]
100955ef0:     	str	x24, [x22, #0x70]
100955ef4:     	cbnz	x0, 0x100955fa4 <_impl_backend$services$custom_provider_documentation_service$$$function__1___init__+0x4f8>
100955ef8:     	b	0x100955fc0 <_impl_backend$services$custom_provider_documentation_service$$$function__1___init__+0x514>
100955efc:     	ldr	x8, [x0, #0x8]
100955f00:     	ldr	x8, [x8, #0x30]
100955f04:     	blr	x8
100955f08:     	ldr	x8, [x23]
100955f0c:     	subs	x8, x8, #0x1
100955f10:     	str	x8, [x23]
100955f14:     	b.ne	0x100955eac <_impl_backend$services$custom_provider_documentation_service$$$function__1___init__+0x400>
100955f18:     	ldr	x8, [x23, #0x8]
100955f1c:     	ldr	x8, [x8, #0x30]
100955f20:     	mov	x0, x23
100955f24:     	blr	x8
100955f28:     	str	xzr, [x23, #0x88]
100955f2c:     	ldr	x8, [x21]
100955f30:     	subs	x8, x8, #0x1
100955f34:     	str	x8, [x21]
100955f38:     	b.ne	0x100955ec0 <_impl_backend$services$custom_provider_documentation_service$$$function__1___init__+0x414>
100955f3c:     	ldr	x8, [x21, #0x8]
100955f40:     	ldr	x8, [x8, #0x30]
100955f44:     	mov	x0, x21
100955f48:     	blr	x8
100955f4c:     	ldr	x8, [x20]
100955f50:     	subs	x8, x8, #0x1
100955f54:     	str	x8, [x20]
100955f58:     	b.ne	0x100955ed0 <_impl_backend$services$custom_provider_documentation_service$$$function__1___init__+0x424>
100955f5c:     	ldr	x8, [x20, #0x8]
100955f60:     	ldr	x8, [x8, #0x30]
100955f64:     	mov	x0, x20
100955f68:     	blr	x8
100955f6c:     	ldr	x8, [x19]
100955f70:     	subs	x8, x8, #0x1
100955f74:     	str	x8, [x19]
100955f78:     	b.ne	0x100955ee0 <_impl_backend$services$custom_provider_documentation_service$$$function__1___init__+0x434>
100955f7c:     	ldr	x8, [x19, #0x8]
100955f80:     	ldr	x8, [x8, #0x30]
100955f84:     	mov	x0, x19
100955f88:     	blr	x8
100955f8c:     	ldp	x0, x20, [x22, #0x60]
100955f90:     	ldr	x19, [x22, #0x70]
100955f94:     	ldr	q0, [sp, #0x20]
100955f98:     	str	q0, [x22, #0x60]
100955f9c:     	str	x24, [x22, #0x70]
100955fa0:     	cbz	x0, 0x100955fc0 <_impl_backend$services$custom_provider_documentation_service$$$function__1___init__+0x514>
100955fa4:     	ldr	x8, [x0]
100955fa8:     	subs	x8, x8, #0x1
100955fac:     	str	x8, [x0]
100955fb0:     	b.ne	0x100955fc0 <_impl_backend$services$custom_provider_documentation_service$$$function__1___init__+0x514>
100955fb4:     	ldr	x8, [x0, #0x8]
100955fb8:     	ldr	x8, [x8, #0x30]
100955fbc:     	blr	x8
100955fc0:     	cbz	x20, 0x100955fe4 <_impl_backend$services$custom_provider_documentation_service$$$function__1___init__+0x538>
100955fc4:     	ldr	x8, [x20]
100955fc8:     	subs	x8, x8, #0x1
100955fcc:     	str	x8, [x20]
100955fd0:     	b.ne	0x100955fe4 <_impl_backend$services$custom_provider_documentation_service$$$function__1___init__+0x538>
100955fd4:     	ldr	x8, [x20, #0x8]
100955fd8:     	ldr	x8, [x8, #0x30]
100955fdc:     	mov	x0, x20
100955fe0:     	blr	x8
100955fe4:     	mov	x0, #0x0                ; =0
100955fe8:     	cbz	x19, 0x100956014 <_impl_backend$services$custom_provider_documentation_service$$$function__1___init__+0x568>
100955fec:     	ldr	x8, [x19]
100955ff0:     	subs	x8, x8, #0x1
100955ff4:     	str	x8, [x19]
100955ff8:     	b.ne	0x100956014 <_impl_backend$services$custom_provider_documentation_service$$$function__1___init__+0x568>
100955ffc:     	ldr	x8, [x19, #0x8]
100956000:     	ldr	x8, [x8, #0x30]
100956004:     	mov	x20, x0
100956008:     	mov	x0, x19
10095600c:     	blr	x8
100956010:     	mov	x0, x20
100956014:     	ldp	x29, x30, [sp, #0x70]
100956018:     	ldp	x20, x19, [sp, #0x60]
10095601c:     	ldp	x22, x21, [sp, #0x50]
100956020:     	ldp	x24, x23, [sp, #0x40]
100956024:     	ldp	x26, x25, [sp, #0x30]
100956028:     	add	sp, sp, #0x80
10095602c:     	ret
100956030:     	ldr	x8, [x21, #0x8]
100956034:     	ldr	x8, [x8, #0x30]
100956038:     	mov	x0, x21
10095603c:     	blr	x8
100956040:     	ldr	x8, [x20]
100956044:     	subs	x8, x8, #0x1
100956048:     	str	x8, [x20]
10095604c:     	b.ne	0x100955d68 <_impl_backend$services$custom_provider_documentation_service$$$function__1___init__+0x2bc>
100956050:     	ldr	x8, [x20, #0x8]
100956054:     	ldr	x8, [x8, #0x30]
100956058:     	mov	x0, x20
10095605c:     	blr	x8
100956060:     	b	0x100955d68 <_impl_backend$services$custom_provider_documentation_service$$$function__1___init__+0x2bc>

0000000100956064 <_impl_backend$services$custom_provider_documentation_service$$$function__2_analyze_bundle>:
100956064:     	stp	x28, x27, [sp, #-0x60]!
100956068:     	stp	x26, x25, [sp, #0x10]
10095606c:     	stp	x24, x23, [sp, #0x20]
100956070:     	stp	x22, x21, [sp, #0x30]
100956074:     	stp	x20, x19, [sp, #0x40]
100956078:     	stp	x29, x30, [sp, #0x50]
10095607c:     	add	x29, sp, #0x50
100956080:     	sub	sp, sp, #0x2d0
100956084:     	mov	x26, x0
100956088:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
10095608c:     	ldr	x8, [x8, #0x10]
100956090:     	ldr	x8, [x8]
100956094:     	stur	x8, [x29, #-0x60]
100956098:     	ldp	x27, x8, [x2]
10095609c:     	str	x8, [sp, #0x1d8]
1009560a0:     	ldp	x21, x25, [x2, #0x10]
1009560a4:     	ldp	x23, x22, [x2, #0x20]
1009560a8:     	ldr	x19, [x2, #0x30]
1009560ac:     	stp	xzr, xzr, [x29, #-0xb0]
1009560b0:     	stur	xzr, [x29, #-0xa0]
1009560b4:     	adrp	x8, 0x10260b000 <__MergedGlobals.147+0xe18>
1009560b8:     	ldr	x28, [x8, #0x80]
1009560bc:     	cbz	x28, 0x1009560fc <_impl_backend$services$custom_provider_documentation_service$$$function__2_analyze_bundle+0x98>
1009560c0:     	ldr	x8, [x28]
1009560c4:     	cmp	x8, #0x2
1009560c8:     	b.lt	0x1009560d8 <_impl_backend$services$custom_provider_documentation_service$$$function__2_analyze_bundle+0x74>
1009560cc:     	sub	x8, x8, #0x1
1009560d0:     	str	x8, [x28]
1009560d4:     	b	0x1009560fc <_impl_backend$services$custom_provider_documentation_service$$$function__2_analyze_bundle+0x98>
1009560d8:     	ldr	x9, [x28, #0x10]
1009560dc:     	cbz	x9, 0x100956124 <_impl_backend$services$custom_provider_documentation_service$$$function__2_analyze_bundle+0xc0>
1009560e0:     	subs	x8, x8, #0x1
1009560e4:     	str	x8, [x28]
1009560e8:     	b.ne	0x1009560fc <_impl_backend$services$custom_provider_documentation_service$$$function__2_analyze_bundle+0x98>
1009560ec:     	ldr	x8, [x28, #0x8]
1009560f0:     	ldr	x8, [x8, #0x30]
1009560f4:     	mov	x0, x28
1009560f8:     	blr	x8
1009560fc:     	adrp	x20, 0x10260b000 <__MergedGlobals.147+0xe18>
100956100:     	add	x20, x20, #0x60
100956104:     	ldr	x1, [x20]
100956108:     	adrp	x8, 0x1025d1000 <_global_constants+0x88>
10095610c:     	ldr	x2, [x8, #0xb80]
100956110:     	mov	x0, x26
100956114:     	mov	w3, #0x100              ; =256
100956118:     	bl	0x102407d40 <_MAKE_FUNCTION_FRAME>
10095611c:     	mov	x28, x0
100956120:     	str	x0, [x20, #0x20]
100956124:     	ldr	x9, [x26, #0x38]
100956128:     	add	x10, x28, #0x58
10095612c:     	ldr	x8, [x9, #0x8]
100956130:     	str	x8, [x28, #0x88]
100956134:     	str	x10, [x9, #0x8]
100956138:     	cbz	x8, 0x100956184 <_impl_backend$services$custom_provider_documentation_service$$$function__2_analyze_bundle+0x120>
10095613c:     	ldrb	w9, [x8, #0x45]
100956140:     	cmp	w9, #0x1
100956144:     	b.eq	0x100956164 <_impl_backend$services$custom_provider_documentation_service$$$function__2_analyze_bundle+0x100>
100956148:     	ldr	x9, [x8, #0x38]
10095614c:     	ldr	x10, [x8, #0x20]
100956150:     	ldrsw	x11, [x10, #0xa8]
100956154:     	add	x10, x10, x11, lsl #1
100956158:     	add	x10, x10, #0xb8
10095615c:     	cmp	x9, x10
100956160:     	b.lo	0x100956184 <_impl_backend$services$custom_provider_documentation_service$$$function__2_analyze_bundle+0x120>
100956164:     	ldr	x9, [x28, #0x80]
100956168:     	cbz	x9, 0x100956184 <_impl_backend$services$custom_provider_documentation_service$$$function__2_analyze_bundle+0x120>
10095616c:     	ldr	x8, [x8, #0x28]
100956170:     	str	x8, [x9, #0x10]
100956174:     	cbz	x8, 0x100956184 <_impl_backend$services$custom_provider_documentation_service$$$function__2_analyze_bundle+0x120>
100956178:     	ldr	x9, [x8]
10095617c:     	add	x9, x9, #0x1
100956180:     	str	x9, [x8]
100956184:     	str	wzr, [x28, #0x40]
100956188:     	ldr	x8, [x28]
10095618c:     	add	x8, x8, #0x1
100956190:     	str	x8, [x28]
100956194:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100956198:     	ldr	x8, [x8, #0x3a0]
10095619c:     	cmp	x21, x8
1009561a0:     	str	x27, [sp, #0x1d0]
1009561a4:     	stp	x26, x19, [sp, #0x1e0]
1009561a8:     	stp	x28, x25, [sp, #0x190]
1009561ac:     	stp	x21, x22, [sp, #0x1a8]
1009561b0:     	str	x23, [sp, #0x1a0]
1009561b4:     	b.eq	0x1009562a8 <_impl_backend$services$custom_provider_documentation_service$$$function__2_analyze_bundle+0x244>
1009561b8:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
1009561bc:     	ldr	x8, [x8, #0x380]
1009561c0:     	cmp	x21, x8
1009561c4:     	b.eq	0x10095629c <_impl_backend$services$custom_provider_documentation_service$$$function__2_analyze_bundle+0x238>
1009561c8:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
1009561cc:     	ldr	x8, [x8, #0x388]
1009561d0:     	cmp	x21, x8
1009561d4:     	b.eq	0x10095629c <_impl_backend$services$custom_provider_documentation_service$$$function__2_analyze_bundle+0x238>
1009561d8:     	ldr	x8, [x21, #0x8]
1009561dc:     	ldr	x9, [x8, #0x60]
1009561e0:     	cbz	x9, 0x100956208 <_impl_backend$services$custom_provider_documentation_service$$$function__2_analyze_bundle+0x1a4>
1009561e4:     	ldr	x9, [x9, #0x48]
1009561e8:     	cbz	x9, 0x100956208 <_impl_backend$services$custom_provider_documentation_service$$$function__2_analyze_bundle+0x1a4>
1009561ec:     	mov	x0, x21
1009561f0:     	blr	x9
1009561f4:     	sxtw	x0, w0
1009561f8:     	mov	x8, x21
1009561fc:     	cmp	x0, #0x0
100956200:     	b.gt	0x1009562a8 <_impl_backend$services$custom_provider_documentation_service$$$function__2_analyze_bundle+0x244>
100956204:     	b	0x100956244 <_impl_backend$services$custom_provider_documentation_service$$$function__2_analyze_bundle+0x1e0>
100956208:     	ldr	x9, [x8, #0x70]
10095620c:     	cbz	x9, 0x100956218 <_impl_backend$services$custom_provider_documentation_service$$$function__2_analyze_bundle+0x1b4>
100956210:     	ldr	x9, [x9]
100956214:     	cbnz	x9, 0x100956230 <_impl_backend$services$custom_provider_documentation_service$$$function__2_analyze_bundle+0x1cc>
100956218:     	ldr	x9, [x8, #0x68]
10095621c:     	mov	x8, x21
100956220:     	cbz	x9, 0x1009562a8 <_impl_backend$services$custom_provider_documentation_service$$$function__2_analyze_bundle+0x244>
100956224:     	ldr	x9, [x9]
100956228:     	mov	x8, x21
10095622c:     	cbz	x9, 0x1009562a8 <_impl_backend$services$custom_provider_documentation_service$$$function__2_analyze_bundle+0x244>
100956230:     	mov	x0, x21
100956234:     	blr	x9
100956238:     	mov	x8, x21
10095623c:     	cmp	x0, #0x0
100956240:     	b.gt	0x1009562a8 <_impl_backend$services$custom_provider_documentation_service$$$function__2_analyze_bundle+0x244>
100956244:     	cbz	x0, 0x10095629c <_impl_backend$services$custom_provider_documentation_service$$$function__2_analyze_bundle+0x238>
100956248:     	mov	x9, #0x0                ; =0
10095624c:     	mov	x21, #0x0               ; =0
100956250:     	mov	x3, #0x0                ; =0
100956254:     	stp	xzr, xzr, [sp, #0x1c0]
100956258:     	mov	x4, #0x0                ; =0
10095625c:     	mov	x2, #0x0                ; =0
100956260:     	mov	x6, #0x0                ; =0
100956264:     	str	xzr, [sp, #0x1b8]
100956268:     	mov	x22, #0x0               ; =0
10095626c:     	mov	x5, #0x0                ; =0
100956270:     	mov	x28, #0x0               ; =0
100956274:     	mov	x15, #0x0               ; =0
100956278:     	mov	x17, #0x0               ; =0
10095627c:     	mov	x10, #0x0               ; =0
100956280:     	mov	x14, #0x0               ; =0
100956284:     	mov	x13, #0x0               ; =0
100956288:     	mov	x12, #0x0               ; =0
10095628c:     	mov	x11, #0x0               ; =0
100956290:     	mov	x16, #0x0               ; =0
100956294:     	mov	x20, #0x0               ; =0
100956298:     	b	0x100956498 <_impl_backend$services$custom_provider_documentation_service$$$function__2_analyze_bundle+0x434>
10095629c:     	adrp	x8, 0x1025d0000 <_Nuitka_Loader_Type+0x30>
1009562a0:     	add	x8, x8, #0xf78
1009562a4:     	ldr	x8, [x8, #0x48]
1009562a8:     	mov	x0, x8
1009562ac:     	bl	0x10256f3f4 <_BUILTIN_UNICODE1>
1009562b0:     	mov	x21, x0
1009562b4:     	cbz	x0, 0x100956430 <_impl_backend$services$custom_provider_documentation_service$$$function__2_analyze_bundle+0x3cc>
1009562b8:     	adrp	x24, 0x10260b000 <__MergedGlobals.147+0xe18>
1009562bc:     	ldr	x2, [x24, #0xd0]
1009562c0:     	mov	x0, x26
1009562c4:     	mov	x1, x21
1009562c8:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
1009562cc:     	mov	x20, x0
1009562d0:     	ldr	x8, [x21]
1009562d4:     	subs	x8, x8, #0x1
1009562d8:     	str	x8, [x21]
1009562dc:     	b.eq	0x100956438 <_impl_backend$services$custom_provider_documentation_service$$$function__2_analyze_bundle+0x3d4>
1009562e0:     	cbz	x20, 0x10095644c <_impl_backend$services$custom_provider_documentation_service$$$function__2_analyze_bundle+0x3e8>
1009562e4:     	mov	w8, #0x115              ; =277
1009562e8:     	str	w8, [x28, #0x28]
1009562ec:     	mov	x0, x26
1009562f0:     	mov	x1, x20
1009562f4:     	bl	0x102569fa0 <_CALL_FUNCTION_NO_ARGS>
1009562f8:     	ldr	x8, [x20]
1009562fc:     	subs	x8, x8, #0x1
100956300:     	str	x8, [x20]
100956304:     	str	x0, [sp, #0x148]
100956308:     	b.eq	0x1009564a4 <_impl_backend$services$custom_provider_documentation_service$$$function__2_analyze_bundle+0x440>
10095630c:     	cbz	x0, 0x1009564bc <_impl_backend$services$custom_provider_documentation_service$$$function__2_analyze_bundle+0x458>
100956310:     	adrp	x1, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100956314:     	ldr	x1, [x1, #0x98]
100956318:     	mov	x0, x23
10095631c:     	bl	0x102592cc4 <dyld_stub_binder+0x102592cc4>
100956320:     	cmn	w0, #0x1
100956324:     	b.eq	0x100956d6c <_impl_backend$services$custom_provider_documentation_service$$$function__2_analyze_bundle+0xd08>
100956328:     	mov	x19, x0
10095632c:     	adrp	x21, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100956330:     	ldr	x21, [x21, #0x380]
100956334:     	cmp	w0, #0x0
100956338:     	adrp	x20, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
10095633c:     	ldr	x20, [x20, #0x3a0]
100956340:     	csel	x9, x21, x20, eq
100956344:     	ldr	x8, [x9]
100956348:     	add	x8, x8, #0x1
10095634c:     	str	x9, [sp, #0x140]
100956350:     	str	x8, [x9]
100956354:     	adrp	x1, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100956358:     	ldr	x1, [x1, #0x98]
10095635c:     	mov	x0, x22
100956360:     	bl	0x102592cc4 <dyld_stub_binder+0x102592cc4>
100956364:     	cmn	w0, #0x1
100956368:     	b.eq	0x100956de8 <_impl_backend$services$custom_provider_documentation_service$$$function__2_analyze_bundle+0xd84>
10095636c:     	cmp	w0, #0x0
100956370:     	mov	x10, x19
100956374:     	csel	x19, x21, x20, eq
100956378:     	ldr	x8, [x19]
10095637c:     	add	x8, x8, #0x1
100956380:     	str	x8, [x19]
100956384:     	ldr	x9, [sp, #0x148]
100956388:     	str	w10, [sp, #0x138]
10095638c:     	cbz	w10, 0x100956e60 <_impl_backend$services$custom_provider_documentation_service$$$function__2_analyze_bundle+0xdfc>
100956390:     	cbz	w0, 0x100956f24 <_impl_backend$services$custom_provider_documentation_service$$$function__2_analyze_bundle+0xec0>
100956394:     	adrp	x8, 0x10260b000 <__MergedGlobals.147+0xe18>
100956398:     	ldr	x2, [x8, #0xd8]
10095639c:     	mov	w8, #0x119              ; =281
1009563a0:     	str	w8, [x28, #0x28]
1009563a4:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
1009563a8:     	ldr	x8, [x8, #0x1e8]
1009563ac:     	ldr	x1, [x8]
1009563b0:     	mov	x0, x26
1009563b4:     	bl	0x10256a528 <_CALL_FUNCTION_WITH_SINGLE_ARG>
1009563b8:     	stur	x0, [x29, #-0xb0]
1009563bc:     	sub	x1, x29, #0xb0
1009563c0:     	mov	x0, x26
1009563c4:     	bl	0x102413e7c <_RAISE_EXCEPTION_WITH_TYPE>
1009563c8:     	mov	w1, #0x119              ; =281
1009563cc:     	ldr	x9, [sp, #0x148]
1009563d0:     	mov	x21, #0x0               ; =0
1009563d4:     	mov	x3, #0x0                ; =0
1009563d8:     	stp	xzr, xzr, [sp, #0x1c0]
1009563dc:     	mov	x4, #0x0                ; =0
1009563e0:     	mov	x2, #0x0                ; =0
1009563e4:     	mov	x6, #0x0                ; =0
1009563e8:     	str	xzr, [sp, #0x1b8]
1009563ec:     	mov	x22, #0x0               ; =0
1009563f0:     	mov	x5, #0x0                ; =0
1009563f4:     	mov	x28, #0x0               ; =0
1009563f8:     	mov	x15, #0x0               ; =0
1009563fc:     	mov	x17, #0x0               ; =0
100956400:     	mov	x10, #0x0               ; =0
100956404:     	mov	x14, #0x0               ; =0
100956408:     	mov	x13, #0x0               ; =0
10095640c:     	mov	x12, #0x0               ; =0
100956410:     	mov	x11, #0x0               ; =0
100956414:     	mov	x16, #0x0               ; =0
100956418:     	mov	x20, #0x0               ; =0
10095641c:     	mov	x19, #0x0               ; =0
100956420:     	adrp	x0, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100956424:     	ldr	x0, [x0, #0x3a0]
100956428:     	mov	x27, x0
10095642c:     	b	0x100956530 <_impl_backend$services$custom_provider_documentation_service$$$function__2_analyze_bundle+0x4cc>
100956430:     	mov	x9, #0x0                ; =0
100956434:     	b	0x1009564c4 <_impl_backend$services$custom_provider_documentation_service$$$function__2_analyze_bundle+0x460>
100956438:     	ldr	x8, [x21, #0x8]
10095643c:     	ldr	x8, [x8, #0x30]
100956440:     	mov	x0, x21
100956444:     	blr	x8
100956448:     	cbnz	x20, 0x1009562e4 <_impl_backend$services$custom_provider_documentation_service$$$function__2_analyze_bundle+0x280>
10095644c:     	mov	x9, #0x0                ; =0
100956450:     	mov	x21, #0x0               ; =0
100956454:     	mov	x3, #0x0                ; =0
100956458:     	stp	xzr, xzr, [sp, #0x1c0]
10095645c:     	mov	x4, #0x0                ; =0
100956460:     	mov	x2, #0x0                ; =0
100956464:     	mov	x6, #0x0                ; =0
100956468:     	str	xzr, [sp, #0x1b8]
10095646c:     	mov	x22, #0x0               ; =0
100956470:     	mov	x5, #0x0                ; =0
100956474:     	mov	x28, #0x0               ; =0
100956478:     	mov	x15, #0x0               ; =0
10095647c:     	mov	x17, #0x0               ; =0
100956480:     	mov	x10, #0x0               ; =0
100956484:     	mov	x14, #0x0               ; =0
100956488:     	mov	x13, #0x0               ; =0
10095648c:     	mov	x12, #0x0               ; =0
100956490:     	mov	x11, #0x0               ; =0
100956494:     	mov	x16, #0x0               ; =0
100956498:     	mov	x19, #0x0               ; =0
10095649c:     	mov	x0, #0x0                ; =0
1009564a0:     	b	0x100956510 <_impl_backend$services$custom_provider_documentation_service$$$function__2_analyze_bundle+0x4ac>
1009564a4:     	ldr	x8, [x20, #0x8]
1009564a8:     	ldr	x8, [x8, #0x30]
1009564ac:     	mov	x0, x20
1009564b0:     	blr	x8
1009564b4:     	ldr	x0, [sp, #0x148]
1009564b8:     	cbnz	x0, 0x100956310 <_impl_backend$services$custom_provider_documentation_service$$$function__2_analyze_bundle+0x2ac>
1009564bc:     	mov	x9, #0x0                ; =0
1009564c0:     	mov	x21, #0x0               ; =0
1009564c4:     	mov	x3, #0x0                ; =0
1009564c8:     	stp	xzr, xzr, [sp, #0x1c0]
1009564cc:     	mov	x4, #0x0                ; =0
1009564d0:     	mov	x2, #0x0                ; =0
1009564d4:     	mov	x6, #0x0                ; =0
1009564d8:     	str	xzr, [sp, #0x1b8]
1009564dc:     	mov	x22, #0x0               ; =0
1009564e0:     	mov	x5, #0x0                ; =0
1009564e4:     	mov	x28, #0x0               ; =0
1009564e8:     	mov	x15, #0x0               ; =0
1009564ec:     	mov	x17, #0x0               ; =0
1009564f0:     	mov	x10, #0x0               ; =0
1009564f4:     	mov	x14, #0x0               ; =0
1009564f8:     	mov	x13, #0x0               ; =0
1009564fc:     	mov	x12, #0x0               ; =0
100956500:     	mov	x11, #0x0               ; =0
100956504:     	mov	x16, #0x0               ; =0
100956508:     	mov	x20, #0x0               ; =0
10095650c:     	mov	x19, #0x0               ; =0
100956510:     	mov	x27, #0x0               ; =0
100956514:     	ldr	q0, [x26, #0x60]
100956518:     	stur	q0, [x29, #-0xb0]
10095651c:     	ldr	x8, [x26, #0x70]
100956520:     	stur	x8, [x29, #-0xa0]
100956524:     	stp	xzr, xzr, [x26, #0x68]
100956528:     	str	xzr, [x26, #0x60]
10095652c:     	mov	w1, #0x115              ; =277
100956530:     	ldur	x23, [x29, #-0xa0]
100956534:     	stp	x14, x12, [sp, #0x180]
100956538:     	stp	x22, x28, [sp, #0x140]
10095653c:     	stp	x6, x15, [sp, #0x160]
100956540:     	stp	x3, x17, [sp, #0x170]
100956544:     	stp	x4, x2, [sp, #0x150]
100956548:     	str	x21, [sp, #0x138]
10095654c:     	cbz	x23, 0x1009565a8 <_impl_backend$services$custom_provider_documentation_service$$$function__2_analyze_bundle+0x544>
100956550:     	ldr	x8, [x23, #0x18]
100956554:     	ldr	x26, [sp, #0x190]
100956558:     	cmp	x8, x26
10095655c:     	b.eq	0x100956648 <_impl_backend$services$custom_provider_documentation_service$$$function__2_analyze_bundle+0x5e4>
100956560:     	stp	x5, x16, [sp, #0x128]
100956564:     	mov	x28, x13
100956568:     	mov	x24, x11
10095656c:     	mov	x21, x10
100956570:     	mov	x25, x20
100956574:     	mov	x20, x19
100956578:     	mov	x22, x27
10095657c:     	mov	x19, x0
100956580:     	mov	x27, x9
100956584:     	mov	x0, x26
100956588:     	bl	0x102443930 <_MAKE_TRACEBACK>
10095658c:     	str	x23, [x0, #0x10]
100956590:     	ldr	x8, [x23]
100956594:     	add	x8, x8, #0x1
100956598:     	str	x8, [x23]
10095659c:     	ldur	x8, [x29, #-0xa0]
1009565a0:     	cbnz	x8, 0x1009565dc <_impl_backend$services$custom_provider_documentation_service$$$function__2_analyze_bundle+0x578>
1009565a4:     	b	0x100956604 <_impl_backend$services$custom_provider_documentation_service$$$function__2_analyze_bundle+0x5a0>
1009565a8:     	stp	x5, x16, [sp, #0x128]
1009565ac:     	mov	x28, x13
1009565b0:     	mov	x24, x11
1009565b4:     	mov	x21, x10
1009565b8:     	mov	x25, x20
1009565bc:     	mov	x20, x19
1009565c0:     	mov	x22, x27
1009565c4:     	mov	x19, x0
1009565c8:     	mov	x27, x9
1009565cc:     	ldr	x0, [sp, #0x190]
1009565d0:     	bl	0x102443930 <_MAKE_TRACEBACK>
1009565d4:     	ldur	x8, [x29, #-0xa0]
1009565d8:     	cbz	x8, 0x100956604 <_impl_backend$services$custom_provider_documentation_service$$$function__2_analyze_bundle+0x5a0>
1009565dc:     	ldr	x9, [x8]
1009565e0:     	subs	x9, x9, #0x1
1009565e4:     	str	x9, [x8]
1009565e8:     	b.ne	0x100956604 <_impl_backend$services$custom_provider_documentation_service$$$function__2_analyze_bundle+0x5a0>
1009565ec:     	ldr	x9, [x8, #0x8]
1009565f0:     	ldr	x9, [x9, #0x30]
1009565f4:     	mov	x23, x0
1009565f8:     	mov	x0, x8
1009565fc:     	blr	x9
100956600:     	mov	x0, x23
100956604:     	stur	x0, [x29, #-0xa0]
100956608:     	mov	x9, x27
10095660c:     	mov	x0, x19
100956610:     	mov	x27, x22
100956614:     	mov	x19, x20
100956618:     	mov	x20, x25
10095661c:     	mov	x10, x21
100956620:     	mov	x11, x24
100956624:     	ldp	x12, x26, [sp, #0x188]
100956628:     	mov	x13, x28
10095662c:     	ldp	x22, x28, [sp, #0x140]
100956630:     	ldp	x17, x14, [sp, #0x178]
100956634:     	ldp	x6, x15, [sp, #0x160]
100956638:     	ldp	x16, x21, [sp, #0x130]
10095663c:     	ldp	x4, x2, [sp, #0x150]
100956640:     	ldr	x3, [sp, #0x170]
100956644:     	ldr	x5, [sp, #0x128]
100956648:     	stp	x3, x21, [sp, #0xf0]
10095664c:     	ldr	x8, [sp, #0x1c8]
100956650:     	stp	x4, x8, [sp, #0xe0]
100956654:     	stp	x6, x2, [sp, #0xd0]
100956658:     	ldr	x8, [sp, #0x1c0]
10095665c:     	str	x8, [sp, #0xc8]
100956660:     	ldr	x8, [sp, #0x1b8]
100956664:     	stp	x22, x8, [sp, #0xb8]
100956668:     	mov	x25, x5
10095666c:     	stp	x28, x5, [sp, #0xa8]
100956670:     	stp	x17, x15, [sp, #0x98]
100956674:     	stp	x10, xzr, [sp, #0x88]
100956678:     	mov	x24, x10
10095667c:     	stp	x13, x14, [sp, #0x78]
100956680:     	stp	x13, x20, [sp, #0x128]
100956684:     	stp	x11, x12, [sp, #0x68]
100956688:     	mov	x21, x11
10095668c:     	mov	x28, x16
100956690:     	stp	x20, x16, [sp, #0x58]
100956694:     	mov	x20, x19
100956698:     	stp	x0, x19, [sp, #0x48]
10095669c:     	mov	x19, x0
1009566a0:     	mov	x22, x27
1009566a4:     	stp	x9, x27, [sp, #0x38]
1009566a8:     	mov	x27, x9
1009566ac:     	ldr	x8, [sp, #0x1e8]
1009566b0:     	str	x8, [sp, #0x30]
1009566b4:     	ldr	x8, [sp, #0x1b0]
1009566b8:     	str	x8, [sp, #0x28]
1009566bc:     	ldr	x8, [sp, #0x1a0]
1009566c0:     	str	x8, [sp, #0x20]
1009566c4:     	ldr	x8, [sp, #0x198]
1009566c8:     	str	x8, [sp, #0x18]
1009566cc:     	ldr	x8, [sp, #0x1a8]
1009566d0:     	str	x8, [sp, #0x10]
1009566d4:     	adrp	x1, 0x10259a000 <dyld_stub_binder+0x10259a000>
1009566d8:     	add	x1, x1, #0x5f3
1009566dc:     	ldr	x8, [sp, #0x1d8]
1009566e0:     	str	x8, [sp, #0x8]
1009566e4:     	ldr	x8, [sp, #0x1d0]
1009566e8:     	str	x8, [sp]
1009566ec:     	mov	x0, x26
1009566f0:     	bl	0x102408294 <_Nuitka_Frame_AttachLocals>
1009566f4:     	adrp	x23, 0x10260b000 <__MergedGlobals.147+0xe18>
1009566f8:     	ldr	x0, [x23, #0x80]
1009566fc:     	cmp	x26, x0
100956700:     	b.ne	0x100956724 <_impl_backend$services$custom_provider_documentation_service$$$function__2_analyze_bundle+0x6c0>
100956704:     	ldr	x8, [x0]
100956708:     	subs	x8, x8, #0x1
10095670c:     	str	x8, [x0]
100956710:     	b.ne	0x100956720 <_impl_backend$services$custom_provider_documentation_service$$$function__2_analyze_bundle+0x6bc>
100956714:     	ldr	x8, [x0, #0x8]
100956718:     	ldr	x8, [x8, #0x30]
10095671c:     	blr	x8
100956720:     	str	xzr, [x23, #0x80]
100956724:     	ldr	x8, [sp, #0x1e0]
100956728:     	ldr	x8, [x8, #0x38]
10095672c:     	ldr	x9, [x8, #0x8]
100956730:     	ldp	x23, x9, [x9, #0x28]
100956734:     	str	x9, [x8, #0x8]
100956738:     	mov	w8, #-0x1               ; =-1
10095673c:     	str	w8, [x23, #0x40]
100956740:     	ldr	x0, [x23, #0x10]
100956744:     	cbz	x0, 0x10095675c <_impl_backend$services$custom_provider_documentation_service$$$function__2_analyze_bundle+0x6f8>
100956748:     	str	xzr, [x23, #0x10]
10095674c:     	ldr	x8, [x0]
100956750:     	subs	x8, x8, #0x1
100956754:     	str	x8, [x0]
100956758:     	b.eq	0x100956d4c <_impl_backend$services$custom_provider_documentation_service$$$function__2_analyze_bundle+0xce8>
10095675c:     	ldr	x8, [x23]
100956760:     	subs	x8, x8, #0x1
100956764:     	str	x8, [x23]
100956768:     	b.ne	0x10095677c <_impl_backend$services$custom_provider_documentation_service$$$function__2_analyze_bundle+0x718>
10095676c:     	ldr	x8, [x23, #0x8]
100956770:     	ldr	x8, [x8, #0x30]
100956774:     	mov	x0, x23
100956778:     	blr	x8
10095677c:     	str	xzr, [x23, #0x88]
100956780:     	ldur	q0, [x29, #-0xb0]
100956784:     	str	q0, [sp, #0x1f0]
100956788:     	ldur	x8, [x29, #-0xa0]
10095678c:     	str	x8, [sp, #0x200]
100956790:     	stp	xzr, xzr, [x29, #-0xb0]
100956794:     	stur	xzr, [x29, #-0xa0]
100956798:     	cbz	x27, 0x1009567bc <_impl_backend$services$custom_provider_documentation_service$$$function__2_analyze_bundle+0x758>
10095679c:     	ldr	x8, [x27]
1009567a0:     	subs	x8, x8, #0x1
1009567a4:     	str	x8, [x27]
1009567a8:     	b.ne	0x1009567bc <_impl_backend$services$custom_provider_documentation_service$$$function__2_analyze_bundle+0x758>
1009567ac:     	ldr	x8, [x27, #0x8]
1009567b0:     	ldr	x8, [x8, #0x30]
1009567b4:     	mov	x0, x27
1009567b8:     	blr	x8
1009567bc:     	cbz	x22, 0x1009567e0 <_impl_backend$services$custom_provider_documentation_service$$$function__2_analyze_bundle+0x77c>
1009567c0:     	ldr	x8, [x22]
1009567c4:     	subs	x8, x8, #0x1
1009567c8:     	str	x8, [x22]
1009567cc:     	b.ne	0x1009567e0 <_impl_backend$services$custom_provider_documentation_service$$$function__2_analyze_bundle+0x77c>
1009567d0:     	ldr	x8, [x22, #0x8]
1009567d4:     	ldr	x8, [x8, #0x30]
1009567d8:     	mov	x0, x22
1009567dc:     	blr	x8
1009567e0:     	mov	x0, x19
1009567e4:     	mov	x19, x24
1009567e8:     	cbz	x0, 0x100956808 <_impl_backend$services$custom_provider_documentation_service$$$function__2_analyze_bundle+0x7a4>
1009567ec:     	ldr	x8, [x0]
1009567f0:     	subs	x8, x8, #0x1
1009567f4:     	str	x8, [x0]
1009567f8:     	b.ne	0x100956808 <_impl_backend$services$custom_provider_documentation_service$$$function__2_analyze_bundle+0x7a4>
1009567fc:     	ldr	x8, [x0, #0x8]
100956800:     	ldr	x8, [x8, #0x30]
100956804:     	blr	x8
100956808:     	ldr	x23, [sp, #0x140]
10095680c:     	mov	x24, x25
100956810:     	cbz	x20, 0x100956834 <_impl_backend$services$custom_provider_documentation_service$$$function__2_analyze_bundle+0x7d0>
100956814:     	ldr	x8, [x20]
100956818:     	subs	x8, x8, #0x1
10095681c:     	str	x8, [x20]
100956820:     	b.ne	0x100956834 <_impl_backend$services$custom_provider_documentation_service$$$function__2_analyze_bundle+0x7d0>
100956824:     	ldr	x8, [x20, #0x8]
100956828:     	ldr	x8, [x8, #0x30]
10095682c:     	mov	x0, x20
100956830:     	blr	x8
100956834:     	ldp	x0, x25, [sp, #0x130]
100956838:     	cbz	x0, 0x100956858 <_impl_backend$services$custom_provider_documentation_service$$$function__2_analyze_bundle+0x7f4>
10095683c:     	ldr	x8, [x0]
100956840:     	subs	x8, x8, #0x1
100956844:     	str	x8, [x0]
100956848:     	b.ne	0x100956858 <_impl_backend$services$custom_provider_documentation_service$$$function__2_analyze_bundle+0x7f4>
10095684c:     	ldr	x8, [x0, #0x8]
100956850:     	ldr	x8, [x8, #0x30]
100956854:     	blr	x8
100956858:     	cbz	x28, 0x10095687c <_impl_backend$services$custom_provider_documentation_service$$$function__2_analyze_bundle+0x818>
10095685c:     	ldr	x8, [x28]
100956860:     	subs	x8, x8, #0x1
100956864:     	str	x8, [x28]
100956868:     	b.ne	0x10095687c <_impl_backend$services$custom_provider_documentation_service$$$function__2_analyze_bundle+0x818>
10095686c:     	ldr	x8, [x28, #0x8]
100956870:     	ldr	x8, [x8, #0x30]
100956874:     	mov	x0, x28
100956878:     	blr	x8
10095687c:     	cbz	x21, 0x1009568a0 <_impl_backend$services$custom_provider_documentation_service$$$function__2_analyze_bundle+0x83c>
100956880:     	ldr	x8, [x21]
100956884:     	subs	x8, x8, #0x1
100956888:     	str	x8, [x21]
10095688c:     	b.ne	0x1009568a0 <_impl_backend$services$custom_provider_documentation_service$$$function__2_analyze_bundle+0x83c>
100956890:     	ldr	x8, [x21, #0x8]
100956894:     	ldr	x8, [x8, #0x30]
100956898:     	mov	x0, x21
10095689c:     	blr	x8
1009568a0:     	ldr	x0, [sp, #0x188]
1009568a4:     	cbz	x0, 0x1009568c4 <_impl_backend$services$custom_provider_documentation_service$$$function__2_analyze_bundle+0x860>
1009568a8:     	ldr	x8, [x0]
1009568ac:     	subs	x8, x8, #0x1
1009568b0:     	str	x8, [x0]
1009568b4:     	b.ne	0x1009568c4 <_impl_backend$services$custom_provider_documentation_service$$$function__2_analyze_bundle+0x860>
1009568b8:     	ldr	x8, [x0, #0x8]
1009568bc:     	ldr	x8, [x8, #0x30]
1009568c0:     	blr	x8
1009568c4:     	ldr	x22, [sp, #0x1e0]
1009568c8:     	ldr	x0, [sp, #0x128]
1009568cc:     	ldr	x20, [sp, #0x148]
1009568d0:     	ldr	x21, [sp, #0x180]
1009568d4:     	cbz	x0, 0x1009568f4 <_impl_backend$services$custom_provider_documentation_service$$$function__2_analyze_bundle+0x890>
1009568d8:     	ldr	x8, [x0]
1009568dc:     	subs	x8, x8, #0x1
1009568e0:     	str	x8, [x0]
1009568e4:     	b.ne	0x1009568f4 <_impl_backend$services$custom_provider_documentation_service$$$function__2_analyze_bundle+0x890>
1009568e8:     	ldr	x8, [x0, #0x8]
1009568ec:     	ldr	x8, [x8, #0x30]
1009568f0:     	blr	x8
1009568f4:     	cbz	x21, 0x100956918 <_impl_backend$services$custom_provider_documentation_service$$$function__2_analyze_bundle+0x8b4>
1009568f8:     	ldr	x8, [x21]
1009568fc:     	subs	x8, x8, #0x1
100956900:     	str	x8, [x21]
100956904:     	b.ne	0x100956918 <_impl_backend$services$custom_provider_documentation_service$$$function__2_analyze_bundle+0x8b4>
100956908:     	ldr	x8, [x21, #0x8]
10095690c:     	ldr	x8, [x8, #0x30]
100956910:     	mov	x0, x21
100956914:     	blr	x8
100956918:     	cbz	x19, 0x10095693c <_impl_backend$services$custom_provider_documentation_service$$$function__2_analyze_bundle+0x8d8>
10095691c:     	ldr	x8, [x19]
100956920:     	subs	x8, x8, #0x1
100956924:     	str	x8, [x19]
100956928:     	b.ne	0x10095693c <_impl_backend$services$custom_provider_documentation_service$$$function__2_analyze_bundle+0x8d8>
10095692c:     	ldr	x8, [x19, #0x8]
100956930:     	ldr	x8, [x8, #0x30]
100956934:     	mov	x0, x19
100956938:     	blr	x8
10095693c:     	ldp	x21, x19, [sp, #0x160]
100956940:     	ldr	x0, [sp, #0x178]
100956944:     	cbz	x0, 0x100956964 <_impl_backend$services$custom_provider_documentation_service$$$function__2_analyze_bundle+0x900>
100956948:     	ldr	x8, [x0]
10095694c:     	subs	x8, x8, #0x1
100956950:     	str	x8, [x0]
100956954:     	b.ne	0x100956964 <_impl_backend$services$custom_provider_documentation_service$$$function__2_analyze_bundle+0x900>
100956958:     	ldr	x8, [x0, #0x8]
10095695c:     	ldr	x8, [x8, #0x30]
100956960:     	blr	x8
100956964:     	cbz	x19, 0x100956988 <_impl_backend$services$custom_provider_documentation_service$$$function__2_analyze_bundle+0x924>
100956968:     	ldr	x8, [x19]
10095696c:     	subs	x8, x8, #0x1
100956970:     	str	x8, [x19]
100956974:     	b.ne	0x100956988 <_impl_backend$services$custom_provider_documentation_service$$$function__2_analyze_bundle+0x924>
100956978:     	ldr	x8, [x19, #0x8]
10095697c:     	ldr	x8, [x8, #0x30]
100956980:     	mov	x0, x19
100956984:     	blr	x8
100956988:     	cbz	x20, 0x1009569ac <_impl_backend$services$custom_provider_documentation_service$$$function__2_analyze_bundle+0x948>
10095698c:     	ldr	x8, [x20]
100956990:     	subs	x8, x8, #0x1
100956994:     	str	x8, [x20]
100956998:     	b.ne	0x1009569ac <_impl_backend$services$custom_provider_documentation_service$$$function__2_analyze_bundle+0x948>
10095699c:     	ldr	x8, [x20, #0x8]
1009569a0:     	ldr	x8, [x8, #0x30]
1009569a4:     	mov	x0, x20
1009569a8:     	blr	x8
1009569ac:     	cbz	x24, 0x1009569d0 <_impl_backend$services$custom_provider_documentation_service$$$function__2_analyze_bundle+0x96c>
1009569b0:     	ldr	x8, [x24]
1009569b4:     	subs	x8, x8, #0x1
1009569b8:     	str	x8, [x24]
1009569bc:     	b.ne	0x1009569d0 <_impl_backend$services$custom_provider_documentation_service$$$function__2_analyze_bundle+0x96c>
1009569c0:     	ldr	x8, [x24, #0x8]
1009569c4:     	ldr	x8, [x8, #0x30]
1009569c8:     	mov	x0, x24
1009569cc:     	blr	x8
1009569d0:     	cbz	x23, 0x1009569f4 <_impl_backend$services$custom_provider_documentation_service$$$function__2_analyze_bundle+0x990>
1009569d4:     	ldr	x8, [x23]
1009569d8:     	subs	x8, x8, #0x1
1009569dc:     	str	x8, [x23]
1009569e0:     	b.ne	0x1009569f4 <_impl_backend$services$custom_provider_documentation_service$$$function__2_analyze_bundle+0x990>
1009569e4:     	ldr	x8, [x23, #0x8]
1009569e8:     	ldr	x8, [x8, #0x30]
1009569ec:     	mov	x0, x23
1009569f0:     	blr	x8
1009569f4:     	ldr	x24, [sp, #0x1a8]
1009569f8:     	ldr	x0, [sp, #0x1b8]
1009569fc:     	cbz	x0, 0x100956a1c <_impl_backend$services$custom_provider_documentation_service$$$function__2_analyze_bundle+0x9b8>
100956a00:     	ldr	x8, [x0]
100956a04:     	subs	x8, x8, #0x1
100956a08:     	str	x8, [x0]
100956a0c:     	b.ne	0x100956a1c <_impl_backend$services$custom_provider_documentation_service$$$function__2_analyze_bundle+0x9b8>
100956a10:     	ldr	x8, [x0, #0x8]
100956a14:     	ldr	x8, [x8, #0x30]
100956a18:     	blr	x8
100956a1c:     	ldr	x0, [sp, #0x1c0]
100956a20:     	cbz	x0, 0x100956a40 <_impl_backend$services$custom_provider_documentation_service$$$function__2_analyze_bundle+0x9dc>
100956a24:     	ldr	x8, [x0]
100956a28:     	subs	x8, x8, #0x1
100956a2c:     	str	x8, [x0]
100956a30:     	b.ne	0x100956a40 <_impl_backend$services$custom_provider_documentation_service$$$function__2_analyze_bundle+0x9dc>
100956a34:     	ldr	x8, [x0, #0x8]
100956a38:     	ldr	x8, [x8, #0x30]
100956a3c:     	blr	x8
100956a40:     	cbz	x21, 0x100956a64 <_impl_backend$services$custom_provider_documentation_service$$$function__2_analyze_bundle+0xa00>
100956a44:     	ldr	x8, [x21]
100956a48:     	subs	x8, x8, #0x1
100956a4c:     	str	x8, [x21]
100956a50:     	b.ne	0x100956a64 <_impl_backend$services$custom_provider_documentation_service$$$function__2_analyze_bundle+0xa00>
100956a54:     	ldr	x8, [x21, #0x8]
100956a58:     	ldr	x8, [x8, #0x30]
100956a5c:     	mov	x0, x21
100956a60:     	blr	x8
100956a64:     	ldr	x0, [sp, #0x158]
100956a68:     	cbz	x0, 0x100956a88 <_impl_backend$services$custom_provider_documentation_service$$$function__2_analyze_bundle+0xa24>
100956a6c:     	ldr	x8, [x0]
100956a70:     	subs	x8, x8, #0x1
100956a74:     	str	x8, [x0]
100956a78:     	b.ne	0x100956a88 <_impl_backend$services$custom_provider_documentation_service$$$function__2_analyze_bundle+0xa24>
100956a7c:     	ldr	x8, [x0, #0x8]
100956a80:     	ldr	x8, [x8, #0x30]
100956a84:     	blr	x8
100956a88:     	ldr	x19, [sp, #0x170]
100956a8c:     	ldr	x0, [sp, #0x150]
100956a90:     	cbz	x0, 0x100956ab0 <_impl_backend$services$custom_provider_documentation_service$$$function__2_analyze_bundle+0xa4c>
100956a94:     	ldr	x8, [x0]
100956a98:     	subs	x8, x8, #0x1
100956a9c:     	str	x8, [x0]
100956aa0:     	b.ne	0x100956ab0 <_impl_backend$services$custom_provider_documentation_service$$$function__2_analyze_bundle+0xa4c>
100956aa4:     	ldr	x8, [x0, #0x8]
100956aa8:     	ldr	x8, [x8, #0x30]
100956aac:     	blr	x8
100956ab0:     	ldr	x0, [sp, #0x1c8]
100956ab4:     	cbz	x0, 0x100956ad4 <_impl_backend$services$custom_provider_documentation_service$$$function__2_analyze_bundle+0xa70>
100956ab8:     	ldr	x8, [x0]
100956abc:     	subs	x8, x8, #0x1
100956ac0:     	str	x8, [x0]
100956ac4:     	b.ne	0x100956ad4 <_impl_backend$services$custom_provider_documentation_service$$$function__2_analyze_bundle+0xa70>
100956ac8:     	ldr	x8, [x0, #0x8]
100956acc:     	ldr	x8, [x8, #0x30]
100956ad0:     	blr	x8
100956ad4:     	ldr	x20, [sp, #0x1d0]
100956ad8:     	cbz	x19, 0x100956afc <_impl_backend$services$custom_provider_documentation_service$$$function__2_analyze_bundle+0xa98>
100956adc:     	ldr	x8, [x19]
100956ae0:     	subs	x8, x8, #0x1
100956ae4:     	str	x8, [x19]
100956ae8:     	b.ne	0x100956afc <_impl_backend$services$custom_provider_documentation_service$$$function__2_analyze_bundle+0xa98>
100956aec:     	ldr	x8, [x19, #0x8]
100956af0:     	ldr	x8, [x8, #0x30]
100956af4:     	mov	x0, x19
100956af8:     	blr	x8
100956afc:     	ldp	x23, x21, [sp, #0x198]
100956b00:     	cbz	x25, 0x100956b24 <_impl_backend$services$custom_provider_documentation_service$$$function__2_analyze_bundle+0xac0>
100956b04:     	ldr	x8, [x25]
100956b08:     	subs	x8, x8, #0x1
100956b0c:     	str	x8, [x25]
100956b10:     	b.ne	0x100956b24 <_impl_backend$services$custom_provider_documentation_service$$$function__2_analyze_bundle+0xac0>
100956b14:     	ldr	x8, [x25, #0x8]
100956b18:     	ldr	x8, [x8, #0x30]
100956b1c:     	mov	x0, x25
100956b20:     	blr	x8
100956b24:     	ldr	q0, [sp, #0x1f0]
100956b28:     	stur	q0, [x29, #-0xb0]
100956b2c:     	ldr	x8, [sp, #0x200]
100956b30:     	stur	x8, [x29, #-0xa0]
100956b34:     	ldr	x8, [x20]
100956b38:     	subs	x8, x8, #0x1
100956b3c:     	str	x8, [x20]
100956b40:     	b.eq	0x100956c70 <_impl_backend$services$custom_provider_documentation_service$$$function__2_analyze_bundle+0xc0c>
100956b44:     	ldr	x0, [sp, #0x1d8]
100956b48:     	ldr	x8, [x0]
100956b4c:     	subs	x8, x8, #0x1
100956b50:     	str	x8, [x0]
100956b54:     	ldr	x20, [sp, #0x1b0]
100956b58:     	b.eq	0x100956c98 <_impl_backend$services$custom_provider_documentation_service$$$function__2_analyze_bundle+0xc34>
100956b5c:     	ldr	x8, [x24]
100956b60:     	subs	x8, x8, #0x1
100956b64:     	str	x8, [x24]
100956b68:     	b.eq	0x100956cb4 <_impl_backend$services$custom_provider_documentation_service$$$function__2_analyze_bundle+0xc50>
100956b6c:     	ldr	x8, [x23]
100956b70:     	subs	x8, x8, #0x1
100956b74:     	str	x8, [x23]
100956b78:     	b.eq	0x100956cd4 <_impl_backend$services$custom_provider_documentation_service$$$function__2_analyze_bundle+0xc70>
100956b7c:     	ldr	x8, [x21]
100956b80:     	subs	x8, x8, #0x1
100956b84:     	str	x8, [x21]
100956b88:     	ldr	x19, [sp, #0x1e8]
100956b8c:     	b.eq	0x100956cf8 <_impl_backend$services$custom_provider_documentation_service$$$function__2_analyze_bundle+0xc94>
100956b90:     	ldr	x8, [x20]
100956b94:     	subs	x8, x8, #0x1
100956b98:     	str	x8, [x20]
100956b9c:     	b.eq	0x100956d18 <_impl_backend$services$custom_provider_documentation_service$$$function__2_analyze_bundle+0xcb4>
100956ba0:     	ldr	x8, [x19]
100956ba4:     	subs	x8, x8, #0x1
100956ba8:     	str	x8, [x19]
100956bac:     	b.eq	0x100956d38 <_impl_backend$services$custom_provider_documentation_service$$$function__2_analyze_bundle+0xcd4>
100956bb0:     	ldur	x8, [x29, #-0xa0]
100956bb4:     	ldp	x0, x20, [x22, #0x60]
100956bb8:     	ldr	x19, [x22, #0x70]
100956bbc:     	ldur	q0, [x29, #-0xb0]
100956bc0:     	str	q0, [x22, #0x60]
100956bc4:     	str	x8, [x22, #0x70]
100956bc8:     	cbz	x0, 0x100956be8 <_impl_backend$services$custom_provider_documentation_service$$$function__2_analyze_bundle+0xb84>
100956bcc:     	ldr	x8, [x0]
100956bd0:     	subs	x8, x8, #0x1
100956bd4:     	str	x8, [x0]
100956bd8:     	b.ne	0x100956be8 <_impl_backend$services$custom_provider_documentation_service$$$function__2_analyze_bundle+0xb84>
100956bdc:     	ldr	x8, [x0, #0x8]
100956be0:     	ldr	x8, [x8, #0x30]
100956be4:     	blr	x8
100956be8:     	cbz	x20, 0x100956c0c <_impl_backend$services$custom_provider_documentation_service$$$function__2_analyze_bundle+0xba8>
100956bec:     	ldr	x8, [x20]
100956bf0:     	subs	x8, x8, #0x1
100956bf4:     	str	x8, [x20]
100956bf8:     	b.ne	0x100956c0c <_impl_backend$services$custom_provider_documentation_service$$$function__2_analyze_bundle+0xba8>
100956bfc:     	ldr	x8, [x20, #0x8]
100956c00:     	ldr	x8, [x8, #0x30]
100956c04:     	mov	x0, x20
100956c08:     	blr	x8
100956c0c:     	mov	x23, #0x0               ; =0
100956c10:     	cbz	x19, 0x100956c34 <_impl_backend$services$custom_provider_documentation_service$$$function__2_analyze_bundle+0xbd0>
100956c14:     	ldr	x8, [x19]
100956c18:     	subs	x8, x8, #0x1
100956c1c:     	str	x8, [x19]
100956c20:     	b.ne	0x100956c34 <_impl_backend$services$custom_provider_documentation_service$$$function__2_analyze_bundle+0xbd0>
100956c24:     	ldr	x8, [x19, #0x8]
100956c28:     	ldr	x8, [x8, #0x30]
100956c2c:     	mov	x0, x19
100956c30:     	blr	x8
100956c34:     	ldur	x8, [x29, #-0x60]
100956c38:     	adrp	x9, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100956c3c:     	ldr	x9, [x9, #0x10]
100956c40:     	ldr	x9, [x9]
100956c44:     	cmp	x9, x8
100956c48:     	b.ne	0x100958184 <_impl_backend$services$custom_provider_documentation_service$$$function__2_analyze_bundle+0x2120>
100956c4c:     	mov	x0, x23
100956c50:     	add	sp, sp, #0x2d0
100956c54:     	ldp	x29, x30, [sp, #0x50]
100956c58:     	ldp	x20, x19, [sp, #0x40]
100956c5c:     	ldp	x22, x21, [sp, #0x30]
100956c60:     	ldp	x24, x23, [sp, #0x20]
100956c64:     	ldp	x26, x25, [sp, #0x10]
100956c68:     	ldp	x28, x27, [sp], #0x60
100956c6c:     	ret
100956c70:     	ldr	x8, [x20, #0x8]
100956c74:     	ldr	x8, [x8, #0x30]
100956c78:     	mov	x0, x20
100956c7c:     	blr	x8
100956c80:     	ldr	x0, [sp, #0x1d8]
100956c84:     	ldr	x8, [x0]
100956c88:     	subs	x8, x8, #0x1
100956c8c:     	str	x8, [x0]
100956c90:     	ldr	x20, [sp, #0x1b0]
100956c94:     	b.ne	0x100956b5c <_impl_backend$services$custom_provider_documentation_service$$$function__2_analyze_bundle+0xaf8>
100956c98:     	ldr	x8, [x0, #0x8]
100956c9c:     	ldr	x8, [x8, #0x30]
100956ca0:     	blr	x8
100956ca4:     	ldr	x8, [x24]
100956ca8:     	subs	x8, x8, #0x1
100956cac:     	str	x8, [x24]
100956cb0:     	b.ne	0x100956b6c <_impl_backend$services$custom_provider_documentation_service$$$function__2_analyze_bundle+0xb08>
100956cb4:     	ldr	x8, [x24, #0x8]
100956cb8:     	ldr	x8, [x8, #0x30]
100956cbc:     	mov	x0, x24
100956cc0:     	blr	x8
100956cc4:     	ldr	x8, [x23]
100956cc8:     	subs	x8, x8, #0x1
100956ccc:     	str	x8, [x23]
100956cd0:     	b.ne	0x100956b7c <_impl_backend$services$custom_provider_documentation_service$$$function__2_analyze_bundle+0xb18>
100956cd4:     	ldr	x8, [x23, #0x8]
100956cd8:     	ldr	x8, [x8, #0x30]
100956cdc:     	mov	x0, x23
100956ce0:     	blr	x8
100956ce4:     	ldr	x8, [x21]
100956ce8:     	subs	x8, x8, #0x1
100956cec:     	str	x8, [x21]
100956cf0:     	ldr	x19, [sp, #0x1e8]
100956cf4:     	b.ne	0x100956b90 <_impl_backend$services$custom_provider_documentation_service$$$function__2_analyze_bundle+0xb2c>
100956cf8:     	ldr	x8, [x21, #0x8]
100956cfc:     	ldr	x8, [x8, #0x30]
100956d00:     	mov	x0, x21
100956d04:     	blr	x8
100956d08:     	ldr	x8, [x20]
100956d0c:     	subs	x8, x8, #0x1
100956d10:     	str	x8, [x20]
100956d14:     	b.ne	0x100956ba0 <_impl_backend$services$custom_provider_documentation_service$$$function__2_analyze_bundle+0xb3c>
100956d18:     	ldr	x8, [x20, #0x8]
100956d1c:     	ldr	x8, [x8, #0x30]
100956d20:     	mov	x0, x20
100956d24:     	blr	x8
100956d28:     	ldr	x8, [x19]
100956d2c:     	subs	x8, x8, #0x1
100956d30:     	str	x8, [x19]
100956d34:     	b.ne	0x100956bb0 <_impl_backend$services$custom_provider_documentation_service$$$function__2_analyze_bundle+0xb4c>
100956d38:     	ldr	x8, [x19, #0x8]
100956d3c:     	ldr	x8, [x8, #0x30]
100956d40:     	mov	x0, x19
100956d44:     	blr	x8
100956d48:     	b	0x100956bb0 <_impl_backend$services$custom_provider_documentation_service$$$function__2_analyze_bundle+0xb4c>
100956d4c:     	ldr	x8, [x0, #0x8]
100956d50:     	ldr	x8, [x8, #0x30]
100956d54:     	blr	x8
100956d58:     	ldr	x8, [x23]
100956d5c:     	subs	x8, x8, #0x1
100956d60:     	str	x8, [x23]
100956d64:     	b.ne	0x10095677c <_impl_backend$services$custom_provider_documentation_service$$$function__2_analyze_bundle+0x718>
100956d68:     	b	0x10095676c <_impl_backend$services$custom_provider_documentation_service$$$function__2_analyze_bundle+0x708>
100956d6c:     	mov	x21, #0x0               ; =0
100956d70:     	mov	x3, #0x0                ; =0
100956d74:     	stp	xzr, xzr, [sp, #0x1c0]
100956d78:     	mov	x4, #0x0                ; =0
100956d7c:     	mov	x2, #0x0                ; =0
100956d80:     	mov	x6, #0x0                ; =0
100956d84:     	str	xzr, [sp, #0x1b8]
100956d88:     	mov	x22, #0x0               ; =0
100956d8c:     	mov	x5, #0x0                ; =0
100956d90:     	mov	x28, #0x0               ; =0
100956d94:     	mov	x15, #0x0               ; =0
100956d98:     	mov	x17, #0x0               ; =0
100956d9c:     	mov	x10, #0x0               ; =0
100956da0:     	mov	x14, #0x0               ; =0
100956da4:     	mov	x13, #0x0               ; =0
100956da8:     	mov	x12, #0x0               ; =0
100956dac:     	mov	x11, #0x0               ; =0
100956db0:     	mov	x16, #0x0               ; =0
100956db4:     	mov	x20, #0x0               ; =0
100956db8:     	mov	x19, #0x0               ; =0
100956dbc:     	mov	x0, #0x0                ; =0
100956dc0:     	mov	x27, #0x0               ; =0
100956dc4:     	ldr	q0, [x26, #0x60]
100956dc8:     	stur	q0, [x29, #-0xb0]
100956dcc:     	ldr	x8, [x26, #0x70]
100956dd0:     	stur	x8, [x29, #-0xa0]
100956dd4:     	stp	xzr, xzr, [x26, #0x68]
100956dd8:     	str	xzr, [x26, #0x60]
100956ddc:     	mov	w1, #0x116              ; =278
100956de0:     	ldr	x9, [sp, #0x148]
100956de4:     	b	0x100956530 <_impl_backend$services$custom_provider_documentation_service$$$function__2_analyze_bundle+0x4cc>
100956de8:     	mov	x21, #0x0               ; =0
100956dec:     	mov	x3, #0x0                ; =0
100956df0:     	stp	xzr, xzr, [sp, #0x1c0]
100956df4:     	mov	x4, #0x0                ; =0
100956df8:     	mov	x2, #0x0                ; =0
100956dfc:     	mov	x6, #0x0                ; =0
100956e00:     	str	xzr, [sp, #0x1b8]
100956e04:     	mov	x22, #0x0               ; =0
100956e08:     	mov	x5, #0x0                ; =0
100956e0c:     	mov	x28, #0x0               ; =0
100956e10:     	mov	x15, #0x0               ; =0
100956e14:     	mov	x17, #0x0               ; =0
100956e18:     	mov	x10, #0x0               ; =0
100956e1c:     	mov	x14, #0x0               ; =0
100956e20:     	mov	x13, #0x0               ; =0
100956e24:     	mov	x12, #0x0               ; =0
100956e28:     	mov	x11, #0x0               ; =0
100956e2c:     	mov	x16, #0x0               ; =0
100956e30:     	mov	x20, #0x0               ; =0
100956e34:     	mov	x19, #0x0               ; =0
100956e38:     	mov	x0, #0x0                ; =0
100956e3c:     	ldr	q0, [x26, #0x60]
100956e40:     	stur	q0, [x29, #-0xb0]
100956e44:     	ldr	x8, [x26, #0x70]
100956e48:     	stur	x8, [x29, #-0xa0]
100956e4c:     	stp	xzr, xzr, [x26, #0x68]
100956e50:     	str	xzr, [x26, #0x60]
100956e54:     	mov	w1, #0x117              ; =279
100956e58:     	ldp	x27, x9, [sp, #0x140]
100956e5c:     	b	0x100956530 <_impl_backend$services$custom_provider_documentation_service$$$function__2_analyze_bundle+0x4cc>
100956e60:     	cbz	w0, 0x100956f24 <_impl_backend$services$custom_provider_documentation_service$$$function__2_analyze_bundle+0xec0>
100956e64:     	mov	x24, x0
100956e68:     	adrp	x1, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100956e6c:     	ldr	x1, [x1, #0x98]
100956e70:     	mov	x0, x25
100956e74:     	bl	0x102592cc4 <dyld_stub_binder+0x102592cc4>
100956e78:     	cmn	w0, #0x1
100956e7c:     	b.eq	0x100957040 <_impl_backend$services$custom_provider_documentation_service$$$function__2_analyze_bundle+0xfdc>
100956e80:     	cmp	w0, #0x0
100956e84:     	csel	x0, x21, x20, eq
100956e88:     	bl	0x100954fac <_CHECK_IF_TRUE>
100956e8c:     	cbz	w0, 0x1009571d8 <_impl_backend$services$custom_provider_documentation_service$$$function__2_analyze_bundle+0x1174>
100956e90:     	cmn	w0, #0x1
100956e94:     	ldr	x9, [sp, #0x148]
100956e98:     	mov	x0, x24
100956e9c:     	adrp	x24, 0x10260b000 <__MergedGlobals.147+0xe18>
100956ea0:     	b.ne	0x100956f24 <_impl_backend$services$custom_provider_documentation_service$$$function__2_analyze_bundle+0xec0>
100956ea4:     	mov	x21, #0x0               ; =0
100956ea8:     	mov	x3, #0x0                ; =0
100956eac:     	stp	xzr, xzr, [sp, #0x1c0]
100956eb0:     	mov	x4, #0x0                ; =0
100956eb4:     	mov	x2, #0x0                ; =0
100956eb8:     	mov	x6, #0x0                ; =0
100956ebc:     	str	xzr, [sp, #0x1b8]
100956ec0:     	mov	x22, #0x0               ; =0
100956ec4:     	mov	x5, #0x0                ; =0
100956ec8:     	mov	x28, #0x0               ; =0
100956ecc:     	mov	x15, #0x0               ; =0
100956ed0:     	mov	x17, #0x0               ; =0
100956ed4:     	mov	x10, #0x0               ; =0
100956ed8:     	mov	x14, #0x0               ; =0
100956edc:     	mov	x13, #0x0               ; =0
100956ee0:     	mov	x12, #0x0               ; =0
100956ee4:     	mov	x11, #0x0               ; =0
100956ee8:     	mov	x16, #0x0               ; =0
100956eec:     	mov	x20, #0x0               ; =0
100956ef0:     	mov	x19, #0x0               ; =0
100956ef4:     	ldr	q0, [x26, #0x60]
100956ef8:     	stur	q0, [x29, #-0xb0]
100956efc:     	ldr	x8, [x26, #0x70]
100956f00:     	stur	x8, [x29, #-0xa0]
100956f04:     	stp	xzr, xzr, [x26, #0x68]
100956f08:     	str	xzr, [x26, #0x60]
100956f0c:     	adrp	x27, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100956f10:     	ldr	x27, [x27, #0x380]
100956f14:     	adrp	x0, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100956f18:     	ldr	x0, [x0, #0x3a0]
100956f1c:     	mov	w1, #0x11a              ; =282
100956f20:     	b	0x100956530 <_impl_backend$services$custom_provider_documentation_service$$$function__2_analyze_bundle+0x4cc>
100956f24:     	str	w0, [sp, #0x11c]
100956f28:     	str	x19, [sp, #0x120]
100956f2c:     	mov	x0, x9
100956f30:     	bl	0x100954fac <_CHECK_IF_TRUE>
100956f34:     	cbnz	w0, 0x100956f44 <_impl_backend$services$custom_provider_documentation_service$$$function__2_analyze_bundle+0xee0>
100956f38:     	ldr	x0, [sp, #0x140]
100956f3c:     	bl	0x100954fac <_CHECK_IF_TRUE>
100956f40:     	cbz	w0, 0x100957274 <_impl_backend$services$custom_provider_documentation_service$$$function__2_analyze_bundle+0x1210>
100956f44:     	cmn	w0, #0x1
100956f48:     	b.ne	0x100956fbc <_impl_backend$services$custom_provider_documentation_service$$$function__2_analyze_bundle+0xf58>
100956f4c:     	mov	x21, #0x0               ; =0
100956f50:     	mov	x3, #0x0                ; =0
100956f54:     	stp	xzr, xzr, [sp, #0x1c0]
100956f58:     	mov	x4, #0x0                ; =0
100956f5c:     	mov	x2, #0x0                ; =0
100956f60:     	mov	x6, #0x0                ; =0
100956f64:     	str	xzr, [sp, #0x1b8]
100956f68:     	mov	x22, #0x0               ; =0
100956f6c:     	mov	x5, #0x0                ; =0
100956f70:     	mov	x28, #0x0               ; =0
100956f74:     	mov	x15, #0x0               ; =0
100956f78:     	mov	x17, #0x0               ; =0
100956f7c:     	mov	x10, #0x0               ; =0
100956f80:     	mov	x14, #0x0               ; =0
100956f84:     	mov	x13, #0x0               ; =0
100956f88:     	mov	x12, #0x0               ; =0
100956f8c:     	mov	x11, #0x0               ; =0
100956f90:     	mov	x16, #0x0               ; =0
100956f94:     	mov	x20, #0x0               ; =0
100956f98:     	mov	x19, #0x0               ; =0
100956f9c:     	ldr	q0, [x26, #0x60]
100956fa0:     	stur	q0, [x29, #-0xb0]
100956fa4:     	ldr	x8, [x26, #0x70]
100956fa8:     	stur	x8, [x29, #-0xa0]
100956fac:     	stp	xzr, xzr, [x26, #0x68]
100956fb0:     	str	xzr, [x26, #0x60]
100956fb4:     	mov	w1, #0x11c              ; =284
100956fb8:     	b	0x1009572fc <_impl_backend$services$custom_provider_documentation_service$$$function__2_analyze_bundle+0x1298>
100956fbc:     	ldr	x0, [sp, #0x140]
100956fc0:     	bl	0x100954fac <_CHECK_IF_TRUE>
100956fc4:     	cbz	w0, 0x1009570c0 <_impl_backend$services$custom_provider_documentation_service$$$function__2_analyze_bundle+0x105c>
100956fc8:     	cmn	w0, #0x1
100956fcc:     	b.ne	0x100957144 <_impl_backend$services$custom_provider_documentation_service$$$function__2_analyze_bundle+0x10e0>
100956fd0:     	mov	x21, #0x0               ; =0
100956fd4:     	mov	x3, #0x0                ; =0
100956fd8:     	stp	xzr, xzr, [sp, #0x1c0]
100956fdc:     	mov	x4, #0x0                ; =0
100956fe0:     	mov	x2, #0x0                ; =0
100956fe4:     	mov	x6, #0x0                ; =0
100956fe8:     	str	xzr, [sp, #0x1b8]
100956fec:     	mov	x22, #0x0               ; =0
100956ff0:     	mov	x5, #0x0                ; =0
100956ff4:     	mov	x28, #0x0               ; =0
100956ff8:     	mov	x15, #0x0               ; =0
100956ffc:     	mov	x17, #0x0               ; =0
100957000:     	mov	x10, #0x0               ; =0
100957004:     	mov	x14, #0x0               ; =0
100957008:     	mov	x13, #0x0               ; =0
10095700c:     	mov	x12, #0x0               ; =0
100957010:     	mov	x11, #0x0               ; =0
100957014:     	mov	x16, #0x0               ; =0
100957018:     	mov	x20, #0x0               ; =0
10095701c:     	mov	x19, #0x0               ; =0
100957020:     	ldr	q0, [x26, #0x60]
100957024:     	stur	q0, [x29, #-0xb0]
100957028:     	ldr	x8, [x26, #0x70]
10095702c:     	stur	x8, [x29, #-0xa0]
100957030:     	stp	xzr, xzr, [x26, #0x68]
100957034:     	str	xzr, [x26, #0x60]
100957038:     	mov	w1, #0x120              ; =288
10095703c:     	b	0x1009572fc <_impl_backend$services$custom_provider_documentation_service$$$function__2_analyze_bundle+0x1298>
100957040:     	mov	x21, #0x0               ; =0
100957044:     	mov	x3, #0x0                ; =0
100957048:     	stp	xzr, xzr, [sp, #0x1c0]
10095704c:     	mov	x4, #0x0                ; =0
100957050:     	mov	x2, #0x0                ; =0
100957054:     	mov	x6, #0x0                ; =0
100957058:     	str	xzr, [sp, #0x1b8]
10095705c:     	mov	x22, #0x0               ; =0
100957060:     	mov	x5, #0x0                ; =0
100957064:     	mov	x28, #0x0               ; =0
100957068:     	mov	x15, #0x0               ; =0
10095706c:     	mov	x17, #0x0               ; =0
100957070:     	mov	x10, #0x0               ; =0
100957074:     	mov	x14, #0x0               ; =0
100957078:     	mov	x13, #0x0               ; =0
10095707c:     	mov	x12, #0x0               ; =0
100957080:     	mov	x11, #0x0               ; =0
100957084:     	mov	x16, #0x0               ; =0
100957088:     	mov	x20, #0x0               ; =0
10095708c:     	mov	x19, #0x0               ; =0
100957090:     	ldr	q0, [x26, #0x60]
100957094:     	stur	q0, [x29, #-0xb0]
100957098:     	ldr	x8, [x26, #0x70]
10095709c:     	stur	x8, [x29, #-0xa0]
1009570a0:     	stp	xzr, xzr, [x26, #0x68]
1009570a4:     	str	xzr, [x26, #0x60]
1009570a8:     	adrp	x27, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
1009570ac:     	ldr	x27, [x27, #0x380]
1009570b0:     	adrp	x0, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
1009570b4:     	ldr	x0, [x0, #0x3a0]
1009570b8:     	mov	w1, #0x11a              ; =282
1009570bc:     	b	0x100956de0 <_impl_backend$services$custom_provider_documentation_service$$$function__2_analyze_bundle+0xd7c>
1009570c0:     	ldr	x0, [sp, #0x120]
1009570c4:     	bl	0x100954fac <_CHECK_IF_TRUE>
1009570c8:     	cbz	w0, 0x100957308 <_impl_backend$services$custom_provider_documentation_service$$$function__2_analyze_bundle+0x12a4>
1009570cc:     	cmn	w0, #0x1
1009570d0:     	b.ne	0x100957390 <_impl_backend$services$custom_provider_documentation_service$$$function__2_analyze_bundle+0x132c>
1009570d4:     	mov	x21, #0x0               ; =0
1009570d8:     	mov	x3, #0x0                ; =0
1009570dc:     	stp	xzr, xzr, [sp, #0x1c0]
1009570e0:     	mov	x4, #0x0                ; =0
1009570e4:     	mov	x2, #0x0                ; =0
1009570e8:     	mov	x6, #0x0                ; =0
1009570ec:     	str	xzr, [sp, #0x1b8]
1009570f0:     	mov	x22, #0x0               ; =0
1009570f4:     	mov	x5, #0x0                ; =0
1009570f8:     	mov	x28, #0x0               ; =0
1009570fc:     	mov	x15, #0x0               ; =0
100957100:     	mov	x17, #0x0               ; =0
100957104:     	mov	x10, #0x0               ; =0
100957108:     	mov	x14, #0x0               ; =0
10095710c:     	mov	x13, #0x0               ; =0
100957110:     	mov	x12, #0x0               ; =0
100957114:     	mov	x11, #0x0               ; =0
100957118:     	mov	x16, #0x0               ; =0
10095711c:     	mov	x20, #0x0               ; =0
100957120:     	mov	x19, #0x0               ; =0
100957124:     	ldr	q0, [x26, #0x60]
100957128:     	stur	q0, [x29, #-0xb0]
10095712c:     	ldr	x8, [x26, #0x70]
100957130:     	stur	x8, [x29, #-0xa0]
100957134:     	stp	xzr, xzr, [x26, #0x68]
100957138:     	str	xzr, [x26, #0x60]
10095713c:     	mov	w1, #0x123              ; =291
100957140:     	b	0x1009572fc <_impl_backend$services$custom_provider_documentation_service$$$function__2_analyze_bundle+0x1298>
100957144:     	mov	w8, #0x11f              ; =287
100957148:     	str	w8, [x28, #0x28]
10095714c:     	adrp	x8, 0x10260b000 <__MergedGlobals.147+0xe18>
100957150:     	ldr	x2, [x8, #0xf0]
100957154:     	mov	x0, x26
100957158:     	mov	x1, x27
10095715c:     	mov	x3, x23
100957160:     	bl	0x102575514 <_CALL_METHOD_WITH_SINGLE_ARG>
100957164:     	mov	x19, x0
100957168:     	cbnz	x0, 0x1009573c0 <_impl_backend$services$custom_provider_documentation_service$$$function__2_analyze_bundle+0x135c>
10095716c:     	mov	x21, #0x0               ; =0
100957170:     	mov	x3, #0x0                ; =0
100957174:     	stp	xzr, xzr, [sp, #0x1c0]
100957178:     	mov	x4, #0x0                ; =0
10095717c:     	mov	x2, #0x0                ; =0
100957180:     	mov	x6, #0x0                ; =0
100957184:     	str	xzr, [sp, #0x1b8]
100957188:     	mov	x22, #0x0               ; =0
10095718c:     	mov	x5, #0x0                ; =0
100957190:     	mov	x28, #0x0               ; =0
100957194:     	mov	x15, #0x0               ; =0
100957198:     	mov	x17, #0x0               ; =0
10095719c:     	mov	x10, #0x0               ; =0
1009571a0:     	mov	x14, #0x0               ; =0
1009571a4:     	mov	x13, #0x0               ; =0
1009571a8:     	mov	x12, #0x0               ; =0
1009571ac:     	mov	x11, #0x0               ; =0
1009571b0:     	mov	x16, #0x0               ; =0
1009571b4:     	mov	x20, #0x0               ; =0
1009571b8:     	ldr	q0, [x26, #0x60]
1009571bc:     	stur	q0, [x29, #-0xb0]
1009571c0:     	ldr	x8, [x26, #0x70]
1009571c4:     	stur	x8, [x29, #-0xa0]
1009571c8:     	stp	xzr, xzr, [x26, #0x68]
1009571cc:     	str	xzr, [x26, #0x60]
1009571d0:     	mov	w1, #0x11f              ; =287
1009571d4:     	b	0x1009572fc <_impl_backend$services$custom_provider_documentation_service$$$function__2_analyze_bundle+0x1298>
1009571d8:     	adrp	x8, 0x10260b000 <__MergedGlobals.147+0xe18>
1009571dc:     	ldr	x2, [x8, #0xe0]
1009571e0:     	mov	w8, #0x11b              ; =283
1009571e4:     	str	w8, [x28, #0x28]
1009571e8:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
1009571ec:     	ldr	x8, [x8, #0x1e8]
1009571f0:     	ldr	x1, [x8]
1009571f4:     	mov	x0, x26
1009571f8:     	bl	0x10256a528 <_CALL_FUNCTION_WITH_SINGLE_ARG>
1009571fc:     	stur	x0, [x29, #-0xb0]
100957200:     	sub	x1, x29, #0xb0
100957204:     	mov	x0, x26
100957208:     	bl	0x102413e7c <_RAISE_EXCEPTION_WITH_TYPE>
10095720c:     	mov	w1, #0x11b              ; =283
100957210:     	mov	x21, #0x0               ; =0
100957214:     	mov	x3, #0x0                ; =0
100957218:     	stp	xzr, xzr, [sp, #0x1c0]
10095721c:     	mov	x4, #0x0                ; =0
100957220:     	mov	x2, #0x0                ; =0
100957224:     	mov	x6, #0x0                ; =0
100957228:     	str	xzr, [sp, #0x1b8]
10095722c:     	mov	x22, #0x0               ; =0
100957230:     	mov	x5, #0x0                ; =0
100957234:     	mov	x28, #0x0               ; =0
100957238:     	mov	x15, #0x0               ; =0
10095723c:     	mov	x17, #0x0               ; =0
100957240:     	mov	x10, #0x0               ; =0
100957244:     	mov	x14, #0x0               ; =0
100957248:     	mov	x13, #0x0               ; =0
10095724c:     	mov	x12, #0x0               ; =0
100957250:     	mov	x11, #0x0               ; =0
100957254:     	mov	x16, #0x0               ; =0
100957258:     	mov	x20, #0x0               ; =0
10095725c:     	mov	x19, #0x0               ; =0
100957260:     	adrp	x27, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100957264:     	ldr	x27, [x27, #0x380]
100957268:     	adrp	x0, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
10095726c:     	ldr	x0, [x0, #0x3a0]
100957270:     	b	0x100956de0 <_impl_backend$services$custom_provider_documentation_service$$$function__2_analyze_bundle+0xd7c>
100957274:     	adrp	x8, 0x10260b000 <__MergedGlobals.147+0xe18>
100957278:     	ldr	x2, [x8, #0xe8]
10095727c:     	mov	w8, #0x11d              ; =285
100957280:     	str	w8, [x28, #0x28]
100957284:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100957288:     	ldr	x8, [x8, #0x1e8]
10095728c:     	ldr	x1, [x8]
100957290:     	mov	x0, x26
100957294:     	bl	0x10256a528 <_CALL_FUNCTION_WITH_SINGLE_ARG>
100957298:     	stur	x0, [x29, #-0xb0]
10095729c:     	sub	x1, x29, #0xb0
1009572a0:     	mov	x0, x26
1009572a4:     	bl	0x102413e7c <_RAISE_EXCEPTION_WITH_TYPE>
1009572a8:     	mov	w1, #0x11d              ; =285
1009572ac:     	mov	x21, #0x0               ; =0
1009572b0:     	mov	x3, #0x0                ; =0
1009572b4:     	stp	xzr, xzr, [sp, #0x1c0]
1009572b8:     	mov	x4, #0x0                ; =0
1009572bc:     	mov	x2, #0x0                ; =0
1009572c0:     	mov	x6, #0x0                ; =0
1009572c4:     	str	xzr, [sp, #0x1b8]
1009572c8:     	mov	x22, #0x0               ; =0
1009572cc:     	mov	x5, #0x0                ; =0
1009572d0:     	mov	x28, #0x0               ; =0
1009572d4:     	mov	x15, #0x0               ; =0
1009572d8:     	mov	x17, #0x0               ; =0
1009572dc:     	mov	x10, #0x0               ; =0
1009572e0:     	mov	x14, #0x0               ; =0
1009572e4:     	mov	x13, #0x0               ; =0
1009572e8:     	mov	x12, #0x0               ; =0
1009572ec:     	mov	x11, #0x0               ; =0
1009572f0:     	mov	x16, #0x0               ; =0
1009572f4:     	mov	x20, #0x0               ; =0
1009572f8:     	mov	x19, #0x0               ; =0
1009572fc:     	ldp	x27, x9, [sp, #0x140]
100957300:     	ldr	x0, [sp, #0x120]
100957304:     	b	0x100956530 <_impl_backend$services$custom_provider_documentation_service$$$function__2_analyze_bundle+0x4cc>
100957308:     	adrp	x8, 0x10260b000 <__MergedGlobals.147+0xe18>
10095730c:     	ldr	x2, [x8, #0xc0]
100957310:     	mov	x0, x26
100957314:     	mov	x1, x27
100957318:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
10095731c:     	mov	x20, x0
100957320:     	cbz	x0, 0x100957528 <_impl_backend$services$custom_provider_documentation_service$$$function__2_analyze_bundle+0x14c4>
100957324:     	adrp	x8, 0x10260b000 <__MergedGlobals.147+0xe18>
100957328:     	ldr	x2, [x8, #0x100]
10095732c:     	mov	x0, x26
100957330:     	mov	x1, x27
100957334:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
100957338:     	cbz	x0, 0x100957760 <_impl_backend$services$custom_provider_documentation_service$$$function__2_analyze_bundle+0x16fc>
10095733c:     	mov	x21, x0
100957340:     	mov	w8, #0x124              ; =292
100957344:     	str	w8, [x28, #0x28]
100957348:     	ldr	x8, [sp, #0x148]
10095734c:     	stp	x8, x0, [x29, #-0x90]
100957350:     	sub	x2, x29, #0x90
100957354:     	mov	x0, x26
100957358:     	mov	x1, x20
10095735c:     	bl	0x10256ac34 <_CALL_FUNCTION_WITH_ARGS2>
100957360:     	mov	x19, x0
100957364:     	ldr	x8, [x20]
100957368:     	subs	x8, x8, #0x1
10095736c:     	str	x8, [x20]
100957370:     	b.eq	0x100957924 <_impl_backend$services$custom_provider_documentation_service$$$function__2_analyze_bundle+0x18c0>
100957374:     	ldr	x8, [x21]
100957378:     	subs	x8, x8, #0x1
10095737c:     	str	x8, [x21]
100957380:     	ldr	x27, [sp, #0x140]
100957384:     	b.eq	0x100957948 <_impl_backend$services$custom_provider_documentation_service$$$function__2_analyze_bundle+0x18e4>
100957388:     	cbnz	x19, 0x1009573c4 <_impl_backend$services$custom_provider_documentation_service$$$function__2_analyze_bundle+0x1360>
10095738c:     	b	0x10095795c <_impl_backend$services$custom_provider_documentation_service$$$function__2_analyze_bundle+0x18f8>
100957390:     	mov	w8, #0x122              ; =290
100957394:     	str	w8, [x28, #0x28]
100957398:     	ldr	x8, [sp, #0x148]
10095739c:     	stp	x22, x8, [x29, #-0x90]
1009573a0:     	adrp	x8, 0x10260b000 <__MergedGlobals.147+0xe18>
1009573a4:     	ldr	x2, [x8, #0xf8]
1009573a8:     	sub	x3, x29, #0x90
1009573ac:     	mov	x0, x26
1009573b0:     	mov	x1, x27
1009573b4:     	bl	0x102575604 <_CALL_METHOD_WITH_ARGS2>
1009573b8:     	mov	x19, x0
1009573bc:     	cbz	x0, 0x100957594 <_impl_backend$services$custom_provider_documentation_service$$$function__2_analyze_bundle+0x1530>
1009573c0:     	ldr	x27, [sp, #0x140]
1009573c4:     	adrp	x25, 0x1025d0000 <_Nuitka_Loader_Type+0x30>
1009573c8:     	add	x25, x25, #0xf78
1009573cc:     	ldr	x2, [x25, #0x160]
1009573d0:     	mov	x0, x26
1009573d4:     	mov	x1, x19
1009573d8:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
1009573dc:     	mov	x21, x0
1009573e0:     	cbz	x0, 0x1009576f0 <_impl_backend$services$custom_provider_documentation_service$$$function__2_analyze_bundle+0x168c>
1009573e4:     	mov	w8, #0x127              ; =295
1009573e8:     	str	w8, [x28, #0x28]
1009573ec:     	adrp	x22, 0x10260b000 <__MergedGlobals.147+0xe18>
1009573f0:     	ldr	x2, [x22, #0x108]
1009573f4:     	mov	x0, x26
1009573f8:     	mov	x1, x21
1009573fc:     	bl	0x10257083c <_CALL_FUNCTION_WITH_POS_ARGS1>
100957400:     	mov	x20, x0
100957404:     	ldr	x8, [x21]
100957408:     	subs	x8, x8, #0x1
10095740c:     	str	x8, [x21]
100957410:     	b.ne	0x100957424 <_impl_backend$services$custom_provider_documentation_service$$$function__2_analyze_bundle+0x13c0>
100957414:     	ldr	x8, [x21, #0x8]
100957418:     	ldr	x8, [x8, #0x30]
10095741c:     	mov	x0, x21
100957420:     	blr	x8
100957424:     	cbz	x20, 0x1009574dc <_impl_backend$services$custom_provider_documentation_service$$$function__2_analyze_bundle+0x1478>
100957428:     	mov	x0, x20
10095742c:     	bl	0x100954fac <_CHECK_IF_TRUE>
100957430:     	cmp	w0, #0x1
100957434:     	b.eq	0x100957630 <_impl_backend$services$custom_provider_documentation_service$$$function__2_analyze_bundle+0x15cc>
100957438:     	cmn	w0, #0x1
10095743c:     	b.ne	0x100957600 <_impl_backend$services$custom_provider_documentation_service$$$function__2_analyze_bundle+0x159c>
100957440:     	ldr	q0, [x26, #0x60]
100957444:     	stur	q0, [x29, #-0xb0]
100957448:     	ldr	x8, [x26, #0x70]
10095744c:     	stur	x8, [x29, #-0xa0]
100957450:     	stp	xzr, xzr, [x26, #0x68]
100957454:     	str	xzr, [x26, #0x60]
100957458:     	ldr	x8, [x20]
10095745c:     	subs	x8, x8, #0x1
100957460:     	str	x8, [x20]
100957464:     	ldr	x9, [sp, #0x148]
100957468:     	ldr	x0, [sp, #0x120]
10095746c:     	b.ne	0x100957488 <_impl_backend$services$custom_provider_documentation_service$$$function__2_analyze_bundle+0x1424>
100957470:     	ldr	x8, [x20, #0x8]
100957474:     	ldr	x8, [x8, #0x30]
100957478:     	mov	x0, x20
10095747c:     	blr	x8
100957480:     	ldr	x0, [sp, #0x120]
100957484:     	ldr	x9, [sp, #0x148]
100957488:     	mov	x21, #0x0               ; =0
10095748c:     	mov	x3, #0x0                ; =0
100957490:     	stp	xzr, xzr, [sp, #0x1c0]
100957494:     	mov	x4, #0x0                ; =0
100957498:     	mov	x2, #0x0                ; =0
10095749c:     	mov	x6, #0x0                ; =0
1009574a0:     	str	xzr, [sp, #0x1b8]
1009574a4:     	mov	x22, #0x0               ; =0
1009574a8:     	mov	x5, #0x0                ; =0
1009574ac:     	mov	x28, #0x0               ; =0
1009574b0:     	mov	x15, #0x0               ; =0
1009574b4:     	mov	x17, #0x0               ; =0
1009574b8:     	mov	x10, #0x0               ; =0
1009574bc:     	mov	x14, #0x0               ; =0
1009574c0:     	mov	x13, #0x0               ; =0
1009574c4:     	mov	x12, #0x0               ; =0
1009574c8:     	mov	x11, #0x0               ; =0
1009574cc:     	mov	x16, #0x0               ; =0
1009574d0:     	mov	x20, #0x0               ; =0
1009574d4:     	mov	w1, #0x127              ; =295
1009574d8:     	b	0x100956530 <_impl_backend$services$custom_provider_documentation_service$$$function__2_analyze_bundle+0x4cc>
1009574dc:     	mov	x21, #0x0               ; =0
1009574e0:     	mov	x3, #0x0                ; =0
1009574e4:     	stp	xzr, xzr, [sp, #0x1c0]
1009574e8:     	mov	x4, #0x0                ; =0
1009574ec:     	mov	x2, #0x0                ; =0
1009574f0:     	mov	x6, #0x0                ; =0
1009574f4:     	str	xzr, [sp, #0x1b8]
1009574f8:     	mov	x22, #0x0               ; =0
1009574fc:     	mov	x5, #0x0                ; =0
100957500:     	mov	x28, #0x0               ; =0
100957504:     	mov	x15, #0x0               ; =0
100957508:     	mov	x17, #0x0               ; =0
10095750c:     	mov	x10, #0x0               ; =0
100957510:     	mov	x14, #0x0               ; =0
100957514:     	mov	x13, #0x0               ; =0
100957518:     	mov	x12, #0x0               ; =0
10095751c:     	mov	x11, #0x0               ; =0
100957520:     	mov	x16, #0x0               ; =0
100957524:     	b	0x100957738 <_impl_backend$services$custom_provider_documentation_service$$$function__2_analyze_bundle+0x16d4>
100957528:     	mov	x21, #0x0               ; =0
10095752c:     	mov	x3, #0x0                ; =0
100957530:     	stp	xzr, xzr, [sp, #0x1c0]
100957534:     	mov	x4, #0x0                ; =0
100957538:     	mov	x2, #0x0                ; =0
10095753c:     	mov	x6, #0x0                ; =0
100957540:     	str	xzr, [sp, #0x1b8]
100957544:     	mov	x22, #0x0               ; =0
100957548:     	mov	x5, #0x0                ; =0
10095754c:     	mov	x28, #0x0               ; =0
100957550:     	mov	x15, #0x0               ; =0
100957554:     	mov	x17, #0x0               ; =0
100957558:     	mov	x10, #0x0               ; =0
10095755c:     	mov	x14, #0x0               ; =0
100957560:     	mov	x13, #0x0               ; =0
100957564:     	mov	x12, #0x0               ; =0
100957568:     	mov	x11, #0x0               ; =0
10095756c:     	mov	x16, #0x0               ; =0
100957570:     	mov	x19, #0x0               ; =0
100957574:     	ldr	q0, [x26, #0x60]
100957578:     	stur	q0, [x29, #-0xb0]
10095757c:     	ldr	x8, [x26, #0x70]
100957580:     	stur	x8, [x29, #-0xa0]
100957584:     	stp	xzr, xzr, [x26, #0x68]
100957588:     	str	xzr, [x26, #0x60]
10095758c:     	mov	w1, #0x124              ; =292
100957590:     	b	0x1009572fc <_impl_backend$services$custom_provider_documentation_service$$$function__2_analyze_bundle+0x1298>
100957594:     	mov	x21, #0x0               ; =0
100957598:     	mov	x3, #0x0                ; =0
10095759c:     	stp	xzr, xzr, [sp, #0x1c0]
1009575a0:     	mov	x4, #0x0                ; =0
1009575a4:     	mov	x2, #0x0                ; =0
1009575a8:     	mov	x6, #0x0                ; =0
1009575ac:     	str	xzr, [sp, #0x1b8]
1009575b0:     	mov	x22, #0x0               ; =0
1009575b4:     	mov	x5, #0x0                ; =0
1009575b8:     	mov	x28, #0x0               ; =0
1009575bc:     	mov	x15, #0x0               ; =0
1009575c0:     	mov	x17, #0x0               ; =0
1009575c4:     	mov	x10, #0x0               ; =0
1009575c8:     	mov	x14, #0x0               ; =0
1009575cc:     	mov	x13, #0x0               ; =0
1009575d0:     	mov	x12, #0x0               ; =0
1009575d4:     	mov	x11, #0x0               ; =0
1009575d8:     	mov	x16, #0x0               ; =0
1009575dc:     	mov	x20, #0x0               ; =0
1009575e0:     	ldr	q0, [x26, #0x60]
1009575e4:     	stur	q0, [x29, #-0xb0]
1009575e8:     	ldr	x8, [x26, #0x70]
1009575ec:     	stur	x8, [x29, #-0xa0]
1009575f0:     	stp	xzr, xzr, [x26, #0x68]
1009575f4:     	str	xzr, [x26, #0x60]
1009575f8:     	mov	w1, #0x122              ; =290
1009575fc:     	b	0x1009572fc <_impl_backend$services$custom_provider_documentation_service$$$function__2_analyze_bundle+0x1298>
100957600:     	ldr	x8, [x20]
100957604:     	subs	x8, x8, #0x1
100957608:     	str	x8, [x20]
10095760c:     	b.ne	0x100957620 <_impl_backend$services$custom_provider_documentation_service$$$function__2_analyze_bundle+0x15bc>
100957610:     	ldr	x8, [x20, #0x8]
100957614:     	ldr	x8, [x8, #0x30]
100957618:     	mov	x0, x20
10095761c:     	blr	x8
100957620:     	ldr	x20, [x25, #0x48]
100957624:     	ldr	x8, [x20]
100957628:     	add	x8, x8, #0x1
10095762c:     	str	x8, [x20]
100957630:     	mov	x0, x20
100957634:     	bl	0x10256f3f4 <_BUILTIN_UNICODE1>
100957638:     	mov	x23, x0
10095763c:     	ldr	x8, [x20]
100957640:     	subs	x8, x8, #0x1
100957644:     	str	x8, [x20]
100957648:     	b.ne	0x10095765c <_impl_backend$services$custom_provider_documentation_service$$$function__2_analyze_bundle+0x15f8>
10095764c:     	ldr	x8, [x20, #0x8]
100957650:     	ldr	x8, [x8, #0x30]
100957654:     	mov	x0, x20
100957658:     	blr	x8
10095765c:     	cbz	x23, 0x1009576ec <_impl_backend$services$custom_provider_documentation_service$$$function__2_analyze_bundle+0x1688>
100957660:     	adrp	x1, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100957664:     	ldr	x1, [x1, #0x98]
100957668:     	ldr	x0, [sp, #0x1e8]
10095766c:     	bl	0x102592cc4 <dyld_stub_binder+0x102592cc4>
100957670:     	cbz	w0, 0x100957800 <_impl_backend$services$custom_provider_documentation_service$$$function__2_analyze_bundle+0x179c>
100957674:     	cmn	w0, #0x1
100957678:     	ldr	x0, [sp, #0x120]
10095767c:     	b.ne	0x1009577f0 <_impl_backend$services$custom_provider_documentation_service$$$function__2_analyze_bundle+0x178c>
100957680:     	mov	x21, #0x0               ; =0
100957684:     	mov	x3, #0x0                ; =0
100957688:     	stp	xzr, xzr, [sp, #0x1c0]
10095768c:     	mov	x4, #0x0                ; =0
100957690:     	mov	x2, #0x0                ; =0
100957694:     	mov	x6, #0x0                ; =0
100957698:     	str	xzr, [sp, #0x1b8]
10095769c:     	mov	x22, #0x0               ; =0
1009576a0:     	mov	x5, #0x0                ; =0
1009576a4:     	mov	x28, #0x0               ; =0
1009576a8:     	mov	x15, #0x0               ; =0
1009576ac:     	mov	x17, #0x0               ; =0
1009576b0:     	mov	x10, #0x0               ; =0
1009576b4:     	mov	x14, #0x0               ; =0
1009576b8:     	mov	x13, #0x0               ; =0
1009576bc:     	mov	x12, #0x0               ; =0
1009576c0:     	mov	x11, #0x0               ; =0
1009576c4:     	mov	x16, #0x0               ; =0
1009576c8:     	ldr	q0, [x26, #0x60]
1009576cc:     	stur	q0, [x29, #-0xb0]
1009576d0:     	ldr	x8, [x26, #0x70]
1009576d4:     	stur	x8, [x29, #-0xa0]
1009576d8:     	stp	xzr, xzr, [x26, #0x68]
1009576dc:     	str	xzr, [x26, #0x60]
1009576e0:     	mov	w1, #0x128              ; =296
1009576e4:     	mov	x20, x23
1009576e8:     	b	0x100956de0 <_impl_backend$services$custom_provider_documentation_service$$$function__2_analyze_bundle+0xd7c>
1009576ec:     	mov	x21, #0x0               ; =0
1009576f0:     	mov	x3, #0x0                ; =0
1009576f4:     	stp	xzr, xzr, [sp, #0x1c0]
1009576f8:     	mov	x4, #0x0                ; =0
1009576fc:     	mov	x2, #0x0                ; =0
100957700:     	mov	x6, #0x0                ; =0
100957704:     	str	xzr, [sp, #0x1b8]
100957708:     	mov	x22, #0x0               ; =0
10095770c:     	mov	x5, #0x0                ; =0
100957710:     	mov	x28, #0x0               ; =0
100957714:     	mov	x15, #0x0               ; =0
100957718:     	mov	x17, #0x0               ; =0
10095771c:     	mov	x10, #0x0               ; =0
100957720:     	mov	x14, #0x0               ; =0
100957724:     	mov	x13, #0x0               ; =0
100957728:     	mov	x12, #0x0               ; =0
10095772c:     	mov	x11, #0x0               ; =0
100957730:     	mov	x16, #0x0               ; =0
100957734:     	mov	x20, #0x0               ; =0
100957738:     	ldr	q0, [x26, #0x60]
10095773c:     	stur	q0, [x29, #-0xb0]
100957740:     	ldr	x8, [x26, #0x70]
100957744:     	stur	x8, [x29, #-0xa0]
100957748:     	stp	xzr, xzr, [x26, #0x68]
10095774c:     	str	xzr, [x26, #0x60]
100957750:     	mov	w1, #0x127              ; =295
100957754:     	ldr	x9, [sp, #0x148]
100957758:     	ldr	x0, [sp, #0x120]
10095775c:     	b	0x100956530 <_impl_backend$services$custom_provider_documentation_service$$$function__2_analyze_bundle+0x4cc>
100957760:     	ldr	q0, [x26, #0x60]
100957764:     	stur	q0, [x29, #-0xb0]
100957768:     	ldr	x8, [x26, #0x70]
10095776c:     	stur	x8, [x29, #-0xa0]
100957770:     	stp	xzr, xzr, [x26, #0x68]
100957774:     	str	xzr, [x26, #0x60]
100957778:     	ldr	x8, [x20]
10095777c:     	subs	x8, x8, #0x1
100957780:     	str	x8, [x20]
100957784:     	ldr	x27, [sp, #0x140]
100957788:     	b.ne	0x10095779c <_impl_backend$services$custom_provider_documentation_service$$$function__2_analyze_bundle+0x1738>
10095778c:     	ldr	x8, [x20, #0x8]
100957790:     	ldr	x8, [x8, #0x30]
100957794:     	mov	x0, x20
100957798:     	blr	x8
10095779c:     	mov	x21, #0x0               ; =0
1009577a0:     	mov	x3, #0x0                ; =0
1009577a4:     	stp	xzr, xzr, [sp, #0x1c0]
1009577a8:     	mov	x4, #0x0                ; =0
1009577ac:     	mov	x2, #0x0                ; =0
1009577b0:     	mov	x6, #0x0                ; =0
1009577b4:     	str	xzr, [sp, #0x1b8]
1009577b8:     	mov	x22, #0x0               ; =0
1009577bc:     	mov	x5, #0x0                ; =0
1009577c0:     	mov	x28, #0x0               ; =0
1009577c4:     	mov	x15, #0x0               ; =0
1009577c8:     	mov	x17, #0x0               ; =0
1009577cc:     	mov	x10, #0x0               ; =0
1009577d0:     	mov	x14, #0x0               ; =0
1009577d4:     	mov	x13, #0x0               ; =0
1009577d8:     	mov	x12, #0x0               ; =0
1009577dc:     	mov	x11, #0x0               ; =0
1009577e0:     	mov	x16, #0x0               ; =0
1009577e4:     	mov	x20, #0x0               ; =0
1009577e8:     	mov	x19, #0x0               ; =0
1009577ec:     	b	0x1009579c0 <_impl_backend$services$custom_provider_documentation_service$$$function__2_analyze_bundle+0x195c>
1009577f0:     	bl	0x100954fac <_CHECK_IF_TRUE>
1009577f4:     	cbz	w0, 0x100957a2c <_impl_backend$services$custom_provider_documentation_service$$$function__2_analyze_bundle+0x19c8>
1009577f8:     	cmn	w0, #0x1
1009577fc:     	b.eq	0x100957ab0 <_impl_backend$services$custom_provider_documentation_service$$$function__2_analyze_bundle+0x1a4c>
100957800:     	ldr	x8, [x23]
100957804:     	add	x8, x8, #0x1
100957808:     	mov	x20, x23
10095780c:     	subs	x8, x8, #0x1
100957810:     	str	x8, [x23]
100957814:     	b.ne	0x100957828 <_impl_backend$services$custom_provider_documentation_service$$$function__2_analyze_bundle+0x17c4>
100957818:     	ldr	x8, [x23, #0x8]
10095781c:     	ldr	x8, [x8, #0x30]
100957820:     	mov	x0, x23
100957824:     	blr	x8
100957828:     	ldr	x2, [x25, #0x160]
10095782c:     	mov	x0, x26
100957830:     	mov	x1, x19
100957834:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
100957838:     	mov	x21, x0
10095783c:     	cbz	x0, 0x1009579c8 <_impl_backend$services$custom_provider_documentation_service$$$function__2_analyze_bundle+0x1964>
100957840:     	str	x20, [sp, #0x130]
100957844:     	mov	w8, #0x129              ; =297
100957848:     	str	w8, [x28, #0x28]
10095784c:     	adrp	x8, 0x10260b000 <__MergedGlobals.147+0xe18>
100957850:     	ldr	x2, [x8, #0x110]
100957854:     	mov	x0, x26
100957858:     	mov	x1, x21
10095785c:     	bl	0x10257083c <_CALL_FUNCTION_WITH_POS_ARGS1>
100957860:     	mov	x20, x0
100957864:     	ldr	x8, [x21]
100957868:     	subs	x8, x8, #0x1
10095786c:     	str	x8, [x21]
100957870:     	b.ne	0x100957884 <_impl_backend$services$custom_provider_documentation_service$$$function__2_analyze_bundle+0x1820>
100957874:     	ldr	x8, [x21, #0x8]
100957878:     	ldr	x8, [x8, #0x30]
10095787c:     	mov	x0, x21
100957880:     	blr	x8
100957884:     	cbz	x20, 0x100957b1c <_impl_backend$services$custom_provider_documentation_service$$$function__2_analyze_bundle+0x1ab8>
100957888:     	mov	x0, x20
10095788c:     	bl	0x100954fac <_CHECK_IF_TRUE>
100957890:     	cmp	w0, #0x1
100957894:     	b.eq	0x100957bc0 <_impl_backend$services$custom_provider_documentation_service$$$function__2_analyze_bundle+0x1b5c>
100957898:     	cmn	w0, #0x1
10095789c:     	b.ne	0x100957b90 <_impl_backend$services$custom_provider_documentation_service$$$function__2_analyze_bundle+0x1b2c>
1009578a0:     	ldr	q0, [x26, #0x60]
1009578a4:     	stur	q0, [x29, #-0xb0]
1009578a8:     	ldr	x8, [x26, #0x70]
1009578ac:     	stur	x8, [x29, #-0xa0]
1009578b0:     	stp	xzr, xzr, [x26, #0x68]
1009578b4:     	str	xzr, [x26, #0x60]
1009578b8:     	ldr	x8, [x20]
1009578bc:     	subs	x8, x8, #0x1
1009578c0:     	str	x8, [x20]
1009578c4:     	b.ne	0x1009578d8 <_impl_backend$services$custom_provider_documentation_service$$$function__2_analyze_bundle+0x1874>
1009578c8:     	ldr	x8, [x20, #0x8]
1009578cc:     	ldr	x8, [x8, #0x30]
1009578d0:     	mov	x0, x20
1009578d4:     	blr	x8
1009578d8:     	mov	x21, #0x0               ; =0
1009578dc:     	mov	x3, #0x0                ; =0
1009578e0:     	stp	xzr, xzr, [sp, #0x1c0]
1009578e4:     	mov	x4, #0x0                ; =0
1009578e8:     	mov	x2, #0x0                ; =0
1009578ec:     	mov	x6, #0x0                ; =0
1009578f0:     	str	xzr, [sp, #0x1b8]
1009578f4:     	mov	x22, #0x0               ; =0
1009578f8:     	mov	x5, #0x0                ; =0
1009578fc:     	mov	x28, #0x0               ; =0
100957900:     	mov	x15, #0x0               ; =0
100957904:     	mov	x17, #0x0               ; =0
100957908:     	mov	x10, #0x0               ; =0
10095790c:     	mov	x14, #0x0               ; =0
100957910:     	mov	x13, #0x0               ; =0
100957914:     	mov	x12, #0x0               ; =0
100957918:     	mov	x11, #0x0               ; =0
10095791c:     	mov	x16, #0x0               ; =0
100957920:     	b	0x100957d54 <_impl_backend$services$custom_provider_documentation_service$$$function__2_analyze_bundle+0x1cf0>
100957924:     	ldr	x8, [x20, #0x8]
100957928:     	ldr	x8, [x8, #0x30]
10095792c:     	mov	x0, x20
100957930:     	blr	x8
100957934:     	ldr	x8, [x21]
100957938:     	subs	x8, x8, #0x1
10095793c:     	str	x8, [x21]
100957940:     	ldr	x27, [sp, #0x140]
100957944:     	b.ne	0x100957388 <_impl_backend$services$custom_provider_documentation_service$$$function__2_analyze_bundle+0x1324>
100957948:     	ldr	x8, [x21, #0x8]
10095794c:     	ldr	x8, [x8, #0x30]
100957950:     	mov	x0, x21
100957954:     	blr	x8
100957958:     	cbnz	x19, 0x1009573c4 <_impl_backend$services$custom_provider_documentation_service$$$function__2_analyze_bundle+0x1360>
10095795c:     	mov	x21, #0x0               ; =0
100957960:     	mov	x3, #0x0                ; =0
100957964:     	stp	xzr, xzr, [sp, #0x1c0]
100957968:     	mov	x4, #0x0                ; =0
10095796c:     	mov	x2, #0x0                ; =0
100957970:     	mov	x6, #0x0                ; =0
100957974:     	str	xzr, [sp, #0x1b8]
100957978:     	mov	x22, #0x0               ; =0
10095797c:     	mov	x5, #0x0                ; =0
100957980:     	mov	x28, #0x0               ; =0
100957984:     	mov	x15, #0x0               ; =0
100957988:     	mov	x17, #0x0               ; =0
10095798c:     	mov	x10, #0x0               ; =0
100957990:     	mov	x14, #0x0               ; =0
100957994:     	mov	x13, #0x0               ; =0
100957998:     	mov	x12, #0x0               ; =0
10095799c:     	mov	x11, #0x0               ; =0
1009579a0:     	mov	x16, #0x0               ; =0
1009579a4:     	mov	x20, #0x0               ; =0
1009579a8:     	ldr	q0, [x26, #0x60]
1009579ac:     	stur	q0, [x29, #-0xb0]
1009579b0:     	ldr	x8, [x26, #0x70]
1009579b4:     	stur	x8, [x29, #-0xa0]
1009579b8:     	stp	xzr, xzr, [x26, #0x68]
1009579bc:     	str	xzr, [x26, #0x60]
1009579c0:     	mov	w1, #0x124              ; =292
1009579c4:     	b	0x100957754 <_impl_backend$services$custom_provider_documentation_service$$$function__2_analyze_bundle+0x16f0>
1009579c8:     	mov	x3, #0x0                ; =0
1009579cc:     	stp	xzr, xzr, [sp, #0x1c0]
1009579d0:     	mov	x4, #0x0                ; =0
1009579d4:     	mov	x2, #0x0                ; =0
1009579d8:     	mov	x6, #0x0                ; =0
1009579dc:     	str	xzr, [sp, #0x1b8]
1009579e0:     	mov	x22, #0x0               ; =0
1009579e4:     	mov	x5, #0x0                ; =0
1009579e8:     	mov	x28, #0x0               ; =0
1009579ec:     	mov	x15, #0x0               ; =0
1009579f0:     	mov	x17, #0x0               ; =0
1009579f4:     	mov	x10, #0x0               ; =0
1009579f8:     	mov	x14, #0x0               ; =0
1009579fc:     	mov	x13, #0x0               ; =0
100957a00:     	mov	x12, #0x0               ; =0
100957a04:     	mov	x11, #0x0               ; =0
100957a08:     	mov	x16, #0x0               ; =0
100957a0c:     	ldr	q0, [x26, #0x60]
100957a10:     	stur	q0, [x29, #-0xb0]
100957a14:     	ldr	x8, [x26, #0x70]
100957a18:     	stur	x8, [x29, #-0xa0]
100957a1c:     	stp	xzr, xzr, [x26, #0x68]
100957a20:     	str	xzr, [x26, #0x60]
100957a24:     	mov	w1, #0x129              ; =297
100957a28:     	b	0x100957754 <_impl_backend$services$custom_provider_documentation_service$$$function__2_analyze_bundle+0x16f0>
100957a2c:     	ldr	x2, [x25, #0x160]
100957a30:     	mov	x0, x26
100957a34:     	ldr	x1, [sp, #0x1e8]
100957a38:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
100957a3c:     	cbz	x0, 0x100957ab0 <_impl_backend$services$custom_provider_documentation_service$$$function__2_analyze_bundle+0x1a4c>
100957a40:     	mov	x20, x0
100957a44:     	mov	w8, #0x128              ; =296
100957a48:     	ldr	x9, [sp, #0x190]
100957a4c:     	str	w8, [x9, #0x28]
100957a50:     	ldr	x2, [x22, #0x108]
100957a54:     	mov	x0, x26
100957a58:     	mov	x1, x20
100957a5c:     	bl	0x10257083c <_CALL_FUNCTION_WITH_POS_ARGS1>
100957a60:     	mov	x21, x0
100957a64:     	ldr	x8, [x20]
100957a68:     	subs	x8, x8, #0x1
100957a6c:     	str	x8, [x20]
100957a70:     	b.ne	0x100957a84 <_impl_backend$services$custom_provider_documentation_service$$$function__2_analyze_bundle+0x1a20>
100957a74:     	ldr	x8, [x20, #0x8]
100957a78:     	ldr	x8, [x8, #0x30]
100957a7c:     	mov	x0, x20
100957a80:     	blr	x8
100957a84:     	cbz	x21, 0x100957dc4 <_impl_backend$services$custom_provider_documentation_service$$$function__2_analyze_bundle+0x1d60>
100957a88:     	mov	x0, x21
100957a8c:     	bl	0x100954fac <_CHECK_IF_TRUE>
100957a90:     	cmn	w0, #0x1
100957a94:     	b.eq	0x100957e28 <_impl_backend$services$custom_provider_documentation_service$$$function__2_analyze_bundle+0x1dc4>
100957a98:     	cmp	w0, #0x1
100957a9c:     	b.ne	0x100957eb8 <_impl_backend$services$custom_provider_documentation_service$$$function__2_analyze_bundle+0x1e54>
100957aa0:     	ldr	x8, [x23]
100957aa4:     	ldr	x27, [sp, #0x140]
100957aa8:     	mov	x20, x21
100957aac:     	b	0x100957ee8 <_impl_backend$services$custom_provider_documentation_service$$$function__2_analyze_bundle+0x1e84>
100957ab0:     	mov	x21, #0x0               ; =0
100957ab4:     	mov	x3, #0x0                ; =0
100957ab8:     	stp	xzr, xzr, [sp, #0x1c0]
100957abc:     	mov	x4, #0x0                ; =0
100957ac0:     	mov	x2, #0x0                ; =0
100957ac4:     	mov	x6, #0x0                ; =0
100957ac8:     	str	xzr, [sp, #0x1b8]
100957acc:     	mov	x22, #0x0               ; =0
100957ad0:     	mov	x5, #0x0                ; =0
100957ad4:     	mov	x28, #0x0               ; =0
100957ad8:     	mov	x15, #0x0               ; =0
100957adc:     	mov	x17, #0x0               ; =0
100957ae0:     	mov	x10, #0x0               ; =0
100957ae4:     	mov	x14, #0x0               ; =0
100957ae8:     	mov	x13, #0x0               ; =0
100957aec:     	mov	x12, #0x0               ; =0
100957af0:     	mov	x11, #0x0               ; =0
100957af4:     	mov	x16, #0x0               ; =0
100957af8:     	ldr	q0, [x26, #0x60]
100957afc:     	stur	q0, [x29, #-0xb0]
100957b00:     	ldr	x8, [x26, #0x70]
100957b04:     	stur	x8, [x29, #-0xa0]
100957b08:     	stp	xzr, xzr, [x26, #0x68]
100957b0c:     	str	xzr, [x26, #0x60]
100957b10:     	mov	w1, #0x128              ; =296
100957b14:     	mov	x20, x23
100957b18:     	b	0x100957754 <_impl_backend$services$custom_provider_documentation_service$$$function__2_analyze_bundle+0x16f0>
100957b1c:     	mov	x21, #0x0               ; =0
100957b20:     	mov	x3, #0x0                ; =0
100957b24:     	stp	xzr, xzr, [sp, #0x1c0]
100957b28:     	mov	x4, #0x0                ; =0
100957b2c:     	mov	x2, #0x0                ; =0
100957b30:     	mov	x6, #0x0                ; =0
100957b34:     	str	xzr, [sp, #0x1b8]
100957b38:     	mov	x22, #0x0               ; =0
100957b3c:     	mov	x5, #0x0                ; =0
100957b40:     	mov	x28, #0x0               ; =0
100957b44:     	mov	x15, #0x0               ; =0
100957b48:     	mov	x17, #0x0               ; =0
100957b4c:     	mov	x10, #0x0               ; =0
100957b50:     	mov	x14, #0x0               ; =0
100957b54:     	mov	x13, #0x0               ; =0
100957b58:     	mov	x12, #0x0               ; =0
100957b5c:     	mov	x11, #0x0               ; =0
100957b60:     	mov	x16, #0x0               ; =0
100957b64:     	ldr	q0, [x26, #0x60]
100957b68:     	stur	q0, [x29, #-0xb0]
100957b6c:     	ldr	x8, [x26, #0x70]
100957b70:     	stur	x8, [x29, #-0xa0]
100957b74:     	stp	xzr, xzr, [x26, #0x68]
100957b78:     	str	xzr, [x26, #0x60]
100957b7c:     	mov	w1, #0x129              ; =297
100957b80:     	ldr	x9, [sp, #0x148]
100957b84:     	ldr	x0, [sp, #0x120]
100957b88:     	ldr	x20, [sp, #0x130]
100957b8c:     	b	0x100956530 <_impl_backend$services$custom_provider_documentation_service$$$function__2_analyze_bundle+0x4cc>
100957b90:     	ldr	x8, [x20]
100957b94:     	subs	x8, x8, #0x1
100957b98:     	str	x8, [x20]
100957b9c:     	b.ne	0x100957bb0 <_impl_backend$services$custom_provider_documentation_service$$$function__2_analyze_bundle+0x1b4c>
100957ba0:     	ldr	x8, [x20, #0x8]
100957ba4:     	ldr	x8, [x8, #0x30]
100957ba8:     	mov	x0, x20
100957bac:     	blr	x8
100957bb0:     	ldr	x20, [x25, #0x48]
100957bb4:     	ldr	x8, [x20]
100957bb8:     	add	x8, x8, #0x1
100957bbc:     	str	x8, [x20]
100957bc0:     	mov	x0, x20
100957bc4:     	bl	0x10256f3f4 <_BUILTIN_UNICODE1>
100957bc8:     	mov	x26, x0
100957bcc:     	ldr	x8, [x20]
100957bd0:     	subs	x8, x8, #0x1
100957bd4:     	str	x8, [x20]
100957bd8:     	b.ne	0x100957bec <_impl_backend$services$custom_provider_documentation_service$$$function__2_analyze_bundle+0x1b88>
100957bdc:     	ldr	x8, [x20, #0x8]
100957be0:     	ldr	x8, [x8, #0x30]
100957be4:     	mov	x0, x20
100957be8:     	blr	x8
100957bec:     	cbz	x26, 0x100957cf0 <_impl_backend$services$custom_provider_documentation_service$$$function__2_analyze_bundle+0x1c8c>
100957bf0:     	ldr	x2, [x25, #0x160]
100957bf4:     	ldr	x20, [sp, #0x1e0]
100957bf8:     	mov	x0, x20
100957bfc:     	mov	x1, x19
100957c00:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
100957c04:     	mov	x21, x0
100957c08:     	cbz	x0, 0x100957d68 <_impl_backend$services$custom_provider_documentation_service$$$function__2_analyze_bundle+0x1d04>
100957c0c:     	mov	w8, #0x12a              ; =298
100957c10:     	ldr	x9, [sp, #0x190]
100957c14:     	str	w8, [x9, #0x28]
100957c18:     	adrp	x8, 0x10260b000 <__MergedGlobals.147+0xe18>
100957c1c:     	ldr	x2, [x8, #0x118]
100957c20:     	mov	x0, x20
100957c24:     	mov	x1, x21
100957c28:     	bl	0x10257083c <_CALL_FUNCTION_WITH_POS_ARGS1>
100957c2c:     	mov	x20, x0
100957c30:     	ldr	x8, [x21]
100957c34:     	subs	x8, x8, #0x1
100957c38:     	str	x8, [x21]
100957c3c:     	b.ne	0x100957c50 <_impl_backend$services$custom_provider_documentation_service$$$function__2_analyze_bundle+0x1bec>
100957c40:     	ldr	x8, [x21, #0x8]
100957c44:     	ldr	x8, [x8, #0x30]
100957c48:     	mov	x0, x21
100957c4c:     	blr	x8
100957c50:     	cbz	x20, 0x100958094 <_impl_backend$services$custom_provider_documentation_service$$$function__2_analyze_bundle+0x2030>
100957c54:     	mov	x0, x20
100957c58:     	bl	0x100954fac <_CHECK_IF_TRUE>
100957c5c:     	cmp	w0, #0x1
100957c60:     	b.eq	0x100957f30 <_impl_backend$services$custom_provider_documentation_service$$$function__2_analyze_bundle+0x1ecc>
100957c64:     	cmn	w0, #0x1
100957c68:     	b.ne	0x100957f00 <_impl_backend$services$custom_provider_documentation_service$$$function__2_analyze_bundle+0x1e9c>
100957c6c:     	ldr	x9, [sp, #0x1e0]
100957c70:     	ldr	q0, [x9, #0x60]
100957c74:     	stur	q0, [x29, #-0xb0]
100957c78:     	ldr	x8, [x9, #0x70]
100957c7c:     	stur	x8, [x29, #-0xa0]
100957c80:     	stp	xzr, xzr, [x9, #0x68]
100957c84:     	str	xzr, [x9, #0x60]
100957c88:     	ldr	x8, [x20]
100957c8c:     	subs	x8, x8, #0x1
100957c90:     	str	x8, [x20]
100957c94:     	b.ne	0x100957ca8 <_impl_backend$services$custom_provider_documentation_service$$$function__2_analyze_bundle+0x1c44>
100957c98:     	ldr	x8, [x20, #0x8]
100957c9c:     	ldr	x8, [x8, #0x30]
100957ca0:     	mov	x0, x20
100957ca4:     	blr	x8
100957ca8:     	mov	x21, #0x0               ; =0
100957cac:     	mov	x3, #0x0                ; =0
100957cb0:     	stp	xzr, xzr, [sp, #0x1c0]
100957cb4:     	mov	x4, #0x0                ; =0
100957cb8:     	mov	x2, #0x0                ; =0
100957cbc:     	mov	x6, #0x0                ; =0
100957cc0:     	str	xzr, [sp, #0x1b8]
100957cc4:     	mov	x22, #0x0               ; =0
100957cc8:     	mov	x5, #0x0                ; =0
100957ccc:     	mov	x28, #0x0               ; =0
100957cd0:     	mov	x15, #0x0               ; =0
100957cd4:     	mov	x17, #0x0               ; =0
100957cd8:     	mov	x10, #0x0               ; =0
100957cdc:     	mov	x14, #0x0               ; =0
100957ce0:     	mov	x13, #0x0               ; =0
100957ce4:     	mov	x12, #0x0               ; =0
100957ce8:     	mov	x11, #0x0               ; =0
100957cec:     	b	0x1009580f4 <_impl_backend$services$custom_provider_documentation_service$$$function__2_analyze_bundle+0x2090>
100957cf0:     	mov	x21, #0x0               ; =0
100957cf4:     	mov	x3, #0x0                ; =0
100957cf8:     	stp	xzr, xzr, [sp, #0x1c0]
100957cfc:     	mov	x4, #0x0                ; =0
100957d00:     	mov	x2, #0x0                ; =0
100957d04:     	mov	x6, #0x0                ; =0
100957d08:     	str	xzr, [sp, #0x1b8]
100957d0c:     	mov	x22, #0x0               ; =0
100957d10:     	mov	x5, #0x0                ; =0
100957d14:     	mov	x28, #0x0               ; =0
100957d18:     	mov	x15, #0x0               ; =0
100957d1c:     	mov	x17, #0x0               ; =0
100957d20:     	mov	x10, #0x0               ; =0
100957d24:     	mov	x14, #0x0               ; =0
100957d28:     	mov	x13, #0x0               ; =0
100957d2c:     	mov	x12, #0x0               ; =0
100957d30:     	mov	x11, #0x0               ; =0
100957d34:     	mov	x16, #0x0               ; =0
100957d38:     	ldr	x9, [sp, #0x1e0]
100957d3c:     	ldr	q0, [x9, #0x60]
100957d40:     	stur	q0, [x29, #-0xb0]
100957d44:     	ldr	x8, [x9, #0x70]
100957d48:     	stur	x8, [x29, #-0xa0]
100957d4c:     	stp	xzr, xzr, [x9, #0x68]
100957d50:     	str	xzr, [x9, #0x60]
100957d54:     	mov	w1, #0x129              ; =297
100957d58:     	ldp	x27, x9, [sp, #0x140]
100957d5c:     	ldr	x0, [sp, #0x120]
100957d60:     	ldr	x20, [sp, #0x130]
100957d64:     	b	0x100956530 <_impl_backend$services$custom_provider_documentation_service$$$function__2_analyze_bundle+0x4cc>
100957d68:     	mov	x3, #0x0                ; =0
100957d6c:     	stp	xzr, xzr, [sp, #0x1c0]
100957d70:     	mov	x4, #0x0                ; =0
100957d74:     	mov	x2, #0x0                ; =0
100957d78:     	mov	x6, #0x0                ; =0
100957d7c:     	str	xzr, [sp, #0x1b8]
100957d80:     	mov	x22, #0x0               ; =0
100957d84:     	mov	x5, #0x0                ; =0
100957d88:     	mov	x28, #0x0               ; =0
100957d8c:     	mov	x15, #0x0               ; =0
100957d90:     	mov	x17, #0x0               ; =0
100957d94:     	mov	x10, #0x0               ; =0
100957d98:     	mov	x14, #0x0               ; =0
100957d9c:     	mov	x13, #0x0               ; =0
100957da0:     	mov	x12, #0x0               ; =0
100957da4:     	mov	x11, #0x0               ; =0
100957da8:     	ldr	q0, [x20, #0x60]
100957dac:     	stur	q0, [x29, #-0xb0]
100957db0:     	ldr	x8, [x20, #0x70]
100957db4:     	stur	x8, [x29, #-0xa0]
100957db8:     	stp	xzr, xzr, [x20, #0x68]
100957dbc:     	str	xzr, [x20, #0x60]
100957dc0:     	b	0x1009580f4 <_impl_backend$services$custom_provider_documentation_service$$$function__2_analyze_bundle+0x2090>
100957dc4:     	mov	x3, #0x0                ; =0
100957dc8:     	stp	xzr, xzr, [sp, #0x1c0]
100957dcc:     	mov	x4, #0x0                ; =0
100957dd0:     	mov	x2, #0x0                ; =0
100957dd4:     	mov	x6, #0x0                ; =0
100957dd8:     	str	xzr, [sp, #0x1b8]
100957ddc:     	mov	x22, #0x0               ; =0
100957de0:     	mov	x5, #0x0                ; =0
100957de4:     	mov	x28, #0x0               ; =0
100957de8:     	mov	x15, #0x0               ; =0
100957dec:     	mov	x17, #0x0               ; =0
100957df0:     	mov	x10, #0x0               ; =0
100957df4:     	mov	x14, #0x0               ; =0
100957df8:     	mov	x13, #0x0               ; =0
100957dfc:     	mov	x12, #0x0               ; =0
100957e00:     	mov	x11, #0x0               ; =0
100957e04:     	mov	x16, #0x0               ; =0
100957e08:     	ldr	x9, [sp, #0x1e0]
100957e0c:     	ldr	q0, [x9, #0x60]
100957e10:     	stur	q0, [x29, #-0xb0]
100957e14:     	ldr	x8, [x9, #0x70]
100957e18:     	stur	x8, [x29, #-0xa0]
100957e1c:     	stp	xzr, xzr, [x9, #0x68]
100957e20:     	str	xzr, [x9, #0x60]
100957e24:     	b	0x100957eac <_impl_backend$services$custom_provider_documentation_service$$$function__2_analyze_bundle+0x1e48>
100957e28:     	ldr	x9, [sp, #0x1e0]
100957e2c:     	ldr	q0, [x9, #0x60]
100957e30:     	stur	q0, [x29, #-0xb0]
100957e34:     	ldr	x8, [x9, #0x70]
100957e38:     	stur	x8, [x29, #-0xa0]
100957e3c:     	stp	xzr, xzr, [x9, #0x68]
100957e40:     	str	xzr, [x9, #0x60]
100957e44:     	ldr	x8, [x21]
100957e48:     	subs	x8, x8, #0x1
100957e4c:     	str	x8, [x21]
100957e50:     	b.ne	0x100957e64 <_impl_backend$services$custom_provider_documentation_service$$$function__2_analyze_bundle+0x1e00>
100957e54:     	ldr	x8, [x21, #0x8]
100957e58:     	ldr	x8, [x8, #0x30]
100957e5c:     	mov	x0, x21
100957e60:     	blr	x8
100957e64:     	mov	x21, #0x0               ; =0
100957e68:     	mov	x3, #0x0                ; =0
100957e6c:     	stp	xzr, xzr, [sp, #0x1c0]
100957e70:     	mov	x4, #0x0                ; =0
100957e74:     	mov	x2, #0x0                ; =0
100957e78:     	mov	x6, #0x0                ; =0
100957e7c:     	str	xzr, [sp, #0x1b8]
100957e80:     	mov	x22, #0x0               ; =0
100957e84:     	mov	x5, #0x0                ; =0
100957e88:     	mov	x28, #0x0               ; =0
100957e8c:     	mov	x15, #0x0               ; =0
100957e90:     	mov	x17, #0x0               ; =0
100957e94:     	mov	x10, #0x0               ; =0
100957e98:     	mov	x14, #0x0               ; =0
100957e9c:     	mov	x13, #0x0               ; =0
100957ea0:     	mov	x12, #0x0               ; =0
100957ea4:     	mov	x11, #0x0               ; =0
100957ea8:     	mov	x16, #0x0               ; =0
100957eac:     	mov	w1, #0x128              ; =296
100957eb0:     	mov	x20, x23
100957eb4:     	b	0x1009572fc <_impl_backend$services$custom_provider_documentation_service$$$function__2_analyze_bundle+0x1298>
100957eb8:     	ldr	x8, [x21]
100957ebc:     	subs	x8, x8, #0x1
100957ec0:     	str	x8, [x21]
100957ec4:     	b.ne	0x100957ed8 <_impl_backend$services$custom_provider_documentation_service$$$function__2_analyze_bundle+0x1e74>
100957ec8:     	ldr	x8, [x21, #0x8]
100957ecc:     	ldr	x8, [x8, #0x30]
100957ed0:     	mov	x0, x21
100957ed4:     	blr	x8
100957ed8:     	ldr	x8, [x23]
100957edc:     	add	x8, x8, #0x1
100957ee0:     	mov	x20, x23
100957ee4:     	ldr	x27, [sp, #0x140]
100957ee8:     	ldr	x26, [sp, #0x1e0]
100957eec:     	ldr	x28, [sp, #0x190]
100957ef0:     	subs	x8, x8, #0x1
100957ef4:     	str	x8, [x23]
100957ef8:     	b.ne	0x100957828 <_impl_backend$services$custom_provider_documentation_service$$$function__2_analyze_bundle+0x17c4>
100957efc:     	b	0x100957818 <_impl_backend$services$custom_provider_documentation_service$$$function__2_analyze_bundle+0x17b4>
100957f00:     	ldr	x8, [x20]
100957f04:     	subs	x8, x8, #0x1
100957f08:     	str	x8, [x20]
100957f0c:     	b.ne	0x100957f20 <_impl_backend$services$custom_provider_documentation_service$$$function__2_analyze_bundle+0x1ebc>
100957f10:     	ldr	x8, [x20, #0x8]
100957f14:     	ldr	x8, [x8, #0x30]
100957f18:     	mov	x0, x20
100957f1c:     	blr	x8
100957f20:     	ldr	x20, [sp, #0x148]
100957f24:     	ldr	x8, [x20]
100957f28:     	add	x8, x8, #0x1
100957f2c:     	str	x8, [x20]
100957f30:     	mov	x0, x20
100957f34:     	bl	0x10256f3f4 <_BUILTIN_UNICODE1>
100957f38:     	mov	x21, x0
100957f3c:     	ldr	x8, [x20]
100957f40:     	subs	x8, x8, #0x1
100957f44:     	str	x8, [x20]
100957f48:     	b.ne	0x100957f5c <_impl_backend$services$custom_provider_documentation_service$$$function__2_analyze_bundle+0x1ef8>
100957f4c:     	ldr	x8, [x20, #0x8]
100957f50:     	ldr	x8, [x8, #0x30]
100957f54:     	mov	x0, x20
100957f58:     	blr	x8
100957f5c:     	cbz	x21, 0x100958098 <_impl_backend$services$custom_provider_documentation_service$$$function__2_analyze_bundle+0x2034>
100957f60:     	ldr	x2, [x24, #0xd0]
100957f64:     	ldr	x0, [sp, #0x1e0]
100957f68:     	mov	x1, x21
100957f6c:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
100957f70:     	mov	x20, x0
100957f74:     	ldr	x8, [x21]
100957f78:     	subs	x8, x8, #0x1
100957f7c:     	str	x8, [x21]
100957f80:     	b.ne	0x100957f94 <_impl_backend$services$custom_provider_documentation_service$$$function__2_analyze_bundle+0x1f30>
100957f84:     	ldr	x8, [x21, #0x8]
100957f88:     	ldr	x8, [x8, #0x30]
100957f8c:     	mov	x0, x21
100957f90:     	blr	x8
100957f94:     	cbz	x20, 0x100958094 <_impl_backend$services$custom_provider_documentation_service$$$function__2_analyze_bundle+0x2030>
100957f98:     	mov	w8, #0x12a              ; =298
100957f9c:     	ldr	x9, [sp, #0x190]
100957fa0:     	str	w8, [x9, #0x28]
100957fa4:     	ldr	x0, [sp, #0x1e0]
100957fa8:     	mov	x1, x20
100957fac:     	bl	0x102569fa0 <_CALL_FUNCTION_NO_ARGS>
100957fb0:     	str	x0, [sp, #0x110]
100957fb4:     	ldr	x8, [x20]
100957fb8:     	subs	x8, x8, #0x1
100957fbc:     	str	x8, [x20]
100957fc0:     	b.ne	0x100957fd4 <_impl_backend$services$custom_provider_documentation_service$$$function__2_analyze_bundle+0x1f70>
100957fc4:     	ldr	x8, [x20, #0x8]
100957fc8:     	ldr	x8, [x8, #0x30]
100957fcc:     	mov	x0, x20
100957fd0:     	blr	x8
100957fd4:     	ldr	x8, [sp, #0x110]
100957fd8:     	cbz	x8, 0x100958094 <_impl_backend$services$custom_provider_documentation_service$$$function__2_analyze_bundle+0x2030>
100957fdc:     	bl	0x10095cd04 <_module_var_accessor_backend$services$custom_provider_documentation_service$compile_video_catalog>
100957fe0:     	cbz	x0, 0x100958f38 <_impl_backend$services$custom_provider_documentation_service$$$function__2_analyze_bundle+0x2ed4>
100957fe4:     	mov	x1, x0
100957fe8:     	mov	w8, #0x12b              ; =299
100957fec:     	ldr	x9, [sp, #0x190]
100957ff0:     	str	w8, [x9, #0x28]
100957ff4:     	ldp	x9, x8, [sp, #0x1d0]
100957ff8:     	stp	x9, x8, [x29, #-0x90]
100957ffc:     	ldr	x9, [sp, #0x130]
100958000:     	ldr	x8, [sp, #0x110]
100958004:     	stp	x9, x8, [x29, #-0x80]
100958008:     	ldp	x0, x8, [sp, #0x1e0]
10095800c:     	stur	x8, [x29, #-0x70]
100958010:     	sub	x2, x29, #0x90
100958014:     	bl	0x10256d69c <_CALL_FUNCTION_WITH_ARGS5>
100958018:     	str	x0, [sp, #0x188]
10095801c:     	cbz	x0, 0x10095810c <_impl_backend$services$custom_provider_documentation_service$$$function__2_analyze_bundle+0x20a8>
100958020:     	ldr	x0, [sp, #0x188]
100958024:     	bl	0x100954fac <_CHECK_IF_TRUE>
100958028:     	cbz	w0, 0x100958188 <_impl_backend$services$custom_provider_documentation_service$$$function__2_analyze_bundle+0x2124>
10095802c:     	cmn	w0, #0x1
100958030:     	b.ne	0x100958240 <_impl_backend$services$custom_provider_documentation_service$$$function__2_analyze_bundle+0x21dc>
100958034:     	mov	x21, #0x0               ; =0
100958038:     	mov	x3, #0x0                ; =0
10095803c:     	stp	xzr, xzr, [sp, #0x1c0]
100958040:     	mov	x4, #0x0                ; =0
100958044:     	mov	x2, #0x0                ; =0
100958048:     	mov	x6, #0x0                ; =0
10095804c:     	str	xzr, [sp, #0x1b8]
100958050:     	mov	x22, #0x0               ; =0
100958054:     	mov	x5, #0x0                ; =0
100958058:     	mov	x28, #0x0               ; =0
10095805c:     	mov	x15, #0x0               ; =0
100958060:     	mov	x17, #0x0               ; =0
100958064:     	mov	x10, #0x0               ; =0
100958068:     	mov	x14, #0x0               ; =0
10095806c:     	mov	x13, #0x0               ; =0
100958070:     	ldr	x9, [sp, #0x1e0]
100958074:     	ldr	q0, [x9, #0x60]
100958078:     	stur	q0, [x29, #-0xb0]
10095807c:     	ldr	x8, [x9, #0x70]
100958080:     	stur	x8, [x29, #-0xa0]
100958084:     	stp	xzr, xzr, [x9, #0x68]
100958088:     	str	xzr, [x9, #0x60]
10095808c:     	mov	w1, #0x12c              ; =300
100958090:     	b	0x1009588cc <_impl_backend$services$custom_provider_documentation_service$$$function__2_analyze_bundle+0x2868>
100958094:     	mov	x21, #0x0               ; =0
100958098:     	mov	x3, #0x0                ; =0
10095809c:     	stp	xzr, xzr, [sp, #0x1c0]
1009580a0:     	mov	x4, #0x0                ; =0
1009580a4:     	mov	x2, #0x0                ; =0
1009580a8:     	mov	x6, #0x0                ; =0
1009580ac:     	str	xzr, [sp, #0x1b8]
1009580b0:     	mov	x22, #0x0               ; =0
1009580b4:     	mov	x5, #0x0                ; =0
1009580b8:     	mov	x28, #0x0               ; =0
1009580bc:     	mov	x15, #0x0               ; =0
1009580c0:     	mov	x17, #0x0               ; =0
1009580c4:     	mov	x10, #0x0               ; =0
1009580c8:     	mov	x14, #0x0               ; =0
1009580cc:     	mov	x13, #0x0               ; =0
1009580d0:     	mov	x12, #0x0               ; =0
1009580d4:     	mov	x11, #0x0               ; =0
1009580d8:     	ldr	x9, [sp, #0x1e0]
1009580dc:     	ldr	q0, [x9, #0x60]
1009580e0:     	stur	q0, [x29, #-0xb0]
1009580e4:     	ldr	x8, [x9, #0x70]
1009580e8:     	stur	x8, [x29, #-0xa0]
1009580ec:     	stp	xzr, xzr, [x9, #0x68]
1009580f0:     	str	xzr, [x9, #0x60]
1009580f4:     	mov	w1, #0x12a              ; =298
1009580f8:     	ldp	x27, x9, [sp, #0x140]
1009580fc:     	ldr	x0, [sp, #0x120]
100958100:     	ldr	x20, [sp, #0x130]
100958104:     	mov	x16, x26
100958108:     	b	0x100956530 <_impl_backend$services$custom_provider_documentation_service$$$function__2_analyze_bundle+0x4cc>
10095810c:     	mov	x21, #0x0               ; =0
100958110:     	mov	x3, #0x0                ; =0
100958114:     	stp	xzr, xzr, [sp, #0x1c0]
100958118:     	mov	x4, #0x0                ; =0
10095811c:     	mov	x2, #0x0                ; =0
100958120:     	mov	x6, #0x0                ; =0
100958124:     	str	xzr, [sp, #0x1b8]
100958128:     	mov	x22, #0x0               ; =0
10095812c:     	mov	x5, #0x0                ; =0
100958130:     	mov	x28, #0x0               ; =0
100958134:     	mov	x15, #0x0               ; =0
100958138:     	mov	x17, #0x0               ; =0
10095813c:     	mov	x10, #0x0               ; =0
100958140:     	mov	x14, #0x0               ; =0
100958144:     	mov	x13, #0x0               ; =0
100958148:     	mov	x12, #0x0               ; =0
10095814c:     	ldr	x9, [sp, #0x1e0]
100958150:     	ldr	q0, [x9, #0x60]
100958154:     	stur	q0, [x29, #-0xb0]
100958158:     	ldr	x8, [x9, #0x70]
10095815c:     	stur	x8, [x29, #-0xa0]
100958160:     	stp	xzr, xzr, [x9, #0x68]
100958164:     	str	xzr, [x9, #0x60]
100958168:     	mov	w1, #0x12b              ; =299
10095816c:     	ldp	x27, x9, [sp, #0x140]
100958170:     	ldr	x0, [sp, #0x120]
100958174:     	ldr	x20, [sp, #0x130]
100958178:     	ldr	x11, [sp, #0x110]
10095817c:     	mov	x16, x26
100958180:     	b	0x100956530 <_impl_backend$services$custom_provider_documentation_service$$$function__2_analyze_bundle+0x4cc>
100958184:     	bl	0x1025930f0 <dyld_stub_binder+0x1025930f0>
100958188:     	bl	0x10095ce28 <_module_var_accessor_backend$services$custom_provider_documentation_service$compile_image_catalog>
10095818c:     	cbz	x0, 0x10095992c <_impl_backend$services$custom_provider_documentation_service$$$function__2_analyze_bundle+0x38c8>
100958190:     	mov	x1, x0
100958194:     	mov	w8, #0x12e              ; =302
100958198:     	ldr	x9, [sp, #0x190]
10095819c:     	str	w8, [x9, #0x28]
1009581a0:     	ldp	x9, x8, [sp, #0x1d0]
1009581a4:     	stp	x9, x8, [x29, #-0x90]
1009581a8:     	ldp	x0, x9, [sp, #0x1e0]
1009581ac:     	ldr	x8, [sp, #0x110]
1009581b0:     	stp	x9, x8, [x29, #-0x80]
1009581b4:     	sub	x2, x29, #0x90
1009581b8:     	bl	0x10256cfac <_CALL_FUNCTION_WITH_ARGS4>
1009581bc:     	str	x0, [sp, #0x128]
1009581c0:     	cbz	x0, 0x100958870 <_impl_backend$services$custom_provider_documentation_service$$$function__2_analyze_bundle+0x280c>
1009581c4:     	ldr	x0, [sp, #0x128]
1009581c8:     	bl	0x100954fac <_CHECK_IF_TRUE>
1009581cc:     	cbz	w0, 0x1009588e8 <_impl_backend$services$custom_provider_documentation_service$$$function__2_analyze_bundle+0x2884>
1009581d0:     	cmn	w0, #0x1
1009581d4:     	b.ne	0x100958984 <_impl_backend$services$custom_provider_documentation_service$$$function__2_analyze_bundle+0x2920>
1009581d8:     	mov	x21, #0x0               ; =0
1009581dc:     	mov	x3, #0x0                ; =0
1009581e0:     	stp	xzr, xzr, [sp, #0x1c0]
1009581e4:     	mov	x4, #0x0                ; =0
1009581e8:     	mov	x2, #0x0                ; =0
1009581ec:     	mov	x6, #0x0                ; =0
1009581f0:     	str	xzr, [sp, #0x1b8]
1009581f4:     	mov	x22, #0x0               ; =0
1009581f8:     	mov	x5, #0x0                ; =0
1009581fc:     	mov	x28, #0x0               ; =0
100958200:     	mov	x15, #0x0               ; =0
100958204:     	mov	x17, #0x0               ; =0
100958208:     	mov	x10, #0x0               ; =0
10095820c:     	mov	x14, #0x0               ; =0
100958210:     	ldr	x9, [sp, #0x1e0]
100958214:     	ldr	q0, [x9, #0x60]
100958218:     	stur	q0, [x29, #-0xb0]
10095821c:     	ldr	x8, [x9, #0x70]
100958220:     	stur	x8, [x29, #-0xa0]
100958224:     	stp	xzr, xzr, [x9, #0x68]
100958228:     	str	xzr, [x9, #0x60]
10095822c:     	mov	w1, #0x12f              ; =303
100958230:     	ldp	x27, x9, [sp, #0x140]
100958234:     	ldr	x0, [sp, #0x120]
100958238:     	ldr	x20, [sp, #0x130]
10095823c:     	b	0x100958df0 <_impl_backend$services$custom_provider_documentation_service$$$function__2_analyze_bundle+0x2d8c>
100958240:     	mov	x21, #0x0               ; =0
100958244:     	stp	xzr, xzr, [sp, #0x168]
100958248:     	stp	xzr, xzr, [sp, #0x1c0]
10095824c:     	stp	xzr, xzr, [sp, #0x150]
100958250:     	str	xzr, [sp, #0x160]
100958254:     	str	xzr, [sp, #0x1b8]
100958258:     	mov	x24, #0x0               ; =0
10095825c:     	mov	x25, #0x0               ; =0
100958260:     	mov	x28, #0x0               ; =0
100958264:     	stp	xzr, xzr, [sp, #0x178]
100958268:     	str	xzr, [sp, #0x108]
10095826c:     	str	xzr, [sp, #0x128]
100958270:     	ldr	x23, [sp, #0x188]
100958274:     	ldr	x8, [x23]
100958278:     	add	x8, x8, #0x1
10095827c:     	str	x8, [x23]
100958280:     	ldr	x8, [sp, #0x1e0]
100958284:     	ldr	x0, [x8, #0x38]
100958288:     	bl	0x10095579c <_popFrameStack>
10095828c:     	ldr	x9, [sp, #0x148]
100958290:     	ldr	x8, [x9]
100958294:     	subs	x8, x8, #0x1
100958298:     	str	x8, [x9]
10095829c:     	b.eq	0x1009582f4 <_impl_backend$services$custom_provider_documentation_service$$$function__2_analyze_bundle+0x2290>
1009582a0:     	ldr	x9, [sp, #0x140]
1009582a4:     	ldr	x8, [x9]
1009582a8:     	subs	x8, x8, #0x1
1009582ac:     	str	x8, [x9]
1009582b0:     	b.eq	0x100958318 <_impl_backend$services$custom_provider_documentation_service$$$function__2_analyze_bundle+0x22b4>
1009582b4:     	ldr	x9, [sp, #0x120]
1009582b8:     	ldr	x8, [x9]
1009582bc:     	subs	x8, x8, #0x1
1009582c0:     	str	x8, [x9]
1009582c4:     	b.eq	0x100958360 <_impl_backend$services$custom_provider_documentation_service$$$function__2_analyze_bundle+0x22fc>
1009582c8:     	ldr	x8, [x19]
1009582cc:     	subs	x8, x8, #0x1
1009582d0:     	str	x8, [x19]
1009582d4:     	b.eq	0x1009583a4 <_impl_backend$services$custom_provider_documentation_service$$$function__2_analyze_bundle+0x2340>
1009582d8:     	ldr	x9, [sp, #0x130]
1009582dc:     	ldr	x8, [x9]
1009582e0:     	subs	x8, x8, #0x1
1009582e4:     	str	x8, [x9]
1009582e8:     	b.eq	0x1009583c8 <_impl_backend$services$custom_provider_documentation_service$$$function__2_analyze_bundle+0x2364>
1009582ec:     	cbnz	x26, 0x1009583dc <_impl_backend$services$custom_provider_documentation_service$$$function__2_analyze_bundle+0x2378>
1009582f0:     	b	0x1009583fc <_impl_backend$services$custom_provider_documentation_service$$$function__2_analyze_bundle+0x2398>
1009582f4:     	ldr	x0, [sp, #0x148]
1009582f8:     	ldr	x8, [x0, #0x8]
1009582fc:     	ldr	x8, [x8, #0x30]
100958300:     	blr	x8
100958304:     	ldr	x9, [sp, #0x140]
100958308:     	ldr	x8, [x9]
10095830c:     	subs	x8, x8, #0x1
100958310:     	str	x8, [x9]
100958314:     	b.ne	0x1009582b4 <_impl_backend$services$custom_provider_documentation_service$$$function__2_analyze_bundle+0x2250>
100958318:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
10095831c:     	ldr	x8, [x8, #0x380]
100958320:     	add	x8, x8, #0x8
100958324:     	adrp	x9, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100958328:     	ldr	x9, [x9, #0x3a0]
10095832c:     	add	x9, x9, #0x8
100958330:     	ldr	w10, [sp, #0x138]
100958334:     	cmp	w10, #0x0
100958338:     	csel	x8, x8, x9, eq
10095833c:     	ldr	x8, [x8]
100958340:     	ldr	x8, [x8, #0x30]
100958344:     	ldr	x0, [sp, #0x140]
100958348:     	blr	x8
10095834c:     	ldr	x9, [sp, #0x120]
100958350:     	ldr	x8, [x9]
100958354:     	subs	x8, x8, #0x1
100958358:     	str	x8, [x9]
10095835c:     	b.ne	0x1009582c8 <_impl_backend$services$custom_provider_documentation_service$$$function__2_analyze_bundle+0x2264>
100958360:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100958364:     	ldr	x8, [x8, #0x380]
100958368:     	add	x8, x8, #0x8
10095836c:     	adrp	x9, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100958370:     	ldr	x9, [x9, #0x3a0]
100958374:     	add	x9, x9, #0x8
100958378:     	ldr	w10, [sp, #0x11c]
10095837c:     	cmp	w10, #0x0
100958380:     	csel	x8, x8, x9, eq
100958384:     	ldr	x8, [x8]
100958388:     	ldr	x8, [x8, #0x30]
10095838c:     	ldr	x0, [sp, #0x120]
100958390:     	blr	x8
100958394:     	ldr	x8, [x19]
100958398:     	subs	x8, x8, #0x1
10095839c:     	str	x8, [x19]
1009583a0:     	b.ne	0x1009582d8 <_impl_backend$services$custom_provider_documentation_service$$$function__2_analyze_bundle+0x2274>
1009583a4:     	mov	x0, x19
1009583a8:     	ldr	x8, [x19, #0x8]
1009583ac:     	ldr	x8, [x8, #0x30]
1009583b0:     	blr	x8
1009583b4:     	ldr	x9, [sp, #0x130]
1009583b8:     	ldr	x8, [x9]
1009583bc:     	subs	x8, x8, #0x1
1009583c0:     	str	x8, [x9]
1009583c4:     	b.ne	0x1009582ec <_impl_backend$services$custom_provider_documentation_service$$$function__2_analyze_bundle+0x2288>
1009583c8:     	ldr	x0, [sp, #0x130]
1009583cc:     	ldr	x8, [x0, #0x8]
1009583d0:     	ldr	x8, [x8, #0x30]
1009583d4:     	blr	x8
1009583d8:     	cbz	x26, 0x1009583fc <_impl_backend$services$custom_provider_documentation_service$$$function__2_analyze_bundle+0x2398>
1009583dc:     	ldr	x8, [x26]
1009583e0:     	subs	x8, x8, #0x1
1009583e4:     	str	x8, [x26]
1009583e8:     	b.ne	0x1009583fc <_impl_backend$services$custom_provider_documentation_service$$$function__2_analyze_bundle+0x2398>
1009583ec:     	ldr	x8, [x26, #0x8]
1009583f0:     	ldr	x8, [x8, #0x30]
1009583f4:     	mov	x0, x26
1009583f8:     	blr	x8
1009583fc:     	ldr	x9, [sp, #0x110]
100958400:     	ldr	x8, [x9]
100958404:     	subs	x8, x8, #0x1
100958408:     	str	x8, [x9]
10095840c:     	b.eq	0x100958430 <_impl_backend$services$custom_provider_documentation_service$$$function__2_analyze_bundle+0x23cc>
100958410:     	ldr	x9, [sp, #0x188]
100958414:     	ldr	x8, [x9]
100958418:     	subs	x8, x8, #0x1
10095841c:     	str	x8, [x9]
100958420:     	b.eq	0x100958454 <_impl_backend$services$custom_provider_documentation_service$$$function__2_analyze_bundle+0x23f0>
100958424:     	ldr	x8, [sp, #0x128]
100958428:     	cbnz	x8, 0x10095846c <_impl_backend$services$custom_provider_documentation_service$$$function__2_analyze_bundle+0x2408>
10095842c:     	b	0x100958490 <_impl_backend$services$custom_provider_documentation_service$$$function__2_analyze_bundle+0x242c>
100958430:     	ldr	x0, [sp, #0x110]
100958434:     	ldr	x8, [x0, #0x8]
100958438:     	ldr	x8, [x8, #0x30]
10095843c:     	blr	x8
100958440:     	ldr	x9, [sp, #0x188]
100958444:     	ldr	x8, [x9]
100958448:     	subs	x8, x8, #0x1
10095844c:     	str	x8, [x9]
100958450:     	b.ne	0x100958424 <_impl_backend$services$custom_provider_documentation_service$$$function__2_analyze_bundle+0x23c0>
100958454:     	ldr	x0, [sp, #0x188]
100958458:     	ldr	x8, [x0, #0x8]
10095845c:     	ldr	x8, [x8, #0x30]
100958460:     	blr	x8
100958464:     	ldr	x8, [sp, #0x128]
100958468:     	cbz	x8, 0x100958490 <_impl_backend$services$custom_provider_documentation_service$$$function__2_analyze_bundle+0x242c>
10095846c:     	ldr	x9, [sp, #0x128]
100958470:     	ldr	x8, [x9]
100958474:     	subs	x8, x8, #0x1
100958478:     	str	x8, [x9]
10095847c:     	b.ne	0x100958490 <_impl_backend$services$custom_provider_documentation_service$$$function__2_analyze_bundle+0x242c>
100958480:     	ldr	x0, [sp, #0x128]
100958484:     	ldr	x8, [x0, #0x8]
100958488:     	ldr	x8, [x8, #0x30]
10095848c:     	blr	x8
100958490:     	ldr	x8, [sp, #0x180]
100958494:     	cbz	x8, 0x1009584bc <_impl_backend$services$custom_provider_documentation_service$$$function__2_analyze_bundle+0x2458>
100958498:     	ldr	x9, [sp, #0x180]
10095849c:     	ldr	x8, [x9]
1009584a0:     	subs	x8, x8, #0x1
1009584a4:     	str	x8, [x9]
1009584a8:     	b.ne	0x1009584bc <_impl_backend$services$custom_provider_documentation_service$$$function__2_analyze_bundle+0x2458>
1009584ac:     	ldr	x0, [sp, #0x180]
1009584b0:     	ldr	x8, [x0, #0x8]
1009584b4:     	ldr	x8, [x8, #0x30]
1009584b8:     	blr	x8
1009584bc:     	ldr	x8, [sp, #0x108]
1009584c0:     	cbz	x8, 0x1009584e8 <_impl_backend$services$custom_provider_documentation_service$$$function__2_analyze_bundle+0x2484>
1009584c4:     	ldr	x9, [sp, #0x108]
1009584c8:     	ldr	x8, [x9]
1009584cc:     	subs	x8, x8, #0x1
1009584d0:     	str	x8, [x9]
1009584d4:     	b.ne	0x1009584e8 <_impl_backend$services$custom_provider_documentation_service$$$function__2_analyze_bundle+0x2484>
1009584d8:     	ldr	x0, [sp, #0x108]
1009584dc:     	ldr	x8, [x0, #0x8]
1009584e0:     	ldr	x8, [x8, #0x30]
1009584e4:     	blr	x8
1009584e8:     	ldr	x8, [sp, #0x178]
1009584ec:     	cbz	x8, 0x100958514 <_impl_backend$services$custom_provider_documentation_service$$$function__2_analyze_bundle+0x24b0>
1009584f0:     	ldr	x9, [sp, #0x178]
1009584f4:     	ldr	x8, [x9]
1009584f8:     	subs	x8, x8, #0x1
1009584fc:     	str	x8, [x9]
100958500:     	b.ne	0x100958514 <_impl_backend$services$custom_provider_documentation_service$$$function__2_analyze_bundle+0x24b0>
100958504:     	ldr	x0, [sp, #0x178]
100958508:     	ldr	x8, [x0, #0x8]
10095850c:     	ldr	x8, [x8, #0x30]
100958510:     	blr	x8
100958514:     	ldr	x8, [sp, #0x168]
100958518:     	cbz	x8, 0x100958540 <_impl_backend$services$custom_provider_documentation_service$$$function__2_analyze_bundle+0x24dc>
10095851c:     	ldr	x9, [sp, #0x168]
100958520:     	ldr	x8, [x9]
100958524:     	subs	x8, x8, #0x1
100958528:     	str	x8, [x9]
10095852c:     	b.ne	0x100958540 <_impl_backend$services$custom_provider_documentation_service$$$function__2_analyze_bundle+0x24dc>
100958530:     	ldr	x0, [sp, #0x168]
100958534:     	ldr	x8, [x0, #0x8]
100958538:     	ldr	x8, [x8, #0x30]
10095853c:     	blr	x8
100958540:     	cbz	x28, 0x100958564 <_impl_backend$services$custom_provider_documentation_service$$$function__2_analyze_bundle+0x2500>
100958544:     	ldr	x8, [x28]
100958548:     	subs	x8, x8, #0x1
10095854c:     	str	x8, [x28]
100958550:     	b.ne	0x100958564 <_impl_backend$services$custom_provider_documentation_service$$$function__2_analyze_bundle+0x2500>
100958554:     	ldr	x8, [x28, #0x8]
100958558:     	ldr	x8, [x8, #0x30]
10095855c:     	mov	x0, x28
100958560:     	blr	x8
100958564:     	cbz	x25, 0x100958588 <_impl_backend$services$custom_provider_documentation_service$$$function__2_analyze_bundle+0x2524>
100958568:     	ldr	x8, [x25]
10095856c:     	subs	x8, x8, #0x1
100958570:     	str	x8, [x25]
100958574:     	b.ne	0x100958588 <_impl_backend$services$custom_provider_documentation_service$$$function__2_analyze_bundle+0x2524>
100958578:     	ldr	x8, [x25, #0x8]
10095857c:     	ldr	x8, [x8, #0x30]
100958580:     	mov	x0, x25
100958584:     	blr	x8
100958588:     	cbz	x24, 0x1009585ac <_impl_backend$services$custom_provider_documentation_service$$$function__2_analyze_bundle+0x2548>
10095858c:     	ldr	x8, [x24]
100958590:     	subs	x8, x8, #0x1
100958594:     	str	x8, [x24]
100958598:     	b.ne	0x1009585ac <_impl_backend$services$custom_provider_documentation_service$$$function__2_analyze_bundle+0x2548>
10095859c:     	ldr	x8, [x24, #0x8]
1009585a0:     	ldr	x8, [x8, #0x30]
1009585a4:     	mov	x0, x24
1009585a8:     	blr	x8
1009585ac:     	ldr	x8, [sp, #0x1b8]
1009585b0:     	cbz	x8, 0x1009585d8 <_impl_backend$services$custom_provider_documentation_service$$$function__2_analyze_bundle+0x2574>
1009585b4:     	ldr	x9, [sp, #0x1b8]
1009585b8:     	ldr	x8, [x9]
1009585bc:     	subs	x8, x8, #0x1
1009585c0:     	str	x8, [x9]
1009585c4:     	b.ne	0x1009585d8 <_impl_backend$services$custom_provider_documentation_service$$$function__2_analyze_bundle+0x2574>
1009585c8:     	ldr	x0, [sp, #0x1b8]
1009585cc:     	ldr	x8, [x0, #0x8]
1009585d0:     	ldr	x8, [x8, #0x30]
1009585d4:     	blr	x8
1009585d8:     	ldr	x8, [sp, #0x1c0]
1009585dc:     	cbz	x8, 0x100958604 <_impl_backend$services$custom_provider_documentation_service$$$function__2_analyze_bundle+0x25a0>
1009585e0:     	ldr	x9, [sp, #0x1c0]
1009585e4:     	ldr	x8, [x9]
1009585e8:     	subs	x8, x8, #0x1
1009585ec:     	str	x8, [x9]
1009585f0:     	b.ne	0x100958604 <_impl_backend$services$custom_provider_documentation_service$$$function__2_analyze_bundle+0x25a0>
1009585f4:     	ldr	x0, [sp, #0x1c0]
1009585f8:     	ldr	x8, [x0, #0x8]
1009585fc:     	ldr	x8, [x8, #0x30]
100958600:     	blr	x8
100958604:     	ldr	x8, [sp, #0x160]
100958608:     	cbz	x8, 0x100958630 <_impl_backend$services$custom_provider_documentation_service$$$function__2_analyze_bundle+0x25cc>
10095860c:     	ldr	x9, [sp, #0x160]
100958610:     	ldr	x8, [x9]
100958614:     	subs	x8, x8, #0x1
100958618:     	str	x8, [x9]
10095861c:     	b.ne	0x100958630 <_impl_backend$services$custom_provider_documentation_service$$$function__2_analyze_bundle+0x25cc>
100958620:     	ldr	x0, [sp, #0x160]
100958624:     	ldr	x8, [x0, #0x8]
100958628:     	ldr	x8, [x8, #0x30]
10095862c:     	blr	x8
100958630:     	ldr	x8, [sp, #0x158]
100958634:     	cbz	x8, 0x10095865c <_impl_backend$services$custom_provider_documentation_service$$$function__2_analyze_bundle+0x25f8>
100958638:     	ldr	x9, [sp, #0x158]
10095863c:     	ldr	x8, [x9]
100958640:     	subs	x8, x8, #0x1
100958644:     	str	x8, [x9]
100958648:     	b.ne	0x10095865c <_impl_backend$services$custom_provider_documentation_service$$$function__2_analyze_bundle+0x25f8>
10095864c:     	ldr	x0, [sp, #0x158]
100958650:     	ldr	x8, [x0, #0x8]
100958654:     	ldr	x8, [x8, #0x30]
100958658:     	blr	x8
10095865c:     	ldr	x8, [sp, #0x150]
100958660:     	cbz	x8, 0x100958688 <_impl_backend$services$custom_provider_documentation_service$$$function__2_analyze_bundle+0x2624>
100958664:     	ldr	x9, [sp, #0x150]
100958668:     	ldr	x8, [x9]
10095866c:     	subs	x8, x8, #0x1
100958670:     	str	x8, [x9]
100958674:     	b.ne	0x100958688 <_impl_backend$services$custom_provider_documentation_service$$$function__2_analyze_bundle+0x2624>
100958678:     	ldr	x0, [sp, #0x150]
10095867c:     	ldr	x8, [x0, #0x8]
100958680:     	ldr	x8, [x8, #0x30]
100958684:     	blr	x8
100958688:     	ldr	x8, [sp, #0x1c8]
10095868c:     	cbz	x8, 0x1009586b4 <_impl_backend$services$custom_provider_documentation_service$$$function__2_analyze_bundle+0x2650>
100958690:     	ldr	x9, [sp, #0x1c8]
100958694:     	ldr	x8, [x9]
100958698:     	subs	x8, x8, #0x1
10095869c:     	str	x8, [x9]
1009586a0:     	b.ne	0x1009586b4 <_impl_backend$services$custom_provider_documentation_service$$$function__2_analyze_bundle+0x2650>
1009586a4:     	ldr	x0, [sp, #0x1c8]
1009586a8:     	ldr	x8, [x0, #0x8]
1009586ac:     	ldr	x8, [x8, #0x30]
1009586b0:     	blr	x8
1009586b4:     	ldr	x8, [sp, #0x170]
1009586b8:     	cbz	x8, 0x1009586e0 <_impl_backend$services$custom_provider_documentation_service$$$function__2_analyze_bundle+0x267c>
1009586bc:     	ldr	x9, [sp, #0x170]
1009586c0:     	ldr	x8, [x9]
1009586c4:     	subs	x8, x8, #0x1
1009586c8:     	str	x8, [x9]
1009586cc:     	b.ne	0x1009586e0 <_impl_backend$services$custom_provider_documentation_service$$$function__2_analyze_bundle+0x267c>
1009586d0:     	ldr	x0, [sp, #0x170]
1009586d4:     	ldr	x8, [x0, #0x8]
1009586d8:     	ldr	x8, [x8, #0x30]
1009586dc:     	blr	x8
1009586e0:     	cbz	x21, 0x100958704 <_impl_backend$services$custom_provider_documentation_service$$$function__2_analyze_bundle+0x26a0>
1009586e4:     	ldr	x8, [x21]
1009586e8:     	subs	x8, x8, #0x1
1009586ec:     	str	x8, [x21]
1009586f0:     	b.ne	0x100958704 <_impl_backend$services$custom_provider_documentation_service$$$function__2_analyze_bundle+0x26a0>
1009586f4:     	ldr	x8, [x21, #0x8]
1009586f8:     	ldr	x8, [x8, #0x30]
1009586fc:     	mov	x0, x21
100958700:     	blr	x8
100958704:     	ldr	x9, [sp, #0x1d0]
100958708:     	ldr	x8, [x9]
10095870c:     	subs	x8, x8, #0x1
100958710:     	str	x8, [x9]
100958714:     	b.eq	0x100958794 <_impl_backend$services$custom_provider_documentation_service$$$function__2_analyze_bundle+0x2730>
100958718:     	ldr	x9, [sp, #0x1d8]
10095871c:     	ldr	x8, [x9]
100958720:     	subs	x8, x8, #0x1
100958724:     	str	x8, [x9]
100958728:     	b.eq	0x1009587b8 <_impl_backend$services$custom_provider_documentation_service$$$function__2_analyze_bundle+0x2754>
10095872c:     	ldr	x9, [sp, #0x1a8]
100958730:     	ldr	x8, [x9]
100958734:     	subs	x8, x8, #0x1
100958738:     	str	x8, [x9]
10095873c:     	b.eq	0x1009587dc <_impl_backend$services$custom_provider_documentation_service$$$function__2_analyze_bundle+0x2778>
100958740:     	ldr	x9, [sp, #0x198]
100958744:     	ldr	x8, [x9]
100958748:     	subs	x8, x8, #0x1
10095874c:     	str	x8, [x9]
100958750:     	b.eq	0x100958800 <_impl_backend$services$custom_provider_documentation_service$$$function__2_analyze_bundle+0x279c>
100958754:     	ldr	x9, [sp, #0x1a0]
100958758:     	ldr	x8, [x9]
10095875c:     	subs	x8, x8, #0x1
100958760:     	str	x8, [x9]
100958764:     	b.eq	0x100958824 <_impl_backend$services$custom_provider_documentation_service$$$function__2_analyze_bundle+0x27c0>
100958768:     	ldr	x9, [sp, #0x1b0]
10095876c:     	ldr	x8, [x9]
100958770:     	subs	x8, x8, #0x1
100958774:     	str	x8, [x9]
100958778:     	b.eq	0x100958848 <_impl_backend$services$custom_provider_documentation_service$$$function__2_analyze_bundle+0x27e4>
10095877c:     	ldr	x19, [sp, #0x1e8]
100958780:     	ldr	x8, [x19]
100958784:     	subs	x8, x8, #0x1
100958788:     	str	x8, [x19]
10095878c:     	b.ne	0x100956c34 <_impl_backend$services$custom_provider_documentation_service$$$function__2_analyze_bundle+0xbd0>
100958790:     	b	0x100956c24 <_impl_backend$services$custom_provider_documentation_service$$$function__2_analyze_bundle+0xbc0>
100958794:     	ldr	x0, [sp, #0x1d0]
100958798:     	ldr	x8, [x0, #0x8]
10095879c:     	ldr	x8, [x8, #0x30]
1009587a0:     	blr	x8
1009587a4:     	ldr	x9, [sp, #0x1d8]
1009587a8:     	ldr	x8, [x9]
1009587ac:     	subs	x8, x8, #0x1
1009587b0:     	str	x8, [x9]
1009587b4:     	b.ne	0x10095872c <_impl_backend$services$custom_provider_documentation_service$$$function__2_analyze_bundle+0x26c8>
1009587b8:     	ldr	x0, [sp, #0x1d8]
1009587bc:     	ldr	x8, [x0, #0x8]
1009587c0:     	ldr	x8, [x8, #0x30]
1009587c4:     	blr	x8
1009587c8:     	ldr	x9, [sp, #0x1a8]
1009587cc:     	ldr	x8, [x9]
1009587d0:     	subs	x8, x8, #0x1
1009587d4:     	str	x8, [x9]
1009587d8:     	b.ne	0x100958740 <_impl_backend$services$custom_provider_documentation_service$$$function__2_analyze_bundle+0x26dc>
1009587dc:     	ldr	x0, [sp, #0x1a8]
1009587e0:     	ldr	x8, [x0, #0x8]
1009587e4:     	ldr	x8, [x8, #0x30]
1009587e8:     	blr	x8
1009587ec:     	ldr	x9, [sp, #0x198]
1009587f0:     	ldr	x8, [x9]
1009587f4:     	subs	x8, x8, #0x1
1009587f8:     	str	x8, [x9]
1009587fc:     	b.ne	0x100958754 <_impl_backend$services$custom_provider_documentation_service$$$function__2_analyze_bundle+0x26f0>
100958800:     	mov	x0, x9
100958804:     	ldr	x8, [x9, #0x8]
100958808:     	ldr	x8, [x8, #0x30]
10095880c:     	blr	x8
100958810:     	ldr	x9, [sp, #0x1a0]
100958814:     	ldr	x8, [x9]
100958818:     	subs	x8, x8, #0x1
10095881c:     	str	x8, [x9]
100958820:     	b.ne	0x100958768 <_impl_backend$services$custom_provider_documentation_service$$$function__2_analyze_bundle+0x2704>
100958824:     	mov	x0, x9
100958828:     	ldr	x8, [x9, #0x8]
10095882c:     	ldr	x8, [x8, #0x30]
100958830:     	blr	x8
100958834:     	ldr	x9, [sp, #0x1b0]
100958838:     	ldr	x8, [x9]
10095883c:     	subs	x8, x8, #0x1
100958840:     	str	x8, [x9]
100958844:     	b.ne	0x10095877c <_impl_backend$services$custom_provider_documentation_service$$$function__2_analyze_bundle+0x2718>
100958848:     	ldr	x0, [sp, #0x1b0]
10095884c:     	ldr	x8, [x0, #0x8]
100958850:     	ldr	x8, [x8, #0x30]
100958854:     	blr	x8
100958858:     	ldr	x19, [sp, #0x1e8]
10095885c:     	ldr	x8, [x19]
100958860:     	subs	x8, x8, #0x1
100958864:     	str	x8, [x19]
100958868:     	b.ne	0x100956c34 <_impl_backend$services$custom_provider_documentation_service$$$function__2_analyze_bundle+0xbd0>
10095886c:     	b	0x100956c24 <_impl_backend$services$custom_provider_documentation_service$$$function__2_analyze_bundle+0xbc0>
100958870:     	mov	x21, #0x0               ; =0
100958874:     	mov	x3, #0x0                ; =0
100958878:     	stp	xzr, xzr, [sp, #0x1c0]
10095887c:     	mov	x4, #0x0                ; =0
100958880:     	mov	x2, #0x0                ; =0
100958884:     	mov	x6, #0x0                ; =0
100958888:     	str	xzr, [sp, #0x1b8]
10095888c:     	mov	x22, #0x0               ; =0
100958890:     	mov	x5, #0x0                ; =0
100958894:     	mov	x28, #0x0               ; =0
100958898:     	mov	x15, #0x0               ; =0
10095889c:     	mov	x17, #0x0               ; =0
1009588a0:     	mov	x10, #0x0               ; =0
1009588a4:     	mov	x14, #0x0               ; =0
1009588a8:     	mov	x13, #0x0               ; =0
1009588ac:     	ldr	x9, [sp, #0x1e0]
1009588b0:     	ldr	q0, [x9, #0x60]
1009588b4:     	stur	q0, [x29, #-0xb0]
1009588b8:     	ldr	x8, [x9, #0x70]
1009588bc:     	stur	x8, [x29, #-0xa0]
1009588c0:     	stp	xzr, xzr, [x9, #0x68]
1009588c4:     	str	xzr, [x9, #0x60]
1009588c8:     	mov	w1, #0x12e              ; =302
1009588cc:     	ldp	x27, x9, [sp, #0x140]
1009588d0:     	ldr	x0, [sp, #0x120]
1009588d4:     	ldr	x20, [sp, #0x130]
1009588d8:     	ldr	x11, [sp, #0x110]
1009588dc:     	ldr	x12, [sp, #0x188]
1009588e0:     	mov	x16, x26
1009588e4:     	b	0x100956530 <_impl_backend$services$custom_provider_documentation_service$$$function__2_analyze_bundle+0x4cc>
1009588e8:     	adrp	x9, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
1009588ec:     	ldr	x9, [x9, #0x388]
1009588f0:     	ldr	x8, [x9]
1009588f4:     	add	x8, x8, #0x1
1009588f8:     	str	x9, [sp, #0x170]
1009588fc:     	str	x8, [x9]
100958900:     	ldr	x9, [x25, #0x48]
100958904:     	ldr	x8, [x9]
100958908:     	add	x8, x8, #0x1
10095890c:     	str	x9, [sp, #0x108]
100958910:     	str	x8, [x9]
100958914:     	ldr	x0, [sp, #0x140]
100958918:     	bl	0x100954fac <_CHECK_IF_TRUE>
10095891c:     	cbz	w0, 0x1009589b8 <_impl_backend$services$custom_provider_documentation_service$$$function__2_analyze_bundle+0x2954>
100958920:     	cmn	w0, #0x1
100958924:     	b.ne	0x100958a28 <_impl_backend$services$custom_provider_documentation_service$$$function__2_analyze_bundle+0x29c4>
100958928:     	mov	x21, #0x0               ; =0
10095892c:     	mov	x3, #0x0                ; =0
100958930:     	stp	xzr, xzr, [sp, #0x1c0]
100958934:     	mov	x4, #0x0                ; =0
100958938:     	mov	x2, #0x0                ; =0
10095893c:     	mov	x6, #0x0                ; =0
100958940:     	str	xzr, [sp, #0x1b8]
100958944:     	mov	x22, #0x0               ; =0
100958948:     	mov	x5, #0x0                ; =0
10095894c:     	mov	x28, #0x0               ; =0
100958950:     	mov	x15, #0x0               ; =0
100958954:     	mov	x17, #0x0               ; =0
100958958:     	ldr	x9, [sp, #0x1e0]
10095895c:     	ldr	q0, [x9, #0x60]
100958960:     	stur	q0, [x29, #-0xb0]
100958964:     	ldr	x8, [x9, #0x70]
100958968:     	stur	x8, [x29, #-0xa0]
10095896c:     	stp	xzr, xzr, [x9, #0x68]
100958970:     	str	xzr, [x9, #0x60]
100958974:     	adrp	x14, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100958978:     	ldr	x14, [x14, #0x388]
10095897c:     	mov	w1, #0x134              ; =308
100958980:     	b	0x100958de0 <_impl_backend$services$custom_provider_documentation_service$$$function__2_analyze_bundle+0x2d7c>
100958984:     	mov	x21, #0x0               ; =0
100958988:     	stp	xzr, xzr, [sp, #0x168]
10095898c:     	stp	xzr, xzr, [sp, #0x1c0]
100958990:     	stp	xzr, xzr, [sp, #0x150]
100958994:     	str	xzr, [sp, #0x160]
100958998:     	str	xzr, [sp, #0x1b8]
10095899c:     	mov	x24, #0x0               ; =0
1009589a0:     	mov	x25, #0x0               ; =0
1009589a4:     	mov	x28, #0x0               ; =0
1009589a8:     	stp	xzr, xzr, [sp, #0x178]
1009589ac:     	str	xzr, [sp, #0x108]
1009589b0:     	ldr	x23, [sp, #0x128]
1009589b4:     	b	0x100958274 <_impl_backend$services$custom_provider_documentation_service$$$function__2_analyze_bundle+0x2210>
1009589b8:     	ldr	x0, [sp, #0x120]
1009589bc:     	bl	0x100954fac <_CHECK_IF_TRUE>
1009589c0:     	cbz	w0, 0x100958d3c <_impl_backend$services$custom_provider_documentation_service$$$function__2_analyze_bundle+0x2cd8>
1009589c4:     	cmn	w0, #0x1
1009589c8:     	b.ne	0x100958a28 <_impl_backend$services$custom_provider_documentation_service$$$function__2_analyze_bundle+0x29c4>
1009589cc:     	mov	x21, #0x0               ; =0
1009589d0:     	mov	x3, #0x0                ; =0
1009589d4:     	stp	xzr, xzr, [sp, #0x1c0]
1009589d8:     	mov	x4, #0x0                ; =0
1009589dc:     	mov	x2, #0x0                ; =0
1009589e0:     	mov	x6, #0x0                ; =0
1009589e4:     	str	xzr, [sp, #0x1b8]
1009589e8:     	mov	x22, #0x0               ; =0
1009589ec:     	mov	x5, #0x0                ; =0
1009589f0:     	mov	x28, #0x0               ; =0
1009589f4:     	mov	x15, #0x0               ; =0
1009589f8:     	mov	x17, #0x0               ; =0
1009589fc:     	ldr	x9, [sp, #0x1e0]
100958a00:     	ldr	q0, [x9, #0x60]
100958a04:     	stur	q0, [x29, #-0xb0]
100958a08:     	ldr	x8, [x9, #0x70]
100958a0c:     	stur	x8, [x29, #-0xa0]
100958a10:     	stp	xzr, xzr, [x9, #0x68]
100958a14:     	str	xzr, [x9, #0x60]
100958a18:     	adrp	x14, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100958a1c:     	ldr	x14, [x14, #0x388]
100958a20:     	mov	w1, #0x135              ; =309
100958a24:     	b	0x100958de0 <_impl_backend$services$custom_provider_documentation_service$$$function__2_analyze_bundle+0x2d7c>
100958a28:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100958a2c:     	ldr	x8, [x8, #0x388]
100958a30:     	str	x8, [sp, #0x180]
100958a34:     	mov	w8, #0x140              ; =320
100958a38:     	ldr	x9, [sp, #0x190]
100958a3c:     	str	w8, [x9, #0x28]
100958a40:     	adrp	x23, 0x10260b000 <__MergedGlobals.147+0xe18>
100958a44:     	ldr	x2, [x23, #0x158]
100958a48:     	ldr	x0, [sp, #0x1e0]
100958a4c:     	ldr	x1, [sp, #0x1d0]
100958a50:     	ldr	x3, [sp, #0x130]
100958a54:     	bl	0x102575514 <_CALL_METHOD_WITH_SINGLE_ARG>
100958a58:     	str	x0, [sp, #0x178]
100958a5c:     	cbz	x0, 0x100958af4 <_impl_backend$services$custom_provider_documentation_service$$$function__2_analyze_bundle+0x2a90>
100958a60:     	adrp	x9, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100958a64:     	ldr	x9, [x9, #0x388]
100958a68:     	ldr	x8, [x9]
100958a6c:     	add	x8, x8, #0x1
100958a70:     	str	x8, [x9]
100958a74:     	bl	0x10095d2e4 <_module_var_accessor_backend$services$custom_provider_documentation_service$json>
100958a78:     	cbz	x0, 0x10095a6d4 <_impl_backend$services$custom_provider_documentation_service$$$function__2_analyze_bundle+0x4670>
100958a7c:     	mov	x1, x0
100958a80:     	mov	w8, #0x143              ; =323
100958a84:     	ldr	x9, [sp, #0x190]
100958a88:     	str	w8, [x9, #0x28]
100958a8c:     	adrp	x8, 0x10260b000 <__MergedGlobals.147+0xe18>
100958a90:     	ldr	x2, [x8, #0x168]
100958a94:     	ldr	x0, [sp, #0x1e0]
100958a98:     	ldr	x3, [sp, #0x130]
100958a9c:     	bl	0x102575514 <_CALL_METHOD_WITH_SINGLE_ARG>
100958aa0:     	mov	x28, x0
100958aa4:     	cbz	x0, 0x100958b60 <_impl_backend$services$custom_provider_documentation_service$$$function__2_analyze_bundle+0x2afc>
100958aa8:     	adrp	x1, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100958aac:     	ldr	x1, [x1, #0x98]
100958ab0:     	mov	x0, x28
100958ab4:     	bl	0x102592cc4 <dyld_stub_binder+0x102592cc4>
100958ab8:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100958abc:     	ldr	x8, [x8, #0x388]
100958ac0:     	str	x8, [sp, #0x168]
100958ac4:     	cbz	w0, 0x100959168 <_impl_backend$services$custom_provider_documentation_service$$$function__2_analyze_bundle+0x3104>
100958ac8:     	cmn	w0, #0x1
100958acc:     	b.ne	0x100958e04 <_impl_backend$services$custom_provider_documentation_service$$$function__2_analyze_bundle+0x2da0>
100958ad0:     	ldr	x9, [sp, #0x1e0]
100958ad4:     	ldr	q0, [x9, #0x60]
100958ad8:     	stur	q0, [x29, #-0xb0]
100958adc:     	ldr	x8, [x9, #0x70]
100958ae0:     	stur	x8, [x29, #-0xa0]
100958ae4:     	stp	xzr, xzr, [x9, #0x68]
100958ae8:     	str	xzr, [x9, #0x60]
100958aec:     	mov	w1, #0x144              ; =324
100958af0:     	b	0x100958b80 <_impl_backend$services$custom_provider_documentation_service$$$function__2_analyze_bundle+0x2b1c>
100958af4:     	mov	x21, #0x0               ; =0
100958af8:     	mov	x3, #0x0                ; =0
100958afc:     	stp	xzr, xzr, [sp, #0x1c0]
100958b00:     	mov	x4, #0x0                ; =0
100958b04:     	mov	x2, #0x0                ; =0
100958b08:     	mov	x6, #0x0                ; =0
100958b0c:     	str	xzr, [sp, #0x1b8]
100958b10:     	mov	x22, #0x0               ; =0
100958b14:     	mov	x5, #0x0                ; =0
100958b18:     	mov	x28, #0x0               ; =0
100958b1c:     	mov	x15, #0x0               ; =0
100958b20:     	mov	x17, #0x0               ; =0
100958b24:     	ldr	x9, [sp, #0x1e0]
100958b28:     	ldr	q0, [x9, #0x60]
100958b2c:     	stur	q0, [x29, #-0xb0]
100958b30:     	ldr	x8, [x9, #0x70]
100958b34:     	stur	x8, [x29, #-0xa0]
100958b38:     	stp	xzr, xzr, [x9, #0x68]
100958b3c:     	str	xzr, [x9, #0x60]
100958b40:     	mov	w1, #0x140              ; =320
100958b44:     	ldp	x27, x9, [sp, #0x140]
100958b48:     	ldp	x0, x13, [sp, #0x120]
100958b4c:     	ldr	x20, [sp, #0x130]
100958b50:     	ldp	x10, x11, [sp, #0x108]
100958b54:     	ldp	x14, x12, [sp, #0x180]
100958b58:     	mov	x16, x26
100958b5c:     	b	0x100956530 <_impl_backend$services$custom_provider_documentation_service$$$function__2_analyze_bundle+0x4cc>
100958b60:     	ldr	x9, [sp, #0x1e0]
100958b64:     	ldr	q0, [x9, #0x60]
100958b68:     	stur	q0, [x29, #-0xb0]
100958b6c:     	ldr	x8, [x9, #0x70]
100958b70:     	stur	x8, [x29, #-0xa0]
100958b74:     	stp	xzr, xzr, [x9, #0x68]
100958b78:     	str	xzr, [x9, #0x60]
100958b7c:     	mov	w1, #0x143              ; =323
100958b80:     	ldur	q0, [x29, #-0xb0]
100958b84:     	stur	q0, [x29, #-0xf0]
100958b88:     	ldur	x8, [x29, #-0xa0]
100958b8c:     	stur	x8, [x29, #-0xe0]
100958b90:     	stp	xzr, xzr, [x29, #-0xa8]
100958b94:     	stur	xzr, [x29, #-0xb0]
100958b98:     	ldr	x8, [sp, #0x1e0]
100958b9c:     	ldr	x27, [x8, #0x140]
100958ba0:     	cbz	x27, 0x100958bb0 <_impl_backend$services$custom_provider_documentation_service$$$function__2_analyze_bundle+0x2b4c>
100958ba4:     	ldr	x8, [x27]
100958ba8:     	add	x8, x8, #0x1
100958bac:     	str	x8, [x27]
100958bb0:     	ldur	x21, [x29, #-0xe0]
100958bb4:     	ldr	x0, [sp, #0x190]
100958bb8:     	bl	0x102443930 <_MAKE_TRACEBACK>
100958bbc:     	mov	x20, x0
100958bc0:     	cbz	x21, 0x100958bd4 <_impl_backend$services$custom_provider_documentation_service$$$function__2_analyze_bundle+0x2b70>
100958bc4:     	str	x21, [x20, #0x10]
100958bc8:     	ldr	x8, [x21]
100958bcc:     	add	x8, x8, #0x1
100958bd0:     	str	x8, [x21]
100958bd4:     	ldur	x0, [x29, #-0xe0]
100958bd8:     	cbz	x0, 0x100958bf8 <_impl_backend$services$custom_provider_documentation_service$$$function__2_analyze_bundle+0x2b94>
100958bdc:     	ldr	x8, [x0]
100958be0:     	subs	x8, x8, #0x1
100958be4:     	str	x8, [x0]
100958be8:     	b.ne	0x100958bf8 <_impl_backend$services$custom_provider_documentation_service$$$function__2_analyze_bundle+0x2b94>
100958bec:     	ldr	x8, [x0, #0x8]
100958bf0:     	ldr	x8, [x8, #0x30]
100958bf4:     	blr	x8
100958bf8:     	stur	x20, [x29, #-0xe0]
100958bfc:     	sub	x1, x29, #0xf0
100958c00:     	ldr	x20, [sp, #0x1e0]
100958c04:     	mov	x0, x20
100958c08:     	bl	0x10095cf4c <_PUBLISH_CURRENT_EXCEPTION>
100958c0c:     	ldr	x8, [x20, #0x140]
100958c10:     	ldr	x20, [x8, #0x8]
100958c14:     	bl	0x10095d2e4 <_module_var_accessor_backend$services$custom_provider_documentation_service$json>
100958c18:     	cbz	x0, 0x10095a778 <_impl_backend$services$custom_provider_documentation_service$$$function__2_analyze_bundle+0x4714>
100958c1c:     	mov	x1, x0
100958c20:     	adrp	x8, 0x10260b000 <__MergedGlobals.147+0xe18>
100958c24:     	ldr	x2, [x8, #0x170]
100958c28:     	ldr	x0, [sp, #0x1e0]
100958c2c:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
100958c30:     	cbz	x0, 0x100958c78 <_impl_backend$services$custom_provider_documentation_service$$$function__2_analyze_bundle+0x2c14>
100958c34:     	mov	x21, x0
100958c38:     	ldr	x0, [sp, #0x1e0]
100958c3c:     	mov	x1, x20
100958c40:     	mov	x2, x21
100958c44:     	bl	0x10095d1b0 <_EXCEPTION_MATCH_BOOL>
100958c48:     	mov	x20, x0
100958c4c:     	ldr	x8, [x21]
100958c50:     	subs	x8, x8, #0x1
100958c54:     	str	x8, [x21]
100958c58:     	b.ne	0x100958c6c <_impl_backend$services$custom_provider_documentation_service$$$function__2_analyze_bundle+0x2c08>
100958c5c:     	ldr	x8, [x21, #0x8]
100958c60:     	ldr	x8, [x8, #0x30]
100958c64:     	mov	x0, x21
100958c68:     	blr	x8
100958c6c:     	cbz	w20, 0x100958e30 <_impl_backend$services$custom_provider_documentation_service$$$function__2_analyze_bundle+0x2dcc>
100958c70:     	cmn	w20, #0x1
100958c74:     	b.ne	0x100958e6c <_impl_backend$services$custom_provider_documentation_service$$$function__2_analyze_bundle+0x2e08>
100958c78:     	ldr	x9, [sp, #0x1e0]
100958c7c:     	ldr	q0, [x9, #0x60]
100958c80:     	stur	q0, [x29, #-0xb0]
100958c84:     	ldr	x8, [x9, #0x70]
100958c88:     	stur	x8, [x29, #-0xa0]
100958c8c:     	stp	xzr, xzr, [x9, #0x68]
100958c90:     	str	xzr, [x9, #0x60]
100958c94:     	mov	w23, #0x146             ; =326
100958c98:     	ldur	q0, [x29, #-0xb0]
100958c9c:     	stur	q0, [x29, #-0x90]
100958ca0:     	ldur	x8, [x29, #-0xa0]
100958ca4:     	stur	x8, [x29, #-0x80]
100958ca8:     	stp	xzr, xzr, [x29, #-0xa8]
100958cac:     	stur	xzr, [x29, #-0xb0]
100958cb0:     	ldr	x8, [sp, #0x1e0]
100958cb4:     	ldr	x0, [x8, #0x140]
100958cb8:     	str	x27, [x8, #0x140]
100958cbc:     	cbz	x0, 0x100958cdc <_impl_backend$services$custom_provider_documentation_service$$$function__2_analyze_bundle+0x2c78>
100958cc0:     	ldr	x8, [x0]
100958cc4:     	subs	x8, x8, #0x1
100958cc8:     	str	x8, [x0]
100958ccc:     	b.ne	0x100958cdc <_impl_backend$services$custom_provider_documentation_service$$$function__2_analyze_bundle+0x2c78>
100958cd0:     	ldr	x8, [x0, #0x8]
100958cd4:     	ldr	x8, [x8, #0x30]
100958cd8:     	blr	x8
100958cdc:     	mov	x21, #0x0               ; =0
100958ce0:     	mov	x3, #0x0                ; =0
100958ce4:     	stp	xzr, xzr, [sp, #0x1c0]
100958ce8:     	mov	x4, #0x0                ; =0
100958cec:     	mov	x2, #0x0                ; =0
100958cf0:     	mov	x6, #0x0                ; =0
100958cf4:     	str	xzr, [sp, #0x1b8]
100958cf8:     	mov	x22, #0x0               ; =0
100958cfc:     	mov	x5, #0x0                ; =0
100958d00:     	ldur	q0, [x29, #-0x90]
100958d04:     	stur	q0, [x29, #-0xb0]
100958d08:     	ldur	x8, [x29, #-0x80]
100958d0c:     	stur	x8, [x29, #-0xa0]
100958d10:     	adrp	x15, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100958d14:     	ldr	x15, [x15, #0x388]
100958d18:     	ldp	x27, x9, [sp, #0x140]
100958d1c:     	ldp	x0, x13, [sp, #0x120]
100958d20:     	ldr	x20, [sp, #0x130]
100958d24:     	ldp	x10, x11, [sp, #0x108]
100958d28:     	ldp	x14, x12, [sp, #0x180]
100958d2c:     	mov	x16, x26
100958d30:     	ldr	x17, [sp, #0x178]
100958d34:     	mov	x1, x23
100958d38:     	b	0x100956530 <_impl_backend$services$custom_provider_documentation_service$$$function__2_analyze_bundle+0x4cc>
100958d3c:     	adrp	x1, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100958d40:     	ldr	x1, [x1, #0x98]
100958d44:     	ldr	x0, [sp, #0x198]
100958d48:     	bl	0x102592cc4 <dyld_stub_binder+0x102592cc4>
100958d4c:     	cmn	w0, #0x1
100958d50:     	b.eq	0x100958d88 <_impl_backend$services$custom_provider_documentation_service$$$function__2_analyze_bundle+0x2d24>
100958d54:     	cmp	w0, #0x0
100958d58:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100958d5c:     	ldr	x8, [x8, #0x3a0]
100958d60:     	adrp	x9, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100958d64:     	ldr	x9, [x9, #0x380]
100958d68:     	csel	x0, x9, x8, eq
100958d6c:     	bl	0x100954fac <_CHECK_IF_TRUE>
100958d70:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100958d74:     	ldr	x8, [x8, #0x388]
100958d78:     	str	x8, [sp, #0x180]
100958d7c:     	cbz	w0, 0x100958ed0 <_impl_backend$services$custom_provider_documentation_service$$$function__2_analyze_bundle+0x2e6c>
100958d80:     	cmn	w0, #0x1
100958d84:     	b.ne	0x100958a34 <_impl_backend$services$custom_provider_documentation_service$$$function__2_analyze_bundle+0x29d0>
100958d88:     	mov	x21, #0x0               ; =0
100958d8c:     	mov	x3, #0x0                ; =0
100958d90:     	stp	xzr, xzr, [sp, #0x1c0]
100958d94:     	mov	x4, #0x0                ; =0
100958d98:     	mov	x2, #0x0                ; =0
100958d9c:     	mov	x6, #0x0                ; =0
100958da0:     	str	xzr, [sp, #0x1b8]
100958da4:     	mov	x22, #0x0               ; =0
100958da8:     	mov	x5, #0x0                ; =0
100958dac:     	mov	x28, #0x0               ; =0
100958db0:     	mov	x15, #0x0               ; =0
100958db4:     	mov	x17, #0x0               ; =0
100958db8:     	ldr	x9, [sp, #0x1e0]
100958dbc:     	ldr	q0, [x9, #0x60]
100958dc0:     	stur	q0, [x29, #-0xb0]
100958dc4:     	ldr	x8, [x9, #0x70]
100958dc8:     	stur	x8, [x29, #-0xa0]
100958dcc:     	stp	xzr, xzr, [x9, #0x68]
100958dd0:     	str	xzr, [x9, #0x60]
100958dd4:     	adrp	x14, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100958dd8:     	ldr	x14, [x14, #0x388]
100958ddc:     	mov	w1, #0x136              ; =310
100958de0:     	ldp	x27, x9, [sp, #0x140]
100958de4:     	ldr	x0, [sp, #0x120]
100958de8:     	ldr	x20, [sp, #0x130]
100958dec:     	ldr	x10, [sp, #0x108]
100958df0:     	ldr	x11, [sp, #0x110]
100958df4:     	ldr	x12, [sp, #0x188]
100958df8:     	ldr	x13, [sp, #0x128]
100958dfc:     	mov	x16, x26
100958e00:     	b	0x100956530 <_impl_backend$services$custom_provider_documentation_service$$$function__2_analyze_bundle+0x4cc>
100958e04:     	ldr	x8, [x28]
100958e08:     	add	x8, x8, #0x1
100958e0c:     	str	x8, [x28]
100958e10:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100958e14:     	ldr	x8, [x8, #0x388]
100958e18:     	ldr	x9, [x8]
100958e1c:     	subs	x9, x9, #0x1
100958e20:     	str	x9, [x8], #0x8
100958e24:     	b.eq	0x100958ec0 <_impl_backend$services$custom_provider_documentation_service$$$function__2_analyze_bundle+0x2e5c>
100958e28:     	str	x28, [sp, #0x168]
100958e2c:     	b	0x100959168 <_impl_backend$services$custom_provider_documentation_service$$$function__2_analyze_bundle+0x3104>
100958e30:     	sub	x1, x29, #0xb0
100958e34:     	ldr	x0, [sp, #0x1e0]
100958e38:     	bl	0x10241475c <_RERAISE_EXCEPTION>
100958e3c:     	tbz	w0, #0x0, 0x10095ad2c <_impl_backend$services$custom_provider_documentation_service$$$function__2_analyze_bundle+0x4cc8>
100958e40:     	mov	w23, #0x0               ; =0
100958e44:     	ldur	x8, [x29, #-0xa0]
100958e48:     	cbz	x8, 0x100958c98 <_impl_backend$services$custom_provider_documentation_service$$$function__2_analyze_bundle+0x2c34>
100958e4c:     	ldr	x9, [x8, #0x18]
100958e50:     	ldr	x10, [sp, #0x190]
100958e54:     	cmp	x9, x10
100958e58:     	b.ne	0x100958c98 <_impl_backend$services$custom_provider_documentation_service$$$function__2_analyze_bundle+0x2c34>
100958e5c:     	ldr	w8, [x8, #0x24]
100958e60:     	ldr	x9, [sp, #0x190]
100958e64:     	str	w8, [x9, #0x28]
100958e68:     	b	0x100958c98 <_impl_backend$services$custom_provider_documentation_service$$$function__2_analyze_bundle+0x2c34>
100958e6c:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100958e70:     	ldr	x8, [x8, #0x388]
100958e74:     	ldr	x8, [x8]
100958e78:     	cbnz	x8, 0x100958e90 <_impl_backend$services$custom_provider_documentation_service$$$function__2_analyze_bundle+0x2e2c>
100958e7c:     	adrp	x0, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100958e80:     	ldr	x0, [x0, #0x388]
100958e84:     	ldr	x8, [x0, #0x8]
100958e88:     	ldr	x8, [x8, #0x30]
100958e8c:     	blr	x8
100958e90:     	ldr	x8, [sp, #0x1e0]
100958e94:     	ldr	x0, [x8, #0x140]
100958e98:     	str	x27, [x8, #0x140]
100958e9c:     	cbz	x0, 0x100958eb0 <_impl_backend$services$custom_provider_documentation_service$$$function__2_analyze_bundle+0x2e4c>
100958ea0:     	ldr	x8, [x0]
100958ea4:     	subs	x8, x8, #0x1
100958ea8:     	str	x8, [x0]
100958eac:     	b.eq	0x10095914c <_impl_backend$services$custom_provider_documentation_service$$$function__2_analyze_bundle+0x30e8>
100958eb0:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100958eb4:     	ldr	x8, [x8, #0x388]
100958eb8:     	str	x8, [sp, #0x168]
100958ebc:     	b	0x100959168 <_impl_backend$services$custom_provider_documentation_service$$$function__2_analyze_bundle+0x3104>
100958ec0:     	adrp	x0, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100958ec4:     	ldr	x0, [x0, #0x388]
100958ec8:     	str	x28, [sp, #0x168]
100958ecc:     	b	0x10095915c <_impl_backend$services$custom_provider_documentation_service$$$function__2_analyze_bundle+0x30f8>
100958ed0:     	mov	w8, #0x139              ; =313
100958ed4:     	ldr	x9, [sp, #0x190]
100958ed8:     	str	w8, [x9, #0x28]
100958edc:     	ldp	x9, x0, [sp, #0x1d8]
100958ee0:     	ldr	x8, [sp, #0x110]
100958ee4:     	stp	x9, x8, [x29, #-0x90]
100958ee8:     	stur	x19, [x29, #-0x80]
100958eec:     	adrp	x8, 0x10260b000 <__MergedGlobals.147+0xe18>
100958ef0:     	ldr	x2, [x8, #0x130]
100958ef4:     	sub	x3, x29, #0x90
100958ef8:     	ldr	x1, [sp, #0x1d0]
100958efc:     	bl	0x1025756f8 <_CALL_METHOD_WITH_ARGS3>
100958f00:     	cbz	x0, 0x100958f90 <_impl_backend$services$custom_provider_documentation_service$$$function__2_analyze_bundle+0x2f2c>
100958f04:     	mov	x20, x0
100958f08:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100958f0c:     	ldr	x8, [x8, #0x388]
100958f10:     	ldr	x9, [x8]
100958f14:     	subs	x9, x9, #0x1
100958f18:     	str	x9, [x8], #0x8
100958f1c:     	b.ne	0x100958f30 <_impl_backend$services$custom_provider_documentation_service$$$function__2_analyze_bundle+0x2ecc>
100958f20:     	ldr	x8, [x8]
100958f24:     	ldr	x8, [x8, #0x30]
100958f28:     	ldr	x0, [sp, #0x180]
100958f2c:     	blr	x8
100958f30:     	str	x20, [sp, #0x180]
100958f34:     	b	0x100958a34 <_impl_backend$services$custom_provider_documentation_service$$$function__2_analyze_bundle+0x29d0>
100958f38:     	adrp	x8, 0x10260b000 <__MergedGlobals.147+0xe18>
100958f3c:     	ldr	x2, [x8, #0x120]
100958f40:     	sub	x1, x29, #0xb0
100958f44:     	ldr	x0, [sp, #0x1e0]
100958f48:     	bl	0x10256ea78 <_RAISE_CURRENT_EXCEPTION_NAME_ERROR>
100958f4c:     	mov	x21, #0x0               ; =0
100958f50:     	mov	x3, #0x0                ; =0
100958f54:     	stp	xzr, xzr, [sp, #0x1c0]
100958f58:     	mov	x4, #0x0                ; =0
100958f5c:     	mov	x2, #0x0                ; =0
100958f60:     	mov	x6, #0x0                ; =0
100958f64:     	str	xzr, [sp, #0x1b8]
100958f68:     	mov	x22, #0x0               ; =0
100958f6c:     	mov	x5, #0x0                ; =0
100958f70:     	mov	x28, #0x0               ; =0
100958f74:     	mov	x15, #0x0               ; =0
100958f78:     	mov	x17, #0x0               ; =0
100958f7c:     	mov	x10, #0x0               ; =0
100958f80:     	mov	x14, #0x0               ; =0
100958f84:     	mov	x13, #0x0               ; =0
100958f88:     	mov	x12, #0x0               ; =0
100958f8c:     	b	0x100958168 <_impl_backend$services$custom_provider_documentation_service$$$function__2_analyze_bundle+0x2104>
100958f90:     	ldr	x21, [sp, #0x1e0]
100958f94:     	ldr	q0, [x21, #0x60]!
100958f98:     	stur	q0, [x29, #-0xb0]
100958f9c:     	ldr	x8, [x21, #0x10]
100958fa0:     	stp	xzr, xzr, [x21]
100958fa4:     	str	xzr, [x21, #0x10]
100958fa8:     	stur	x8, [x29, #-0xc0]
100958fac:     	ldur	q0, [x29, #-0xb0]
100958fb0:     	stur	q0, [x29, #-0xd0]
100958fb4:     	stp	xzr, xzr, [x29, #-0xa8]
100958fb8:     	stur	xzr, [x29, #-0xb0]
100958fbc:     	ldr	x8, [x21, #0xe0]
100958fc0:     	str	x8, [sp, #0x1c8]
100958fc4:     	cbz	x8, 0x100958fd8 <_impl_backend$services$custom_provider_documentation_service$$$function__2_analyze_bundle+0x2f74>
100958fc8:     	ldr	x9, [sp, #0x1c8]
100958fcc:     	ldr	x8, [x9]
100958fd0:     	add	x8, x8, #0x1
100958fd4:     	str	x8, [x9]
100958fd8:     	ldur	x23, [x29, #-0xc0]
100958fdc:     	ldr	x0, [sp, #0x190]
100958fe0:     	mov	w1, #0x139              ; =313
100958fe4:     	bl	0x102443930 <_MAKE_TRACEBACK>
100958fe8:     	mov	x20, x0
100958fec:     	cbz	x23, 0x100959000 <_impl_backend$services$custom_provider_documentation_service$$$function__2_analyze_bundle+0x2f9c>
100958ff0:     	str	x23, [x20, #0x10]
100958ff4:     	ldr	x8, [x23]
100958ff8:     	add	x8, x8, #0x1
100958ffc:     	str	x8, [x23]
100959000:     	ldur	x0, [x29, #-0xc0]
100959004:     	cbz	x0, 0x100959024 <_impl_backend$services$custom_provider_documentation_service$$$function__2_analyze_bundle+0x2fc0>
100959008:     	ldr	x8, [x0]
10095900c:     	subs	x8, x8, #0x1
100959010:     	str	x8, [x0]
100959014:     	b.ne	0x100959024 <_impl_backend$services$custom_provider_documentation_service$$$function__2_analyze_bundle+0x2fc0>
100959018:     	ldr	x8, [x0, #0x8]
10095901c:     	ldr	x8, [x8, #0x30]
100959020:     	blr	x8
100959024:     	stur	x20, [x29, #-0xc0]
100959028:     	sub	x1, x29, #0xd0
10095902c:     	ldr	x20, [sp, #0x1e0]
100959030:     	mov	x0, x20
100959034:     	bl	0x10095cf4c <_PUBLISH_CURRENT_EXCEPTION>
100959038:     	ldr	x8, [x20, #0x140]
10095903c:     	ldr	x28, [x8, #0x8]
100959040:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100959044:     	ldr	x8, [x8, #0x188]
100959048:     	ldr	x23, [x8]
10095904c:     	mov	x0, x20
100959050:     	mov	w1, #0x3                ; =3
100959054:     	bl	0x102416350 <_MAKE_TUPLE_EMPTY>
100959058:     	mov	x20, x0
10095905c:     	ldr	x8, [x23]
100959060:     	add	x8, x8, #0x1
100959064:     	str	x8, [x23]
100959068:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
10095906c:     	ldr	x8, [x8, #0x1e8]
100959070:     	str	x23, [x0, #0x18]
100959074:     	ldr	x8, [x8]
100959078:     	ldr	x9, [x8]
10095907c:     	add	x9, x9, #0x1
100959080:     	str	x9, [x8]
100959084:     	str	x8, [x0, #0x20]
100959088:     	bl	0x10095d08c <_module_var_accessor_backend$services$custom_provider_documentation_service$urllib>
10095908c:     	cbz	x0, 0x10095b3b0 <_impl_backend$services$custom_provider_documentation_service$$$function__2_analyze_bundle+0x534c>
100959090:     	mov	x1, x0
100959094:     	adrp	x8, 0x10260b000 <__MergedGlobals.147+0xe18>
100959098:     	ldr	x2, [x8, #0x140]
10095909c:     	ldr	x0, [sp, #0x1e0]
1009590a0:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
1009590a4:     	cbz	x0, 0x100959578 <_impl_backend$services$custom_provider_documentation_service$$$function__2_analyze_bundle+0x3514>
1009590a8:     	mov	x27, x0
1009590ac:     	adrp	x8, 0x10260b000 <__MergedGlobals.147+0xe18>
1009590b0:     	ldr	x2, [x8, #0x148]
1009590b4:     	ldr	x0, [sp, #0x1e0]
1009590b8:     	mov	x1, x27
1009590bc:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
1009590c0:     	mov	x23, x0
1009590c4:     	ldr	x8, [x27]
1009590c8:     	subs	x8, x8, #0x1
1009590cc:     	str	x8, [x27]
1009590d0:     	b.ne	0x1009590e4 <_impl_backend$services$custom_provider_documentation_service$$$function__2_analyze_bundle+0x3080>
1009590d4:     	ldr	x8, [x27, #0x8]
1009590d8:     	ldr	x8, [x8, #0x30]
1009590dc:     	mov	x0, x27
1009590e0:     	blr	x8
1009590e4:     	cbz	x23, 0x100959578 <_impl_backend$services$custom_provider_documentation_service$$$function__2_analyze_bundle+0x3514>
1009590e8:     	str	x23, [x20, #0x28]
1009590ec:     	ldr	x0, [sp, #0x1e0]
1009590f0:     	mov	x1, x28
1009590f4:     	mov	x2, x20
1009590f8:     	bl	0x10095d1b0 <_EXCEPTION_MATCH_BOOL>
1009590fc:     	mov	x23, x0
100959100:     	ldr	x8, [x20]
100959104:     	subs	x8, x8, #0x1
100959108:     	str	x8, [x20]
10095910c:     	b.ne	0x100959120 <_impl_backend$services$custom_provider_documentation_service$$$function__2_analyze_bundle+0x30bc>
100959110:     	ldr	x8, [x20, #0x8]
100959114:     	ldr	x8, [x8, #0x30]
100959118:     	mov	x0, x20
10095911c:     	blr	x8
100959120:     	cbz	w23, 0x100959b2c <_impl_backend$services$custom_provider_documentation_service$$$function__2_analyze_bundle+0x3ac8>
100959124:     	cmn	w23, #0x1
100959128:     	b.ne	0x100959b68 <_impl_backend$services$custom_provider_documentation_service$$$function__2_analyze_bundle+0x3b04>
10095912c:     	ldr	x8, [sp, #0x1e0]
100959130:     	ldr	q0, [x8, #0x60]
100959134:     	stur	q0, [x29, #-0xb0]
100959138:     	ldr	x8, [x8, #0x70]
10095913c:     	stur	x8, [x29, #-0xa0]
100959140:     	stp	xzr, xzr, [x21, #0x8]
100959144:     	str	xzr, [x21]
100959148:     	b	0x1009595b4 <_impl_backend$services$custom_provider_documentation_service$$$function__2_analyze_bundle+0x3550>
10095914c:     	add	x8, x0, #0x8
100959150:     	adrp	x9, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100959154:     	ldr	x9, [x9, #0x388]
100959158:     	str	x9, [sp, #0x168]
10095915c:     	ldr	x8, [x8]
100959160:     	ldr	x8, [x8, #0x30]
100959164:     	blr	x8
100959168:     	adrp	x1, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
10095916c:     	ldr	x1, [x1, #0x98]
100959170:     	ldr	x0, [sp, #0x168]
100959174:     	bl	0x102592cc4 <dyld_stub_binder+0x102592cc4>
100959178:     	cbz	w0, 0x10095936c <_impl_backend$services$custom_provider_documentation_service$$$function__2_analyze_bundle+0x3308>
10095917c:     	cmn	w0, #0x1
100959180:     	b.ne	0x10095918c <_impl_backend$services$custom_provider_documentation_service$$$function__2_analyze_bundle+0x3128>
100959184:     	mov	x21, #0x0               ; =0
100959188:     	b	0x100959308 <_impl_backend$services$custom_provider_documentation_service$$$function__2_analyze_bundle+0x32a4>
10095918c:     	ldr	x2, [x25, #0x160]
100959190:     	ldr	x0, [sp, #0x1e0]
100959194:     	ldr	x1, [sp, #0x168]
100959198:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
10095919c:     	mov	x21, x0
1009591a0:     	cbz	x0, 0x100959308 <_impl_backend$services$custom_provider_documentation_service$$$function__2_analyze_bundle+0x32a4>
1009591a4:     	mov	w8, #0x148              ; =328
1009591a8:     	ldr	x9, [sp, #0x190]
1009591ac:     	str	w8, [x9, #0x28]
1009591b0:     	adrp	x8, 0x10260b000 <__MergedGlobals.147+0xe18>
1009591b4:     	ldr	x2, [x8, #0x178]
1009591b8:     	ldr	x0, [sp, #0x1e0]
1009591bc:     	mov	x1, x21
1009591c0:     	bl	0x10257083c <_CALL_FUNCTION_WITH_POS_ARGS1>
1009591c4:     	mov	x20, x0
1009591c8:     	ldr	x8, [x21]
1009591cc:     	subs	x8, x8, #0x1
1009591d0:     	str	x8, [x21]
1009591d4:     	b.ne	0x1009591e8 <_impl_backend$services$custom_provider_documentation_service$$$function__2_analyze_bundle+0x3184>
1009591d8:     	ldr	x8, [x21, #0x8]
1009591dc:     	ldr	x8, [x8, #0x30]
1009591e0:     	mov	x0, x21
1009591e4:     	blr	x8
1009591e8:     	cbz	x20, 0x100959184 <_impl_backend$services$custom_provider_documentation_service$$$function__2_analyze_bundle+0x3120>
1009591ec:     	adrp	x1, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
1009591f0:     	ldr	x1, [x1, #0x98]
1009591f4:     	mov	x0, x20
1009591f8:     	bl	0x102592cc4 <dyld_stub_binder+0x102592cc4>
1009591fc:     	mov	x21, x0
100959200:     	ldr	x8, [x20]
100959204:     	subs	x8, x8, #0x1
100959208:     	str	x8, [x20]
10095920c:     	b.ne	0x100959220 <_impl_backend$services$custom_provider_documentation_service$$$function__2_analyze_bundle+0x31bc>
100959210:     	ldr	x8, [x20, #0x8]
100959214:     	ldr	x8, [x8, #0x30]
100959218:     	mov	x0, x20
10095921c:     	blr	x8
100959220:     	cbz	w21, 0x10095936c <_impl_backend$services$custom_provider_documentation_service$$$function__2_analyze_bundle+0x3308>
100959224:     	cmn	w21, #0x1
100959228:     	b.eq	0x100959184 <_impl_backend$services$custom_provider_documentation_service$$$function__2_analyze_bundle+0x3120>
10095922c:     	ldr	x2, [x25, #0x160]
100959230:     	ldr	x0, [sp, #0x1e0]
100959234:     	ldr	x1, [sp, #0x168]
100959238:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
10095923c:     	mov	x21, x0
100959240:     	cbz	x0, 0x100959f70 <_impl_backend$services$custom_provider_documentation_service$$$function__2_analyze_bundle+0x3f0c>
100959244:     	mov	w8, #0x149              ; =329
100959248:     	ldr	x9, [sp, #0x190]
10095924c:     	str	w8, [x9, #0x28]
100959250:     	adrp	x8, 0x10260b000 <__MergedGlobals.147+0xe18>
100959254:     	ldr	x2, [x8, #0x180]
100959258:     	ldr	x0, [sp, #0x1e0]
10095925c:     	mov	x1, x21
100959260:     	bl	0x10257083c <_CALL_FUNCTION_WITH_POS_ARGS1>
100959264:     	mov	x20, x0
100959268:     	ldr	x8, [x21]
10095926c:     	subs	x8, x8, #0x1
100959270:     	str	x8, [x21]
100959274:     	b.ne	0x100959288 <_impl_backend$services$custom_provider_documentation_service$$$function__2_analyze_bundle+0x3224>
100959278:     	ldr	x8, [x21, #0x8]
10095927c:     	ldr	x8, [x8, #0x30]
100959280:     	mov	x0, x21
100959284:     	blr	x8
100959288:     	cbz	x20, 0x100959f6c <_impl_backend$services$custom_provider_documentation_service$$$function__2_analyze_bundle+0x3f08>
10095928c:     	mov	x0, x20
100959290:     	bl	0x100954fac <_CHECK_IF_TRUE>
100959294:     	cmp	w0, #0x1
100959298:     	b.eq	0x100959d94 <_impl_backend$services$custom_provider_documentation_service$$$function__2_analyze_bundle+0x3d30>
10095929c:     	cmn	w0, #0x1
1009592a0:     	b.ne	0x100959cc8 <_impl_backend$services$custom_provider_documentation_service$$$function__2_analyze_bundle+0x3c64>
1009592a4:     	ldr	x9, [sp, #0x1e0]
1009592a8:     	ldr	q0, [x9, #0x60]
1009592ac:     	stur	q0, [x29, #-0xb0]
1009592b0:     	ldr	x8, [x9, #0x70]
1009592b4:     	stur	x8, [x29, #-0xa0]
1009592b8:     	stp	xzr, xzr, [x9, #0x68]
1009592bc:     	str	xzr, [x9, #0x60]
1009592c0:     	ldr	x8, [x20]
1009592c4:     	subs	x8, x8, #0x1
1009592c8:     	str	x8, [x20]
1009592cc:     	b.ne	0x1009592e0 <_impl_backend$services$custom_provider_documentation_service$$$function__2_analyze_bundle+0x327c>
1009592d0:     	ldr	x8, [x20, #0x8]
1009592d4:     	ldr	x8, [x8, #0x30]
1009592d8:     	mov	x0, x20
1009592dc:     	blr	x8
1009592e0:     	mov	x21, #0x0               ; =0
1009592e4:     	mov	x3, #0x0                ; =0
1009592e8:     	stp	xzr, xzr, [sp, #0x1c0]
1009592ec:     	mov	x4, #0x0                ; =0
1009592f0:     	mov	x2, #0x0                ; =0
1009592f4:     	mov	x6, #0x0                ; =0
1009592f8:     	str	xzr, [sp, #0x1b8]
1009592fc:     	mov	x22, #0x0               ; =0
100959300:     	mov	x5, #0x0                ; =0
100959304:     	b	0x100959fac <_impl_backend$services$custom_provider_documentation_service$$$function__2_analyze_bundle+0x3f48>
100959308:     	mov	x3, #0x0                ; =0
10095930c:     	stp	xzr, xzr, [sp, #0x1c0]
100959310:     	mov	x4, #0x0                ; =0
100959314:     	mov	x2, #0x0                ; =0
100959318:     	mov	x6, #0x0                ; =0
10095931c:     	str	xzr, [sp, #0x1b8]
100959320:     	mov	x22, #0x0               ; =0
100959324:     	mov	x5, #0x0                ; =0
100959328:     	ldr	x9, [sp, #0x1e0]
10095932c:     	ldr	q0, [x9, #0x60]
100959330:     	stur	q0, [x29, #-0xb0]
100959334:     	ldr	x8, [x9, #0x70]
100959338:     	stur	x8, [x29, #-0xa0]
10095933c:     	stp	xzr, xzr, [x9, #0x68]
100959340:     	str	xzr, [x9, #0x60]
100959344:     	mov	w1, #0x148              ; =328
100959348:     	ldp	x27, x9, [sp, #0x140]
10095934c:     	ldp	x0, x13, [sp, #0x120]
100959350:     	ldr	x20, [sp, #0x130]
100959354:     	ldp	x10, x11, [sp, #0x108]
100959358:     	ldp	x14, x12, [sp, #0x180]
10095935c:     	ldr	x15, [sp, #0x168]
100959360:     	mov	x16, x26
100959364:     	ldr	x17, [sp, #0x178]
100959368:     	b	0x100956530 <_impl_backend$services$custom_provider_documentation_service$$$function__2_analyze_bundle+0x4cc>
10095936c:     	adrp	x1, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100959370:     	ldr	x1, [x1, #0x98]
100959374:     	ldr	x0, [sp, #0x198]
100959378:     	bl	0x102592cc4 <dyld_stub_binder+0x102592cc4>
10095937c:     	cbz	w0, 0x1009593d0 <_impl_backend$services$custom_provider_documentation_service$$$function__2_analyze_bundle+0x336c>
100959380:     	cmn	w0, #0x1
100959384:     	b.ne	0x100959428 <_impl_backend$services$custom_provider_documentation_service$$$function__2_analyze_bundle+0x33c4>
100959388:     	mov	x21, #0x0               ; =0
10095938c:     	mov	x3, #0x0                ; =0
100959390:     	stp	xzr, xzr, [sp, #0x1c0]
100959394:     	mov	x4, #0x0                ; =0
100959398:     	mov	x2, #0x0                ; =0
10095939c:     	mov	x6, #0x0                ; =0
1009593a0:     	str	xzr, [sp, #0x1b8]
1009593a4:     	mov	x22, #0x0               ; =0
1009593a8:     	mov	x5, #0x0                ; =0
1009593ac:     	ldr	x9, [sp, #0x1e0]
1009593b0:     	ldr	q0, [x9, #0x60]
1009593b4:     	stur	q0, [x29, #-0xb0]
1009593b8:     	ldr	x8, [x9, #0x70]
1009593bc:     	stur	x8, [x29, #-0xa0]
1009593c0:     	stp	xzr, xzr, [x9, #0x68]
1009593c4:     	str	xzr, [x9, #0x60]
1009593c8:     	mov	w1, #0x162              ; =354
1009593cc:     	b	0x100959348 <_impl_backend$services$custom_provider_documentation_service$$$function__2_analyze_bundle+0x32e4>
1009593d0:     	mov	w8, #0x1bc              ; =444
1009593d4:     	ldr	x9, [sp, #0x190]
1009593d8:     	str	w8, [x9, #0x28]
1009593dc:     	ldr	x8, [sp, #0x130]
1009593e0:     	stp	x8, x26, [x29, #-0x90]
1009593e4:     	adrp	x8, 0x10260b000 <__MergedGlobals.147+0xe18>
1009593e8:     	ldr	x2, [x8, #0x258]
1009593ec:     	sub	x3, x29, #0x90
1009593f0:     	ldr	x0, [sp, #0x1e0]
1009593f4:     	ldr	x1, [sp, #0x1d0]
1009593f8:     	bl	0x102575604 <_CALL_METHOD_WITH_ARGS2>
1009593fc:     	cbz	x0, 0x10095950c <_impl_backend$services$custom_provider_documentation_service$$$function__2_analyze_bundle+0x34a8>
100959400:     	mov	x24, x0
100959404:     	adrp	x1, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100959408:     	ldr	x1, [x1, #0x98]
10095940c:     	ldr	x0, [sp, #0x180]
100959410:     	bl	0x102592cc4 <dyld_stub_binder+0x102592cc4>
100959414:     	cbz	w0, 0x100959878 <_impl_backend$services$custom_provider_documentation_service$$$function__2_analyze_bundle+0x3814>
100959418:     	cmn	w0, #0x1
10095941c:     	b.ne	0x1009596ac <_impl_backend$services$custom_provider_documentation_service$$$function__2_analyze_bundle+0x3648>
100959420:     	mov	x21, #0x0               ; =0
100959424:     	b	0x100959814 <_impl_backend$services$custom_provider_documentation_service$$$function__2_analyze_bundle+0x37b0>
100959428:     	ldr	x2, [x25, #0x160]
10095942c:     	ldr	x0, [sp, #0x1e0]
100959430:     	ldr	x1, [sp, #0x198]
100959434:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
100959438:     	cbz	x0, 0x100959554 <_impl_backend$services$custom_provider_documentation_service$$$function__2_analyze_bundle+0x34f0>
10095943c:     	mov	x20, x0
100959440:     	mov	w8, #0x163              ; =355
100959444:     	ldr	x9, [sp, #0x190]
100959448:     	str	w8, [x9, #0x28]
10095944c:     	adrp	x8, 0x10260b000 <__MergedGlobals.147+0xe18>
100959450:     	ldr	x2, [x8, #0x208]
100959454:     	ldr	x0, [sp, #0x1e0]
100959458:     	mov	x1, x20
10095945c:     	bl	0x10257083c <_CALL_FUNCTION_WITH_POS_ARGS1>
100959460:     	mov	x22, x0
100959464:     	ldr	x8, [x20]
100959468:     	subs	x8, x8, #0x1
10095946c:     	str	x8, [x20]
100959470:     	b.ne	0x100959484 <_impl_backend$services$custom_provider_documentation_service$$$function__2_analyze_bundle+0x3420>
100959474:     	ldr	x8, [x20, #0x8]
100959478:     	ldr	x8, [x8, #0x30]
10095947c:     	mov	x0, x20
100959480:     	blr	x8
100959484:     	cbz	x22, 0x100959668 <_impl_backend$services$custom_provider_documentation_service$$$function__2_analyze_bundle+0x3604>
100959488:     	adrp	x1, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
10095948c:     	ldr	x1, [x1, #0x230]
100959490:     	mov	x0, x22
100959494:     	bl	0x102592cc4 <dyld_stub_binder+0x102592cc4>
100959498:     	cmn	w0, #0x1
10095949c:     	b.eq	0x1009594c8 <_impl_backend$services$custom_provider_documentation_service$$$function__2_analyze_bundle+0x3464>
1009594a0:     	cmp	w0, #0x0
1009594a4:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
1009594a8:     	ldr	x8, [x8, #0x3a0]
1009594ac:     	adrp	x9, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
1009594b0:     	ldr	x9, [x9, #0x380]
1009594b4:     	csel	x0, x9, x8, eq
1009594b8:     	bl	0x100954fac <_CHECK_IF_TRUE>
1009594bc:     	cbz	w0, 0x1009599e8 <_impl_backend$services$custom_provider_documentation_service$$$function__2_analyze_bundle+0x3984>
1009594c0:     	cmn	w0, #0x1
1009594c4:     	b.ne	0x100959a4c <_impl_backend$services$custom_provider_documentation_service$$$function__2_analyze_bundle+0x39e8>
1009594c8:     	mov	x21, #0x0               ; =0
1009594cc:     	mov	x3, #0x0                ; =0
1009594d0:     	stp	xzr, xzr, [sp, #0x1c0]
1009594d4:     	mov	x4, #0x0                ; =0
1009594d8:     	mov	x2, #0x0                ; =0
1009594dc:     	mov	x6, #0x0                ; =0
1009594e0:     	str	xzr, [sp, #0x1b8]
1009594e4:     	mov	x5, #0x0                ; =0
1009594e8:     	ldr	x9, [sp, #0x1e0]
1009594ec:     	ldr	q0, [x9, #0x60]
1009594f0:     	stur	q0, [x29, #-0xb0]
1009594f4:     	ldr	x8, [x9, #0x70]
1009594f8:     	stur	x8, [x29, #-0xa0]
1009594fc:     	stp	xzr, xzr, [x9, #0x68]
100959500:     	str	xzr, [x9, #0x60]
100959504:     	mov	w1, #0x164              ; =356
100959508:     	b	0x100959348 <_impl_backend$services$custom_provider_documentation_service$$$function__2_analyze_bundle+0x32e4>
10095950c:     	mov	x21, #0x0               ; =0
100959510:     	mov	x3, #0x0                ; =0
100959514:     	stp	xzr, xzr, [sp, #0x1c0]
100959518:     	mov	x4, #0x0                ; =0
10095951c:     	mov	x2, #0x0                ; =0
100959520:     	mov	x6, #0x0                ; =0
100959524:     	str	xzr, [sp, #0x1b8]
100959528:     	mov	x22, #0x0               ; =0
10095952c:     	mov	x5, #0x0                ; =0
100959530:     	ldr	x9, [sp, #0x1e0]
100959534:     	ldr	q0, [x9, #0x60]
100959538:     	stur	q0, [x29, #-0xb0]
10095953c:     	ldr	x8, [x9, #0x70]
100959540:     	stur	x8, [x29, #-0xa0]
100959544:     	stp	xzr, xzr, [x9, #0x68]
100959548:     	str	xzr, [x9, #0x60]
10095954c:     	mov	w1, #0x1bc              ; =444
100959550:     	b	0x100959348 <_impl_backend$services$custom_provider_documentation_service$$$function__2_analyze_bundle+0x32e4>
100959554:     	mov	x21, #0x0               ; =0
100959558:     	mov	x3, #0x0                ; =0
10095955c:     	stp	xzr, xzr, [sp, #0x1c0]
100959560:     	mov	x4, #0x0                ; =0
100959564:     	mov	x2, #0x0                ; =0
100959568:     	mov	x6, #0x0                ; =0
10095956c:     	str	xzr, [sp, #0x1b8]
100959570:     	mov	x22, #0x0               ; =0
100959574:     	b	0x100959684 <_impl_backend$services$custom_provider_documentation_service$$$function__2_analyze_bundle+0x3620>
100959578:     	ldr	x8, [sp, #0x1e0]
10095957c:     	ldr	q0, [x8, #0x60]
100959580:     	stur	q0, [x29, #-0xb0]
100959584:     	ldr	x8, [x8, #0x70]
100959588:     	stur	x8, [x29, #-0xa0]
10095958c:     	stp	xzr, xzr, [x21, #0x8]
100959590:     	str	xzr, [x21]
100959594:     	ldr	x8, [x20]
100959598:     	subs	x8, x8, #0x1
10095959c:     	str	x8, [x20]
1009595a0:     	b.ne	0x1009595b4 <_impl_backend$services$custom_provider_documentation_service$$$function__2_analyze_bundle+0x3550>
1009595a4:     	ldr	x8, [x20, #0x8]
1009595a8:     	ldr	x8, [x8, #0x30]
1009595ac:     	mov	x0, x20
1009595b0:     	blr	x8
1009595b4:     	mov	w23, #0x13e             ; =318
1009595b8:     	ldur	q0, [x29, #-0xb0]
1009595bc:     	stur	q0, [x29, #-0xf0]
1009595c0:     	ldur	x8, [x29, #-0xa0]
1009595c4:     	stur	x8, [x29, #-0xe0]
1009595c8:     	stp	xzr, xzr, [x29, #-0xa8]
1009595cc:     	stur	xzr, [x29, #-0xb0]
1009595d0:     	ldr	x8, [sp, #0x1e0]
1009595d4:     	ldr	x0, [x8, #0x140]
1009595d8:     	ldr	x9, [sp, #0x1c8]
1009595dc:     	str	x9, [x8, #0x140]
1009595e0:     	cbz	x0, 0x100959600 <_impl_backend$services$custom_provider_documentation_service$$$function__2_analyze_bundle+0x359c>
1009595e4:     	ldr	x8, [x0]
1009595e8:     	subs	x8, x8, #0x1
1009595ec:     	str	x8, [x0]
1009595f0:     	b.ne	0x100959600 <_impl_backend$services$custom_provider_documentation_service$$$function__2_analyze_bundle+0x359c>
1009595f4:     	ldr	x8, [x0, #0x8]
1009595f8:     	ldr	x8, [x8, #0x30]
1009595fc:     	blr	x8
100959600:     	mov	x21, #0x0               ; =0
100959604:     	mov	x3, #0x0                ; =0
100959608:     	stp	xzr, xzr, [sp, #0x1c0]
10095960c:     	mov	x4, #0x0                ; =0
100959610:     	mov	x2, #0x0                ; =0
100959614:     	mov	x6, #0x0                ; =0
100959618:     	str	xzr, [sp, #0x1b8]
10095961c:     	mov	x22, #0x0               ; =0
100959620:     	mov	x5, #0x0                ; =0
100959624:     	mov	x28, #0x0               ; =0
100959628:     	mov	x15, #0x0               ; =0
10095962c:     	mov	x17, #0x0               ; =0
100959630:     	ldur	q0, [x29, #-0xf0]
100959634:     	stur	q0, [x29, #-0xb0]
100959638:     	ldur	x8, [x29, #-0xe0]
10095963c:     	stur	x8, [x29, #-0xa0]
100959640:     	adrp	x14, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100959644:     	ldr	x14, [x14, #0x388]
100959648:     	ldp	x27, x9, [sp, #0x140]
10095964c:     	ldp	x0, x13, [sp, #0x120]
100959650:     	ldr	x20, [sp, #0x130]
100959654:     	ldp	x10, x11, [sp, #0x108]
100959658:     	ldr	x12, [sp, #0x188]
10095965c:     	mov	x16, x26
100959660:     	mov	x1, x23
100959664:     	b	0x100956530 <_impl_backend$services$custom_provider_documentation_service$$$function__2_analyze_bundle+0x4cc>
100959668:     	mov	x21, #0x0               ; =0
10095966c:     	mov	x3, #0x0                ; =0
100959670:     	stp	xzr, xzr, [sp, #0x1c0]
100959674:     	mov	x4, #0x0                ; =0
100959678:     	mov	x2, #0x0                ; =0
10095967c:     	mov	x6, #0x0                ; =0
100959680:     	str	xzr, [sp, #0x1b8]
100959684:     	mov	x5, #0x0                ; =0
100959688:     	ldr	x9, [sp, #0x1e0]
10095968c:     	ldr	q0, [x9, #0x60]
100959690:     	stur	q0, [x29, #-0xb0]
100959694:     	ldr	x8, [x9, #0x70]
100959698:     	stur	x8, [x29, #-0xa0]
10095969c:     	stp	xzr, xzr, [x9, #0x68]
1009596a0:     	str	xzr, [x9, #0x60]
1009596a4:     	mov	w1, #0x163              ; =355
1009596a8:     	b	0x100959348 <_impl_backend$services$custom_provider_documentation_service$$$function__2_analyze_bundle+0x32e4>
1009596ac:     	ldr	x2, [x25, #0x160]
1009596b0:     	ldr	x0, [sp, #0x1e0]
1009596b4:     	ldr	x1, [sp, #0x180]
1009596b8:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
1009596bc:     	mov	x21, x0
1009596c0:     	cbz	x0, 0x100959814 <_impl_backend$services$custom_provider_documentation_service$$$function__2_analyze_bundle+0x37b0>
1009596c4:     	mov	w8, #0x1bd              ; =445
1009596c8:     	ldr	x9, [sp, #0x190]
1009596cc:     	str	w8, [x9, #0x28]
1009596d0:     	ldr	x2, [x22, #0x108]
1009596d4:     	ldr	x0, [sp, #0x1e0]
1009596d8:     	mov	x1, x21
1009596dc:     	bl	0x10257083c <_CALL_FUNCTION_WITH_POS_ARGS1>
1009596e0:     	mov	x20, x0
1009596e4:     	ldr	x8, [x21]
1009596e8:     	subs	x8, x8, #0x1
1009596ec:     	str	x8, [x21]
1009596f0:     	b.ne	0x100959704 <_impl_backend$services$custom_provider_documentation_service$$$function__2_analyze_bundle+0x36a0>
1009596f4:     	ldr	x8, [x21, #0x8]
1009596f8:     	ldr	x8, [x8, #0x30]
1009596fc:     	mov	x0, x21
100959700:     	blr	x8
100959704:     	cbz	x20, 0x100959420 <_impl_backend$services$custom_provider_documentation_service$$$function__2_analyze_bundle+0x33bc>
100959708:     	mov	x0, x20
10095970c:     	bl	0x100954fac <_CHECK_IF_TRUE>
100959710:     	cmn	w0, #0x1
100959714:     	b.eq	0x100959fb4 <_impl_backend$services$custom_provider_documentation_service$$$function__2_analyze_bundle+0x3f50>
100959718:     	mov	x21, x0
10095971c:     	ldr	x8, [x20]
100959720:     	subs	x8, x8, #0x1
100959724:     	str	x8, [x20]
100959728:     	b.ne	0x10095973c <_impl_backend$services$custom_provider_documentation_service$$$function__2_analyze_bundle+0x36d8>
10095972c:     	ldr	x8, [x20, #0x8]
100959730:     	ldr	x8, [x8, #0x30]
100959734:     	mov	x0, x20
100959738:     	blr	x8
10095973c:     	cbz	w21, 0x100959878 <_impl_backend$services$custom_provider_documentation_service$$$function__2_analyze_bundle+0x3814>
100959740:     	ldr	x2, [x25, #0x160]
100959744:     	ldr	x0, [sp, #0x1e0]
100959748:     	ldr	x1, [sp, #0x180]
10095974c:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
100959750:     	mov	x21, x0
100959754:     	cbz	x0, 0x10095a854 <_impl_backend$services$custom_provider_documentation_service$$$function__2_analyze_bundle+0x47f0>
100959758:     	mov	w8, #0x1be              ; =446
10095975c:     	ldr	x9, [sp, #0x190]
100959760:     	str	w8, [x9, #0x28]
100959764:     	ldr	x2, [x22, #0x108]
100959768:     	ldr	x0, [sp, #0x1e0]
10095976c:     	mov	x1, x21
100959770:     	bl	0x10257083c <_CALL_FUNCTION_WITH_POS_ARGS1>
100959774:     	mov	x20, x0
100959778:     	ldr	x8, [x21]
10095977c:     	subs	x8, x8, #0x1
100959780:     	str	x8, [x21]
100959784:     	b.ne	0x100959798 <_impl_backend$services$custom_provider_documentation_service$$$function__2_analyze_bundle+0x3734>
100959788:     	ldr	x8, [x21, #0x8]
10095978c:     	ldr	x8, [x8, #0x30]
100959790:     	mov	x0, x21
100959794:     	blr	x8
100959798:     	cbz	x20, 0x10095a850 <_impl_backend$services$custom_provider_documentation_service$$$function__2_analyze_bundle+0x47ec>
10095979c:     	mov	x0, x20
1009597a0:     	bl	0x100954fac <_CHECK_IF_TRUE>
1009597a4:     	cmp	w0, #0x1
1009597a8:     	b.eq	0x10095a7c0 <_impl_backend$services$custom_provider_documentation_service$$$function__2_analyze_bundle+0x475c>
1009597ac:     	cmn	w0, #0x1
1009597b0:     	b.ne	0x10095a790 <_impl_backend$services$custom_provider_documentation_service$$$function__2_analyze_bundle+0x472c>
1009597b4:     	ldr	x9, [sp, #0x1e0]
1009597b8:     	ldr	q0, [x9, #0x60]
1009597bc:     	stur	q0, [x29, #-0xb0]
1009597c0:     	ldr	x8, [x9, #0x70]
1009597c4:     	stur	x8, [x29, #-0xa0]
1009597c8:     	stp	xzr, xzr, [x9, #0x68]
1009597cc:     	str	xzr, [x9, #0x60]
1009597d0:     	ldr	x8, [x20]
1009597d4:     	subs	x8, x8, #0x1
1009597d8:     	str	x8, [x20]
1009597dc:     	b.ne	0x1009597f0 <_impl_backend$services$custom_provider_documentation_service$$$function__2_analyze_bundle+0x378c>
1009597e0:     	ldr	x8, [x20, #0x8]
1009597e4:     	ldr	x8, [x8, #0x30]
1009597e8:     	mov	x0, x20
1009597ec:     	blr	x8
1009597f0:     	mov	x21, #0x0               ; =0
1009597f4:     	mov	x3, #0x0                ; =0
1009597f8:     	stp	xzr, xzr, [sp, #0x1c0]
1009597fc:     	mov	x2, #0x0                ; =0
100959800:     	mov	x6, #0x0                ; =0
100959804:     	str	xzr, [sp, #0x1b8]
100959808:     	mov	x22, #0x0               ; =0
10095980c:     	mov	x5, #0x0                ; =0
100959810:     	b	0x10095a88c <_impl_backend$services$custom_provider_documentation_service$$$function__2_analyze_bundle+0x4828>
100959814:     	mov	x3, #0x0                ; =0
100959818:     	stp	xzr, xzr, [sp, #0x1c0]
10095981c:     	mov	x2, #0x0                ; =0
100959820:     	mov	x6, #0x0                ; =0
100959824:     	str	xzr, [sp, #0x1b8]
100959828:     	mov	x22, #0x0               ; =0
10095982c:     	mov	x5, #0x0                ; =0
100959830:     	ldr	x9, [sp, #0x1e0]
100959834:     	ldr	q0, [x9, #0x60]
100959838:     	stur	q0, [x29, #-0xb0]
10095983c:     	ldr	x8, [x9, #0x70]
100959840:     	stur	x8, [x29, #-0xa0]
100959844:     	stp	xzr, xzr, [x9, #0x68]
100959848:     	str	xzr, [x9, #0x60]
10095984c:     	mov	w1, #0x1bd              ; =445
100959850:     	ldp	x27, x9, [sp, #0x140]
100959854:     	ldp	x0, x13, [sp, #0x120]
100959858:     	ldr	x20, [sp, #0x130]
10095985c:     	ldp	x10, x11, [sp, #0x108]
100959860:     	ldp	x14, x12, [sp, #0x180]
100959864:     	ldr	x15, [sp, #0x168]
100959868:     	mov	x16, x26
10095986c:     	ldr	x17, [sp, #0x178]
100959870:     	mov	x4, x24
100959874:     	b	0x100956530 <_impl_backend$services$custom_provider_documentation_service$$$function__2_analyze_bundle+0x4cc>
100959878:     	str	x24, [sp, #0x150]
10095987c:     	mov	x20, x26
100959880:     	mov	w8, #0x1c0              ; =448
100959884:     	ldr	x9, [sp, #0x190]
100959888:     	str	w8, [x9, #0x28]
10095988c:     	ldr	x2, [x23, #0x158]
100959890:     	ldr	x0, [sp, #0x1e0]
100959894:     	ldr	x1, [sp, #0x1d0]
100959898:     	ldr	x3, [sp, #0x150]
10095989c:     	bl	0x102575514 <_CALL_METHOD_WITH_SINGLE_ARG>
1009598a0:     	cbz	x0, 0x100959980 <_impl_backend$services$custom_provider_documentation_service$$$function__2_analyze_bundle+0x391c>
1009598a4:     	mov	x26, x0
1009598a8:     	ldr	x9, [sp, #0x178]
1009598ac:     	ldr	x8, [x9]
1009598b0:     	subs	x8, x8, #0x1
1009598b4:     	str	x8, [x9]
1009598b8:     	b.ne	0x1009598cc <_impl_backend$services$custom_provider_documentation_service$$$function__2_analyze_bundle+0x3868>
1009598bc:     	ldr	x0, [sp, #0x178]
1009598c0:     	ldr	x8, [x0, #0x8]
1009598c4:     	ldr	x8, [x8, #0x30]
1009598c8:     	blr	x8
1009598cc:     	adrp	x1, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
1009598d0:     	ldr	x1, [x1, #0x98]
1009598d4:     	ldr	x0, [sp, #0x180]
1009598d8:     	bl	0x102592cc4 <dyld_stub_binder+0x102592cc4>
1009598dc:     	cbz	w0, 0x100959c20 <_impl_backend$services$custom_provider_documentation_service$$$function__2_analyze_bundle+0x3bbc>
1009598e0:     	cmn	w0, #0x1
1009598e4:     	b.ne	0x100959c38 <_impl_backend$services$custom_provider_documentation_service$$$function__2_analyze_bundle+0x3bd4>
1009598e8:     	mov	x21, #0x0               ; =0
1009598ec:     	mov	x3, #0x0                ; =0
1009598f0:     	stp	xzr, xzr, [sp, #0x1c0]
1009598f4:     	mov	x2, #0x0                ; =0
1009598f8:     	mov	x6, #0x0                ; =0
1009598fc:     	str	xzr, [sp, #0x1b8]
100959900:     	mov	x22, #0x0               ; =0
100959904:     	mov	x5, #0x0                ; =0
100959908:     	ldr	x9, [sp, #0x1e0]
10095990c:     	ldr	q0, [x9, #0x60]
100959910:     	stur	q0, [x29, #-0xb0]
100959914:     	ldr	x8, [x9, #0x70]
100959918:     	stur	x8, [x29, #-0xa0]
10095991c:     	stp	xzr, xzr, [x9, #0x68]
100959920:     	str	xzr, [x9, #0x60]
100959924:     	mov	w1, #0x1c3              ; =451
100959928:     	b	0x10095a1c4 <_impl_backend$services$custom_provider_documentation_service$$$function__2_analyze_bundle+0x4160>
10095992c:     	adrp	x8, 0x10260b000 <__MergedGlobals.147+0xe18>
100959930:     	ldr	x2, [x8, #0x128]
100959934:     	sub	x1, x29, #0xb0
100959938:     	ldr	x0, [sp, #0x1e0]
10095993c:     	bl	0x10256ea78 <_RAISE_CURRENT_EXCEPTION_NAME_ERROR>
100959940:     	mov	x21, #0x0               ; =0
100959944:     	mov	x3, #0x0                ; =0
100959948:     	stp	xzr, xzr, [sp, #0x1c0]
10095994c:     	mov	x4, #0x0                ; =0
100959950:     	mov	x2, #0x0                ; =0
100959954:     	mov	x6, #0x0                ; =0
100959958:     	str	xzr, [sp, #0x1b8]
10095995c:     	mov	x22, #0x0               ; =0
100959960:     	mov	x5, #0x0                ; =0
100959964:     	mov	x28, #0x0               ; =0
100959968:     	mov	x15, #0x0               ; =0
10095996c:     	mov	x17, #0x0               ; =0
100959970:     	mov	x10, #0x0               ; =0
100959974:     	mov	x14, #0x0               ; =0
100959978:     	mov	x13, #0x0               ; =0
10095997c:     	b	0x1009588c8 <_impl_backend$services$custom_provider_documentation_service$$$function__2_analyze_bundle+0x2864>
100959980:     	mov	x21, #0x0               ; =0
100959984:     	mov	x3, #0x0                ; =0
100959988:     	stp	xzr, xzr, [sp, #0x1c0]
10095998c:     	mov	x2, #0x0                ; =0
100959990:     	mov	x6, #0x0                ; =0
100959994:     	str	xzr, [sp, #0x1b8]
100959998:     	mov	x22, #0x0               ; =0
10095999c:     	mov	x5, #0x0                ; =0
1009599a0:     	ldr	x9, [sp, #0x1e0]
1009599a4:     	ldr	q0, [x9, #0x60]
1009599a8:     	stur	q0, [x29, #-0xb0]
1009599ac:     	ldr	x8, [x9, #0x70]
1009599b0:     	stur	x8, [x29, #-0xa0]
1009599b4:     	stp	xzr, xzr, [x9, #0x68]
1009599b8:     	str	xzr, [x9, #0x60]
1009599bc:     	mov	w1, #0x1c0              ; =448
1009599c0:     	ldp	x9, x4, [sp, #0x148]
1009599c4:     	mov	x16, x20
1009599c8:     	ldp	x0, x13, [sp, #0x120]
1009599cc:     	ldr	x27, [sp, #0x140]
1009599d0:     	ldr	x20, [sp, #0x130]
1009599d4:     	ldp	x10, x11, [sp, #0x108]
1009599d8:     	ldp	x14, x12, [sp, #0x180]
1009599dc:     	ldr	x15, [sp, #0x168]
1009599e0:     	ldr	x17, [sp, #0x178]
1009599e4:     	b	0x100956530 <_impl_backend$services$custom_provider_documentation_service$$$function__2_analyze_bundle+0x4cc>
1009599e8:     	adrp	x8, 0x10260b000 <__MergedGlobals.147+0xe18>
1009599ec:     	ldr	x2, [x8, #0x210]
1009599f0:     	mov	w9, #0x165              ; =357
1009599f4:     	ldr	x8, [sp, #0x190]
1009599f8:     	str	w9, [x8, #0x28]
1009599fc:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100959a00:     	ldr	x8, [x8, #0x1e8]
100959a04:     	ldr	x1, [x8]
100959a08:     	ldr	x20, [sp, #0x1e0]
100959a0c:     	mov	x0, x20
100959a10:     	bl	0x10256a528 <_CALL_FUNCTION_WITH_SINGLE_ARG>
100959a14:     	stur	x0, [x29, #-0xb0]
100959a18:     	sub	x1, x29, #0xb0
100959a1c:     	mov	x0, x20
100959a20:     	bl	0x102413e7c <_RAISE_EXCEPTION_WITH_TYPE>
100959a24:     	mov	w1, #0x165              ; =357
100959a28:     	mov	x21, #0x0               ; =0
100959a2c:     	mov	x3, #0x0                ; =0
100959a30:     	stp	xzr, xzr, [sp, #0x1c0]
100959a34:     	mov	x4, #0x0                ; =0
100959a38:     	mov	x2, #0x0                ; =0
100959a3c:     	mov	x6, #0x0                ; =0
100959a40:     	str	xzr, [sp, #0x1b8]
100959a44:     	mov	x5, #0x0                ; =0
100959a48:     	b	0x100959348 <_impl_backend$services$custom_provider_documentation_service$$$function__2_analyze_bundle+0x32e4>
100959a4c:     	mov	w8, #0x166              ; =358
100959a50:     	ldp	x10, x9, [sp, #0x190]
100959a54:     	str	w8, [x10, #0x28]
100959a58:     	ldp	x8, x0, [sp, #0x1d8]
100959a5c:     	stp	x9, x8, [x29, #-0x90]
100959a60:     	adrp	x8, 0x10260b000 <__MergedGlobals.147+0xe18>
100959a64:     	ldr	x2, [x8, #0x218]
100959a68:     	sub	x3, x29, #0x90
100959a6c:     	ldr	x1, [sp, #0x1d0]
100959a70:     	bl	0x102575604 <_CALL_METHOD_WITH_ARGS2>
100959a74:     	str	x0, [sp, #0x160]
100959a78:     	cbz	x0, 0x10095a014 <_impl_backend$services$custom_provider_documentation_service$$$function__2_analyze_bundle+0x3fb0>
100959a7c:     	ldr	x2, [x25, #0x160]
100959a80:     	ldr	x0, [sp, #0x1e0]
100959a84:     	ldr	x1, [sp, #0x160]
100959a88:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
100959a8c:     	cbz	x0, 0x10095a910 <_impl_backend$services$custom_provider_documentation_service$$$function__2_analyze_bundle+0x48ac>
100959a90:     	mov	x20, x0
100959a94:     	mov	w8, #0x169              ; =361
100959a98:     	ldr	x9, [sp, #0x190]
100959a9c:     	str	w8, [x9, #0x28]
100959aa0:     	adrp	x8, 0x10260b000 <__MergedGlobals.147+0xe18>
100959aa4:     	ldr	x2, [x8, #0x220]
100959aa8:     	ldr	x0, [sp, #0x1e0]
100959aac:     	mov	x1, x20
100959ab0:     	bl	0x10257083c <_CALL_FUNCTION_WITH_POS_ARGS1>
100959ab4:     	mov	x21, x0
100959ab8:     	ldr	x8, [x20]
100959abc:     	subs	x8, x8, #0x1
100959ac0:     	str	x8, [x20]
100959ac4:     	b.ne	0x100959ad8 <_impl_backend$services$custom_provider_documentation_service$$$function__2_analyze_bundle+0x3a74>
100959ac8:     	ldr	x8, [x20, #0x8]
100959acc:     	ldr	x8, [x8, #0x30]
100959ad0:     	mov	x0, x20
100959ad4:     	blr	x8
100959ad8:     	cbz	x21, 0x10095a910 <_impl_backend$services$custom_provider_documentation_service$$$function__2_analyze_bundle+0x48ac>
100959adc:     	mov	x0, x21
100959ae0:     	bl	0x100954fac <_CHECK_IF_TRUE>
100959ae4:     	cmn	w0, #0x1
100959ae8:     	b.ne	0x10095a894 <_impl_backend$services$custom_provider_documentation_service$$$function__2_analyze_bundle+0x4830>
100959aec:     	ldr	x9, [sp, #0x1e0]
100959af0:     	ldr	q0, [x9, #0x60]
100959af4:     	stur	q0, [x29, #-0xb0]
100959af8:     	ldr	x8, [x9, #0x70]
100959afc:     	stur	x8, [x29, #-0xa0]
100959b00:     	stp	xzr, xzr, [x9, #0x68]
100959b04:     	str	xzr, [x9, #0x60]
100959b08:     	ldr	x8, [x21]
100959b0c:     	subs	x8, x8, #0x1
100959b10:     	str	x8, [x21]
100959b14:     	b.ne	0x10095a92c <_impl_backend$services$custom_provider_documentation_service$$$function__2_analyze_bundle+0x48c8>
100959b18:     	ldr	x8, [x21, #0x8]
100959b1c:     	ldr	x8, [x8, #0x30]
100959b20:     	mov	x0, x21
100959b24:     	blr	x8
100959b28:     	b	0x10095a92c <_impl_backend$services$custom_provider_documentation_service$$$function__2_analyze_bundle+0x48c8>
100959b2c:     	sub	x1, x29, #0xb0
100959b30:     	ldr	x0, [sp, #0x1e0]
100959b34:     	bl	0x10241475c <_RERAISE_EXCEPTION>
100959b38:     	tbz	w0, #0x0, 0x10095b4c0 <_impl_backend$services$custom_provider_documentation_service$$$function__2_analyze_bundle+0x545c>
100959b3c:     	mov	w23, #0x0               ; =0
100959b40:     	ldur	x8, [x29, #-0xa0]
100959b44:     	cbz	x8, 0x1009595b8 <_impl_backend$services$custom_provider_documentation_service$$$function__2_analyze_bundle+0x3554>
100959b48:     	ldr	x9, [x8, #0x18]
100959b4c:     	ldr	x10, [sp, #0x190]
100959b50:     	cmp	x9, x10
100959b54:     	b.ne	0x1009595b8 <_impl_backend$services$custom_provider_documentation_service$$$function__2_analyze_bundle+0x3554>
100959b58:     	ldr	w8, [x8, #0x24]
100959b5c:     	ldr	x9, [sp, #0x190]
100959b60:     	str	w8, [x9, #0x28]
100959b64:     	b	0x1009595b8 <_impl_backend$services$custom_provider_documentation_service$$$function__2_analyze_bundle+0x3554>
100959b68:     	ldr	x20, [sp, #0x1e0]
100959b6c:     	ldr	x28, [x20, #0x140]
100959b70:     	ldr	x8, [x28]
100959b74:     	add	x8, x8, #0x1
100959b78:     	str	x8, [x28]
100959b7c:     	adrp	x8, 0x10260b000 <__MergedGlobals.147+0xe18>
100959b80:     	ldr	x27, [x8, #0x150]
100959b84:     	mov	x0, x20
100959b88:     	mov	w1, #0x2                ; =2
100959b8c:     	bl	0x102416350 <_MAKE_TUPLE_EMPTY>
100959b90:     	mov	x23, x0
100959b94:     	ldr	x8, [x27]
100959b98:     	add	x8, x8, #0x1
100959b9c:     	str	x8, [x27]
100959ba0:     	str	x27, [x0, #0x18]
100959ba4:     	ldr	x2, [x25, #0x48]
100959ba8:     	mov	x0, x20
100959bac:     	mov	x20, x28
100959bb0:     	mov	x1, x28
100959bb4:     	bl	0x10241882c <_BUILTIN_FORMAT>
100959bb8:     	cbz	x0, 0x10095a0f8 <_impl_backend$services$custom_provider_documentation_service$$$function__2_analyze_bundle+0x4094>
100959bbc:     	str	x0, [x23, #0x20]
100959bc0:     	ldr	x0, [x25, #0x48]
100959bc4:     	mov	x1, x23
100959bc8:     	bl	0x102592ee0 <dyld_stub_binder+0x102592ee0>
100959bcc:     	mov	x21, x0
100959bd0:     	ldr	x8, [x23]
100959bd4:     	subs	x8, x8, #0x1
100959bd8:     	str	x8, [x23]
100959bdc:     	b.eq	0x10095a22c <_impl_backend$services$custom_provider_documentation_service$$$function__2_analyze_bundle+0x41c8>
100959be0:     	ldr	x9, [sp, #0x108]
100959be4:     	ldr	x8, [x9]
100959be8:     	subs	x8, x8, #0x1
100959bec:     	str	x8, [x9]
100959bf0:     	b.eq	0x10095a250 <_impl_backend$services$custom_provider_documentation_service$$$function__2_analyze_bundle+0x41ec>
100959bf4:     	ldr	x8, [x20]
100959bf8:     	subs	x8, x8, #0x1
100959bfc:     	str	x8, [x20]
100959c00:     	b.eq	0x10095a270 <_impl_backend$services$custom_provider_documentation_service$$$function__2_analyze_bundle+0x420c>
100959c04:     	ldr	x8, [sp, #0x1e0]
100959c08:     	ldr	x9, [x8, #0x140]
100959c0c:     	ldr	x10, [sp, #0x1c8]
100959c10:     	str	x10, [x8, #0x140]
100959c14:     	str	x9, [sp, #0x180]
100959c18:     	cbnz	x9, 0x10095a298 <_impl_backend$services$custom_provider_documentation_service$$$function__2_analyze_bundle+0x4234>
100959c1c:     	b	0x10095a2ac <_impl_backend$services$custom_provider_documentation_service$$$function__2_analyze_bundle+0x4248>
100959c20:     	adrp	x9, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100959c24:     	ldr	x9, [x9, #0x388]
100959c28:     	ldr	x8, [x9]
100959c2c:     	add	x8, x8, #0x1
100959c30:     	str	x8, [x9]
100959c34:     	b	0x100959c74 <_impl_backend$services$custom_provider_documentation_service$$$function__2_analyze_bundle+0x3c10>
100959c38:     	mov	w8, #0x1c1              ; =449
100959c3c:     	ldr	x9, [sp, #0x190]
100959c40:     	str	w8, [x9, #0x28]
100959c44:     	ldp	x9, x0, [sp, #0x1d8]
100959c48:     	ldr	x8, [sp, #0x150]
100959c4c:     	stp	x9, x8, [x29, #-0x90]
100959c50:     	ldr	x8, [sp, #0x110]
100959c54:     	stp	x8, x26, [x29, #-0x80]
100959c58:     	adrp	x8, 0x10260b000 <__MergedGlobals.147+0xe18>
100959c5c:     	ldr	x2, [x8, #0x308]
100959c60:     	sub	x3, x29, #0x90
100959c64:     	ldr	x1, [sp, #0x1d0]
100959c68:     	bl	0x1025757ec <_CALL_METHOD_WITH_ARGS4>
100959c6c:     	str	x0, [sp, #0x170]
100959c70:     	cbz	x0, 0x10095a184 <_impl_backend$services$custom_provider_documentation_service$$$function__2_analyze_bundle+0x4120>
100959c74:     	ldr	x0, [sp, #0x170]
100959c78:     	bl	0x100954fac <_CHECK_IF_TRUE>
100959c7c:     	cbz	w0, 0x10095a058 <_impl_backend$services$custom_provider_documentation_service$$$function__2_analyze_bundle+0x3ff4>
100959c80:     	cmn	w0, #0x1
100959c84:     	b.ne	0x10095a0c4 <_impl_backend$services$custom_provider_documentation_service$$$function__2_analyze_bundle+0x4060>
100959c88:     	mov	x21, #0x0               ; =0
100959c8c:     	stp	xzr, xzr, [sp, #0x1c0]
100959c90:     	mov	x2, #0x0                ; =0
100959c94:     	mov	x6, #0x0                ; =0
100959c98:     	str	xzr, [sp, #0x1b8]
100959c9c:     	mov	x22, #0x0               ; =0
100959ca0:     	mov	x5, #0x0                ; =0
100959ca4:     	ldr	x9, [sp, #0x1e0]
100959ca8:     	ldr	q0, [x9, #0x60]
100959cac:     	stur	q0, [x29, #-0xb0]
100959cb0:     	ldr	x8, [x9, #0x70]
100959cb4:     	stur	x8, [x29, #-0xa0]
100959cb8:     	stp	xzr, xzr, [x9, #0x68]
100959cbc:     	str	xzr, [x9, #0x60]
100959cc0:     	mov	w1, #0x1c4              ; =452
100959cc4:     	b	0x10095a328 <_impl_backend$services$custom_provider_documentation_service$$$function__2_analyze_bundle+0x42c4>
100959cc8:     	ldr	x8, [x20]
100959ccc:     	subs	x8, x8, #0x1
100959cd0:     	str	x8, [x20]
100959cd4:     	b.ne	0x100959ce8 <_impl_backend$services$custom_provider_documentation_service$$$function__2_analyze_bundle+0x3c84>
100959cd8:     	ldr	x8, [x20, #0x8]
100959cdc:     	ldr	x8, [x8, #0x30]
100959ce0:     	mov	x0, x20
100959ce4:     	blr	x8
100959ce8:     	ldr	x2, [x25, #0x160]
100959cec:     	ldr	x0, [sp, #0x1e0]
100959cf0:     	ldr	x1, [sp, #0x168]
100959cf4:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
100959cf8:     	mov	x21, x0
100959cfc:     	cbz	x0, 0x100959f70 <_impl_backend$services$custom_provider_documentation_service$$$function__2_analyze_bundle+0x3f0c>
100959d00:     	mov	w8, #0x149              ; =329
100959d04:     	ldr	x9, [sp, #0x190]
100959d08:     	str	w8, [x9, #0x28]
100959d0c:     	adrp	x8, 0x10260b000 <__MergedGlobals.147+0xe18>
100959d10:     	ldr	x2, [x8, #0x188]
100959d14:     	ldr	x0, [sp, #0x1e0]
100959d18:     	mov	x1, x21
100959d1c:     	bl	0x10257083c <_CALL_FUNCTION_WITH_POS_ARGS1>
100959d20:     	mov	x20, x0
100959d24:     	ldr	x8, [x21]
100959d28:     	subs	x8, x8, #0x1
100959d2c:     	str	x8, [x21]
100959d30:     	b.ne	0x100959d44 <_impl_backend$services$custom_provider_documentation_service$$$function__2_analyze_bundle+0x3ce0>
100959d34:     	ldr	x8, [x21, #0x8]
100959d38:     	ldr	x8, [x8, #0x30]
100959d3c:     	mov	x0, x21
100959d40:     	blr	x8
100959d44:     	cbz	x20, 0x100959f6c <_impl_backend$services$custom_provider_documentation_service$$$function__2_analyze_bundle+0x3f08>
100959d48:     	mov	x0, x20
100959d4c:     	bl	0x100954fac <_CHECK_IF_TRUE>
100959d50:     	cmp	w0, #0x1
100959d54:     	b.eq	0x100959d94 <_impl_backend$services$custom_provider_documentation_service$$$function__2_analyze_bundle+0x3d30>
100959d58:     	cmn	w0, #0x1
100959d5c:     	b.eq	0x1009592a4 <_impl_backend$services$custom_provider_documentation_service$$$function__2_analyze_bundle+0x3240>
100959d60:     	ldr	x8, [x20]
100959d64:     	subs	x8, x8, #0x1
100959d68:     	str	x8, [x20]
100959d6c:     	b.ne	0x100959d80 <_impl_backend$services$custom_provider_documentation_service$$$function__2_analyze_bundle+0x3d1c>
100959d70:     	ldr	x8, [x20, #0x8]
100959d74:     	ldr	x8, [x8, #0x30]
100959d78:     	mov	x0, x20
100959d7c:     	blr	x8
100959d80:     	adrp	x8, 0x10260b000 <__MergedGlobals.147+0xe18>
100959d84:     	ldr	x20, [x8, #0x190]
100959d88:     	ldr	x8, [x20]
100959d8c:     	add	x8, x8, #0x1
100959d90:     	str	x8, [x20]
100959d94:     	mov	x0, x20
100959d98:     	bl	0x10256f3f4 <_BUILTIN_UNICODE1>
100959d9c:     	mov	x25, x0
100959da0:     	ldr	x8, [x20]
100959da4:     	subs	x8, x8, #0x1
100959da8:     	str	x8, [x20]
100959dac:     	b.ne	0x100959dc0 <_impl_backend$services$custom_provider_documentation_service$$$function__2_analyze_bundle+0x3d5c>
100959db0:     	ldr	x8, [x20, #0x8]
100959db4:     	ldr	x8, [x8, #0x30]
100959db8:     	mov	x0, x20
100959dbc:     	blr	x8
100959dc0:     	cbz	x25, 0x100959f6c <_impl_backend$services$custom_provider_documentation_service$$$function__2_analyze_bundle+0x3f08>
100959dc4:     	mov	w8, #0x14a              ; =330
100959dc8:     	ldr	x9, [sp, #0x190]
100959dcc:     	str	w8, [x9, #0x28]
100959dd0:     	adrp	x8, 0x10260b000 <__MergedGlobals.147+0xe18>
100959dd4:     	ldr	x2, [x8, #0x198]
100959dd8:     	ldr	x0, [sp, #0x1e0]
100959ddc:     	ldr	x1, [sp, #0x1d0]
100959de0:     	ldr	x3, [sp, #0x168]
100959de4:     	bl	0x102575514 <_CALL_METHOD_WITH_SINGLE_ARG>
100959de8:     	mov	x22, x0
100959dec:     	cbz	x0, 0x10095a1ec <_impl_backend$services$custom_provider_documentation_service$$$function__2_analyze_bundle+0x4188>
100959df0:     	mov	w8, #0x14b              ; =331
100959df4:     	ldr	x9, [sp, #0x190]
100959df8:     	str	w8, [x9, #0x28]
100959dfc:     	ldr	x8, [sp, #0x130]
100959e00:     	stp	x22, x8, [x29, #-0x90]
100959e04:     	adrp	x8, 0x10260b000 <__MergedGlobals.147+0xe18>
100959e08:     	ldr	x2, [x8, #0x1a0]
100959e0c:     	sub	x3, x29, #0x90
100959e10:     	ldr	x0, [sp, #0x1e0]
100959e14:     	ldr	x1, [sp, #0x1d0]
100959e18:     	bl	0x102575604 <_CALL_METHOD_WITH_ARGS2>
100959e1c:     	cbz	x0, 0x10095a658 <_impl_backend$services$custom_provider_documentation_service$$$function__2_analyze_bundle+0x45f4>
100959e20:     	mov	x24, x0
100959e24:     	ldr	x8, [x22]
100959e28:     	subs	x8, x8, #0x1
100959e2c:     	str	x8, [x22]
100959e30:     	b.ne	0x100959e44 <_impl_backend$services$custom_provider_documentation_service$$$function__2_analyze_bundle+0x3de0>
100959e34:     	ldr	x8, [x22, #0x8]
100959e38:     	ldr	x8, [x8, #0x30]
100959e3c:     	mov	x0, x22
100959e40:     	blr	x8
100959e44:     	adrp	x23, 0x10260b000 <__MergedGlobals.147+0xe18>
100959e48:     	add	x23, x23, #0x1a8
100959e4c:     	ldp	x21, x22, [x23, #0x8]
100959e50:     	mov	w0, #0x4                ; =4
100959e54:     	bl	0x102592fd0 <dyld_stub_binder+0x102592fd0>
100959e58:     	mov	x20, x0
100959e5c:     	mov	x1, x21
100959e60:     	mov	x2, x22
100959e64:     	bl	0x102592904 <dyld_stub_binder+0x102592904>
100959e68:     	ldr	x1, [x23, #0x18]
100959e6c:     	mov	x0, x20
100959e70:     	ldr	x2, [sp, #0x110]
100959e74:     	bl	0x102592904 <dyld_stub_binder+0x102592904>
100959e78:     	ldr	x1, [x23, #0x20]
100959e7c:     	mov	x0, x20
100959e80:     	ldr	x2, [sp, #0x178]
100959e84:     	bl	0x102592904 <dyld_stub_binder+0x102592904>
100959e88:     	ldr	x1, [x23, #0x28]
100959e8c:     	mov	x0, x20
100959e90:     	mov	x2, x25
100959e94:     	bl	0x102592904 <dyld_stub_binder+0x102592904>
100959e98:     	mov	w8, #0x14c              ; =332
100959e9c:     	ldr	x9, [sp, #0x190]
100959ea0:     	str	w8, [x9, #0x28]
100959ea4:     	ldp	x8, x0, [sp, #0x1d8]
100959ea8:     	stp	x8, x24, [x29, #-0x90]
100959eac:     	stur	x20, [x29, #-0x80]
100959eb0:     	ldr	x2, [x23]
100959eb4:     	sub	x3, x29, #0x90
100959eb8:     	ldr	x1, [sp, #0x1d0]
100959ebc:     	bl	0x1025756f8 <_CALL_METHOD_WITH_ARGS3>
100959ec0:     	mov	x21, x0
100959ec4:     	ldr	x8, [x20]
100959ec8:     	subs	x8, x8, #0x1
100959ecc:     	str	x8, [x20]
100959ed0:     	b.ne	0x100959ee4 <_impl_backend$services$custom_provider_documentation_service$$$function__2_analyze_bundle+0x3e80>
100959ed4:     	ldr	x8, [x20, #0x8]
100959ed8:     	ldr	x8, [x8, #0x30]
100959edc:     	mov	x0, x20
100959ee0:     	blr	x8
100959ee4:     	cbnz	x21, 0x10095ad3c <_impl_backend$services$custom_provider_documentation_service$$$function__2_analyze_bundle+0x4cd8>
100959ee8:     	ldr	x9, [sp, #0x1e0]
100959eec:     	ldr	q0, [x9, #0x60]
100959ef0:     	stur	q0, [x29, #-0xb0]
100959ef4:     	ldr	x8, [x9, #0x70]
100959ef8:     	stur	x8, [x29, #-0xa0]
100959efc:     	stp	xzr, xzr, [x9, #0x68]
100959f00:     	str	xzr, [x9, #0x60]
100959f04:     	str	x8, [sp, #0x220]
100959f08:     	ldur	q0, [x29, #-0xb0]
100959f0c:     	str	q0, [sp, #0x210]
100959f10:     	mov	x21, #0x0               ; =0
100959f14:     	mov	x3, #0x0                ; =0
100959f18:     	stp	xzr, xzr, [sp, #0x1c0]
100959f1c:     	mov	x4, #0x0                ; =0
100959f20:     	mov	x2, #0x0                ; =0
100959f24:     	mov	x6, #0x0                ; =0
100959f28:     	str	xzr, [sp, #0x1b8]
100959f2c:     	ldr	q0, [sp, #0x210]
100959f30:     	stur	q0, [x29, #-0xb0]
100959f34:     	ldr	x8, [sp, #0x220]
100959f38:     	stur	x8, [x29, #-0xa0]
100959f3c:     	mov	w1, #0x14c              ; =332
100959f40:     	ldp	x27, x9, [sp, #0x140]
100959f44:     	ldp	x0, x13, [sp, #0x120]
100959f48:     	ldr	x20, [sp, #0x130]
100959f4c:     	ldp	x10, x11, [sp, #0x108]
100959f50:     	ldp	x14, x12, [sp, #0x180]
100959f54:     	ldr	x15, [sp, #0x168]
100959f58:     	mov	x16, x26
100959f5c:     	ldr	x17, [sp, #0x178]
100959f60:     	mov	x22, x24
100959f64:     	mov	x5, x25
100959f68:     	b	0x100956530 <_impl_backend$services$custom_provider_documentation_service$$$function__2_analyze_bundle+0x4cc>
100959f6c:     	mov	x21, #0x0               ; =0
100959f70:     	mov	x3, #0x0                ; =0
100959f74:     	stp	xzr, xzr, [sp, #0x1c0]
100959f78:     	mov	x4, #0x0                ; =0
100959f7c:     	mov	x2, #0x0                ; =0
100959f80:     	mov	x6, #0x0                ; =0
100959f84:     	str	xzr, [sp, #0x1b8]
100959f88:     	mov	x22, #0x0               ; =0
100959f8c:     	mov	x5, #0x0                ; =0
100959f90:     	ldr	x9, [sp, #0x1e0]
100959f94:     	ldr	q0, [x9, #0x60]
100959f98:     	stur	q0, [x29, #-0xb0]
100959f9c:     	ldr	x8, [x9, #0x70]
100959fa0:     	stur	x8, [x29, #-0xa0]
100959fa4:     	stp	xzr, xzr, [x9, #0x68]
100959fa8:     	str	xzr, [x9, #0x60]
100959fac:     	mov	w1, #0x149              ; =329
100959fb0:     	b	0x100959348 <_impl_backend$services$custom_provider_documentation_service$$$function__2_analyze_bundle+0x32e4>
100959fb4:     	ldr	x9, [sp, #0x1e0]
100959fb8:     	ldr	q0, [x9, #0x60]
100959fbc:     	stur	q0, [x29, #-0xb0]
100959fc0:     	ldr	x8, [x9, #0x70]
100959fc4:     	stur	x8, [x29, #-0xa0]
100959fc8:     	stp	xzr, xzr, [x9, #0x68]
100959fcc:     	str	xzr, [x9, #0x60]
100959fd0:     	ldr	x8, [x20]
100959fd4:     	subs	x8, x8, #0x1
100959fd8:     	str	x8, [x20]
100959fdc:     	b.ne	0x100959ff0 <_impl_backend$services$custom_provider_documentation_service$$$function__2_analyze_bundle+0x3f8c>
100959fe0:     	ldr	x8, [x20, #0x8]
100959fe4:     	ldr	x8, [x8, #0x30]
100959fe8:     	mov	x0, x20
100959fec:     	blr	x8
100959ff0:     	mov	x21, #0x0               ; =0
100959ff4:     	mov	x3, #0x0                ; =0
100959ff8:     	stp	xzr, xzr, [sp, #0x1c0]
100959ffc:     	mov	x2, #0x0                ; =0
10095a000:     	mov	x6, #0x0                ; =0
10095a004:     	str	xzr, [sp, #0x1b8]
10095a008:     	mov	x22, #0x0               ; =0
10095a00c:     	mov	x5, #0x0                ; =0
10095a010:     	b	0x10095984c <_impl_backend$services$custom_provider_documentation_service$$$function__2_analyze_bundle+0x37e8>
10095a014:     	mov	x21, #0x0               ; =0
10095a018:     	mov	x3, #0x0                ; =0
10095a01c:     	stp	xzr, xzr, [sp, #0x1c0]
10095a020:     	mov	x4, #0x0                ; =0
10095a024:     	mov	x2, #0x0                ; =0
10095a028:     	mov	x6, #0x0                ; =0
10095a02c:     	str	xzr, [sp, #0x1b8]
10095a030:     	mov	x5, #0x0                ; =0
10095a034:     	ldr	x9, [sp, #0x1e0]
10095a038:     	ldr	q0, [x9, #0x60]
10095a03c:     	stur	q0, [x29, #-0xb0]
10095a040:     	ldr	x8, [x9, #0x70]
10095a044:     	stur	x8, [x29, #-0xa0]
10095a048:     	stp	xzr, xzr, [x9, #0x68]
10095a04c:     	str	xzr, [x9, #0x60]
10095a050:     	mov	w1, #0x166              ; =358
10095a054:     	b	0x100959348 <_impl_backend$services$custom_provider_documentation_service$$$function__2_analyze_bundle+0x32e4>
10095a058:     	adrp	x8, 0x10260b000 <__MergedGlobals.147+0xe18>
10095a05c:     	ldr	x1, [x8, #0x310]
10095a060:     	ldr	x0, [sp, #0x1e0]
10095a064:     	bl	0x1024129d4 <_MAKE_LIST1>
10095a068:     	mov	x21, x0
10095a06c:     	adrp	x1, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
10095a070:     	ldr	x1, [x1, #0x98]
10095a074:     	ldr	x0, [sp, #0x180]
10095a078:     	bl	0x102592cc4 <dyld_stub_binder+0x102592cc4>
10095a07c:     	cbz	w0, 0x10095a2c0 <_impl_backend$services$custom_provider_documentation_service$$$function__2_analyze_bundle+0x425c>
10095a080:     	cmn	w0, #0x1
10095a084:     	b.ne	0x10095a350 <_impl_backend$services$custom_provider_documentation_service$$$function__2_analyze_bundle+0x42ec>
10095a088:     	stp	xzr, xzr, [sp, #0x1c0]
10095a08c:     	mov	x2, #0x0                ; =0
10095a090:     	mov	x6, #0x0                ; =0
10095a094:     	str	xzr, [sp, #0x1b8]
10095a098:     	mov	x22, #0x0               ; =0
10095a09c:     	mov	x5, #0x0                ; =0
10095a0a0:     	ldr	x9, [sp, #0x1e0]
10095a0a4:     	ldr	q0, [x9, #0x60]
10095a0a8:     	stur	q0, [x29, #-0xb0]
10095a0ac:     	ldr	x8, [x9, #0x70]
10095a0b0:     	stur	x8, [x29, #-0xa0]
10095a0b4:     	stp	xzr, xzr, [x9, #0x68]
10095a0b8:     	str	xzr, [x9, #0x60]
10095a0bc:     	mov	w1, #0x1c7              ; =455
10095a0c0:     	b	0x10095a328 <_impl_backend$services$custom_provider_documentation_service$$$function__2_analyze_bundle+0x42c4>
10095a0c4:     	mov	x21, #0x0               ; =0
10095a0c8:     	stp	xzr, xzr, [sp, #0x1c0]
10095a0cc:     	stp	xzr, xzr, [sp, #0x158]
10095a0d0:     	str	xzr, [sp, #0x1b8]
10095a0d4:     	mov	x24, #0x0               ; =0
10095a0d8:     	mov	x25, #0x0               ; =0
10095a0dc:     	ldr	x23, [sp, #0x170]
10095a0e0:     	ldr	x8, [x23]
10095a0e4:     	add	x8, x8, #0x1
10095a0e8:     	str	x8, [x23]
10095a0ec:     	str	x26, [sp, #0x178]
10095a0f0:     	mov	x26, x20
10095a0f4:     	b	0x100958280 <_impl_backend$services$custom_provider_documentation_service$$$function__2_analyze_bundle+0x221c>
10095a0f8:     	ldr	x8, [sp, #0x1e0]
10095a0fc:     	ldr	q0, [x8, #0x60]
10095a100:     	stur	q0, [x29, #-0xb0]
10095a104:     	ldr	x8, [x8, #0x70]
10095a108:     	stur	x8, [x29, #-0xa0]
10095a10c:     	stp	xzr, xzr, [x21, #0x8]
10095a110:     	str	xzr, [x21]
10095a114:     	ldr	x8, [x23]
10095a118:     	subs	x8, x8, #0x1
10095a11c:     	str	x8, [x23]
10095a120:     	b.ne	0x10095a134 <_impl_backend$services$custom_provider_documentation_service$$$function__2_analyze_bundle+0x40d0>
10095a124:     	ldr	x8, [x23, #0x8]
10095a128:     	ldr	x8, [x8, #0x30]
10095a12c:     	mov	x0, x23
10095a130:     	blr	x8
10095a134:     	ldur	q0, [x29, #-0xb0]
10095a138:     	stur	q0, [x29, #-0x90]
10095a13c:     	ldur	x8, [x29, #-0xa0]
10095a140:     	stur	x8, [x29, #-0x80]
10095a144:     	stp	xzr, xzr, [x29, #-0xa8]
10095a148:     	stur	xzr, [x29, #-0xb0]
10095a14c:     	ldr	x8, [x20]
10095a150:     	subs	x8, x8, #0x1
10095a154:     	str	x8, [x20]
10095a158:     	b.ne	0x10095a16c <_impl_backend$services$custom_provider_documentation_service$$$function__2_analyze_bundle+0x4108>
10095a15c:     	mov	x0, x20
10095a160:     	ldr	x8, [x20, #0x8]
10095a164:     	ldr	x8, [x8, #0x30]
10095a168:     	blr	x8
10095a16c:     	ldur	q0, [x29, #-0x90]
10095a170:     	stur	q0, [x29, #-0xb0]
10095a174:     	ldur	x8, [x29, #-0x80]
10095a178:     	stur	x8, [x29, #-0xa0]
10095a17c:     	mov	w23, #0x13f             ; =319
10095a180:     	b	0x1009595b8 <_impl_backend$services$custom_provider_documentation_service$$$function__2_analyze_bundle+0x3554>
10095a184:     	mov	x21, #0x0               ; =0
10095a188:     	mov	x3, #0x0                ; =0
10095a18c:     	stp	xzr, xzr, [sp, #0x1c0]
10095a190:     	mov	x2, #0x0                ; =0
10095a194:     	mov	x6, #0x0                ; =0
10095a198:     	str	xzr, [sp, #0x1b8]
10095a19c:     	mov	x22, #0x0               ; =0
10095a1a0:     	mov	x5, #0x0                ; =0
10095a1a4:     	ldr	x9, [sp, #0x1e0]
10095a1a8:     	ldr	q0, [x9, #0x60]
10095a1ac:     	stur	q0, [x29, #-0xb0]
10095a1b0:     	ldr	x8, [x9, #0x70]
10095a1b4:     	stur	x8, [x29, #-0xa0]
10095a1b8:     	stp	xzr, xzr, [x9, #0x68]
10095a1bc:     	str	xzr, [x9, #0x60]
10095a1c0:     	mov	w1, #0x1c1              ; =449
10095a1c4:     	ldp	x9, x4, [sp, #0x148]
10095a1c8:     	mov	x17, x26
10095a1cc:     	mov	x16, x20
10095a1d0:     	ldp	x0, x13, [sp, #0x120]
10095a1d4:     	ldr	x27, [sp, #0x140]
10095a1d8:     	ldr	x20, [sp, #0x130]
10095a1dc:     	ldp	x10, x11, [sp, #0x108]
10095a1e0:     	ldp	x14, x12, [sp, #0x180]
10095a1e4:     	ldr	x15, [sp, #0x168]
10095a1e8:     	b	0x100956530 <_impl_backend$services$custom_provider_documentation_service$$$function__2_analyze_bundle+0x4cc>
10095a1ec:     	mov	x21, #0x0               ; =0
10095a1f0:     	mov	x3, #0x0                ; =0
10095a1f4:     	stp	xzr, xzr, [sp, #0x1c0]
10095a1f8:     	mov	x4, #0x0                ; =0
10095a1fc:     	mov	x2, #0x0                ; =0
10095a200:     	mov	x6, #0x0                ; =0
10095a204:     	str	xzr, [sp, #0x1b8]
10095a208:     	ldr	x9, [sp, #0x1e0]
10095a20c:     	ldr	q0, [x9, #0x60]
10095a210:     	stur	q0, [x29, #-0xb0]
10095a214:     	ldr	x8, [x9, #0x70]
10095a218:     	stur	x8, [x29, #-0xa0]
10095a21c:     	stp	xzr, xzr, [x9, #0x68]
10095a220:     	str	xzr, [x9, #0x60]
10095a224:     	mov	w1, #0x14a              ; =330
10095a228:     	b	0x10095a694 <_impl_backend$services$custom_provider_documentation_service$$$function__2_analyze_bundle+0x4630>
10095a22c:     	ldr	x8, [x23, #0x8]
10095a230:     	ldr	x8, [x8, #0x30]
10095a234:     	mov	x0, x23
10095a238:     	blr	x8
10095a23c:     	ldr	x9, [sp, #0x108]
10095a240:     	ldr	x8, [x9]
10095a244:     	subs	x8, x8, #0x1
10095a248:     	str	x8, [x9]
10095a24c:     	b.ne	0x100959bf4 <_impl_backend$services$custom_provider_documentation_service$$$function__2_analyze_bundle+0x3b90>
10095a250:     	ldr	x0, [sp, #0x108]
10095a254:     	ldr	x8, [x0, #0x8]
10095a258:     	ldr	x8, [x8, #0x30]
10095a25c:     	blr	x8
10095a260:     	ldr	x8, [x20]
10095a264:     	subs	x8, x8, #0x1
10095a268:     	str	x8, [x20]
10095a26c:     	b.ne	0x100959c04 <_impl_backend$services$custom_provider_documentation_service$$$function__2_analyze_bundle+0x3ba0>
10095a270:     	mov	x0, x20
10095a274:     	ldr	x8, [x20, #0x8]
10095a278:     	ldr	x8, [x8, #0x30]
10095a27c:     	blr	x8
10095a280:     	ldr	x8, [sp, #0x1e0]
10095a284:     	ldr	x9, [x8, #0x140]
10095a288:     	ldr	x10, [sp, #0x1c8]
10095a28c:     	str	x10, [x8, #0x140]
10095a290:     	str	x9, [sp, #0x180]
10095a294:     	cbz	x9, 0x10095a2ac <_impl_backend$services$custom_provider_documentation_service$$$function__2_analyze_bundle+0x4248>
10095a298:     	ldr	x9, [sp, #0x180]
10095a29c:     	ldr	x8, [x9]
10095a2a0:     	subs	x8, x8, #0x1
10095a2a4:     	str	x8, [x9]
10095a2a8:     	b.eq	0x10095a6bc <_impl_backend$services$custom_provider_documentation_service$$$function__2_analyze_bundle+0x4658>
10095a2ac:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
10095a2b0:     	ldr	x8, [x8, #0x388]
10095a2b4:     	str	x8, [sp, #0x180]
10095a2b8:     	str	x21, [sp, #0x108]
10095a2bc:     	b	0x100958a34 <_impl_backend$services$custom_provider_documentation_service$$$function__2_analyze_bundle+0x29d0>
10095a2c0:     	ldr	x0, [sp, #0x108]
10095a2c4:     	bl	0x100954fac <_CHECK_IF_TRUE>
10095a2c8:     	cmp	w0, #0x1
10095a2cc:     	b.ne	0x10095a2dc <_impl_backend$services$custom_provider_documentation_service$$$function__2_analyze_bundle+0x4278>
10095a2d0:     	mov	x0, x21
10095a2d4:     	ldr	x1, [sp, #0x108]
10095a2d8:     	bl	0x102411a30 <_LIST_APPEND0>
10095a2dc:     	ldr	x0, [sp, #0x150]
10095a2e0:     	bl	0x100954fac <_CHECK_IF_TRUE>
10095a2e4:     	cbz	w0, 0x10095a52c <_impl_backend$services$custom_provider_documentation_service$$$function__2_analyze_bundle+0x44c8>
10095a2e8:     	cmn	w0, #0x1
10095a2ec:     	b.ne	0x10095a53c <_impl_backend$services$custom_provider_documentation_service$$$function__2_analyze_bundle+0x44d8>
10095a2f0:     	stp	xzr, xzr, [sp, #0x1c0]
10095a2f4:     	mov	x2, #0x0                ; =0
10095a2f8:     	mov	x6, #0x0                ; =0
10095a2fc:     	str	xzr, [sp, #0x1b8]
10095a300:     	mov	x22, #0x0               ; =0
10095a304:     	mov	x5, #0x0                ; =0
10095a308:     	ldr	x9, [sp, #0x1e0]
10095a30c:     	ldr	q0, [x9, #0x60]
10095a310:     	stur	q0, [x29, #-0xb0]
10095a314:     	ldr	x8, [x9, #0x70]
10095a318:     	stur	x8, [x29, #-0xa0]
10095a31c:     	stp	xzr, xzr, [x9, #0x68]
10095a320:     	str	xzr, [x9, #0x60]
10095a324:     	mov	w1, #0x1cf              ; =463
10095a328:     	ldp	x9, x4, [sp, #0x148]
10095a32c:     	mov	x17, x26
10095a330:     	mov	x16, x20
10095a334:     	ldp	x0, x13, [sp, #0x120]
10095a338:     	ldr	x27, [sp, #0x140]
10095a33c:     	ldr	x20, [sp, #0x130]
10095a340:     	ldp	x10, x11, [sp, #0x108]
10095a344:     	ldp	x14, x12, [sp, #0x180]
10095a348:     	ldp	x15, x3, [sp, #0x168]
10095a34c:     	b	0x100956530 <_impl_backend$services$custom_provider_documentation_service$$$function__2_analyze_bundle+0x4cc>
10095a350:     	adrp	x8, 0x10260b000 <__MergedGlobals.147+0xe18>
10095a354:     	ldr	x23, [x8, #0x318]
10095a358:     	ldr	x22, [sp, #0x1e0]
10095a35c:     	mov	x0, x22
10095a360:     	mov	w1, #0x5                ; =5
10095a364:     	bl	0x102416350 <_MAKE_TUPLE_EMPTY>
10095a368:     	mov	x24, x0
10095a36c:     	ldr	x8, [x23]
10095a370:     	add	x8, x8, #0x1
10095a374:     	str	x8, [x23]
10095a378:     	str	x23, [x0, #0x18]
10095a37c:     	ldr	x2, [x25, #0x160]
10095a380:     	mov	x0, x22
10095a384:     	ldr	x1, [sp, #0x180]
10095a388:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
10095a38c:     	cbz	x0, 0x10095a6f0 <_impl_backend$services$custom_provider_documentation_service$$$function__2_analyze_bundle+0x468c>
10095a390:     	mov	x23, x0
10095a394:     	mov	w8, #0x1ca              ; =458
10095a398:     	ldr	x9, [sp, #0x190]
10095a39c:     	str	w8, [x9, #0x28]
10095a3a0:     	adrp	x8, 0x10260b000 <__MergedGlobals.147+0xe18>
10095a3a4:     	ldr	x2, [x8, #0x320]
10095a3a8:     	ldr	x0, [sp, #0x1e0]
10095a3ac:     	mov	x1, x23
10095a3b0:     	bl	0x1025700ec <_CALL_FUNCTION_WITH_POS_ARGS2>
10095a3b4:     	mov	x22, x0
10095a3b8:     	ldr	x8, [x23]
10095a3bc:     	subs	x8, x8, #0x1
10095a3c0:     	str	x8, [x23]
10095a3c4:     	b.ne	0x10095a3d8 <_impl_backend$services$custom_provider_documentation_service$$$function__2_analyze_bundle+0x4374>
10095a3c8:     	ldr	x8, [x23, #0x8]
10095a3cc:     	ldr	x8, [x8, #0x30]
10095a3d0:     	mov	x0, x23
10095a3d4:     	blr	x8
10095a3d8:     	cbz	x22, 0x10095a6f0 <_impl_backend$services$custom_provider_documentation_service$$$function__2_analyze_bundle+0x468c>
10095a3dc:     	ldr	x2, [x25, #0x48]
10095a3e0:     	ldr	x0, [sp, #0x1e0]
10095a3e4:     	mov	x1, x22
10095a3e8:     	bl	0x10241882c <_BUILTIN_FORMAT>
10095a3ec:     	mov	x23, x0
10095a3f0:     	ldr	x8, [x22]
10095a3f4:     	subs	x8, x8, #0x1
10095a3f8:     	str	x8, [x22]
10095a3fc:     	b.ne	0x10095a410 <_impl_backend$services$custom_provider_documentation_service$$$function__2_analyze_bundle+0x43ac>
10095a400:     	ldr	x8, [x22, #0x8]
10095a404:     	ldr	x8, [x8, #0x30]
10095a408:     	mov	x0, x22
10095a40c:     	blr	x8
10095a410:     	cbz	x23, 0x10095a6f0 <_impl_backend$services$custom_provider_documentation_service$$$function__2_analyze_bundle+0x468c>
10095a414:     	str	x23, [x24, #0x20]
10095a418:     	adrp	x8, 0x10260b000 <__MergedGlobals.147+0xe18>
10095a41c:     	ldr	x8, [x8, #0x328]
10095a420:     	ldr	x9, [x8]
10095a424:     	add	x9, x9, #0x1
10095a428:     	str	x9, [x8]
10095a42c:     	str	x8, [x24, #0x28]
10095a430:     	ldr	x2, [x25, #0x160]
10095a434:     	ldr	x0, [sp, #0x1e0]
10095a438:     	ldr	x1, [sp, #0x180]
10095a43c:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
10095a440:     	cbz	x0, 0x10095ad18 <_impl_backend$services$custom_provider_documentation_service$$$function__2_analyze_bundle+0x4cb4>
10095a444:     	mov	x23, x0
10095a448:     	mov	w8, #0x1cb              ; =459
10095a44c:     	ldr	x9, [sp, #0x190]
10095a450:     	str	w8, [x9, #0x28]
10095a454:     	adrp	x8, 0x10260b000 <__MergedGlobals.147+0xe18>
10095a458:     	ldr	x2, [x8, #0x330]
10095a45c:     	ldr	x0, [sp, #0x1e0]
10095a460:     	mov	x1, x23
10095a464:     	bl	0x1025700ec <_CALL_FUNCTION_WITH_POS_ARGS2>
10095a468:     	mov	x22, x0
10095a46c:     	ldr	x8, [x23]
10095a470:     	subs	x8, x8, #0x1
10095a474:     	str	x8, [x23]
10095a478:     	b.ne	0x10095a48c <_impl_backend$services$custom_provider_documentation_service$$$function__2_analyze_bundle+0x4428>
10095a47c:     	ldr	x8, [x23, #0x8]
10095a480:     	ldr	x8, [x8, #0x30]
10095a484:     	mov	x0, x23
10095a488:     	blr	x8
10095a48c:     	cbz	x22, 0x10095ad18 <_impl_backend$services$custom_provider_documentation_service$$$function__2_analyze_bundle+0x4cb4>
10095a490:     	ldr	x2, [x25, #0x48]
10095a494:     	ldr	x0, [sp, #0x1e0]
10095a498:     	mov	x1, x22
10095a49c:     	bl	0x10241882c <_BUILTIN_FORMAT>
10095a4a0:     	mov	x23, x0
10095a4a4:     	ldr	x8, [x22]
10095a4a8:     	subs	x8, x8, #0x1
10095a4ac:     	str	x8, [x22]
10095a4b0:     	b.ne	0x10095a4c4 <_impl_backend$services$custom_provider_documentation_service$$$function__2_analyze_bundle+0x4460>
10095a4b4:     	ldr	x8, [x22, #0x8]
10095a4b8:     	ldr	x8, [x8, #0x30]
10095a4bc:     	mov	x0, x22
10095a4c0:     	blr	x8
10095a4c4:     	cbz	x23, 0x10095ad18 <_impl_backend$services$custom_provider_documentation_service$$$function__2_analyze_bundle+0x4cb4>
10095a4c8:     	str	x23, [x24, #0x30]
10095a4cc:     	adrp	x8, 0x10260b000 <__MergedGlobals.147+0xe18>
10095a4d0:     	ldr	x8, [x8, #0x338]
10095a4d4:     	ldr	x9, [x8]
10095a4d8:     	add	x9, x9, #0x1
10095a4dc:     	str	x9, [x8]
10095a4e0:     	str	x8, [x24, #0x38]
10095a4e4:     	ldr	x0, [x25, #0x48]
10095a4e8:     	mov	x1, x24
10095a4ec:     	bl	0x102592ee0 <dyld_stub_binder+0x102592ee0>
10095a4f0:     	mov	x22, x0
10095a4f4:     	ldr	x8, [x24]
10095a4f8:     	subs	x8, x8, #0x1
10095a4fc:     	str	x8, [x24]
10095a500:     	b.ne	0x10095a514 <_impl_backend$services$custom_provider_documentation_service$$$function__2_analyze_bundle+0x44b0>
10095a504:     	ldr	x8, [x24, #0x8]
10095a508:     	ldr	x8, [x8, #0x30]
10095a50c:     	mov	x0, x24
10095a510:     	blr	x8
10095a514:     	mov	x0, x21
10095a518:     	mov	x1, x22
10095a51c:     	bl	0x10241197c <_LIST_APPEND1>
10095a520:     	ldr	x0, [sp, #0x150]
10095a524:     	bl	0x100954fac <_CHECK_IF_TRUE>
10095a528:     	cbnz	w0, 0x10095a2e8 <_impl_backend$services$custom_provider_documentation_service$$$function__2_analyze_bundle+0x4284>
10095a52c:     	adrp	x8, 0x10260b000 <__MergedGlobals.147+0xe18>
10095a530:     	ldr	x1, [x8, #0x340]
10095a534:     	mov	x0, x21
10095a538:     	bl	0x102411a30 <_LIST_APPEND0>
10095a53c:     	adrp	x27, 0x10260b000 <__MergedGlobals.147+0xe18>
10095a540:     	add	x27, x27, #0x1c8
10095a544:     	ldr	x24, [x27, #0x10]
10095a548:     	mov	w0, #0x4                ; =4
10095a54c:     	bl	0x102592fd0 <dyld_stub_binder+0x102592fd0>
10095a550:     	mov	x23, x0
10095a554:     	adrp	x22, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
10095a558:     	ldr	x22, [x22, #0x3a0]
10095a55c:     	mov	x1, x24
10095a560:     	mov	x2, x22
10095a564:     	bl	0x102592904 <dyld_stub_binder+0x102592904>
10095a568:     	ldr	x1, [x27, #0x18]
10095a56c:     	mov	x0, x23
10095a570:     	mov	x2, x22
10095a574:     	bl	0x102592904 <dyld_stub_binder+0x102592904>
10095a578:     	ldp	x8, x22, [x27, #0x180]
10095a57c:     	str	x8, [sp, #0x1c8]
10095a580:     	mov	w0, #0x1                ; =1
10095a584:     	bl	0x102592fd0 <dyld_stub_binder+0x102592fd0>
10095a588:     	mov	x24, x0
10095a58c:     	mov	x1, x22
10095a590:     	ldr	x2, [sp, #0x110]
10095a594:     	bl	0x102592904 <dyld_stub_binder+0x102592904>
10095a598:     	ldr	x0, [sp, #0x1e0]
10095a59c:     	mov	w1, #0x5                ; =5
10095a5a0:     	bl	0x102416350 <_MAKE_TUPLE_EMPTY>
10095a5a4:     	mov	x22, x0
10095a5a8:     	str	x24, [x0, #0x18]
10095a5ac:     	ldr	x24, [x27]
10095a5b0:     	mov	w0, #0x1                ; =1
10095a5b4:     	bl	0x102592fd0 <dyld_stub_binder+0x102592fd0>
10095a5b8:     	mov	x27, x0
10095a5bc:     	mov	x1, x24
10095a5c0:     	mov	x2, x26
10095a5c4:     	bl	0x102592904 <dyld_stub_binder+0x102592904>
10095a5c8:     	str	x27, [x22, #0x20]
10095a5cc:     	adrp	x8, 0x10260b000 <__MergedGlobals.147+0xe18>
10095a5d0:     	add	x8, x8, #0x1c8
10095a5d4:     	ldr	x24, [x8, #0x190]
10095a5d8:     	mov	w0, #0x1                ; =1
10095a5dc:     	bl	0x102592fd0 <dyld_stub_binder+0x102592fd0>
10095a5e0:     	mov	x27, x0
10095a5e4:     	mov	x1, x24
10095a5e8:     	mov	x2, x20
10095a5ec:     	bl	0x102592904 <dyld_stub_binder+0x102592904>
10095a5f0:     	str	x27, [x22, #0x28]
10095a5f4:     	adrp	x8, 0x10260b000 <__MergedGlobals.147+0xe18>
10095a5f8:     	add	x8, x8, #0x1c8
10095a5fc:     	ldr	x24, [x8, #0x1a0]
10095a600:     	mov	w0, #0x1                ; =1
10095a604:     	bl	0x102592fd0 <dyld_stub_binder+0x102592fd0>
10095a608:     	mov	x27, x0
10095a60c:     	mov	x1, x24
10095a610:     	ldr	x2, [sp, #0x150]
10095a614:     	bl	0x102592904 <dyld_stub_binder+0x102592904>
10095a618:     	str	x27, [x22, #0x30]
10095a61c:     	adrp	x1, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
10095a620:     	ldr	x1, [x1, #0x98]
10095a624:     	ldr	x0, [sp, #0x180]
10095a628:     	bl	0x102592cc4 <dyld_stub_binder+0x102592cc4>
10095a62c:     	cmn	w0, #0x1
10095a630:     	b.eq	0x10095ad04 <_impl_backend$services$custom_provider_documentation_service$$$function__2_analyze_bundle+0x4ca0>
10095a634:     	cbnz	w0, 0x10095ad0c <_impl_backend$services$custom_provider_documentation_service$$$function__2_analyze_bundle+0x4ca8>
10095a638:     	ldr	x0, [sp, #0x140]
10095a63c:     	bl	0x100954fac <_CHECK_IF_TRUE>
10095a640:     	cmn	w0, #0x1
10095a644:     	b.eq	0x10095af40 <_impl_backend$services$custom_provider_documentation_service$$$function__2_analyze_bundle+0x4edc>
10095a648:     	cbnz	w0, 0x10095af84 <_impl_backend$services$custom_provider_documentation_service$$$function__2_analyze_bundle+0x4f20>
10095a64c:     	ldr	x0, [sp, #0x1e0]
10095a650:     	bl	0x10240c230 <_MAKE_DICT_EMPTY>
10095a654:     	b	0x10095af94 <_impl_backend$services$custom_provider_documentation_service$$$function__2_analyze_bundle+0x4f30>
10095a658:     	mov	x21, #0x0               ; =0
10095a65c:     	mov	x3, #0x0                ; =0
10095a660:     	stp	xzr, xzr, [sp, #0x1c0]
10095a664:     	mov	x4, #0x0                ; =0
10095a668:     	mov	x2, #0x0                ; =0
10095a66c:     	mov	x6, #0x0                ; =0
10095a670:     	str	xzr, [sp, #0x1b8]
10095a674:     	ldr	x9, [sp, #0x1e0]
10095a678:     	ldr	q0, [x9, #0x60]
10095a67c:     	stur	q0, [x29, #-0xb0]
10095a680:     	ldr	x8, [x9, #0x70]
10095a684:     	stur	x8, [x29, #-0xa0]
10095a688:     	stp	xzr, xzr, [x9, #0x68]
10095a68c:     	str	xzr, [x9, #0x60]
10095a690:     	mov	w1, #0x14b              ; =331
10095a694:     	ldp	x27, x9, [sp, #0x140]
10095a698:     	ldp	x0, x13, [sp, #0x120]
10095a69c:     	ldr	x20, [sp, #0x130]
10095a6a0:     	ldp	x10, x11, [sp, #0x108]
10095a6a4:     	ldp	x14, x12, [sp, #0x180]
10095a6a8:     	ldr	x15, [sp, #0x168]
10095a6ac:     	mov	x16, x26
10095a6b0:     	ldr	x17, [sp, #0x178]
10095a6b4:     	mov	x5, x25
10095a6b8:     	b	0x100956530 <_impl_backend$services$custom_provider_documentation_service$$$function__2_analyze_bundle+0x4cc>
10095a6bc:     	ldr	x8, [sp, #0x180]
10095a6c0:     	add	x8, x8, #0x8
10095a6c4:     	adrp	x20, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
10095a6c8:     	ldr	x20, [x20, #0x388]
10095a6cc:     	str	x21, [sp, #0x108]
10095a6d0:     	b	0x100958f20 <_impl_backend$services$custom_provider_documentation_service$$$function__2_analyze_bundle+0x2ebc>
10095a6d4:     	adrp	x8, 0x10260b000 <__MergedGlobals.147+0xe18>
10095a6d8:     	ldr	x2, [x8, #0x160]
10095a6dc:     	sub	x1, x29, #0xb0
10095a6e0:     	ldr	x0, [sp, #0x1e0]
10095a6e4:     	bl	0x10256ea78 <_RAISE_CURRENT_EXCEPTION_NAME_ERROR>
10095a6e8:     	mov	x28, #0x0               ; =0
10095a6ec:     	b	0x100958b7c <_impl_backend$services$custom_provider_documentation_service$$$function__2_analyze_bundle+0x2b18>
10095a6f0:     	ldr	x8, [sp, #0x1e0]
10095a6f4:     	ldr	x9, [x8, #0x60]!
10095a6f8:     	stur	x9, [x29, #-0xb0]
10095a6fc:     	mov	w23, #0x1ca             ; =458
10095a700:     	ldr	x10, [sp, #0x1e0]
10095a704:     	ldp	x9, x10, [x10, #0x68]
10095a708:     	stp	x9, x10, [x29, #-0xa8]
10095a70c:     	stp	xzr, xzr, [x8, #0x8]
10095a710:     	str	xzr, [x8]
10095a714:     	ldr	x8, [x24]
10095a718:     	subs	x8, x8, #0x1
10095a71c:     	str	x8, [x24]
10095a720:     	b.ne	0x10095a734 <_impl_backend$services$custom_provider_documentation_service$$$function__2_analyze_bundle+0x46d0>
10095a724:     	ldr	x8, [x24, #0x8]
10095a728:     	ldr	x8, [x8, #0x30]
10095a72c:     	mov	x0, x24
10095a730:     	blr	x8
10095a734:     	stp	xzr, xzr, [sp, #0x1c0]
10095a738:     	mov	x2, #0x0                ; =0
10095a73c:     	mov	x6, #0x0                ; =0
10095a740:     	str	xzr, [sp, #0x1b8]
10095a744:     	mov	x22, #0x0               ; =0
10095a748:     	mov	x5, #0x0                ; =0
10095a74c:     	ldp	x9, x4, [sp, #0x148]
10095a750:     	mov	x17, x26
10095a754:     	mov	x16, x20
10095a758:     	ldp	x0, x13, [sp, #0x120]
10095a75c:     	ldr	x27, [sp, #0x140]
10095a760:     	ldr	x20, [sp, #0x130]
10095a764:     	ldp	x10, x11, [sp, #0x108]
10095a768:     	ldp	x14, x12, [sp, #0x180]
10095a76c:     	ldp	x15, x3, [sp, #0x168]
10095a770:     	mov	x1, x23
10095a774:     	b	0x100956530 <_impl_backend$services$custom_provider_documentation_service$$$function__2_analyze_bundle+0x4cc>
10095a778:     	adrp	x8, 0x10260b000 <__MergedGlobals.147+0xe18>
10095a77c:     	ldr	x2, [x8, #0x160]
10095a780:     	sub	x1, x29, #0xb0
10095a784:     	ldr	x0, [sp, #0x1e0]
10095a788:     	bl	0x10256ea78 <_RAISE_CURRENT_EXCEPTION_NAME_ERROR>
10095a78c:     	b	0x100958c94 <_impl_backend$services$custom_provider_documentation_service$$$function__2_analyze_bundle+0x2c30>
10095a790:     	ldr	x8, [x20]
10095a794:     	subs	x8, x8, #0x1
10095a798:     	str	x8, [x20]
10095a79c:     	b.ne	0x10095a7b0 <_impl_backend$services$custom_provider_documentation_service$$$function__2_analyze_bundle+0x474c>
10095a7a0:     	ldr	x8, [x20, #0x8]
10095a7a4:     	ldr	x8, [x8, #0x30]
10095a7a8:     	mov	x0, x20
10095a7ac:     	blr	x8
10095a7b0:     	ldr	x20, [x25, #0x48]
10095a7b4:     	ldr	x8, [x20]
10095a7b8:     	add	x8, x8, #0x1
10095a7bc:     	str	x8, [x20]
10095a7c0:     	mov	x0, x20
10095a7c4:     	bl	0x10256f3f4 <_BUILTIN_UNICODE1>
10095a7c8:     	str	x0, [sp, #0x150]
10095a7cc:     	ldr	x8, [x20]
10095a7d0:     	subs	x8, x8, #0x1
10095a7d4:     	str	x8, [x20]
10095a7d8:     	b.ne	0x10095a7ec <_impl_backend$services$custom_provider_documentation_service$$$function__2_analyze_bundle+0x4788>
10095a7dc:     	ldr	x8, [x20, #0x8]
10095a7e0:     	ldr	x8, [x8, #0x30]
10095a7e4:     	mov	x0, x20
10095a7e8:     	blr	x8
10095a7ec:     	ldr	x8, [sp, #0x150]
10095a7f0:     	cbz	x8, 0x10095a850 <_impl_backend$services$custom_provider_documentation_service$$$function__2_analyze_bundle+0x47ec>
10095a7f4:     	ldr	x8, [x24]
10095a7f8:     	subs	x8, x8, #0x1
10095a7fc:     	str	x8, [x24]
10095a800:     	b.ne	0x10095a814 <_impl_backend$services$custom_provider_documentation_service$$$function__2_analyze_bundle+0x47b0>
10095a804:     	mov	x0, x24
10095a808:     	ldr	x8, [x24, #0x8]
10095a80c:     	ldr	x8, [x8, #0x30]
10095a810:     	blr	x8
10095a814:     	adrp	x8, 0x10260b000 <__MergedGlobals.147+0xe18>
10095a818:     	ldr	x9, [x8, #0x300]
10095a81c:     	ldr	x8, [x9]
10095a820:     	add	x8, x8, #0x1
10095a824:     	mov	x20, x9
10095a828:     	str	x8, [x9]
10095a82c:     	ldr	x8, [x26]
10095a830:     	subs	x8, x8, #0x1
10095a834:     	str	x8, [x26]
10095a838:     	b.ne	0x100959880 <_impl_backend$services$custom_provider_documentation_service$$$function__2_analyze_bundle+0x381c>
10095a83c:     	ldr	x8, [x26, #0x8]
10095a840:     	ldr	x8, [x8, #0x30]
10095a844:     	mov	x0, x26
10095a848:     	blr	x8
10095a84c:     	b	0x100959880 <_impl_backend$services$custom_provider_documentation_service$$$function__2_analyze_bundle+0x381c>
10095a850:     	mov	x21, #0x0               ; =0
10095a854:     	mov	x3, #0x0                ; =0
10095a858:     	stp	xzr, xzr, [sp, #0x1c0]
10095a85c:     	mov	x2, #0x0                ; =0
10095a860:     	mov	x6, #0x0                ; =0
10095a864:     	str	xzr, [sp, #0x1b8]
10095a868:     	mov	x22, #0x0               ; =0
10095a86c:     	mov	x5, #0x0                ; =0
10095a870:     	ldr	x9, [sp, #0x1e0]
10095a874:     	ldr	q0, [x9, #0x60]
10095a878:     	stur	q0, [x29, #-0xb0]
10095a87c:     	ldr	x8, [x9, #0x70]
10095a880:     	stur	x8, [x29, #-0xa0]
10095a884:     	stp	xzr, xzr, [x9, #0x68]
10095a888:     	str	xzr, [x9, #0x60]
10095a88c:     	mov	w1, #0x1be              ; =446
10095a890:     	b	0x100959850 <_impl_backend$services$custom_provider_documentation_service$$$function__2_analyze_bundle+0x37ec>
10095a894:     	cmp	w0, #0x1
10095a898:     	b.eq	0x10095a8cc <_impl_backend$services$custom_provider_documentation_service$$$function__2_analyze_bundle+0x4868>
10095a89c:     	ldr	x8, [x21]
10095a8a0:     	subs	x8, x8, #0x1
10095a8a4:     	str	x8, [x21]
10095a8a8:     	b.ne	0x10095a8bc <_impl_backend$services$custom_provider_documentation_service$$$function__2_analyze_bundle+0x4858>
10095a8ac:     	ldr	x8, [x21, #0x8]
10095a8b0:     	ldr	x8, [x8, #0x30]
10095a8b4:     	mov	x0, x21
10095a8b8:     	blr	x8
10095a8bc:     	ldr	x0, [sp, #0x1e0]
10095a8c0:     	mov	x1, #0x0                ; =0
10095a8c4:     	bl	0x102411438 <_MAKE_LIST_EMPTY>
10095a8c8:     	mov	x21, x0
10095a8cc:     	mov	x0, x21
10095a8d0:     	bl	0x1024a6cf0 <_MAKE_ITERATOR>
10095a8d4:     	mov	x20, x0
10095a8d8:     	ldr	x8, [x21]
10095a8dc:     	subs	x8, x8, #0x1
10095a8e0:     	str	x8, [x21]
10095a8e4:     	b.ne	0x10095a8f8 <_impl_backend$services$custom_provider_documentation_service$$$function__2_analyze_bundle+0x4894>
10095a8e8:     	ldr	x8, [x21, #0x8]
10095a8ec:     	ldr	x8, [x8, #0x30]
10095a8f0:     	mov	x0, x21
10095a8f4:     	blr	x8
10095a8f8:     	cbz	x20, 0x10095a910 <_impl_backend$services$custom_provider_documentation_service$$$function__2_analyze_bundle+0x48ac>
10095a8fc:     	mov	x0, #0x0                ; =0
10095a900:     	bl	0x102592da8 <dyld_stub_binder+0x102592da8>
10095a904:     	str	x0, [sp, #0x158]
10095a908:     	mov	x23, #0x0               ; =0
10095a90c:     	b	0x10095a9a8 <_impl_backend$services$custom_provider_documentation_service$$$function__2_analyze_bundle+0x4944>
10095a910:     	ldr	x9, [sp, #0x1e0]
10095a914:     	ldr	q0, [x9, #0x60]
10095a918:     	stur	q0, [x29, #-0xb0]
10095a91c:     	ldr	x8, [x9, #0x70]
10095a920:     	stur	x8, [x29, #-0xa0]
10095a924:     	stp	xzr, xzr, [x9, #0x68]
10095a928:     	str	xzr, [x9, #0x60]
10095a92c:     	ldur	q0, [x29, #-0xb0]
10095a930:     	str	q0, [sp, #0x210]
10095a934:     	ldur	x8, [x29, #-0xa0]
10095a938:     	str	x8, [sp, #0x220]
10095a93c:     	mov	x21, #0x0               ; =0
10095a940:     	mov	x3, #0x0                ; =0
10095a944:     	stp	xzr, xzr, [sp, #0x1c0]
10095a948:     	mov	x4, #0x0                ; =0
10095a94c:     	mov	x2, #0x0                ; =0
10095a950:     	str	xzr, [sp, #0x1b8]
10095a954:     	mov	x5, #0x0                ; =0
10095a958:     	ldr	q0, [sp, #0x210]
10095a95c:     	stur	q0, [x29, #-0xb0]
10095a960:     	ldr	x8, [sp, #0x220]
10095a964:     	stur	x8, [x29, #-0xa0]
10095a968:     	mov	w1, #0x167              ; =359
10095a96c:     	ldp	x27, x9, [sp, #0x140]
10095a970:     	ldp	x0, x13, [sp, #0x120]
10095a974:     	ldr	x20, [sp, #0x130]
10095a978:     	ldp	x10, x11, [sp, #0x108]
10095a97c:     	ldp	x14, x12, [sp, #0x180]
10095a980:     	ldp	x6, x15, [sp, #0x160]
10095a984:     	mov	x16, x26
10095a988:     	ldr	x17, [sp, #0x178]
10095a98c:     	b	0x100956530 <_impl_backend$services$custom_provider_documentation_service$$$function__2_analyze_bundle+0x4cc>
10095a990:     	cmn	w23, #0x1
10095a994:     	b.eq	0x10095ac48 <_impl_backend$services$custom_provider_documentation_service$$$function__2_analyze_bundle+0x4be4>
10095a998:     	ldr	x0, [sp, #0x1e0]
10095a99c:     	bl	0x10095d5fc <_CONSIDER_THREADING>
10095a9a0:     	mov	x23, x21
10095a9a4:     	tbz	w0, #0x0, 0x10095ac48 <_impl_backend$services$custom_provider_documentation_service$$$function__2_analyze_bundle+0x4be4>
10095a9a8:     	ldr	x8, [x20, #0x8]
10095a9ac:     	ldr	x8, [x8, #0xe0]
10095a9b0:     	cbz	x8, 0x10095b4d0 <_impl_backend$services$custom_provider_documentation_service$$$function__2_analyze_bundle+0x546c>
10095a9b4:     	mov	x0, x20
10095a9b8:     	blr	x8
10095a9bc:     	cbz	x0, 0x10095b4e0 <_impl_backend$services$custom_provider_documentation_service$$$function__2_analyze_bundle+0x547c>
10095a9c0:     	mov	x21, x0
10095a9c4:     	cbz	x23, 0x10095aa18 <_impl_backend$services$custom_provider_documentation_service$$$function__2_analyze_bundle+0x49b4>
10095a9c8:     	ldr	x8, [x23]
10095a9cc:     	subs	x8, x8, #0x1
10095a9d0:     	str	x8, [x23]
10095a9d4:     	b.ne	0x10095a9e8 <_impl_backend$services$custom_provider_documentation_service$$$function__2_analyze_bundle+0x4984>
10095a9d8:     	ldr	x8, [x23, #0x8]
10095a9dc:     	ldr	x8, [x8, #0x30]
10095a9e0:     	mov	x0, x23
10095a9e4:     	blr	x8
10095a9e8:     	ldr	x8, [x21]
10095a9ec:     	add	x8, x8, #0x1
10095a9f0:     	str	x8, [x21]
10095a9f4:     	ldr	x8, [x23]
10095a9f8:     	subs	x8, x8, #0x1
10095a9fc:     	str	x8, [x23]
10095aa00:     	b.ne	0x10095aa24 <_impl_backend$services$custom_provider_documentation_service$$$function__2_analyze_bundle+0x49c0>
10095aa04:     	ldr	x8, [x23, #0x8]
10095aa08:     	ldr	x8, [x8, #0x30]
10095aa0c:     	mov	x0, x23
10095aa10:     	blr	x8
10095aa14:     	b	0x10095aa24 <_impl_backend$services$custom_provider_documentation_service$$$function__2_analyze_bundle+0x49c0>
10095aa18:     	ldr	x8, [x21]
10095aa1c:     	add	x8, x8, #0x1
10095aa20:     	str	x8, [x21]
10095aa24:     	ldr	x2, [x25, #0x160]
10095aa28:     	ldr	x0, [sp, #0x1e0]
10095aa2c:     	mov	x1, x21
10095aa30:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
10095aa34:     	cbz	x0, 0x10095ac48 <_impl_backend$services$custom_provider_documentation_service$$$function__2_analyze_bundle+0x4be4>
10095aa38:     	mov	x23, x0
10095aa3c:     	ldr	x8, [sp, #0x190]
10095aa40:     	mov	w9, #0x16a              ; =362
10095aa44:     	str	w9, [x8, #0x28]
10095aa48:     	adrp	x8, 0x10260b000 <__MergedGlobals.147+0xe18>
10095aa4c:     	ldr	x2, [x8, #0x228]
10095aa50:     	ldr	x0, [sp, #0x1e0]
10095aa54:     	mov	x1, x23
10095aa58:     	bl	0x10257083c <_CALL_FUNCTION_WITH_POS_ARGS1>
10095aa5c:     	mov	x27, x0
10095aa60:     	ldr	x8, [x23]
10095aa64:     	subs	x8, x8, #0x1
10095aa68:     	str	x8, [x23]
10095aa6c:     	b.ne	0x10095aa80 <_impl_backend$services$custom_provider_documentation_service$$$function__2_analyze_bundle+0x4a1c>
10095aa70:     	ldr	x8, [x23, #0x8]
10095aa74:     	ldr	x8, [x8, #0x30]
10095aa78:     	mov	x0, x23
10095aa7c:     	blr	x8
10095aa80:     	cbz	x27, 0x10095ac48 <_impl_backend$services$custom_provider_documentation_service$$$function__2_analyze_bundle+0x4be4>
10095aa84:     	adrp	x8, 0x10260b000 <__MergedGlobals.147+0xe18>
10095aa88:     	ldr	x1, [x8, #0x230]
10095aa8c:     	mov	x0, x27
10095aa90:     	bl	0x10257f2ac <_RICH_COMPARE_EQ_NBOOL_OBJECT_UNICODE>
10095aa94:     	mov	x23, x0
10095aa98:     	ldr	x8, [x27]
10095aa9c:     	subs	x8, x8, #0x1
10095aaa0:     	str	x8, [x27]
10095aaa4:     	b.ne	0x10095aab8 <_impl_backend$services$custom_provider_documentation_service$$$function__2_analyze_bundle+0x4a54>
10095aaa8:     	ldr	x8, [x27, #0x8]
10095aaac:     	ldr	x8, [x8, #0x30]
10095aab0:     	mov	x0, x27
10095aab4:     	blr	x8
10095aab8:     	cmp	w23, #0x1
10095aabc:     	b.ne	0x10095a990 <_impl_backend$services$custom_provider_documentation_service$$$function__2_analyze_bundle+0x492c>
10095aac0:     	ldr	x2, [x25, #0x160]
10095aac4:     	ldr	x0, [sp, #0x1e0]
10095aac8:     	mov	x1, x21
10095aacc:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
10095aad0:     	cbz	x0, 0x10095ac48 <_impl_backend$services$custom_provider_documentation_service$$$function__2_analyze_bundle+0x4be4>
10095aad4:     	mov	x23, x0
10095aad8:     	ldr	x8, [sp, #0x190]
10095aadc:     	mov	w9, #0x168              ; =360
10095aae0:     	str	w9, [x8, #0x28]
10095aae4:     	adrp	x8, 0x10260b000 <__MergedGlobals.147+0xe18>
10095aae8:     	ldr	x2, [x8, #0x238]
10095aaec:     	ldr	x0, [sp, #0x1e0]
10095aaf0:     	mov	x1, x23
10095aaf4:     	bl	0x10257083c <_CALL_FUNCTION_WITH_POS_ARGS1>
10095aaf8:     	mov	x27, x0
10095aafc:     	ldr	x8, [x23]
10095ab00:     	subs	x8, x8, #0x1
10095ab04:     	str	x8, [x23]
10095ab08:     	b.ne	0x10095ab1c <_impl_backend$services$custom_provider_documentation_service$$$function__2_analyze_bundle+0x4ab8>
10095ab0c:     	ldr	x8, [x23, #0x8]
10095ab10:     	ldr	x8, [x8, #0x30]
10095ab14:     	mov	x0, x23
10095ab18:     	blr	x8
10095ab1c:     	cbz	x27, 0x10095ac48 <_impl_backend$services$custom_provider_documentation_service$$$function__2_analyze_bundle+0x4be4>
10095ab20:     	mov	x0, x27
10095ab24:     	bl	0x100954fac <_CHECK_IF_TRUE>
10095ab28:     	cmp	w0, #0x1
10095ab2c:     	b.eq	0x10095ab68 <_impl_backend$services$custom_provider_documentation_service$$$function__2_analyze_bundle+0x4b04>
10095ab30:     	cmn	w0, #0x1
10095ab34:     	b.eq	0x10095b3d8 <_impl_backend$services$custom_provider_documentation_service$$$function__2_analyze_bundle+0x5374>
10095ab38:     	ldr	x8, [x27]
10095ab3c:     	subs	x8, x8, #0x1
10095ab40:     	str	x8, [x27]
10095ab44:     	b.ne	0x10095ab58 <_impl_backend$services$custom_provider_documentation_service$$$function__2_analyze_bundle+0x4af4>
10095ab48:     	ldr	x8, [x27, #0x8]
10095ab4c:     	ldr	x8, [x8, #0x30]
10095ab50:     	mov	x0, x27
10095ab54:     	blr	x8
10095ab58:     	ldr	x27, [x25, #0x48]
10095ab5c:     	ldr	x8, [x27]
10095ab60:     	add	x8, x8, #0x1
10095ab64:     	str	x8, [x27]
10095ab68:     	mov	x0, x27
10095ab6c:     	bl	0x10256f3f4 <_BUILTIN_UNICODE1>
10095ab70:     	mov	x23, x0
10095ab74:     	ldr	x8, [x27]
10095ab78:     	subs	x8, x8, #0x1
10095ab7c:     	str	x8, [x27]
10095ab80:     	b.ne	0x10095ab94 <_impl_backend$services$custom_provider_documentation_service$$$function__2_analyze_bundle+0x4b30>
10095ab84:     	ldr	x8, [x27, #0x8]
10095ab88:     	ldr	x8, [x8, #0x30]
10095ab8c:     	mov	x0, x27
10095ab90:     	blr	x8
10095ab94:     	cbz	x23, 0x10095ac48 <_impl_backend$services$custom_provider_documentation_service$$$function__2_analyze_bundle+0x4be4>
10095ab98:     	ldr	x2, [x24, #0xd0]
10095ab9c:     	ldr	x0, [sp, #0x1e0]
10095aba0:     	mov	x1, x23
10095aba4:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
10095aba8:     	mov	x27, x0
10095abac:     	ldr	x8, [x23]
10095abb0:     	subs	x8, x8, #0x1
10095abb4:     	str	x8, [x23]
10095abb8:     	b.ne	0x10095abcc <_impl_backend$services$custom_provider_documentation_service$$$function__2_analyze_bundle+0x4b68>
10095abbc:     	ldr	x8, [x23, #0x8]
10095abc0:     	ldr	x8, [x8, #0x30]
10095abc4:     	mov	x0, x23
10095abc8:     	blr	x8
10095abcc:     	cbz	x27, 0x10095ac48 <_impl_backend$services$custom_provider_documentation_service$$$function__2_analyze_bundle+0x4be4>
10095abd0:     	ldr	x8, [sp, #0x190]
10095abd4:     	mov	w9, #0x168              ; =360
10095abd8:     	str	w9, [x8, #0x28]
10095abdc:     	ldr	x0, [sp, #0x1e0]
10095abe0:     	mov	x1, x27
10095abe4:     	bl	0x102569fa0 <_CALL_FUNCTION_NO_ARGS>
10095abe8:     	mov	x23, x0
10095abec:     	ldr	x8, [x27]
10095abf0:     	subs	x8, x8, #0x1
10095abf4:     	str	x8, [x27]
10095abf8:     	b.ne	0x10095ac0c <_impl_backend$services$custom_provider_documentation_service$$$function__2_analyze_bundle+0x4ba8>
10095abfc:     	ldr	x8, [x27, #0x8]
10095ac00:     	ldr	x8, [x8, #0x30]
10095ac04:     	mov	x0, x27
10095ac08:     	blr	x8
10095ac0c:     	cbz	x23, 0x10095ac48 <_impl_backend$services$custom_provider_documentation_service$$$function__2_analyze_bundle+0x4be4>
10095ac10:     	ldr	x0, [sp, #0x158]
10095ac14:     	mov	x1, x23
10095ac18:     	bl	0x102592d90 <dyld_stub_binder+0x102592d90>
10095ac1c:     	mov	x27, x0
10095ac20:     	ldr	x8, [x23]
10095ac24:     	subs	x8, x8, #0x1
10095ac28:     	str	x8, [x23]
10095ac2c:     	b.ne	0x10095ac40 <_impl_backend$services$custom_provider_documentation_service$$$function__2_analyze_bundle+0x4bdc>
10095ac30:     	ldr	x8, [x23, #0x8]
10095ac34:     	ldr	x8, [x8, #0x30]
10095ac38:     	mov	x0, x23
10095ac3c:     	blr	x8
10095ac40:     	cmn	w27, #0x1
10095ac44:     	b.ne	0x10095a998 <_impl_backend$services$custom_provider_documentation_service$$$function__2_analyze_bundle+0x4934>
10095ac48:     	ldr	x9, [sp, #0x1e0]
10095ac4c:     	ldr	q0, [x9, #0x60]
10095ac50:     	stur	q0, [x29, #-0xb0]
10095ac54:     	ldr	x8, [x9, #0x70]
10095ac58:     	stur	x8, [x29, #-0xa0]
10095ac5c:     	stp	xzr, xzr, [x9, #0x68]
10095ac60:     	str	xzr, [x9, #0x60]
10095ac64:     	mov	x23, x21
10095ac68:     	ldur	q0, [x29, #-0xb0]
10095ac6c:     	stur	q0, [x29, #-0x90]
10095ac70:     	ldur	x8, [x29, #-0xa0]
10095ac74:     	stur	x8, [x29, #-0x80]
10095ac78:     	stp	xzr, xzr, [x29, #-0xa8]
10095ac7c:     	stur	xzr, [x29, #-0xb0]
10095ac80:     	ldr	x8, [x20]
10095ac84:     	subs	x8, x8, #0x1
10095ac88:     	str	x8, [x20]
10095ac8c:     	b.eq	0x10095b11c <_impl_backend$services$custom_provider_documentation_service$$$function__2_analyze_bundle+0x50b8>
10095ac90:     	ldr	x9, [sp, #0x158]
10095ac94:     	ldr	x8, [x9]
10095ac98:     	subs	x8, x8, #0x1
10095ac9c:     	str	x8, [x9]
10095aca0:     	b.eq	0x10095b140 <_impl_backend$services$custom_provider_documentation_service$$$function__2_analyze_bundle+0x50dc>
10095aca4:     	cbz	x23, 0x10095b154 <_impl_backend$services$custom_provider_documentation_service$$$function__2_analyze_bundle+0x50f0>
10095aca8:     	ldr	x8, [x23]
10095acac:     	subs	x8, x8, #0x1
10095acb0:     	str	x8, [x23]
10095acb4:     	b.ne	0x10095acc8 <_impl_backend$services$custom_provider_documentation_service$$$function__2_analyze_bundle+0x4c64>
10095acb8:     	ldr	x8, [x23, #0x8]
10095acbc:     	ldr	x8, [x8, #0x30]
10095acc0:     	mov	x0, x23
10095acc4:     	blr	x8
10095acc8:     	ldur	q0, [x29, #-0x90]
10095accc:     	str	q0, [sp, #0x210]
10095acd0:     	ldur	x8, [x29, #-0x80]
10095acd4:     	str	x8, [sp, #0x220]
10095acd8:     	stp	xzr, xzr, [x29, #-0xa8]
10095acdc:     	stur	xzr, [x29, #-0xb0]
10095ace0:     	ldr	x8, [x23]
10095ace4:     	subs	x8, x8, #0x1
10095ace8:     	str	x8, [x23]
10095acec:     	b.ne	0x10095a93c <_impl_backend$services$custom_provider_documentation_service$$$function__2_analyze_bundle+0x48d8>
10095acf0:     	ldr	x8, [x23, #0x8]
10095acf4:     	ldr	x8, [x8, #0x30]
10095acf8:     	mov	x0, x23
10095acfc:     	blr	x8
10095ad00:     	b	0x10095a93c <_impl_backend$services$custom_provider_documentation_service$$$function__2_analyze_bundle+0x48d8>
10095ad04:     	mov	w24, #0x1dd             ; =477
10095ad08:     	b	0x10095af44 <_impl_backend$services$custom_provider_documentation_service$$$function__2_analyze_bundle+0x4ee0>
10095ad0c:     	adrp	x8, 0x10260b000 <__MergedGlobals.147+0xe18>
10095ad10:     	ldr	x1, [x8, #0x370]
10095ad14:     	b	0x10095af8c <_impl_backend$services$custom_provider_documentation_service$$$function__2_analyze_bundle+0x4f28>
10095ad18:     	ldr	x8, [sp, #0x1e0]
10095ad1c:     	ldr	x9, [x8, #0x60]!
10095ad20:     	stur	x9, [x29, #-0xb0]
10095ad24:     	mov	w23, #0x1cb             ; =459
10095ad28:     	b	0x10095a700 <_impl_backend$services$custom_provider_documentation_service$$$function__2_analyze_bundle+0x469c>
10095ad2c:     	mov	w23, #0x142             ; =322
10095ad30:     	ldur	x8, [x29, #-0xa0]
10095ad34:     	cbnz	x8, 0x100958e4c <_impl_backend$services$custom_provider_documentation_service$$$function__2_analyze_bundle+0x2de8>
10095ad38:     	b	0x100958c98 <_impl_backend$services$custom_provider_documentation_service$$$function__2_analyze_bundle+0x2c34>
10095ad3c:     	mov	x0, x21
10095ad40:     	bl	0x1024a6bc4 <_MAKE_UNPACK_ITERATOR>
10095ad44:     	mov	x22, x0
10095ad48:     	ldr	x8, [x21]
10095ad4c:     	subs	x8, x8, #0x1
10095ad50:     	str	x8, [x21]
10095ad54:     	b.ne	0x10095ad68 <_impl_backend$services$custom_provider_documentation_service$$$function__2_analyze_bundle+0x4d04>
10095ad58:     	ldr	x8, [x21, #0x8]
10095ad5c:     	ldr	x8, [x8, #0x30]
10095ad60:     	mov	x0, x21
10095ad64:     	blr	x8
10095ad68:     	cbz	x22, 0x100959ee8 <_impl_backend$services$custom_provider_documentation_service$$$function__2_analyze_bundle+0x3e84>
10095ad6c:     	sub	x1, x29, #0xb0
10095ad70:     	ldr	x0, [sp, #0x1e0]
10095ad74:     	mov	x2, x22
10095ad78:     	mov	w3, #0x0                ; =0
10095ad7c:     	bl	0x10095d408 <_UNPACK_NEXT>
10095ad80:     	str	x0, [sp, #0x1b8]
10095ad84:     	cbz	x0, 0x10095b164 <_impl_backend$services$custom_provider_documentation_service$$$function__2_analyze_bundle+0x5100>
10095ad88:     	sub	x1, x29, #0xb0
10095ad8c:     	ldr	x0, [sp, #0x1e0]
10095ad90:     	mov	x2, x22
10095ad94:     	mov	w3, #0x1                ; =1
10095ad98:     	bl	0x10095d408 <_UNPACK_NEXT>
10095ad9c:     	str	x0, [sp, #0x1c0]
10095ada0:     	cbz	x0, 0x10095b164 <_impl_backend$services$custom_provider_documentation_service$$$function__2_analyze_bundle+0x5100>
10095ada4:     	sub	x1, x29, #0xb0
10095ada8:     	ldr	x0, [sp, #0x1e0]
10095adac:     	mov	x2, x22
10095adb0:     	bl	0x10095d470 <_UNPACK_ITERATOR_CHECK>
10095adb4:     	tbz	w0, #0x0, 0x10095b168 <_impl_backend$services$custom_provider_documentation_service$$$function__2_analyze_bundle+0x5104>
10095adb8:     	ldr	x8, [x22]
10095adbc:     	subs	x8, x8, #0x1
10095adc0:     	str	x8, [x22]
10095adc4:     	b.eq	0x10095b418 <_impl_backend$services$custom_provider_documentation_service$$$function__2_analyze_bundle+0x53b4>
10095adc8:     	ldr	x8, [sp, #0x1b8]
10095adcc:     	ldr	x8, [x8]
10095add0:     	cbz	x8, 0x10095b434 <_impl_backend$services$custom_provider_documentation_service$$$function__2_analyze_bundle+0x53d0>
10095add4:     	ldr	x8, [sp, #0x1c0]
10095add8:     	ldr	x8, [x8]
10095addc:     	cbz	x8, 0x10095b450 <_impl_backend$services$custom_provider_documentation_service$$$function__2_analyze_bundle+0x53ec>
10095ade0:     	adrp	x20, 0x10260b000 <__MergedGlobals.147+0xe18>
10095ade4:     	add	x20, x20, #0x1c0
10095ade8:     	ldr	x22, [x20, #0x18]
10095adec:     	mov	w0, #0x4                ; =4
10095adf0:     	bl	0x102592fd0 <dyld_stub_binder+0x102592fd0>
10095adf4:     	mov	x23, x0
10095adf8:     	adrp	x2, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
10095adfc:     	ldr	x2, [x2, #0x3a0]
10095ae00:     	mov	x1, x22
10095ae04:     	bl	0x102592904 <dyld_stub_binder+0x102592904>
10095ae08:     	ldr	x1, [x20, #0x20]
10095ae0c:     	adrp	x2, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
10095ae10:     	ldr	x2, [x2, #0x380]
10095ae14:     	mov	x0, x23
10095ae18:     	bl	0x102592904 <dyld_stub_binder+0x102592904>
10095ae1c:     	ldr	x1, [x20, #0x28]
10095ae20:     	mov	x0, x23
10095ae24:     	ldr	x2, [sp, #0x1b8]
10095ae28:     	bl	0x102592904 <dyld_stub_binder+0x102592904>
10095ae2c:     	ldp	x8, x1, [x20, #0x30]
10095ae30:     	str	x8, [sp, #0x1c8]
10095ae34:     	mov	x22, x20
10095ae38:     	ldr	x20, [sp, #0x1e0]
10095ae3c:     	mov	x0, x20
10095ae40:     	bl	0x10240e0dc <_DICT_COPY>
10095ae44:     	mov	x21, x0
10095ae48:     	mov	x0, x20
10095ae4c:     	mov	w1, #0x5                ; =5
10095ae50:     	bl	0x102416350 <_MAKE_TUPLE_EMPTY>
10095ae54:     	mov	x27, x0
10095ae58:     	str	x21, [x0, #0x18]
10095ae5c:     	ldr	x21, [x22]
10095ae60:     	mov	w0, #0x1                ; =1
10095ae64:     	bl	0x102592fd0 <dyld_stub_binder+0x102592fd0>
10095ae68:     	mov	x22, x0
10095ae6c:     	mov	x1, x21
10095ae70:     	ldr	x2, [sp, #0x110]
10095ae74:     	bl	0x102592904 <dyld_stub_binder+0x102592904>
10095ae78:     	str	x22, [x27, #0x20]
10095ae7c:     	adrp	x8, 0x10260b000 <__MergedGlobals.147+0xe18>
10095ae80:     	add	x8, x8, #0x1c0
10095ae84:     	ldr	x22, [x8, #0x40]
10095ae88:     	mov	w0, #0x1                ; =1
10095ae8c:     	bl	0x102592fd0 <dyld_stub_binder+0x102592fd0>
10095ae90:     	mov	x21, x0
10095ae94:     	mov	x1, x22
10095ae98:     	ldr	x2, [sp, #0x178]
10095ae9c:     	bl	0x102592904 <dyld_stub_binder+0x102592904>
10095aea0:     	str	x21, [x27, #0x28]
10095aea4:     	adrp	x8, 0x10260b000 <__MergedGlobals.147+0xe18>
10095aea8:     	add	x8, x8, #0x1c0
10095aeac:     	ldr	x22, [x8, #0x10]
10095aeb0:     	mov	w0, #0x1                ; =1
10095aeb4:     	bl	0x102592fd0 <dyld_stub_binder+0x102592fd0>
10095aeb8:     	mov	x21, x0
10095aebc:     	mov	x1, x22
10095aec0:     	mov	x2, x25
10095aec4:     	bl	0x102592904 <dyld_stub_binder+0x102592904>
10095aec8:     	str	x21, [x27, #0x30]
10095aecc:     	ldr	x9, [sp, #0x1c0]
10095aed0:     	ldr	x8, [x9]
10095aed4:     	add	x8, x8, #0x1
10095aed8:     	str	x8, [x9]
10095aedc:     	str	x9, [x27, #0x38]
10095aee0:     	stur	x27, [x29, #-0x90]
10095aee4:     	sub	x1, x29, #0x90
10095aee8:     	mov	x0, x20
10095aeec:     	bl	0x1024893c0 <_impl___main__$$$helper_function__unpack_dict>
10095aef0:     	cbz	x0, 0x10095b464 <_impl_backend$services$custom_provider_documentation_service$$$function__2_analyze_bundle+0x5400>
10095aef4:     	mov	x20, x0
10095aef8:     	mov	x0, x23
10095aefc:     	ldr	x1, [sp, #0x1c8]
10095af00:     	mov	x2, x20
10095af04:     	bl	0x102592904 <dyld_stub_binder+0x102592904>
10095af08:     	ldr	x8, [x20]
10095af0c:     	subs	x8, x8, #0x1
10095af10:     	str	x8, [x20]
10095af14:     	b.ne	0x10095af28 <_impl_backend$services$custom_provider_documentation_service$$$function__2_analyze_bundle+0x4ec4>
10095af18:     	ldr	x8, [x20, #0x8]
10095af1c:     	ldr	x8, [x8, #0x30]
10095af20:     	mov	x0, x20
10095af24:     	blr	x8
10095af28:     	mov	x21, #0x0               ; =0
10095af2c:     	str	xzr, [sp, #0x170]
10095af30:     	str	xzr, [sp, #0x1c8]
10095af34:     	stp	xzr, xzr, [sp, #0x150]
10095af38:     	str	xzr, [sp, #0x160]
10095af3c:     	b	0x100958280 <_impl_backend$services$custom_provider_documentation_service$$$function__2_analyze_bundle+0x221c>
10095af40:     	mov	w24, #0x1de             ; =478
10095af44:     	ldr	x9, [sp, #0x1e0]
10095af48:     	ldr	q0, [x9, #0x60]
10095af4c:     	stur	q0, [x29, #-0xb0]
10095af50:     	ldr	x8, [x9, #0x70]
10095af54:     	stur	x8, [x29, #-0xa0]
10095af58:     	stp	xzr, xzr, [x9, #0x68]
10095af5c:     	str	xzr, [x9, #0x60]
10095af60:     	ldr	x8, [x22]
10095af64:     	subs	x8, x8, #0x1
10095af68:     	str	x8, [x22]
10095af6c:     	b.ne	0x10095b34c <_impl_backend$services$custom_provider_documentation_service$$$function__2_analyze_bundle+0x52e8>
10095af70:     	ldr	x8, [x22, #0x8]
10095af74:     	ldr	x8, [x8, #0x30]
10095af78:     	mov	x0, x22
10095af7c:     	blr	x8
10095af80:     	b	0x10095b34c <_impl_backend$services$custom_provider_documentation_service$$$function__2_analyze_bundle+0x52e8>
10095af84:     	adrp	x8, 0x10260b000 <__MergedGlobals.147+0xe18>
10095af88:     	ldr	x1, [x8, #0x378]
10095af8c:     	ldr	x0, [sp, #0x1e0]
10095af90:     	bl	0x10240e0dc <_DICT_COPY>
10095af94:     	str	x0, [x22, #0x38]
10095af98:     	stur	x22, [x29, #-0x90]
10095af9c:     	sub	x1, x29, #0x90
10095afa0:     	ldr	x0, [sp, #0x1e0]
10095afa4:     	bl	0x1024893c0 <_impl___main__$$$helper_function__unpack_dict>
10095afa8:     	cbz	x0, 0x10095b0f8 <_impl_backend$services$custom_provider_documentation_service$$$function__2_analyze_bundle+0x5094>
10095afac:     	mov	x22, x0
10095afb0:     	mov	x0, x23
10095afb4:     	ldr	x1, [sp, #0x1c8]
10095afb8:     	mov	x2, x22
10095afbc:     	bl	0x102592904 <dyld_stub_binder+0x102592904>
10095afc0:     	ldr	x8, [x22]
10095afc4:     	subs	x8, x8, #0x1
10095afc8:     	str	x8, [x22]
10095afcc:     	b.ne	0x10095afe0 <_impl_backend$services$custom_provider_documentation_service$$$function__2_analyze_bundle+0x4f7c>
10095afd0:     	ldr	x8, [x22, #0x8]
10095afd4:     	ldr	x8, [x8, #0x30]
10095afd8:     	mov	x0, x22
10095afdc:     	blr	x8
10095afe0:     	adrp	x22, 0x10260b000 <__MergedGlobals.147+0xe18>
10095afe4:     	add	x22, x22, #0x1c0
10095afe8:     	ldr	x9, [x22, #0x30]
10095afec:     	ldp	x8, x27, [x22, #0x1c0]
10095aff0:     	stp	x9, x8, [sp, #0x1c0]
10095aff4:     	mov	w0, #0x6                ; =6
10095aff8:     	bl	0x102592fd0 <dyld_stub_binder+0x102592fd0>
10095affc:     	mov	x24, x0
10095b000:     	ldr	x1, [sp, #0x1c8]
10095b004:     	mov	x2, x27
10095b008:     	bl	0x102592904 <dyld_stub_binder+0x102592904>
10095b00c:     	ldr	x1, [x22]
10095b010:     	mov	x0, x24
10095b014:     	ldr	x2, [sp, #0x110]
10095b018:     	bl	0x102592904 <dyld_stub_binder+0x102592904>
10095b01c:     	ldr	x1, [x22, #0x40]
10095b020:     	mov	x0, x24
10095b024:     	mov	x2, x26
10095b028:     	bl	0x102592904 <dyld_stub_binder+0x102592904>
10095b02c:     	ldr	x1, [x22, #0x1d0]
10095b030:     	ldr	x2, [x25, #0x10]
10095b034:     	str	x24, [sp, #0x1c8]
10095b038:     	mov	x0, x24
10095b03c:     	bl	0x102592904 <dyld_stub_binder+0x102592904>
10095b040:     	ldr	x22, [x22, #0x1d8]
10095b044:     	ldr	x2, [x25, #0x160]
10095b048:     	ldp	x1, x0, [sp, #0x1d8]
10095b04c:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
10095b050:     	cbz	x0, 0x10095b308 <_impl_backend$services$custom_provider_documentation_service$$$function__2_analyze_bundle+0x52a4>
10095b054:     	mov	x27, x0
10095b058:     	mov	w8, #0x1e6              ; =486
10095b05c:     	ldr	x9, [sp, #0x190]
10095b060:     	str	w8, [x9, #0x28]
10095b064:     	adrp	x8, 0x10260b000 <__MergedGlobals.147+0xe18>
10095b068:     	ldr	x2, [x8, #0x3a0]
10095b06c:     	ldr	x0, [sp, #0x1e0]
10095b070:     	mov	x1, x27
10095b074:     	bl	0x10257083c <_CALL_FUNCTION_WITH_POS_ARGS1>
10095b078:     	mov	x25, x0
10095b07c:     	ldr	x8, [x27]
10095b080:     	subs	x8, x8, #0x1
10095b084:     	str	x8, [x27]
10095b088:     	b.ne	0x10095b09c <_impl_backend$services$custom_provider_documentation_service$$$function__2_analyze_bundle+0x5038>
10095b08c:     	ldr	x8, [x27, #0x8]
10095b090:     	ldr	x8, [x8, #0x30]
10095b094:     	mov	x0, x27
10095b098:     	blr	x8
10095b09c:     	cbz	x25, 0x10095b308 <_impl_backend$services$custom_provider_documentation_service$$$function__2_analyze_bundle+0x52a4>
10095b0a0:     	mov	x0, x25
10095b0a4:     	bl	0x100954fac <_CHECK_IF_TRUE>
10095b0a8:     	cmp	w0, #0x1
10095b0ac:     	b.eq	0x10095b244 <_impl_backend$services$custom_provider_documentation_service$$$function__2_analyze_bundle+0x51e0>
10095b0b0:     	cmn	w0, #0x1
10095b0b4:     	b.ne	0x10095b214 <_impl_backend$services$custom_provider_documentation_service$$$function__2_analyze_bundle+0x51b0>
10095b0b8:     	ldr	x9, [sp, #0x1e0]
10095b0bc:     	ldr	q0, [x9, #0x60]
10095b0c0:     	stur	q0, [x29, #-0xb0]
10095b0c4:     	ldr	x8, [x9, #0x70]
10095b0c8:     	stur	x8, [x29, #-0xa0]
10095b0cc:     	stp	xzr, xzr, [x9, #0x68]
10095b0d0:     	str	xzr, [x9, #0x60]
10095b0d4:     	ldr	x8, [x25]
10095b0d8:     	subs	x8, x8, #0x1
10095b0dc:     	str	x8, [x25]
10095b0e0:     	b.ne	0x10095b324 <_impl_backend$services$custom_provider_documentation_service$$$function__2_analyze_bundle+0x52c0>
10095b0e4:     	ldr	x8, [x25, #0x8]
10095b0e8:     	ldr	x8, [x8, #0x30]
10095b0ec:     	mov	x0, x25
10095b0f0:     	blr	x8
10095b0f4:     	b	0x10095b324 <_impl_backend$services$custom_provider_documentation_service$$$function__2_analyze_bundle+0x52c0>
10095b0f8:     	ldr	x9, [sp, #0x1e0]
10095b0fc:     	ldr	q0, [x9, #0x60]
10095b100:     	stur	q0, [x29, #-0xb0]
10095b104:     	ldr	x8, [x9, #0x70]
10095b108:     	stur	x8, [x29, #-0xa0]
10095b10c:     	stp	xzr, xzr, [x9, #0x68]
10095b110:     	str	xzr, [x9, #0x60]
10095b114:     	mov	w24, #0x1d6             ; =470
10095b118:     	b	0x10095b34c <_impl_backend$services$custom_provider_documentation_service$$$function__2_analyze_bundle+0x52e8>
10095b11c:     	ldr	x8, [x20, #0x8]
10095b120:     	ldr	x8, [x8, #0x30]
10095b124:     	mov	x0, x20
10095b128:     	blr	x8
10095b12c:     	ldr	x9, [sp, #0x158]
10095b130:     	ldr	x8, [x9]
10095b134:     	subs	x8, x8, #0x1
10095b138:     	str	x8, [x9]
10095b13c:     	b.ne	0x10095aca4 <_impl_backend$services$custom_provider_documentation_service$$$function__2_analyze_bundle+0x4c40>
10095b140:     	ldr	x0, [sp, #0x158]
10095b144:     	ldr	x8, [x0, #0x8]
10095b148:     	ldr	x8, [x8, #0x30]
10095b14c:     	blr	x8
10095b150:     	cbnz	x23, 0x10095aca8 <_impl_backend$services$custom_provider_documentation_service$$$function__2_analyze_bundle+0x4c44>
10095b154:     	ldur	q0, [x29, #-0x90]
10095b158:     	str	q0, [sp, #0x210]
10095b15c:     	ldur	x8, [x29, #-0x80]
10095b160:     	b	0x10095a938 <_impl_backend$services$custom_provider_documentation_service$$$function__2_analyze_bundle+0x48d4>
10095b164:     	str	xzr, [sp, #0x1c0]
10095b168:     	ldur	q0, [x29, #-0xb0]
10095b16c:     	stur	q0, [x29, #-0x90]
10095b170:     	ldur	x8, [x29, #-0xa0]
10095b174:     	stur	x8, [x29, #-0x80]
10095b178:     	stp	xzr, xzr, [x29, #-0xa8]
10095b17c:     	stur	xzr, [x29, #-0xb0]
10095b180:     	ldr	x8, [x22]
10095b184:     	subs	x8, x8, #0x1
10095b188:     	str	x8, [x22]
10095b18c:     	b.ne	0x10095b1a0 <_impl_backend$services$custom_provider_documentation_service$$$function__2_analyze_bundle+0x513c>
10095b190:     	ldr	x8, [x22, #0x8]
10095b194:     	ldr	x8, [x8, #0x30]
10095b198:     	mov	x0, x22
10095b19c:     	blr	x8
10095b1a0:     	ldur	q0, [x29, #-0x90]
10095b1a4:     	str	q0, [sp, #0x210]
10095b1a8:     	ldur	x8, [x29, #-0x80]
10095b1ac:     	str	x8, [sp, #0x220]
10095b1b0:     	stp	xzr, xzr, [x29, #-0xa8]
10095b1b4:     	stur	xzr, [x29, #-0xb0]
10095b1b8:     	ldr	x8, [sp, #0x1b8]
10095b1bc:     	cbz	x8, 0x10095b1e4 <_impl_backend$services$custom_provider_documentation_service$$$function__2_analyze_bundle+0x5180>
10095b1c0:     	ldr	x9, [sp, #0x1b8]
10095b1c4:     	ldr	x8, [x9]
10095b1c8:     	subs	x8, x8, #0x1
10095b1cc:     	str	x8, [x9]
10095b1d0:     	b.ne	0x10095b1e4 <_impl_backend$services$custom_provider_documentation_service$$$function__2_analyze_bundle+0x5180>
10095b1d4:     	ldr	x0, [sp, #0x1b8]
10095b1d8:     	ldr	x8, [x0, #0x8]
10095b1dc:     	ldr	x8, [x8, #0x30]
10095b1e0:     	blr	x8
10095b1e4:     	ldr	x8, [sp, #0x1c0]
10095b1e8:     	cbz	x8, 0x100959f10 <_impl_backend$services$custom_provider_documentation_service$$$function__2_analyze_bundle+0x3eac>
10095b1ec:     	ldr	x9, [sp, #0x1c0]
10095b1f0:     	ldr	x8, [x9]
10095b1f4:     	subs	x8, x8, #0x1
10095b1f8:     	str	x8, [x9]
10095b1fc:     	b.ne	0x100959f10 <_impl_backend$services$custom_provider_documentation_service$$$function__2_analyze_bundle+0x3eac>
10095b200:     	ldr	x0, [sp, #0x1c0]
10095b204:     	ldr	x8, [x0, #0x8]
10095b208:     	ldr	x8, [x8, #0x30]
10095b20c:     	blr	x8
10095b210:     	b	0x100959f10 <_impl_backend$services$custom_provider_documentation_service$$$function__2_analyze_bundle+0x3eac>
10095b214:     	ldr	x8, [x25]
10095b218:     	subs	x8, x8, #0x1
10095b21c:     	str	x8, [x25]
10095b220:     	b.ne	0x10095b234 <_impl_backend$services$custom_provider_documentation_service$$$function__2_analyze_bundle+0x51d0>
10095b224:     	ldr	x8, [x25, #0x8]
10095b228:     	ldr	x8, [x8, #0x30]
10095b22c:     	mov	x0, x25
10095b230:     	blr	x8
10095b234:     	ldr	x0, [sp, #0x1e0]
10095b238:     	mov	x1, #0x0                ; =0
10095b23c:     	bl	0x102411438 <_MAKE_LIST_EMPTY>
10095b240:     	mov	x25, x0
10095b244:     	ldr	x0, [sp, #0x1e0]
10095b248:     	mov	x1, x25
10095b24c:     	bl	0x10256fa2c <_BUILTIN_LEN>
10095b250:     	mov	x27, x0
10095b254:     	ldr	x8, [x25]
10095b258:     	subs	x8, x8, #0x1
10095b25c:     	str	x8, [x25]
10095b260:     	b.ne	0x10095b274 <_impl_backend$services$custom_provider_documentation_service$$$function__2_analyze_bundle+0x5210>
10095b264:     	ldr	x8, [x25, #0x8]
10095b268:     	ldr	x8, [x8, #0x30]
10095b26c:     	mov	x0, x25
10095b270:     	blr	x8
10095b274:     	cbz	x27, 0x10095b308 <_impl_backend$services$custom_provider_documentation_service$$$function__2_analyze_bundle+0x52a4>
10095b278:     	ldr	x0, [sp, #0x1c8]
10095b27c:     	mov	x1, x22
10095b280:     	mov	x2, x27
10095b284:     	bl	0x102592904 <dyld_stub_binder+0x102592904>
10095b288:     	ldr	x8, [x27]
10095b28c:     	subs	x8, x8, #0x1
10095b290:     	str	x8, [x27]
10095b294:     	b.ne	0x10095b2a8 <_impl_backend$services$custom_provider_documentation_service$$$function__2_analyze_bundle+0x5244>
10095b298:     	ldr	x8, [x27, #0x8]
10095b29c:     	ldr	x8, [x8, #0x30]
10095b2a0:     	mov	x0, x27
10095b2a4:     	blr	x8
10095b2a8:     	adrp	x8, 0x10260b000 <__MergedGlobals.147+0xe18>
10095b2ac:     	ldr	x1, [x8, #0x3a8]
10095b2b0:     	ldr	x22, [sp, #0x1c8]
10095b2b4:     	mov	x0, x22
10095b2b8:     	mov	x2, x21
10095b2bc:     	bl	0x102592904 <dyld_stub_binder+0x102592904>
10095b2c0:     	mov	x0, x23
10095b2c4:     	ldr	x1, [sp, #0x1c0]
10095b2c8:     	mov	x2, x22
10095b2cc:     	bl	0x102592904 <dyld_stub_binder+0x102592904>
10095b2d0:     	ldr	x8, [x22]
10095b2d4:     	subs	x8, x8, #0x1
10095b2d8:     	str	x8, [x22]
10095b2dc:     	b.ne	0x10095b2f0 <_impl_backend$services$custom_provider_documentation_service$$$function__2_analyze_bundle+0x528c>
10095b2e0:     	ldr	x0, [sp, #0x1c8]
10095b2e4:     	ldr	x8, [x0, #0x8]
10095b2e8:     	ldr	x8, [x8, #0x30]
10095b2ec:     	blr	x8
10095b2f0:     	stp	xzr, xzr, [sp, #0x1c0]
10095b2f4:     	stp	xzr, xzr, [sp, #0x158]
10095b2f8:     	str	xzr, [sp, #0x1b8]
10095b2fc:     	mov	x24, #0x0               ; =0
10095b300:     	mov	x25, #0x0               ; =0
10095b304:     	b	0x10095a0ec <_impl_backend$services$custom_provider_documentation_service$$$function__2_analyze_bundle+0x4088>
10095b308:     	ldr	x9, [sp, #0x1e0]
10095b30c:     	ldr	q0, [x9, #0x60]
10095b310:     	stur	q0, [x29, #-0xb0]
10095b314:     	ldr	x8, [x9, #0x70]
10095b318:     	stur	x8, [x29, #-0xa0]
10095b31c:     	stp	xzr, xzr, [x9, #0x68]
10095b320:     	str	xzr, [x9, #0x60]
10095b324:     	ldr	x9, [sp, #0x1c8]
10095b328:     	ldr	x8, [x9]
10095b32c:     	subs	x8, x8, #0x1
10095b330:     	str	x8, [x9]
10095b334:     	b.ne	0x10095b348 <_impl_backend$services$custom_provider_documentation_service$$$function__2_analyze_bundle+0x52e4>
10095b338:     	ldr	x0, [sp, #0x1c8]
10095b33c:     	ldr	x8, [x0, #0x8]
10095b340:     	ldr	x8, [x8, #0x30]
10095b344:     	blr	x8
10095b348:     	mov	w24, #0x1e6             ; =486
10095b34c:     	ldr	x8, [x23]
10095b350:     	subs	x8, x8, #0x1
10095b354:     	str	x8, [x23]
10095b358:     	b.ne	0x10095b36c <_impl_backend$services$custom_provider_documentation_service$$$function__2_analyze_bundle+0x5308>
10095b35c:     	ldr	x8, [x23, #0x8]
10095b360:     	ldr	x8, [x8, #0x30]
10095b364:     	mov	x0, x23
10095b368:     	blr	x8
10095b36c:     	stp	xzr, xzr, [sp, #0x1c0]
10095b370:     	mov	x2, #0x0                ; =0
10095b374:     	mov	x6, #0x0                ; =0
10095b378:     	str	xzr, [sp, #0x1b8]
10095b37c:     	mov	x22, #0x0               ; =0
10095b380:     	mov	x5, #0x0                ; =0
10095b384:     	ldp	x9, x4, [sp, #0x148]
10095b388:     	mov	x17, x26
10095b38c:     	mov	x16, x20
10095b390:     	ldp	x0, x13, [sp, #0x120]
10095b394:     	ldr	x27, [sp, #0x140]
10095b398:     	ldr	x20, [sp, #0x130]
10095b39c:     	ldp	x10, x11, [sp, #0x108]
10095b3a0:     	ldp	x14, x12, [sp, #0x180]
10095b3a4:     	ldp	x15, x3, [sp, #0x168]
10095b3a8:     	mov	x1, x24
10095b3ac:     	b	0x100956530 <_impl_backend$services$custom_provider_documentation_service$$$function__2_analyze_bundle+0x4cc>
10095b3b0:     	adrp	x8, 0x10260b000 <__MergedGlobals.147+0xe18>
10095b3b4:     	ldr	x2, [x8, #0x138]
10095b3b8:     	sub	x1, x29, #0xb0
10095b3bc:     	ldr	x0, [sp, #0x1e0]
10095b3c0:     	bl	0x10256ea78 <_RAISE_CURRENT_EXCEPTION_NAME_ERROR>
10095b3c4:     	ldr	x8, [x20]
10095b3c8:     	subs	x8, x8, #0x1
10095b3cc:     	str	x8, [x20]
10095b3d0:     	b.ne	0x1009595b4 <_impl_backend$services$custom_provider_documentation_service$$$function__2_analyze_bundle+0x3550>
10095b3d4:     	b	0x1009595a4 <_impl_backend$services$custom_provider_documentation_service$$$function__2_analyze_bundle+0x3540>
10095b3d8:     	ldr	x9, [sp, #0x1e0]
10095b3dc:     	ldr	q0, [x9, #0x60]
10095b3e0:     	stur	q0, [x29, #-0xb0]
10095b3e4:     	ldr	x8, [x9, #0x70]
10095b3e8:     	stur	x8, [x29, #-0xa0]
10095b3ec:     	stp	xzr, xzr, [x9, #0x68]
10095b3f0:     	str	xzr, [x9, #0x60]
10095b3f4:     	ldr	x8, [x27]
10095b3f8:     	subs	x8, x8, #0x1
10095b3fc:     	str	x8, [x27]
10095b400:     	b.ne	0x10095ac64 <_impl_backend$services$custom_provider_documentation_service$$$function__2_analyze_bundle+0x4c00>
10095b404:     	ldr	x8, [x27, #0x8]
10095b408:     	ldr	x8, [x8, #0x30]
10095b40c:     	mov	x0, x27
10095b410:     	blr	x8
10095b414:     	b	0x10095ac64 <_impl_backend$services$custom_provider_documentation_service$$$function__2_analyze_bundle+0x4c00>
10095b418:     	ldr	x8, [x22, #0x8]
10095b41c:     	ldr	x8, [x8, #0x30]
10095b420:     	mov	x0, x22
10095b424:     	blr	x8
10095b428:     	ldr	x8, [sp, #0x1b8]
10095b42c:     	ldr	x8, [x8]
10095b430:     	cbnz	x8, 0x10095add4 <_impl_backend$services$custom_provider_documentation_service$$$function__2_analyze_bundle+0x4d70>
10095b434:     	ldr	x0, [sp, #0x1b8]
10095b438:     	ldr	x8, [x0, #0x8]
10095b43c:     	ldr	x8, [x8, #0x30]
10095b440:     	blr	x8
10095b444:     	ldr	x8, [sp, #0x1c0]
10095b448:     	ldr	x8, [x8]
10095b44c:     	cbnz	x8, 0x10095ade0 <_impl_backend$services$custom_provider_documentation_service$$$function__2_analyze_bundle+0x4d7c>
10095b450:     	ldr	x0, [sp, #0x1c0]
10095b454:     	ldr	x8, [x0, #0x8]
10095b458:     	ldr	x8, [x8, #0x30]
10095b45c:     	blr	x8
10095b460:     	b	0x10095ade0 <_impl_backend$services$custom_provider_documentation_service$$$function__2_analyze_bundle+0x4d7c>
10095b464:     	ldr	x9, [sp, #0x1e0]
10095b468:     	ldr	q0, [x9, #0x60]
10095b46c:     	stur	q0, [x29, #-0xb0]
10095b470:     	ldr	x8, [x9, #0x70]
10095b474:     	stur	x8, [x29, #-0xa0]
10095b478:     	stp	xzr, xzr, [x9, #0x68]
10095b47c:     	str	xzr, [x9, #0x60]
10095b480:     	ldr	x8, [x23]
10095b484:     	subs	x8, x8, #0x1
10095b488:     	str	x8, [x23]
10095b48c:     	b.ne	0x10095b4a0 <_impl_backend$services$custom_provider_documentation_service$$$function__2_analyze_bundle+0x543c>
10095b490:     	ldr	x8, [x23, #0x8]
10095b494:     	ldr	x8, [x8, #0x30]
10095b498:     	mov	x0, x23
10095b49c:     	blr	x8
10095b4a0:     	mov	x21, #0x0               ; =0
10095b4a4:     	mov	x3, #0x0                ; =0
10095b4a8:     	str	xzr, [sp, #0x1c8]
10095b4ac:     	mov	x4, #0x0                ; =0
10095b4b0:     	mov	x2, #0x0                ; =0
10095b4b4:     	mov	x6, #0x0                ; =0
10095b4b8:     	mov	w1, #0x15a              ; =346
10095b4bc:     	b	0x100959f40 <_impl_backend$services$custom_provider_documentation_service$$$function__2_analyze_bundle+0x3edc>
10095b4c0:     	mov	w23, #0x138             ; =312
10095b4c4:     	ldur	x8, [x29, #-0xa0]
10095b4c8:     	cbnz	x8, 0x100959b48 <_impl_backend$services$custom_provider_documentation_service$$$function__2_analyze_bundle+0x3ae4>
10095b4cc:     	b	0x1009595b8 <_impl_backend$services$custom_provider_documentation_service$$$function__2_analyze_bundle+0x3554>
10095b4d0:     	adrp	x0, 0x102599000 <dyld_stub_binder+0x102599000>
10095b4d4:     	add	x0, x0, #0x9c7
10095b4d8:     	mov	x1, x20
10095b4dc:     	bl	0x102406f00 <_SET_CURRENT_EXCEPTION_TYPE_COMPLAINT>
10095b4e0:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
10095b4e4:     	ldr	x8, [x8, #0x198]
10095b4e8:     	ldr	x1, [x8]
10095b4ec:     	ldr	x0, [sp, #0x1e0]
10095b4f0:     	bl	0x100955960 <__CHECK_AND_CLEAR_EXCEPTION_OCCURRED>
10095b4f4:     	tbnz	w0, #0x0, 0x10095b518 <_impl_backend$services$custom_provider_documentation_service$$$function__2_analyze_bundle+0x54b4>
10095b4f8:     	ldr	x9, [sp, #0x1e0]
10095b4fc:     	ldr	q0, [x9, #0x60]
10095b500:     	stur	q0, [x29, #-0xb0]
10095b504:     	ldr	x8, [x9, #0x70]
10095b508:     	stur	x8, [x29, #-0xa0]
10095b50c:     	stp	xzr, xzr, [x9, #0x68]
10095b510:     	str	xzr, [x9, #0x60]
10095b514:     	b	0x10095ac68 <_impl_backend$services$custom_provider_documentation_service$$$function__2_analyze_bundle+0x4c04>
10095b518:     	ldr	x9, [sp, #0x158]
10095b51c:     	ldr	x8, [x9]
10095b520:     	add	x8, x8, #0x1
10095b524:     	str	x8, [x9]
10095b528:     	ldr	x8, [x20]
10095b52c:     	subs	x8, x8, #0x1
10095b530:     	str	x8, [x20]
10095b534:     	b.ne	0x10095b564 <_impl_backend$services$custom_provider_documentation_service$$$function__2_analyze_bundle+0x5500>
10095b538:     	ldr	x8, [x20, #0x8]
10095b53c:     	ldr	x8, [x8, #0x30]
10095b540:     	mov	x0, x20
10095b544:     	blr	x8
10095b548:     	ldr	x9, [sp, #0x158]
10095b54c:     	ldr	x8, [x9]
10095b550:     	subs	x8, x8, #0x1
10095b554:     	str	x8, [x9]
10095b558:     	b.eq	0x10095b578 <_impl_backend$services$custom_provider_documentation_service$$$function__2_analyze_bundle+0x5514>
10095b55c:     	cbnz	x23, 0x10095b58c <_impl_backend$services$custom_provider_documentation_service$$$function__2_analyze_bundle+0x5528>
10095b560:     	b	0x10095b5cc <_impl_backend$services$custom_provider_documentation_service$$$function__2_analyze_bundle+0x5568>
10095b564:     	ldr	x9, [sp, #0x158]
10095b568:     	ldr	x8, [x9]
10095b56c:     	subs	x8, x8, #0x1
10095b570:     	str	x8, [x9]
10095b574:     	b.ne	0x10095b55c <_impl_backend$services$custom_provider_documentation_service$$$function__2_analyze_bundle+0x54f8>
10095b578:     	ldr	x0, [sp, #0x158]
10095b57c:     	ldr	x8, [x0, #0x8]
10095b580:     	ldr	x8, [x8, #0x30]
10095b584:     	blr	x8
10095b588:     	cbz	x23, 0x10095b5cc <_impl_backend$services$custom_provider_documentation_service$$$function__2_analyze_bundle+0x5568>
10095b58c:     	ldr	x8, [x23]
10095b590:     	subs	x8, x8, #0x1
10095b594:     	str	x8, [x23]
10095b598:     	b.ne	0x10095b5b0 <_impl_backend$services$custom_provider_documentation_service$$$function__2_analyze_bundle+0x554c>
10095b59c:     	ldr	x8, [x23, #0x8]
10095b5a0:     	ldr	x8, [x8, #0x30]
10095b5a4:     	mov	x0, x23
10095b5a8:     	blr	x8
10095b5ac:     	ldr	x8, [x23]
10095b5b0:     	subs	x8, x8, #0x1
10095b5b4:     	str	x8, [x23]
10095b5b8:     	b.ne	0x10095b5cc <_impl_backend$services$custom_provider_documentation_service$$$function__2_analyze_bundle+0x5568>
10095b5bc:     	ldr	x8, [x23, #0x8]
10095b5c0:     	ldr	x8, [x8, #0x30]
10095b5c4:     	mov	x0, x23
10095b5c8:     	blr	x8
10095b5cc:     	mov	x0, x22
10095b5d0:     	bl	0x1024a6cf0 <_MAKE_ITERATOR>
10095b5d4:     	cbz	x0, 0x10095b8ac <_impl_backend$services$custom_provider_documentation_service$$$function__2_analyze_bundle+0x5848>
10095b5d8:     	mov	x20, x0
10095b5dc:     	ldr	x0, [sp, #0x1e0]
10095b5e0:     	mov	x1, #0x0                ; =0
10095b5e4:     	bl	0x102411438 <_MAKE_LIST_EMPTY>
10095b5e8:     	str	x0, [sp, #0x170]
10095b5ec:     	mov	x21, #0x0               ; =0
10095b5f0:     	b	0x10095b610 <_impl_backend$services$custom_provider_documentation_service$$$function__2_analyze_bundle+0x55ac>
10095b5f4:     	ldr	x0, [sp, #0x170]
10095b5f8:     	mov	x1, x21
10095b5fc:     	bl	0x102411a30 <_LIST_APPEND0>
10095b600:     	tbz	w0, #0x0, 0x10095b88c <_impl_backend$services$custom_provider_documentation_service$$$function__2_analyze_bundle+0x5828>
10095b604:     	ldr	x0, [sp, #0x1e0]
10095b608:     	bl	0x10095d5fc <_CONSIDER_THREADING>
10095b60c:     	tbz	w0, #0x0, 0x10095b88c <_impl_backend$services$custom_provider_documentation_service$$$function__2_analyze_bundle+0x5828>
10095b610:     	mov	x24, x21
10095b614:     	ldr	x8, [x20, #0x8]
10095b618:     	ldr	x8, [x8, #0xe0]
10095b61c:     	cbz	x8, 0x10095ba50 <_impl_backend$services$custom_provider_documentation_service$$$function__2_analyze_bundle+0x59ec>
10095b620:     	mov	x0, x20
10095b624:     	blr	x8
10095b628:     	cbz	x0, 0x10095ba60 <_impl_backend$services$custom_provider_documentation_service$$$function__2_analyze_bundle+0x59fc>
10095b62c:     	mov	x21, x0
10095b630:     	cbz	x24, 0x10095b684 <_impl_backend$services$custom_provider_documentation_service$$$function__2_analyze_bundle+0x5620>
10095b634:     	ldr	x8, [x24]
10095b638:     	subs	x8, x8, #0x1
10095b63c:     	str	x8, [x24]
10095b640:     	b.ne	0x10095b654 <_impl_backend$services$custom_provider_documentation_service$$$function__2_analyze_bundle+0x55f0>
10095b644:     	ldr	x8, [x24, #0x8]
10095b648:     	ldr	x8, [x8, #0x30]
10095b64c:     	mov	x0, x24
10095b650:     	blr	x8
10095b654:     	ldr	x8, [x21]
10095b658:     	add	x8, x8, #0x1
10095b65c:     	str	x8, [x21]
10095b660:     	ldr	x8, [x24]
10095b664:     	subs	x8, x8, #0x1
10095b668:     	str	x8, [x24]
10095b66c:     	b.ne	0x10095b690 <_impl_backend$services$custom_provider_documentation_service$$$function__2_analyze_bundle+0x562c>
10095b670:     	ldr	x8, [x24, #0x8]
10095b674:     	ldr	x8, [x8, #0x30]
10095b678:     	mov	x0, x24
10095b67c:     	blr	x8
10095b680:     	b	0x10095b690 <_impl_backend$services$custom_provider_documentation_service$$$function__2_analyze_bundle+0x562c>
10095b684:     	ldr	x8, [x21]
10095b688:     	add	x8, x8, #0x1
10095b68c:     	str	x8, [x21]
10095b690:     	mov	x0, x21
10095b694:     	adrp	x1, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
10095b698:     	ldr	x1, [x1, #0x98]
10095b69c:     	bl	0x102592cc4 <dyld_stub_binder+0x102592cc4>
10095b6a0:     	cbz	w0, 0x10095b604 <_impl_backend$services$custom_provider_documentation_service$$$function__2_analyze_bundle+0x55a0>
10095b6a4:     	cmn	w0, #0x1
10095b6a8:     	b.eq	0x10095b88c <_impl_backend$services$custom_provider_documentation_service$$$function__2_analyze_bundle+0x5828>
10095b6ac:     	adrp	x8, 0x10260b000 <__MergedGlobals.147+0xe18>
10095b6b0:     	ldr	x2, [x8, #0x248]
10095b6b4:     	ldr	x0, [sp, #0x1e0]
10095b6b8:     	ldr	x1, [sp, #0x158]
10095b6bc:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
10095b6c0:     	cbz	x0, 0x10095b88c <_impl_backend$services$custom_provider_documentation_service$$$function__2_analyze_bundle+0x5828>
10095b6c4:     	mov	x24, x0
10095b6c8:     	ldr	x2, [x25, #0x160]
10095b6cc:     	ldr	x0, [sp, #0x1e0]
10095b6d0:     	mov	x1, x21
10095b6d4:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
10095b6d8:     	cbz	x0, 0x10095b88c <_impl_backend$services$custom_provider_documentation_service$$$function__2_analyze_bundle+0x5828>
10095b6dc:     	mov	x27, x0
10095b6e0:     	ldr	x8, [sp, #0x190]
10095b6e4:     	mov	w9, #0x172              ; =370
10095b6e8:     	str	w9, [x8, #0x28]
10095b6ec:     	adrp	x8, 0x10260b000 <__MergedGlobals.147+0xe18>
10095b6f0:     	ldr	x2, [x8, #0x250]
10095b6f4:     	ldr	x0, [sp, #0x1e0]
10095b6f8:     	mov	x1, x27
10095b6fc:     	bl	0x10257083c <_CALL_FUNCTION_WITH_POS_ARGS1>
10095b700:     	mov	x23, x0
10095b704:     	ldr	x8, [x27]
10095b708:     	subs	x8, x8, #0x1
10095b70c:     	str	x8, [x27]
10095b710:     	b.ne	0x10095b724 <_impl_backend$services$custom_provider_documentation_service$$$function__2_analyze_bundle+0x56c0>
10095b714:     	ldr	x8, [x27, #0x8]
10095b718:     	ldr	x8, [x8, #0x30]
10095b71c:     	mov	x0, x27
10095b720:     	blr	x8
10095b724:     	cbz	x23, 0x10095b88c <_impl_backend$services$custom_provider_documentation_service$$$function__2_analyze_bundle+0x5828>
10095b728:     	mov	x0, x23
10095b72c:     	bl	0x100954fac <_CHECK_IF_TRUE>
10095b730:     	cmp	w0, #0x1
10095b734:     	b.eq	0x10095b770 <_impl_backend$services$custom_provider_documentation_service$$$function__2_analyze_bundle+0x570c>
10095b738:     	cmn	w0, #0x1
10095b73c:     	b.eq	0x10095b8d8 <_impl_backend$services$custom_provider_documentation_service$$$function__2_analyze_bundle+0x5874>
10095b740:     	ldr	x8, [x23]
10095b744:     	subs	x8, x8, #0x1
10095b748:     	str	x8, [x23]
10095b74c:     	b.ne	0x10095b760 <_impl_backend$services$custom_provider_documentation_service$$$function__2_analyze_bundle+0x56fc>
10095b750:     	ldr	x8, [x23, #0x8]
10095b754:     	ldr	x8, [x8, #0x30]
10095b758:     	mov	x0, x23
10095b75c:     	blr	x8
10095b760:     	ldr	x0, [sp, #0x1e0]
10095b764:     	mov	x1, #0x0                ; =0
10095b768:     	bl	0x102411438 <_MAKE_LIST_EMPTY>
10095b76c:     	mov	x23, x0
10095b770:     	mov	x0, x23
10095b774:     	bl	0x1024a6cf0 <_MAKE_ITERATOR>
10095b778:     	mov	x27, x0
10095b77c:     	ldr	x8, [x23]
10095b780:     	subs	x8, x8, #0x1
10095b784:     	str	x8, [x23]
10095b788:     	b.ne	0x10095b79c <_impl_backend$services$custom_provider_documentation_service$$$function__2_analyze_bundle+0x5738>
10095b78c:     	ldr	x8, [x23, #0x8]
10095b790:     	ldr	x8, [x8, #0x30]
10095b794:     	mov	x0, x23
10095b798:     	blr	x8
10095b79c:     	cbz	x27, 0x10095b88c <_impl_backend$services$custom_provider_documentation_service$$$function__2_analyze_bundle+0x5828>
10095b7a0:     	mov	x0, x27
10095b7a4:     	bl	0x1024089e8 <_Nuitka_Cell_New0>
10095b7a8:     	stur	x0, [x29, #-0x90]
10095b7ac:     	sub	x0, x29, #0x90
10095b7b0:     	bl	0x10095d698 <_MAKE_GENERATOR_backend$services$custom_provider_documentation_service$$$function__2_analyze_bundle$$$genexpr__1_genexpr>
10095b7b4:     	mov	x23, x0
10095b7b8:     	ldr	x8, [x27]
10095b7bc:     	subs	x8, x8, #0x1
10095b7c0:     	str	x8, [x27]
10095b7c4:     	b.ne	0x10095b7d8 <_impl_backend$services$custom_provider_documentation_service$$$function__2_analyze_bundle+0x5774>
10095b7c8:     	ldr	x8, [x27, #0x8]
10095b7cc:     	ldr	x8, [x8, #0x30]
10095b7d0:     	mov	x0, x27
10095b7d4:     	blr	x8
10095b7d8:     	ldr	x8, [sp, #0x190]
10095b7dc:     	mov	w9, #0x170              ; =368
10095b7e0:     	str	w9, [x8, #0x28]
10095b7e4:     	ldr	x0, [sp, #0x1e0]
10095b7e8:     	mov	x1, x24
10095b7ec:     	mov	x2, x23
10095b7f0:     	bl	0x10256a528 <_CALL_FUNCTION_WITH_SINGLE_ARG>
10095b7f4:     	mov	x27, x0
10095b7f8:     	ldr	x8, [x24]
10095b7fc:     	subs	x8, x8, #0x1
10095b800:     	str	x8, [x24]
10095b804:     	b.eq	0x10095b820 <_impl_backend$services$custom_provider_documentation_service$$$function__2_analyze_bundle+0x57bc>
10095b808:     	ldr	x8, [x23]
10095b80c:     	subs	x8, x8, #0x1
10095b810:     	str	x8, [x23]
10095b814:     	b.eq	0x10095b840 <_impl_backend$services$custom_provider_documentation_service$$$function__2_analyze_bundle+0x57dc>
10095b818:     	cbnz	x27, 0x10095b854 <_impl_backend$services$custom_provider_documentation_service$$$function__2_analyze_bundle+0x57f0>
10095b81c:     	b	0x10095b88c <_impl_backend$services$custom_provider_documentation_service$$$function__2_analyze_bundle+0x5828>
10095b820:     	ldr	x8, [x24, #0x8]
10095b824:     	ldr	x8, [x8, #0x30]
10095b828:     	mov	x0, x24
10095b82c:     	blr	x8
10095b830:     	ldr	x8, [x23]
10095b834:     	subs	x8, x8, #0x1
10095b838:     	str	x8, [x23]
10095b83c:     	b.ne	0x10095b818 <_impl_backend$services$custom_provider_documentation_service$$$function__2_analyze_bundle+0x57b4>
10095b840:     	ldr	x8, [x23, #0x8]
10095b844:     	ldr	x8, [x8, #0x30]
10095b848:     	mov	x0, x23
10095b84c:     	blr	x8
10095b850:     	cbz	x27, 0x10095b88c <_impl_backend$services$custom_provider_documentation_service$$$function__2_analyze_bundle+0x5828>
10095b854:     	mov	x0, x27
10095b858:     	bl	0x100954fac <_CHECK_IF_TRUE>
10095b85c:     	mov	x24, x0
10095b860:     	ldr	x8, [x27]
10095b864:     	subs	x8, x8, #0x1
10095b868:     	str	x8, [x27]
10095b86c:     	b.ne	0x10095b880 <_impl_backend$services$custom_provider_documentation_service$$$function__2_analyze_bundle+0x581c>
10095b870:     	ldr	x8, [x27, #0x8]
10095b874:     	ldr	x8, [x8, #0x30]
10095b878:     	mov	x0, x27
10095b87c:     	blr	x8
10095b880:     	cbz	w24, 0x10095b5f4 <_impl_backend$services$custom_provider_documentation_service$$$function__2_analyze_bundle+0x5590>
10095b884:     	cmn	w24, #0x1
10095b888:     	b.ne	0x10095b604 <_impl_backend$services$custom_provider_documentation_service$$$function__2_analyze_bundle+0x55a0>
10095b88c:     	ldr	x9, [sp, #0x1e0]
10095b890:     	ldr	q0, [x9, #0x60]
10095b894:     	stur	q0, [x29, #-0xb0]
10095b898:     	ldr	x8, [x9, #0x70]
10095b89c:     	stur	x8, [x29, #-0xa0]
10095b8a0:     	stp	xzr, xzr, [x9, #0x68]
10095b8a4:     	str	xzr, [x9, #0x60]
10095b8a8:     	b	0x10095b914 <_impl_backend$services$custom_provider_documentation_service$$$function__2_analyze_bundle+0x58b0>
10095b8ac:     	ldr	x9, [sp, #0x1e0]
10095b8b0:     	ldr	q0, [x9, #0x60]
10095b8b4:     	stur	q0, [x29, #-0xb0]
10095b8b8:     	ldr	x8, [x9, #0x70]
10095b8bc:     	stur	x8, [x29, #-0xa0]
10095b8c0:     	stp	xzr, xzr, [x9, #0x68]
10095b8c4:     	str	xzr, [x9, #0x60]
10095b8c8:     	str	x8, [sp, #0x220]
10095b8cc:     	ldur	q0, [x29, #-0xb0]
10095b8d0:     	str	q0, [sp, #0x210]
10095b8d4:     	b	0x10095b9fc <_impl_backend$services$custom_provider_documentation_service$$$function__2_analyze_bundle+0x5998>
10095b8d8:     	ldr	x9, [sp, #0x1e0]
10095b8dc:     	ldr	q0, [x9, #0x60]
10095b8e0:     	stur	q0, [x29, #-0xb0]
10095b8e4:     	ldr	x8, [x9, #0x70]
10095b8e8:     	stur	x8, [x29, #-0xa0]
10095b8ec:     	stp	xzr, xzr, [x9, #0x68]
10095b8f0:     	str	xzr, [x9, #0x60]
10095b8f4:     	ldr	x8, [x23]
10095b8f8:     	subs	x8, x8, #0x1
10095b8fc:     	str	x8, [x23]
10095b900:     	b.ne	0x10095b914 <_impl_backend$services$custom_provider_documentation_service$$$function__2_analyze_bundle+0x58b0>
10095b904:     	ldr	x8, [x23, #0x8]
10095b908:     	ldr	x8, [x8, #0x30]
10095b90c:     	mov	x0, x23
10095b910:     	blr	x8
10095b914:     	mov	x24, x21
10095b918:     	ldur	q0, [x29, #-0xb0]
10095b91c:     	stur	q0, [x29, #-0x90]
10095b920:     	ldur	x8, [x29, #-0xa0]
10095b924:     	stur	x8, [x29, #-0x80]
10095b928:     	stp	xzr, xzr, [x29, #-0xa8]
10095b92c:     	stur	xzr, [x29, #-0xb0]
10095b930:     	ldr	x8, [x20]
10095b934:     	subs	x8, x8, #0x1
10095b938:     	str	x8, [x20]
10095b93c:     	b.eq	0x10095b9b4 <_impl_backend$services$custom_provider_documentation_service$$$function__2_analyze_bundle+0x5950>
10095b940:     	ldr	x9, [sp, #0x170]
10095b944:     	ldr	x8, [x9]
10095b948:     	subs	x8, x8, #0x1
10095b94c:     	str	x8, [x9]
10095b950:     	b.eq	0x10095b9d8 <_impl_backend$services$custom_provider_documentation_service$$$function__2_analyze_bundle+0x5974>
10095b954:     	cbz	x24, 0x10095b9ec <_impl_backend$services$custom_provider_documentation_service$$$function__2_analyze_bundle+0x5988>
10095b958:     	ldr	x8, [x24]
10095b95c:     	subs	x8, x8, #0x1
10095b960:     	str	x8, [x24]
10095b964:     	b.ne	0x10095b978 <_impl_backend$services$custom_provider_documentation_service$$$function__2_analyze_bundle+0x5914>
10095b968:     	ldr	x8, [x24, #0x8]
10095b96c:     	ldr	x8, [x8, #0x30]
10095b970:     	mov	x0, x24
10095b974:     	blr	x8
10095b978:     	ldur	q0, [x29, #-0x90]
10095b97c:     	str	q0, [sp, #0x210]
10095b980:     	ldur	x8, [x29, #-0x80]
10095b984:     	str	x8, [sp, #0x220]
10095b988:     	stp	xzr, xzr, [x29, #-0xa8]
10095b98c:     	stur	xzr, [x29, #-0xb0]
10095b990:     	ldr	x8, [x24]
10095b994:     	subs	x8, x8, #0x1
10095b998:     	str	x8, [x24]
10095b99c:     	b.ne	0x10095b9fc <_impl_backend$services$custom_provider_documentation_service$$$function__2_analyze_bundle+0x5998>
10095b9a0:     	ldr	x8, [x24, #0x8]
10095b9a4:     	ldr	x8, [x8, #0x30]
10095b9a8:     	mov	x0, x24
10095b9ac:     	blr	x8
10095b9b0:     	b	0x10095b9fc <_impl_backend$services$custom_provider_documentation_service$$$function__2_analyze_bundle+0x5998>
10095b9b4:     	ldr	x8, [x20, #0x8]
10095b9b8:     	ldr	x8, [x8, #0x30]
10095b9bc:     	mov	x0, x20
10095b9c0:     	blr	x8
10095b9c4:     	ldr	x9, [sp, #0x170]
10095b9c8:     	ldr	x8, [x9]
10095b9cc:     	subs	x8, x8, #0x1
10095b9d0:     	str	x8, [x9]
10095b9d4:     	b.ne	0x10095b954 <_impl_backend$services$custom_provider_documentation_service$$$function__2_analyze_bundle+0x58f0>
10095b9d8:     	ldr	x0, [sp, #0x170]
10095b9dc:     	ldr	x8, [x0, #0x8]
10095b9e0:     	ldr	x8, [x8, #0x30]
10095b9e4:     	blr	x8
10095b9e8:     	cbnz	x24, 0x10095b958 <_impl_backend$services$custom_provider_documentation_service$$$function__2_analyze_bundle+0x58f4>
10095b9ec:     	ldur	q0, [x29, #-0x90]
10095b9f0:     	str	q0, [sp, #0x210]
10095b9f4:     	ldur	x8, [x29, #-0x80]
10095b9f8:     	str	x8, [sp, #0x220]
10095b9fc:     	mov	x21, #0x0               ; =0
10095ba00:     	mov	x3, #0x0                ; =0
10095ba04:     	stp	xzr, xzr, [sp, #0x1c0]
10095ba08:     	mov	x4, #0x0                ; =0
10095ba0c:     	str	xzr, [sp, #0x1b8]
10095ba10:     	mov	x5, #0x0                ; =0
10095ba14:     	ldr	q0, [sp, #0x210]
10095ba18:     	stur	q0, [x29, #-0xb0]
10095ba1c:     	ldr	x8, [sp, #0x220]
10095ba20:     	stur	x8, [x29, #-0xa0]
10095ba24:     	mov	w1, #0x16c              ; =364
10095ba28:     	ldp	x27, x9, [sp, #0x140]
10095ba2c:     	ldp	x0, x13, [sp, #0x120]
10095ba30:     	ldr	x20, [sp, #0x130]
10095ba34:     	ldp	x10, x11, [sp, #0x108]
10095ba38:     	ldp	x14, x12, [sp, #0x180]
10095ba3c:     	ldp	x6, x15, [sp, #0x160]
10095ba40:     	mov	x16, x26
10095ba44:     	ldr	x17, [sp, #0x178]
10095ba48:     	ldr	x2, [sp, #0x158]
10095ba4c:     	b	0x100956530 <_impl_backend$services$custom_provider_documentation_service$$$function__2_analyze_bundle+0x4cc>
10095ba50:     	adrp	x0, 0x102599000 <dyld_stub_binder+0x102599000>
10095ba54:     	add	x0, x0, #0x9c7
10095ba58:     	mov	x1, x20
10095ba5c:     	bl	0x102406f00 <_SET_CURRENT_EXCEPTION_TYPE_COMPLAINT>
10095ba60:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
10095ba64:     	ldr	x8, [x8, #0x198]
10095ba68:     	ldr	x1, [x8]
10095ba6c:     	ldr	x0, [sp, #0x1e0]
10095ba70:     	bl	0x100955960 <__CHECK_AND_CLEAR_EXCEPTION_OCCURRED>
10095ba74:     	tbz	w0, #0x0, 0x10095bab4 <_impl_backend$services$custom_provider_documentation_service$$$function__2_analyze_bundle+0x5a50>
10095ba78:     	ldr	x9, [sp, #0x170]
10095ba7c:     	ldr	x8, [x9]
10095ba80:     	add	x8, x8, #0x1
10095ba84:     	str	x8, [x9]
10095ba88:     	ldr	x8, [x20]
10095ba8c:     	subs	x8, x8, #0x1
10095ba90:     	str	x8, [x20]
10095ba94:     	b.eq	0x10095bad4 <_impl_backend$services$custom_provider_documentation_service$$$function__2_analyze_bundle+0x5a70>
10095ba98:     	ldr	x9, [sp, #0x170]
10095ba9c:     	ldr	x8, [x9]
10095baa0:     	subs	x8, x8, #0x1
10095baa4:     	str	x8, [x9]
10095baa8:     	b.eq	0x10095baf8 <_impl_backend$services$custom_provider_documentation_service$$$function__2_analyze_bundle+0x5a94>
10095baac:     	cbnz	x24, 0x10095bb0c <_impl_backend$services$custom_provider_documentation_service$$$function__2_analyze_bundle+0x5aa8>
10095bab0:     	b	0x10095bb4c <_impl_backend$services$custom_provider_documentation_service$$$function__2_analyze_bundle+0x5ae8>
10095bab4:     	ldr	x9, [sp, #0x1e0]
10095bab8:     	ldr	q0, [x9, #0x60]
10095babc:     	stur	q0, [x29, #-0xb0]
10095bac0:     	ldr	x8, [x9, #0x70]
10095bac4:     	stur	x8, [x29, #-0xa0]
10095bac8:     	stp	xzr, xzr, [x9, #0x68]
10095bacc:     	str	xzr, [x9, #0x60]
10095bad0:     	b	0x10095b918 <_impl_backend$services$custom_provider_documentation_service$$$function__2_analyze_bundle+0x58b4>
10095bad4:     	ldr	x8, [x20, #0x8]
10095bad8:     	ldr	x8, [x8, #0x30]
10095badc:     	mov	x0, x20
10095bae0:     	blr	x8
10095bae4:     	ldr	x9, [sp, #0x170]
10095bae8:     	ldr	x8, [x9]
10095baec:     	subs	x8, x8, #0x1
10095baf0:     	str	x8, [x9]
10095baf4:     	b.ne	0x10095baac <_impl_backend$services$custom_provider_documentation_service$$$function__2_analyze_bundle+0x5a48>
10095baf8:     	ldr	x0, [sp, #0x170]
10095bafc:     	ldr	x8, [x0, #0x8]
10095bb00:     	ldr	x8, [x8, #0x30]
10095bb04:     	blr	x8
10095bb08:     	cbz	x24, 0x10095bb4c <_impl_backend$services$custom_provider_documentation_service$$$function__2_analyze_bundle+0x5ae8>
10095bb0c:     	ldr	x8, [x24]
10095bb10:     	subs	x8, x8, #0x1
10095bb14:     	str	x8, [x24]
10095bb18:     	b.ne	0x10095bb30 <_impl_backend$services$custom_provider_documentation_service$$$function__2_analyze_bundle+0x5acc>
10095bb1c:     	ldr	x8, [x24, #0x8]
10095bb20:     	ldr	x8, [x8, #0x30]
10095bb24:     	mov	x0, x24
10095bb28:     	blr	x8
10095bb2c:     	ldr	x8, [x24]
10095bb30:     	subs	x8, x8, #0x1
10095bb34:     	str	x8, [x24]
10095bb38:     	b.ne	0x10095bb4c <_impl_backend$services$custom_provider_documentation_service$$$function__2_analyze_bundle+0x5ae8>
10095bb3c:     	ldr	x8, [x24, #0x8]
10095bb40:     	ldr	x8, [x8, #0x30]
10095bb44:     	mov	x0, x24
10095bb48:     	blr	x8
10095bb4c:     	ldr	x8, [x22]
10095bb50:     	subs	x8, x8, #0x1
10095bb54:     	str	x8, [x22]
10095bb58:     	b.ne	0x10095bb6c <_impl_backend$services$custom_provider_documentation_service$$$function__2_analyze_bundle+0x5b08>
10095bb5c:     	ldr	x8, [x22, #0x8]
10095bb60:     	ldr	x8, [x8, #0x30]
10095bb64:     	mov	x0, x22
10095bb68:     	blr	x8
10095bb6c:     	mov	w8, #0x175              ; =373
10095bb70:     	ldr	x9, [sp, #0x190]
10095bb74:     	str	w8, [x9, #0x28]
10095bb78:     	ldr	x8, [sp, #0x130]
10095bb7c:     	stp	x8, x26, [x29, #-0x90]
10095bb80:     	adrp	x8, 0x10260b000 <__MergedGlobals.147+0xe18>
10095bb84:     	ldr	x2, [x8, #0x258]
10095bb88:     	sub	x3, x29, #0x90
10095bb8c:     	ldr	x0, [sp, #0x1e0]
10095bb90:     	ldr	x1, [sp, #0x1d0]
10095bb94:     	bl	0x102575604 <_CALL_METHOD_WITH_ARGS2>
10095bb98:     	str	x0, [sp, #0x150]
10095bb9c:     	cbz	x0, 0x10095bda8 <_impl_backend$services$custom_provider_documentation_service$$$function__2_analyze_bundle+0x5d44>
10095bba0:     	mov	w8, #0x176              ; =374
10095bba4:     	ldr	x9, [sp, #0x190]
10095bba8:     	str	w8, [x9, #0x28]
10095bbac:     	ldp	x9, x0, [sp, #0x1d8]
10095bbb0:     	ldr	x8, [sp, #0x170]
10095bbb4:     	stp	x9, x8, [x29, #-0x90]
10095bbb8:     	ldr	x8, [sp, #0x150]
10095bbbc:     	stur	x8, [x29, #-0x80]
10095bbc0:     	adrp	x8, 0x10260b000 <__MergedGlobals.147+0xe18>
10095bbc4:     	ldr	x2, [x8, #0x260]
10095bbc8:     	sub	x3, x29, #0x90
10095bbcc:     	ldr	x1, [sp, #0x1d0]
10095bbd0:     	bl	0x1025756f8 <_CALL_METHOD_WITH_ARGS3>
10095bbd4:     	cbz	x0, 0x10095bde8 <_impl_backend$services$custom_provider_documentation_service$$$function__2_analyze_bundle+0x5d84>
10095bbd8:     	mov	x22, x0
10095bbdc:     	ldr	x9, [sp, #0x170]
10095bbe0:     	ldr	x8, [x9]
10095bbe4:     	subs	x8, x8, #0x1
10095bbe8:     	str	x8, [x9]
10095bbec:     	b.ne	0x10095bc00 <_impl_backend$services$custom_provider_documentation_service$$$function__2_analyze_bundle+0x5b9c>
10095bbf0:     	ldr	x0, [sp, #0x170]
10095bbf4:     	ldr	x8, [x0, #0x8]
10095bbf8:     	ldr	x8, [x8, #0x30]
10095bbfc:     	blr	x8
10095bc00:     	mov	w8, #0x17b              ; =379
10095bc04:     	ldr	x9, [sp, #0x190]
10095bc08:     	str	w8, [x9, #0x28]
10095bc0c:     	ldp	x8, x0, [sp, #0x1d8]
10095bc10:     	stp	x8, x22, [x29, #-0x90]
10095bc14:     	ldr	x8, [sp, #0x150]
10095bc18:     	stur	x8, [x29, #-0x80]
10095bc1c:     	adrp	x8, 0x10260b000 <__MergedGlobals.147+0xe18>
10095bc20:     	ldr	x2, [x8, #0x268]
10095bc24:     	sub	x3, x29, #0x90
10095bc28:     	ldr	x1, [sp, #0x1d0]
10095bc2c:     	bl	0x1025756f8 <_CALL_METHOD_WITH_ARGS3>
10095bc30:     	cbz	x0, 0x10095be24 <_impl_backend$services$custom_provider_documentation_service$$$function__2_analyze_bundle+0x5dc0>
10095bc34:     	mov	x23, x0
10095bc38:     	ldr	x8, [x22]
10095bc3c:     	subs	x8, x8, #0x1
10095bc40:     	str	x8, [x22]
10095bc44:     	b.ne	0x10095bc58 <_impl_backend$services$custom_provider_documentation_service$$$function__2_analyze_bundle+0x5bf4>
10095bc48:     	ldr	x8, [x22, #0x8]
10095bc4c:     	ldr	x8, [x8, #0x30]
10095bc50:     	mov	x0, x22
10095bc54:     	blr	x8
10095bc58:     	mov	w8, #0x180              ; =384
10095bc5c:     	ldr	x9, [sp, #0x190]
10095bc60:     	str	w8, [x9, #0x28]
10095bc64:     	ldp	x8, x0, [sp, #0x1d8]
10095bc68:     	stp	x8, x23, [x29, #-0x90]
10095bc6c:     	ldr	x8, [sp, #0x150]
10095bc70:     	stur	x8, [x29, #-0x80]
10095bc74:     	adrp	x8, 0x10260b000 <__MergedGlobals.147+0xe18>
10095bc78:     	ldr	x2, [x8, #0x270]
10095bc7c:     	sub	x3, x29, #0x90
10095bc80:     	ldr	x1, [sp, #0x1d0]
10095bc84:     	bl	0x1025756f8 <_CALL_METHOD_WITH_ARGS3>
10095bc88:     	cbz	x0, 0x10095be5c <_impl_backend$services$custom_provider_documentation_service$$$function__2_analyze_bundle+0x5df8>
10095bc8c:     	mov	x22, x0
10095bc90:     	ldr	x8, [x23]
10095bc94:     	subs	x8, x8, #0x1
10095bc98:     	str	x8, [x23]
10095bc9c:     	b.ne	0x10095bcb0 <_impl_backend$services$custom_provider_documentation_service$$$function__2_analyze_bundle+0x5c4c>
10095bca0:     	ldr	x8, [x23, #0x8]
10095bca4:     	ldr	x8, [x8, #0x30]
10095bca8:     	mov	x0, x23
10095bcac:     	blr	x8
10095bcb0:     	mov	w8, #0x185              ; =389
10095bcb4:     	ldr	x9, [sp, #0x190]
10095bcb8:     	str	w8, [x9, #0x28]
10095bcbc:     	ldr	x8, [sp, #0x150]
10095bcc0:     	stp	x22, x8, [x29, #-0x90]
10095bcc4:     	adrp	x8, 0x10260b000 <__MergedGlobals.147+0xe18>
10095bcc8:     	ldr	x2, [x8, #0x278]
10095bccc:     	sub	x3, x29, #0x90
10095bcd0:     	ldr	x0, [sp, #0x1e0]
10095bcd4:     	ldr	x1, [sp, #0x1d0]
10095bcd8:     	bl	0x102575604 <_CALL_METHOD_WITH_ARGS2>
10095bcdc:     	cbz	x0, 0x10095be94 <_impl_backend$services$custom_provider_documentation_service$$$function__2_analyze_bundle+0x5e30>
10095bce0:     	mov	x23, x0
10095bce4:     	ldr	x8, [x22]
10095bce8:     	subs	x8, x8, #0x1
10095bcec:     	str	x8, [x22]
10095bcf0:     	b.ne	0x10095bd04 <_impl_backend$services$custom_provider_documentation_service$$$function__2_analyze_bundle+0x5ca0>
10095bcf4:     	ldr	x8, [x22, #0x8]
10095bcf8:     	ldr	x8, [x8, #0x30]
10095bcfc:     	mov	x0, x22
10095bd00:     	blr	x8
10095bd04:     	mov	w8, #0x189              ; =393
10095bd08:     	ldr	x9, [sp, #0x190]
10095bd0c:     	str	w8, [x9, #0x28]
10095bd10:     	ldp	x8, x0, [sp, #0x1d8]
10095bd14:     	stp	x8, x23, [x29, #-0x90]
10095bd18:     	ldr	x8, [sp, #0x150]
10095bd1c:     	stur	x8, [x29, #-0x80]
10095bd20:     	adrp	x8, 0x10260b000 <__MergedGlobals.147+0xe18>
10095bd24:     	ldr	x2, [x8, #0x280]
10095bd28:     	sub	x3, x29, #0x90
10095bd2c:     	ldr	x1, [sp, #0x1d0]
10095bd30:     	bl	0x1025756f8 <_CALL_METHOD_WITH_ARGS3>
10095bd34:     	cbz	x0, 0x10095becc <_impl_backend$services$custom_provider_documentation_service$$$function__2_analyze_bundle+0x5e68>
10095bd38:     	mov	x22, x0
10095bd3c:     	ldr	x8, [x23]
10095bd40:     	subs	x8, x8, #0x1
10095bd44:     	str	x8, [x23]
10095bd48:     	b.ne	0x10095bd5c <_impl_backend$services$custom_provider_documentation_service$$$function__2_analyze_bundle+0x5cf8>
10095bd4c:     	ldr	x8, [x23, #0x8]
10095bd50:     	ldr	x8, [x8, #0x30]
10095bd54:     	mov	x0, x23
10095bd58:     	blr	x8
10095bd5c:     	ldr	x0, [sp, #0x140]
10095bd60:     	bl	0x100954fac <_CHECK_IF_TRUE>
10095bd64:     	cbz	w0, 0x10095bf04 <_impl_backend$services$custom_provider_documentation_service$$$function__2_analyze_bundle+0x5ea0>
10095bd68:     	cmn	w0, #0x1
10095bd6c:     	b.ne	0x10095bf0c <_impl_backend$services$custom_provider_documentation_service$$$function__2_analyze_bundle+0x5ea8>
10095bd70:     	mov	x21, #0x0               ; =0
10095bd74:     	mov	x3, #0x0                ; =0
10095bd78:     	stp	xzr, xzr, [sp, #0x1c0]
10095bd7c:     	str	xzr, [sp, #0x1b8]
10095bd80:     	mov	x5, #0x0                ; =0
10095bd84:     	ldr	x9, [sp, #0x1e0]
10095bd88:     	ldr	q0, [x9, #0x60]
10095bd8c:     	stur	q0, [x29, #-0xb0]
10095bd90:     	ldr	x8, [x9, #0x70]
10095bd94:     	stur	x8, [x29, #-0xa0]
10095bd98:     	stp	xzr, xzr, [x9, #0x68]
10095bd9c:     	str	xzr, [x9, #0x60]
10095bda0:     	mov	w1, #0x18e              ; =398
10095bda4:     	b	0x10095c170 <_impl_backend$services$custom_provider_documentation_service$$$function__2_analyze_bundle+0x610c>
10095bda8:     	mov	x21, #0x0               ; =0
10095bdac:     	mov	x3, #0x0                ; =0
10095bdb0:     	stp	xzr, xzr, [sp, #0x1c0]
10095bdb4:     	mov	x4, #0x0                ; =0
10095bdb8:     	str	xzr, [sp, #0x1b8]
10095bdbc:     	mov	x5, #0x0                ; =0
10095bdc0:     	ldr	x9, [sp, #0x1e0]
10095bdc4:     	ldr	q0, [x9, #0x60]
10095bdc8:     	stur	q0, [x29, #-0xb0]
10095bdcc:     	ldr	x8, [x9, #0x70]
10095bdd0:     	stur	x8, [x29, #-0xa0]
10095bdd4:     	stp	xzr, xzr, [x9, #0x68]
10095bdd8:     	str	xzr, [x9, #0x60]
10095bddc:     	mov	w1, #0x175              ; =373
10095bde0:     	ldr	x22, [sp, #0x170]
10095bde4:     	b	0x10095ba28 <_impl_backend$services$custom_provider_documentation_service$$$function__2_analyze_bundle+0x59c4>
10095bde8:     	mov	x21, #0x0               ; =0
10095bdec:     	mov	x3, #0x0                ; =0
10095bdf0:     	stp	xzr, xzr, [sp, #0x1c0]
10095bdf4:     	str	xzr, [sp, #0x1b8]
10095bdf8:     	mov	x5, #0x0                ; =0
10095bdfc:     	ldr	x9, [sp, #0x1e0]
10095be00:     	ldr	q0, [x9, #0x60]
10095be04:     	stur	q0, [x29, #-0xb0]
10095be08:     	ldr	x8, [x9, #0x70]
10095be0c:     	stur	x8, [x29, #-0xa0]
10095be10:     	stp	xzr, xzr, [x9, #0x68]
10095be14:     	str	xzr, [x9, #0x60]
10095be18:     	mov	w1, #0x176              ; =374
10095be1c:     	ldr	x22, [sp, #0x170]
10095be20:     	b	0x10095c170 <_impl_backend$services$custom_provider_documentation_service$$$function__2_analyze_bundle+0x610c>
10095be24:     	mov	x21, #0x0               ; =0
10095be28:     	mov	x3, #0x0                ; =0
10095be2c:     	stp	xzr, xzr, [sp, #0x1c0]
10095be30:     	str	xzr, [sp, #0x1b8]
10095be34:     	mov	x5, #0x0                ; =0
10095be38:     	ldr	x9, [sp, #0x1e0]
10095be3c:     	ldr	q0, [x9, #0x60]
10095be40:     	stur	q0, [x29, #-0xb0]
10095be44:     	ldr	x8, [x9, #0x70]
10095be48:     	stur	x8, [x29, #-0xa0]
10095be4c:     	stp	xzr, xzr, [x9, #0x68]
10095be50:     	str	xzr, [x9, #0x60]
10095be54:     	mov	w1, #0x17b              ; =379
10095be58:     	b	0x10095c170 <_impl_backend$services$custom_provider_documentation_service$$$function__2_analyze_bundle+0x610c>
10095be5c:     	mov	x21, #0x0               ; =0
10095be60:     	mov	x3, #0x0                ; =0
10095be64:     	stp	xzr, xzr, [sp, #0x1c0]
10095be68:     	str	xzr, [sp, #0x1b8]
10095be6c:     	mov	x5, #0x0                ; =0
10095be70:     	ldr	x9, [sp, #0x1e0]
10095be74:     	ldr	q0, [x9, #0x60]
10095be78:     	stur	q0, [x29, #-0xb0]
10095be7c:     	ldr	x8, [x9, #0x70]
10095be80:     	stur	x8, [x29, #-0xa0]
10095be84:     	stp	xzr, xzr, [x9, #0x68]
10095be88:     	str	xzr, [x9, #0x60]
10095be8c:     	mov	w1, #0x180              ; =384
10095be90:     	b	0x10095c16c <_impl_backend$services$custom_provider_documentation_service$$$function__2_analyze_bundle+0x6108>
10095be94:     	mov	x21, #0x0               ; =0
10095be98:     	mov	x3, #0x0                ; =0
10095be9c:     	stp	xzr, xzr, [sp, #0x1c0]
10095bea0:     	str	xzr, [sp, #0x1b8]
10095bea4:     	mov	x5, #0x0                ; =0
10095bea8:     	ldr	x9, [sp, #0x1e0]
10095beac:     	ldr	q0, [x9, #0x60]
10095beb0:     	stur	q0, [x29, #-0xb0]
10095beb4:     	ldr	x8, [x9, #0x70]
10095beb8:     	stur	x8, [x29, #-0xa0]
10095bebc:     	stp	xzr, xzr, [x9, #0x68]
10095bec0:     	str	xzr, [x9, #0x60]
10095bec4:     	mov	w1, #0x185              ; =389
10095bec8:     	b	0x10095c170 <_impl_backend$services$custom_provider_documentation_service$$$function__2_analyze_bundle+0x610c>
10095becc:     	mov	x21, #0x0               ; =0
10095bed0:     	mov	x3, #0x0                ; =0
10095bed4:     	stp	xzr, xzr, [sp, #0x1c0]
10095bed8:     	str	xzr, [sp, #0x1b8]
10095bedc:     	mov	x5, #0x0                ; =0
10095bee0:     	ldr	x9, [sp, #0x1e0]
10095bee4:     	ldr	q0, [x9, #0x60]
10095bee8:     	stur	q0, [x29, #-0xb0]
10095beec:     	ldr	x8, [x9, #0x70]
10095bef0:     	stur	x8, [x29, #-0xa0]
10095bef4:     	stp	xzr, xzr, [x9, #0x68]
10095bef8:     	str	xzr, [x9, #0x60]
10095befc:     	mov	w1, #0x189              ; =393
10095bf00:     	b	0x10095c16c <_impl_backend$services$custom_provider_documentation_service$$$function__2_analyze_bundle+0x6108>
10095bf04:     	mov	x23, x22
10095bf08:     	b	0x10095c008 <_impl_backend$services$custom_provider_documentation_service$$$function__2_analyze_bundle+0x5fa4>
10095bf0c:     	mov	w8, #0x18f              ; =399
10095bf10:     	ldr	x9, [sp, #0x190]
10095bf14:     	str	w8, [x9, #0x28]
10095bf18:     	ldr	x8, [sp, #0x150]
10095bf1c:     	stp	x22, x8, [x29, #-0x90]
10095bf20:     	adrp	x8, 0x10260b000 <__MergedGlobals.147+0xe18>
10095bf24:     	ldr	x2, [x8, #0x288]
10095bf28:     	sub	x3, x29, #0x90
10095bf2c:     	ldr	x0, [sp, #0x1e0]
10095bf30:     	ldr	x1, [sp, #0x1d0]
10095bf34:     	bl	0x102575604 <_CALL_METHOD_WITH_ARGS2>
10095bf38:     	cbz	x0, 0x10095c090 <_impl_backend$services$custom_provider_documentation_service$$$function__2_analyze_bundle+0x602c>
10095bf3c:     	mov	x23, x0
10095bf40:     	ldr	x8, [x22]
10095bf44:     	subs	x8, x8, #0x1
10095bf48:     	str	x8, [x22]
10095bf4c:     	b.ne	0x10095bf60 <_impl_backend$services$custom_provider_documentation_service$$$function__2_analyze_bundle+0x5efc>
10095bf50:     	ldr	x8, [x22, #0x8]
10095bf54:     	ldr	x8, [x8, #0x30]
10095bf58:     	mov	x0, x22
10095bf5c:     	blr	x8
10095bf60:     	mov	w8, #0x193              ; =403
10095bf64:     	ldr	x9, [sp, #0x190]
10095bf68:     	str	w8, [x9, #0x28]
10095bf6c:     	ldr	x8, [sp, #0x150]
10095bf70:     	stp	x23, x8, [x29, #-0x90]
10095bf74:     	adrp	x8, 0x10260b000 <__MergedGlobals.147+0xe18>
10095bf78:     	ldr	x2, [x8, #0x290]
10095bf7c:     	sub	x3, x29, #0x90
10095bf80:     	ldr	x0, [sp, #0x1e0]
10095bf84:     	ldr	x1, [sp, #0x1d0]
10095bf88:     	bl	0x102575604 <_CALL_METHOD_WITH_ARGS2>
10095bf8c:     	cbz	x0, 0x10095c0c8 <_impl_backend$services$custom_provider_documentation_service$$$function__2_analyze_bundle+0x6064>
10095bf90:     	mov	x22, x0
10095bf94:     	ldr	x8, [x23]
10095bf98:     	subs	x8, x8, #0x1
10095bf9c:     	str	x8, [x23]
10095bfa0:     	b.ne	0x10095bfb4 <_impl_backend$services$custom_provider_documentation_service$$$function__2_analyze_bundle+0x5f50>
10095bfa4:     	ldr	x8, [x23, #0x8]
10095bfa8:     	ldr	x8, [x8, #0x30]
10095bfac:     	mov	x0, x23
10095bfb0:     	blr	x8
10095bfb4:     	mov	w8, #0x197              ; =407
10095bfb8:     	ldr	x9, [sp, #0x190]
10095bfbc:     	str	w8, [x9, #0x28]
10095bfc0:     	ldr	x8, [sp, #0x150]
10095bfc4:     	stp	x22, x8, [x29, #-0x90]
10095bfc8:     	adrp	x8, 0x10260b000 <__MergedGlobals.147+0xe18>
10095bfcc:     	ldr	x2, [x8, #0x298]
10095bfd0:     	sub	x3, x29, #0x90
10095bfd4:     	ldr	x0, [sp, #0x1e0]
10095bfd8:     	ldr	x1, [sp, #0x1d0]
10095bfdc:     	bl	0x102575604 <_CALL_METHOD_WITH_ARGS2>
10095bfe0:     	cbz	x0, 0x10095c100 <_impl_backend$services$custom_provider_documentation_service$$$function__2_analyze_bundle+0x609c>
10095bfe4:     	mov	x23, x0
10095bfe8:     	ldr	x8, [x22]
10095bfec:     	subs	x8, x8, #0x1
10095bff0:     	str	x8, [x22]
10095bff4:     	b.ne	0x10095c008 <_impl_backend$services$custom_provider_documentation_service$$$function__2_analyze_bundle+0x5fa4>
10095bff8:     	ldr	x8, [x22, #0x8]
10095bffc:     	ldr	x8, [x8, #0x30]
10095c000:     	mov	x0, x22
10095c004:     	blr	x8
10095c008:     	mov	w8, #0x19b              ; =411
10095c00c:     	ldr	x9, [sp, #0x190]
10095c010:     	str	w8, [x9, #0x28]
10095c014:     	ldr	x8, [sp, #0x150]
10095c018:     	stp	x23, x8, [x29, #-0x90]
10095c01c:     	adrp	x8, 0x10260b000 <__MergedGlobals.147+0xe18>
10095c020:     	ldr	x2, [x8, #0x1a0]
10095c024:     	sub	x3, x29, #0x90
10095c028:     	ldr	x0, [sp, #0x1e0]
10095c02c:     	ldr	x1, [sp, #0x1d0]
10095c030:     	bl	0x102575604 <_CALL_METHOD_WITH_ARGS2>
10095c034:     	str	x0, [sp, #0x170]
10095c038:     	cbz	x0, 0x10095c138 <_impl_backend$services$custom_provider_documentation_service$$$function__2_analyze_bundle+0x60d4>
10095c03c:     	ldr	x8, [x23]
10095c040:     	subs	x8, x8, #0x1
10095c044:     	str	x8, [x23]
10095c048:     	b.ne	0x10095c05c <_impl_backend$services$custom_provider_documentation_service$$$function__2_analyze_bundle+0x5ff8>
10095c04c:     	ldr	x8, [x23, #0x8]
10095c050:     	ldr	x8, [x8, #0x30]
10095c054:     	mov	x0, x23
10095c058:     	blr	x8
10095c05c:     	bl	0x10095d6cc <_module_var_accessor_backend$services$custom_provider_documentation_service$image_profiles>
10095c060:     	mov	x21, x0
10095c064:     	cbz	x0, 0x10095c198 <_impl_backend$services$custom_provider_documentation_service$$$function__2_analyze_bundle+0x6134>
10095c068:     	ldr	x0, [sp, #0x1e8]
10095c06c:     	bl	0x100954fac <_CHECK_IF_TRUE>
10095c070:     	cmp	w0, #0x1
10095c074:     	b.eq	0x10095c1b0 <_impl_backend$services$custom_provider_documentation_service$$$function__2_analyze_bundle+0x614c>
10095c078:     	cmn	w0, #0x1
10095c07c:     	b.eq	0x10095c5f8 <_impl_backend$services$custom_provider_documentation_service$$$function__2_analyze_bundle+0x6594>
10095c080:     	ldr	x0, [sp, #0x1e0]
10095c084:     	bl	0x10240c230 <_MAKE_DICT_EMPTY>
10095c088:     	mov	x20, x0
10095c08c:     	b	0x10095c1c0 <_impl_backend$services$custom_provider_documentation_service$$$function__2_analyze_bundle+0x615c>
10095c090:     	mov	x21, #0x0               ; =0
10095c094:     	mov	x3, #0x0                ; =0
10095c098:     	stp	xzr, xzr, [sp, #0x1c0]
10095c09c:     	str	xzr, [sp, #0x1b8]
10095c0a0:     	mov	x5, #0x0                ; =0
10095c0a4:     	ldr	x9, [sp, #0x1e0]
10095c0a8:     	ldr	q0, [x9, #0x60]
10095c0ac:     	stur	q0, [x29, #-0xb0]
10095c0b0:     	ldr	x8, [x9, #0x70]
10095c0b4:     	stur	x8, [x29, #-0xa0]
10095c0b8:     	stp	xzr, xzr, [x9, #0x68]
10095c0bc:     	str	xzr, [x9, #0x60]
10095c0c0:     	mov	w1, #0x18f              ; =399
10095c0c4:     	b	0x10095c170 <_impl_backend$services$custom_provider_documentation_service$$$function__2_analyze_bundle+0x610c>
10095c0c8:     	mov	x21, #0x0               ; =0
10095c0cc:     	mov	x3, #0x0                ; =0
10095c0d0:     	stp	xzr, xzr, [sp, #0x1c0]
10095c0d4:     	str	xzr, [sp, #0x1b8]
10095c0d8:     	mov	x5, #0x0                ; =0
10095c0dc:     	ldr	x9, [sp, #0x1e0]
10095c0e0:     	ldr	q0, [x9, #0x60]
10095c0e4:     	stur	q0, [x29, #-0xb0]
10095c0e8:     	ldr	x8, [x9, #0x70]
10095c0ec:     	stur	x8, [x29, #-0xa0]
10095c0f0:     	stp	xzr, xzr, [x9, #0x68]
10095c0f4:     	str	xzr, [x9, #0x60]
10095c0f8:     	mov	w1, #0x193              ; =403
10095c0fc:     	b	0x10095c16c <_impl_backend$services$custom_provider_documentation_service$$$function__2_analyze_bundle+0x6108>
10095c100:     	mov	x21, #0x0               ; =0
10095c104:     	mov	x3, #0x0                ; =0
10095c108:     	stp	xzr, xzr, [sp, #0x1c0]
10095c10c:     	str	xzr, [sp, #0x1b8]
10095c110:     	mov	x5, #0x0                ; =0
10095c114:     	ldr	x9, [sp, #0x1e0]
10095c118:     	ldr	q0, [x9, #0x60]
10095c11c:     	stur	q0, [x29, #-0xb0]
10095c120:     	ldr	x8, [x9, #0x70]
10095c124:     	stur	x8, [x29, #-0xa0]
10095c128:     	stp	xzr, xzr, [x9, #0x68]
10095c12c:     	str	xzr, [x9, #0x60]
10095c130:     	mov	w1, #0x197              ; =407
10095c134:     	b	0x10095c170 <_impl_backend$services$custom_provider_documentation_service$$$function__2_analyze_bundle+0x610c>
10095c138:     	mov	x21, #0x0               ; =0
10095c13c:     	mov	x3, #0x0                ; =0
10095c140:     	stp	xzr, xzr, [sp, #0x1c0]
10095c144:     	str	xzr, [sp, #0x1b8]
10095c148:     	mov	x5, #0x0                ; =0
10095c14c:     	ldr	x9, [sp, #0x1e0]
10095c150:     	ldr	q0, [x9, #0x60]
10095c154:     	stur	q0, [x29, #-0xb0]
10095c158:     	ldr	x8, [x9, #0x70]
10095c15c:     	stur	x8, [x29, #-0xa0]
10095c160:     	stp	xzr, xzr, [x9, #0x68]
10095c164:     	str	xzr, [x9, #0x60]
10095c168:     	mov	w1, #0x19b              ; =411
10095c16c:     	mov	x22, x23
10095c170:     	ldp	x27, x9, [sp, #0x140]
10095c174:     	ldp	x0, x13, [sp, #0x120]
10095c178:     	ldr	x20, [sp, #0x130]
10095c17c:     	ldp	x10, x11, [sp, #0x108]
10095c180:     	ldp	x14, x12, [sp, #0x180]
10095c184:     	ldp	x6, x15, [sp, #0x160]
10095c188:     	mov	x16, x26
10095c18c:     	ldr	x17, [sp, #0x178]
10095c190:     	ldp	x4, x2, [sp, #0x150]
10095c194:     	b	0x100956530 <_impl_backend$services$custom_provider_documentation_service$$$function__2_analyze_bundle+0x4cc>
10095c198:     	adrp	x8, 0x10260b000 <__MergedGlobals.147+0xe18>
10095c19c:     	ldr	x2, [x8, #0x2a0]
10095c1a0:     	sub	x1, x29, #0xb0
10095c1a4:     	ldr	x0, [sp, #0x1e0]
10095c1a8:     	bl	0x10256ea78 <_RAISE_CURRENT_EXCEPTION_NAME_ERROR>
10095c1ac:     	b	0x10095c388 <_impl_backend$services$custom_provider_documentation_service$$$function__2_analyze_bundle+0x6324>
10095c1b0:     	ldr	x20, [sp, #0x1e8]
10095c1b4:     	ldr	x8, [x20]
10095c1b8:     	add	x8, x8, #0x1
10095c1bc:     	str	x8, [x20]
10095c1c0:     	ldr	x2, [x25, #0x160]
10095c1c4:     	ldp	x1, x0, [sp, #0x1d8]
10095c1c8:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
10095c1cc:     	cbz	x0, 0x10095c348 <_impl_backend$services$custom_provider_documentation_service$$$function__2_analyze_bundle+0x62e4>
10095c1d0:     	mov	x24, x0
10095c1d4:     	adrp	x8, 0x10260b000 <__MergedGlobals.147+0xe18>
10095c1d8:     	ldr	x22, [x8, #0x2a8]
10095c1dc:     	ldr	x27, [sp, #0x1e0]
10095c1e0:     	mov	x0, x27
10095c1e4:     	bl	0x10240c230 <_MAKE_DICT_EMPTY>
10095c1e8:     	mov	x23, x0
10095c1ec:     	mov	w8, #0x19c              ; =412
10095c1f0:     	ldr	x9, [sp, #0x190]
10095c1f4:     	str	w8, [x9, #0x28]
10095c1f8:     	stp	x22, x0, [x29, #-0x90]
10095c1fc:     	sub	x2, x29, #0x90
10095c200:     	mov	x0, x27
10095c204:     	mov	x1, x24
10095c208:     	bl	0x10256ac34 <_CALL_FUNCTION_WITH_ARGS2>
10095c20c:     	mov	x22, x0
10095c210:     	ldr	x8, [x24]
10095c214:     	subs	x8, x8, #0x1
10095c218:     	str	x8, [x24]
10095c21c:     	b.eq	0x10095c248 <_impl_backend$services$custom_provider_documentation_service$$$function__2_analyze_bundle+0x61e4>
10095c220:     	ldr	x8, [x23]
10095c224:     	subs	x8, x8, #0x1
10095c228:     	str	x8, [x23]
10095c22c:     	b.ne	0x10095c268 <_impl_backend$services$custom_provider_documentation_service$$$function__2_analyze_bundle+0x6204>
10095c230:     	ldr	x8, [x23, #0x8]
10095c234:     	ldr	x8, [x8, #0x30]
10095c238:     	mov	x0, x23
10095c23c:     	blr	x8
10095c240:     	cbnz	x22, 0x10095c26c <_impl_backend$services$custom_provider_documentation_service$$$function__2_analyze_bundle+0x6208>
10095c244:     	b	0x10095c348 <_impl_backend$services$custom_provider_documentation_service$$$function__2_analyze_bundle+0x62e4>
10095c248:     	ldr	x8, [x24, #0x8]
10095c24c:     	ldr	x8, [x8, #0x30]
10095c250:     	mov	x0, x24
10095c254:     	blr	x8
10095c258:     	ldr	x8, [x23]
10095c25c:     	subs	x8, x8, #0x1
10095c260:     	str	x8, [x23]
10095c264:     	b.eq	0x10095c230 <_impl_backend$services$custom_provider_documentation_service$$$function__2_analyze_bundle+0x61cc>
10095c268:     	cbz	x22, 0x10095c348 <_impl_backend$services$custom_provider_documentation_service$$$function__2_analyze_bundle+0x62e4>
10095c26c:     	ldr	x2, [x25, #0x160]
10095c270:     	ldr	x0, [sp, #0x1e0]
10095c274:     	mov	x1, x22
10095c278:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
10095c27c:     	mov	x23, x0
10095c280:     	ldr	x8, [x22]
10095c284:     	subs	x8, x8, #0x1
10095c288:     	str	x8, [x22]
10095c28c:     	b.ne	0x10095c2a0 <_impl_backend$services$custom_provider_documentation_service$$$function__2_analyze_bundle+0x623c>
10095c290:     	ldr	x8, [x22, #0x8]
10095c294:     	ldr	x8, [x8, #0x30]
10095c298:     	mov	x0, x22
10095c29c:     	blr	x8
10095c2a0:     	cbz	x23, 0x10095c348 <_impl_backend$services$custom_provider_documentation_service$$$function__2_analyze_bundle+0x62e4>
10095c2a4:     	mov	w8, #0x19c              ; =412
10095c2a8:     	ldr	x9, [sp, #0x190]
10095c2ac:     	str	w8, [x9, #0x28]
10095c2b0:     	adrp	x8, 0x10260b000 <__MergedGlobals.147+0xe18>
10095c2b4:     	ldr	x2, [x8, #0x2b0]
10095c2b8:     	ldr	x0, [sp, #0x1e0]
10095c2bc:     	mov	x1, x23
10095c2c0:     	bl	0x1025700ec <_CALL_FUNCTION_WITH_POS_ARGS2>
10095c2c4:     	mov	x22, x0
10095c2c8:     	ldr	x8, [x23]
10095c2cc:     	subs	x8, x8, #0x1
10095c2d0:     	str	x8, [x23]
10095c2d4:     	b.ne	0x10095c2e8 <_impl_backend$services$custom_provider_documentation_service$$$function__2_analyze_bundle+0x6284>
10095c2d8:     	ldr	x8, [x23, #0x8]
10095c2dc:     	ldr	x8, [x8, #0x30]
10095c2e0:     	mov	x0, x23
10095c2e4:     	blr	x8
10095c2e8:     	cbz	x22, 0x10095c348 <_impl_backend$services$custom_provider_documentation_service$$$function__2_analyze_bundle+0x62e4>
10095c2ec:     	mov	w8, #0x19c              ; =412
10095c2f0:     	ldr	x9, [sp, #0x190]
10095c2f4:     	str	w8, [x9, #0x28]
10095c2f8:     	stp	x20, x22, [x29, #-0x90]
10095c2fc:     	sub	x2, x29, #0x90
10095c300:     	ldr	x0, [sp, #0x1e0]
10095c304:     	mov	x1, x21
10095c308:     	bl	0x10256ac34 <_CALL_FUNCTION_WITH_ARGS2>
10095c30c:     	mov	x21, x0
10095c310:     	ldr	x8, [x20]
10095c314:     	subs	x8, x8, #0x1
10095c318:     	str	x8, [x20]
10095c31c:     	b.eq	0x10095c39c <_impl_backend$services$custom_provider_documentation_service$$$function__2_analyze_bundle+0x6338>
10095c320:     	ldr	x8, [x22]
10095c324:     	subs	x8, x8, #0x1
10095c328:     	str	x8, [x22]
10095c32c:     	b.ne	0x10095c3bc <_impl_backend$services$custom_provider_documentation_service$$$function__2_analyze_bundle+0x6358>
10095c330:     	ldr	x8, [x22, #0x8]
10095c334:     	ldr	x8, [x8, #0x30]
10095c338:     	mov	x0, x22
10095c33c:     	blr	x8
10095c340:     	cbnz	x21, 0x10095c3c0 <_impl_backend$services$custom_provider_documentation_service$$$function__2_analyze_bundle+0x635c>
10095c344:     	b	0x10095c5fc <_impl_backend$services$custom_provider_documentation_service$$$function__2_analyze_bundle+0x6598>
10095c348:     	ldr	x9, [sp, #0x1e0]
10095c34c:     	ldr	q0, [x9, #0x60]
10095c350:     	stur	q0, [x29, #-0xb0]
10095c354:     	ldr	x8, [x9, #0x70]
10095c358:     	stur	x8, [x29, #-0xa0]
10095c35c:     	stp	xzr, xzr, [x9, #0x68]
10095c360:     	str	xzr, [x9, #0x60]
10095c364:     	ldr	x8, [x20]
10095c368:     	subs	x8, x8, #0x1
10095c36c:     	str	x8, [x20]
10095c370:     	b.ne	0x10095c384 <_impl_backend$services$custom_provider_documentation_service$$$function__2_analyze_bundle+0x6320>
10095c374:     	ldr	x8, [x20, #0x8]
10095c378:     	ldr	x8, [x8, #0x30]
10095c37c:     	mov	x0, x20
10095c380:     	blr	x8
10095c384:     	mov	x21, #0x0               ; =0
10095c388:     	mov	x3, #0x0                ; =0
10095c38c:     	stp	xzr, xzr, [sp, #0x1c0]
10095c390:     	str	xzr, [sp, #0x1b8]
10095c394:     	mov	x5, #0x0                ; =0
10095c398:     	b	0x10095c628 <_impl_backend$services$custom_provider_documentation_service$$$function__2_analyze_bundle+0x65c4>
10095c39c:     	ldr	x8, [x20, #0x8]
10095c3a0:     	ldr	x8, [x8, #0x30]
10095c3a4:     	mov	x0, x20
10095c3a8:     	blr	x8
10095c3ac:     	ldr	x8, [x22]
10095c3b0:     	subs	x8, x8, #0x1
10095c3b4:     	str	x8, [x22]
10095c3b8:     	b.eq	0x10095c330 <_impl_backend$services$custom_provider_documentation_service$$$function__2_analyze_bundle+0x62cc>
10095c3bc:     	cbz	x21, 0x10095c5fc <_impl_backend$services$custom_provider_documentation_service$$$function__2_analyze_bundle+0x6598>
10095c3c0:     	mov	x0, x21
10095c3c4:     	ldr	x1, [sp, #0x170]
10095c3c8:     	bl	0x1024238a0 <_BINARY_OPERATION_ADD_OBJECT_OBJECT_OBJECT>
10095c3cc:     	mov	x24, x0
10095c3d0:     	ldr	x8, [x21]
10095c3d4:     	subs	x8, x8, #0x1
10095c3d8:     	str	x8, [x21]
10095c3dc:     	b.ne	0x10095c3f0 <_impl_backend$services$custom_provider_documentation_service$$$function__2_analyze_bundle+0x638c>
10095c3e0:     	ldr	x8, [x21, #0x8]
10095c3e4:     	ldr	x8, [x8, #0x30]
10095c3e8:     	mov	x0, x21
10095c3ec:     	blr	x8
10095c3f0:     	cbz	x24, 0x10095c5f8 <_impl_backend$services$custom_provider_documentation_service$$$function__2_analyze_bundle+0x6594>
10095c3f4:     	ldr	x9, [sp, #0x170]
10095c3f8:     	ldr	x8, [x9]
10095c3fc:     	subs	x8, x8, #0x1
10095c400:     	str	x8, [x9]
10095c404:     	b.ne	0x10095c418 <_impl_backend$services$custom_provider_documentation_service$$$function__2_analyze_bundle+0x63b4>
10095c408:     	ldr	x0, [sp, #0x170]
10095c40c:     	ldr	x8, [x0, #0x8]
10095c410:     	ldr	x8, [x8, #0x30]
10095c414:     	blr	x8
10095c418:     	adrp	x8, 0x10260b000 <__MergedGlobals.147+0xe18>
10095c41c:     	ldr	x2, [x8, #0x1a8]
10095c420:     	ldr	x0, [sp, #0x1e0]
10095c424:     	ldr	x1, [sp, #0x1d0]
10095c428:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
10095c42c:     	cbz	x0, 0x10095c7f8 <_impl_backend$services$custom_provider_documentation_service$$$function__2_analyze_bundle+0x6794>
10095c430:     	mov	x20, x0
10095c434:     	adrp	x8, 0x10260b000 <__MergedGlobals.147+0xe18>
10095c438:     	add	x8, x8, #0x2b8
10095c43c:     	ldp	x21, x2, [x8]
10095c440:     	ldr	x0, [sp, #0x1e0]
10095c444:     	ldr	x1, [sp, #0x1d0]
10095c448:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
10095c44c:     	cbz	x0, 0x10095c5c4 <_impl_backend$services$custom_provider_documentation_service$$$function__2_analyze_bundle+0x6560>
10095c450:     	mov	x22, x0
10095c454:     	mov	x0, x21
10095c458:     	mov	x1, x22
10095c45c:     	bl	0x102426d70 <_BINARY_OPERATION_MULT_OBJECT_LONG_OBJECT>
10095c460:     	mov	x21, x0
10095c464:     	ldr	x8, [x22]
10095c468:     	subs	x8, x8, #0x1
10095c46c:     	str	x8, [x22]
10095c470:     	b.ne	0x10095c484 <_impl_backend$services$custom_provider_documentation_service$$$function__2_analyze_bundle+0x6420>
10095c474:     	ldr	x8, [x22, #0x8]
10095c478:     	ldr	x8, [x8, #0x30]
10095c47c:     	mov	x0, x22
10095c480:     	blr	x8
10095c484:     	cbz	x21, 0x10095c5c4 <_impl_backend$services$custom_provider_documentation_service$$$function__2_analyze_bundle+0x6560>
10095c488:     	adrp	x1, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
10095c48c:     	ldr	x1, [x1, #0x388]
10095c490:     	ldr	x0, [sp, #0x1e0]
10095c494:     	mov	x2, x21
10095c498:     	mov	x3, x1
10095c49c:     	bl	0x102414da4 <_Nuitka_Slice_New>
10095c4a0:     	mov	x22, x0
10095c4a4:     	ldr	x8, [x21]
10095c4a8:     	subs	x8, x8, #0x1
10095c4ac:     	str	x8, [x21]
10095c4b0:     	b.ne	0x10095c4c4 <_impl_backend$services$custom_provider_documentation_service$$$function__2_analyze_bundle+0x6460>
10095c4b4:     	ldr	x8, [x21, #0x8]
10095c4b8:     	ldr	x8, [x8, #0x30]
10095c4bc:     	mov	x0, x21
10095c4c0:     	blr	x8
10095c4c4:     	ldr	x0, [sp, #0x1e0]
10095c4c8:     	mov	x1, x24
10095c4cc:     	mov	x2, x22
10095c4d0:     	bl	0x10095d7f0 <_LOOKUP_SUBSCRIPT>
10095c4d4:     	mov	x21, x0
10095c4d8:     	ldr	x8, [x22]
10095c4dc:     	subs	x8, x8, #0x1
10095c4e0:     	str	x8, [x22]
10095c4e4:     	b.ne	0x10095c4f8 <_impl_backend$services$custom_provider_documentation_service$$$function__2_analyze_bundle+0x6494>
10095c4e8:     	ldr	x8, [x22, #0x8]
10095c4ec:     	ldr	x8, [x8, #0x30]
10095c4f0:     	mov	x0, x22
10095c4f4:     	blr	x8
10095c4f8:     	cbz	x21, 0x10095c5c4 <_impl_backend$services$custom_provider_documentation_service$$$function__2_analyze_bundle+0x6560>
10095c4fc:     	adrp	x25, 0x10260b000 <__MergedGlobals.147+0xe18>
10095c500:     	add	x25, x25, #0x1b0
10095c504:     	ldr	x23, [x25]
10095c508:     	ldr	x27, [x25, #0x118]
10095c50c:     	mov	w0, #0x4                ; =4
10095c510:     	bl	0x102592fd0 <dyld_stub_binder+0x102592fd0>
10095c514:     	mov	x22, x0
10095c518:     	mov	x1, x23
10095c51c:     	mov	x2, x27
10095c520:     	bl	0x102592904 <dyld_stub_binder+0x102592904>
10095c524:     	ldr	x1, [x25, #0x10]
10095c528:     	mov	x0, x22
10095c52c:     	ldr	x2, [sp, #0x110]
10095c530:     	bl	0x102592904 <dyld_stub_binder+0x102592904>
10095c534:     	ldr	x1, [x25, #0x18]
10095c538:     	mov	x0, x22
10095c53c:     	ldr	x2, [sp, #0x178]
10095c540:     	bl	0x102592904 <dyld_stub_binder+0x102592904>
10095c544:     	ldr	x1, [x25, #0x20]
10095c548:     	ldr	x2, [x25, #0x120]
10095c54c:     	mov	x0, x22
10095c550:     	bl	0x102592904 <dyld_stub_binder+0x102592904>
10095c554:     	mov	w8, #0x19d              ; =413
10095c558:     	ldr	x9, [sp, #0x190]
10095c55c:     	str	w8, [x9, #0x28]
10095c560:     	ldp	x8, x0, [sp, #0x1d8]
10095c564:     	stp	x8, x21, [x29, #-0x90]
10095c568:     	stur	x22, [x29, #-0x80]
10095c56c:     	sub	x2, x29, #0x90
10095c570:     	mov	x1, x20
10095c574:     	bl	0x10256b2c0 <_CALL_FUNCTION_WITH_ARGS3>
10095c578:     	mov	x23, x0
10095c57c:     	ldr	x8, [x20]
10095c580:     	subs	x8, x8, #0x1
10095c584:     	str	x8, [x20]
10095c588:     	b.eq	0x10095c630 <_impl_backend$services$custom_provider_documentation_service$$$function__2_analyze_bundle+0x65cc>
10095c58c:     	ldr	x8, [x21]
10095c590:     	subs	x8, x8, #0x1
10095c594:     	str	x8, [x21]
10095c598:     	b.ne	0x10095c650 <_impl_backend$services$custom_provider_documentation_service$$$function__2_analyze_bundle+0x65ec>
10095c59c:     	ldr	x8, [x21, #0x8]
10095c5a0:     	ldr	x8, [x8, #0x30]
10095c5a4:     	mov	x0, x21
10095c5a8:     	blr	x8
10095c5ac:     	ldr	x8, [x22]
10095c5b0:     	subs	x8, x8, #0x1
10095c5b4:     	str	x8, [x22]
10095c5b8:     	b.eq	0x10095c660 <_impl_backend$services$custom_provider_documentation_service$$$function__2_analyze_bundle+0x65fc>
10095c5bc:     	cbz	x23, 0x10095c7f8 <_impl_backend$services$custom_provider_documentation_service$$$function__2_analyze_bundle+0x6794>
10095c5c0:     	b	0x10095c674 <_impl_backend$services$custom_provider_documentation_service$$$function__2_analyze_bundle+0x6610>
10095c5c4:     	ldr	x9, [sp, #0x1e0]
10095c5c8:     	ldr	q0, [x9, #0x60]
10095c5cc:     	stur	q0, [x29, #-0xb0]
10095c5d0:     	ldr	x8, [x9, #0x70]
10095c5d4:     	stur	x8, [x29, #-0xa0]
10095c5d8:     	stp	xzr, xzr, [x9, #0x68]
10095c5dc:     	str	xzr, [x9, #0x60]
10095c5e0:     	ldr	x8, [x20]
10095c5e4:     	subs	x8, x8, #0x1
10095c5e8:     	str	x8, [x20]
10095c5ec:     	b.eq	0x10095c7e0 <_impl_backend$services$custom_provider_documentation_service$$$function__2_analyze_bundle+0x677c>
10095c5f0:     	mov	w1, #0x19f              ; =415
10095c5f4:     	b	0x10095c818 <_impl_backend$services$custom_provider_documentation_service$$$function__2_analyze_bundle+0x67b4>
10095c5f8:     	mov	x21, #0x0               ; =0
10095c5fc:     	mov	x3, #0x0                ; =0
10095c600:     	stp	xzr, xzr, [sp, #0x1c0]
10095c604:     	str	xzr, [sp, #0x1b8]
10095c608:     	mov	x5, #0x0                ; =0
10095c60c:     	ldr	x9, [sp, #0x1e0]
10095c610:     	ldr	q0, [x9, #0x60]
10095c614:     	stur	q0, [x29, #-0xb0]
10095c618:     	ldr	x8, [x9, #0x70]
10095c61c:     	stur	x8, [x29, #-0xa0]
10095c620:     	stp	xzr, xzr, [x9, #0x68]
10095c624:     	str	xzr, [x9, #0x60]
10095c628:     	mov	w1, #0x19c              ; =412
10095c62c:     	b	0x10095be1c <_impl_backend$services$custom_provider_documentation_service$$$function__2_analyze_bundle+0x5db8>
10095c630:     	ldr	x8, [x20, #0x8]
10095c634:     	ldr	x8, [x8, #0x30]
10095c638:     	mov	x0, x20
10095c63c:     	blr	x8
10095c640:     	ldr	x8, [x21]
10095c644:     	subs	x8, x8, #0x1
10095c648:     	str	x8, [x21]
10095c64c:     	b.eq	0x10095c59c <_impl_backend$services$custom_provider_documentation_service$$$function__2_analyze_bundle+0x6538>
10095c650:     	ldr	x8, [x22]
10095c654:     	subs	x8, x8, #0x1
10095c658:     	str	x8, [x22]
10095c65c:     	b.ne	0x10095c5bc <_impl_backend$services$custom_provider_documentation_service$$$function__2_analyze_bundle+0x6558>
10095c660:     	ldr	x8, [x22, #0x8]
10095c664:     	ldr	x8, [x8, #0x30]
10095c668:     	mov	x0, x22
10095c66c:     	blr	x8
10095c670:     	cbz	x23, 0x10095c7f8 <_impl_backend$services$custom_provider_documentation_service$$$function__2_analyze_bundle+0x6794>
10095c674:     	mov	x0, x23
10095c678:     	bl	0x1024a6bc4 <_MAKE_UNPACK_ITERATOR>
10095c67c:     	mov	x22, x0
10095c680:     	ldr	x8, [x23]
10095c684:     	subs	x8, x8, #0x1
10095c688:     	str	x8, [x23]
10095c68c:     	b.ne	0x10095c6a0 <_impl_backend$services$custom_provider_documentation_service$$$function__2_analyze_bundle+0x663c>
10095c690:     	ldr	x8, [x23, #0x8]
10095c694:     	ldr	x8, [x8, #0x30]
10095c698:     	mov	x0, x23
10095c69c:     	blr	x8
10095c6a0:     	cbz	x22, 0x10095c7f8 <_impl_backend$services$custom_provider_documentation_service$$$function__2_analyze_bundle+0x6794>
10095c6a4:     	sub	x1, x29, #0xb0
10095c6a8:     	ldr	x0, [sp, #0x1e0]
10095c6ac:     	mov	x2, x22
10095c6b0:     	mov	w3, #0x0                ; =0
10095c6b4:     	bl	0x10095d408 <_UNPACK_NEXT>
10095c6b8:     	str	x0, [sp, #0x1b8]
10095c6bc:     	cbz	x0, 0x10095c72c <_impl_backend$services$custom_provider_documentation_service$$$function__2_analyze_bundle+0x66c8>
10095c6c0:     	sub	x1, x29, #0xb0
10095c6c4:     	ldr	x0, [sp, #0x1e0]
10095c6c8:     	mov	x2, x22
10095c6cc:     	mov	w3, #0x1                ; =1
10095c6d0:     	bl	0x10095d408 <_UNPACK_NEXT>
10095c6d4:     	str	x0, [sp, #0x1c0]
10095c6d8:     	cbz	x0, 0x10095c72c <_impl_backend$services$custom_provider_documentation_service$$$function__2_analyze_bundle+0x66c8>
10095c6dc:     	sub	x1, x29, #0xb0
10095c6e0:     	ldr	x0, [sp, #0x1e0]
10095c6e4:     	mov	x2, x22
10095c6e8:     	bl	0x10095d470 <_UNPACK_ITERATOR_CHECK>
10095c6ec:     	tbz	w0, #0x0, 0x10095c730 <_impl_backend$services$custom_provider_documentation_service$$$function__2_analyze_bundle+0x66cc>
10095c6f0:     	ldr	x8, [x22]
10095c6f4:     	subs	x8, x8, #0x1
10095c6f8:     	str	x8, [x22]
10095c6fc:     	b.eq	0x10095c850 <_impl_backend$services$custom_provider_documentation_service$$$function__2_analyze_bundle+0x67ec>
10095c700:     	ldr	x8, [sp, #0x1b8]
10095c704:     	ldr	x8, [x8]
10095c708:     	cbnz	x8, 0x10095c86c <_impl_backend$services$custom_provider_documentation_service$$$function__2_analyze_bundle+0x6808>
10095c70c:     	ldr	x0, [sp, #0x1b8]
10095c710:     	ldr	x8, [x0, #0x8]
10095c714:     	ldr	x8, [x8, #0x30]
10095c718:     	blr	x8
10095c71c:     	ldr	x8, [sp, #0x1c0]
10095c720:     	ldr	x8, [x8]
10095c724:     	cbnz	x8, 0x10095c888 <_impl_backend$services$custom_provider_documentation_service$$$function__2_analyze_bundle+0x6824>
10095c728:     	b	0x10095c878 <_impl_backend$services$custom_provider_documentation_service$$$function__2_analyze_bundle+0x6814>
10095c72c:     	str	xzr, [sp, #0x1c0]
10095c730:     	ldur	q0, [x29, #-0xb0]
10095c734:     	stur	q0, [x29, #-0x90]
10095c738:     	ldur	x8, [x29, #-0xa0]
10095c73c:     	stur	x8, [x29, #-0x80]
10095c740:     	stp	xzr, xzr, [x29, #-0xa8]
10095c744:     	stur	xzr, [x29, #-0xb0]
10095c748:     	ldr	x8, [x22]
10095c74c:     	subs	x8, x8, #0x1
10095c750:     	str	x8, [x22]
10095c754:     	b.ne	0x10095c768 <_impl_backend$services$custom_provider_documentation_service$$$function__2_analyze_bundle+0x6704>
10095c758:     	ldr	x8, [x22, #0x8]
10095c75c:     	ldr	x8, [x8, #0x30]
10095c760:     	mov	x0, x22
10095c764:     	blr	x8
10095c768:     	ldur	q0, [x29, #-0x90]
10095c76c:     	str	q0, [sp, #0x210]
10095c770:     	ldur	x8, [x29, #-0x80]
10095c774:     	str	x8, [sp, #0x220]
10095c778:     	stp	xzr, xzr, [x29, #-0xa8]
10095c77c:     	stur	xzr, [x29, #-0xb0]
10095c780:     	ldr	x8, [sp, #0x1b8]
10095c784:     	cbz	x8, 0x10095c7ac <_impl_backend$services$custom_provider_documentation_service$$$function__2_analyze_bundle+0x6748>
10095c788:     	ldr	x9, [sp, #0x1b8]
10095c78c:     	ldr	x8, [x9]
10095c790:     	subs	x8, x8, #0x1
10095c794:     	str	x8, [x9]
10095c798:     	b.ne	0x10095c7ac <_impl_backend$services$custom_provider_documentation_service$$$function__2_analyze_bundle+0x6748>
10095c79c:     	ldr	x0, [sp, #0x1b8]
10095c7a0:     	ldr	x8, [x0, #0x8]
10095c7a4:     	ldr	x8, [x8, #0x30]
10095c7a8:     	blr	x8
10095c7ac:     	ldr	x8, [sp, #0x1c0]
10095c7b0:     	cbz	x8, 0x10095c7d8 <_impl_backend$services$custom_provider_documentation_service$$$function__2_analyze_bundle+0x6774>
10095c7b4:     	ldr	x9, [sp, #0x1c0]
10095c7b8:     	ldr	x8, [x9]
10095c7bc:     	subs	x8, x8, #0x1
10095c7c0:     	str	x8, [x9]
10095c7c4:     	b.ne	0x10095c7d8 <_impl_backend$services$custom_provider_documentation_service$$$function__2_analyze_bundle+0x6774>
10095c7c8:     	ldr	x0, [sp, #0x1c0]
10095c7cc:     	ldr	x8, [x0, #0x8]
10095c7d0:     	ldr	x8, [x8, #0x30]
10095c7d4:     	blr	x8
10095c7d8:     	mov	w1, #0x19d              ; =413
10095c7dc:     	b	0x10095c828 <_impl_backend$services$custom_provider_documentation_service$$$function__2_analyze_bundle+0x67c4>
10095c7e0:     	ldr	x8, [x20, #0x8]
10095c7e4:     	ldr	x8, [x8, #0x30]
10095c7e8:     	mov	x0, x20
10095c7ec:     	blr	x8
10095c7f0:     	mov	w1, #0x19f              ; =415
10095c7f4:     	b	0x10095c818 <_impl_backend$services$custom_provider_documentation_service$$$function__2_analyze_bundle+0x67b4>
10095c7f8:     	ldr	x9, [sp, #0x1e0]
10095c7fc:     	ldr	q0, [x9, #0x60]
10095c800:     	stur	q0, [x29, #-0xb0]
10095c804:     	ldr	x8, [x9, #0x70]
10095c808:     	stur	x8, [x29, #-0xa0]
10095c80c:     	stp	xzr, xzr, [x9, #0x68]
10095c810:     	str	xzr, [x9, #0x60]
10095c814:     	mov	w1, #0x19d              ; =413
10095c818:     	ldur	q0, [x29, #-0xb0]
10095c81c:     	str	q0, [sp, #0x210]
10095c820:     	ldur	x8, [x29, #-0xa0]
10095c824:     	str	x8, [sp, #0x220]
10095c828:     	mov	x21, #0x0               ; =0
10095c82c:     	mov	x3, #0x0                ; =0
10095c830:     	stp	xzr, xzr, [sp, #0x1c0]
10095c834:     	str	xzr, [sp, #0x1b8]
10095c838:     	mov	x5, #0x0                ; =0
10095c83c:     	ldr	q0, [sp, #0x210]
10095c840:     	stur	q0, [x29, #-0xb0]
10095c844:     	ldr	x8, [sp, #0x220]
10095c848:     	stur	x8, [x29, #-0xa0]
10095c84c:     	b	0x10095ccd8 <_impl_backend$services$custom_provider_documentation_service$$$function__2_analyze_bundle+0x6c74>
10095c850:     	ldr	x8, [x22, #0x8]
10095c854:     	ldr	x8, [x8, #0x30]
10095c858:     	mov	x0, x22
10095c85c:     	blr	x8
10095c860:     	ldr	x8, [sp, #0x1b8]
10095c864:     	ldr	x8, [x8]
10095c868:     	cbz	x8, 0x10095c70c <_impl_backend$services$custom_provider_documentation_service$$$function__2_analyze_bundle+0x66a8>
10095c86c:     	ldr	x8, [sp, #0x1c0]
10095c870:     	ldr	x8, [x8]
10095c874:     	cbnz	x8, 0x10095c888 <_impl_backend$services$custom_provider_documentation_service$$$function__2_analyze_bundle+0x6824>
10095c878:     	ldr	x0, [sp, #0x1c0]
10095c87c:     	ldr	x8, [x0, #0x8]
10095c880:     	ldr	x8, [x8, #0x30]
10095c884:     	blr	x8
10095c888:     	mov	w8, #0x1a7              ; =423
10095c88c:     	ldr	x9, [sp, #0x190]
10095c890:     	str	w8, [x9, #0x28]
10095c894:     	ldr	x8, [sp, #0x1b8]
10095c898:     	stp	x8, x24, [x29, #-0x90]
10095c89c:     	adrp	x8, 0x10260b000 <__MergedGlobals.147+0xe18>
10095c8a0:     	ldr	x2, [x8, #0x2d8]
10095c8a4:     	sub	x3, x29, #0x90
10095c8a8:     	ldr	x0, [sp, #0x1e0]
10095c8ac:     	ldr	x1, [sp, #0x1d0]
10095c8b0:     	bl	0x102575604 <_CALL_METHOD_WITH_ARGS2>
10095c8b4:     	str	x0, [sp, #0x100]
10095c8b8:     	cbz	x0, 0x10095cba0 <_impl_backend$services$custom_provider_documentation_service$$$function__2_analyze_bundle+0x6b3c>
10095c8bc:     	ldr	x9, [sp, #0x1b8]
10095c8c0:     	ldr	x8, [x9]
10095c8c4:     	subs	x8, x8, #0x1
10095c8c8:     	str	x8, [x9]
10095c8cc:     	b.ne	0x10095c8e0 <_impl_backend$services$custom_provider_documentation_service$$$function__2_analyze_bundle+0x687c>
10095c8d0:     	ldr	x0, [sp, #0x1b8]
10095c8d4:     	ldr	x8, [x0, #0x8]
10095c8d8:     	ldr	x8, [x8, #0x30]
10095c8dc:     	blr	x8
10095c8e0:     	adrp	x8, 0x10260b000 <__MergedGlobals.147+0xe18>
10095c8e4:     	ldr	x2, [x8, #0x2e0]
10095c8e8:     	ldr	x0, [sp, #0x1e0]
10095c8ec:     	ldr	x1, [sp, #0x1d0]
10095c8f0:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
10095c8f4:     	mov	x21, x0
10095c8f8:     	cbz	x0, 0x10095cc54 <_impl_backend$services$custom_provider_documentation_service$$$function__2_analyze_bundle+0x6bf0>
10095c8fc:     	adrp	x8, 0x10260b000 <__MergedGlobals.147+0xe18>
10095c900:     	add	x8, x8, #0x2b8
10095c904:     	ldp	x22, x2, [x8]
10095c908:     	ldr	x0, [sp, #0x1e0]
10095c90c:     	ldr	x1, [sp, #0x1d0]
10095c910:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
10095c914:     	cbz	x0, 0x10095cbd4 <_impl_backend$services$custom_provider_documentation_service$$$function__2_analyze_bundle+0x6b70>
10095c918:     	mov	x23, x0
10095c91c:     	mov	x0, x22
10095c920:     	mov	x1, x23
10095c924:     	bl	0x102426d70 <_BINARY_OPERATION_MULT_OBJECT_LONG_OBJECT>
10095c928:     	mov	x22, x0
10095c92c:     	ldr	x8, [x23]
10095c930:     	subs	x8, x8, #0x1
10095c934:     	str	x8, [x23]
10095c938:     	b.ne	0x10095c94c <_impl_backend$services$custom_provider_documentation_service$$$function__2_analyze_bundle+0x68e8>
10095c93c:     	ldr	x8, [x23, #0x8]
10095c940:     	ldr	x8, [x8, #0x30]
10095c944:     	mov	x0, x23
10095c948:     	blr	x8
10095c94c:     	cbz	x22, 0x10095cbd4 <_impl_backend$services$custom_provider_documentation_service$$$function__2_analyze_bundle+0x6b70>
10095c950:     	adrp	x1, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
10095c954:     	ldr	x1, [x1, #0x388]
10095c958:     	ldr	x0, [sp, #0x1e0]
10095c95c:     	mov	x2, x22
10095c960:     	mov	x3, x1
10095c964:     	bl	0x102414da4 <_Nuitka_Slice_New>
10095c968:     	mov	x23, x0
10095c96c:     	ldr	x8, [x22]
10095c970:     	subs	x8, x8, #0x1
10095c974:     	str	x8, [x22]
10095c978:     	b.ne	0x10095c98c <_impl_backend$services$custom_provider_documentation_service$$$function__2_analyze_bundle+0x6928>
10095c97c:     	ldr	x8, [x22, #0x8]
10095c980:     	ldr	x8, [x8, #0x30]
10095c984:     	mov	x0, x22
10095c988:     	blr	x8
10095c98c:     	ldr	x0, [sp, #0x1e0]
10095c990:     	mov	x1, x24
10095c994:     	mov	x2, x23
10095c998:     	bl	0x10095d7f0 <_LOOKUP_SUBSCRIPT>
10095c99c:     	mov	x22, x0
10095c9a0:     	ldr	x8, [x23]
10095c9a4:     	subs	x8, x8, #0x1
10095c9a8:     	str	x8, [x23]
10095c9ac:     	b.ne	0x10095c9c0 <_impl_backend$services$custom_provider_documentation_service$$$function__2_analyze_bundle+0x695c>
10095c9b0:     	ldr	x8, [x23, #0x8]
10095c9b4:     	ldr	x8, [x8, #0x30]
10095c9b8:     	mov	x0, x23
10095c9bc:     	blr	x8
10095c9c0:     	cbz	x22, 0x10095cbd4 <_impl_backend$services$custom_provider_documentation_service$$$function__2_analyze_bundle+0x6b70>
10095c9c4:     	mov	w8, #0x1a8              ; =424
10095c9c8:     	ldr	x9, [sp, #0x190]
10095c9cc:     	str	w8, [x9, #0x28]
10095c9d0:     	ldp	x8, x0, [sp, #0x1d8]
10095c9d4:     	stp	x8, x22, [x29, #-0x90]
10095c9d8:     	ldr	x9, [sp, #0x160]
10095c9dc:     	ldr	x8, [sp, #0x150]
10095c9e0:     	stp	x9, x8, [x29, #-0x80]
10095c9e4:     	sub	x2, x29, #0x90
10095c9e8:     	mov	x1, x21
10095c9ec:     	bl	0x10256cfac <_CALL_FUNCTION_WITH_ARGS4>
10095c9f0:     	str	x0, [sp, #0x1c8]
10095c9f4:     	ldr	x8, [x21]
10095c9f8:     	subs	x8, x8, #0x1
10095c9fc:     	str	x8, [x21]
10095ca00:     	b.eq	0x10095cc28 <_impl_backend$services$custom_provider_documentation_service$$$function__2_analyze_bundle+0x6bc4>
10095ca04:     	ldr	x8, [x22]
10095ca08:     	subs	x8, x8, #0x1
10095ca0c:     	str	x8, [x22]
10095ca10:     	b.ne	0x10095cc48 <_impl_backend$services$custom_provider_documentation_service$$$function__2_analyze_bundle+0x6be4>
10095ca14:     	ldr	x8, [x22, #0x8]
10095ca18:     	ldr	x8, [x8, #0x30]
10095ca1c:     	mov	x0, x22
10095ca20:     	blr	x8
10095ca24:     	ldr	x8, [sp, #0x1c8]
10095ca28:     	cbz	x8, 0x10095cc50 <_impl_backend$services$custom_provider_documentation_service$$$function__2_analyze_bundle+0x6bec>
10095ca2c:     	adrp	x27, 0x10260b000 <__MergedGlobals.147+0xe18>
10095ca30:     	add	x27, x27, #0x1c0
10095ca34:     	ldr	x21, [x27, #0x18]
10095ca38:     	mov	w0, #0x4                ; =4
10095ca3c:     	bl	0x102592fd0 <dyld_stub_binder+0x102592fd0>
10095ca40:     	mov	x23, x0
10095ca44:     	adrp	x2, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
10095ca48:     	ldr	x2, [x2, #0x3a0]
10095ca4c:     	mov	x1, x21
10095ca50:     	bl	0x102592904 <dyld_stub_binder+0x102592904>
10095ca54:     	ldr	x1, [x27, #0x20]
10095ca58:     	adrp	x2, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
10095ca5c:     	ldr	x2, [x2, #0x380]
10095ca60:     	mov	x0, x23
10095ca64:     	bl	0x102592904 <dyld_stub_binder+0x102592904>
10095ca68:     	ldr	x1, [x27, #0x28]
10095ca6c:     	mov	x0, x23
10095ca70:     	ldr	x2, [sp, #0x100]
10095ca74:     	bl	0x102592904 <dyld_stub_binder+0x102592904>
10095ca78:     	ldr	x8, [x27, #0x30]
10095ca7c:     	str	x8, [sp, #0x1b8]
10095ca80:     	ldr	x1, [x27, #0x128]
10095ca84:     	ldr	x20, [sp, #0x1e0]
10095ca88:     	mov	x0, x20
10095ca8c:     	bl	0x10240e0dc <_DICT_COPY>
10095ca90:     	mov	x21, x0
10095ca94:     	mov	x0, x20
10095ca98:     	mov	w1, #0x7                ; =7
10095ca9c:     	bl	0x102416350 <_MAKE_TUPLE_EMPTY>
10095caa0:     	mov	x22, x0
10095caa4:     	str	x21, [x0, #0x18]
10095caa8:     	ldr	x25, [x27]
10095caac:     	mov	w0, #0x1                ; =1
10095cab0:     	bl	0x102592fd0 <dyld_stub_binder+0x102592fd0>
10095cab4:     	mov	x21, x0
10095cab8:     	mov	x1, x25
10095cabc:     	ldr	x2, [sp, #0x110]
10095cac0:     	bl	0x102592904 <dyld_stub_binder+0x102592904>
10095cac4:     	str	x21, [x22, #0x20]
10095cac8:     	ldr	x21, [x27, #0x40]
10095cacc:     	mov	w0, #0x1                ; =1
10095cad0:     	bl	0x102592fd0 <dyld_stub_binder+0x102592fd0>
10095cad4:     	mov	x25, x0
10095cad8:     	mov	x1, x21
10095cadc:     	ldr	x2, [sp, #0x178]
10095cae0:     	bl	0x102592904 <dyld_stub_binder+0x102592904>
10095cae4:     	str	x25, [x22, #0x28]
10095cae8:     	ldr	x1, [x27, #0x130]
10095caec:     	mov	x0, x20
10095caf0:     	bl	0x10240e0dc <_DICT_COPY>
10095caf4:     	str	x0, [x22, #0x30]
10095caf8:     	ldr	x9, [sp, #0x160]
10095cafc:     	ldr	x8, [x9]
10095cb00:     	add	x8, x8, #0x1
10095cb04:     	str	x8, [x9]
10095cb08:     	str	x9, [x22, #0x38]
10095cb0c:     	ldr	x9, [sp, #0x1c0]
10095cb10:     	ldr	x8, [x9]
10095cb14:     	add	x8, x8, #0x1
10095cb18:     	str	x8, [x9]
10095cb1c:     	str	x9, [x22, #0x40]
10095cb20:     	ldr	x21, [x27, #0x138]
10095cb24:     	mov	w0, #0x1                ; =1
10095cb28:     	bl	0x102592fd0 <dyld_stub_binder+0x102592fd0>
10095cb2c:     	mov	x25, x0
10095cb30:     	mov	x1, x21
10095cb34:     	ldr	x2, [sp, #0x1c8]
10095cb38:     	bl	0x102592904 <dyld_stub_binder+0x102592904>
10095cb3c:     	str	x25, [x22, #0x48]
10095cb40:     	stur	x22, [x29, #-0x90]
10095cb44:     	sub	x1, x29, #0x90
10095cb48:     	mov	x0, x20
10095cb4c:     	bl	0x1024893c0 <_impl___main__$$$helper_function__unpack_dict>
10095cb50:     	cbz	x0, 0x10095cc84 <_impl_backend$services$custom_provider_documentation_service$$$function__2_analyze_bundle+0x6c20>
10095cb54:     	mov	x22, x0
10095cb58:     	mov	x0, x23
10095cb5c:     	ldr	x1, [sp, #0x1b8]
10095cb60:     	mov	x2, x22
10095cb64:     	bl	0x102592904 <dyld_stub_binder+0x102592904>
10095cb68:     	ldr	x8, [x22]
10095cb6c:     	subs	x8, x8, #0x1
10095cb70:     	str	x8, [x22]
10095cb74:     	b.ne	0x10095cb88 <_impl_backend$services$custom_provider_documentation_service$$$function__2_analyze_bundle+0x6b24>
10095cb78:     	ldr	x8, [x22, #0x8]
10095cb7c:     	ldr	x8, [x8, #0x30]
10095cb80:     	mov	x0, x22
10095cb84:     	blr	x8
10095cb88:     	mov	x21, #0x0               ; =0
10095cb8c:     	str	xzr, [sp, #0x170]
10095cb90:     	mov	x25, #0x0               ; =0
10095cb94:     	ldr	x8, [sp, #0x100]
10095cb98:     	str	x8, [sp, #0x1b8]
10095cb9c:     	b	0x100958280 <_impl_backend$services$custom_provider_documentation_service$$$function__2_analyze_bundle+0x221c>
10095cba0:     	mov	x21, #0x0               ; =0
10095cba4:     	mov	x3, #0x0                ; =0
10095cba8:     	str	xzr, [sp, #0x1c8]
10095cbac:     	mov	x5, #0x0                ; =0
10095cbb0:     	ldr	x9, [sp, #0x1e0]
10095cbb4:     	ldr	q0, [x9, #0x60]
10095cbb8:     	stur	q0, [x29, #-0xb0]
10095cbbc:     	ldr	x8, [x9, #0x70]
10095cbc0:     	stur	x8, [x29, #-0xa0]
10095cbc4:     	stp	xzr, xzr, [x9, #0x68]
10095cbc8:     	str	xzr, [x9, #0x60]
10095cbcc:     	mov	w1, #0x1a7              ; =423
10095cbd0:     	b	0x10095ccd8 <_impl_backend$services$custom_provider_documentation_service$$$function__2_analyze_bundle+0x6c74>
10095cbd4:     	ldr	x9, [sp, #0x1e0]
10095cbd8:     	ldr	q0, [x9, #0x60]
10095cbdc:     	stur	q0, [x29, #-0xb0]
10095cbe0:     	ldr	x8, [x9, #0x70]
10095cbe4:     	stur	x8, [x29, #-0xa0]
10095cbe8:     	stp	xzr, xzr, [x9, #0x68]
10095cbec:     	str	xzr, [x9, #0x60]
10095cbf0:     	ldr	x8, [x21]
10095cbf4:     	subs	x8, x8, #0x1
10095cbf8:     	str	x8, [x21]
10095cbfc:     	b.ne	0x10095cc10 <_impl_backend$services$custom_provider_documentation_service$$$function__2_analyze_bundle+0x6bac>
10095cc00:     	ldr	x8, [x21, #0x8]
10095cc04:     	ldr	x8, [x8, #0x30]
10095cc08:     	mov	x0, x21
10095cc0c:     	blr	x8
10095cc10:     	mov	x21, #0x0               ; =0
10095cc14:     	mov	x3, #0x0                ; =0
10095cc18:     	str	xzr, [sp, #0x1c8]
10095cc1c:     	mov	x5, #0x0                ; =0
10095cc20:     	mov	w1, #0x1aa              ; =426
10095cc24:     	b	0x10095ccd0 <_impl_backend$services$custom_provider_documentation_service$$$function__2_analyze_bundle+0x6c6c>
10095cc28:     	ldr	x8, [x21, #0x8]
10095cc2c:     	ldr	x8, [x8, #0x30]
10095cc30:     	mov	x0, x21
10095cc34:     	blr	x8
10095cc38:     	ldr	x8, [x22]
10095cc3c:     	subs	x8, x8, #0x1
10095cc40:     	str	x8, [x22]
10095cc44:     	b.eq	0x10095ca14 <_impl_backend$services$custom_provider_documentation_service$$$function__2_analyze_bundle+0x69b0>
10095cc48:     	ldr	x8, [sp, #0x1c8]
10095cc4c:     	cbnz	x8, 0x10095ca2c <_impl_backend$services$custom_provider_documentation_service$$$function__2_analyze_bundle+0x69c8>
10095cc50:     	mov	x21, #0x0               ; =0
10095cc54:     	mov	x3, #0x0                ; =0
10095cc58:     	str	xzr, [sp, #0x1c8]
10095cc5c:     	mov	x5, #0x0                ; =0
10095cc60:     	ldr	x9, [sp, #0x1e0]
10095cc64:     	ldr	q0, [x9, #0x60]
10095cc68:     	stur	q0, [x29, #-0xb0]
10095cc6c:     	ldr	x8, [x9, #0x70]
10095cc70:     	stur	x8, [x29, #-0xa0]
10095cc74:     	stp	xzr, xzr, [x9, #0x68]
10095cc78:     	str	xzr, [x9, #0x60]
10095cc7c:     	mov	w1, #0x1a8              ; =424
10095cc80:     	b	0x10095ccd0 <_impl_backend$services$custom_provider_documentation_service$$$function__2_analyze_bundle+0x6c6c>
10095cc84:     	ldr	x9, [sp, #0x1e0]
10095cc88:     	ldr	q0, [x9, #0x60]
10095cc8c:     	stur	q0, [x29, #-0xb0]
10095cc90:     	ldr	x8, [x9, #0x70]
10095cc94:     	stur	x8, [x29, #-0xa0]
10095cc98:     	stp	xzr, xzr, [x9, #0x68]
10095cc9c:     	str	xzr, [x9, #0x60]
10095cca0:     	ldr	x8, [x23]
10095cca4:     	subs	x8, x8, #0x1
10095cca8:     	str	x8, [x23]
10095ccac:     	b.ne	0x10095ccc0 <_impl_backend$services$custom_provider_documentation_service$$$function__2_analyze_bundle+0x6c5c>
10095ccb0:     	ldr	x8, [x23, #0x8]
10095ccb4:     	ldr	x8, [x8, #0x30]
10095ccb8:     	mov	x0, x23
10095ccbc:     	blr	x8
10095ccc0:     	mov	x21, #0x0               ; =0
10095ccc4:     	mov	x3, #0x0                ; =0
10095ccc8:     	mov	x5, #0x0                ; =0
10095cccc:     	mov	w1, #0x1b2              ; =434
10095ccd0:     	ldr	x8, [sp, #0x100]
10095ccd4:     	str	x8, [sp, #0x1b8]
10095ccd8:     	ldp	x27, x9, [sp, #0x140]
10095ccdc:     	ldp	x0, x13, [sp, #0x120]
10095cce0:     	ldr	x20, [sp, #0x130]
10095cce4:     	ldp	x10, x11, [sp, #0x108]
10095cce8:     	ldp	x14, x12, [sp, #0x180]
10095ccec:     	ldp	x6, x15, [sp, #0x160]
10095ccf0:     	mov	x16, x26
10095ccf4:     	ldr	x17, [sp, #0x178]
10095ccf8:     	ldp	x4, x2, [sp, #0x150]
10095ccfc:     	mov	x22, x24
10095cd00:     	b	0x100956530 <_impl_backend$services$custom_provider_documentation_service$$$function__2_analyze_bundle+0x4cc>

