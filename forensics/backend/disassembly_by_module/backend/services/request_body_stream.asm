; ARM64/Nuitka disassembly recovered from shipped aicanvas-backend
; module: backend.services.request_body_stream
; NOT original source code.

0000000100dc7b84 <_impl_backend$services$request_body_stream$$$function__1__stream_error>:
100dc7b84:     	sub	sp, sp, #0x70
100dc7b88:     	stp	x26, x25, [sp, #0x20]
100dc7b8c:     	stp	x24, x23, [sp, #0x30]
100dc7b90:     	stp	x22, x21, [sp, #0x40]
100dc7b94:     	stp	x20, x19, [sp, #0x50]
100dc7b98:     	stp	x29, x30, [sp, #0x60]
100dc7b9c:     	add	x29, sp, #0x60
100dc7ba0:     	mov	x21, x0
100dc7ba4:     	ldp	x20, x19, [x2]
100dc7ba8:     	adrp	x25, 0x102620000 <_mod_consts+0x1008>
100dc7bac:     	ldr	x22, [x25, #0xdb0]
100dc7bb0:     	cbz	x22, 0x100dc7bf0 <_impl_backend$services$request_body_stream$$$function__1__stream_error+0x6c>
100dc7bb4:     	ldr	x8, [x22]
100dc7bb8:     	cmp	x8, #0x2
100dc7bbc:     	b.lt	0x100dc7bcc <_impl_backend$services$request_body_stream$$$function__1__stream_error+0x48>
100dc7bc0:     	sub	x8, x8, #0x1
100dc7bc4:     	str	x8, [x22]
100dc7bc8:     	b	0x100dc7bf0 <_impl_backend$services$request_body_stream$$$function__1__stream_error+0x6c>
100dc7bcc:     	ldr	x9, [x22, #0x10]
100dc7bd0:     	cbz	x9, 0x100dc7c18 <_impl_backend$services$request_body_stream$$$function__1__stream_error+0x94>
100dc7bd4:     	subs	x8, x8, #0x1
100dc7bd8:     	str	x8, [x22]
100dc7bdc:     	b.ne	0x100dc7bf0 <_impl_backend$services$request_body_stream$$$function__1__stream_error+0x6c>
100dc7be0:     	ldr	x8, [x22, #0x8]
100dc7be4:     	ldr	x8, [x8, #0x30]
100dc7be8:     	mov	x0, x22
100dc7bec:     	blr	x8
100dc7bf0:     	adrp	x23, 0x102620000 <_mod_consts+0x1008>
100dc7bf4:     	add	x23, x23, #0xda0
100dc7bf8:     	ldr	x1, [x23]
100dc7bfc:     	adrp	x8, 0x1025d1000 <_global_constants+0x88>
100dc7c00:     	ldr	x2, [x8, #0xd70]
100dc7c04:     	mov	x0, x21
100dc7c08:     	mov	w3, #0x10               ; =16
100dc7c0c:     	bl	0x102407d40 <_MAKE_FUNCTION_FRAME>
100dc7c10:     	mov	x22, x0
100dc7c14:     	str	x0, [x23, #0x10]
100dc7c18:     	ldr	x9, [x21, #0x38]
100dc7c1c:     	add	x10, x22, #0x58
100dc7c20:     	ldr	x8, [x9, #0x8]
100dc7c24:     	str	x8, [x22, #0x88]
100dc7c28:     	str	x10, [x9, #0x8]
100dc7c2c:     	cbz	x8, 0x100dc7c78 <_impl_backend$services$request_body_stream$$$function__1__stream_error+0xf4>
100dc7c30:     	ldrb	w9, [x8, #0x45]
100dc7c34:     	cmp	w9, #0x1
100dc7c38:     	b.eq	0x100dc7c58 <_impl_backend$services$request_body_stream$$$function__1__stream_error+0xd4>
100dc7c3c:     	ldr	x9, [x8, #0x38]
100dc7c40:     	ldr	x10, [x8, #0x20]
100dc7c44:     	ldrsw	x11, [x10, #0xa8]
100dc7c48:     	add	x10, x10, x11, lsl #1
100dc7c4c:     	add	x10, x10, #0xb8
100dc7c50:     	cmp	x9, x10
100dc7c54:     	b.lo	0x100dc7c78 <_impl_backend$services$request_body_stream$$$function__1__stream_error+0xf4>
100dc7c58:     	ldr	x9, [x22, #0x80]
100dc7c5c:     	cbz	x9, 0x100dc7c78 <_impl_backend$services$request_body_stream$$$function__1__stream_error+0xf4>
100dc7c60:     	ldr	x8, [x8, #0x28]
100dc7c64:     	str	x8, [x9, #0x10]
100dc7c68:     	cbz	x8, 0x100dc7c78 <_impl_backend$services$request_body_stream$$$function__1__stream_error+0xf4>
100dc7c6c:     	ldr	x9, [x8]
100dc7c70:     	add	x9, x9, #0x1
100dc7c74:     	str	x9, [x8]
100dc7c78:     	str	wzr, [x22, #0x40]
100dc7c7c:     	ldr	x8, [x22]
100dc7c80:     	add	x8, x8, #0x1
100dc7c84:     	str	x8, [x22]
100dc7c88:     	adrp	x0, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100dc7c8c:     	ldr	x0, [x0, #0x3a0]
100dc7c90:     	cmp	x20, x0
100dc7c94:     	b.eq	0x100dc7d50 <_impl_backend$services$request_body_stream$$$function__1__stream_error+0x1cc>
100dc7c98:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100dc7c9c:     	ldr	x8, [x8, #0x380]
100dc7ca0:     	cmp	x20, x8
100dc7ca4:     	b.eq	0x100dc7d48 <_impl_backend$services$request_body_stream$$$function__1__stream_error+0x1c4>
100dc7ca8:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100dc7cac:     	ldr	x8, [x8, #0x388]
100dc7cb0:     	cmp	x20, x8
100dc7cb4:     	b.eq	0x100dc7d48 <_impl_backend$services$request_body_stream$$$function__1__stream_error+0x1c4>
100dc7cb8:     	ldr	x8, [x20, #0x8]
100dc7cbc:     	ldr	x9, [x8, #0x60]
100dc7cc0:     	cbz	x9, 0x100dc7ce8 <_impl_backend$services$request_body_stream$$$function__1__stream_error+0x164>
100dc7cc4:     	ldr	x9, [x9, #0x48]
100dc7cc8:     	cbz	x9, 0x100dc7ce8 <_impl_backend$services$request_body_stream$$$function__1__stream_error+0x164>
100dc7ccc:     	mov	x0, x20
100dc7cd0:     	blr	x9
100dc7cd4:     	sxtw	x8, w0
100dc7cd8:     	mov	x0, x20
100dc7cdc:     	cmp	x8, #0x0
100dc7ce0:     	b.gt	0x100dc7d50 <_impl_backend$services$request_body_stream$$$function__1__stream_error+0x1cc>
100dc7ce4:     	b	0x100dc7d44 <_impl_backend$services$request_body_stream$$$function__1__stream_error+0x1c0>
100dc7ce8:     	ldr	x9, [x8, #0x70]
100dc7cec:     	cbz	x9, 0x100dc7d14 <_impl_backend$services$request_body_stream$$$function__1__stream_error+0x190>
100dc7cf0:     	ldr	x9, [x9]
100dc7cf4:     	cbz	x9, 0x100dc7d14 <_impl_backend$services$request_body_stream$$$function__1__stream_error+0x190>
100dc7cf8:     	mov	x0, x20
100dc7cfc:     	blr	x9
100dc7d00:     	mov	x8, x0
100dc7d04:     	mov	x0, x20
100dc7d08:     	cmp	x8, #0x0
100dc7d0c:     	b.gt	0x100dc7d50 <_impl_backend$services$request_body_stream$$$function__1__stream_error+0x1cc>
100dc7d10:     	b	0x100dc7d44 <_impl_backend$services$request_body_stream$$$function__1__stream_error+0x1c0>
100dc7d14:     	ldr	x8, [x8, #0x68]
100dc7d18:     	mov	x0, x20
100dc7d1c:     	cbz	x8, 0x100dc7d50 <_impl_backend$services$request_body_stream$$$function__1__stream_error+0x1cc>
100dc7d20:     	ldr	x8, [x8]
100dc7d24:     	mov	x0, x20
100dc7d28:     	cbz	x8, 0x100dc7d50 <_impl_backend$services$request_body_stream$$$function__1__stream_error+0x1cc>
100dc7d2c:     	mov	x0, x20
100dc7d30:     	blr	x8
100dc7d34:     	mov	x8, x0
100dc7d38:     	mov	x0, x20
100dc7d3c:     	cmp	x8, #0x0
100dc7d40:     	b.gt	0x100dc7d50 <_impl_backend$services$request_body_stream$$$function__1__stream_error+0x1cc>
100dc7d44:     	cbnz	x8, 0x100dc7f84 <_impl_backend$services$request_body_stream$$$function__1__stream_error+0x400>
100dc7d48:     	adrp	x8, 0x102620000 <_mod_consts+0x1008>
100dc7d4c:     	ldr	x0, [x8, #0xdd0]
100dc7d50:     	bl	0x10256f3f4 <_BUILTIN_UNICODE1>
100dc7d54:     	cbz	x0, 0x100dc7f84 <_impl_backend$services$request_body_stream$$$function__1__stream_error+0x400>
100dc7d58:     	mov	x23, x0
100dc7d5c:     	adrp	x8, 0x102620000 <_mod_consts+0x1008>
100dc7d60:     	ldr	x2, [x8, #0xdd8]
100dc7d64:     	mov	x0, x21
100dc7d68:     	mov	x1, x23
100dc7d6c:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
100dc7d70:     	mov	x24, x0
100dc7d74:     	ldr	x8, [x23]
100dc7d78:     	subs	x8, x8, #0x1
100dc7d7c:     	str	x8, [x23]
100dc7d80:     	b.eq	0x100dc7d8c <_impl_backend$services$request_body_stream$$$function__1__stream_error+0x208>
100dc7d84:     	cbnz	x24, 0x100dc7da0 <_impl_backend$services$request_body_stream$$$function__1__stream_error+0x21c>
100dc7d88:     	b	0x100dc7f84 <_impl_backend$services$request_body_stream$$$function__1__stream_error+0x400>
100dc7d8c:     	ldr	x8, [x23, #0x8]
100dc7d90:     	ldr	x8, [x8, #0x30]
100dc7d94:     	mov	x0, x23
100dc7d98:     	blr	x8
100dc7d9c:     	cbz	x24, 0x100dc7f84 <_impl_backend$services$request_body_stream$$$function__1__stream_error+0x400>
100dc7da0:     	mov	w8, #0x5                ; =5
100dc7da4:     	str	w8, [x22, #0x28]
100dc7da8:     	mov	x0, x21
100dc7dac:     	mov	x1, x24
100dc7db0:     	bl	0x102569fa0 <_CALL_FUNCTION_NO_ARGS>
100dc7db4:     	mov	x23, x0
100dc7db8:     	ldr	x8, [x24]
100dc7dbc:     	subs	x8, x8, #0x1
100dc7dc0:     	str	x8, [x24]
100dc7dc4:     	b.eq	0x100dc7dd0 <_impl_backend$services$request_body_stream$$$function__1__stream_error+0x24c>
100dc7dc8:     	cbnz	x23, 0x100dc7de4 <_impl_backend$services$request_body_stream$$$function__1__stream_error+0x260>
100dc7dcc:     	b	0x100dc7f84 <_impl_backend$services$request_body_stream$$$function__1__stream_error+0x400>
100dc7dd0:     	ldr	x8, [x24, #0x8]
100dc7dd4:     	ldr	x8, [x8, #0x30]
100dc7dd8:     	mov	x0, x24
100dc7ddc:     	blr	x8
100dc7de0:     	cbz	x23, 0x100dc7f84 <_impl_backend$services$request_body_stream$$$function__1__stream_error+0x400>
100dc7de4:     	adrp	x26, 0x1025d0000 <_Nuitka_Loader_Type+0x30>
100dc7de8:     	add	x26, x26, #0xf78
100dc7dec:     	ldr	x2, [x26, #0x48]
100dc7df0:     	mov	x0, x21
100dc7df4:     	mov	x1, x23
100dc7df8:     	bl	0x10241882c <_BUILTIN_FORMAT>
100dc7dfc:     	mov	x24, x0
100dc7e00:     	ldr	x8, [x23]
100dc7e04:     	subs	x8, x8, #0x1
100dc7e08:     	str	x8, [x23]
100dc7e0c:     	b.eq	0x100dc7f70 <_impl_backend$services$request_body_stream$$$function__1__stream_error+0x3ec>
100dc7e10:     	cbz	x24, 0x100dc7f84 <_impl_backend$services$request_body_stream$$$function__1__stream_error+0x400>
100dc7e14:     	mov	x0, x21
100dc7e18:     	mov	w1, #0x3                ; =3
100dc7e1c:     	bl	0x102416350 <_MAKE_TUPLE_EMPTY>
100dc7e20:     	mov	x23, x0
100dc7e24:     	str	x24, [x0, #0x18]
100dc7e28:     	ldr	x8, [x26, #0x270]
100dc7e2c:     	ldr	x9, [x8]
100dc7e30:     	add	x9, x9, #0x1
100dc7e34:     	str	x9, [x8]
100dc7e38:     	str	x8, [x0, #0x20]
100dc7e3c:     	ldr	x2, [x26, #0x48]
100dc7e40:     	mov	x0, x21
100dc7e44:     	mov	x1, x19
100dc7e48:     	bl	0x10241882c <_BUILTIN_FORMAT>
100dc7e4c:     	cbz	x0, 0x100dc81c8 <_impl_backend$services$request_body_stream$$$function__1__stream_error+0x644>
100dc7e50:     	str	x0, [x23, #0x28]
100dc7e54:     	ldr	x0, [x26, #0x48]
100dc7e58:     	mov	x1, x23
100dc7e5c:     	bl	0x102592ee0 <dyld_stub_binder+0x102592ee0>
100dc7e60:     	mov	x24, x0
100dc7e64:     	ldr	x8, [x23]
100dc7e68:     	subs	x8, x8, #0x1
100dc7e6c:     	str	x8, [x23]
100dc7e70:     	b.ne	0x100dc7e84 <_impl_backend$services$request_body_stream$$$function__1__stream_error+0x300>
100dc7e74:     	ldr	x8, [x23, #0x8]
100dc7e78:     	ldr	x8, [x8, #0x30]
100dc7e7c:     	mov	x0, x23
100dc7e80:     	blr	x8
100dc7e84:     	mov	w8, #0x5                ; =5
100dc7e88:     	str	w8, [x22, #0x28]
100dc7e8c:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100dc7e90:     	ldr	x8, [x8, #0x1e8]
100dc7e94:     	ldr	x1, [x8]
100dc7e98:     	mov	x0, x21
100dc7e9c:     	mov	x2, x24
100dc7ea0:     	bl	0x10256a528 <_CALL_FUNCTION_WITH_SINGLE_ARG>
100dc7ea4:     	ldr	x8, [x24]
100dc7ea8:     	subs	x8, x8, #0x1
100dc7eac:     	str	x8, [x24]
100dc7eb0:     	b.ne	0x100dc7ecc <_impl_backend$services$request_body_stream$$$function__1__stream_error+0x348>
100dc7eb4:     	ldr	x8, [x24, #0x8]
100dc7eb8:     	ldr	x8, [x8, #0x30]
100dc7ebc:     	mov	x22, x0
100dc7ec0:     	mov	x0, x24
100dc7ec4:     	blr	x8
100dc7ec8:     	mov	x0, x22
100dc7ecc:     	ldr	x8, [x21, #0x38]
100dc7ed0:     	ldr	x9, [x8, #0x8]
100dc7ed4:     	ldp	x21, x9, [x9, #0x28]
100dc7ed8:     	str	x9, [x8, #0x8]
100dc7edc:     	mov	w8, #-0x1               ; =-1
100dc7ee0:     	str	w8, [x21, #0x40]
100dc7ee4:     	ldr	x8, [x21, #0x10]
100dc7ee8:     	cbz	x8, 0x100dc7f18 <_impl_backend$services$request_body_stream$$$function__1__stream_error+0x394>
100dc7eec:     	str	xzr, [x21, #0x10]
100dc7ef0:     	ldr	x9, [x8]
100dc7ef4:     	subs	x9, x9, #0x1
100dc7ef8:     	str	x9, [x8]
100dc7efc:     	b.ne	0x100dc7f18 <_impl_backend$services$request_body_stream$$$function__1__stream_error+0x394>
100dc7f00:     	ldr	x9, [x8, #0x8]
100dc7f04:     	ldr	x9, [x9, #0x30]
100dc7f08:     	mov	x22, x0
100dc7f0c:     	mov	x0, x8
100dc7f10:     	blr	x9
100dc7f14:     	mov	x0, x22
100dc7f18:     	ldr	x8, [x21]
100dc7f1c:     	subs	x8, x8, #0x1
100dc7f20:     	str	x8, [x21]
100dc7f24:     	b.ne	0x100dc7f40 <_impl_backend$services$request_body_stream$$$function__1__stream_error+0x3bc>
100dc7f28:     	ldr	x8, [x21, #0x8]
100dc7f2c:     	ldr	x8, [x8, #0x30]
100dc7f30:     	mov	x22, x0
100dc7f34:     	mov	x0, x21
100dc7f38:     	blr	x8
100dc7f3c:     	mov	x0, x22
100dc7f40:     	str	xzr, [x21, #0x88]
100dc7f44:     	ldr	x8, [x20]
100dc7f48:     	subs	x8, x8, #0x1
100dc7f4c:     	str	x8, [x20]
100dc7f50:     	b.ne	0x100dc8184 <_impl_backend$services$request_body_stream$$$function__1__stream_error+0x600>
100dc7f54:     	ldr	x8, [x20, #0x8]
100dc7f58:     	ldr	x8, [x8, #0x30]
100dc7f5c:     	mov	x21, x0
100dc7f60:     	mov	x0, x20
100dc7f64:     	blr	x8
100dc7f68:     	mov	x0, x21
100dc7f6c:     	b	0x100dc8184 <_impl_backend$services$request_body_stream$$$function__1__stream_error+0x600>
100dc7f70:     	ldr	x8, [x23, #0x8]
100dc7f74:     	ldr	x8, [x8, #0x30]
100dc7f78:     	mov	x0, x23
100dc7f7c:     	blr	x8
100dc7f80:     	cbnz	x24, 0x100dc7e14 <_impl_backend$services$request_body_stream$$$function__1__stream_error+0x290>
100dc7f84:     	ldr	q0, [x21, #0x60]
100dc7f88:     	str	q0, [sp, #0x10]
100dc7f8c:     	ldr	x24, [x21, #0x70]
100dc7f90:     	stp	xzr, xzr, [x21, #0x68]
100dc7f94:     	str	xzr, [x21, #0x60]
100dc7f98:     	cbz	x24, 0x100dc7fd8 <_impl_backend$services$request_body_stream$$$function__1__stream_error+0x454>
100dc7f9c:     	ldr	x8, [x24, #0x18]
100dc7fa0:     	cmp	x8, x22
100dc7fa4:     	b.eq	0x100dc7fec <_impl_backend$services$request_body_stream$$$function__1__stream_error+0x468>
100dc7fa8:     	mov	x0, x22
100dc7fac:     	mov	w1, #0x5                ; =5
100dc7fb0:     	bl	0x102443930 <_MAKE_TRACEBACK>
100dc7fb4:     	mov	x23, x0
100dc7fb8:     	str	x24, [x0, #0x10]
100dc7fbc:     	ldr	x8, [x24]
100dc7fc0:     	cbnz	x8, 0x100dc7ff0 <_impl_backend$services$request_body_stream$$$function__1__stream_error+0x46c>
100dc7fc4:     	ldr	x8, [x24, #0x8]
100dc7fc8:     	ldr	x8, [x8, #0x30]
100dc7fcc:     	mov	x0, x24
100dc7fd0:     	blr	x8
100dc7fd4:     	b	0x100dc7ff0 <_impl_backend$services$request_body_stream$$$function__1__stream_error+0x46c>
100dc7fd8:     	mov	x0, x22
100dc7fdc:     	mov	w1, #0x5                ; =5
100dc7fe0:     	bl	0x102443930 <_MAKE_TRACEBACK>
100dc7fe4:     	mov	x23, x0
100dc7fe8:     	b	0x100dc7ff0 <_impl_backend$services$request_body_stream$$$function__1__stream_error+0x46c>
100dc7fec:     	mov	x23, x24
100dc7ff0:     	stp	x20, x19, [sp]
100dc7ff4:     	adrp	x1, 0x102599000 <dyld_stub_binder+0x102599000>
100dc7ff8:     	add	x1, x1, #0x9e6
100dc7ffc:     	mov	x0, x22
100dc8000:     	bl	0x102408294 <_Nuitka_Frame_AttachLocals>
100dc8004:     	ldr	x0, [x25, #0xdb0]
100dc8008:     	cmp	x22, x0
100dc800c:     	b.ne	0x100dc8030 <_impl_backend$services$request_body_stream$$$function__1__stream_error+0x4ac>
100dc8010:     	ldr	x8, [x0]
100dc8014:     	subs	x8, x8, #0x1
100dc8018:     	str	x8, [x0]
100dc801c:     	b.ne	0x100dc802c <_impl_backend$services$request_body_stream$$$function__1__stream_error+0x4a8>
100dc8020:     	ldr	x8, [x0, #0x8]
100dc8024:     	ldr	x8, [x8, #0x30]
100dc8028:     	blr	x8
100dc802c:     	str	xzr, [x25, #0xdb0]
100dc8030:     	ldr	x8, [x21, #0x38]
100dc8034:     	ldr	x9, [x8, #0x8]
100dc8038:     	ldp	x22, x9, [x9, #0x28]
100dc803c:     	str	x9, [x8, #0x8]
100dc8040:     	mov	w8, #-0x1               ; =-1
100dc8044:     	str	w8, [x22, #0x40]
100dc8048:     	ldr	x0, [x22, #0x10]
100dc804c:     	cbz	x0, 0x100dc8064 <_impl_backend$services$request_body_stream$$$function__1__stream_error+0x4e0>
100dc8050:     	str	xzr, [x22, #0x10]
100dc8054:     	ldr	x8, [x0]
100dc8058:     	subs	x8, x8, #0x1
100dc805c:     	str	x8, [x0]
100dc8060:     	b.eq	0x100dc80b4 <_impl_backend$services$request_body_stream$$$function__1__stream_error+0x530>
100dc8064:     	ldr	x8, [x22]
100dc8068:     	subs	x8, x8, #0x1
100dc806c:     	str	x8, [x22]
100dc8070:     	b.eq	0x100dc80d0 <_impl_backend$services$request_body_stream$$$function__1__stream_error+0x54c>
100dc8074:     	str	xzr, [x22, #0x88]
100dc8078:     	ldr	x8, [x20]
100dc807c:     	subs	x8, x8, #0x1
100dc8080:     	str	x8, [x20]
100dc8084:     	b.eq	0x100dc80f4 <_impl_backend$services$request_body_stream$$$function__1__stream_error+0x570>
100dc8088:     	ldr	x8, [x19]
100dc808c:     	subs	x8, x8, #0x1
100dc8090:     	str	x8, [x19]
100dc8094:     	b.eq	0x100dc8114 <_impl_backend$services$request_body_stream$$$function__1__stream_error+0x590>
100dc8098:     	ldp	x0, x20, [x21, #0x60]
100dc809c:     	ldr	x19, [x21, #0x70]
100dc80a0:     	ldr	q0, [sp, #0x10]
100dc80a4:     	str	q0, [x21, #0x60]
100dc80a8:     	str	x23, [x21, #0x70]
100dc80ac:     	cbnz	x0, 0x100dc813c <_impl_backend$services$request_body_stream$$$function__1__stream_error+0x5b8>
100dc80b0:     	b	0x100dc8158 <_impl_backend$services$request_body_stream$$$function__1__stream_error+0x5d4>
100dc80b4:     	ldr	x8, [x0, #0x8]
100dc80b8:     	ldr	x8, [x8, #0x30]
100dc80bc:     	blr	x8
100dc80c0:     	ldr	x8, [x22]
100dc80c4:     	subs	x8, x8, #0x1
100dc80c8:     	str	x8, [x22]
100dc80cc:     	b.ne	0x100dc8074 <_impl_backend$services$request_body_stream$$$function__1__stream_error+0x4f0>
100dc80d0:     	ldr	x8, [x22, #0x8]
100dc80d4:     	ldr	x8, [x8, #0x30]
100dc80d8:     	mov	x0, x22
100dc80dc:     	blr	x8
100dc80e0:     	str	xzr, [x22, #0x88]
100dc80e4:     	ldr	x8, [x20]
100dc80e8:     	subs	x8, x8, #0x1
100dc80ec:     	str	x8, [x20]
100dc80f0:     	b.ne	0x100dc8088 <_impl_backend$services$request_body_stream$$$function__1__stream_error+0x504>
100dc80f4:     	ldr	x8, [x20, #0x8]
100dc80f8:     	ldr	x8, [x8, #0x30]
100dc80fc:     	mov	x0, x20
100dc8100:     	blr	x8
100dc8104:     	ldr	x8, [x19]
100dc8108:     	subs	x8, x8, #0x1
100dc810c:     	str	x8, [x19]
100dc8110:     	b.ne	0x100dc8098 <_impl_backend$services$request_body_stream$$$function__1__stream_error+0x514>
100dc8114:     	ldr	x8, [x19, #0x8]
100dc8118:     	ldr	x8, [x8, #0x30]
100dc811c:     	mov	x0, x19
100dc8120:     	blr	x8
100dc8124:     	ldp	x0, x20, [x21, #0x60]
100dc8128:     	ldr	x19, [x21, #0x70]
100dc812c:     	ldr	q0, [sp, #0x10]
100dc8130:     	str	q0, [x21, #0x60]
100dc8134:     	str	x23, [x21, #0x70]
100dc8138:     	cbz	x0, 0x100dc8158 <_impl_backend$services$request_body_stream$$$function__1__stream_error+0x5d4>
100dc813c:     	ldr	x8, [x0]
100dc8140:     	subs	x8, x8, #0x1
100dc8144:     	str	x8, [x0]
100dc8148:     	b.ne	0x100dc8158 <_impl_backend$services$request_body_stream$$$function__1__stream_error+0x5d4>
100dc814c:     	ldr	x8, [x0, #0x8]
100dc8150:     	ldr	x8, [x8, #0x30]
100dc8154:     	blr	x8
100dc8158:     	cbz	x20, 0x100dc817c <_impl_backend$services$request_body_stream$$$function__1__stream_error+0x5f8>
100dc815c:     	ldr	x8, [x20]
100dc8160:     	subs	x8, x8, #0x1
100dc8164:     	str	x8, [x20]
100dc8168:     	b.ne	0x100dc817c <_impl_backend$services$request_body_stream$$$function__1__stream_error+0x5f8>
100dc816c:     	ldr	x8, [x20, #0x8]
100dc8170:     	ldr	x8, [x8, #0x30]
100dc8174:     	mov	x0, x20
100dc8178:     	blr	x8
100dc817c:     	mov	x0, #0x0                ; =0
100dc8180:     	cbz	x19, 0x100dc81ac <_impl_backend$services$request_body_stream$$$function__1__stream_error+0x628>
100dc8184:     	ldr	x8, [x19]
100dc8188:     	subs	x8, x8, #0x1
100dc818c:     	str	x8, [x19]
100dc8190:     	b.ne	0x100dc81ac <_impl_backend$services$request_body_stream$$$function__1__stream_error+0x628>
100dc8194:     	ldr	x8, [x19, #0x8]
100dc8198:     	ldr	x8, [x8, #0x30]
100dc819c:     	mov	x20, x0
100dc81a0:     	mov	x0, x19
100dc81a4:     	blr	x8
100dc81a8:     	mov	x0, x20
100dc81ac:     	ldp	x29, x30, [sp, #0x60]
100dc81b0:     	ldp	x20, x19, [sp, #0x50]
100dc81b4:     	ldp	x22, x21, [sp, #0x40]
100dc81b8:     	ldp	x24, x23, [sp, #0x30]
100dc81bc:     	ldp	x26, x25, [sp, #0x20]
100dc81c0:     	add	sp, sp, #0x70
100dc81c4:     	ret
100dc81c8:     	ldr	q0, [x21, #0x60]
100dc81cc:     	str	q0, [sp, #0x10]
100dc81d0:     	ldr	x24, [x21, #0x70]
100dc81d4:     	stp	xzr, xzr, [x21, #0x68]
100dc81d8:     	str	xzr, [x21, #0x60]
100dc81dc:     	ldr	x8, [x23]
100dc81e0:     	subs	x8, x8, #0x1
100dc81e4:     	str	x8, [x23]
100dc81e8:     	b.ne	0x100dc7f98 <_impl_backend$services$request_body_stream$$$function__1__stream_error+0x414>
100dc81ec:     	ldr	x8, [x23, #0x8]
100dc81f0:     	ldr	x8, [x8, #0x30]
100dc81f4:     	mov	x0, x23
100dc81f8:     	blr	x8
100dc81fc:     	b	0x100dc7f98 <_impl_backend$services$request_body_stream$$$function__1__stream_error+0x414>

0000000100dc82c0 <_impl_backend$services$request_body_stream$$$function__2_copy_request_body_to_file>:
100dc82c0:     	stp	x28, x27, [sp, #-0x60]!
100dc82c4:     	stp	x26, x25, [sp, #0x10]
100dc82c8:     	stp	x24, x23, [sp, #0x20]
100dc82cc:     	stp	x22, x21, [sp, #0x30]
100dc82d0:     	stp	x20, x19, [sp, #0x40]
100dc82d4:     	stp	x29, x30, [sp, #0x50]
100dc82d8:     	add	x29, sp, #0x50
100dc82dc:     	sub	sp, sp, #0x1b0
100dc82e0:     	mov	x24, x0
100dc82e4:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100dc82e8:     	ldr	x8, [x8, #0x10]
100dc82ec:     	ldr	x8, [x8]
100dc82f0:     	stur	x8, [x29, #-0x60]
100dc82f4:     	ldp	x8, x23, [x2]
100dc82f8:     	str	x8, [sp, #0xf0]
100dc82fc:     	ldp	x22, x21, [x2, #0x10]
100dc8300:     	ldr	x19, [x2, #0x20]
100dc8304:     	stp	xzr, xzr, [x29, #-0xc0]
100dc8308:     	stur	xzr, [x29, #-0xb0]
100dc830c:     	adrp	x8, 0x102620000 <_mod_consts+0x1008>
100dc8310:     	ldr	x25, [x8, #0xdc0]
100dc8314:     	cbz	x25, 0x100dc8354 <_impl_backend$services$request_body_stream$$$function__2_copy_request_body_to_file+0x94>
100dc8318:     	ldr	x8, [x25]
100dc831c:     	cmp	x8, #0x2
100dc8320:     	b.lt	0x100dc8330 <_impl_backend$services$request_body_stream$$$function__2_copy_request_body_to_file+0x70>
100dc8324:     	sub	x8, x8, #0x1
100dc8328:     	str	x8, [x25]
100dc832c:     	b	0x100dc8354 <_impl_backend$services$request_body_stream$$$function__2_copy_request_body_to_file+0x94>
100dc8330:     	ldr	x9, [x25, #0x10]
100dc8334:     	cbz	x9, 0x100dc837c <_impl_backend$services$request_body_stream$$$function__2_copy_request_body_to_file+0xbc>
100dc8338:     	subs	x8, x8, #0x1
100dc833c:     	str	x8, [x25]
100dc8340:     	b.ne	0x100dc8354 <_impl_backend$services$request_body_stream$$$function__2_copy_request_body_to_file+0x94>
100dc8344:     	ldr	x8, [x25, #0x8]
100dc8348:     	ldr	x8, [x8, #0x30]
100dc834c:     	mov	x0, x25
100dc8350:     	blr	x8
100dc8354:     	adrp	x20, 0x102620000 <_mod_consts+0x1008>
100dc8358:     	add	x20, x20, #0xda8
100dc835c:     	ldr	x1, [x20]
100dc8360:     	adrp	x8, 0x1025d1000 <_global_constants+0x88>
100dc8364:     	ldr	x2, [x8, #0xd70]
100dc8368:     	mov	x0, x24
100dc836c:     	mov	w3, #0x80               ; =128
100dc8370:     	bl	0x102407d40 <_MAKE_FUNCTION_FRAME>
100dc8374:     	mov	x25, x0
100dc8378:     	str	x0, [x20, #0x18]
100dc837c:     	str	x23, [sp, #0xe0]
100dc8380:     	str	x22, [sp, #0xf8]
100dc8384:     	ldr	x9, [x24, #0x38]
100dc8388:     	add	x10, x25, #0x58
100dc838c:     	ldr	x8, [x9, #0x8]
100dc8390:     	str	x8, [x25, #0x88]
100dc8394:     	str	x10, [x9, #0x8]
100dc8398:     	cbz	x8, 0x100dc83e4 <_impl_backend$services$request_body_stream$$$function__2_copy_request_body_to_file+0x124>
100dc839c:     	ldrb	w9, [x8, #0x45]
100dc83a0:     	cmp	w9, #0x1
100dc83a4:     	b.eq	0x100dc83c4 <_impl_backend$services$request_body_stream$$$function__2_copy_request_body_to_file+0x104>
100dc83a8:     	ldr	x9, [x8, #0x38]
100dc83ac:     	ldr	x10, [x8, #0x20]
100dc83b0:     	ldrsw	x11, [x10, #0xa8]
100dc83b4:     	add	x10, x10, x11, lsl #1
100dc83b8:     	add	x10, x10, #0xb8
100dc83bc:     	cmp	x9, x10
100dc83c0:     	b.lo	0x100dc83e4 <_impl_backend$services$request_body_stream$$$function__2_copy_request_body_to_file+0x124>
100dc83c4:     	ldr	x9, [x25, #0x80]
100dc83c8:     	cbz	x9, 0x100dc83e4 <_impl_backend$services$request_body_stream$$$function__2_copy_request_body_to_file+0x124>
100dc83cc:     	ldr	x8, [x8, #0x28]
100dc83d0:     	str	x8, [x9, #0x10]
100dc83d4:     	cbz	x8, 0x100dc83e4 <_impl_backend$services$request_body_stream$$$function__2_copy_request_body_to_file+0x124>
100dc83d8:     	ldr	x9, [x8]
100dc83dc:     	add	x9, x9, #0x1
100dc83e0:     	str	x9, [x8]
100dc83e4:     	str	wzr, [x25, #0x40]
100dc83e8:     	ldr	x8, [x25]
100dc83ec:     	add	x8, x8, #0x1
100dc83f0:     	str	x8, [x25]
100dc83f4:     	adrp	x23, 0x102620000 <_mod_consts+0x1008>
100dc83f8:     	ldr	x20, [x23, #0xde0]
100dc83fc:     	adrp	x26, 0x1025d1000 <_global_constants+0x88>
100dc8400:     	add	x26, x26, #0x390
100dc8404:     	ldr	x22, [x26]
100dc8408:     	ldr	x2, [x20, #0x18]
100dc840c:     	cmn	x2, #0x1
100dc8410:     	b.ne	0x100dc842c <_impl_backend$services$request_body_stream$$$function__2_copy_request_body_to_file+0x16c>
100dc8414:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100dc8418:     	ldr	x8, [x8, #0x2c0]
100dc841c:     	ldr	x8, [x8, #0x78]
100dc8420:     	mov	x0, x20
100dc8424:     	blr	x8
100dc8428:     	mov	x2, x0
100dc842c:     	ldr	x8, [x22, #0x20]
100dc8430:     	ldrb	w8, [x8, #0xa]
100dc8434:     	cbz	w8, 0x100dc9a98 <_impl_backend$services$request_body_stream$$$function__2_copy_request_body_to_file+0x17d8>
100dc8438:     	sub	x3, x29, #0x80
100dc843c:     	mov	x0, x22
100dc8440:     	mov	x1, x20
100dc8444:     	bl	0x10240ee48 <_Nuitka_PyDictLookupStr>
100dc8448:     	ldur	x8, [x29, #-0x80]
100dc844c:     	ldr	x22, [sp, #0xf8]
100dc8450:     	cbz	x8, 0x100dc9ab4 <_impl_backend$services$request_body_stream$$$function__2_copy_request_body_to_file+0x17f4>
100dc8454:     	ldr	x20, [x8]
100dc8458:     	cbz	x20, 0x100dc9ab4 <_impl_backend$services$request_body_stream$$$function__2_copy_request_body_to_file+0x17f4>
100dc845c:     	adrp	x8, 0x1025d0000 <_Nuitka_Loader_Type+0x30>
100dc8460:     	add	x8, x8, #0xf78
100dc8464:     	ldr	x28, [x8, #0x18]
100dc8468:     	adrp	x27, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100dc846c:     	ldr	x27, [x27, #0x3a0]
100dc8470:     	cmp	x22, x27
100dc8474:     	str	x21, [sp, #0xc0]
100dc8478:     	str	x24, [sp, #0xd8]
100dc847c:     	b.eq	0x100dc84d0 <_impl_backend$services$request_body_stream$$$function__2_copy_request_body_to_file+0x210>
100dc8480:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100dc8484:     	ldr	x8, [x8, #0x380]
100dc8488:     	cmp	x22, x8
100dc848c:     	b.eq	0x100dc852c <_impl_backend$services$request_body_stream$$$function__2_copy_request_body_to_file+0x26c>
100dc8490:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100dc8494:     	ldr	x8, [x8, #0x388]
100dc8498:     	cmp	x22, x8
100dc849c:     	b.eq	0x100dc852c <_impl_backend$services$request_body_stream$$$function__2_copy_request_body_to_file+0x26c>
100dc84a0:     	ldr	x8, [x22, #0x8]
100dc84a4:     	ldr	x9, [x8, #0x60]
100dc84a8:     	cbz	x9, 0x100dc84d8 <_impl_backend$services$request_body_stream$$$function__2_copy_request_body_to_file+0x218>
100dc84ac:     	ldr	x9, [x9, #0x48]
100dc84b0:     	cbz	x9, 0x100dc84d8 <_impl_backend$services$request_body_stream$$$function__2_copy_request_body_to_file+0x218>
100dc84b4:     	mov	x0, x22
100dc84b8:     	blr	x9
100dc84bc:     	sxtw	x0, w0
100dc84c0:     	mov	x8, x22
100dc84c4:     	cmp	x0, #0x0
100dc84c8:     	b.gt	0x100dc8538 <_impl_backend$services$request_body_stream$$$function__2_copy_request_body_to_file+0x278>
100dc84cc:     	b	0x100dc8514 <_impl_backend$services$request_body_stream$$$function__2_copy_request_body_to_file+0x254>
100dc84d0:     	mov	x8, x27
100dc84d4:     	b	0x100dc8538 <_impl_backend$services$request_body_stream$$$function__2_copy_request_body_to_file+0x278>
100dc84d8:     	ldr	x9, [x8, #0x70]
100dc84dc:     	cbz	x9, 0x100dc84e8 <_impl_backend$services$request_body_stream$$$function__2_copy_request_body_to_file+0x228>
100dc84e0:     	ldr	x9, [x9]
100dc84e4:     	cbnz	x9, 0x100dc8500 <_impl_backend$services$request_body_stream$$$function__2_copy_request_body_to_file+0x240>
100dc84e8:     	ldr	x9, [x8, #0x68]
100dc84ec:     	mov	x8, x22
100dc84f0:     	cbz	x9, 0x100dc8538 <_impl_backend$services$request_body_stream$$$function__2_copy_request_body_to_file+0x278>
100dc84f4:     	ldr	x9, [x9]
100dc84f8:     	mov	x8, x22
100dc84fc:     	cbz	x9, 0x100dc8538 <_impl_backend$services$request_body_stream$$$function__2_copy_request_body_to_file+0x278>
100dc8500:     	mov	x0, x22
100dc8504:     	blr	x9
100dc8508:     	mov	x8, x22
100dc850c:     	cmp	x0, #0x0
100dc8510:     	b.gt	0x100dc8538 <_impl_backend$services$request_body_stream$$$function__2_copy_request_body_to_file+0x278>
100dc8514:     	cbz	x0, 0x100dc852c <_impl_backend$services$request_body_stream$$$function__2_copy_request_body_to_file+0x26c>
100dc8518:     	mov	x9, #0x0                ; =0
100dc851c:     	mov	x26, #0x0               ; =0
100dc8520:     	str	xzr, [sp, #0xd0]
100dc8524:     	mov	x0, #0x0                ; =0
100dc8528:     	b	0x100dc8664 <_impl_backend$services$request_body_stream$$$function__2_copy_request_body_to_file+0x3a4>
100dc852c:     	adrp	x8, 0x1025d0000 <_Nuitka_Loader_Type+0x30>
100dc8530:     	add	x8, x8, #0xf78
100dc8534:     	ldr	x8, [x8, #0x10]
100dc8538:     	mov	x0, x8
100dc853c:     	bl	0x102592bbc <dyld_stub_binder+0x102592bbc>
100dc8540:     	cbz	x0, 0x100dc8658 <_impl_backend$services$request_body_stream$$$function__2_copy_request_body_to_file+0x398>
100dc8544:     	mov	x22, x0
100dc8548:     	mov	w8, #0x10               ; =16
100dc854c:     	str	w8, [x25, #0x28]
100dc8550:     	stp	x28, x0, [x29, #-0x80]
100dc8554:     	sub	x2, x29, #0x80
100dc8558:     	mov	x0, x24
100dc855c:     	mov	x1, x20
100dc8560:     	bl	0x10256ac34 <_CALL_FUNCTION_WITH_ARGS2>
100dc8564:     	ldr	x8, [x22]
100dc8568:     	subs	x8, x8, #0x1
100dc856c:     	str	x8, [x22]
100dc8570:     	str	x0, [sp, #0xb8]
100dc8574:     	b.eq	0x100dc8640 <_impl_backend$services$request_body_stream$$$function__2_copy_request_body_to_file+0x380>
100dc8578:     	cbz	x0, 0x100dc8658 <_impl_backend$services$request_body_stream$$$function__2_copy_request_body_to_file+0x398>
100dc857c:     	ldr	x1, [x23, #0xde0]
100dc8580:     	ldr	x0, [x26]
100dc8584:     	ldr	x2, [x1, #0x18]
100dc8588:     	cmn	x2, #0x1
100dc858c:     	b.ne	0x100dc85b8 <_impl_backend$services$request_body_stream$$$function__2_copy_request_body_to_file+0x2f8>
100dc8590:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100dc8594:     	ldr	x8, [x8, #0x2c0]
100dc8598:     	ldr	x8, [x8, #0x78]
100dc859c:     	mov	x20, x0
100dc85a0:     	mov	x0, x1
100dc85a4:     	mov	x21, x1
100dc85a8:     	blr	x8
100dc85ac:     	mov	x1, x21
100dc85b0:     	mov	x2, x0
100dc85b4:     	mov	x0, x20
100dc85b8:     	ldr	x8, [x0, #0x20]
100dc85bc:     	ldrb	w8, [x8, #0xa]
100dc85c0:     	cbz	w8, 0x100dc9ee4 <_impl_backend$services$request_body_stream$$$function__2_copy_request_body_to_file+0x1c24>
100dc85c4:     	sub	x3, x29, #0x80
100dc85c8:     	bl	0x10240ee48 <_Nuitka_PyDictLookupStr>
100dc85cc:     	ldur	x8, [x29, #-0x80]
100dc85d0:     	cbz	x8, 0x100dc9ef4 <_impl_backend$services$request_body_stream$$$function__2_copy_request_body_to_file+0x1c34>
100dc85d4:     	ldr	x20, [x8]
100dc85d8:     	cbz	x20, 0x100dc9ef4 <_impl_backend$services$request_body_stream$$$function__2_copy_request_body_to_file+0x1c34>
100dc85dc:     	adrp	x8, 0x1025d0000 <_Nuitka_Loader_Type+0x30>
100dc85e0:     	add	x8, x8, #0xf78
100dc85e4:     	ldr	x23, [x8, #0x18]
100dc85e8:     	cmp	x19, x27
100dc85ec:     	b.eq	0x100dc869c <_impl_backend$services$request_body_stream$$$function__2_copy_request_body_to_file+0x3dc>
100dc85f0:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100dc85f4:     	ldr	x8, [x8, #0x380]
100dc85f8:     	cmp	x19, x8
100dc85fc:     	b.eq	0x100dc8714 <_impl_backend$services$request_body_stream$$$function__2_copy_request_body_to_file+0x454>
100dc8600:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100dc8604:     	ldr	x8, [x8, #0x388]
100dc8608:     	cmp	x19, x8
100dc860c:     	b.eq	0x100dc8714 <_impl_backend$services$request_body_stream$$$function__2_copy_request_body_to_file+0x454>
100dc8610:     	ldr	x8, [x19, #0x8]
100dc8614:     	ldr	x9, [x8, #0x60]
100dc8618:     	cbz	x9, 0x100dc86a4 <_impl_backend$services$request_body_stream$$$function__2_copy_request_body_to_file+0x3e4>
100dc861c:     	ldr	x9, [x9, #0x48]
100dc8620:     	cbz	x9, 0x100dc86a4 <_impl_backend$services$request_body_stream$$$function__2_copy_request_body_to_file+0x3e4>
100dc8624:     	mov	x0, x19
100dc8628:     	blr	x9
100dc862c:     	sxtw	x8, w0
100dc8630:     	mov	x0, x19
100dc8634:     	cmp	x8, #0x0
100dc8638:     	b.gt	0x100dc871c <_impl_backend$services$request_body_stream$$$function__2_copy_request_body_to_file+0x45c>
100dc863c:     	b	0x100dc8700 <_impl_backend$services$request_body_stream$$$function__2_copy_request_body_to_file+0x440>
100dc8640:     	ldr	x8, [x22, #0x8]
100dc8644:     	ldr	x8, [x8, #0x30]
100dc8648:     	mov	x0, x22
100dc864c:     	blr	x8
100dc8650:     	ldr	x0, [sp, #0xb8]
100dc8654:     	cbnz	x0, 0x100dc857c <_impl_backend$services$request_body_stream$$$function__2_copy_request_body_to_file+0x2bc>
100dc8658:     	mov	x9, #0x0                ; =0
100dc865c:     	mov	x26, #0x0               ; =0
100dc8660:     	str	xzr, [sp, #0xd0]
100dc8664:     	str	xzr, [sp, #0xc8]
100dc8668:     	str	xzr, [sp, #0xe8]
100dc866c:     	mov	x28, #0x0               ; =0
100dc8670:     	mov	x27, #0x0               ; =0
100dc8674:     	mov	x10, #0x0               ; =0
100dc8678:     	mov	x20, #0x0               ; =0
100dc867c:     	ldr	q0, [x24, #0x60]
100dc8680:     	stur	q0, [x29, #-0xc0]
100dc8684:     	ldr	x8, [x24, #0x70]
100dc8688:     	stur	x8, [x29, #-0xb0]
100dc868c:     	stp	xzr, xzr, [x24, #0x68]
100dc8690:     	str	xzr, [x24, #0x60]
100dc8694:     	mov	w1, #0x10               ; =16
100dc8698:     	b	0x100dc939c <_impl_backend$services$request_body_stream$$$function__2_copy_request_body_to_file+0x10dc>
100dc869c:     	mov	x0, x27
100dc86a0:     	b	0x100dc871c <_impl_backend$services$request_body_stream$$$function__2_copy_request_body_to_file+0x45c>
100dc86a4:     	ldr	x9, [x8, #0x70]
100dc86a8:     	cbz	x9, 0x100dc86d0 <_impl_backend$services$request_body_stream$$$function__2_copy_request_body_to_file+0x410>
100dc86ac:     	ldr	x9, [x9]
100dc86b0:     	cbz	x9, 0x100dc86d0 <_impl_backend$services$request_body_stream$$$function__2_copy_request_body_to_file+0x410>
100dc86b4:     	mov	x0, x19
100dc86b8:     	blr	x9
100dc86bc:     	mov	x8, x0
100dc86c0:     	mov	x0, x19
100dc86c4:     	cmp	x8, #0x0
100dc86c8:     	b.gt	0x100dc871c <_impl_backend$services$request_body_stream$$$function__2_copy_request_body_to_file+0x45c>
100dc86cc:     	b	0x100dc8700 <_impl_backend$services$request_body_stream$$$function__2_copy_request_body_to_file+0x440>
100dc86d0:     	ldr	x8, [x8, #0x68]
100dc86d4:     	mov	x0, x19
100dc86d8:     	cbz	x8, 0x100dc871c <_impl_backend$services$request_body_stream$$$function__2_copy_request_body_to_file+0x45c>
100dc86dc:     	ldr	x8, [x8]
100dc86e0:     	mov	x0, x19
100dc86e4:     	cbz	x8, 0x100dc871c <_impl_backend$services$request_body_stream$$$function__2_copy_request_body_to_file+0x45c>
100dc86e8:     	mov	x0, x19
100dc86ec:     	blr	x8
100dc86f0:     	mov	x8, x0
100dc86f4:     	mov	x0, x19
100dc86f8:     	cmp	x8, #0x0
100dc86fc:     	b.gt	0x100dc871c <_impl_backend$services$request_body_stream$$$function__2_copy_request_body_to_file+0x45c>
100dc8700:     	cbz	x8, 0x100dc8714 <_impl_backend$services$request_body_stream$$$function__2_copy_request_body_to_file+0x454>
100dc8704:     	mov	x26, #0x0               ; =0
100dc8708:     	str	xzr, [sp, #0xd0]
100dc870c:     	mov	x0, #0x0                ; =0
100dc8710:     	b	0x100dc8870 <_impl_backend$services$request_body_stream$$$function__2_copy_request_body_to_file+0x5b0>
100dc8714:     	bl	0x100dc7a60 <_module_var_accessor_backend$services$request_body_stream$DEFAULT_STREAM_CHUNK_BYTES>
100dc8718:     	cbz	x0, 0x100dca250 <_impl_backend$services$request_body_stream$$$function__2_copy_request_body_to_file+0x1f90>
100dc871c:     	bl	0x102592bbc <dyld_stub_binder+0x102592bbc>
100dc8720:     	cbz	x0, 0x100dc8868 <_impl_backend$services$request_body_stream$$$function__2_copy_request_body_to_file+0x5a8>
100dc8724:     	mov	x22, x0
100dc8728:     	mov	w8, #0x11               ; =17
100dc872c:     	str	w8, [x25, #0x28]
100dc8730:     	stp	x23, x0, [x29, #-0x80]
100dc8734:     	sub	x2, x29, #0x80
100dc8738:     	mov	x0, x24
100dc873c:     	mov	x1, x20
100dc8740:     	bl	0x10256ac34 <_CALL_FUNCTION_WITH_ARGS2>
100dc8744:     	ldr	x8, [x22]
100dc8748:     	subs	x8, x8, #0x1
100dc874c:     	str	x8, [x22]
100dc8750:     	b.eq	0x100dc884c <_impl_backend$services$request_body_stream$$$function__2_copy_request_body_to_file+0x58c>
100dc8754:     	cbz	x0, 0x100dc8868 <_impl_backend$services$request_body_stream$$$function__2_copy_request_body_to_file+0x5a8>
100dc8758:     	mov	x21, x0
100dc875c:     	adrp	x23, 0x102620000 <_mod_consts+0x1008>
100dc8760:     	ldr	x2, [x23, #0xdf0]
100dc8764:     	mov	x0, x24
100dc8768:     	ldr	x1, [sp, #0xf0]
100dc876c:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
100dc8770:     	cbz	x0, 0x100dc88ac <_impl_backend$services$request_body_stream$$$function__2_copy_request_body_to_file+0x5ec>
100dc8774:     	mov	x20, x0
100dc8778:     	adrp	x8, 0x1025d0000 <_Nuitka_Loader_Type+0x30>
100dc877c:     	add	x8, x8, #0xf78
100dc8780:     	ldr	x2, [x8, #0x160]
100dc8784:     	mov	x0, x24
100dc8788:     	mov	x1, x20
100dc878c:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
100dc8790:     	mov	x22, x0
100dc8794:     	ldr	x8, [x20]
100dc8798:     	subs	x8, x8, #0x1
100dc879c:     	str	x8, [x20]
100dc87a0:     	b.ne	0x100dc87b4 <_impl_backend$services$request_body_stream$$$function__2_copy_request_body_to_file+0x4f4>
100dc87a4:     	ldr	x8, [x20, #0x8]
100dc87a8:     	ldr	x8, [x8, #0x30]
100dc87ac:     	mov	x0, x20
100dc87b0:     	blr	x8
100dc87b4:     	cbz	x22, 0x100dc88b8 <_impl_backend$services$request_body_stream$$$function__2_copy_request_body_to_file+0x5f8>
100dc87b8:     	mov	w8, #0x13               ; =19
100dc87bc:     	str	w8, [x25, #0x28]
100dc87c0:     	adrp	x8, 0x102620000 <_mod_consts+0x1008>
100dc87c4:     	ldr	x2, [x8, #0xdf8]
100dc87c8:     	mov	x0, x24
100dc87cc:     	mov	x1, x22
100dc87d0:     	bl	0x1025700ec <_CALL_FUNCTION_WITH_POS_ARGS2>
100dc87d4:     	mov	x20, x0
100dc87d8:     	ldr	x8, [x22]
100dc87dc:     	subs	x8, x8, #0x1
100dc87e0:     	str	x8, [x22]
100dc87e4:     	b.ne	0x100dc87f8 <_impl_backend$services$request_body_stream$$$function__2_copy_request_body_to_file+0x538>
100dc87e8:     	ldr	x8, [x22, #0x8]
100dc87ec:     	ldr	x8, [x8, #0x30]
100dc87f0:     	mov	x0, x22
100dc87f4:     	blr	x8
100dc87f8:     	ldr	x9, [sp, #0xb8]
100dc87fc:     	cbz	x20, 0x100dc88f8 <_impl_backend$services$request_body_stream$$$function__2_copy_request_body_to_file+0x638>
100dc8800:     	cmp	x20, x27
100dc8804:     	b.eq	0x100dc8934 <_impl_backend$services$request_body_stream$$$function__2_copy_request_body_to_file+0x674>
100dc8808:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100dc880c:     	ldr	x8, [x8, #0x380]
100dc8810:     	cmp	x20, x8
100dc8814:     	b.eq	0x100dc89d4 <_impl_backend$services$request_body_stream$$$function__2_copy_request_body_to_file+0x714>
100dc8818:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100dc881c:     	ldr	x8, [x8, #0x388]
100dc8820:     	cmp	x20, x8
100dc8824:     	b.eq	0x100dc89d4 <_impl_backend$services$request_body_stream$$$function__2_copy_request_body_to_file+0x714>
100dc8828:     	ldr	x8, [x20, #0x8]
100dc882c:     	ldr	x9, [x8, #0x60]
100dc8830:     	cbz	x9, 0x100dc893c <_impl_backend$services$request_body_stream$$$function__2_copy_request_body_to_file+0x67c>
100dc8834:     	ldr	x9, [x9, #0x48]
100dc8838:     	cbz	x9, 0x100dc893c <_impl_backend$services$request_body_stream$$$function__2_copy_request_body_to_file+0x67c>
100dc883c:     	mov	x0, x20
100dc8840:     	blr	x9
100dc8844:     	sxtw	x0, w0
100dc8848:     	b	0x100dc8970 <_impl_backend$services$request_body_stream$$$function__2_copy_request_body_to_file+0x6b0>
100dc884c:     	ldr	x8, [x22, #0x8]
100dc8850:     	ldr	x8, [x8, #0x30]
100dc8854:     	mov	x20, x0
100dc8858:     	mov	x0, x22
100dc885c:     	blr	x8
100dc8860:     	mov	x0, x20
100dc8864:     	cbnz	x20, 0x100dc8758 <_impl_backend$services$request_body_stream$$$function__2_copy_request_body_to_file+0x498>
100dc8868:     	mov	x26, #0x0               ; =0
100dc886c:     	str	xzr, [sp, #0xd0]
100dc8870:     	str	xzr, [sp, #0xc8]
100dc8874:     	str	xzr, [sp, #0xe8]
100dc8878:     	mov	x28, #0x0               ; =0
100dc887c:     	mov	x27, #0x0               ; =0
100dc8880:     	mov	x10, #0x0               ; =0
100dc8884:     	mov	x20, #0x0               ; =0
100dc8888:     	ldr	q0, [x24, #0x60]
100dc888c:     	stur	q0, [x29, #-0xc0]
100dc8890:     	ldr	x8, [x24, #0x70]
100dc8894:     	stur	x8, [x29, #-0xb0]
100dc8898:     	stp	xzr, xzr, [x24, #0x68]
100dc889c:     	str	xzr, [x24, #0x60]
100dc88a0:     	mov	w1, #0x11               ; =17
100dc88a4:     	ldr	x9, [sp, #0xb8]
100dc88a8:     	b	0x100dc939c <_impl_backend$services$request_body_stream$$$function__2_copy_request_body_to_file+0x10dc>
100dc88ac:     	mov	x26, #0x0               ; =0
100dc88b0:     	str	xzr, [sp, #0xd0]
100dc88b4:     	b	0x100dc88c4 <_impl_backend$services$request_body_stream$$$function__2_copy_request_body_to_file+0x604>
100dc88b8:     	mov	x26, #0x0               ; =0
100dc88bc:     	str	xzr, [sp, #0xd0]
100dc88c0:     	mov	x0, #0x0                ; =0
100dc88c4:     	str	xzr, [sp, #0xc8]
100dc88c8:     	str	xzr, [sp, #0xe8]
100dc88cc:     	mov	x28, #0x0               ; =0
100dc88d0:     	mov	x27, #0x0               ; =0
100dc88d4:     	mov	x10, #0x0               ; =0
100dc88d8:     	ldr	q0, [x24, #0x60]
100dc88dc:     	stur	q0, [x29, #-0xc0]
100dc88e0:     	ldr	x8, [x24, #0x70]
100dc88e4:     	stur	x8, [x29, #-0xb0]
100dc88e8:     	stp	xzr, xzr, [x24, #0x68]
100dc88ec:     	str	xzr, [x24, #0x60]
100dc88f0:     	mov	w1, #0x13               ; =19
100dc88f4:     	b	0x100dc9394 <_impl_backend$services$request_body_stream$$$function__2_copy_request_body_to_file+0x10d4>
100dc88f8:     	mov	x26, #0x0               ; =0
100dc88fc:     	stp	xzr, xzr, [sp, #0xc8]
100dc8900:     	mov	x0, #0x0                ; =0
100dc8904:     	str	xzr, [sp, #0xe8]
100dc8908:     	mov	x28, #0x0               ; =0
100dc890c:     	mov	x27, #0x0               ; =0
100dc8910:     	mov	x10, #0x0               ; =0
100dc8914:     	ldr	q0, [x24, #0x60]
100dc8918:     	stur	q0, [x29, #-0xc0]
100dc891c:     	ldr	x8, [x24, #0x70]
100dc8920:     	stur	x8, [x29, #-0xb0]
100dc8924:     	stp	xzr, xzr, [x24, #0x68]
100dc8928:     	str	xzr, [x24, #0x60]
100dc892c:     	mov	w1, #0x13               ; =19
100dc8930:     	b	0x100dc9398 <_impl_backend$services$request_body_stream$$$function__2_copy_request_body_to_file+0x10d8>
100dc8934:     	mov	x20, x27
100dc8938:     	b	0x100dc8a0c <_impl_backend$services$request_body_stream$$$function__2_copy_request_body_to_file+0x74c>
100dc893c:     	ldr	x9, [x8, #0x70]
100dc8940:     	cbz	x9, 0x100dc8958 <_impl_backend$services$request_body_stream$$$function__2_copy_request_body_to_file+0x698>
100dc8944:     	ldr	x9, [x9]
100dc8948:     	cbz	x9, 0x100dc8958 <_impl_backend$services$request_body_stream$$$function__2_copy_request_body_to_file+0x698>
100dc894c:     	mov	x0, x20
100dc8950:     	blr	x9
100dc8954:     	b	0x100dc8970 <_impl_backend$services$request_body_stream$$$function__2_copy_request_body_to_file+0x6b0>
100dc8958:     	ldr	x8, [x8, #0x68]
100dc895c:     	cbz	x8, 0x100dc8a0c <_impl_backend$services$request_body_stream$$$function__2_copy_request_body_to_file+0x74c>
100dc8960:     	ldr	x8, [x8]
100dc8964:     	cbz	x8, 0x100dc8a0c <_impl_backend$services$request_body_stream$$$function__2_copy_request_body_to_file+0x74c>
100dc8968:     	mov	x0, x20
100dc896c:     	blr	x8
100dc8970:     	cmp	x0, #0x0
100dc8974:     	b.gt	0x100dc8a0c <_impl_backend$services$request_body_stream$$$function__2_copy_request_body_to_file+0x74c>
100dc8978:     	cbz	x0, 0x100dc89d4 <_impl_backend$services$request_body_stream$$$function__2_copy_request_body_to_file+0x714>
100dc897c:     	ldr	q0, [x24, #0x60]
100dc8980:     	stur	q0, [x29, #-0xc0]
100dc8984:     	ldr	x8, [x24, #0x70]
100dc8988:     	stur	x8, [x29, #-0xb0]
100dc898c:     	stp	xzr, xzr, [x24, #0x68]
100dc8990:     	str	xzr, [x24, #0x60]
100dc8994:     	ldr	x8, [x20]
100dc8998:     	subs	x8, x8, #0x1
100dc899c:     	str	x8, [x20]
100dc89a0:     	b.ne	0x100dc89b4 <_impl_backend$services$request_body_stream$$$function__2_copy_request_body_to_file+0x6f4>
100dc89a4:     	ldr	x8, [x20, #0x8]
100dc89a8:     	ldr	x8, [x8, #0x30]
100dc89ac:     	mov	x0, x20
100dc89b0:     	blr	x8
100dc89b4:     	mov	x26, #0x0               ; =0
100dc89b8:     	stp	xzr, xzr, [sp, #0xc8]
100dc89bc:     	mov	x0, #0x0                ; =0
100dc89c0:     	str	xzr, [sp, #0xe8]
100dc89c4:     	mov	x28, #0x0               ; =0
100dc89c8:     	mov	x27, #0x0               ; =0
100dc89cc:     	mov	x10, #0x0               ; =0
100dc89d0:     	b	0x100dc88f0 <_impl_backend$services$request_body_stream$$$function__2_copy_request_body_to_file+0x630>
100dc89d4:     	ldr	x8, [x20]
100dc89d8:     	subs	x8, x8, #0x1
100dc89dc:     	str	x8, [x20]
100dc89e0:     	b.ne	0x100dc89f4 <_impl_backend$services$request_body_stream$$$function__2_copy_request_body_to_file+0x734>
100dc89e4:     	ldr	x8, [x20, #0x8]
100dc89e8:     	ldr	x8, [x8, #0x30]
100dc89ec:     	mov	x0, x20
100dc89f0:     	blr	x8
100dc89f4:     	adrp	x8, 0x1025d0000 <_Nuitka_Loader_Type+0x30>
100dc89f8:     	add	x8, x8, #0xf78
100dc89fc:     	ldr	x20, [x8, #0x48]
100dc8a00:     	ldr	x8, [x20]
100dc8a04:     	add	x8, x8, #0x1
100dc8a08:     	str	x8, [x20]
100dc8a0c:     	mov	x0, x20
100dc8a10:     	bl	0x10256f3f4 <_BUILTIN_UNICODE1>
100dc8a14:     	mov	x22, x0
100dc8a18:     	ldr	x8, [x20]
100dc8a1c:     	subs	x8, x8, #0x1
100dc8a20:     	str	x8, [x20]
100dc8a24:     	b.ne	0x100dc8a38 <_impl_backend$services$request_body_stream$$$function__2_copy_request_body_to_file+0x778>
100dc8a28:     	ldr	x8, [x20, #0x8]
100dc8a2c:     	ldr	x8, [x8, #0x30]
100dc8a30:     	mov	x0, x20
100dc8a34:     	blr	x8
100dc8a38:     	cbz	x22, 0x100dc9358 <_impl_backend$services$request_body_stream$$$function__2_copy_request_body_to_file+0x1098>
100dc8a3c:     	adrp	x8, 0x1025d0000 <_Nuitka_Loader_Type+0x30>
100dc8a40:     	add	x8, x8, #0xf78
100dc8a44:     	ldr	x2, [x8, #0x1b8]
100dc8a48:     	mov	x0, x24
100dc8a4c:     	mov	x1, x22
100dc8a50:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
100dc8a54:     	mov	x20, x0
100dc8a58:     	ldr	x8, [x22]
100dc8a5c:     	subs	x8, x8, #0x1
100dc8a60:     	str	x8, [x22]
100dc8a64:     	b.ne	0x100dc8a78 <_impl_backend$services$request_body_stream$$$function__2_copy_request_body_to_file+0x7b8>
100dc8a68:     	ldr	x8, [x22, #0x8]
100dc8a6c:     	ldr	x8, [x8, #0x30]
100dc8a70:     	mov	x0, x22
100dc8a74:     	blr	x8
100dc8a78:     	cbz	x20, 0x100dc9358 <_impl_backend$services$request_body_stream$$$function__2_copy_request_body_to_file+0x1098>
100dc8a7c:     	mov	w8, #0x12               ; =18
100dc8a80:     	str	w8, [x25, #0x28]
100dc8a84:     	mov	x0, x24
100dc8a88:     	mov	x1, x20
100dc8a8c:     	bl	0x102569fa0 <_CALL_FUNCTION_NO_ARGS>
100dc8a90:     	ldr	x8, [x20]
100dc8a94:     	subs	x8, x8, #0x1
100dc8a98:     	str	x8, [x20]
100dc8a9c:     	b.ne	0x100dc8ac0 <_impl_backend$services$request_body_stream$$$function__2_copy_request_body_to_file+0x800>
100dc8aa0:     	ldr	x8, [x20, #0x8]
100dc8aa4:     	ldr	x8, [x8, #0x30]
100dc8aa8:     	mov	x22, x19
100dc8aac:     	mov	x19, x0
100dc8ab0:     	mov	x0, x20
100dc8ab4:     	blr	x8
100dc8ab8:     	mov	x0, x19
100dc8abc:     	mov	x19, x22
100dc8ac0:     	cbz	x0, 0x100dc98cc <_impl_backend$services$request_body_stream$$$function__2_copy_request_body_to_file+0x160c>
100dc8ac4:     	adrp	x8, 0x1025d0000 <_Nuitka_Loader_Type+0x30>
100dc8ac8:     	add	x8, x8, #0xf78
100dc8acc:     	ldr	x9, [x8, #0x10]
100dc8ad0:     	ldr	x8, [x9]
100dc8ad4:     	add	x8, x8, #0x1
100dc8ad8:     	stp	x0, x9, [sp, #0xa8]
100dc8adc:     	str	x8, [x9]
100dc8ae0:     	adrp	x8, 0x102620000 <_mod_consts+0x1008>
100dc8ae4:     	ldr	x1, [x8, #0xe00]
100dc8ae8:     	bl	0x102592d60 <dyld_stub_binder+0x102592d60>
100dc8aec:     	cmn	w0, #0x1
100dc8af0:     	mov	x20, x21
100dc8af4:     	b.eq	0x100dc98d8 <_impl_backend$services$request_body_stream$$$function__2_copy_request_body_to_file+0x1618>
100dc8af8:     	cmp	w0, #0x1
100dc8afc:     	b.ne	0x100dc990c <_impl_backend$services$request_body_stream$$$function__2_copy_request_body_to_file+0x164c>
100dc8b00:     	ldr	x8, [sp, #0xf0]
100dc8b04:     	cbz	x8, 0x100dc9a04 <_impl_backend$services$request_body_stream$$$function__2_copy_request_body_to_file+0x1744>
100dc8b08:     	stp	xzr, xzr, [sp, #0x98]
100dc8b0c:     	str	xzr, [sp, #0x88]
100dc8b10:     	mov	x22, #0x0               ; =0
100dc8b14:     	adrp	x8, 0x102620000 <_mod_consts+0x1008>
100dc8b18:     	mov	w23, #0x19              ; =25
100dc8b1c:     	adrp	x26, 0x102620000 <_mod_consts+0x1008>
100dc8b20:     	ldr	x2, [x8, #0xe10]
100dc8b24:     	mov	x0, x24
100dc8b28:     	ldr	x1, [sp, #0xf0]
100dc8b2c:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
100dc8b30:     	cbz	x0, 0x100dc9f68 <_impl_backend$services$request_body_stream$$$function__2_copy_request_body_to_file+0x1ca8>
100dc8b34:     	mov	x20, x0
100dc8b38:     	str	w23, [x25, #0x28]
100dc8b3c:     	ldr	x2, [x26, #0xe18]
100dc8b40:     	mov	x0, x24
100dc8b44:     	mov	x1, x20
100dc8b48:     	bl	0x1025753f4 <_CALL_METHOD_NO_ARGS>
100dc8b4c:     	mov	x28, x0
100dc8b50:     	ldr	x8, [x20]
100dc8b54:     	subs	x8, x8, #0x1
100dc8b58:     	str	x8, [x20]
100dc8b5c:     	b.ne	0x100dc8b70 <_impl_backend$services$request_body_stream$$$function__2_copy_request_body_to_file+0x8b0>
100dc8b60:     	ldr	x8, [x20, #0x8]
100dc8b64:     	ldr	x8, [x8, #0x30]
100dc8b68:     	mov	x0, x20
100dc8b6c:     	blr	x8
100dc8b70:     	cbz	x28, 0x100dc9f68 <_impl_backend$services$request_body_stream$$$function__2_copy_request_body_to_file+0x1ca8>
100dc8b74:     	cbz	x22, 0x100dc8b98 <_impl_backend$services$request_body_stream$$$function__2_copy_request_body_to_file+0x8d8>
100dc8b78:     	ldr	x8, [x22]
100dc8b7c:     	subs	x8, x8, #0x1
100dc8b80:     	str	x8, [x22]
100dc8b84:     	b.ne	0x100dc8b98 <_impl_backend$services$request_body_stream$$$function__2_copy_request_body_to_file+0x8d8>
100dc8b88:     	ldr	x8, [x22, #0x8]
100dc8b8c:     	ldr	x8, [x8, #0x30]
100dc8b90:     	mov	x0, x22
100dc8b94:     	blr	x8
100dc8b98:     	cmp	x28, x27
100dc8b9c:     	b.eq	0x100dc8c1c <_impl_backend$services$request_body_stream$$$function__2_copy_request_body_to_file+0x95c>
100dc8ba0:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100dc8ba4:     	ldr	x8, [x8, #0x380]
100dc8ba8:     	cmp	x28, x8
100dc8bac:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100dc8bb0:     	ldr	x8, [x8, #0x388]
100dc8bb4:     	ccmp	x28, x8, #0x4, ne
100dc8bb8:     	b.eq	0x100dcabf8 <_impl_backend$services$request_body_stream$$$function__2_copy_request_body_to_file+0x2938>
100dc8bbc:     	ldr	x8, [x28, #0x8]
100dc8bc0:     	ldr	x9, [x8, #0x60]
100dc8bc4:     	cbz	x9, 0x100dc8be0 <_impl_backend$services$request_body_stream$$$function__2_copy_request_body_to_file+0x920>
100dc8bc8:     	ldr	x9, [x9, #0x48]
100dc8bcc:     	cbz	x9, 0x100dc8be0 <_impl_backend$services$request_body_stream$$$function__2_copy_request_body_to_file+0x920>
100dc8bd0:     	mov	x0, x28
100dc8bd4:     	blr	x9
100dc8bd8:     	sxtw	x0, w0
100dc8bdc:     	b	0x100dc8c14 <_impl_backend$services$request_body_stream$$$function__2_copy_request_body_to_file+0x954>
100dc8be0:     	ldr	x9, [x8, #0x70]
100dc8be4:     	cbz	x9, 0x100dc8bfc <_impl_backend$services$request_body_stream$$$function__2_copy_request_body_to_file+0x93c>
100dc8be8:     	ldr	x9, [x9]
100dc8bec:     	cbz	x9, 0x100dc8bfc <_impl_backend$services$request_body_stream$$$function__2_copy_request_body_to_file+0x93c>
100dc8bf0:     	mov	x0, x28
100dc8bf4:     	blr	x9
100dc8bf8:     	b	0x100dc8c14 <_impl_backend$services$request_body_stream$$$function__2_copy_request_body_to_file+0x954>
100dc8bfc:     	ldr	x8, [x8, #0x68]
100dc8c00:     	cbz	x8, 0x100dc8c1c <_impl_backend$services$request_body_stream$$$function__2_copy_request_body_to_file+0x95c>
100dc8c04:     	ldr	x8, [x8]
100dc8c08:     	cbz	x8, 0x100dc8c1c <_impl_backend$services$request_body_stream$$$function__2_copy_request_body_to_file+0x95c>
100dc8c0c:     	mov	x0, x28
100dc8c10:     	blr	x8
100dc8c14:     	cmp	x0, #0x0
100dc8c18:     	b.le	0x100dcabc8 <_impl_backend$services$request_body_stream$$$function__2_copy_request_body_to_file+0x2908>
100dc8c1c:     	adrp	x8, 0x1025d0000 <_Nuitka_Loader_Type+0x30>
100dc8c20:     	add	x8, x8, #0xf78
100dc8c24:     	ldr	x2, [x8, #0x348]
100dc8c28:     	mov	x0, x24
100dc8c2c:     	mov	x1, x28
100dc8c30:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
100dc8c34:     	cbz	x0, 0x100dc9ab8 <_impl_backend$services$request_body_stream$$$function__2_copy_request_body_to_file+0x17f8>
100dc8c38:     	mov	x23, x0
100dc8c3c:     	mov	w8, #0x1d               ; =29
100dc8c40:     	str	w8, [x25, #0x28]
100dc8c44:     	adrp	x8, 0x102620000 <_mod_consts+0x1008>
100dc8c48:     	ldr	x2, [x8, #0xe30]
100dc8c4c:     	mov	x0, x24
100dc8c50:     	mov	x1, x23
100dc8c54:     	bl	0x1025700ec <_CALL_FUNCTION_WITH_POS_ARGS2>
100dc8c58:     	mov	x20, x0
100dc8c5c:     	ldr	x8, [x23]
100dc8c60:     	subs	x8, x8, #0x1
100dc8c64:     	str	x8, [x23]
100dc8c68:     	b.ne	0x100dc8c7c <_impl_backend$services$request_body_stream$$$function__2_copy_request_body_to_file+0x9bc>
100dc8c6c:     	ldr	x8, [x23, #0x8]
100dc8c70:     	ldr	x8, [x8, #0x30]
100dc8c74:     	mov	x0, x23
100dc8c78:     	blr	x8
100dc8c7c:     	cbz	x20, 0x100dc9ab8 <_impl_backend$services$request_body_stream$$$function__2_copy_request_body_to_file+0x17f8>
100dc8c80:     	adrp	x8, 0x1025d0000 <_Nuitka_Loader_Type+0x30>
100dc8c84:     	add	x8, x8, #0xf78
100dc8c88:     	ldr	x2, [x8, #0x10]
100dc8c8c:     	mov	x0, x24
100dc8c90:     	mov	x1, x20
100dc8c94:     	bl	0x100dcbabc <_LOOKUP_SUBSCRIPT_CONST>
100dc8c98:     	mov	x23, x0
100dc8c9c:     	ldr	x8, [x20]
100dc8ca0:     	subs	x8, x8, #0x1
100dc8ca4:     	str	x8, [x20]
100dc8ca8:     	b.ne	0x100dc8cbc <_impl_backend$services$request_body_stream$$$function__2_copy_request_body_to_file+0x9fc>
100dc8cac:     	ldr	x8, [x20, #0x8]
100dc8cb0:     	ldr	x8, [x8, #0x30]
100dc8cb4:     	mov	x0, x20
100dc8cb8:     	blr	x8
100dc8cbc:     	cbz	x23, 0x100dc9ab8 <_impl_backend$services$request_body_stream$$$function__2_copy_request_body_to_file+0x17f8>
100dc8cc0:     	adrp	x8, 0x102620000 <_mod_consts+0x1008>
100dc8cc4:     	ldr	x2, [x8, #0xdd8]
100dc8cc8:     	mov	x0, x24
100dc8ccc:     	mov	x1, x23
100dc8cd0:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
100dc8cd4:     	mov	x20, x0
100dc8cd8:     	ldr	x8, [x23]
100dc8cdc:     	subs	x8, x8, #0x1
100dc8ce0:     	str	x8, [x23]
100dc8ce4:     	b.ne	0x100dc8cf8 <_impl_backend$services$request_body_stream$$$function__2_copy_request_body_to_file+0xa38>
100dc8ce8:     	ldr	x8, [x23, #0x8]
100dc8cec:     	ldr	x8, [x8, #0x30]
100dc8cf0:     	mov	x0, x23
100dc8cf4:     	blr	x8
100dc8cf8:     	cbz	x20, 0x100dc9ab8 <_impl_backend$services$request_body_stream$$$function__2_copy_request_body_to_file+0x17f8>
100dc8cfc:     	mov	w8, #0x1d               ; =29
100dc8d00:     	str	w8, [x25, #0x28]
100dc8d04:     	mov	x0, x24
100dc8d08:     	mov	x1, x20
100dc8d0c:     	bl	0x102569fa0 <_CALL_FUNCTION_NO_ARGS>
100dc8d10:     	mov	x23, x0
100dc8d14:     	ldr	x8, [x20]
100dc8d18:     	subs	x8, x8, #0x1
100dc8d1c:     	str	x8, [x20]
100dc8d20:     	b.ne	0x100dc8d34 <_impl_backend$services$request_body_stream$$$function__2_copy_request_body_to_file+0xa74>
100dc8d24:     	ldr	x8, [x20, #0x8]
100dc8d28:     	ldr	x8, [x8, #0x30]
100dc8d2c:     	mov	x0, x20
100dc8d30:     	blr	x8
100dc8d34:     	cbz	x23, 0x100dc9ab8 <_impl_backend$services$request_body_stream$$$function__2_copy_request_body_to_file+0x17f8>
100dc8d38:     	adrp	x8, 0x102620000 <_mod_consts+0x1008>
100dc8d3c:     	ldr	x2, [x8, #0xe38]
100dc8d40:     	mov	x0, x24
100dc8d44:     	mov	x1, x23
100dc8d48:     	bl	0x10240d930 <_BUILTIN_INT2>
100dc8d4c:     	ldr	x8, [x23]
100dc8d50:     	subs	x8, x8, #0x1
100dc8d54:     	str	x8, [x23]
100dc8d58:     	mov	x20, x21
100dc8d5c:     	str	x0, [sp, #0xe8]
100dc8d60:     	b.ne	0x100dc8d78 <_impl_backend$services$request_body_stream$$$function__2_copy_request_body_to_file+0xab8>
100dc8d64:     	ldr	x8, [x23, #0x8]
100dc8d68:     	ldr	x8, [x8, #0x30]
100dc8d6c:     	mov	x0, x23
100dc8d70:     	blr	x8
100dc8d74:     	ldr	x0, [sp, #0xe8]
100dc8d78:     	cbz	x0, 0x100dc9ab8 <_impl_backend$services$request_body_stream$$$function__2_copy_request_body_to_file+0x17f8>
100dc8d7c:     	ldr	x9, [sp, #0x88]
100dc8d80:     	cbz	x9, 0x100dc8da8 <_impl_backend$services$request_body_stream$$$function__2_copy_request_body_to_file+0xae8>
100dc8d84:     	ldr	x8, [x9]
100dc8d88:     	subs	x8, x8, #0x1
100dc8d8c:     	str	x8, [x9]
100dc8d90:     	b.ne	0x100dc8da8 <_impl_backend$services$request_body_stream$$$function__2_copy_request_body_to_file+0xae8>
100dc8d94:     	ldr	x8, [x9, #0x8]
100dc8d98:     	ldr	x8, [x8, #0x30]
100dc8d9c:     	mov	x0, x9
100dc8da0:     	blr	x8
100dc8da4:     	ldr	x0, [sp, #0xe8]
100dc8da8:     	mov	x1, #0x0                ; =0
100dc8dac:     	bl	0x10243304c <_RICH_COMPARE_EQ_CBOOL_LONG_DIGIT>
100dc8db0:     	cbnz	w0, 0x100dca5a4 <_impl_backend$services$request_body_stream$$$function__2_copy_request_body_to_file+0x22e4>
100dc8db4:     	ldr	x0, [sp, #0xb0]
100dc8db8:     	cbz	x0, 0x100dca688 <_impl_backend$services$request_body_stream$$$function__2_copy_request_body_to_file+0x23c8>
100dc8dbc:     	ldr	x1, [sp, #0xe8]
100dc8dc0:     	bl	0x10242246c <_BINARY_OPERATION_ADD_OBJECT_OBJECT_LONG>
100dc8dc4:     	cbz	x0, 0x100dca6f4 <_impl_backend$services$request_body_stream$$$function__2_copy_request_body_to_file+0x2434>
100dc8dc8:     	mov	x23, x0
100dc8dcc:     	ldr	x1, [sp, #0xb8]
100dc8dd0:     	bl	0x102587508 <_RICH_COMPARE_GT_NBOOL_OBJECT_OBJECT>
100dc8dd4:     	mov	x26, x0
100dc8dd8:     	ldr	x8, [x23]
100dc8ddc:     	subs	x8, x8, #0x1
100dc8de0:     	str	x8, [x23]
100dc8de4:     	b.ne	0x100dc8df8 <_impl_backend$services$request_body_stream$$$function__2_copy_request_body_to_file+0xb38>
100dc8de8:     	ldr	x8, [x23, #0x8]
100dc8dec:     	ldr	x8, [x8, #0x30]
100dc8df0:     	mov	x0, x23
100dc8df4:     	blr	x8
100dc8df8:     	cmp	w26, #0x1
100dc8dfc:     	b.eq	0x100dca724 <_impl_backend$services$request_body_stream$$$function__2_copy_request_body_to_file+0x2464>
100dc8e00:     	cmn	w26, #0x1
100dc8e04:     	ldp	x0, x10, [sp, #0x98]
100dc8e08:     	ldr	x9, [sp, #0xe8]
100dc8e0c:     	b.eq	0x100dca778 <_impl_backend$services$request_body_stream$$$function__2_copy_request_body_to_file+0x24b8>
100dc8e10:     	ldr	x8, [x9]
100dc8e14:     	add	x8, x8, #0x1
100dc8e18:     	str	x8, [x9]
100dc8e1c:     	cbz	x0, 0x100dc8e40 <_impl_backend$services$request_body_stream$$$function__2_copy_request_body_to_file+0xb80>
100dc8e20:     	ldr	x8, [x0]
100dc8e24:     	subs	x8, x8, #0x1
100dc8e28:     	str	x8, [x0]
100dc8e2c:     	b.ne	0x100dc8e40 <_impl_backend$services$request_body_stream$$$function__2_copy_request_body_to_file+0xb80>
100dc8e30:     	ldr	x8, [x0, #0x8]
100dc8e34:     	ldr	x8, [x8, #0x30]
100dc8e38:     	blr	x8
100dc8e3c:     	ldr	x9, [sp, #0xe8]
100dc8e40:     	mov	x0, x9
100dc8e44:     	ldr	x8, [sp, #0xb0]
100dc8e48:     	str	x8, [sp, #0x90]
100dc8e4c:     	cbz	x0, 0x100dca098 <_impl_backend$services$request_body_stream$$$function__2_copy_request_body_to_file+0x1dd8>
100dc8e50:     	adrp	x8, 0x1025d0000 <_Nuitka_Loader_Type+0x30>
100dc8e54:     	add	x8, x8, #0xf78
100dc8e58:     	ldr	x1, [x8, #0x10]
100dc8e5c:     	str	x0, [sp, #0x98]
100dc8e60:     	bl	0x10243ae50 <_RICH_COMPARE_GT_OBJECT_OBJECT_LONG>
100dc8e64:     	ldr	x22, [sp, #0xa0]
100dc8e68:     	cbz	x0, 0x100dc9ef8 <_impl_backend$services$request_body_stream$$$function__2_copy_request_body_to_file+0x1c38>
100dc8e6c:     	cmp	x0, x27
100dc8e70:     	b.eq	0x100dc8f00 <_impl_backend$services$request_body_stream$$$function__2_copy_request_body_to_file+0xc40>
100dc8e74:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100dc8e78:     	ldr	x8, [x8, #0x380]
100dc8e7c:     	cmp	x0, x8
100dc8e80:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100dc8e84:     	ldr	x8, [x8, #0x388]
100dc8e88:     	ccmp	x0, x8, #0x4, ne
100dc8e8c:     	b.ne	0x100dc8e98 <_impl_backend$services$request_body_stream$$$function__2_copy_request_body_to_file+0xbd8>
100dc8e90:     	mov	w23, #0x0               ; =0
100dc8e94:     	b	0x100dc8f10 <_impl_backend$services$request_body_stream$$$function__2_copy_request_body_to_file+0xc50>
100dc8e98:     	ldr	x8, [x0, #0x8]
100dc8e9c:     	ldr	x9, [x8, #0x60]
100dc8ea0:     	cbz	x9, 0x100dc8ebc <_impl_backend$services$request_body_stream$$$function__2_copy_request_body_to_file+0xbfc>
100dc8ea4:     	ldr	x9, [x9, #0x48]
100dc8ea8:     	cbz	x9, 0x100dc8ebc <_impl_backend$services$request_body_stream$$$function__2_copy_request_body_to_file+0xbfc>
100dc8eac:     	mov	x26, x0
100dc8eb0:     	blr	x9
100dc8eb4:     	sxtw	x0, w0
100dc8eb8:     	b	0x100dc8ef0 <_impl_backend$services$request_body_stream$$$function__2_copy_request_body_to_file+0xc30>
100dc8ebc:     	ldr	x9, [x8, #0x70]
100dc8ec0:     	cbz	x9, 0x100dc8ed8 <_impl_backend$services$request_body_stream$$$function__2_copy_request_body_to_file+0xc18>
100dc8ec4:     	ldr	x9, [x9]
100dc8ec8:     	cbz	x9, 0x100dc8ed8 <_impl_backend$services$request_body_stream$$$function__2_copy_request_body_to_file+0xc18>
100dc8ecc:     	mov	x26, x0
100dc8ed0:     	blr	x9
100dc8ed4:     	b	0x100dc8ef0 <_impl_backend$services$request_body_stream$$$function__2_copy_request_body_to_file+0xc30>
100dc8ed8:     	ldr	x8, [x8, #0x68]
100dc8edc:     	cbz	x8, 0x100dc8f00 <_impl_backend$services$request_body_stream$$$function__2_copy_request_body_to_file+0xc40>
100dc8ee0:     	ldr	x8, [x8]
100dc8ee4:     	cbz	x8, 0x100dc8f00 <_impl_backend$services$request_body_stream$$$function__2_copy_request_body_to_file+0xc40>
100dc8ee8:     	mov	x26, x0
100dc8eec:     	blr	x8
100dc8ef0:     	cmp	x0, #0x0
100dc8ef4:     	b.le	0x100dc8f08 <_impl_backend$services$request_body_stream$$$function__2_copy_request_body_to_file+0xc48>
100dc8ef8:     	mov	w23, #0x1               ; =1
100dc8efc:     	b	0x100dc8f0c <_impl_backend$services$request_body_stream$$$function__2_copy_request_body_to_file+0xc4c>
100dc8f00:     	mov	w23, #0x1               ; =1
100dc8f04:     	b	0x100dc8f10 <_impl_backend$services$request_body_stream$$$function__2_copy_request_body_to_file+0xc50>
100dc8f08:     	csetm	w23, ne
100dc8f0c:     	mov	x0, x26
100dc8f10:     	ldr	x8, [x0]
100dc8f14:     	subs	x8, x8, #0x1
100dc8f18:     	str	x8, [x0]
100dc8f1c:     	b.ne	0x100dc8f2c <_impl_backend$services$request_body_stream$$$function__2_copy_request_body_to_file+0xc6c>
100dc8f20:     	ldr	x8, [x0, #0x8]
100dc8f24:     	ldr	x8, [x8, #0x30]
100dc8f28:     	blr	x8
100dc8f2c:     	cbz	w23, 0x100dc924c <_impl_backend$services$request_body_stream$$$function__2_copy_request_body_to_file+0xf8c>
100dc8f30:     	cmn	w23, #0x1
100dc8f34:     	b.eq	0x100dc9ef8 <_impl_backend$services$request_body_stream$$$function__2_copy_request_body_to_file+0x1c38>
100dc8f38:     	adrp	x8, 0x102620000 <_mod_consts+0x1008>
100dc8f3c:     	ldr	x2, [x8, #0xe10]
100dc8f40:     	mov	x0, x24
100dc8f44:     	ldr	x1, [sp, #0xf0]
100dc8f48:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
100dc8f4c:     	mov	x26, x0
100dc8f50:     	cbz	x0, 0x100dca190 <_impl_backend$services$request_body_stream$$$function__2_copy_request_body_to_file+0x1ed0>
100dc8f54:     	str	x22, [sp, #0xa0]
100dc8f58:     	adrp	x8, 0x1025d0000 <_Nuitka_Loader_Type+0x30>
100dc8f5c:     	add	x8, x8, #0xf78
100dc8f60:     	ldr	x2, [x8, #0x190]
100dc8f64:     	mov	x0, x24
100dc8f68:     	mov	x1, x26
100dc8f6c:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
100dc8f70:     	mov	x23, x0
100dc8f74:     	ldr	x8, [x26]
100dc8f78:     	subs	x8, x8, #0x1
100dc8f7c:     	str	x8, [x26]
100dc8f80:     	b.ne	0x100dc8f94 <_impl_backend$services$request_body_stream$$$function__2_copy_request_body_to_file+0xcd4>
100dc8f84:     	ldr	x8, [x26, #0x8]
100dc8f88:     	ldr	x8, [x8, #0x30]
100dc8f8c:     	mov	x0, x26
100dc8f90:     	blr	x8
100dc8f94:     	cbz	x23, 0x100dca1b8 <_impl_backend$services$request_body_stream$$$function__2_copy_request_body_to_file+0x1ef8>
100dc8f98:     	mov	x22, x23
100dc8f9c:     	adrp	x8, 0x102620000 <_mod_consts+0x1008>
100dc8fa0:     	ldr	x0, [x8, #0xe68]
100dc8fa4:     	bl	0x100dcb82c <_LOOKUP_BUILTIN>
100dc8fa8:     	mov	x1, x0
100dc8fac:     	mov	w26, #0x2a              ; =42
100dc8fb0:     	str	w26, [x25, #0x28]
100dc8fb4:     	ldr	x8, [sp, #0x98]
100dc8fb8:     	stp	x20, x8, [x29, #-0x80]
100dc8fbc:     	sub	x2, x29, #0x80
100dc8fc0:     	mov	x0, x24
100dc8fc4:     	bl	0x10256ac34 <_CALL_FUNCTION_WITH_ARGS2>
100dc8fc8:     	cbz	x0, 0x100dca1dc <_impl_backend$services$request_body_stream$$$function__2_copy_request_body_to_file+0x1f1c>
100dc8fcc:     	mov	x23, x0
100dc8fd0:     	str	w26, [x25, #0x28]
100dc8fd4:     	mov	x0, x24
100dc8fd8:     	mov	x1, x22
100dc8fdc:     	mov	x2, x23
100dc8fe0:     	bl	0x10256a528 <_CALL_FUNCTION_WITH_SINGLE_ARG>
100dc8fe4:     	mov	x26, x0
100dc8fe8:     	ldr	x8, [x22]
100dc8fec:     	subs	x8, x8, #0x1
100dc8ff0:     	str	x8, [x22]
100dc8ff4:     	b.eq	0x100dc9014 <_impl_backend$services$request_body_stream$$$function__2_copy_request_body_to_file+0xd54>
100dc8ff8:     	ldr	x8, [x23]
100dc8ffc:     	subs	x8, x8, #0x1
100dc9000:     	str	x8, [x23]
100dc9004:     	b.eq	0x100dc9034 <_impl_backend$services$request_body_stream$$$function__2_copy_request_body_to_file+0xd74>
100dc9008:     	ldr	x0, [sp, #0xa0]
100dc900c:     	cbnz	x26, 0x100dc904c <_impl_backend$services$request_body_stream$$$function__2_copy_request_body_to_file+0xd8c>
100dc9010:     	b	0x100dca22c <_impl_backend$services$request_body_stream$$$function__2_copy_request_body_to_file+0x1f6c>
100dc9014:     	ldr	x8, [x22, #0x8]
100dc9018:     	ldr	x8, [x8, #0x30]
100dc901c:     	mov	x0, x22
100dc9020:     	blr	x8
100dc9024:     	ldr	x8, [x23]
100dc9028:     	subs	x8, x8, #0x1
100dc902c:     	str	x8, [x23]
100dc9030:     	b.ne	0x100dc9008 <_impl_backend$services$request_body_stream$$$function__2_copy_request_body_to_file+0xd48>
100dc9034:     	ldr	x8, [x23, #0x8]
100dc9038:     	ldr	x8, [x8, #0x30]
100dc903c:     	mov	x0, x23
100dc9040:     	blr	x8
100dc9044:     	ldr	x0, [sp, #0xa0]
100dc9048:     	cbz	x26, 0x100dca22c <_impl_backend$services$request_body_stream$$$function__2_copy_request_body_to_file+0x1f6c>
100dc904c:     	cbz	x0, 0x100dc906c <_impl_backend$services$request_body_stream$$$function__2_copy_request_body_to_file+0xdac>
100dc9050:     	ldr	x8, [x0]
100dc9054:     	subs	x8, x8, #0x1
100dc9058:     	str	x8, [x0]
100dc905c:     	b.ne	0x100dc906c <_impl_backend$services$request_body_stream$$$function__2_copy_request_body_to_file+0xdac>
100dc9060:     	ldr	x8, [x0, #0x8]
100dc9064:     	ldr	x8, [x8, #0x30]
100dc9068:     	blr	x8
100dc906c:     	cmp	x26, x27
100dc9070:     	ldr	x23, [sp, #0xe0]
100dc9074:     	ldr	x22, [sp, #0x90]
100dc9078:     	b.eq	0x100dc90fc <_impl_backend$services$request_body_stream$$$function__2_copy_request_body_to_file+0xe3c>
100dc907c:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100dc9080:     	ldr	x8, [x8, #0x380]
100dc9084:     	cmp	x26, x8
100dc9088:     	b.eq	0x100dca830 <_impl_backend$services$request_body_stream$$$function__2_copy_request_body_to_file+0x2570>
100dc908c:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100dc9090:     	ldr	x8, [x8, #0x388]
100dc9094:     	cmp	x26, x8
100dc9098:     	b.eq	0x100dca830 <_impl_backend$services$request_body_stream$$$function__2_copy_request_body_to_file+0x2570>
100dc909c:     	ldr	x8, [x26, #0x8]
100dc90a0:     	ldr	x9, [x8, #0x60]
100dc90a4:     	cbz	x9, 0x100dc90c0 <_impl_backend$services$request_body_stream$$$function__2_copy_request_body_to_file+0xe00>
100dc90a8:     	ldr	x9, [x9, #0x48]
100dc90ac:     	cbz	x9, 0x100dc90c0 <_impl_backend$services$request_body_stream$$$function__2_copy_request_body_to_file+0xe00>
100dc90b0:     	mov	x0, x26
100dc90b4:     	blr	x9
100dc90b8:     	sxtw	x0, w0
100dc90bc:     	b	0x100dc90f4 <_impl_backend$services$request_body_stream$$$function__2_copy_request_body_to_file+0xe34>
100dc90c0:     	ldr	x9, [x8, #0x70]
100dc90c4:     	cbz	x9, 0x100dc90dc <_impl_backend$services$request_body_stream$$$function__2_copy_request_body_to_file+0xe1c>
100dc90c8:     	ldr	x9, [x9]
100dc90cc:     	cbz	x9, 0x100dc90dc <_impl_backend$services$request_body_stream$$$function__2_copy_request_body_to_file+0xe1c>
100dc90d0:     	mov	x0, x26
100dc90d4:     	blr	x9
100dc90d8:     	b	0x100dc90f4 <_impl_backend$services$request_body_stream$$$function__2_copy_request_body_to_file+0xe34>
100dc90dc:     	ldr	x8, [x8, #0x68]
100dc90e0:     	cbz	x8, 0x100dc90fc <_impl_backend$services$request_body_stream$$$function__2_copy_request_body_to_file+0xe3c>
100dc90e4:     	ldr	x8, [x8]
100dc90e8:     	cbz	x8, 0x100dc90fc <_impl_backend$services$request_body_stream$$$function__2_copy_request_body_to_file+0xe3c>
100dc90ec:     	mov	x0, x26
100dc90f0:     	blr	x8
100dc90f4:     	cmp	x0, #0x0
100dc90f8:     	b.le	0x100dca7f4 <_impl_backend$services$request_body_stream$$$function__2_copy_request_body_to_file+0x2534>
100dc90fc:     	cbz	x23, 0x100dca288 <_impl_backend$services$request_body_stream$$$function__2_copy_request_body_to_file+0x1fc8>
100dc9100:     	mov	w8, #0x2d               ; =45
100dc9104:     	str	w8, [x25, #0x28]
100dc9108:     	adrp	x8, 0x102620000 <_mod_consts+0x1008>
100dc910c:     	ldr	x2, [x8, #0xe80]
100dc9110:     	mov	x0, x24
100dc9114:     	mov	x1, x23
100dc9118:     	mov	x3, x26
100dc911c:     	bl	0x102575514 <_CALL_METHOD_WITH_SINGLE_ARG>
100dc9120:     	cbz	x0, 0x100dca464 <_impl_backend$services$request_body_stream$$$function__2_copy_request_body_to_file+0x21a4>
100dc9124:     	ldr	x8, [x0]
100dc9128:     	subs	x8, x8, #0x1
100dc912c:     	str	x8, [x0]
100dc9130:     	b.ne	0x100dc9140 <_impl_backend$services$request_body_stream$$$function__2_copy_request_body_to_file+0xe80>
100dc9134:     	ldr	x8, [x0, #0x8]
100dc9138:     	ldr	x8, [x8, #0x30]
100dc913c:     	blr	x8
100dc9140:     	cbz	x22, 0x100dca48c <_impl_backend$services$request_body_stream$$$function__2_copy_request_body_to_file+0x21cc>
100dc9144:     	stur	x22, [x29, #-0x80]
100dc9148:     	mov	x0, x24
100dc914c:     	mov	x1, x26
100dc9150:     	bl	0x10256fa2c <_BUILTIN_LEN>
100dc9154:     	cbz	x0, 0x100dc9f20 <_impl_backend$services$request_body_stream$$$function__2_copy_request_body_to_file+0x1c60>
100dc9158:     	mov	x23, x0
100dc915c:     	sub	x0, x29, #0x80
100dc9160:     	mov	x1, x23
100dc9164:     	bl	0x102579a8c <_INPLACE_OPERATION_ADD_OBJECT_LONG>
100dc9168:     	mov	x22, x0
100dc916c:     	ldr	x8, [x23]
100dc9170:     	subs	x8, x8, #0x1
100dc9174:     	str	x8, [x23]
100dc9178:     	b.ne	0x100dc918c <_impl_backend$services$request_body_stream$$$function__2_copy_request_body_to_file+0xecc>
100dc917c:     	ldr	x8, [x23, #0x8]
100dc9180:     	ldr	x8, [x8, #0x30]
100dc9184:     	mov	x0, x23
100dc9188:     	blr	x8
100dc918c:     	tbz	w22, #0x0, 0x100dc9f20 <_impl_backend$services$request_body_stream$$$function__2_copy_request_body_to_file+0x1c60>
100dc9190:     	ldur	x22, [x29, #-0x80]
100dc9194:     	ldr	x8, [sp, #0x98]
100dc9198:     	stur	x8, [x29, #-0x80]
100dc919c:     	mov	x0, x24
100dc91a0:     	mov	x1, x26
100dc91a4:     	bl	0x10256fa2c <_BUILTIN_LEN>
100dc91a8:     	cbz	x0, 0x100dc9f40 <_impl_backend$services$request_body_stream$$$function__2_copy_request_body_to_file+0x1c80>
100dc91ac:     	mov	x23, x0
100dc91b0:     	sub	x0, x29, #0x80
100dc91b4:     	mov	x1, x23
100dc91b8:     	bl	0x10257daf0 <_INPLACE_OPERATION_SUB_OBJECT_LONG>
100dc91bc:     	ldr	x8, [x23]
100dc91c0:     	subs	x8, x8, #0x1
100dc91c4:     	str	x8, [x23]
100dc91c8:     	b.ne	0x100dc91e4 <_impl_backend$services$request_body_stream$$$function__2_copy_request_body_to_file+0xf24>
100dc91cc:     	ldr	x8, [x23, #0x8]
100dc91d0:     	ldr	x8, [x8, #0x30]
100dc91d4:     	str	w0, [sp, #0xd0]
100dc91d8:     	mov	x0, x23
100dc91dc:     	blr	x8
100dc91e0:     	ldr	w0, [sp, #0xd0]
100dc91e4:     	tbz	w0, #0x0, 0x100dc9f40 <_impl_backend$services$request_body_stream$$$function__2_copy_request_body_to_file+0x1c80>
100dc91e8:     	str	x22, [sp, #0x90]
100dc91ec:     	ldur	x22, [x29, #-0x80]
100dc91f0:     	ldr	x23, [x24, #0x10]
100dc91f4:     	ldr	x8, [x23, #0x28]
100dc91f8:     	add	x8, x8, #0x160
100dc91fc:     	ldar	w8, [x8]
100dc9200:     	cbnz	w8, 0x100dc9210 <_impl_backend$services$request_body_stream$$$function__2_copy_request_body_to_file+0xf50>
100dc9204:     	add	x8, x23, #0x78
100dc9208:     	ldar	w8, [x8]
100dc920c:     	cbz	w8, 0x100dc9220 <_impl_backend$services$request_body_stream$$$function__2_copy_request_body_to_file+0xf60>
100dc9210:     	bl	0x102592f7c <dyld_stub_binder+0x102592f7c>
100dc9214:     	tbz	w0, #0x1f, 0x100dc9220 <_impl_backend$services$request_body_stream$$$function__2_copy_request_body_to_file+0xf60>
100dc9218:     	ldur	x8, [x24, #0x60]
100dc921c:     	cbnz	x8, 0x100dcacb0 <_impl_backend$services$request_body_stream$$$function__2_copy_request_body_to_file+0x29f0>
100dc9220:     	add	x8, x23, #0x68
100dc9224:     	ldar	w8, [x8]
100dc9228:     	cbz	w8, 0x100dc9238 <_impl_backend$services$request_body_stream$$$function__2_copy_request_body_to_file+0xf78>
100dc922c:     	bl	0x1025929b8 <dyld_stub_binder+0x1025929b8>
100dc9230:     	mov	x0, x24
100dc9234:     	bl	0x102592994 <dyld_stub_binder+0x102592994>
100dc9238:     	ldr	x1, [x24, #0x90]
100dc923c:     	str	x26, [sp, #0xa0]
100dc9240:     	mov	x0, x22
100dc9244:     	cbz	x1, 0x100dc8e4c <_impl_backend$services$request_body_stream$$$function__2_copy_request_body_to_file+0xb8c>
100dc9248:     	b	0x100dcb65c <_impl_backend$services$request_body_stream$$$function__2_copy_request_body_to_file+0x339c>
100dc924c:     	adrp	x8, 0x102620000 <_mod_consts+0x1008>
100dc9250:     	ldr	x2, [x8, #0xe10]
100dc9254:     	mov	x0, x24
100dc9258:     	ldr	x1, [sp, #0xf0]
100dc925c:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
100dc9260:     	cbz	x0, 0x100dcb21c <_impl_backend$services$request_body_stream$$$function__2_copy_request_body_to_file+0x2f5c>
100dc9264:     	mov	x23, x0
100dc9268:     	mov	w8, #0x30               ; =48
100dc926c:     	str	w8, [x25, #0x28]
100dc9270:     	adrp	x8, 0x1025d0000 <_Nuitka_Loader_Type+0x30>
100dc9274:     	add	x8, x8, #0xf78
100dc9278:     	ldr	x2, [x8, #0x190]
100dc927c:     	adrp	x8, 0x102620000 <_mod_consts+0x1008>
100dc9280:     	ldr	x8, [x8, #0xe88]
100dc9284:     	ldr	x3, [x8, #0x18]
100dc9288:     	mov	x0, x24
100dc928c:     	mov	x1, x23
100dc9290:     	bl	0x102575514 <_CALL_METHOD_WITH_SINGLE_ARG>
100dc9294:     	mov	x22, x0
100dc9298:     	ldr	x8, [x23]
100dc929c:     	subs	x8, x8, #0x1
100dc92a0:     	str	x8, [x23]
100dc92a4:     	b.ne	0x100dc92b8 <_impl_backend$services$request_body_stream$$$function__2_copy_request_body_to_file+0xff8>
100dc92a8:     	ldr	x8, [x23, #0x8]
100dc92ac:     	ldr	x8, [x8, #0x30]
100dc92b0:     	mov	x0, x23
100dc92b4:     	blr	x8
100dc92b8:     	cbz	x22, 0x100dcaee4 <_impl_backend$services$request_body_stream$$$function__2_copy_request_body_to_file+0x2c24>
100dc92bc:     	adrp	x8, 0x102620000 <_mod_consts+0x1008>
100dc92c0:     	ldr	x1, [x8, #0xe90]
100dc92c4:     	mov	x0, x22
100dc92c8:     	bl	0x102589e58 <_RICH_COMPARE_NE_NBOOL_OBJECT_BYTES>
100dc92cc:     	mov	x23, x0
100dc92d0:     	ldr	x8, [x22]
100dc92d4:     	subs	x8, x8, #0x1
100dc92d8:     	str	x8, [x22]
100dc92dc:     	b.ne	0x100dc92f0 <_impl_backend$services$request_body_stream$$$function__2_copy_request_body_to_file+0x1030>
100dc92e0:     	ldr	x8, [x22, #0x8]
100dc92e4:     	ldr	x8, [x8, #0x30]
100dc92e8:     	mov	x0, x22
100dc92ec:     	blr	x8
100dc92f0:     	cmp	w23, #0x1
100dc92f4:     	b.eq	0x100dcb2f8 <_impl_backend$services$request_body_stream$$$function__2_copy_request_body_to_file+0x3038>
100dc92f8:     	cmn	w23, #0x1
100dc92fc:     	b.eq	0x100dcaee4 <_impl_backend$services$request_body_stream$$$function__2_copy_request_body_to_file+0x2c24>
100dc9300:     	ldr	x24, [sp, #0xd8]
100dc9304:     	mov	x0, x24
100dc9308:     	bl	0x100dcbfc4 <_CONSIDER_THREADING>
100dc930c:     	ldr	x8, [sp, #0xe8]
100dc9310:     	str	x8, [sp, #0x88]
100dc9314:     	mov	x22, x28
100dc9318:     	ldr	x8, [sp, #0x90]
100dc931c:     	str	x8, [sp, #0xb0]
100dc9320:     	adrp	x8, 0x102620000 <_mod_consts+0x1008>
100dc9324:     	adrp	x26, 0x102620000 <_mod_consts+0x1008>
100dc9328:     	mov	w23, #0x19              ; =25
100dc932c:     	tbnz	w0, #0x0, 0x100dc8b20 <_impl_backend$services$request_body_stream$$$function__2_copy_request_body_to_file+0x860>
100dc9330:     	mov	x26, #0x0               ; =0
100dc9334:     	str	xzr, [sp, #0xc8]
100dc9338:     	ldr	q0, [x24, #0x60]
100dc933c:     	stur	q0, [x29, #-0xc0]
100dc9340:     	ldr	x8, [x24, #0x70]
100dc9344:     	stur	x8, [x29, #-0xb0]
100dc9348:     	stp	xzr, xzr, [x24, #0x68]
100dc934c:     	stur	xzr, [x24, #0x60]
100dc9350:     	mov	w1, #0x18               ; =24
100dc9354:     	b	0x100dcb240 <_impl_backend$services$request_body_stream$$$function__2_copy_request_body_to_file+0x2f80>
100dc9358:     	mov	x26, #0x0               ; =0
100dc935c:     	str	xzr, [sp, #0xd0]
100dc9360:     	mov	x0, #0x0                ; =0
100dc9364:     	str	xzr, [sp, #0xc8]
100dc9368:     	str	xzr, [sp, #0xe8]
100dc936c:     	mov	x28, #0x0               ; =0
100dc9370:     	mov	x27, #0x0               ; =0
100dc9374:     	mov	x10, #0x0               ; =0
100dc9378:     	ldr	q0, [x24, #0x60]
100dc937c:     	stur	q0, [x29, #-0xc0]
100dc9380:     	ldr	x8, [x24, #0x70]
100dc9384:     	stur	x8, [x29, #-0xb0]
100dc9388:     	stp	xzr, xzr, [x24, #0x68]
100dc938c:     	str	xzr, [x24, #0x60]
100dc9390:     	mov	w1, #0x12               ; =18
100dc9394:     	ldr	x9, [sp, #0xb8]
100dc9398:     	mov	x20, x21
100dc939c:     	mov	x24, x19
100dc93a0:     	ldur	x21, [x29, #-0xb0]
100dc93a4:     	cbz	x21, 0x100dc93f4 <_impl_backend$services$request_body_stream$$$function__2_copy_request_body_to_file+0x1134>
100dc93a8:     	ldr	x8, [x21, #0x18]
100dc93ac:     	cmp	x8, x25
100dc93b0:     	b.eq	0x100dc9468 <_impl_backend$services$request_body_stream$$$function__2_copy_request_body_to_file+0x11a8>
100dc93b4:     	mov	x23, x26
100dc93b8:     	mov	x22, x28
100dc93bc:     	mov	x28, x27
100dc93c0:     	mov	x26, x0
100dc93c4:     	mov	x19, x10
100dc93c8:     	mov	x27, x20
100dc93cc:     	mov	x20, x9
100dc93d0:     	mov	x0, x25
100dc93d4:     	bl	0x102443930 <_MAKE_TRACEBACK>
100dc93d8:     	str	x21, [x0, #0x10]
100dc93dc:     	ldr	x8, [x21]
100dc93e0:     	add	x8, x8, #0x1
100dc93e4:     	str	x8, [x21]
100dc93e8:     	ldur	x8, [x29, #-0xb0]
100dc93ec:     	cbnz	x8, 0x100dc9420 <_impl_backend$services$request_body_stream$$$function__2_copy_request_body_to_file+0x1160>
100dc93f0:     	b	0x100dc9448 <_impl_backend$services$request_body_stream$$$function__2_copy_request_body_to_file+0x1188>
100dc93f4:     	mov	x23, x26
100dc93f8:     	mov	x22, x28
100dc93fc:     	mov	x28, x27
100dc9400:     	mov	x26, x0
100dc9404:     	mov	x19, x10
100dc9408:     	mov	x27, x20
100dc940c:     	mov	x20, x9
100dc9410:     	mov	x0, x25
100dc9414:     	bl	0x102443930 <_MAKE_TRACEBACK>
100dc9418:     	ldur	x8, [x29, #-0xb0]
100dc941c:     	cbz	x8, 0x100dc9448 <_impl_backend$services$request_body_stream$$$function__2_copy_request_body_to_file+0x1188>
100dc9420:     	ldr	x9, [x8]
100dc9424:     	subs	x9, x9, #0x1
100dc9428:     	str	x9, [x8]
100dc942c:     	b.ne	0x100dc9448 <_impl_backend$services$request_body_stream$$$function__2_copy_request_body_to_file+0x1188>
100dc9430:     	ldr	x9, [x8, #0x8]
100dc9434:     	ldr	x9, [x9, #0x30]
100dc9438:     	mov	x21, x0
100dc943c:     	mov	x0, x8
100dc9440:     	blr	x9
100dc9444:     	mov	x0, x21
100dc9448:     	stur	x0, [x29, #-0xb0]
100dc944c:     	mov	x9, x20
100dc9450:     	mov	x20, x27
100dc9454:     	mov	x10, x19
100dc9458:     	mov	x0, x26
100dc945c:     	mov	x27, x28
100dc9460:     	mov	x28, x22
100dc9464:     	mov	x26, x23
100dc9468:     	str	x26, [sp, #0xb8]
100dc946c:     	ldp	x8, x11, [sp, #0xc8]
100dc9470:     	stp	x11, x26, [sp, #0x70]
100dc9474:     	mov	x26, x0
100dc9478:     	stp	x8, x0, [sp, #0x60]
100dc947c:     	ldr	x8, [sp, #0xe8]
100dc9480:     	stp	x8, xzr, [sp, #0x50]
100dc9484:     	mov	x22, x28
100dc9488:     	stp	x27, x28, [sp, #0x40]
100dc948c:     	mov	x28, x27
100dc9490:     	mov	x19, x10
100dc9494:     	stp	x20, x10, [sp, #0x30]
100dc9498:     	mov	x27, x20
100dc949c:     	mov	x20, x9
100dc94a0:     	stp	x24, x9, [sp, #0x20]
100dc94a4:     	ldr	x21, [sp, #0xc0]
100dc94a8:     	ldp	x8, x10, [sp, #0xf0]
100dc94ac:     	stp	x10, x21, [sp, #0x10]
100dc94b0:     	adrp	x1, 0x102599000 <dyld_stub_binder+0x102599000>
100dc94b4:     	add	x1, x1, #0xeab
100dc94b8:     	ldr	x9, [sp, #0xe0]
100dc94bc:     	stp	x8, x9, [sp]
100dc94c0:     	mov	x0, x25
100dc94c4:     	bl	0x102408294 <_Nuitka_Frame_AttachLocals>
100dc94c8:     	adrp	x23, 0x102620000 <_mod_consts+0x1008>
100dc94cc:     	ldr	x0, [x23, #0xdc0]
100dc94d0:     	cmp	x25, x0
100dc94d4:     	b.ne	0x100dc94f8 <_impl_backend$services$request_body_stream$$$function__2_copy_request_body_to_file+0x1238>
100dc94d8:     	ldr	x8, [x0]
100dc94dc:     	subs	x8, x8, #0x1
100dc94e0:     	str	x8, [x0]
100dc94e4:     	b.ne	0x100dc94f4 <_impl_backend$services$request_body_stream$$$function__2_copy_request_body_to_file+0x1234>
100dc94e8:     	ldr	x8, [x0, #0x8]
100dc94ec:     	ldr	x8, [x8, #0x30]
100dc94f0:     	blr	x8
100dc94f4:     	str	xzr, [x23, #0xdc0]
100dc94f8:     	ldr	x8, [sp, #0xd8]
100dc94fc:     	ldr	x8, [x8, #0x38]
100dc9500:     	ldr	x9, [x8, #0x8]
100dc9504:     	ldp	x23, x9, [x9, #0x28]
100dc9508:     	str	x9, [x8, #0x8]
100dc950c:     	mov	w8, #-0x1               ; =-1
100dc9510:     	str	w8, [x23, #0x40]
100dc9514:     	ldr	x0, [x23, #0x10]
100dc9518:     	cbz	x0, 0x100dc9530 <_impl_backend$services$request_body_stream$$$function__2_copy_request_body_to_file+0x1270>
100dc951c:     	str	xzr, [x23, #0x10]
100dc9520:     	ldr	x8, [x0]
100dc9524:     	subs	x8, x8, #0x1
100dc9528:     	str	x8, [x0]
100dc952c:     	b.eq	0x100dc98a8 <_impl_backend$services$request_body_stream$$$function__2_copy_request_body_to_file+0x15e8>
100dc9530:     	ldr	x8, [x23]
100dc9534:     	subs	x8, x8, #0x1
100dc9538:     	str	x8, [x23]
100dc953c:     	ldr	x25, [sp, #0xf0]
100dc9540:     	b.ne	0x100dc9554 <_impl_backend$services$request_body_stream$$$function__2_copy_request_body_to_file+0x1294>
100dc9544:     	ldr	x8, [x23, #0x8]
100dc9548:     	ldr	x8, [x8, #0x30]
100dc954c:     	mov	x0, x23
100dc9550:     	blr	x8
100dc9554:     	str	xzr, [x23, #0x88]
100dc9558:     	ldur	q0, [x29, #-0xc0]
100dc955c:     	str	q0, [sp, #0x100]
100dc9560:     	ldur	x8, [x29, #-0xb0]
100dc9564:     	str	x8, [sp, #0x110]
100dc9568:     	stp	xzr, xzr, [x29, #-0xc0]
100dc956c:     	stur	xzr, [x29, #-0xb0]
100dc9570:     	cbz	x20, 0x100dc9594 <_impl_backend$services$request_body_stream$$$function__2_copy_request_body_to_file+0x12d4>
100dc9574:     	ldr	x8, [x20]
100dc9578:     	subs	x8, x8, #0x1
100dc957c:     	str	x8, [x20]
100dc9580:     	b.ne	0x100dc9594 <_impl_backend$services$request_body_stream$$$function__2_copy_request_body_to_file+0x12d4>
100dc9584:     	ldr	x8, [x20, #0x8]
100dc9588:     	ldr	x8, [x8, #0x30]
100dc958c:     	mov	x0, x20
100dc9590:     	blr	x8
100dc9594:     	ldr	x23, [sp, #0xe0]
100dc9598:     	cbz	x27, 0x100dc95bc <_impl_backend$services$request_body_stream$$$function__2_copy_request_body_to_file+0x12fc>
100dc959c:     	ldr	x8, [x27]
100dc95a0:     	subs	x8, x8, #0x1
100dc95a4:     	str	x8, [x27]
100dc95a8:     	b.ne	0x100dc95bc <_impl_backend$services$request_body_stream$$$function__2_copy_request_body_to_file+0x12fc>
100dc95ac:     	ldr	x8, [x27, #0x8]
100dc95b0:     	ldr	x8, [x8, #0x30]
100dc95b4:     	mov	x0, x27
100dc95b8:     	blr	x8
100dc95bc:     	cbz	x19, 0x100dc95e0 <_impl_backend$services$request_body_stream$$$function__2_copy_request_body_to_file+0x1320>
100dc95c0:     	ldr	x8, [x19]
100dc95c4:     	subs	x8, x8, #0x1
100dc95c8:     	str	x8, [x19]
100dc95cc:     	b.ne	0x100dc95e0 <_impl_backend$services$request_body_stream$$$function__2_copy_request_body_to_file+0x1320>
100dc95d0:     	ldr	x8, [x19, #0x8]
100dc95d4:     	ldr	x8, [x8, #0x30]
100dc95d8:     	mov	x0, x19
100dc95dc:     	blr	x8
100dc95e0:     	mov	x19, x24
100dc95e4:     	cbz	x28, 0x100dc9608 <_impl_backend$services$request_body_stream$$$function__2_copy_request_body_to_file+0x1348>
100dc95e8:     	ldr	x8, [x28]
100dc95ec:     	subs	x8, x8, #0x1
100dc95f0:     	str	x8, [x28]
100dc95f4:     	b.ne	0x100dc9608 <_impl_backend$services$request_body_stream$$$function__2_copy_request_body_to_file+0x1348>
100dc95f8:     	ldr	x8, [x28, #0x8]
100dc95fc:     	ldr	x8, [x8, #0x30]
100dc9600:     	mov	x0, x28
100dc9604:     	blr	x8
100dc9608:     	ldr	x24, [sp, #0xd8]
100dc960c:     	cbz	x22, 0x100dc9630 <_impl_backend$services$request_body_stream$$$function__2_copy_request_body_to_file+0x1370>
100dc9610:     	ldr	x8, [x22]
100dc9614:     	subs	x8, x8, #0x1
100dc9618:     	str	x8, [x22]
100dc961c:     	b.ne	0x100dc9630 <_impl_backend$services$request_body_stream$$$function__2_copy_request_body_to_file+0x1370>
100dc9620:     	ldr	x8, [x22, #0x8]
100dc9624:     	ldr	x8, [x8, #0x30]
100dc9628:     	mov	x0, x22
100dc962c:     	blr	x8
100dc9630:     	ldr	x22, [sp, #0xf8]
100dc9634:     	ldr	x0, [sp, #0xe8]
100dc9638:     	ldr	x20, [sp, #0xc8]
100dc963c:     	cbz	x0, 0x100dc965c <_impl_backend$services$request_body_stream$$$function__2_copy_request_body_to_file+0x139c>
100dc9640:     	ldr	x8, [x0]
100dc9644:     	subs	x8, x8, #0x1
100dc9648:     	str	x8, [x0]
100dc964c:     	b.ne	0x100dc965c <_impl_backend$services$request_body_stream$$$function__2_copy_request_body_to_file+0x139c>
100dc9650:     	ldr	x8, [x0, #0x8]
100dc9654:     	ldr	x8, [x8, #0x30]
100dc9658:     	blr	x8
100dc965c:     	cbz	x20, 0x100dc9680 <_impl_backend$services$request_body_stream$$$function__2_copy_request_body_to_file+0x13c0>
100dc9660:     	ldr	x8, [x20]
100dc9664:     	subs	x8, x8, #0x1
100dc9668:     	str	x8, [x20]
100dc966c:     	b.ne	0x100dc9680 <_impl_backend$services$request_body_stream$$$function__2_copy_request_body_to_file+0x13c0>
100dc9670:     	ldr	x8, [x20, #0x8]
100dc9674:     	ldr	x8, [x8, #0x30]
100dc9678:     	mov	x0, x20
100dc967c:     	blr	x8
100dc9680:     	cbz	x26, 0x100dc96a4 <_impl_backend$services$request_body_stream$$$function__2_copy_request_body_to_file+0x13e4>
100dc9684:     	ldr	x8, [x26]
100dc9688:     	subs	x8, x8, #0x1
100dc968c:     	str	x8, [x26]
100dc9690:     	b.ne	0x100dc96a4 <_impl_backend$services$request_body_stream$$$function__2_copy_request_body_to_file+0x13e4>
100dc9694:     	ldr	x8, [x26, #0x8]
100dc9698:     	ldr	x8, [x8, #0x30]
100dc969c:     	mov	x0, x26
100dc96a0:     	blr	x8
100dc96a4:     	ldr	x20, [sp, #0xb8]
100dc96a8:     	ldr	x0, [sp, #0xd0]
100dc96ac:     	cbz	x0, 0x100dc96cc <_impl_backend$services$request_body_stream$$$function__2_copy_request_body_to_file+0x140c>
100dc96b0:     	ldr	x8, [x0]
100dc96b4:     	subs	x8, x8, #0x1
100dc96b8:     	str	x8, [x0]
100dc96bc:     	b.ne	0x100dc96cc <_impl_backend$services$request_body_stream$$$function__2_copy_request_body_to_file+0x140c>
100dc96c0:     	ldr	x8, [x0, #0x8]
100dc96c4:     	ldr	x8, [x8, #0x30]
100dc96c8:     	blr	x8
100dc96cc:     	cbz	x20, 0x100dc96f0 <_impl_backend$services$request_body_stream$$$function__2_copy_request_body_to_file+0x1430>
100dc96d0:     	ldr	x8, [x20]
100dc96d4:     	subs	x8, x8, #0x1
100dc96d8:     	str	x8, [x20]
100dc96dc:     	b.ne	0x100dc96f0 <_impl_backend$services$request_body_stream$$$function__2_copy_request_body_to_file+0x1430>
100dc96e0:     	ldr	x8, [x20, #0x8]
100dc96e4:     	ldr	x8, [x8, #0x30]
100dc96e8:     	mov	x0, x20
100dc96ec:     	blr	x8
100dc96f0:     	ldr	q0, [sp, #0x100]
100dc96f4:     	stur	q0, [x29, #-0xc0]
100dc96f8:     	ldr	x8, [sp, #0x110]
100dc96fc:     	stur	x8, [x29, #-0xb0]
100dc9700:     	ldr	x8, [x25]
100dc9704:     	subs	x8, x8, #0x1
100dc9708:     	str	x8, [x25]
100dc970c:     	b.eq	0x100dc9814 <_impl_backend$services$request_body_stream$$$function__2_copy_request_body_to_file+0x1554>
100dc9710:     	ldr	x8, [x23]
100dc9714:     	subs	x8, x8, #0x1
100dc9718:     	str	x8, [x23]
100dc971c:     	b.eq	0x100dc9834 <_impl_backend$services$request_body_stream$$$function__2_copy_request_body_to_file+0x1574>
100dc9720:     	ldr	x8, [x22]
100dc9724:     	subs	x8, x8, #0x1
100dc9728:     	str	x8, [x22]
100dc972c:     	b.eq	0x100dc9854 <_impl_backend$services$request_body_stream$$$function__2_copy_request_body_to_file+0x1594>
100dc9730:     	ldr	x8, [x21]
100dc9734:     	subs	x8, x8, #0x1
100dc9738:     	str	x8, [x21]
100dc973c:     	b.eq	0x100dc9874 <_impl_backend$services$request_body_stream$$$function__2_copy_request_body_to_file+0x15b4>
100dc9740:     	ldr	x8, [x19]
100dc9744:     	subs	x8, x8, #0x1
100dc9748:     	str	x8, [x19]
100dc974c:     	b.eq	0x100dc9894 <_impl_backend$services$request_body_stream$$$function__2_copy_request_body_to_file+0x15d4>
100dc9750:     	ldur	x8, [x29, #-0xb0]
100dc9754:     	ldp	x0, x20, [x24, #0x60]
100dc9758:     	ldr	x19, [x24, #0x70]
100dc975c:     	ldur	q0, [x29, #-0xc0]
100dc9760:     	str	q0, [x24, #0x60]
100dc9764:     	str	x8, [x24, #0x70]
100dc9768:     	cbz	x0, 0x100dc9788 <_impl_backend$services$request_body_stream$$$function__2_copy_request_body_to_file+0x14c8>
100dc976c:     	ldr	x8, [x0]
100dc9770:     	subs	x8, x8, #0x1
100dc9774:     	str	x8, [x0]
100dc9778:     	b.ne	0x100dc9788 <_impl_backend$services$request_body_stream$$$function__2_copy_request_body_to_file+0x14c8>
100dc977c:     	ldr	x8, [x0, #0x8]
100dc9780:     	ldr	x8, [x8, #0x30]
100dc9784:     	blr	x8
100dc9788:     	cbz	x20, 0x100dc97ac <_impl_backend$services$request_body_stream$$$function__2_copy_request_body_to_file+0x14ec>
100dc978c:     	ldr	x8, [x20]
100dc9790:     	subs	x8, x8, #0x1
100dc9794:     	str	x8, [x20]
100dc9798:     	b.ne	0x100dc97ac <_impl_backend$services$request_body_stream$$$function__2_copy_request_body_to_file+0x14ec>
100dc979c:     	ldr	x8, [x20, #0x8]
100dc97a0:     	ldr	x8, [x8, #0x30]
100dc97a4:     	mov	x0, x20
100dc97a8:     	blr	x8
100dc97ac:     	mov	x0, #0x0                ; =0
100dc97b0:     	cbz	x19, 0x100dc97dc <_impl_backend$services$request_body_stream$$$function__2_copy_request_body_to_file+0x151c>
100dc97b4:     	ldr	x8, [x19]
100dc97b8:     	subs	x8, x8, #0x1
100dc97bc:     	str	x8, [x19]
100dc97c0:     	b.ne	0x100dc97dc <_impl_backend$services$request_body_stream$$$function__2_copy_request_body_to_file+0x151c>
100dc97c4:     	ldr	x8, [x19, #0x8]
100dc97c8:     	ldr	x8, [x8, #0x30]
100dc97cc:     	mov	x20, x0
100dc97d0:     	mov	x0, x19
100dc97d4:     	blr	x8
100dc97d8:     	mov	x0, x20
100dc97dc:     	ldur	x8, [x29, #-0x60]
100dc97e0:     	adrp	x9, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100dc97e4:     	ldr	x9, [x9, #0x10]
100dc97e8:     	ldr	x9, [x9]
100dc97ec:     	cmp	x9, x8
100dc97f0:     	b.ne	0x100dcb514 <_impl_backend$services$request_body_stream$$$function__2_copy_request_body_to_file+0x3254>
100dc97f4:     	add	sp, sp, #0x1b0
100dc97f8:     	ldp	x29, x30, [sp, #0x50]
100dc97fc:     	ldp	x20, x19, [sp, #0x40]
100dc9800:     	ldp	x22, x21, [sp, #0x30]
100dc9804:     	ldp	x24, x23, [sp, #0x20]
100dc9808:     	ldp	x26, x25, [sp, #0x10]
100dc980c:     	ldp	x28, x27, [sp], #0x60
100dc9810:     	ret
100dc9814:     	ldr	x8, [x25, #0x8]
100dc9818:     	ldr	x8, [x8, #0x30]
100dc981c:     	mov	x0, x25
100dc9820:     	blr	x8
100dc9824:     	ldr	x8, [x23]
100dc9828:     	subs	x8, x8, #0x1
100dc982c:     	str	x8, [x23]
100dc9830:     	b.ne	0x100dc9720 <_impl_backend$services$request_body_stream$$$function__2_copy_request_body_to_file+0x1460>
100dc9834:     	ldr	x8, [x23, #0x8]
100dc9838:     	ldr	x8, [x8, #0x30]
100dc983c:     	mov	x0, x23
100dc9840:     	blr	x8
100dc9844:     	ldr	x8, [x22]
100dc9848:     	subs	x8, x8, #0x1
100dc984c:     	str	x8, [x22]
100dc9850:     	b.ne	0x100dc9730 <_impl_backend$services$request_body_stream$$$function__2_copy_request_body_to_file+0x1470>
100dc9854:     	ldr	x8, [x22, #0x8]
100dc9858:     	ldr	x8, [x8, #0x30]
100dc985c:     	mov	x0, x22
100dc9860:     	blr	x8
100dc9864:     	ldr	x8, [x21]
100dc9868:     	subs	x8, x8, #0x1
100dc986c:     	str	x8, [x21]
100dc9870:     	b.ne	0x100dc9740 <_impl_backend$services$request_body_stream$$$function__2_copy_request_body_to_file+0x1480>
100dc9874:     	ldr	x8, [x21, #0x8]
100dc9878:     	ldr	x8, [x8, #0x30]
100dc987c:     	mov	x0, x21
100dc9880:     	blr	x8
100dc9884:     	ldr	x8, [x19]
100dc9888:     	subs	x8, x8, #0x1
100dc988c:     	str	x8, [x19]
100dc9890:     	b.ne	0x100dc9750 <_impl_backend$services$request_body_stream$$$function__2_copy_request_body_to_file+0x1490>
100dc9894:     	ldr	x8, [x19, #0x8]
100dc9898:     	ldr	x8, [x8, #0x30]
100dc989c:     	mov	x0, x19
100dc98a0:     	blr	x8
100dc98a4:     	b	0x100dc9750 <_impl_backend$services$request_body_stream$$$function__2_copy_request_body_to_file+0x1490>
100dc98a8:     	ldr	x8, [x0, #0x8]
100dc98ac:     	ldr	x8, [x8, #0x30]
100dc98b0:     	blr	x8
100dc98b4:     	ldr	x8, [x23]
100dc98b8:     	subs	x8, x8, #0x1
100dc98bc:     	str	x8, [x23]
100dc98c0:     	ldr	x25, [sp, #0xf0]
100dc98c4:     	b.ne	0x100dc9554 <_impl_backend$services$request_body_stream$$$function__2_copy_request_body_to_file+0x1294>
100dc98c8:     	b	0x100dc9544 <_impl_backend$services$request_body_stream$$$function__2_copy_request_body_to_file+0x1284>
100dc98cc:     	mov	x26, #0x0               ; =0
100dc98d0:     	str	xzr, [sp, #0xd0]
100dc98d4:     	b	0x100dc9364 <_impl_backend$services$request_body_stream$$$function__2_copy_request_body_to_file+0x10a4>
100dc98d8:     	mov	x26, #0x0               ; =0
100dc98dc:     	stp	xzr, xzr, [sp, #0xc8]
100dc98e0:     	mov	x0, #0x0                ; =0
100dc98e4:     	str	xzr, [sp, #0xe8]
100dc98e8:     	mov	x28, #0x0               ; =0
100dc98ec:     	ldr	q0, [x24, #0x60]
100dc98f0:     	stur	q0, [x29, #-0xc0]
100dc98f4:     	ldr	x8, [x24, #0x70]
100dc98f8:     	stur	x8, [x29, #-0xb0]
100dc98fc:     	stp	xzr, xzr, [x24, #0x68]
100dc9900:     	str	xzr, [x24, #0x60]
100dc9904:     	mov	w1, #0x17               ; =23
100dc9908:     	b	0x100dc9a6c <_impl_backend$services$request_body_stream$$$function__2_copy_request_body_to_file+0x17ac>
100dc990c:     	ldr	x2, [x23, #0xdf0]
100dc9910:     	mov	x0, x24
100dc9914:     	ldr	x1, [sp, #0xf0]
100dc9918:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
100dc991c:     	ldr	x28, [sp, #0xc0]
100dc9920:     	cbz	x0, 0x100dc9a78 <_impl_backend$services$request_body_stream$$$function__2_copy_request_body_to_file+0x17b8>
100dc9924:     	mov	x20, x0
100dc9928:     	adrp	x8, 0x1025d0000 <_Nuitka_Loader_Type+0x30>
100dc992c:     	add	x8, x8, #0xf78
100dc9930:     	ldr	x2, [x8, #0x160]
100dc9934:     	mov	x0, x24
100dc9938:     	mov	x1, x20
100dc993c:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
100dc9940:     	mov	x23, x0
100dc9944:     	ldr	x8, [x20]
100dc9948:     	subs	x8, x8, #0x1
100dc994c:     	str	x8, [x20]
100dc9950:     	b.ne	0x100dc9964 <_impl_backend$services$request_body_stream$$$function__2_copy_request_body_to_file+0x16a4>
100dc9954:     	ldr	x8, [x20, #0x8]
100dc9958:     	ldr	x8, [x8, #0x30]
100dc995c:     	mov	x0, x20
100dc9960:     	blr	x8
100dc9964:     	ldr	x27, [sp, #0xb0]
100dc9968:     	cbz	x23, 0x100dc9ca0 <_impl_backend$services$request_body_stream$$$function__2_copy_request_body_to_file+0x19e0>
100dc996c:     	mov	w8, #0x35               ; =53
100dc9970:     	str	w8, [x25, #0x28]
100dc9974:     	adrp	x8, 0x102620000 <_mod_consts+0x1008>
100dc9978:     	ldr	x2, [x8, #0xe98]
100dc997c:     	mov	x0, x24
100dc9980:     	mov	x1, x23
100dc9984:     	bl	0x1025700ec <_CALL_FUNCTION_WITH_POS_ARGS2>
100dc9988:     	mov	x20, x0
100dc998c:     	ldr	x8, [x23]
100dc9990:     	subs	x8, x8, #0x1
100dc9994:     	str	x8, [x23]
100dc9998:     	b.ne	0x100dc99ac <_impl_backend$services$request_body_stream$$$function__2_copy_request_body_to_file+0x16ec>
100dc999c:     	ldr	x8, [x23, #0x8]
100dc99a0:     	ldr	x8, [x8, #0x30]
100dc99a4:     	mov	x0, x23
100dc99a8:     	blr	x8
100dc99ac:     	cbz	x20, 0x100dc9ca0 <_impl_backend$services$request_body_stream$$$function__2_copy_request_body_to_file+0x19e0>
100dc99b0:     	mov	x0, x20
100dc99b4:     	bl	0x100dc8200 <_CHECK_IF_TRUE>
100dc99b8:     	cmp	w0, #0x1
100dc99bc:     	b.eq	0x100dc9c1c <_impl_backend$services$request_body_stream$$$function__2_copy_request_body_to_file+0x195c>
100dc99c0:     	cmn	w0, #0x1
100dc99c4:     	b.ne	0x100dc9be4 <_impl_backend$services$request_body_stream$$$function__2_copy_request_body_to_file+0x1924>
100dc99c8:     	ldr	q0, [x24, #0x60]
100dc99cc:     	stur	q0, [x29, #-0xc0]
100dc99d0:     	ldr	x8, [x24, #0x70]
100dc99d4:     	stur	x8, [x29, #-0xb0]
100dc99d8:     	stp	xzr, xzr, [x24, #0x68]
100dc99dc:     	str	xzr, [x24, #0x60]
100dc99e0:     	ldr	x8, [x20]
100dc99e4:     	subs	x8, x8, #0x1
100dc99e8:     	str	x8, [x20]
100dc99ec:     	b.ne	0x100dc9cb8 <_impl_backend$services$request_body_stream$$$function__2_copy_request_body_to_file+0x19f8>
100dc99f0:     	ldr	x8, [x20, #0x8]
100dc99f4:     	ldr	x8, [x8, #0x30]
100dc99f8:     	mov	x0, x20
100dc99fc:     	blr	x8
100dc9a00:     	b	0x100dc9cb8 <_impl_backend$services$request_body_stream$$$function__2_copy_request_body_to_file+0x19f8>
100dc9a04:     	adrp	x8, 0x102620000 <_mod_consts+0x1008>
100dc9a08:     	ldr	x2, [x8, #0xe08]
100dc9a0c:     	sub	x1, x29, #0xc0
100dc9a10:     	mov	x0, x24
100dc9a14:     	bl	0x10240f32c <_FORMAT_UNBOUND_LOCAL_ERROR>
100dc9a18:     	ldur	x8, [x29, #-0xc0]
100dc9a1c:     	adrp	x9, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100dc9a20:     	ldr	x9, [x9, #0x388]
100dc9a24:     	cmp	x8, x9
100dc9a28:     	b.eq	0x100dc9a48 <_impl_backend$services$request_body_stream$$$function__2_copy_request_body_to_file+0x1788>
100dc9a2c:     	cbz	x8, 0x100dc9a48 <_impl_backend$services$request_body_stream$$$function__2_copy_request_body_to_file+0x1788>
100dc9a30:     	sub	x8, x29, #0xc0
100dc9a34:     	sub	x1, x29, #0xc0
100dc9a38:     	orr	x2, x8, #0x8
100dc9a3c:     	add	x3, x8, #0x10
100dc9a40:     	mov	x0, x24
100dc9a44:     	bl	0x10240f500 <_Nuitka_Err_NormalizeException>
100dc9a48:     	ldur	x1, [x29, #-0xb8]
100dc9a4c:     	ldr	x0, [x24, #0x140]
100dc9a50:     	bl	0x100dcb8c8 <_CHAIN_EXCEPTION>
100dc9a54:     	mov	x26, #0x0               ; =0
100dc9a58:     	stp	xzr, xzr, [sp, #0xc8]
100dc9a5c:     	mov	x0, #0x0                ; =0
100dc9a60:     	str	xzr, [sp, #0xe8]
100dc9a64:     	mov	x28, #0x0               ; =0
100dc9a68:     	mov	w1, #0x19               ; =25
100dc9a6c:     	ldr	x9, [sp, #0xb8]
100dc9a70:     	ldp	x10, x27, [sp, #0xa8]
100dc9a74:     	b	0x100dc939c <_impl_backend$services$request_body_stream$$$function__2_copy_request_body_to_file+0x10dc>
100dc9a78:     	ldr	q0, [x24, #0x60]
100dc9a7c:     	stur	q0, [x29, #-0xc0]
100dc9a80:     	ldr	x8, [x24, #0x70]
100dc9a84:     	stur	x8, [x29, #-0xb0]
100dc9a88:     	stp	xzr, xzr, [x24, #0x68]
100dc9a8c:     	str	xzr, [x24, #0x60]
100dc9a90:     	ldr	x27, [sp, #0xb0]
100dc9a94:     	b	0x100dc9cb8 <_impl_backend$services$request_body_stream$$$function__2_copy_request_body_to_file+0x19f8>
100dc9a98:     	sub	x3, x29, #0x80
100dc9a9c:     	mov	x0, x22
100dc9aa0:     	mov	x1, x20
100dc9aa4:     	bl	0x10256bc04 <_Nuitka_PyDictLookup>
100dc9aa8:     	ldur	x8, [x29, #-0x80]
100dc9aac:     	ldr	x22, [sp, #0xf8]
100dc9ab0:     	cbnz	x8, 0x100dc8454 <_impl_backend$services$request_body_stream$$$function__2_copy_request_body_to_file+0x194>
100dc9ab4:     	bl	0x1024bfc24 <_impl_backend$services$request_body_stream$$$function__2_copy_request_body_to_file.cold.2>
100dc9ab8:     	ldp	x9, x8, [x24, #0x60]
100dc9abc:     	stp	x9, x8, [x29, #-0xc0]
100dc9ac0:     	ldr	x23, [sp, #0xc0]
100dc9ac4:     	ldr	x27, [sp, #0xb0]
100dc9ac8:     	ldr	x9, [x24, #0x70]
100dc9acc:     	stp	xzr, xzr, [x24, #0x68]
100dc9ad0:     	stur	xzr, [x24, #0x60]
100dc9ad4:     	stur	x9, [x29, #-0x70]
100dc9ad8:     	ldur	q0, [x29, #-0xc0]
100dc9adc:     	stur	q0, [x29, #-0x80]
100dc9ae0:     	stp	xzr, xzr, [x29, #-0xb8]
100dc9ae4:     	stur	xzr, [x29, #-0xc0]
100dc9ae8:     	ldr	x26, [x24, #0x140]
100dc9aec:     	cbz	x26, 0x100dc9afc <_impl_backend$services$request_body_stream$$$function__2_copy_request_body_to_file+0x183c>
100dc9af0:     	ldr	x8, [x26]
100dc9af4:     	add	x8, x8, #0x1
100dc9af8:     	str	x8, [x26]
100dc9afc:     	ldur	x20, [x29, #-0x70]
100dc9b00:     	mov	x0, x25
100dc9b04:     	mov	w1, #0x1d               ; =29
100dc9b08:     	bl	0x102443930 <_MAKE_TRACEBACK>
100dc9b0c:     	cbz	x20, 0x100dc9b20 <_impl_backend$services$request_body_stream$$$function__2_copy_request_body_to_file+0x1860>
100dc9b10:     	str	x20, [x0, #0x10]
100dc9b14:     	ldr	x8, [x20]
100dc9b18:     	add	x8, x8, #0x1
100dc9b1c:     	str	x8, [x20]
100dc9b20:     	ldur	x8, [x29, #-0x70]
100dc9b24:     	cbz	x8, 0x100dc9b50 <_impl_backend$services$request_body_stream$$$function__2_copy_request_body_to_file+0x1890>
100dc9b28:     	ldr	x9, [x8]
100dc9b2c:     	subs	x9, x9, #0x1
100dc9b30:     	str	x9, [x8]
100dc9b34:     	b.ne	0x100dc9b50 <_impl_backend$services$request_body_stream$$$function__2_copy_request_body_to_file+0x1890>
100dc9b38:     	ldr	x9, [x8, #0x8]
100dc9b3c:     	ldr	x9, [x9, #0x30]
100dc9b40:     	mov	x20, x0
100dc9b44:     	mov	x0, x8
100dc9b48:     	blr	x9
100dc9b4c:     	mov	x0, x20
100dc9b50:     	stur	x0, [x29, #-0x70]
100dc9b54:     	sub	x1, x29, #0x80
100dc9b58:     	mov	x0, x24
100dc9b5c:     	bl	0x100dcbd50 <_PUBLISH_CURRENT_EXCEPTION>
100dc9b60:     	ldr	x8, [x24, #0x140]
100dc9b64:     	ldr	x1, [x8, #0x8]
100dc9b68:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100dc9b6c:     	ldr	x8, [x8, #0xe0]
100dc9b70:     	ldr	x2, [x8]
100dc9b74:     	mov	x0, x24
100dc9b78:     	bl	0x100dcbe90 <_EXCEPTION_MATCH_BOOL>
100dc9b7c:     	cbz	w0, 0x100dc9fa0 <_impl_backend$services$request_body_stream$$$function__2_copy_request_body_to_file+0x1ce0>
100dc9b80:     	ldr	x20, [x24, #0x140]
100dc9b84:     	ldr	x8, [x20]
100dc9b88:     	add	x8, x8, #0x1
100dc9b8c:     	str	x8, [x20]
100dc9b90:     	bl	0x100dcb998 <_module_var_accessor_backend$services$request_body_stream$_stream_error>
100dc9b94:     	cbz	x0, 0x100dcb75c <_impl_backend$services$request_body_stream$$$function__2_copy_request_body_to_file+0x349c>
100dc9b98:     	mov	x1, x0
100dc9b9c:     	adrp	x8, 0x102620000 <_mod_consts+0x1008>
100dc9ba0:     	ldr	x8, [x8, #0xe40]
100dc9ba4:     	mov	w9, #0x1f               ; =31
100dc9ba8:     	str	w9, [x25, #0x28]
100dc9bac:     	stp	x23, x8, [x29, #-0xa0]
100dc9bb0:     	sub	x2, x29, #0xa0
100dc9bb4:     	mov	x0, x24
100dc9bb8:     	bl	0x10256ac34 <_CALL_FUNCTION_WITH_ARGS2>
100dc9bbc:     	cbz	x0, 0x100dca38c <_impl_backend$services$request_body_stream$$$function__2_copy_request_body_to_file+0x20cc>
100dc9bc0:     	stur	x0, [x29, #-0xc0]
100dc9bc4:     	ldr	x8, [x20]
100dc9bc8:     	add	x8, x8, #0x1
100dc9bcc:     	str	x8, [x20]
100dc9bd0:     	sub	x1, x29, #0xc0
100dc9bd4:     	mov	x0, x24
100dc9bd8:     	mov	x2, x20
100dc9bdc:     	bl	0x102414308 <_RAISE_EXCEPTION_WITH_CAUSE>
100dc9be0:     	b	0x100dca3a4 <_impl_backend$services$request_body_stream$$$function__2_copy_request_body_to_file+0x20e4>
100dc9be4:     	ldr	x8, [x20]
100dc9be8:     	subs	x8, x8, #0x1
100dc9bec:     	str	x8, [x20]
100dc9bf0:     	b.ne	0x100dc9c04 <_impl_backend$services$request_body_stream$$$function__2_copy_request_body_to_file+0x1944>
100dc9bf4:     	ldr	x8, [x20, #0x8]
100dc9bf8:     	ldr	x8, [x8, #0x30]
100dc9bfc:     	mov	x0, x20
100dc9c00:     	blr	x8
100dc9c04:     	adrp	x8, 0x1025d0000 <_Nuitka_Loader_Type+0x30>
100dc9c08:     	add	x8, x8, #0xf78
100dc9c0c:     	ldr	x20, [x8, #0x10]
100dc9c10:     	ldr	x8, [x20]
100dc9c14:     	add	x8, x8, #0x1
100dc9c18:     	str	x8, [x20]
100dc9c1c:     	mov	x0, x20
100dc9c20:     	bl	0x102592bbc <dyld_stub_binder+0x102592bbc>
100dc9c24:     	mov	x26, x0
100dc9c28:     	ldr	x8, [x20]
100dc9c2c:     	subs	x8, x8, #0x1
100dc9c30:     	str	x8, [x20]
100dc9c34:     	b.ne	0x100dc9c48 <_impl_backend$services$request_body_stream$$$function__2_copy_request_body_to_file+0x1988>
100dc9c38:     	ldr	x8, [x20, #0x8]
100dc9c3c:     	ldr	x8, [x8, #0x30]
100dc9c40:     	mov	x0, x20
100dc9c44:     	blr	x8
100dc9c48:     	cbz	x26, 0x100dc9ca0 <_impl_backend$services$request_body_stream$$$function__2_copy_request_body_to_file+0x19e0>
100dc9c4c:     	adrp	x8, 0x1025d0000 <_Nuitka_Loader_Type+0x30>
100dc9c50:     	add	x8, x8, #0xf78
100dc9c54:     	ldr	x1, [x8, #0x10]
100dc9c58:     	mov	x0, x26
100dc9c5c:     	bl	0x1025817cc <_RICH_COMPARE_LE_NBOOL_OBJECT_LONG>
100dc9c60:     	cmp	w0, #0x1
100dc9c64:     	b.eq	0x100dc9fec <_impl_backend$services$request_body_stream$$$function__2_copy_request_body_to_file+0x1d2c>
100dc9c68:     	cmn	w0, #0x1
100dc9c6c:     	b.ne	0x100dca040 <_impl_backend$services$request_body_stream$$$function__2_copy_request_body_to_file+0x1d80>
100dc9c70:     	stp	xzr, xzr, [sp, #0xc8]
100dc9c74:     	mov	x0, #0x0                ; =0
100dc9c78:     	str	xzr, [sp, #0xe8]
100dc9c7c:     	mov	x28, #0x0               ; =0
100dc9c80:     	ldr	q0, [x24, #0x60]
100dc9c84:     	stur	q0, [x29, #-0xc0]
100dc9c88:     	ldr	x8, [x24, #0x70]
100dc9c8c:     	stur	x8, [x29, #-0xb0]
100dc9c90:     	stp	xzr, xzr, [x24, #0x68]
100dc9c94:     	str	xzr, [x24, #0x60]
100dc9c98:     	mov	w1, #0x38               ; =56
100dc9c9c:     	b	0x100dca180 <_impl_backend$services$request_body_stream$$$function__2_copy_request_body_to_file+0x1ec0>
100dc9ca0:     	ldr	q0, [x24, #0x60]
100dc9ca4:     	stur	q0, [x29, #-0xc0]
100dc9ca8:     	ldr	x8, [x24, #0x70]
100dc9cac:     	stur	x8, [x29, #-0xb0]
100dc9cb0:     	stp	xzr, xzr, [x24, #0x68]
100dc9cb4:     	str	xzr, [x24, #0x60]
100dc9cb8:     	ldur	q0, [x29, #-0xc0]
100dc9cbc:     	stur	q0, [x29, #-0x80]
100dc9cc0:     	ldur	x8, [x29, #-0xb0]
100dc9cc4:     	stur	x8, [x29, #-0x70]
100dc9cc8:     	stp	xzr, xzr, [x29, #-0xb8]
100dc9ccc:     	stur	xzr, [x29, #-0xc0]
100dc9cd0:     	ldr	x26, [x24, #0x140]
100dc9cd4:     	cbz	x26, 0x100dc9ce4 <_impl_backend$services$request_body_stream$$$function__2_copy_request_body_to_file+0x1a24>
100dc9cd8:     	ldr	x8, [x26]
100dc9cdc:     	add	x8, x8, #0x1
100dc9ce0:     	str	x8, [x26]
100dc9ce4:     	ldur	x20, [x29, #-0x70]
100dc9ce8:     	mov	x0, x25
100dc9cec:     	mov	w1, #0x35               ; =53
100dc9cf0:     	bl	0x102443930 <_MAKE_TRACEBACK>
100dc9cf4:     	cbz	x20, 0x100dc9d08 <_impl_backend$services$request_body_stream$$$function__2_copy_request_body_to_file+0x1a48>
100dc9cf8:     	str	x20, [x0, #0x10]
100dc9cfc:     	ldr	x8, [x20]
100dc9d00:     	add	x8, x8, #0x1
100dc9d04:     	str	x8, [x20]
100dc9d08:     	ldur	x8, [x29, #-0x70]
100dc9d0c:     	cbz	x8, 0x100dc9d38 <_impl_backend$services$request_body_stream$$$function__2_copy_request_body_to_file+0x1a78>
100dc9d10:     	ldr	x9, [x8]
100dc9d14:     	subs	x9, x9, #0x1
100dc9d18:     	str	x9, [x8]
100dc9d1c:     	b.ne	0x100dc9d38 <_impl_backend$services$request_body_stream$$$function__2_copy_request_body_to_file+0x1a78>
100dc9d20:     	ldr	x9, [x8, #0x8]
100dc9d24:     	ldr	x9, [x9, #0x30]
100dc9d28:     	mov	x20, x0
100dc9d2c:     	mov	x0, x8
100dc9d30:     	blr	x9
100dc9d34:     	mov	x0, x20
100dc9d38:     	stur	x0, [x29, #-0x70]
100dc9d3c:     	sub	x1, x29, #0x80
100dc9d40:     	mov	x0, x24
100dc9d44:     	bl	0x100dcbd50 <_PUBLISH_CURRENT_EXCEPTION>
100dc9d48:     	ldr	x8, [x24, #0x140]
100dc9d4c:     	ldr	x1, [x8, #0x8]
100dc9d50:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100dc9d54:     	ldr	x8, [x8, #0xe0]
100dc9d58:     	ldr	x2, [x8]
100dc9d5c:     	mov	x0, x24
100dc9d60:     	bl	0x100dcbe90 <_EXCEPTION_MATCH_BOOL>
100dc9d64:     	cbz	w0, 0x100dc9dcc <_impl_backend$services$request_body_stream$$$function__2_copy_request_body_to_file+0x1b0c>
100dc9d68:     	ldr	x20, [x24, #0x140]
100dc9d6c:     	ldr	x8, [x20]
100dc9d70:     	add	x8, x8, #0x1
100dc9d74:     	str	x8, [x20]
100dc9d78:     	bl	0x100dcb998 <_module_var_accessor_backend$services$request_body_stream$_stream_error>
100dc9d7c:     	cbz	x0, 0x100dcb678 <_impl_backend$services$request_body_stream$$$function__2_copy_request_body_to_file+0x33b8>
100dc9d80:     	mov	x1, x0
100dc9d84:     	adrp	x8, 0x102620000 <_mod_consts+0x1008>
100dc9d88:     	ldr	x8, [x8, #0xea0]
100dc9d8c:     	mov	w9, #0x37               ; =55
100dc9d90:     	str	w9, [x25, #0x28]
100dc9d94:     	stp	x28, x8, [x29, #-0xa0]
100dc9d98:     	sub	x2, x29, #0xa0
100dc9d9c:     	mov	x0, x24
100dc9da0:     	bl	0x10256ac34 <_CALL_FUNCTION_WITH_ARGS2>
100dc9da4:     	cbz	x0, 0x100dc9e04 <_impl_backend$services$request_body_stream$$$function__2_copy_request_body_to_file+0x1b44>
100dc9da8:     	stur	x0, [x29, #-0xc0]
100dc9dac:     	ldr	x8, [x20]
100dc9db0:     	add	x8, x8, #0x1
100dc9db4:     	str	x8, [x20]
100dc9db8:     	sub	x1, x29, #0xc0
100dc9dbc:     	mov	x0, x24
100dc9dc0:     	mov	x2, x20
100dc9dc4:     	bl	0x102414308 <_RAISE_EXCEPTION_WITH_CAUSE>
100dc9dc8:     	b	0x100dc9e1c <_impl_backend$services$request_body_stream$$$function__2_copy_request_body_to_file+0x1b5c>
100dc9dcc:     	sub	x1, x29, #0xc0
100dc9dd0:     	mov	x0, x24
100dc9dd4:     	bl	0x10241475c <_RERAISE_EXCEPTION>
100dc9dd8:     	tbz	w0, #0x0, 0x100dcb700 <_impl_backend$services$request_body_stream$$$function__2_copy_request_body_to_file+0x3440>
100dc9ddc:     	mov	w1, #0x0                ; =0
100dc9de0:     	mov	x20, x21
100dc9de4:     	ldur	x8, [x29, #-0xb0]
100dc9de8:     	cbz	x8, 0x100dc9e6c <_impl_backend$services$request_body_stream$$$function__2_copy_request_body_to_file+0x1bac>
100dc9dec:     	ldr	x9, [x8, #0x18]
100dc9df0:     	cmp	x9, x25
100dc9df4:     	b.ne	0x100dc9e6c <_impl_backend$services$request_body_stream$$$function__2_copy_request_body_to_file+0x1bac>
100dc9df8:     	ldr	w8, [x8, #0x24]
100dc9dfc:     	str	w8, [x25, #0x28]
100dc9e00:     	b	0x100dc9e6c <_impl_backend$services$request_body_stream$$$function__2_copy_request_body_to_file+0x1bac>
100dc9e04:     	ldr	q0, [x24, #0x60]
100dc9e08:     	stur	q0, [x29, #-0xc0]
100dc9e0c:     	ldr	x8, [x24, #0x70]
100dc9e10:     	stur	x8, [x29, #-0xb0]
100dc9e14:     	stp	xzr, xzr, [x24, #0x68]
100dc9e18:     	str	xzr, [x24, #0x60]
100dc9e1c:     	ldur	q0, [x29, #-0xc0]
100dc9e20:     	stur	q0, [x29, #-0xa0]
100dc9e24:     	ldur	x8, [x29, #-0xb0]
100dc9e28:     	stur	x8, [x29, #-0x90]
100dc9e2c:     	stp	xzr, xzr, [x29, #-0xb8]
100dc9e30:     	stur	xzr, [x29, #-0xc0]
100dc9e34:     	ldr	x8, [x20]
100dc9e38:     	subs	x8, x8, #0x1
100dc9e3c:     	str	x8, [x20]
100dc9e40:     	b.ne	0x100dc9e54 <_impl_backend$services$request_body_stream$$$function__2_copy_request_body_to_file+0x1b94>
100dc9e44:     	ldr	x8, [x20, #0x8]
100dc9e48:     	ldr	x8, [x8, #0x30]
100dc9e4c:     	mov	x0, x20
100dc9e50:     	blr	x8
100dc9e54:     	ldur	q0, [x29, #-0xa0]
100dc9e58:     	stur	q0, [x29, #-0xc0]
100dc9e5c:     	ldur	x8, [x29, #-0x90]
100dc9e60:     	stur	x8, [x29, #-0xb0]
100dc9e64:     	mov	w1, #0x37               ; =55
100dc9e68:     	mov	x20, x21
100dc9e6c:     	ldur	q0, [x29, #-0xc0]
100dc9e70:     	stur	q0, [x29, #-0xe0]
100dc9e74:     	ldur	x8, [x29, #-0xb0]
100dc9e78:     	stur	x8, [x29, #-0xd0]
100dc9e7c:     	stp	xzr, xzr, [x29, #-0xb8]
100dc9e80:     	stur	xzr, [x29, #-0xc0]
100dc9e84:     	ldr	x0, [x24, #0x140]
100dc9e88:     	str	x26, [x24, #0x140]
100dc9e8c:     	cbz	x0, 0x100dc9eb4 <_impl_backend$services$request_body_stream$$$function__2_copy_request_body_to_file+0x1bf4>
100dc9e90:     	ldr	x8, [x0]
100dc9e94:     	subs	x8, x8, #0x1
100dc9e98:     	str	x8, [x0]
100dc9e9c:     	b.ne	0x100dc9eb4 <_impl_backend$services$request_body_stream$$$function__2_copy_request_body_to_file+0x1bf4>
100dc9ea0:     	ldr	x8, [x0, #0x8]
100dc9ea4:     	ldr	x8, [x8, #0x30]
100dc9ea8:     	mov	x21, x1
100dc9eac:     	blr	x8
100dc9eb0:     	mov	x1, x21
100dc9eb4:     	mov	x26, #0x0               ; =0
100dc9eb8:     	stp	xzr, xzr, [sp, #0xc8]
100dc9ebc:     	mov	x0, #0x0                ; =0
100dc9ec0:     	str	xzr, [sp, #0xe8]
100dc9ec4:     	mov	x28, #0x0               ; =0
100dc9ec8:     	ldur	q0, [x29, #-0xe0]
100dc9ecc:     	stur	q0, [x29, #-0xc0]
100dc9ed0:     	ldur	x8, [x29, #-0xd0]
100dc9ed4:     	stur	x8, [x29, #-0xb0]
100dc9ed8:     	ldr	x9, [sp, #0xb8]
100dc9edc:     	ldr	x10, [sp, #0xa8]
100dc9ee0:     	b	0x100dc939c <_impl_backend$services$request_body_stream$$$function__2_copy_request_body_to_file+0x10dc>
100dc9ee4:     	sub	x3, x29, #0x80
100dc9ee8:     	bl	0x10256bc04 <_Nuitka_PyDictLookup>
100dc9eec:     	ldur	x8, [x29, #-0x80]
100dc9ef0:     	cbnz	x8, 0x100dc85d4 <_impl_backend$services$request_body_stream$$$function__2_copy_request_body_to_file+0x314>
100dc9ef4:     	bl	0x1024bfc14 <_impl_backend$services$request_body_stream$$$function__2_copy_request_body_to_file.cold.1>
100dc9ef8:     	mov	x26, #0x0               ; =0
100dc9efc:     	str	xzr, [sp, #0xc8]
100dc9f00:     	ldr	q0, [x24, #0x60]
100dc9f04:     	stur	q0, [x29, #-0xc0]
100dc9f08:     	ldr	x8, [x24, #0x70]
100dc9f0c:     	stur	x8, [x29, #-0xb0]
100dc9f10:     	stp	xzr, xzr, [x24, #0x68]
100dc9f14:     	stur	xzr, [x24, #0x60]
100dc9f18:     	mov	w1, #0x29               ; =41
100dc9f1c:     	b	0x100dca1b0 <_impl_backend$services$request_body_stream$$$function__2_copy_request_body_to_file+0x1ef0>
100dc9f20:     	str	x26, [sp, #0xd0]
100dc9f24:     	ldr	q0, [x24, #0x60]
100dc9f28:     	stur	q0, [x29, #-0xc0]
100dc9f2c:     	ldr	x8, [x24, #0x70]
100dc9f30:     	stur	x8, [x29, #-0xb0]
100dc9f34:     	stp	xzr, xzr, [x24, #0x68]
100dc9f38:     	stur	xzr, [x24, #0x60]
100dc9f3c:     	b	0x100dca590 <_impl_backend$services$request_body_stream$$$function__2_copy_request_body_to_file+0x22d0>
100dc9f40:     	stp	xzr, x26, [sp, #0xc8]
100dc9f44:     	mov	x26, #0x0               ; =0
100dc9f48:     	ldr	q0, [x24, #0x60]
100dc9f4c:     	stur	q0, [x29, #-0xc0]
100dc9f50:     	ldr	x8, [x24, #0x70]
100dc9f54:     	stur	x8, [x29, #-0xb0]
100dc9f58:     	stp	xzr, xzr, [x24, #0x68]
100dc9f5c:     	stur	xzr, [x24, #0x60]
100dc9f60:     	mov	w1, #0x2f               ; =47
100dc9f64:     	b	0x100dca81c <_impl_backend$services$request_body_stream$$$function__2_copy_request_body_to_file+0x255c>
100dc9f68:     	mov	x26, #0x0               ; =0
100dc9f6c:     	ldr	q0, [x24, #0x60]
100dc9f70:     	stur	q0, [x29, #-0xc0]
100dc9f74:     	ldr	x8, [x24, #0x70]
100dc9f78:     	stur	x8, [x29, #-0xb0]
100dc9f7c:     	stp	xzr, xzr, [x24, #0x68]
100dc9f80:     	stur	xzr, [x24, #0x60]
100dc9f84:     	mov	w1, #0x19               ; =25
100dc9f88:     	ldr	x8, [sp, #0xa0]
100dc9f8c:     	stp	xzr, x8, [sp, #0xc8]
100dc9f90:     	ldr	x8, [sp, #0x88]
100dc9f94:     	str	x8, [sp, #0xe8]
100dc9f98:     	mov	x28, x22
100dc9f9c:     	b	0x100dcad5c <_impl_backend$services$request_body_stream$$$function__2_copy_request_body_to_file+0x2a9c>
100dc9fa0:     	ldr	x23, [sp, #0xa0]
100dc9fa4:     	sub	x1, x29, #0xc0
100dc9fa8:     	mov	x20, x24
100dc9fac:     	mov	x0, x24
100dc9fb0:     	bl	0x10241475c <_RERAISE_EXCEPTION>
100dc9fb4:     	tbz	w0, #0x0, 0x100dcb774 <_impl_backend$services$request_body_stream$$$function__2_copy_request_body_to_file+0x34b4>
100dc9fb8:     	mov	w1, #0x0                ; =0
100dc9fbc:     	ldur	x8, [x29, #-0xb0]
100dc9fc0:     	cbz	x8, 0x100dc9fd8 <_impl_backend$services$request_body_stream$$$function__2_copy_request_body_to_file+0x1d18>
100dc9fc4:     	ldr	x9, [x8, #0x18]
100dc9fc8:     	cmp	x9, x25
100dc9fcc:     	b.ne	0x100dc9fd8 <_impl_backend$services$request_body_stream$$$function__2_copy_request_body_to_file+0x1d18>
100dc9fd0:     	ldr	w8, [x8, #0x24]
100dc9fd4:     	str	w8, [x25, #0x28]
100dc9fd8:     	ldr	x27, [sp, #0xb0]
100dc9fdc:     	mov	x24, x20
100dc9fe0:     	mov	x22, x23
100dc9fe4:     	ldr	x23, [sp, #0x88]
100dc9fe8:     	b	0x100dca3f8 <_impl_backend$services$request_body_stream$$$function__2_copy_request_body_to_file+0x2138>
100dc9fec:     	bl	0x100dcb998 <_module_var_accessor_backend$services$request_body_stream$_stream_error>
100dc9ff0:     	cbz	x0, 0x100dcb784 <_impl_backend$services$request_body_stream$$$function__2_copy_request_body_to_file+0x34c4>
100dc9ff4:     	mov	x1, x0
100dc9ff8:     	adrp	x8, 0x102620000 <_mod_consts+0x1008>
100dc9ffc:     	ldr	x8, [x8, #0xea0]
100dca000:     	mov	w9, #0x39               ; =57
100dca004:     	str	w9, [x25, #0x28]
100dca008:     	stp	x28, x8, [x29, #-0x80]
100dca00c:     	sub	x2, x29, #0x80
100dca010:     	mov	x0, x24
100dca014:     	bl	0x10256ac34 <_CALL_FUNCTION_WITH_ARGS2>
100dca018:     	cbz	x0, 0x100dca7a0 <_impl_backend$services$request_body_stream$$$function__2_copy_request_body_to_file+0x24e0>
100dca01c:     	stur	x0, [x29, #-0xc0]
100dca020:     	sub	x1, x29, #0xc0
100dca024:     	mov	x0, x24
100dca028:     	bl	0x102413e7c <_RAISE_EXCEPTION_WITH_TYPE>
100dca02c:     	stp	xzr, xzr, [sp, #0xc8]
100dca030:     	mov	x0, #0x0                ; =0
100dca034:     	str	xzr, [sp, #0xe8]
100dca038:     	mov	x28, #0x0               ; =0
100dca03c:     	b	0x100dca7c4 <_impl_backend$services$request_body_stream$$$function__2_copy_request_body_to_file+0x2504>
100dca040:     	str	x19, [sp, #0x90]
100dca044:     	mov	x24, x26
100dca048:     	mov	x0, x26
100dca04c:     	ldr	x1, [sp, #0xb8]
100dca050:     	bl	0x102587508 <_RICH_COMPARE_GT_NBOOL_OBJECT_OBJECT>
100dca054:     	cmp	w0, #0x1
100dca058:     	b.eq	0x100dca884 <_impl_backend$services$request_body_stream$$$function__2_copy_request_body_to_file+0x25c4>
100dca05c:     	cmn	w0, #0x1
100dca060:     	b.ne	0x100dca8dc <_impl_backend$services$request_body_stream$$$function__2_copy_request_body_to_file+0x261c>
100dca064:     	stp	xzr, xzr, [sp, #0xc8]
100dca068:     	mov	x0, #0x0                ; =0
100dca06c:     	str	xzr, [sp, #0xe8]
100dca070:     	mov	x28, #0x0               ; =0
100dca074:     	ldr	x9, [sp, #0xd8]
100dca078:     	ldr	q0, [x9, #0x60]
100dca07c:     	stur	q0, [x29, #-0xc0]
100dca080:     	ldr	x8, [x9, #0x70]
100dca084:     	stur	x8, [x29, #-0xb0]
100dca088:     	stp	xzr, xzr, [x9, #0x68]
100dca08c:     	str	xzr, [x9, #0x60]
100dca090:     	mov	w1, #0x3a               ; =58
100dca094:     	b	0x100dcae08 <_impl_backend$services$request_body_stream$$$function__2_copy_request_body_to_file+0x2b48>
100dca098:     	adrp	x8, 0x102620000 <_mod_consts+0x1008>
100dca09c:     	ldr	x2, [x8, #0xe60]
100dca0a0:     	sub	x20, x29, #0xc0
100dca0a4:     	sub	x1, x29, #0xc0
100dca0a8:     	mov	x0, x24
100dca0ac:     	bl	0x10240f32c <_FORMAT_UNBOUND_LOCAL_ERROR>
100dca0b0:     	ldur	x8, [x29, #-0xc0]
100dca0b4:     	adrp	x9, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100dca0b8:     	ldr	x9, [x9, #0x388]
100dca0bc:     	cmp	x8, x9
100dca0c0:     	ccmp	x8, #0x0, #0x4, ne
100dca0c4:     	b.eq	0x100dca0dc <_impl_backend$services$request_body_stream$$$function__2_copy_request_body_to_file+0x1e1c>
100dca0c8:     	sub	x1, x29, #0xc0
100dca0cc:     	orr	x2, x20, #0x8
100dca0d0:     	add	x3, x20, #0x10
100dca0d4:     	mov	x0, x24
100dca0d8:     	bl	0x10240f500 <_Nuitka_Err_NormalizeException>
100dca0dc:     	ldur	x22, [x29, #-0xb8]
100dca0e0:     	ldr	x23, [x24, #0x140]
100dca0e4:     	cmp	x23, x22
100dca0e8:     	ccmp	x23, #0x0, #0x4, ne
100dca0ec:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100dca0f0:     	ldr	x8, [x8, #0x388]
100dca0f4:     	ccmp	x23, x8, #0x4, ne
100dca0f8:     	b.eq	0x100dca168 <_impl_backend$services$request_body_stream$$$function__2_copy_request_body_to_file+0x1ea8>
100dca0fc:     	mov	x0, x23
100dca100:     	mov	x8, x0
100dca104:     	ldr	x0, [x0, #0x30]
100dca108:     	cbz	x0, 0x100dca134 <_impl_backend$services$request_body_stream$$$function__2_copy_request_body_to_file+0x1e74>
100dca10c:     	cmp	x0, x22
100dca110:     	b.ne	0x100dca100 <_impl_backend$services$request_body_stream$$$function__2_copy_request_body_to_file+0x1e40>
100dca114:     	str	xzr, [x8, #0x30]
100dca118:     	ldr	x8, [x0]
100dca11c:     	subs	x8, x8, #0x1
100dca120:     	str	x8, [x0]
100dca124:     	b.ne	0x100dca134 <_impl_backend$services$request_body_stream$$$function__2_copy_request_body_to_file+0x1e74>
100dca128:     	ldr	x8, [x0, #0x8]
100dca12c:     	ldr	x8, [x8, #0x30]
100dca130:     	blr	x8
100dca134:     	ldr	x8, [x23]
100dca138:     	add	x8, x8, #0x1
100dca13c:     	str	x8, [x23]
100dca140:     	ldr	x0, [x22, #0x30]
100dca144:     	str	x23, [x22, #0x30]
100dca148:     	cbz	x0, 0x100dcacf0 <_impl_backend$services$request_body_stream$$$function__2_copy_request_body_to_file+0x2a30>
100dca14c:     	ldr	x8, [x0]
100dca150:     	subs	x8, x8, #0x1
100dca154:     	str	x8, [x0]
100dca158:     	b.ne	0x100dca168 <_impl_backend$services$request_body_stream$$$function__2_copy_request_body_to_file+0x1ea8>
100dca15c:     	ldr	x8, [x0, #0x8]
100dca160:     	ldr	x8, [x8, #0x30]
100dca164:     	blr	x8
100dca168:     	mov	x26, #0x0               ; =0
100dca16c:     	mov	x0, #0x0                ; =0
100dca170:     	mov	w1, #0x29               ; =41
100dca174:     	ldr	x8, [sp, #0xa0]
100dca178:     	stp	xzr, x8, [sp, #0xc8]
100dca17c:     	ldr	x27, [sp, #0x90]
100dca180:     	ldr	x9, [sp, #0xb8]
100dca184:     	mov	x20, x21
100dca188:     	ldr	x10, [sp, #0xa8]
100dca18c:     	b	0x100dc939c <_impl_backend$services$request_body_stream$$$function__2_copy_request_body_to_file+0x10dc>
100dca190:     	str	xzr, [sp, #0xc8]
100dca194:     	ldr	q0, [x24, #0x60]
100dca198:     	stur	q0, [x29, #-0xc0]
100dca19c:     	ldr	x8, [x24, #0x70]
100dca1a0:     	stur	x8, [x29, #-0xb0]
100dca1a4:     	stp	xzr, xzr, [x24, #0x68]
100dca1a8:     	stur	xzr, [x24, #0x60]
100dca1ac:     	mov	w1, #0x2a               ; =42
100dca1b0:     	str	x22, [sp, #0xd0]
100dca1b4:     	b	0x100dca59c <_impl_backend$services$request_body_stream$$$function__2_copy_request_body_to_file+0x22dc>
100dca1b8:     	mov	x26, #0x0               ; =0
100dca1bc:     	str	xzr, [sp, #0xc8]
100dca1c0:     	ldr	q0, [x24, #0x60]
100dca1c4:     	stur	q0, [x29, #-0xc0]
100dca1c8:     	ldr	x8, [x24, #0x70]
100dca1cc:     	stur	x8, [x29, #-0xb0]
100dca1d0:     	stp	xzr, xzr, [x24, #0x68]
100dca1d4:     	stur	xzr, [x24, #0x60]
100dca1d8:     	b	0x100dca21c <_impl_backend$services$request_body_stream$$$function__2_copy_request_body_to_file+0x1f5c>
100dca1dc:     	ldr	q0, [x24, #0x60]
100dca1e0:     	stur	q0, [x29, #-0xc0]
100dca1e4:     	ldr	x8, [x24, #0x70]
100dca1e8:     	stur	x8, [x29, #-0xb0]
100dca1ec:     	stp	xzr, xzr, [x24, #0x68]
100dca1f0:     	stur	xzr, [x24, #0x60]
100dca1f4:     	ldr	x8, [x22]
100dca1f8:     	subs	x8, x8, #0x1
100dca1fc:     	str	x8, [x22]
100dca200:     	b.ne	0x100dca214 <_impl_backend$services$request_body_stream$$$function__2_copy_request_body_to_file+0x1f54>
100dca204:     	ldr	x8, [x22, #0x8]
100dca208:     	ldr	x8, [x8, #0x30]
100dca20c:     	mov	x0, x22
100dca210:     	blr	x8
100dca214:     	mov	x26, #0x0               ; =0
100dca218:     	str	xzr, [sp, #0xc8]
100dca21c:     	mov	w1, #0x2a               ; =42
100dca220:     	ldr	x8, [sp, #0xa0]
100dca224:     	str	x8, [sp, #0xd0]
100dca228:     	b	0x100dca59c <_impl_backend$services$request_body_stream$$$function__2_copy_request_body_to_file+0x22dc>
100dca22c:     	stp	xzr, x0, [sp, #0xc8]
100dca230:     	ldr	q0, [x24, #0x60]
100dca234:     	stur	q0, [x29, #-0xc0]
100dca238:     	ldr	x8, [x24, #0x70]
100dca23c:     	stur	x8, [x29, #-0xb0]
100dca240:     	stp	xzr, xzr, [x24, #0x68]
100dca244:     	stur	xzr, [x24, #0x60]
100dca248:     	mov	w1, #0x2a               ; =42
100dca24c:     	b	0x100dca59c <_impl_backend$services$request_body_stream$$$function__2_copy_request_body_to_file+0x22dc>
100dca250:     	adrp	x8, 0x102620000 <_mod_consts+0x1008>
100dca254:     	ldr	x2, [x8, #0xde8]
100dca258:     	sub	x1, x29, #0xc0
100dca25c:     	mov	x0, x24
100dca260:     	bl	0x10256ea78 <_RAISE_CURRENT_EXCEPTION_NAME_ERROR>
100dca264:     	mov	x26, #0x0               ; =0
100dca268:     	stp	xzr, xzr, [sp, #0xc8]
100dca26c:     	mov	x0, #0x0                ; =0
100dca270:     	str	xzr, [sp, #0xe8]
100dca274:     	mov	x28, #0x0               ; =0
100dca278:     	mov	x27, #0x0               ; =0
100dca27c:     	mov	x10, #0x0               ; =0
100dca280:     	mov	x20, #0x0               ; =0
100dca284:     	b	0x100dc88a0 <_impl_backend$services$request_body_stream$$$function__2_copy_request_body_to_file+0x5e0>
100dca288:     	str	x26, [sp, #0xd0]
100dca28c:     	mov	x22, x28
100dca290:     	adrp	x8, 0x102620000 <_mod_consts+0x1008>
100dca294:     	ldr	x2, [x8, #0xe78]
100dca298:     	sub	x1, x29, #0xc0
100dca29c:     	mov	x0, x24
100dca2a0:     	bl	0x10240f32c <_FORMAT_UNBOUND_LOCAL_ERROR>
100dca2a4:     	ldur	x8, [x29, #-0xc0]
100dca2a8:     	adrp	x9, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100dca2ac:     	ldr	x9, [x9, #0x388]
100dca2b0:     	cmp	x8, x9
100dca2b4:     	b.eq	0x100dca2d4 <_impl_backend$services$request_body_stream$$$function__2_copy_request_body_to_file+0x2014>
100dca2b8:     	cbz	x8, 0x100dca2d4 <_impl_backend$services$request_body_stream$$$function__2_copy_request_body_to_file+0x2014>
100dca2bc:     	sub	x8, x29, #0xc0
100dca2c0:     	sub	x1, x29, #0xc0
100dca2c4:     	orr	x2, x8, #0x8
100dca2c8:     	add	x3, x8, #0x10
100dca2cc:     	mov	x0, x24
100dca2d0:     	bl	0x10240f500 <_Nuitka_Err_NormalizeException>
100dca2d4:     	mov	x26, #0x0               ; =0
100dca2d8:     	ldur	x28, [x29, #-0xb8]
100dca2dc:     	ldr	x20, [x24, #0x140]
100dca2e0:     	cmp	x20, x28
100dca2e4:     	b.eq	0x100dca7d4 <_impl_backend$services$request_body_stream$$$function__2_copy_request_body_to_file+0x2514>
100dca2e8:     	cbz	x20, 0x100dca7d4 <_impl_backend$services$request_body_stream$$$function__2_copy_request_body_to_file+0x2514>
100dca2ec:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100dca2f0:     	ldr	x8, [x8, #0x388]
100dca2f4:     	cmp	x20, x8
100dca2f8:     	b.eq	0x100dca7d4 <_impl_backend$services$request_body_stream$$$function__2_copy_request_body_to_file+0x2514>
100dca2fc:     	mov	x0, x20
100dca300:     	mov	x8, x0
100dca304:     	ldr	x0, [x0, #0x30]
100dca308:     	cbz	x0, 0x100dca334 <_impl_backend$services$request_body_stream$$$function__2_copy_request_body_to_file+0x2074>
100dca30c:     	cmp	x0, x28
100dca310:     	b.ne	0x100dca300 <_impl_backend$services$request_body_stream$$$function__2_copy_request_body_to_file+0x2040>
100dca314:     	str	xzr, [x8, #0x30]
100dca318:     	ldr	x8, [x0]
100dca31c:     	subs	x8, x8, #0x1
100dca320:     	str	x8, [x0]
100dca324:     	b.ne	0x100dca334 <_impl_backend$services$request_body_stream$$$function__2_copy_request_body_to_file+0x2074>
100dca328:     	ldr	x8, [x0, #0x8]
100dca32c:     	ldr	x8, [x8, #0x30]
100dca330:     	blr	x8
100dca334:     	ldr	x8, [x20]
100dca338:     	add	x8, x8, #0x1
100dca33c:     	str	x8, [x20]
100dca340:     	ldr	x0, [x28, #0x30]
100dca344:     	str	x20, [x28, #0x30]
100dca348:     	cbz	x0, 0x100dca368 <_impl_backend$services$request_body_stream$$$function__2_copy_request_body_to_file+0x20a8>
100dca34c:     	ldr	x8, [x0]
100dca350:     	subs	x8, x8, #0x1
100dca354:     	str	x8, [x0]
100dca358:     	b.ne	0x100dca368 <_impl_backend$services$request_body_stream$$$function__2_copy_request_body_to_file+0x20a8>
100dca35c:     	ldr	x8, [x0, #0x8]
100dca360:     	ldr	x8, [x8, #0x30]
100dca364:     	blr	x8
100dca368:     	mov	x26, #0x0               ; =0
100dca36c:     	str	xzr, [sp, #0xc8]
100dca370:     	mov	w1, #0x2d               ; =45
100dca374:     	ldr	x0, [sp, #0xe8]
100dca378:     	ldp	x27, x9, [sp, #0xb0]
100dca37c:     	mov	x20, x21
100dca380:     	ldr	x10, [sp, #0xa8]
100dca384:     	mov	x28, x22
100dca388:     	b	0x100dc939c <_impl_backend$services$request_body_stream$$$function__2_copy_request_body_to_file+0x10dc>
100dca38c:     	ldr	q0, [x24, #0x60]
100dca390:     	stur	q0, [x29, #-0xc0]
100dca394:     	ldr	x8, [x24, #0x70]
100dca398:     	stur	x8, [x29, #-0xb0]
100dca39c:     	stp	xzr, xzr, [x24, #0x68]
100dca3a0:     	stur	xzr, [x24, #0x60]
100dca3a4:     	ldr	x23, [sp, #0x88]
100dca3a8:     	ldr	x22, [sp, #0xa0]
100dca3ac:     	ldur	q0, [x29, #-0xc0]
100dca3b0:     	stur	q0, [x29, #-0xa0]
100dca3b4:     	ldur	x8, [x29, #-0xb0]
100dca3b8:     	stur	x8, [x29, #-0x90]
100dca3bc:     	stp	xzr, xzr, [x29, #-0xb8]
100dca3c0:     	stur	xzr, [x29, #-0xc0]
100dca3c4:     	ldr	x8, [x20]
100dca3c8:     	subs	x8, x8, #0x1
100dca3cc:     	str	x8, [x20]
100dca3d0:     	b.ne	0x100dca3e4 <_impl_backend$services$request_body_stream$$$function__2_copy_request_body_to_file+0x2124>
100dca3d4:     	ldr	x8, [x20, #0x8]
100dca3d8:     	ldr	x8, [x8, #0x30]
100dca3dc:     	mov	x0, x20
100dca3e0:     	blr	x8
100dca3e4:     	ldur	q0, [x29, #-0xa0]
100dca3e8:     	stur	q0, [x29, #-0xc0]
100dca3ec:     	ldur	x8, [x29, #-0x90]
100dca3f0:     	stur	x8, [x29, #-0xb0]
100dca3f4:     	mov	w1, #0x1f               ; =31
100dca3f8:     	ldur	q0, [x29, #-0xc0]
100dca3fc:     	stur	q0, [x29, #-0xe0]
100dca400:     	ldur	x8, [x29, #-0xb0]
100dca404:     	stur	x8, [x29, #-0xd0]
100dca408:     	stp	xzr, xzr, [x29, #-0xb8]
100dca40c:     	stur	xzr, [x29, #-0xc0]
100dca410:     	ldr	x0, [x24, #0x140]
100dca414:     	str	x26, [x24, #0x140]
100dca418:     	mov	x20, x21
100dca41c:     	cbz	x0, 0x100dca444 <_impl_backend$services$request_body_stream$$$function__2_copy_request_body_to_file+0x2184>
100dca420:     	ldr	x8, [x0]
100dca424:     	subs	x8, x8, #0x1
100dca428:     	str	x8, [x0]
100dca42c:     	b.ne	0x100dca444 <_impl_backend$services$request_body_stream$$$function__2_copy_request_body_to_file+0x2184>
100dca430:     	ldr	x8, [x0, #0x8]
100dca434:     	ldr	x8, [x8, #0x30]
100dca438:     	mov	x21, x1
100dca43c:     	blr	x8
100dca440:     	mov	x1, x21
100dca444:     	mov	x26, #0x0               ; =0
100dca448:     	stp	xzr, x22, [sp, #0xc8]
100dca44c:     	ldur	q0, [x29, #-0xe0]
100dca450:     	stur	q0, [x29, #-0xc0]
100dca454:     	ldur	x8, [x29, #-0xd0]
100dca458:     	stur	x8, [x29, #-0xb0]
100dca45c:     	str	x23, [sp, #0xe8]
100dca460:     	b	0x100dca820 <_impl_backend$services$request_body_stream$$$function__2_copy_request_body_to_file+0x2560>
100dca464:     	stp	xzr, x26, [sp, #0xc8]
100dca468:     	mov	x26, #0x0               ; =0
100dca46c:     	ldr	q0, [x24, #0x60]
100dca470:     	stur	q0, [x29, #-0xc0]
100dca474:     	ldr	x8, [x24, #0x70]
100dca478:     	stur	x8, [x29, #-0xb0]
100dca47c:     	stp	xzr, xzr, [x24, #0x68]
100dca480:     	stur	xzr, [x24, #0x60]
100dca484:     	mov	w1, #0x2d               ; =45
100dca488:     	b	0x100dca81c <_impl_backend$services$request_body_stream$$$function__2_copy_request_body_to_file+0x255c>
100dca48c:     	str	x26, [sp, #0xd0]
100dca490:     	mov	x0, x24
100dca494:     	mov	x24, x28
100dca498:     	mov	x27, x19
100dca49c:     	adrp	x8, 0x102620000 <_mod_consts+0x1008>
100dca4a0:     	ldr	x2, [x8, #0xe50]
100dca4a4:     	sub	x1, x29, #0xc0
100dca4a8:     	bl	0x10240f32c <_FORMAT_UNBOUND_LOCAL_ERROR>
100dca4ac:     	ldur	x8, [x29, #-0xc0]
100dca4b0:     	adrp	x9, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100dca4b4:     	ldr	x9, [x9, #0x388]
100dca4b8:     	cmp	x8, x9
100dca4bc:     	b.eq	0x100dca4dc <_impl_backend$services$request_body_stream$$$function__2_copy_request_body_to_file+0x221c>
100dca4c0:     	cbz	x8, 0x100dca4dc <_impl_backend$services$request_body_stream$$$function__2_copy_request_body_to_file+0x221c>
100dca4c4:     	sub	x8, x29, #0xc0
100dca4c8:     	sub	x1, x29, #0xc0
100dca4cc:     	orr	x2, x8, #0x8
100dca4d0:     	add	x3, x8, #0x10
100dca4d4:     	ldr	x0, [sp, #0xd8]
100dca4d8:     	bl	0x10240f500 <_Nuitka_Err_NormalizeException>
100dca4dc:     	str	xzr, [sp, #0x90]
100dca4e0:     	ldur	x22, [x29, #-0xb8]
100dca4e4:     	ldr	x8, [sp, #0xd8]
100dca4e8:     	ldr	x23, [x8, #0x140]
100dca4ec:     	cmp	x23, x22
100dca4f0:     	b.eq	0x100dca584 <_impl_backend$services$request_body_stream$$$function__2_copy_request_body_to_file+0x22c4>
100dca4f4:     	cbz	x23, 0x100dca584 <_impl_backend$services$request_body_stream$$$function__2_copy_request_body_to_file+0x22c4>
100dca4f8:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100dca4fc:     	ldr	x8, [x8, #0x388]
100dca500:     	cmp	x23, x8
100dca504:     	mov	x20, x21
100dca508:     	mov	x19, x27
100dca50c:     	mov	x28, x24
100dca510:     	b.eq	0x100dca590 <_impl_backend$services$request_body_stream$$$function__2_copy_request_body_to_file+0x22d0>
100dca514:     	mov	x0, x23
100dca518:     	mov	x8, x0
100dca51c:     	ldr	x0, [x0, #0x30]
100dca520:     	cbz	x0, 0x100dca54c <_impl_backend$services$request_body_stream$$$function__2_copy_request_body_to_file+0x228c>
100dca524:     	cmp	x0, x22
100dca528:     	b.ne	0x100dca518 <_impl_backend$services$request_body_stream$$$function__2_copy_request_body_to_file+0x2258>
100dca52c:     	str	xzr, [x8, #0x30]
100dca530:     	ldr	x8, [x0]
100dca534:     	subs	x8, x8, #0x1
100dca538:     	str	x8, [x0]
100dca53c:     	b.ne	0x100dca54c <_impl_backend$services$request_body_stream$$$function__2_copy_request_body_to_file+0x228c>
100dca540:     	ldr	x8, [x0, #0x8]
100dca544:     	ldr	x8, [x8, #0x30]
100dca548:     	blr	x8
100dca54c:     	ldr	x8, [x23]
100dca550:     	add	x8, x8, #0x1
100dca554:     	str	x8, [x23]
100dca558:     	ldr	x0, [x22, #0x30]
100dca55c:     	str	x23, [x22, #0x30]
100dca560:     	cbz	x0, 0x100dca580 <_impl_backend$services$request_body_stream$$$function__2_copy_request_body_to_file+0x22c0>
100dca564:     	ldr	x8, [x0]
100dca568:     	subs	x8, x8, #0x1
100dca56c:     	str	x8, [x0]
100dca570:     	b.ne	0x100dca580 <_impl_backend$services$request_body_stream$$$function__2_copy_request_body_to_file+0x22c0>
100dca574:     	ldr	x8, [x0, #0x8]
100dca578:     	ldr	x8, [x8, #0x30]
100dca57c:     	blr	x8
100dca580:     	str	xzr, [sp, #0x90]
100dca584:     	mov	x20, x21
100dca588:     	mov	x19, x27
100dca58c:     	mov	x28, x24
100dca590:     	mov	x26, #0x0               ; =0
100dca594:     	str	xzr, [sp, #0xc8]
100dca598:     	mov	w1, #0x2e               ; =46
100dca59c:     	ldr	x27, [sp, #0x90]
100dca5a0:     	b	0x100dca820 <_impl_backend$services$request_body_stream$$$function__2_copy_request_body_to_file+0x2560>
100dca5a4:     	str	x19, [sp, #0x90]
100dca5a8:     	mov	x22, #0x0               ; =0
100dca5ac:     	mov	w27, #0x22              ; =34
100dca5b0:     	adrp	x19, 0x102620000 <_mod_consts+0x1008>
100dca5b4:     	adrp	x23, 0x102620000 <_mod_consts+0x1008>
100dca5b8:     	ldr	x2, [x23, #0xe10]
100dca5bc:     	mov	x0, x24
100dca5c0:     	ldr	x1, [sp, #0xf0]
100dca5c4:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
100dca5c8:     	cbz	x0, 0x100dcac84 <_impl_backend$services$request_body_stream$$$function__2_copy_request_body_to_file+0x29c4>
100dca5cc:     	mov	x23, x0
100dca5d0:     	str	w27, [x25, #0x28]
100dca5d4:     	ldr	x2, [x26, #0xe18]
100dca5d8:     	mov	x0, x24
100dca5dc:     	mov	x1, x23
100dca5e0:     	bl	0x1025753f4 <_CALL_METHOD_NO_ARGS>
100dca5e4:     	mov	x20, x0
100dca5e8:     	ldr	x8, [x23]
100dca5ec:     	subs	x8, x8, #0x1
100dca5f0:     	str	x8, [x23]
100dca5f4:     	b.ne	0x100dca608 <_impl_backend$services$request_body_stream$$$function__2_copy_request_body_to_file+0x2348>
100dca5f8:     	ldr	x8, [x23, #0x8]
100dca5fc:     	ldr	x8, [x8, #0x30]
100dca600:     	mov	x0, x23
100dca604:     	blr	x8
100dca608:     	cbz	x20, 0x100dcac84 <_impl_backend$services$request_body_stream$$$function__2_copy_request_body_to_file+0x29c4>
100dca60c:     	adrp	x23, 0x102620000 <_mod_consts+0x1008>
100dca610:     	cbz	x22, 0x100dca634 <_impl_backend$services$request_body_stream$$$function__2_copy_request_body_to_file+0x2374>
100dca614:     	ldr	x8, [x22]
100dca618:     	subs	x8, x8, #0x1
100dca61c:     	str	x8, [x22]
100dca620:     	b.ne	0x100dca634 <_impl_backend$services$request_body_stream$$$function__2_copy_request_body_to_file+0x2374>
100dca624:     	ldr	x8, [x22, #0x8]
100dca628:     	ldr	x8, [x8, #0x30]
100dca62c:     	mov	x0, x22
100dca630:     	blr	x8
100dca634:     	ldr	x0, [x19, #0xe48]
100dca638:     	mov	x1, x20
100dca63c:     	bl	0x102592d60 <dyld_stub_binder+0x102592d60>
100dca640:     	cmp	w0, #0x1
100dca644:     	b.eq	0x100dcae24 <_impl_backend$services$request_body_stream$$$function__2_copy_request_body_to_file+0x2b64>
100dca648:     	cmn	w0, #0x1
100dca64c:     	b.eq	0x100dcaea4 <_impl_backend$services$request_body_stream$$$function__2_copy_request_body_to_file+0x2be4>
100dca650:     	mov	x0, x24
100dca654:     	bl	0x100dcbfc4 <_CONSIDER_THREADING>
100dca658:     	mov	x22, x20
100dca65c:     	tbnz	w0, #0x0, 0x100dca5b8 <_impl_backend$services$request_body_stream$$$function__2_copy_request_body_to_file+0x22f8>
100dca660:     	str	x20, [sp, #0xc8]
100dca664:     	mov	x26, #0x0               ; =0
100dca668:     	ldr	q0, [x24, #0x60]
100dca66c:     	stur	q0, [x29, #-0xc0]
100dca670:     	ldr	x8, [x24, #0x70]
100dca674:     	stur	x8, [x29, #-0xb0]
100dca678:     	stp	xzr, xzr, [x24, #0x68]
100dca67c:     	stur	xzr, [x24, #0x60]
100dca680:     	mov	w1, #0x21               ; =33
100dca684:     	b	0x100dcaec8 <_impl_backend$services$request_body_stream$$$function__2_copy_request_body_to_file+0x2c08>
100dca688:     	ldr	x22, [sp, #0xa0]
100dca68c:     	adrp	x8, 0x102620000 <_mod_consts+0x1008>
100dca690:     	ldr	x2, [x8, #0xe50]
100dca694:     	sub	x1, x29, #0xc0
100dca698:     	mov	x0, x24
100dca69c:     	bl	0x10240f32c <_FORMAT_UNBOUND_LOCAL_ERROR>
100dca6a0:     	ldur	x8, [x29, #-0xc0]
100dca6a4:     	adrp	x9, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100dca6a8:     	ldr	x9, [x9, #0x388]
100dca6ac:     	cmp	x8, x9
100dca6b0:     	b.eq	0x100dca6d0 <_impl_backend$services$request_body_stream$$$function__2_copy_request_body_to_file+0x2410>
100dca6b4:     	cbz	x8, 0x100dca6d0 <_impl_backend$services$request_body_stream$$$function__2_copy_request_body_to_file+0x2410>
100dca6b8:     	sub	x8, x29, #0xc0
100dca6bc:     	sub	x1, x29, #0xc0
100dca6c0:     	orr	x2, x8, #0x8
100dca6c4:     	add	x3, x8, #0x10
100dca6c8:     	ldr	x0, [sp, #0xd8]
100dca6cc:     	bl	0x10240f500 <_Nuitka_Err_NormalizeException>
100dca6d0:     	ldur	x1, [x29, #-0xb8]
100dca6d4:     	ldr	x8, [sp, #0xd8]
100dca6d8:     	ldr	x0, [x8, #0x140]
100dca6dc:     	bl	0x100dcb8c8 <_CHAIN_EXCEPTION>
100dca6e0:     	mov	x26, #0x0               ; =0
100dca6e4:     	stp	xzr, x22, [sp, #0xc8]
100dca6e8:     	mov	x27, #0x0               ; =0
100dca6ec:     	mov	w1, #0x26               ; =38
100dca6f0:     	b	0x100dcac78 <_impl_backend$services$request_body_stream$$$function__2_copy_request_body_to_file+0x29b8>
100dca6f4:     	mov	x26, #0x0               ; =0
100dca6f8:     	ldr	q0, [x24, #0x60]
100dca6fc:     	stur	q0, [x29, #-0xc0]
100dca700:     	ldr	x8, [x24, #0x70]
100dca704:     	stur	x8, [x29, #-0xb0]
100dca708:     	stp	xzr, xzr, [x24, #0x68]
100dca70c:     	stur	xzr, [x24, #0x60]
100dca710:     	mov	w1, #0x26               ; =38
100dca714:     	ldr	x8, [sp, #0xa0]
100dca718:     	stp	xzr, x8, [sp, #0xc8]
100dca71c:     	ldr	x9, [sp, #0xb8]
100dca720:     	b	0x100dcad64 <_impl_backend$services$request_body_stream$$$function__2_copy_request_body_to_file+0x2aa4>
100dca724:     	ldr	x22, [sp, #0xa0]
100dca728:     	bl	0x100dcb998 <_module_var_accessor_backend$services$request_body_stream$_stream_error>
100dca72c:     	cbz	x0, 0x100dcb7cc <_impl_backend$services$request_body_stream$$$function__2_copy_request_body_to_file+0x350c>
100dca730:     	mov	x1, x0
100dca734:     	adrp	x8, 0x102620000 <_mod_consts+0x1008>
100dca738:     	ldr	x8, [x8, #0xe58]
100dca73c:     	mov	w9, #0x27               ; =39
100dca740:     	str	w9, [x25, #0x28]
100dca744:     	ldr	x9, [sp, #0xc0]
100dca748:     	stp	x9, x8, [x29, #-0x80]
100dca74c:     	sub	x2, x29, #0x80
100dca750:     	ldr	x0, [sp, #0xd8]
100dca754:     	bl	0x10256ac34 <_CALL_FUNCTION_WITH_ARGS2>
100dca758:     	cbz	x0, 0x100dcad30 <_impl_backend$services$request_body_stream$$$function__2_copy_request_body_to_file+0x2a70>
100dca75c:     	stur	x0, [x29, #-0xc0]
100dca760:     	sub	x1, x29, #0xc0
100dca764:     	ldr	x0, [sp, #0xd8]
100dca768:     	bl	0x102413e7c <_RAISE_EXCEPTION_WITH_TYPE>
100dca76c:     	mov	x26, #0x0               ; =0
100dca770:     	str	xzr, [sp, #0xc8]
100dca774:     	b	0x100dcad54 <_impl_backend$services$request_body_stream$$$function__2_copy_request_body_to_file+0x2a94>
100dca778:     	mov	x26, #0x0               ; =0
100dca77c:     	stp	xzr, x10, [sp, #0xc8]
100dca780:     	ldr	q0, [x24, #0x60]
100dca784:     	stur	q0, [x29, #-0xc0]
100dca788:     	ldr	x8, [x24, #0x70]
100dca78c:     	stur	x8, [x29, #-0xb0]
100dca790:     	stp	xzr, xzr, [x24, #0x68]
100dca794:     	stur	xzr, [x24, #0x60]
100dca798:     	mov	w1, #0x26               ; =38
100dca79c:     	b	0x100dc9a6c <_impl_backend$services$request_body_stream$$$function__2_copy_request_body_to_file+0x17ac>
100dca7a0:     	stp	xzr, xzr, [sp, #0xc8]
100dca7a4:     	str	xzr, [sp, #0xe8]
100dca7a8:     	mov	x28, #0x0               ; =0
100dca7ac:     	ldr	q0, [x24, #0x60]
100dca7b0:     	stur	q0, [x29, #-0xc0]
100dca7b4:     	ldr	x8, [x24, #0x70]
100dca7b8:     	stur	x8, [x29, #-0xb0]
100dca7bc:     	stp	xzr, xzr, [x24, #0x68]
100dca7c0:     	str	xzr, [x24, #0x60]
100dca7c4:     	mov	w1, #0x39               ; =57
100dca7c8:     	ldr	x9, [sp, #0xb8]
100dca7cc:     	mov	x20, x21
100dca7d0:     	b	0x100dc9a70 <_impl_backend$services$request_body_stream$$$function__2_copy_request_body_to_file+0x17b0>
100dca7d4:     	ldr	x0, [sp, #0xe8]
100dca7d8:     	str	x26, [sp, #0xc8]
100dca7dc:     	ldp	x27, x9, [sp, #0xb0]
100dca7e0:     	mov	x20, x21
100dca7e4:     	ldr	x10, [sp, #0xa8]
100dca7e8:     	mov	x28, x22
100dca7ec:     	mov	w1, #0x2d               ; =45
100dca7f0:     	b	0x100dc939c <_impl_backend$services$request_body_stream$$$function__2_copy_request_body_to_file+0x10dc>
100dca7f4:     	cbz	x0, 0x100dca830 <_impl_backend$services$request_body_stream$$$function__2_copy_request_body_to_file+0x2570>
100dca7f8:     	stp	xzr, x26, [sp, #0xc8]
100dca7fc:     	mov	x26, #0x0               ; =0
100dca800:     	ldr	q0, [x24, #0x60]
100dca804:     	stur	q0, [x29, #-0xc0]
100dca808:     	ldr	x8, [x24, #0x70]
100dca80c:     	stur	x8, [x29, #-0xb0]
100dca810:     	stp	xzr, xzr, [x24, #0x68]
100dca814:     	stur	xzr, [x24, #0x60]
100dca818:     	mov	w1, #0x2b               ; =43
100dca81c:     	mov	x27, x22
100dca820:     	ldr	x9, [sp, #0xb8]
100dca824:     	ldr	x10, [sp, #0xa8]
100dca828:     	ldr	x0, [sp, #0x98]
100dca82c:     	b	0x100dc939c <_impl_backend$services$request_body_stream$$$function__2_copy_request_body_to_file+0x10dc>
100dca830:     	str	x26, [sp, #0xd0]
100dca834:     	bl	0x100dcb998 <_module_var_accessor_backend$services$request_body_stream$_stream_error>
100dca838:     	cbz	x0, 0x100dcb79c <_impl_backend$services$request_body_stream$$$function__2_copy_request_body_to_file+0x34dc>
100dca83c:     	mov	x1, x0
100dca840:     	adrp	x8, 0x102620000 <_mod_consts+0x1008>
100dca844:     	ldr	x8, [x8, #0xe28]
100dca848:     	mov	w9, #0x2c               ; =44
100dca84c:     	str	w9, [x25, #0x28]
100dca850:     	ldr	x9, [sp, #0xc0]
100dca854:     	stp	x9, x8, [x29, #-0x80]
100dca858:     	sub	x2, x29, #0x80
100dca85c:     	ldr	x0, [sp, #0xd8]
100dca860:     	bl	0x10256ac34 <_CALL_FUNCTION_WITH_ARGS2>
100dca864:     	cbz	x0, 0x100dcac4c <_impl_backend$services$request_body_stream$$$function__2_copy_request_body_to_file+0x298c>
100dca868:     	stur	x0, [x29, #-0xc0]
100dca86c:     	sub	x1, x29, #0xc0
100dca870:     	ldr	x0, [sp, #0xd8]
100dca874:     	bl	0x102413e7c <_RAISE_EXCEPTION_WITH_TYPE>
100dca878:     	mov	x26, #0x0               ; =0
100dca87c:     	str	xzr, [sp, #0xc8]
100dca880:     	b	0x100dcac70 <_impl_backend$services$request_body_stream$$$function__2_copy_request_body_to_file+0x29b0>
100dca884:     	bl	0x100dcb998 <_module_var_accessor_backend$services$request_body_stream$_stream_error>
100dca888:     	cbz	x0, 0x100dcb7e4 <_impl_backend$services$request_body_stream$$$function__2_copy_request_body_to_file+0x3524>
100dca88c:     	mov	x1, x0
100dca890:     	adrp	x8, 0x102620000 <_mod_consts+0x1008>
100dca894:     	ldr	x8, [x8, #0xe58]
100dca898:     	mov	w9, #0x3b               ; =59
100dca89c:     	str	w9, [x25, #0x28]
100dca8a0:     	ldr	x9, [sp, #0xc0]
100dca8a4:     	stp	x9, x8, [x29, #-0x80]
100dca8a8:     	sub	x2, x29, #0x80
100dca8ac:     	ldr	x0, [sp, #0xd8]
100dca8b0:     	bl	0x10256ac34 <_CALL_FUNCTION_WITH_ARGS2>
100dca8b4:     	cbz	x0, 0x100dcaddc <_impl_backend$services$request_body_stream$$$function__2_copy_request_body_to_file+0x2b1c>
100dca8b8:     	stur	x0, [x29, #-0xc0]
100dca8bc:     	sub	x1, x29, #0xc0
100dca8c0:     	ldr	x0, [sp, #0xd8]
100dca8c4:     	bl	0x102413e7c <_RAISE_EXCEPTION_WITH_TYPE>
100dca8c8:     	stp	xzr, xzr, [sp, #0xc8]
100dca8cc:     	mov	x0, #0x0                ; =0
100dca8d0:     	str	xzr, [sp, #0xe8]
100dca8d4:     	mov	x28, #0x0               ; =0
100dca8d8:     	b	0x100dcae04 <_impl_backend$services$request_body_stream$$$function__2_copy_request_body_to_file+0x2b44>
100dca8dc:     	ldr	x8, [x24]
100dca8e0:     	add	x8, x8, #0x1
100dca8e4:     	str	x8, [x24]
100dca8e8:     	ldr	x8, [sp, #0xf0]
100dca8ec:     	cbz	x8, 0x100dcad74 <_impl_backend$services$request_body_stream$$$function__2_copy_request_body_to_file+0x2ab4>
100dca8f0:     	stp	x24, xzr, [sp, #0x98]
100dca8f4:     	adrp	x26, 0x102620000 <_mod_consts+0x1008>
100dca8f8:     	adrp	x27, 0x102620000 <_mod_consts+0x1008>
100dca8fc:     	mov	w28, #0x3f              ; =63
100dca900:     	ldr	x19, [sp, #0xb0]
100dca904:     	ldr	x8, [sp, #0x98]
100dca908:     	cbz	x8, 0x100dcb39c <_impl_backend$services$request_body_stream$$$function__2_copy_request_body_to_file+0x30dc>
100dca90c:     	adrp	x8, 0x1025d0000 <_Nuitka_Loader_Type+0x30>
100dca910:     	add	x8, x8, #0xf78
100dca914:     	ldr	x1, [x8, #0x10]
100dca918:     	ldr	x0, [sp, #0x98]
100dca91c:     	bl	0x10243ae50 <_RICH_COMPARE_GT_OBJECT_OBJECT_LONG>
100dca920:     	cbz	x0, 0x100dcb214 <_impl_backend$services$request_body_stream$$$function__2_copy_request_body_to_file+0x2f54>
100dca924:     	mov	x23, x0
100dca928:     	bl	0x100dc8200 <_CHECK_IF_TRUE>
100dca92c:     	mov	x20, x0
100dca930:     	ldr	x8, [x23]
100dca934:     	subs	x8, x8, #0x1
100dca938:     	str	x8, [x23]
100dca93c:     	b.ne	0x100dca950 <_impl_backend$services$request_body_stream$$$function__2_copy_request_body_to_file+0x2690>
100dca940:     	ldr	x8, [x23, #0x8]
100dca944:     	ldr	x8, [x8, #0x30]
100dca948:     	mov	x0, x23
100dca94c:     	blr	x8
100dca950:     	cbz	w20, 0x100dcb420 <_impl_backend$services$request_body_stream$$$function__2_copy_request_body_to_file+0x3160>
100dca954:     	cmn	w20, #0x1
100dca958:     	b.eq	0x100dcb214 <_impl_backend$services$request_body_stream$$$function__2_copy_request_body_to_file+0x2f54>
100dca95c:     	ldr	x2, [x26, #0xe10]
100dca960:     	ldr	x0, [sp, #0xd8]
100dca964:     	ldr	x1, [sp, #0xf0]
100dca968:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
100dca96c:     	cbz	x0, 0x100dcaf14 <_impl_backend$services$request_body_stream$$$function__2_copy_request_body_to_file+0x2c54>
100dca970:     	mov	x23, x0
100dca974:     	adrp	x8, 0x1025d0000 <_Nuitka_Loader_Type+0x30>
100dca978:     	add	x8, x8, #0xf78
100dca97c:     	ldr	x2, [x8, #0x190]
100dca980:     	ldr	x0, [sp, #0xd8]
100dca984:     	mov	x1, x23
100dca988:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
100dca98c:     	mov	x20, x0
100dca990:     	ldr	x8, [x23]
100dca994:     	subs	x8, x8, #0x1
100dca998:     	str	x8, [x23]
100dca99c:     	b.ne	0x100dca9b0 <_impl_backend$services$request_body_stream$$$function__2_copy_request_body_to_file+0x26f0>
100dca9a0:     	ldr	x8, [x23, #0x8]
100dca9a4:     	ldr	x8, [x8, #0x30]
100dca9a8:     	mov	x0, x23
100dca9ac:     	blr	x8
100dca9b0:     	cbz	x20, 0x100dcaf14 <_impl_backend$services$request_body_stream$$$function__2_copy_request_body_to_file+0x2c54>
100dca9b4:     	ldr	x0, [x27, #0xe68]
100dca9b8:     	bl	0x100dcb82c <_LOOKUP_BUILTIN>
100dca9bc:     	mov	x1, x0
100dca9c0:     	str	w28, [x25, #0x28]
100dca9c4:     	ldr	x8, [sp, #0x98]
100dca9c8:     	stp	x21, x8, [x29, #-0x80]
100dca9cc:     	sub	x2, x29, #0x80
100dca9d0:     	ldr	x0, [sp, #0xd8]
100dca9d4:     	bl	0x10256ac34 <_CALL_FUNCTION_WITH_ARGS2>
100dca9d8:     	cbz	x0, 0x100dcb438 <_impl_backend$services$request_body_stream$$$function__2_copy_request_body_to_file+0x3178>
100dca9dc:     	mov	x23, x0
100dca9e0:     	str	w28, [x25, #0x28]
100dca9e4:     	ldr	x0, [sp, #0xd8]
100dca9e8:     	mov	x1, x20
100dca9ec:     	mov	x2, x23
100dca9f0:     	bl	0x10256a528 <_CALL_FUNCTION_WITH_SINGLE_ARG>
100dca9f4:     	str	x0, [sp, #0xd0]
100dca9f8:     	ldr	x8, [x20]
100dca9fc:     	subs	x8, x8, #0x1
100dcaa00:     	str	x8, [x20]
100dcaa04:     	b.eq	0x100dcaa24 <_impl_backend$services$request_body_stream$$$function__2_copy_request_body_to_file+0x2764>
100dcaa08:     	ldr	x8, [x23]
100dcaa0c:     	subs	x8, x8, #0x1
100dcaa10:     	str	x8, [x23]
100dcaa14:     	b.eq	0x100dcaa44 <_impl_backend$services$request_body_stream$$$function__2_copy_request_body_to_file+0x2784>
100dcaa18:     	ldr	x8, [sp, #0xd0]
100dcaa1c:     	cbnz	x8, 0x100dcaa5c <_impl_backend$services$request_body_stream$$$function__2_copy_request_body_to_file+0x279c>
100dcaa20:     	b	0x100dcaf14 <_impl_backend$services$request_body_stream$$$function__2_copy_request_body_to_file+0x2c54>
100dcaa24:     	ldr	x8, [x20, #0x8]
100dcaa28:     	ldr	x8, [x8, #0x30]
100dcaa2c:     	mov	x0, x20
100dcaa30:     	blr	x8
100dcaa34:     	ldr	x8, [x23]
100dcaa38:     	subs	x8, x8, #0x1
100dcaa3c:     	str	x8, [x23]
100dcaa40:     	b.ne	0x100dcaa18 <_impl_backend$services$request_body_stream$$$function__2_copy_request_body_to_file+0x2758>
100dcaa44:     	ldr	x8, [x23, #0x8]
100dcaa48:     	ldr	x8, [x8, #0x30]
100dcaa4c:     	mov	x0, x23
100dcaa50:     	blr	x8
100dcaa54:     	ldr	x8, [sp, #0xd0]
100dcaa58:     	cbz	x8, 0x100dcaf14 <_impl_backend$services$request_body_stream$$$function__2_copy_request_body_to_file+0x2c54>
100dcaa5c:     	ldr	x8, [sp, #0xa0]
100dcaa60:     	cbz	x8, 0x100dcaa88 <_impl_backend$services$request_body_stream$$$function__2_copy_request_body_to_file+0x27c8>
100dcaa64:     	ldr	x9, [sp, #0xa0]
100dcaa68:     	ldr	x8, [x9]
100dcaa6c:     	subs	x8, x8, #0x1
100dcaa70:     	str	x8, [x9]
100dcaa74:     	b.ne	0x100dcaa88 <_impl_backend$services$request_body_stream$$$function__2_copy_request_body_to_file+0x27c8>
100dcaa78:     	ldr	x0, [sp, #0xa0]
100dcaa7c:     	ldr	x8, [x0, #0x8]
100dcaa80:     	ldr	x8, [x8, #0x30]
100dcaa84:     	blr	x8
100dcaa88:     	ldr	x0, [sp, #0xd0]
100dcaa8c:     	bl	0x100dc8200 <_CHECK_IF_TRUE>
100dcaa90:     	cbz	w0, 0x100dcb4c0 <_impl_backend$services$request_body_stream$$$function__2_copy_request_body_to_file+0x3200>
100dcaa94:     	cmn	w0, #0x1
100dcaa98:     	b.eq	0x100dcb490 <_impl_backend$services$request_body_stream$$$function__2_copy_request_body_to_file+0x31d0>
100dcaa9c:     	ldr	x8, [sp, #0xe0]
100dcaaa0:     	cbz	x8, 0x100dcb518 <_impl_backend$services$request_body_stream$$$function__2_copy_request_body_to_file+0x3258>
100dcaaa4:     	mov	w8, #0x42               ; =66
100dcaaa8:     	str	w8, [x25, #0x28]
100dcaaac:     	adrp	x8, 0x102620000 <_mod_consts+0x1008>
100dcaab0:     	ldr	x2, [x8, #0xe80]
100dcaab4:     	ldp	x0, x1, [sp, #0xd8]
100dcaab8:     	ldr	x3, [sp, #0xd0]
100dcaabc:     	bl	0x102575514 <_CALL_METHOD_WITH_SINGLE_ARG>
100dcaac0:     	cbz	x0, 0x100dcb598 <_impl_backend$services$request_body_stream$$$function__2_copy_request_body_to_file+0x32d8>
100dcaac4:     	ldr	x8, [x0]
100dcaac8:     	subs	x8, x8, #0x1
100dcaacc:     	str	x8, [x0]
100dcaad0:     	b.ne	0x100dcaae0 <_impl_backend$services$request_body_stream$$$function__2_copy_request_body_to_file+0x2820>
100dcaad4:     	ldr	x8, [x0, #0x8]
100dcaad8:     	ldr	x8, [x8, #0x30]
100dcaadc:     	blr	x8
100dcaae0:     	cbz	x19, 0x100dcb5c8 <_impl_backend$services$request_body_stream$$$function__2_copy_request_body_to_file+0x3308>
100dcaae4:     	stur	x19, [x29, #-0x80]
100dcaae8:     	ldp	x1, x0, [sp, #0xd0]
100dcaaec:     	bl	0x10256fa2c <_BUILTIN_LEN>
100dcaaf0:     	cbz	x0, 0x100dcb34c <_impl_backend$services$request_body_stream$$$function__2_copy_request_body_to_file+0x308c>
100dcaaf4:     	mov	x20, x0
100dcaaf8:     	sub	x0, x29, #0x80
100dcaafc:     	mov	x1, x20
100dcab00:     	bl	0x102579a8c <_INPLACE_OPERATION_ADD_OBJECT_LONG>
100dcab04:     	mov	x23, x0
100dcab08:     	ldr	x8, [x20]
100dcab0c:     	subs	x8, x8, #0x1
100dcab10:     	str	x8, [x20]
100dcab14:     	b.ne	0x100dcab28 <_impl_backend$services$request_body_stream$$$function__2_copy_request_body_to_file+0x2868>
100dcab18:     	ldr	x8, [x20, #0x8]
100dcab1c:     	ldr	x8, [x8, #0x30]
100dcab20:     	mov	x0, x20
100dcab24:     	blr	x8
100dcab28:     	tbz	w23, #0x0, 0x100dcb34c <_impl_backend$services$request_body_stream$$$function__2_copy_request_body_to_file+0x308c>
100dcab2c:     	ldur	x19, [x29, #-0x80]
100dcab30:     	ldr	x8, [sp, #0x98]
100dcab34:     	stur	x8, [x29, #-0x80]
100dcab38:     	ldp	x1, x0, [sp, #0xd0]
100dcab3c:     	bl	0x10256fa2c <_BUILTIN_LEN>
100dcab40:     	cbz	x0, 0x100dcb36c <_impl_backend$services$request_body_stream$$$function__2_copy_request_body_to_file+0x30ac>
100dcab44:     	mov	x20, x0
100dcab48:     	sub	x0, x29, #0x80
100dcab4c:     	mov	x1, x20
100dcab50:     	bl	0x10257daf0 <_INPLACE_OPERATION_SUB_OBJECT_LONG>
100dcab54:     	mov	x23, x0
100dcab58:     	ldr	x8, [x20]
100dcab5c:     	subs	x8, x8, #0x1
100dcab60:     	str	x8, [x20]
100dcab64:     	b.ne	0x100dcab78 <_impl_backend$services$request_body_stream$$$function__2_copy_request_body_to_file+0x28b8>
100dcab68:     	ldr	x8, [x20, #0x8]
100dcab6c:     	ldr	x8, [x8, #0x30]
100dcab70:     	mov	x0, x20
100dcab74:     	blr	x8
100dcab78:     	tbz	w23, #0x0, 0x100dcb36c <_impl_backend$services$request_body_stream$$$function__2_copy_request_body_to_file+0x30ac>
100dcab7c:     	ldur	x8, [x29, #-0x80]
100dcab80:     	str	x8, [sp, #0x98]
100dcab84:     	ldr	x0, [sp, #0xd8]
100dcab88:     	bl	0x100dcbfc4 <_CONSIDER_THREADING>
100dcab8c:     	ldr	x8, [sp, #0xd0]
100dcab90:     	str	x8, [sp, #0xa0]
100dcab94:     	tbnz	w0, #0x0, 0x100dca904 <_impl_backend$services$request_body_stream$$$function__2_copy_request_body_to_file+0x2644>
100dcab98:     	str	xzr, [sp, #0xc8]
100dcab9c:     	str	xzr, [sp, #0xe8]
100dcaba0:     	mov	x28, #0x0               ; =0
100dcaba4:     	ldr	x9, [sp, #0xd8]
100dcaba8:     	ldr	q0, [x9, #0x60]
100dcabac:     	stur	q0, [x29, #-0xc0]
100dcabb0:     	ldr	x8, [x9, #0x70]
100dcabb4:     	stur	x8, [x29, #-0xb0]
100dcabb8:     	stp	xzr, xzr, [x9, #0x68]
100dcabbc:     	str	xzr, [x9, #0x60]
100dcabc0:     	mov	w1, #0x3e               ; =62
100dcabc4:     	b	0x100dcb740 <_impl_backend$services$request_body_stream$$$function__2_copy_request_body_to_file+0x3480>
100dcabc8:     	cbz	x0, 0x100dcabf8 <_impl_backend$services$request_body_stream$$$function__2_copy_request_body_to_file+0x2938>
100dcabcc:     	mov	x26, #0x0               ; =0
100dcabd0:     	ldr	q0, [x24, #0x60]
100dcabd4:     	stur	q0, [x29, #-0xc0]
100dcabd8:     	ldr	x8, [x24, #0x70]
100dcabdc:     	stur	x8, [x29, #-0xb0]
100dcabe0:     	stp	xzr, xzr, [x24, #0x68]
100dcabe4:     	stur	xzr, [x24, #0x60]
100dcabe8:     	mov	w1, #0x1a               ; =26
100dcabec:     	ldr	x8, [sp, #0xa0]
100dcabf0:     	stp	xzr, x8, [sp, #0xc8]
100dcabf4:     	b	0x100dcad24 <_impl_backend$services$request_body_stream$$$function__2_copy_request_body_to_file+0x2a64>
100dcabf8:     	ldr	x20, [sp, #0xa0]
100dcabfc:     	bl	0x100dcb998 <_module_var_accessor_backend$services$request_body_stream$_stream_error>
100dcac00:     	cbz	x0, 0x100dcb7b4 <_impl_backend$services$request_body_stream$$$function__2_copy_request_body_to_file+0x34f4>
100dcac04:     	mov	x1, x0
100dcac08:     	adrp	x8, 0x102620000 <_mod_consts+0x1008>
100dcac0c:     	ldr	x8, [x8, #0xe28]
100dcac10:     	mov	w9, #0x1b               ; =27
100dcac14:     	str	w9, [x25, #0x28]
100dcac18:     	ldr	x9, [sp, #0xc0]
100dcac1c:     	stp	x9, x8, [x29, #-0x80]
100dcac20:     	sub	x2, x29, #0x80
100dcac24:     	ldr	x0, [sp, #0xd8]
100dcac28:     	bl	0x10256ac34 <_CALL_FUNCTION_WITH_ARGS2>
100dcac2c:     	cbz	x0, 0x100dcacf8 <_impl_backend$services$request_body_stream$$$function__2_copy_request_body_to_file+0x2a38>
100dcac30:     	stur	x0, [x29, #-0xc0]
100dcac34:     	sub	x1, x29, #0xc0
100dcac38:     	ldr	x0, [sp, #0xd8]
100dcac3c:     	bl	0x102413e7c <_RAISE_EXCEPTION_WITH_TYPE>
100dcac40:     	mov	x26, #0x0               ; =0
100dcac44:     	str	xzr, [sp, #0xc8]
100dcac48:     	b	0x100dcad1c <_impl_backend$services$request_body_stream$$$function__2_copy_request_body_to_file+0x2a5c>
100dcac4c:     	mov	x26, #0x0               ; =0
100dcac50:     	str	xzr, [sp, #0xc8]
100dcac54:     	ldr	x9, [sp, #0xd8]
100dcac58:     	ldr	q0, [x9, #0x60]
100dcac5c:     	stur	q0, [x29, #-0xc0]
100dcac60:     	ldr	x8, [x9, #0x70]
100dcac64:     	stur	x8, [x29, #-0xb0]
100dcac68:     	stp	xzr, xzr, [x9, #0x68]
100dcac6c:     	stur	xzr, [x9, #0x60]
100dcac70:     	mov	w1, #0x2c               ; =44
100dcac74:     	ldr	x27, [sp, #0x90]
100dcac78:     	ldr	x9, [sp, #0xb8]
100dcac7c:     	mov	x20, x21
100dcac80:     	b	0x100dca824 <_impl_backend$services$request_body_stream$$$function__2_copy_request_body_to_file+0x2564>
100dcac84:     	mov	x26, #0x0               ; =0
100dcac88:     	ldr	q0, [x24, #0x60]
100dcac8c:     	stur	q0, [x29, #-0xc0]
100dcac90:     	ldr	x8, [x24, #0x70]
100dcac94:     	stur	x8, [x29, #-0xb0]
100dcac98:     	stp	xzr, xzr, [x24, #0x68]
100dcac9c:     	stur	xzr, [x24, #0x60]
100dcaca0:     	mov	w1, #0x22               ; =34
100dcaca4:     	ldr	x8, [sp, #0xa0]
100dcaca8:     	stp	x22, x8, [sp, #0xc8]
100dcacac:     	b	0x100dcaed0 <_impl_backend$services$request_body_stream$$$function__2_copy_request_body_to_file+0x2c10>
100dcacb0:     	str	x26, [sp, #0xd0]
100dcacb4:     	mov	x9, x24
100dcacb8:     	mov	x26, #0x0               ; =0
100dcacbc:     	str	xzr, [sp, #0xc8]
100dcacc0:     	stur	x8, [x29, #-0xc0]
100dcacc4:     	ldur	q0, [x9, #0x68]
100dcacc8:     	stur	q0, [x29, #-0xb8]
100dcaccc:     	stp	xzr, xzr, [x9, #0x60]
100dcacd0:     	stur	xzr, [x9, #0x70]
100dcacd4:     	mov	w1, #0x29               ; =41
100dcacd8:     	ldr	x27, [sp, #0x90]
100dcacdc:     	ldr	x9, [sp, #0xb8]
100dcace0:     	mov	x20, x21
100dcace4:     	ldr	x10, [sp, #0xa8]
100dcace8:     	mov	x0, x22
100dcacec:     	b	0x100dc939c <_impl_backend$services$request_body_stream$$$function__2_copy_request_body_to_file+0x10dc>
100dcacf0:     	mov	x26, #0x0               ; =0
100dcacf4:     	b	0x100dca170 <_impl_backend$services$request_body_stream$$$function__2_copy_request_body_to_file+0x1eb0>
100dcacf8:     	mov	x26, #0x0               ; =0
100dcacfc:     	str	xzr, [sp, #0xc8]
100dcad00:     	ldr	x9, [sp, #0xd8]
100dcad04:     	ldr	q0, [x9, #0x60]
100dcad08:     	stur	q0, [x29, #-0xc0]
100dcad0c:     	ldr	x8, [x9, #0x70]
100dcad10:     	stur	x8, [x29, #-0xb0]
100dcad14:     	stp	xzr, xzr, [x9, #0x68]
100dcad18:     	stur	xzr, [x9, #0x60]
100dcad1c:     	mov	w1, #0x1b               ; =27
100dcad20:     	str	x20, [sp, #0xd0]
100dcad24:     	ldr	x8, [sp, #0x88]
100dcad28:     	str	x8, [sp, #0xe8]
100dcad2c:     	b	0x100dcad5c <_impl_backend$services$request_body_stream$$$function__2_copy_request_body_to_file+0x2a9c>
100dcad30:     	mov	x26, #0x0               ; =0
100dcad34:     	str	xzr, [sp, #0xc8]
100dcad38:     	ldr	x9, [sp, #0xd8]
100dcad3c:     	ldr	q0, [x9, #0x60]
100dcad40:     	stur	q0, [x29, #-0xc0]
100dcad44:     	ldr	x8, [x9, #0x70]
100dcad48:     	stur	x8, [x29, #-0xb0]
100dcad4c:     	stp	xzr, xzr, [x9, #0x68]
100dcad50:     	stur	xzr, [x9, #0x60]
100dcad54:     	mov	w1, #0x27               ; =39
100dcad58:     	str	x22, [sp, #0xd0]
100dcad5c:     	ldr	x9, [sp, #0xb8]
100dcad60:     	mov	x20, x21
100dcad64:     	ldr	x10, [sp, #0xa8]
100dcad68:     	ldr	x0, [sp, #0x98]
100dcad6c:     	ldr	x27, [sp, #0xb0]
100dcad70:     	b	0x100dc939c <_impl_backend$services$request_body_stream$$$function__2_copy_request_body_to_file+0x10dc>
100dcad74:     	adrp	x8, 0x1025d0000 <_Nuitka_Loader_Type+0x30>
100dcad78:     	add	x8, x8, #0xf78
100dcad7c:     	ldr	x1, [x8, #0x10]
100dcad80:     	mov	x0, x24
100dcad84:     	bl	0x10243ae50 <_RICH_COMPARE_GT_OBJECT_OBJECT_LONG>
100dcad88:     	cbz	x0, 0x100dcaf0c <_impl_backend$services$request_body_stream$$$function__2_copy_request_body_to_file+0x2c4c>
100dcad8c:     	mov	x23, x0
100dcad90:     	bl	0x100dc8200 <_CHECK_IF_TRUE>
100dcad94:     	mov	x20, x0
100dcad98:     	ldr	x8, [x23]
100dcad9c:     	subs	x8, x8, #0x1
100dcada0:     	str	x8, [x23]
100dcada4:     	b.ne	0x100dcadb8 <_impl_backend$services$request_body_stream$$$function__2_copy_request_body_to_file+0x2af8>
100dcada8:     	ldr	x8, [x23, #0x8]
100dcadac:     	ldr	x8, [x8, #0x30]
100dcadb0:     	mov	x0, x23
100dcadb4:     	blr	x8
100dcadb8:     	str	xzr, [sp, #0xa0]
100dcadbc:     	cmn	w20, #0x1
100dcadc0:     	b.eq	0x100dcb24c <_impl_backend$services$request_body_stream$$$function__2_copy_request_body_to_file+0x2f8c>
100dcadc4:     	cbnz	w20, 0x100dcb290 <_impl_backend$services$request_body_stream$$$function__2_copy_request_body_to_file+0x2fd0>
100dcadc8:     	str	x24, [sp, #0x98]
100dcadcc:     	ldr	x28, [sp, #0xa0]
100dcadd0:     	str	x28, [sp, #0xc8]
100dcadd4:     	str	x28, [sp, #0xe8]
100dcadd8:     	b	0x100dcae34 <_impl_backend$services$request_body_stream$$$function__2_copy_request_body_to_file+0x2b74>
100dcaddc:     	stp	xzr, xzr, [sp, #0xc8]
100dcade0:     	str	xzr, [sp, #0xe8]
100dcade4:     	mov	x28, #0x0               ; =0
100dcade8:     	ldr	x9, [sp, #0xd8]
100dcadec:     	ldr	q0, [x9, #0x60]
100dcadf0:     	stur	q0, [x29, #-0xc0]
100dcadf4:     	ldr	x8, [x9, #0x70]
100dcadf8:     	stur	x8, [x29, #-0xb0]
100dcadfc:     	stp	xzr, xzr, [x9, #0x68]
100dcae00:     	str	xzr, [x9, #0x60]
100dcae04:     	mov	w1, #0x3b               ; =59
100dcae08:     	ldr	x9, [sp, #0xb8]
100dcae0c:     	mov	x20, x21
100dcae10:     	ldr	x10, [sp, #0xa8]
100dcae14:     	ldr	x19, [sp, #0x90]
100dcae18:     	ldr	x27, [sp, #0xb0]
100dcae1c:     	mov	x26, x24
100dcae20:     	b	0x100dc939c <_impl_backend$services$request_body_stream$$$function__2_copy_request_body_to_file+0x10dc>
100dcae24:     	str	x20, [sp, #0xc8]
100dcae28:     	ldr	x8, [sp, #0xb0]
100dcae2c:     	cbz	x8, 0x100dcb19c <_impl_backend$services$request_body_stream$$$function__2_copy_request_body_to_file+0x2edc>
100dcae30:     	mov	x24, #0x0               ; =0
100dcae34:     	ldr	x9, [sp, #0xb0]
100dcae38:     	ldr	x8, [x9]
100dcae3c:     	add	x8, x8, #0x1
100dcae40:     	str	x8, [x9]
100dcae44:     	ldr	x8, [sp, #0xd8]
100dcae48:     	ldr	x0, [x8, #0x38]
100dcae4c:     	bl	0x100dc79c8 <_popFrameStack>
100dcae50:     	ldr	x9, [sp, #0xb8]
100dcae54:     	ldr	x8, [x9]
100dcae58:     	subs	x8, x8, #0x1
100dcae5c:     	str	x8, [x9]
100dcae60:     	b.eq	0x100dcaf40 <_impl_backend$services$request_body_stream$$$function__2_copy_request_body_to_file+0x2c80>
100dcae64:     	ldr	x8, [x21]
100dcae68:     	subs	x8, x8, #0x1
100dcae6c:     	str	x8, [x21]
100dcae70:     	b.eq	0x100dcaf60 <_impl_backend$services$request_body_stream$$$function__2_copy_request_body_to_file+0x2ca0>
100dcae74:     	ldr	x9, [sp, #0xa8]
100dcae78:     	ldr	x8, [x9]
100dcae7c:     	subs	x8, x8, #0x1
100dcae80:     	str	x8, [x9]
100dcae84:     	b.eq	0x100dcaf84 <_impl_backend$services$request_body_stream$$$function__2_copy_request_body_to_file+0x2cc4>
100dcae88:     	ldr	x9, [sp, #0xb0]
100dcae8c:     	ldr	x8, [x9]
100dcae90:     	subs	x8, x8, #0x1
100dcae94:     	str	x8, [x9]
100dcae98:     	b.eq	0x100dcafa8 <_impl_backend$services$request_body_stream$$$function__2_copy_request_body_to_file+0x2ce8>
100dcae9c:     	cbnz	x28, 0x100dcafbc <_impl_backend$services$request_body_stream$$$function__2_copy_request_body_to_file+0x2cfc>
100dcaea0:     	b	0x100dcafdc <_impl_backend$services$request_body_stream$$$function__2_copy_request_body_to_file+0x2d1c>
100dcaea4:     	str	x20, [sp, #0xc8]
100dcaea8:     	mov	x26, #0x0               ; =0
100dcaeac:     	ldr	q0, [x24, #0x60]
100dcaeb0:     	stur	q0, [x29, #-0xc0]
100dcaeb4:     	ldr	x8, [x24, #0x70]
100dcaeb8:     	stur	x8, [x29, #-0xb0]
100dcaebc:     	stp	xzr, xzr, [x24, #0x68]
100dcaec0:     	stur	xzr, [x24, #0x60]
100dcaec4:     	mov	w1, #0x23               ; =35
100dcaec8:     	ldr	x8, [sp, #0xa0]
100dcaecc:     	str	x8, [sp, #0xd0]
100dcaed0:     	ldr	x9, [sp, #0xb8]
100dcaed4:     	mov	x20, x21
100dcaed8:     	ldr	x10, [sp, #0xa8]
100dcaedc:     	ldr	x19, [sp, #0x90]
100dcaee0:     	b	0x100dcad68 <_impl_backend$services$request_body_stream$$$function__2_copy_request_body_to_file+0x2aa8>
100dcaee4:     	mov	x26, #0x0               ; =0
100dcaee8:     	str	xzr, [sp, #0xc8]
100dcaeec:     	ldr	x9, [sp, #0xd8]
100dcaef0:     	ldr	q0, [x9, #0x60]
100dcaef4:     	stur	q0, [x29, #-0xc0]
100dcaef8:     	ldr	x8, [x9, #0x70]
100dcaefc:     	stur	x8, [x29, #-0xb0]
100dcaf00:     	stp	xzr, xzr, [x9, #0x68]
100dcaf04:     	stur	xzr, [x9, #0x60]
100dcaf08:     	b	0x100dcb23c <_impl_backend$services$request_body_stream$$$function__2_copy_request_body_to_file+0x2f7c>
100dcaf0c:     	stp	x24, xzr, [sp, #0x98]
100dcaf10:     	b	0x100dcb250 <_impl_backend$services$request_body_stream$$$function__2_copy_request_body_to_file+0x2f90>
100dcaf14:     	str	xzr, [sp, #0xc8]
100dcaf18:     	str	xzr, [sp, #0xe8]
100dcaf1c:     	mov	x28, #0x0               ; =0
100dcaf20:     	ldr	x9, [sp, #0xd8]
100dcaf24:     	ldr	q0, [x9, #0x60]
100dcaf28:     	stur	q0, [x29, #-0xc0]
100dcaf2c:     	ldr	x8, [x9, #0x70]
100dcaf30:     	stur	x8, [x29, #-0xb0]
100dcaf34:     	stp	xzr, xzr, [x9, #0x68]
100dcaf38:     	str	xzr, [x9, #0x60]
100dcaf3c:     	b	0x100dcb480 <_impl_backend$services$request_body_stream$$$function__2_copy_request_body_to_file+0x31c0>
100dcaf40:     	ldr	x0, [sp, #0xb8]
100dcaf44:     	ldr	x8, [x0, #0x8]
100dcaf48:     	ldr	x8, [x8, #0x30]
100dcaf4c:     	blr	x8
100dcaf50:     	ldr	x8, [x21]
100dcaf54:     	subs	x8, x8, #0x1
100dcaf58:     	str	x8, [x21]
100dcaf5c:     	b.ne	0x100dcae74 <_impl_backend$services$request_body_stream$$$function__2_copy_request_body_to_file+0x2bb4>
100dcaf60:     	ldr	x8, [x21, #0x8]
100dcaf64:     	ldr	x8, [x8, #0x30]
100dcaf68:     	mov	x0, x21
100dcaf6c:     	blr	x8
100dcaf70:     	ldr	x9, [sp, #0xa8]
100dcaf74:     	ldr	x8, [x9]
100dcaf78:     	subs	x8, x8, #0x1
100dcaf7c:     	str	x8, [x9]
100dcaf80:     	b.ne	0x100dcae88 <_impl_backend$services$request_body_stream$$$function__2_copy_request_body_to_file+0x2bc8>
100dcaf84:     	ldr	x0, [sp, #0xa8]
100dcaf88:     	ldr	x8, [x0, #0x8]
100dcaf8c:     	ldr	x8, [x8, #0x30]
100dcaf90:     	blr	x8
100dcaf94:     	ldr	x9, [sp, #0xb0]
100dcaf98:     	ldr	x8, [x9]
100dcaf9c:     	subs	x8, x8, #0x1
100dcafa0:     	str	x8, [x9]
100dcafa4:     	b.ne	0x100dcae9c <_impl_backend$services$request_body_stream$$$function__2_copy_request_body_to_file+0x2bdc>
100dcafa8:     	ldr	x0, [sp, #0xb0]
100dcafac:     	ldr	x8, [x0, #0x8]
100dcafb0:     	ldr	x8, [x8, #0x30]
100dcafb4:     	blr	x8
100dcafb8:     	cbz	x28, 0x100dcafdc <_impl_backend$services$request_body_stream$$$function__2_copy_request_body_to_file+0x2d1c>
100dcafbc:     	ldr	x8, [x28]
100dcafc0:     	subs	x8, x8, #0x1
100dcafc4:     	str	x8, [x28]
100dcafc8:     	b.ne	0x100dcafdc <_impl_backend$services$request_body_stream$$$function__2_copy_request_body_to_file+0x2d1c>
100dcafcc:     	ldr	x8, [x28, #0x8]
100dcafd0:     	ldr	x8, [x8, #0x30]
100dcafd4:     	mov	x0, x28
100dcafd8:     	blr	x8
100dcafdc:     	ldr	x8, [sp, #0xe8]
100dcafe0:     	cbz	x8, 0x100dcb008 <_impl_backend$services$request_body_stream$$$function__2_copy_request_body_to_file+0x2d48>
100dcafe4:     	ldr	x9, [sp, #0xe8]
100dcafe8:     	ldr	x8, [x9]
100dcafec:     	subs	x8, x8, #0x1
100dcaff0:     	str	x8, [x9]
100dcaff4:     	b.ne	0x100dcb008 <_impl_backend$services$request_body_stream$$$function__2_copy_request_body_to_file+0x2d48>
100dcaff8:     	ldr	x0, [sp, #0xe8]
100dcaffc:     	ldr	x8, [x0, #0x8]
100dcb000:     	ldr	x8, [x8, #0x30]
100dcb004:     	blr	x8
100dcb008:     	ldr	x8, [sp, #0xc8]
100dcb00c:     	cbz	x8, 0x100dcb034 <_impl_backend$services$request_body_stream$$$function__2_copy_request_body_to_file+0x2d74>
100dcb010:     	ldr	x9, [sp, #0xc8]
100dcb014:     	ldr	x8, [x9]
100dcb018:     	subs	x8, x8, #0x1
100dcb01c:     	str	x8, [x9]
100dcb020:     	b.ne	0x100dcb034 <_impl_backend$services$request_body_stream$$$function__2_copy_request_body_to_file+0x2d74>
100dcb024:     	ldr	x0, [sp, #0xc8]
100dcb028:     	ldr	x8, [x0, #0x8]
100dcb02c:     	ldr	x8, [x8, #0x30]
100dcb030:     	blr	x8
100dcb034:     	ldr	x8, [sp, #0x98]
100dcb038:     	cbz	x8, 0x100dcb060 <_impl_backend$services$request_body_stream$$$function__2_copy_request_body_to_file+0x2da0>
100dcb03c:     	ldr	x9, [sp, #0x98]
100dcb040:     	ldr	x8, [x9]
100dcb044:     	subs	x8, x8, #0x1
100dcb048:     	str	x8, [x9]
100dcb04c:     	b.ne	0x100dcb060 <_impl_backend$services$request_body_stream$$$function__2_copy_request_body_to_file+0x2da0>
100dcb050:     	ldr	x0, [sp, #0x98]
100dcb054:     	ldr	x8, [x0, #0x8]
100dcb058:     	ldr	x8, [x8, #0x30]
100dcb05c:     	blr	x8
100dcb060:     	ldr	x8, [sp, #0xa0]
100dcb064:     	cbz	x8, 0x100dcb08c <_impl_backend$services$request_body_stream$$$function__2_copy_request_body_to_file+0x2dcc>
100dcb068:     	ldr	x9, [sp, #0xa0]
100dcb06c:     	ldr	x8, [x9]
100dcb070:     	subs	x8, x8, #0x1
100dcb074:     	str	x8, [x9]
100dcb078:     	b.ne	0x100dcb08c <_impl_backend$services$request_body_stream$$$function__2_copy_request_body_to_file+0x2dcc>
100dcb07c:     	ldr	x0, [sp, #0xa0]
100dcb080:     	ldr	x8, [x0, #0x8]
100dcb084:     	ldr	x8, [x8, #0x30]
100dcb088:     	blr	x8
100dcb08c:     	cbz	x24, 0x100dcb0b0 <_impl_backend$services$request_body_stream$$$function__2_copy_request_body_to_file+0x2df0>
100dcb090:     	ldr	x8, [x24]
100dcb094:     	subs	x8, x8, #0x1
100dcb098:     	str	x8, [x24]
100dcb09c:     	b.ne	0x100dcb0b0 <_impl_backend$services$request_body_stream$$$function__2_copy_request_body_to_file+0x2df0>
100dcb0a0:     	ldr	x8, [x24, #0x8]
100dcb0a4:     	ldr	x8, [x8, #0x30]
100dcb0a8:     	mov	x0, x24
100dcb0ac:     	blr	x8
100dcb0b0:     	ldr	x9, [sp, #0xf0]
100dcb0b4:     	ldr	x8, [x9]
100dcb0b8:     	subs	x8, x8, #0x1
100dcb0bc:     	str	x8, [x9]
100dcb0c0:     	b.eq	0x100dcb11c <_impl_backend$services$request_body_stream$$$function__2_copy_request_body_to_file+0x2e5c>
100dcb0c4:     	ldr	x9, [sp, #0xe0]
100dcb0c8:     	ldr	x8, [x9]
100dcb0cc:     	subs	x8, x8, #0x1
100dcb0d0:     	str	x8, [x9]
100dcb0d4:     	b.eq	0x100dcb140 <_impl_backend$services$request_body_stream$$$function__2_copy_request_body_to_file+0x2e80>
100dcb0d8:     	ldr	x9, [sp, #0xf8]
100dcb0dc:     	ldr	x8, [x9]
100dcb0e0:     	subs	x8, x8, #0x1
100dcb0e4:     	str	x8, [x9]
100dcb0e8:     	b.eq	0x100dcb164 <_impl_backend$services$request_body_stream$$$function__2_copy_request_body_to_file+0x2ea4>
100dcb0ec:     	ldr	x9, [sp, #0xc0]
100dcb0f0:     	ldr	x8, [x9]
100dcb0f4:     	subs	x8, x8, #0x1
100dcb0f8:     	str	x8, [x9]
100dcb0fc:     	b.eq	0x100dcb188 <_impl_backend$services$request_body_stream$$$function__2_copy_request_body_to_file+0x2ec8>
100dcb100:     	ldr	x19, [sp, #0x90]
100dcb104:     	ldr	x8, [x19]
100dcb108:     	subs	x8, x8, #0x1
100dcb10c:     	str	x8, [x19]
100dcb110:     	ldr	x0, [sp, #0xb0]
100dcb114:     	b.ne	0x100dc97dc <_impl_backend$services$request_body_stream$$$function__2_copy_request_body_to_file+0x151c>
100dcb118:     	b	0x100dc97c4 <_impl_backend$services$request_body_stream$$$function__2_copy_request_body_to_file+0x1504>
100dcb11c:     	ldr	x0, [sp, #0xf0]
100dcb120:     	ldr	x8, [x0, #0x8]
100dcb124:     	ldr	x8, [x8, #0x30]
100dcb128:     	blr	x8
100dcb12c:     	ldr	x9, [sp, #0xe0]
100dcb130:     	ldr	x8, [x9]
100dcb134:     	subs	x8, x8, #0x1
100dcb138:     	str	x8, [x9]
100dcb13c:     	b.ne	0x100dcb0d8 <_impl_backend$services$request_body_stream$$$function__2_copy_request_body_to_file+0x2e18>
100dcb140:     	ldr	x0, [sp, #0xe0]
100dcb144:     	ldr	x8, [x0, #0x8]
100dcb148:     	ldr	x8, [x8, #0x30]
100dcb14c:     	blr	x8
100dcb150:     	ldr	x9, [sp, #0xf8]
100dcb154:     	ldr	x8, [x9]
100dcb158:     	subs	x8, x8, #0x1
100dcb15c:     	str	x8, [x9]
100dcb160:     	b.ne	0x100dcb0ec <_impl_backend$services$request_body_stream$$$function__2_copy_request_body_to_file+0x2e2c>
100dcb164:     	ldr	x0, [sp, #0xf8]
100dcb168:     	ldr	x8, [x0, #0x8]
100dcb16c:     	ldr	x8, [x8, #0x30]
100dcb170:     	blr	x8
100dcb174:     	ldr	x9, [sp, #0xc0]
100dcb178:     	ldr	x8, [x9]
100dcb17c:     	subs	x8, x8, #0x1
100dcb180:     	str	x8, [x9]
100dcb184:     	b.ne	0x100dcb100 <_impl_backend$services$request_body_stream$$$function__2_copy_request_body_to_file+0x2e40>
100dcb188:     	ldr	x0, [sp, #0xc0]
100dcb18c:     	ldr	x8, [x0, #0x8]
100dcb190:     	ldr	x8, [x8, #0x30]
100dcb194:     	blr	x8
100dcb198:     	b	0x100dcb100 <_impl_backend$services$request_body_stream$$$function__2_copy_request_body_to_file+0x2e40>
100dcb19c:     	adrp	x8, 0x102620000 <_mod_consts+0x1008>
100dcb1a0:     	ldr	x2, [x8, #0xe50]
100dcb1a4:     	sub	x1, x29, #0xc0
100dcb1a8:     	ldr	x0, [sp, #0xd8]
100dcb1ac:     	bl	0x10240f32c <_FORMAT_UNBOUND_LOCAL_ERROR>
100dcb1b0:     	ldur	x8, [x29, #-0xc0]
100dcb1b4:     	adrp	x9, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100dcb1b8:     	ldr	x9, [x9, #0x388]
100dcb1bc:     	cmp	x8, x9
100dcb1c0:     	b.eq	0x100dcb1e0 <_impl_backend$services$request_body_stream$$$function__2_copy_request_body_to_file+0x2f20>
100dcb1c4:     	cbz	x8, 0x100dcb1e0 <_impl_backend$services$request_body_stream$$$function__2_copy_request_body_to_file+0x2f20>
100dcb1c8:     	sub	x8, x29, #0xc0
100dcb1cc:     	sub	x1, x29, #0xc0
100dcb1d0:     	orr	x2, x8, #0x8
100dcb1d4:     	add	x3, x8, #0x10
100dcb1d8:     	ldr	x0, [sp, #0xd8]
100dcb1dc:     	bl	0x10240f500 <_Nuitka_Err_NormalizeException>
100dcb1e0:     	ldur	x1, [x29, #-0xb8]
100dcb1e4:     	ldr	x8, [sp, #0xd8]
100dcb1e8:     	ldr	x0, [x8, #0x140]
100dcb1ec:     	bl	0x100dcb8c8 <_CHAIN_EXCEPTION>
100dcb1f0:     	mov	x26, #0x0               ; =0
100dcb1f4:     	mov	x27, #0x0               ; =0
100dcb1f8:     	mov	w1, #0x32               ; =50
100dcb1fc:     	ldp	x8, x10, [sp, #0xa0]
100dcb200:     	str	x8, [sp, #0xd0]
100dcb204:     	ldr	x9, [sp, #0xb8]
100dcb208:     	mov	x20, x21
100dcb20c:     	ldp	x19, x0, [sp, #0x90]
100dcb210:     	b	0x100dc939c <_impl_backend$services$request_body_stream$$$function__2_copy_request_body_to_file+0x10dc>
100dcb214:     	str	x19, [sp, #0xb0]
100dcb218:     	b	0x100dcb250 <_impl_backend$services$request_body_stream$$$function__2_copy_request_body_to_file+0x2f90>
100dcb21c:     	mov	x26, #0x0               ; =0
100dcb220:     	str	xzr, [sp, #0xc8]
100dcb224:     	ldr	q0, [x24, #0x60]
100dcb228:     	stur	q0, [x29, #-0xc0]
100dcb22c:     	ldr	x8, [x24, #0x70]
100dcb230:     	stur	x8, [x29, #-0xb0]
100dcb234:     	stp	xzr, xzr, [x24, #0x68]
100dcb238:     	stur	xzr, [x24, #0x60]
100dcb23c:     	mov	w1, #0x30               ; =48
100dcb240:     	ldr	x8, [sp, #0xa0]
100dcb244:     	str	x8, [sp, #0xd0]
100dcb248:     	b	0x100dcac74 <_impl_backend$services$request_body_stream$$$function__2_copy_request_body_to_file+0x29b4>
100dcb24c:     	str	x24, [sp, #0x98]
100dcb250:     	str	xzr, [sp, #0xe8]
100dcb254:     	mov	x28, #0x0               ; =0
100dcb258:     	ldr	x9, [sp, #0xd8]
100dcb25c:     	ldr	q0, [x9, #0x60]
100dcb260:     	stur	q0, [x29, #-0xc0]
100dcb264:     	ldr	x8, [x9, #0x70]
100dcb268:     	stur	x8, [x29, #-0xb0]
100dcb26c:     	stp	xzr, xzr, [x9, #0x68]
100dcb270:     	str	xzr, [x9, #0x60]
100dcb274:     	mov	w1, #0x3e               ; =62
100dcb278:     	ldp	x8, x10, [sp, #0xa0]
100dcb27c:     	stp	xzr, x8, [sp, #0xc8]
100dcb280:     	ldr	x9, [sp, #0xb8]
100dcb284:     	mov	x20, x21
100dcb288:     	ldp	x19, x0, [sp, #0x90]
100dcb28c:     	b	0x100dcae18 <_impl_backend$services$request_body_stream$$$function__2_copy_request_body_to_file+0x2b58>
100dcb290:     	adrp	x8, 0x102620000 <_mod_consts+0x1008>
100dcb294:     	ldr	x2, [x8, #0xe08]
100dcb298:     	sub	x1, x29, #0xc0
100dcb29c:     	ldr	x0, [sp, #0xd8]
100dcb2a0:     	bl	0x10240f32c <_FORMAT_UNBOUND_LOCAL_ERROR>
100dcb2a4:     	ldur	x8, [x29, #-0xc0]
100dcb2a8:     	adrp	x9, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100dcb2ac:     	ldr	x9, [x9, #0x388]
100dcb2b0:     	cmp	x8, x9
100dcb2b4:     	b.eq	0x100dcb2d4 <_impl_backend$services$request_body_stream$$$function__2_copy_request_body_to_file+0x3014>
100dcb2b8:     	cbz	x8, 0x100dcb2d4 <_impl_backend$services$request_body_stream$$$function__2_copy_request_body_to_file+0x3014>
100dcb2bc:     	sub	x8, x29, #0xc0
100dcb2c0:     	sub	x1, x29, #0xc0
100dcb2c4:     	orr	x2, x8, #0x8
100dcb2c8:     	add	x3, x8, #0x10
100dcb2cc:     	ldr	x0, [sp, #0xd8]
100dcb2d0:     	bl	0x10240f500 <_Nuitka_Err_NormalizeException>
100dcb2d4:     	ldur	x1, [x29, #-0xb8]
100dcb2d8:     	ldr	x8, [sp, #0xd8]
100dcb2dc:     	ldr	x0, [x8, #0x140]
100dcb2e0:     	bl	0x100dcb8c8 <_CHAIN_EXCEPTION>
100dcb2e4:     	stp	xzr, xzr, [sp, #0xc8]
100dcb2e8:     	str	xzr, [sp, #0xe8]
100dcb2ec:     	mov	x28, #0x0               ; =0
100dcb2f0:     	mov	w1, #0x3f               ; =63
100dcb2f4:     	b	0x100dcb57c <_impl_backend$services$request_body_stream$$$function__2_copy_request_body_to_file+0x32bc>
100dcb2f8:     	bl	0x100dcb998 <_module_var_accessor_backend$services$request_body_stream$_stream_error>
100dcb2fc:     	cbz	x0, 0x100dcb7fc <_impl_backend$services$request_body_stream$$$function__2_copy_request_body_to_file+0x353c>
100dcb300:     	mov	x1, x0
100dcb304:     	adrp	x8, 0x102620000 <_mod_consts+0x1008>
100dcb308:     	ldr	x8, [x8, #0xe40]
100dcb30c:     	mov	w9, #0x31               ; =49
100dcb310:     	str	w9, [x25, #0x28]
100dcb314:     	ldr	x9, [sp, #0xc0]
100dcb318:     	stp	x9, x8, [x29, #-0x80]
100dcb31c:     	sub	x2, x29, #0x80
100dcb320:     	ldr	x0, [sp, #0xd8]
100dcb324:     	bl	0x10256ac34 <_CALL_FUNCTION_WITH_ARGS2>
100dcb328:     	cbz	x0, 0x100dcb630 <_impl_backend$services$request_body_stream$$$function__2_copy_request_body_to_file+0x3370>
100dcb32c:     	stur	x0, [x29, #-0xc0]
100dcb330:     	sub	x1, x29, #0xc0
100dcb334:     	ldr	x0, [sp, #0xd8]
100dcb338:     	bl	0x102413e7c <_RAISE_EXCEPTION_WITH_TYPE>
100dcb33c:     	mov	x26, #0x0               ; =0
100dcb340:     	str	xzr, [sp, #0xc8]
100dcb344:     	mov	w1, #0x31               ; =49
100dcb348:     	b	0x100dcb240 <_impl_backend$services$request_body_stream$$$function__2_copy_request_body_to_file+0x2f80>
100dcb34c:     	ldr	x9, [sp, #0xd8]
100dcb350:     	ldr	q0, [x9, #0x60]
100dcb354:     	stur	q0, [x29, #-0xc0]
100dcb358:     	ldr	x8, [x9, #0x70]
100dcb35c:     	stur	x8, [x29, #-0xb0]
100dcb360:     	stp	xzr, xzr, [x9, #0x68]
100dcb364:     	str	xzr, [x9, #0x60]
100dcb368:     	b	0x100dcb61c <_impl_backend$services$request_body_stream$$$function__2_copy_request_body_to_file+0x335c>
100dcb36c:     	str	xzr, [sp, #0xc8]
100dcb370:     	str	xzr, [sp, #0xe8]
100dcb374:     	mov	x28, #0x0               ; =0
100dcb378:     	ldr	x9, [sp, #0xd8]
100dcb37c:     	ldr	q0, [x9, #0x60]
100dcb380:     	stur	q0, [x29, #-0xc0]
100dcb384:     	ldr	x8, [x9, #0x70]
100dcb388:     	stur	x8, [x29, #-0xb0]
100dcb38c:     	stp	xzr, xzr, [x9, #0x68]
100dcb390:     	str	xzr, [x9, #0x60]
100dcb394:     	mov	w1, #0x44               ; =68
100dcb398:     	b	0x100dcb740 <_impl_backend$services$request_body_stream$$$function__2_copy_request_body_to_file+0x3480>
100dcb39c:     	adrp	x8, 0x102620000 <_mod_consts+0x1008>
100dcb3a0:     	ldr	x2, [x8, #0xe60]
100dcb3a4:     	sub	x20, x29, #0xc0
100dcb3a8:     	sub	x1, x29, #0xc0
100dcb3ac:     	ldr	x0, [sp, #0xd8]
100dcb3b0:     	bl	0x10240f32c <_FORMAT_UNBOUND_LOCAL_ERROR>
100dcb3b4:     	ldur	x8, [x29, #-0xc0]
100dcb3b8:     	adrp	x9, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100dcb3bc:     	ldr	x9, [x9, #0x388]
100dcb3c0:     	cmp	x8, x9
100dcb3c4:     	ccmp	x8, #0x0, #0x4, ne
100dcb3c8:     	b.eq	0x100dcb3e0 <_impl_backend$services$request_body_stream$$$function__2_copy_request_body_to_file+0x3120>
100dcb3cc:     	sub	x1, x29, #0xc0
100dcb3d0:     	orr	x2, x20, #0x8
100dcb3d4:     	add	x3, x20, #0x10
100dcb3d8:     	ldr	x0, [sp, #0xd8]
100dcb3dc:     	bl	0x10240f500 <_Nuitka_Err_NormalizeException>
100dcb3e0:     	ldur	x1, [x29, #-0xb8]
100dcb3e4:     	ldr	x8, [sp, #0xd8]
100dcb3e8:     	ldr	x0, [x8, #0x140]
100dcb3ec:     	bl	0x100dcb8c8 <_CHAIN_EXCEPTION>
100dcb3f0:     	mov	x0, #0x0                ; =0
100dcb3f4:     	str	xzr, [sp, #0xe8]
100dcb3f8:     	mov	x28, #0x0               ; =0
100dcb3fc:     	mov	w1, #0x3e               ; =62
100dcb400:     	ldp	x8, x10, [sp, #0xa0]
100dcb404:     	stp	xzr, x8, [sp, #0xc8]
100dcb408:     	mov	x27, x19
100dcb40c:     	ldr	x9, [sp, #0xb8]
100dcb410:     	mov	x20, x21
100dcb414:     	ldr	x19, [sp, #0x90]
100dcb418:     	mov	x26, x24
100dcb41c:     	b	0x100dc939c <_impl_backend$services$request_body_stream$$$function__2_copy_request_body_to_file+0x10dc>
100dcb420:     	cbz	x19, 0x100dcb690 <_impl_backend$services$request_body_stream$$$function__2_copy_request_body_to_file+0x33d0>
100dcb424:     	str	xzr, [sp, #0xc8]
100dcb428:     	str	xzr, [sp, #0xe8]
100dcb42c:     	mov	x28, #0x0               ; =0
100dcb430:     	str	x19, [sp, #0xb0]
100dcb434:     	b	0x100dcae34 <_impl_backend$services$request_body_stream$$$function__2_copy_request_body_to_file+0x2b74>
100dcb438:     	ldr	x9, [sp, #0xd8]
100dcb43c:     	ldr	q0, [x9, #0x60]
100dcb440:     	stur	q0, [x29, #-0xc0]
100dcb444:     	ldr	x8, [x9, #0x70]
100dcb448:     	stur	x8, [x29, #-0xb0]
100dcb44c:     	stp	xzr, xzr, [x9, #0x68]
100dcb450:     	str	xzr, [x9, #0x60]
100dcb454:     	ldr	x8, [x20]
100dcb458:     	subs	x8, x8, #0x1
100dcb45c:     	str	x8, [x20]
100dcb460:     	b.ne	0x100dcb474 <_impl_backend$services$request_body_stream$$$function__2_copy_request_body_to_file+0x31b4>
100dcb464:     	ldr	x8, [x20, #0x8]
100dcb468:     	ldr	x8, [x8, #0x30]
100dcb46c:     	mov	x0, x20
100dcb470:     	blr	x8
100dcb474:     	str	xzr, [sp, #0xc8]
100dcb478:     	str	xzr, [sp, #0xe8]
100dcb47c:     	mov	x28, #0x0               ; =0
100dcb480:     	mov	w1, #0x3f               ; =63
100dcb484:     	ldr	x8, [sp, #0xa0]
100dcb488:     	str	x8, [sp, #0xd0]
100dcb48c:     	b	0x100dcb740 <_impl_backend$services$request_body_stream$$$function__2_copy_request_body_to_file+0x3480>
100dcb490:     	str	xzr, [sp, #0xc8]
100dcb494:     	str	xzr, [sp, #0xe8]
100dcb498:     	mov	x28, #0x0               ; =0
100dcb49c:     	ldr	x9, [sp, #0xd8]
100dcb4a0:     	ldr	q0, [x9, #0x60]
100dcb4a4:     	stur	q0, [x29, #-0xc0]
100dcb4a8:     	ldr	x8, [x9, #0x70]
100dcb4ac:     	stur	x8, [x29, #-0xb0]
100dcb4b0:     	stp	xzr, xzr, [x9, #0x68]
100dcb4b4:     	str	xzr, [x9, #0x60]
100dcb4b8:     	mov	w1, #0x40               ; =64
100dcb4bc:     	b	0x100dcb740 <_impl_backend$services$request_body_stream$$$function__2_copy_request_body_to_file+0x3480>
100dcb4c0:     	bl	0x100dcb998 <_module_var_accessor_backend$services$request_body_stream$_stream_error>
100dcb4c4:     	cbz	x0, 0x100dcb814 <_impl_backend$services$request_body_stream$$$function__2_copy_request_body_to_file+0x3554>
100dcb4c8:     	mov	x1, x0
100dcb4cc:     	adrp	x8, 0x102620000 <_mod_consts+0x1008>
100dcb4d0:     	ldr	x8, [x8, #0xe28]
100dcb4d4:     	mov	w9, #0x41               ; =65
100dcb4d8:     	str	w9, [x25, #0x28]
100dcb4dc:     	ldr	x9, [sp, #0xc0]
100dcb4e0:     	stp	x9, x8, [x29, #-0x80]
100dcb4e4:     	sub	x2, x29, #0x80
100dcb4e8:     	ldr	x0, [sp, #0xd8]
100dcb4ec:     	bl	0x10256ac34 <_CALL_FUNCTION_WITH_ARGS2>
100dcb4f0:     	cbz	x0, 0x100dcb714 <_impl_backend$services$request_body_stream$$$function__2_copy_request_body_to_file+0x3454>
100dcb4f4:     	stur	x0, [x29, #-0xc0]
100dcb4f8:     	sub	x1, x29, #0xc0
100dcb4fc:     	ldr	x0, [sp, #0xd8]
100dcb500:     	bl	0x102413e7c <_RAISE_EXCEPTION_WITH_TYPE>
100dcb504:     	str	xzr, [sp, #0xc8]
100dcb508:     	str	xzr, [sp, #0xe8]
100dcb50c:     	mov	x28, #0x0               ; =0
100dcb510:     	b	0x100dcb73c <_impl_backend$services$request_body_stream$$$function__2_copy_request_body_to_file+0x347c>
100dcb514:     	bl	0x1025930f0 <dyld_stub_binder+0x1025930f0>
100dcb518:     	adrp	x8, 0x102620000 <_mod_consts+0x1008>
100dcb51c:     	ldr	x2, [x8, #0xe78]
100dcb520:     	sub	x1, x29, #0xc0
100dcb524:     	ldr	x0, [sp, #0xd8]
100dcb528:     	bl	0x10240f32c <_FORMAT_UNBOUND_LOCAL_ERROR>
100dcb52c:     	ldur	x8, [x29, #-0xc0]
100dcb530:     	adrp	x9, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100dcb534:     	ldr	x9, [x9, #0x388]
100dcb538:     	cmp	x8, x9
100dcb53c:     	b.eq	0x100dcb55c <_impl_backend$services$request_body_stream$$$function__2_copy_request_body_to_file+0x329c>
100dcb540:     	cbz	x8, 0x100dcb55c <_impl_backend$services$request_body_stream$$$function__2_copy_request_body_to_file+0x329c>
100dcb544:     	sub	x8, x29, #0xc0
100dcb548:     	sub	x1, x29, #0xc0
100dcb54c:     	orr	x2, x8, #0x8
100dcb550:     	add	x3, x8, #0x10
100dcb554:     	ldr	x0, [sp, #0xd8]
100dcb558:     	bl	0x10240f500 <_Nuitka_Err_NormalizeException>
100dcb55c:     	ldur	x1, [x29, #-0xb8]
100dcb560:     	ldr	x8, [sp, #0xd8]
100dcb564:     	ldr	x0, [x8, #0x140]
100dcb568:     	bl	0x100dcb8c8 <_CHAIN_EXCEPTION>
100dcb56c:     	str	xzr, [sp, #0xc8]
100dcb570:     	str	xzr, [sp, #0xe8]
100dcb574:     	mov	x28, #0x0               ; =0
100dcb578:     	mov	w1, #0x42               ; =66
100dcb57c:     	mov	x26, x24
100dcb580:     	mov	x0, x24
100dcb584:     	ldp	x27, x9, [sp, #0xb0]
100dcb588:     	mov	x20, x21
100dcb58c:     	ldr	x10, [sp, #0xa8]
100dcb590:     	ldr	x19, [sp, #0x90]
100dcb594:     	b	0x100dc939c <_impl_backend$services$request_body_stream$$$function__2_copy_request_body_to_file+0x10dc>
100dcb598:     	str	xzr, [sp, #0xc8]
100dcb59c:     	str	xzr, [sp, #0xe8]
100dcb5a0:     	mov	x28, #0x0               ; =0
100dcb5a4:     	ldr	x9, [sp, #0xd8]
100dcb5a8:     	ldr	q0, [x9, #0x60]
100dcb5ac:     	stur	q0, [x29, #-0xc0]
100dcb5b0:     	ldr	x8, [x9, #0x70]
100dcb5b4:     	stur	x8, [x29, #-0xb0]
100dcb5b8:     	stp	xzr, xzr, [x9, #0x68]
100dcb5bc:     	str	xzr, [x9, #0x60]
100dcb5c0:     	mov	w1, #0x42               ; =66
100dcb5c4:     	b	0x100dcb740 <_impl_backend$services$request_body_stream$$$function__2_copy_request_body_to_file+0x3480>
100dcb5c8:     	adrp	x8, 0x102620000 <_mod_consts+0x1008>
100dcb5cc:     	ldr	x2, [x8, #0xe50]
100dcb5d0:     	sub	x1, x29, #0xc0
100dcb5d4:     	ldr	x0, [sp, #0xd8]
100dcb5d8:     	bl	0x10240f32c <_FORMAT_UNBOUND_LOCAL_ERROR>
100dcb5dc:     	ldur	x8, [x29, #-0xc0]
100dcb5e0:     	adrp	x9, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100dcb5e4:     	ldr	x9, [x9, #0x388]
100dcb5e8:     	cmp	x8, x9
100dcb5ec:     	b.eq	0x100dcb60c <_impl_backend$services$request_body_stream$$$function__2_copy_request_body_to_file+0x334c>
100dcb5f0:     	cbz	x8, 0x100dcb60c <_impl_backend$services$request_body_stream$$$function__2_copy_request_body_to_file+0x334c>
100dcb5f4:     	sub	x8, x29, #0xc0
100dcb5f8:     	sub	x1, x29, #0xc0
100dcb5fc:     	orr	x2, x8, #0x8
100dcb600:     	add	x3, x8, #0x10
100dcb604:     	ldr	x0, [sp, #0xd8]
100dcb608:     	bl	0x10240f500 <_Nuitka_Err_NormalizeException>
100dcb60c:     	ldur	x1, [x29, #-0xb8]
100dcb610:     	ldr	x8, [sp, #0xd8]
100dcb614:     	ldr	x0, [x8, #0x140]
100dcb618:     	bl	0x100dcb8c8 <_CHAIN_EXCEPTION>
100dcb61c:     	str	xzr, [sp, #0xc8]
100dcb620:     	str	xzr, [sp, #0xe8]
100dcb624:     	mov	x28, #0x0               ; =0
100dcb628:     	mov	w1, #0x43               ; =67
100dcb62c:     	b	0x100dcb740 <_impl_backend$services$request_body_stream$$$function__2_copy_request_body_to_file+0x3480>
100dcb630:     	mov	x26, #0x0               ; =0
100dcb634:     	str	xzr, [sp, #0xc8]
100dcb638:     	ldr	x9, [sp, #0xd8]
100dcb63c:     	ldr	q0, [x9, #0x60]
100dcb640:     	stur	q0, [x29, #-0xc0]
100dcb644:     	ldr	x8, [x9, #0x70]
100dcb648:     	stur	x8, [x29, #-0xb0]
100dcb64c:     	stp	xzr, xzr, [x9, #0x68]
100dcb650:     	stur	xzr, [x9, #0x60]
100dcb654:     	mov	w1, #0x31               ; =49
100dcb658:     	b	0x100dcb240 <_impl_backend$services$request_body_stream$$$function__2_copy_request_body_to_file+0x2f80>
100dcb65c:     	str	x26, [sp, #0xd0]
100dcb660:     	str	xzr, [x24, #0x90]
100dcb664:     	mov	x0, x24
100dcb668:     	bl	0x100dcc12c <_SET_CURRENT_EXCEPTION_TYPE0>
100dcb66c:     	mov	x9, x24
100dcb670:     	ldr	x8, [x24, #0x60]
100dcb674:     	b	0x100dcacb8 <_impl_backend$services$request_body_stream$$$function__2_copy_request_body_to_file+0x29f8>
100dcb678:     	adrp	x8, 0x102620000 <_mod_consts+0x1008>
100dcb67c:     	ldr	x2, [x8, #0xe20]
100dcb680:     	sub	x1, x29, #0xc0
100dcb684:     	mov	x0, x24
100dcb688:     	bl	0x10256ea78 <_RAISE_CURRENT_EXCEPTION_NAME_ERROR>
100dcb68c:     	b	0x100dc9e1c <_impl_backend$services$request_body_stream$$$function__2_copy_request_body_to_file+0x1b5c>
100dcb690:     	adrp	x8, 0x102620000 <_mod_consts+0x1008>
100dcb694:     	ldr	x2, [x8, #0xe50]
100dcb698:     	sub	x1, x29, #0xc0
100dcb69c:     	ldr	x0, [sp, #0xd8]
100dcb6a0:     	bl	0x10240f32c <_FORMAT_UNBOUND_LOCAL_ERROR>
100dcb6a4:     	ldur	x8, [x29, #-0xc0]
100dcb6a8:     	adrp	x9, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100dcb6ac:     	ldr	x9, [x9, #0x388]
100dcb6b0:     	cmp	x8, x9
100dcb6b4:     	b.eq	0x100dcb6d4 <_impl_backend$services$request_body_stream$$$function__2_copy_request_body_to_file+0x3414>
100dcb6b8:     	cbz	x8, 0x100dcb6d4 <_impl_backend$services$request_body_stream$$$function__2_copy_request_body_to_file+0x3414>
100dcb6bc:     	sub	x8, x29, #0xc0
100dcb6c0:     	sub	x1, x29, #0xc0
100dcb6c4:     	orr	x2, x8, #0x8
100dcb6c8:     	add	x3, x8, #0x10
100dcb6cc:     	ldr	x0, [sp, #0xd8]
100dcb6d0:     	bl	0x10240f500 <_Nuitka_Err_NormalizeException>
100dcb6d4:     	ldur	x1, [x29, #-0xb8]
100dcb6d8:     	ldr	x8, [sp, #0xd8]
100dcb6dc:     	ldr	x0, [x8, #0x140]
100dcb6e0:     	bl	0x100dcb8c8 <_CHAIN_EXCEPTION>
100dcb6e4:     	str	xzr, [sp, #0xe8]
100dcb6e8:     	mov	x28, #0x0               ; =0
100dcb6ec:     	mov	x27, #0x0               ; =0
100dcb6f0:     	mov	w1, #0x45               ; =69
100dcb6f4:     	ldr	x8, [sp, #0xa0]
100dcb6f8:     	stp	xzr, x8, [sp, #0xc8]
100dcb6fc:     	b	0x100dcb744 <_impl_backend$services$request_body_stream$$$function__2_copy_request_body_to_file+0x3484>
100dcb700:     	mov	w1, #0x34               ; =52
100dcb704:     	mov	x20, x21
100dcb708:     	ldur	x8, [x29, #-0xb0]
100dcb70c:     	cbnz	x8, 0x100dc9dec <_impl_backend$services$request_body_stream$$$function__2_copy_request_body_to_file+0x1b2c>
100dcb710:     	b	0x100dc9e6c <_impl_backend$services$request_body_stream$$$function__2_copy_request_body_to_file+0x1bac>
100dcb714:     	str	xzr, [sp, #0xc8]
100dcb718:     	str	xzr, [sp, #0xe8]
100dcb71c:     	mov	x28, #0x0               ; =0
100dcb720:     	ldr	x9, [sp, #0xd8]
100dcb724:     	ldr	q0, [x9, #0x60]
100dcb728:     	stur	q0, [x29, #-0xc0]
100dcb72c:     	ldr	x8, [x9, #0x70]
100dcb730:     	stur	x8, [x29, #-0xb0]
100dcb734:     	stp	xzr, xzr, [x9, #0x68]
100dcb738:     	str	xzr, [x9, #0x60]
100dcb73c:     	mov	w1, #0x41               ; =65
100dcb740:     	mov	x27, x19
100dcb744:     	ldr	x9, [sp, #0xb8]
100dcb748:     	mov	x20, x21
100dcb74c:     	ldr	x10, [sp, #0xa8]
100dcb750:     	ldp	x19, x0, [sp, #0x90]
100dcb754:     	mov	x26, x24
100dcb758:     	b	0x100dc939c <_impl_backend$services$request_body_stream$$$function__2_copy_request_body_to_file+0x10dc>
100dcb75c:     	adrp	x8, 0x102620000 <_mod_consts+0x1008>
100dcb760:     	ldr	x2, [x8, #0xe20]
100dcb764:     	sub	x1, x29, #0xc0
100dcb768:     	mov	x0, x24
100dcb76c:     	bl	0x10256ea78 <_RAISE_CURRENT_EXCEPTION_NAME_ERROR>
100dcb770:     	b	0x100dca3a4 <_impl_backend$services$request_body_stream$$$function__2_copy_request_body_to_file+0x20e4>
100dcb774:     	mov	w1, #0x1c               ; =28
100dcb778:     	ldur	x8, [x29, #-0xb0]
100dcb77c:     	cbnz	x8, 0x100dc9fc4 <_impl_backend$services$request_body_stream$$$function__2_copy_request_body_to_file+0x1d04>
100dcb780:     	b	0x100dc9fd8 <_impl_backend$services$request_body_stream$$$function__2_copy_request_body_to_file+0x1d18>
100dcb784:     	adrp	x8, 0x102620000 <_mod_consts+0x1008>
100dcb788:     	ldr	x2, [x8, #0xe20]
100dcb78c:     	sub	x1, x29, #0xc0
100dcb790:     	mov	x0, x24
100dcb794:     	bl	0x10256ea78 <_RAISE_CURRENT_EXCEPTION_NAME_ERROR>
100dcb798:     	b	0x100dca02c <_impl_backend$services$request_body_stream$$$function__2_copy_request_body_to_file+0x1d6c>
100dcb79c:     	adrp	x8, 0x102620000 <_mod_consts+0x1008>
100dcb7a0:     	ldr	x2, [x8, #0xe20]
100dcb7a4:     	sub	x1, x29, #0xc0
100dcb7a8:     	ldr	x0, [sp, #0xd8]
100dcb7ac:     	bl	0x10256ea78 <_RAISE_CURRENT_EXCEPTION_NAME_ERROR>
100dcb7b0:     	b	0x100dca878 <_impl_backend$services$request_body_stream$$$function__2_copy_request_body_to_file+0x25b8>
100dcb7b4:     	adrp	x8, 0x102620000 <_mod_consts+0x1008>
100dcb7b8:     	ldr	x2, [x8, #0xe20]
100dcb7bc:     	sub	x1, x29, #0xc0
100dcb7c0:     	ldr	x0, [sp, #0xd8]
100dcb7c4:     	bl	0x10256ea78 <_RAISE_CURRENT_EXCEPTION_NAME_ERROR>
100dcb7c8:     	b	0x100dcac40 <_impl_backend$services$request_body_stream$$$function__2_copy_request_body_to_file+0x2980>
100dcb7cc:     	adrp	x8, 0x102620000 <_mod_consts+0x1008>
100dcb7d0:     	ldr	x2, [x8, #0xe20]
100dcb7d4:     	sub	x1, x29, #0xc0
100dcb7d8:     	ldr	x0, [sp, #0xd8]
100dcb7dc:     	bl	0x10256ea78 <_RAISE_CURRENT_EXCEPTION_NAME_ERROR>
100dcb7e0:     	b	0x100dca76c <_impl_backend$services$request_body_stream$$$function__2_copy_request_body_to_file+0x24ac>
100dcb7e4:     	adrp	x8, 0x102620000 <_mod_consts+0x1008>
100dcb7e8:     	ldr	x2, [x8, #0xe20]
100dcb7ec:     	sub	x1, x29, #0xc0
100dcb7f0:     	ldr	x0, [sp, #0xd8]
100dcb7f4:     	bl	0x10256ea78 <_RAISE_CURRENT_EXCEPTION_NAME_ERROR>
100dcb7f8:     	b	0x100dca8c8 <_impl_backend$services$request_body_stream$$$function__2_copy_request_body_to_file+0x2608>
100dcb7fc:     	adrp	x8, 0x102620000 <_mod_consts+0x1008>
100dcb800:     	ldr	x2, [x8, #0xe20]
100dcb804:     	sub	x1, x29, #0xc0
100dcb808:     	ldr	x0, [sp, #0xd8]
100dcb80c:     	bl	0x10256ea78 <_RAISE_CURRENT_EXCEPTION_NAME_ERROR>
100dcb810:     	b	0x100dcb33c <_impl_backend$services$request_body_stream$$$function__2_copy_request_body_to_file+0x307c>
100dcb814:     	adrp	x8, 0x102620000 <_mod_consts+0x1008>
100dcb818:     	ldr	x2, [x8, #0xe20]
100dcb81c:     	sub	x1, x29, #0xc0
100dcb820:     	ldr	x0, [sp, #0xd8]
100dcb824:     	bl	0x10256ea78 <_RAISE_CURRENT_EXCEPTION_NAME_ERROR>
100dcb828:     	b	0x100dcb504 <_impl_backend$services$request_body_stream$$$function__2_copy_request_body_to_file+0x3244>

00000001024bfc14 <_impl_backend$services$request_body_stream$$$function__2_copy_request_body_to_file.cold.1>:
1024bfc14:     	stp	x29, x30, [sp, #-0x10]!
1024bfc18:     	mov	x29, sp
1024bfc1c:     	bl	0x100dcc1ec <_OUTLINED_FUNCTION_1>
1024bfc20:     	bl	0x100dcc204 <_OUTLINED_FUNCTION_3>

00000001024bfc24 <_impl_backend$services$request_body_stream$$$function__2_copy_request_body_to_file.cold.2>:
1024bfc24:     	stp	x29, x30, [sp, #-0x10]!
1024bfc28:     	mov	x29, sp
1024bfc2c:     	bl	0x100dcc1ec <_OUTLINED_FUNCTION_1>
1024bfc30:     	bl	0x100dcc204 <_OUTLINED_FUNCTION_3>

