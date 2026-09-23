; ARM64/Nuitka disassembly recovered from shipped aicanvas-backend
; module: backend.services.image_derivative_cache
; NOT original source code.

0000000100bb4b64 <_impl_backend$services$image_derivative_cache$$$function__1__stamp>:
100bb4b64:     	sub	sp, sp, #0x70
100bb4b68:     	stp	x26, x25, [sp, #0x20]
100bb4b6c:     	stp	x24, x23, [sp, #0x30]
100bb4b70:     	stp	x22, x21, [sp, #0x40]
100bb4b74:     	stp	x20, x19, [sp, #0x50]
100bb4b78:     	stp	x29, x30, [sp, #0x60]
100bb4b7c:     	add	x29, sp, #0x60
100bb4b80:     	mov	x20, x0
100bb4b84:     	ldr	x19, [x2]
100bb4b88:     	adrp	x25, 0x102616000 <__MergedGlobals.127+0xaa0>
100bb4b8c:     	ldr	x22, [x25, #0x7d0]
100bb4b90:     	cbz	x22, 0x100bb4bd0 <_impl_backend$services$image_derivative_cache$$$function__1__stamp+0x6c>
100bb4b94:     	ldr	x8, [x22]
100bb4b98:     	cmp	x8, #0x2
100bb4b9c:     	b.lt	0x100bb4bac <_impl_backend$services$image_derivative_cache$$$function__1__stamp+0x48>
100bb4ba0:     	sub	x8, x8, #0x1
100bb4ba4:     	str	x8, [x22]
100bb4ba8:     	b	0x100bb4bd0 <_impl_backend$services$image_derivative_cache$$$function__1__stamp+0x6c>
100bb4bac:     	ldr	x9, [x22, #0x10]
100bb4bb0:     	cbz	x9, 0x100bb4bf8 <_impl_backend$services$image_derivative_cache$$$function__1__stamp+0x94>
100bb4bb4:     	subs	x8, x8, #0x1
100bb4bb8:     	str	x8, [x22]
100bb4bbc:     	b.ne	0x100bb4bd0 <_impl_backend$services$image_derivative_cache$$$function__1__stamp+0x6c>
100bb4bc0:     	ldr	x8, [x22, #0x8]
100bb4bc4:     	ldr	x8, [x8, #0x30]
100bb4bc8:     	mov	x0, x22
100bb4bcc:     	blr	x8
100bb4bd0:     	adrp	x21, 0x102616000 <__MergedGlobals.127+0xaa0>
100bb4bd4:     	add	x21, x21, #0x7b8
100bb4bd8:     	ldr	x1, [x21]
100bb4bdc:     	adrp	x8, 0x1025d1000 <_global_constants+0x88>
100bb4be0:     	ldr	x2, [x8, #0xc90]
100bb4be4:     	mov	x0, x20
100bb4be8:     	mov	w3, #0x10               ; =16
100bb4bec:     	bl	0x102407d40 <_MAKE_FUNCTION_FRAME>
100bb4bf0:     	mov	x22, x0
100bb4bf4:     	str	x0, [x21, #0x18]
100bb4bf8:     	ldr	x9, [x20, #0x38]
100bb4bfc:     	add	x10, x22, #0x58
100bb4c00:     	ldr	x8, [x9, #0x8]
100bb4c04:     	str	x8, [x22, #0x88]
100bb4c08:     	str	x10, [x9, #0x8]
100bb4c0c:     	cbz	x8, 0x100bb4c58 <_impl_backend$services$image_derivative_cache$$$function__1__stamp+0xf4>
100bb4c10:     	ldrb	w9, [x8, #0x45]
100bb4c14:     	cmp	w9, #0x1
100bb4c18:     	b.eq	0x100bb4c38 <_impl_backend$services$image_derivative_cache$$$function__1__stamp+0xd4>
100bb4c1c:     	ldr	x9, [x8, #0x38]
100bb4c20:     	ldr	x10, [x8, #0x20]
100bb4c24:     	ldrsw	x11, [x10, #0xa8]
100bb4c28:     	add	x10, x10, x11, lsl #1
100bb4c2c:     	add	x10, x10, #0xb8
100bb4c30:     	cmp	x9, x10
100bb4c34:     	b.lo	0x100bb4c58 <_impl_backend$services$image_derivative_cache$$$function__1__stamp+0xf4>
100bb4c38:     	ldr	x9, [x22, #0x80]
100bb4c3c:     	cbz	x9, 0x100bb4c58 <_impl_backend$services$image_derivative_cache$$$function__1__stamp+0xf4>
100bb4c40:     	ldr	x8, [x8, #0x28]
100bb4c44:     	str	x8, [x9, #0x10]
100bb4c48:     	cbz	x8, 0x100bb4c58 <_impl_backend$services$image_derivative_cache$$$function__1__stamp+0xf4>
100bb4c4c:     	ldr	x9, [x8]
100bb4c50:     	add	x9, x9, #0x1
100bb4c54:     	str	x9, [x8]
100bb4c58:     	str	wzr, [x22, #0x40]
100bb4c5c:     	ldr	x8, [x22]
100bb4c60:     	add	x8, x8, #0x1
100bb4c64:     	str	x8, [x22]
100bb4c68:     	mov	x0, x20
100bb4c6c:     	mov	x1, x19
100bb4c70:     	mov	x2, #0x0                ; =0
100bb4c74:     	mov	x3, #0x0                ; =0
100bb4c78:     	bl	0x102410218 <_OS_STAT>
100bb4c7c:     	mov	x21, x0
100bb4c80:     	cbz	x0, 0x100bb4d40 <_impl_backend$services$image_derivative_cache$$$function__1__stamp+0x1dc>
100bb4c84:     	adrp	x8, 0x102616000 <__MergedGlobals.127+0xaa0>
100bb4c88:     	ldr	x2, [x8, #0x810]
100bb4c8c:     	mov	x0, x20
100bb4c90:     	mov	x1, x21
100bb4c94:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
100bb4c98:     	cbz	x0, 0x100bb4d60 <_impl_backend$services$image_derivative_cache$$$function__1__stamp+0x1fc>
100bb4c9c:     	mov	x24, x0
100bb4ca0:     	mov	x0, x20
100bb4ca4:     	mov	w1, #0x2                ; =2
100bb4ca8:     	bl	0x102411438 <_MAKE_LIST_EMPTY>
100bb4cac:     	mov	x23, x0
100bb4cb0:     	ldr	x8, [x0, #0x18]
100bb4cb4:     	str	x24, [x8]
100bb4cb8:     	adrp	x8, 0x102616000 <__MergedGlobals.127+0xaa0>
100bb4cbc:     	ldr	x2, [x8, #0x818]
100bb4cc0:     	mov	x0, x20
100bb4cc4:     	mov	x1, x21
100bb4cc8:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
100bb4ccc:     	cbz	x0, 0x100bb4dbc <_impl_backend$services$image_derivative_cache$$$function__1__stamp+0x258>
100bb4cd0:     	ldr	x8, [x23, #0x18]
100bb4cd4:     	str	x0, [x8, #0x8]
100bb4cd8:     	ldr	x8, [x20, #0x38]
100bb4cdc:     	ldr	x9, [x8, #0x8]
100bb4ce0:     	ldp	x20, x9, [x9, #0x28]
100bb4ce4:     	str	x9, [x8, #0x8]
100bb4ce8:     	mov	w8, #-0x1               ; =-1
100bb4cec:     	str	w8, [x20, #0x40]
100bb4cf0:     	ldr	x0, [x20, #0x10]
100bb4cf4:     	cbz	x0, 0x100bb4d18 <_impl_backend$services$image_derivative_cache$$$function__1__stamp+0x1b4>
100bb4cf8:     	str	xzr, [x20, #0x10]
100bb4cfc:     	ldr	x8, [x0]
100bb4d00:     	subs	x8, x8, #0x1
100bb4d04:     	str	x8, [x0]
100bb4d08:     	b.ne	0x100bb4d18 <_impl_backend$services$image_derivative_cache$$$function__1__stamp+0x1b4>
100bb4d0c:     	ldr	x8, [x0, #0x8]
100bb4d10:     	ldr	x8, [x8, #0x30]
100bb4d14:     	blr	x8
100bb4d18:     	ldr	x8, [x20]
100bb4d1c:     	subs	x8, x8, #0x1
100bb4d20:     	str	x8, [x20]
100bb4d24:     	b.eq	0x100bb4fb4 <_impl_backend$services$image_derivative_cache$$$function__1__stamp+0x450>
100bb4d28:     	str	xzr, [x20, #0x88]
100bb4d2c:     	ldr	x8, [x21]
100bb4d30:     	subs	x8, x8, #0x1
100bb4d34:     	str	x8, [x21]
100bb4d38:     	b.ne	0x100bb4f30 <_impl_backend$services$image_derivative_cache$$$function__1__stamp+0x3cc>
100bb4d3c:     	b	0x100bb4fd8 <_impl_backend$services$image_derivative_cache$$$function__1__stamp+0x474>
100bb4d40:     	ldr	q0, [x20, #0x60]
100bb4d44:     	str	q0, [sp, #0x10]
100bb4d48:     	ldr	x24, [x20, #0x70]
100bb4d4c:     	str	xzr, [x20, #0x70]
100bb4d50:     	mov	w1, #0xc                ; =12
100bb4d54:     	stp	xzr, xzr, [x20, #0x60]
100bb4d58:     	cbnz	x24, 0x100bb4d7c <_impl_backend$services$image_derivative_cache$$$function__1__stamp+0x218>
100bb4d5c:     	b	0x100bb4df8 <_impl_backend$services$image_derivative_cache$$$function__1__stamp+0x294>
100bb4d60:     	ldr	q0, [x20, #0x60]
100bb4d64:     	str	q0, [sp, #0x10]
100bb4d68:     	ldr	x24, [x20, #0x70]
100bb4d6c:     	str	xzr, [x20, #0x70]
100bb4d70:     	mov	w1, #0xd                ; =13
100bb4d74:     	stp	xzr, xzr, [x20, #0x60]
100bb4d78:     	cbz	x24, 0x100bb4df8 <_impl_backend$services$image_derivative_cache$$$function__1__stamp+0x294>
100bb4d7c:     	ldr	x8, [x24, #0x18]
100bb4d80:     	cmp	x8, x22
100bb4d84:     	b.eq	0x100bb4db4 <_impl_backend$services$image_derivative_cache$$$function__1__stamp+0x250>
100bb4d88:     	mov	x0, x22
100bb4d8c:     	bl	0x102443930 <_MAKE_TRACEBACK>
100bb4d90:     	mov	x23, x0
100bb4d94:     	str	x24, [x0, #0x10]
100bb4d98:     	ldr	x8, [x24]
100bb4d9c:     	cbnz	x8, 0x100bb4e04 <_impl_backend$services$image_derivative_cache$$$function__1__stamp+0x2a0>
100bb4da0:     	ldr	x8, [x24, #0x8]
100bb4da4:     	ldr	x8, [x8, #0x30]
100bb4da8:     	mov	x0, x24
100bb4dac:     	blr	x8
100bb4db0:     	b	0x100bb4e04 <_impl_backend$services$image_derivative_cache$$$function__1__stamp+0x2a0>
100bb4db4:     	mov	x23, x24
100bb4db8:     	b	0x100bb4e04 <_impl_backend$services$image_derivative_cache$$$function__1__stamp+0x2a0>
100bb4dbc:     	ldr	q0, [x20, #0x60]
100bb4dc0:     	str	q0, [sp, #0x10]
100bb4dc4:     	ldr	x24, [x20, #0x70]
100bb4dc8:     	stp	xzr, xzr, [x20, #0x68]
100bb4dcc:     	str	xzr, [x20, #0x60]
100bb4dd0:     	ldr	x8, [x23]
100bb4dd4:     	subs	x8, x8, #0x1
100bb4dd8:     	str	x8, [x23]
100bb4ddc:     	b.ne	0x100bb4df0 <_impl_backend$services$image_derivative_cache$$$function__1__stamp+0x28c>
100bb4de0:     	ldr	x8, [x23, #0x8]
100bb4de4:     	ldr	x8, [x8, #0x30]
100bb4de8:     	mov	x0, x23
100bb4dec:     	blr	x8
100bb4df0:     	mov	w1, #0xd                ; =13
100bb4df4:     	cbnz	x24, 0x100bb4d7c <_impl_backend$services$image_derivative_cache$$$function__1__stamp+0x218>
100bb4df8:     	mov	x0, x22
100bb4dfc:     	bl	0x102443930 <_MAKE_TRACEBACK>
100bb4e00:     	mov	x23, x0
100bb4e04:     	stp	x19, x21, [sp]
100bb4e08:     	adrp	x1, 0x102599000 <dyld_stub_binder+0x102599000>
100bb4e0c:     	add	x1, x1, #0x9e6
100bb4e10:     	mov	x0, x22
100bb4e14:     	bl	0x102408294 <_Nuitka_Frame_AttachLocals>
100bb4e18:     	ldr	x0, [x25, #0x7d0]
100bb4e1c:     	cmp	x22, x0
100bb4e20:     	b.ne	0x100bb4e44 <_impl_backend$services$image_derivative_cache$$$function__1__stamp+0x2e0>
100bb4e24:     	ldr	x8, [x0]
100bb4e28:     	subs	x8, x8, #0x1
100bb4e2c:     	str	x8, [x0]
100bb4e30:     	b.ne	0x100bb4e40 <_impl_backend$services$image_derivative_cache$$$function__1__stamp+0x2dc>
100bb4e34:     	ldr	x8, [x0, #0x8]
100bb4e38:     	ldr	x8, [x8, #0x30]
100bb4e3c:     	blr	x8
100bb4e40:     	str	xzr, [x25, #0x7d0]
100bb4e44:     	ldr	x8, [x20, #0x38]
100bb4e48:     	ldr	x9, [x8, #0x8]
100bb4e4c:     	ldp	x22, x9, [x9, #0x28]
100bb4e50:     	str	x9, [x8, #0x8]
100bb4e54:     	mov	w8, #-0x1               ; =-1
100bb4e58:     	str	w8, [x22, #0x40]
100bb4e5c:     	ldr	x0, [x22, #0x10]
100bb4e60:     	cbz	x0, 0x100bb4e78 <_impl_backend$services$image_derivative_cache$$$function__1__stamp+0x314>
100bb4e64:     	str	xzr, [x22, #0x10]
100bb4e68:     	ldr	x8, [x0]
100bb4e6c:     	subs	x8, x8, #0x1
100bb4e70:     	str	x8, [x0]
100bb4e74:     	b.eq	0x100bb4f70 <_impl_backend$services$image_derivative_cache$$$function__1__stamp+0x40c>
100bb4e78:     	ldr	x8, [x22]
100bb4e7c:     	subs	x8, x8, #0x1
100bb4e80:     	str	x8, [x22]
100bb4e84:     	b.ne	0x100bb4e98 <_impl_backend$services$image_derivative_cache$$$function__1__stamp+0x334>
100bb4e88:     	ldr	x8, [x22, #0x8]
100bb4e8c:     	ldr	x8, [x8, #0x30]
100bb4e90:     	mov	x0, x22
100bb4e94:     	blr	x8
100bb4e98:     	str	xzr, [x22, #0x88]
100bb4e9c:     	cbz	x21, 0x100bb4eb0 <_impl_backend$services$image_derivative_cache$$$function__1__stamp+0x34c>
100bb4ea0:     	ldr	x8, [x21]
100bb4ea4:     	subs	x8, x8, #0x1
100bb4ea8:     	str	x8, [x21]
100bb4eac:     	b.eq	0x100bb4f90 <_impl_backend$services$image_derivative_cache$$$function__1__stamp+0x42c>
100bb4eb0:     	ldr	x8, [x19]
100bb4eb4:     	subs	x8, x8, #0x1
100bb4eb8:     	str	x8, [x19]
100bb4ebc:     	b.ne	0x100bb4ed0 <_impl_backend$services$image_derivative_cache$$$function__1__stamp+0x36c>
100bb4ec0:     	ldr	x8, [x19, #0x8]
100bb4ec4:     	ldr	x8, [x8, #0x30]
100bb4ec8:     	mov	x0, x19
100bb4ecc:     	blr	x8
100bb4ed0:     	ldp	x0, x21, [x20, #0x60]
100bb4ed4:     	ldr	x19, [x20, #0x70]
100bb4ed8:     	ldr	q0, [sp, #0x10]
100bb4edc:     	str	q0, [x20, #0x60]
100bb4ee0:     	str	x23, [x20, #0x70]
100bb4ee4:     	cbz	x0, 0x100bb4f04 <_impl_backend$services$image_derivative_cache$$$function__1__stamp+0x3a0>
100bb4ee8:     	ldr	x8, [x0]
100bb4eec:     	subs	x8, x8, #0x1
100bb4ef0:     	str	x8, [x0]
100bb4ef4:     	b.ne	0x100bb4f04 <_impl_backend$services$image_derivative_cache$$$function__1__stamp+0x3a0>
100bb4ef8:     	ldr	x8, [x0, #0x8]
100bb4efc:     	ldr	x8, [x8, #0x30]
100bb4f00:     	blr	x8
100bb4f04:     	cbz	x21, 0x100bb4f28 <_impl_backend$services$image_derivative_cache$$$function__1__stamp+0x3c4>
100bb4f08:     	ldr	x8, [x21]
100bb4f0c:     	subs	x8, x8, #0x1
100bb4f10:     	str	x8, [x21]
100bb4f14:     	b.ne	0x100bb4f28 <_impl_backend$services$image_derivative_cache$$$function__1__stamp+0x3c4>
100bb4f18:     	ldr	x8, [x21, #0x8]
100bb4f1c:     	ldr	x8, [x8, #0x30]
100bb4f20:     	mov	x0, x21
100bb4f24:     	blr	x8
100bb4f28:     	mov	x23, #0x0               ; =0
100bb4f2c:     	cbz	x19, 0x100bb4f50 <_impl_backend$services$image_derivative_cache$$$function__1__stamp+0x3ec>
100bb4f30:     	ldr	x8, [x19]
100bb4f34:     	subs	x8, x8, #0x1
100bb4f38:     	str	x8, [x19]
100bb4f3c:     	b.ne	0x100bb4f50 <_impl_backend$services$image_derivative_cache$$$function__1__stamp+0x3ec>
100bb4f40:     	ldr	x8, [x19, #0x8]
100bb4f44:     	ldr	x8, [x8, #0x30]
100bb4f48:     	mov	x0, x19
100bb4f4c:     	blr	x8
100bb4f50:     	mov	x0, x23
100bb4f54:     	ldp	x29, x30, [sp, #0x60]
100bb4f58:     	ldp	x20, x19, [sp, #0x50]
100bb4f5c:     	ldp	x22, x21, [sp, #0x40]
100bb4f60:     	ldp	x24, x23, [sp, #0x30]
100bb4f64:     	ldp	x26, x25, [sp, #0x20]
100bb4f68:     	add	sp, sp, #0x70
100bb4f6c:     	ret
100bb4f70:     	ldr	x8, [x0, #0x8]
100bb4f74:     	ldr	x8, [x8, #0x30]
100bb4f78:     	blr	x8
100bb4f7c:     	ldr	x8, [x22]
100bb4f80:     	subs	x8, x8, #0x1
100bb4f84:     	str	x8, [x22]
100bb4f88:     	b.ne	0x100bb4e98 <_impl_backend$services$image_derivative_cache$$$function__1__stamp+0x334>
100bb4f8c:     	b	0x100bb4e88 <_impl_backend$services$image_derivative_cache$$$function__1__stamp+0x324>
100bb4f90:     	ldr	x8, [x21, #0x8]
100bb4f94:     	ldr	x8, [x8, #0x30]
100bb4f98:     	mov	x0, x21
100bb4f9c:     	blr	x8
100bb4fa0:     	ldr	x8, [x19]
100bb4fa4:     	subs	x8, x8, #0x1
100bb4fa8:     	str	x8, [x19]
100bb4fac:     	b.ne	0x100bb4ed0 <_impl_backend$services$image_derivative_cache$$$function__1__stamp+0x36c>
100bb4fb0:     	b	0x100bb4ec0 <_impl_backend$services$image_derivative_cache$$$function__1__stamp+0x35c>
100bb4fb4:     	ldr	x8, [x20, #0x8]
100bb4fb8:     	ldr	x8, [x8, #0x30]
100bb4fbc:     	mov	x0, x20
100bb4fc0:     	blr	x8
100bb4fc4:     	str	xzr, [x20, #0x88]
100bb4fc8:     	ldr	x8, [x21]
100bb4fcc:     	subs	x8, x8, #0x1
100bb4fd0:     	str	x8, [x21]
100bb4fd4:     	b.ne	0x100bb4f30 <_impl_backend$services$image_derivative_cache$$$function__1__stamp+0x3cc>
100bb4fd8:     	ldr	x8, [x21, #0x8]
100bb4fdc:     	ldr	x8, [x8, #0x30]
100bb4fe0:     	mov	x0, x21
100bb4fe4:     	blr	x8
100bb4fe8:     	b	0x100bb4f30 <_impl_backend$services$image_derivative_cache$$$function__1__stamp+0x3cc>

0000000100bb4fec <_impl_backend$services$image_derivative_cache$$$function__2_collect_cached_derivatives>:
100bb4fec:     	stp	x28, x27, [sp, #-0x60]!
100bb4ff0:     	stp	x26, x25, [sp, #0x10]
100bb4ff4:     	stp	x24, x23, [sp, #0x20]
100bb4ff8:     	stp	x22, x21, [sp, #0x30]
100bb4ffc:     	stp	x20, x19, [sp, #0x40]
100bb5000:     	stp	x29, x30, [sp, #0x50]
100bb5004:     	add	x29, sp, #0x50
100bb5008:     	sub	sp, sp, #0x320
100bb500c:     	mov	x24, x0
100bb5010:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100bb5014:     	ldr	x8, [x8, #0x10]
100bb5018:     	ldr	x8, [x8]
100bb501c:     	stur	x8, [x29, #-0x60]
100bb5020:     	ldp	x22, x27, [x2]
100bb5024:     	ldp	x26, x23, [x2, #0x10]
100bb5028:     	ldr	x8, [x2, #0x20]
100bb502c:     	str	x8, [sp, #0xd8]
100bb5030:     	str	xzr, [sp, #0x258]
100bb5034:     	str	xzr, [sp, #0x250]
100bb5038:     	str	xzr, [sp, #0x260]
100bb503c:     	adrp	x8, 0x102616000 <__MergedGlobals.127+0xaa0>
100bb5040:     	ldr	x25, [x8, #0x7d8]
100bb5044:     	cbz	x25, 0x100bb5084 <_impl_backend$services$image_derivative_cache$$$function__2_collect_cached_derivatives+0x98>
100bb5048:     	ldr	x8, [x25]
100bb504c:     	cmp	x8, #0x2
100bb5050:     	b.lt	0x100bb5060 <_impl_backend$services$image_derivative_cache$$$function__2_collect_cached_derivatives+0x74>
100bb5054:     	sub	x8, x8, #0x1
100bb5058:     	str	x8, [x25]
100bb505c:     	b	0x100bb5084 <_impl_backend$services$image_derivative_cache$$$function__2_collect_cached_derivatives+0x98>
100bb5060:     	ldr	x9, [x25, #0x10]
100bb5064:     	cbz	x9, 0x100bb50ac <_impl_backend$services$image_derivative_cache$$$function__2_collect_cached_derivatives+0xc0>
100bb5068:     	subs	x8, x8, #0x1
100bb506c:     	str	x8, [x25]
100bb5070:     	b.ne	0x100bb5084 <_impl_backend$services$image_derivative_cache$$$function__2_collect_cached_derivatives+0x98>
100bb5074:     	ldr	x8, [x25, #0x8]
100bb5078:     	ldr	x8, [x8, #0x30]
100bb507c:     	mov	x0, x25
100bb5080:     	blr	x8
100bb5084:     	adrp	x20, 0x102616000 <__MergedGlobals.127+0xaa0>
100bb5088:     	add	x20, x20, #0x7c0
100bb508c:     	ldr	x1, [x20]
100bb5090:     	adrp	x8, 0x1025d1000 <_global_constants+0x88>
100bb5094:     	ldr	x2, [x8, #0xc90]
100bb5098:     	mov	x0, x24
100bb509c:     	mov	w3, #0x70               ; =112
100bb50a0:     	bl	0x102407d40 <_MAKE_FUNCTION_FRAME>
100bb50a4:     	mov	x25, x0
100bb50a8:     	str	x0, [x20, #0x18]
100bb50ac:     	ldr	x9, [x24, #0x38]
100bb50b0:     	add	x10, x25, #0x58
100bb50b4:     	ldr	x8, [x9, #0x8]
100bb50b8:     	str	x8, [x25, #0x88]
100bb50bc:     	str	x10, [x9, #0x8]
100bb50c0:     	cbz	x8, 0x100bb510c <_impl_backend$services$image_derivative_cache$$$function__2_collect_cached_derivatives+0x120>
100bb50c4:     	ldrb	w9, [x8, #0x45]
100bb50c8:     	cmp	w9, #0x1
100bb50cc:     	b.eq	0x100bb50ec <_impl_backend$services$image_derivative_cache$$$function__2_collect_cached_derivatives+0x100>
100bb50d0:     	ldr	x9, [x8, #0x38]
100bb50d4:     	ldr	x10, [x8, #0x20]
100bb50d8:     	ldrsw	x11, [x10, #0xa8]
100bb50dc:     	add	x10, x10, x11, lsl #1
100bb50e0:     	add	x10, x10, #0xb8
100bb50e4:     	cmp	x9, x10
100bb50e8:     	b.lo	0x100bb510c <_impl_backend$services$image_derivative_cache$$$function__2_collect_cached_derivatives+0x120>
100bb50ec:     	ldr	x9, [x25, #0x80]
100bb50f0:     	cbz	x9, 0x100bb510c <_impl_backend$services$image_derivative_cache$$$function__2_collect_cached_derivatives+0x120>
100bb50f4:     	ldr	x8, [x8, #0x28]
100bb50f8:     	str	x8, [x9, #0x10]
100bb50fc:     	cbz	x8, 0x100bb510c <_impl_backend$services$image_derivative_cache$$$function__2_collect_cached_derivatives+0x120>
100bb5100:     	ldr	x9, [x8]
100bb5104:     	add	x9, x9, #0x1
100bb5108:     	str	x9, [x8]
100bb510c:     	str	wzr, [x25, #0x40]
100bb5110:     	ldr	x8, [x25]
100bb5114:     	add	x8, x8, #0x1
100bb5118:     	str	x8, [x25]
100bb511c:     	adrp	x8, 0x1025d1000 <_global_constants+0x88>
100bb5120:     	ldr	x0, [x8, #0xc98]
100bb5124:     	ldr	x20, [x0, #0x20]
100bb5128:     	ldrb	w8, [x20, #0xa]
100bb512c:     	stp	x24, x22, [sp, #0xe0]
100bb5130:     	str	x23, [sp, #0xb0]
100bb5134:     	stp	x27, x26, [sp, #0xc8]
100bb5138:     	cbz	w8, 0x100bb5ff4 <_impl_backend$services$image_derivative_cache$$$function__2_collect_cached_derivatives+0x1008>
100bb513c:     	ldr	w8, [x20, #0xc]
100bb5140:     	cbz	w8, 0x100bb5164 <_impl_backend$services$image_derivative_cache$$$function__2_collect_cached_derivatives+0x178>
100bb5144:     	adrp	x9, 0x1025c9000 <__MergedGlobals+0x9c>
100bb5148:     	ldr	w10, [x9, #0xdcc]
100bb514c:     	cmp	w8, w10
100bb5150:     	b.ne	0x100bb5188 <_impl_backend$services$image_derivative_cache$$$function__2_collect_cached_derivatives+0x19c>
100bb5154:     	adrp	x8, 0x102616000 <__MergedGlobals.127+0xaa0>
100bb5158:     	ldr	x0, [x8, #0x7e0]
100bb515c:     	tbz	x0, #0x3f, 0x100bb51ac <_impl_backend$services$image_derivative_cache$$$function__2_collect_cached_derivatives+0x1c0>
100bb5160:     	b	0x100bb603c <_impl_backend$services$image_derivative_cache$$$function__2_collect_cached_derivatives+0x1050>
100bb5164:     	adrp	x9, 0x1025c9000 <__MergedGlobals+0x9c>
100bb5168:     	ldr	w8, [x9, #0xdc8]
100bb516c:     	add	w10, w8, #0x1
100bb5170:     	str	w10, [x9, #0xdc8]
100bb5174:     	str	w8, [x20, #0xc]
100bb5178:     	adrp	x9, 0x1025c9000 <__MergedGlobals+0x9c>
100bb517c:     	ldr	w10, [x9, #0xdcc]
100bb5180:     	cmp	w8, w10
100bb5184:     	b.eq	0x100bb5154 <_impl_backend$services$image_derivative_cache$$$function__2_collect_cached_derivatives+0x168>
100bb5188:     	str	w8, [x9, #0xdcc]
100bb518c:     	adrp	x21, 0x102616000 <__MergedGlobals.127+0xaa0>
100bb5190:     	add	x21, x21, #0x7e0
100bb5194:     	ldr	x1, [x21, #0x40]
100bb5198:     	ldr	x2, [x1, #0x18]
100bb519c:     	mov	x0, x20
100bb51a0:     	bl	0x10240ecb4 <_Nuitka_Py_unicodekeys_lookup_unicode>
100bb51a4:     	str	x0, [x21]
100bb51a8:     	tbnz	x0, #0x3f, 0x100bb603c <_impl_backend$services$image_derivative_cache$$$function__2_collect_cached_derivatives+0x1050>
100bb51ac:     	ldrb	w8, [x20, #0x9]
100bb51b0:     	mov	w9, #0x1                ; =1
100bb51b4:     	lsl	x8, x9, x8
100bb51b8:     	add	x8, x20, x8
100bb51bc:     	add	x21, x8, #0x20
100bb51c0:     	add	x8, x21, x0, lsl #4
100bb51c4:     	ldr	x1, [x8, #0x8]
100bb51c8:     	cbz	x1, 0x100bb6008 <_impl_backend$services$image_derivative_cache$$$function__2_collect_cached_derivatives+0x101c>
100bb51cc:     	adrp	x8, 0x102616000 <__MergedGlobals.127+0xaa0>
100bb51d0:     	ldr	x2, [x8, #0x828]
100bb51d4:     	mov	x0, x24
100bb51d8:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
100bb51dc:     	mov	x20, x0
100bb51e0:     	cbz	x0, 0x100bb5228 <_impl_backend$services$image_derivative_cache$$$function__2_collect_cached_derivatives+0x23c>
100bb51e4:     	mov	x0, x24
100bb51e8:     	mov	x1, x22
100bb51ec:     	bl	0x10256cb54 <_OS_PATH_ABSPATH>
100bb51f0:     	cbz	x0, 0x100bb5304 <_impl_backend$services$image_derivative_cache$$$function__2_collect_cached_derivatives+0x318>
100bb51f4:     	mov	x22, x0
100bb51f8:     	adrp	x8, 0x102616000 <__MergedGlobals.127+0xaa0>
100bb51fc:     	ldr	x2, [x8, #0x830]
100bb5200:     	mov	x0, x24
100bb5204:     	mov	x1, x22
100bb5208:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
100bb520c:     	mov	x21, x0
100bb5210:     	ldr	x8, [x22]
100bb5214:     	subs	x8, x8, #0x1
100bb5218:     	str	x8, [x22]
100bb521c:     	b.eq	0x100bb5264 <_impl_backend$services$image_derivative_cache$$$function__2_collect_cached_derivatives+0x278>
100bb5220:     	cbnz	x21, 0x100bb5278 <_impl_backend$services$image_derivative_cache$$$function__2_collect_cached_derivatives+0x28c>
100bb5224:     	b	0x100bb5304 <_impl_backend$services$image_derivative_cache$$$function__2_collect_cached_derivatives+0x318>
100bb5228:     	mov	x9, #0x0                ; =0
100bb522c:     	mov	x26, #0x0               ; =0
100bb5230:     	mov	x27, #0x0               ; =0
100bb5234:     	mov	x13, #0x0               ; =0
100bb5238:     	mov	x11, #0x0               ; =0
100bb523c:     	mov	x12, #0x0               ; =0
100bb5240:     	mov	x22, #0x0               ; =0
100bb5244:     	mov	x10, #0x0               ; =0
100bb5248:     	ldr	q0, [x24, #0x60]
100bb524c:     	str	q0, [sp, #0x250]
100bb5250:     	ldr	x8, [x24, #0x70]
100bb5254:     	str	x8, [sp, #0x260]
100bb5258:     	stp	xzr, xzr, [x24, #0x68]
100bb525c:     	str	xzr, [x24, #0x60]
100bb5260:     	b	0x100bb5360 <_impl_backend$services$image_derivative_cache$$$function__2_collect_cached_derivatives+0x374>
100bb5264:     	ldr	x8, [x22, #0x8]
100bb5268:     	ldr	x8, [x8, #0x30]
100bb526c:     	mov	x0, x22
100bb5270:     	blr	x8
100bb5274:     	cbz	x21, 0x100bb5304 <_impl_backend$services$image_derivative_cache$$$function__2_collect_cached_derivatives+0x318>
100bb5278:     	mov	w8, #0x11               ; =17
100bb527c:     	str	w8, [x25, #0x28]
100bb5280:     	adrp	x8, 0x102616000 <__MergedGlobals.127+0xaa0>
100bb5284:     	ldr	x2, [x8, #0x838]
100bb5288:     	mov	x0, x24
100bb528c:     	mov	x1, x21
100bb5290:     	bl	0x10257083c <_CALL_FUNCTION_WITH_POS_ARGS1>
100bb5294:     	mov	x22, x0
100bb5298:     	ldr	x8, [x21]
100bb529c:     	subs	x8, x8, #0x1
100bb52a0:     	str	x8, [x21]
100bb52a4:     	b.eq	0x100bb52f0 <_impl_backend$services$image_derivative_cache$$$function__2_collect_cached_derivatives+0x304>
100bb52a8:     	cbz	x22, 0x100bb5304 <_impl_backend$services$image_derivative_cache$$$function__2_collect_cached_derivatives+0x318>
100bb52ac:     	mov	w8, #0x11               ; =17
100bb52b0:     	str	w8, [x25, #0x28]
100bb52b4:     	mov	x0, x24
100bb52b8:     	mov	x1, x20
100bb52bc:     	mov	x2, x22
100bb52c0:     	bl	0x10256a528 <_CALL_FUNCTION_WITH_SINGLE_ARG>
100bb52c4:     	mov	x21, x0
100bb52c8:     	ldr	x8, [x20]
100bb52cc:     	subs	x8, x8, #0x1
100bb52d0:     	str	x8, [x20]
100bb52d4:     	b.eq	0x100bb5878 <_impl_backend$services$image_derivative_cache$$$function__2_collect_cached_derivatives+0x88c>
100bb52d8:     	ldr	x8, [x22]
100bb52dc:     	subs	x8, x8, #0x1
100bb52e0:     	str	x8, [x22]
100bb52e4:     	b.eq	0x100bb5898 <_impl_backend$services$image_derivative_cache$$$function__2_collect_cached_derivatives+0x8ac>
100bb52e8:     	cbnz	x21, 0x100bb58ac <_impl_backend$services$image_derivative_cache$$$function__2_collect_cached_derivatives+0x8c0>
100bb52ec:     	b	0x100bb5dc0 <_impl_backend$services$image_derivative_cache$$$function__2_collect_cached_derivatives+0xdd4>
100bb52f0:     	ldr	x8, [x21, #0x8]
100bb52f4:     	ldr	x8, [x8, #0x30]
100bb52f8:     	mov	x0, x21
100bb52fc:     	blr	x8
100bb5300:     	cbnz	x22, 0x100bb52ac <_impl_backend$services$image_derivative_cache$$$function__2_collect_cached_derivatives+0x2c0>
100bb5304:     	ldr	q0, [x24, #0x60]
100bb5308:     	str	q0, [sp, #0x250]
100bb530c:     	ldr	x8, [x24, #0x70]
100bb5310:     	str	x8, [sp, #0x260]
100bb5314:     	stp	xzr, xzr, [x24, #0x68]
100bb5318:     	str	xzr, [x24, #0x60]
100bb531c:     	ldr	x8, [x20]
100bb5320:     	subs	x8, x8, #0x1
100bb5324:     	str	x8, [x20]
100bb5328:     	b.ne	0x100bb533c <_impl_backend$services$image_derivative_cache$$$function__2_collect_cached_derivatives+0x350>
100bb532c:     	ldr	x8, [x20, #0x8]
100bb5330:     	ldr	x8, [x8, #0x30]
100bb5334:     	mov	x0, x20
100bb5338:     	blr	x8
100bb533c:     	mov	x9, #0x0                ; =0
100bb5340:     	mov	x26, #0x0               ; =0
100bb5344:     	mov	x27, #0x0               ; =0
100bb5348:     	mov	x13, #0x0               ; =0
100bb534c:     	mov	x11, #0x0               ; =0
100bb5350:     	mov	x20, #0x0               ; =0
100bb5354:     	mov	x12, #0x0               ; =0
100bb5358:     	mov	x22, #0x0               ; =0
100bb535c:     	mov	x10, #0x0               ; =0
100bb5360:     	mov	w1, #0x11               ; =17
100bb5364:     	ldr	x21, [sp, #0x260]
100bb5368:     	stp	x26, x13, [sp, #0xb8]
100bb536c:     	cbz	x21, 0x100bb53c0 <_impl_backend$services$image_derivative_cache$$$function__2_collect_cached_derivatives+0x3d4>
100bb5370:     	ldr	x8, [x21, #0x18]
100bb5374:     	cmp	x8, x25
100bb5378:     	b.eq	0x100bb5440 <_impl_backend$services$image_derivative_cache$$$function__2_collect_cached_derivatives+0x454>
100bb537c:     	mov	x24, x27
100bb5380:     	mov	x26, x12
100bb5384:     	mov	x27, x11
100bb5388:     	mov	x23, x20
100bb538c:     	mov	x19, x22
100bb5390:     	mov	x22, x10
100bb5394:     	mov	x20, x9
100bb5398:     	mov	x28, x25
100bb539c:     	mov	x0, x25
100bb53a0:     	bl	0x102443930 <_MAKE_TRACEBACK>
100bb53a4:     	str	x21, [x0, #0x10]
100bb53a8:     	ldr	x8, [x21]
100bb53ac:     	add	x8, x8, #0x1
100bb53b0:     	str	x8, [x21]
100bb53b4:     	ldr	x8, [sp, #0x260]
100bb53b8:     	cbnz	x8, 0x100bb53f0 <_impl_backend$services$image_derivative_cache$$$function__2_collect_cached_derivatives+0x404>
100bb53bc:     	b	0x100bb5418 <_impl_backend$services$image_derivative_cache$$$function__2_collect_cached_derivatives+0x42c>
100bb53c0:     	mov	x24, x27
100bb53c4:     	mov	x26, x12
100bb53c8:     	mov	x27, x11
100bb53cc:     	mov	x23, x20
100bb53d0:     	mov	x19, x22
100bb53d4:     	mov	x22, x10
100bb53d8:     	mov	x20, x9
100bb53dc:     	mov	x28, x25
100bb53e0:     	mov	x0, x25
100bb53e4:     	bl	0x102443930 <_MAKE_TRACEBACK>
100bb53e8:     	ldr	x8, [sp, #0x260]
100bb53ec:     	cbz	x8, 0x100bb5418 <_impl_backend$services$image_derivative_cache$$$function__2_collect_cached_derivatives+0x42c>
100bb53f0:     	ldr	x9, [x8]
100bb53f4:     	subs	x9, x9, #0x1
100bb53f8:     	str	x9, [x8]
100bb53fc:     	b.ne	0x100bb5418 <_impl_backend$services$image_derivative_cache$$$function__2_collect_cached_derivatives+0x42c>
100bb5400:     	ldr	x9, [x8, #0x8]
100bb5404:     	ldr	x9, [x9, #0x30]
100bb5408:     	mov	x21, x0
100bb540c:     	mov	x0, x8
100bb5410:     	blr	x9
100bb5414:     	mov	x0, x21
100bb5418:     	str	x0, [sp, #0x260]
100bb541c:     	mov	x9, x20
100bb5420:     	mov	x10, x22
100bb5424:     	mov	x22, x19
100bb5428:     	mov	x20, x23
100bb542c:     	mov	x11, x27
100bb5430:     	mov	x12, x26
100bb5434:     	mov	x27, x24
100bb5438:     	mov	x25, x28
100bb543c:     	ldp	x26, x13, [sp, #0xb8]
100bb5440:     	stp	x27, x26, [sp, #0x60]
100bb5444:     	mov	x24, x27
100bb5448:     	stp	x11, x13, [sp, #0x50]
100bb544c:     	mov	x27, x11
100bb5450:     	mov	x19, x20
100bb5454:     	stp	x12, x20, [sp, #0x40]
100bb5458:     	mov	x26, x12
100bb545c:     	mov	x23, x22
100bb5460:     	stp	x10, x22, [sp, #0x30]
100bb5464:     	mov	x22, x10
100bb5468:     	mov	x20, x9
100bb546c:     	ldr	x8, [sp, #0xd8]
100bb5470:     	stp	x8, x9, [sp, #0x20]
100bb5474:     	ldr	x28, [sp, #0xb0]
100bb5478:     	ldp	x8, x9, [sp, #0xc8]
100bb547c:     	stp	x9, x28, [sp, #0x10]
100bb5480:     	adrp	x1, 0x102599000 <dyld_stub_binder+0x102599000>
100bb5484:     	add	x1, x1, #0xdba
100bb5488:     	str	x8, [sp, #0x8]
100bb548c:     	ldr	x8, [sp, #0xe8]
100bb5490:     	str	x8, [sp]
100bb5494:     	mov	x0, x25
100bb5498:     	bl	0x102408294 <_Nuitka_Frame_AttachLocals>
100bb549c:     	adrp	x21, 0x102616000 <__MergedGlobals.127+0xaa0>
100bb54a0:     	ldr	x0, [x21, #0x7d8]
100bb54a4:     	cmp	x25, x0
100bb54a8:     	b.ne	0x100bb54cc <_impl_backend$services$image_derivative_cache$$$function__2_collect_cached_derivatives+0x4e0>
100bb54ac:     	ldr	x8, [x0]
100bb54b0:     	subs	x8, x8, #0x1
100bb54b4:     	str	x8, [x0]
100bb54b8:     	b.ne	0x100bb54c8 <_impl_backend$services$image_derivative_cache$$$function__2_collect_cached_derivatives+0x4dc>
100bb54bc:     	ldr	x8, [x0, #0x8]
100bb54c0:     	ldr	x8, [x8, #0x30]
100bb54c4:     	blr	x8
100bb54c8:     	str	xzr, [x21, #0x7d8]
100bb54cc:     	ldr	x8, [sp, #0xe0]
100bb54d0:     	ldr	x8, [x8, #0x38]
100bb54d4:     	ldr	x9, [x8, #0x8]
100bb54d8:     	ldp	x21, x9, [x9, #0x28]
100bb54dc:     	str	x9, [x8, #0x8]
100bb54e0:     	mov	w8, #-0x1               ; =-1
100bb54e4:     	str	w8, [x21, #0x40]
100bb54e8:     	ldr	x0, [x21, #0x10]
100bb54ec:     	cbz	x0, 0x100bb5504 <_impl_backend$services$image_derivative_cache$$$function__2_collect_cached_derivatives+0x518>
100bb54f0:     	str	xzr, [x21, #0x10]
100bb54f4:     	ldr	x8, [x0]
100bb54f8:     	subs	x8, x8, #0x1
100bb54fc:     	str	x8, [x0]
100bb5500:     	b.eq	0x100bb5858 <_impl_backend$services$image_derivative_cache$$$function__2_collect_cached_derivatives+0x86c>
100bb5504:     	ldr	x8, [x21]
100bb5508:     	subs	x8, x8, #0x1
100bb550c:     	str	x8, [x21]
100bb5510:     	b.ne	0x100bb5524 <_impl_backend$services$image_derivative_cache$$$function__2_collect_cached_derivatives+0x538>
100bb5514:     	ldr	x8, [x21, #0x8]
100bb5518:     	ldr	x8, [x8, #0x30]
100bb551c:     	mov	x0, x21
100bb5520:     	blr	x8
100bb5524:     	str	xzr, [x21, #0x88]
100bb5528:     	ldr	q0, [sp, #0x250]
100bb552c:     	str	q0, [sp, #0xf0]
100bb5530:     	ldr	x8, [sp, #0x260]
100bb5534:     	str	x8, [sp, #0x100]
100bb5538:     	str	xzr, [sp, #0x258]
100bb553c:     	str	xzr, [sp, #0x250]
100bb5540:     	str	xzr, [sp, #0x260]
100bb5544:     	cbz	x20, 0x100bb5568 <_impl_backend$services$image_derivative_cache$$$function__2_collect_cached_derivatives+0x57c>
100bb5548:     	ldr	x8, [x20]
100bb554c:     	subs	x8, x8, #0x1
100bb5550:     	str	x8, [x20]
100bb5554:     	b.ne	0x100bb5568 <_impl_backend$services$image_derivative_cache$$$function__2_collect_cached_derivatives+0x57c>
100bb5558:     	ldr	x8, [x20, #0x8]
100bb555c:     	ldr	x8, [x8, #0x30]
100bb5560:     	mov	x0, x20
100bb5564:     	blr	x8
100bb5568:     	mov	x20, x19
100bb556c:     	cbz	x22, 0x100bb5590 <_impl_backend$services$image_derivative_cache$$$function__2_collect_cached_derivatives+0x5a4>
100bb5570:     	ldr	x8, [x22]
100bb5574:     	subs	x8, x8, #0x1
100bb5578:     	str	x8, [x22]
100bb557c:     	b.ne	0x100bb5590 <_impl_backend$services$image_derivative_cache$$$function__2_collect_cached_derivatives+0x5a4>
100bb5580:     	ldr	x8, [x22, #0x8]
100bb5584:     	ldr	x8, [x8, #0x30]
100bb5588:     	mov	x0, x22
100bb558c:     	blr	x8
100bb5590:     	ldr	x19, [sp, #0xd8]
100bb5594:     	cbz	x23, 0x100bb55b8 <_impl_backend$services$image_derivative_cache$$$function__2_collect_cached_derivatives+0x5cc>
100bb5598:     	ldr	x8, [x23]
100bb559c:     	subs	x8, x8, #0x1
100bb55a0:     	str	x8, [x23]
100bb55a4:     	b.ne	0x100bb55b8 <_impl_backend$services$image_derivative_cache$$$function__2_collect_cached_derivatives+0x5cc>
100bb55a8:     	ldr	x8, [x23, #0x8]
100bb55ac:     	ldr	x8, [x8, #0x30]
100bb55b0:     	mov	x0, x23
100bb55b4:     	blr	x8
100bb55b8:     	cbz	x26, 0x100bb55dc <_impl_backend$services$image_derivative_cache$$$function__2_collect_cached_derivatives+0x5f0>
100bb55bc:     	ldr	x8, [x26]
100bb55c0:     	subs	x8, x8, #0x1
100bb55c4:     	str	x8, [x26]
100bb55c8:     	b.ne	0x100bb55dc <_impl_backend$services$image_derivative_cache$$$function__2_collect_cached_derivatives+0x5f0>
100bb55cc:     	ldr	x8, [x26, #0x8]
100bb55d0:     	ldr	x8, [x8, #0x30]
100bb55d4:     	mov	x0, x26
100bb55d8:     	blr	x8
100bb55dc:     	mov	x23, x24
100bb55e0:     	ldr	x25, [sp, #0xb8]
100bb55e4:     	cbz	x20, 0x100bb5608 <_impl_backend$services$image_derivative_cache$$$function__2_collect_cached_derivatives+0x61c>
100bb55e8:     	ldr	x8, [x20]
100bb55ec:     	subs	x8, x8, #0x1
100bb55f0:     	str	x8, [x20]
100bb55f4:     	b.ne	0x100bb5608 <_impl_backend$services$image_derivative_cache$$$function__2_collect_cached_derivatives+0x61c>
100bb55f8:     	ldr	x8, [x20, #0x8]
100bb55fc:     	ldr	x8, [x8, #0x30]
100bb5600:     	mov	x0, x20
100bb5604:     	blr	x8
100bb5608:     	ldp	x24, x21, [sp, #0xe0]
100bb560c:     	cbz	x27, 0x100bb5630 <_impl_backend$services$image_derivative_cache$$$function__2_collect_cached_derivatives+0x644>
100bb5610:     	ldr	x8, [x27]
100bb5614:     	subs	x8, x8, #0x1
100bb5618:     	str	x8, [x27]
100bb561c:     	b.ne	0x100bb5630 <_impl_backend$services$image_derivative_cache$$$function__2_collect_cached_derivatives+0x644>
100bb5620:     	ldr	x8, [x27, #0x8]
100bb5624:     	ldr	x8, [x8, #0x30]
100bb5628:     	mov	x0, x27
100bb562c:     	blr	x8
100bb5630:     	ldr	x0, [sp, #0xc0]
100bb5634:     	cbz	x0, 0x100bb5654 <_impl_backend$services$image_derivative_cache$$$function__2_collect_cached_derivatives+0x668>
100bb5638:     	ldr	x8, [x0]
100bb563c:     	subs	x8, x8, #0x1
100bb5640:     	str	x8, [x0]
100bb5644:     	b.ne	0x100bb5654 <_impl_backend$services$image_derivative_cache$$$function__2_collect_cached_derivatives+0x668>
100bb5648:     	ldr	x8, [x0, #0x8]
100bb564c:     	ldr	x8, [x8, #0x30]
100bb5650:     	blr	x8
100bb5654:     	cbz	x23, 0x100bb5678 <_impl_backend$services$image_derivative_cache$$$function__2_collect_cached_derivatives+0x68c>
100bb5658:     	ldr	x8, [x23]
100bb565c:     	subs	x8, x8, #0x1
100bb5660:     	str	x8, [x23]
100bb5664:     	b.ne	0x100bb5678 <_impl_backend$services$image_derivative_cache$$$function__2_collect_cached_derivatives+0x68c>
100bb5668:     	ldr	x8, [x23, #0x8]
100bb566c:     	ldr	x8, [x8, #0x30]
100bb5670:     	mov	x0, x23
100bb5674:     	blr	x8
100bb5678:     	ldr	x20, [sp, #0xd0]
100bb567c:     	cbz	x25, 0x100bb56a0 <_impl_backend$services$image_derivative_cache$$$function__2_collect_cached_derivatives+0x6b4>
100bb5680:     	ldr	x8, [x25]
100bb5684:     	subs	x8, x8, #0x1
100bb5688:     	str	x8, [x25]
100bb568c:     	b.ne	0x100bb56a0 <_impl_backend$services$image_derivative_cache$$$function__2_collect_cached_derivatives+0x6b4>
100bb5690:     	ldr	x8, [x25, #0x8]
100bb5694:     	ldr	x8, [x8, #0x30]
100bb5698:     	mov	x0, x25
100bb569c:     	blr	x8
100bb56a0:     	ldr	q0, [sp, #0xf0]
100bb56a4:     	str	q0, [sp, #0x250]
100bb56a8:     	ldr	x8, [sp, #0x100]
100bb56ac:     	str	x8, [sp, #0x260]
100bb56b0:     	ldr	x8, [x21]
100bb56b4:     	subs	x8, x8, #0x1
100bb56b8:     	str	x8, [x21]
100bb56bc:     	b.eq	0x100bb57c4 <_impl_backend$services$image_derivative_cache$$$function__2_collect_cached_derivatives+0x7d8>
100bb56c0:     	ldr	x0, [sp, #0xc8]
100bb56c4:     	ldr	x8, [x0]
100bb56c8:     	subs	x8, x8, #0x1
100bb56cc:     	str	x8, [x0]
100bb56d0:     	b.eq	0x100bb57e8 <_impl_backend$services$image_derivative_cache$$$function__2_collect_cached_derivatives+0x7fc>
100bb56d4:     	ldr	x8, [x20]
100bb56d8:     	subs	x8, x8, #0x1
100bb56dc:     	str	x8, [x20]
100bb56e0:     	b.eq	0x100bb5804 <_impl_backend$services$image_derivative_cache$$$function__2_collect_cached_derivatives+0x818>
100bb56e4:     	ldr	x8, [x28]
100bb56e8:     	subs	x8, x8, #0x1
100bb56ec:     	str	x8, [x28]
100bb56f0:     	b.eq	0x100bb5824 <_impl_backend$services$image_derivative_cache$$$function__2_collect_cached_derivatives+0x838>
100bb56f4:     	ldr	x8, [x19]
100bb56f8:     	subs	x8, x8, #0x1
100bb56fc:     	str	x8, [x19]
100bb5700:     	b.eq	0x100bb5844 <_impl_backend$services$image_derivative_cache$$$function__2_collect_cached_derivatives+0x858>
100bb5704:     	ldr	x8, [sp, #0x260]
100bb5708:     	ldp	x0, x20, [x24, #0x60]
100bb570c:     	ldr	x19, [x24, #0x70]
100bb5710:     	ldr	q0, [sp, #0x250]
100bb5714:     	str	q0, [x24, #0x60]
100bb5718:     	str	x8, [x24, #0x70]
100bb571c:     	cbz	x0, 0x100bb573c <_impl_backend$services$image_derivative_cache$$$function__2_collect_cached_derivatives+0x750>
100bb5720:     	ldr	x8, [x0]
100bb5724:     	subs	x8, x8, #0x1
100bb5728:     	str	x8, [x0]
100bb572c:     	b.ne	0x100bb573c <_impl_backend$services$image_derivative_cache$$$function__2_collect_cached_derivatives+0x750>
100bb5730:     	ldr	x8, [x0, #0x8]
100bb5734:     	ldr	x8, [x8, #0x30]
100bb5738:     	blr	x8
100bb573c:     	cbz	x20, 0x100bb5760 <_impl_backend$services$image_derivative_cache$$$function__2_collect_cached_derivatives+0x774>
100bb5740:     	ldr	x8, [x20]
100bb5744:     	subs	x8, x8, #0x1
100bb5748:     	str	x8, [x20]
100bb574c:     	b.ne	0x100bb5760 <_impl_backend$services$image_derivative_cache$$$function__2_collect_cached_derivatives+0x774>
100bb5750:     	ldr	x8, [x20, #0x8]
100bb5754:     	ldr	x8, [x8, #0x30]
100bb5758:     	mov	x0, x20
100bb575c:     	blr	x8
100bb5760:     	mov	x21, #0x0               ; =0
100bb5764:     	cbz	x19, 0x100bb5788 <_impl_backend$services$image_derivative_cache$$$function__2_collect_cached_derivatives+0x79c>
100bb5768:     	ldr	x8, [x19]
100bb576c:     	subs	x8, x8, #0x1
100bb5770:     	str	x8, [x19]
100bb5774:     	b.ne	0x100bb5788 <_impl_backend$services$image_derivative_cache$$$function__2_collect_cached_derivatives+0x79c>
100bb5778:     	ldr	x8, [x19, #0x8]
100bb577c:     	ldr	x8, [x8, #0x30]
100bb5780:     	mov	x0, x19
100bb5784:     	blr	x8
100bb5788:     	ldur	x8, [x29, #-0x60]
100bb578c:     	adrp	x9, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100bb5790:     	ldr	x9, [x9, #0x10]
100bb5794:     	ldr	x9, [x9]
100bb5798:     	cmp	x9, x8
100bb579c:     	b.ne	0x100bb6fb8 <_impl_backend$services$image_derivative_cache$$$function__2_collect_cached_derivatives+0x1fcc>
100bb57a0:     	mov	x0, x21
100bb57a4:     	add	sp, sp, #0x320
100bb57a8:     	ldp	x29, x30, [sp, #0x50]
100bb57ac:     	ldp	x20, x19, [sp, #0x40]
100bb57b0:     	ldp	x22, x21, [sp, #0x30]
100bb57b4:     	ldp	x24, x23, [sp, #0x20]
100bb57b8:     	ldp	x26, x25, [sp, #0x10]
100bb57bc:     	ldp	x28, x27, [sp], #0x60
100bb57c0:     	ret
100bb57c4:     	ldr	x8, [x21, #0x8]
100bb57c8:     	ldr	x8, [x8, #0x30]
100bb57cc:     	mov	x0, x21
100bb57d0:     	blr	x8
100bb57d4:     	ldr	x0, [sp, #0xc8]
100bb57d8:     	ldr	x8, [x0]
100bb57dc:     	subs	x8, x8, #0x1
100bb57e0:     	str	x8, [x0]
100bb57e4:     	b.ne	0x100bb56d4 <_impl_backend$services$image_derivative_cache$$$function__2_collect_cached_derivatives+0x6e8>
100bb57e8:     	ldr	x8, [x0, #0x8]
100bb57ec:     	ldr	x8, [x8, #0x30]
100bb57f0:     	blr	x8
100bb57f4:     	ldr	x8, [x20]
100bb57f8:     	subs	x8, x8, #0x1
100bb57fc:     	str	x8, [x20]
100bb5800:     	b.ne	0x100bb56e4 <_impl_backend$services$image_derivative_cache$$$function__2_collect_cached_derivatives+0x6f8>
100bb5804:     	ldr	x8, [x20, #0x8]
100bb5808:     	ldr	x8, [x8, #0x30]
100bb580c:     	mov	x0, x20
100bb5810:     	blr	x8
100bb5814:     	ldr	x8, [x28]
100bb5818:     	subs	x8, x8, #0x1
100bb581c:     	str	x8, [x28]
100bb5820:     	b.ne	0x100bb56f4 <_impl_backend$services$image_derivative_cache$$$function__2_collect_cached_derivatives+0x708>
100bb5824:     	ldr	x8, [x28, #0x8]
100bb5828:     	ldr	x8, [x8, #0x30]
100bb582c:     	mov	x0, x28
100bb5830:     	blr	x8
100bb5834:     	ldr	x8, [x19]
100bb5838:     	subs	x8, x8, #0x1
100bb583c:     	str	x8, [x19]
100bb5840:     	b.ne	0x100bb5704 <_impl_backend$services$image_derivative_cache$$$function__2_collect_cached_derivatives+0x718>
100bb5844:     	ldr	x8, [x19, #0x8]
100bb5848:     	ldr	x8, [x8, #0x30]
100bb584c:     	mov	x0, x19
100bb5850:     	blr	x8
100bb5854:     	b	0x100bb5704 <_impl_backend$services$image_derivative_cache$$$function__2_collect_cached_derivatives+0x718>
100bb5858:     	ldr	x8, [x0, #0x8]
100bb585c:     	ldr	x8, [x8, #0x30]
100bb5860:     	blr	x8
100bb5864:     	ldr	x8, [x21]
100bb5868:     	subs	x8, x8, #0x1
100bb586c:     	str	x8, [x21]
100bb5870:     	b.ne	0x100bb5524 <_impl_backend$services$image_derivative_cache$$$function__2_collect_cached_derivatives+0x538>
100bb5874:     	b	0x100bb5514 <_impl_backend$services$image_derivative_cache$$$function__2_collect_cached_derivatives+0x528>
100bb5878:     	ldr	x8, [x20, #0x8]
100bb587c:     	ldr	x8, [x8, #0x30]
100bb5880:     	mov	x0, x20
100bb5884:     	blr	x8
100bb5888:     	ldr	x8, [x22]
100bb588c:     	subs	x8, x8, #0x1
100bb5890:     	str	x8, [x22]
100bb5894:     	b.ne	0x100bb52e8 <_impl_backend$services$image_derivative_cache$$$function__2_collect_cached_derivatives+0x2fc>
100bb5898:     	ldr	x8, [x22, #0x8]
100bb589c:     	ldr	x8, [x8, #0x30]
100bb58a0:     	mov	x0, x22
100bb58a4:     	blr	x8
100bb58a8:     	cbz	x21, 0x100bb5dc0 <_impl_backend$services$image_derivative_cache$$$function__2_collect_cached_derivatives+0xdd4>
100bb58ac:     	mov	w8, #0x11               ; =17
100bb58b0:     	str	w8, [x25, #0x28]
100bb58b4:     	adrp	x8, 0x102616000 <__MergedGlobals.127+0xaa0>
100bb58b8:     	ldr	x2, [x8, #0x840]
100bb58bc:     	mov	x0, x24
100bb58c0:     	mov	x1, x21
100bb58c4:     	bl	0x1025753f4 <_CALL_METHOD_NO_ARGS>
100bb58c8:     	ldr	x8, [x21]
100bb58cc:     	subs	x8, x8, #0x1
100bb58d0:     	str	x8, [x21]
100bb58d4:     	str	x0, [sp, #0xb8]
100bb58d8:     	b.ne	0x100bb58f0 <_impl_backend$services$image_derivative_cache$$$function__2_collect_cached_derivatives+0x904>
100bb58dc:     	ldr	x8, [x21, #0x8]
100bb58e0:     	ldr	x8, [x8, #0x30]
100bb58e4:     	mov	x0, x21
100bb58e8:     	blr	x8
100bb58ec:     	ldr	x0, [sp, #0xb8]
100bb58f0:     	cbz	x0, 0x100bb5dc0 <_impl_backend$services$image_derivative_cache$$$function__2_collect_cached_derivatives+0xdd4>
100bb58f4:     	bl	0x102411294 <_IMPORT_HARD_POSIXPATH>
100bb58f8:     	mov	x1, x0
100bb58fc:     	adrp	x8, 0x102616000 <__MergedGlobals.127+0xaa0>
100bb5900:     	ldr	x2, [x8, #0x848]
100bb5904:     	mov	x0, x24
100bb5908:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
100bb590c:     	mov	x20, x0
100bb5910:     	cbz	x0, 0x100bb5ddc <_impl_backend$services$image_derivative_cache$$$function__2_collect_cached_derivatives+0xdf0>
100bb5914:     	adrp	x8, 0x102616000 <__MergedGlobals.127+0xaa0>
100bb5918:     	add	x8, x8, #0x850
100bb591c:     	ldp	x22, x1, [x8]
100bb5920:     	ldr	x0, [sp, #0xb8]
100bb5924:     	bl	0x1024236d0 <_BINARY_OPERATION_ADD_OBJECT_OBJECT_UNICODE>
100bb5928:     	cbz	x0, 0x100bb5df0 <_impl_backend$services$image_derivative_cache$$$function__2_collect_cached_derivatives+0xe04>
100bb592c:     	mov	x21, x0
100bb5930:     	mov	w8, #0x12               ; =18
100bb5934:     	str	w8, [x25, #0x28]
100bb5938:     	stp	x27, x22, [x29, #-0x80]
100bb593c:     	stur	x0, [x29, #-0x70]
100bb5940:     	sub	x2, x29, #0x80
100bb5944:     	mov	x0, x24
100bb5948:     	mov	x1, x20
100bb594c:     	bl	0x10256b2c0 <_CALL_FUNCTION_WITH_ARGS3>
100bb5950:     	ldr	x8, [x20]
100bb5954:     	subs	x8, x8, #0x1
100bb5958:     	str	x8, [x20]
100bb595c:     	str	x0, [sp, #0xa8]
100bb5960:     	b.eq	0x100bb5eb0 <_impl_backend$services$image_derivative_cache$$$function__2_collect_cached_derivatives+0xec4>
100bb5964:     	ldr	x8, [x21]
100bb5968:     	subs	x8, x8, #0x1
100bb596c:     	str	x8, [x21]
100bb5970:     	b.eq	0x100bb5ed4 <_impl_backend$services$image_derivative_cache$$$function__2_collect_cached_derivatives+0xee8>
100bb5974:     	cbz	x0, 0x100bb5eec <_impl_backend$services$image_derivative_cache$$$function__2_collect_cached_derivatives+0xf00>
100bb5978:     	bl	0x100bb8c74 <_module_var_accessor_backend$services$image_derivative_cache$_LOCKS>
100bb597c:     	cbz	x0, 0x100bb6330 <_impl_backend$services$image_derivative_cache$$$function__2_collect_cached_derivatives+0x1344>
100bb5980:     	mov	x20, x0
100bb5984:     	adrp	x8, 0x102616000 <__MergedGlobals.127+0xaa0>
100bb5988:     	ldr	x2, [x8, #0x868]
100bb598c:     	mov	x0, x24
100bb5990:     	ldr	x1, [sp, #0xb8]
100bb5994:     	bl	0x100bb8d98 <_LOOKUP_SUBSCRIPT>
100bb5998:     	cbz	x0, 0x100bb5e4c <_impl_backend$services$image_derivative_cache$$$function__2_collect_cached_derivatives+0xe60>
100bb599c:     	mov	x22, x0
100bb59a0:     	adrp	x8, 0x102616000 <__MergedGlobals.127+0xaa0>
100bb59a4:     	ldr	x2, [x8, #0x870]
100bb59a8:     	mov	x0, x24
100bb59ac:     	mov	x1, x22
100bb59b0:     	bl	0x10240d930 <_BUILTIN_INT2>
100bb59b4:     	mov	x21, x0
100bb59b8:     	ldr	x8, [x22]
100bb59bc:     	subs	x8, x8, #0x1
100bb59c0:     	str	x8, [x22]
100bb59c4:     	b.ne	0x100bb59d8 <_impl_backend$services$image_derivative_cache$$$function__2_collect_cached_derivatives+0x9ec>
100bb59c8:     	ldr	x8, [x22, #0x8]
100bb59cc:     	ldr	x8, [x8, #0x30]
100bb59d0:     	mov	x0, x22
100bb59d4:     	blr	x8
100bb59d8:     	cbz	x21, 0x100bb5e4c <_impl_backend$services$image_derivative_cache$$$function__2_collect_cached_derivatives+0xe60>
100bb59dc:     	bl	0x100bb8c74 <_module_var_accessor_backend$services$image_derivative_cache$_LOCKS>
100bb59e0:     	cbz	x0, 0x100bb6e68 <_impl_backend$services$image_derivative_cache$$$function__2_collect_cached_derivatives+0x1e7c>
100bb59e4:     	mov	x1, x0
100bb59e8:     	mov	x0, x24
100bb59ec:     	bl	0x10256fa2c <_BUILTIN_LEN>
100bb59f0:     	cbz	x0, 0x100bb5f30 <_impl_backend$services$image_derivative_cache$$$function__2_collect_cached_derivatives+0xf44>
100bb59f4:     	mov	x23, x0
100bb59f8:     	mov	x0, x21
100bb59fc:     	mov	x1, x23
100bb5a00:     	bl	0x1024258e8 <_BINARY_OPERATION_MOD_OBJECT_LONG_LONG>
100bb5a04:     	mov	x22, x0
100bb5a08:     	ldr	x8, [x21]
100bb5a0c:     	subs	x8, x8, #0x1
100bb5a10:     	str	x8, [x21]
100bb5a14:     	b.eq	0x100bb5f7c <_impl_backend$services$image_derivative_cache$$$function__2_collect_cached_derivatives+0xf90>
100bb5a18:     	ldr	x8, [x23]
100bb5a1c:     	subs	x8, x8, #0x1
100bb5a20:     	str	x8, [x23]
100bb5a24:     	ldr	x9, [sp, #0xb8]
100bb5a28:     	ldr	x10, [sp, #0xa8]
100bb5a2c:     	b.eq	0x100bb5fa4 <_impl_backend$services$image_derivative_cache$$$function__2_collect_cached_derivatives+0xfb8>
100bb5a30:     	cbz	x22, 0x100bb5fc0 <_impl_backend$services$image_derivative_cache$$$function__2_collect_cached_derivatives+0xfd4>
100bb5a34:     	mov	x0, x24
100bb5a38:     	mov	x1, x20
100bb5a3c:     	mov	x2, x22
100bb5a40:     	bl	0x100bb8d98 <_LOOKUP_SUBSCRIPT>
100bb5a44:     	mov	x19, x0
100bb5a48:     	ldr	x8, [x22]
100bb5a4c:     	subs	x8, x8, #0x1
100bb5a50:     	str	x8, [x22]
100bb5a54:     	b.ne	0x100bb5a68 <_impl_backend$services$image_derivative_cache$$$function__2_collect_cached_derivatives+0xa7c>
100bb5a58:     	ldr	x8, [x22, #0x8]
100bb5a5c:     	ldr	x8, [x8, #0x30]
100bb5a60:     	mov	x0, x22
100bb5a64:     	blr	x8
100bb5a68:     	cbz	x19, 0x100bb5e4c <_impl_backend$services$image_derivative_cache$$$function__2_collect_cached_derivatives+0xe60>
100bb5a6c:     	adrp	x26, 0x1025d0000 <_Nuitka_Loader_Type+0x30>
100bb5a70:     	add	x26, x26, #0xf78
100bb5a74:     	ldr	x2, [x26, #0xb0]
100bb5a78:     	mov	x0, x24
100bb5a7c:     	mov	x1, x19
100bb5a80:     	bl	0x102421048 <_LOOKUP_SPECIAL>
100bb5a84:     	mov	x20, x0
100bb5a88:     	ldr	x21, [sp, #0xe8]
100bb5a8c:     	cbz	x0, 0x100bb5fdc <_impl_backend$services$image_derivative_cache$$$function__2_collect_cached_derivatives+0xff0>
100bb5a90:     	mov	w8, #0x13               ; =19
100bb5a94:     	str	w8, [x25, #0x28]
100bb5a98:     	mov	x0, x24
100bb5a9c:     	mov	x1, x20
100bb5aa0:     	bl	0x102569fa0 <_CALL_FUNCTION_NO_ARGS>
100bb5aa4:     	ldr	x8, [x20]
100bb5aa8:     	subs	x8, x8, #0x1
100bb5aac:     	str	x8, [x20]
100bb5ab0:     	str	x0, [sp, #0x90]
100bb5ab4:     	b.ne	0x100bb5acc <_impl_backend$services$image_derivative_cache$$$function__2_collect_cached_derivatives+0xae0>
100bb5ab8:     	ldr	x8, [x20, #0x8]
100bb5abc:     	ldr	x8, [x8, #0x30]
100bb5ac0:     	mov	x0, x20
100bb5ac4:     	blr	x8
100bb5ac8:     	ldr	x0, [sp, #0x90]
100bb5acc:     	cbz	x0, 0x100bb6058 <_impl_backend$services$image_derivative_cache$$$function__2_collect_cached_derivatives+0x106c>
100bb5ad0:     	ldr	x2, [x26, #0xb8]
100bb5ad4:     	mov	x0, x24
100bb5ad8:     	mov	x1, x19
100bb5adc:     	bl	0x102421048 <_LOOKUP_SPECIAL>
100bb5ae0:     	mov	x23, x0
100bb5ae4:     	cbz	x0, 0x100bb6098 <_impl_backend$services$image_derivative_cache$$$function__2_collect_cached_derivatives+0x10ac>
100bb5ae8:     	str	x19, [sp, #0x78]
100bb5aec:     	bl	0x100bb9000 <_module_var_accessor_backend$services$image_derivative_cache$_stamp>
100bb5af0:     	str	x23, [sp, #0x80]
100bb5af4:     	cbz	x0, 0x100bb7710 <_impl_backend$services$image_derivative_cache$$$function__2_collect_cached_derivatives+0x2724>
100bb5af8:     	mov	x1, x0
100bb5afc:     	mov	w8, #0x14               ; =20
100bb5b00:     	str	w8, [x25, #0x28]
100bb5b04:     	mov	x0, x24
100bb5b08:     	mov	x2, x21
100bb5b0c:     	bl	0x10256a528 <_CALL_FUNCTION_WITH_SINGLE_ARG>
100bb5b10:     	mov	x22, x0
100bb5b14:     	cbz	x0, 0x100bb60d0 <_impl_backend$services$image_derivative_cache$$$function__2_collect_cached_derivatives+0x10e4>
100bb5b18:     	adrp	x8, 0x102616000 <__MergedGlobals.127+0xaa0>
100bb5b1c:     	ldr	x4, [x8, #0x880]
100bb5b20:     	str	xzr, [sp]
100bb5b24:     	mov	x0, x24
100bb5b28:     	ldr	x1, [sp, #0xa8]
100bb5b2c:     	mov	x2, #0x0                ; =0
100bb5b30:     	mov	x3, #0x0                ; =0
100bb5b34:     	mov	x5, #0x0                ; =0
100bb5b38:     	mov	x6, #0x0                ; =0
100bb5b3c:     	mov	x7, #0x0                ; =0
100bb5b40:     	bl	0x10240c868 <_BUILTIN_OPEN>
100bb5b44:     	str	x25, [sp, #0x88]
100bb5b48:     	cbz	x0, 0x100bb6104 <_impl_backend$services$image_derivative_cache$$$function__2_collect_cached_derivatives+0x1118>
100bb5b4c:     	mov	x23, x0
100bb5b50:     	ldr	x2, [x26, #0xb0]
100bb5b54:     	mov	x0, x24
100bb5b58:     	mov	x1, x23
100bb5b5c:     	bl	0x102421048 <_LOOKUP_SPECIAL>
100bb5b60:     	mov	x20, x0
100bb5b64:     	cbz	x0, 0x100bb6138 <_impl_backend$services$image_derivative_cache$$$function__2_collect_cached_derivatives+0x114c>
100bb5b68:     	mov	w8, #0x16               ; =22
100bb5b6c:     	str	w8, [x25, #0x28]
100bb5b70:     	mov	x0, x24
100bb5b74:     	mov	x1, x20
100bb5b78:     	bl	0x102569fa0 <_CALL_FUNCTION_NO_ARGS>
100bb5b7c:     	str	x0, [sp, #0xa0]
100bb5b80:     	ldr	x8, [x20]
100bb5b84:     	subs	x8, x8, #0x1
100bb5b88:     	str	x8, [x20]
100bb5b8c:     	b.ne	0x100bb5ba0 <_impl_backend$services$image_derivative_cache$$$function__2_collect_cached_derivatives+0xbb4>
100bb5b90:     	ldr	x8, [x20, #0x8]
100bb5b94:     	ldr	x8, [x8, #0x30]
100bb5b98:     	mov	x0, x20
100bb5b9c:     	blr	x8
100bb5ba0:     	ldr	x8, [sp, #0xa0]
100bb5ba4:     	cbz	x8, 0x100bb6164 <_impl_backend$services$image_derivative_cache$$$function__2_collect_cached_derivatives+0x1178>
100bb5ba8:     	adrp	x8, 0x1025d0000 <_Nuitka_Loader_Type+0x30>
100bb5bac:     	add	x8, x8, #0xf78
100bb5bb0:     	ldr	x2, [x8, #0xb8]
100bb5bb4:     	ldr	x0, [sp, #0xe0]
100bb5bb8:     	mov	x1, x23
100bb5bbc:     	bl	0x102421048 <_LOOKUP_SPECIAL>
100bb5bc0:     	mov	x21, x0
100bb5bc4:     	cbz	x0, 0x100bb616c <_impl_backend$services$image_derivative_cache$$$function__2_collect_cached_derivatives+0x1180>
100bb5bc8:     	ldr	x9, [sp, #0xa0]
100bb5bcc:     	ldr	x8, [x9]
100bb5bd0:     	add	x8, x8, #0x1
100bb5bd4:     	str	x8, [x9]
100bb5bd8:     	bl	0x100bb9124 <_module_var_accessor_backend$services$image_derivative_cache$json>
100bb5bdc:     	cbz	x0, 0x100bb7998 <_impl_backend$services$image_derivative_cache$$$function__2_collect_cached_derivatives+0x29ac>
100bb5be0:     	mov	x1, x0
100bb5be4:     	mov	w8, #0x17               ; =23
100bb5be8:     	ldr	x9, [sp, #0x88]
100bb5bec:     	str	w8, [x9, #0x28]
100bb5bf0:     	adrp	x8, 0x102616000 <__MergedGlobals.127+0xaa0>
100bb5bf4:     	ldr	x2, [x8, #0x890]
100bb5bf8:     	ldr	x0, [sp, #0xe0]
100bb5bfc:     	ldr	x3, [sp, #0xa0]
100bb5c00:     	bl	0x102575514 <_CALL_METHOD_WITH_SINGLE_ARG>
100bb5c04:     	cbz	x0, 0x100bb6198 <_impl_backend$services$image_derivative_cache$$$function__2_collect_cached_derivatives+0x11ac>
100bb5c08:     	mov	x20, x0
100bb5c0c:     	mov	w8, #0x16               ; =22
100bb5c10:     	ldr	x9, [sp, #0x88]
100bb5c14:     	str	w8, [x9, #0x28]
100bb5c18:     	adrp	x8, 0x102616000 <__MergedGlobals.127+0xaa0>
100bb5c1c:     	ldr	x2, [x8, #0x898]
100bb5c20:     	ldr	x0, [sp, #0xe0]
100bb5c24:     	mov	x1, x21
100bb5c28:     	bl	0x102570d5c <_CALL_FUNCTION_WITH_POS_ARGS3>
100bb5c2c:     	cbz	x0, 0x100bb630c <_impl_backend$services$image_derivative_cache$$$function__2_collect_cached_derivatives+0x1320>
100bb5c30:     	ldr	x8, [x0]
100bb5c34:     	subs	x8, x8, #0x1
100bb5c38:     	str	x8, [x0]
100bb5c3c:     	b.ne	0x100bb5c4c <_impl_backend$services$image_derivative_cache$$$function__2_collect_cached_derivatives+0xc60>
100bb5c40:     	ldr	x8, [x0, #0x8]
100bb5c44:     	ldr	x8, [x8, #0x30]
100bb5c48:     	blr	x8
100bb5c4c:     	ldr	x8, [x23]
100bb5c50:     	subs	x8, x8, #0x1
100bb5c54:     	str	x8, [x23]
100bb5c58:     	b.eq	0x100bb6c18 <_impl_backend$services$image_derivative_cache$$$function__2_collect_cached_derivatives+0x1c2c>
100bb5c5c:     	ldr	x9, [sp, #0xa0]
100bb5c60:     	ldr	x8, [x9]
100bb5c64:     	subs	x8, x8, #0x1
100bb5c68:     	str	x8, [x9]
100bb5c6c:     	b.eq	0x100bb6c3c <_impl_backend$services$image_derivative_cache$$$function__2_collect_cached_derivatives+0x1c50>
100bb5c70:     	ldr	x8, [x21]
100bb5c74:     	subs	x8, x8, #0x1
100bb5c78:     	str	x8, [x21]
100bb5c7c:     	b.eq	0x100bb6c5c <_impl_backend$services$image_derivative_cache$$$function__2_collect_cached_derivatives+0x1c70>
100bb5c80:     	cbz	x20, 0x100bb6c70 <_impl_backend$services$image_derivative_cache$$$function__2_collect_cached_derivatives+0x1c84>
100bb5c84:     	adrp	x8, 0x102616000 <__MergedGlobals.127+0xaa0>
100bb5c88:     	ldr	x2, [x8, #0x8a8]
100bb5c8c:     	ldr	x0, [sp, #0xe0]
100bb5c90:     	mov	x1, x20
100bb5c94:     	bl	0x100bb8d98 <_LOOKUP_SUBSCRIPT>
100bb5c98:     	str	x0, [sp, #0x98]
100bb5c9c:     	cbz	x0, 0x100bb6d1c <_impl_backend$services$image_derivative_cache$$$function__2_collect_cached_derivatives+0x1d30>
100bb5ca0:     	adrp	x8, 0x102616000 <__MergedGlobals.127+0xaa0>
100bb5ca4:     	ldr	x0, [x8, #0x8b0]
100bb5ca8:     	bl	0x100bb469c <_MAKE_ITERATOR_INFALLIBLE>
100bb5cac:     	mov	x23, x0
100bb5cb0:     	ldr	x0, [sp, #0xe0]
100bb5cb4:     	mov	x1, #0x0                ; =0
100bb5cb8:     	bl	0x102411438 <_MAKE_LIST_EMPTY>
100bb5cbc:     	str	x0, [sp, #0xc0]
100bb5cc0:     	ldr	x8, [sp, #0xd8]
100bb5cc4:     	cbz	x8, 0x100bb6e7c <_impl_backend$services$image_derivative_cache$$$function__2_collect_cached_derivatives+0x1e90>
100bb5cc8:     	mov	x27, #0x0               ; =0
100bb5ccc:     	mov	w19, #0x19              ; =25
100bb5cd0:     	ldr	x8, [x23, #0x8]
100bb5cd4:     	ldr	x8, [x8, #0xe0]
100bb5cd8:     	mov	x0, x23
100bb5cdc:     	blr	x8
100bb5ce0:     	cbz	x0, 0x100bb6fbc <_impl_backend$services$image_derivative_cache$$$function__2_collect_cached_derivatives+0x1fd0>
100bb5ce4:     	mov	x21, x0
100bb5ce8:     	cbz	x27, 0x100bb5d3c <_impl_backend$services$image_derivative_cache$$$function__2_collect_cached_derivatives+0xd50>
100bb5cec:     	ldr	x8, [x27]
100bb5cf0:     	subs	x8, x8, #0x1
100bb5cf4:     	str	x8, [x27]
100bb5cf8:     	b.ne	0x100bb5d0c <_impl_backend$services$image_derivative_cache$$$function__2_collect_cached_derivatives+0xd20>
100bb5cfc:     	ldr	x8, [x27, #0x8]
100bb5d00:     	ldr	x8, [x8, #0x30]
100bb5d04:     	mov	x0, x27
100bb5d08:     	blr	x8
100bb5d0c:     	ldr	x8, [x21]
100bb5d10:     	add	x8, x8, #0x1
100bb5d14:     	str	x8, [x21]
100bb5d18:     	ldr	x8, [x27]
100bb5d1c:     	subs	x8, x8, #0x1
100bb5d20:     	str	x8, [x27]
100bb5d24:     	b.ne	0x100bb5d48 <_impl_backend$services$image_derivative_cache$$$function__2_collect_cached_derivatives+0xd5c>
100bb5d28:     	ldr	x8, [x27, #0x8]
100bb5d2c:     	ldr	x8, [x8, #0x30]
100bb5d30:     	mov	x0, x27
100bb5d34:     	blr	x8
100bb5d38:     	b	0x100bb5d48 <_impl_backend$services$image_derivative_cache$$$function__2_collect_cached_derivatives+0xd5c>
100bb5d3c:     	ldr	x8, [x21]
100bb5d40:     	add	x8, x8, #0x1
100bb5d44:     	str	x8, [x21]
100bb5d48:     	ldr	x0, [sp, #0xe0]
100bb5d4c:     	ldr	x1, [sp, #0x98]
100bb5d50:     	mov	x2, x21
100bb5d54:     	bl	0x100bb8d98 <_LOOKUP_SUBSCRIPT>
100bb5d58:     	cbz	x0, 0x100bb7008 <_impl_backend$services$image_derivative_cache$$$function__2_collect_cached_derivatives+0x201c>
100bb5d5c:     	mov	x27, x0
100bb5d60:     	ldr	x8, [sp, #0x88]
100bb5d64:     	str	w19, [x8, #0x28]
100bb5d68:     	ldp	x1, x0, [sp, #0xd8]
100bb5d6c:     	mov	x2, x27
100bb5d70:     	bl	0x10256a528 <_CALL_FUNCTION_WITH_SINGLE_ARG>
100bb5d74:     	mov	x28, x0
100bb5d78:     	ldr	x8, [x27]
100bb5d7c:     	subs	x8, x8, #0x1
100bb5d80:     	str	x8, [x27]
100bb5d84:     	b.ne	0x100bb5d98 <_impl_backend$services$image_derivative_cache$$$function__2_collect_cached_derivatives+0xdac>
100bb5d88:     	ldr	x8, [x27, #0x8]
100bb5d8c:     	ldr	x8, [x8, #0x30]
100bb5d90:     	mov	x0, x27
100bb5d94:     	blr	x8
100bb5d98:     	cbz	x28, 0x100bb7008 <_impl_backend$services$image_derivative_cache$$$function__2_collect_cached_derivatives+0x201c>
100bb5d9c:     	ldr	x0, [sp, #0xc0]
100bb5da0:     	mov	x1, x28
100bb5da4:     	bl	0x10241197c <_LIST_APPEND1>
100bb5da8:     	tbz	w0, #0x0, 0x100bb7008 <_impl_backend$services$image_derivative_cache$$$function__2_collect_cached_derivatives+0x201c>
100bb5dac:     	ldr	x0, [sp, #0xe0]
100bb5db0:     	bl	0x100bb4898 <_CONSIDER_THREADING>
100bb5db4:     	mov	x27, x21
100bb5db8:     	tbnz	w0, #0x0, 0x100bb5cd0 <_impl_backend$services$image_derivative_cache$$$function__2_collect_cached_derivatives+0xce4>
100bb5dbc:     	b	0x100bb7008 <_impl_backend$services$image_derivative_cache$$$function__2_collect_cached_derivatives+0x201c>
100bb5dc0:     	mov	x9, #0x0                ; =0
100bb5dc4:     	mov	x26, #0x0               ; =0
100bb5dc8:     	mov	x27, #0x0               ; =0
100bb5dcc:     	mov	x13, #0x0               ; =0
100bb5dd0:     	mov	x11, #0x0               ; =0
100bb5dd4:     	mov	x20, #0x0               ; =0
100bb5dd8:     	b	0x100bb523c <_impl_backend$services$image_derivative_cache$$$function__2_collect_cached_derivatives+0x250>
100bb5ddc:     	mov	x26, #0x0               ; =0
100bb5de0:     	mov	x27, #0x0               ; =0
100bb5de4:     	mov	x13, #0x0               ; =0
100bb5de8:     	mov	x11, #0x0               ; =0
100bb5dec:     	b	0x100bb5f00 <_impl_backend$services$image_derivative_cache$$$function__2_collect_cached_derivatives+0xf14>
100bb5df0:     	ldr	q0, [x24, #0x60]
100bb5df4:     	str	q0, [sp, #0x250]
100bb5df8:     	ldr	x8, [x24, #0x70]
100bb5dfc:     	str	x8, [sp, #0x260]
100bb5e00:     	stp	xzr, xzr, [x24, #0x68]
100bb5e04:     	str	xzr, [x24, #0x60]
100bb5e08:     	ldr	x8, [x20]
100bb5e0c:     	subs	x8, x8, #0x1
100bb5e10:     	str	x8, [x20]
100bb5e14:     	b.ne	0x100bb5e28 <_impl_backend$services$image_derivative_cache$$$function__2_collect_cached_derivatives+0xe3c>
100bb5e18:     	ldr	x8, [x20, #0x8]
100bb5e1c:     	ldr	x8, [x8, #0x30]
100bb5e20:     	mov	x0, x20
100bb5e24:     	blr	x8
100bb5e28:     	mov	x26, #0x0               ; =0
100bb5e2c:     	mov	x27, #0x0               ; =0
100bb5e30:     	mov	x13, #0x0               ; =0
100bb5e34:     	mov	x11, #0x0               ; =0
100bb5e38:     	mov	x20, #0x0               ; =0
100bb5e3c:     	mov	x12, #0x0               ; =0
100bb5e40:     	mov	x22, #0x0               ; =0
100bb5e44:     	mov	x10, #0x0               ; =0
100bb5e48:     	b	0x100bb5f24 <_impl_backend$services$image_derivative_cache$$$function__2_collect_cached_derivatives+0xf38>
100bb5e4c:     	ldr	q0, [x24, #0x60]
100bb5e50:     	str	q0, [sp, #0x250]
100bb5e54:     	ldr	x8, [x24, #0x70]
100bb5e58:     	str	x8, [sp, #0x260]
100bb5e5c:     	stp	xzr, xzr, [x24, #0x68]
100bb5e60:     	str	xzr, [x24, #0x60]
100bb5e64:     	ldr	x9, [sp, #0xb8]
100bb5e68:     	ldr	x10, [sp, #0xa8]
100bb5e6c:     	mov	x22, #0x0               ; =0
100bb5e70:     	mov	x12, #0x0               ; =0
100bb5e74:     	mov	x20, #0x0               ; =0
100bb5e78:     	mov	x11, #0x0               ; =0
100bb5e7c:     	mov	x13, #0x0               ; =0
100bb5e80:     	mov	x27, #0x0               ; =0
100bb5e84:     	mov	x26, #0x0               ; =0
100bb5e88:     	ldr	q0, [sp, #0x250]
100bb5e8c:     	str	q0, [sp, #0x110]
100bb5e90:     	ldr	x8, [sp, #0x260]
100bb5e94:     	str	x8, [sp, #0x120]
100bb5e98:     	mov	w1, #0x13               ; =19
100bb5e9c:     	ldr	q0, [sp, #0x110]
100bb5ea0:     	str	q0, [sp, #0x250]
100bb5ea4:     	ldr	x8, [sp, #0x120]
100bb5ea8:     	str	x8, [sp, #0x260]
100bb5eac:     	b	0x100bb5364 <_impl_backend$services$image_derivative_cache$$$function__2_collect_cached_derivatives+0x378>
100bb5eb0:     	ldr	x8, [x20, #0x8]
100bb5eb4:     	ldr	x8, [x8, #0x30]
100bb5eb8:     	mov	x0, x20
100bb5ebc:     	blr	x8
100bb5ec0:     	ldr	x0, [sp, #0xa8]
100bb5ec4:     	ldr	x8, [x21]
100bb5ec8:     	subs	x8, x8, #0x1
100bb5ecc:     	str	x8, [x21]
100bb5ed0:     	b.ne	0x100bb5974 <_impl_backend$services$image_derivative_cache$$$function__2_collect_cached_derivatives+0x988>
100bb5ed4:     	ldr	x8, [x21, #0x8]
100bb5ed8:     	ldr	x8, [x8, #0x30]
100bb5edc:     	mov	x0, x21
100bb5ee0:     	blr	x8
100bb5ee4:     	ldr	x0, [sp, #0xa8]
100bb5ee8:     	cbnz	x0, 0x100bb5978 <_impl_backend$services$image_derivative_cache$$$function__2_collect_cached_derivatives+0x98c>
100bb5eec:     	mov	x26, #0x0               ; =0
100bb5ef0:     	mov	x27, #0x0               ; =0
100bb5ef4:     	mov	x13, #0x0               ; =0
100bb5ef8:     	mov	x11, #0x0               ; =0
100bb5efc:     	mov	x20, #0x0               ; =0
100bb5f00:     	mov	x12, #0x0               ; =0
100bb5f04:     	mov	x22, #0x0               ; =0
100bb5f08:     	mov	x10, #0x0               ; =0
100bb5f0c:     	ldr	q0, [x24, #0x60]
100bb5f10:     	str	q0, [sp, #0x250]
100bb5f14:     	ldr	x8, [x24, #0x70]
100bb5f18:     	str	x8, [sp, #0x260]
100bb5f1c:     	stp	xzr, xzr, [x24, #0x68]
100bb5f20:     	str	xzr, [x24, #0x60]
100bb5f24:     	mov	w1, #0x12               ; =18
100bb5f28:     	ldr	x9, [sp, #0xb8]
100bb5f2c:     	b	0x100bb5364 <_impl_backend$services$image_derivative_cache$$$function__2_collect_cached_derivatives+0x378>
100bb5f30:     	ldr	q0, [x24, #0x60]
100bb5f34:     	str	q0, [sp, #0x250]
100bb5f38:     	ldr	x8, [x24, #0x70]
100bb5f3c:     	str	x8, [sp, #0x260]
100bb5f40:     	stp	xzr, xzr, [x24, #0x68]
100bb5f44:     	str	xzr, [x24, #0x60]
100bb5f48:     	ldr	x8, [x21]
100bb5f4c:     	subs	x8, x8, #0x1
100bb5f50:     	str	x8, [x21]
100bb5f54:     	ldr	x9, [sp, #0xb8]
100bb5f58:     	ldr	x10, [sp, #0xa8]
100bb5f5c:     	b.ne	0x100bb5e6c <_impl_backend$services$image_derivative_cache$$$function__2_collect_cached_derivatives+0xe80>
100bb5f60:     	ldr	x8, [x21, #0x8]
100bb5f64:     	ldr	x8, [x8, #0x30]
100bb5f68:     	mov	x0, x21
100bb5f6c:     	blr	x8
100bb5f70:     	ldr	x10, [sp, #0xa8]
100bb5f74:     	ldr	x9, [sp, #0xb8]
100bb5f78:     	b	0x100bb5e6c <_impl_backend$services$image_derivative_cache$$$function__2_collect_cached_derivatives+0xe80>
100bb5f7c:     	ldr	x8, [x21, #0x8]
100bb5f80:     	ldr	x8, [x8, #0x30]
100bb5f84:     	mov	x0, x21
100bb5f88:     	blr	x8
100bb5f8c:     	ldr	x8, [x23]
100bb5f90:     	subs	x8, x8, #0x1
100bb5f94:     	str	x8, [x23]
100bb5f98:     	ldr	x9, [sp, #0xb8]
100bb5f9c:     	ldr	x10, [sp, #0xa8]
100bb5fa0:     	b.ne	0x100bb5a30 <_impl_backend$services$image_derivative_cache$$$function__2_collect_cached_derivatives+0xa44>
100bb5fa4:     	ldr	x8, [x23, #0x8]
100bb5fa8:     	ldr	x8, [x8, #0x30]
100bb5fac:     	mov	x0, x23
100bb5fb0:     	blr	x8
100bb5fb4:     	ldr	x10, [sp, #0xa8]
100bb5fb8:     	ldr	x9, [sp, #0xb8]
100bb5fbc:     	cbnz	x22, 0x100bb5a34 <_impl_backend$services$image_derivative_cache$$$function__2_collect_cached_derivatives+0xa48>
100bb5fc0:     	ldr	q0, [x24, #0x60]
100bb5fc4:     	str	q0, [sp, #0x250]
100bb5fc8:     	ldr	x8, [x24, #0x70]
100bb5fcc:     	str	x8, [sp, #0x260]
100bb5fd0:     	stp	xzr, xzr, [x24, #0x68]
100bb5fd4:     	str	xzr, [x24, #0x60]
100bb5fd8:     	b	0x100bb5e6c <_impl_backend$services$image_derivative_cache$$$function__2_collect_cached_derivatives+0xe80>
100bb5fdc:     	mov	x23, #0x0               ; =0
100bb5fe0:     	mov	x26, #0x0               ; =0
100bb5fe4:     	mov	x27, #0x0               ; =0
100bb5fe8:     	str	xzr, [sp, #0xc0]
100bb5fec:     	str	xzr, [sp, #0x98]
100bb5ff0:     	b	0x100bb6070 <_impl_backend$services$image_derivative_cache$$$function__2_collect_cached_derivatives+0x1084>
100bb5ff4:     	adrp	x8, 0x102616000 <__MergedGlobals.127+0xaa0>
100bb5ff8:     	ldr	x1, [x8, #0x820]
100bb5ffc:     	bl	0x100bb44e8 <_GET_STRING_DICT_VALUE>
100bb6000:     	mov	x1, x0
100bb6004:     	b	0x100bb6038 <_impl_backend$services$image_derivative_cache$$$function__2_collect_cached_derivatives+0x104c>
100bb6008:     	mov	x28, x22
100bb600c:     	adrp	x22, 0x102616000 <__MergedGlobals.127+0xaa0>
100bb6010:     	add	x22, x22, #0x7e0
100bb6014:     	ldr	x1, [x22, #0x40]
100bb6018:     	ldr	x2, [x1, #0x18]
100bb601c:     	mov	x0, x20
100bb6020:     	bl	0x10240ecb4 <_Nuitka_Py_unicodekeys_lookup_unicode>
100bb6024:     	str	x0, [x22]
100bb6028:     	mov	x22, x28
100bb602c:     	tbnz	x0, #0x3f, 0x100bb603c <_impl_backend$services$image_derivative_cache$$$function__2_collect_cached_derivatives+0x1050>
100bb6030:     	add	x8, x21, x0, lsl #4
100bb6034:     	ldr	x1, [x8, #0x8]
100bb6038:     	cbnz	x1, 0x100bb51cc <_impl_backend$services$image_derivative_cache$$$function__2_collect_cached_derivatives+0x1e0>
100bb603c:     	add	x1, sp, #0x250
100bb6040:     	sub	x2, x29, #0x80
100bb6044:     	mov	x0, x24
100bb6048:     	bl	0x1024b5a18 <_impl_backend$services$image_derivative_cache$$$function__2_collect_cached_derivatives.cold.1>
100bb604c:     	tbnz	w0, #0x0, 0x100bb533c <_impl_backend$services$image_derivative_cache$$$function__2_collect_cached_derivatives+0x350>
100bb6050:     	ldur	x1, [x29, #-0x80]
100bb6054:     	b	0x100bb51cc <_impl_backend$services$image_derivative_cache$$$function__2_collect_cached_derivatives+0x1e0>
100bb6058:     	mov	x23, #0x0               ; =0
100bb605c:     	mov	x26, #0x0               ; =0
100bb6060:     	mov	x27, #0x0               ; =0
100bb6064:     	str	xzr, [sp, #0xc0]
100bb6068:     	str	xzr, [sp, #0x98]
100bb606c:     	mov	x20, #0x0               ; =0
100bb6070:     	str	xzr, [sp, #0xa0]
100bb6074:     	mov	x22, #0x0               ; =0
100bb6078:     	ldr	q0, [x24, #0x60]
100bb607c:     	str	q0, [sp, #0x250]
100bb6080:     	ldr	x8, [x24, #0x70]
100bb6084:     	str	x8, [sp, #0x260]
100bb6088:     	stp	xzr, xzr, [x24, #0x68]
100bb608c:     	str	xzr, [x24, #0x60]
100bb6090:     	mov	w1, #0x13               ; =19
100bb6094:     	b	0x100bb69d0 <_impl_backend$services$image_derivative_cache$$$function__2_collect_cached_derivatives+0x19e4>
100bb6098:     	mov	x26, #0x0               ; =0
100bb609c:     	mov	x27, #0x0               ; =0
100bb60a0:     	str	xzr, [sp, #0xc0]
100bb60a4:     	stp	xzr, xzr, [sp, #0x98]
100bb60a8:     	mov	x20, #0x0               ; =0
100bb60ac:     	mov	x22, #0x0               ; =0
100bb60b0:     	ldr	q0, [x24, #0x60]
100bb60b4:     	str	q0, [sp, #0x250]
100bb60b8:     	ldr	x8, [x24, #0x70]
100bb60bc:     	str	x8, [sp, #0x260]
100bb60c0:     	stp	xzr, xzr, [x24, #0x68]
100bb60c4:     	str	xzr, [x24, #0x60]
100bb60c8:     	mov	w1, #0x13               ; =19
100bb60cc:     	b	0x100bb69cc <_impl_backend$services$image_derivative_cache$$$function__2_collect_cached_derivatives+0x19e0>
100bb60d0:     	mov	x26, #0x0               ; =0
100bb60d4:     	mov	x27, #0x0               ; =0
100bb60d8:     	mov	x9, #0x0                ; =0
100bb60dc:     	stp	xzr, xzr, [sp, #0x98]
100bb60e0:     	mov	x20, #0x0               ; =0
100bb60e4:     	ldr	q0, [x24, #0x60]
100bb60e8:     	str	q0, [sp, #0x250]
100bb60ec:     	ldr	x8, [x24, #0x70]
100bb60f0:     	str	x8, [sp, #0x260]
100bb60f4:     	stp	xzr, xzr, [x24, #0x68]
100bb60f8:     	str	xzr, [x24, #0x60]
100bb60fc:     	mov	w21, #0x14              ; =20
100bb6100:     	b	0x100bb6780 <_impl_backend$services$image_derivative_cache$$$function__2_collect_cached_derivatives+0x1794>
100bb6104:     	mov	x28, #0x0               ; =0
100bb6108:     	mov	x20, #0x0               ; =0
100bb610c:     	ldr	q0, [x24, #0x60]
100bb6110:     	str	q0, [sp, #0x250]
100bb6114:     	ldr	x8, [x24, #0x70]
100bb6118:     	str	x8, [sp, #0x260]
100bb611c:     	stp	xzr, xzr, [x24, #0x68]
100bb6120:     	str	xzr, [x24, #0x60]
100bb6124:     	str	x8, [sp, #0x220]
100bb6128:     	ldr	q0, [sp, #0x250]
100bb612c:     	str	q0, [sp, #0x210]
100bb6130:     	mov	w27, #0x16              ; =22
100bb6134:     	b	0x100bb6488 <_impl_backend$services$image_derivative_cache$$$function__2_collect_cached_derivatives+0x149c>
100bb6138:     	mov	x21, #0x0               ; =0
100bb613c:     	str	xzr, [sp, #0xa0]
100bb6140:     	mov	x28, #0x0               ; =0
100bb6144:     	ldr	q0, [x24, #0x60]
100bb6148:     	str	q0, [sp, #0x250]
100bb614c:     	ldr	x8, [x24, #0x70]
100bb6150:     	str	x8, [sp, #0x260]
100bb6154:     	stp	xzr, xzr, [x24, #0x68]
100bb6158:     	str	xzr, [x24, #0x60]
100bb615c:     	mov	w27, #0x16              ; =22
100bb6160:     	b	0x100bb6400 <_impl_backend$services$image_derivative_cache$$$function__2_collect_cached_derivatives+0x1414>
100bb6164:     	mov	x21, #0x0               ; =0
100bb6168:     	str	xzr, [sp, #0xa0]
100bb616c:     	mov	x20, #0x0               ; =0
100bb6170:     	mov	x28, #0x0               ; =0
100bb6174:     	ldr	x9, [sp, #0xe0]
100bb6178:     	ldr	q0, [x9, #0x60]
100bb617c:     	str	q0, [sp, #0x250]
100bb6180:     	ldr	x8, [x9, #0x70]
100bb6184:     	str	x8, [sp, #0x260]
100bb6188:     	stp	xzr, xzr, [x9, #0x68]
100bb618c:     	str	xzr, [x9, #0x60]
100bb6190:     	mov	w27, #0x16              ; =22
100bb6194:     	b	0x100bb6400 <_impl_backend$services$image_derivative_cache$$$function__2_collect_cached_derivatives+0x1414>
100bb6198:     	ldr	x9, [sp, #0xe0]
100bb619c:     	ldr	q0, [x9, #0x60]
100bb61a0:     	str	q0, [sp, #0x250]
100bb61a4:     	ldr	x8, [x9, #0x70]
100bb61a8:     	str	x8, [sp, #0x260]
100bb61ac:     	stp	xzr, xzr, [x9, #0x68]
100bb61b0:     	str	xzr, [x9, #0x60]
100bb61b4:     	ldr	q0, [sp, #0x250]
100bb61b8:     	stur	q0, [x29, #-0x80]
100bb61bc:     	ldr	x8, [sp, #0x260]
100bb61c0:     	stur	x8, [x29, #-0x70]
100bb61c4:     	str	xzr, [sp, #0x260]
100bb61c8:     	str	xzr, [sp, #0x250]
100bb61cc:     	str	xzr, [sp, #0x258]
100bb61d0:     	ldr	x8, [sp, #0xe0]
100bb61d4:     	ldr	x28, [x8, #0x140]
100bb61d8:     	cbz	x28, 0x100bb61e8 <_impl_backend$services$image_derivative_cache$$$function__2_collect_cached_derivatives+0x11fc>
100bb61dc:     	ldr	x8, [x28]
100bb61e0:     	add	x8, x8, #0x1
100bb61e4:     	str	x8, [x28]
100bb61e8:     	ldur	x26, [x29, #-0x70]
100bb61ec:     	ldr	x0, [sp, #0x88]
100bb61f0:     	mov	w1, #0x17               ; =23
100bb61f4:     	bl	0x102443930 <_MAKE_TRACEBACK>
100bb61f8:     	mov	x20, x0
100bb61fc:     	cbz	x26, 0x100bb6210 <_impl_backend$services$image_derivative_cache$$$function__2_collect_cached_derivatives+0x1224>
100bb6200:     	str	x26, [x20, #0x10]
100bb6204:     	ldr	x8, [x26]
100bb6208:     	add	x8, x8, #0x1
100bb620c:     	str	x8, [x26]
100bb6210:     	ldur	x0, [x29, #-0x70]
100bb6214:     	cbz	x0, 0x100bb6234 <_impl_backend$services$image_derivative_cache$$$function__2_collect_cached_derivatives+0x1248>
100bb6218:     	ldr	x8, [x0]
100bb621c:     	subs	x8, x8, #0x1
100bb6220:     	str	x8, [x0]
100bb6224:     	b.ne	0x100bb6234 <_impl_backend$services$image_derivative_cache$$$function__2_collect_cached_derivatives+0x1248>
100bb6228:     	ldr	x8, [x0, #0x8]
100bb622c:     	ldr	x8, [x8, #0x30]
100bb6230:     	blr	x8
100bb6234:     	stur	x20, [x29, #-0x70]
100bb6238:     	sub	x1, x29, #0x80
100bb623c:     	ldr	x20, [sp, #0xe0]
100bb6240:     	mov	x0, x20
100bb6244:     	bl	0x100bb9248 <_PUBLISH_CURRENT_EXCEPTION>
100bb6248:     	ldr	x8, [x20, #0x140]
100bb624c:     	ldr	x1, [x8, #0x8]
100bb6250:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100bb6254:     	ldr	x8, [x8, #0xc0]
100bb6258:     	ldr	x2, [x8]
100bb625c:     	mov	x0, x20
100bb6260:     	bl	0x100bb9388 <_EXCEPTION_MATCH_BOOL>
100bb6264:     	mov	x20, x0
100bb6268:     	cbz	w0, 0x100bb6348 <_impl_backend$services$image_derivative_cache$$$function__2_collect_cached_derivatives+0x135c>
100bb626c:     	ldr	x0, [sp, #0xe0]
100bb6270:     	ldr	x8, [x0, #0x140]
100bb6274:     	ldr	x9, [x8, #0x8]
100bb6278:     	ldr	x10, [x8, #0x28]
100bb627c:     	adrp	x11, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100bb6280:     	ldr	x11, [x11, #0x388]
100bb6284:     	cmp	x10, #0x0
100bb6288:     	csel	x10, x11, x10, eq
100bb628c:     	mov	w11, #0x16              ; =22
100bb6290:     	ldr	x12, [sp, #0x88]
100bb6294:     	str	w11, [x12, #0x28]
100bb6298:     	stp	x9, x8, [x29, #-0xa0]
100bb629c:     	stur	x10, [x29, #-0x90]
100bb62a0:     	sub	x2, x29, #0xa0
100bb62a4:     	mov	x1, x21
100bb62a8:     	bl	0x10256b2c0 <_CALL_FUNCTION_WITH_ARGS3>
100bb62ac:     	cbz	x0, 0x100bb62e8 <_impl_backend$services$image_derivative_cache$$$function__2_collect_cached_derivatives+0x12fc>
100bb62b0:     	mov	x26, x0
100bb62b4:     	bl	0x100bb94bc <_CHECK_IF_TRUE>
100bb62b8:     	mov	x27, x0
100bb62bc:     	ldr	x8, [x26]
100bb62c0:     	subs	x8, x8, #0x1
100bb62c4:     	str	x8, [x26]
100bb62c8:     	b.ne	0x100bb62dc <_impl_backend$services$image_derivative_cache$$$function__2_collect_cached_derivatives+0x12f0>
100bb62cc:     	ldr	x8, [x26, #0x8]
100bb62d0:     	ldr	x8, [x8, #0x30]
100bb62d4:     	mov	x0, x26
100bb62d8:     	blr	x8
100bb62dc:     	cbz	w27, 0x100bb6348 <_impl_backend$services$image_derivative_cache$$$function__2_collect_cached_derivatives+0x135c>
100bb62e0:     	cmn	w27, #0x1
100bb62e4:     	b.ne	0x100bb6ef8 <_impl_backend$services$image_derivative_cache$$$function__2_collect_cached_derivatives+0x1f0c>
100bb62e8:     	ldr	x9, [sp, #0xe0]
100bb62ec:     	ldr	q0, [x9, #0x60]
100bb62f0:     	str	q0, [sp, #0x250]
100bb62f4:     	ldr	x8, [x9, #0x70]
100bb62f8:     	str	x8, [sp, #0x260]
100bb62fc:     	stp	xzr, xzr, [x9, #0x68]
100bb6300:     	str	xzr, [x9, #0x60]
100bb6304:     	mov	w27, #0x16              ; =22
100bb6308:     	b	0x100bb6380 <_impl_backend$services$image_derivative_cache$$$function__2_collect_cached_derivatives+0x1394>
100bb630c:     	ldr	x9, [sp, #0xe0]
100bb6310:     	ldr	q0, [x9, #0x60]
100bb6314:     	str	q0, [sp, #0x250]
100bb6318:     	ldr	x8, [x9, #0x70]
100bb631c:     	str	x8, [sp, #0x260]
100bb6320:     	stp	xzr, xzr, [x9, #0x68]
100bb6324:     	str	xzr, [x9, #0x60]
100bb6328:     	mov	w27, #0x16              ; =22
100bb632c:     	b	0x100bb63fc <_impl_backend$services$image_derivative_cache$$$function__2_collect_cached_derivatives+0x1410>
100bb6330:     	adrp	x8, 0x102616000 <__MergedGlobals.127+0xaa0>
100bb6334:     	ldr	x2, [x8, #0x860]
100bb6338:     	add	x1, sp, #0x250
100bb633c:     	mov	x0, x24
100bb6340:     	bl	0x10256ea78 <_RAISE_CURRENT_EXCEPTION_NAME_ERROR>
100bb6344:     	b	0x100bb5e64 <_impl_backend$services$image_derivative_cache$$$function__2_collect_cached_derivatives+0xe78>
100bb6348:     	add	x1, sp, #0x250
100bb634c:     	ldr	x0, [sp, #0xe0]
100bb6350:     	bl	0x10241475c <_RERAISE_EXCEPTION>
100bb6354:     	tbz	w0, #0x0, 0x100bb7c84 <_impl_backend$services$image_derivative_cache$$$function__2_collect_cached_derivatives+0x2c98>
100bb6358:     	mov	w27, #0x0               ; =0
100bb635c:     	ldr	x8, [sp, #0x260]
100bb6360:     	cbz	x8, 0x100bb6380 <_impl_backend$services$image_derivative_cache$$$function__2_collect_cached_derivatives+0x1394>
100bb6364:     	ldr	x9, [x8, #0x18]
100bb6368:     	ldr	x10, [sp, #0x88]
100bb636c:     	cmp	x9, x10
100bb6370:     	b.ne	0x100bb6380 <_impl_backend$services$image_derivative_cache$$$function__2_collect_cached_derivatives+0x1394>
100bb6374:     	ldr	w8, [x8, #0x24]
100bb6378:     	ldr	x9, [sp, #0x88]
100bb637c:     	str	w8, [x9, #0x28]
100bb6380:     	ldr	q0, [sp, #0x250]
100bb6384:     	stur	q0, [x29, #-0xa0]
100bb6388:     	ldr	x8, [sp, #0x260]
100bb638c:     	stur	x8, [x29, #-0x90]
100bb6390:     	str	xzr, [sp, #0x260]
100bb6394:     	str	xzr, [sp, #0x250]
100bb6398:     	str	xzr, [sp, #0x258]
100bb639c:     	ldr	x8, [sp, #0xe0]
100bb63a0:     	ldr	x0, [x8, #0x140]
100bb63a4:     	str	x28, [x8, #0x140]
100bb63a8:     	cbz	x0, 0x100bb63c8 <_impl_backend$services$image_derivative_cache$$$function__2_collect_cached_derivatives+0x13dc>
100bb63ac:     	ldr	x8, [x0]
100bb63b0:     	subs	x8, x8, #0x1
100bb63b4:     	str	x8, [x0]
100bb63b8:     	b.ne	0x100bb63c8 <_impl_backend$services$image_derivative_cache$$$function__2_collect_cached_derivatives+0x13dc>
100bb63bc:     	ldr	x8, [x0, #0x8]
100bb63c0:     	ldr	x8, [x8, #0x30]
100bb63c4:     	blr	x8
100bb63c8:     	ldur	q0, [x29, #-0xa0]
100bb63cc:     	str	q0, [sp, #0x230]
100bb63d0:     	ldur	x8, [x29, #-0x90]
100bb63d4:     	str	x8, [sp, #0x240]
100bb63d8:     	str	xzr, [sp, #0x260]
100bb63dc:     	str	xzr, [sp, #0x250]
100bb63e0:     	str	xzr, [sp, #0x258]
100bb63e4:     	cbz	w20, 0x100bb6cd8 <_impl_backend$services$image_derivative_cache$$$function__2_collect_cached_derivatives+0x1cec>
100bb63e8:     	mov	x20, #0x0               ; =0
100bb63ec:     	ldur	q0, [x29, #-0xa0]
100bb63f0:     	str	q0, [sp, #0x250]
100bb63f4:     	ldur	x8, [x29, #-0x90]
100bb63f8:     	str	x8, [sp, #0x260]
100bb63fc:     	ldr	x28, [sp, #0xa0]
100bb6400:     	ldr	q0, [sp, #0x250]
100bb6404:     	str	q0, [sp, #0x210]
100bb6408:     	ldr	x8, [sp, #0x260]
100bb640c:     	str	x8, [sp, #0x220]
100bb6410:     	str	xzr, [sp, #0x260]
100bb6414:     	str	xzr, [sp, #0x250]
100bb6418:     	str	xzr, [sp, #0x258]
100bb641c:     	ldr	x8, [x23]
100bb6420:     	subs	x8, x8, #0x1
100bb6424:     	str	x8, [x23]
100bb6428:     	b.ne	0x100bb643c <_impl_backend$services$image_derivative_cache$$$function__2_collect_cached_derivatives+0x1450>
100bb642c:     	ldr	x8, [x23, #0x8]
100bb6430:     	ldr	x8, [x8, #0x30]
100bb6434:     	mov	x0, x23
100bb6438:     	blr	x8
100bb643c:     	ldr	x0, [sp, #0xa0]
100bb6440:     	cbz	x0, 0x100bb6460 <_impl_backend$services$image_derivative_cache$$$function__2_collect_cached_derivatives+0x1474>
100bb6444:     	ldr	x8, [x0]
100bb6448:     	subs	x8, x8, #0x1
100bb644c:     	str	x8, [x0]
100bb6450:     	b.ne	0x100bb6460 <_impl_backend$services$image_derivative_cache$$$function__2_collect_cached_derivatives+0x1474>
100bb6454:     	ldr	x8, [x0, #0x8]
100bb6458:     	ldr	x8, [x8, #0x30]
100bb645c:     	blr	x8
100bb6460:     	cbz	x21, 0x100bb6484 <_impl_backend$services$image_derivative_cache$$$function__2_collect_cached_derivatives+0x1498>
100bb6464:     	ldr	x8, [x21]
100bb6468:     	subs	x8, x8, #0x1
100bb646c:     	str	x8, [x21]
100bb6470:     	b.ne	0x100bb6484 <_impl_backend$services$image_derivative_cache$$$function__2_collect_cached_derivatives+0x1498>
100bb6474:     	ldr	x8, [x21, #0x8]
100bb6478:     	ldr	x8, [x8, #0x30]
100bb647c:     	mov	x0, x21
100bb6480:     	blr	x8
100bb6484:     	ldr	x24, [sp, #0xe0]
100bb6488:     	mov	x9, #0x0                ; =0
100bb648c:     	stp	xzr, x28, [sp, #0x98]
100bb6490:     	ldr	q0, [sp, #0x210]
100bb6494:     	str	q0, [sp, #0x250]
100bb6498:     	ldr	x8, [sp, #0x220]
100bb649c:     	str	x8, [sp, #0x260]
100bb64a0:     	ldr	q0, [sp, #0x250]
100bb64a4:     	str	q0, [sp, #0x1f0]
100bb64a8:     	ldr	x8, [sp, #0x260]
100bb64ac:     	str	x8, [sp, #0x200]
100bb64b0:     	str	xzr, [sp, #0x260]
100bb64b4:     	str	xzr, [sp, #0x250]
100bb64b8:     	str	xzr, [sp, #0x258]
100bb64bc:     	ldr	x23, [x24, #0x140]
100bb64c0:     	cbz	x23, 0x100bb64d0 <_impl_backend$services$image_derivative_cache$$$function__2_collect_cached_derivatives+0x14e4>
100bb64c4:     	ldr	x8, [x23]
100bb64c8:     	add	x8, x8, #0x1
100bb64cc:     	str	x8, [x23]
100bb64d0:     	ldr	x28, [sp, #0x200]
100bb64d4:     	str	x9, [sp, #0xc0]
100bb64d8:     	cbz	x28, 0x100bb6504 <_impl_backend$services$image_derivative_cache$$$function__2_collect_cached_derivatives+0x1518>
100bb64dc:     	cbz	w27, 0x100bb653c <_impl_backend$services$image_derivative_cache$$$function__2_collect_cached_derivatives+0x1550>
100bb64e0:     	ldr	x0, [sp, #0x88]
100bb64e4:     	mov	x1, x27
100bb64e8:     	bl	0x102443930 <_MAKE_TRACEBACK>
100bb64ec:     	mov	x21, x0
100bb64f0:     	str	x28, [x0, #0x10]
100bb64f4:     	ldr	x8, [x28]
100bb64f8:     	add	x8, x8, #0x1
100bb64fc:     	str	x8, [x28]
100bb6500:     	b	0x100bb6514 <_impl_backend$services$image_derivative_cache$$$function__2_collect_cached_derivatives+0x1528>
100bb6504:     	ldr	x0, [sp, #0x88]
100bb6508:     	mov	x1, x27
100bb650c:     	bl	0x102443930 <_MAKE_TRACEBACK>
100bb6510:     	mov	x21, x0
100bb6514:     	ldr	x0, [sp, #0x200]
100bb6518:     	cbz	x0, 0x100bb6538 <_impl_backend$services$image_derivative_cache$$$function__2_collect_cached_derivatives+0x154c>
100bb651c:     	ldr	x8, [x0]
100bb6520:     	subs	x8, x8, #0x1
100bb6524:     	str	x8, [x0]
100bb6528:     	b.ne	0x100bb6538 <_impl_backend$services$image_derivative_cache$$$function__2_collect_cached_derivatives+0x154c>
100bb652c:     	ldr	x8, [x0, #0x8]
100bb6530:     	ldr	x8, [x8, #0x30]
100bb6534:     	blr	x8
100bb6538:     	str	x21, [sp, #0x200]
100bb653c:     	add	x1, sp, #0x1f0
100bb6540:     	mov	x0, x24
100bb6544:     	bl	0x100bb9248 <_PUBLISH_CURRENT_EXCEPTION>
100bb6548:     	ldr	x8, [x24, #0x140]
100bb654c:     	ldr	x1, [x8, #0x8]
100bb6550:     	adrp	x8, 0x102616000 <__MergedGlobals.127+0xaa0>
100bb6554:     	ldr	x2, [x8, #0x8e8]
100bb6558:     	mov	x0, x24
100bb655c:     	bl	0x100bb9388 <_EXCEPTION_MATCH_BOOL>
100bb6560:     	cbz	w0, 0x100bb6590 <_impl_backend$services$image_derivative_cache$$$function__2_collect_cached_derivatives+0x15a4>
100bb6564:     	cmn	w0, #0x1
100bb6568:     	b.ne	0x100bb65c4 <_impl_backend$services$image_derivative_cache$$$function__2_collect_cached_derivatives+0x15d8>
100bb656c:     	ldr	q0, [x24, #0x60]
100bb6570:     	str	q0, [sp, #0x250]
100bb6574:     	ldr	x8, [x24, #0x70]
100bb6578:     	str	x8, [sp, #0x260]
100bb657c:     	stp	xzr, xzr, [x24, #0x68]
100bb6580:     	str	xzr, [x24, #0x60]
100bb6584:     	mov	w21, #0x1e              ; =30
100bb6588:     	ldr	x25, [sp, #0x88]
100bb658c:     	b	0x100bb671c <_impl_backend$services$image_derivative_cache$$$function__2_collect_cached_derivatives+0x1730>
100bb6590:     	add	x1, sp, #0x250
100bb6594:     	mov	x0, x24
100bb6598:     	bl	0x10241475c <_RERAISE_EXCEPTION>
100bb659c:     	tbz	w0, #0x0, 0x100bb7988 <_impl_backend$services$image_derivative_cache$$$function__2_collect_cached_derivatives+0x299c>
100bb65a0:     	mov	w21, #0x0               ; =0
100bb65a4:     	ldr	x8, [sp, #0x260]
100bb65a8:     	cbz	x8, 0x100bb65bc <_impl_backend$services$image_derivative_cache$$$function__2_collect_cached_derivatives+0x15d0>
100bb65ac:     	ldr	x9, [x8, #0x18]
100bb65b0:     	ldr	x10, [sp, #0x88]
100bb65b4:     	cmp	x9, x10
100bb65b8:     	b.eq	0x100bb670c <_impl_backend$services$image_derivative_cache$$$function__2_collect_cached_derivatives+0x1720>
100bb65bc:     	ldr	x25, [sp, #0x88]
100bb65c0:     	b	0x100bb6718 <_impl_backend$services$image_derivative_cache$$$function__2_collect_cached_derivatives+0x172c>
100bb65c4:     	ldr	x0, [x24, #0x140]
100bb65c8:     	str	x23, [x24, #0x140]
100bb65cc:     	cbz	x0, 0x100bb65ec <_impl_backend$services$image_derivative_cache$$$function__2_collect_cached_derivatives+0x1600>
100bb65d0:     	ldr	x8, [x0]
100bb65d4:     	subs	x8, x8, #0x1
100bb65d8:     	str	x8, [x0]
100bb65dc:     	b.ne	0x100bb65ec <_impl_backend$services$image_derivative_cache$$$function__2_collect_cached_derivatives+0x1600>
100bb65e0:     	ldr	x8, [x0, #0x8]
100bb65e4:     	ldr	x8, [x8, #0x30]
100bb65e8:     	blr	x8
100bb65ec:     	ldr	x28, [sp, #0x98]
100bb65f0:     	mov	w8, #0x20               ; =32
100bb65f4:     	ldr	x9, [sp, #0x88]
100bb65f8:     	str	w8, [x9, #0x28]
100bb65fc:     	ldr	x0, [sp, #0xe0]
100bb6600:     	ldr	x1, [sp, #0xb0]
100bb6604:     	bl	0x102569fa0 <_CALL_FUNCTION_NO_ARGS>
100bb6608:     	str	x0, [sp, #0x98]
100bb660c:     	cbz	x0, 0x100bb66d8 <_impl_backend$services$image_derivative_cache$$$function__2_collect_cached_derivatives+0x16ec>
100bb6610:     	cbz	x28, 0x100bb6634 <_impl_backend$services$image_derivative_cache$$$function__2_collect_cached_derivatives+0x1648>
100bb6614:     	ldr	x8, [x28]
100bb6618:     	subs	x8, x8, #0x1
100bb661c:     	str	x8, [x28]
100bb6620:     	b.ne	0x100bb6634 <_impl_backend$services$image_derivative_cache$$$function__2_collect_cached_derivatives+0x1648>
100bb6624:     	ldr	x8, [x28, #0x8]
100bb6628:     	ldr	x8, [x8, #0x30]
100bb662c:     	mov	x0, x28
100bb6630:     	blr	x8
100bb6634:     	ldr	x0, [sp, #0x98]
100bb6638:     	bl	0x100bb94bc <_CHECK_IF_TRUE>
100bb663c:     	cbz	w0, 0x100bb7374 <_impl_backend$services$image_derivative_cache$$$function__2_collect_cached_derivatives+0x2388>
100bb6640:     	cmn	w0, #0x1
100bb6644:     	b.eq	0x100bb66ac <_impl_backend$services$image_derivative_cache$$$function__2_collect_cached_derivatives+0x16c0>
100bb6648:     	bl	0x100bb9000 <_module_var_accessor_backend$services$image_derivative_cache$_stamp>
100bb664c:     	cbz	x0, 0x100bb7ba4 <_impl_backend$services$image_derivative_cache$$$function__2_collect_cached_derivatives+0x2bb8>
100bb6650:     	mov	x1, x0
100bb6654:     	mov	w8, #0x21               ; =33
100bb6658:     	ldr	x9, [sp, #0x88]
100bb665c:     	str	w8, [x9, #0x28]
100bb6660:     	ldp	x0, x2, [sp, #0xe0]
100bb6664:     	bl	0x10256a528 <_CALL_FUNCTION_WITH_SINGLE_ARG>
100bb6668:     	cbz	x0, 0x100bb66ac <_impl_backend$services$image_derivative_cache$$$function__2_collect_cached_derivatives+0x16c0>
100bb666c:     	mov	x21, x0
100bb6670:     	mov	x1, x22
100bb6674:     	bl	0x1025898b4 <_RICH_COMPARE_NE_NBOOL_OBJECT_OBJECT>
100bb6678:     	mov	x23, x0
100bb667c:     	ldr	x8, [x21]
100bb6680:     	subs	x8, x8, #0x1
100bb6684:     	str	x8, [x21]
100bb6688:     	b.ne	0x100bb669c <_impl_backend$services$image_derivative_cache$$$function__2_collect_cached_derivatives+0x16b0>
100bb668c:     	ldr	x8, [x21, #0x8]
100bb6690:     	ldr	x8, [x8, #0x30]
100bb6694:     	mov	x0, x21
100bb6698:     	blr	x8
100bb669c:     	cmp	w23, #0x1
100bb66a0:     	b.eq	0x100bb7374 <_impl_backend$services$image_derivative_cache$$$function__2_collect_cached_derivatives+0x2388>
100bb66a4:     	cmn	w23, #0x1
100bb66a8:     	b.ne	0x100bb6d48 <_impl_backend$services$image_derivative_cache$$$function__2_collect_cached_derivatives+0x1d5c>
100bb66ac:     	mov	x26, #0x0               ; =0
100bb66b0:     	mov	x27, #0x0               ; =0
100bb66b4:     	ldr	x24, [sp, #0xe0]
100bb66b8:     	ldr	q0, [x24, #0x60]
100bb66bc:     	str	q0, [sp, #0x250]
100bb66c0:     	ldr	x8, [x24, #0x70]
100bb66c4:     	str	x8, [sp, #0x260]
100bb66c8:     	stp	xzr, xzr, [x24, #0x68]
100bb66cc:     	str	xzr, [x24, #0x60]
100bb66d0:     	mov	w21, #0x21              ; =33
100bb66d4:     	b	0x100bb6704 <_impl_backend$services$image_derivative_cache$$$function__2_collect_cached_derivatives+0x1718>
100bb66d8:     	mov	x26, #0x0               ; =0
100bb66dc:     	mov	x27, #0x0               ; =0
100bb66e0:     	ldr	x24, [sp, #0xe0]
100bb66e4:     	ldr	q0, [x24, #0x60]
100bb66e8:     	str	q0, [sp, #0x250]
100bb66ec:     	ldr	x8, [x24, #0x70]
100bb66f0:     	str	x8, [sp, #0x260]
100bb66f4:     	stp	xzr, xzr, [x24, #0x68]
100bb66f8:     	str	xzr, [x24, #0x60]
100bb66fc:     	mov	w21, #0x20              ; =32
100bb6700:     	str	x28, [sp, #0x98]
100bb6704:     	ldp	x23, x25, [sp, #0x80]
100bb6708:     	b	0x100bb677c <_impl_backend$services$image_derivative_cache$$$function__2_collect_cached_derivatives+0x1790>
100bb670c:     	ldr	w8, [x8, #0x24]
100bb6710:     	ldr	x25, [sp, #0x88]
100bb6714:     	str	w8, [x25, #0x28]
100bb6718:     	ldr	x24, [sp, #0xe0]
100bb671c:     	ldr	q0, [sp, #0x250]
100bb6720:     	stur	q0, [x29, #-0xc0]
100bb6724:     	ldr	x8, [sp, #0x260]
100bb6728:     	stur	x8, [x29, #-0xb0]
100bb672c:     	str	xzr, [sp, #0x260]
100bb6730:     	str	xzr, [sp, #0x250]
100bb6734:     	str	xzr, [sp, #0x258]
100bb6738:     	ldr	x0, [x24, #0x140]
100bb673c:     	str	x23, [x24, #0x140]
100bb6740:     	ldr	x23, [sp, #0x80]
100bb6744:     	cbz	x0, 0x100bb6764 <_impl_backend$services$image_derivative_cache$$$function__2_collect_cached_derivatives+0x1778>
100bb6748:     	ldr	x8, [x0]
100bb674c:     	subs	x8, x8, #0x1
100bb6750:     	str	x8, [x0]
100bb6754:     	b.ne	0x100bb6764 <_impl_backend$services$image_derivative_cache$$$function__2_collect_cached_derivatives+0x1778>
100bb6758:     	ldr	x8, [x0, #0x8]
100bb675c:     	ldr	x8, [x8, #0x30]
100bb6760:     	blr	x8
100bb6764:     	mov	x26, #0x0               ; =0
100bb6768:     	mov	x27, #0x0               ; =0
100bb676c:     	ldur	q0, [x29, #-0xc0]
100bb6770:     	str	q0, [sp, #0x250]
100bb6774:     	ldur	x8, [x29, #-0xb0]
100bb6778:     	str	x8, [sp, #0x260]
100bb677c:     	ldr	x9, [sp, #0xc0]
100bb6780:     	ldr	q0, [sp, #0x250]
100bb6784:     	str	q0, [sp, #0x150]
100bb6788:     	ldr	x8, [sp, #0x260]
100bb678c:     	str	x8, [sp, #0x160]
100bb6790:     	str	xzr, [sp, #0x260]
100bb6794:     	str	xzr, [sp, #0x250]
100bb6798:     	str	xzr, [sp, #0x258]
100bb679c:     	ldr	x19, [x24, #0x140]
100bb67a0:     	cbz	x19, 0x100bb67b0 <_impl_backend$services$image_derivative_cache$$$function__2_collect_cached_derivatives+0x17c4>
100bb67a4:     	ldr	x8, [x19]
100bb67a8:     	add	x8, x8, #0x1
100bb67ac:     	str	x8, [x19]
100bb67b0:     	str	x9, [sp, #0xc0]
100bb67b4:     	ldr	x28, [sp, #0x160]
100bb67b8:     	cbz	x28, 0x100bb67e0 <_impl_backend$services$image_derivative_cache$$$function__2_collect_cached_derivatives+0x17f4>
100bb67bc:     	cbz	w21, 0x100bb6820 <_impl_backend$services$image_derivative_cache$$$function__2_collect_cached_derivatives+0x1834>
100bb67c0:     	mov	x0, x25
100bb67c4:     	mov	x1, x21
100bb67c8:     	bl	0x102443930 <_MAKE_TRACEBACK>
100bb67cc:     	str	x28, [x0, #0x10]
100bb67d0:     	ldr	x8, [x28]
100bb67d4:     	add	x8, x8, #0x1
100bb67d8:     	str	x8, [x28]
100bb67dc:     	b	0x100bb67ec <_impl_backend$services$image_derivative_cache$$$function__2_collect_cached_derivatives+0x1800>
100bb67e0:     	mov	x0, x25
100bb67e4:     	mov	x1, x21
100bb67e8:     	bl	0x102443930 <_MAKE_TRACEBACK>
100bb67ec:     	ldr	x8, [sp, #0x160]
100bb67f0:     	cbz	x8, 0x100bb681c <_impl_backend$services$image_derivative_cache$$$function__2_collect_cached_derivatives+0x1830>
100bb67f4:     	ldr	x9, [x8]
100bb67f8:     	subs	x9, x9, #0x1
100bb67fc:     	str	x9, [x8]
100bb6800:     	b.ne	0x100bb681c <_impl_backend$services$image_derivative_cache$$$function__2_collect_cached_derivatives+0x1830>
100bb6804:     	ldr	x9, [x8, #0x8]
100bb6808:     	ldr	x9, [x9, #0x30]
100bb680c:     	mov	x21, x0
100bb6810:     	mov	x0, x8
100bb6814:     	blr	x9
100bb6818:     	mov	x0, x21
100bb681c:     	str	x0, [sp, #0x160]
100bb6820:     	add	x1, sp, #0x150
100bb6824:     	mov	x0, x24
100bb6828:     	bl	0x100bb9248 <_PUBLISH_CURRENT_EXCEPTION>
100bb682c:     	ldr	x8, [x24, #0x140]
100bb6830:     	ldr	x1, [x8, #0x8]
100bb6834:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100bb6838:     	ldr	x8, [x8, #0xc0]
100bb683c:     	ldr	x2, [x8]
100bb6840:     	mov	x0, x24
100bb6844:     	bl	0x100bb9388 <_EXCEPTION_MATCH_BOOL>
100bb6848:     	str	w0, [sp, #0x70]
100bb684c:     	cbz	w0, 0x100bb68f0 <_impl_backend$services$image_derivative_cache$$$function__2_collect_cached_derivatives+0x1904>
100bb6850:     	ldr	x8, [x24, #0x140]
100bb6854:     	ldr	x9, [x8, #0x8]
100bb6858:     	ldr	x10, [x8, #0x28]
100bb685c:     	adrp	x21, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100bb6860:     	ldr	x21, [x21, #0x388]
100bb6864:     	cmp	x10, #0x0
100bb6868:     	csel	x10, x21, x10, eq
100bb686c:     	mov	w11, #0x13              ; =19
100bb6870:     	str	w11, [x25, #0x28]
100bb6874:     	stp	x9, x8, [x29, #-0x100]
100bb6878:     	stur	x10, [x29, #-0xf0]
100bb687c:     	sub	x2, x29, #0x100
100bb6880:     	mov	x0, x24
100bb6884:     	mov	x1, x23
100bb6888:     	bl	0x10256b2c0 <_CALL_FUNCTION_WITH_ARGS3>
100bb688c:     	cbz	x0, 0x100bb692c <_impl_backend$services$image_derivative_cache$$$function__2_collect_cached_derivatives+0x1940>
100bb6890:     	mov	x28, x0
100bb6894:     	bl	0x100bb94bc <_CHECK_IF_TRUE>
100bb6898:     	mov	x23, x0
100bb689c:     	ldr	x8, [x28]
100bb68a0:     	subs	x8, x8, #0x1
100bb68a4:     	str	x8, [x28]
100bb68a8:     	b.ne	0x100bb68bc <_impl_backend$services$image_derivative_cache$$$function__2_collect_cached_derivatives+0x18d0>
100bb68ac:     	ldr	x8, [x28, #0x8]
100bb68b0:     	ldr	x8, [x8, #0x30]
100bb68b4:     	mov	x0, x28
100bb68b8:     	blr	x8
100bb68bc:     	cbz	w23, 0x100bb6af4 <_impl_backend$services$image_derivative_cache$$$function__2_collect_cached_derivatives+0x1b08>
100bb68c0:     	cmn	w23, #0x1
100bb68c4:     	b.ne	0x100bb6b14 <_impl_backend$services$image_derivative_cache$$$function__2_collect_cached_derivatives+0x1b28>
100bb68c8:     	ldr	x24, [sp, #0xe0]
100bb68cc:     	ldr	q0, [x24, #0x60]
100bb68d0:     	str	q0, [sp, #0x250]
100bb68d4:     	ldr	x8, [x24, #0x70]
100bb68d8:     	str	x8, [sp, #0x260]
100bb68dc:     	stp	xzr, xzr, [x24, #0x68]
100bb68e0:     	str	xzr, [x24, #0x60]
100bb68e4:     	mov	w1, #0x13               ; =19
100bb68e8:     	ldr	x23, [sp, #0x80]
100bb68ec:     	b	0x100bb6948 <_impl_backend$services$image_derivative_cache$$$function__2_collect_cached_derivatives+0x195c>
100bb68f0:     	add	x1, sp, #0x250
100bb68f4:     	mov	x0, x24
100bb68f8:     	bl	0x10241475c <_RERAISE_EXCEPTION>
100bb68fc:     	tbz	w0, #0x0, 0x100bb6b04 <_impl_backend$services$image_derivative_cache$$$function__2_collect_cached_derivatives+0x1b18>
100bb6900:     	mov	w1, #0x0                ; =0
100bb6904:     	ldr	x8, [sp, #0x260]
100bb6908:     	cbz	x8, 0x100bb6920 <_impl_backend$services$image_derivative_cache$$$function__2_collect_cached_derivatives+0x1934>
100bb690c:     	ldr	x9, [x8, #0x18]
100bb6910:     	cmp	x9, x25
100bb6914:     	b.ne	0x100bb6920 <_impl_backend$services$image_derivative_cache$$$function__2_collect_cached_derivatives+0x1934>
100bb6918:     	ldr	w8, [x8, #0x24]
100bb691c:     	str	w8, [x25, #0x28]
100bb6920:     	ldr	x23, [sp, #0x80]
100bb6924:     	ldr	x24, [sp, #0xe0]
100bb6928:     	b	0x100bb6948 <_impl_backend$services$image_derivative_cache$$$function__2_collect_cached_derivatives+0x195c>
100bb692c:     	ldr	q0, [x24, #0x60]
100bb6930:     	str	q0, [sp, #0x250]
100bb6934:     	ldr	x8, [x24, #0x70]
100bb6938:     	str	x8, [sp, #0x260]
100bb693c:     	stp	xzr, xzr, [x24, #0x68]
100bb6940:     	str	xzr, [x24, #0x60]
100bb6944:     	mov	w1, #0x13               ; =19
100bb6948:     	ldr	w28, [sp, #0x70]
100bb694c:     	ldr	q0, [sp, #0x250]
100bb6950:     	stur	q0, [x29, #-0x100]
100bb6954:     	ldr	x8, [sp, #0x260]
100bb6958:     	stur	x8, [x29, #-0xf0]
100bb695c:     	str	xzr, [sp, #0x260]
100bb6960:     	str	xzr, [sp, #0x250]
100bb6964:     	str	xzr, [sp, #0x258]
100bb6968:     	ldr	x0, [x24, #0x140]
100bb696c:     	str	x19, [x24, #0x140]
100bb6970:     	ldr	x19, [sp, #0x78]
100bb6974:     	cbz	x0, 0x100bb699c <_impl_backend$services$image_derivative_cache$$$function__2_collect_cached_derivatives+0x19b0>
100bb6978:     	ldr	x8, [x0]
100bb697c:     	subs	x8, x8, #0x1
100bb6980:     	str	x8, [x0]
100bb6984:     	b.ne	0x100bb699c <_impl_backend$services$image_derivative_cache$$$function__2_collect_cached_derivatives+0x19b0>
100bb6988:     	ldr	x8, [x0, #0x8]
100bb698c:     	ldr	x8, [x8, #0x30]
100bb6990:     	mov	x21, x1
100bb6994:     	blr	x8
100bb6998:     	mov	x1, x21
100bb699c:     	ldur	q0, [x29, #-0x100]
100bb69a0:     	str	q0, [sp, #0x130]
100bb69a4:     	ldur	x8, [x29, #-0xf0]
100bb69a8:     	str	x8, [sp, #0x140]
100bb69ac:     	str	xzr, [sp, #0x260]
100bb69b0:     	str	xzr, [sp, #0x250]
100bb69b4:     	str	xzr, [sp, #0x258]
100bb69b8:     	cbz	w28, 0x100bb6aa8 <_impl_backend$services$image_derivative_cache$$$function__2_collect_cached_derivatives+0x1abc>
100bb69bc:     	ldur	q0, [x29, #-0x100]
100bb69c0:     	str	q0, [sp, #0x250]
100bb69c4:     	ldur	x8, [x29, #-0xf0]
100bb69c8:     	str	x8, [sp, #0x260]
100bb69cc:     	ldr	x0, [sp, #0x90]
100bb69d0:     	ldr	q0, [sp, #0x250]
100bb69d4:     	str	q0, [sp, #0x110]
100bb69d8:     	ldr	x8, [sp, #0x260]
100bb69dc:     	str	x8, [sp, #0x120]
100bb69e0:     	str	xzr, [sp, #0x260]
100bb69e4:     	str	xzr, [sp, #0x250]
100bb69e8:     	str	xzr, [sp, #0x258]
100bb69ec:     	ldr	x8, [x19]
100bb69f0:     	subs	x8, x8, #0x1
100bb69f4:     	str	x8, [x19]
100bb69f8:     	ldr	x9, [sp, #0xb8]
100bb69fc:     	ldr	x10, [sp, #0xa8]
100bb6a00:     	b.ne	0x100bb6a2c <_impl_backend$services$image_derivative_cache$$$function__2_collect_cached_derivatives+0x1a40>
100bb6a04:     	ldr	x8, [x19, #0x8]
100bb6a08:     	ldr	x8, [x8, #0x30]
100bb6a0c:     	mov	x21, x0
100bb6a10:     	mov	x0, x19
100bb6a14:     	mov	x19, x1
100bb6a18:     	blr	x8
100bb6a1c:     	mov	x1, x19
100bb6a20:     	mov	x0, x21
100bb6a24:     	ldr	x10, [sp, #0xa8]
100bb6a28:     	ldr	x9, [sp, #0xb8]
100bb6a2c:     	cbz	x0, 0x100bb6a5c <_impl_backend$services$image_derivative_cache$$$function__2_collect_cached_derivatives+0x1a70>
100bb6a30:     	ldr	x8, [x0]
100bb6a34:     	subs	x8, x8, #0x1
100bb6a38:     	str	x8, [x0]
100bb6a3c:     	b.ne	0x100bb6a5c <_impl_backend$services$image_derivative_cache$$$function__2_collect_cached_derivatives+0x1a70>
100bb6a40:     	ldr	x8, [x0, #0x8]
100bb6a44:     	ldr	x8, [x8, #0x30]
100bb6a48:     	mov	x19, x1
100bb6a4c:     	blr	x8
100bb6a50:     	mov	x1, x19
100bb6a54:     	ldr	x10, [sp, #0xa8]
100bb6a58:     	ldr	x9, [sp, #0xb8]
100bb6a5c:     	cbz	x23, 0x100bb6a9c <_impl_backend$services$image_derivative_cache$$$function__2_collect_cached_derivatives+0x1ab0>
100bb6a60:     	ldr	x8, [x23]
100bb6a64:     	subs	x8, x8, #0x1
100bb6a68:     	str	x8, [x23]
100bb6a6c:     	ldr	x13, [sp, #0xc0]
100bb6a70:     	b.ne	0x100bb6a94 <_impl_backend$services$image_derivative_cache$$$function__2_collect_cached_derivatives+0x1aa8>
100bb6a74:     	ldr	x8, [x23, #0x8]
100bb6a78:     	ldr	x8, [x8, #0x30]
100bb6a7c:     	mov	x0, x23
100bb6a80:     	mov	x19, x1
100bb6a84:     	blr	x8
100bb6a88:     	mov	x1, x19
100bb6a8c:     	ldp	x9, x13, [sp, #0xb8]
100bb6a90:     	ldr	x10, [sp, #0xa8]
100bb6a94:     	ldp	x11, x12, [sp, #0x98]
100bb6a98:     	b	0x100bb5e9c <_impl_backend$services$image_derivative_cache$$$function__2_collect_cached_derivatives+0xeb0>
100bb6a9c:     	ldp	x11, x12, [sp, #0x98]
100bb6aa0:     	ldr	x13, [sp, #0xc0]
100bb6aa4:     	b	0x100bb5e9c <_impl_backend$services$image_derivative_cache$$$function__2_collect_cached_derivatives+0xeb0>
100bb6aa8:     	mov	x21, x1
100bb6aac:     	mov	w8, #0x13               ; =19
100bb6ab0:     	str	w8, [x25, #0x28]
100bb6ab4:     	adrp	x8, 0x102616000 <__MergedGlobals.127+0xaa0>
100bb6ab8:     	ldr	x2, [x8, #0x898]
100bb6abc:     	mov	x0, x24
100bb6ac0:     	mov	x1, x23
100bb6ac4:     	bl	0x102570d5c <_CALL_FUNCTION_WITH_POS_ARGS3>
100bb6ac8:     	cbz	x0, 0x100bb6b98 <_impl_backend$services$image_derivative_cache$$$function__2_collect_cached_derivatives+0x1bac>
100bb6acc:     	ldr	x8, [x0]
100bb6ad0:     	subs	x8, x8, #0x1
100bb6ad4:     	str	x8, [x0]
100bb6ad8:     	mov	x1, x21
100bb6adc:     	b.ne	0x100bb69bc <_impl_backend$services$image_derivative_cache$$$function__2_collect_cached_derivatives+0x19d0>
100bb6ae0:     	ldr	x8, [x0, #0x8]
100bb6ae4:     	ldr	x8, [x8, #0x30]
100bb6ae8:     	blr	x8
100bb6aec:     	mov	x1, x21
100bb6af0:     	b	0x100bb69bc <_impl_backend$services$image_derivative_cache$$$function__2_collect_cached_derivatives+0x19d0>
100bb6af4:     	add	x1, sp, #0x250
100bb6af8:     	ldr	x0, [sp, #0xe0]
100bb6afc:     	bl	0x10241475c <_RERAISE_EXCEPTION>
100bb6b00:     	tbnz	w0, #0x0, 0x100bb6900 <_impl_backend$services$image_derivative_cache$$$function__2_collect_cached_derivatives+0x1914>
100bb6b04:     	mov	w1, #0x13               ; =19
100bb6b08:     	ldr	x8, [sp, #0x260]
100bb6b0c:     	cbnz	x8, 0x100bb690c <_impl_backend$services$image_derivative_cache$$$function__2_collect_cached_derivatives+0x1920>
100bb6b10:     	b	0x100bb6920 <_impl_backend$services$image_derivative_cache$$$function__2_collect_cached_derivatives+0x1934>
100bb6b14:     	ldr	x8, [sp, #0xe0]
100bb6b18:     	ldr	x0, [x8, #0x140]
100bb6b1c:     	str	x19, [x8, #0x140]
100bb6b20:     	cbz	x0, 0x100bb6b40 <_impl_backend$services$image_derivative_cache$$$function__2_collect_cached_derivatives+0x1b54>
100bb6b24:     	ldr	x8, [x0]
100bb6b28:     	subs	x8, x8, #0x1
100bb6b2c:     	str	x8, [x0]
100bb6b30:     	b.ne	0x100bb6b40 <_impl_backend$services$image_derivative_cache$$$function__2_collect_cached_derivatives+0x1b54>
100bb6b34:     	ldr	x8, [x0, #0x8]
100bb6b38:     	ldr	x8, [x8, #0x30]
100bb6b3c:     	blr	x8
100bb6b40:     	ldr	x8, [sp, #0xe0]
100bb6b44:     	ldr	x0, [x8, #0x38]
100bb6b48:     	bl	0x100bb4934 <_popFrameStack>
100bb6b4c:     	ldr	x9, [sp, #0x78]
100bb6b50:     	ldr	x8, [x9]
100bb6b54:     	subs	x8, x8, #0x1
100bb6b58:     	str	x8, [x9]
100bb6b5c:     	b.eq	0x100bb6bbc <_impl_backend$services$image_derivative_cache$$$function__2_collect_cached_derivatives+0x1bd0>
100bb6b60:     	ldr	x9, [sp, #0x90]
100bb6b64:     	ldr	x8, [x9]
100bb6b68:     	subs	x8, x8, #0x1
100bb6b6c:     	str	x8, [x9]
100bb6b70:     	b.eq	0x100bb6be0 <_impl_backend$services$image_derivative_cache$$$function__2_collect_cached_derivatives+0x1bf4>
100bb6b74:     	ldr	x9, [sp, #0x80]
100bb6b78:     	ldr	x8, [x9]
100bb6b7c:     	subs	x8, x8, #0x1
100bb6b80:     	str	x8, [x9]
100bb6b84:     	b.eq	0x100bb6c04 <_impl_backend$services$image_derivative_cache$$$function__2_collect_cached_derivatives+0x1c18>
100bb6b88:     	ldr	x8, [x21]
100bb6b8c:     	add	x8, x8, #0x1
100bb6b90:     	str	x8, [x21]
100bb6b94:     	b	0x100bb7408 <_impl_backend$services$image_derivative_cache$$$function__2_collect_cached_derivatives+0x241c>
100bb6b98:     	ldr	q0, [x24, #0x60]
100bb6b9c:     	str	q0, [sp, #0x250]
100bb6ba0:     	ldr	x8, [x24, #0x70]
100bb6ba4:     	str	x8, [sp, #0x260]
100bb6ba8:     	stp	xzr, xzr, [x24, #0x68]
100bb6bac:     	str	xzr, [x24, #0x60]
100bb6bb0:     	add	x0, sp, #0x130
100bb6bb4:     	bl	0x100bb957c <_RELEASE_ERROR_OCCURRED_STATE>
100bb6bb8:     	b	0x100bb60c8 <_impl_backend$services$image_derivative_cache$$$function__2_collect_cached_derivatives+0x10dc>
100bb6bbc:     	ldr	x0, [sp, #0x78]
100bb6bc0:     	ldr	x8, [x0, #0x8]
100bb6bc4:     	ldr	x8, [x8, #0x30]
100bb6bc8:     	blr	x8
100bb6bcc:     	ldr	x9, [sp, #0x90]
100bb6bd0:     	ldr	x8, [x9]
100bb6bd4:     	subs	x8, x8, #0x1
100bb6bd8:     	str	x8, [x9]
100bb6bdc:     	b.ne	0x100bb6b74 <_impl_backend$services$image_derivative_cache$$$function__2_collect_cached_derivatives+0x1b88>
100bb6be0:     	ldr	x0, [sp, #0x90]
100bb6be4:     	ldr	x8, [x0, #0x8]
100bb6be8:     	ldr	x8, [x8, #0x30]
100bb6bec:     	blr	x8
100bb6bf0:     	ldr	x9, [sp, #0x80]
100bb6bf4:     	ldr	x8, [x9]
100bb6bf8:     	subs	x8, x8, #0x1
100bb6bfc:     	str	x8, [x9]
100bb6c00:     	b.ne	0x100bb6b88 <_impl_backend$services$image_derivative_cache$$$function__2_collect_cached_derivatives+0x1b9c>
100bb6c04:     	ldr	x0, [sp, #0x80]
100bb6c08:     	ldr	x8, [x0, #0x8]
100bb6c0c:     	ldr	x8, [x8, #0x30]
100bb6c10:     	blr	x8
100bb6c14:     	b	0x100bb6b88 <_impl_backend$services$image_derivative_cache$$$function__2_collect_cached_derivatives+0x1b9c>
100bb6c18:     	ldr	x8, [x23, #0x8]
100bb6c1c:     	ldr	x8, [x8, #0x30]
100bb6c20:     	mov	x0, x23
100bb6c24:     	blr	x8
100bb6c28:     	ldr	x9, [sp, #0xa0]
100bb6c2c:     	ldr	x8, [x9]
100bb6c30:     	subs	x8, x8, #0x1
100bb6c34:     	str	x8, [x9]
100bb6c38:     	b.ne	0x100bb5c70 <_impl_backend$services$image_derivative_cache$$$function__2_collect_cached_derivatives+0xc84>
100bb6c3c:     	ldr	x0, [sp, #0xa0]
100bb6c40:     	ldr	x8, [x0, #0x8]
100bb6c44:     	ldr	x8, [x8, #0x30]
100bb6c48:     	blr	x8
100bb6c4c:     	ldr	x8, [x21]
100bb6c50:     	subs	x8, x8, #0x1
100bb6c54:     	str	x8, [x21]
100bb6c58:     	b.ne	0x100bb5c80 <_impl_backend$services$image_derivative_cache$$$function__2_collect_cached_derivatives+0xc94>
100bb6c5c:     	ldr	x8, [x21, #0x8]
100bb6c60:     	ldr	x8, [x8, #0x30]
100bb6c64:     	mov	x0, x21
100bb6c68:     	blr	x8
100bb6c6c:     	cbnz	x20, 0x100bb5c84 <_impl_backend$services$image_derivative_cache$$$function__2_collect_cached_derivatives+0xc98>
100bb6c70:     	adrp	x8, 0x102616000 <__MergedGlobals.127+0xaa0>
100bb6c74:     	ldr	x2, [x8, #0x8a0]
100bb6c78:     	add	x1, sp, #0x250
100bb6c7c:     	ldr	x0, [sp, #0xe0]
100bb6c80:     	bl	0x10240f32c <_FORMAT_UNBOUND_LOCAL_ERROR>
100bb6c84:     	ldr	x8, [sp, #0x250]
100bb6c88:     	adrp	x9, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100bb6c8c:     	ldr	x9, [x9, #0x388]
100bb6c90:     	cmp	x8, x9
100bb6c94:     	b.eq	0x100bb6cb4 <_impl_backend$services$image_derivative_cache$$$function__2_collect_cached_derivatives+0x1cc8>
100bb6c98:     	cbz	x8, 0x100bb6cb4 <_impl_backend$services$image_derivative_cache$$$function__2_collect_cached_derivatives+0x1cc8>
100bb6c9c:     	add	x8, sp, #0x250
100bb6ca0:     	add	x1, sp, #0x250
100bb6ca4:     	orr	x2, x8, #0x8
100bb6ca8:     	add	x3, x8, #0x10
100bb6cac:     	ldr	x0, [sp, #0xe0]
100bb6cb0:     	bl	0x10240f500 <_Nuitka_Err_NormalizeException>
100bb6cb4:     	ldr	x1, [sp, #0x258]
100bb6cb8:     	ldr	x24, [sp, #0xe0]
100bb6cbc:     	ldr	x0, [x24, #0x140]
100bb6cc0:     	bl	0x100bb9614 <_CHAIN_EXCEPTION>
100bb6cc4:     	mov	x9, #0x0                ; =0
100bb6cc8:     	str	xzr, [sp, #0x98]
100bb6ccc:     	mov	x20, #0x0               ; =0
100bb6cd0:     	mov	w27, #0x18              ; =24
100bb6cd4:     	b	0x100bb64a0 <_impl_backend$services$image_derivative_cache$$$function__2_collect_cached_derivatives+0x14b4>
100bb6cd8:     	mov	w8, #0x16               ; =22
100bb6cdc:     	ldr	x9, [sp, #0x88]
100bb6ce0:     	str	w8, [x9, #0x28]
100bb6ce4:     	adrp	x8, 0x102616000 <__MergedGlobals.127+0xaa0>
100bb6ce8:     	ldr	x2, [x8, #0x898]
100bb6cec:     	ldr	x0, [sp, #0xe0]
100bb6cf0:     	mov	x1, x21
100bb6cf4:     	bl	0x102570d5c <_CALL_FUNCTION_WITH_POS_ARGS3>
100bb6cf8:     	cbz	x0, 0x100bb6f10 <_impl_backend$services$image_derivative_cache$$$function__2_collect_cached_derivatives+0x1f24>
100bb6cfc:     	ldr	x8, [x0]
100bb6d00:     	subs	x8, x8, #0x1
100bb6d04:     	str	x8, [x0]
100bb6d08:     	b.ne	0x100bb63e8 <_impl_backend$services$image_derivative_cache$$$function__2_collect_cached_derivatives+0x13fc>
100bb6d0c:     	ldr	x8, [x0, #0x8]
100bb6d10:     	ldr	x8, [x8, #0x30]
100bb6d14:     	blr	x8
100bb6d18:     	b	0x100bb63e8 <_impl_backend$services$image_derivative_cache$$$function__2_collect_cached_derivatives+0x13fc>
100bb6d1c:     	mov	x9, #0x0                ; =0
100bb6d20:     	str	xzr, [sp, #0x98]
100bb6d24:     	ldr	x24, [sp, #0xe0]
100bb6d28:     	ldr	q0, [x24, #0x60]
100bb6d2c:     	str	q0, [sp, #0x250]
100bb6d30:     	ldr	x8, [x24, #0x70]
100bb6d34:     	str	x8, [sp, #0x260]
100bb6d38:     	stp	xzr, xzr, [x24, #0x68]
100bb6d3c:     	str	xzr, [x24, #0x60]
100bb6d40:     	mov	w27, #0x18              ; =24
100bb6d44:     	b	0x100bb64a0 <_impl_backend$services$image_derivative_cache$$$function__2_collect_cached_derivatives+0x14b4>
100bb6d48:     	adrp	x8, 0x102616000 <__MergedGlobals.127+0xaa0>
100bb6d4c:     	ldr	x0, [x8, #0x8b0]
100bb6d50:     	bl	0x100bb469c <_MAKE_ITERATOR_INFALLIBLE>
100bb6d54:     	mov	x23, x0
100bb6d58:     	ldr	x0, [sp, #0xe0]
100bb6d5c:     	mov	x1, #0x0                ; =0
100bb6d60:     	bl	0x102411438 <_MAKE_LIST_EMPTY>
100bb6d64:     	mov	x25, x0
100bb6d68:     	ldr	x8, [sp, #0xd8]
100bb6d6c:     	cbz	x8, 0x100bb6f3c <_impl_backend$services$image_derivative_cache$$$function__2_collect_cached_derivatives+0x1f50>
100bb6d70:     	mov	x27, #0x0               ; =0
100bb6d74:     	mov	w19, #0x23              ; =35
100bb6d78:     	ldr	x8, [x23, #0x8]
100bb6d7c:     	ldr	x8, [x8, #0xe0]
100bb6d80:     	mov	x0, x23
100bb6d84:     	blr	x8
100bb6d88:     	cbz	x0, 0x100bb7130 <_impl_backend$services$image_derivative_cache$$$function__2_collect_cached_derivatives+0x2144>
100bb6d8c:     	mov	x21, x0
100bb6d90:     	cbz	x27, 0x100bb6de4 <_impl_backend$services$image_derivative_cache$$$function__2_collect_cached_derivatives+0x1df8>
100bb6d94:     	ldr	x8, [x27]
100bb6d98:     	subs	x8, x8, #0x1
100bb6d9c:     	str	x8, [x27]
100bb6da0:     	b.ne	0x100bb6db4 <_impl_backend$services$image_derivative_cache$$$function__2_collect_cached_derivatives+0x1dc8>
100bb6da4:     	ldr	x8, [x27, #0x8]
100bb6da8:     	ldr	x8, [x8, #0x30]
100bb6dac:     	mov	x0, x27
100bb6db0:     	blr	x8
100bb6db4:     	ldr	x8, [x21]
100bb6db8:     	add	x8, x8, #0x1
100bb6dbc:     	str	x8, [x21]
100bb6dc0:     	ldr	x8, [x27]
100bb6dc4:     	subs	x8, x8, #0x1
100bb6dc8:     	str	x8, [x27]
100bb6dcc:     	b.ne	0x100bb6df0 <_impl_backend$services$image_derivative_cache$$$function__2_collect_cached_derivatives+0x1e04>
100bb6dd0:     	ldr	x8, [x27, #0x8]
100bb6dd4:     	ldr	x8, [x8, #0x30]
100bb6dd8:     	mov	x0, x27
100bb6ddc:     	blr	x8
100bb6de0:     	b	0x100bb6df0 <_impl_backend$services$image_derivative_cache$$$function__2_collect_cached_derivatives+0x1e04>
100bb6de4:     	ldr	x8, [x21]
100bb6de8:     	add	x8, x8, #0x1
100bb6dec:     	str	x8, [x21]
100bb6df0:     	ldr	x0, [sp, #0xe0]
100bb6df4:     	ldr	x1, [sp, #0x98]
100bb6df8:     	mov	x2, x21
100bb6dfc:     	bl	0x100bb8d98 <_LOOKUP_SUBSCRIPT>
100bb6e00:     	cbz	x0, 0x100bb7174 <_impl_backend$services$image_derivative_cache$$$function__2_collect_cached_derivatives+0x2188>
100bb6e04:     	mov	x27, x0
100bb6e08:     	ldr	x8, [sp, #0x88]
100bb6e0c:     	str	w19, [x8, #0x28]
100bb6e10:     	ldp	x1, x0, [sp, #0xd8]
100bb6e14:     	mov	x2, x27
100bb6e18:     	bl	0x10256a528 <_CALL_FUNCTION_WITH_SINGLE_ARG>
100bb6e1c:     	mov	x28, x0
100bb6e20:     	ldr	x8, [x27]
100bb6e24:     	subs	x8, x8, #0x1
100bb6e28:     	str	x8, [x27]
100bb6e2c:     	b.ne	0x100bb6e40 <_impl_backend$services$image_derivative_cache$$$function__2_collect_cached_derivatives+0x1e54>
100bb6e30:     	ldr	x8, [x27, #0x8]
100bb6e34:     	ldr	x8, [x8, #0x30]
100bb6e38:     	mov	x0, x27
100bb6e3c:     	blr	x8
100bb6e40:     	cbz	x28, 0x100bb7174 <_impl_backend$services$image_derivative_cache$$$function__2_collect_cached_derivatives+0x2188>
100bb6e44:     	mov	x0, x25
100bb6e48:     	mov	x1, x28
100bb6e4c:     	bl	0x10241197c <_LIST_APPEND1>
100bb6e50:     	tbz	w0, #0x0, 0x100bb7174 <_impl_backend$services$image_derivative_cache$$$function__2_collect_cached_derivatives+0x2188>
100bb6e54:     	ldr	x0, [sp, #0xe0]
100bb6e58:     	bl	0x100bb4898 <_CONSIDER_THREADING>
100bb6e5c:     	mov	x27, x21
100bb6e60:     	tbnz	w0, #0x0, 0x100bb6d78 <_impl_backend$services$image_derivative_cache$$$function__2_collect_cached_derivatives+0x1d8c>
100bb6e64:     	b	0x100bb7174 <_impl_backend$services$image_derivative_cache$$$function__2_collect_cached_derivatives+0x2188>
100bb6e68:     	add	x1, sp, #0x250
100bb6e6c:     	mov	x0, x24
100bb6e70:     	mov	x2, x21
100bb6e74:     	bl	0x1024b5ac4 <_impl_backend$services$image_derivative_cache$$$function__2_collect_cached_derivatives.cold.2>
100bb6e78:     	b	0x100bb5e64 <_impl_backend$services$image_derivative_cache$$$function__2_collect_cached_derivatives+0xe78>
100bb6e7c:     	ldr	x8, [x23, #0x8]
100bb6e80:     	ldr	x8, [x8, #0xe0]
100bb6e84:     	mov	x0, x23
100bb6e88:     	blr	x8
100bb6e8c:     	mov	x21, x0
100bb6e90:     	cbz	x0, 0x100bb6fc0 <_impl_backend$services$image_derivative_cache$$$function__2_collect_cached_derivatives+0x1fd4>
100bb6e94:     	ldr	x8, [x21]
100bb6e98:     	add	x8, x8, #0x1
100bb6e9c:     	str	x8, [x21]
100bb6ea0:     	adrp	x8, 0x102616000 <__MergedGlobals.127+0xaa0>
100bb6ea4:     	ldr	x2, [x8, #0x8b8]
100bb6ea8:     	add	x1, sp, #0x250
100bb6eac:     	ldr	x0, [sp, #0xe0]
100bb6eb0:     	bl	0x10240f380 <_FORMAT_UNBOUND_CLOSURE_ERROR>
100bb6eb4:     	ldr	x8, [sp, #0x250]
100bb6eb8:     	adrp	x9, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100bb6ebc:     	ldr	x9, [x9, #0x388]
100bb6ec0:     	cmp	x8, x9
100bb6ec4:     	b.eq	0x100bb6ee4 <_impl_backend$services$image_derivative_cache$$$function__2_collect_cached_derivatives+0x1ef8>
100bb6ec8:     	cbz	x8, 0x100bb6ee4 <_impl_backend$services$image_derivative_cache$$$function__2_collect_cached_derivatives+0x1ef8>
100bb6ecc:     	add	x8, sp, #0x250
100bb6ed0:     	add	x1, sp, #0x250
100bb6ed4:     	orr	x2, x8, #0x8
100bb6ed8:     	add	x3, x8, #0x10
100bb6edc:     	ldr	x0, [sp, #0xe0]
100bb6ee0:     	bl	0x10240f500 <_Nuitka_Err_NormalizeException>
100bb6ee4:     	ldr	x1, [sp, #0x258]
100bb6ee8:     	ldr	x8, [sp, #0xe0]
100bb6eec:     	ldr	x0, [x8, #0x140]
100bb6ef0:     	bl	0x100bb9614 <_CHAIN_EXCEPTION>
100bb6ef4:     	b	0x100bb7024 <_impl_backend$services$image_derivative_cache$$$function__2_collect_cached_derivatives+0x2038>
100bb6ef8:     	ldr	x8, [sp, #0xe0]
100bb6efc:     	ldr	x0, [x8, #0x140]
100bb6f00:     	str	x28, [x8, #0x140]
100bb6f04:     	mov	x20, #0x0               ; =0
100bb6f08:     	cbnz	x0, 0x100bb5c30 <_impl_backend$services$image_derivative_cache$$$function__2_collect_cached_derivatives+0xc44>
100bb6f0c:     	b	0x100bb5c4c <_impl_backend$services$image_derivative_cache$$$function__2_collect_cached_derivatives+0xc60>
100bb6f10:     	ldr	x9, [sp, #0xe0]
100bb6f14:     	ldr	q0, [x9, #0x60]
100bb6f18:     	str	q0, [sp, #0x250]
100bb6f1c:     	ldr	x8, [x9, #0x70]
100bb6f20:     	str	x8, [sp, #0x260]
100bb6f24:     	stp	xzr, xzr, [x9, #0x68]
100bb6f28:     	str	xzr, [x9, #0x60]
100bb6f2c:     	add	x0, sp, #0x230
100bb6f30:     	bl	0x100bb957c <_RELEASE_ERROR_OCCURRED_STATE>
100bb6f34:     	mov	x20, #0x0               ; =0
100bb6f38:     	b	0x100bb6328 <_impl_backend$services$image_derivative_cache$$$function__2_collect_cached_derivatives+0x133c>
100bb6f3c:     	ldr	x8, [x23, #0x8]
100bb6f40:     	ldr	x8, [x8, #0xe0]
100bb6f44:     	mov	x0, x23
100bb6f48:     	blr	x8
100bb6f4c:     	mov	x21, x0
100bb6f50:     	cbz	x0, 0x100bb7134 <_impl_backend$services$image_derivative_cache$$$function__2_collect_cached_derivatives+0x2148>
100bb6f54:     	ldr	x8, [x21]
100bb6f58:     	add	x8, x8, #0x1
100bb6f5c:     	str	x8, [x21]
100bb6f60:     	adrp	x8, 0x102616000 <__MergedGlobals.127+0xaa0>
100bb6f64:     	ldr	x2, [x8, #0x8b8]
100bb6f68:     	add	x1, sp, #0x250
100bb6f6c:     	ldr	x0, [sp, #0xe0]
100bb6f70:     	bl	0x10240f380 <_FORMAT_UNBOUND_CLOSURE_ERROR>
100bb6f74:     	ldr	x8, [sp, #0x250]
100bb6f78:     	adrp	x9, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100bb6f7c:     	ldr	x9, [x9, #0x388]
100bb6f80:     	cmp	x8, x9
100bb6f84:     	b.eq	0x100bb6fa4 <_impl_backend$services$image_derivative_cache$$$function__2_collect_cached_derivatives+0x1fb8>
100bb6f88:     	cbz	x8, 0x100bb6fa4 <_impl_backend$services$image_derivative_cache$$$function__2_collect_cached_derivatives+0x1fb8>
100bb6f8c:     	add	x8, sp, #0x250
100bb6f90:     	add	x1, sp, #0x250
100bb6f94:     	orr	x2, x8, #0x8
100bb6f98:     	add	x3, x8, #0x10
100bb6f9c:     	ldr	x0, [sp, #0xe0]
100bb6fa0:     	bl	0x10240f500 <_Nuitka_Err_NormalizeException>
100bb6fa4:     	ldr	x1, [sp, #0x258]
100bb6fa8:     	ldr	x8, [sp, #0xe0]
100bb6fac:     	ldr	x0, [x8, #0x140]
100bb6fb0:     	bl	0x100bb9614 <_CHAIN_EXCEPTION>
100bb6fb4:     	b	0x100bb7190 <_impl_backend$services$image_derivative_cache$$$function__2_collect_cached_derivatives+0x21a4>
100bb6fb8:     	bl	0x1025930f0 <dyld_stub_binder+0x1025930f0>
100bb6fbc:     	mov	x21, x27
100bb6fc0:     	ldr	x0, [sp, #0xe0]
100bb6fc4:     	bl	0x100bb4780 <_CHECK_AND_CLEAR_STOP_ITERATION_OCCURRED>
100bb6fc8:     	tbz	w0, #0x0, 0x100bb7008 <_impl_backend$services$image_derivative_cache$$$function__2_collect_cached_derivatives+0x201c>
100bb6fcc:     	ldr	x9, [sp, #0xc0]
100bb6fd0:     	ldr	x8, [x9]
100bb6fd4:     	add	x8, x8, #0x1
100bb6fd8:     	str	x8, [x9]
100bb6fdc:     	ldr	x8, [x23]
100bb6fe0:     	subs	x8, x8, #0x1
100bb6fe4:     	str	x8, [x23]
100bb6fe8:     	b.eq	0x100bb729c <_impl_backend$services$image_derivative_cache$$$function__2_collect_cached_derivatives+0x22b0>
100bb6fec:     	ldr	x9, [sp, #0xc0]
100bb6ff0:     	ldr	x8, [x9]
100bb6ff4:     	subs	x8, x8, #0x1
100bb6ff8:     	str	x8, [x9]
100bb6ffc:     	b.eq	0x100bb72c0 <_impl_backend$services$image_derivative_cache$$$function__2_collect_cached_derivatives+0x22d4>
100bb7000:     	cbnz	x21, 0x100bb72d4 <_impl_backend$services$image_derivative_cache$$$function__2_collect_cached_derivatives+0x22e8>
100bb7004:     	b	0x100bb7314 <_impl_backend$services$image_derivative_cache$$$function__2_collect_cached_derivatives+0x2328>
100bb7008:     	ldr	x9, [sp, #0xe0]
100bb700c:     	ldr	q0, [x9, #0x60]
100bb7010:     	str	q0, [sp, #0x250]
100bb7014:     	ldr	x8, [x9, #0x70]
100bb7018:     	str	x8, [sp, #0x260]
100bb701c:     	stp	xzr, xzr, [x9, #0x68]
100bb7020:     	str	xzr, [x9, #0x60]
100bb7024:     	ldr	q0, [sp, #0x250]
100bb7028:     	stur	q0, [x29, #-0xa0]
100bb702c:     	ldr	x8, [sp, #0x260]
100bb7030:     	stur	x8, [x29, #-0x90]
100bb7034:     	str	xzr, [sp, #0x260]
100bb7038:     	str	xzr, [sp, #0x250]
100bb703c:     	str	xzr, [sp, #0x258]
100bb7040:     	ldr	x8, [x23]
100bb7044:     	subs	x8, x8, #0x1
100bb7048:     	str	x8, [x23]
100bb704c:     	b.eq	0x100bb70c8 <_impl_backend$services$image_derivative_cache$$$function__2_collect_cached_derivatives+0x20dc>
100bb7050:     	ldr	x9, [sp, #0xc0]
100bb7054:     	ldr	x8, [x9]
100bb7058:     	subs	x8, x8, #0x1
100bb705c:     	str	x8, [x9]
100bb7060:     	b.eq	0x100bb70ec <_impl_backend$services$image_derivative_cache$$$function__2_collect_cached_derivatives+0x2100>
100bb7064:     	cbz	x21, 0x100bb7100 <_impl_backend$services$image_derivative_cache$$$function__2_collect_cached_derivatives+0x2114>
100bb7068:     	ldr	x8, [x21]
100bb706c:     	subs	x8, x8, #0x1
100bb7070:     	str	x8, [x21]
100bb7074:     	b.ne	0x100bb7088 <_impl_backend$services$image_derivative_cache$$$function__2_collect_cached_derivatives+0x209c>
100bb7078:     	ldr	x8, [x21, #0x8]
100bb707c:     	ldr	x8, [x8, #0x30]
100bb7080:     	mov	x0, x21
100bb7084:     	blr	x8
100bb7088:     	ldur	q0, [x29, #-0xa0]
100bb708c:     	str	q0, [sp, #0x230]
100bb7090:     	ldur	x8, [x29, #-0x90]
100bb7094:     	str	x8, [sp, #0x240]
100bb7098:     	str	xzr, [sp, #0x260]
100bb709c:     	str	xzr, [sp, #0x250]
100bb70a0:     	str	xzr, [sp, #0x258]
100bb70a4:     	ldr	x8, [x21]
100bb70a8:     	subs	x8, x8, #0x1
100bb70ac:     	str	x8, [x21]
100bb70b0:     	b.ne	0x100bb7110 <_impl_backend$services$image_derivative_cache$$$function__2_collect_cached_derivatives+0x2124>
100bb70b4:     	ldr	x8, [x21, #0x8]
100bb70b8:     	ldr	x8, [x8, #0x30]
100bb70bc:     	mov	x0, x21
100bb70c0:     	blr	x8
100bb70c4:     	b	0x100bb7110 <_impl_backend$services$image_derivative_cache$$$function__2_collect_cached_derivatives+0x2124>
100bb70c8:     	ldr	x8, [x23, #0x8]
100bb70cc:     	ldr	x8, [x8, #0x30]
100bb70d0:     	mov	x0, x23
100bb70d4:     	blr	x8
100bb70d8:     	ldr	x9, [sp, #0xc0]
100bb70dc:     	ldr	x8, [x9]
100bb70e0:     	subs	x8, x8, #0x1
100bb70e4:     	str	x8, [x9]
100bb70e8:     	b.ne	0x100bb7064 <_impl_backend$services$image_derivative_cache$$$function__2_collect_cached_derivatives+0x2078>
100bb70ec:     	ldr	x0, [sp, #0xc0]
100bb70f0:     	ldr	x8, [x0, #0x8]
100bb70f4:     	ldr	x8, [x8, #0x30]
100bb70f8:     	blr	x8
100bb70fc:     	cbnz	x21, 0x100bb7068 <_impl_backend$services$image_derivative_cache$$$function__2_collect_cached_derivatives+0x207c>
100bb7100:     	ldur	q0, [x29, #-0xa0]
100bb7104:     	str	q0, [sp, #0x230]
100bb7108:     	ldur	x8, [x29, #-0x90]
100bb710c:     	str	x8, [sp, #0x240]
100bb7110:     	mov	x9, #0x0                ; =0
100bb7114:     	ldr	q0, [sp, #0x230]
100bb7118:     	str	q0, [sp, #0x250]
100bb711c:     	ldr	x8, [sp, #0x240]
100bb7120:     	str	x8, [sp, #0x260]
100bb7124:     	mov	w27, #0x19              ; =25
100bb7128:     	ldr	x24, [sp, #0xe0]
100bb712c:     	b	0x100bb64a0 <_impl_backend$services$image_derivative_cache$$$function__2_collect_cached_derivatives+0x14b4>
100bb7130:     	mov	x21, x27
100bb7134:     	ldr	x0, [sp, #0xe0]
100bb7138:     	bl	0x100bb4780 <_CHECK_AND_CLEAR_STOP_ITERATION_OCCURRED>
100bb713c:     	tbz	w0, #0x0, 0x100bb7174 <_impl_backend$services$image_derivative_cache$$$function__2_collect_cached_derivatives+0x2188>
100bb7140:     	ldr	x8, [x25]
100bb7144:     	add	x8, x8, #0x1
100bb7148:     	str	x8, [x25]
100bb714c:     	ldr	x8, [x23]
100bb7150:     	subs	x8, x8, #0x1
100bb7154:     	str	x8, [x23]
100bb7158:     	b.eq	0x100bb7860 <_impl_backend$services$image_derivative_cache$$$function__2_collect_cached_derivatives+0x2874>
100bb715c:     	ldr	x8, [x25]
100bb7160:     	subs	x8, x8, #0x1
100bb7164:     	str	x8, [x25]
100bb7168:     	b.eq	0x100bb7880 <_impl_backend$services$image_derivative_cache$$$function__2_collect_cached_derivatives+0x2894>
100bb716c:     	cbnz	x21, 0x100bb7894 <_impl_backend$services$image_derivative_cache$$$function__2_collect_cached_derivatives+0x28a8>
100bb7170:     	b	0x100bb78d4 <_impl_backend$services$image_derivative_cache$$$function__2_collect_cached_derivatives+0x28e8>
100bb7174:     	ldr	x9, [sp, #0xe0]
100bb7178:     	ldr	q0, [x9, #0x60]
100bb717c:     	str	q0, [sp, #0x250]
100bb7180:     	ldr	x8, [x9, #0x70]
100bb7184:     	str	x8, [sp, #0x260]
100bb7188:     	stp	xzr, xzr, [x9, #0x68]
100bb718c:     	str	xzr, [x9, #0x60]
100bb7190:     	ldr	q0, [sp, #0x250]
100bb7194:     	stur	q0, [x29, #-0xc0]
100bb7198:     	ldr	x8, [sp, #0x260]
100bb719c:     	stur	x8, [x29, #-0xb0]
100bb71a0:     	str	xzr, [sp, #0x260]
100bb71a4:     	str	xzr, [sp, #0x250]
100bb71a8:     	str	xzr, [sp, #0x258]
100bb71ac:     	ldr	x8, [x23]
100bb71b0:     	subs	x8, x8, #0x1
100bb71b4:     	str	x8, [x23]
100bb71b8:     	b.eq	0x100bb7230 <_impl_backend$services$image_derivative_cache$$$function__2_collect_cached_derivatives+0x2244>
100bb71bc:     	ldr	x8, [x25]
100bb71c0:     	subs	x8, x8, #0x1
100bb71c4:     	str	x8, [x25]
100bb71c8:     	b.eq	0x100bb7250 <_impl_backend$services$image_derivative_cache$$$function__2_collect_cached_derivatives+0x2264>
100bb71cc:     	cbz	x21, 0x100bb7264 <_impl_backend$services$image_derivative_cache$$$function__2_collect_cached_derivatives+0x2278>
100bb71d0:     	ldr	x8, [x21]
100bb71d4:     	subs	x8, x8, #0x1
100bb71d8:     	str	x8, [x21]
100bb71dc:     	b.ne	0x100bb71f0 <_impl_backend$services$image_derivative_cache$$$function__2_collect_cached_derivatives+0x2204>
100bb71e0:     	ldr	x8, [x21, #0x8]
100bb71e4:     	ldr	x8, [x8, #0x30]
100bb71e8:     	mov	x0, x21
100bb71ec:     	blr	x8
100bb71f0:     	ldur	q0, [x29, #-0xc0]
100bb71f4:     	stur	q0, [x29, #-0xe0]
100bb71f8:     	ldur	x8, [x29, #-0xb0]
100bb71fc:     	stur	x8, [x29, #-0xd0]
100bb7200:     	str	xzr, [sp, #0x260]
100bb7204:     	str	xzr, [sp, #0x250]
100bb7208:     	str	xzr, [sp, #0x258]
100bb720c:     	ldr	x8, [x21]
100bb7210:     	subs	x8, x8, #0x1
100bb7214:     	str	x8, [x21]
100bb7218:     	b.ne	0x100bb7274 <_impl_backend$services$image_derivative_cache$$$function__2_collect_cached_derivatives+0x2288>
100bb721c:     	ldr	x8, [x21, #0x8]
100bb7220:     	ldr	x8, [x8, #0x30]
100bb7224:     	mov	x0, x21
100bb7228:     	blr	x8
100bb722c:     	b	0x100bb7274 <_impl_backend$services$image_derivative_cache$$$function__2_collect_cached_derivatives+0x2288>
100bb7230:     	ldr	x8, [x23, #0x8]
100bb7234:     	ldr	x8, [x8, #0x30]
100bb7238:     	mov	x0, x23
100bb723c:     	blr	x8
100bb7240:     	ldr	x8, [x25]
100bb7244:     	subs	x8, x8, #0x1
100bb7248:     	str	x8, [x25]
100bb724c:     	b.ne	0x100bb71cc <_impl_backend$services$image_derivative_cache$$$function__2_collect_cached_derivatives+0x21e0>
100bb7250:     	ldr	x8, [x25, #0x8]
100bb7254:     	ldr	x8, [x8, #0x30]
100bb7258:     	mov	x0, x25
100bb725c:     	blr	x8
100bb7260:     	cbnz	x21, 0x100bb71d0 <_impl_backend$services$image_derivative_cache$$$function__2_collect_cached_derivatives+0x21e4>
100bb7264:     	ldur	q0, [x29, #-0xc0]
100bb7268:     	stur	q0, [x29, #-0xe0]
100bb726c:     	ldur	x8, [x29, #-0xb0]
100bb7270:     	stur	x8, [x29, #-0xd0]
100bb7274:     	mov	x26, #0x0               ; =0
100bb7278:     	mov	x27, #0x0               ; =0
100bb727c:     	ldur	q0, [x29, #-0xe0]
100bb7280:     	str	q0, [sp, #0x250]
100bb7284:     	ldur	x8, [x29, #-0xd0]
100bb7288:     	str	x8, [sp, #0x260]
100bb728c:     	mov	w21, #0x23              ; =35
100bb7290:     	ldp	x23, x25, [sp, #0x80]
100bb7294:     	ldr	x24, [sp, #0xe0]
100bb7298:     	b	0x100bb677c <_impl_backend$services$image_derivative_cache$$$function__2_collect_cached_derivatives+0x1790>
100bb729c:     	ldr	x8, [x23, #0x8]
100bb72a0:     	ldr	x8, [x8, #0x30]
100bb72a4:     	mov	x0, x23
100bb72a8:     	blr	x8
100bb72ac:     	ldr	x9, [sp, #0xc0]
100bb72b0:     	ldr	x8, [x9]
100bb72b4:     	subs	x8, x8, #0x1
100bb72b8:     	str	x8, [x9]
100bb72bc:     	b.ne	0x100bb7000 <_impl_backend$services$image_derivative_cache$$$function__2_collect_cached_derivatives+0x2014>
100bb72c0:     	ldr	x0, [sp, #0xc0]
100bb72c4:     	ldr	x8, [x0, #0x8]
100bb72c8:     	ldr	x8, [x8, #0x30]
100bb72cc:     	blr	x8
100bb72d0:     	cbz	x21, 0x100bb7314 <_impl_backend$services$image_derivative_cache$$$function__2_collect_cached_derivatives+0x2328>
100bb72d4:     	ldr	x8, [x21]
100bb72d8:     	subs	x8, x8, #0x1
100bb72dc:     	str	x8, [x21]
100bb72e0:     	b.ne	0x100bb72f8 <_impl_backend$services$image_derivative_cache$$$function__2_collect_cached_derivatives+0x230c>
100bb72e4:     	ldr	x8, [x21, #0x8]
100bb72e8:     	ldr	x8, [x8, #0x30]
100bb72ec:     	mov	x0, x21
100bb72f0:     	blr	x8
100bb72f4:     	ldr	x8, [x21]
100bb72f8:     	subs	x8, x8, #0x1
100bb72fc:     	str	x8, [x21]
100bb7300:     	b.ne	0x100bb7314 <_impl_backend$services$image_derivative_cache$$$function__2_collect_cached_derivatives+0x2328>
100bb7304:     	ldr	x8, [x21, #0x8]
100bb7308:     	ldr	x8, [x8, #0x30]
100bb730c:     	mov	x0, x21
100bb7310:     	blr	x8
100bb7314:     	adrp	x8, 0x102616000 <__MergedGlobals.127+0xaa0>
100bb7318:     	ldr	x2, [x8, #0x8c0]
100bb731c:     	ldr	x0, [sp, #0xe0]
100bb7320:     	mov	x1, x20
100bb7324:     	bl	0x100bb8d98 <_LOOKUP_SUBSCRIPT>
100bb7328:     	cbz	x0, 0x100bb7838 <_impl_backend$services$image_derivative_cache$$$function__2_collect_cached_derivatives+0x284c>
100bb732c:     	mov	x23, x0
100bb7330:     	ldr	x1, [sp, #0xd0]
100bb7334:     	bl	0x10256cdb0 <_RICH_COMPARE_EQ_NBOOL_OBJECT_OBJECT>
100bb7338:     	mov	x21, x0
100bb733c:     	ldr	x8, [x23]
100bb7340:     	subs	x8, x8, #0x1
100bb7344:     	str	x8, [x23]
100bb7348:     	b.ne	0x100bb735c <_impl_backend$services$image_derivative_cache$$$function__2_collect_cached_derivatives+0x2370>
100bb734c:     	ldr	x8, [x23, #0x8]
100bb7350:     	ldr	x8, [x8, #0x30]
100bb7354:     	mov	x0, x23
100bb7358:     	blr	x8
100bb735c:     	cmp	w21, #0x1
100bb7360:     	b.eq	0x100bb7744 <_impl_backend$services$image_derivative_cache$$$function__2_collect_cached_derivatives+0x2758>
100bb7364:     	cmn	w21, #0x1
100bb7368:     	b.eq	0x100bb7838 <_impl_backend$services$image_derivative_cache$$$function__2_collect_cached_derivatives+0x284c>
100bb736c:     	cmp	w21, #0x1
100bb7370:     	b.ne	0x100bb65ec <_impl_backend$services$image_derivative_cache$$$function__2_collect_cached_derivatives+0x1600>
100bb7374:     	mov	x26, #0x0               ; =0
100bb7378:     	mov	x27, #0x0               ; =0
100bb737c:     	ldr	x21, [sp, #0x98]
100bb7380:     	ldr	x8, [x21]
100bb7384:     	add	x8, x8, #0x1
100bb7388:     	str	x8, [x21]
100bb738c:     	mov	w8, #0x13               ; =19
100bb7390:     	ldp	x1, x9, [sp, #0x80]
100bb7394:     	str	w8, [x9, #0x28]
100bb7398:     	adrp	x8, 0x102616000 <__MergedGlobals.127+0xaa0>
100bb739c:     	ldr	x2, [x8, #0x898]
100bb73a0:     	ldr	x0, [sp, #0xe0]
100bb73a4:     	bl	0x102570d5c <_CALL_FUNCTION_WITH_POS_ARGS3>
100bb73a8:     	cbz	x0, 0x100bb7664 <_impl_backend$services$image_derivative_cache$$$function__2_collect_cached_derivatives+0x2678>
100bb73ac:     	ldr	x8, [x0]
100bb73b0:     	subs	x8, x8, #0x1
100bb73b4:     	str	x8, [x0]
100bb73b8:     	b.eq	0x100bb7694 <_impl_backend$services$image_derivative_cache$$$function__2_collect_cached_derivatives+0x26a8>
100bb73bc:     	ldr	x9, [sp, #0x78]
100bb73c0:     	ldr	x8, [x9]
100bb73c4:     	subs	x8, x8, #0x1
100bb73c8:     	str	x8, [x9]
100bb73cc:     	b.eq	0x100bb76b4 <_impl_backend$services$image_derivative_cache$$$function__2_collect_cached_derivatives+0x26c8>
100bb73d0:     	ldr	x9, [sp, #0x90]
100bb73d4:     	ldr	x8, [x9]
100bb73d8:     	subs	x8, x8, #0x1
100bb73dc:     	str	x8, [x9]
100bb73e0:     	b.eq	0x100bb76d8 <_impl_backend$services$image_derivative_cache$$$function__2_collect_cached_derivatives+0x26ec>
100bb73e4:     	ldr	x9, [sp, #0x80]
100bb73e8:     	ldr	x8, [x9]
100bb73ec:     	subs	x8, x8, #0x1
100bb73f0:     	str	x8, [x9]
100bb73f4:     	b.eq	0x100bb76fc <_impl_backend$services$image_derivative_cache$$$function__2_collect_cached_derivatives+0x2710>
100bb73f8:     	ldr	x8, [sp, #0xe0]
100bb73fc:     	ldr	x0, [x8, #0x38]
100bb7400:     	bl	0x100bb4934 <_popFrameStack>
100bb7404:     	str	x21, [sp, #0x98]
100bb7408:     	ldr	x9, [sp, #0xb8]
100bb740c:     	ldr	x8, [x9]
100bb7410:     	subs	x8, x8, #0x1
100bb7414:     	str	x8, [x9]
100bb7418:     	b.eq	0x100bb7438 <_impl_backend$services$image_derivative_cache$$$function__2_collect_cached_derivatives+0x244c>
100bb741c:     	ldr	x9, [sp, #0xa8]
100bb7420:     	ldr	x8, [x9]
100bb7424:     	subs	x8, x8, #0x1
100bb7428:     	str	x8, [x9]
100bb742c:     	b.eq	0x100bb745c <_impl_backend$services$image_derivative_cache$$$function__2_collect_cached_derivatives+0x2470>
100bb7430:     	cbnz	x22, 0x100bb7470 <_impl_backend$services$image_derivative_cache$$$function__2_collect_cached_derivatives+0x2484>
100bb7434:     	b	0x100bb7490 <_impl_backend$services$image_derivative_cache$$$function__2_collect_cached_derivatives+0x24a4>
100bb7438:     	ldr	x0, [sp, #0xb8]
100bb743c:     	ldr	x8, [x0, #0x8]
100bb7440:     	ldr	x8, [x8, #0x30]
100bb7444:     	blr	x8
100bb7448:     	ldr	x9, [sp, #0xa8]
100bb744c:     	ldr	x8, [x9]
100bb7450:     	subs	x8, x8, #0x1
100bb7454:     	str	x8, [x9]
100bb7458:     	b.ne	0x100bb7430 <_impl_backend$services$image_derivative_cache$$$function__2_collect_cached_derivatives+0x2444>
100bb745c:     	ldr	x0, [sp, #0xa8]
100bb7460:     	ldr	x8, [x0, #0x8]
100bb7464:     	ldr	x8, [x8, #0x30]
100bb7468:     	blr	x8
100bb746c:     	cbz	x22, 0x100bb7490 <_impl_backend$services$image_derivative_cache$$$function__2_collect_cached_derivatives+0x24a4>
100bb7470:     	ldr	x8, [x22]
100bb7474:     	subs	x8, x8, #0x1
100bb7478:     	str	x8, [x22]
100bb747c:     	b.ne	0x100bb7490 <_impl_backend$services$image_derivative_cache$$$function__2_collect_cached_derivatives+0x24a4>
100bb7480:     	ldr	x8, [x22, #0x8]
100bb7484:     	ldr	x8, [x8, #0x30]
100bb7488:     	mov	x0, x22
100bb748c:     	blr	x8
100bb7490:     	ldr	x0, [sp, #0xa0]
100bb7494:     	cbz	x0, 0x100bb74b4 <_impl_backend$services$image_derivative_cache$$$function__2_collect_cached_derivatives+0x24c8>
100bb7498:     	ldr	x8, [x0]
100bb749c:     	subs	x8, x8, #0x1
100bb74a0:     	str	x8, [x0]
100bb74a4:     	b.ne	0x100bb74b4 <_impl_backend$services$image_derivative_cache$$$function__2_collect_cached_derivatives+0x24c8>
100bb74a8:     	ldr	x8, [x0, #0x8]
100bb74ac:     	ldr	x8, [x8, #0x30]
100bb74b0:     	blr	x8
100bb74b4:     	cbz	x20, 0x100bb74d8 <_impl_backend$services$image_derivative_cache$$$function__2_collect_cached_derivatives+0x24ec>
100bb74b8:     	ldr	x8, [x20]
100bb74bc:     	subs	x8, x8, #0x1
100bb74c0:     	str	x8, [x20]
100bb74c4:     	b.ne	0x100bb74d8 <_impl_backend$services$image_derivative_cache$$$function__2_collect_cached_derivatives+0x24ec>
100bb74c8:     	ldr	x8, [x20, #0x8]
100bb74cc:     	ldr	x8, [x8, #0x30]
100bb74d0:     	mov	x0, x20
100bb74d4:     	blr	x8
100bb74d8:     	ldr	x0, [sp, #0x98]
100bb74dc:     	cbz	x0, 0x100bb74fc <_impl_backend$services$image_derivative_cache$$$function__2_collect_cached_derivatives+0x2510>
100bb74e0:     	ldr	x8, [x0]
100bb74e4:     	subs	x8, x8, #0x1
100bb74e8:     	str	x8, [x0]
100bb74ec:     	b.ne	0x100bb74fc <_impl_backend$services$image_derivative_cache$$$function__2_collect_cached_derivatives+0x2510>
100bb74f0:     	ldr	x8, [x0, #0x8]
100bb74f4:     	ldr	x8, [x8, #0x30]
100bb74f8:     	blr	x8
100bb74fc:     	ldr	x0, [sp, #0xc0]
100bb7500:     	cbz	x0, 0x100bb7520 <_impl_backend$services$image_derivative_cache$$$function__2_collect_cached_derivatives+0x2534>
100bb7504:     	ldr	x8, [x0]
100bb7508:     	subs	x8, x8, #0x1
100bb750c:     	str	x8, [x0]
100bb7510:     	b.ne	0x100bb7520 <_impl_backend$services$image_derivative_cache$$$function__2_collect_cached_derivatives+0x2534>
100bb7514:     	ldr	x8, [x0, #0x8]
100bb7518:     	ldr	x8, [x8, #0x30]
100bb751c:     	blr	x8
100bb7520:     	cbz	x27, 0x100bb7544 <_impl_backend$services$image_derivative_cache$$$function__2_collect_cached_derivatives+0x2558>
100bb7524:     	ldr	x8, [x27]
100bb7528:     	subs	x8, x8, #0x1
100bb752c:     	str	x8, [x27]
100bb7530:     	b.ne	0x100bb7544 <_impl_backend$services$image_derivative_cache$$$function__2_collect_cached_derivatives+0x2558>
100bb7534:     	ldr	x8, [x27, #0x8]
100bb7538:     	ldr	x8, [x8, #0x30]
100bb753c:     	mov	x0, x27
100bb7540:     	blr	x8
100bb7544:     	cbz	x26, 0x100bb7568 <_impl_backend$services$image_derivative_cache$$$function__2_collect_cached_derivatives+0x257c>
100bb7548:     	ldr	x8, [x26]
100bb754c:     	subs	x8, x8, #0x1
100bb7550:     	str	x8, [x26]
100bb7554:     	b.ne	0x100bb7568 <_impl_backend$services$image_derivative_cache$$$function__2_collect_cached_derivatives+0x257c>
100bb7558:     	ldr	x8, [x26, #0x8]
100bb755c:     	ldr	x8, [x8, #0x30]
100bb7560:     	mov	x0, x26
100bb7564:     	blr	x8
100bb7568:     	ldr	x9, [sp, #0xe8]
100bb756c:     	ldr	x8, [x9]
100bb7570:     	subs	x8, x8, #0x1
100bb7574:     	str	x8, [x9]
100bb7578:     	b.eq	0x100bb75d0 <_impl_backend$services$image_derivative_cache$$$function__2_collect_cached_derivatives+0x25e4>
100bb757c:     	ldr	x9, [sp, #0xc8]
100bb7580:     	ldr	x8, [x9]
100bb7584:     	subs	x8, x8, #0x1
100bb7588:     	str	x8, [x9]
100bb758c:     	b.eq	0x100bb75f4 <_impl_backend$services$image_derivative_cache$$$function__2_collect_cached_derivatives+0x2608>
100bb7590:     	ldr	x9, [sp, #0xd0]
100bb7594:     	ldr	x8, [x9]
100bb7598:     	subs	x8, x8, #0x1
100bb759c:     	str	x8, [x9]
100bb75a0:     	b.eq	0x100bb7618 <_impl_backend$services$image_derivative_cache$$$function__2_collect_cached_derivatives+0x262c>
100bb75a4:     	ldr	x9, [sp, #0xb0]
100bb75a8:     	ldr	x8, [x9]
100bb75ac:     	subs	x8, x8, #0x1
100bb75b0:     	str	x8, [x9]
100bb75b4:     	b.eq	0x100bb763c <_impl_backend$services$image_derivative_cache$$$function__2_collect_cached_derivatives+0x2650>
100bb75b8:     	ldr	x19, [sp, #0xd8]
100bb75bc:     	ldr	x8, [x19]
100bb75c0:     	subs	x8, x8, #0x1
100bb75c4:     	str	x8, [x19]
100bb75c8:     	b.ne	0x100bb5788 <_impl_backend$services$image_derivative_cache$$$function__2_collect_cached_derivatives+0x79c>
100bb75cc:     	b	0x100bb5778 <_impl_backend$services$image_derivative_cache$$$function__2_collect_cached_derivatives+0x78c>
100bb75d0:     	ldr	x0, [sp, #0xe8]
100bb75d4:     	ldr	x8, [x0, #0x8]
100bb75d8:     	ldr	x8, [x8, #0x30]
100bb75dc:     	blr	x8
100bb75e0:     	ldr	x9, [sp, #0xc8]
100bb75e4:     	ldr	x8, [x9]
100bb75e8:     	subs	x8, x8, #0x1
100bb75ec:     	str	x8, [x9]
100bb75f0:     	b.ne	0x100bb7590 <_impl_backend$services$image_derivative_cache$$$function__2_collect_cached_derivatives+0x25a4>
100bb75f4:     	ldr	x0, [sp, #0xc8]
100bb75f8:     	ldr	x8, [x0, #0x8]
100bb75fc:     	ldr	x8, [x8, #0x30]
100bb7600:     	blr	x8
100bb7604:     	ldr	x9, [sp, #0xd0]
100bb7608:     	ldr	x8, [x9]
100bb760c:     	subs	x8, x8, #0x1
100bb7610:     	str	x8, [x9]
100bb7614:     	b.ne	0x100bb75a4 <_impl_backend$services$image_derivative_cache$$$function__2_collect_cached_derivatives+0x25b8>
100bb7618:     	ldr	x0, [sp, #0xd0]
100bb761c:     	ldr	x8, [x0, #0x8]
100bb7620:     	ldr	x8, [x8, #0x30]
100bb7624:     	blr	x8
100bb7628:     	ldr	x9, [sp, #0xb0]
100bb762c:     	ldr	x8, [x9]
100bb7630:     	subs	x8, x8, #0x1
100bb7634:     	str	x8, [x9]
100bb7638:     	b.ne	0x100bb75b8 <_impl_backend$services$image_derivative_cache$$$function__2_collect_cached_derivatives+0x25cc>
100bb763c:     	ldr	x0, [sp, #0xb0]
100bb7640:     	ldr	x8, [x0, #0x8]
100bb7644:     	ldr	x8, [x8, #0x30]
100bb7648:     	blr	x8
100bb764c:     	ldr	x19, [sp, #0xd8]
100bb7650:     	ldr	x8, [x19]
100bb7654:     	subs	x8, x8, #0x1
100bb7658:     	str	x8, [x19]
100bb765c:     	b.ne	0x100bb5788 <_impl_backend$services$image_derivative_cache$$$function__2_collect_cached_derivatives+0x79c>
100bb7660:     	b	0x100bb5778 <_impl_backend$services$image_derivative_cache$$$function__2_collect_cached_derivatives+0x78c>
100bb7664:     	ldr	x9, [sp, #0xe0]
100bb7668:     	ldr	q0, [x9, #0x60]
100bb766c:     	str	q0, [sp, #0x250]
100bb7670:     	ldr	x8, [x9, #0x70]
100bb7674:     	str	x8, [sp, #0x260]
100bb7678:     	stp	xzr, xzr, [x9, #0x68]
100bb767c:     	str	xzr, [x9, #0x60]
100bb7680:     	mov	w1, #0x13               ; =19
100bb7684:     	str	x21, [sp, #0x98]
100bb7688:     	ldp	x19, x23, [sp, #0x78]
100bb768c:     	ldp	x25, x0, [sp, #0x88]
100bb7690:     	b	0x100bb69d0 <_impl_backend$services$image_derivative_cache$$$function__2_collect_cached_derivatives+0x19e4>
100bb7694:     	ldr	x8, [x0, #0x8]
100bb7698:     	ldr	x8, [x8, #0x30]
100bb769c:     	blr	x8
100bb76a0:     	ldr	x9, [sp, #0x78]
100bb76a4:     	ldr	x8, [x9]
100bb76a8:     	subs	x8, x8, #0x1
100bb76ac:     	str	x8, [x9]
100bb76b0:     	b.ne	0x100bb73d0 <_impl_backend$services$image_derivative_cache$$$function__2_collect_cached_derivatives+0x23e4>
100bb76b4:     	ldr	x0, [sp, #0x78]
100bb76b8:     	ldr	x8, [x0, #0x8]
100bb76bc:     	ldr	x8, [x8, #0x30]
100bb76c0:     	blr	x8
100bb76c4:     	ldr	x9, [sp, #0x90]
100bb76c8:     	ldr	x8, [x9]
100bb76cc:     	subs	x8, x8, #0x1
100bb76d0:     	str	x8, [x9]
100bb76d4:     	b.ne	0x100bb73e4 <_impl_backend$services$image_derivative_cache$$$function__2_collect_cached_derivatives+0x23f8>
100bb76d8:     	ldr	x0, [sp, #0x90]
100bb76dc:     	ldr	x8, [x0, #0x8]
100bb76e0:     	ldr	x8, [x8, #0x30]
100bb76e4:     	blr	x8
100bb76e8:     	ldr	x9, [sp, #0x80]
100bb76ec:     	ldr	x8, [x9]
100bb76f0:     	subs	x8, x8, #0x1
100bb76f4:     	str	x8, [x9]
100bb76f8:     	b.ne	0x100bb73f8 <_impl_backend$services$image_derivative_cache$$$function__2_collect_cached_derivatives+0x240c>
100bb76fc:     	ldr	x0, [sp, #0x80]
100bb7700:     	ldr	x8, [x0, #0x8]
100bb7704:     	ldr	x8, [x8, #0x30]
100bb7708:     	blr	x8
100bb770c:     	b	0x100bb73f8 <_impl_backend$services$image_derivative_cache$$$function__2_collect_cached_derivatives+0x240c>
100bb7710:     	adrp	x8, 0x102616000 <__MergedGlobals.127+0xaa0>
100bb7714:     	ldr	x2, [x8, #0x878]
100bb7718:     	add	x1, sp, #0x250
100bb771c:     	mov	x0, x24
100bb7720:     	bl	0x10256ea78 <_RAISE_CURRENT_EXCEPTION_NAME_ERROR>
100bb7724:     	mov	x22, #0x0               ; =0
100bb7728:     	mov	x26, #0x0               ; =0
100bb772c:     	mov	x27, #0x0               ; =0
100bb7730:     	mov	x9, #0x0                ; =0
100bb7734:     	stp	xzr, xzr, [sp, #0x98]
100bb7738:     	mov	x20, #0x0               ; =0
100bb773c:     	mov	w21, #0x14              ; =20
100bb7740:     	b	0x100bb6780 <_impl_backend$services$image_derivative_cache$$$function__2_collect_cached_derivatives+0x1794>
100bb7744:     	adrp	x8, 0x102616000 <__MergedGlobals.127+0xaa0>
100bb7748:     	ldr	x2, [x8, #0x8c8]
100bb774c:     	ldr	x0, [sp, #0xe0]
100bb7750:     	mov	x1, x20
100bb7754:     	bl	0x100bb8d98 <_LOOKUP_SUBSCRIPT>
100bb7758:     	cbz	x0, 0x100bb7838 <_impl_backend$services$image_derivative_cache$$$function__2_collect_cached_derivatives+0x284c>
100bb775c:     	mov	x23, x0
100bb7760:     	mov	x1, x22
100bb7764:     	bl	0x10256cdb0 <_RICH_COMPARE_EQ_NBOOL_OBJECT_OBJECT>
100bb7768:     	mov	x21, x0
100bb776c:     	ldr	x8, [x23]
100bb7770:     	subs	x8, x8, #0x1
100bb7774:     	str	x8, [x23]
100bb7778:     	b.ne	0x100bb778c <_impl_backend$services$image_derivative_cache$$$function__2_collect_cached_derivatives+0x27a0>
100bb777c:     	ldr	x8, [x23, #0x8]
100bb7780:     	ldr	x8, [x8, #0x30]
100bb7784:     	mov	x0, x23
100bb7788:     	blr	x8
100bb778c:     	cmp	w21, #0x1
100bb7790:     	b.ne	0x100bb7364 <_impl_backend$services$image_derivative_cache$$$function__2_collect_cached_derivatives+0x2378>
100bb7794:     	adrp	x8, 0x102616000 <__MergedGlobals.127+0xaa0>
100bb7798:     	ldr	x2, [x8, #0x8d0]
100bb779c:     	ldr	x0, [sp, #0xe0]
100bb77a0:     	mov	x1, x20
100bb77a4:     	bl	0x100bb8d98 <_LOOKUP_SUBSCRIPT>
100bb77a8:     	cbz	x0, 0x100bb7810 <_impl_backend$services$image_derivative_cache$$$function__2_collect_cached_derivatives+0x2824>
100bb77ac:     	mov	x21, x0
100bb77b0:     	mov	w8, #0x1c               ; =28
100bb77b4:     	ldr	x9, [sp, #0x88]
100bb77b8:     	str	w8, [x9, #0x28]
100bb77bc:     	ldr	x8, [sp, #0xc0]
100bb77c0:     	stp	x8, x0, [x29, #-0xa0]
100bb77c4:     	adrp	x8, 0x102616000 <__MergedGlobals.127+0xaa0>
100bb77c8:     	add	x8, x8, #0x8d8
100bb77cc:     	ldp	x9, x4, [x8]
100bb77d0:     	adrp	x1, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100bb77d4:     	ldr	x1, [x1, #0x2c8]
100bb77d8:     	sub	x2, x29, #0xa0
100bb77dc:     	add	x3, x9, #0x18
100bb77e0:     	ldr	x0, [sp, #0xe0]
100bb77e4:     	bl	0x10241bfa0 <_CALL_FUNCTION_WITH_ARGS2_KW_SPLIT>
100bb77e8:     	mov	x23, x0
100bb77ec:     	ldr	x8, [x21]
100bb77f0:     	subs	x8, x8, #0x1
100bb77f4:     	str	x8, [x21]
100bb77f8:     	b.ne	0x100bb780c <_impl_backend$services$image_derivative_cache$$$function__2_collect_cached_derivatives+0x2820>
100bb77fc:     	ldr	x8, [x21, #0x8]
100bb7800:     	ldr	x8, [x8, #0x30]
100bb7804:     	mov	x0, x21
100bb7808:     	blr	x8
100bb780c:     	cbnz	x23, 0x100bb7c94 <_impl_backend$services$image_derivative_cache$$$function__2_collect_cached_derivatives+0x2ca8>
100bb7810:     	ldr	x24, [sp, #0xe0]
100bb7814:     	ldr	q0, [x24, #0x60]
100bb7818:     	str	q0, [sp, #0x250]
100bb781c:     	ldr	x8, [x24, #0x70]
100bb7820:     	str	x8, [sp, #0x260]
100bb7824:     	stp	xzr, xzr, [x24, #0x68]
100bb7828:     	str	xzr, [x24, #0x60]
100bb782c:     	mov	w27, #0x1c              ; =28
100bb7830:     	ldr	x9, [sp, #0xc0]
100bb7834:     	b	0x100bb64a0 <_impl_backend$services$image_derivative_cache$$$function__2_collect_cached_derivatives+0x14b4>
100bb7838:     	ldr	x24, [sp, #0xe0]
100bb783c:     	ldr	q0, [x24, #0x60]
100bb7840:     	str	q0, [sp, #0x250]
100bb7844:     	ldr	x8, [x24, #0x70]
100bb7848:     	str	x8, [sp, #0x260]
100bb784c:     	stp	xzr, xzr, [x24, #0x68]
100bb7850:     	str	xzr, [x24, #0x60]
100bb7854:     	mov	w27, #0x1a              ; =26
100bb7858:     	ldr	x9, [sp, #0xc0]
100bb785c:     	b	0x100bb64a0 <_impl_backend$services$image_derivative_cache$$$function__2_collect_cached_derivatives+0x14b4>
100bb7860:     	ldr	x8, [x23, #0x8]
100bb7864:     	ldr	x8, [x8, #0x30]
100bb7868:     	mov	x0, x23
100bb786c:     	blr	x8
100bb7870:     	ldr	x8, [x25]
100bb7874:     	subs	x8, x8, #0x1
100bb7878:     	str	x8, [x25]
100bb787c:     	b.ne	0x100bb716c <_impl_backend$services$image_derivative_cache$$$function__2_collect_cached_derivatives+0x2180>
100bb7880:     	ldr	x8, [x25, #0x8]
100bb7884:     	ldr	x8, [x8, #0x30]
100bb7888:     	mov	x0, x25
100bb788c:     	blr	x8
100bb7890:     	cbz	x21, 0x100bb78d4 <_impl_backend$services$image_derivative_cache$$$function__2_collect_cached_derivatives+0x28e8>
100bb7894:     	ldr	x8, [x21]
100bb7898:     	subs	x8, x8, #0x1
100bb789c:     	str	x8, [x21]
100bb78a0:     	b.ne	0x100bb78b8 <_impl_backend$services$image_derivative_cache$$$function__2_collect_cached_derivatives+0x28cc>
100bb78a4:     	ldr	x8, [x21, #0x8]
100bb78a8:     	ldr	x8, [x8, #0x30]
100bb78ac:     	mov	x0, x21
100bb78b0:     	blr	x8
100bb78b4:     	ldr	x8, [x21]
100bb78b8:     	subs	x8, x8, #0x1
100bb78bc:     	str	x8, [x21]
100bb78c0:     	b.ne	0x100bb78d4 <_impl_backend$services$image_derivative_cache$$$function__2_collect_cached_derivatives+0x28e8>
100bb78c4:     	ldr	x8, [x21, #0x8]
100bb78c8:     	ldr	x8, [x8, #0x30]
100bb78cc:     	mov	x0, x21
100bb78d0:     	blr	x8
100bb78d4:     	ldr	x8, [sp, #0xc0]
100bb78d8:     	cbz	x8, 0x100bb7900 <_impl_backend$services$image_derivative_cache$$$function__2_collect_cached_derivatives+0x2914>
100bb78dc:     	ldr	x9, [sp, #0xc0]
100bb78e0:     	ldr	x8, [x9]
100bb78e4:     	subs	x8, x8, #0x1
100bb78e8:     	str	x8, [x9]
100bb78ec:     	b.ne	0x100bb7900 <_impl_backend$services$image_derivative_cache$$$function__2_collect_cached_derivatives+0x2914>
100bb78f0:     	ldr	x0, [sp, #0xc0]
100bb78f4:     	ldr	x8, [x0, #0x8]
100bb78f8:     	ldr	x8, [x8, #0x30]
100bb78fc:     	blr	x8
100bb7900:     	ldr	x0, [sp, #0xe0]
100bb7904:     	mov	x1, x25
100bb7908:     	bl	0x10256f960 <_BUILTIN_ALL>
100bb790c:     	cbz	x0, 0x100bb7954 <_impl_backend$services$image_derivative_cache$$$function__2_collect_cached_derivatives+0x2968>
100bb7910:     	mov	x21, x0
100bb7914:     	bl	0x100bb94bc <_CHECK_IF_TRUE>
100bb7918:     	mov	x23, x0
100bb791c:     	ldr	x8, [x21]
100bb7920:     	subs	x8, x8, #0x1
100bb7924:     	str	x8, [x21]
100bb7928:     	b.ne	0x100bb793c <_impl_backend$services$image_derivative_cache$$$function__2_collect_cached_derivatives+0x2950>
100bb792c:     	ldr	x8, [x21, #0x8]
100bb7930:     	ldr	x8, [x8, #0x30]
100bb7934:     	mov	x0, x21
100bb7938:     	blr	x8
100bb793c:     	cbnz	w23, 0x100bb79b0 <_impl_backend$services$image_derivative_cache$$$function__2_collect_cached_derivatives+0x29c4>
100bb7940:     	mov	x26, #0x0               ; =0
100bb7944:     	mov	x27, #0x0               ; =0
100bb7948:     	ldr	x21, [sp, #0x98]
100bb794c:     	str	x25, [sp, #0xc0]
100bb7950:     	b	0x100bb7380 <_impl_backend$services$image_derivative_cache$$$function__2_collect_cached_derivatives+0x2394>
100bb7954:     	mov	x26, #0x0               ; =0
100bb7958:     	mov	x27, #0x0               ; =0
100bb795c:     	ldr	x24, [sp, #0xe0]
100bb7960:     	ldr	q0, [x24, #0x60]
100bb7964:     	str	q0, [sp, #0x250]
100bb7968:     	ldr	x8, [x24, #0x70]
100bb796c:     	str	x8, [sp, #0x260]
100bb7970:     	stp	xzr, xzr, [x24, #0x68]
100bb7974:     	str	xzr, [x24, #0x60]
100bb7978:     	mov	w21, #0x24              ; =36
100bb797c:     	mov	x9, x25
100bb7980:     	ldp	x23, x25, [sp, #0x80]
100bb7984:     	b	0x100bb6780 <_impl_backend$services$image_derivative_cache$$$function__2_collect_cached_derivatives+0x1794>
100bb7988:     	mov	w21, #0x15              ; =21
100bb798c:     	ldr	x8, [sp, #0x260]
100bb7990:     	cbnz	x8, 0x100bb65ac <_impl_backend$services$image_derivative_cache$$$function__2_collect_cached_derivatives+0x15c0>
100bb7994:     	b	0x100bb65bc <_impl_backend$services$image_derivative_cache$$$function__2_collect_cached_derivatives+0x15d0>
100bb7998:     	adrp	x8, 0x102616000 <__MergedGlobals.127+0xaa0>
100bb799c:     	ldr	x2, [x8, #0x888]
100bb79a0:     	add	x1, sp, #0x250
100bb79a4:     	ldr	x0, [sp, #0xe0]
100bb79a8:     	bl	0x10256ea78 <_RAISE_CURRENT_EXCEPTION_NAME_ERROR>
100bb79ac:     	b	0x100bb61b4 <_impl_backend$services$image_derivative_cache$$$function__2_collect_cached_derivatives+0x11c8>
100bb79b0:     	adrp	x26, 0x102616000 <__MergedGlobals.127+0xaa0>
100bb79b4:     	add	x26, x26, #0x8a8
100bb79b8:     	ldr	x21, [x26, #0x20]
100bb79bc:     	mov	w0, #0x4                ; =4
100bb79c0:     	bl	0x102592fd0 <dyld_stub_binder+0x102592fd0>
100bb79c4:     	mov	x23, x0
100bb79c8:     	mov	x1, x21
100bb79cc:     	mov	x2, x22
100bb79d0:     	bl	0x102592904 <dyld_stub_binder+0x102592904>
100bb79d4:     	ldr	x1, [x26, #0x18]
100bb79d8:     	mov	x0, x23
100bb79dc:     	ldr	x2, [sp, #0xd0]
100bb79e0:     	bl	0x102592904 <dyld_stub_binder+0x102592904>
100bb79e4:     	ldr	x1, [x26]
100bb79e8:     	mov	x27, x23
100bb79ec:     	mov	x0, x23
100bb79f0:     	ldr	x2, [sp, #0x98]
100bb79f4:     	bl	0x102592904 <dyld_stub_binder+0x102592904>
100bb79f8:     	ldr	x19, [x26, #0x28]
100bb79fc:     	mov	x0, x25
100bb7a00:     	bl	0x1024b56e0 <_MAKE_ITERATOR>
100bb7a04:     	cbz	x0, 0x100bb7bc8 <_impl_backend$services$image_derivative_cache$$$function__2_collect_cached_derivatives+0x2bdc>
100bb7a08:     	mov	x23, x0
100bb7a0c:     	ldr	x0, [sp, #0xe0]
100bb7a10:     	mov	x1, #0x0                ; =0
100bb7a14:     	bl	0x102411438 <_MAKE_LIST_EMPTY>
100bb7a18:     	mov	x21, x0
100bb7a1c:     	mov	x28, #0x0               ; =0
100bb7a20:     	mov	w24, #0x26              ; =38
100bb7a24:     	ldr	x8, [x23, #0x8]
100bb7a28:     	ldr	x8, [x8, #0xe0]
100bb7a2c:     	cbz	x8, 0x100bb7d8c <_impl_backend$services$image_derivative_cache$$$function__2_collect_cached_derivatives+0x2da0>
100bb7a30:     	mov	x0, x23
100bb7a34:     	blr	x8
100bb7a38:     	cbz	x0, 0x100bb7d9c <_impl_backend$services$image_derivative_cache$$$function__2_collect_cached_derivatives+0x2db0>
100bb7a3c:     	mov	x26, x0
100bb7a40:     	cbz	x28, 0x100bb7a94 <_impl_backend$services$image_derivative_cache$$$function__2_collect_cached_derivatives+0x2aa8>
100bb7a44:     	ldr	x8, [x28]
100bb7a48:     	subs	x8, x8, #0x1
100bb7a4c:     	str	x8, [x28]
100bb7a50:     	b.ne	0x100bb7a64 <_impl_backend$services$image_derivative_cache$$$function__2_collect_cached_derivatives+0x2a78>
100bb7a54:     	ldr	x8, [x28, #0x8]
100bb7a58:     	ldr	x8, [x8, #0x30]
100bb7a5c:     	mov	x0, x28
100bb7a60:     	blr	x8
100bb7a64:     	ldr	x8, [x26]
100bb7a68:     	add	x8, x8, #0x1
100bb7a6c:     	str	x8, [x26]
100bb7a70:     	ldr	x8, [x28]
100bb7a74:     	subs	x8, x8, #0x1
100bb7a78:     	str	x8, [x28]
100bb7a7c:     	b.ne	0x100bb7aa0 <_impl_backend$services$image_derivative_cache$$$function__2_collect_cached_derivatives+0x2ab4>
100bb7a80:     	ldr	x8, [x28, #0x8]
100bb7a84:     	ldr	x8, [x8, #0x30]
100bb7a88:     	mov	x0, x28
100bb7a8c:     	blr	x8
100bb7a90:     	b	0x100bb7aa0 <_impl_backend$services$image_derivative_cache$$$function__2_collect_cached_derivatives+0x2ab4>
100bb7a94:     	ldr	x8, [x26]
100bb7a98:     	add	x8, x8, #0x1
100bb7a9c:     	str	x8, [x26]
100bb7aa0:     	bl	0x100bb9000 <_module_var_accessor_backend$services$image_derivative_cache$_stamp>
100bb7aa4:     	cbz	x0, 0x100bb8338 <_impl_backend$services$image_derivative_cache$$$function__2_collect_cached_derivatives+0x334c>
100bb7aa8:     	mov	x1, x0
100bb7aac:     	ldr	x8, [sp, #0x88]
100bb7ab0:     	str	w24, [x8, #0x28]
100bb7ab4:     	ldr	x0, [sp, #0xe0]
100bb7ab8:     	mov	x2, x26
100bb7abc:     	bl	0x10256a528 <_CALL_FUNCTION_WITH_SINGLE_ARG>
100bb7ac0:     	cbz	x0, 0x100bb7ae4 <_impl_backend$services$image_derivative_cache$$$function__2_collect_cached_derivatives+0x2af8>
100bb7ac4:     	mov	x1, x0
100bb7ac8:     	mov	x0, x21
100bb7acc:     	bl	0x10241197c <_LIST_APPEND1>
100bb7ad0:     	tbz	w0, #0x0, 0x100bb7ae4 <_impl_backend$services$image_derivative_cache$$$function__2_collect_cached_derivatives+0x2af8>
100bb7ad4:     	ldr	x0, [sp, #0xe0]
100bb7ad8:     	bl	0x100bb4898 <_CONSIDER_THREADING>
100bb7adc:     	mov	x28, x26
100bb7ae0:     	tbnz	w0, #0x0, 0x100bb7a24 <_impl_backend$services$image_derivative_cache$$$function__2_collect_cached_derivatives+0x2a38>
100bb7ae4:     	ldr	x9, [sp, #0xe0]
100bb7ae8:     	ldr	q0, [x9, #0x60]
100bb7aec:     	str	q0, [sp, #0x250]
100bb7af0:     	ldr	x8, [x9, #0x70]
100bb7af4:     	str	x8, [sp, #0x260]
100bb7af8:     	stp	xzr, xzr, [x9, #0x68]
100bb7afc:     	str	xzr, [x9, #0x60]
100bb7b00:     	mov	x28, x26
100bb7b04:     	ldr	q0, [sp, #0x250]
100bb7b08:     	stur	q0, [x29, #-0xc0]
100bb7b0c:     	ldr	x8, [sp, #0x260]
100bb7b10:     	stur	x8, [x29, #-0xb0]
100bb7b14:     	str	xzr, [sp, #0x260]
100bb7b18:     	str	xzr, [sp, #0x250]
100bb7b1c:     	str	xzr, [sp, #0x258]
100bb7b20:     	ldr	x8, [x23]
100bb7b24:     	subs	x8, x8, #0x1
100bb7b28:     	str	x8, [x23]
100bb7b2c:     	b.eq	0x100bb7bf4 <_impl_backend$services$image_derivative_cache$$$function__2_collect_cached_derivatives+0x2c08>
100bb7b30:     	ldr	x8, [x21]
100bb7b34:     	subs	x8, x8, #0x1
100bb7b38:     	str	x8, [x21]
100bb7b3c:     	b.eq	0x100bb7c14 <_impl_backend$services$image_derivative_cache$$$function__2_collect_cached_derivatives+0x2c28>
100bb7b40:     	cbz	x28, 0x100bb7c28 <_impl_backend$services$image_derivative_cache$$$function__2_collect_cached_derivatives+0x2c3c>
100bb7b44:     	ldr	x8, [x28]
100bb7b48:     	subs	x8, x8, #0x1
100bb7b4c:     	str	x8, [x28]
100bb7b50:     	b.ne	0x100bb7b64 <_impl_backend$services$image_derivative_cache$$$function__2_collect_cached_derivatives+0x2b78>
100bb7b54:     	ldr	x8, [x28, #0x8]
100bb7b58:     	ldr	x8, [x8, #0x30]
100bb7b5c:     	mov	x0, x28
100bb7b60:     	blr	x8
100bb7b64:     	ldur	q0, [x29, #-0xc0]
100bb7b68:     	stur	q0, [x29, #-0xe0]
100bb7b6c:     	ldur	x8, [x29, #-0xb0]
100bb7b70:     	stur	x8, [x29, #-0xd0]
100bb7b74:     	str	xzr, [sp, #0x260]
100bb7b78:     	str	xzr, [sp, #0x250]
100bb7b7c:     	str	xzr, [sp, #0x258]
100bb7b80:     	ldr	x8, [x28]
100bb7b84:     	subs	x8, x8, #0x1
100bb7b88:     	str	x8, [x28]
100bb7b8c:     	b.ne	0x100bb7c38 <_impl_backend$services$image_derivative_cache$$$function__2_collect_cached_derivatives+0x2c4c>
100bb7b90:     	ldr	x8, [x28, #0x8]
100bb7b94:     	ldr	x8, [x8, #0x30]
100bb7b98:     	mov	x0, x28
100bb7b9c:     	blr	x8
100bb7ba0:     	b	0x100bb7c38 <_impl_backend$services$image_derivative_cache$$$function__2_collect_cached_derivatives+0x2c4c>
100bb7ba4:     	adrp	x8, 0x102616000 <__MergedGlobals.127+0xaa0>
100bb7ba8:     	ldr	x2, [x8, #0x878]
100bb7bac:     	add	x1, sp, #0x250
100bb7bb0:     	ldr	x24, [sp, #0xe0]
100bb7bb4:     	mov	x0, x24
100bb7bb8:     	bl	0x10256ea78 <_RAISE_CURRENT_EXCEPTION_NAME_ERROR>
100bb7bbc:     	mov	x26, #0x0               ; =0
100bb7bc0:     	mov	x27, #0x0               ; =0
100bb7bc4:     	b	0x100bb66d0 <_impl_backend$services$image_derivative_cache$$$function__2_collect_cached_derivatives+0x16e4>
100bb7bc8:     	ldr	x9, [sp, #0xe0]
100bb7bcc:     	ldr	q0, [x9, #0x60]
100bb7bd0:     	str	q0, [sp, #0x250]
100bb7bd4:     	ldr	x8, [x9, #0x70]
100bb7bd8:     	str	x8, [sp, #0x260]
100bb7bdc:     	stp	xzr, xzr, [x9, #0x68]
100bb7be0:     	str	xzr, [x9, #0x60]
100bb7be4:     	stur	x8, [x29, #-0xd0]
100bb7be8:     	ldr	q0, [sp, #0x250]
100bb7bec:     	stur	q0, [x29, #-0xe0]
100bb7bf0:     	b	0x100bb7c38 <_impl_backend$services$image_derivative_cache$$$function__2_collect_cached_derivatives+0x2c4c>
100bb7bf4:     	ldr	x8, [x23, #0x8]
100bb7bf8:     	ldr	x8, [x8, #0x30]
100bb7bfc:     	mov	x0, x23
100bb7c00:     	blr	x8
100bb7c04:     	ldr	x8, [x21]
100bb7c08:     	subs	x8, x8, #0x1
100bb7c0c:     	str	x8, [x21]
100bb7c10:     	b.ne	0x100bb7b40 <_impl_backend$services$image_derivative_cache$$$function__2_collect_cached_derivatives+0x2b54>
100bb7c14:     	ldr	x8, [x21, #0x8]
100bb7c18:     	ldr	x8, [x8, #0x30]
100bb7c1c:     	mov	x0, x21
100bb7c20:     	blr	x8
100bb7c24:     	cbnz	x28, 0x100bb7b44 <_impl_backend$services$image_derivative_cache$$$function__2_collect_cached_derivatives+0x2b58>
100bb7c28:     	ldur	q0, [x29, #-0xc0]
100bb7c2c:     	stur	q0, [x29, #-0xe0]
100bb7c30:     	ldur	x8, [x29, #-0xb0]
100bb7c34:     	stur	x8, [x29, #-0xd0]
100bb7c38:     	ldur	q0, [x29, #-0xe0]
100bb7c3c:     	str	q0, [sp, #0x250]
100bb7c40:     	ldur	x8, [x29, #-0xd0]
100bb7c44:     	str	x8, [sp, #0x260]
100bb7c48:     	ldr	x8, [x27]
100bb7c4c:     	subs	x8, x8, #0x1
100bb7c50:     	str	x8, [x27]
100bb7c54:     	b.ne	0x100bb7c68 <_impl_backend$services$image_derivative_cache$$$function__2_collect_cached_derivatives+0x2c7c>
100bb7c58:     	ldr	x8, [x27, #0x8]
100bb7c5c:     	ldr	x8, [x8, #0x30]
100bb7c60:     	mov	x0, x27
100bb7c64:     	blr	x8
100bb7c68:     	mov	x26, #0x0               ; =0
100bb7c6c:     	mov	x27, #0x0               ; =0
100bb7c70:     	mov	w21, #0x26              ; =38
100bb7c74:     	mov	x9, x25
100bb7c78:     	ldp	x23, x25, [sp, #0x80]
100bb7c7c:     	ldr	x24, [sp, #0xe0]
100bb7c80:     	b	0x100bb6780 <_impl_backend$services$image_derivative_cache$$$function__2_collect_cached_derivatives+0x1794>
100bb7c84:     	mov	w27, #0x16              ; =22
100bb7c88:     	ldr	x8, [sp, #0x260]
100bb7c8c:     	cbnz	x8, 0x100bb6364 <_impl_backend$services$image_derivative_cache$$$function__2_collect_cached_derivatives+0x1378>
100bb7c90:     	b	0x100bb6380 <_impl_backend$services$image_derivative_cache$$$function__2_collect_cached_derivatives+0x1394>
100bb7c94:     	mov	x0, x23
100bb7c98:     	bl	0x1024b56e0 <_MAKE_ITERATOR>
100bb7c9c:     	mov	x21, x0
100bb7ca0:     	ldr	x8, [x23]
100bb7ca4:     	subs	x8, x8, #0x1
100bb7ca8:     	str	x8, [x23]
100bb7cac:     	b.ne	0x100bb7cc0 <_impl_backend$services$image_derivative_cache$$$function__2_collect_cached_derivatives+0x2cd4>
100bb7cb0:     	ldr	x8, [x23, #0x8]
100bb7cb4:     	ldr	x8, [x8, #0x30]
100bb7cb8:     	mov	x0, x23
100bb7cbc:     	blr	x8
100bb7cc0:     	cbz	x21, 0x100bb7d64 <_impl_backend$services$image_derivative_cache$$$function__2_collect_cached_derivatives+0x2d78>
100bb7cc4:     	mov	x0, x21
100bb7cc8:     	bl	0x1024089e8 <_Nuitka_Cell_New0>
100bb7ccc:     	stur	x0, [x29, #-0xa0]
100bb7cd0:     	sub	x0, x29, #0xa0
100bb7cd4:     	bl	0x100bb96e4 <_MAKE_GENERATOR_backend$services$image_derivative_cache$$$function__2_collect_cached_derivatives$$$genexpr__1_genexpr>
100bb7cd8:     	mov	x27, x0
100bb7cdc:     	ldr	x8, [x21]
100bb7ce0:     	subs	x8, x8, #0x1
100bb7ce4:     	str	x8, [x21]
100bb7ce8:     	b.ne	0x100bb7cfc <_impl_backend$services$image_derivative_cache$$$function__2_collect_cached_derivatives+0x2d10>
100bb7cec:     	ldr	x8, [x21, #0x8]
100bb7cf0:     	ldr	x8, [x8, #0x30]
100bb7cf4:     	mov	x0, x21
100bb7cf8:     	blr	x8
100bb7cfc:     	ldr	x0, [sp, #0xe0]
100bb7d00:     	mov	x1, x27
100bb7d04:     	bl	0x10256f960 <_BUILTIN_ALL>
100bb7d08:     	mov	x23, x0
100bb7d0c:     	ldr	x8, [x27]
100bb7d10:     	subs	x8, x8, #0x1
100bb7d14:     	str	x8, [x27]
100bb7d18:     	b.ne	0x100bb7d2c <_impl_backend$services$image_derivative_cache$$$function__2_collect_cached_derivatives+0x2d40>
100bb7d1c:     	ldr	x8, [x27, #0x8]
100bb7d20:     	ldr	x8, [x8, #0x30]
100bb7d24:     	mov	x0, x27
100bb7d28:     	blr	x8
100bb7d2c:     	cbz	x23, 0x100bb7d64 <_impl_backend$services$image_derivative_cache$$$function__2_collect_cached_derivatives+0x2d78>
100bb7d30:     	mov	x0, x23
100bb7d34:     	bl	0x100bb94bc <_CHECK_IF_TRUE>
100bb7d38:     	cmp	w0, #0x0
100bb7d3c:     	cset	w21, ne
100bb7d40:     	ldr	x8, [x23]
100bb7d44:     	subs	x8, x8, #0x1
100bb7d48:     	str	x8, [x23]
100bb7d4c:     	b.ne	0x100bb736c <_impl_backend$services$image_derivative_cache$$$function__2_collect_cached_derivatives+0x2380>
100bb7d50:     	ldr	x8, [x23, #0x8]
100bb7d54:     	ldr	x8, [x8, #0x30]
100bb7d58:     	mov	x0, x23
100bb7d5c:     	blr	x8
100bb7d60:     	b	0x100bb736c <_impl_backend$services$image_derivative_cache$$$function__2_collect_cached_derivatives+0x2380>
100bb7d64:     	ldr	x24, [sp, #0xe0]
100bb7d68:     	ldr	q0, [x24, #0x60]
100bb7d6c:     	str	q0, [sp, #0x250]
100bb7d70:     	ldr	x8, [x24, #0x70]
100bb7d74:     	str	x8, [sp, #0x260]
100bb7d78:     	stp	xzr, xzr, [x24, #0x68]
100bb7d7c:     	str	xzr, [x24, #0x60]
100bb7d80:     	mov	w27, #0x1b              ; =27
100bb7d84:     	ldr	x9, [sp, #0xc0]
100bb7d88:     	b	0x100bb64a0 <_impl_backend$services$image_derivative_cache$$$function__2_collect_cached_derivatives+0x14b4>
100bb7d8c:     	adrp	x0, 0x102599000 <dyld_stub_binder+0x102599000>
100bb7d90:     	add	x0, x0, #0x9c7
100bb7d94:     	mov	x1, x23
100bb7d98:     	bl	0x102406f00 <_SET_CURRENT_EXCEPTION_TYPE_COMPLAINT>
100bb7d9c:     	ldr	x0, [sp, #0xe0]
100bb7da0:     	bl	0x100bb4780 <_CHECK_AND_CLEAR_STOP_ITERATION_OCCURRED>
100bb7da4:     	tbz	w0, #0x0, 0x100bb7ddc <_impl_backend$services$image_derivative_cache$$$function__2_collect_cached_derivatives+0x2df0>
100bb7da8:     	ldr	x8, [x21]
100bb7dac:     	add	x8, x8, #0x1
100bb7db0:     	str	x8, [x21]
100bb7db4:     	ldr	x8, [x23]
100bb7db8:     	subs	x8, x8, #0x1
100bb7dbc:     	str	x8, [x23]
100bb7dc0:     	b.eq	0x100bb7dfc <_impl_backend$services$image_derivative_cache$$$function__2_collect_cached_derivatives+0x2e10>
100bb7dc4:     	ldr	x8, [x21]
100bb7dc8:     	subs	x8, x8, #0x1
100bb7dcc:     	str	x8, [x21]
100bb7dd0:     	b.eq	0x100bb7e1c <_impl_backend$services$image_derivative_cache$$$function__2_collect_cached_derivatives+0x2e30>
100bb7dd4:     	cbnz	x28, 0x100bb7e30 <_impl_backend$services$image_derivative_cache$$$function__2_collect_cached_derivatives+0x2e44>
100bb7dd8:     	b	0x100bb7e70 <_impl_backend$services$image_derivative_cache$$$function__2_collect_cached_derivatives+0x2e84>
100bb7ddc:     	ldr	x9, [sp, #0xe0]
100bb7de0:     	ldr	q0, [x9, #0x60]
100bb7de4:     	str	q0, [sp, #0x250]
100bb7de8:     	ldr	x8, [x9, #0x70]
100bb7dec:     	str	x8, [sp, #0x260]
100bb7df0:     	stp	xzr, xzr, [x9, #0x68]
100bb7df4:     	str	xzr, [x9, #0x60]
100bb7df8:     	b	0x100bb7b04 <_impl_backend$services$image_derivative_cache$$$function__2_collect_cached_derivatives+0x2b18>
100bb7dfc:     	ldr	x8, [x23, #0x8]
100bb7e00:     	ldr	x8, [x8, #0x30]
100bb7e04:     	mov	x0, x23
100bb7e08:     	blr	x8
100bb7e0c:     	ldr	x8, [x21]
100bb7e10:     	subs	x8, x8, #0x1
100bb7e14:     	str	x8, [x21]
100bb7e18:     	b.ne	0x100bb7dd4 <_impl_backend$services$image_derivative_cache$$$function__2_collect_cached_derivatives+0x2de8>
100bb7e1c:     	ldr	x8, [x21, #0x8]
100bb7e20:     	ldr	x8, [x8, #0x30]
100bb7e24:     	mov	x0, x21
100bb7e28:     	blr	x8
100bb7e2c:     	cbz	x28, 0x100bb7e70 <_impl_backend$services$image_derivative_cache$$$function__2_collect_cached_derivatives+0x2e84>
100bb7e30:     	ldr	x8, [x28]
100bb7e34:     	subs	x8, x8, #0x1
100bb7e38:     	str	x8, [x28]
100bb7e3c:     	b.ne	0x100bb7e54 <_impl_backend$services$image_derivative_cache$$$function__2_collect_cached_derivatives+0x2e68>
100bb7e40:     	ldr	x8, [x28, #0x8]
100bb7e44:     	ldr	x8, [x8, #0x30]
100bb7e48:     	mov	x0, x28
100bb7e4c:     	blr	x8
100bb7e50:     	ldr	x8, [x28]
100bb7e54:     	subs	x8, x8, #0x1
100bb7e58:     	str	x8, [x28]
100bb7e5c:     	b.ne	0x100bb7e70 <_impl_backend$services$image_derivative_cache$$$function__2_collect_cached_derivatives+0x2e84>
100bb7e60:     	ldr	x8, [x28, #0x8]
100bb7e64:     	ldr	x8, [x8, #0x30]
100bb7e68:     	mov	x0, x28
100bb7e6c:     	blr	x8
100bb7e70:     	mov	x0, x27
100bb7e74:     	mov	x1, x19
100bb7e78:     	mov	x2, x21
100bb7e7c:     	bl	0x102592904 <dyld_stub_binder+0x102592904>
100bb7e80:     	ldr	x8, [x21]
100bb7e84:     	subs	x8, x8, #0x1
100bb7e88:     	str	x8, [x21]
100bb7e8c:     	b.ne	0x100bb7ea0 <_impl_backend$services$image_derivative_cache$$$function__2_collect_cached_derivatives+0x2eb4>
100bb7e90:     	ldr	x8, [x21, #0x8]
100bb7e94:     	ldr	x8, [x8, #0x30]
100bb7e98:     	mov	x0, x21
100bb7e9c:     	blr	x8
100bb7ea0:     	bl	0x1024101dc <_IMPORT_HARD_OS>
100bb7ea4:     	mov	x1, x0
100bb7ea8:     	adrp	x8, 0x102616000 <__MergedGlobals.127+0xaa0>
100bb7eac:     	ldr	x2, [x8, #0x8f0]
100bb7eb0:     	ldr	x0, [sp, #0xe0]
100bb7eb4:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
100bb7eb8:     	cbz	x0, 0x100bb826c <_impl_backend$services$image_derivative_cache$$$function__2_collect_cached_derivatives+0x3280>
100bb7ebc:     	mov	x21, x0
100bb7ec0:     	ldr	x0, [sp, #0xe0]
100bb7ec4:     	ldr	x1, [sp, #0xa8]
100bb7ec8:     	bl	0x10256caac <_OS_PATH_DIRNAME>
100bb7ecc:     	cbz	x0, 0x100bb81f0 <_impl_backend$services$image_derivative_cache$$$function__2_collect_cached_derivatives+0x3204>
100bb7ed0:     	mov	x26, x0
100bb7ed4:     	mov	w8, #0x27               ; =39
100bb7ed8:     	ldr	x9, [sp, #0x88]
100bb7edc:     	str	w8, [x9, #0x28]
100bb7ee0:     	stur	x0, [x29, #-0xc0]
100bb7ee4:     	adrp	x8, 0x102616000 <__MergedGlobals.127+0xaa0>
100bb7ee8:     	add	x8, x8, #0x8d8
100bb7eec:     	ldr	x9, [x8]
100bb7ef0:     	ldr	x4, [x8, #0x20]
100bb7ef4:     	sub	x2, x29, #0xc0
100bb7ef8:     	add	x3, x9, #0x18
100bb7efc:     	ldr	x0, [sp, #0xe0]
100bb7f00:     	mov	x1, x21
100bb7f04:     	bl	0x10241b82c <_CALL_FUNCTION_WITH_ARGS1_KW_SPLIT>
100bb7f08:     	mov	x23, x0
100bb7f0c:     	ldr	x8, [x21]
100bb7f10:     	subs	x8, x8, #0x1
100bb7f14:     	str	x8, [x21]
100bb7f18:     	b.eq	0x100bb8238 <_impl_backend$services$image_derivative_cache$$$function__2_collect_cached_derivatives+0x324c>
100bb7f1c:     	ldr	x8, [x26]
100bb7f20:     	subs	x8, x8, #0x1
100bb7f24:     	str	x8, [x26]
100bb7f28:     	b.eq	0x100bb8258 <_impl_backend$services$image_derivative_cache$$$function__2_collect_cached_derivatives+0x326c>
100bb7f2c:     	cbz	x23, 0x100bb826c <_impl_backend$services$image_derivative_cache$$$function__2_collect_cached_derivatives+0x3280>
100bb7f30:     	ldr	x8, [x23]
100bb7f34:     	subs	x8, x8, #0x1
100bb7f38:     	str	x8, [x23]
100bb7f3c:     	b.ne	0x100bb7f50 <_impl_backend$services$image_derivative_cache$$$function__2_collect_cached_derivatives+0x2f64>
100bb7f40:     	ldr	x8, [x23, #0x8]
100bb7f44:     	ldr	x8, [x8, #0x30]
100bb7f48:     	mov	x0, x23
100bb7f4c:     	blr	x8
100bb7f50:     	adrp	x8, 0x1025d0000 <_Nuitka_Loader_Type+0x30>
100bb7f54:     	add	x8, x8, #0xf78
100bb7f58:     	ldr	x1, [x8, #0x268]
100bb7f5c:     	ldr	x0, [sp, #0xa8]
100bb7f60:     	bl	0x1024236d0 <_BINARY_OPERATION_ADD_OBJECT_OBJECT_UNICODE>
100bb7f64:     	cbz	x0, 0x100bb8310 <_impl_backend$services$image_derivative_cache$$$function__2_collect_cached_derivatives+0x3324>
100bb7f68:     	mov	x21, x0
100bb7f6c:     	bl	0x100bb9714 <_module_var_accessor_backend$services$image_derivative_cache$secrets>
100bb7f70:     	cbz	x0, 0x100bb8bf0 <_impl_backend$services$image_derivative_cache$$$function__2_collect_cached_derivatives+0x3c04>
100bb7f74:     	mov	x1, x0
100bb7f78:     	mov	w8, #0x28               ; =40
100bb7f7c:     	ldr	x9, [sp, #0x88]
100bb7f80:     	str	w8, [x9, #0x28]
100bb7f84:     	adrp	x8, 0x102616000 <__MergedGlobals.127+0xaa0>
100bb7f88:     	add	x8, x8, #0x908
100bb7f8c:     	ldp	x2, x8, [x8]
100bb7f90:     	ldr	x3, [x8, #0x18]
100bb7f94:     	ldr	x0, [sp, #0xe0]
100bb7f98:     	bl	0x102575514 <_CALL_METHOD_WITH_SINGLE_ARG>
100bb7f9c:     	cbz	x0, 0x100bb8294 <_impl_backend$services$image_derivative_cache$$$function__2_collect_cached_derivatives+0x32a8>
100bb7fa0:     	mov	x23, x0
100bb7fa4:     	mov	x0, x21
100bb7fa8:     	mov	x1, x23
100bb7fac:     	bl	0x1024238a0 <_BINARY_OPERATION_ADD_OBJECT_OBJECT_OBJECT>
100bb7fb0:     	mov	x24, x0
100bb7fb4:     	ldr	x8, [x21]
100bb7fb8:     	subs	x8, x8, #0x1
100bb7fbc:     	str	x8, [x21]
100bb7fc0:     	b.eq	0x100bb82dc <_impl_backend$services$image_derivative_cache$$$function__2_collect_cached_derivatives+0x32f0>
100bb7fc4:     	ldr	x8, [x23]
100bb7fc8:     	subs	x8, x8, #0x1
100bb7fcc:     	str	x8, [x23]
100bb7fd0:     	b.eq	0x100bb82fc <_impl_backend$services$image_derivative_cache$$$function__2_collect_cached_derivatives+0x3310>
100bb7fd4:     	cbz	x24, 0x100bb8310 <_impl_backend$services$image_derivative_cache$$$function__2_collect_cached_derivatives+0x3324>
100bb7fd8:     	adrp	x8, 0x102616000 <__MergedGlobals.127+0xaa0>
100bb7fdc:     	ldr	x1, [x8, #0x918]
100bb7fe0:     	mov	x0, x24
100bb7fe4:     	bl	0x1024236d0 <_BINARY_OPERATION_ADD_OBJECT_OBJECT_UNICODE>
100bb7fe8:     	mov	x26, x0
100bb7fec:     	ldr	x8, [x24]
100bb7ff0:     	subs	x8, x8, #0x1
100bb7ff4:     	str	x8, [x24]
100bb7ff8:     	b.ne	0x100bb800c <_impl_backend$services$image_derivative_cache$$$function__2_collect_cached_derivatives+0x3020>
100bb7ffc:     	ldr	x8, [x24, #0x8]
100bb8000:     	ldr	x8, [x8, #0x30]
100bb8004:     	mov	x0, x24
100bb8008:     	blr	x8
100bb800c:     	cbz	x26, 0x100bb8314 <_impl_backend$services$image_derivative_cache$$$function__2_collect_cached_derivatives+0x3328>
100bb8010:     	adrp	x8, 0x1025d0000 <_Nuitka_Loader_Type+0x30>
100bb8014:     	add	x8, x8, #0xf78
100bb8018:     	ldr	x2, [x8, #0x1a8]
100bb801c:     	adrp	x8, 0x102616000 <__MergedGlobals.127+0xaa0>
100bb8020:     	ldr	x4, [x8, #0x880]
100bb8024:     	str	xzr, [sp]
100bb8028:     	ldr	x0, [sp, #0xe0]
100bb802c:     	mov	x1, x26
100bb8030:     	mov	x3, #0x0                ; =0
100bb8034:     	mov	x5, #0x0                ; =0
100bb8038:     	mov	x6, #0x0                ; =0
100bb803c:     	mov	x7, #0x0                ; =0
100bb8040:     	bl	0x10240c868 <_BUILTIN_OPEN>
100bb8044:     	cbz	x0, 0x100bb8410 <_impl_backend$services$image_derivative_cache$$$function__2_collect_cached_derivatives+0x3424>
100bb8048:     	mov	x24, x0
100bb804c:     	adrp	x8, 0x1025d0000 <_Nuitka_Loader_Type+0x30>
100bb8050:     	add	x8, x8, #0xf78
100bb8054:     	ldr	x2, [x8, #0xb0]
100bb8058:     	ldr	x0, [sp, #0xe0]
100bb805c:     	mov	x1, x24
100bb8060:     	bl	0x102421048 <_LOOKUP_SPECIAL>
100bb8064:     	cbz	x0, 0x100bb8350 <_impl_backend$services$image_derivative_cache$$$function__2_collect_cached_derivatives+0x3364>
100bb8068:     	mov	x21, x0
100bb806c:     	mov	w8, #0x2a               ; =42
100bb8070:     	ldr	x9, [sp, #0x88]
100bb8074:     	str	w8, [x9, #0x28]
100bb8078:     	ldr	x0, [sp, #0xe0]
100bb807c:     	mov	x1, x21
100bb8080:     	bl	0x102569fa0 <_CALL_FUNCTION_NO_ARGS>
100bb8084:     	str	x0, [sp, #0x70]
100bb8088:     	ldr	x8, [x21]
100bb808c:     	subs	x8, x8, #0x1
100bb8090:     	str	x8, [x21]
100bb8094:     	b.ne	0x100bb80a8 <_impl_backend$services$image_derivative_cache$$$function__2_collect_cached_derivatives+0x30bc>
100bb8098:     	ldr	x8, [x21, #0x8]
100bb809c:     	ldr	x8, [x8, #0x30]
100bb80a0:     	mov	x0, x21
100bb80a4:     	blr	x8
100bb80a8:     	ldr	x8, [sp, #0x70]
100bb80ac:     	cbz	x8, 0x100bb8350 <_impl_backend$services$image_derivative_cache$$$function__2_collect_cached_derivatives+0x3364>
100bb80b0:     	adrp	x8, 0x1025d0000 <_Nuitka_Loader_Type+0x30>
100bb80b4:     	add	x8, x8, #0xf78
100bb80b8:     	ldr	x2, [x8, #0xb8]
100bb80bc:     	ldr	x0, [sp, #0xe0]
100bb80c0:     	mov	x1, x24
100bb80c4:     	bl	0x102421048 <_LOOKUP_SPECIAL>
100bb80c8:     	str	x0, [sp, #0xc0]
100bb80cc:     	cbz	x0, 0x100bb87f4 <_impl_backend$services$image_derivative_cache$$$function__2_collect_cached_derivatives+0x3808>
100bb80d0:     	ldr	x9, [sp, #0x70]
100bb80d4:     	ldr	x8, [x9]
100bb80d8:     	add	x8, x8, #0x1
100bb80dc:     	str	x8, [x9]
100bb80e0:     	ldr	x8, [sp, #0xa0]
100bb80e4:     	cbz	x8, 0x100bb810c <_impl_backend$services$image_derivative_cache$$$function__2_collect_cached_derivatives+0x3120>
100bb80e8:     	ldr	x9, [sp, #0xa0]
100bb80ec:     	ldr	x8, [x9]
100bb80f0:     	subs	x8, x8, #0x1
100bb80f4:     	str	x8, [x9]
100bb80f8:     	b.ne	0x100bb810c <_impl_backend$services$image_derivative_cache$$$function__2_collect_cached_derivatives+0x3120>
100bb80fc:     	ldr	x0, [sp, #0xa0]
100bb8100:     	ldr	x8, [x0, #0x8]
100bb8104:     	ldr	x8, [x8, #0x30]
100bb8108:     	blr	x8
100bb810c:     	bl	0x100bb9124 <_module_var_accessor_backend$services$image_derivative_cache$json>
100bb8110:     	cbz	x0, 0x100bb8c4c <_impl_backend$services$image_derivative_cache$$$function__2_collect_cached_derivatives+0x3c60>
100bb8114:     	mov	x1, x0
100bb8118:     	adrp	x8, 0x102616000 <__MergedGlobals.127+0xaa0>
100bb811c:     	ldr	x2, [x8, #0x920]
100bb8120:     	ldr	x0, [sp, #0xe0]
100bb8124:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
100bb8128:     	cbz	x0, 0x100bb8680 <_impl_backend$services$image_derivative_cache$$$function__2_collect_cached_derivatives+0x3694>
100bb812c:     	mov	x21, x0
100bb8130:     	mov	w8, #0x2b               ; =43
100bb8134:     	ldr	x9, [sp, #0x88]
100bb8138:     	str	w8, [x9, #0x28]
100bb813c:     	ldr	x8, [sp, #0x70]
100bb8140:     	stp	x27, x8, [x29, #-0xc0]
100bb8144:     	adrp	x8, 0x102616000 <__MergedGlobals.127+0xaa0>
100bb8148:     	add	x8, x8, #0x928
100bb814c:     	ldp	x9, x4, [x8]
100bb8150:     	sub	x2, x29, #0xc0
100bb8154:     	add	x3, x9, #0x18
100bb8158:     	ldr	x0, [sp, #0xe0]
100bb815c:     	mov	x1, x21
100bb8160:     	bl	0x10241bfa0 <_CALL_FUNCTION_WITH_ARGS2_KW_SPLIT>
100bb8164:     	mov	x23, x0
100bb8168:     	ldr	x8, [x21]
100bb816c:     	subs	x8, x8, #0x1
100bb8170:     	str	x8, [x21]
100bb8174:     	b.ne	0x100bb8188 <_impl_backend$services$image_derivative_cache$$$function__2_collect_cached_derivatives+0x319c>
100bb8178:     	ldr	x8, [x21, #0x8]
100bb817c:     	ldr	x8, [x8, #0x30]
100bb8180:     	mov	x0, x21
100bb8184:     	blr	x8
100bb8188:     	cbz	x23, 0x100bb8680 <_impl_backend$services$image_derivative_cache$$$function__2_collect_cached_derivatives+0x3694>
100bb818c:     	ldr	x8, [x23]
100bb8190:     	subs	x8, x8, #0x1
100bb8194:     	str	x8, [x23]
100bb8198:     	b.ne	0x100bb81ac <_impl_backend$services$image_derivative_cache$$$function__2_collect_cached_derivatives+0x31c0>
100bb819c:     	ldr	x8, [x23, #0x8]
100bb81a0:     	ldr	x8, [x8, #0x30]
100bb81a4:     	mov	x0, x23
100bb81a8:     	blr	x8
100bb81ac:     	mov	w8, #0x2a               ; =42
100bb81b0:     	ldr	x9, [sp, #0x88]
100bb81b4:     	str	w8, [x9, #0x28]
100bb81b8:     	adrp	x8, 0x102616000 <__MergedGlobals.127+0xaa0>
100bb81bc:     	ldr	x2, [x8, #0x898]
100bb81c0:     	ldr	x0, [sp, #0xe0]
100bb81c4:     	ldr	x1, [sp, #0xc0]
100bb81c8:     	bl	0x102570d5c <_CALL_FUNCTION_WITH_POS_ARGS3>
100bb81cc:     	cbz	x0, 0x100bb8918 <_impl_backend$services$image_derivative_cache$$$function__2_collect_cached_derivatives+0x392c>
100bb81d0:     	ldr	x8, [x0]
100bb81d4:     	subs	x8, x8, #0x1
100bb81d8:     	str	x8, [x0]
100bb81dc:     	b.ne	0x100bb894c <_impl_backend$services$image_derivative_cache$$$function__2_collect_cached_derivatives+0x3960>
100bb81e0:     	ldr	x8, [x0, #0x8]
100bb81e4:     	ldr	x8, [x8, #0x30]
100bb81e8:     	blr	x8
100bb81ec:     	b	0x100bb894c <_impl_backend$services$image_derivative_cache$$$function__2_collect_cached_derivatives+0x3960>
100bb81f0:     	ldr	x9, [sp, #0xe0]
100bb81f4:     	ldr	q0, [x9, #0x60]
100bb81f8:     	str	q0, [sp, #0x250]
100bb81fc:     	ldr	x8, [x9, #0x70]
100bb8200:     	str	x8, [sp, #0x260]
100bb8204:     	stp	xzr, xzr, [x9, #0x68]
100bb8208:     	str	xzr, [x9, #0x60]
100bb820c:     	ldr	x8, [x21]
100bb8210:     	subs	x8, x8, #0x1
100bb8214:     	str	x8, [x21]
100bb8218:     	b.ne	0x100bb822c <_impl_backend$services$image_derivative_cache$$$function__2_collect_cached_derivatives+0x3240>
100bb821c:     	ldr	x8, [x21, #0x8]
100bb8220:     	ldr	x8, [x8, #0x30]
100bb8224:     	mov	x0, x21
100bb8228:     	blr	x8
100bb822c:     	mov	x26, #0x0               ; =0
100bb8230:     	mov	w21, #0x27              ; =39
100bb8234:     	b	0x100bb7c74 <_impl_backend$services$image_derivative_cache$$$function__2_collect_cached_derivatives+0x2c88>
100bb8238:     	ldr	x8, [x21, #0x8]
100bb823c:     	ldr	x8, [x8, #0x30]
100bb8240:     	mov	x0, x21
100bb8244:     	blr	x8
100bb8248:     	ldr	x8, [x26]
100bb824c:     	subs	x8, x8, #0x1
100bb8250:     	str	x8, [x26]
100bb8254:     	b.ne	0x100bb7f2c <_impl_backend$services$image_derivative_cache$$$function__2_collect_cached_derivatives+0x2f40>
100bb8258:     	ldr	x8, [x26, #0x8]
100bb825c:     	ldr	x8, [x8, #0x30]
100bb8260:     	mov	x0, x26
100bb8264:     	blr	x8
100bb8268:     	cbnz	x23, 0x100bb7f30 <_impl_backend$services$image_derivative_cache$$$function__2_collect_cached_derivatives+0x2f44>
100bb826c:     	mov	x26, #0x0               ; =0
100bb8270:     	ldr	x24, [sp, #0xe0]
100bb8274:     	ldr	q0, [x24, #0x60]
100bb8278:     	str	q0, [sp, #0x250]
100bb827c:     	ldr	x8, [x24, #0x70]
100bb8280:     	str	x8, [sp, #0x260]
100bb8284:     	stp	xzr, xzr, [x24, #0x68]
100bb8288:     	str	xzr, [x24, #0x60]
100bb828c:     	mov	w21, #0x27              ; =39
100bb8290:     	b	0x100bb797c <_impl_backend$services$image_derivative_cache$$$function__2_collect_cached_derivatives+0x2990>
100bb8294:     	ldr	x9, [sp, #0xe0]
100bb8298:     	ldr	q0, [x9, #0x60]
100bb829c:     	str	q0, [sp, #0x250]
100bb82a0:     	ldr	x8, [x9, #0x70]
100bb82a4:     	str	x8, [sp, #0x260]
100bb82a8:     	stp	xzr, xzr, [x9, #0x68]
100bb82ac:     	str	xzr, [x9, #0x60]
100bb82b0:     	ldr	x8, [x21]
100bb82b4:     	subs	x8, x8, #0x1
100bb82b8:     	str	x8, [x21]
100bb82bc:     	b.ne	0x100bb82d0 <_impl_backend$services$image_derivative_cache$$$function__2_collect_cached_derivatives+0x32e4>
100bb82c0:     	ldr	x8, [x21, #0x8]
100bb82c4:     	ldr	x8, [x8, #0x30]
100bb82c8:     	mov	x0, x21
100bb82cc:     	blr	x8
100bb82d0:     	mov	x26, #0x0               ; =0
100bb82d4:     	mov	w21, #0x28              ; =40
100bb82d8:     	b	0x100bb7c74 <_impl_backend$services$image_derivative_cache$$$function__2_collect_cached_derivatives+0x2c88>
100bb82dc:     	ldr	x8, [x21, #0x8]
100bb82e0:     	ldr	x8, [x8, #0x30]
100bb82e4:     	mov	x0, x21
100bb82e8:     	blr	x8
100bb82ec:     	ldr	x8, [x23]
100bb82f0:     	subs	x8, x8, #0x1
100bb82f4:     	str	x8, [x23]
100bb82f8:     	b.ne	0x100bb7fd4 <_impl_backend$services$image_derivative_cache$$$function__2_collect_cached_derivatives+0x2fe8>
100bb82fc:     	ldr	x8, [x23, #0x8]
100bb8300:     	ldr	x8, [x8, #0x30]
100bb8304:     	mov	x0, x23
100bb8308:     	blr	x8
100bb830c:     	cbnz	x24, 0x100bb7fd8 <_impl_backend$services$image_derivative_cache$$$function__2_collect_cached_derivatives+0x2fec>
100bb8310:     	mov	x26, #0x0               ; =0
100bb8314:     	ldr	x24, [sp, #0xe0]
100bb8318:     	ldr	q0, [x24, #0x60]
100bb831c:     	str	q0, [sp, #0x250]
100bb8320:     	ldr	x8, [x24, #0x70]
100bb8324:     	str	x8, [sp, #0x260]
100bb8328:     	stp	xzr, xzr, [x24, #0x68]
100bb832c:     	str	xzr, [x24, #0x60]
100bb8330:     	mov	w21, #0x28              ; =40
100bb8334:     	b	0x100bb797c <_impl_backend$services$image_derivative_cache$$$function__2_collect_cached_derivatives+0x2990>
100bb8338:     	adrp	x8, 0x102616000 <__MergedGlobals.127+0xaa0>
100bb833c:     	ldr	x2, [x8, #0x878]
100bb8340:     	add	x1, sp, #0x250
100bb8344:     	ldr	x0, [sp, #0xe0]
100bb8348:     	bl	0x10256ea78 <_RAISE_CURRENT_EXCEPTION_NAME_ERROR>
100bb834c:     	b	0x100bb7b00 <_impl_backend$services$image_derivative_cache$$$function__2_collect_cached_derivatives+0x2b14>
100bb8350:     	str	xzr, [sp, #0xc0]
100bb8354:     	str	xzr, [sp, #0x70]
100bb8358:     	ldr	x9, [sp, #0xe0]
100bb835c:     	ldr	q0, [x9, #0x60]
100bb8360:     	str	q0, [sp, #0x250]
100bb8364:     	ldr	x8, [x9, #0x70]
100bb8368:     	str	x8, [sp, #0x260]
100bb836c:     	stp	xzr, xzr, [x9, #0x68]
100bb8370:     	str	xzr, [x9, #0x60]
100bb8374:     	mov	w21, #0x2a              ; =42
100bb8378:     	ldr	q0, [sp, #0x250]
100bb837c:     	str	q0, [sp, #0x1b0]
100bb8380:     	ldr	x8, [sp, #0x260]
100bb8384:     	str	x8, [sp, #0x1c0]
100bb8388:     	str	xzr, [sp, #0x260]
100bb838c:     	str	xzr, [sp, #0x250]
100bb8390:     	str	xzr, [sp, #0x258]
100bb8394:     	ldr	x8, [x24]
100bb8398:     	subs	x8, x8, #0x1
100bb839c:     	str	x8, [x24]
100bb83a0:     	b.ne	0x100bb83b4 <_impl_backend$services$image_derivative_cache$$$function__2_collect_cached_derivatives+0x33c8>
100bb83a4:     	ldr	x8, [x24, #0x8]
100bb83a8:     	ldr	x8, [x8, #0x30]
100bb83ac:     	mov	x0, x24
100bb83b0:     	blr	x8
100bb83b4:     	ldr	x8, [sp, #0x70]
100bb83b8:     	cbz	x8, 0x100bb83e0 <_impl_backend$services$image_derivative_cache$$$function__2_collect_cached_derivatives+0x33f4>
100bb83bc:     	ldr	x9, [sp, #0x70]
100bb83c0:     	ldr	x8, [x9]
100bb83c4:     	subs	x8, x8, #0x1
100bb83c8:     	str	x8, [x9]
100bb83cc:     	b.ne	0x100bb83e0 <_impl_backend$services$image_derivative_cache$$$function__2_collect_cached_derivatives+0x33f4>
100bb83d0:     	ldr	x0, [sp, #0x70]
100bb83d4:     	ldr	x8, [x0, #0x8]
100bb83d8:     	ldr	x8, [x8, #0x30]
100bb83dc:     	blr	x8
100bb83e0:     	ldr	x8, [sp, #0xc0]
100bb83e4:     	cbz	x8, 0x100bb843c <_impl_backend$services$image_derivative_cache$$$function__2_collect_cached_derivatives+0x3450>
100bb83e8:     	ldr	x9, [sp, #0xc0]
100bb83ec:     	ldr	x8, [x9]
100bb83f0:     	subs	x8, x8, #0x1
100bb83f4:     	str	x8, [x9]
100bb83f8:     	b.ne	0x100bb843c <_impl_backend$services$image_derivative_cache$$$function__2_collect_cached_derivatives+0x3450>
100bb83fc:     	ldr	x0, [sp, #0xc0]
100bb8400:     	ldr	x8, [x0, #0x8]
100bb8404:     	ldr	x8, [x8, #0x30]
100bb8408:     	blr	x8
100bb840c:     	b	0x100bb843c <_impl_backend$services$image_derivative_cache$$$function__2_collect_cached_derivatives+0x3450>
100bb8410:     	ldr	x9, [sp, #0xe0]
100bb8414:     	ldr	q0, [x9, #0x60]
100bb8418:     	str	q0, [sp, #0x250]
100bb841c:     	ldr	x8, [x9, #0x70]
100bb8420:     	str	x8, [sp, #0x260]
100bb8424:     	stp	xzr, xzr, [x9, #0x68]
100bb8428:     	str	xzr, [x9, #0x60]
100bb842c:     	str	x8, [sp, #0x1c0]
100bb8430:     	ldr	q0, [sp, #0x250]
100bb8434:     	str	q0, [sp, #0x1b0]
100bb8438:     	mov	w21, #0x2a              ; =42
100bb843c:     	ldr	q0, [sp, #0x1b0]
100bb8440:     	str	q0, [sp, #0x250]
100bb8444:     	ldr	x8, [sp, #0x1c0]
100bb8448:     	str	x8, [sp, #0x260]
100bb844c:     	ldr	q0, [sp, #0x250]
100bb8450:     	str	q0, [sp, #0x190]
100bb8454:     	ldr	x8, [sp, #0x260]
100bb8458:     	str	x8, [sp, #0x1a0]
100bb845c:     	str	xzr, [sp, #0x260]
100bb8460:     	str	xzr, [sp, #0x250]
100bb8464:     	str	xzr, [sp, #0x258]
100bb8468:     	ldr	x8, [sp, #0xe0]
100bb846c:     	ldr	x28, [x8, #0x140]
100bb8470:     	cbz	x28, 0x100bb8480 <_impl_backend$services$image_derivative_cache$$$function__2_collect_cached_derivatives+0x3494>
100bb8474:     	ldr	x8, [x28]
100bb8478:     	add	x8, x8, #0x1
100bb847c:     	str	x8, [x28]
100bb8480:     	ldr	x23, [sp, #0x1a0]
100bb8484:     	cbz	x23, 0x100bb84b0 <_impl_backend$services$image_derivative_cache$$$function__2_collect_cached_derivatives+0x34c4>
100bb8488:     	cbz	w21, 0x100bb84e8 <_impl_backend$services$image_derivative_cache$$$function__2_collect_cached_derivatives+0x34fc>
100bb848c:     	ldr	x0, [sp, #0x88]
100bb8490:     	mov	x1, x21
100bb8494:     	bl	0x102443930 <_MAKE_TRACEBACK>
100bb8498:     	mov	x21, x0
100bb849c:     	str	x23, [x0, #0x10]
100bb84a0:     	ldr	x8, [x23]
100bb84a4:     	add	x8, x8, #0x1
100bb84a8:     	str	x8, [x23]
100bb84ac:     	b	0x100bb84c0 <_impl_backend$services$image_derivative_cache$$$function__2_collect_cached_derivatives+0x34d4>
100bb84b0:     	ldr	x0, [sp, #0x88]
100bb84b4:     	mov	x1, x21
100bb84b8:     	bl	0x102443930 <_MAKE_TRACEBACK>
100bb84bc:     	mov	x21, x0
100bb84c0:     	ldr	x0, [sp, #0x1a0]
100bb84c4:     	cbz	x0, 0x100bb84e4 <_impl_backend$services$image_derivative_cache$$$function__2_collect_cached_derivatives+0x34f8>
100bb84c8:     	ldr	x8, [x0]
100bb84cc:     	subs	x8, x8, #0x1
100bb84d0:     	str	x8, [x0]
100bb84d4:     	b.ne	0x100bb84e4 <_impl_backend$services$image_derivative_cache$$$function__2_collect_cached_derivatives+0x34f8>
100bb84d8:     	ldr	x8, [x0, #0x8]
100bb84dc:     	ldr	x8, [x8, #0x30]
100bb84e0:     	blr	x8
100bb84e4:     	str	x21, [sp, #0x1a0]
100bb84e8:     	add	x1, sp, #0x190
100bb84ec:     	ldr	x21, [sp, #0xe0]
100bb84f0:     	mov	x0, x21
100bb84f4:     	bl	0x100bb9248 <_PUBLISH_CURRENT_EXCEPTION>
100bb84f8:     	mov	x0, x21
100bb84fc:     	mov	x1, x26
100bb8500:     	bl	0x10256c80c <_OS_PATH_FILE_EXISTS>
100bb8504:     	cbz	x0, 0x100bb85c4 <_impl_backend$services$image_derivative_cache$$$function__2_collect_cached_derivatives+0x35d8>
100bb8508:     	mov	x21, x0
100bb850c:     	bl	0x100bb94bc <_CHECK_IF_TRUE>
100bb8510:     	cmn	w0, #0x1
100bb8514:     	b.eq	0x100bb85e4 <_impl_backend$services$image_derivative_cache$$$function__2_collect_cached_derivatives+0x35f8>
100bb8518:     	mov	x23, x0
100bb851c:     	ldr	x8, [x21]
100bb8520:     	subs	x8, x8, #0x1
100bb8524:     	str	x8, [x21]
100bb8528:     	b.ne	0x100bb853c <_impl_backend$services$image_derivative_cache$$$function__2_collect_cached_derivatives+0x3550>
100bb852c:     	ldr	x8, [x21, #0x8]
100bb8530:     	ldr	x8, [x8, #0x30]
100bb8534:     	mov	x0, x21
100bb8538:     	blr	x8
100bb853c:     	cbz	w23, 0x100bb8588 <_impl_backend$services$image_derivative_cache$$$function__2_collect_cached_derivatives+0x359c>
100bb8540:     	bl	0x1024101dc <_IMPORT_HARD_OS>
100bb8544:     	mov	x1, x0
100bb8548:     	mov	w8, #0x2f               ; =47
100bb854c:     	ldr	x9, [sp, #0x88]
100bb8550:     	str	w8, [x9, #0x28]
100bb8554:     	adrp	x8, 0x102616000 <__MergedGlobals.127+0xaa0>
100bb8558:     	ldr	x2, [x8, #0x940]
100bb855c:     	ldr	x0, [sp, #0xe0]
100bb8560:     	mov	x3, x26
100bb8564:     	bl	0x102575514 <_CALL_METHOD_WITH_SINGLE_ARG>
100bb8568:     	cbz	x0, 0x100bb87fc <_impl_backend$services$image_derivative_cache$$$function__2_collect_cached_derivatives+0x3810>
100bb856c:     	ldr	x8, [x0]
100bb8570:     	subs	x8, x8, #0x1
100bb8574:     	str	x8, [x0]
100bb8578:     	b.ne	0x100bb8588 <_impl_backend$services$image_derivative_cache$$$function__2_collect_cached_derivatives+0x359c>
100bb857c:     	ldr	x8, [x0, #0x8]
100bb8580:     	ldr	x8, [x8, #0x30]
100bb8584:     	blr	x8
100bb8588:     	add	x1, sp, #0x250
100bb858c:     	ldr	x0, [sp, #0xe0]
100bb8590:     	bl	0x10241475c <_RERAISE_EXCEPTION>
100bb8594:     	tbz	w0, #0x0, 0x100bb8c3c <_impl_backend$services$image_derivative_cache$$$function__2_collect_cached_derivatives+0x3c50>
100bb8598:     	mov	w21, #0x0               ; =0
100bb859c:     	ldr	x8, [sp, #0x260]
100bb85a0:     	cbz	x8, 0x100bb8624 <_impl_backend$services$image_derivative_cache$$$function__2_collect_cached_derivatives+0x3638>
100bb85a4:     	ldr	x9, [x8, #0x18]
100bb85a8:     	ldr	x10, [sp, #0x88]
100bb85ac:     	cmp	x9, x10
100bb85b0:     	b.ne	0x100bb8624 <_impl_backend$services$image_derivative_cache$$$function__2_collect_cached_derivatives+0x3638>
100bb85b4:     	ldr	w8, [x8, #0x24]
100bb85b8:     	ldr	x9, [sp, #0x88]
100bb85bc:     	str	w8, [x9, #0x28]
100bb85c0:     	b	0x100bb8624 <_impl_backend$services$image_derivative_cache$$$function__2_collect_cached_derivatives+0x3638>
100bb85c4:     	ldr	x9, [sp, #0xe0]
100bb85c8:     	ldr	q0, [x9, #0x60]
100bb85cc:     	str	q0, [sp, #0x250]
100bb85d0:     	ldr	x8, [x9, #0x70]
100bb85d4:     	str	x8, [sp, #0x260]
100bb85d8:     	stp	xzr, xzr, [x9, #0x68]
100bb85dc:     	str	xzr, [x9, #0x60]
100bb85e0:     	b	0x100bb8620 <_impl_backend$services$image_derivative_cache$$$function__2_collect_cached_derivatives+0x3634>
100bb85e4:     	ldr	x9, [sp, #0xe0]
100bb85e8:     	ldr	q0, [x9, #0x60]
100bb85ec:     	str	q0, [sp, #0x250]
100bb85f0:     	ldr	x8, [x9, #0x70]
100bb85f4:     	str	x8, [sp, #0x260]
100bb85f8:     	stp	xzr, xzr, [x9, #0x68]
100bb85fc:     	str	xzr, [x9, #0x60]
100bb8600:     	ldr	x8, [x21]
100bb8604:     	subs	x8, x8, #0x1
100bb8608:     	str	x8, [x21]
100bb860c:     	b.ne	0x100bb8620 <_impl_backend$services$image_derivative_cache$$$function__2_collect_cached_derivatives+0x3634>
100bb8610:     	ldr	x8, [x21, #0x8]
100bb8614:     	ldr	x8, [x8, #0x30]
100bb8618:     	mov	x0, x21
100bb861c:     	blr	x8
100bb8620:     	mov	w21, #0x2e              ; =46
100bb8624:     	ldr	q0, [sp, #0x250]
100bb8628:     	str	q0, [sp, #0x170]
100bb862c:     	ldr	x8, [sp, #0x260]
100bb8630:     	str	x8, [sp, #0x180]
100bb8634:     	str	xzr, [sp, #0x260]
100bb8638:     	str	xzr, [sp, #0x250]
100bb863c:     	str	xzr, [sp, #0x258]
100bb8640:     	ldr	x8, [sp, #0xe0]
100bb8644:     	ldr	x0, [x8, #0x140]
100bb8648:     	str	x28, [x8, #0x140]
100bb864c:     	cbz	x0, 0x100bb866c <_impl_backend$services$image_derivative_cache$$$function__2_collect_cached_derivatives+0x3680>
100bb8650:     	ldr	x8, [x0]
100bb8654:     	subs	x8, x8, #0x1
100bb8658:     	str	x8, [x0]
100bb865c:     	b.ne	0x100bb866c <_impl_backend$services$image_derivative_cache$$$function__2_collect_cached_derivatives+0x3680>
100bb8660:     	ldr	x8, [x0, #0x8]
100bb8664:     	ldr	x8, [x8, #0x30]
100bb8668:     	blr	x8
100bb866c:     	ldr	q0, [sp, #0x170]
100bb8670:     	str	q0, [sp, #0x250]
100bb8674:     	ldr	x8, [sp, #0x180]
100bb8678:     	str	x8, [sp, #0x260]
100bb867c:     	b	0x100bb7c74 <_impl_backend$services$image_derivative_cache$$$function__2_collect_cached_derivatives+0x2c88>
100bb8680:     	ldr	x9, [sp, #0xe0]
100bb8684:     	ldr	q0, [x9, #0x60]
100bb8688:     	str	q0, [sp, #0x250]
100bb868c:     	ldr	x8, [x9, #0x70]
100bb8690:     	str	x8, [sp, #0x260]
100bb8694:     	stp	xzr, xzr, [x9, #0x68]
100bb8698:     	str	xzr, [x9, #0x60]
100bb869c:     	ldr	q0, [sp, #0x250]
100bb86a0:     	stur	q0, [x29, #-0xc0]
100bb86a4:     	ldr	x8, [sp, #0x260]
100bb86a8:     	stur	x8, [x29, #-0xb0]
100bb86ac:     	str	xzr, [sp, #0x260]
100bb86b0:     	str	xzr, [sp, #0x250]
100bb86b4:     	str	xzr, [sp, #0x258]
100bb86b8:     	ldr	x8, [sp, #0xe0]
100bb86bc:     	ldr	x23, [x8, #0x140]
100bb86c0:     	cbz	x23, 0x100bb86d0 <_impl_backend$services$image_derivative_cache$$$function__2_collect_cached_derivatives+0x36e4>
100bb86c4:     	ldr	x8, [x23]
100bb86c8:     	add	x8, x8, #0x1
100bb86cc:     	str	x8, [x23]
100bb86d0:     	ldur	x28, [x29, #-0xb0]
100bb86d4:     	ldr	x0, [sp, #0x88]
100bb86d8:     	mov	w1, #0x2b               ; =43
100bb86dc:     	bl	0x102443930 <_MAKE_TRACEBACK>
100bb86e0:     	mov	x21, x0
100bb86e4:     	cbz	x28, 0x100bb86f8 <_impl_backend$services$image_derivative_cache$$$function__2_collect_cached_derivatives+0x370c>
100bb86e8:     	str	x28, [x21, #0x10]
100bb86ec:     	ldr	x8, [x28]
100bb86f0:     	add	x8, x8, #0x1
100bb86f4:     	str	x8, [x28]
100bb86f8:     	ldur	x0, [x29, #-0xb0]
100bb86fc:     	cbz	x0, 0x100bb871c <_impl_backend$services$image_derivative_cache$$$function__2_collect_cached_derivatives+0x3730>
100bb8700:     	ldr	x8, [x0]
100bb8704:     	subs	x8, x8, #0x1
100bb8708:     	str	x8, [x0]
100bb870c:     	b.ne	0x100bb871c <_impl_backend$services$image_derivative_cache$$$function__2_collect_cached_derivatives+0x3730>
100bb8710:     	ldr	x8, [x0, #0x8]
100bb8714:     	ldr	x8, [x8, #0x30]
100bb8718:     	blr	x8
100bb871c:     	stur	x21, [x29, #-0xb0]
100bb8720:     	sub	x1, x29, #0xc0
100bb8724:     	ldr	x21, [sp, #0xe0]
100bb8728:     	mov	x0, x21
100bb872c:     	bl	0x100bb9248 <_PUBLISH_CURRENT_EXCEPTION>
100bb8730:     	ldr	x8, [x21, #0x140]
100bb8734:     	ldr	x1, [x8, #0x8]
100bb8738:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100bb873c:     	ldr	x8, [x8, #0xc0]
100bb8740:     	ldr	x2, [x8]
100bb8744:     	mov	x0, x21
100bb8748:     	bl	0x100bb9388 <_EXCEPTION_MATCH_BOOL>
100bb874c:     	mov	x19, x0
100bb8750:     	cbz	w0, 0x100bb8820 <_impl_backend$services$image_derivative_cache$$$function__2_collect_cached_derivatives+0x3834>
100bb8754:     	ldr	x0, [sp, #0xe0]
100bb8758:     	ldr	x8, [x0, #0x140]
100bb875c:     	ldr	x9, [x8, #0x8]
100bb8760:     	ldr	x10, [x8, #0x28]
100bb8764:     	adrp	x11, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100bb8768:     	ldr	x11, [x11, #0x388]
100bb876c:     	cmp	x10, #0x0
100bb8770:     	csel	x10, x11, x10, eq
100bb8774:     	mov	w11, #0x2a              ; =42
100bb8778:     	ldr	x12, [sp, #0x88]
100bb877c:     	str	w11, [x12, #0x28]
100bb8780:     	stp	x9, x8, [x29, #-0xe0]
100bb8784:     	stur	x10, [x29, #-0xd0]
100bb8788:     	sub	x2, x29, #0xe0
100bb878c:     	ldr	x1, [sp, #0xc0]
100bb8790:     	bl	0x10256b2c0 <_CALL_FUNCTION_WITH_ARGS3>
100bb8794:     	cbz	x0, 0x100bb87d0 <_impl_backend$services$image_derivative_cache$$$function__2_collect_cached_derivatives+0x37e4>
100bb8798:     	mov	x21, x0
100bb879c:     	bl	0x100bb94bc <_CHECK_IF_TRUE>
100bb87a0:     	mov	x28, x0
100bb87a4:     	ldr	x8, [x21]
100bb87a8:     	subs	x8, x8, #0x1
100bb87ac:     	str	x8, [x21]
100bb87b0:     	b.ne	0x100bb87c4 <_impl_backend$services$image_derivative_cache$$$function__2_collect_cached_derivatives+0x37d8>
100bb87b4:     	ldr	x8, [x21, #0x8]
100bb87b8:     	ldr	x8, [x8, #0x30]
100bb87bc:     	mov	x0, x21
100bb87c0:     	blr	x8
100bb87c4:     	cbz	w28, 0x100bb8820 <_impl_backend$services$image_derivative_cache$$$function__2_collect_cached_derivatives+0x3834>
100bb87c8:     	cmn	w28, #0x1
100bb87cc:     	b.ne	0x100bb893c <_impl_backend$services$image_derivative_cache$$$function__2_collect_cached_derivatives+0x3950>
100bb87d0:     	ldr	x9, [sp, #0xe0]
100bb87d4:     	ldr	q0, [x9, #0x60]
100bb87d8:     	str	q0, [sp, #0x250]
100bb87dc:     	ldr	x8, [x9, #0x70]
100bb87e0:     	str	x8, [sp, #0x260]
100bb87e4:     	stp	xzr, xzr, [x9, #0x68]
100bb87e8:     	str	xzr, [x9, #0x60]
100bb87ec:     	mov	w21, #0x2a              ; =42
100bb87f0:     	b	0x100bb8858 <_impl_backend$services$image_derivative_cache$$$function__2_collect_cached_derivatives+0x386c>
100bb87f4:     	str	xzr, [sp, #0xc0]
100bb87f8:     	b	0x100bb8358 <_impl_backend$services$image_derivative_cache$$$function__2_collect_cached_derivatives+0x336c>
100bb87fc:     	ldr	x9, [sp, #0xe0]
100bb8800:     	ldr	q0, [x9, #0x60]
100bb8804:     	str	q0, [sp, #0x250]
100bb8808:     	ldr	x8, [x9, #0x70]
100bb880c:     	str	x8, [sp, #0x260]
100bb8810:     	stp	xzr, xzr, [x9, #0x68]
100bb8814:     	str	xzr, [x9, #0x60]
100bb8818:     	mov	w21, #0x2f              ; =47
100bb881c:     	b	0x100bb8624 <_impl_backend$services$image_derivative_cache$$$function__2_collect_cached_derivatives+0x3638>
100bb8820:     	add	x1, sp, #0x250
100bb8824:     	ldr	x0, [sp, #0xe0]
100bb8828:     	bl	0x10241475c <_RERAISE_EXCEPTION>
100bb882c:     	tbz	w0, #0x0, 0x100bb8c64 <_impl_backend$services$image_derivative_cache$$$function__2_collect_cached_derivatives+0x3c78>
100bb8830:     	mov	w21, #0x0               ; =0
100bb8834:     	ldr	x8, [sp, #0x260]
100bb8838:     	cbz	x8, 0x100bb8858 <_impl_backend$services$image_derivative_cache$$$function__2_collect_cached_derivatives+0x386c>
100bb883c:     	ldr	x9, [x8, #0x18]
100bb8840:     	ldr	x10, [sp, #0x88]
100bb8844:     	cmp	x9, x10
100bb8848:     	b.ne	0x100bb8858 <_impl_backend$services$image_derivative_cache$$$function__2_collect_cached_derivatives+0x386c>
100bb884c:     	ldr	w8, [x8, #0x24]
100bb8850:     	ldr	x9, [sp, #0x88]
100bb8854:     	str	w8, [x9, #0x28]
100bb8858:     	ldr	q0, [sp, #0x250]
100bb885c:     	stur	q0, [x29, #-0xe0]
100bb8860:     	ldr	x8, [sp, #0x260]
100bb8864:     	stur	x8, [x29, #-0xd0]
100bb8868:     	str	xzr, [sp, #0x260]
100bb886c:     	str	xzr, [sp, #0x250]
100bb8870:     	str	xzr, [sp, #0x258]
100bb8874:     	ldr	x8, [sp, #0xe0]
100bb8878:     	ldr	x0, [x8, #0x140]
100bb887c:     	str	x23, [x8, #0x140]
100bb8880:     	cbz	x0, 0x100bb88a0 <_impl_backend$services$image_derivative_cache$$$function__2_collect_cached_derivatives+0x38b4>
100bb8884:     	ldr	x8, [x0]
100bb8888:     	subs	x8, x8, #0x1
100bb888c:     	str	x8, [x0]
100bb8890:     	b.ne	0x100bb88a0 <_impl_backend$services$image_derivative_cache$$$function__2_collect_cached_derivatives+0x38b4>
100bb8894:     	ldr	x8, [x0, #0x8]
100bb8898:     	ldr	x8, [x8, #0x30]
100bb889c:     	blr	x8
100bb88a0:     	ldur	q0, [x29, #-0xe0]
100bb88a4:     	str	q0, [sp, #0x1d0]
100bb88a8:     	ldur	x8, [x29, #-0xd0]
100bb88ac:     	str	x8, [sp, #0x1e0]
100bb88b0:     	str	xzr, [sp, #0x260]
100bb88b4:     	str	xzr, [sp, #0x250]
100bb88b8:     	str	xzr, [sp, #0x258]
100bb88bc:     	cbz	w19, 0x100bb88d4 <_impl_backend$services$image_derivative_cache$$$function__2_collect_cached_derivatives+0x38e8>
100bb88c0:     	ldur	q0, [x29, #-0xe0]
100bb88c4:     	str	q0, [sp, #0x250]
100bb88c8:     	ldur	x8, [x29, #-0xd0]
100bb88cc:     	str	x8, [sp, #0x260]
100bb88d0:     	b	0x100bb8b64 <_impl_backend$services$image_derivative_cache$$$function__2_collect_cached_derivatives+0x3b78>
100bb88d4:     	mov	w8, #0x2a               ; =42
100bb88d8:     	ldr	x9, [sp, #0x88]
100bb88dc:     	str	w8, [x9, #0x28]
100bb88e0:     	adrp	x8, 0x102616000 <__MergedGlobals.127+0xaa0>
100bb88e4:     	ldr	x2, [x8, #0x898]
100bb88e8:     	ldr	x0, [sp, #0xe0]
100bb88ec:     	ldr	x1, [sp, #0xc0]
100bb88f0:     	bl	0x102570d5c <_CALL_FUNCTION_WITH_POS_ARGS3>
100bb88f4:     	cbz	x0, 0x100bb8b3c <_impl_backend$services$image_derivative_cache$$$function__2_collect_cached_derivatives+0x3b50>
100bb88f8:     	ldr	x8, [x0]
100bb88fc:     	subs	x8, x8, #0x1
100bb8900:     	str	x8, [x0]
100bb8904:     	b.ne	0x100bb88c0 <_impl_backend$services$image_derivative_cache$$$function__2_collect_cached_derivatives+0x38d4>
100bb8908:     	ldr	x8, [x0, #0x8]
100bb890c:     	ldr	x8, [x8, #0x30]
100bb8910:     	blr	x8
100bb8914:     	b	0x100bb88c0 <_impl_backend$services$image_derivative_cache$$$function__2_collect_cached_derivatives+0x38d4>
100bb8918:     	ldr	x9, [sp, #0xe0]
100bb891c:     	ldr	q0, [x9, #0x60]
100bb8920:     	str	q0, [sp, #0x250]
100bb8924:     	ldr	x8, [x9, #0x70]
100bb8928:     	str	x8, [sp, #0x260]
100bb892c:     	stp	xzr, xzr, [x9, #0x68]
100bb8930:     	str	xzr, [x9, #0x60]
100bb8934:     	mov	w21, #0x2a              ; =42
100bb8938:     	b	0x100bb8b64 <_impl_backend$services$image_derivative_cache$$$function__2_collect_cached_derivatives+0x3b78>
100bb893c:     	ldr	x8, [sp, #0xe0]
100bb8940:     	ldr	x0, [x8, #0x140]
100bb8944:     	str	x23, [x8, #0x140]
100bb8948:     	cbnz	x0, 0x100bb81d0 <_impl_backend$services$image_derivative_cache$$$function__2_collect_cached_derivatives+0x31e4>
100bb894c:     	ldr	x8, [x24]
100bb8950:     	subs	x8, x8, #0x1
100bb8954:     	str	x8, [x24]
100bb8958:     	b.eq	0x100bb8ae0 <_impl_backend$services$image_derivative_cache$$$function__2_collect_cached_derivatives+0x3af4>
100bb895c:     	ldr	x9, [sp, #0x70]
100bb8960:     	ldr	x8, [x9]
100bb8964:     	subs	x8, x8, #0x1
100bb8968:     	str	x8, [x9]
100bb896c:     	b.eq	0x100bb8b04 <_impl_backend$services$image_derivative_cache$$$function__2_collect_cached_derivatives+0x3b18>
100bb8970:     	ldr	x9, [sp, #0xc0]
100bb8974:     	ldr	x8, [x9]
100bb8978:     	subs	x8, x8, #0x1
100bb897c:     	str	x8, [x9]
100bb8980:     	b.eq	0x100bb8b28 <_impl_backend$services$image_derivative_cache$$$function__2_collect_cached_derivatives+0x3b3c>
100bb8984:     	bl	0x1024101dc <_IMPORT_HARD_OS>
100bb8988:     	mov	x1, x0
100bb898c:     	adrp	x8, 0x102616000 <__MergedGlobals.127+0xaa0>
100bb8990:     	ldr	x2, [x8, #0x938]
100bb8994:     	ldr	x0, [sp, #0xe0]
100bb8998:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
100bb899c:     	cbz	x0, 0x100bb8ab4 <_impl_backend$services$image_derivative_cache$$$function__2_collect_cached_derivatives+0x3ac8>
100bb89a0:     	mov	x21, x0
100bb89a4:     	mov	w8, #0x2c               ; =44
100bb89a8:     	ldr	x9, [sp, #0x88]
100bb89ac:     	str	w8, [x9, #0x28]
100bb89b0:     	ldr	x8, [sp, #0xa8]
100bb89b4:     	stp	x26, x8, [x29, #-0xe0]
100bb89b8:     	sub	x2, x29, #0xe0
100bb89bc:     	ldr	x0, [sp, #0xe0]
100bb89c0:     	mov	x1, x21
100bb89c4:     	bl	0x10256ac34 <_CALL_FUNCTION_WITH_ARGS2>
100bb89c8:     	mov	x23, x0
100bb89cc:     	ldr	x8, [x21]
100bb89d0:     	subs	x8, x8, #0x1
100bb89d4:     	str	x8, [x21]
100bb89d8:     	b.ne	0x100bb89ec <_impl_backend$services$image_derivative_cache$$$function__2_collect_cached_derivatives+0x3a00>
100bb89dc:     	ldr	x8, [x21, #0x8]
100bb89e0:     	ldr	x8, [x8, #0x30]
100bb89e4:     	mov	x0, x21
100bb89e8:     	blr	x8
100bb89ec:     	cbz	x23, 0x100bb8ab4 <_impl_backend$services$image_derivative_cache$$$function__2_collect_cached_derivatives+0x3ac8>
100bb89f0:     	ldr	x8, [x23]
100bb89f4:     	subs	x8, x8, #0x1
100bb89f8:     	str	x8, [x23]
100bb89fc:     	b.ne	0x100bb8a10 <_impl_backend$services$image_derivative_cache$$$function__2_collect_cached_derivatives+0x3a24>
100bb8a00:     	ldr	x8, [x23, #0x8]
100bb8a04:     	ldr	x8, [x8, #0x30]
100bb8a08:     	mov	x0, x23
100bb8a0c:     	blr	x8
100bb8a10:     	ldr	x0, [sp, #0xe0]
100bb8a14:     	mov	x1, x26
100bb8a18:     	bl	0x10256c80c <_OS_PATH_FILE_EXISTS>
100bb8a1c:     	cbz	x0, 0x100bb8b70 <_impl_backend$services$image_derivative_cache$$$function__2_collect_cached_derivatives+0x3b84>
100bb8a20:     	mov	x21, x0
100bb8a24:     	bl	0x100bb94bc <_CHECK_IF_TRUE>
100bb8a28:     	cmn	w0, #0x1
100bb8a2c:     	b.eq	0x100bb8ba0 <_impl_backend$services$image_derivative_cache$$$function__2_collect_cached_derivatives+0x3bb4>
100bb8a30:     	mov	x23, x0
100bb8a34:     	ldr	x8, [x21]
100bb8a38:     	subs	x8, x8, #0x1
100bb8a3c:     	str	x8, [x21]
100bb8a40:     	b.ne	0x100bb8a54 <_impl_backend$services$image_derivative_cache$$$function__2_collect_cached_derivatives+0x3a68>
100bb8a44:     	ldr	x8, [x21, #0x8]
100bb8a48:     	ldr	x8, [x8, #0x30]
100bb8a4c:     	mov	x0, x21
100bb8a50:     	blr	x8
100bb8a54:     	cbz	w23, 0x100bb8aa0 <_impl_backend$services$image_derivative_cache$$$function__2_collect_cached_derivatives+0x3ab4>
100bb8a58:     	bl	0x1024101dc <_IMPORT_HARD_OS>
100bb8a5c:     	mov	x1, x0
100bb8a60:     	mov	w8, #0x2f               ; =47
100bb8a64:     	ldr	x9, [sp, #0x88]
100bb8a68:     	str	w8, [x9, #0x28]
100bb8a6c:     	adrp	x8, 0x102616000 <__MergedGlobals.127+0xaa0>
100bb8a70:     	ldr	x2, [x8, #0x940]
100bb8a74:     	ldr	x0, [sp, #0xe0]
100bb8a78:     	mov	x3, x26
100bb8a7c:     	bl	0x102575514 <_CALL_METHOD_WITH_SINGLE_ARG>
100bb8a80:     	cbz	x0, 0x100bb8c18 <_impl_backend$services$image_derivative_cache$$$function__2_collect_cached_derivatives+0x3c2c>
100bb8a84:     	ldr	x8, [x0]
100bb8a88:     	subs	x8, x8, #0x1
100bb8a8c:     	str	x8, [x0]
100bb8a90:     	b.ne	0x100bb8aa0 <_impl_backend$services$image_derivative_cache$$$function__2_collect_cached_derivatives+0x3ab4>
100bb8a94:     	ldr	x8, [x0, #0x8]
100bb8a98:     	ldr	x8, [x8, #0x30]
100bb8a9c:     	blr	x8
100bb8aa0:     	ldr	x21, [sp, #0x98]
100bb8aa4:     	str	x25, [sp, #0xc0]
100bb8aa8:     	ldr	x8, [sp, #0x70]
100bb8aac:     	str	x8, [sp, #0xa0]
100bb8ab0:     	b	0x100bb7380 <_impl_backend$services$image_derivative_cache$$$function__2_collect_cached_derivatives+0x2394>
100bb8ab4:     	ldr	x9, [sp, #0xe0]
100bb8ab8:     	ldr	q0, [x9, #0x60]
100bb8abc:     	str	q0, [sp, #0x250]
100bb8ac0:     	ldr	x8, [x9, #0x70]
100bb8ac4:     	str	x8, [sp, #0x260]
100bb8ac8:     	stp	xzr, xzr, [x9, #0x68]
100bb8acc:     	str	xzr, [x9, #0x60]
100bb8ad0:     	mov	w21, #0x2c              ; =44
100bb8ad4:     	ldr	x8, [sp, #0x70]
100bb8ad8:     	str	x8, [sp, #0xa0]
100bb8adc:     	b	0x100bb844c <_impl_backend$services$image_derivative_cache$$$function__2_collect_cached_derivatives+0x3460>
100bb8ae0:     	ldr	x8, [x24, #0x8]
100bb8ae4:     	ldr	x8, [x8, #0x30]
100bb8ae8:     	mov	x0, x24
100bb8aec:     	blr	x8
100bb8af0:     	ldr	x9, [sp, #0x70]
100bb8af4:     	ldr	x8, [x9]
100bb8af8:     	subs	x8, x8, #0x1
100bb8afc:     	str	x8, [x9]
100bb8b00:     	b.ne	0x100bb8970 <_impl_backend$services$image_derivative_cache$$$function__2_collect_cached_derivatives+0x3984>
100bb8b04:     	ldr	x0, [sp, #0x70]
100bb8b08:     	ldr	x8, [x0, #0x8]
100bb8b0c:     	ldr	x8, [x8, #0x30]
100bb8b10:     	blr	x8
100bb8b14:     	ldr	x9, [sp, #0xc0]
100bb8b18:     	ldr	x8, [x9]
100bb8b1c:     	subs	x8, x8, #0x1
100bb8b20:     	str	x8, [x9]
100bb8b24:     	b.ne	0x100bb8984 <_impl_backend$services$image_derivative_cache$$$function__2_collect_cached_derivatives+0x3998>
100bb8b28:     	ldr	x0, [sp, #0xc0]
100bb8b2c:     	ldr	x8, [x0, #0x8]
100bb8b30:     	ldr	x8, [x8, #0x30]
100bb8b34:     	blr	x8
100bb8b38:     	b	0x100bb8984 <_impl_backend$services$image_derivative_cache$$$function__2_collect_cached_derivatives+0x3998>
100bb8b3c:     	ldr	x9, [sp, #0xe0]
100bb8b40:     	ldr	q0, [x9, #0x60]
100bb8b44:     	str	q0, [sp, #0x250]
100bb8b48:     	ldr	x8, [x9, #0x70]
100bb8b4c:     	str	x8, [sp, #0x260]
100bb8b50:     	stp	xzr, xzr, [x9, #0x68]
100bb8b54:     	str	xzr, [x9, #0x60]
100bb8b58:     	add	x0, sp, #0x1d0
100bb8b5c:     	bl	0x100bb957c <_RELEASE_ERROR_OCCURRED_STATE>
100bb8b60:     	mov	w21, #0x2a              ; =42
100bb8b64:     	ldr	x8, [sp, #0x70]
100bb8b68:     	str	x8, [sp, #0xa0]
100bb8b6c:     	b	0x100bb8378 <_impl_backend$services$image_derivative_cache$$$function__2_collect_cached_derivatives+0x338c>
100bb8b70:     	ldr	x24, [sp, #0xe0]
100bb8b74:     	ldr	q0, [x24, #0x60]
100bb8b78:     	str	q0, [sp, #0x250]
100bb8b7c:     	ldr	x8, [x24, #0x70]
100bb8b80:     	str	x8, [sp, #0x260]
100bb8b84:     	stp	xzr, xzr, [x24, #0x68]
100bb8b88:     	str	xzr, [x24, #0x60]
100bb8b8c:     	mov	w21, #0x2e              ; =46
100bb8b90:     	mov	x9, x25
100bb8b94:     	ldr	x8, [sp, #0x70]
100bb8b98:     	str	x8, [sp, #0xa0]
100bb8b9c:     	b	0x100bb7980 <_impl_backend$services$image_derivative_cache$$$function__2_collect_cached_derivatives+0x2994>
100bb8ba0:     	ldr	x9, [sp, #0xe0]
100bb8ba4:     	ldr	q0, [x9, #0x60]
100bb8ba8:     	str	q0, [sp, #0x250]
100bb8bac:     	ldr	x8, [x9, #0x70]
100bb8bb0:     	str	x8, [sp, #0x260]
100bb8bb4:     	stp	xzr, xzr, [x9, #0x68]
100bb8bb8:     	str	xzr, [x9, #0x60]
100bb8bbc:     	ldr	x8, [x21]
100bb8bc0:     	subs	x8, x8, #0x1
100bb8bc4:     	str	x8, [x21]
100bb8bc8:     	b.ne	0x100bb8bdc <_impl_backend$services$image_derivative_cache$$$function__2_collect_cached_derivatives+0x3bf0>
100bb8bcc:     	ldr	x8, [x21, #0x8]
100bb8bd0:     	ldr	x8, [x8, #0x30]
100bb8bd4:     	mov	x0, x21
100bb8bd8:     	blr	x8
100bb8bdc:     	mov	w21, #0x2e              ; =46
100bb8be0:     	mov	x9, x25
100bb8be4:     	ldr	x8, [sp, #0x70]
100bb8be8:     	str	x8, [sp, #0xa0]
100bb8bec:     	b	0x100bb7c78 <_impl_backend$services$image_derivative_cache$$$function__2_collect_cached_derivatives+0x2c8c>
100bb8bf0:     	adrp	x8, 0x102616000 <__MergedGlobals.127+0xaa0>
100bb8bf4:     	ldr	x2, [x8, #0x900]
100bb8bf8:     	add	x1, sp, #0x250
100bb8bfc:     	ldr	x0, [sp, #0xe0]
100bb8c00:     	bl	0x10256ea78 <_RAISE_CURRENT_EXCEPTION_NAME_ERROR>
100bb8c04:     	ldr	x8, [x21]
100bb8c08:     	subs	x8, x8, #0x1
100bb8c0c:     	str	x8, [x21]
100bb8c10:     	b.ne	0x100bb82d0 <_impl_backend$services$image_derivative_cache$$$function__2_collect_cached_derivatives+0x32e4>
100bb8c14:     	b	0x100bb82c0 <_impl_backend$services$image_derivative_cache$$$function__2_collect_cached_derivatives+0x32d4>
100bb8c18:     	ldr	x24, [sp, #0xe0]
100bb8c1c:     	ldr	q0, [x24, #0x60]
100bb8c20:     	str	q0, [sp, #0x250]
100bb8c24:     	ldr	x8, [x24, #0x70]
100bb8c28:     	str	x8, [sp, #0x260]
100bb8c2c:     	stp	xzr, xzr, [x24, #0x68]
100bb8c30:     	str	xzr, [x24, #0x60]
100bb8c34:     	mov	w21, #0x2f              ; =47
100bb8c38:     	b	0x100bb8b90 <_impl_backend$services$image_derivative_cache$$$function__2_collect_cached_derivatives+0x3ba4>
100bb8c3c:     	mov	w21, #0x29              ; =41
100bb8c40:     	ldr	x8, [sp, #0x260]
100bb8c44:     	cbnz	x8, 0x100bb85a4 <_impl_backend$services$image_derivative_cache$$$function__2_collect_cached_derivatives+0x35b8>
100bb8c48:     	b	0x100bb8624 <_impl_backend$services$image_derivative_cache$$$function__2_collect_cached_derivatives+0x3638>
100bb8c4c:     	adrp	x8, 0x102616000 <__MergedGlobals.127+0xaa0>
100bb8c50:     	ldr	x2, [x8, #0x888]
100bb8c54:     	add	x1, sp, #0x250
100bb8c58:     	ldr	x0, [sp, #0xe0]
100bb8c5c:     	bl	0x10256ea78 <_RAISE_CURRENT_EXCEPTION_NAME_ERROR>
100bb8c60:     	b	0x100bb869c <_impl_backend$services$image_derivative_cache$$$function__2_collect_cached_derivatives+0x36b0>
100bb8c64:     	mov	w21, #0x2a              ; =42
100bb8c68:     	ldr	x8, [sp, #0x260]
100bb8c6c:     	cbnz	x8, 0x100bb883c <_impl_backend$services$image_derivative_cache$$$function__2_collect_cached_derivatives+0x3850>
100bb8c70:     	b	0x100bb8858 <_impl_backend$services$image_derivative_cache$$$function__2_collect_cached_derivatives+0x386c>

00000001024b5a18 <_impl_backend$services$image_derivative_cache$$$function__2_collect_cached_derivatives.cold.1>:
1024b5a18:     	sub	sp, sp, #0x50
1024b5a1c:     	stp	x24, x23, [sp, #0x10]
1024b5a20:     	stp	x22, x21, [sp, #0x20]
1024b5a24:     	stp	x20, x19, [sp, #0x30]
1024b5a28:     	stp	x29, x30, [sp, #0x40]
1024b5a2c:     	add	x29, sp, #0x40
1024b5a30:     	mov	x21, x2
1024b5a34:     	mov	x19, x1
1024b5a38:     	mov	x20, x0
1024b5a3c:     	adrp	x8, 0x1025d1000 <_global_constants+0x88>
1024b5a40:     	add	x8, x8, #0x390
1024b5a44:     	ldr	x22, [x8]
1024b5a48:     	adrp	x24, 0x102616000 <__MergedGlobals.127+0xaa0>
1024b5a4c:     	ldr	x23, [x24, #0x820]
1024b5a50:     	ldr	x2, [x23, #0x18]
1024b5a54:     	cmn	x2, #0x1
1024b5a58:     	b.ne	0x1024b5a74 <_impl_backend$services$image_derivative_cache$$$function__2_collect_cached_derivatives.cold.1+0x5c>
1024b5a5c:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
1024b5a60:     	ldr	x8, [x8, #0x2c0]
1024b5a64:     	ldr	x8, [x8, #0x78]
1024b5a68:     	mov	x0, x23
1024b5a6c:     	blr	x8
1024b5a70:     	mov	x2, x0
1024b5a74:     	ldr	x8, [x22, #0x20]
1024b5a78:     	ldrb	w8, [x8, #0xa]
1024b5a7c:     	cbz	w8, 0x1024b5ab8 <_impl_backend$services$image_derivative_cache$$$function__2_collect_cached_derivatives.cold.1+0xa0>
1024b5a80:     	bl	0x100bbac18 <_OUTLINED_FUNCTION_3>
1024b5a84:     	bl	0x10240ee48 <_Nuitka_PyDictLookupStr>
1024b5a88:     	ldr	x8, [sp, #0x8]
1024b5a8c:     	cbz	x8, 0x1024b5aa4 <_impl_backend$services$image_derivative_cache$$$function__2_collect_cached_derivatives.cold.1+0x8c>
1024b5a90:     	ldr	x8, [x8]
1024b5a94:     	str	x8, [x21]
1024b5a98:     	cbz	x8, 0x1024b5aa4 <_impl_backend$services$image_derivative_cache$$$function__2_collect_cached_derivatives.cold.1+0x8c>
1024b5a9c:     	mov	w0, #0x0                ; =0
1024b5aa0:     	b	0x1024b5ab0 <_impl_backend$services$image_derivative_cache$$$function__2_collect_cached_derivatives.cold.1+0x98>
1024b5aa4:     	ldr	x2, [x24, #0x820]
1024b5aa8:     	bl	0x100bbac88 <_OUTLINED_FUNCTION_8>
1024b5aac:     	mov	w0, #0x1                ; =1
1024b5ab0:     	ldp	x29, x30, [sp, #0x40]
1024b5ab4:     	b	0x100bbac4c <_OUTLINED_FUNCTION_5>
1024b5ab8:     	bl	0x100bbac18 <_OUTLINED_FUNCTION_3>
1024b5abc:     	bl	0x10256bc04 <_Nuitka_PyDictLookup>
1024b5ac0:     	b	0x1024b5a88 <_impl_backend$services$image_derivative_cache$$$function__2_collect_cached_derivatives.cold.1+0x70>

00000001024b5ac4 <_impl_backend$services$image_derivative_cache$$$function__2_collect_cached_derivatives.cold.2>:
1024b5ac4:     	stp	x20, x19, [sp, #-0x20]!
1024b5ac8:     	stp	x29, x30, [sp, #0x10]
1024b5acc:     	add	x29, sp, #0x10
1024b5ad0:     	mov	x19, x2
1024b5ad4:     	adrp	x8, 0x102616000 <__MergedGlobals.127+0xaa0>
1024b5ad8:     	ldr	x2, [x8, #0x860]
1024b5adc:     	bl	0x10256ea78 <_RAISE_CURRENT_EXCEPTION_NAME_ERROR>
1024b5ae0:     	ldr	x8, [x19]
1024b5ae4:     	subs	x8, x8, #0x1
1024b5ae8:     	str	x8, [x19]
1024b5aec:     	b.ne	0x1024b5af8 <_impl_backend$services$image_derivative_cache$$$function__2_collect_cached_derivatives.cold.2+0x34>
1024b5af0:     	ldr	x8, [x19, #0x8]
1024b5af4:     	bl	0x100bbabfc <_OUTLINED_FUNCTION_1>
1024b5af8:     	ldp	x29, x30, [sp, #0x10]
1024b5afc:     	ldp	x20, x19, [sp], #0x20
1024b5b00:     	ret

