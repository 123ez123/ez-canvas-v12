; ARM64/Nuitka disassembly recovered from shipped aicanvas-backend
; module: backend.services.canvas_collaboration.discussions
; NOT original source code.

0000000100692970 <_impl_backend$services$canvas_collaboration$discussions$$$function__1_initialize>:
100692970:     	sub	sp, sp, #0x80
100692974:     	stp	x28, x27, [sp, #0x20]
100692978:     	stp	x26, x25, [sp, #0x30]
10069297c:     	stp	x24, x23, [sp, #0x40]
100692980:     	stp	x22, x21, [sp, #0x50]
100692984:     	stp	x20, x19, [sp, #0x60]
100692988:     	stp	x29, x30, [sp, #0x70]
10069298c:     	add	x29, sp, #0x70
100692990:     	mov	x20, x0
100692994:     	ldr	x19, [x2]
100692998:     	adrp	x27, 0x1025fc000 <__MergedGlobals.124+0x580>
10069299c:     	ldr	x21, [x27, #0x590]
1006929a0:     	cbz	x21, 0x1006929e0 <_impl_backend$services$canvas_collaboration$discussions$$$function__1_initialize+0x70>
1006929a4:     	ldr	x8, [x21]
1006929a8:     	cmp	x8, #0x2
1006929ac:     	b.lt	0x1006929bc <_impl_backend$services$canvas_collaboration$discussions$$$function__1_initialize+0x4c>
1006929b0:     	sub	x8, x8, #0x1
1006929b4:     	str	x8, [x21]
1006929b8:     	b	0x1006929e0 <_impl_backend$services$canvas_collaboration$discussions$$$function__1_initialize+0x70>
1006929bc:     	ldr	x9, [x21, #0x10]
1006929c0:     	cbz	x9, 0x100692a08 <_impl_backend$services$canvas_collaboration$discussions$$$function__1_initialize+0x98>
1006929c4:     	subs	x8, x8, #0x1
1006929c8:     	str	x8, [x21]
1006929cc:     	b.ne	0x1006929e0 <_impl_backend$services$canvas_collaboration$discussions$$$function__1_initialize+0x70>
1006929d0:     	ldr	x8, [x21, #0x8]
1006929d4:     	ldr	x8, [x8, #0x30]
1006929d8:     	mov	x0, x21
1006929dc:     	blr	x8
1006929e0:     	adrp	x22, 0x1025fc000 <__MergedGlobals.124+0x580>
1006929e4:     	add	x22, x22, #0x570
1006929e8:     	ldr	x1, [x22]
1006929ec:     	adrp	x8, 0x1025d1000 <_global_constants+0x88>
1006929f0:     	ldr	x2, [x8, #0x920]
1006929f4:     	mov	x0, x20
1006929f8:     	mov	w3, #0x8                ; =8
1006929fc:     	bl	0x102407d40 <_MAKE_FUNCTION_FRAME>
100692a00:     	mov	x21, x0
100692a04:     	str	x0, [x22, #0x20]
100692a08:     	ldr	x9, [x20, #0x38]
100692a0c:     	add	x10, x21, #0x58
100692a10:     	ldr	x8, [x9, #0x8]
100692a14:     	str	x8, [x21, #0x88]
100692a18:     	str	x10, [x9, #0x8]
100692a1c:     	cbz	x8, 0x100692a68 <_impl_backend$services$canvas_collaboration$discussions$$$function__1_initialize+0xf8>
100692a20:     	ldrb	w9, [x8, #0x45]
100692a24:     	cmp	w9, #0x1
100692a28:     	b.eq	0x100692a48 <_impl_backend$services$canvas_collaboration$discussions$$$function__1_initialize+0xd8>
100692a2c:     	ldr	x9, [x8, #0x38]
100692a30:     	ldr	x10, [x8, #0x20]
100692a34:     	ldrsw	x11, [x10, #0xa8]
100692a38:     	add	x10, x10, x11, lsl #1
100692a3c:     	add	x10, x10, #0xb8
100692a40:     	cmp	x9, x10
100692a44:     	b.lo	0x100692a68 <_impl_backend$services$canvas_collaboration$discussions$$$function__1_initialize+0xf8>
100692a48:     	ldr	x9, [x21, #0x80]
100692a4c:     	cbz	x9, 0x100692a68 <_impl_backend$services$canvas_collaboration$discussions$$$function__1_initialize+0xf8>
100692a50:     	ldr	x8, [x8, #0x28]
100692a54:     	str	x8, [x9, #0x10]
100692a58:     	cbz	x8, 0x100692a68 <_impl_backend$services$canvas_collaboration$discussions$$$function__1_initialize+0xf8>
100692a5c:     	ldr	x9, [x8]
100692a60:     	add	x9, x9, #0x1
100692a64:     	str	x9, [x8]
100692a68:     	str	wzr, [x21, #0x40]
100692a6c:     	ldr	x8, [x21]
100692a70:     	add	x8, x8, #0x1
100692a74:     	str	x8, [x21]
100692a78:     	mov	w8, #0x8                ; =8
100692a7c:     	str	w8, [x21, #0x28]
100692a80:     	adrp	x8, 0x1025fc000 <__MergedGlobals.124+0x580>
100692a84:     	add	x8, x8, #0x618
100692a88:     	ldp	x2, x8, [x8]
100692a8c:     	ldr	x3, [x8, #0x18]
100692a90:     	mov	x0, x20
100692a94:     	mov	x1, x19
100692a98:     	bl	0x102575514 <_CALL_METHOD_WITH_SINGLE_ARG>
100692a9c:     	cbz	x0, 0x100692b00 <_impl_backend$services$canvas_collaboration$discussions$$$function__1_initialize+0x190>
100692aa0:     	ldr	x8, [x0]
100692aa4:     	subs	x8, x8, #0x1
100692aa8:     	str	x8, [x0]
100692aac:     	b.ne	0x100692abc <_impl_backend$services$canvas_collaboration$discussions$$$function__1_initialize+0x14c>
100692ab0:     	ldr	x8, [x0, #0x8]
100692ab4:     	ldr	x8, [x8, #0x30]
100692ab8:     	blr	x8
100692abc:     	adrp	x8, 0x1025fc000 <__MergedGlobals.124+0x580>
100692ac0:     	add	x8, x8, #0x628
100692ac4:     	mov	w9, #0xe                ; =14
100692ac8:     	str	w9, [x21, #0x28]
100692acc:     	ldp	x23, x2, [x8]
100692ad0:     	ldr	x8, [x8, #0x10]
100692ad4:     	ldr	x3, [x8, #0x18]
100692ad8:     	mov	x0, x20
100692adc:     	mov	x1, x19
100692ae0:     	bl	0x102575514 <_CALL_METHOD_WITH_SINGLE_ARG>
100692ae4:     	cbnz	x0, 0x100692d14 <_impl_backend$services$canvas_collaboration$discussions$$$function__1_initialize+0x3a4>
100692ae8:     	ldr	q0, [x20, #0x60]
100692aec:     	str	q0, [sp, #0x10]
100692af0:     	ldr	x23, [x20, #0x70]
100692af4:     	str	xzr, [x20, #0x70]
100692af8:     	mov	w1, #0xe                ; =14
100692afc:     	b	0x100692b14 <_impl_backend$services$canvas_collaboration$discussions$$$function__1_initialize+0x1a4>
100692b00:     	ldr	q0, [x20, #0x60]
100692b04:     	str	q0, [sp, #0x10]
100692b08:     	ldr	x23, [x20, #0x70]
100692b0c:     	str	xzr, [x20, #0x70]
100692b10:     	mov	w1, #0x8                ; =8
100692b14:     	stp	xzr, xzr, [x20, #0x60]
100692b18:     	cbz	x23, 0x100692b54 <_impl_backend$services$canvas_collaboration$discussions$$$function__1_initialize+0x1e4>
100692b1c:     	ldr	x8, [x23, #0x18]
100692b20:     	cmp	x8, x21
100692b24:     	b.eq	0x100692b64 <_impl_backend$services$canvas_collaboration$discussions$$$function__1_initialize+0x1f4>
100692b28:     	mov	x0, x21
100692b2c:     	bl	0x102443930 <_MAKE_TRACEBACK>
100692b30:     	mov	x22, x0
100692b34:     	str	x23, [x0, #0x10]
100692b38:     	ldr	x8, [x23]
100692b3c:     	cbnz	x8, 0x100692b68 <_impl_backend$services$canvas_collaboration$discussions$$$function__1_initialize+0x1f8>
100692b40:     	ldr	x8, [x23, #0x8]
100692b44:     	ldr	x8, [x8, #0x30]
100692b48:     	mov	x0, x23
100692b4c:     	blr	x8
100692b50:     	b	0x100692b68 <_impl_backend$services$canvas_collaboration$discussions$$$function__1_initialize+0x1f8>
100692b54:     	mov	x0, x21
100692b58:     	bl	0x102443930 <_MAKE_TRACEBACK>
100692b5c:     	mov	x22, x0
100692b60:     	b	0x100692b68 <_impl_backend$services$canvas_collaboration$discussions$$$function__1_initialize+0x1f8>
100692b64:     	mov	x22, x23
100692b68:     	str	x19, [sp]
100692b6c:     	adrp	x1, 0x102599000 <dyld_stub_binder+0x102599000>
100692b70:     	add	x1, x1, #0xb26
100692b74:     	mov	x0, x21
100692b78:     	bl	0x102408294 <_Nuitka_Frame_AttachLocals>
100692b7c:     	ldr	x0, [x27, #0x590]
100692b80:     	cmp	x21, x0
100692b84:     	b.ne	0x100692ba8 <_impl_backend$services$canvas_collaboration$discussions$$$function__1_initialize+0x238>
100692b88:     	ldr	x8, [x0]
100692b8c:     	subs	x8, x8, #0x1
100692b90:     	str	x8, [x0]
100692b94:     	b.ne	0x100692ba4 <_impl_backend$services$canvas_collaboration$discussions$$$function__1_initialize+0x234>
100692b98:     	ldr	x8, [x0, #0x8]
100692b9c:     	ldr	x8, [x8, #0x30]
100692ba0:     	blr	x8
100692ba4:     	str	xzr, [x27, #0x590]
100692ba8:     	ldr	x8, [x20, #0x38]
100692bac:     	ldr	x9, [x8, #0x8]
100692bb0:     	ldp	x21, x9, [x9, #0x28]
100692bb4:     	str	x9, [x8, #0x8]
100692bb8:     	mov	w8, #-0x1               ; =-1
100692bbc:     	str	w8, [x21, #0x40]
100692bc0:     	ldr	x0, [x21, #0x10]
100692bc4:     	cbz	x0, 0x100692bdc <_impl_backend$services$canvas_collaboration$discussions$$$function__1_initialize+0x26c>
100692bc8:     	str	xzr, [x21, #0x10]
100692bcc:     	ldr	x8, [x0]
100692bd0:     	subs	x8, x8, #0x1
100692bd4:     	str	x8, [x0]
100692bd8:     	b.eq	0x100692c1c <_impl_backend$services$canvas_collaboration$discussions$$$function__1_initialize+0x2ac>
100692bdc:     	ldr	x8, [x21]
100692be0:     	subs	x8, x8, #0x1
100692be4:     	str	x8, [x21]
100692be8:     	b.eq	0x100692c38 <_impl_backend$services$canvas_collaboration$discussions$$$function__1_initialize+0x2c8>
100692bec:     	str	xzr, [x21, #0x88]
100692bf0:     	ldr	x8, [x19]
100692bf4:     	subs	x8, x8, #0x1
100692bf8:     	str	x8, [x19]
100692bfc:     	b.eq	0x100692c5c <_impl_backend$services$canvas_collaboration$discussions$$$function__1_initialize+0x2ec>
100692c00:     	ldp	x0, x21, [x20, #0x60]
100692c04:     	ldr	x19, [x20, #0x70]
100692c08:     	ldr	q0, [sp, #0x10]
100692c0c:     	str	q0, [x20, #0x60]
100692c10:     	str	x22, [x20, #0x70]
100692c14:     	cbnz	x0, 0x100692c84 <_impl_backend$services$canvas_collaboration$discussions$$$function__1_initialize+0x314>
100692c18:     	b	0x100692ca0 <_impl_backend$services$canvas_collaboration$discussions$$$function__1_initialize+0x330>
100692c1c:     	ldr	x8, [x0, #0x8]
100692c20:     	ldr	x8, [x8, #0x30]
100692c24:     	blr	x8
100692c28:     	ldr	x8, [x21]
100692c2c:     	subs	x8, x8, #0x1
100692c30:     	str	x8, [x21]
100692c34:     	b.ne	0x100692bec <_impl_backend$services$canvas_collaboration$discussions$$$function__1_initialize+0x27c>
100692c38:     	ldr	x8, [x21, #0x8]
100692c3c:     	ldr	x8, [x8, #0x30]
100692c40:     	mov	x0, x21
100692c44:     	blr	x8
100692c48:     	str	xzr, [x21, #0x88]
100692c4c:     	ldr	x8, [x19]
100692c50:     	subs	x8, x8, #0x1
100692c54:     	str	x8, [x19]
100692c58:     	b.ne	0x100692c00 <_impl_backend$services$canvas_collaboration$discussions$$$function__1_initialize+0x290>
100692c5c:     	ldr	x8, [x19, #0x8]
100692c60:     	ldr	x8, [x8, #0x30]
100692c64:     	mov	x0, x19
100692c68:     	blr	x8
100692c6c:     	ldp	x0, x21, [x20, #0x60]
100692c70:     	ldr	x19, [x20, #0x70]
100692c74:     	ldr	q0, [sp, #0x10]
100692c78:     	str	q0, [x20, #0x60]
100692c7c:     	str	x22, [x20, #0x70]
100692c80:     	cbz	x0, 0x100692ca0 <_impl_backend$services$canvas_collaboration$discussions$$$function__1_initialize+0x330>
100692c84:     	ldr	x8, [x0]
100692c88:     	subs	x8, x8, #0x1
100692c8c:     	str	x8, [x0]
100692c90:     	b.ne	0x100692ca0 <_impl_backend$services$canvas_collaboration$discussions$$$function__1_initialize+0x330>
100692c94:     	ldr	x8, [x0, #0x8]
100692c98:     	ldr	x8, [x8, #0x30]
100692c9c:     	blr	x8
100692ca0:     	cbz	x21, 0x100692cc4 <_impl_backend$services$canvas_collaboration$discussions$$$function__1_initialize+0x354>
100692ca4:     	ldr	x8, [x21]
100692ca8:     	subs	x8, x8, #0x1
100692cac:     	str	x8, [x21]
100692cb0:     	b.ne	0x100692cc4 <_impl_backend$services$canvas_collaboration$discussions$$$function__1_initialize+0x354>
100692cb4:     	ldr	x8, [x21, #0x8]
100692cb8:     	ldr	x8, [x8, #0x30]
100692cbc:     	mov	x0, x21
100692cc0:     	blr	x8
100692cc4:     	mov	x0, #0x0                ; =0
100692cc8:     	cbz	x19, 0x100692cf4 <_impl_backend$services$canvas_collaboration$discussions$$$function__1_initialize+0x384>
100692ccc:     	ldr	x8, [x19]
100692cd0:     	subs	x8, x8, #0x1
100692cd4:     	str	x8, [x19]
100692cd8:     	b.ne	0x100692cf4 <_impl_backend$services$canvas_collaboration$discussions$$$function__1_initialize+0x384>
100692cdc:     	ldr	x8, [x19, #0x8]
100692ce0:     	ldr	x8, [x8, #0x30]
100692ce4:     	mov	x20, x0
100692ce8:     	mov	x0, x19
100692cec:     	blr	x8
100692cf0:     	mov	x0, x20
100692cf4:     	ldp	x29, x30, [sp, #0x70]
100692cf8:     	ldp	x20, x19, [sp, #0x60]
100692cfc:     	ldp	x22, x21, [sp, #0x50]
100692d00:     	ldp	x24, x23, [sp, #0x40]
100692d04:     	ldp	x26, x25, [sp, #0x30]
100692d08:     	ldp	x28, x27, [sp, #0x20]
100692d0c:     	add	sp, sp, #0x80
100692d10:     	ret
100692d14:     	mov	x22, x0
100692d18:     	bl	0x1024941ec <_MAKE_ITERATOR>
100692d1c:     	mov	x24, x0
100692d20:     	ldr	x8, [x22]
100692d24:     	subs	x8, x8, #0x1
100692d28:     	str	x8, [x22]
100692d2c:     	b.ne	0x100692d40 <_impl_backend$services$canvas_collaboration$discussions$$$function__1_initialize+0x3d0>
100692d30:     	ldr	x8, [x22, #0x8]
100692d34:     	ldr	x8, [x8, #0x30]
100692d38:     	mov	x0, x22
100692d3c:     	blr	x8
100692d40:     	cbz	x24, 0x100692ae8 <_impl_backend$services$canvas_collaboration$discussions$$$function__1_initialize+0x178>
100692d44:     	mov	x0, #0x0                ; =0
100692d48:     	bl	0x102592da8 <dyld_stub_binder+0x102592da8>
100692d4c:     	mov	x22, x0
100692d50:     	mov	x26, #0x0               ; =0
100692d54:     	b	0x100692d64 <_impl_backend$services$canvas_collaboration$discussions$$$function__1_initialize+0x3f4>
100692d58:     	ldr	x1, [x20, #0x90]
100692d5c:     	mov	x26, x25
100692d60:     	cbnz	x1, 0x100693164 <_impl_backend$services$canvas_collaboration$discussions$$$function__1_initialize+0x7f4>
100692d64:     	ldr	x8, [x24, #0x8]
100692d68:     	ldr	x8, [x8, #0xe0]
100692d6c:     	cbz	x8, 0x100692e8c <_impl_backend$services$canvas_collaboration$discussions$$$function__1_initialize+0x51c>
100692d70:     	mov	x0, x24
100692d74:     	blr	x8
100692d78:     	cbz	x0, 0x100692e9c <_impl_backend$services$canvas_collaboration$discussions$$$function__1_initialize+0x52c>
100692d7c:     	mov	x25, x0
100692d80:     	cbz	x26, 0x100692dd4 <_impl_backend$services$canvas_collaboration$discussions$$$function__1_initialize+0x464>
100692d84:     	ldr	x8, [x26]
100692d88:     	subs	x8, x8, #0x1
100692d8c:     	str	x8, [x26]
100692d90:     	b.ne	0x100692da4 <_impl_backend$services$canvas_collaboration$discussions$$$function__1_initialize+0x434>
100692d94:     	ldr	x8, [x26, #0x8]
100692d98:     	ldr	x8, [x8, #0x30]
100692d9c:     	mov	x0, x26
100692da0:     	blr	x8
100692da4:     	ldr	x8, [x25]
100692da8:     	add	x8, x8, #0x1
100692dac:     	str	x8, [x25]
100692db0:     	ldr	x8, [x26]
100692db4:     	subs	x8, x8, #0x1
100692db8:     	str	x8, [x26]
100692dbc:     	b.ne	0x100692de0 <_impl_backend$services$canvas_collaboration$discussions$$$function__1_initialize+0x470>
100692dc0:     	ldr	x8, [x26, #0x8]
100692dc4:     	ldr	x8, [x8, #0x30]
100692dc8:     	mov	x0, x26
100692dcc:     	blr	x8
100692dd0:     	b	0x100692de0 <_impl_backend$services$canvas_collaboration$discussions$$$function__1_initialize+0x470>
100692dd4:     	ldr	x8, [x25]
100692dd8:     	add	x8, x8, #0x1
100692ddc:     	str	x8, [x25]
100692de0:     	adrp	x8, 0x1025d0000 <_Nuitka_Loader_Type+0x30>
100692de4:     	add	x8, x8, #0xf78
100692de8:     	ldr	x2, [x8, #0x18]
100692dec:     	mov	x0, x20
100692df0:     	mov	x1, x25
100692df4:     	mov	w3, #0x1                ; =1
100692df8:     	bl	0x10069328c <_LOOKUP_SUBSCRIPT_CONST>
100692dfc:     	cbz	x0, 0x100692ee0 <_impl_backend$services$canvas_collaboration$discussions$$$function__1_initialize+0x570>
100692e00:     	mov	x26, x0
100692e04:     	mov	x0, x22
100692e08:     	mov	x1, x26
100692e0c:     	bl	0x102592d90 <dyld_stub_binder+0x102592d90>
100692e10:     	ldr	x8, [x26]
100692e14:     	subs	x8, x8, #0x1
100692e18:     	str	x8, [x26]
100692e1c:     	b.ne	0x100692e38 <_impl_backend$services$canvas_collaboration$discussions$$$function__1_initialize+0x4c8>
100692e20:     	ldr	x8, [x26, #0x8]
100692e24:     	ldr	x8, [x8, #0x30]
100692e28:     	mov	x28, x0
100692e2c:     	mov	x0, x26
100692e30:     	blr	x8
100692e34:     	mov	x0, x28
100692e38:     	cmn	w0, #0x1
100692e3c:     	b.eq	0x100692ee0 <_impl_backend$services$canvas_collaboration$discussions$$$function__1_initialize+0x570>
100692e40:     	ldr	x28, [x20, #0x10]
100692e44:     	ldr	x8, [x28, #0x28]
100692e48:     	add	x8, x8, #0x160
100692e4c:     	ldar	w8, [x8]
100692e50:     	cbnz	w8, 0x100692e60 <_impl_backend$services$canvas_collaboration$discussions$$$function__1_initialize+0x4f0>
100692e54:     	add	x8, x28, #0x78
100692e58:     	ldar	w8, [x8]
100692e5c:     	cbz	w8, 0x100692e70 <_impl_backend$services$canvas_collaboration$discussions$$$function__1_initialize+0x500>
100692e60:     	bl	0x102592f7c <dyld_stub_binder+0x102592f7c>
100692e64:     	tbz	w0, #0x1f, 0x100692e70 <_impl_backend$services$canvas_collaboration$discussions$$$function__1_initialize+0x500>
100692e68:     	ldur	x26, [x20, #0x60]
100692e6c:     	cbnz	x26, 0x100692ee4 <_impl_backend$services$canvas_collaboration$discussions$$$function__1_initialize+0x574>
100692e70:     	add	x8, x28, #0x68
100692e74:     	ldar	w8, [x8]
100692e78:     	cbz	w8, 0x100692d58 <_impl_backend$services$canvas_collaboration$discussions$$$function__1_initialize+0x3e8>
100692e7c:     	bl	0x1025929b8 <dyld_stub_binder+0x1025929b8>
100692e80:     	mov	x0, x20
100692e84:     	bl	0x102592994 <dyld_stub_binder+0x102592994>
100692e88:     	b	0x100692d58 <_impl_backend$services$canvas_collaboration$discussions$$$function__1_initialize+0x3e8>
100692e8c:     	adrp	x0, 0x102599000 <dyld_stub_binder+0x102599000>
100692e90:     	add	x0, x0, #0x9c7
100692e94:     	mov	x1, x24
100692e98:     	bl	0x102406f00 <_SET_CURRENT_EXCEPTION_TYPE_COMPLAINT>
100692e9c:     	mov	x0, x20
100692ea0:     	bl	0x100693174 <_CHECK_AND_CLEAR_STOP_ITERATION_OCCURRED>
100692ea4:     	tbz	w0, #0x0, 0x100692edc <_impl_backend$services$canvas_collaboration$discussions$$$function__1_initialize+0x56c>
100692ea8:     	ldr	x8, [x22]
100692eac:     	add	x8, x8, #0x1
100692eb0:     	str	x8, [x22]
100692eb4:     	ldr	x8, [x24]
100692eb8:     	subs	x8, x8, #0x1
100692ebc:     	str	x8, [x24]
100692ec0:     	b.eq	0x100692fac <_impl_backend$services$canvas_collaboration$discussions$$$function__1_initialize+0x63c>
100692ec4:     	ldr	x8, [x22]
100692ec8:     	subs	x8, x8, #0x1
100692ecc:     	str	x8, [x22]
100692ed0:     	b.eq	0x100692fcc <_impl_backend$services$canvas_collaboration$discussions$$$function__1_initialize+0x65c>
100692ed4:     	cbnz	x26, 0x100692fe0 <_impl_backend$services$canvas_collaboration$discussions$$$function__1_initialize+0x670>
100692ed8:     	b	0x100693020 <_impl_backend$services$canvas_collaboration$discussions$$$function__1_initialize+0x6b0>
100692edc:     	mov	x25, x26
100692ee0:     	ldur	x26, [x20, #0x60]
100692ee4:     	ldp	x28, x23, [x20, #0x68]
100692ee8:     	stp	xzr, xzr, [x20, #0x60]
100692eec:     	stur	xzr, [x20, #0x70]
100692ef0:     	ldr	x8, [x24]
100692ef4:     	subs	x8, x8, #0x1
100692ef8:     	str	x8, [x24]
100692efc:     	b.eq	0x100692f24 <_impl_backend$services$canvas_collaboration$discussions$$$function__1_initialize+0x5b4>
100692f00:     	ldr	x8, [x22]
100692f04:     	subs	x8, x8, #0x1
100692f08:     	str	x8, [x22]
100692f0c:     	b.eq	0x100692f44 <_impl_backend$services$canvas_collaboration$discussions$$$function__1_initialize+0x5d4>
100692f10:     	fmov	d0, x26
100692f14:     	mov.d	v0[1], x28
100692f18:     	str	q0, [sp, #0x10]
100692f1c:     	cbnz	x25, 0x100692f64 <_impl_backend$services$canvas_collaboration$discussions$$$function__1_initialize+0x5f4>
100692f20:     	b	0x100692fa4 <_impl_backend$services$canvas_collaboration$discussions$$$function__1_initialize+0x634>
100692f24:     	ldr	x8, [x24, #0x8]
100692f28:     	ldr	x8, [x8, #0x30]
100692f2c:     	mov	x0, x24
100692f30:     	blr	x8
100692f34:     	ldr	x8, [x22]
100692f38:     	subs	x8, x8, #0x1
100692f3c:     	str	x8, [x22]
100692f40:     	b.ne	0x100692f10 <_impl_backend$services$canvas_collaboration$discussions$$$function__1_initialize+0x5a0>
100692f44:     	ldr	x8, [x22, #0x8]
100692f48:     	ldr	x8, [x8, #0x30]
100692f4c:     	mov	x0, x22
100692f50:     	blr	x8
100692f54:     	fmov	d0, x26
100692f58:     	mov.d	v0[1], x28
100692f5c:     	str	q0, [sp, #0x10]
100692f60:     	cbz	x25, 0x100692fa4 <_impl_backend$services$canvas_collaboration$discussions$$$function__1_initialize+0x634>
100692f64:     	ldr	x8, [x25]
100692f68:     	subs	x8, x8, #0x1
100692f6c:     	str	x8, [x25]
100692f70:     	b.ne	0x100692f88 <_impl_backend$services$canvas_collaboration$discussions$$$function__1_initialize+0x618>
100692f74:     	ldr	x8, [x25, #0x8]
100692f78:     	ldr	x8, [x8, #0x30]
100692f7c:     	mov	x0, x25
100692f80:     	blr	x8
100692f84:     	ldr	x8, [x25]
100692f88:     	subs	x8, x8, #0x1
100692f8c:     	str	x8, [x25]
100692f90:     	b.ne	0x100692fa4 <_impl_backend$services$canvas_collaboration$discussions$$$function__1_initialize+0x634>
100692f94:     	ldr	x8, [x25, #0x8]
100692f98:     	ldr	x8, [x8, #0x30]
100692f9c:     	mov	x0, x25
100692fa0:     	blr	x8
100692fa4:     	mov	w1, #0xe                ; =14
100692fa8:     	b	0x100692b18 <_impl_backend$services$canvas_collaboration$discussions$$$function__1_initialize+0x1a8>
100692fac:     	ldr	x8, [x24, #0x8]
100692fb0:     	ldr	x8, [x8, #0x30]
100692fb4:     	mov	x0, x24
100692fb8:     	blr	x8
100692fbc:     	ldr	x8, [x22]
100692fc0:     	subs	x8, x8, #0x1
100692fc4:     	str	x8, [x22]
100692fc8:     	b.ne	0x100692ed4 <_impl_backend$services$canvas_collaboration$discussions$$$function__1_initialize+0x564>
100692fcc:     	ldr	x8, [x22, #0x8]
100692fd0:     	ldr	x8, [x8, #0x30]
100692fd4:     	mov	x0, x22
100692fd8:     	blr	x8
100692fdc:     	cbz	x26, 0x100693020 <_impl_backend$services$canvas_collaboration$discussions$$$function__1_initialize+0x6b0>
100692fe0:     	ldr	x8, [x26]
100692fe4:     	subs	x8, x8, #0x1
100692fe8:     	str	x8, [x26]
100692fec:     	b.ne	0x100693004 <_impl_backend$services$canvas_collaboration$discussions$$$function__1_initialize+0x694>
100692ff0:     	ldr	x8, [x26, #0x8]
100692ff4:     	ldr	x8, [x8, #0x30]
100692ff8:     	mov	x0, x26
100692ffc:     	blr	x8
100693000:     	ldr	x8, [x26]
100693004:     	subs	x8, x8, #0x1
100693008:     	str	x8, [x26]
10069300c:     	b.ne	0x100693020 <_impl_backend$services$canvas_collaboration$discussions$$$function__1_initialize+0x6b0>
100693010:     	ldr	x8, [x26, #0x8]
100693014:     	ldr	x8, [x8, #0x30]
100693018:     	mov	x0, x26
10069301c:     	blr	x8
100693020:     	mov	x0, x22
100693024:     	mov	x1, x23
100693028:     	bl	0x102592d60 <dyld_stub_binder+0x102592d60>
10069302c:     	mov	x23, x0
100693030:     	ldr	x8, [x22]
100693034:     	subs	x8, x8, #0x1
100693038:     	str	x8, [x22]
10069303c:     	b.ne	0x100693050 <_impl_backend$services$canvas_collaboration$discussions$$$function__1_initialize+0x6e0>
100693040:     	ldr	x8, [x22, #0x8]
100693044:     	ldr	x8, [x8, #0x30]
100693048:     	mov	x0, x22
10069304c:     	blr	x8
100693050:     	cmn	w23, #0x1
100693054:     	b.eq	0x100693130 <_impl_backend$services$canvas_collaboration$discussions$$$function__1_initialize+0x7c0>
100693058:     	cbnz	w23, 0x1006930a4 <_impl_backend$services$canvas_collaboration$discussions$$$function__1_initialize+0x734>
10069305c:     	mov	w8, #0xf                ; =15
100693060:     	str	w8, [x21, #0x28]
100693064:     	adrp	x8, 0x1025fc000 <__MergedGlobals.124+0x580>
100693068:     	add	x8, x8, #0x630
10069306c:     	ldr	x2, [x8]
100693070:     	ldr	x8, [x8, #0x10]
100693074:     	ldr	x3, [x8, #0x18]
100693078:     	mov	x0, x20
10069307c:     	mov	x1, x19
100693080:     	bl	0x102575514 <_CALL_METHOD_WITH_SINGLE_ARG>
100693084:     	cbz	x0, 0x100693148 <_impl_backend$services$canvas_collaboration$discussions$$$function__1_initialize+0x7d8>
100693088:     	ldr	x8, [x0]
10069308c:     	subs	x8, x8, #0x1
100693090:     	str	x8, [x0]
100693094:     	b.ne	0x1006930a4 <_impl_backend$services$canvas_collaboration$discussions$$$function__1_initialize+0x734>
100693098:     	ldr	x8, [x0, #0x8]
10069309c:     	ldr	x8, [x8, #0x30]
1006930a0:     	blr	x8
1006930a4:     	ldr	x8, [x20, #0x38]
1006930a8:     	ldr	x9, [x8, #0x8]
1006930ac:     	ldp	x20, x9, [x9, #0x28]
1006930b0:     	str	x9, [x8, #0x8]
1006930b4:     	mov	w8, #-0x1               ; =-1
1006930b8:     	str	w8, [x20, #0x40]
1006930bc:     	ldr	x0, [x20, #0x10]
1006930c0:     	cbz	x0, 0x1006930e4 <_impl_backend$services$canvas_collaboration$discussions$$$function__1_initialize+0x774>
1006930c4:     	str	xzr, [x20, #0x10]
1006930c8:     	ldr	x8, [x0]
1006930cc:     	subs	x8, x8, #0x1
1006930d0:     	str	x8, [x0]
1006930d4:     	b.ne	0x1006930e4 <_impl_backend$services$canvas_collaboration$discussions$$$function__1_initialize+0x774>
1006930d8:     	ldr	x8, [x0, #0x8]
1006930dc:     	ldr	x8, [x8, #0x30]
1006930e0:     	blr	x8
1006930e4:     	ldr	x8, [x20]
1006930e8:     	subs	x8, x8, #0x1
1006930ec:     	str	x8, [x20]
1006930f0:     	b.ne	0x100693104 <_impl_backend$services$canvas_collaboration$discussions$$$function__1_initialize+0x794>
1006930f4:     	ldr	x8, [x20, #0x8]
1006930f8:     	ldr	x8, [x8, #0x30]
1006930fc:     	mov	x0, x20
100693100:     	blr	x8
100693104:     	str	xzr, [x20, #0x88]
100693108:     	adrp	x0, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
10069310c:     	ldr	x0, [x0, #0x388]
100693110:     	ldr	x8, [x0]
100693114:     	add	x8, x8, #0x1
100693118:     	str	x8, [x0]
10069311c:     	ldr	x8, [x19]
100693120:     	subs	x8, x8, #0x1
100693124:     	str	x8, [x19]
100693128:     	b.ne	0x100692cf4 <_impl_backend$services$canvas_collaboration$discussions$$$function__1_initialize+0x384>
10069312c:     	b	0x100692cdc <_impl_backend$services$canvas_collaboration$discussions$$$function__1_initialize+0x36c>
100693130:     	ldr	q0, [x20, #0x60]
100693134:     	str	q0, [sp, #0x10]
100693138:     	ldr	x23, [x20, #0x70]
10069313c:     	stp	xzr, xzr, [x20, #0x60]
100693140:     	mov	w1, #0xe                ; =14
100693144:     	b	0x10069315c <_impl_backend$services$canvas_collaboration$discussions$$$function__1_initialize+0x7ec>
100693148:     	ldr	q0, [x20, #0x60]
10069314c:     	str	q0, [sp, #0x10]
100693150:     	ldr	x23, [x20, #0x70]
100693154:     	stp	xzr, xzr, [x20, #0x60]
100693158:     	mov	w1, #0xf                ; =15
10069315c:     	stur	xzr, [x20, #0x70]
100693160:     	b	0x100692b18 <_impl_backend$services$canvas_collaboration$discussions$$$function__1_initialize+0x1a8>
100693164:     	str	xzr, [x20, #0x90]
100693168:     	mov	x0, x20
10069316c:     	bl	0x100693644 <_SET_CURRENT_EXCEPTION_TYPE0>
100693170:     	b	0x100692ee0 <_impl_backend$services$canvas_collaboration$discussions$$$function__1_initialize+0x570>

00000001006936f4 <_impl_backend$services$canvas_collaboration$discussions$$$function__2_revision>:
1006936f4:     	sub	sp, sp, #0x90
1006936f8:     	stp	x26, x25, [sp, #0x40]
1006936fc:     	stp	x24, x23, [sp, #0x50]
100693700:     	stp	x22, x21, [sp, #0x60]
100693704:     	stp	x20, x19, [sp, #0x70]
100693708:     	stp	x29, x30, [sp, #0x80]
10069370c:     	add	x29, sp, #0x80
100693710:     	mov	x21, x0
100693714:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100693718:     	ldr	x8, [x8, #0x10]
10069371c:     	ldr	x8, [x8]
100693720:     	str	x8, [sp, #0x38]
100693724:     	ldp	x20, x19, [x2]
100693728:     	adrp	x25, 0x1025fc000 <__MergedGlobals.124+0x580>
10069372c:     	ldr	x22, [x25, #0x598]
100693730:     	cbz	x22, 0x100693770 <_impl_backend$services$canvas_collaboration$discussions$$$function__2_revision+0x7c>
100693734:     	ldr	x8, [x22]
100693738:     	cmp	x8, #0x2
10069373c:     	b.lt	0x10069374c <_impl_backend$services$canvas_collaboration$discussions$$$function__2_revision+0x58>
100693740:     	sub	x8, x8, #0x1
100693744:     	str	x8, [x22]
100693748:     	b	0x100693770 <_impl_backend$services$canvas_collaboration$discussions$$$function__2_revision+0x7c>
10069374c:     	ldr	x9, [x22, #0x10]
100693750:     	cbz	x9, 0x100693798 <_impl_backend$services$canvas_collaboration$discussions$$$function__2_revision+0xa4>
100693754:     	subs	x8, x8, #0x1
100693758:     	str	x8, [x22]
10069375c:     	b.ne	0x100693770 <_impl_backend$services$canvas_collaboration$discussions$$$function__2_revision+0x7c>
100693760:     	ldr	x8, [x22, #0x8]
100693764:     	ldr	x8, [x8, #0x30]
100693768:     	mov	x0, x22
10069376c:     	blr	x8
100693770:     	adrp	x23, 0x1025fc000 <__MergedGlobals.124+0x580>
100693774:     	add	x23, x23, #0x588
100693778:     	ldr	x1, [x23]
10069377c:     	adrp	x8, 0x1025d1000 <_global_constants+0x88>
100693780:     	ldr	x2, [x8, #0x920]
100693784:     	mov	x0, x21
100693788:     	mov	w3, #0x10               ; =16
10069378c:     	bl	0x102407d40 <_MAKE_FUNCTION_FRAME>
100693790:     	mov	x22, x0
100693794:     	str	x0, [x23, #0x10]
100693798:     	ldr	x9, [x21, #0x38]
10069379c:     	add	x10, x22, #0x58
1006937a0:     	ldr	x8, [x9, #0x8]
1006937a4:     	str	x8, [x22, #0x88]
1006937a8:     	str	x10, [x9, #0x8]
1006937ac:     	cbz	x8, 0x1006937f8 <_impl_backend$services$canvas_collaboration$discussions$$$function__2_revision+0x104>
1006937b0:     	ldrb	w9, [x8, #0x45]
1006937b4:     	cmp	w9, #0x1
1006937b8:     	b.eq	0x1006937d8 <_impl_backend$services$canvas_collaboration$discussions$$$function__2_revision+0xe4>
1006937bc:     	ldr	x9, [x8, #0x38]
1006937c0:     	ldr	x10, [x8, #0x20]
1006937c4:     	ldrsw	x11, [x10, #0xa8]
1006937c8:     	add	x10, x10, x11, lsl #1
1006937cc:     	add	x10, x10, #0xb8
1006937d0:     	cmp	x9, x10
1006937d4:     	b.lo	0x1006937f8 <_impl_backend$services$canvas_collaboration$discussions$$$function__2_revision+0x104>
1006937d8:     	ldr	x9, [x22, #0x80]
1006937dc:     	cbz	x9, 0x1006937f8 <_impl_backend$services$canvas_collaboration$discussions$$$function__2_revision+0x104>
1006937e0:     	ldr	x8, [x8, #0x28]
1006937e4:     	str	x8, [x9, #0x10]
1006937e8:     	cbz	x8, 0x1006937f8 <_impl_backend$services$canvas_collaboration$discussions$$$function__2_revision+0x104>
1006937ec:     	ldr	x9, [x8]
1006937f0:     	add	x9, x9, #0x1
1006937f4:     	str	x9, [x8]
1006937f8:     	str	wzr, [x22, #0x40]
1006937fc:     	ldr	x8, [x22]
100693800:     	add	x8, x8, #0x1
100693804:     	str	x8, [x22]
100693808:     	adrp	x23, 0x1025fc000 <__MergedGlobals.124+0x580>
10069380c:     	add	x23, x23, #0x630
100693810:     	ldr	x26, [x23, #0x18]
100693814:     	mov	x0, x21
100693818:     	mov	w1, #0x1                ; =1
10069381c:     	bl	0x102416350 <_MAKE_TUPLE_EMPTY>
100693820:     	mov	x24, x0
100693824:     	ldr	x8, [x19]
100693828:     	add	x8, x8, #0x1
10069382c:     	str	x8, [x19]
100693830:     	str	x19, [x0, #0x18]
100693834:     	mov	w8, #0x13               ; =19
100693838:     	str	w8, [x22, #0x28]
10069383c:     	stp	x26, x0, [sp, #0x28]
100693840:     	ldr	x2, [x23]
100693844:     	add	x3, sp, #0x28
100693848:     	mov	x0, x21
10069384c:     	mov	x1, x20
100693850:     	bl	0x102575604 <_CALL_METHOD_WITH_ARGS2>
100693854:     	mov	x23, x0
100693858:     	ldr	x8, [x24]
10069385c:     	subs	x8, x8, #0x1
100693860:     	str	x8, [x24]
100693864:     	b.eq	0x100693870 <_impl_backend$services$canvas_collaboration$discussions$$$function__2_revision+0x17c>
100693868:     	cbnz	x23, 0x100693884 <_impl_backend$services$canvas_collaboration$discussions$$$function__2_revision+0x190>
10069386c:     	b	0x100693980 <_impl_backend$services$canvas_collaboration$discussions$$$function__2_revision+0x28c>
100693870:     	ldr	x8, [x24, #0x8]
100693874:     	ldr	x8, [x8, #0x30]
100693878:     	mov	x0, x24
10069387c:     	blr	x8
100693880:     	cbz	x23, 0x100693980 <_impl_backend$services$canvas_collaboration$discussions$$$function__2_revision+0x28c>
100693884:     	mov	w8, #0x13               ; =19
100693888:     	str	w8, [x22, #0x28]
10069388c:     	adrp	x8, 0x1025fc000 <__MergedGlobals.124+0x580>
100693890:     	ldr	x2, [x8, #0x650]
100693894:     	mov	x0, x21
100693898:     	mov	x1, x23
10069389c:     	bl	0x1025753f4 <_CALL_METHOD_NO_ARGS>
1006938a0:     	mov	x24, x0
1006938a4:     	ldr	x8, [x23]
1006938a8:     	subs	x8, x8, #0x1
1006938ac:     	str	x8, [x23]
1006938b0:     	b.eq	0x1006938bc <_impl_backend$services$canvas_collaboration$discussions$$$function__2_revision+0x1c8>
1006938b4:     	cbnz	x24, 0x1006938d0 <_impl_backend$services$canvas_collaboration$discussions$$$function__2_revision+0x1dc>
1006938b8:     	b	0x100693980 <_impl_backend$services$canvas_collaboration$discussions$$$function__2_revision+0x28c>
1006938bc:     	ldr	x8, [x23, #0x8]
1006938c0:     	ldr	x8, [x8, #0x30]
1006938c4:     	mov	x0, x23
1006938c8:     	blr	x8
1006938cc:     	cbz	x24, 0x100693980 <_impl_backend$services$canvas_collaboration$discussions$$$function__2_revision+0x28c>
1006938d0:     	adrp	x8, 0x1025d0000 <_Nuitka_Loader_Type+0x30>
1006938d4:     	add	x8, x8, #0xf78
1006938d8:     	ldr	x2, [x8, #0x10]
1006938dc:     	mov	x0, x21
1006938e0:     	mov	x1, x24
1006938e4:     	mov	x3, #0x0                ; =0
1006938e8:     	bl	0x10069328c <_LOOKUP_SUBSCRIPT_CONST>
1006938ec:     	mov	x23, x0
1006938f0:     	ldr	x8, [x24]
1006938f4:     	subs	x8, x8, #0x1
1006938f8:     	str	x8, [x24]
1006938fc:     	b.eq	0x10069396c <_impl_backend$services$canvas_collaboration$discussions$$$function__2_revision+0x278>
100693900:     	cbz	x23, 0x100693980 <_impl_backend$services$canvas_collaboration$discussions$$$function__2_revision+0x28c>
100693904:     	ldr	x8, [x21, #0x38]
100693908:     	ldr	x9, [x8, #0x8]
10069390c:     	ldp	x21, x9, [x9, #0x28]
100693910:     	str	x9, [x8, #0x8]
100693914:     	mov	w8, #-0x1               ; =-1
100693918:     	str	w8, [x21, #0x40]
10069391c:     	ldr	x0, [x21, #0x10]
100693920:     	cbz	x0, 0x100693944 <_impl_backend$services$canvas_collaboration$discussions$$$function__2_revision+0x250>
100693924:     	str	xzr, [x21, #0x10]
100693928:     	ldr	x8, [x0]
10069392c:     	subs	x8, x8, #0x1
100693930:     	str	x8, [x0]
100693934:     	b.ne	0x100693944 <_impl_backend$services$canvas_collaboration$discussions$$$function__2_revision+0x250>
100693938:     	ldr	x8, [x0, #0x8]
10069393c:     	ldr	x8, [x8, #0x30]
100693940:     	blr	x8
100693944:     	ldr	x8, [x21]
100693948:     	subs	x8, x8, #0x1
10069394c:     	str	x8, [x21]
100693950:     	b.eq	0x100693bd8 <_impl_backend$services$canvas_collaboration$discussions$$$function__2_revision+0x4e4>
100693954:     	str	xzr, [x21, #0x88]
100693958:     	ldr	x8, [x20]
10069395c:     	subs	x8, x8, #0x1
100693960:     	str	x8, [x20]
100693964:     	b.ne	0x100693b80 <_impl_backend$services$canvas_collaboration$discussions$$$function__2_revision+0x48c>
100693968:     	b	0x100693bfc <_impl_backend$services$canvas_collaboration$discussions$$$function__2_revision+0x508>
10069396c:     	ldr	x8, [x24, #0x8]
100693970:     	ldr	x8, [x8, #0x30]
100693974:     	mov	x0, x24
100693978:     	blr	x8
10069397c:     	cbnz	x23, 0x100693904 <_impl_backend$services$canvas_collaboration$discussions$$$function__2_revision+0x210>
100693980:     	ldr	q0, [x21, #0x60]
100693984:     	str	q0, [sp, #0x10]
100693988:     	ldr	x24, [x21, #0x70]
10069398c:     	stp	xzr, xzr, [x21, #0x68]
100693990:     	str	xzr, [x21, #0x60]
100693994:     	cbz	x24, 0x1006939d4 <_impl_backend$services$canvas_collaboration$discussions$$$function__2_revision+0x2e0>
100693998:     	ldr	x8, [x24, #0x18]
10069399c:     	cmp	x8, x22
1006939a0:     	b.eq	0x1006939e8 <_impl_backend$services$canvas_collaboration$discussions$$$function__2_revision+0x2f4>
1006939a4:     	mov	x0, x22
1006939a8:     	mov	w1, #0x13               ; =19
1006939ac:     	bl	0x102443930 <_MAKE_TRACEBACK>
1006939b0:     	mov	x23, x0
1006939b4:     	str	x24, [x0, #0x10]
1006939b8:     	ldr	x8, [x24]
1006939bc:     	cbnz	x8, 0x1006939ec <_impl_backend$services$canvas_collaboration$discussions$$$function__2_revision+0x2f8>
1006939c0:     	ldr	x8, [x24, #0x8]
1006939c4:     	ldr	x8, [x8, #0x30]
1006939c8:     	mov	x0, x24
1006939cc:     	blr	x8
1006939d0:     	b	0x1006939ec <_impl_backend$services$canvas_collaboration$discussions$$$function__2_revision+0x2f8>
1006939d4:     	mov	x0, x22
1006939d8:     	mov	w1, #0x13               ; =19
1006939dc:     	bl	0x102443930 <_MAKE_TRACEBACK>
1006939e0:     	mov	x23, x0
1006939e4:     	b	0x1006939ec <_impl_backend$services$canvas_collaboration$discussions$$$function__2_revision+0x2f8>
1006939e8:     	mov	x23, x24
1006939ec:     	stp	x20, x19, [sp]
1006939f0:     	adrp	x1, 0x102599000 <dyld_stub_binder+0x102599000>
1006939f4:     	add	x1, x1, #0x9e6
1006939f8:     	mov	x0, x22
1006939fc:     	bl	0x102408294 <_Nuitka_Frame_AttachLocals>
100693a00:     	ldr	x0, [x25, #0x598]
100693a04:     	cmp	x22, x0
100693a08:     	b.ne	0x100693a2c <_impl_backend$services$canvas_collaboration$discussions$$$function__2_revision+0x338>
100693a0c:     	ldr	x8, [x0]
100693a10:     	subs	x8, x8, #0x1
100693a14:     	str	x8, [x0]
100693a18:     	b.ne	0x100693a28 <_impl_backend$services$canvas_collaboration$discussions$$$function__2_revision+0x334>
100693a1c:     	ldr	x8, [x0, #0x8]
100693a20:     	ldr	x8, [x8, #0x30]
100693a24:     	blr	x8
100693a28:     	str	xzr, [x25, #0x598]
100693a2c:     	ldr	x8, [x21, #0x38]
100693a30:     	ldr	x9, [x8, #0x8]
100693a34:     	ldp	x22, x9, [x9, #0x28]
100693a38:     	str	x9, [x8, #0x8]
100693a3c:     	mov	w8, #-0x1               ; =-1
100693a40:     	str	w8, [x22, #0x40]
100693a44:     	ldr	x0, [x22, #0x10]
100693a48:     	cbz	x0, 0x100693a60 <_impl_backend$services$canvas_collaboration$discussions$$$function__2_revision+0x36c>
100693a4c:     	str	xzr, [x22, #0x10]
100693a50:     	ldr	x8, [x0]
100693a54:     	subs	x8, x8, #0x1
100693a58:     	str	x8, [x0]
100693a5c:     	b.eq	0x100693ab0 <_impl_backend$services$canvas_collaboration$discussions$$$function__2_revision+0x3bc>
100693a60:     	ldr	x8, [x22]
100693a64:     	subs	x8, x8, #0x1
100693a68:     	str	x8, [x22]
100693a6c:     	b.eq	0x100693acc <_impl_backend$services$canvas_collaboration$discussions$$$function__2_revision+0x3d8>
100693a70:     	str	xzr, [x22, #0x88]
100693a74:     	ldr	x8, [x20]
100693a78:     	subs	x8, x8, #0x1
100693a7c:     	str	x8, [x20]
100693a80:     	b.eq	0x100693af0 <_impl_backend$services$canvas_collaboration$discussions$$$function__2_revision+0x3fc>
100693a84:     	ldr	x8, [x19]
100693a88:     	subs	x8, x8, #0x1
100693a8c:     	str	x8, [x19]
100693a90:     	b.eq	0x100693b10 <_impl_backend$services$canvas_collaboration$discussions$$$function__2_revision+0x41c>
100693a94:     	ldp	x0, x20, [x21, #0x60]
100693a98:     	ldr	x19, [x21, #0x70]
100693a9c:     	ldr	q0, [sp, #0x10]
100693aa0:     	str	q0, [x21, #0x60]
100693aa4:     	str	x23, [x21, #0x70]
100693aa8:     	cbnz	x0, 0x100693b38 <_impl_backend$services$canvas_collaboration$discussions$$$function__2_revision+0x444>
100693aac:     	b	0x100693b54 <_impl_backend$services$canvas_collaboration$discussions$$$function__2_revision+0x460>
100693ab0:     	ldr	x8, [x0, #0x8]
100693ab4:     	ldr	x8, [x8, #0x30]
100693ab8:     	blr	x8
100693abc:     	ldr	x8, [x22]
100693ac0:     	subs	x8, x8, #0x1
100693ac4:     	str	x8, [x22]
100693ac8:     	b.ne	0x100693a70 <_impl_backend$services$canvas_collaboration$discussions$$$function__2_revision+0x37c>
100693acc:     	ldr	x8, [x22, #0x8]
100693ad0:     	ldr	x8, [x8, #0x30]
100693ad4:     	mov	x0, x22
100693ad8:     	blr	x8
100693adc:     	str	xzr, [x22, #0x88]
100693ae0:     	ldr	x8, [x20]
100693ae4:     	subs	x8, x8, #0x1
100693ae8:     	str	x8, [x20]
100693aec:     	b.ne	0x100693a84 <_impl_backend$services$canvas_collaboration$discussions$$$function__2_revision+0x390>
100693af0:     	ldr	x8, [x20, #0x8]
100693af4:     	ldr	x8, [x8, #0x30]
100693af8:     	mov	x0, x20
100693afc:     	blr	x8
100693b00:     	ldr	x8, [x19]
100693b04:     	subs	x8, x8, #0x1
100693b08:     	str	x8, [x19]
100693b0c:     	b.ne	0x100693a94 <_impl_backend$services$canvas_collaboration$discussions$$$function__2_revision+0x3a0>
100693b10:     	ldr	x8, [x19, #0x8]
100693b14:     	ldr	x8, [x8, #0x30]
100693b18:     	mov	x0, x19
100693b1c:     	blr	x8
100693b20:     	ldp	x0, x20, [x21, #0x60]
100693b24:     	ldr	x19, [x21, #0x70]
100693b28:     	ldr	q0, [sp, #0x10]
100693b2c:     	str	q0, [x21, #0x60]
100693b30:     	str	x23, [x21, #0x70]
100693b34:     	cbz	x0, 0x100693b54 <_impl_backend$services$canvas_collaboration$discussions$$$function__2_revision+0x460>
100693b38:     	ldr	x8, [x0]
100693b3c:     	subs	x8, x8, #0x1
100693b40:     	str	x8, [x0]
100693b44:     	b.ne	0x100693b54 <_impl_backend$services$canvas_collaboration$discussions$$$function__2_revision+0x460>
100693b48:     	ldr	x8, [x0, #0x8]
100693b4c:     	ldr	x8, [x8, #0x30]
100693b50:     	blr	x8
100693b54:     	cbz	x20, 0x100693b78 <_impl_backend$services$canvas_collaboration$discussions$$$function__2_revision+0x484>
100693b58:     	ldr	x8, [x20]
100693b5c:     	subs	x8, x8, #0x1
100693b60:     	str	x8, [x20]
100693b64:     	b.ne	0x100693b78 <_impl_backend$services$canvas_collaboration$discussions$$$function__2_revision+0x484>
100693b68:     	ldr	x8, [x20, #0x8]
100693b6c:     	ldr	x8, [x8, #0x30]
100693b70:     	mov	x0, x20
100693b74:     	blr	x8
100693b78:     	mov	x23, #0x0               ; =0
100693b7c:     	cbz	x19, 0x100693ba0 <_impl_backend$services$canvas_collaboration$discussions$$$function__2_revision+0x4ac>
100693b80:     	ldr	x8, [x19]
100693b84:     	subs	x8, x8, #0x1
100693b88:     	str	x8, [x19]
100693b8c:     	b.ne	0x100693ba0 <_impl_backend$services$canvas_collaboration$discussions$$$function__2_revision+0x4ac>
100693b90:     	ldr	x8, [x19, #0x8]
100693b94:     	ldr	x8, [x8, #0x30]
100693b98:     	mov	x0, x19
100693b9c:     	blr	x8
100693ba0:     	ldr	x8, [sp, #0x38]
100693ba4:     	adrp	x9, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100693ba8:     	ldr	x9, [x9, #0x10]
100693bac:     	ldr	x9, [x9]
100693bb0:     	cmp	x9, x8
100693bb4:     	b.ne	0x100693c10 <_impl_backend$services$canvas_collaboration$discussions$$$function__2_revision+0x51c>
100693bb8:     	mov	x0, x23
100693bbc:     	ldp	x29, x30, [sp, #0x80]
100693bc0:     	ldp	x20, x19, [sp, #0x70]
100693bc4:     	ldp	x22, x21, [sp, #0x60]
100693bc8:     	ldp	x24, x23, [sp, #0x50]
100693bcc:     	ldp	x26, x25, [sp, #0x40]
100693bd0:     	add	sp, sp, #0x90
100693bd4:     	ret
100693bd8:     	ldr	x8, [x21, #0x8]
100693bdc:     	ldr	x8, [x8, #0x30]
100693be0:     	mov	x0, x21
100693be4:     	blr	x8
100693be8:     	str	xzr, [x21, #0x88]
100693bec:     	ldr	x8, [x20]
100693bf0:     	subs	x8, x8, #0x1
100693bf4:     	str	x8, [x20]
100693bf8:     	b.ne	0x100693b80 <_impl_backend$services$canvas_collaboration$discussions$$$function__2_revision+0x48c>
100693bfc:     	ldr	x8, [x20, #0x8]
100693c00:     	ldr	x8, [x8, #0x30]
100693c04:     	mov	x0, x20
100693c08:     	blr	x8
100693c0c:     	b	0x100693b80 <_impl_backend$services$canvas_collaboration$discussions$$$function__2_revision+0x48c>
100693c10:     	bl	0x1025930f0 <dyld_stub_binder+0x1025930f0>

0000000100693c14 <_impl_backend$services$canvas_collaboration$discussions$$$function__3_record>:
100693c14:     	sub	sp, sp, #0x130
100693c18:     	stp	x28, x27, [sp, #0xd0]
100693c1c:     	stp	x26, x25, [sp, #0xe0]
100693c20:     	stp	x24, x23, [sp, #0xf0]
100693c24:     	stp	x22, x21, [sp, #0x100]
100693c28:     	stp	x20, x19, [sp, #0x110]
100693c2c:     	stp	x29, x30, [sp, #0x120]
100693c30:     	add	x29, sp, #0x120
100693c34:     	mov	x25, x0
100693c38:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100693c3c:     	ldr	x8, [x8, #0x10]
100693c40:     	ldr	x8, [x8]
100693c44:     	stur	x8, [x29, #-0x60]
100693c48:     	ldp	x1, x8, [x2]
100693c4c:     	stp	x8, x1, [sp, #0x80]
100693c50:     	ldp	x22, x28, [x2, #0x10]
100693c54:     	ldp	x27, x26, [x2, #0x20]
100693c58:     	ldp	x23, x24, [x2, #0x30]
100693c5c:     	ldr	x19, [x2, #0x40]
100693c60:     	stp	xzr, xzr, [sp, #0x90]
100693c64:     	str	xzr, [sp, #0xa0]
100693c68:     	adrp	x8, 0x1025fc000 <__MergedGlobals.124+0x580>
100693c6c:     	ldr	x21, [x8, #0x5a0]
100693c70:     	cbz	x21, 0x100693cb0 <_impl_backend$services$canvas_collaboration$discussions$$$function__3_record+0x9c>
100693c74:     	ldr	x8, [x21]
100693c78:     	cmp	x8, #0x2
100693c7c:     	b.lt	0x100693c8c <_impl_backend$services$canvas_collaboration$discussions$$$function__3_record+0x78>
100693c80:     	sub	x8, x8, #0x1
100693c84:     	str	x8, [x21]
100693c88:     	b	0x100693cb0 <_impl_backend$services$canvas_collaboration$discussions$$$function__3_record+0x9c>
100693c8c:     	ldr	x9, [x21, #0x10]
100693c90:     	cbz	x9, 0x100693cdc <_impl_backend$services$canvas_collaboration$discussions$$$function__3_record+0xc8>
100693c94:     	subs	x8, x8, #0x1
100693c98:     	str	x8, [x21]
100693c9c:     	b.ne	0x100693cb0 <_impl_backend$services$canvas_collaboration$discussions$$$function__3_record+0x9c>
100693ca0:     	ldr	x8, [x21, #0x8]
100693ca4:     	ldr	x8, [x8, #0x30]
100693ca8:     	mov	x0, x21
100693cac:     	blr	x8
100693cb0:     	adrp	x20, 0x1025fc000 <__MergedGlobals.124+0x580>
100693cb4:     	add	x20, x20, #0x580
100693cb8:     	ldr	x1, [x20]
100693cbc:     	adrp	x8, 0x1025d1000 <_global_constants+0x88>
100693cc0:     	ldr	x2, [x8, #0x920]
100693cc4:     	mov	x0, x25
100693cc8:     	mov	w3, #0x48               ; =72
100693ccc:     	bl	0x102407d40 <_MAKE_FUNCTION_FRAME>
100693cd0:     	mov	x21, x0
100693cd4:     	str	x0, [x20, #0x20]
100693cd8:     	ldr	x1, [sp, #0x88]
100693cdc:     	str	x22, [sp, #0x78]
100693ce0:     	ldr	x9, [x25, #0x38]
100693ce4:     	add	x10, x21, #0x58
100693ce8:     	ldr	x8, [x9, #0x8]
100693cec:     	str	x8, [x21, #0x88]
100693cf0:     	str	x10, [x9, #0x8]
100693cf4:     	cbz	x8, 0x100693d40 <_impl_backend$services$canvas_collaboration$discussions$$$function__3_record+0x12c>
100693cf8:     	ldrb	w9, [x8, #0x45]
100693cfc:     	cmp	w9, #0x1
100693d00:     	b.eq	0x100693d20 <_impl_backend$services$canvas_collaboration$discussions$$$function__3_record+0x10c>
100693d04:     	ldr	x9, [x8, #0x38]
100693d08:     	ldr	x10, [x8, #0x20]
100693d0c:     	ldrsw	x11, [x10, #0xa8]
100693d10:     	add	x10, x10, x11, lsl #1
100693d14:     	add	x10, x10, #0xb8
100693d18:     	cmp	x9, x10
100693d1c:     	b.lo	0x100693d40 <_impl_backend$services$canvas_collaboration$discussions$$$function__3_record+0x12c>
100693d20:     	ldr	x9, [x21, #0x80]
100693d24:     	cbz	x9, 0x100693d40 <_impl_backend$services$canvas_collaboration$discussions$$$function__3_record+0x12c>
100693d28:     	ldr	x8, [x8, #0x28]
100693d2c:     	str	x8, [x9, #0x10]
100693d30:     	cbz	x8, 0x100693d40 <_impl_backend$services$canvas_collaboration$discussions$$$function__3_record+0x12c>
100693d34:     	ldr	x9, [x8]
100693d38:     	add	x9, x9, #0x1
100693d3c:     	str	x9, [x8]
100693d40:     	str	wzr, [x21, #0x40]
100693d44:     	ldr	x8, [x21]
100693d48:     	add	x8, x8, #0x1
100693d4c:     	str	x8, [x21]
100693d50:     	adrp	x8, 0x1025fc000 <__MergedGlobals.124+0x580>
100693d54:     	ldr	x2, [x8, #0x630]
100693d58:     	mov	x0, x25
100693d5c:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
100693d60:     	cbz	x0, 0x100693ed8 <_impl_backend$services$canvas_collaboration$discussions$$$function__3_record+0x2c4>
100693d64:     	mov	x22, x0
100693d68:     	adrp	x8, 0x1025fc000 <__MergedGlobals.124+0x580>
100693d6c:     	ldr	x8, [x8, #0x658]
100693d70:     	str	x8, [sp, #0x60]
100693d74:     	mov	x0, x25
100693d78:     	mov	w1, #0x8                ; =8
100693d7c:     	bl	0x102416350 <_MAKE_TUPLE_EMPTY>
100693d80:     	mov	x20, x0
100693d84:     	ldp	x9, x10, [sp, #0x78]
100693d88:     	ldr	x8, [x10]
100693d8c:     	add	x8, x8, #0x1
100693d90:     	str	x8, [x10]
100693d94:     	str	x10, [x0, #0x18]
100693d98:     	ldr	x8, [x9]
100693d9c:     	add	x8, x8, #0x1
100693da0:     	str	x8, [x9]
100693da4:     	str	x9, [x0, #0x20]
100693da8:     	ldr	x8, [x28]
100693dac:     	add	x8, x8, #0x1
100693db0:     	str	x8, [x28]
100693db4:     	str	x28, [sp, #0x70]
100693db8:     	str	x28, [x0, #0x28]
100693dbc:     	ldr	x8, [x27]
100693dc0:     	add	x8, x8, #0x1
100693dc4:     	str	x8, [x27]
100693dc8:     	str	x27, [x0, #0x30]
100693dcc:     	bl	0x1006948fc <_module_var_accessor_backend$services$canvas_collaboration$discussions$json>
100693dd0:     	cbz	x0, 0x1006948c4 <_impl_backend$services$canvas_collaboration$discussions$$$function__3_record+0xcb0>
100693dd4:     	mov	x1, x0
100693dd8:     	adrp	x8, 0x1025fc000 <__MergedGlobals.124+0x580>
100693ddc:     	ldr	x2, [x8, #0x668]
100693de0:     	mov	x0, x25
100693de4:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
100693de8:     	cbz	x0, 0x100693efc <_impl_backend$services$canvas_collaboration$discussions$$$function__3_record+0x2e8>
100693dec:     	mov	x28, x0
100693df0:     	str	x23, [sp, #0x68]
100693df4:     	adrp	x8, 0x1025fc000 <__MergedGlobals.124+0x580>
100693df8:     	ldr	x2, [x8, #0x670]
100693dfc:     	mov	x0, x25
100693e00:     	mov	x1, x26
100693e04:     	bl	0x100694a20 <_LOOKUP_SUBSCRIPT>
100693e08:     	cbz	x0, 0x100693f18 <_impl_backend$services$canvas_collaboration$discussions$$$function__3_record+0x304>
100693e0c:     	mov	x23, x0
100693e10:     	str	x24, [sp, #0x58]
100693e14:     	mov	w8, #0x18               ; =24
100693e18:     	str	w8, [x21, #0x28]
100693e1c:     	mov	x0, x25
100693e20:     	mov	x1, x28
100693e24:     	mov	x2, x23
100693e28:     	bl	0x10256a528 <_CALL_FUNCTION_WITH_SINGLE_ARG>
100693e2c:     	mov	x24, x0
100693e30:     	ldr	x8, [x28]
100693e34:     	subs	x8, x8, #0x1
100693e38:     	str	x8, [x28]
100693e3c:     	b.eq	0x100693f58 <_impl_backend$services$canvas_collaboration$discussions$$$function__3_record+0x344>
100693e40:     	ldr	x8, [x23]
100693e44:     	subs	x8, x8, #0x1
100693e48:     	str	x8, [x23]
100693e4c:     	b.eq	0x100693f78 <_impl_backend$services$canvas_collaboration$discussions$$$function__3_record+0x364>
100693e50:     	cbz	x24, 0x100693f8c <_impl_backend$services$canvas_collaboration$discussions$$$function__3_record+0x378>
100693e54:     	str	x24, [x20, #0x38]
100693e58:     	bl	0x1006948fc <_module_var_accessor_backend$services$canvas_collaboration$discussions$json>
100693e5c:     	ldr	x23, [sp, #0x68]
100693e60:     	cbz	x0, 0x1006948dc <_impl_backend$services$canvas_collaboration$discussions$$$function__3_record+0xcc8>
100693e64:     	mov	x1, x0
100693e68:     	adrp	x8, 0x1025fc000 <__MergedGlobals.124+0x580>
100693e6c:     	ldr	x2, [x8, #0x668]
100693e70:     	mov	x0, x25
100693e74:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
100693e78:     	ldr	x24, [sp, #0x58]
100693e7c:     	cbz	x0, 0x100693efc <_impl_backend$services$canvas_collaboration$discussions$$$function__3_record+0x2e8>
100693e80:     	str	x0, [sp, #0x50]
100693e84:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100693e88:     	ldr	x8, [x8, #0x3a0]
100693e8c:     	cmp	x24, x8
100693e90:     	b.eq	0x100693fe8 <_impl_backend$services$canvas_collaboration$discussions$$$function__3_record+0x3d4>
100693e94:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100693e98:     	ldr	x8, [x8, #0x380]
100693e9c:     	cmp	x24, x8
100693ea0:     	b.eq	0x10069403c <_impl_backend$services$canvas_collaboration$discussions$$$function__3_record+0x428>
100693ea4:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100693ea8:     	ldr	x8, [x8, #0x388]
100693eac:     	cmp	x24, x8
100693eb0:     	b.eq	0x10069403c <_impl_backend$services$canvas_collaboration$discussions$$$function__3_record+0x428>
100693eb4:     	ldr	x8, [x24, #0x8]
100693eb8:     	ldr	x9, [x8, #0x60]
100693ebc:     	cbz	x9, 0x100693fac <_impl_backend$services$canvas_collaboration$discussions$$$function__3_record+0x398>
100693ec0:     	ldr	x9, [x9, #0x48]
100693ec4:     	cbz	x9, 0x100693fac <_impl_backend$services$canvas_collaboration$discussions$$$function__3_record+0x398>
100693ec8:     	mov	x0, x24
100693ecc:     	blr	x9
100693ed0:     	sxtw	x0, w0
100693ed4:     	b	0x100693fe0 <_impl_backend$services$canvas_collaboration$discussions$$$function__3_record+0x3cc>
100693ed8:     	ldr	q0, [x25, #0x60]
100693edc:     	str	q0, [sp, #0x90]
100693ee0:     	ldr	x8, [x25, #0x70]
100693ee4:     	str	x8, [sp, #0xa0]
100693ee8:     	stp	xzr, xzr, [x25, #0x68]
100693eec:     	str	xzr, [x25, #0x60]
100693ef0:     	mov	w1, #0x17               ; =23
100693ef4:     	ldr	x22, [sp, #0x78]
100693ef8:     	b	0x100694360 <_impl_backend$services$canvas_collaboration$discussions$$$function__3_record+0x74c>
100693efc:     	ldr	q0, [x25, #0x60]
100693f00:     	str	q0, [sp, #0x90]
100693f04:     	ldr	x8, [x25, #0x70]
100693f08:     	str	x8, [sp, #0xa0]
100693f0c:     	stp	xzr, xzr, [x25, #0x68]
100693f10:     	str	xzr, [x25, #0x60]
100693f14:     	b	0x100694338 <_impl_backend$services$canvas_collaboration$discussions$$$function__3_record+0x724>
100693f18:     	ldr	q0, [x25, #0x60]
100693f1c:     	str	q0, [sp, #0x90]
100693f20:     	ldr	x8, [x25, #0x70]
100693f24:     	str	x8, [sp, #0xa0]
100693f28:     	stp	xzr, xzr, [x25, #0x68]
100693f2c:     	str	xzr, [x25, #0x60]
100693f30:     	ldr	x8, [x28]
100693f34:     	subs	x8, x8, #0x1
100693f38:     	str	x8, [x28]
100693f3c:     	ldr	x23, [sp, #0x68]
100693f40:     	b.ne	0x100694338 <_impl_backend$services$canvas_collaboration$discussions$$$function__3_record+0x724>
100693f44:     	ldr	x8, [x28, #0x8]
100693f48:     	ldr	x8, [x8, #0x30]
100693f4c:     	mov	x0, x28
100693f50:     	blr	x8
100693f54:     	b	0x100694338 <_impl_backend$services$canvas_collaboration$discussions$$$function__3_record+0x724>
100693f58:     	ldr	x8, [x28, #0x8]
100693f5c:     	ldr	x8, [x8, #0x30]
100693f60:     	mov	x0, x28
100693f64:     	blr	x8
100693f68:     	ldr	x8, [x23]
100693f6c:     	subs	x8, x8, #0x1
100693f70:     	str	x8, [x23]
100693f74:     	b.ne	0x100693e50 <_impl_backend$services$canvas_collaboration$discussions$$$function__3_record+0x23c>
100693f78:     	ldr	x8, [x23, #0x8]
100693f7c:     	ldr	x8, [x8, #0x30]
100693f80:     	mov	x0, x23
100693f84:     	blr	x8
100693f88:     	cbnz	x24, 0x100693e54 <_impl_backend$services$canvas_collaboration$discussions$$$function__3_record+0x240>
100693f8c:     	ldr	q0, [x25, #0x60]
100693f90:     	str	q0, [sp, #0x90]
100693f94:     	ldr	x8, [x25, #0x70]
100693f98:     	str	x8, [sp, #0xa0]
100693f9c:     	stp	xzr, xzr, [x25, #0x68]
100693fa0:     	str	xzr, [x25, #0x60]
100693fa4:     	ldr	x24, [sp, #0x58]
100693fa8:     	b	0x100694334 <_impl_backend$services$canvas_collaboration$discussions$$$function__3_record+0x720>
100693fac:     	ldr	x9, [x8, #0x70]
100693fb0:     	cbz	x9, 0x100693fc8 <_impl_backend$services$canvas_collaboration$discussions$$$function__3_record+0x3b4>
100693fb4:     	ldr	x9, [x9]
100693fb8:     	cbz	x9, 0x100693fc8 <_impl_backend$services$canvas_collaboration$discussions$$$function__3_record+0x3b4>
100693fbc:     	mov	x0, x24
100693fc0:     	blr	x9
100693fc4:     	b	0x100693fe0 <_impl_backend$services$canvas_collaboration$discussions$$$function__3_record+0x3cc>
100693fc8:     	ldr	x8, [x8, #0x68]
100693fcc:     	cbz	x8, 0x100693fe8 <_impl_backend$services$canvas_collaboration$discussions$$$function__3_record+0x3d4>
100693fd0:     	ldr	x8, [x8]
100693fd4:     	cbz	x8, 0x100693fe8 <_impl_backend$services$canvas_collaboration$discussions$$$function__3_record+0x3d4>
100693fd8:     	mov	x0, x24
100693fdc:     	blr	x8
100693fe0:     	cmp	x0, #0x0
100693fe4:     	b.le	0x100693ffc <_impl_backend$services$canvas_collaboration$discussions$$$function__3_record+0x3e8>
100693fe8:     	ldr	x8, [x24]
100693fec:     	add	x8, x8, #0x1
100693ff0:     	str	x8, [x24]
100693ff4:     	mov	x28, x24
100693ff8:     	b	0x10069404c <_impl_backend$services$canvas_collaboration$discussions$$$function__3_record+0x438>
100693ffc:     	cbz	x0, 0x10069403c <_impl_backend$services$canvas_collaboration$discussions$$$function__3_record+0x428>
100694000:     	ldr	q0, [x25, #0x60]
100694004:     	str	q0, [sp, #0x90]
100694008:     	ldr	x8, [x25, #0x70]
10069400c:     	str	x8, [sp, #0xa0]
100694010:     	stp	xzr, xzr, [x25, #0x68]
100694014:     	str	xzr, [x25, #0x60]
100694018:     	ldr	x0, [sp, #0x50]
10069401c:     	ldr	x8, [x0]
100694020:     	subs	x8, x8, #0x1
100694024:     	str	x8, [x0]
100694028:     	b.ne	0x100694338 <_impl_backend$services$canvas_collaboration$discussions$$$function__3_record+0x724>
10069402c:     	ldr	x8, [x0, #0x8]
100694030:     	ldr	x8, [x8, #0x30]
100694034:     	blr	x8
100694038:     	b	0x100694338 <_impl_backend$services$canvas_collaboration$discussions$$$function__3_record+0x724>
10069403c:     	mov	x0, x25
100694040:     	mov	x1, #0x0                ; =0
100694044:     	bl	0x102411438 <_MAKE_LIST_EMPTY>
100694048:     	mov	x28, x0
10069404c:     	mov	w8, #0x18               ; =24
100694050:     	str	w8, [x21, #0x28]
100694054:     	mov	x0, x25
100694058:     	ldr	x23, [sp, #0x50]
10069405c:     	mov	x1, x23
100694060:     	mov	x2, x28
100694064:     	bl	0x10256a528 <_CALL_FUNCTION_WITH_SINGLE_ARG>
100694068:     	mov	x9, x0
10069406c:     	ldr	x8, [x23]
100694070:     	subs	x8, x8, #0x1
100694074:     	str	x8, [x23]
100694078:     	b.eq	0x1006942d8 <_impl_backend$services$canvas_collaboration$discussions$$$function__3_record+0x6c4>
10069407c:     	ldr	x8, [x28]
100694080:     	subs	x8, x8, #0x1
100694084:     	str	x8, [x28]
100694088:     	b.eq	0x100694300 <_impl_backend$services$canvas_collaboration$discussions$$$function__3_record+0x6ec>
10069408c:     	cbz	x9, 0x10069431c <_impl_backend$services$canvas_collaboration$discussions$$$function__3_record+0x708>
100694090:     	str	x9, [x20, #0x40]
100694094:     	ldr	x23, [sp, #0x68]
100694098:     	ldr	x8, [x23]
10069409c:     	add	x8, x8, #0x1
1006940a0:     	str	x8, [x23]
1006940a4:     	str	x23, [x20, #0x48]
1006940a8:     	ldr	x8, [x19]
1006940ac:     	add	x8, x8, #0x1
1006940b0:     	str	x8, [x19]
1006940b4:     	str	x19, [x20, #0x50]
1006940b8:     	mov	w8, #0x17               ; =23
1006940bc:     	str	w8, [x21, #0x28]
1006940c0:     	ldr	x8, [sp, #0x60]
1006940c4:     	stp	x8, x20, [x29, #-0x70]
1006940c8:     	sub	x2, x29, #0x70
1006940cc:     	mov	x0, x25
1006940d0:     	mov	x1, x22
1006940d4:     	bl	0x10256ac34 <_CALL_FUNCTION_WITH_ARGS2>
1006940d8:     	mov	x28, x0
1006940dc:     	ldr	x8, [x22]
1006940e0:     	subs	x8, x8, #0x1
1006940e4:     	str	x8, [x22]
1006940e8:     	b.eq	0x100694758 <_impl_backend$services$canvas_collaboration$discussions$$$function__3_record+0xb44>
1006940ec:     	ldr	x8, [x20]
1006940f0:     	subs	x8, x8, #0x1
1006940f4:     	str	x8, [x20]
1006940f8:     	b.eq	0x100694778 <_impl_backend$services$canvas_collaboration$discussions$$$function__3_record+0xb64>
1006940fc:     	ldr	x22, [sp, #0x78]
100694100:     	cbz	x28, 0x100694790 <_impl_backend$services$canvas_collaboration$discussions$$$function__3_record+0xb7c>
100694104:     	ldr	x8, [x28]
100694108:     	subs	x8, x8, #0x1
10069410c:     	str	x8, [x28]
100694110:     	b.ne	0x100694124 <_impl_backend$services$canvas_collaboration$discussions$$$function__3_record+0x510>
100694114:     	ldr	x8, [x28, #0x8]
100694118:     	ldr	x8, [x8, #0x30]
10069411c:     	mov	x0, x28
100694120:     	blr	x8
100694124:     	adrp	x22, 0x1025fc000 <__MergedGlobals.124+0x580>
100694128:     	add	x22, x22, #0x630
10069412c:     	ldr	x23, [x22, #0x48]
100694130:     	mov	x0, x25
100694134:     	mov	w1, #0x2                ; =2
100694138:     	bl	0x102416350 <_MAKE_TUPLE_EMPTY>
10069413c:     	mov	x20, x0
100694140:     	ldp	x9, x1, [sp, #0x80]
100694144:     	ldr	x8, [x9]
100694148:     	str	x9, [x0, #0x18]
10069414c:     	add	x8, x8, #0x2
100694150:     	str	x8, [x9]
100694154:     	str	x9, [x0, #0x20]
100694158:     	mov	w8, #0x19               ; =25
10069415c:     	str	w8, [x21, #0x28]
100694160:     	stp	x23, x0, [x29, #-0x70]
100694164:     	ldr	x2, [x22]
100694168:     	sub	x3, x29, #0x70
10069416c:     	mov	x0, x25
100694170:     	bl	0x102575604 <_CALL_METHOD_WITH_ARGS2>
100694174:     	ldr	x9, [x20]
100694178:     	subs	x9, x9, #0x1
10069417c:     	str	x9, [x20]
100694180:     	b.ne	0x1006941a0 <_impl_backend$services$canvas_collaboration$discussions$$$function__3_record+0x58c>
100694184:     	mov	x8, x20
100694188:     	ldr	x9, [x20, #0x8]
10069418c:     	ldr	x9, [x9, #0x30]
100694190:     	mov	x20, x0
100694194:     	mov	x0, x8
100694198:     	blr	x9
10069419c:     	mov	x0, x20
1006941a0:     	ldp	x23, x28, [sp, #0x68]
1006941a4:     	ldr	x22, [sp, #0x78]
1006941a8:     	cbz	x0, 0x1006947b4 <_impl_backend$services$canvas_collaboration$discussions$$$function__3_record+0xba0>
1006941ac:     	ldr	x8, [x0]
1006941b0:     	subs	x8, x8, #0x1
1006941b4:     	str	x8, [x0]
1006941b8:     	b.ne	0x1006941c8 <_impl_backend$services$canvas_collaboration$discussions$$$function__3_record+0x5b4>
1006941bc:     	ldr	x8, [x0, #0x8]
1006941c0:     	ldr	x8, [x8, #0x30]
1006941c4:     	blr	x8
1006941c8:     	ldr	x8, [x25, #0x38]
1006941cc:     	ldr	x9, [x8, #0x8]
1006941d0:     	ldp	x20, x9, [x9, #0x28]
1006941d4:     	str	x9, [x8, #0x8]
1006941d8:     	mov	w8, #-0x1               ; =-1
1006941dc:     	str	w8, [x20, #0x40]
1006941e0:     	ldr	x0, [x20, #0x10]
1006941e4:     	cbz	x0, 0x100694208 <_impl_backend$services$canvas_collaboration$discussions$$$function__3_record+0x5f4>
1006941e8:     	str	xzr, [x20, #0x10]
1006941ec:     	ldr	x8, [x0]
1006941f0:     	subs	x8, x8, #0x1
1006941f4:     	str	x8, [x0]
1006941f8:     	b.ne	0x100694208 <_impl_backend$services$canvas_collaboration$discussions$$$function__3_record+0x5f4>
1006941fc:     	ldr	x8, [x0, #0x8]
100694200:     	ldr	x8, [x8, #0x30]
100694204:     	blr	x8
100694208:     	ldr	x8, [x20]
10069420c:     	subs	x8, x8, #0x1
100694210:     	str	x8, [x20]
100694214:     	b.ne	0x100694228 <_impl_backend$services$canvas_collaboration$discussions$$$function__3_record+0x614>
100694218:     	ldr	x8, [x20, #0x8]
10069421c:     	ldr	x8, [x8, #0x30]
100694220:     	mov	x0, x20
100694224:     	blr	x8
100694228:     	str	xzr, [x20, #0x88]
10069422c:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100694230:     	ldr	x8, [x8, #0x388]
100694234:     	ldr	x9, [x8]
100694238:     	add	x9, x9, #0x1
10069423c:     	str	x9, [x8]
100694240:     	ldr	x0, [sp, #0x88]
100694244:     	ldr	x8, [x0]
100694248:     	subs	x8, x8, #0x1
10069424c:     	str	x8, [x0]
100694250:     	b.eq	0x1006947d4 <_impl_backend$services$canvas_collaboration$discussions$$$function__3_record+0xbc0>
100694254:     	ldr	x0, [sp, #0x80]
100694258:     	ldr	x8, [x0]
10069425c:     	subs	x8, x8, #0x1
100694260:     	str	x8, [x0]
100694264:     	b.eq	0x1006947f4 <_impl_backend$services$canvas_collaboration$discussions$$$function__3_record+0xbe0>
100694268:     	ldr	x8, [x22]
10069426c:     	subs	x8, x8, #0x1
100694270:     	str	x8, [x22]
100694274:     	b.eq	0x100694810 <_impl_backend$services$canvas_collaboration$discussions$$$function__3_record+0xbfc>
100694278:     	ldr	x8, [x28]
10069427c:     	subs	x8, x8, #0x1
100694280:     	str	x8, [x28]
100694284:     	b.eq	0x100694830 <_impl_backend$services$canvas_collaboration$discussions$$$function__3_record+0xc1c>
100694288:     	ldr	x8, [x27]
10069428c:     	subs	x8, x8, #0x1
100694290:     	str	x8, [x27]
100694294:     	b.eq	0x100694850 <_impl_backend$services$canvas_collaboration$discussions$$$function__3_record+0xc3c>
100694298:     	ldr	x8, [x26]
10069429c:     	subs	x8, x8, #0x1
1006942a0:     	str	x8, [x26]
1006942a4:     	b.eq	0x100694870 <_impl_backend$services$canvas_collaboration$discussions$$$function__3_record+0xc5c>
1006942a8:     	ldr	x8, [x23]
1006942ac:     	subs	x8, x8, #0x1
1006942b0:     	str	x8, [x23]
1006942b4:     	b.eq	0x100694890 <_impl_backend$services$canvas_collaboration$discussions$$$function__3_record+0xc7c>
1006942b8:     	ldr	x8, [x24]
1006942bc:     	subs	x8, x8, #0x1
1006942c0:     	str	x8, [x24]
1006942c4:     	b.eq	0x1006948b0 <_impl_backend$services$canvas_collaboration$discussions$$$function__3_record+0xc9c>
1006942c8:     	ldr	x8, [x19]
1006942cc:     	adrp	x0, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
1006942d0:     	ldr	x0, [x0, #0x388]
1006942d4:     	b	0x100694574 <_impl_backend$services$canvas_collaboration$discussions$$$function__3_record+0x960>
1006942d8:     	ldr	x8, [x23, #0x8]
1006942dc:     	ldr	x8, [x8, #0x30]
1006942e0:     	mov	x0, x23
1006942e4:     	mov	x23, x9
1006942e8:     	blr	x8
1006942ec:     	mov	x9, x23
1006942f0:     	ldr	x8, [x28]
1006942f4:     	subs	x8, x8, #0x1
1006942f8:     	str	x8, [x28]
1006942fc:     	b.ne	0x10069408c <_impl_backend$services$canvas_collaboration$discussions$$$function__3_record+0x478>
100694300:     	ldr	x8, [x28, #0x8]
100694304:     	ldr	x8, [x8, #0x30]
100694308:     	mov	x0, x28
10069430c:     	mov	x23, x9
100694310:     	blr	x8
100694314:     	mov	x9, x23
100694318:     	cbnz	x23, 0x100694090 <_impl_backend$services$canvas_collaboration$discussions$$$function__3_record+0x47c>
10069431c:     	ldr	q0, [x25, #0x60]
100694320:     	str	q0, [sp, #0x90]
100694324:     	ldr	x8, [x25, #0x70]
100694328:     	str	x8, [sp, #0xa0]
10069432c:     	stp	xzr, xzr, [x25, #0x68]
100694330:     	str	xzr, [x25, #0x60]
100694334:     	ldr	x23, [sp, #0x68]
100694338:     	ldr	x8, [x22]
10069433c:     	subs	x8, x8, #0x1
100694340:     	str	x8, [x22]
100694344:     	b.eq	0x100694724 <_impl_backend$services$canvas_collaboration$discussions$$$function__3_record+0xb10>
100694348:     	ldr	x8, [x20]
10069434c:     	subs	x8, x8, #0x1
100694350:     	str	x8, [x20]
100694354:     	b.eq	0x100694744 <_impl_backend$services$canvas_collaboration$discussions$$$function__3_record+0xb30>
100694358:     	mov	w1, #0x18               ; =24
10069435c:     	ldp	x28, x22, [sp, #0x70]
100694360:     	ldr	x20, [sp, #0xa0]
100694364:     	cbz	x20, 0x100694398 <_impl_backend$services$canvas_collaboration$discussions$$$function__3_record+0x784>
100694368:     	ldr	x8, [x20, #0x18]
10069436c:     	cmp	x8, x21
100694370:     	b.eq	0x1006943d4 <_impl_backend$services$canvas_collaboration$discussions$$$function__3_record+0x7c0>
100694374:     	mov	x0, x21
100694378:     	bl	0x102443930 <_MAKE_TRACEBACK>
10069437c:     	str	x20, [x0, #0x10]
100694380:     	ldr	x8, [x20]
100694384:     	add	x8, x8, #0x1
100694388:     	str	x8, [x20]
10069438c:     	ldr	x8, [sp, #0xa0]
100694390:     	cbnz	x8, 0x1006943a8 <_impl_backend$services$canvas_collaboration$discussions$$$function__3_record+0x794>
100694394:     	b	0x1006943d0 <_impl_backend$services$canvas_collaboration$discussions$$$function__3_record+0x7bc>
100694398:     	mov	x0, x21
10069439c:     	bl	0x102443930 <_MAKE_TRACEBACK>
1006943a0:     	ldr	x8, [sp, #0xa0]
1006943a4:     	cbz	x8, 0x1006943d0 <_impl_backend$services$canvas_collaboration$discussions$$$function__3_record+0x7bc>
1006943a8:     	ldr	x9, [x8]
1006943ac:     	subs	x9, x9, #0x1
1006943b0:     	str	x9, [x8]
1006943b4:     	b.ne	0x1006943d0 <_impl_backend$services$canvas_collaboration$discussions$$$function__3_record+0x7bc>
1006943b8:     	ldr	x9, [x8, #0x8]
1006943bc:     	ldr	x9, [x9, #0x30]
1006943c0:     	mov	x20, x0
1006943c4:     	mov	x0, x8
1006943c8:     	blr	x9
1006943cc:     	mov	x0, x20
1006943d0:     	str	x0, [sp, #0xa0]
1006943d4:     	stp	x24, x19, [sp, #0x38]
1006943d8:     	stp	x26, x23, [sp, #0x28]
1006943dc:     	stp	x28, x27, [sp, #0x18]
1006943e0:     	adrp	x1, 0x102599000 <dyld_stub_binder+0x102599000>
1006943e4:     	add	x1, x1, #0xba9
1006943e8:     	ldp	x9, x8, [sp, #0x80]
1006943ec:     	stp	x9, x22, [sp, #0x8]
1006943f0:     	str	x8, [sp]
1006943f4:     	mov	x0, x21
1006943f8:     	bl	0x102408294 <_Nuitka_Frame_AttachLocals>
1006943fc:     	adrp	x20, 0x1025fc000 <__MergedGlobals.124+0x580>
100694400:     	ldr	x0, [x20, #0x5a0]
100694404:     	cmp	x21, x0
100694408:     	b.ne	0x10069442c <_impl_backend$services$canvas_collaboration$discussions$$$function__3_record+0x818>
10069440c:     	ldr	x8, [x0]
100694410:     	subs	x8, x8, #0x1
100694414:     	str	x8, [x0]
100694418:     	b.ne	0x100694428 <_impl_backend$services$canvas_collaboration$discussions$$$function__3_record+0x814>
10069441c:     	ldr	x8, [x0, #0x8]
100694420:     	ldr	x8, [x8, #0x30]
100694424:     	blr	x8
100694428:     	str	xzr, [x20, #0x5a0]
10069442c:     	ldr	x8, [x25, #0x38]
100694430:     	ldr	x9, [x8, #0x8]
100694434:     	ldp	x20, x9, [x9, #0x28]
100694438:     	str	x9, [x8, #0x8]
10069443c:     	mov	w8, #-0x1               ; =-1
100694440:     	str	w8, [x20, #0x40]
100694444:     	ldr	x0, [x20, #0x10]
100694448:     	cbz	x0, 0x100694460 <_impl_backend$services$canvas_collaboration$discussions$$$function__3_record+0x84c>
10069444c:     	str	xzr, [x20, #0x10]
100694450:     	ldr	x8, [x0]
100694454:     	subs	x8, x8, #0x1
100694458:     	str	x8, [x0]
10069445c:     	b.eq	0x1006945d0 <_impl_backend$services$canvas_collaboration$discussions$$$function__3_record+0x9bc>
100694460:     	ldr	x8, [x20]
100694464:     	subs	x8, x8, #0x1
100694468:     	str	x8, [x20]
10069446c:     	b.eq	0x1006945ec <_impl_backend$services$canvas_collaboration$discussions$$$function__3_record+0x9d8>
100694470:     	str	xzr, [x20, #0x88]
100694474:     	ldr	x0, [sp, #0x88]
100694478:     	ldr	x8, [x0]
10069447c:     	subs	x8, x8, #0x1
100694480:     	str	x8, [x0]
100694484:     	b.eq	0x100694614 <_impl_backend$services$canvas_collaboration$discussions$$$function__3_record+0xa00>
100694488:     	ldr	x0, [sp, #0x80]
10069448c:     	ldr	x8, [x0]
100694490:     	subs	x8, x8, #0x1
100694494:     	str	x8, [x0]
100694498:     	b.eq	0x100694634 <_impl_backend$services$canvas_collaboration$discussions$$$function__3_record+0xa20>
10069449c:     	ldr	x8, [x22]
1006944a0:     	subs	x8, x8, #0x1
1006944a4:     	str	x8, [x22]
1006944a8:     	b.eq	0x100694650 <_impl_backend$services$canvas_collaboration$discussions$$$function__3_record+0xa3c>
1006944ac:     	ldr	x8, [x28]
1006944b0:     	subs	x8, x8, #0x1
1006944b4:     	str	x8, [x28]
1006944b8:     	b.eq	0x100694670 <_impl_backend$services$canvas_collaboration$discussions$$$function__3_record+0xa5c>
1006944bc:     	ldr	x8, [x27]
1006944c0:     	subs	x8, x8, #0x1
1006944c4:     	str	x8, [x27]
1006944c8:     	b.eq	0x100694690 <_impl_backend$services$canvas_collaboration$discussions$$$function__3_record+0xa7c>
1006944cc:     	ldr	x8, [x26]
1006944d0:     	subs	x8, x8, #0x1
1006944d4:     	str	x8, [x26]
1006944d8:     	b.eq	0x1006946b0 <_impl_backend$services$canvas_collaboration$discussions$$$function__3_record+0xa9c>
1006944dc:     	ldr	x8, [x23]
1006944e0:     	subs	x8, x8, #0x1
1006944e4:     	str	x8, [x23]
1006944e8:     	b.eq	0x1006946d0 <_impl_backend$services$canvas_collaboration$discussions$$$function__3_record+0xabc>
1006944ec:     	ldr	x8, [x24]
1006944f0:     	subs	x8, x8, #0x1
1006944f4:     	str	x8, [x24]
1006944f8:     	b.eq	0x1006946f0 <_impl_backend$services$canvas_collaboration$discussions$$$function__3_record+0xadc>
1006944fc:     	ldr	x8, [x19]
100694500:     	subs	x8, x8, #0x1
100694504:     	str	x8, [x19]
100694508:     	b.eq	0x100694710 <_impl_backend$services$canvas_collaboration$discussions$$$function__3_record+0xafc>
10069450c:     	ldr	x8, [sp, #0xa0]
100694510:     	ldp	x0, x20, [x25, #0x60]
100694514:     	ldr	x19, [x25, #0x70]
100694518:     	ldr	q0, [sp, #0x90]
10069451c:     	str	q0, [x25, #0x60]
100694520:     	str	x8, [x25, #0x70]
100694524:     	cbz	x0, 0x100694544 <_impl_backend$services$canvas_collaboration$discussions$$$function__3_record+0x930>
100694528:     	ldr	x8, [x0]
10069452c:     	subs	x8, x8, #0x1
100694530:     	str	x8, [x0]
100694534:     	b.ne	0x100694544 <_impl_backend$services$canvas_collaboration$discussions$$$function__3_record+0x930>
100694538:     	ldr	x8, [x0, #0x8]
10069453c:     	ldr	x8, [x8, #0x30]
100694540:     	blr	x8
100694544:     	cbz	x20, 0x100694568 <_impl_backend$services$canvas_collaboration$discussions$$$function__3_record+0x954>
100694548:     	ldr	x8, [x20]
10069454c:     	subs	x8, x8, #0x1
100694550:     	str	x8, [x20]
100694554:     	b.ne	0x100694568 <_impl_backend$services$canvas_collaboration$discussions$$$function__3_record+0x954>
100694558:     	ldr	x8, [x20, #0x8]
10069455c:     	ldr	x8, [x8, #0x30]
100694560:     	mov	x0, x20
100694564:     	blr	x8
100694568:     	mov	x0, #0x0                ; =0
10069456c:     	cbz	x19, 0x100694598 <_impl_backend$services$canvas_collaboration$discussions$$$function__3_record+0x984>
100694570:     	ldr	x8, [x19]
100694574:     	subs	x8, x8, #0x1
100694578:     	str	x8, [x19]
10069457c:     	b.ne	0x100694598 <_impl_backend$services$canvas_collaboration$discussions$$$function__3_record+0x984>
100694580:     	ldr	x8, [x19, #0x8]
100694584:     	ldr	x8, [x8, #0x30]
100694588:     	mov	x20, x0
10069458c:     	mov	x0, x19
100694590:     	blr	x8
100694594:     	mov	x0, x20
100694598:     	ldur	x8, [x29, #-0x60]
10069459c:     	adrp	x9, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
1006945a0:     	ldr	x9, [x9, #0x10]
1006945a4:     	ldr	x9, [x9]
1006945a8:     	cmp	x9, x8
1006945ac:     	b.ne	0x1006948f8 <_impl_backend$services$canvas_collaboration$discussions$$$function__3_record+0xce4>
1006945b0:     	ldp	x29, x30, [sp, #0x120]
1006945b4:     	ldp	x20, x19, [sp, #0x110]
1006945b8:     	ldp	x22, x21, [sp, #0x100]
1006945bc:     	ldp	x24, x23, [sp, #0xf0]
1006945c0:     	ldp	x26, x25, [sp, #0xe0]
1006945c4:     	ldp	x28, x27, [sp, #0xd0]
1006945c8:     	add	sp, sp, #0x130
1006945cc:     	ret
1006945d0:     	ldr	x8, [x0, #0x8]
1006945d4:     	ldr	x8, [x8, #0x30]
1006945d8:     	blr	x8
1006945dc:     	ldr	x8, [x20]
1006945e0:     	subs	x8, x8, #0x1
1006945e4:     	str	x8, [x20]
1006945e8:     	b.ne	0x100694470 <_impl_backend$services$canvas_collaboration$discussions$$$function__3_record+0x85c>
1006945ec:     	ldr	x8, [x20, #0x8]
1006945f0:     	ldr	x8, [x8, #0x30]
1006945f4:     	mov	x0, x20
1006945f8:     	blr	x8
1006945fc:     	str	xzr, [x20, #0x88]
100694600:     	ldr	x0, [sp, #0x88]
100694604:     	ldr	x8, [x0]
100694608:     	subs	x8, x8, #0x1
10069460c:     	str	x8, [x0]
100694610:     	b.ne	0x100694488 <_impl_backend$services$canvas_collaboration$discussions$$$function__3_record+0x874>
100694614:     	ldr	x8, [x0, #0x8]
100694618:     	ldr	x8, [x8, #0x30]
10069461c:     	blr	x8
100694620:     	ldr	x0, [sp, #0x80]
100694624:     	ldr	x8, [x0]
100694628:     	subs	x8, x8, #0x1
10069462c:     	str	x8, [x0]
100694630:     	b.ne	0x10069449c <_impl_backend$services$canvas_collaboration$discussions$$$function__3_record+0x888>
100694634:     	ldr	x8, [x0, #0x8]
100694638:     	ldr	x8, [x8, #0x30]
10069463c:     	blr	x8
100694640:     	ldr	x8, [x22]
100694644:     	subs	x8, x8, #0x1
100694648:     	str	x8, [x22]
10069464c:     	b.ne	0x1006944ac <_impl_backend$services$canvas_collaboration$discussions$$$function__3_record+0x898>
100694650:     	ldr	x8, [x22, #0x8]
100694654:     	ldr	x8, [x8, #0x30]
100694658:     	mov	x0, x22
10069465c:     	blr	x8
100694660:     	ldr	x8, [x28]
100694664:     	subs	x8, x8, #0x1
100694668:     	str	x8, [x28]
10069466c:     	b.ne	0x1006944bc <_impl_backend$services$canvas_collaboration$discussions$$$function__3_record+0x8a8>
100694670:     	ldr	x8, [x28, #0x8]
100694674:     	ldr	x8, [x8, #0x30]
100694678:     	mov	x0, x28
10069467c:     	blr	x8
100694680:     	ldr	x8, [x27]
100694684:     	subs	x8, x8, #0x1
100694688:     	str	x8, [x27]
10069468c:     	b.ne	0x1006944cc <_impl_backend$services$canvas_collaboration$discussions$$$function__3_record+0x8b8>
100694690:     	ldr	x8, [x27, #0x8]
100694694:     	ldr	x8, [x8, #0x30]
100694698:     	mov	x0, x27
10069469c:     	blr	x8
1006946a0:     	ldr	x8, [x26]
1006946a4:     	subs	x8, x8, #0x1
1006946a8:     	str	x8, [x26]
1006946ac:     	b.ne	0x1006944dc <_impl_backend$services$canvas_collaboration$discussions$$$function__3_record+0x8c8>
1006946b0:     	ldr	x8, [x26, #0x8]
1006946b4:     	ldr	x8, [x8, #0x30]
1006946b8:     	mov	x0, x26
1006946bc:     	blr	x8
1006946c0:     	ldr	x8, [x23]
1006946c4:     	subs	x8, x8, #0x1
1006946c8:     	str	x8, [x23]
1006946cc:     	b.ne	0x1006944ec <_impl_backend$services$canvas_collaboration$discussions$$$function__3_record+0x8d8>
1006946d0:     	ldr	x8, [x23, #0x8]
1006946d4:     	ldr	x8, [x8, #0x30]
1006946d8:     	mov	x0, x23
1006946dc:     	blr	x8
1006946e0:     	ldr	x8, [x24]
1006946e4:     	subs	x8, x8, #0x1
1006946e8:     	str	x8, [x24]
1006946ec:     	b.ne	0x1006944fc <_impl_backend$services$canvas_collaboration$discussions$$$function__3_record+0x8e8>
1006946f0:     	ldr	x8, [x24, #0x8]
1006946f4:     	ldr	x8, [x8, #0x30]
1006946f8:     	mov	x0, x24
1006946fc:     	blr	x8
100694700:     	ldr	x8, [x19]
100694704:     	subs	x8, x8, #0x1
100694708:     	str	x8, [x19]
10069470c:     	b.ne	0x10069450c <_impl_backend$services$canvas_collaboration$discussions$$$function__3_record+0x8f8>
100694710:     	ldr	x8, [x19, #0x8]
100694714:     	ldr	x8, [x8, #0x30]
100694718:     	mov	x0, x19
10069471c:     	blr	x8
100694720:     	b	0x10069450c <_impl_backend$services$canvas_collaboration$discussions$$$function__3_record+0x8f8>
100694724:     	ldr	x8, [x22, #0x8]
100694728:     	ldr	x8, [x8, #0x30]
10069472c:     	mov	x0, x22
100694730:     	blr	x8
100694734:     	ldr	x8, [x20]
100694738:     	subs	x8, x8, #0x1
10069473c:     	str	x8, [x20]
100694740:     	b.ne	0x100694358 <_impl_backend$services$canvas_collaboration$discussions$$$function__3_record+0x744>
100694744:     	ldr	x8, [x20, #0x8]
100694748:     	ldr	x8, [x8, #0x30]
10069474c:     	mov	x0, x20
100694750:     	blr	x8
100694754:     	b	0x100694358 <_impl_backend$services$canvas_collaboration$discussions$$$function__3_record+0x744>
100694758:     	ldr	x8, [x22, #0x8]
10069475c:     	ldr	x8, [x8, #0x30]
100694760:     	mov	x0, x22
100694764:     	blr	x8
100694768:     	ldr	x8, [x20]
10069476c:     	subs	x8, x8, #0x1
100694770:     	str	x8, [x20]
100694774:     	b.ne	0x1006940fc <_impl_backend$services$canvas_collaboration$discussions$$$function__3_record+0x4e8>
100694778:     	ldr	x8, [x20, #0x8]
10069477c:     	ldr	x8, [x8, #0x30]
100694780:     	mov	x0, x20
100694784:     	blr	x8
100694788:     	ldr	x22, [sp, #0x78]
10069478c:     	cbnz	x28, 0x100694104 <_impl_backend$services$canvas_collaboration$discussions$$$function__3_record+0x4f0>
100694790:     	ldr	q0, [x25, #0x60]
100694794:     	str	q0, [sp, #0x90]
100694798:     	ldr	x8, [x25, #0x70]
10069479c:     	str	x8, [sp, #0xa0]
1006947a0:     	stp	xzr, xzr, [x25, #0x68]
1006947a4:     	str	xzr, [x25, #0x60]
1006947a8:     	mov	w1, #0x17               ; =23
1006947ac:     	ldr	x28, [sp, #0x70]
1006947b0:     	b	0x100694360 <_impl_backend$services$canvas_collaboration$discussions$$$function__3_record+0x74c>
1006947b4:     	ldr	q0, [x25, #0x60]
1006947b8:     	str	q0, [sp, #0x90]
1006947bc:     	ldr	x8, [x25, #0x70]
1006947c0:     	str	x8, [sp, #0xa0]
1006947c4:     	stp	xzr, xzr, [x25, #0x68]
1006947c8:     	str	xzr, [x25, #0x60]
1006947cc:     	mov	w1, #0x19               ; =25
1006947d0:     	b	0x100694360 <_impl_backend$services$canvas_collaboration$discussions$$$function__3_record+0x74c>
1006947d4:     	ldr	x8, [x0, #0x8]
1006947d8:     	ldr	x8, [x8, #0x30]
1006947dc:     	blr	x8
1006947e0:     	ldr	x0, [sp, #0x80]
1006947e4:     	ldr	x8, [x0]
1006947e8:     	subs	x8, x8, #0x1
1006947ec:     	str	x8, [x0]
1006947f0:     	b.ne	0x100694268 <_impl_backend$services$canvas_collaboration$discussions$$$function__3_record+0x654>
1006947f4:     	ldr	x8, [x0, #0x8]
1006947f8:     	ldr	x8, [x8, #0x30]
1006947fc:     	blr	x8
100694800:     	ldr	x8, [x22]
100694804:     	subs	x8, x8, #0x1
100694808:     	str	x8, [x22]
10069480c:     	b.ne	0x100694278 <_impl_backend$services$canvas_collaboration$discussions$$$function__3_record+0x664>
100694810:     	ldr	x8, [x22, #0x8]
100694814:     	ldr	x8, [x8, #0x30]
100694818:     	mov	x0, x22
10069481c:     	blr	x8
100694820:     	ldr	x8, [x28]
100694824:     	subs	x8, x8, #0x1
100694828:     	str	x8, [x28]
10069482c:     	b.ne	0x100694288 <_impl_backend$services$canvas_collaboration$discussions$$$function__3_record+0x674>
100694830:     	ldr	x8, [x28, #0x8]
100694834:     	ldr	x8, [x8, #0x30]
100694838:     	mov	x0, x28
10069483c:     	blr	x8
100694840:     	ldr	x8, [x27]
100694844:     	subs	x8, x8, #0x1
100694848:     	str	x8, [x27]
10069484c:     	b.ne	0x100694298 <_impl_backend$services$canvas_collaboration$discussions$$$function__3_record+0x684>
100694850:     	ldr	x8, [x27, #0x8]
100694854:     	ldr	x8, [x8, #0x30]
100694858:     	mov	x0, x27
10069485c:     	blr	x8
100694860:     	ldr	x8, [x26]
100694864:     	subs	x8, x8, #0x1
100694868:     	str	x8, [x26]
10069486c:     	b.ne	0x1006942a8 <_impl_backend$services$canvas_collaboration$discussions$$$function__3_record+0x694>
100694870:     	ldr	x8, [x26, #0x8]
100694874:     	ldr	x8, [x8, #0x30]
100694878:     	mov	x0, x26
10069487c:     	blr	x8
100694880:     	ldr	x8, [x23]
100694884:     	subs	x8, x8, #0x1
100694888:     	str	x8, [x23]
10069488c:     	b.ne	0x1006942b8 <_impl_backend$services$canvas_collaboration$discussions$$$function__3_record+0x6a4>
100694890:     	ldr	x8, [x23, #0x8]
100694894:     	ldr	x8, [x8, #0x30]
100694898:     	mov	x0, x23
10069489c:     	blr	x8
1006948a0:     	ldr	x8, [x24]
1006948a4:     	subs	x8, x8, #0x1
1006948a8:     	str	x8, [x24]
1006948ac:     	b.ne	0x1006942c8 <_impl_backend$services$canvas_collaboration$discussions$$$function__3_record+0x6b4>
1006948b0:     	ldr	x8, [x24, #0x8]
1006948b4:     	ldr	x8, [x8, #0x30]
1006948b8:     	mov	x0, x24
1006948bc:     	blr	x8
1006948c0:     	b	0x1006942c8 <_impl_backend$services$canvas_collaboration$discussions$$$function__3_record+0x6b4>
1006948c4:     	adrp	x8, 0x1025fc000 <__MergedGlobals.124+0x580>
1006948c8:     	ldr	x2, [x8, #0x660]
1006948cc:     	add	x1, sp, #0x90
1006948d0:     	mov	x0, x25
1006948d4:     	bl	0x10256ea78 <_RAISE_CURRENT_EXCEPTION_NAME_ERROR>
1006948d8:     	b	0x100694338 <_impl_backend$services$canvas_collaboration$discussions$$$function__3_record+0x724>
1006948dc:     	adrp	x8, 0x1025fc000 <__MergedGlobals.124+0x580>
1006948e0:     	ldr	x2, [x8, #0x660]
1006948e4:     	add	x1, sp, #0x90
1006948e8:     	mov	x0, x25
1006948ec:     	bl	0x10256ea78 <_RAISE_CURRENT_EXCEPTION_NAME_ERROR>
1006948f0:     	ldr	x24, [sp, #0x58]
1006948f4:     	b	0x100694338 <_impl_backend$services$canvas_collaboration$discussions$$$function__3_record+0x724>
1006948f8:     	bl	0x1025930f0 <dyld_stub_binder+0x1025930f0>

0000000100694d48 <_impl_backend$services$canvas_collaboration$discussions$$$function__4_graph_activity>:
100694d48:     	sub	sp, sp, #0x1d0
100694d4c:     	stp	x28, x27, [sp, #0x170]
100694d50:     	stp	x26, x25, [sp, #0x180]
100694d54:     	stp	x24, x23, [sp, #0x190]
100694d58:     	stp	x22, x21, [sp, #0x1a0]
100694d5c:     	stp	x20, x19, [sp, #0x1b0]
100694d60:     	stp	x29, x30, [sp, #0x1c0]
100694d64:     	add	x29, sp, #0x1c0
100694d68:     	mov	x25, x0
100694d6c:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100694d70:     	ldr	x8, [x8, #0x10]
100694d74:     	ldr	x8, [x8]
100694d78:     	stur	x8, [x29, #-0x60]
100694d7c:     	ldp	x27, x24, [x2]
100694d80:     	ldp	x9, x8, [x2, #0x10]
100694d84:     	stp	x8, x9, [sp, #0x70]
100694d88:     	ldp	x28, x26, [x2, #0x20]
100694d8c:     	stur	xzr, [x29, #-0xb0]
100694d90:     	movi.2d	v0, #0000000000000000
100694d94:     	stur	q0, [x29, #-0xc0]
100694d98:     	adrp	x22, 0x1025fc000 <__MergedGlobals.124+0x580>
100694d9c:     	add	x22, x22, #0x550
100694da0:     	ldr	x19, [x22, #0x130]
100694da4:     	mov	w1, #0x2                ; =2
100694da8:     	bl	0x102416350 <_MAKE_TUPLE_EMPTY>
100694dac:     	mov	x20, x0
100694db0:     	ldr	x8, [x19]
100694db4:     	add	x8, x8, #0x1
100694db8:     	str	x8, [x19]
100694dbc:     	str	x19, [x0, #0x18]
100694dc0:     	ldp	x1, x2, [x22, #0x138]
100694dc4:     	ldr	x3, [x22]
100694dc8:     	adrp	x21, 0x1025d1000 <_global_constants+0x88>
100694dcc:     	ldr	x7, [x21, #0x920]
100694dd0:     	movi.2d	v0, #0000000000000000
100694dd4:     	stp	q0, q0, [sp]
100694dd8:     	adrp	x0, 0x100696000 <_impl_backend$services$canvas_collaboration$discussions$$$function__4_graph_activity+0x12b8>
100694ddc:     	add	x0, x0, #0xf08
100694de0:     	mov	x4, #0x0                ; =0
100694de4:     	mov	x5, #0x0                ; =0
100694de8:     	mov	x6, #0x0                ; =0
100694dec:     	bl	0x102401f44 <_Nuitka_Function_New>
100694df0:     	str	x0, [x20, #0x20]
100694df4:     	mov	x0, x25
100694df8:     	mov	w1, #0x3                ; =3
100694dfc:     	bl	0x102416350 <_MAKE_TUPLE_EMPTY>
100694e00:     	mov	x19, x0
100694e04:     	str	x20, [x0, #0x18]
100694e08:     	ldr	x23, [x22, #0x148]
100694e0c:     	mov	x0, x25
100694e10:     	mov	w1, #0x2                ; =2
100694e14:     	bl	0x102416350 <_MAKE_TUPLE_EMPTY>
100694e18:     	mov	x20, x0
100694e1c:     	ldr	x8, [x23]
100694e20:     	add	x8, x8, #0x1
100694e24:     	str	x8, [x23]
100694e28:     	str	x23, [x0, #0x18]
100694e2c:     	ldp	x1, x2, [x22, #0x138]
100694e30:     	ldr	x3, [x22]
100694e34:     	ldr	x7, [x21, #0x920]
100694e38:     	movi.2d	v0, #0000000000000000
100694e3c:     	stp	q0, q0, [sp]
100694e40:     	adrp	x0, 0x100697000 <_impl_backend$services$canvas_collaboration$discussions$$$function__4_graph_activity$$$function__1_lambda+0xf8>
100694e44:     	add	x0, x0, #0x2f0
100694e48:     	mov	x4, #0x0                ; =0
100694e4c:     	mov	x5, #0x0                ; =0
100694e50:     	mov	x6, #0x0                ; =0
100694e54:     	bl	0x102401f44 <_Nuitka_Function_New>
100694e58:     	str	x0, [x20, #0x20]
100694e5c:     	str	x20, [x19, #0x20]
100694e60:     	ldr	x23, [x22, #0x150]
100694e64:     	mov	x0, x25
100694e68:     	mov	w1, #0x2                ; =2
100694e6c:     	bl	0x102416350 <_MAKE_TUPLE_EMPTY>
100694e70:     	mov	x20, x0
100694e74:     	ldr	x8, [x23]
100694e78:     	add	x8, x8, #0x1
100694e7c:     	str	x8, [x23]
100694e80:     	str	x23, [x0, #0x18]
100694e84:     	ldp	x1, x2, [x22, #0x138]
100694e88:     	ldr	x3, [x22, #0x8]
100694e8c:     	ldr	x7, [x21, #0x920]
100694e90:     	movi.2d	v0, #0000000000000000
100694e94:     	stp	q0, q0, [sp]
100694e98:     	adrp	x0, 0x100697000 <_impl_backend$services$canvas_collaboration$discussions$$$function__4_graph_activity$$$function__1_lambda+0xf8>
100694e9c:     	add	x0, x0, #0x6d8
100694ea0:     	mov	x4, #0x0                ; =0
100694ea4:     	mov	x5, #0x0                ; =0
100694ea8:     	mov	x6, #0x0                ; =0
100694eac:     	bl	0x102401f44 <_Nuitka_Function_New>
100694eb0:     	str	x0, [x20, #0x20]
100694eb4:     	str	x20, [x19, #0x28]
100694eb8:     	ldr	x8, [x19, #0x8]
100694ebc:     	ldr	x8, [x8, #0xd8]
100694ec0:     	adrp	x22, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100694ec4:     	ldr	x22, [x22, #0x288]
100694ec8:     	adrp	x10, 0x1025d1000 <_global_constants+0x88>
100694ecc:     	add	x10, x10, #0x308
100694ed0:     	cbz	x8, 0x100694f08 <_impl_backend$services$canvas_collaboration$discussions$$$function__4_graph_activity+0x1c0>
100694ed4:     	mov	x0, x19
100694ed8:     	blr	x8
100694edc:     	mov	x20, x0
100694ee0:     	ldr	x8, [x19]
100694ee4:     	stp	x24, x27, [sp, #0x88]
100694ee8:     	subs	x8, x8, #0x1
100694eec:     	str	x8, [x19]
100694ef0:     	b.eq	0x100694fb8 <_impl_backend$services$canvas_collaboration$discussions$$$function__4_graph_activity+0x270>
100694ef4:     	adrp	x8, 0x1025fc000 <__MergedGlobals.124+0x580>
100694ef8:     	ldr	x27, [x8, #0x5b0]
100694efc:     	str	x20, [sp, #0x80]
100694f00:     	cbnz	x27, 0x100694fd8 <_impl_backend$services$canvas_collaboration$discussions$$$function__4_graph_activity+0x290>
100694f04:     	b	0x100695014 <_impl_backend$services$canvas_collaboration$discussions$$$function__4_graph_activity+0x2cc>
100694f08:     	ldr	x8, [x22, #0xa8]
100694f0c:     	lsr	x9, x8, #10
100694f10:     	and	x9, x9, #0x10
100694f14:     	and	x8, x8, #0x10
100694f18:     	add	x20, x9, x8
100694f1c:     	ldr	x8, [x22, #0x20]
100694f20:     	ldr	x9, [x10]
100694f24:     	add	x1, x20, x8
100694f28:     	mov	x0, #0x0                ; =0
100694f2c:     	blr	x9
100694f30:     	add	x20, x0, x20
100694f34:     	stp	xzr, xzr, [x0]
100694f38:     	mov	x0, x20
100694f3c:     	bl	0x10240be8c <_Nuitka_PyObject_GC_Link>
100694f40:     	str	x22, [x20, #0x8]
100694f44:     	ldrb	w8, [x22, #0xa9]
100694f48:     	tbz	w8, #0x1, 0x100694f58 <_impl_backend$services$canvas_collaboration$discussions$$$function__4_graph_activity+0x210>
100694f4c:     	ldr	x8, [x22]
100694f50:     	add	x8, x8, #0x1
100694f54:     	str	x8, [x22]
100694f58:     	mov	w8, #0x1                ; =1
100694f5c:     	str	x8, [x20]
100694f60:     	str	xzr, [x20, #0x10]
100694f64:     	ldr	x8, [x19]
100694f68:     	add	x8, x8, #0x1
100694f6c:     	str	x8, [x19]
100694f70:     	str	x19, [x20, #0x18]
100694f74:     	sub	x9, x20, #0x10
100694f78:     	adrp	x10, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100694f7c:     	ldr	x10, [x10, #0x358]
100694f80:     	ldr	x10, [x10, #0x270]
100694f84:     	ldr	x10, [x10, #0x10]
100694f88:     	ldr	x10, [x10, #0x2e8]
100694f8c:     	ldr	x11, [x10, #0x8]
100694f90:     	str	x9, [x11]
100694f94:     	ldur	x12, [x20, #-0x8]
100694f98:     	and	x12, x12, #0x3
100694f9c:     	orr	x11, x12, x11
100694fa0:     	stp	x10, x11, [x20, #-0x10]
100694fa4:     	str	x9, [x10, #0x8]
100694fa8:     	stp	x24, x27, [sp, #0x88]
100694fac:     	subs	x8, x8, #0x1
100694fb0:     	str	x8, [x19]
100694fb4:     	b.ne	0x100694ef4 <_impl_backend$services$canvas_collaboration$discussions$$$function__4_graph_activity+0x1ac>
100694fb8:     	ldr	x8, [x19, #0x8]
100694fbc:     	ldr	x8, [x8, #0x30]
100694fc0:     	mov	x0, x19
100694fc4:     	blr	x8
100694fc8:     	adrp	x8, 0x1025fc000 <__MergedGlobals.124+0x580>
100694fcc:     	ldr	x27, [x8, #0x5b0]
100694fd0:     	str	x20, [sp, #0x80]
100694fd4:     	cbz	x27, 0x100695014 <_impl_backend$services$canvas_collaboration$discussions$$$function__4_graph_activity+0x2cc>
100694fd8:     	ldr	x8, [x27]
100694fdc:     	cmp	x8, #0x2
100694fe0:     	b.lt	0x100694ff0 <_impl_backend$services$canvas_collaboration$discussions$$$function__4_graph_activity+0x2a8>
100694fe4:     	sub	x8, x8, #0x1
100694fe8:     	str	x8, [x27]
100694fec:     	b	0x100695014 <_impl_backend$services$canvas_collaboration$discussions$$$function__4_graph_activity+0x2cc>
100694ff0:     	ldr	x9, [x27, #0x10]
100694ff4:     	cbz	x9, 0x100695038 <_impl_backend$services$canvas_collaboration$discussions$$$function__4_graph_activity+0x2f0>
100694ff8:     	subs	x8, x8, #0x1
100694ffc:     	str	x8, [x27]
100695000:     	b.ne	0x100695014 <_impl_backend$services$canvas_collaboration$discussions$$$function__4_graph_activity+0x2cc>
100695004:     	ldr	x8, [x27, #0x8]
100695008:     	ldr	x8, [x8, #0x30]
10069500c:     	mov	x0, x27
100695010:     	blr	x8
100695014:     	adrp	x19, 0x1025fc000 <__MergedGlobals.124+0x580>
100695018:     	add	x19, x19, #0x568
10069501c:     	ldr	x1, [x19]
100695020:     	ldr	x2, [x21, #0x920]
100695024:     	mov	x0, x25
100695028:     	mov	w3, #0x48               ; =72
10069502c:     	bl	0x102407d40 <_MAKE_FUNCTION_FRAME>
100695030:     	mov	x27, x0
100695034:     	str	x0, [x19, #0x48]
100695038:     	ldr	x9, [x25, #0x38]
10069503c:     	add	x10, x27, #0x58
100695040:     	ldr	x8, [x9, #0x8]
100695044:     	str	x8, [x27, #0x88]
100695048:     	str	x10, [x9, #0x8]
10069504c:     	cbz	x8, 0x100695098 <_impl_backend$services$canvas_collaboration$discussions$$$function__4_graph_activity+0x350>
100695050:     	ldrb	w9, [x8, #0x45]
100695054:     	cmp	w9, #0x1
100695058:     	b.eq	0x100695078 <_impl_backend$services$canvas_collaboration$discussions$$$function__4_graph_activity+0x330>
10069505c:     	ldr	x9, [x8, #0x38]
100695060:     	ldr	x10, [x8, #0x20]
100695064:     	ldrsw	x11, [x10, #0xa8]
100695068:     	add	x10, x10, x11, lsl #1
10069506c:     	add	x10, x10, #0xb8
100695070:     	cmp	x9, x10
100695074:     	b.lo	0x100695098 <_impl_backend$services$canvas_collaboration$discussions$$$function__4_graph_activity+0x350>
100695078:     	ldr	x9, [x27, #0x80]
10069507c:     	cbz	x9, 0x100695098 <_impl_backend$services$canvas_collaboration$discussions$$$function__4_graph_activity+0x350>
100695080:     	ldr	x8, [x8, #0x28]
100695084:     	str	x8, [x9, #0x10]
100695088:     	cbz	x8, 0x100695098 <_impl_backend$services$canvas_collaboration$discussions$$$function__4_graph_activity+0x350>
10069508c:     	ldr	x9, [x8]
100695090:     	add	x9, x9, #0x1
100695094:     	str	x9, [x8]
100695098:     	mov	x23, #0x0               ; =0
10069509c:     	str	xzr, [sp, #0x98]
1006950a0:     	mov	x19, #0x0               ; =0
1006950a4:     	mov	x20, #0x0               ; =0
1006950a8:     	str	wzr, [x27, #0x40]
1006950ac:     	ldr	x8, [x27]
1006950b0:     	add	x8, x8, #0x1
1006950b4:     	str	x8, [x27]
1006950b8:     	str	x28, [sp, #0x68]
1006950bc:     	ldr	x0, [sp, #0x80]
1006950c0:     	ldr	x8, [x0, #0x8]
1006950c4:     	ldr	x8, [x8, #0xe0]
1006950c8:     	blr	x8
1006950cc:     	cbz	x0, 0x100695d7c <_impl_backend$services$canvas_collaboration$discussions$$$function__4_graph_activity+0x1034>
1006950d0:     	mov	x22, x0
1006950d4:     	cbz	x23, 0x1006950e8 <_impl_backend$services$canvas_collaboration$discussions$$$function__4_graph_activity+0x3a0>
1006950d8:     	ldr	x8, [x23]
1006950dc:     	subs	x8, x8, #0x1
1006950e0:     	str	x8, [x23]
1006950e4:     	b.eq	0x10069513c <_impl_backend$services$canvas_collaboration$discussions$$$function__4_graph_activity+0x3f4>
1006950e8:     	ldr	x8, [x22, #0x8]
1006950ec:     	ldr	x8, [x8, #0xd8]
1006950f0:     	str	x22, [sp, #0x58]
1006950f4:     	cbz	x8, 0x10069515c <_impl_backend$services$canvas_collaboration$discussions$$$function__4_graph_activity+0x414>
1006950f8:     	mov	x0, x22
1006950fc:     	blr	x8
100695100:     	cbz	x0, 0x100696aa8 <_impl_backend$services$canvas_collaboration$discussions$$$function__4_graph_activity+0x1d60>
100695104:     	mov	x24, x0
100695108:     	ldr	x1, [x0, #0x8]
10069510c:     	ldr	x8, [x1, #0xe0]
100695110:     	adrp	x9, 0x1025d3000 <_module_requests$packages>
100695114:     	add	x9, x9, #0x498
100695118:     	ldr	x9, [x9]
10069511c:     	cmp	x8, #0x0
100695120:     	ccmp	x9, x8, #0x4, ne
100695124:     	b.eq	0x100696aa0 <_impl_backend$services$canvas_collaboration$discussions$$$function__4_graph_activity+0x1d58>
100695128:     	mov	x0, x24
10069512c:     	blr	x8
100695130:     	mov	x21, x0
100695134:     	cbnz	x0, 0x10069522c <_impl_backend$services$canvas_collaboration$discussions$$$function__4_graph_activity+0x4e4>
100695138:     	b	0x1006965b0 <_impl_backend$services$canvas_collaboration$discussions$$$function__4_graph_activity+0x1868>
10069513c:     	ldr	x8, [x23, #0x8]
100695140:     	ldr	x8, [x8, #0x30]
100695144:     	mov	x0, x23
100695148:     	blr	x8
10069514c:     	ldr	x8, [x22, #0x8]
100695150:     	ldr	x8, [x8, #0xd8]
100695154:     	str	x22, [sp, #0x58]
100695158:     	cbnz	x8, 0x1006950f8 <_impl_backend$services$canvas_collaboration$discussions$$$function__4_graph_activity+0x3b0>
10069515c:     	mov	x0, x22
100695160:     	bl	0x102592d54 <dyld_stub_binder+0x102592d54>
100695164:     	adrp	x23, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100695168:     	ldr	x23, [x23, #0x288]
10069516c:     	cbz	w0, 0x1006965a4 <_impl_backend$services$canvas_collaboration$discussions$$$function__4_graph_activity+0x185c>
100695170:     	ldr	x8, [x23, #0xa8]
100695174:     	lsr	x9, x8, #10
100695178:     	and	x9, x9, #0x10
10069517c:     	and	x8, x8, #0x10
100695180:     	add	x21, x9, x8
100695184:     	ldr	x8, [x23, #0x20]
100695188:     	adrp	x9, 0x1025d1000 <_global_constants+0x88>
10069518c:     	add	x9, x9, #0x308
100695190:     	ldr	x9, [x9]
100695194:     	add	x1, x21, x8
100695198:     	mov	x0, #0x0                ; =0
10069519c:     	blr	x9
1006951a0:     	add	x24, x0, x21
1006951a4:     	stp	xzr, xzr, [x0]
1006951a8:     	mov	x0, x24
1006951ac:     	bl	0x10240be8c <_Nuitka_PyObject_GC_Link>
1006951b0:     	str	x23, [x24, #0x8]
1006951b4:     	ldrb	w8, [x23, #0xa9]
1006951b8:     	tbz	w8, #0x1, 0x1006951c8 <_impl_backend$services$canvas_collaboration$discussions$$$function__4_graph_activity+0x480>
1006951bc:     	ldr	x8, [x23]
1006951c0:     	add	x8, x8, #0x1
1006951c4:     	str	x8, [x23]
1006951c8:     	mov	w8, #0x1                ; =1
1006951cc:     	str	x8, [x24]
1006951d0:     	str	xzr, [x24, #0x10]
1006951d4:     	ldr	x8, [x22]
1006951d8:     	add	x8, x8, #0x1
1006951dc:     	str	x8, [x22]
1006951e0:     	str	x22, [x24, #0x18]
1006951e4:     	sub	x8, x24, #0x10
1006951e8:     	adrp	x9, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
1006951ec:     	ldr	x9, [x9, #0x358]
1006951f0:     	ldr	x9, [x9, #0x270]
1006951f4:     	ldr	x9, [x9, #0x10]
1006951f8:     	ldr	x9, [x9, #0x2e8]
1006951fc:     	ldr	x10, [x9, #0x8]
100695200:     	str	x8, [x10]
100695204:     	ldur	x11, [x24, #-0x8]
100695208:     	and	x11, x11, #0x3
10069520c:     	orr	x10, x11, x10
100695210:     	stp	x9, x10, [x24, #-0x10]
100695214:     	str	x8, [x9, #0x8]
100695218:     	ldr	x8, [x23, #0xe0]
10069521c:     	mov	x0, x24
100695220:     	blr	x8
100695224:     	mov	x21, x0
100695228:     	cbz	x0, 0x1006965b0 <_impl_backend$services$canvas_collaboration$discussions$$$function__4_graph_activity+0x1868>
10069522c:     	ldr	x8, [x24, #0x8]
100695230:     	ldr	x8, [x8, #0xe0]
100695234:     	mov	x0, x24
100695238:     	blr	x8
10069523c:     	cbz	x0, 0x1006965c8 <_impl_backend$services$canvas_collaboration$discussions$$$function__4_graph_activity+0x1880>
100695240:     	mov	x22, x0
100695244:     	sub	x1, x29, #0xc0
100695248:     	mov	x0, x25
10069524c:     	mov	x2, x24
100695250:     	mov	w3, #0x2                ; =2
100695254:     	bl	0x100696c50 <_UNPACK_ITERATOR_CHECK>
100695258:     	tbz	w0, #0x0, 0x1006965e0 <_impl_backend$services$canvas_collaboration$discussions$$$function__4_graph_activity+0x1898>
10069525c:     	ldr	x8, [x24]
100695260:     	subs	x8, x8, #0x1
100695264:     	str	x8, [x24]
100695268:     	b.eq	0x100695280 <_impl_backend$services$canvas_collaboration$discussions$$$function__4_graph_activity+0x538>
10069526c:     	ldr	x8, [x21]
100695270:     	add	x8, x8, #0x1
100695274:     	str	x8, [x21]
100695278:     	cbnz	x20, 0x1006952a0 <_impl_backend$services$canvas_collaboration$discussions$$$function__4_graph_activity+0x558>
10069527c:     	b	0x1006952b0 <_impl_backend$services$canvas_collaboration$discussions$$$function__4_graph_activity+0x568>
100695280:     	ldr	x8, [x24, #0x8]
100695284:     	ldr	x8, [x8, #0x30]
100695288:     	mov	x0, x24
10069528c:     	blr	x8
100695290:     	ldr	x8, [x21]
100695294:     	add	x8, x8, #0x1
100695298:     	str	x8, [x21]
10069529c:     	cbz	x20, 0x1006952b0 <_impl_backend$services$canvas_collaboration$discussions$$$function__4_graph_activity+0x568>
1006952a0:     	ldr	x8, [x20]
1006952a4:     	subs	x8, x8, #0x1
1006952a8:     	str	x8, [x20]
1006952ac:     	b.eq	0x1006952d4 <_impl_backend$services$canvas_collaboration$discussions$$$function__4_graph_activity+0x58c>
1006952b0:     	ldr	x8, [x21]
1006952b4:     	subs	x8, x8, #0x1
1006952b8:     	str	x8, [x21]
1006952bc:     	b.eq	0x1006952f4 <_impl_backend$services$canvas_collaboration$discussions$$$function__4_graph_activity+0x5ac>
1006952c0:     	ldr	x8, [x22]
1006952c4:     	add	x8, x8, #0x1
1006952c8:     	str	x8, [x22]
1006952cc:     	cbnz	x19, 0x100695314 <_impl_backend$services$canvas_collaboration$discussions$$$function__4_graph_activity+0x5cc>
1006952d0:     	b	0x100695324 <_impl_backend$services$canvas_collaboration$discussions$$$function__4_graph_activity+0x5dc>
1006952d4:     	ldr	x8, [x20, #0x8]
1006952d8:     	ldr	x8, [x8, #0x30]
1006952dc:     	mov	x0, x20
1006952e0:     	blr	x8
1006952e4:     	ldr	x8, [x21]
1006952e8:     	subs	x8, x8, #0x1
1006952ec:     	str	x8, [x21]
1006952f0:     	b.ne	0x1006952c0 <_impl_backend$services$canvas_collaboration$discussions$$$function__4_graph_activity+0x578>
1006952f4:     	ldr	x8, [x21, #0x8]
1006952f8:     	ldr	x8, [x8, #0x30]
1006952fc:     	mov	x0, x21
100695300:     	blr	x8
100695304:     	ldr	x8, [x22]
100695308:     	add	x8, x8, #0x1
10069530c:     	str	x8, [x22]
100695310:     	cbz	x19, 0x100695324 <_impl_backend$services$canvas_collaboration$discussions$$$function__4_graph_activity+0x5dc>
100695314:     	ldr	x8, [x19]
100695318:     	subs	x8, x8, #0x1
10069531c:     	str	x8, [x19]
100695320:     	b.eq	0x100695960 <_impl_backend$services$canvas_collaboration$discussions$$$function__4_graph_activity+0xc18>
100695324:     	ldr	x8, [x22]
100695328:     	subs	x8, x8, #0x1
10069532c:     	str	x8, [x22]
100695330:     	b.ne	0x100695344 <_impl_backend$services$canvas_collaboration$discussions$$$function__4_graph_activity+0x5fc>
100695334:     	ldr	x8, [x22, #0x8]
100695338:     	ldr	x8, [x8, #0x30]
10069533c:     	mov	x0, x22
100695340:     	blr	x8
100695344:     	cbz	x28, 0x100695c18 <_impl_backend$services$canvas_collaboration$discussions$$$function__4_graph_activity+0xed0>
100695348:     	mov	x0, x28
10069534c:     	bl	0x1024941ec <_MAKE_ITERATOR>
100695350:     	cbz	x0, 0x100696020 <_impl_backend$services$canvas_collaboration$discussions$$$function__4_graph_activity+0x12d8>
100695354:     	mov	x20, x0
100695358:     	mov	x0, x25
10069535c:     	mov	x1, #0x0                ; =0
100695360:     	bl	0x102411438 <_MAKE_LIST_EMPTY>
100695364:     	str	x0, [sp, #0x60]
100695368:     	mov	x23, #0x0               ; =0
10069536c:     	str	x22, [sp, #0x50]
100695370:     	b	0x100695380 <_impl_backend$services$canvas_collaboration$discussions$$$function__4_graph_activity+0x638>
100695374:     	ldr	x1, [x25, #0x90]
100695378:     	mov	x23, x19
10069537c:     	cbnz	x1, 0x100696568 <_impl_backend$services$canvas_collaboration$discussions$$$function__4_graph_activity+0x1820>
100695380:     	ldr	x8, [x20, #0x8]
100695384:     	ldr	x8, [x8, #0xe0]
100695388:     	cbz	x8, 0x100695984 <_impl_backend$services$canvas_collaboration$discussions$$$function__4_graph_activity+0xc3c>
10069538c:     	mov	x0, x20
100695390:     	blr	x8
100695394:     	cbz	x0, 0x100695994 <_impl_backend$services$canvas_collaboration$discussions$$$function__4_graph_activity+0xc4c>
100695398:     	mov	x19, x0
10069539c:     	cbz	x23, 0x1006953f0 <_impl_backend$services$canvas_collaboration$discussions$$$function__4_graph_activity+0x6a8>
1006953a0:     	ldr	x8, [x23]
1006953a4:     	subs	x8, x8, #0x1
1006953a8:     	str	x8, [x23]
1006953ac:     	b.ne	0x1006953c0 <_impl_backend$services$canvas_collaboration$discussions$$$function__4_graph_activity+0x678>
1006953b0:     	ldr	x8, [x23, #0x8]
1006953b4:     	ldr	x8, [x8, #0x30]
1006953b8:     	mov	x0, x23
1006953bc:     	blr	x8
1006953c0:     	ldr	x8, [x19]
1006953c4:     	add	x8, x8, #0x1
1006953c8:     	str	x8, [x19]
1006953cc:     	ldr	x8, [x23]
1006953d0:     	subs	x8, x8, #0x1
1006953d4:     	str	x8, [x23]
1006953d8:     	b.ne	0x1006953fc <_impl_backend$services$canvas_collaboration$discussions$$$function__4_graph_activity+0x6b4>
1006953dc:     	ldr	x8, [x23, #0x8]
1006953e0:     	ldr	x8, [x8, #0x30]
1006953e4:     	mov	x0, x23
1006953e8:     	blr	x8
1006953ec:     	b	0x1006953fc <_impl_backend$services$canvas_collaboration$discussions$$$function__4_graph_activity+0x6b4>
1006953f0:     	ldr	x8, [x19]
1006953f4:     	add	x8, x8, #0x1
1006953f8:     	str	x8, [x19]
1006953fc:     	adrp	x8, 0x1025fc000 <__MergedGlobals.124+0x580>
100695400:     	ldr	x2, [x8, #0x6b0]
100695404:     	mov	x0, x25
100695408:     	mov	x1, x19
10069540c:     	bl	0x100694a20 <_LOOKUP_SUBSCRIPT>
100695410:     	cbz	x0, 0x100695cec <_impl_backend$services$canvas_collaboration$discussions$$$function__4_graph_activity+0xfa4>
100695414:     	mov	x23, x0
100695418:     	adrp	x8, 0x1025fc000 <__MergedGlobals.124+0x580>
10069541c:     	ldr	x1, [x8, #0x6b8]
100695420:     	bl	0x10257f2ac <_RICH_COMPARE_EQ_NBOOL_OBJECT_UNICODE>
100695424:     	mov	x24, x0
100695428:     	ldr	x8, [x23]
10069542c:     	subs	x8, x8, #0x1
100695430:     	str	x8, [x23]
100695434:     	b.eq	0x10069544c <_impl_backend$services$canvas_collaboration$discussions$$$function__4_graph_activity+0x704>
100695438:     	cmp	w24, #0x1
10069543c:     	b.eq	0x100695464 <_impl_backend$services$canvas_collaboration$discussions$$$function__4_graph_activity+0x71c>
100695440:     	cmn	w24, #0x1
100695444:     	b.ne	0x100695914 <_impl_backend$services$canvas_collaboration$discussions$$$function__4_graph_activity+0xbcc>
100695448:     	b	0x100695cec <_impl_backend$services$canvas_collaboration$discussions$$$function__4_graph_activity+0xfa4>
10069544c:     	ldr	x8, [x23, #0x8]
100695450:     	ldr	x8, [x8, #0x30]
100695454:     	mov	x0, x23
100695458:     	blr	x8
10069545c:     	cmp	w24, #0x1
100695460:     	b.ne	0x100695440 <_impl_backend$services$canvas_collaboration$discussions$$$function__4_graph_activity+0x6f8>
100695464:     	mov	w8, #0x20               ; =32
100695468:     	str	w8, [x27, #0x28]
10069546c:     	mov	x0, x25
100695470:     	mov	x1, x22
100695474:     	mov	x2, x19
100695478:     	bl	0x10256a528 <_CALL_FUNCTION_WITH_SINGLE_ARG>
10069547c:     	cbz	x0, 0x100695cec <_impl_backend$services$canvas_collaboration$discussions$$$function__4_graph_activity+0xfa4>
100695480:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100695484:     	ldr	x8, [x8, #0x3a0]
100695488:     	cmp	x0, x8
10069548c:     	b.eq	0x100695544 <_impl_backend$services$canvas_collaboration$discussions$$$function__4_graph_activity+0x7fc>
100695490:     	mov	w23, #0x0               ; =0
100695494:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100695498:     	ldr	x8, [x8, #0x380]
10069549c:     	cmp	x0, x8
1006954a0:     	b.eq	0x100695548 <_impl_backend$services$canvas_collaboration$discussions$$$function__4_graph_activity+0x800>
1006954a4:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
1006954a8:     	ldr	x8, [x8, #0x388]
1006954ac:     	cmp	x0, x8
1006954b0:     	b.eq	0x100695548 <_impl_backend$services$canvas_collaboration$discussions$$$function__4_graph_activity+0x800>
1006954b4:     	ldr	x8, [x0, #0x8]
1006954b8:     	ldr	x9, [x8, #0x60]
1006954bc:     	cbz	x9, 0x1006954e8 <_impl_backend$services$canvas_collaboration$discussions$$$function__4_graph_activity+0x7a0>
1006954c0:     	ldr	x9, [x9, #0x48]
1006954c4:     	cbz	x9, 0x1006954e8 <_impl_backend$services$canvas_collaboration$discussions$$$function__4_graph_activity+0x7a0>
1006954c8:     	mov	x24, x0
1006954cc:     	blr	x9
1006954d0:     	sxtw	x8, w0
1006954d4:     	cmp	x8, #0x0
1006954d8:     	b.le	0x10069550c <_impl_backend$services$canvas_collaboration$discussions$$$function__4_graph_activity+0x7c4>
1006954dc:     	mov	w23, #0x1               ; =1
1006954e0:     	mov	x0, x24
1006954e4:     	b	0x100695548 <_impl_backend$services$canvas_collaboration$discussions$$$function__4_graph_activity+0x800>
1006954e8:     	ldr	x9, [x8, #0x70]
1006954ec:     	cbz	x9, 0x10069551c <_impl_backend$services$canvas_collaboration$discussions$$$function__4_graph_activity+0x7d4>
1006954f0:     	ldr	x9, [x9]
1006954f4:     	cbz	x9, 0x10069551c <_impl_backend$services$canvas_collaboration$discussions$$$function__4_graph_activity+0x7d4>
1006954f8:     	mov	x24, x0
1006954fc:     	blr	x9
100695500:     	mov	x8, x0
100695504:     	cmp	x0, #0x0
100695508:     	b.gt	0x1006954dc <_impl_backend$services$canvas_collaboration$discussions$$$function__4_graph_activity+0x794>
10069550c:     	mov	x0, x24
100695510:     	cbnz	x8, 0x1006961bc <_impl_backend$services$canvas_collaboration$discussions$$$function__4_graph_activity+0x1474>
100695514:     	mov	w23, #0x0               ; =0
100695518:     	b	0x100695548 <_impl_backend$services$canvas_collaboration$discussions$$$function__4_graph_activity+0x800>
10069551c:     	ldr	x8, [x8, #0x68]
100695520:     	cbz	x8, 0x100695544 <_impl_backend$services$canvas_collaboration$discussions$$$function__4_graph_activity+0x7fc>
100695524:     	ldr	x8, [x8]
100695528:     	cbz	x8, 0x100695544 <_impl_backend$services$canvas_collaboration$discussions$$$function__4_graph_activity+0x7fc>
10069552c:     	mov	x24, x0
100695530:     	blr	x8
100695534:     	mov	x8, x0
100695538:     	cmp	x0, #0x0
10069553c:     	b.gt	0x1006954dc <_impl_backend$services$canvas_collaboration$discussions$$$function__4_graph_activity+0x794>
100695540:     	b	0x10069550c <_impl_backend$services$canvas_collaboration$discussions$$$function__4_graph_activity+0x7c4>
100695544:     	mov	w23, #0x1               ; =1
100695548:     	ldr	x8, [x0]
10069554c:     	subs	x8, x8, #0x1
100695550:     	str	x8, [x0]
100695554:     	b.eq	0x100695560 <_impl_backend$services$canvas_collaboration$discussions$$$function__4_graph_activity+0x818>
100695558:     	cbnz	w23, 0x100695570 <_impl_backend$services$canvas_collaboration$discussions$$$function__4_graph_activity+0x828>
10069555c:     	b	0x100695914 <_impl_backend$services$canvas_collaboration$discussions$$$function__4_graph_activity+0xbcc>
100695560:     	ldr	x8, [x0, #0x8]
100695564:     	ldr	x8, [x8, #0x30]
100695568:     	blr	x8
10069556c:     	tbz	w23, #0x0, 0x100695914 <_impl_backend$services$canvas_collaboration$discussions$$$function__4_graph_activity+0xbcc>
100695570:     	mov	x22, x21
100695574:     	mov	x21, x26
100695578:     	adrp	x8, 0x1025fc000 <__MergedGlobals.124+0x580>
10069557c:     	ldr	x26, [x8, #0x6c8]
100695580:     	mov	x0, x25
100695584:     	mov	x1, x19
100695588:     	mov	x2, x26
10069558c:     	bl	0x100694a20 <_LOOKUP_SUBSCRIPT>
100695590:     	cbz	x0, 0x100695f1c <_impl_backend$services$canvas_collaboration$discussions$$$function__4_graph_activity+0x11d4>
100695594:     	mov	x23, x0
100695598:     	mov	w0, #0x2                ; =2
10069559c:     	bl	0x102592fd0 <dyld_stub_binder+0x102592fd0>
1006955a0:     	mov	x24, x0
1006955a4:     	mov	x1, x26
1006955a8:     	mov	x2, x23
1006955ac:     	bl	0x102592904 <dyld_stub_binder+0x102592904>
1006955b0:     	ldr	x8, [x23]
1006955b4:     	subs	x8, x8, #0x1
1006955b8:     	str	x8, [x23]
1006955bc:     	b.ne	0x1006955d0 <_impl_backend$services$canvas_collaboration$discussions$$$function__4_graph_activity+0x888>
1006955c0:     	ldr	x8, [x23, #0x8]
1006955c4:     	ldr	x8, [x8, #0x30]
1006955c8:     	mov	x0, x23
1006955cc:     	blr	x8
1006955d0:     	adrp	x8, 0x1025d0000 <_Nuitka_Loader_Type+0x30>
1006955d4:     	add	x8, x8, #0xf78
1006955d8:     	ldr	x26, [x8, #0x168]
1006955dc:     	adrp	x8, 0x1025fc000 <__MergedGlobals.124+0x580>
1006955e0:     	ldr	x2, [x8, #0x6d0]
1006955e4:     	mov	x0, x25
1006955e8:     	mov	x1, x19
1006955ec:     	bl	0x100694a20 <_LOOKUP_SUBSCRIPT>
1006955f0:     	cbz	x0, 0x100695d08 <_impl_backend$services$canvas_collaboration$discussions$$$function__4_graph_activity+0xfc0>
1006955f4:     	mov	x23, x0
1006955f8:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
1006955fc:     	ldr	x8, [x8, #0x3a0]
100695600:     	cmp	x0, x8
100695604:     	b.eq	0x100695654 <_impl_backend$services$canvas_collaboration$discussions$$$function__4_graph_activity+0x90c>
100695608:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
10069560c:     	ldr	x8, [x8, #0x380]
100695610:     	cmp	x23, x8
100695614:     	b.eq	0x1006956a8 <_impl_backend$services$canvas_collaboration$discussions$$$function__4_graph_activity+0x960>
100695618:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
10069561c:     	ldr	x8, [x8, #0x388]
100695620:     	cmp	x23, x8
100695624:     	b.eq	0x1006956a8 <_impl_backend$services$canvas_collaboration$discussions$$$function__4_graph_activity+0x960>
100695628:     	ldr	x8, [x23, #0x8]
10069562c:     	ldr	x9, [x8, #0x60]
100695630:     	cbz	x9, 0x10069565c <_impl_backend$services$canvas_collaboration$discussions$$$function__4_graph_activity+0x914>
100695634:     	ldr	x9, [x9, #0x48]
100695638:     	cbz	x9, 0x10069565c <_impl_backend$services$canvas_collaboration$discussions$$$function__4_graph_activity+0x914>
10069563c:     	mov	x0, x23
100695640:     	blr	x9
100695644:     	sxtw	x0, w0
100695648:     	cmp	x0, #0x0
10069564c:     	b.gt	0x1006956e4 <_impl_backend$services$canvas_collaboration$discussions$$$function__4_graph_activity+0x99c>
100695650:     	b	0x1006956a0 <_impl_backend$services$canvas_collaboration$discussions$$$function__4_graph_activity+0x958>
100695654:     	mov	x23, x8
100695658:     	b	0x1006956e4 <_impl_backend$services$canvas_collaboration$discussions$$$function__4_graph_activity+0x99c>
10069565c:     	ldr	x9, [x8, #0x70]
100695660:     	cbz	x9, 0x100695680 <_impl_backend$services$canvas_collaboration$discussions$$$function__4_graph_activity+0x938>
100695664:     	ldr	x9, [x9]
100695668:     	cbz	x9, 0x100695680 <_impl_backend$services$canvas_collaboration$discussions$$$function__4_graph_activity+0x938>
10069566c:     	mov	x0, x23
100695670:     	blr	x9
100695674:     	cmp	x0, #0x0
100695678:     	b.gt	0x1006956e4 <_impl_backend$services$canvas_collaboration$discussions$$$function__4_graph_activity+0x99c>
10069567c:     	b	0x1006956a0 <_impl_backend$services$canvas_collaboration$discussions$$$function__4_graph_activity+0x958>
100695680:     	ldr	x8, [x8, #0x68]
100695684:     	cbz	x8, 0x1006956e4 <_impl_backend$services$canvas_collaboration$discussions$$$function__4_graph_activity+0x99c>
100695688:     	ldr	x8, [x8]
10069568c:     	cbz	x8, 0x1006956e4 <_impl_backend$services$canvas_collaboration$discussions$$$function__4_graph_activity+0x99c>
100695690:     	mov	x0, x23
100695694:     	blr	x8
100695698:     	cmp	x0, #0x0
10069569c:     	b.gt	0x1006956e4 <_impl_backend$services$canvas_collaboration$discussions$$$function__4_graph_activity+0x99c>
1006956a0:     	ldr	x28, [sp, #0x68]
1006956a4:     	cbnz	x0, 0x1006961f4 <_impl_backend$services$canvas_collaboration$discussions$$$function__4_graph_activity+0x14ac>
1006956a8:     	ldr	x8, [x23]
1006956ac:     	subs	x8, x8, #0x1
1006956b0:     	str	x8, [x23]
1006956b4:     	b.ne	0x1006956c8 <_impl_backend$services$canvas_collaboration$discussions$$$function__4_graph_activity+0x980>
1006956b8:     	ldr	x8, [x23, #0x8]
1006956bc:     	ldr	x8, [x8, #0x30]
1006956c0:     	mov	x0, x23
1006956c4:     	blr	x8
1006956c8:     	adrp	x8, 0x1025fc000 <__MergedGlobals.124+0x580>
1006956cc:     	ldr	x2, [x8, #0x6d8]
1006956d0:     	mov	x0, x25
1006956d4:     	mov	x1, x19
1006956d8:     	bl	0x100694a20 <_LOOKUP_SUBSCRIPT>
1006956dc:     	mov	x23, x0
1006956e0:     	cbz	x0, 0x100695d24 <_impl_backend$services$canvas_collaboration$discussions$$$function__4_graph_activity+0xfdc>
1006956e4:     	adrp	x8, 0x1025d0000 <_Nuitka_Loader_Type+0x30>
1006956e8:     	add	x8, x8, #0xf78
1006956ec:     	ldr	x2, [x8, #0x160]
1006956f0:     	mov	x0, x25
1006956f4:     	mov	x1, x23
1006956f8:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
1006956fc:     	mov	x28, x0
100695700:     	ldr	x8, [x23]
100695704:     	subs	x8, x8, #0x1
100695708:     	str	x8, [x23]
10069570c:     	b.ne	0x100695720 <_impl_backend$services$canvas_collaboration$discussions$$$function__4_graph_activity+0x9d8>
100695710:     	ldr	x8, [x23, #0x8]
100695714:     	ldr	x8, [x8, #0x30]
100695718:     	mov	x0, x23
10069571c:     	blr	x8
100695720:     	cbz	x28, 0x100695d24 <_impl_backend$services$canvas_collaboration$discussions$$$function__4_graph_activity+0xfdc>
100695724:     	mov	w8, #0x1f               ; =31
100695728:     	str	w8, [x27, #0x28]
10069572c:     	adrp	x8, 0x1025fc000 <__MergedGlobals.124+0x580>
100695730:     	ldr	x2, [x8, #0x6e0]
100695734:     	mov	x0, x25
100695738:     	mov	x1, x28
10069573c:     	bl	0x10257083c <_CALL_FUNCTION_WITH_POS_ARGS1>
100695740:     	mov	x23, x0
100695744:     	ldr	x8, [x28]
100695748:     	subs	x8, x8, #0x1
10069574c:     	str	x8, [x28]
100695750:     	b.ne	0x100695764 <_impl_backend$services$canvas_collaboration$discussions$$$function__4_graph_activity+0xa1c>
100695754:     	ldr	x8, [x28, #0x8]
100695758:     	ldr	x8, [x8, #0x30]
10069575c:     	mov	x0, x28
100695760:     	blr	x8
100695764:     	ldr	x28, [sp, #0x68]
100695768:     	cbz	x23, 0x100695d08 <_impl_backend$services$canvas_collaboration$discussions$$$function__4_graph_activity+0xfc0>
10069576c:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100695770:     	ldr	x8, [x8, #0x3a0]
100695774:     	cmp	x23, x8
100695778:     	b.eq	0x1006957c8 <_impl_backend$services$canvas_collaboration$discussions$$$function__4_graph_activity+0xa80>
10069577c:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100695780:     	ldr	x8, [x8, #0x380]
100695784:     	cmp	x23, x8
100695788:     	b.eq	0x10069581c <_impl_backend$services$canvas_collaboration$discussions$$$function__4_graph_activity+0xad4>
10069578c:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100695790:     	ldr	x8, [x8, #0x388]
100695794:     	cmp	x23, x8
100695798:     	b.eq	0x10069581c <_impl_backend$services$canvas_collaboration$discussions$$$function__4_graph_activity+0xad4>
10069579c:     	ldr	x8, [x23, #0x8]
1006957a0:     	ldr	x9, [x8, #0x60]
1006957a4:     	cbz	x9, 0x1006957d0 <_impl_backend$services$canvas_collaboration$discussions$$$function__4_graph_activity+0xa88>
1006957a8:     	ldr	x9, [x9, #0x48]
1006957ac:     	cbz	x9, 0x1006957d0 <_impl_backend$services$canvas_collaboration$discussions$$$function__4_graph_activity+0xa88>
1006957b0:     	mov	x0, x23
1006957b4:     	blr	x9
1006957b8:     	sxtw	x0, w0
1006957bc:     	cmp	x0, #0x0
1006957c0:     	b.gt	0x100695858 <_impl_backend$services$canvas_collaboration$discussions$$$function__4_graph_activity+0xb10>
1006957c4:     	b	0x100695814 <_impl_backend$services$canvas_collaboration$discussions$$$function__4_graph_activity+0xacc>
1006957c8:     	mov	x23, x8
1006957cc:     	b	0x100695858 <_impl_backend$services$canvas_collaboration$discussions$$$function__4_graph_activity+0xb10>
1006957d0:     	ldr	x9, [x8, #0x70]
1006957d4:     	cbz	x9, 0x1006957f4 <_impl_backend$services$canvas_collaboration$discussions$$$function__4_graph_activity+0xaac>
1006957d8:     	ldr	x9, [x9]
1006957dc:     	cbz	x9, 0x1006957f4 <_impl_backend$services$canvas_collaboration$discussions$$$function__4_graph_activity+0xaac>
1006957e0:     	mov	x0, x23
1006957e4:     	blr	x9
1006957e8:     	cmp	x0, #0x0
1006957ec:     	b.gt	0x100695858 <_impl_backend$services$canvas_collaboration$discussions$$$function__4_graph_activity+0xb10>
1006957f0:     	b	0x100695814 <_impl_backend$services$canvas_collaboration$discussions$$$function__4_graph_activity+0xacc>
1006957f4:     	ldr	x8, [x8, #0x68]
1006957f8:     	cbz	x8, 0x100695858 <_impl_backend$services$canvas_collaboration$discussions$$$function__4_graph_activity+0xb10>
1006957fc:     	ldr	x8, [x8]
100695800:     	cbz	x8, 0x100695858 <_impl_backend$services$canvas_collaboration$discussions$$$function__4_graph_activity+0xb10>
100695804:     	mov	x0, x23
100695808:     	blr	x8
10069580c:     	cmp	x0, #0x0
100695810:     	b.gt	0x100695858 <_impl_backend$services$canvas_collaboration$discussions$$$function__4_graph_activity+0xb10>
100695814:     	ldr	x28, [sp, #0x68]
100695818:     	cbnz	x0, 0x1006961f4 <_impl_backend$services$canvas_collaboration$discussions$$$function__4_graph_activity+0x14ac>
10069581c:     	ldr	x8, [x23]
100695820:     	subs	x8, x8, #0x1
100695824:     	str	x8, [x23]
100695828:     	b.ne	0x10069583c <_impl_backend$services$canvas_collaboration$discussions$$$function__4_graph_activity+0xaf4>
10069582c:     	ldr	x8, [x23, #0x8]
100695830:     	ldr	x8, [x8, #0x30]
100695834:     	mov	x0, x23
100695838:     	blr	x8
10069583c:     	adrp	x8, 0x1025fc000 <__MergedGlobals.124+0x580>
100695840:     	ldr	x2, [x8, #0x6c8]
100695844:     	mov	x0, x25
100695848:     	mov	x1, x19
10069584c:     	bl	0x100694a20 <_LOOKUP_SUBSCRIPT>
100695850:     	mov	x23, x0
100695854:     	cbz	x0, 0x100695d24 <_impl_backend$services$canvas_collaboration$discussions$$$function__4_graph_activity+0xfdc>
100695858:     	mov	x0, x23
10069585c:     	bl	0x10256f3f4 <_BUILTIN_UNICODE1>
100695860:     	mov	x28, x0
100695864:     	ldr	x8, [x23]
100695868:     	subs	x8, x8, #0x1
10069586c:     	str	x8, [x23]
100695870:     	b.ne	0x100695884 <_impl_backend$services$canvas_collaboration$discussions$$$function__4_graph_activity+0xb3c>
100695874:     	ldr	x8, [x23, #0x8]
100695878:     	ldr	x8, [x8, #0x30]
10069587c:     	mov	x0, x23
100695880:     	blr	x8
100695884:     	cbz	x28, 0x100695d24 <_impl_backend$services$canvas_collaboration$discussions$$$function__4_graph_activity+0xfdc>
100695888:     	adrp	x8, 0x1025fc000 <__MergedGlobals.124+0x580>
10069588c:     	ldr	x2, [x8, #0x6e8]
100695890:     	mov	x0, x25
100695894:     	mov	x1, x28
100695898:     	bl	0x100694a20 <_LOOKUP_SUBSCRIPT>
10069589c:     	mov	x23, x0
1006958a0:     	ldr	x8, [x28]
1006958a4:     	subs	x8, x8, #0x1
1006958a8:     	str	x8, [x28]
1006958ac:     	b.ne	0x1006958c0 <_impl_backend$services$canvas_collaboration$discussions$$$function__4_graph_activity+0xb78>
1006958b0:     	ldr	x8, [x28, #0x8]
1006958b4:     	ldr	x8, [x8, #0x30]
1006958b8:     	mov	x0, x28
1006958bc:     	blr	x8
1006958c0:     	ldr	x28, [sp, #0x68]
1006958c4:     	cbz	x23, 0x100695d08 <_impl_backend$services$canvas_collaboration$discussions$$$function__4_graph_activity+0xfc0>
1006958c8:     	mov	x0, x24
1006958cc:     	mov	x1, x26
1006958d0:     	mov	x2, x23
1006958d4:     	bl	0x102592904 <dyld_stub_binder+0x102592904>
1006958d8:     	ldr	x8, [x23]
1006958dc:     	subs	x8, x8, #0x1
1006958e0:     	str	x8, [x23]
1006958e4:     	b.ne	0x1006958f8 <_impl_backend$services$canvas_collaboration$discussions$$$function__4_graph_activity+0xbb0>
1006958e8:     	ldr	x8, [x23, #0x8]
1006958ec:     	ldr	x8, [x8, #0x30]
1006958f0:     	mov	x0, x23
1006958f4:     	blr	x8
1006958f8:     	ldr	x0, [sp, #0x60]
1006958fc:     	mov	x1, x24
100695900:     	bl	0x10241197c <_LIST_APPEND1>
100695904:     	mov	x26, x21
100695908:     	mov	x21, x22
10069590c:     	ldr	x22, [sp, #0x50]
100695910:     	tbz	w0, #0x0, 0x100695cec <_impl_backend$services$canvas_collaboration$discussions$$$function__4_graph_activity+0xfa4>
100695914:     	ldr	x23, [x25, #0x10]
100695918:     	ldr	x8, [x23, #0x28]
10069591c:     	add	x8, x8, #0x160
100695920:     	ldar	w8, [x8]
100695924:     	cbnz	w8, 0x100695934 <_impl_backend$services$canvas_collaboration$discussions$$$function__4_graph_activity+0xbec>
100695928:     	add	x8, x23, #0x78
10069592c:     	ldar	w8, [x8]
100695930:     	cbz	w8, 0x100695944 <_impl_backend$services$canvas_collaboration$discussions$$$function__4_graph_activity+0xbfc>
100695934:     	bl	0x102592f7c <dyld_stub_binder+0x102592f7c>
100695938:     	tbz	w0, #0x1f, 0x100695944 <_impl_backend$services$canvas_collaboration$discussions$$$function__4_graph_activity+0xbfc>
10069593c:     	ldur	x8, [x25, #0x60]
100695940:     	cbnz	x8, 0x100696578 <_impl_backend$services$canvas_collaboration$discussions$$$function__4_graph_activity+0x1830>
100695944:     	add	x8, x23, #0x68
100695948:     	ldar	w8, [x8]
10069594c:     	cbz	w8, 0x100695374 <_impl_backend$services$canvas_collaboration$discussions$$$function__4_graph_activity+0x62c>
100695950:     	bl	0x1025929b8 <dyld_stub_binder+0x1025929b8>
100695954:     	mov	x0, x25
100695958:     	bl	0x102592994 <dyld_stub_binder+0x102592994>
10069595c:     	b	0x100695374 <_impl_backend$services$canvas_collaboration$discussions$$$function__4_graph_activity+0x62c>
100695960:     	ldr	x8, [x19, #0x8]
100695964:     	ldr	x8, [x8, #0x30]
100695968:     	mov	x0, x19
10069596c:     	blr	x8
100695970:     	ldr	x8, [x22]
100695974:     	subs	x8, x8, #0x1
100695978:     	str	x8, [x22]
10069597c:     	b.ne	0x100695344 <_impl_backend$services$canvas_collaboration$discussions$$$function__4_graph_activity+0x5fc>
100695980:     	b	0x100695334 <_impl_backend$services$canvas_collaboration$discussions$$$function__4_graph_activity+0x5ec>
100695984:     	adrp	x0, 0x102599000 <dyld_stub_binder+0x102599000>
100695988:     	add	x0, x0, #0x9c7
10069598c:     	mov	x1, x20
100695990:     	bl	0x102406f00 <_SET_CURRENT_EXCEPTION_TYPE_COMPLAINT>
100695994:     	mov	x0, x25
100695998:     	bl	0x100693174 <_CHECK_AND_CLEAR_STOP_ITERATION_OCCURRED>
10069599c:     	tbz	w0, #0x0, 0x100696230 <_impl_backend$services$canvas_collaboration$discussions$$$function__4_graph_activity+0x14e8>
1006959a0:     	ldr	x19, [sp, #0x60]
1006959a4:     	ldr	x8, [x19]
1006959a8:     	add	x8, x8, #0x1
1006959ac:     	str	x8, [x19]
1006959b0:     	ldr	x8, [x20]
1006959b4:     	subs	x8, x8, #0x1
1006959b8:     	str	x8, [x20]
1006959bc:     	b.eq	0x1006959dc <_impl_backend$services$canvas_collaboration$discussions$$$function__4_graph_activity+0xc94>
1006959c0:     	ldr	x8, [x19]
1006959c4:     	subs	x8, x8, #0x1
1006959c8:     	str	x8, [x19]
1006959cc:     	b.eq	0x1006959fc <_impl_backend$services$canvas_collaboration$discussions$$$function__4_graph_activity+0xcb4>
1006959d0:     	ldr	x19, [sp, #0x78]
1006959d4:     	cbnz	x23, 0x100695a14 <_impl_backend$services$canvas_collaboration$discussions$$$function__4_graph_activity+0xccc>
1006959d8:     	b	0x100695a54 <_impl_backend$services$canvas_collaboration$discussions$$$function__4_graph_activity+0xd0c>
1006959dc:     	ldr	x8, [x20, #0x8]
1006959e0:     	ldr	x8, [x8, #0x30]
1006959e4:     	mov	x0, x20
1006959e8:     	blr	x8
1006959ec:     	ldr	x8, [x19]
1006959f0:     	subs	x8, x8, #0x1
1006959f4:     	str	x8, [x19]
1006959f8:     	b.ne	0x1006959d0 <_impl_backend$services$canvas_collaboration$discussions$$$function__4_graph_activity+0xc88>
1006959fc:     	ldr	x0, [sp, #0x60]
100695a00:     	ldr	x8, [x0, #0x8]
100695a04:     	ldr	x8, [x8, #0x30]
100695a08:     	blr	x8
100695a0c:     	ldr	x19, [sp, #0x78]
100695a10:     	cbz	x23, 0x100695a54 <_impl_backend$services$canvas_collaboration$discussions$$$function__4_graph_activity+0xd0c>
100695a14:     	ldr	x8, [x23]
100695a18:     	subs	x8, x8, #0x1
100695a1c:     	str	x8, [x23]
100695a20:     	b.ne	0x100695a38 <_impl_backend$services$canvas_collaboration$discussions$$$function__4_graph_activity+0xcf0>
100695a24:     	ldr	x8, [x23, #0x8]
100695a28:     	ldr	x8, [x8, #0x30]
100695a2c:     	mov	x0, x23
100695a30:     	blr	x8
100695a34:     	ldr	x8, [x23]
100695a38:     	subs	x8, x8, #0x1
100695a3c:     	str	x8, [x23]
100695a40:     	b.ne	0x100695a54 <_impl_backend$services$canvas_collaboration$discussions$$$function__4_graph_activity+0xd0c>
100695a44:     	ldr	x8, [x23, #0x8]
100695a48:     	ldr	x8, [x8, #0x30]
100695a4c:     	mov	x0, x23
100695a50:     	blr	x8
100695a54:     	ldr	x0, [sp, #0x98]
100695a58:     	cbz	x0, 0x100695a78 <_impl_backend$services$canvas_collaboration$discussions$$$function__4_graph_activity+0xd30>
100695a5c:     	ldr	x8, [x0]
100695a60:     	subs	x8, x8, #0x1
100695a64:     	str	x8, [x0]
100695a68:     	b.ne	0x100695a78 <_impl_backend$services$canvas_collaboration$discussions$$$function__4_graph_activity+0xd30>
100695a6c:     	ldr	x8, [x0, #0x8]
100695a70:     	ldr	x8, [x8, #0x30]
100695a74:     	blr	x8
100695a78:     	ldr	x23, [sp, #0x60]
100695a7c:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100695a80:     	ldr	x8, [x8, #0x3a0]
100695a84:     	cmp	x23, x8
100695a88:     	b.eq	0x100695b0c <_impl_backend$services$canvas_collaboration$discussions$$$function__4_graph_activity+0xdc4>
100695a8c:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100695a90:     	ldr	x8, [x8, #0x380]
100695a94:     	cmp	x23, x8
100695a98:     	b.eq	0x100695b88 <_impl_backend$services$canvas_collaboration$discussions$$$function__4_graph_activity+0xe40>
100695a9c:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100695aa0:     	ldr	x8, [x8, #0x388]
100695aa4:     	cmp	x23, x8
100695aa8:     	b.eq	0x100695b88 <_impl_backend$services$canvas_collaboration$discussions$$$function__4_graph_activity+0xe40>
100695aac:     	ldr	x8, [x23, #0x8]
100695ab0:     	ldr	x9, [x8, #0x60]
100695ab4:     	cbz	x9, 0x100695ad0 <_impl_backend$services$canvas_collaboration$discussions$$$function__4_graph_activity+0xd88>
100695ab8:     	ldr	x9, [x9, #0x48]
100695abc:     	cbz	x9, 0x100695ad0 <_impl_backend$services$canvas_collaboration$discussions$$$function__4_graph_activity+0xd88>
100695ac0:     	mov	x0, x23
100695ac4:     	blr	x9
100695ac8:     	sxtw	x0, w0
100695acc:     	b	0x100695b04 <_impl_backend$services$canvas_collaboration$discussions$$$function__4_graph_activity+0xdbc>
100695ad0:     	ldr	x9, [x8, #0x70]
100695ad4:     	cbz	x9, 0x100695aec <_impl_backend$services$canvas_collaboration$discussions$$$function__4_graph_activity+0xda4>
100695ad8:     	ldr	x9, [x9]
100695adc:     	cbz	x9, 0x100695aec <_impl_backend$services$canvas_collaboration$discussions$$$function__4_graph_activity+0xda4>
100695ae0:     	mov	x0, x23
100695ae4:     	blr	x9
100695ae8:     	b	0x100695b04 <_impl_backend$services$canvas_collaboration$discussions$$$function__4_graph_activity+0xdbc>
100695aec:     	ldr	x8, [x8, #0x68]
100695af0:     	cbz	x8, 0x100695b0c <_impl_backend$services$canvas_collaboration$discussions$$$function__4_graph_activity+0xdc4>
100695af4:     	ldr	x8, [x8]
100695af8:     	cbz	x8, 0x100695b0c <_impl_backend$services$canvas_collaboration$discussions$$$function__4_graph_activity+0xdc4>
100695afc:     	mov	x0, x23
100695b00:     	blr	x8
100695b04:     	cmp	x0, #0x0
100695b08:     	b.le	0x100695b84 <_impl_backend$services$canvas_collaboration$discussions$$$function__4_graph_activity+0xe3c>
100695b0c:     	bl	0x100696de4 <_module_var_accessor_backend$services$canvas_collaboration$discussions$record>
100695b10:     	cbz	x0, 0x100696ad0 <_impl_backend$services$canvas_collaboration$discussions$$$function__4_graph_activity+0x1d88>
100695b14:     	ldr	x8, [sp, #0x70]
100695b18:     	ldr	x9, [sp, #0x90]
100695b1c:     	cbz	x9, 0x100696250 <_impl_backend$services$canvas_collaboration$discussions$$$function__4_graph_activity+0x1508>
100695b20:     	ldr	x9, [sp, #0x88]
100695b24:     	cbz	x9, 0x1006962d8 <_impl_backend$services$canvas_collaboration$discussions$$$function__4_graph_activity+0x1590>
100695b28:     	cbz	x19, 0x100696360 <_impl_backend$services$canvas_collaboration$discussions$$$function__4_graph_activity+0x1618>
100695b2c:     	cbz	x8, 0x1006963e8 <_impl_backend$services$canvas_collaboration$discussions$$$function__4_graph_activity+0x16a0>
100695b30:     	cbz	x26, 0x100696474 <_impl_backend$services$canvas_collaboration$discussions$$$function__4_graph_activity+0x172c>
100695b34:     	mov	x1, x0
100695b38:     	mov	w9, #0x22               ; =34
100695b3c:     	str	w9, [x27, #0x28]
100695b40:     	ldp	x9, x10, [sp, #0x88]
100695b44:     	stp	x10, x9, [x29, #-0xa0]
100695b48:     	stp	x19, x8, [x29, #-0x90]
100695b4c:     	stp	x21, x23, [x29, #-0x80]
100695b50:     	stur	x26, [x29, #-0x70]
100695b54:     	sub	x2, x29, #0xa0
100695b58:     	mov	x0, x25
100695b5c:     	bl	0x102572234 <_CALL_FUNCTION_WITH_ARGS7>
100695b60:     	cbz	x0, 0x100696548 <_impl_backend$services$canvas_collaboration$discussions$$$function__4_graph_activity+0x1800>
100695b64:     	ldr	x8, [x0]
100695b68:     	subs	x8, x8, #0x1
100695b6c:     	str	x8, [x0]
100695b70:     	b.ne	0x100695b88 <_impl_backend$services$canvas_collaboration$discussions$$$function__4_graph_activity+0xe40>
100695b74:     	ldr	x8, [x0, #0x8]
100695b78:     	ldr	x8, [x8, #0x30]
100695b7c:     	blr	x8
100695b80:     	b	0x100695b88 <_impl_backend$services$canvas_collaboration$discussions$$$function__4_graph_activity+0xe40>
100695b84:     	cbnz	x0, 0x100696a80 <_impl_backend$services$canvas_collaboration$discussions$$$function__4_graph_activity+0x1d38>
100695b88:     	ldr	x19, [x25, #0x10]
100695b8c:     	ldr	x8, [x19, #0x28]
100695b90:     	add	x8, x8, #0x160
100695b94:     	ldar	w8, [x8]
100695b98:     	cbnz	w8, 0x100695ba8 <_impl_backend$services$canvas_collaboration$discussions$$$function__4_graph_activity+0xe60>
100695b9c:     	add	x8, x19, #0x78
100695ba0:     	ldar	w8, [x8]
100695ba4:     	cbz	w8, 0x100695bb8 <_impl_backend$services$canvas_collaboration$discussions$$$function__4_graph_activity+0xe70>
100695ba8:     	bl	0x102592f7c <dyld_stub_binder+0x102592f7c>
100695bac:     	tbz	w0, #0x1f, 0x100695bb8 <_impl_backend$services$canvas_collaboration$discussions$$$function__4_graph_activity+0xe70>
100695bb0:     	ldur	x8, [x25, #0x60]
100695bb4:     	cbnz	x8, 0x100695bfc <_impl_backend$services$canvas_collaboration$discussions$$$function__4_graph_activity+0xeb4>
100695bb8:     	add	x8, x19, #0x68
100695bbc:     	ldar	w8, [x8]
100695bc0:     	cbz	w8, 0x100695bd0 <_impl_backend$services$canvas_collaboration$discussions$$$function__4_graph_activity+0xe88>
100695bc4:     	bl	0x1025929b8 <dyld_stub_binder+0x1025929b8>
100695bc8:     	mov	x0, x25
100695bcc:     	bl	0x102592994 <dyld_stub_binder+0x102592994>
100695bd0:     	ldr	x1, [x25, #0x90]
100695bd4:     	ldp	x23, x24, [sp, #0x58]
100695bd8:     	str	x24, [sp, #0x98]
100695bdc:     	mov	x19, x22
100695be0:     	mov	x20, x21
100695be4:     	cbz	x1, 0x1006950bc <_impl_backend$services$canvas_collaboration$discussions$$$function__4_graph_activity+0x374>
100695be8:     	str	xzr, [x25, #0x90]
100695bec:     	mov	x0, x25
100695bf0:     	bl	0x100693644 <_SET_CURRENT_EXCEPTION_TYPE0>
100695bf4:     	ldr	x8, [x25, #0x60]
100695bf8:     	mov	x23, x24
100695bfc:     	stur	x8, [x29, #-0xc0]
100695c00:     	ldur	q0, [x25, #0x68]
100695c04:     	stur	q0, [x29, #-0xb8]
100695c08:     	stp	xzr, xzr, [x25, #0x60]
100695c0c:     	stur	xzr, [x25, #0x70]
100695c10:     	mov	w24, #0x1d              ; =29
100695c14:     	b	0x100696060 <_impl_backend$services$canvas_collaboration$discussions$$$function__4_graph_activity+0x1318>
100695c18:     	adrp	x8, 0x1025fc000 <__MergedGlobals.124+0x580>
100695c1c:     	ldr	x2, [x8, #0x6a8]
100695c20:     	sub	x1, x29, #0xc0
100695c24:     	mov	x0, x25
100695c28:     	bl	0x10240f380 <_FORMAT_UNBOUND_CLOSURE_ERROR>
100695c2c:     	ldur	x8, [x29, #-0xc0]
100695c30:     	adrp	x9, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100695c34:     	ldr	x9, [x9, #0x388]
100695c38:     	cmp	x8, x9
100695c3c:     	b.eq	0x100695c5c <_impl_backend$services$canvas_collaboration$discussions$$$function__4_graph_activity+0xf14>
100695c40:     	cbz	x8, 0x100695c5c <_impl_backend$services$canvas_collaboration$discussions$$$function__4_graph_activity+0xf14>
100695c44:     	sub	x8, x29, #0xc0
100695c48:     	sub	x1, x29, #0xc0
100695c4c:     	orr	x2, x8, #0x8
100695c50:     	add	x3, x8, #0x10
100695c54:     	mov	x0, x25
100695c58:     	bl	0x10240f500 <_Nuitka_Err_NormalizeException>
100695c5c:     	str	xzr, [sp, #0x98]
100695c60:     	ldur	x19, [x29, #-0xb8]
100695c64:     	ldr	x20, [x25, #0x140]
100695c68:     	cmp	x20, x19
100695c6c:     	b.eq	0x100696038 <_impl_backend$services$canvas_collaboration$discussions$$$function__4_graph_activity+0x12f0>
100695c70:     	cbz	x20, 0x100696038 <_impl_backend$services$canvas_collaboration$discussions$$$function__4_graph_activity+0x12f0>
100695c74:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100695c78:     	ldr	x8, [x8, #0x388]
100695c7c:     	cmp	x20, x8
100695c80:     	b.eq	0x100696038 <_impl_backend$services$canvas_collaboration$discussions$$$function__4_graph_activity+0x12f0>
100695c84:     	mov	x0, x20
100695c88:     	mov	x8, x0
100695c8c:     	ldr	x0, [x0, #0x30]
100695c90:     	cbz	x0, 0x100695cbc <_impl_backend$services$canvas_collaboration$discussions$$$function__4_graph_activity+0xf74>
100695c94:     	cmp	x0, x19
100695c98:     	b.ne	0x100695c88 <_impl_backend$services$canvas_collaboration$discussions$$$function__4_graph_activity+0xf40>
100695c9c:     	str	xzr, [x8, #0x30]
100695ca0:     	ldr	x8, [x0]
100695ca4:     	subs	x8, x8, #0x1
100695ca8:     	str	x8, [x0]
100695cac:     	b.ne	0x100695cbc <_impl_backend$services$canvas_collaboration$discussions$$$function__4_graph_activity+0xf74>
100695cb0:     	ldr	x8, [x0, #0x8]
100695cb4:     	ldr	x8, [x8, #0x30]
100695cb8:     	blr	x8
100695cbc:     	ldr	x8, [x20]
100695cc0:     	add	x8, x8, #0x1
100695cc4:     	str	x8, [x20]
100695cc8:     	ldr	x0, [x19, #0x30]
100695ccc:     	str	x20, [x19, #0x30]
100695cd0:     	cbz	x0, 0x100695ce4 <_impl_backend$services$canvas_collaboration$discussions$$$function__4_graph_activity+0xf9c>
100695cd4:     	ldr	x8, [x0]
100695cd8:     	subs	x8, x8, #0x1
100695cdc:     	str	x8, [x0]
100695ce0:     	b.eq	0x100695d68 <_impl_backend$services$canvas_collaboration$discussions$$$function__4_graph_activity+0x1020>
100695ce4:     	str	xzr, [sp, #0x98]
100695ce8:     	b	0x100696038 <_impl_backend$services$canvas_collaboration$discussions$$$function__4_graph_activity+0x12f0>
100695cec:     	ldr	q0, [x25, #0x60]
100695cf0:     	stur	q0, [x29, #-0xc0]
100695cf4:     	ldr	x8, [x25, #0x70]
100695cf8:     	stur	x8, [x29, #-0xb0]
100695cfc:     	stp	xzr, xzr, [x25, #0x68]
100695d00:     	stur	xzr, [x25, #0x60]
100695d04:     	b	0x100695f40 <_impl_backend$services$canvas_collaboration$discussions$$$function__4_graph_activity+0x11f8>
100695d08:     	ldr	q0, [x25, #0x60]
100695d0c:     	stur	q0, [x29, #-0xc0]
100695d10:     	ldr	x8, [x25, #0x70]
100695d14:     	stur	x8, [x29, #-0xb0]
100695d18:     	stp	xzr, xzr, [x25, #0x68]
100695d1c:     	stur	xzr, [x25, #0x60]
100695d20:     	b	0x100695d40 <_impl_backend$services$canvas_collaboration$discussions$$$function__4_graph_activity+0xff8>
100695d24:     	ldr	q0, [x25, #0x60]
100695d28:     	stur	q0, [x29, #-0xc0]
100695d2c:     	ldr	x8, [x25, #0x70]
100695d30:     	stur	x8, [x29, #-0xb0]
100695d34:     	stp	xzr, xzr, [x25, #0x68]
100695d38:     	stur	xzr, [x25, #0x60]
100695d3c:     	ldr	x28, [sp, #0x68]
100695d40:     	ldr	x8, [x24]
100695d44:     	subs	x8, x8, #0x1
100695d48:     	str	x8, [x24]
100695d4c:     	mov	x26, x21
100695d50:     	b.ne	0x100695f38 <_impl_backend$services$canvas_collaboration$discussions$$$function__4_graph_activity+0x11f0>
100695d54:     	ldr	x8, [x24, #0x8]
100695d58:     	ldr	x8, [x8, #0x30]
100695d5c:     	mov	x0, x24
100695d60:     	blr	x8
100695d64:     	b	0x100695f38 <_impl_backend$services$canvas_collaboration$discussions$$$function__4_graph_activity+0x11f0>
100695d68:     	ldr	x8, [x0, #0x8]
100695d6c:     	ldr	x8, [x8, #0x30]
100695d70:     	blr	x8
100695d74:     	str	xzr, [sp, #0x98]
100695d78:     	b	0x100696038 <_impl_backend$services$canvas_collaboration$discussions$$$function__4_graph_activity+0x12f0>
100695d7c:     	mov	x0, x25
100695d80:     	bl	0x100693174 <_CHECK_AND_CLEAR_STOP_ITERATION_OCCURRED>
100695d84:     	tbz	w0, #0x0, 0x1006960f8 <_impl_backend$services$canvas_collaboration$discussions$$$function__4_graph_activity+0x13b0>
100695d88:     	ldr	x8, [x25, #0x38]
100695d8c:     	ldr	x9, [x8, #0x8]
100695d90:     	ldp	x21, x9, [x9, #0x28]
100695d94:     	str	x9, [x8, #0x8]
100695d98:     	mov	w8, #-0x1               ; =-1
100695d9c:     	str	w8, [x21, #0x40]
100695da0:     	ldr	x0, [x21, #0x10]
100695da4:     	cbz	x0, 0x100695dc8 <_impl_backend$services$canvas_collaboration$discussions$$$function__4_graph_activity+0x1080>
100695da8:     	str	xzr, [x21, #0x10]
100695dac:     	ldr	x8, [x0]
100695db0:     	subs	x8, x8, #0x1
100695db4:     	str	x8, [x0]
100695db8:     	b.ne	0x100695dc8 <_impl_backend$services$canvas_collaboration$discussions$$$function__4_graph_activity+0x1080>
100695dbc:     	ldr	x8, [x0, #0x8]
100695dc0:     	ldr	x8, [x8, #0x30]
100695dc4:     	blr	x8
100695dc8:     	ldr	x8, [x21]
100695dcc:     	subs	x8, x8, #0x1
100695dd0:     	str	x8, [x21]
100695dd4:     	ldp	x22, x24, [sp, #0x88]
100695dd8:     	b.ne	0x100695dec <_impl_backend$services$canvas_collaboration$discussions$$$function__4_graph_activity+0x10a4>
100695ddc:     	ldr	x8, [x21, #0x8]
100695de0:     	ldr	x8, [x8, #0x30]
100695de4:     	mov	x0, x21
100695de8:     	blr	x8
100695dec:     	str	xzr, [x21, #0x88]
100695df0:     	cbz	x23, 0x100695e14 <_impl_backend$services$canvas_collaboration$discussions$$$function__4_graph_activity+0x10cc>
100695df4:     	ldr	x8, [x23]
100695df8:     	subs	x8, x8, #0x1
100695dfc:     	str	x8, [x23]
100695e00:     	b.ne	0x100695e14 <_impl_backend$services$canvas_collaboration$discussions$$$function__4_graph_activity+0x10cc>
100695e04:     	ldr	x8, [x23, #0x8]
100695e08:     	ldr	x8, [x8, #0x30]
100695e0c:     	mov	x0, x23
100695e10:     	blr	x8
100695e14:     	ldr	x0, [sp, #0x80]
100695e18:     	ldr	x8, [x0]
100695e1c:     	subs	x8, x8, #0x1
100695e20:     	str	x8, [x0]
100695e24:     	b.ne	0x100695e34 <_impl_backend$services$canvas_collaboration$discussions$$$function__4_graph_activity+0x10ec>
100695e28:     	ldr	x8, [x0, #0x8]
100695e2c:     	ldr	x8, [x8, #0x30]
100695e30:     	blr	x8
100695e34:     	adrp	x9, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100695e38:     	ldr	x9, [x9, #0x388]
100695e3c:     	ldr	x8, [x9]
100695e40:     	add	x8, x8, #0x1
100695e44:     	str	x8, [x9]
100695e48:     	cbz	x20, 0x100695e6c <_impl_backend$services$canvas_collaboration$discussions$$$function__4_graph_activity+0x1124>
100695e4c:     	ldr	x8, [x20]
100695e50:     	subs	x8, x8, #0x1
100695e54:     	str	x8, [x20]
100695e58:     	b.ne	0x100695e6c <_impl_backend$services$canvas_collaboration$discussions$$$function__4_graph_activity+0x1124>
100695e5c:     	ldr	x8, [x20, #0x8]
100695e60:     	ldr	x8, [x8, #0x30]
100695e64:     	mov	x0, x20
100695e68:     	blr	x8
100695e6c:     	cbz	x19, 0x100695e90 <_impl_backend$services$canvas_collaboration$discussions$$$function__4_graph_activity+0x1148>
100695e70:     	ldr	x8, [x19]
100695e74:     	subs	x8, x8, #0x1
100695e78:     	str	x8, [x19]
100695e7c:     	b.ne	0x100695e90 <_impl_backend$services$canvas_collaboration$discussions$$$function__4_graph_activity+0x1148>
100695e80:     	ldr	x8, [x19, #0x8]
100695e84:     	ldr	x8, [x8, #0x30]
100695e88:     	mov	x0, x19
100695e8c:     	blr	x8
100695e90:     	ldr	x20, [sp, #0x78]
100695e94:     	ldr	x0, [sp, #0x98]
100695e98:     	cbz	x0, 0x100695eb8 <_impl_backend$services$canvas_collaboration$discussions$$$function__4_graph_activity+0x1170>
100695e9c:     	ldr	x8, [x0]
100695ea0:     	subs	x8, x8, #0x1
100695ea4:     	str	x8, [x0]
100695ea8:     	b.ne	0x100695eb8 <_impl_backend$services$canvas_collaboration$discussions$$$function__4_graph_activity+0x1170>
100695eac:     	ldr	x8, [x0, #0x8]
100695eb0:     	ldr	x8, [x8, #0x30]
100695eb4:     	blr	x8
100695eb8:     	ldr	x8, [x24]
100695ebc:     	subs	x8, x8, #0x1
100695ec0:     	str	x8, [x24]
100695ec4:     	ldr	x19, [sp, #0x70]
100695ec8:     	b.eq	0x100696128 <_impl_backend$services$canvas_collaboration$discussions$$$function__4_graph_activity+0x13e0>
100695ecc:     	ldr	x8, [x22]
100695ed0:     	subs	x8, x8, #0x1
100695ed4:     	str	x8, [x22]
100695ed8:     	b.eq	0x100696148 <_impl_backend$services$canvas_collaboration$discussions$$$function__4_graph_activity+0x1400>
100695edc:     	ldr	x8, [x20]
100695ee0:     	subs	x8, x8, #0x1
100695ee4:     	str	x8, [x20]
100695ee8:     	b.eq	0x100696168 <_impl_backend$services$canvas_collaboration$discussions$$$function__4_graph_activity+0x1420>
100695eec:     	ldr	x8, [x19]
100695ef0:     	subs	x8, x8, #0x1
100695ef4:     	str	x8, [x19]
100695ef8:     	b.eq	0x100696188 <_impl_backend$services$canvas_collaboration$discussions$$$function__4_graph_activity+0x1440>
100695efc:     	ldr	x8, [x28]
100695f00:     	subs	x8, x8, #0x1
100695f04:     	str	x8, [x28]
100695f08:     	b.eq	0x1006961a8 <_impl_backend$services$canvas_collaboration$discussions$$$function__4_graph_activity+0x1460>
100695f0c:     	ldr	x8, [x26]
100695f10:     	adrp	x0, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100695f14:     	ldr	x0, [x0, #0x388]
100695f18:     	b	0x10069694c <_impl_backend$services$canvas_collaboration$discussions$$$function__4_graph_activity+0x1c04>
100695f1c:     	ldr	q0, [x25, #0x60]
100695f20:     	stur	q0, [x29, #-0xc0]
100695f24:     	ldr	x8, [x25, #0x70]
100695f28:     	stur	x8, [x29, #-0xb0]
100695f2c:     	stp	xzr, xzr, [x25, #0x68]
100695f30:     	stur	xzr, [x25, #0x60]
100695f34:     	mov	x26, x21
100695f38:     	mov	x21, x22
100695f3c:     	ldr	x22, [sp, #0x50]
100695f40:     	ldr	x23, [sp, #0x60]
100695f44:     	ldur	q0, [x29, #-0xc0]
100695f48:     	stur	q0, [x29, #-0xa0]
100695f4c:     	ldur	x8, [x29, #-0xb0]
100695f50:     	stur	x8, [x29, #-0x90]
100695f54:     	stp	xzr, xzr, [x29, #-0xb8]
100695f58:     	stur	xzr, [x29, #-0xc0]
100695f5c:     	ldr	x8, [x20]
100695f60:     	subs	x8, x8, #0x1
100695f64:     	str	x8, [x20]
100695f68:     	b.eq	0x100695fdc <_impl_backend$services$canvas_collaboration$discussions$$$function__4_graph_activity+0x1294>
100695f6c:     	ldr	x8, [x23]
100695f70:     	subs	x8, x8, #0x1
100695f74:     	str	x8, [x23]
100695f78:     	b.eq	0x100695ffc <_impl_backend$services$canvas_collaboration$discussions$$$function__4_graph_activity+0x12b4>
100695f7c:     	cbz	x19, 0x100696010 <_impl_backend$services$canvas_collaboration$discussions$$$function__4_graph_activity+0x12c8>
100695f80:     	ldr	x8, [x19]
100695f84:     	subs	x8, x8, #0x1
100695f88:     	str	x8, [x19]
100695f8c:     	b.ne	0x100695fa0 <_impl_backend$services$canvas_collaboration$discussions$$$function__4_graph_activity+0x1258>
100695f90:     	ldr	x8, [x19, #0x8]
100695f94:     	ldr	x8, [x8, #0x30]
100695f98:     	mov	x0, x19
100695f9c:     	blr	x8
100695fa0:     	ldur	q0, [x29, #-0xa0]
100695fa4:     	str	q0, [sp, #0xe0]
100695fa8:     	ldur	x8, [x29, #-0x90]
100695fac:     	str	x8, [sp, #0xf0]
100695fb0:     	stp	xzr, xzr, [x29, #-0xb8]
100695fb4:     	stur	xzr, [x29, #-0xc0]
100695fb8:     	ldr	x8, [x19]
100695fbc:     	subs	x8, x8, #0x1
100695fc0:     	str	x8, [x19]
100695fc4:     	b.ne	0x100696048 <_impl_backend$services$canvas_collaboration$discussions$$$function__4_graph_activity+0x1300>
100695fc8:     	ldr	x8, [x19, #0x8]
100695fcc:     	ldr	x8, [x8, #0x30]
100695fd0:     	mov	x0, x19
100695fd4:     	blr	x8
100695fd8:     	b	0x100696048 <_impl_backend$services$canvas_collaboration$discussions$$$function__4_graph_activity+0x1300>
100695fdc:     	ldr	x8, [x20, #0x8]
100695fe0:     	ldr	x8, [x8, #0x30]
100695fe4:     	mov	x0, x20
100695fe8:     	blr	x8
100695fec:     	ldr	x8, [x23]
100695ff0:     	subs	x8, x8, #0x1
100695ff4:     	str	x8, [x23]
100695ff8:     	b.ne	0x100695f7c <_impl_backend$services$canvas_collaboration$discussions$$$function__4_graph_activity+0x1234>
100695ffc:     	ldr	x8, [x23, #0x8]
100696000:     	ldr	x8, [x8, #0x30]
100696004:     	mov	x0, x23
100696008:     	blr	x8
10069600c:     	cbnz	x19, 0x100695f80 <_impl_backend$services$canvas_collaboration$discussions$$$function__4_graph_activity+0x1238>
100696010:     	ldur	q0, [x29, #-0xa0]
100696014:     	str	q0, [sp, #0xe0]
100696018:     	ldur	x8, [x29, #-0x90]
10069601c:     	b	0x100696044 <_impl_backend$services$canvas_collaboration$discussions$$$function__4_graph_activity+0x12fc>
100696020:     	ldr	q0, [x25, #0x60]
100696024:     	stur	q0, [x29, #-0xc0]
100696028:     	ldr	x8, [x25, #0x70]
10069602c:     	stur	x8, [x29, #-0xb0]
100696030:     	stp	xzr, xzr, [x25, #0x68]
100696034:     	stur	xzr, [x25, #0x60]
100696038:     	ldur	q0, [x29, #-0xc0]
10069603c:     	str	q0, [sp, #0xe0]
100696040:     	ldur	x8, [x29, #-0xb0]
100696044:     	str	x8, [sp, #0xf0]
100696048:     	ldr	q0, [sp, #0xe0]
10069604c:     	stur	q0, [x29, #-0xc0]
100696050:     	ldr	x8, [sp, #0xf0]
100696054:     	stur	x8, [x29, #-0xb0]
100696058:     	mov	w24, #0x1f              ; =31
10069605c:     	ldr	x23, [sp, #0x98]
100696060:     	ldur	q0, [x29, #-0xc0]
100696064:     	str	q0, [sp, #0xc0]
100696068:     	ldur	x8, [x29, #-0xb0]
10069606c:     	str	x8, [sp, #0xd0]
100696070:     	stp	xzr, xzr, [x29, #-0xb8]
100696074:     	stur	xzr, [x29, #-0xc0]
100696078:     	mov	x20, x21
10069607c:     	mov	x19, x22
100696080:     	str	x23, [sp, #0x98]
100696084:     	ldr	x21, [sp, #0x80]
100696088:     	ldr	x0, [sp, #0x58]
10069608c:     	cbz	x0, 0x1006960a0 <_impl_backend$services$canvas_collaboration$discussions$$$function__4_graph_activity+0x1358>
100696090:     	ldr	x8, [x0]
100696094:     	subs	x8, x8, #0x1
100696098:     	str	x8, [x0]
10069609c:     	b.eq	0x1006966ac <_impl_backend$services$canvas_collaboration$discussions$$$function__4_graph_activity+0x1964>
1006960a0:     	ldr	x8, [x21]
1006960a4:     	subs	x8, x8, #0x1
1006960a8:     	str	x8, [x21]
1006960ac:     	b.eq	0x1006966c8 <_impl_backend$services$canvas_collaboration$discussions$$$function__4_graph_activity+0x1980>
1006960b0:     	ldr	q0, [sp, #0xc0]
1006960b4:     	stur	q0, [x29, #-0xc0]
1006960b8:     	ldr	x21, [sp, #0xd0]
1006960bc:     	stur	x21, [x29, #-0xb0]
1006960c0:     	cbz	x21, 0x1006966ec <_impl_backend$services$canvas_collaboration$discussions$$$function__4_graph_activity+0x19a4>
1006960c4:     	ldr	x8, [x21, #0x18]
1006960c8:     	cmp	x8, x27
1006960cc:     	b.eq	0x10069672c <_impl_backend$services$canvas_collaboration$discussions$$$function__4_graph_activity+0x19e4>
1006960d0:     	mov	x0, x27
1006960d4:     	mov	x1, x24
1006960d8:     	bl	0x102443930 <_MAKE_TRACEBACK>
1006960dc:     	str	x21, [x0, #0x10]
1006960e0:     	ldr	x8, [x21]
1006960e4:     	add	x8, x8, #0x1
1006960e8:     	str	x8, [x21]
1006960ec:     	ldur	x8, [x29, #-0xb0]
1006960f0:     	cbnz	x8, 0x100696700 <_impl_backend$services$canvas_collaboration$discussions$$$function__4_graph_activity+0x19b8>
1006960f4:     	b	0x100696728 <_impl_backend$services$canvas_collaboration$discussions$$$function__4_graph_activity+0x19e0>
1006960f8:     	ldr	q0, [x25, #0x60]
1006960fc:     	stur	q0, [x29, #-0xc0]
100696100:     	ldr	x8, [x25, #0x70]
100696104:     	stur	x8, [x29, #-0xb0]
100696108:     	stp	xzr, xzr, [x25, #0x68]
10069610c:     	mov	w24, #0x1d              ; =29
100696110:     	stur	xzr, [x25, #0x60]
100696114:     	str	x23, [sp, #0x58]
100696118:     	ldr	x23, [sp, #0x98]
10069611c:     	mov	x22, x19
100696120:     	mov	x21, x20
100696124:     	b	0x100696060 <_impl_backend$services$canvas_collaboration$discussions$$$function__4_graph_activity+0x1318>
100696128:     	ldr	x8, [x24, #0x8]
10069612c:     	ldr	x8, [x8, #0x30]
100696130:     	mov	x0, x24
100696134:     	blr	x8
100696138:     	ldr	x8, [x22]
10069613c:     	subs	x8, x8, #0x1
100696140:     	str	x8, [x22]
100696144:     	b.ne	0x100695edc <_impl_backend$services$canvas_collaboration$discussions$$$function__4_graph_activity+0x1194>
100696148:     	ldr	x8, [x22, #0x8]
10069614c:     	ldr	x8, [x8, #0x30]
100696150:     	mov	x0, x22
100696154:     	blr	x8
100696158:     	ldr	x8, [x20]
10069615c:     	subs	x8, x8, #0x1
100696160:     	str	x8, [x20]
100696164:     	b.ne	0x100695eec <_impl_backend$services$canvas_collaboration$discussions$$$function__4_graph_activity+0x11a4>
100696168:     	ldr	x8, [x20, #0x8]
10069616c:     	ldr	x8, [x8, #0x30]
100696170:     	mov	x0, x20
100696174:     	blr	x8
100696178:     	ldr	x8, [x19]
10069617c:     	subs	x8, x8, #0x1
100696180:     	str	x8, [x19]
100696184:     	b.ne	0x100695efc <_impl_backend$services$canvas_collaboration$discussions$$$function__4_graph_activity+0x11b4>
100696188:     	ldr	x8, [x19, #0x8]
10069618c:     	ldr	x8, [x8, #0x30]
100696190:     	mov	x0, x19
100696194:     	blr	x8
100696198:     	ldr	x8, [x28]
10069619c:     	subs	x8, x8, #0x1
1006961a0:     	str	x8, [x28]
1006961a4:     	b.ne	0x100695f0c <_impl_backend$services$canvas_collaboration$discussions$$$function__4_graph_activity+0x11c4>
1006961a8:     	ldr	x8, [x28, #0x8]
1006961ac:     	ldr	x8, [x8, #0x30]
1006961b0:     	mov	x0, x28
1006961b4:     	blr	x8
1006961b8:     	b	0x100695f0c <_impl_backend$services$canvas_collaboration$discussions$$$function__4_graph_activity+0x11c4>
1006961bc:     	ldr	q0, [x25, #0x60]
1006961c0:     	stur	q0, [x29, #-0xc0]
1006961c4:     	ldr	x8, [x25, #0x70]
1006961c8:     	stur	x8, [x29, #-0xb0]
1006961cc:     	stp	xzr, xzr, [x25, #0x68]
1006961d0:     	stur	xzr, [x25, #0x60]
1006961d4:     	ldr	x8, [x0]
1006961d8:     	subs	x8, x8, #0x1
1006961dc:     	str	x8, [x0]
1006961e0:     	b.ne	0x100695f40 <_impl_backend$services$canvas_collaboration$discussions$$$function__4_graph_activity+0x11f8>
1006961e4:     	ldr	x8, [x0, #0x8]
1006961e8:     	ldr	x8, [x8, #0x30]
1006961ec:     	blr	x8
1006961f0:     	b	0x100695f40 <_impl_backend$services$canvas_collaboration$discussions$$$function__4_graph_activity+0x11f8>
1006961f4:     	ldr	q0, [x25, #0x60]
1006961f8:     	stur	q0, [x29, #-0xc0]
1006961fc:     	ldr	x8, [x25, #0x70]
100696200:     	stur	x8, [x29, #-0xb0]
100696204:     	stp	xzr, xzr, [x25, #0x68]
100696208:     	stur	xzr, [x25, #0x60]
10069620c:     	ldr	x8, [x23]
100696210:     	subs	x8, x8, #0x1
100696214:     	str	x8, [x23]
100696218:     	b.ne	0x100695d40 <_impl_backend$services$canvas_collaboration$discussions$$$function__4_graph_activity+0xff8>
10069621c:     	ldr	x8, [x23, #0x8]
100696220:     	ldr	x8, [x8, #0x30]
100696224:     	mov	x0, x23
100696228:     	blr	x8
10069622c:     	b	0x100695d40 <_impl_backend$services$canvas_collaboration$discussions$$$function__4_graph_activity+0xff8>
100696230:     	ldr	q0, [x25, #0x60]
100696234:     	stur	q0, [x29, #-0xc0]
100696238:     	ldr	x8, [x25, #0x70]
10069623c:     	stur	x8, [x29, #-0xb0]
100696240:     	stp	xzr, xzr, [x25, #0x68]
100696244:     	stur	xzr, [x25, #0x60]
100696248:     	mov	x19, x23
10069624c:     	b	0x100695f40 <_impl_backend$services$canvas_collaboration$discussions$$$function__4_graph_activity+0x11f8>
100696250:     	adrp	x8, 0x1025fc000 <__MergedGlobals.124+0x580>
100696254:     	ldr	x2, [x8, #0x6f8]
100696258:     	sub	x1, x29, #0xc0
10069625c:     	mov	x0, x25
100696260:     	bl	0x10240f32c <_FORMAT_UNBOUND_LOCAL_ERROR>
100696264:     	ldur	x8, [x29, #-0xc0]
100696268:     	adrp	x9, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
10069626c:     	ldr	x9, [x9, #0x388]
100696270:     	cmp	x8, x9
100696274:     	b.eq	0x100696294 <_impl_backend$services$canvas_collaboration$discussions$$$function__4_graph_activity+0x154c>
100696278:     	cbz	x8, 0x100696294 <_impl_backend$services$canvas_collaboration$discussions$$$function__4_graph_activity+0x154c>
10069627c:     	sub	x8, x29, #0xc0
100696280:     	sub	x1, x29, #0xc0
100696284:     	orr	x2, x8, #0x8
100696288:     	add	x3, x8, #0x10
10069628c:     	mov	x0, x25
100696290:     	bl	0x10240f500 <_Nuitka_Err_NormalizeException>
100696294:     	ldur	x19, [x29, #-0xb8]
100696298:     	ldr	x20, [x25, #0x140]
10069629c:     	mov	w24, #0x22              ; =34
1006962a0:     	cmp	x20, x19
1006962a4:     	b.eq	0x100696060 <_impl_backend$services$canvas_collaboration$discussions$$$function__4_graph_activity+0x1318>
1006962a8:     	cbz	x20, 0x100696060 <_impl_backend$services$canvas_collaboration$discussions$$$function__4_graph_activity+0x1318>
1006962ac:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
1006962b0:     	ldr	x8, [x8, #0x388]
1006962b4:     	cmp	x20, x8
1006962b8:     	b.eq	0x100696060 <_impl_backend$services$canvas_collaboration$discussions$$$function__4_graph_activity+0x1318>
1006962bc:     	mov	x0, x20
1006962c0:     	mov	x8, x0
1006962c4:     	ldr	x0, [x0, #0x30]
1006962c8:     	cbz	x0, 0x100696518 <_impl_backend$services$canvas_collaboration$discussions$$$function__4_graph_activity+0x17d0>
1006962cc:     	cmp	x0, x19
1006962d0:     	b.ne	0x1006962c0 <_impl_backend$services$canvas_collaboration$discussions$$$function__4_graph_activity+0x1578>
1006962d4:     	b	0x1006964f8 <_impl_backend$services$canvas_collaboration$discussions$$$function__4_graph_activity+0x17b0>
1006962d8:     	adrp	x8, 0x1025fc000 <__MergedGlobals.124+0x580>
1006962dc:     	ldr	x2, [x8, #0x700]
1006962e0:     	sub	x1, x29, #0xc0
1006962e4:     	mov	x0, x25
1006962e8:     	bl	0x10240f32c <_FORMAT_UNBOUND_LOCAL_ERROR>
1006962ec:     	ldur	x8, [x29, #-0xc0]
1006962f0:     	adrp	x9, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
1006962f4:     	ldr	x9, [x9, #0x388]
1006962f8:     	cmp	x8, x9
1006962fc:     	b.eq	0x10069631c <_impl_backend$services$canvas_collaboration$discussions$$$function__4_graph_activity+0x15d4>
100696300:     	cbz	x8, 0x10069631c <_impl_backend$services$canvas_collaboration$discussions$$$function__4_graph_activity+0x15d4>
100696304:     	sub	x8, x29, #0xc0
100696308:     	sub	x1, x29, #0xc0
10069630c:     	orr	x2, x8, #0x8
100696310:     	add	x3, x8, #0x10
100696314:     	mov	x0, x25
100696318:     	bl	0x10240f500 <_Nuitka_Err_NormalizeException>
10069631c:     	ldur	x19, [x29, #-0xb8]
100696320:     	ldr	x20, [x25, #0x140]
100696324:     	mov	w24, #0x22              ; =34
100696328:     	cmp	x20, x19
10069632c:     	b.eq	0x100696060 <_impl_backend$services$canvas_collaboration$discussions$$$function__4_graph_activity+0x1318>
100696330:     	cbz	x20, 0x100696060 <_impl_backend$services$canvas_collaboration$discussions$$$function__4_graph_activity+0x1318>
100696334:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100696338:     	ldr	x8, [x8, #0x388]
10069633c:     	cmp	x20, x8
100696340:     	b.eq	0x100696060 <_impl_backend$services$canvas_collaboration$discussions$$$function__4_graph_activity+0x1318>
100696344:     	mov	x0, x20
100696348:     	mov	x8, x0
10069634c:     	ldr	x0, [x0, #0x30]
100696350:     	cbz	x0, 0x100696518 <_impl_backend$services$canvas_collaboration$discussions$$$function__4_graph_activity+0x17d0>
100696354:     	cmp	x0, x19
100696358:     	b.ne	0x100696348 <_impl_backend$services$canvas_collaboration$discussions$$$function__4_graph_activity+0x1600>
10069635c:     	b	0x1006964f8 <_impl_backend$services$canvas_collaboration$discussions$$$function__4_graph_activity+0x17b0>
100696360:     	adrp	x8, 0x1025fc000 <__MergedGlobals.124+0x580>
100696364:     	ldr	x2, [x8, #0x708]
100696368:     	sub	x1, x29, #0xc0
10069636c:     	mov	x0, x25
100696370:     	bl	0x10240f32c <_FORMAT_UNBOUND_LOCAL_ERROR>
100696374:     	ldur	x8, [x29, #-0xc0]
100696378:     	adrp	x9, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
10069637c:     	ldr	x9, [x9, #0x388]
100696380:     	cmp	x8, x9
100696384:     	b.eq	0x1006963a4 <_impl_backend$services$canvas_collaboration$discussions$$$function__4_graph_activity+0x165c>
100696388:     	cbz	x8, 0x1006963a4 <_impl_backend$services$canvas_collaboration$discussions$$$function__4_graph_activity+0x165c>
10069638c:     	sub	x8, x29, #0xc0
100696390:     	sub	x1, x29, #0xc0
100696394:     	orr	x2, x8, #0x8
100696398:     	add	x3, x8, #0x10
10069639c:     	mov	x0, x25
1006963a0:     	bl	0x10240f500 <_Nuitka_Err_NormalizeException>
1006963a4:     	ldur	x19, [x29, #-0xb8]
1006963a8:     	ldr	x20, [x25, #0x140]
1006963ac:     	mov	w24, #0x22              ; =34
1006963b0:     	cmp	x20, x19
1006963b4:     	b.eq	0x100696060 <_impl_backend$services$canvas_collaboration$discussions$$$function__4_graph_activity+0x1318>
1006963b8:     	cbz	x20, 0x100696060 <_impl_backend$services$canvas_collaboration$discussions$$$function__4_graph_activity+0x1318>
1006963bc:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
1006963c0:     	ldr	x8, [x8, #0x388]
1006963c4:     	cmp	x20, x8
1006963c8:     	b.eq	0x100696060 <_impl_backend$services$canvas_collaboration$discussions$$$function__4_graph_activity+0x1318>
1006963cc:     	mov	x0, x20
1006963d0:     	mov	x8, x0
1006963d4:     	ldr	x0, [x0, #0x30]
1006963d8:     	cbz	x0, 0x100696518 <_impl_backend$services$canvas_collaboration$discussions$$$function__4_graph_activity+0x17d0>
1006963dc:     	cmp	x0, x19
1006963e0:     	b.ne	0x1006963d0 <_impl_backend$services$canvas_collaboration$discussions$$$function__4_graph_activity+0x1688>
1006963e4:     	b	0x1006964f8 <_impl_backend$services$canvas_collaboration$discussions$$$function__4_graph_activity+0x17b0>
1006963e8:     	adrp	x8, 0x1025d0000 <_Nuitka_Loader_Type+0x30>
1006963ec:     	add	x8, x8, #0xf78
1006963f0:     	ldr	x2, [x8, #0x168]
1006963f4:     	sub	x1, x29, #0xc0
1006963f8:     	mov	x0, x25
1006963fc:     	bl	0x10240f32c <_FORMAT_UNBOUND_LOCAL_ERROR>
100696400:     	ldur	x8, [x29, #-0xc0]
100696404:     	adrp	x9, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100696408:     	ldr	x9, [x9, #0x388]
10069640c:     	cmp	x8, x9
100696410:     	b.eq	0x100696430 <_impl_backend$services$canvas_collaboration$discussions$$$function__4_graph_activity+0x16e8>
100696414:     	cbz	x8, 0x100696430 <_impl_backend$services$canvas_collaboration$discussions$$$function__4_graph_activity+0x16e8>
100696418:     	sub	x8, x29, #0xc0
10069641c:     	sub	x1, x29, #0xc0
100696420:     	orr	x2, x8, #0x8
100696424:     	add	x3, x8, #0x10
100696428:     	mov	x0, x25
10069642c:     	bl	0x10240f500 <_Nuitka_Err_NormalizeException>
100696430:     	ldur	x19, [x29, #-0xb8]
100696434:     	ldr	x20, [x25, #0x140]
100696438:     	mov	w24, #0x22              ; =34
10069643c:     	cmp	x20, x19
100696440:     	b.eq	0x100696060 <_impl_backend$services$canvas_collaboration$discussions$$$function__4_graph_activity+0x1318>
100696444:     	cbz	x20, 0x100696060 <_impl_backend$services$canvas_collaboration$discussions$$$function__4_graph_activity+0x1318>
100696448:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
10069644c:     	ldr	x8, [x8, #0x388]
100696450:     	cmp	x20, x8
100696454:     	b.eq	0x100696060 <_impl_backend$services$canvas_collaboration$discussions$$$function__4_graph_activity+0x1318>
100696458:     	mov	x0, x20
10069645c:     	mov	x8, x0
100696460:     	ldr	x0, [x0, #0x30]
100696464:     	cbz	x0, 0x100696518 <_impl_backend$services$canvas_collaboration$discussions$$$function__4_graph_activity+0x17d0>
100696468:     	cmp	x0, x19
10069646c:     	b.ne	0x10069645c <_impl_backend$services$canvas_collaboration$discussions$$$function__4_graph_activity+0x1714>
100696470:     	b	0x1006964f8 <_impl_backend$services$canvas_collaboration$discussions$$$function__4_graph_activity+0x17b0>
100696474:     	adrp	x8, 0x1025fc000 <__MergedGlobals.124+0x580>
100696478:     	ldr	x2, [x8, #0x710]
10069647c:     	sub	x1, x29, #0xc0
100696480:     	mov	x0, x25
100696484:     	bl	0x10240f32c <_FORMAT_UNBOUND_LOCAL_ERROR>
100696488:     	ldur	x8, [x29, #-0xc0]
10069648c:     	adrp	x9, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100696490:     	ldr	x9, [x9, #0x388]
100696494:     	cmp	x8, x9
100696498:     	b.eq	0x1006964b8 <_impl_backend$services$canvas_collaboration$discussions$$$function__4_graph_activity+0x1770>
10069649c:     	cbz	x8, 0x1006964b8 <_impl_backend$services$canvas_collaboration$discussions$$$function__4_graph_activity+0x1770>
1006964a0:     	sub	x8, x29, #0xc0
1006964a4:     	sub	x1, x29, #0xc0
1006964a8:     	orr	x2, x8, #0x8
1006964ac:     	add	x3, x8, #0x10
1006964b0:     	mov	x0, x25
1006964b4:     	bl	0x10240f500 <_Nuitka_Err_NormalizeException>
1006964b8:     	ldur	x19, [x29, #-0xb8]
1006964bc:     	ldr	x20, [x25, #0x140]
1006964c0:     	mov	w24, #0x22              ; =34
1006964c4:     	cmp	x20, x19
1006964c8:     	b.eq	0x100696060 <_impl_backend$services$canvas_collaboration$discussions$$$function__4_graph_activity+0x1318>
1006964cc:     	cbz	x20, 0x100696060 <_impl_backend$services$canvas_collaboration$discussions$$$function__4_graph_activity+0x1318>
1006964d0:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
1006964d4:     	ldr	x8, [x8, #0x388]
1006964d8:     	cmp	x20, x8
1006964dc:     	b.eq	0x100696060 <_impl_backend$services$canvas_collaboration$discussions$$$function__4_graph_activity+0x1318>
1006964e0:     	mov	x0, x20
1006964e4:     	mov	x8, x0
1006964e8:     	ldr	x0, [x0, #0x30]
1006964ec:     	cbz	x0, 0x100696518 <_impl_backend$services$canvas_collaboration$discussions$$$function__4_graph_activity+0x17d0>
1006964f0:     	cmp	x0, x19
1006964f4:     	b.ne	0x1006964e4 <_impl_backend$services$canvas_collaboration$discussions$$$function__4_graph_activity+0x179c>
1006964f8:     	str	xzr, [x8, #0x30]
1006964fc:     	ldr	x8, [x0]
100696500:     	subs	x8, x8, #0x1
100696504:     	str	x8, [x0]
100696508:     	b.ne	0x100696518 <_impl_backend$services$canvas_collaboration$discussions$$$function__4_graph_activity+0x17d0>
10069650c:     	ldr	x8, [x0, #0x8]
100696510:     	ldr	x8, [x8, #0x30]
100696514:     	blr	x8
100696518:     	ldr	x8, [x20]
10069651c:     	add	x8, x8, #0x1
100696520:     	str	x8, [x20]
100696524:     	ldr	x0, [x19, #0x30]
100696528:     	str	x20, [x19, #0x30]
10069652c:     	cbz	x0, 0x100696540 <_impl_backend$services$canvas_collaboration$discussions$$$function__4_graph_activity+0x17f8>
100696530:     	ldr	x8, [x0]
100696534:     	subs	x8, x8, #0x1
100696538:     	str	x8, [x0]
10069653c:     	b.eq	0x100696590 <_impl_backend$services$canvas_collaboration$discussions$$$function__4_graph_activity+0x1848>
100696540:     	mov	w24, #0x22              ; =34
100696544:     	b	0x100696060 <_impl_backend$services$canvas_collaboration$discussions$$$function__4_graph_activity+0x1318>
100696548:     	ldr	q0, [x25, #0x60]
10069654c:     	stur	q0, [x29, #-0xc0]
100696550:     	ldr	x8, [x25, #0x70]
100696554:     	stur	x8, [x29, #-0xb0]
100696558:     	stp	xzr, xzr, [x25, #0x68]
10069655c:     	stur	xzr, [x25, #0x60]
100696560:     	mov	w24, #0x22              ; =34
100696564:     	b	0x100696060 <_impl_backend$services$canvas_collaboration$discussions$$$function__4_graph_activity+0x1318>
100696568:     	str	xzr, [x25, #0x90]
10069656c:     	mov	x0, x25
100696570:     	bl	0x100693644 <_SET_CURRENT_EXCEPTION_TYPE0>
100696574:     	ldr	x8, [x25, #0x60]
100696578:     	stur	x8, [x29, #-0xc0]
10069657c:     	ldur	q0, [x25, #0x68]
100696580:     	stur	q0, [x29, #-0xb8]
100696584:     	stp	xzr, xzr, [x25, #0x60]
100696588:     	stur	xzr, [x25, #0x70]
10069658c:     	b	0x100695f40 <_impl_backend$services$canvas_collaboration$discussions$$$function__4_graph_activity+0x11f8>
100696590:     	ldr	x8, [x0, #0x8]
100696594:     	ldr	x8, [x8, #0x30]
100696598:     	blr	x8
10069659c:     	mov	w24, #0x22              ; =34
1006965a0:     	b	0x100696060 <_impl_backend$services$canvas_collaboration$discussions$$$function__4_graph_activity+0x1318>
1006965a4:     	mov	x0, x22
1006965a8:     	bl	0x1024945a8 <_impl_backend$services$canvas_collaboration$discussions$$$function__4_graph_activity.cold.4>
1006965ac:     	b	0x100696aa8 <_impl_backend$services$canvas_collaboration$discussions$$$function__4_graph_activity+0x1d60>
1006965b0:     	add	x0, x25, #0x60
1006965b4:     	sub	x1, x29, #0xc0
1006965b8:     	sub	x3, x29, #0xa0
1006965bc:     	mov	x2, x25
1006965c0:     	bl	0x102494538 <_impl_backend$services$canvas_collaboration$discussions$$$function__4_graph_activity.cold.3>
1006965c4:     	b	0x1006965dc <_impl_backend$services$canvas_collaboration$discussions$$$function__4_graph_activity+0x1894>
1006965c8:     	add	x0, x25, #0x60
1006965cc:     	sub	x1, x29, #0xc0
1006965d0:     	sub	x3, x29, #0xa0
1006965d4:     	mov	x2, x25
1006965d8:     	bl	0x1024944c4 <_impl_backend$services$canvas_collaboration$discussions$$$function__4_graph_activity.cold.2>
1006965dc:     	ldur	x22, [x29, #-0xa0]
1006965e0:     	ldur	q0, [x29, #-0xc0]
1006965e4:     	stur	q0, [x29, #-0xa0]
1006965e8:     	ldur	x8, [x29, #-0xb0]
1006965ec:     	stur	x8, [x29, #-0x90]
1006965f0:     	stp	xzr, xzr, [x29, #-0xb8]
1006965f4:     	stur	xzr, [x29, #-0xc0]
1006965f8:     	ldr	x8, [x24]
1006965fc:     	subs	x8, x8, #0x1
100696600:     	str	x8, [x24]
100696604:     	b.ne	0x100696618 <_impl_backend$services$canvas_collaboration$discussions$$$function__4_graph_activity+0x18d0>
100696608:     	ldr	x8, [x24, #0x8]
10069660c:     	ldr	x8, [x8, #0x30]
100696610:     	mov	x0, x24
100696614:     	blr	x8
100696618:     	ldur	q0, [x29, #-0xa0]
10069661c:     	str	q0, [sp, #0xe0]
100696620:     	ldur	x8, [x29, #-0x90]
100696624:     	str	x8, [sp, #0xf0]
100696628:     	stp	xzr, xzr, [x29, #-0xb8]
10069662c:     	stur	xzr, [x29, #-0xc0]
100696630:     	cbz	x21, 0x100696654 <_impl_backend$services$canvas_collaboration$discussions$$$function__4_graph_activity+0x190c>
100696634:     	ldr	x8, [x21]
100696638:     	subs	x8, x8, #0x1
10069663c:     	str	x8, [x21]
100696640:     	b.ne	0x100696654 <_impl_backend$services$canvas_collaboration$discussions$$$function__4_graph_activity+0x190c>
100696644:     	ldr	x8, [x21, #0x8]
100696648:     	ldr	x8, [x8, #0x30]
10069664c:     	mov	x0, x21
100696650:     	blr	x8
100696654:     	cbz	x22, 0x100696678 <_impl_backend$services$canvas_collaboration$discussions$$$function__4_graph_activity+0x1930>
100696658:     	ldr	x8, [x22]
10069665c:     	subs	x8, x8, #0x1
100696660:     	str	x8, [x22]
100696664:     	b.ne	0x100696678 <_impl_backend$services$canvas_collaboration$discussions$$$function__4_graph_activity+0x1930>
100696668:     	ldr	x8, [x22, #0x8]
10069666c:     	ldr	x8, [x8, #0x30]
100696670:     	mov	x0, x22
100696674:     	blr	x8
100696678:     	ldr	q0, [sp, #0xe0]
10069667c:     	str	q0, [sp, #0xc0]
100696680:     	ldr	x8, [sp, #0xf0]
100696684:     	str	x8, [sp, #0xd0]
100696688:     	stp	xzr, xzr, [x29, #-0xb8]
10069668c:     	stur	xzr, [x29, #-0xc0]
100696690:     	mov	w24, #0x1d              ; =29
100696694:     	ldr	x21, [sp, #0x80]
100696698:     	ldr	x0, [sp, #0x58]
10069669c:     	ldr	x8, [x0]
1006966a0:     	subs	x8, x8, #0x1
1006966a4:     	str	x8, [x0]
1006966a8:     	b.ne	0x1006960a0 <_impl_backend$services$canvas_collaboration$discussions$$$function__4_graph_activity+0x1358>
1006966ac:     	ldr	x8, [x0, #0x8]
1006966b0:     	ldr	x8, [x8, #0x30]
1006966b4:     	blr	x8
1006966b8:     	ldr	x8, [x21]
1006966bc:     	subs	x8, x8, #0x1
1006966c0:     	str	x8, [x21]
1006966c4:     	b.ne	0x1006960b0 <_impl_backend$services$canvas_collaboration$discussions$$$function__4_graph_activity+0x1368>
1006966c8:     	ldr	x8, [x21, #0x8]
1006966cc:     	ldr	x8, [x8, #0x30]
1006966d0:     	mov	x0, x21
1006966d4:     	blr	x8
1006966d8:     	ldr	q0, [sp, #0xc0]
1006966dc:     	stur	q0, [x29, #-0xc0]
1006966e0:     	ldr	x21, [sp, #0xd0]
1006966e4:     	stur	x21, [x29, #-0xb0]
1006966e8:     	cbnz	x21, 0x1006960c4 <_impl_backend$services$canvas_collaboration$discussions$$$function__4_graph_activity+0x137c>
1006966ec:     	mov	x0, x27
1006966f0:     	mov	x1, x24
1006966f4:     	bl	0x102443930 <_MAKE_TRACEBACK>
1006966f8:     	ldur	x8, [x29, #-0xb0]
1006966fc:     	cbz	x8, 0x100696728 <_impl_backend$services$canvas_collaboration$discussions$$$function__4_graph_activity+0x19e0>
100696700:     	ldr	x9, [x8]
100696704:     	subs	x9, x9, #0x1
100696708:     	str	x9, [x8]
10069670c:     	b.ne	0x100696728 <_impl_backend$services$canvas_collaboration$discussions$$$function__4_graph_activity+0x19e0>
100696710:     	ldr	x9, [x8, #0x8]
100696714:     	ldr	x9, [x9, #0x30]
100696718:     	mov	x21, x0
10069671c:     	mov	x0, x8
100696720:     	blr	x9
100696724:     	mov	x0, x21
100696728:     	stur	x0, [x29, #-0xb0]
10069672c:     	ldr	x8, [sp, #0x98]
100696730:     	stp	x19, x8, [sp, #0x38]
100696734:     	stp	x26, x20, [sp, #0x28]
100696738:     	ldp	x9, x10, [sp, #0x70]
10069673c:     	stp	x9, x28, [sp, #0x18]
100696740:     	adrp	x1, 0x102599000 <dyld_stub_binder+0x102599000>
100696744:     	add	x1, x1, #0xba9
100696748:     	ldp	x9, x8, [sp, #0x88]
10069674c:     	stp	x9, x10, [sp, #0x8]
100696750:     	str	x8, [sp]
100696754:     	mov	x0, x27
100696758:     	bl	0x102408294 <_Nuitka_Frame_AttachLocals>
10069675c:     	adrp	x21, 0x1025fc000 <__MergedGlobals.124+0x580>
100696760:     	ldr	x0, [x21, #0x5b0]
100696764:     	cmp	x27, x0
100696768:     	b.ne	0x10069678c <_impl_backend$services$canvas_collaboration$discussions$$$function__4_graph_activity+0x1a44>
10069676c:     	ldr	x8, [x0]
100696770:     	subs	x8, x8, #0x1
100696774:     	str	x8, [x0]
100696778:     	b.ne	0x100696788 <_impl_backend$services$canvas_collaboration$discussions$$$function__4_graph_activity+0x1a40>
10069677c:     	ldr	x8, [x0, #0x8]
100696780:     	ldr	x8, [x8, #0x30]
100696784:     	blr	x8
100696788:     	str	xzr, [x21, #0x5b0]
10069678c:     	ldr	x8, [x25, #0x38]
100696790:     	ldr	x9, [x8, #0x8]
100696794:     	ldp	x21, x9, [x9, #0x28]
100696798:     	str	x9, [x8, #0x8]
10069679c:     	mov	w8, #-0x1               ; =-1
1006967a0:     	str	w8, [x21, #0x40]
1006967a4:     	ldr	x0, [x21, #0x10]
1006967a8:     	cbz	x0, 0x1006967c0 <_impl_backend$services$canvas_collaboration$discussions$$$function__4_graph_activity+0x1a78>
1006967ac:     	str	xzr, [x21, #0x10]
1006967b0:     	ldr	x8, [x0]
1006967b4:     	subs	x8, x8, #0x1
1006967b8:     	str	x8, [x0]
1006967bc:     	b.eq	0x100696a5c <_impl_backend$services$canvas_collaboration$discussions$$$function__4_graph_activity+0x1d14>
1006967c0:     	ldr	x8, [x21]
1006967c4:     	subs	x8, x8, #0x1
1006967c8:     	str	x8, [x21]
1006967cc:     	ldp	x22, x23, [sp, #0x88]
1006967d0:     	b.ne	0x1006967e4 <_impl_backend$services$canvas_collaboration$discussions$$$function__4_graph_activity+0x1a9c>
1006967d4:     	ldr	x8, [x21, #0x8]
1006967d8:     	ldr	x8, [x8, #0x30]
1006967dc:     	mov	x0, x21
1006967e0:     	blr	x8
1006967e4:     	str	xzr, [x21, #0x88]
1006967e8:     	ldur	q0, [x29, #-0xc0]
1006967ec:     	str	q0, [sp, #0xa0]
1006967f0:     	ldur	x8, [x29, #-0xb0]
1006967f4:     	str	x8, [sp, #0xb0]
1006967f8:     	stp	xzr, xzr, [x29, #-0xc0]
1006967fc:     	stur	xzr, [x29, #-0xb0]
100696800:     	cbz	x20, 0x100696824 <_impl_backend$services$canvas_collaboration$discussions$$$function__4_graph_activity+0x1adc>
100696804:     	ldr	x8, [x20]
100696808:     	subs	x8, x8, #0x1
10069680c:     	str	x8, [x20]
100696810:     	b.ne	0x100696824 <_impl_backend$services$canvas_collaboration$discussions$$$function__4_graph_activity+0x1adc>
100696814:     	ldr	x8, [x20, #0x8]
100696818:     	ldr	x8, [x8, #0x30]
10069681c:     	mov	x0, x20
100696820:     	blr	x8
100696824:     	cbz	x19, 0x100696848 <_impl_backend$services$canvas_collaboration$discussions$$$function__4_graph_activity+0x1b00>
100696828:     	ldr	x8, [x19]
10069682c:     	subs	x8, x8, #0x1
100696830:     	str	x8, [x19]
100696834:     	b.ne	0x100696848 <_impl_backend$services$canvas_collaboration$discussions$$$function__4_graph_activity+0x1b00>
100696838:     	ldr	x8, [x19, #0x8]
10069683c:     	ldr	x8, [x8, #0x30]
100696840:     	mov	x0, x19
100696844:     	blr	x8
100696848:     	ldr	x20, [sp, #0x78]
10069684c:     	ldr	x0, [sp, #0x98]
100696850:     	cbz	x0, 0x100696870 <_impl_backend$services$canvas_collaboration$discussions$$$function__4_graph_activity+0x1b28>
100696854:     	ldr	x8, [x0]
100696858:     	subs	x8, x8, #0x1
10069685c:     	str	x8, [x0]
100696860:     	b.ne	0x100696870 <_impl_backend$services$canvas_collaboration$discussions$$$function__4_graph_activity+0x1b28>
100696864:     	ldr	x8, [x0, #0x8]
100696868:     	ldr	x8, [x8, #0x30]
10069686c:     	blr	x8
100696870:     	ldr	q0, [sp, #0xa0]
100696874:     	stur	q0, [x29, #-0xc0]
100696878:     	ldr	x8, [sp, #0xb0]
10069687c:     	stur	x8, [x29, #-0xb0]
100696880:     	ldr	x8, [x23]
100696884:     	subs	x8, x8, #0x1
100696888:     	str	x8, [x23]
10069688c:     	ldr	x19, [sp, #0x70]
100696890:     	b.eq	0x1006969a8 <_impl_backend$services$canvas_collaboration$discussions$$$function__4_graph_activity+0x1c60>
100696894:     	ldr	x8, [x22]
100696898:     	subs	x8, x8, #0x1
10069689c:     	str	x8, [x22]
1006968a0:     	b.eq	0x1006969c8 <_impl_backend$services$canvas_collaboration$discussions$$$function__4_graph_activity+0x1c80>
1006968a4:     	ldr	x8, [x20]
1006968a8:     	subs	x8, x8, #0x1
1006968ac:     	str	x8, [x20]
1006968b0:     	b.eq	0x1006969e8 <_impl_backend$services$canvas_collaboration$discussions$$$function__4_graph_activity+0x1ca0>
1006968b4:     	ldr	x8, [x19]
1006968b8:     	subs	x8, x8, #0x1
1006968bc:     	str	x8, [x19]
1006968c0:     	b.eq	0x100696a08 <_impl_backend$services$canvas_collaboration$discussions$$$function__4_graph_activity+0x1cc0>
1006968c4:     	ldr	x8, [x28]
1006968c8:     	subs	x8, x8, #0x1
1006968cc:     	str	x8, [x28]
1006968d0:     	b.eq	0x100696a28 <_impl_backend$services$canvas_collaboration$discussions$$$function__4_graph_activity+0x1ce0>
1006968d4:     	ldr	x8, [x26]
1006968d8:     	subs	x8, x8, #0x1
1006968dc:     	str	x8, [x26]
1006968e0:     	b.eq	0x100696a48 <_impl_backend$services$canvas_collaboration$discussions$$$function__4_graph_activity+0x1d00>
1006968e4:     	ldur	x8, [x29, #-0xb0]
1006968e8:     	ldp	x0, x19, [x25, #0x60]
1006968ec:     	ldr	x26, [x25, #0x70]
1006968f0:     	ldur	q0, [x29, #-0xc0]
1006968f4:     	str	q0, [x25, #0x60]
1006968f8:     	str	x8, [x25, #0x70]
1006968fc:     	cbz	x0, 0x10069691c <_impl_backend$services$canvas_collaboration$discussions$$$function__4_graph_activity+0x1bd4>
100696900:     	ldr	x8, [x0]
100696904:     	subs	x8, x8, #0x1
100696908:     	str	x8, [x0]
10069690c:     	b.ne	0x10069691c <_impl_backend$services$canvas_collaboration$discussions$$$function__4_graph_activity+0x1bd4>
100696910:     	ldr	x8, [x0, #0x8]
100696914:     	ldr	x8, [x8, #0x30]
100696918:     	blr	x8
10069691c:     	cbz	x19, 0x100696940 <_impl_backend$services$canvas_collaboration$discussions$$$function__4_graph_activity+0x1bf8>
100696920:     	ldr	x8, [x19]
100696924:     	subs	x8, x8, #0x1
100696928:     	str	x8, [x19]
10069692c:     	b.ne	0x100696940 <_impl_backend$services$canvas_collaboration$discussions$$$function__4_graph_activity+0x1bf8>
100696930:     	ldr	x8, [x19, #0x8]
100696934:     	ldr	x8, [x8, #0x30]
100696938:     	mov	x0, x19
10069693c:     	blr	x8
100696940:     	mov	x0, #0x0                ; =0
100696944:     	cbz	x26, 0x100696970 <_impl_backend$services$canvas_collaboration$discussions$$$function__4_graph_activity+0x1c28>
100696948:     	ldr	x8, [x26]
10069694c:     	subs	x8, x8, #0x1
100696950:     	str	x8, [x26]
100696954:     	b.ne	0x100696970 <_impl_backend$services$canvas_collaboration$discussions$$$function__4_graph_activity+0x1c28>
100696958:     	ldr	x8, [x26, #0x8]
10069695c:     	ldr	x8, [x8, #0x30]
100696960:     	mov	x19, x0
100696964:     	mov	x0, x26
100696968:     	blr	x8
10069696c:     	mov	x0, x19
100696970:     	ldur	x8, [x29, #-0x60]
100696974:     	adrp	x9, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100696978:     	ldr	x9, [x9, #0x10]
10069697c:     	ldr	x9, [x9]
100696980:     	cmp	x9, x8
100696984:     	b.ne	0x100696aec <_impl_backend$services$canvas_collaboration$discussions$$$function__4_graph_activity+0x1da4>
100696988:     	ldp	x29, x30, [sp, #0x1c0]
10069698c:     	ldp	x20, x19, [sp, #0x1b0]
100696990:     	ldp	x22, x21, [sp, #0x1a0]
100696994:     	ldp	x24, x23, [sp, #0x190]
100696998:     	ldp	x26, x25, [sp, #0x180]
10069699c:     	ldp	x28, x27, [sp, #0x170]
1006969a0:     	add	sp, sp, #0x1d0
1006969a4:     	ret
1006969a8:     	ldr	x8, [x23, #0x8]
1006969ac:     	ldr	x8, [x8, #0x30]
1006969b0:     	mov	x0, x23
1006969b4:     	blr	x8
1006969b8:     	ldr	x8, [x22]
1006969bc:     	subs	x8, x8, #0x1
1006969c0:     	str	x8, [x22]
1006969c4:     	b.ne	0x1006968a4 <_impl_backend$services$canvas_collaboration$discussions$$$function__4_graph_activity+0x1b5c>
1006969c8:     	ldr	x8, [x22, #0x8]
1006969cc:     	ldr	x8, [x8, #0x30]
1006969d0:     	mov	x0, x22
1006969d4:     	blr	x8
1006969d8:     	ldr	x8, [x20]
1006969dc:     	subs	x8, x8, #0x1
1006969e0:     	str	x8, [x20]
1006969e4:     	b.ne	0x1006968b4 <_impl_backend$services$canvas_collaboration$discussions$$$function__4_graph_activity+0x1b6c>
1006969e8:     	ldr	x8, [x20, #0x8]
1006969ec:     	ldr	x8, [x8, #0x30]
1006969f0:     	mov	x0, x20
1006969f4:     	blr	x8
1006969f8:     	ldr	x8, [x19]
1006969fc:     	subs	x8, x8, #0x1
100696a00:     	str	x8, [x19]
100696a04:     	b.ne	0x1006968c4 <_impl_backend$services$canvas_collaboration$discussions$$$function__4_graph_activity+0x1b7c>
100696a08:     	ldr	x8, [x19, #0x8]
100696a0c:     	ldr	x8, [x8, #0x30]
100696a10:     	mov	x0, x19
100696a14:     	blr	x8
100696a18:     	ldr	x8, [x28]
100696a1c:     	subs	x8, x8, #0x1
100696a20:     	str	x8, [x28]
100696a24:     	b.ne	0x1006968d4 <_impl_backend$services$canvas_collaboration$discussions$$$function__4_graph_activity+0x1b8c>
100696a28:     	ldr	x8, [x28, #0x8]
100696a2c:     	ldr	x8, [x8, #0x30]
100696a30:     	mov	x0, x28
100696a34:     	blr	x8
100696a38:     	ldr	x8, [x26]
100696a3c:     	subs	x8, x8, #0x1
100696a40:     	str	x8, [x26]
100696a44:     	b.ne	0x1006968e4 <_impl_backend$services$canvas_collaboration$discussions$$$function__4_graph_activity+0x1b9c>
100696a48:     	ldr	x8, [x26, #0x8]
100696a4c:     	ldr	x8, [x8, #0x30]
100696a50:     	mov	x0, x26
100696a54:     	blr	x8
100696a58:     	b	0x1006968e4 <_impl_backend$services$canvas_collaboration$discussions$$$function__4_graph_activity+0x1b9c>
100696a5c:     	ldr	x8, [x0, #0x8]
100696a60:     	ldr	x8, [x8, #0x30]
100696a64:     	blr	x8
100696a68:     	ldr	x8, [x21]
100696a6c:     	subs	x8, x8, #0x1
100696a70:     	str	x8, [x21]
100696a74:     	ldp	x22, x23, [sp, #0x88]
100696a78:     	b.ne	0x1006967e4 <_impl_backend$services$canvas_collaboration$discussions$$$function__4_graph_activity+0x1a9c>
100696a7c:     	b	0x1006967d4 <_impl_backend$services$canvas_collaboration$discussions$$$function__4_graph_activity+0x1a8c>
100696a80:     	ldr	q0, [x25, #0x60]
100696a84:     	stur	q0, [x29, #-0xc0]
100696a88:     	ldr	x8, [x25, #0x70]
100696a8c:     	stur	x8, [x29, #-0xb0]
100696a90:     	stp	xzr, xzr, [x25, #0x68]
100696a94:     	stur	xzr, [x25, #0x60]
100696a98:     	mov	w24, #0x21              ; =33
100696a9c:     	b	0x100696060 <_impl_backend$services$canvas_collaboration$discussions$$$function__4_graph_activity+0x1318>
100696aa0:     	mov	x0, x24
100696aa4:     	bl	0x102494474 <_impl_backend$services$canvas_collaboration$discussions$$$function__4_graph_activity.cold.1>
100696aa8:     	ldr	q0, [x25, #0x60]
100696aac:     	stur	q0, [x29, #-0xc0]
100696ab0:     	ldr	x8, [x25, #0x70]
100696ab4:     	stur	x8, [x29, #-0xb0]
100696ab8:     	stp	xzr, xzr, [x25, #0x68]
100696abc:     	stur	xzr, [x25, #0x60]
100696ac0:     	str	x8, [sp, #0xf0]
100696ac4:     	ldur	q0, [x29, #-0xc0]
100696ac8:     	str	q0, [sp, #0xe0]
100696acc:     	b	0x100696678 <_impl_backend$services$canvas_collaboration$discussions$$$function__4_graph_activity+0x1930>
100696ad0:     	adrp	x8, 0x1025fc000 <__MergedGlobals.124+0x580>
100696ad4:     	ldr	x2, [x8, #0x6f0]
100696ad8:     	sub	x1, x29, #0xc0
100696adc:     	mov	x0, x25
100696ae0:     	bl	0x10256ea78 <_RAISE_CURRENT_EXCEPTION_NAME_ERROR>
100696ae4:     	mov	w24, #0x22              ; =34
100696ae8:     	b	0x100696060 <_impl_backend$services$canvas_collaboration$discussions$$$function__4_graph_activity+0x1318>
100696aec:     	bl	0x1025930f0 <dyld_stub_binder+0x1025930f0>

0000000100696f08 <_impl_backend$services$canvas_collaboration$discussions$$$function__4_graph_activity$$$function__1_lambda>:
100696f08:     	sub	sp, sp, #0x60
100696f0c:     	stp	x24, x23, [sp, #0x20]
100696f10:     	stp	x22, x21, [sp, #0x30]
100696f14:     	stp	x20, x19, [sp, #0x40]
100696f18:     	stp	x29, x30, [sp, #0x50]
100696f1c:     	add	x29, sp, #0x50
100696f20:     	mov	x20, x0
100696f24:     	ldr	x19, [x2]
100696f28:     	adrp	x24, 0x1025fc000 <__MergedGlobals.124+0x580>
100696f2c:     	ldr	x21, [x24, #0x5b8]
100696f30:     	cbz	x21, 0x100696f70 <_impl_backend$services$canvas_collaboration$discussions$$$function__4_graph_activity$$$function__1_lambda+0x68>
100696f34:     	ldr	x8, [x21]
100696f38:     	cmp	x8, #0x2
100696f3c:     	b.lt	0x100696f4c <_impl_backend$services$canvas_collaboration$discussions$$$function__4_graph_activity$$$function__1_lambda+0x44>
100696f40:     	sub	x8, x8, #0x1
100696f44:     	str	x8, [x21]
100696f48:     	b	0x100696f70 <_impl_backend$services$canvas_collaboration$discussions$$$function__4_graph_activity$$$function__1_lambda+0x68>
100696f4c:     	ldr	x9, [x21, #0x10]
100696f50:     	cbz	x9, 0x100696f98 <_impl_backend$services$canvas_collaboration$discussions$$$function__4_graph_activity$$$function__1_lambda+0x90>
100696f54:     	subs	x8, x8, #0x1
100696f58:     	str	x8, [x21]
100696f5c:     	b.ne	0x100696f70 <_impl_backend$services$canvas_collaboration$discussions$$$function__4_graph_activity$$$function__1_lambda+0x68>
100696f60:     	ldr	x8, [x21, #0x8]
100696f64:     	ldr	x8, [x8, #0x30]
100696f68:     	mov	x0, x21
100696f6c:     	blr	x8
100696f70:     	adrp	x22, 0x1025fc000 <__MergedGlobals.124+0x580>
100696f74:     	add	x22, x22, #0x550
100696f78:     	ldr	x1, [x22]
100696f7c:     	adrp	x8, 0x1025d1000 <_global_constants+0x88>
100696f80:     	ldr	x2, [x8, #0x920]
100696f84:     	mov	x0, x20
100696f88:     	mov	w3, #0x8                ; =8
100696f8c:     	bl	0x102407d40 <_MAKE_FUNCTION_FRAME>
100696f90:     	mov	x21, x0
100696f94:     	str	x0, [x22, #0x68]
100696f98:     	ldr	x9, [x20, #0x38]
100696f9c:     	add	x10, x21, #0x58
100696fa0:     	ldr	x8, [x9, #0x8]
100696fa4:     	str	x8, [x21, #0x88]
100696fa8:     	str	x10, [x9, #0x8]
100696fac:     	cbz	x8, 0x100696ff8 <_impl_backend$services$canvas_collaboration$discussions$$$function__4_graph_activity$$$function__1_lambda+0xf0>
100696fb0:     	ldrb	w9, [x8, #0x45]
100696fb4:     	cmp	w9, #0x1
100696fb8:     	b.eq	0x100696fd8 <_impl_backend$services$canvas_collaboration$discussions$$$function__4_graph_activity$$$function__1_lambda+0xd0>
100696fbc:     	ldr	x9, [x8, #0x38]
100696fc0:     	ldr	x10, [x8, #0x20]
100696fc4:     	ldrsw	x11, [x10, #0xa8]
100696fc8:     	add	x10, x10, x11, lsl #1
100696fcc:     	add	x10, x10, #0xb8
100696fd0:     	cmp	x9, x10
100696fd4:     	b.lo	0x100696ff8 <_impl_backend$services$canvas_collaboration$discussions$$$function__4_graph_activity$$$function__1_lambda+0xf0>
100696fd8:     	ldr	x9, [x21, #0x80]
100696fdc:     	cbz	x9, 0x100696ff8 <_impl_backend$services$canvas_collaboration$discussions$$$function__4_graph_activity$$$function__1_lambda+0xf0>
100696fe0:     	ldr	x8, [x8, #0x28]
100696fe4:     	str	x8, [x9, #0x10]
100696fe8:     	cbz	x8, 0x100696ff8 <_impl_backend$services$canvas_collaboration$discussions$$$function__4_graph_activity$$$function__1_lambda+0xf0>
100696fec:     	ldr	x9, [x8]
100696ff0:     	add	x9, x9, #0x1
100696ff4:     	str	x9, [x8]
100696ff8:     	str	wzr, [x21, #0x40]
100696ffc:     	ldr	x8, [x21]
100697000:     	add	x8, x8, #0x1
100697004:     	str	x8, [x21]
100697008:     	adrp	x8, 0x1025fc000 <__MergedGlobals.124+0x580>
10069700c:     	ldr	x2, [x8, #0x6d8]
100697010:     	mov	x0, x20
100697014:     	mov	x1, x19
100697018:     	bl	0x100694a20 <_LOOKUP_SUBSCRIPT>
10069701c:     	cbz	x0, 0x1006970c4 <_impl_backend$services$canvas_collaboration$discussions$$$function__4_graph_activity$$$function__1_lambda+0x1bc>
100697020:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100697024:     	ldr	x8, [x8, #0x388]
100697028:     	adrp	x9, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
10069702c:     	ldr	x9, [x9, #0x380]
100697030:     	adrp	x10, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100697034:     	ldr	x10, [x10, #0x3a0]
100697038:     	cmp	x0, x8
10069703c:     	csel	x21, x10, x9, eq
100697040:     	ldr	x8, [x0]
100697044:     	subs	x8, x8, #0x1
100697048:     	str	x8, [x0]
10069704c:     	b.ne	0x10069705c <_impl_backend$services$canvas_collaboration$discussions$$$function__4_graph_activity$$$function__1_lambda+0x154>
100697050:     	ldr	x8, [x0, #0x8]
100697054:     	ldr	x8, [x8, #0x30]
100697058:     	blr	x8
10069705c:     	ldr	x8, [x21]
100697060:     	add	x8, x8, #0x1
100697064:     	str	x8, [x21]
100697068:     	ldr	x8, [x20, #0x38]
10069706c:     	ldr	x9, [x8, #0x8]
100697070:     	ldp	x20, x9, [x9, #0x28]
100697074:     	str	x9, [x8, #0x8]
100697078:     	mov	w8, #-0x1               ; =-1
10069707c:     	str	w8, [x20, #0x40]
100697080:     	ldr	x0, [x20, #0x10]
100697084:     	cbz	x0, 0x10069709c <_impl_backend$services$canvas_collaboration$discussions$$$function__4_graph_activity$$$function__1_lambda+0x194>
100697088:     	str	xzr, [x20, #0x10]
10069708c:     	ldr	x8, [x0]
100697090:     	subs	x8, x8, #0x1
100697094:     	str	x8, [x0]
100697098:     	b.eq	0x100697118 <_impl_backend$services$canvas_collaboration$discussions$$$function__4_graph_activity$$$function__1_lambda+0x210>
10069709c:     	ldr	x8, [x20]
1006970a0:     	subs	x8, x8, #0x1
1006970a4:     	str	x8, [x20]
1006970a8:     	b.ne	0x1006970bc <_impl_backend$services$canvas_collaboration$discussions$$$function__4_graph_activity$$$function__1_lambda+0x1b4>
1006970ac:     	ldr	x8, [x20, #0x8]
1006970b0:     	ldr	x8, [x8, #0x30]
1006970b4:     	mov	x0, x20
1006970b8:     	blr	x8
1006970bc:     	str	xzr, [x20, #0x88]
1006970c0:     	b	0x1006972b4 <_impl_backend$services$canvas_collaboration$discussions$$$function__4_graph_activity$$$function__1_lambda+0x3ac>
1006970c4:     	ldr	q0, [x20, #0x60]
1006970c8:     	str	q0, [sp, #0x10]
1006970cc:     	ldr	x23, [x20, #0x70]
1006970d0:     	stp	xzr, xzr, [x20, #0x68]
1006970d4:     	str	xzr, [x20, #0x60]
1006970d8:     	cbz	x23, 0x100697138 <_impl_backend$services$canvas_collaboration$discussions$$$function__4_graph_activity$$$function__1_lambda+0x230>
1006970dc:     	ldr	x8, [x23, #0x18]
1006970e0:     	cmp	x8, x21
1006970e4:     	b.eq	0x10069714c <_impl_backend$services$canvas_collaboration$discussions$$$function__4_graph_activity$$$function__1_lambda+0x244>
1006970e8:     	mov	x0, x21
1006970ec:     	mov	w1, #0x1d               ; =29
1006970f0:     	bl	0x102443930 <_MAKE_TRACEBACK>
1006970f4:     	mov	x22, x0
1006970f8:     	str	x23, [x0, #0x10]
1006970fc:     	ldr	x8, [x23]
100697100:     	cbnz	x8, 0x100697150 <_impl_backend$services$canvas_collaboration$discussions$$$function__4_graph_activity$$$function__1_lambda+0x248>
100697104:     	ldr	x8, [x23, #0x8]
100697108:     	ldr	x8, [x8, #0x30]
10069710c:     	mov	x0, x23
100697110:     	blr	x8
100697114:     	b	0x100697150 <_impl_backend$services$canvas_collaboration$discussions$$$function__4_graph_activity$$$function__1_lambda+0x248>
100697118:     	ldr	x8, [x0, #0x8]
10069711c:     	ldr	x8, [x8, #0x30]
100697120:     	blr	x8
100697124:     	ldr	x8, [x20]
100697128:     	subs	x8, x8, #0x1
10069712c:     	str	x8, [x20]
100697130:     	b.ne	0x1006970bc <_impl_backend$services$canvas_collaboration$discussions$$$function__4_graph_activity$$$function__1_lambda+0x1b4>
100697134:     	b	0x1006970ac <_impl_backend$services$canvas_collaboration$discussions$$$function__4_graph_activity$$$function__1_lambda+0x1a4>
100697138:     	mov	x0, x21
10069713c:     	mov	w1, #0x1d               ; =29
100697140:     	bl	0x102443930 <_MAKE_TRACEBACK>
100697144:     	mov	x22, x0
100697148:     	b	0x100697150 <_impl_backend$services$canvas_collaboration$discussions$$$function__4_graph_activity$$$function__1_lambda+0x248>
10069714c:     	mov	x22, x23
100697150:     	str	x19, [sp]
100697154:     	adrp	x1, 0x102599000 <dyld_stub_binder+0x102599000>
100697158:     	add	x1, x1, #0xb26
10069715c:     	mov	x0, x21
100697160:     	bl	0x102408294 <_Nuitka_Frame_AttachLocals>
100697164:     	ldr	x0, [x24, #0x5b8]
100697168:     	cmp	x21, x0
10069716c:     	b.ne	0x100697190 <_impl_backend$services$canvas_collaboration$discussions$$$function__4_graph_activity$$$function__1_lambda+0x288>
100697170:     	ldr	x8, [x0]
100697174:     	subs	x8, x8, #0x1
100697178:     	str	x8, [x0]
10069717c:     	b.ne	0x10069718c <_impl_backend$services$canvas_collaboration$discussions$$$function__4_graph_activity$$$function__1_lambda+0x284>
100697180:     	ldr	x8, [x0, #0x8]
100697184:     	ldr	x8, [x8, #0x30]
100697188:     	blr	x8
10069718c:     	str	xzr, [x24, #0x5b8]
100697190:     	ldr	x8, [x20, #0x38]
100697194:     	ldr	x9, [x8, #0x8]
100697198:     	ldp	x21, x9, [x9, #0x28]
10069719c:     	str	x9, [x8, #0x8]
1006971a0:     	mov	w8, #-0x1               ; =-1
1006971a4:     	str	w8, [x21, #0x40]
1006971a8:     	ldr	x0, [x21, #0x10]
1006971ac:     	cbz	x0, 0x1006971c4 <_impl_backend$services$canvas_collaboration$discussions$$$function__4_graph_activity$$$function__1_lambda+0x2bc>
1006971b0:     	str	xzr, [x21, #0x10]
1006971b4:     	ldr	x8, [x0]
1006971b8:     	subs	x8, x8, #0x1
1006971bc:     	str	x8, [x0]
1006971c0:     	b.eq	0x100697204 <_impl_backend$services$canvas_collaboration$discussions$$$function__4_graph_activity$$$function__1_lambda+0x2fc>
1006971c4:     	ldr	x8, [x21]
1006971c8:     	subs	x8, x8, #0x1
1006971cc:     	str	x8, [x21]
1006971d0:     	b.eq	0x100697220 <_impl_backend$services$canvas_collaboration$discussions$$$function__4_graph_activity$$$function__1_lambda+0x318>
1006971d4:     	str	xzr, [x21, #0x88]
1006971d8:     	ldr	x8, [x19]
1006971dc:     	subs	x8, x8, #0x1
1006971e0:     	str	x8, [x19]
1006971e4:     	b.eq	0x100697244 <_impl_backend$services$canvas_collaboration$discussions$$$function__4_graph_activity$$$function__1_lambda+0x33c>
1006971e8:     	ldp	x0, x21, [x20, #0x60]
1006971ec:     	ldr	x19, [x20, #0x70]
1006971f0:     	ldr	q0, [sp, #0x10]
1006971f4:     	str	q0, [x20, #0x60]
1006971f8:     	str	x22, [x20, #0x70]
1006971fc:     	cbnz	x0, 0x10069726c <_impl_backend$services$canvas_collaboration$discussions$$$function__4_graph_activity$$$function__1_lambda+0x364>
100697200:     	b	0x100697288 <_impl_backend$services$canvas_collaboration$discussions$$$function__4_graph_activity$$$function__1_lambda+0x380>
100697204:     	ldr	x8, [x0, #0x8]
100697208:     	ldr	x8, [x8, #0x30]
10069720c:     	blr	x8
100697210:     	ldr	x8, [x21]
100697214:     	subs	x8, x8, #0x1
100697218:     	str	x8, [x21]
10069721c:     	b.ne	0x1006971d4 <_impl_backend$services$canvas_collaboration$discussions$$$function__4_graph_activity$$$function__1_lambda+0x2cc>
100697220:     	ldr	x8, [x21, #0x8]
100697224:     	ldr	x8, [x8, #0x30]
100697228:     	mov	x0, x21
10069722c:     	blr	x8
100697230:     	str	xzr, [x21, #0x88]
100697234:     	ldr	x8, [x19]
100697238:     	subs	x8, x8, #0x1
10069723c:     	str	x8, [x19]
100697240:     	b.ne	0x1006971e8 <_impl_backend$services$canvas_collaboration$discussions$$$function__4_graph_activity$$$function__1_lambda+0x2e0>
100697244:     	ldr	x8, [x19, #0x8]
100697248:     	ldr	x8, [x8, #0x30]
10069724c:     	mov	x0, x19
100697250:     	blr	x8
100697254:     	ldp	x0, x21, [x20, #0x60]
100697258:     	ldr	x19, [x20, #0x70]
10069725c:     	ldr	q0, [sp, #0x10]
100697260:     	str	q0, [x20, #0x60]
100697264:     	str	x22, [x20, #0x70]
100697268:     	cbz	x0, 0x100697288 <_impl_backend$services$canvas_collaboration$discussions$$$function__4_graph_activity$$$function__1_lambda+0x380>
10069726c:     	ldr	x8, [x0]
100697270:     	subs	x8, x8, #0x1
100697274:     	str	x8, [x0]
100697278:     	b.ne	0x100697288 <_impl_backend$services$canvas_collaboration$discussions$$$function__4_graph_activity$$$function__1_lambda+0x380>
10069727c:     	ldr	x8, [x0, #0x8]
100697280:     	ldr	x8, [x8, #0x30]
100697284:     	blr	x8
100697288:     	cbz	x21, 0x1006972ac <_impl_backend$services$canvas_collaboration$discussions$$$function__4_graph_activity$$$function__1_lambda+0x3a4>
10069728c:     	ldr	x8, [x21]
100697290:     	subs	x8, x8, #0x1
100697294:     	str	x8, [x21]
100697298:     	b.ne	0x1006972ac <_impl_backend$services$canvas_collaboration$discussions$$$function__4_graph_activity$$$function__1_lambda+0x3a4>
10069729c:     	ldr	x8, [x21, #0x8]
1006972a0:     	ldr	x8, [x8, #0x30]
1006972a4:     	mov	x0, x21
1006972a8:     	blr	x8
1006972ac:     	mov	x21, #0x0               ; =0
1006972b0:     	cbz	x19, 0x1006972d4 <_impl_backend$services$canvas_collaboration$discussions$$$function__4_graph_activity$$$function__1_lambda+0x3cc>
1006972b4:     	ldr	x8, [x19]
1006972b8:     	subs	x8, x8, #0x1
1006972bc:     	str	x8, [x19]
1006972c0:     	b.ne	0x1006972d4 <_impl_backend$services$canvas_collaboration$discussions$$$function__4_graph_activity$$$function__1_lambda+0x3cc>
1006972c4:     	ldr	x8, [x19, #0x8]
1006972c8:     	ldr	x8, [x8, #0x30]
1006972cc:     	mov	x0, x19
1006972d0:     	blr	x8
1006972d4:     	mov	x0, x21
1006972d8:     	ldp	x29, x30, [sp, #0x50]
1006972dc:     	ldp	x20, x19, [sp, #0x40]
1006972e0:     	ldp	x22, x21, [sp, #0x30]
1006972e4:     	ldp	x24, x23, [sp, #0x20]
1006972e8:     	add	sp, sp, #0x60
1006972ec:     	ret

00000001006972f0 <_impl_backend$services$canvas_collaboration$discussions$$$function__4_graph_activity$$$function__2_lambda>:
1006972f0:     	sub	sp, sp, #0x60
1006972f4:     	stp	x24, x23, [sp, #0x20]
1006972f8:     	stp	x22, x21, [sp, #0x30]
1006972fc:     	stp	x20, x19, [sp, #0x40]
100697300:     	stp	x29, x30, [sp, #0x50]
100697304:     	add	x29, sp, #0x50
100697308:     	mov	x20, x0
10069730c:     	ldr	x19, [x2]
100697310:     	adrp	x24, 0x1025fc000 <__MergedGlobals.124+0x580>
100697314:     	ldr	x21, [x24, #0x5c0]
100697318:     	cbz	x21, 0x100697358 <_impl_backend$services$canvas_collaboration$discussions$$$function__4_graph_activity$$$function__2_lambda+0x68>
10069731c:     	ldr	x8, [x21]
100697320:     	cmp	x8, #0x2
100697324:     	b.lt	0x100697334 <_impl_backend$services$canvas_collaboration$discussions$$$function__4_graph_activity$$$function__2_lambda+0x44>
100697328:     	sub	x8, x8, #0x1
10069732c:     	str	x8, [x21]
100697330:     	b	0x100697358 <_impl_backend$services$canvas_collaboration$discussions$$$function__4_graph_activity$$$function__2_lambda+0x68>
100697334:     	ldr	x9, [x21, #0x10]
100697338:     	cbz	x9, 0x100697380 <_impl_backend$services$canvas_collaboration$discussions$$$function__4_graph_activity$$$function__2_lambda+0x90>
10069733c:     	subs	x8, x8, #0x1
100697340:     	str	x8, [x21]
100697344:     	b.ne	0x100697358 <_impl_backend$services$canvas_collaboration$discussions$$$function__4_graph_activity$$$function__2_lambda+0x68>
100697348:     	ldr	x8, [x21, #0x8]
10069734c:     	ldr	x8, [x8, #0x30]
100697350:     	mov	x0, x21
100697354:     	blr	x8
100697358:     	adrp	x22, 0x1025fc000 <__MergedGlobals.124+0x580>
10069735c:     	add	x22, x22, #0x550
100697360:     	ldr	x1, [x22]
100697364:     	adrp	x8, 0x1025d1000 <_global_constants+0x88>
100697368:     	ldr	x2, [x8, #0x920]
10069736c:     	mov	x0, x20
100697370:     	mov	w3, #0x8                ; =8
100697374:     	bl	0x102407d40 <_MAKE_FUNCTION_FRAME>
100697378:     	mov	x21, x0
10069737c:     	str	x0, [x22, #0x70]
100697380:     	ldr	x9, [x20, #0x38]
100697384:     	add	x10, x21, #0x58
100697388:     	ldr	x8, [x9, #0x8]
10069738c:     	str	x8, [x21, #0x88]
100697390:     	str	x10, [x9, #0x8]
100697394:     	cbz	x8, 0x1006973e0 <_impl_backend$services$canvas_collaboration$discussions$$$function__4_graph_activity$$$function__2_lambda+0xf0>
100697398:     	ldrb	w9, [x8, #0x45]
10069739c:     	cmp	w9, #0x1
1006973a0:     	b.eq	0x1006973c0 <_impl_backend$services$canvas_collaboration$discussions$$$function__4_graph_activity$$$function__2_lambda+0xd0>
1006973a4:     	ldr	x9, [x8, #0x38]
1006973a8:     	ldr	x10, [x8, #0x20]
1006973ac:     	ldrsw	x11, [x10, #0xa8]
1006973b0:     	add	x10, x10, x11, lsl #1
1006973b4:     	add	x10, x10, #0xb8
1006973b8:     	cmp	x9, x10
1006973bc:     	b.lo	0x1006973e0 <_impl_backend$services$canvas_collaboration$discussions$$$function__4_graph_activity$$$function__2_lambda+0xf0>
1006973c0:     	ldr	x9, [x21, #0x80]
1006973c4:     	cbz	x9, 0x1006973e0 <_impl_backend$services$canvas_collaboration$discussions$$$function__4_graph_activity$$$function__2_lambda+0xf0>
1006973c8:     	ldr	x8, [x8, #0x28]
1006973cc:     	str	x8, [x9, #0x10]
1006973d0:     	cbz	x8, 0x1006973e0 <_impl_backend$services$canvas_collaboration$discussions$$$function__4_graph_activity$$$function__2_lambda+0xf0>
1006973d4:     	ldr	x9, [x8]
1006973d8:     	add	x9, x9, #0x1
1006973dc:     	str	x9, [x8]
1006973e0:     	str	wzr, [x21, #0x40]
1006973e4:     	ldr	x8, [x21]
1006973e8:     	add	x8, x8, #0x1
1006973ec:     	str	x8, [x21]
1006973f0:     	adrp	x8, 0x1025fc000 <__MergedGlobals.124+0x580>
1006973f4:     	ldr	x2, [x8, #0x6d0]
1006973f8:     	mov	x0, x20
1006973fc:     	mov	x1, x19
100697400:     	bl	0x100694a20 <_LOOKUP_SUBSCRIPT>
100697404:     	cbz	x0, 0x1006974ac <_impl_backend$services$canvas_collaboration$discussions$$$function__4_graph_activity$$$function__2_lambda+0x1bc>
100697408:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
10069740c:     	ldr	x8, [x8, #0x388]
100697410:     	adrp	x9, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100697414:     	ldr	x9, [x9, #0x380]
100697418:     	adrp	x10, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
10069741c:     	ldr	x10, [x10, #0x3a0]
100697420:     	cmp	x0, x8
100697424:     	csel	x21, x10, x9, eq
100697428:     	ldr	x8, [x0]
10069742c:     	subs	x8, x8, #0x1
100697430:     	str	x8, [x0]
100697434:     	b.ne	0x100697444 <_impl_backend$services$canvas_collaboration$discussions$$$function__4_graph_activity$$$function__2_lambda+0x154>
100697438:     	ldr	x8, [x0, #0x8]
10069743c:     	ldr	x8, [x8, #0x30]
100697440:     	blr	x8
100697444:     	ldr	x8, [x21]
100697448:     	add	x8, x8, #0x1
10069744c:     	str	x8, [x21]
100697450:     	ldr	x8, [x20, #0x38]
100697454:     	ldr	x9, [x8, #0x8]
100697458:     	ldp	x20, x9, [x9, #0x28]
10069745c:     	str	x9, [x8, #0x8]
100697460:     	mov	w8, #-0x1               ; =-1
100697464:     	str	w8, [x20, #0x40]
100697468:     	ldr	x0, [x20, #0x10]
10069746c:     	cbz	x0, 0x100697484 <_impl_backend$services$canvas_collaboration$discussions$$$function__4_graph_activity$$$function__2_lambda+0x194>
100697470:     	str	xzr, [x20, #0x10]
100697474:     	ldr	x8, [x0]
100697478:     	subs	x8, x8, #0x1
10069747c:     	str	x8, [x0]
100697480:     	b.eq	0x100697500 <_impl_backend$services$canvas_collaboration$discussions$$$function__4_graph_activity$$$function__2_lambda+0x210>
100697484:     	ldr	x8, [x20]
100697488:     	subs	x8, x8, #0x1
10069748c:     	str	x8, [x20]
100697490:     	b.ne	0x1006974a4 <_impl_backend$services$canvas_collaboration$discussions$$$function__4_graph_activity$$$function__2_lambda+0x1b4>
100697494:     	ldr	x8, [x20, #0x8]
100697498:     	ldr	x8, [x8, #0x30]
10069749c:     	mov	x0, x20
1006974a0:     	blr	x8
1006974a4:     	str	xzr, [x20, #0x88]
1006974a8:     	b	0x10069769c <_impl_backend$services$canvas_collaboration$discussions$$$function__4_graph_activity$$$function__2_lambda+0x3ac>
1006974ac:     	ldr	q0, [x20, #0x60]
1006974b0:     	str	q0, [sp, #0x10]
1006974b4:     	ldr	x23, [x20, #0x70]
1006974b8:     	stp	xzr, xzr, [x20, #0x68]
1006974bc:     	str	xzr, [x20, #0x60]
1006974c0:     	cbz	x23, 0x100697520 <_impl_backend$services$canvas_collaboration$discussions$$$function__4_graph_activity$$$function__2_lambda+0x230>
1006974c4:     	ldr	x8, [x23, #0x18]
1006974c8:     	cmp	x8, x21
1006974cc:     	b.eq	0x100697534 <_impl_backend$services$canvas_collaboration$discussions$$$function__4_graph_activity$$$function__2_lambda+0x244>
1006974d0:     	mov	x0, x21
1006974d4:     	mov	w1, #0x1d               ; =29
1006974d8:     	bl	0x102443930 <_MAKE_TRACEBACK>
1006974dc:     	mov	x22, x0
1006974e0:     	str	x23, [x0, #0x10]
1006974e4:     	ldr	x8, [x23]
1006974e8:     	cbnz	x8, 0x100697538 <_impl_backend$services$canvas_collaboration$discussions$$$function__4_graph_activity$$$function__2_lambda+0x248>
1006974ec:     	ldr	x8, [x23, #0x8]
1006974f0:     	ldr	x8, [x8, #0x30]
1006974f4:     	mov	x0, x23
1006974f8:     	blr	x8
1006974fc:     	b	0x100697538 <_impl_backend$services$canvas_collaboration$discussions$$$function__4_graph_activity$$$function__2_lambda+0x248>
100697500:     	ldr	x8, [x0, #0x8]
100697504:     	ldr	x8, [x8, #0x30]
100697508:     	blr	x8
10069750c:     	ldr	x8, [x20]
100697510:     	subs	x8, x8, #0x1
100697514:     	str	x8, [x20]
100697518:     	b.ne	0x1006974a4 <_impl_backend$services$canvas_collaboration$discussions$$$function__4_graph_activity$$$function__2_lambda+0x1b4>
10069751c:     	b	0x100697494 <_impl_backend$services$canvas_collaboration$discussions$$$function__4_graph_activity$$$function__2_lambda+0x1a4>
100697520:     	mov	x0, x21
100697524:     	mov	w1, #0x1d               ; =29
100697528:     	bl	0x102443930 <_MAKE_TRACEBACK>
10069752c:     	mov	x22, x0
100697530:     	b	0x100697538 <_impl_backend$services$canvas_collaboration$discussions$$$function__4_graph_activity$$$function__2_lambda+0x248>
100697534:     	mov	x22, x23
100697538:     	str	x19, [sp]
10069753c:     	adrp	x1, 0x102599000 <dyld_stub_binder+0x102599000>
100697540:     	add	x1, x1, #0xb26
100697544:     	mov	x0, x21
100697548:     	bl	0x102408294 <_Nuitka_Frame_AttachLocals>
10069754c:     	ldr	x0, [x24, #0x5c0]
100697550:     	cmp	x21, x0
100697554:     	b.ne	0x100697578 <_impl_backend$services$canvas_collaboration$discussions$$$function__4_graph_activity$$$function__2_lambda+0x288>
100697558:     	ldr	x8, [x0]
10069755c:     	subs	x8, x8, #0x1
100697560:     	str	x8, [x0]
100697564:     	b.ne	0x100697574 <_impl_backend$services$canvas_collaboration$discussions$$$function__4_graph_activity$$$function__2_lambda+0x284>
100697568:     	ldr	x8, [x0, #0x8]
10069756c:     	ldr	x8, [x8, #0x30]
100697570:     	blr	x8
100697574:     	str	xzr, [x24, #0x5c0]
100697578:     	ldr	x8, [x20, #0x38]
10069757c:     	ldr	x9, [x8, #0x8]
100697580:     	ldp	x21, x9, [x9, #0x28]
100697584:     	str	x9, [x8, #0x8]
100697588:     	mov	w8, #-0x1               ; =-1
10069758c:     	str	w8, [x21, #0x40]
100697590:     	ldr	x0, [x21, #0x10]
100697594:     	cbz	x0, 0x1006975ac <_impl_backend$services$canvas_collaboration$discussions$$$function__4_graph_activity$$$function__2_lambda+0x2bc>
100697598:     	str	xzr, [x21, #0x10]
10069759c:     	ldr	x8, [x0]
1006975a0:     	subs	x8, x8, #0x1
1006975a4:     	str	x8, [x0]
1006975a8:     	b.eq	0x1006975ec <_impl_backend$services$canvas_collaboration$discussions$$$function__4_graph_activity$$$function__2_lambda+0x2fc>
1006975ac:     	ldr	x8, [x21]
1006975b0:     	subs	x8, x8, #0x1
1006975b4:     	str	x8, [x21]
1006975b8:     	b.eq	0x100697608 <_impl_backend$services$canvas_collaboration$discussions$$$function__4_graph_activity$$$function__2_lambda+0x318>
1006975bc:     	str	xzr, [x21, #0x88]
1006975c0:     	ldr	x8, [x19]
1006975c4:     	subs	x8, x8, #0x1
1006975c8:     	str	x8, [x19]
1006975cc:     	b.eq	0x10069762c <_impl_backend$services$canvas_collaboration$discussions$$$function__4_graph_activity$$$function__2_lambda+0x33c>
1006975d0:     	ldp	x0, x21, [x20, #0x60]
1006975d4:     	ldr	x19, [x20, #0x70]
1006975d8:     	ldr	q0, [sp, #0x10]
1006975dc:     	str	q0, [x20, #0x60]
1006975e0:     	str	x22, [x20, #0x70]
1006975e4:     	cbnz	x0, 0x100697654 <_impl_backend$services$canvas_collaboration$discussions$$$function__4_graph_activity$$$function__2_lambda+0x364>
1006975e8:     	b	0x100697670 <_impl_backend$services$canvas_collaboration$discussions$$$function__4_graph_activity$$$function__2_lambda+0x380>
1006975ec:     	ldr	x8, [x0, #0x8]
1006975f0:     	ldr	x8, [x8, #0x30]
1006975f4:     	blr	x8
1006975f8:     	ldr	x8, [x21]
1006975fc:     	subs	x8, x8, #0x1
100697600:     	str	x8, [x21]
100697604:     	b.ne	0x1006975bc <_impl_backend$services$canvas_collaboration$discussions$$$function__4_graph_activity$$$function__2_lambda+0x2cc>
100697608:     	ldr	x8, [x21, #0x8]
10069760c:     	ldr	x8, [x8, #0x30]
100697610:     	mov	x0, x21
100697614:     	blr	x8
100697618:     	str	xzr, [x21, #0x88]
10069761c:     	ldr	x8, [x19]
100697620:     	subs	x8, x8, #0x1
100697624:     	str	x8, [x19]
100697628:     	b.ne	0x1006975d0 <_impl_backend$services$canvas_collaboration$discussions$$$function__4_graph_activity$$$function__2_lambda+0x2e0>
10069762c:     	ldr	x8, [x19, #0x8]
100697630:     	ldr	x8, [x8, #0x30]
100697634:     	mov	x0, x19
100697638:     	blr	x8
10069763c:     	ldp	x0, x21, [x20, #0x60]
100697640:     	ldr	x19, [x20, #0x70]
100697644:     	ldr	q0, [sp, #0x10]
100697648:     	str	q0, [x20, #0x60]
10069764c:     	str	x22, [x20, #0x70]
100697650:     	cbz	x0, 0x100697670 <_impl_backend$services$canvas_collaboration$discussions$$$function__4_graph_activity$$$function__2_lambda+0x380>
100697654:     	ldr	x8, [x0]
100697658:     	subs	x8, x8, #0x1
10069765c:     	str	x8, [x0]
100697660:     	b.ne	0x100697670 <_impl_backend$services$canvas_collaboration$discussions$$$function__4_graph_activity$$$function__2_lambda+0x380>
100697664:     	ldr	x8, [x0, #0x8]
100697668:     	ldr	x8, [x8, #0x30]
10069766c:     	blr	x8
100697670:     	cbz	x21, 0x100697694 <_impl_backend$services$canvas_collaboration$discussions$$$function__4_graph_activity$$$function__2_lambda+0x3a4>
100697674:     	ldr	x8, [x21]
100697678:     	subs	x8, x8, #0x1
10069767c:     	str	x8, [x21]
100697680:     	b.ne	0x100697694 <_impl_backend$services$canvas_collaboration$discussions$$$function__4_graph_activity$$$function__2_lambda+0x3a4>
100697684:     	ldr	x8, [x21, #0x8]
100697688:     	ldr	x8, [x8, #0x30]
10069768c:     	mov	x0, x21
100697690:     	blr	x8
100697694:     	mov	x21, #0x0               ; =0
100697698:     	cbz	x19, 0x1006976bc <_impl_backend$services$canvas_collaboration$discussions$$$function__4_graph_activity$$$function__2_lambda+0x3cc>
10069769c:     	ldr	x8, [x19]
1006976a0:     	subs	x8, x8, #0x1
1006976a4:     	str	x8, [x19]
1006976a8:     	b.ne	0x1006976bc <_impl_backend$services$canvas_collaboration$discussions$$$function__4_graph_activity$$$function__2_lambda+0x3cc>
1006976ac:     	ldr	x8, [x19, #0x8]
1006976b0:     	ldr	x8, [x8, #0x30]
1006976b4:     	mov	x0, x19
1006976b8:     	blr	x8
1006976bc:     	mov	x0, x21
1006976c0:     	ldp	x29, x30, [sp, #0x50]
1006976c4:     	ldp	x20, x19, [sp, #0x40]
1006976c8:     	ldp	x22, x21, [sp, #0x30]
1006976cc:     	ldp	x24, x23, [sp, #0x20]
1006976d0:     	add	sp, sp, #0x60
1006976d4:     	ret

00000001006976d8 <_impl_backend$services$canvas_collaboration$discussions$$$function__4_graph_activity$$$function__3_lambda>:
1006976d8:     	sub	sp, sp, #0x70
1006976dc:     	stp	x26, x25, [sp, #0x20]
1006976e0:     	stp	x24, x23, [sp, #0x30]
1006976e4:     	stp	x22, x21, [sp, #0x40]
1006976e8:     	stp	x20, x19, [sp, #0x50]
1006976ec:     	stp	x29, x30, [sp, #0x60]
1006976f0:     	add	x29, sp, #0x60
1006976f4:     	mov	x20, x0
1006976f8:     	ldr	x19, [x2]
1006976fc:     	adrp	x25, 0x1025fc000 <__MergedGlobals.124+0x580>
100697700:     	ldr	x21, [x25, #0x5c8]
100697704:     	cbz	x21, 0x100697744 <_impl_backend$services$canvas_collaboration$discussions$$$function__4_graph_activity$$$function__3_lambda+0x6c>
100697708:     	ldr	x8, [x21]
10069770c:     	cmp	x8, #0x2
100697710:     	b.lt	0x100697720 <_impl_backend$services$canvas_collaboration$discussions$$$function__4_graph_activity$$$function__3_lambda+0x48>
100697714:     	sub	x8, x8, #0x1
100697718:     	str	x8, [x21]
10069771c:     	b	0x100697744 <_impl_backend$services$canvas_collaboration$discussions$$$function__4_graph_activity$$$function__3_lambda+0x6c>
100697720:     	ldr	x9, [x21, #0x10]
100697724:     	cbz	x9, 0x10069776c <_impl_backend$services$canvas_collaboration$discussions$$$function__4_graph_activity$$$function__3_lambda+0x94>
100697728:     	subs	x8, x8, #0x1
10069772c:     	str	x8, [x21]
100697730:     	b.ne	0x100697744 <_impl_backend$services$canvas_collaboration$discussions$$$function__4_graph_activity$$$function__3_lambda+0x6c>
100697734:     	ldr	x8, [x21, #0x8]
100697738:     	ldr	x8, [x8, #0x30]
10069773c:     	mov	x0, x21
100697740:     	blr	x8
100697744:     	adrp	x22, 0x1025fc000 <__MergedGlobals.124+0x580>
100697748:     	add	x22, x22, #0x558
10069774c:     	ldr	x1, [x22]
100697750:     	adrp	x8, 0x1025d1000 <_global_constants+0x88>
100697754:     	ldr	x2, [x8, #0x920]
100697758:     	mov	x0, x20
10069775c:     	mov	w3, #0x8                ; =8
100697760:     	bl	0x102407d40 <_MAKE_FUNCTION_FRAME>
100697764:     	mov	x21, x0
100697768:     	str	x0, [x22, #0x70]
10069776c:     	ldr	x9, [x20, #0x38]
100697770:     	add	x10, x21, #0x58
100697774:     	ldr	x8, [x9, #0x8]
100697778:     	str	x8, [x21, #0x88]
10069777c:     	str	x10, [x9, #0x8]
100697780:     	cbz	x8, 0x1006977cc <_impl_backend$services$canvas_collaboration$discussions$$$function__4_graph_activity$$$function__3_lambda+0xf4>
100697784:     	ldrb	w9, [x8, #0x45]
100697788:     	cmp	w9, #0x1
10069778c:     	b.eq	0x1006977ac <_impl_backend$services$canvas_collaboration$discussions$$$function__4_graph_activity$$$function__3_lambda+0xd4>
100697790:     	ldr	x9, [x8, #0x38]
100697794:     	ldr	x10, [x8, #0x20]
100697798:     	ldrsw	x11, [x10, #0xa8]
10069779c:     	add	x10, x10, x11, lsl #1
1006977a0:     	add	x10, x10, #0xb8
1006977a4:     	cmp	x9, x10
1006977a8:     	b.lo	0x1006977cc <_impl_backend$services$canvas_collaboration$discussions$$$function__4_graph_activity$$$function__3_lambda+0xf4>
1006977ac:     	ldr	x9, [x21, #0x80]
1006977b0:     	cbz	x9, 0x1006977cc <_impl_backend$services$canvas_collaboration$discussions$$$function__4_graph_activity$$$function__3_lambda+0xf4>
1006977b4:     	ldr	x8, [x8, #0x28]
1006977b8:     	str	x8, [x9, #0x10]
1006977bc:     	cbz	x8, 0x1006977cc <_impl_backend$services$canvas_collaboration$discussions$$$function__4_graph_activity$$$function__3_lambda+0xf4>
1006977c0:     	ldr	x9, [x8]
1006977c4:     	add	x9, x9, #0x1
1006977c8:     	str	x9, [x8]
1006977cc:     	str	wzr, [x21, #0x40]
1006977d0:     	ldr	x8, [x21]
1006977d4:     	add	x8, x8, #0x1
1006977d8:     	str	x8, [x21]
1006977dc:     	adrp	x23, 0x1025fc000 <__MergedGlobals.124+0x580>
1006977e0:     	ldr	x2, [x23, #0x6d8]
1006977e4:     	mov	x0, x20
1006977e8:     	mov	x1, x19
1006977ec:     	bl	0x100694a20 <_LOOKUP_SUBSCRIPT>
1006977f0:     	cbz	x0, 0x1006979e4 <_impl_backend$services$canvas_collaboration$discussions$$$function__4_graph_activity$$$function__3_lambda+0x30c>
1006977f4:     	ldr	x8, [x0]
1006977f8:     	subs	x8, x8, #0x1
1006977fc:     	str	x8, [x0]
100697800:     	b.eq	0x100697818 <_impl_backend$services$canvas_collaboration$discussions$$$function__4_graph_activity$$$function__3_lambda+0x140>
100697804:     	adrp	x24, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100697808:     	ldr	x24, [x24, #0x388]
10069780c:     	cmp	x0, x24
100697810:     	b.ne	0x100697838 <_impl_backend$services$canvas_collaboration$discussions$$$function__4_graph_activity$$$function__3_lambda+0x160>
100697814:     	b	0x1006978e8 <_impl_backend$services$canvas_collaboration$discussions$$$function__4_graph_activity$$$function__3_lambda+0x210>
100697818:     	ldr	x8, [x0, #0x8]
10069781c:     	ldr	x8, [x8, #0x30]
100697820:     	mov	x22, x0
100697824:     	blr	x8
100697828:     	adrp	x24, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
10069782c:     	ldr	x24, [x24, #0x388]
100697830:     	cmp	x22, x24
100697834:     	b.eq	0x1006978e8 <_impl_backend$services$canvas_collaboration$discussions$$$function__4_graph_activity$$$function__3_lambda+0x210>
100697838:     	adrp	x26, 0x1025fc000 <__MergedGlobals.124+0x580>
10069783c:     	ldr	x2, [x26, #0x6d0]
100697840:     	mov	x0, x20
100697844:     	mov	x1, x19
100697848:     	bl	0x100694a20 <_LOOKUP_SUBSCRIPT>
10069784c:     	cbz	x0, 0x1006979e4 <_impl_backend$services$canvas_collaboration$discussions$$$function__4_graph_activity$$$function__3_lambda+0x30c>
100697850:     	ldr	x8, [x0]
100697854:     	subs	x8, x8, #0x1
100697858:     	str	x8, [x0]
10069785c:     	b.eq	0x1006978d0 <_impl_backend$services$canvas_collaboration$discussions$$$function__4_graph_activity$$$function__3_lambda+0x1f8>
100697860:     	cmp	x0, x24
100697864:     	b.eq	0x1006978e8 <_impl_backend$services$canvas_collaboration$discussions$$$function__4_graph_activity$$$function__3_lambda+0x210>
100697868:     	ldr	x2, [x23, #0x6d8]
10069786c:     	mov	x0, x20
100697870:     	mov	x1, x19
100697874:     	bl	0x100694a20 <_LOOKUP_SUBSCRIPT>
100697878:     	cbz	x0, 0x1006979e4 <_impl_backend$services$canvas_collaboration$discussions$$$function__4_graph_activity$$$function__3_lambda+0x30c>
10069787c:     	mov	x24, x0
100697880:     	ldr	x2, [x26, #0x6d0]
100697884:     	mov	x0, x20
100697888:     	mov	x1, x19
10069788c:     	bl	0x100694a20 <_LOOKUP_SUBSCRIPT>
100697890:     	cbz	x0, 0x100697978 <_impl_backend$services$canvas_collaboration$discussions$$$function__4_graph_activity$$$function__3_lambda+0x2a0>
100697894:     	mov	x23, x0
100697898:     	mov	x0, x24
10069789c:     	mov	x1, x23
1006978a0:     	bl	0x10243c6a4 <_RICH_COMPARE_NE_OBJECT_OBJECT_OBJECT>
1006978a4:     	mov	x22, x0
1006978a8:     	ldr	x8, [x24]
1006978ac:     	subs	x8, x8, #0x1
1006978b0:     	str	x8, [x24]
1006978b4:     	b.eq	0x1006979b0 <_impl_backend$services$canvas_collaboration$discussions$$$function__4_graph_activity$$$function__3_lambda+0x2d8>
1006978b8:     	ldr	x8, [x23]
1006978bc:     	subs	x8, x8, #0x1
1006978c0:     	str	x8, [x23]
1006978c4:     	b.eq	0x1006979d0 <_impl_backend$services$canvas_collaboration$discussions$$$function__4_graph_activity$$$function__3_lambda+0x2f8>
1006978c8:     	cbnz	x22, 0x1006978fc <_impl_backend$services$canvas_collaboration$discussions$$$function__4_graph_activity$$$function__3_lambda+0x224>
1006978cc:     	b	0x1006979e4 <_impl_backend$services$canvas_collaboration$discussions$$$function__4_graph_activity$$$function__3_lambda+0x30c>
1006978d0:     	ldr	x8, [x0, #0x8]
1006978d4:     	ldr	x8, [x8, #0x30]
1006978d8:     	mov	x22, x0
1006978dc:     	blr	x8
1006978e0:     	cmp	x22, x24
1006978e4:     	b.ne	0x100697868 <_impl_backend$services$canvas_collaboration$discussions$$$function__4_graph_activity$$$function__3_lambda+0x190>
1006978e8:     	adrp	x22, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
1006978ec:     	ldr	x22, [x22, #0x380]
1006978f0:     	ldr	x8, [x22]
1006978f4:     	add	x8, x8, #0x1
1006978f8:     	str	x8, [x22]
1006978fc:     	ldr	x8, [x20, #0x38]
100697900:     	ldr	x9, [x8, #0x8]
100697904:     	ldp	x20, x9, [x9, #0x28]
100697908:     	str	x9, [x8, #0x8]
10069790c:     	mov	w8, #-0x1               ; =-1
100697910:     	str	w8, [x20, #0x40]
100697914:     	ldr	x0, [x20, #0x10]
100697918:     	cbz	x0, 0x100697930 <_impl_backend$services$canvas_collaboration$discussions$$$function__4_graph_activity$$$function__3_lambda+0x258>
10069791c:     	str	xzr, [x20, #0x10]
100697920:     	ldr	x8, [x0]
100697924:     	subs	x8, x8, #0x1
100697928:     	str	x8, [x0]
10069792c:     	b.eq	0x100697958 <_impl_backend$services$canvas_collaboration$discussions$$$function__4_graph_activity$$$function__3_lambda+0x280>
100697930:     	ldr	x8, [x20]
100697934:     	subs	x8, x8, #0x1
100697938:     	str	x8, [x20]
10069793c:     	b.ne	0x100697950 <_impl_backend$services$canvas_collaboration$discussions$$$function__4_graph_activity$$$function__3_lambda+0x278>
100697940:     	ldr	x8, [x20, #0x8]
100697944:     	ldr	x8, [x8, #0x30]
100697948:     	mov	x0, x20
10069794c:     	blr	x8
100697950:     	str	xzr, [x20, #0x88]
100697954:     	b	0x100697bb4 <_impl_backend$services$canvas_collaboration$discussions$$$function__4_graph_activity$$$function__3_lambda+0x4dc>
100697958:     	ldr	x8, [x0, #0x8]
10069795c:     	ldr	x8, [x8, #0x30]
100697960:     	blr	x8
100697964:     	ldr	x8, [x20]
100697968:     	subs	x8, x8, #0x1
10069796c:     	str	x8, [x20]
100697970:     	b.ne	0x100697950 <_impl_backend$services$canvas_collaboration$discussions$$$function__4_graph_activity$$$function__3_lambda+0x278>
100697974:     	b	0x100697940 <_impl_backend$services$canvas_collaboration$discussions$$$function__4_graph_activity$$$function__3_lambda+0x268>
100697978:     	ldr	q0, [x20, #0x60]
10069797c:     	str	q0, [sp, #0x10]
100697980:     	ldr	x23, [x20, #0x70]
100697984:     	stp	xzr, xzr, [x20, #0x68]
100697988:     	str	xzr, [x20, #0x60]
10069798c:     	ldr	x8, [x24]
100697990:     	subs	x8, x8, #0x1
100697994:     	str	x8, [x24]
100697998:     	b.ne	0x1006979f8 <_impl_backend$services$canvas_collaboration$discussions$$$function__4_graph_activity$$$function__3_lambda+0x320>
10069799c:     	ldr	x8, [x24, #0x8]
1006979a0:     	ldr	x8, [x8, #0x30]
1006979a4:     	mov	x0, x24
1006979a8:     	blr	x8
1006979ac:     	b	0x1006979f8 <_impl_backend$services$canvas_collaboration$discussions$$$function__4_graph_activity$$$function__3_lambda+0x320>
1006979b0:     	ldr	x8, [x24, #0x8]
1006979b4:     	ldr	x8, [x8, #0x30]
1006979b8:     	mov	x0, x24
1006979bc:     	blr	x8
1006979c0:     	ldr	x8, [x23]
1006979c4:     	subs	x8, x8, #0x1
1006979c8:     	str	x8, [x23]
1006979cc:     	b.ne	0x1006978c8 <_impl_backend$services$canvas_collaboration$discussions$$$function__4_graph_activity$$$function__3_lambda+0x1f0>
1006979d0:     	ldr	x8, [x23, #0x8]
1006979d4:     	ldr	x8, [x8, #0x30]
1006979d8:     	mov	x0, x23
1006979dc:     	blr	x8
1006979e0:     	cbnz	x22, 0x1006978fc <_impl_backend$services$canvas_collaboration$discussions$$$function__4_graph_activity$$$function__3_lambda+0x224>
1006979e4:     	ldr	q0, [x20, #0x60]
1006979e8:     	str	q0, [sp, #0x10]
1006979ec:     	ldr	x23, [x20, #0x70]
1006979f0:     	stp	xzr, xzr, [x20, #0x68]
1006979f4:     	str	xzr, [x20, #0x60]
1006979f8:     	cbz	x23, 0x100697a38 <_impl_backend$services$canvas_collaboration$discussions$$$function__4_graph_activity$$$function__3_lambda+0x360>
1006979fc:     	ldr	x8, [x23, #0x18]
100697a00:     	cmp	x8, x21
100697a04:     	b.eq	0x100697a4c <_impl_backend$services$canvas_collaboration$discussions$$$function__4_graph_activity$$$function__3_lambda+0x374>
100697a08:     	mov	x0, x21
100697a0c:     	mov	w1, #0x1e               ; =30
100697a10:     	bl	0x102443930 <_MAKE_TRACEBACK>
100697a14:     	mov	x22, x0
100697a18:     	str	x23, [x0, #0x10]
100697a1c:     	ldr	x8, [x23]
100697a20:     	cbnz	x8, 0x100697a50 <_impl_backend$services$canvas_collaboration$discussions$$$function__4_graph_activity$$$function__3_lambda+0x378>
100697a24:     	ldr	x8, [x23, #0x8]
100697a28:     	ldr	x8, [x8, #0x30]
100697a2c:     	mov	x0, x23
100697a30:     	blr	x8
100697a34:     	b	0x100697a50 <_impl_backend$services$canvas_collaboration$discussions$$$function__4_graph_activity$$$function__3_lambda+0x378>
100697a38:     	mov	x0, x21
100697a3c:     	mov	w1, #0x1e               ; =30
100697a40:     	bl	0x102443930 <_MAKE_TRACEBACK>
100697a44:     	mov	x22, x0
100697a48:     	b	0x100697a50 <_impl_backend$services$canvas_collaboration$discussions$$$function__4_graph_activity$$$function__3_lambda+0x378>
100697a4c:     	mov	x22, x23
100697a50:     	str	x19, [sp]
100697a54:     	adrp	x1, 0x102599000 <dyld_stub_binder+0x102599000>
100697a58:     	add	x1, x1, #0xb26
100697a5c:     	mov	x0, x21
100697a60:     	bl	0x102408294 <_Nuitka_Frame_AttachLocals>
100697a64:     	ldr	x0, [x25, #0x5c8]
100697a68:     	cmp	x21, x0
100697a6c:     	b.ne	0x100697a90 <_impl_backend$services$canvas_collaboration$discussions$$$function__4_graph_activity$$$function__3_lambda+0x3b8>
100697a70:     	ldr	x8, [x0]
100697a74:     	subs	x8, x8, #0x1
100697a78:     	str	x8, [x0]
100697a7c:     	b.ne	0x100697a8c <_impl_backend$services$canvas_collaboration$discussions$$$function__4_graph_activity$$$function__3_lambda+0x3b4>
100697a80:     	ldr	x8, [x0, #0x8]
100697a84:     	ldr	x8, [x8, #0x30]
100697a88:     	blr	x8
100697a8c:     	str	xzr, [x25, #0x5c8]
100697a90:     	ldr	x8, [x20, #0x38]
100697a94:     	ldr	x9, [x8, #0x8]
100697a98:     	ldp	x21, x9, [x9, #0x28]
100697a9c:     	str	x9, [x8, #0x8]
100697aa0:     	mov	w8, #-0x1               ; =-1
100697aa4:     	str	w8, [x21, #0x40]
100697aa8:     	ldr	x0, [x21, #0x10]
100697aac:     	cbz	x0, 0x100697ac4 <_impl_backend$services$canvas_collaboration$discussions$$$function__4_graph_activity$$$function__3_lambda+0x3ec>
100697ab0:     	str	xzr, [x21, #0x10]
100697ab4:     	ldr	x8, [x0]
100697ab8:     	subs	x8, x8, #0x1
100697abc:     	str	x8, [x0]
100697ac0:     	b.eq	0x100697b04 <_impl_backend$services$canvas_collaboration$discussions$$$function__4_graph_activity$$$function__3_lambda+0x42c>
100697ac4:     	ldr	x8, [x21]
100697ac8:     	subs	x8, x8, #0x1
100697acc:     	str	x8, [x21]
100697ad0:     	b.eq	0x100697b20 <_impl_backend$services$canvas_collaboration$discussions$$$function__4_graph_activity$$$function__3_lambda+0x448>
100697ad4:     	str	xzr, [x21, #0x88]
100697ad8:     	ldr	x8, [x19]
100697adc:     	subs	x8, x8, #0x1
100697ae0:     	str	x8, [x19]
100697ae4:     	b.eq	0x100697b44 <_impl_backend$services$canvas_collaboration$discussions$$$function__4_graph_activity$$$function__3_lambda+0x46c>
100697ae8:     	ldp	x0, x21, [x20, #0x60]
100697aec:     	ldr	x19, [x20, #0x70]
100697af0:     	ldr	q0, [sp, #0x10]
100697af4:     	str	q0, [x20, #0x60]
100697af8:     	str	x22, [x20, #0x70]
100697afc:     	cbnz	x0, 0x100697b6c <_impl_backend$services$canvas_collaboration$discussions$$$function__4_graph_activity$$$function__3_lambda+0x494>
100697b00:     	b	0x100697b88 <_impl_backend$services$canvas_collaboration$discussions$$$function__4_graph_activity$$$function__3_lambda+0x4b0>
100697b04:     	ldr	x8, [x0, #0x8]
100697b08:     	ldr	x8, [x8, #0x30]
100697b0c:     	blr	x8
100697b10:     	ldr	x8, [x21]
100697b14:     	subs	x8, x8, #0x1
100697b18:     	str	x8, [x21]
100697b1c:     	b.ne	0x100697ad4 <_impl_backend$services$canvas_collaboration$discussions$$$function__4_graph_activity$$$function__3_lambda+0x3fc>
100697b20:     	ldr	x8, [x21, #0x8]
100697b24:     	ldr	x8, [x8, #0x30]
100697b28:     	mov	x0, x21
100697b2c:     	blr	x8
100697b30:     	str	xzr, [x21, #0x88]
100697b34:     	ldr	x8, [x19]
100697b38:     	subs	x8, x8, #0x1
100697b3c:     	str	x8, [x19]
100697b40:     	b.ne	0x100697ae8 <_impl_backend$services$canvas_collaboration$discussions$$$function__4_graph_activity$$$function__3_lambda+0x410>
100697b44:     	ldr	x8, [x19, #0x8]
100697b48:     	ldr	x8, [x8, #0x30]
100697b4c:     	mov	x0, x19
100697b50:     	blr	x8
100697b54:     	ldp	x0, x21, [x20, #0x60]
100697b58:     	ldr	x19, [x20, #0x70]
100697b5c:     	ldr	q0, [sp, #0x10]
100697b60:     	str	q0, [x20, #0x60]
100697b64:     	str	x22, [x20, #0x70]
100697b68:     	cbz	x0, 0x100697b88 <_impl_backend$services$canvas_collaboration$discussions$$$function__4_graph_activity$$$function__3_lambda+0x4b0>
100697b6c:     	ldr	x8, [x0]
100697b70:     	subs	x8, x8, #0x1
100697b74:     	str	x8, [x0]
100697b78:     	b.ne	0x100697b88 <_impl_backend$services$canvas_collaboration$discussions$$$function__4_graph_activity$$$function__3_lambda+0x4b0>
100697b7c:     	ldr	x8, [x0, #0x8]
100697b80:     	ldr	x8, [x8, #0x30]
100697b84:     	blr	x8
100697b88:     	cbz	x21, 0x100697bac <_impl_backend$services$canvas_collaboration$discussions$$$function__4_graph_activity$$$function__3_lambda+0x4d4>
100697b8c:     	ldr	x8, [x21]
100697b90:     	subs	x8, x8, #0x1
100697b94:     	str	x8, [x21]
100697b98:     	b.ne	0x100697bac <_impl_backend$services$canvas_collaboration$discussions$$$function__4_graph_activity$$$function__3_lambda+0x4d4>
100697b9c:     	ldr	x8, [x21, #0x8]
100697ba0:     	ldr	x8, [x8, #0x30]
100697ba4:     	mov	x0, x21
100697ba8:     	blr	x8
100697bac:     	mov	x22, #0x0               ; =0
100697bb0:     	cbz	x19, 0x100697bd4 <_impl_backend$services$canvas_collaboration$discussions$$$function__4_graph_activity$$$function__3_lambda+0x4fc>
100697bb4:     	ldr	x8, [x19]
100697bb8:     	subs	x8, x8, #0x1
100697bbc:     	str	x8, [x19]
100697bc0:     	b.ne	0x100697bd4 <_impl_backend$services$canvas_collaboration$discussions$$$function__4_graph_activity$$$function__3_lambda+0x4fc>
100697bc4:     	ldr	x8, [x19, #0x8]
100697bc8:     	ldr	x8, [x8, #0x30]
100697bcc:     	mov	x0, x19
100697bd0:     	blr	x8
100697bd4:     	mov	x0, x22
100697bd8:     	ldp	x29, x30, [sp, #0x60]
100697bdc:     	ldp	x20, x19, [sp, #0x50]
100697be0:     	ldp	x22, x21, [sp, #0x40]
100697be4:     	ldp	x24, x23, [sp, #0x30]
100697be8:     	ldp	x26, x25, [sp, #0x20]
100697bec:     	add	sp, sp, #0x70
100697bf0:     	ret

0000000100697c98 <_impl_backend$services$canvas_collaboration$discussions$$$function__5_read_summary>:
100697c98:     	sub	sp, sp, #0x150
100697c9c:     	stp	x28, x27, [sp, #0xf0]
100697ca0:     	stp	x26, x25, [sp, #0x100]
100697ca4:     	stp	x24, x23, [sp, #0x110]
100697ca8:     	stp	x22, x21, [sp, #0x120]
100697cac:     	stp	x20, x19, [sp, #0x130]
100697cb0:     	stp	x29, x30, [sp, #0x140]
100697cb4:     	add	x29, sp, #0x140
100697cb8:     	mov	x21, x0
100697cbc:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100697cc0:     	ldr	x8, [x8, #0x10]
100697cc4:     	ldr	x8, [x8]
100697cc8:     	stur	x8, [x29, #-0x60]
100697ccc:     	ldp	x20, x19, [x2]
100697cd0:     	stp	xzr, xzr, [sp, #0xa0]
100697cd4:     	str	xzr, [sp, #0xb0]
100697cd8:     	adrp	x28, 0x1025fc000 <__MergedGlobals.124+0x580>
100697cdc:     	ldr	x22, [x28, #0x5d8]
100697ce0:     	cbz	x22, 0x100697d20 <_impl_backend$services$canvas_collaboration$discussions$$$function__5_read_summary+0x88>
100697ce4:     	ldr	x8, [x22]
100697ce8:     	cmp	x8, #0x2
100697cec:     	b.lt	0x100697cfc <_impl_backend$services$canvas_collaboration$discussions$$$function__5_read_summary+0x64>
100697cf0:     	sub	x8, x8, #0x1
100697cf4:     	str	x8, [x22]
100697cf8:     	b	0x100697d20 <_impl_backend$services$canvas_collaboration$discussions$$$function__5_read_summary+0x88>
100697cfc:     	ldr	x9, [x22, #0x10]
100697d00:     	cbz	x9, 0x100697d48 <_impl_backend$services$canvas_collaboration$discussions$$$function__5_read_summary+0xb0>
100697d04:     	subs	x8, x8, #0x1
100697d08:     	str	x8, [x22]
100697d0c:     	b.ne	0x100697d20 <_impl_backend$services$canvas_collaboration$discussions$$$function__5_read_summary+0x88>
100697d10:     	ldr	x8, [x22, #0x8]
100697d14:     	ldr	x8, [x8, #0x30]
100697d18:     	mov	x0, x22
100697d1c:     	blr	x8
100697d20:     	adrp	x23, 0x1025fc000 <__MergedGlobals.124+0x580>
100697d24:     	add	x23, x23, #0x578
100697d28:     	ldr	x1, [x23]
100697d2c:     	adrp	x8, 0x1025d1000 <_global_constants+0x88>
100697d30:     	ldr	x2, [x8, #0x920]
100697d34:     	mov	x0, x21
100697d38:     	mov	w3, #0x28               ; =40
100697d3c:     	bl	0x102407d40 <_MAKE_FUNCTION_FRAME>
100697d40:     	mov	x22, x0
100697d44:     	str	x0, [x23, #0x60]
100697d48:     	ldr	x9, [x21, #0x38]
100697d4c:     	add	x10, x22, #0x58
100697d50:     	ldr	x8, [x9, #0x8]
100697d54:     	str	x8, [x22, #0x88]
100697d58:     	str	x10, [x9, #0x8]
100697d5c:     	cbz	x8, 0x100697da8 <_impl_backend$services$canvas_collaboration$discussions$$$function__5_read_summary+0x110>
100697d60:     	ldrb	w9, [x8, #0x45]
100697d64:     	cmp	w9, #0x1
100697d68:     	b.eq	0x100697d88 <_impl_backend$services$canvas_collaboration$discussions$$$function__5_read_summary+0xf0>
100697d6c:     	ldr	x9, [x8, #0x38]
100697d70:     	ldr	x10, [x8, #0x20]
100697d74:     	ldrsw	x11, [x10, #0xa8]
100697d78:     	add	x10, x10, x11, lsl #1
100697d7c:     	add	x10, x10, #0xb8
100697d80:     	cmp	x9, x10
100697d84:     	b.lo	0x100697da8 <_impl_backend$services$canvas_collaboration$discussions$$$function__5_read_summary+0x110>
100697d88:     	ldr	x9, [x22, #0x80]
100697d8c:     	cbz	x9, 0x100697da8 <_impl_backend$services$canvas_collaboration$discussions$$$function__5_read_summary+0x110>
100697d90:     	ldr	x8, [x8, #0x28]
100697d94:     	str	x8, [x9, #0x10]
100697d98:     	cbz	x8, 0x100697da8 <_impl_backend$services$canvas_collaboration$discussions$$$function__5_read_summary+0x110>
100697d9c:     	ldr	x9, [x8]
100697da0:     	add	x9, x9, #0x1
100697da4:     	str	x9, [x8]
100697da8:     	str	wzr, [x22, #0x40]
100697dac:     	ldr	x8, [x22]
100697db0:     	add	x8, x8, #0x1
100697db4:     	str	x8, [x22]
100697db8:     	adrp	x27, 0x1025fc000 <__MergedGlobals.124+0x580>
100697dbc:     	add	x27, x27, #0x630
100697dc0:     	ldr	x23, [x27, #0xe8]
100697dc4:     	mov	x0, x21
100697dc8:     	mov	w1, #0x1                ; =1
100697dcc:     	bl	0x102416350 <_MAKE_TUPLE_EMPTY>
100697dd0:     	mov	x24, x0
100697dd4:     	ldr	x8, [x19]
100697dd8:     	add	x8, x8, #0x1
100697ddc:     	str	x8, [x19]
100697de0:     	str	x19, [x0, #0x18]
100697de4:     	mov	w8, #0x26               ; =38
100697de8:     	str	w8, [x22, #0x28]
100697dec:     	stp	x23, x0, [x29, #-0x80]
100697df0:     	ldr	x2, [x27]
100697df4:     	sub	x3, x29, #0x80
100697df8:     	mov	x0, x21
100697dfc:     	mov	x1, x20
100697e00:     	bl	0x102575604 <_CALL_METHOD_WITH_ARGS2>
100697e04:     	mov	x23, x0
100697e08:     	ldr	x8, [x24]
100697e0c:     	subs	x8, x8, #0x1
100697e10:     	str	x8, [x24]
100697e14:     	b.ne	0x100697e28 <_impl_backend$services$canvas_collaboration$discussions$$$function__5_read_summary+0x190>
100697e18:     	ldr	x8, [x24, #0x8]
100697e1c:     	ldr	x8, [x8, #0x30]
100697e20:     	mov	x0, x24
100697e24:     	blr	x8
100697e28:     	cbnz	x23, 0x100698150 <_impl_backend$services$canvas_collaboration$discussions$$$function__5_read_summary+0x4b8>
100697e2c:     	ldr	q0, [x21, #0x60]
100697e30:     	str	q0, [sp, #0xa0]
100697e34:     	ldr	x8, [x21, #0x70]
100697e38:     	str	x8, [sp, #0xb0]
100697e3c:     	stp	xzr, xzr, [x21, #0x68]
100697e40:     	str	xzr, [x21, #0x60]
100697e44:     	str	x8, [sp, #0x90]
100697e48:     	ldr	q0, [sp, #0xa0]
100697e4c:     	str	q0, [sp, #0x80]
100697e50:     	mov	x23, #0x0               ; =0
100697e54:     	mov	x25, #0x0               ; =0
100697e58:     	mov	x24, #0x0               ; =0
100697e5c:     	ldr	q0, [sp, #0x80]
100697e60:     	str	q0, [sp, #0xa0]
100697e64:     	ldr	x8, [sp, #0x90]
100697e68:     	str	x8, [sp, #0xb0]
100697e6c:     	mov	w1, #0x26               ; =38
100697e70:     	ldr	x26, [sp, #0xb0]
100697e74:     	cbz	x26, 0x100697ea8 <_impl_backend$services$canvas_collaboration$discussions$$$function__5_read_summary+0x210>
100697e78:     	ldr	x8, [x26, #0x18]
100697e7c:     	cmp	x8, x22
100697e80:     	b.eq	0x100697ee4 <_impl_backend$services$canvas_collaboration$discussions$$$function__5_read_summary+0x24c>
100697e84:     	mov	x0, x22
100697e88:     	bl	0x102443930 <_MAKE_TRACEBACK>
100697e8c:     	str	x26, [x0, #0x10]
100697e90:     	ldr	x8, [x26]
100697e94:     	add	x8, x8, #0x1
100697e98:     	str	x8, [x26]
100697e9c:     	ldr	x8, [sp, #0xb0]
100697ea0:     	cbnz	x8, 0x100697eb8 <_impl_backend$services$canvas_collaboration$discussions$$$function__5_read_summary+0x220>
100697ea4:     	b	0x100697ee0 <_impl_backend$services$canvas_collaboration$discussions$$$function__5_read_summary+0x248>
100697ea8:     	mov	x0, x22
100697eac:     	bl	0x102443930 <_MAKE_TRACEBACK>
100697eb0:     	ldr	x8, [sp, #0xb0]
100697eb4:     	cbz	x8, 0x100697ee0 <_impl_backend$services$canvas_collaboration$discussions$$$function__5_read_summary+0x248>
100697eb8:     	ldr	x9, [x8]
100697ebc:     	subs	x9, x9, #0x1
100697ec0:     	str	x9, [x8]
100697ec4:     	b.ne	0x100697ee0 <_impl_backend$services$canvas_collaboration$discussions$$$function__5_read_summary+0x248>
100697ec8:     	ldr	x9, [x8, #0x8]
100697ecc:     	ldr	x9, [x9, #0x30]
100697ed0:     	mov	x26, x0
100697ed4:     	mov	x0, x8
100697ed8:     	blr	x9
100697edc:     	mov	x0, x26
100697ee0:     	str	x0, [sp, #0xb0]
100697ee4:     	stp	x24, x25, [sp, #0x18]
100697ee8:     	stp	x19, x23, [sp, #0x8]
100697eec:     	str	x20, [sp]
100697ef0:     	adrp	x1, 0x102599000 <dyld_stub_binder+0x102599000>
100697ef4:     	add	x1, x1, #0xbcc
100697ef8:     	mov	x0, x22
100697efc:     	bl	0x102408294 <_Nuitka_Frame_AttachLocals>
100697f00:     	ldr	x0, [x28, #0x5d8]
100697f04:     	cmp	x22, x0
100697f08:     	b.ne	0x100697f2c <_impl_backend$services$canvas_collaboration$discussions$$$function__5_read_summary+0x294>
100697f0c:     	ldr	x8, [x0]
100697f10:     	subs	x8, x8, #0x1
100697f14:     	str	x8, [x0]
100697f18:     	b.ne	0x100697f28 <_impl_backend$services$canvas_collaboration$discussions$$$function__5_read_summary+0x290>
100697f1c:     	ldr	x8, [x0, #0x8]
100697f20:     	ldr	x8, [x8, #0x30]
100697f24:     	blr	x8
100697f28:     	str	xzr, [x28, #0x5d8]
100697f2c:     	ldr	x8, [x21, #0x38]
100697f30:     	ldr	x9, [x8, #0x8]
100697f34:     	ldp	x22, x9, [x9, #0x28]
100697f38:     	str	x9, [x8, #0x8]
100697f3c:     	mov	w8, #-0x1               ; =-1
100697f40:     	str	w8, [x22, #0x40]
100697f44:     	ldr	x0, [x22, #0x10]
100697f48:     	cbz	x0, 0x100697f60 <_impl_backend$services$canvas_collaboration$discussions$$$function__5_read_summary+0x2c8>
100697f4c:     	str	xzr, [x22, #0x10]
100697f50:     	ldr	x8, [x0]
100697f54:     	subs	x8, x8, #0x1
100697f58:     	str	x8, [x0]
100697f5c:     	b.eq	0x100698130 <_impl_backend$services$canvas_collaboration$discussions$$$function__5_read_summary+0x498>
100697f60:     	ldr	x8, [x22]
100697f64:     	subs	x8, x8, #0x1
100697f68:     	str	x8, [x22]
100697f6c:     	b.ne	0x100697f80 <_impl_backend$services$canvas_collaboration$discussions$$$function__5_read_summary+0x2e8>
100697f70:     	ldr	x8, [x22, #0x8]
100697f74:     	ldr	x8, [x8, #0x30]
100697f78:     	mov	x0, x22
100697f7c:     	blr	x8
100697f80:     	str	xzr, [x22, #0x88]
100697f84:     	ldr	q0, [sp, #0xa0]
100697f88:     	str	q0, [sp, #0x40]
100697f8c:     	ldr	x8, [sp, #0xb0]
100697f90:     	str	x8, [sp, #0x50]
100697f94:     	stp	xzr, xzr, [sp, #0xa0]
100697f98:     	str	xzr, [sp, #0xb0]
100697f9c:     	cbz	x23, 0x100697fc0 <_impl_backend$services$canvas_collaboration$discussions$$$function__5_read_summary+0x328>
100697fa0:     	ldr	x8, [x23]
100697fa4:     	subs	x8, x8, #0x1
100697fa8:     	str	x8, [x23]
100697fac:     	b.ne	0x100697fc0 <_impl_backend$services$canvas_collaboration$discussions$$$function__5_read_summary+0x328>
100697fb0:     	ldr	x8, [x23, #0x8]
100697fb4:     	ldr	x8, [x8, #0x30]
100697fb8:     	mov	x0, x23
100697fbc:     	blr	x8
100697fc0:     	cbz	x24, 0x100697fe4 <_impl_backend$services$canvas_collaboration$discussions$$$function__5_read_summary+0x34c>
100697fc4:     	ldr	x8, [x24]
100697fc8:     	subs	x8, x8, #0x1
100697fcc:     	str	x8, [x24]
100697fd0:     	b.ne	0x100697fe4 <_impl_backend$services$canvas_collaboration$discussions$$$function__5_read_summary+0x34c>
100697fd4:     	ldr	x8, [x24, #0x8]
100697fd8:     	ldr	x8, [x8, #0x30]
100697fdc:     	mov	x0, x24
100697fe0:     	blr	x8
100697fe4:     	cbz	x25, 0x100698008 <_impl_backend$services$canvas_collaboration$discussions$$$function__5_read_summary+0x370>
100697fe8:     	ldr	x8, [x25]
100697fec:     	subs	x8, x8, #0x1
100697ff0:     	str	x8, [x25]
100697ff4:     	b.ne	0x100698008 <_impl_backend$services$canvas_collaboration$discussions$$$function__5_read_summary+0x370>
100697ff8:     	ldr	x8, [x25, #0x8]
100697ffc:     	ldr	x8, [x8, #0x30]
100698000:     	mov	x0, x25
100698004:     	blr	x8
100698008:     	ldr	q0, [sp, #0x40]
10069800c:     	str	q0, [sp, #0xa0]
100698010:     	ldr	x8, [sp, #0x50]
100698014:     	str	x8, [sp, #0xb0]
100698018:     	ldr	x8, [x20]
10069801c:     	subs	x8, x8, #0x1
100698020:     	str	x8, [x20]
100698024:     	b.eq	0x1006980fc <_impl_backend$services$canvas_collaboration$discussions$$$function__5_read_summary+0x464>
100698028:     	ldr	x8, [x19]
10069802c:     	subs	x8, x8, #0x1
100698030:     	str	x8, [x19]
100698034:     	b.eq	0x10069811c <_impl_backend$services$canvas_collaboration$discussions$$$function__5_read_summary+0x484>
100698038:     	ldr	x8, [sp, #0xb0]
10069803c:     	ldp	x0, x20, [x21, #0x60]
100698040:     	ldr	x19, [x21, #0x70]
100698044:     	ldr	q0, [sp, #0xa0]
100698048:     	str	q0, [x21, #0x60]
10069804c:     	str	x8, [x21, #0x70]
100698050:     	cbz	x0, 0x100698070 <_impl_backend$services$canvas_collaboration$discussions$$$function__5_read_summary+0x3d8>
100698054:     	ldr	x8, [x0]
100698058:     	subs	x8, x8, #0x1
10069805c:     	str	x8, [x0]
100698060:     	b.ne	0x100698070 <_impl_backend$services$canvas_collaboration$discussions$$$function__5_read_summary+0x3d8>
100698064:     	ldr	x8, [x0, #0x8]
100698068:     	ldr	x8, [x8, #0x30]
10069806c:     	blr	x8
100698070:     	cbz	x20, 0x100698094 <_impl_backend$services$canvas_collaboration$discussions$$$function__5_read_summary+0x3fc>
100698074:     	ldr	x8, [x20]
100698078:     	subs	x8, x8, #0x1
10069807c:     	str	x8, [x20]
100698080:     	b.ne	0x100698094 <_impl_backend$services$canvas_collaboration$discussions$$$function__5_read_summary+0x3fc>
100698084:     	ldr	x8, [x20, #0x8]
100698088:     	ldr	x8, [x8, #0x30]
10069808c:     	mov	x0, x20
100698090:     	blr	x8
100698094:     	mov	x0, #0x0                ; =0
100698098:     	cbz	x19, 0x1006980c4 <_impl_backend$services$canvas_collaboration$discussions$$$function__5_read_summary+0x42c>
10069809c:     	ldr	x8, [x19]
1006980a0:     	subs	x8, x8, #0x1
1006980a4:     	str	x8, [x19]
1006980a8:     	b.ne	0x1006980c4 <_impl_backend$services$canvas_collaboration$discussions$$$function__5_read_summary+0x42c>
1006980ac:     	ldr	x8, [x19, #0x8]
1006980b0:     	ldr	x8, [x8, #0x30]
1006980b4:     	mov	x20, x0
1006980b8:     	mov	x0, x19
1006980bc:     	blr	x8
1006980c0:     	mov	x0, x20
1006980c4:     	ldur	x8, [x29, #-0x60]
1006980c8:     	adrp	x9, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
1006980cc:     	ldr	x9, [x9, #0x10]
1006980d0:     	ldr	x9, [x9]
1006980d4:     	cmp	x9, x8
1006980d8:     	b.ne	0x100698c08 <_impl_backend$services$canvas_collaboration$discussions$$$function__5_read_summary+0xf70>
1006980dc:     	ldp	x29, x30, [sp, #0x140]
1006980e0:     	ldp	x20, x19, [sp, #0x130]
1006980e4:     	ldp	x22, x21, [sp, #0x120]
1006980e8:     	ldp	x24, x23, [sp, #0x110]
1006980ec:     	ldp	x26, x25, [sp, #0x100]
1006980f0:     	ldp	x28, x27, [sp, #0xf0]
1006980f4:     	add	sp, sp, #0x150
1006980f8:     	ret
1006980fc:     	ldr	x8, [x20, #0x8]
100698100:     	ldr	x8, [x8, #0x30]
100698104:     	mov	x0, x20
100698108:     	blr	x8
10069810c:     	ldr	x8, [x19]
100698110:     	subs	x8, x8, #0x1
100698114:     	str	x8, [x19]
100698118:     	b.ne	0x100698038 <_impl_backend$services$canvas_collaboration$discussions$$$function__5_read_summary+0x3a0>
10069811c:     	ldr	x8, [x19, #0x8]
100698120:     	ldr	x8, [x8, #0x30]
100698124:     	mov	x0, x19
100698128:     	blr	x8
10069812c:     	b	0x100698038 <_impl_backend$services$canvas_collaboration$discussions$$$function__5_read_summary+0x3a0>
100698130:     	ldr	x8, [x0, #0x8]
100698134:     	ldr	x8, [x8, #0x30]
100698138:     	blr	x8
10069813c:     	ldr	x8, [x22]
100698140:     	subs	x8, x8, #0x1
100698144:     	str	x8, [x22]
100698148:     	b.ne	0x100697f80 <_impl_backend$services$canvas_collaboration$discussions$$$function__5_read_summary+0x2e8>
10069814c:     	b	0x100697f70 <_impl_backend$services$canvas_collaboration$discussions$$$function__5_read_summary+0x2d8>
100698150:     	mov	x0, x23
100698154:     	bl	0x1024941ec <_MAKE_ITERATOR>
100698158:     	mov	x24, x0
10069815c:     	ldr	x8, [x23]
100698160:     	subs	x8, x8, #0x1
100698164:     	str	x8, [x23]
100698168:     	b.ne	0x10069817c <_impl_backend$services$canvas_collaboration$discussions$$$function__5_read_summary+0x4e4>
10069816c:     	ldr	x8, [x23, #0x8]
100698170:     	ldr	x8, [x8, #0x30]
100698174:     	mov	x0, x23
100698178:     	blr	x8
10069817c:     	cbz	x24, 0x100697e2c <_impl_backend$services$canvas_collaboration$discussions$$$function__5_read_summary+0x194>
100698180:     	mov	x0, x21
100698184:     	mov	x1, #0x0                ; =0
100698188:     	bl	0x102411438 <_MAKE_LIST_EMPTY>
10069818c:     	mov	x23, x0
100698190:     	mov	x26, #0x0               ; =0
100698194:     	b	0x1006981a4 <_impl_backend$services$canvas_collaboration$discussions$$$function__5_read_summary+0x50c>
100698198:     	ldr	x1, [x21, #0x90]
10069819c:     	mov	x26, x25
1006981a0:     	cbnz	x1, 0x100698644 <_impl_backend$services$canvas_collaboration$discussions$$$function__5_read_summary+0x9ac>
1006981a4:     	ldr	x8, [x24, #0x8]
1006981a8:     	ldr	x8, [x8, #0xe0]
1006981ac:     	cbz	x8, 0x100698380 <_impl_backend$services$canvas_collaboration$discussions$$$function__5_read_summary+0x6e8>
1006981b0:     	mov	x0, x24
1006981b4:     	blr	x8
1006981b8:     	cbz	x0, 0x100698390 <_impl_backend$services$canvas_collaboration$discussions$$$function__5_read_summary+0x6f8>
1006981bc:     	mov	x25, x0
1006981c0:     	cbz	x26, 0x100698214 <_impl_backend$services$canvas_collaboration$discussions$$$function__5_read_summary+0x57c>
1006981c4:     	ldr	x8, [x26]
1006981c8:     	subs	x8, x8, #0x1
1006981cc:     	str	x8, [x26]
1006981d0:     	b.ne	0x1006981e4 <_impl_backend$services$canvas_collaboration$discussions$$$function__5_read_summary+0x54c>
1006981d4:     	ldr	x8, [x26, #0x8]
1006981d8:     	ldr	x8, [x8, #0x30]
1006981dc:     	mov	x0, x26
1006981e0:     	blr	x8
1006981e4:     	ldr	x8, [x25]
1006981e8:     	add	x8, x8, #0x1
1006981ec:     	str	x8, [x25]
1006981f0:     	ldr	x8, [x26]
1006981f4:     	subs	x8, x8, #0x1
1006981f8:     	str	x8, [x26]
1006981fc:     	b.ne	0x100698220 <_impl_backend$services$canvas_collaboration$discussions$$$function__5_read_summary+0x588>
100698200:     	ldr	x8, [x26, #0x8]
100698204:     	ldr	x8, [x8, #0x30]
100698208:     	mov	x0, x26
10069820c:     	blr	x8
100698210:     	b	0x100698220 <_impl_backend$services$canvas_collaboration$discussions$$$function__5_read_summary+0x588>
100698214:     	ldr	x8, [x25]
100698218:     	add	x8, x8, #0x1
10069821c:     	str	x8, [x25]
100698220:     	mov	x0, x21
100698224:     	mov	x1, x25
100698228:     	mov	x2, #0x0                ; =0
10069822c:     	bl	0x10240eedc <_TO_DICT>
100698230:     	cbz	x0, 0x100698290 <_impl_backend$services$canvas_collaboration$discussions$$$function__5_read_summary+0x5f8>
100698234:     	mov	x1, x0
100698238:     	mov	x0, x23
10069823c:     	bl	0x10241197c <_LIST_APPEND1>
100698240:     	tbz	w0, #0x0, 0x100698290 <_impl_backend$services$canvas_collaboration$discussions$$$function__5_read_summary+0x5f8>
100698244:     	ldr	x26, [x21, #0x10]
100698248:     	ldr	x8, [x26, #0x28]
10069824c:     	add	x8, x8, #0x160
100698250:     	ldar	w8, [x8]
100698254:     	cbnz	w8, 0x100698264 <_impl_backend$services$canvas_collaboration$discussions$$$function__5_read_summary+0x5cc>
100698258:     	add	x8, x26, #0x78
10069825c:     	ldar	w8, [x8]
100698260:     	cbz	w8, 0x100698274 <_impl_backend$services$canvas_collaboration$discussions$$$function__5_read_summary+0x5dc>
100698264:     	bl	0x102592f7c <dyld_stub_binder+0x102592f7c>
100698268:     	tbz	w0, #0x1f, 0x100698274 <_impl_backend$services$canvas_collaboration$discussions$$$function__5_read_summary+0x5dc>
10069826c:     	ldur	x8, [x21, #0x60]
100698270:     	cbnz	x8, 0x100698294 <_impl_backend$services$canvas_collaboration$discussions$$$function__5_read_summary+0x5fc>
100698274:     	add	x8, x26, #0x68
100698278:     	ldar	w8, [x8]
10069827c:     	cbz	w8, 0x100698198 <_impl_backend$services$canvas_collaboration$discussions$$$function__5_read_summary+0x500>
100698280:     	bl	0x1025929b8 <dyld_stub_binder+0x1025929b8>
100698284:     	mov	x0, x21
100698288:     	bl	0x102592994 <dyld_stub_binder+0x102592994>
10069828c:     	b	0x100698198 <_impl_backend$services$canvas_collaboration$discussions$$$function__5_read_summary+0x500>
100698290:     	ldur	x8, [x21, #0x60]
100698294:     	str	x8, [sp, #0xa0]
100698298:     	ldp	x8, x9, [x21, #0x68]
10069829c:     	stur	x9, [x29, #-0x70]
1006982a0:     	stp	xzr, xzr, [x21, #0x68]
1006982a4:     	stur	xzr, [x21, #0x60]
1006982a8:     	stp	x8, xzr, [sp, #0xa8]
1006982ac:     	ldr	q0, [sp, #0xa0]
1006982b0:     	stur	q0, [x29, #-0x80]
1006982b4:     	stp	xzr, xzr, [sp, #0xa0]
1006982b8:     	ldr	x8, [x24]
1006982bc:     	subs	x8, x8, #0x1
1006982c0:     	str	x8, [x24]
1006982c4:     	b.eq	0x100698338 <_impl_backend$services$canvas_collaboration$discussions$$$function__5_read_summary+0x6a0>
1006982c8:     	ldr	x8, [x23]
1006982cc:     	subs	x8, x8, #0x1
1006982d0:     	str	x8, [x23]
1006982d4:     	b.eq	0x100698358 <_impl_backend$services$canvas_collaboration$discussions$$$function__5_read_summary+0x6c0>
1006982d8:     	cbz	x25, 0x10069836c <_impl_backend$services$canvas_collaboration$discussions$$$function__5_read_summary+0x6d4>
1006982dc:     	ldr	x8, [x25]
1006982e0:     	subs	x8, x8, #0x1
1006982e4:     	str	x8, [x25]
1006982e8:     	b.ne	0x1006982fc <_impl_backend$services$canvas_collaboration$discussions$$$function__5_read_summary+0x664>
1006982ec:     	ldr	x8, [x25, #0x8]
1006982f0:     	ldr	x8, [x8, #0x30]
1006982f4:     	mov	x0, x25
1006982f8:     	blr	x8
1006982fc:     	ldur	q0, [x29, #-0x80]
100698300:     	str	q0, [sp, #0x80]
100698304:     	ldur	x8, [x29, #-0x70]
100698308:     	str	x8, [sp, #0x90]
10069830c:     	stp	xzr, xzr, [sp, #0xa8]
100698310:     	str	xzr, [sp, #0xa0]
100698314:     	ldr	x8, [x25]
100698318:     	subs	x8, x8, #0x1
10069831c:     	str	x8, [x25]
100698320:     	b.ne	0x100697e50 <_impl_backend$services$canvas_collaboration$discussions$$$function__5_read_summary+0x1b8>
100698324:     	ldr	x8, [x25, #0x8]
100698328:     	ldr	x8, [x8, #0x30]
10069832c:     	mov	x0, x25
100698330:     	blr	x8
100698334:     	b	0x100697e50 <_impl_backend$services$canvas_collaboration$discussions$$$function__5_read_summary+0x1b8>
100698338:     	ldr	x8, [x24, #0x8]
10069833c:     	ldr	x8, [x8, #0x30]
100698340:     	mov	x0, x24
100698344:     	blr	x8
100698348:     	ldr	x8, [x23]
10069834c:     	subs	x8, x8, #0x1
100698350:     	str	x8, [x23]
100698354:     	b.ne	0x1006982d8 <_impl_backend$services$canvas_collaboration$discussions$$$function__5_read_summary+0x640>
100698358:     	ldr	x8, [x23, #0x8]
10069835c:     	ldr	x8, [x8, #0x30]
100698360:     	mov	x0, x23
100698364:     	blr	x8
100698368:     	cbnz	x25, 0x1006982dc <_impl_backend$services$canvas_collaboration$discussions$$$function__5_read_summary+0x644>
10069836c:     	ldur	q0, [x29, #-0x80]
100698370:     	str	q0, [sp, #0x80]
100698374:     	ldur	x8, [x29, #-0x70]
100698378:     	str	x8, [sp, #0x90]
10069837c:     	b	0x100697e50 <_impl_backend$services$canvas_collaboration$discussions$$$function__5_read_summary+0x1b8>
100698380:     	adrp	x0, 0x102599000 <dyld_stub_binder+0x102599000>
100698384:     	add	x0, x0, #0x9c7
100698388:     	mov	x1, x24
10069838c:     	bl	0x102406f00 <_SET_CURRENT_EXCEPTION_TYPE_COMPLAINT>
100698390:     	mov	x0, x21
100698394:     	bl	0x100693174 <_CHECK_AND_CLEAR_STOP_ITERATION_OCCURRED>
100698398:     	tbz	w0, #0x0, 0x1006983d0 <_impl_backend$services$canvas_collaboration$discussions$$$function__5_read_summary+0x738>
10069839c:     	ldr	x8, [x23]
1006983a0:     	add	x8, x8, #0x1
1006983a4:     	str	x8, [x23]
1006983a8:     	ldr	x8, [x24]
1006983ac:     	subs	x8, x8, #0x1
1006983b0:     	str	x8, [x24]
1006983b4:     	b.eq	0x1006983e0 <_impl_backend$services$canvas_collaboration$discussions$$$function__5_read_summary+0x748>
1006983b8:     	ldr	x8, [x23]
1006983bc:     	subs	x8, x8, #0x1
1006983c0:     	str	x8, [x23]
1006983c4:     	b.eq	0x100698400 <_impl_backend$services$canvas_collaboration$discussions$$$function__5_read_summary+0x768>
1006983c8:     	cbnz	x26, 0x100698414 <_impl_backend$services$canvas_collaboration$discussions$$$function__5_read_summary+0x77c>
1006983cc:     	b	0x100698454 <_impl_backend$services$canvas_collaboration$discussions$$$function__5_read_summary+0x7bc>
1006983d0:     	ldur	x8, [x21, #0x60]
1006983d4:     	str	x8, [sp, #0xa0]
1006983d8:     	mov	x25, x26
1006983dc:     	b	0x100698298 <_impl_backend$services$canvas_collaboration$discussions$$$function__5_read_summary+0x600>
1006983e0:     	ldr	x8, [x24, #0x8]
1006983e4:     	ldr	x8, [x8, #0x30]
1006983e8:     	mov	x0, x24
1006983ec:     	blr	x8
1006983f0:     	ldr	x8, [x23]
1006983f4:     	subs	x8, x8, #0x1
1006983f8:     	str	x8, [x23]
1006983fc:     	b.ne	0x1006983c8 <_impl_backend$services$canvas_collaboration$discussions$$$function__5_read_summary+0x730>
100698400:     	ldr	x8, [x23, #0x8]
100698404:     	ldr	x8, [x8, #0x30]
100698408:     	mov	x0, x23
10069840c:     	blr	x8
100698410:     	cbz	x26, 0x100698454 <_impl_backend$services$canvas_collaboration$discussions$$$function__5_read_summary+0x7bc>
100698414:     	ldr	x8, [x26]
100698418:     	subs	x8, x8, #0x1
10069841c:     	str	x8, [x26]
100698420:     	b.ne	0x100698438 <_impl_backend$services$canvas_collaboration$discussions$$$function__5_read_summary+0x7a0>
100698424:     	ldr	x8, [x26, #0x8]
100698428:     	ldr	x8, [x8, #0x30]
10069842c:     	mov	x0, x26
100698430:     	blr	x8
100698434:     	ldr	x8, [x26]
100698438:     	subs	x8, x8, #0x1
10069843c:     	str	x8, [x26]
100698440:     	b.ne	0x100698454 <_impl_backend$services$canvas_collaboration$discussions$$$function__5_read_summary+0x7bc>
100698444:     	ldr	x8, [x26, #0x8]
100698448:     	ldr	x8, [x8, #0x30]
10069844c:     	mov	x0, x26
100698450:     	blr	x8
100698454:     	ldr	x24, [x27, #0xf0]
100698458:     	mov	x0, x21
10069845c:     	mov	w1, #0x1                ; =1
100698460:     	bl	0x102416350 <_MAKE_TUPLE_EMPTY>
100698464:     	mov	x25, x0
100698468:     	ldr	x8, [x19]
10069846c:     	add	x8, x8, #0x1
100698470:     	str	x8, [x19]
100698474:     	str	x19, [x0, #0x18]
100698478:     	mov	w8, #0x27               ; =39
10069847c:     	str	w8, [x22, #0x28]
100698480:     	stp	x24, x0, [x29, #-0x80]
100698484:     	ldr	x2, [x27]
100698488:     	sub	x3, x29, #0x80
10069848c:     	mov	x0, x21
100698490:     	mov	x1, x20
100698494:     	bl	0x102575604 <_CALL_METHOD_WITH_ARGS2>
100698498:     	mov	x24, x0
10069849c:     	ldr	x8, [x25]
1006984a0:     	subs	x8, x8, #0x1
1006984a4:     	str	x8, [x25]
1006984a8:     	b.ne	0x1006984bc <_impl_backend$services$canvas_collaboration$discussions$$$function__5_read_summary+0x824>
1006984ac:     	ldr	x8, [x25, #0x8]
1006984b0:     	ldr	x8, [x8, #0x30]
1006984b4:     	mov	x0, x25
1006984b8:     	blr	x8
1006984bc:     	cbnz	x24, 0x100698504 <_impl_backend$services$canvas_collaboration$discussions$$$function__5_read_summary+0x86c>
1006984c0:     	ldr	q0, [x21, #0x60]
1006984c4:     	str	q0, [sp, #0xa0]
1006984c8:     	ldr	x8, [x21, #0x70]
1006984cc:     	str	x8, [sp, #0xb0]
1006984d0:     	stp	xzr, xzr, [x21, #0x68]
1006984d4:     	stur	xzr, [x21, #0x60]
1006984d8:     	str	x8, [sp, #0x90]
1006984dc:     	ldr	q0, [sp, #0xa0]
1006984e0:     	str	q0, [sp, #0x80]
1006984e4:     	mov	x25, #0x0               ; =0
1006984e8:     	mov	x24, #0x0               ; =0
1006984ec:     	ldr	q0, [sp, #0x80]
1006984f0:     	str	q0, [sp, #0xa0]
1006984f4:     	ldr	x8, [sp, #0x90]
1006984f8:     	str	x8, [sp, #0xb0]
1006984fc:     	mov	w1, #0x27               ; =39
100698500:     	b	0x100697e70 <_impl_backend$services$canvas_collaboration$discussions$$$function__5_read_summary+0x1d8>
100698504:     	mov	x0, x24
100698508:     	bl	0x1024941ec <_MAKE_ITERATOR>
10069850c:     	mov	x25, x0
100698510:     	ldr	x8, [x24]
100698514:     	subs	x8, x8, #0x1
100698518:     	str	x8, [x24]
10069851c:     	b.ne	0x100698530 <_impl_backend$services$canvas_collaboration$discussions$$$function__5_read_summary+0x898>
100698520:     	ldr	x8, [x24, #0x8]
100698524:     	ldr	x8, [x8, #0x30]
100698528:     	mov	x0, x24
10069852c:     	blr	x8
100698530:     	cbz	x25, 0x1006984c0 <_impl_backend$services$canvas_collaboration$discussions$$$function__5_read_summary+0x828>
100698534:     	mov	x0, x21
100698538:     	mov	x1, #0x0                ; =0
10069853c:     	bl	0x102411438 <_MAKE_LIST_EMPTY>
100698540:     	mov	x24, x0
100698544:     	mov	x27, #0x0               ; =0
100698548:     	b	0x100698558 <_impl_backend$services$canvas_collaboration$discussions$$$function__5_read_summary+0x8c0>
10069854c:     	ldr	x1, [x21, #0x90]
100698550:     	mov	x27, x26
100698554:     	cbnz	x1, 0x100698c0c <_impl_backend$services$canvas_collaboration$discussions$$$function__5_read_summary+0xf74>
100698558:     	ldr	x8, [x25, #0x8]
10069855c:     	ldr	x8, [x8, #0xe0]
100698560:     	cbz	x8, 0x100698664 <_impl_backend$services$canvas_collaboration$discussions$$$function__5_read_summary+0x9cc>
100698564:     	mov	x0, x25
100698568:     	blr	x8
10069856c:     	cbz	x0, 0x100698674 <_impl_backend$services$canvas_collaboration$discussions$$$function__5_read_summary+0x9dc>
100698570:     	mov	x26, x0
100698574:     	cbz	x27, 0x1006985c8 <_impl_backend$services$canvas_collaboration$discussions$$$function__5_read_summary+0x930>
100698578:     	ldr	x8, [x27]
10069857c:     	subs	x8, x8, #0x1
100698580:     	str	x8, [x27]
100698584:     	b.ne	0x100698598 <_impl_backend$services$canvas_collaboration$discussions$$$function__5_read_summary+0x900>
100698588:     	ldr	x8, [x27, #0x8]
10069858c:     	ldr	x8, [x8, #0x30]
100698590:     	mov	x0, x27
100698594:     	blr	x8
100698598:     	ldr	x8, [x26]
10069859c:     	add	x8, x8, #0x1
1006985a0:     	str	x8, [x26]
1006985a4:     	ldr	x8, [x27]
1006985a8:     	subs	x8, x8, #0x1
1006985ac:     	str	x8, [x27]
1006985b0:     	b.ne	0x1006985d4 <_impl_backend$services$canvas_collaboration$discussions$$$function__5_read_summary+0x93c>
1006985b4:     	ldr	x8, [x27, #0x8]
1006985b8:     	ldr	x8, [x8, #0x30]
1006985bc:     	mov	x0, x27
1006985c0:     	blr	x8
1006985c4:     	b	0x1006985d4 <_impl_backend$services$canvas_collaboration$discussions$$$function__5_read_summary+0x93c>
1006985c8:     	ldr	x8, [x26]
1006985cc:     	add	x8, x8, #0x1
1006985d0:     	str	x8, [x26]
1006985d4:     	mov	x0, x21
1006985d8:     	mov	x1, x26
1006985dc:     	mov	x2, #0x0                ; =0
1006985e0:     	bl	0x10240eedc <_TO_DICT>
1006985e4:     	cbz	x0, 0x100698658 <_impl_backend$services$canvas_collaboration$discussions$$$function__5_read_summary+0x9c0>
1006985e8:     	mov	x1, x0
1006985ec:     	mov	x0, x24
1006985f0:     	bl	0x10241197c <_LIST_APPEND1>
1006985f4:     	tbz	w0, #0x0, 0x100698658 <_impl_backend$services$canvas_collaboration$discussions$$$function__5_read_summary+0x9c0>
1006985f8:     	ldr	x27, [x21, #0x10]
1006985fc:     	ldr	x8, [x27, #0x28]
100698600:     	add	x8, x8, #0x160
100698604:     	ldar	w8, [x8]
100698608:     	cbnz	w8, 0x100698618 <_impl_backend$services$canvas_collaboration$discussions$$$function__5_read_summary+0x980>
10069860c:     	add	x8, x27, #0x78
100698610:     	ldar	w8, [x8]
100698614:     	cbz	w8, 0x100698628 <_impl_backend$services$canvas_collaboration$discussions$$$function__5_read_summary+0x990>
100698618:     	bl	0x102592f7c <dyld_stub_binder+0x102592f7c>
10069861c:     	tbz	w0, #0x1f, 0x100698628 <_impl_backend$services$canvas_collaboration$discussions$$$function__5_read_summary+0x990>
100698620:     	ldur	x8, [x21, #0x60]
100698624:     	cbnz	x8, 0x10069865c <_impl_backend$services$canvas_collaboration$discussions$$$function__5_read_summary+0x9c4>
100698628:     	add	x8, x27, #0x68
10069862c:     	ldar	w8, [x8]
100698630:     	cbz	w8, 0x10069854c <_impl_backend$services$canvas_collaboration$discussions$$$function__5_read_summary+0x8b4>
100698634:     	bl	0x1025929b8 <dyld_stub_binder+0x1025929b8>
100698638:     	mov	x0, x21
10069863c:     	bl	0x102592994 <dyld_stub_binder+0x102592994>
100698640:     	b	0x10069854c <_impl_backend$services$canvas_collaboration$discussions$$$function__5_read_summary+0x8b4>
100698644:     	str	xzr, [x21, #0x90]
100698648:     	mov	x0, x21
10069864c:     	bl	0x100693644 <_SET_CURRENT_EXCEPTION_TYPE0>
100698650:     	ldr	x8, [x21, #0x60]
100698654:     	b	0x100698294 <_impl_backend$services$canvas_collaboration$discussions$$$function__5_read_summary+0x5fc>
100698658:     	ldur	x8, [x21, #0x60]
10069865c:     	str	x8, [sp, #0xa0]
100698660:     	b	0x10069868c <_impl_backend$services$canvas_collaboration$discussions$$$function__5_read_summary+0x9f4>
100698664:     	adrp	x0, 0x102599000 <dyld_stub_binder+0x102599000>
100698668:     	add	x0, x0, #0x9c7
10069866c:     	mov	x1, x25
100698670:     	bl	0x102406f00 <_SET_CURRENT_EXCEPTION_TYPE_COMPLAINT>
100698674:     	mov	x0, x21
100698678:     	bl	0x100693174 <_CHECK_AND_CLEAR_STOP_ITERATION_OCCURRED>
10069867c:     	tbnz	w0, #0x0, 0x100698774 <_impl_backend$services$canvas_collaboration$discussions$$$function__5_read_summary+0xadc>
100698680:     	ldur	x8, [x21, #0x60]
100698684:     	str	x8, [sp, #0xa0]
100698688:     	mov	x26, x27
10069868c:     	ldp	x8, x9, [x21, #0x68]
100698690:     	stur	x9, [x29, #-0x70]
100698694:     	stp	xzr, xzr, [x21, #0x68]
100698698:     	stur	xzr, [x21, #0x60]
10069869c:     	stp	x8, xzr, [sp, #0xa8]
1006986a0:     	ldr	q0, [sp, #0xa0]
1006986a4:     	stur	q0, [x29, #-0x80]
1006986a8:     	stp	xzr, xzr, [sp, #0xa0]
1006986ac:     	ldr	x8, [x25]
1006986b0:     	subs	x8, x8, #0x1
1006986b4:     	str	x8, [x25]
1006986b8:     	b.eq	0x10069872c <_impl_backend$services$canvas_collaboration$discussions$$$function__5_read_summary+0xa94>
1006986bc:     	ldr	x8, [x24]
1006986c0:     	subs	x8, x8, #0x1
1006986c4:     	str	x8, [x24]
1006986c8:     	b.eq	0x10069874c <_impl_backend$services$canvas_collaboration$discussions$$$function__5_read_summary+0xab4>
1006986cc:     	cbz	x26, 0x100698760 <_impl_backend$services$canvas_collaboration$discussions$$$function__5_read_summary+0xac8>
1006986d0:     	ldr	x8, [x26]
1006986d4:     	subs	x8, x8, #0x1
1006986d8:     	str	x8, [x26]
1006986dc:     	b.ne	0x1006986f0 <_impl_backend$services$canvas_collaboration$discussions$$$function__5_read_summary+0xa58>
1006986e0:     	ldr	x8, [x26, #0x8]
1006986e4:     	ldr	x8, [x8, #0x30]
1006986e8:     	mov	x0, x26
1006986ec:     	blr	x8
1006986f0:     	ldur	q0, [x29, #-0x80]
1006986f4:     	str	q0, [sp, #0x80]
1006986f8:     	ldur	x8, [x29, #-0x70]
1006986fc:     	str	x8, [sp, #0x90]
100698700:     	stp	xzr, xzr, [sp, #0xa8]
100698704:     	str	xzr, [sp, #0xa0]
100698708:     	ldr	x8, [x26]
10069870c:     	subs	x8, x8, #0x1
100698710:     	str	x8, [x26]
100698714:     	b.ne	0x1006984e4 <_impl_backend$services$canvas_collaboration$discussions$$$function__5_read_summary+0x84c>
100698718:     	ldr	x8, [x26, #0x8]
10069871c:     	ldr	x8, [x8, #0x30]
100698720:     	mov	x0, x26
100698724:     	blr	x8
100698728:     	b	0x1006984e4 <_impl_backend$services$canvas_collaboration$discussions$$$function__5_read_summary+0x84c>
10069872c:     	ldr	x8, [x25, #0x8]
100698730:     	ldr	x8, [x8, #0x30]
100698734:     	mov	x0, x25
100698738:     	blr	x8
10069873c:     	ldr	x8, [x24]
100698740:     	subs	x8, x8, #0x1
100698744:     	str	x8, [x24]
100698748:     	b.ne	0x1006986cc <_impl_backend$services$canvas_collaboration$discussions$$$function__5_read_summary+0xa34>
10069874c:     	ldr	x8, [x24, #0x8]
100698750:     	ldr	x8, [x8, #0x30]
100698754:     	mov	x0, x24
100698758:     	blr	x8
10069875c:     	cbnz	x26, 0x1006986d0 <_impl_backend$services$canvas_collaboration$discussions$$$function__5_read_summary+0xa38>
100698760:     	ldur	q0, [x29, #-0x80]
100698764:     	str	q0, [sp, #0x80]
100698768:     	ldur	x8, [x29, #-0x70]
10069876c:     	str	x8, [sp, #0x90]
100698770:     	b	0x1006984e4 <_impl_backend$services$canvas_collaboration$discussions$$$function__5_read_summary+0x84c>
100698774:     	ldr	x8, [x24]
100698778:     	add	x8, x8, #0x1
10069877c:     	str	x8, [x24]
100698780:     	ldr	x8, [x25]
100698784:     	subs	x8, x8, #0x1
100698788:     	str	x8, [x25]
10069878c:     	b.ne	0x1006987b8 <_impl_backend$services$canvas_collaboration$discussions$$$function__5_read_summary+0xb20>
100698790:     	ldr	x8, [x25, #0x8]
100698794:     	ldr	x8, [x8, #0x30]
100698798:     	mov	x0, x25
10069879c:     	blr	x8
1006987a0:     	ldr	x8, [x24]
1006987a4:     	subs	x8, x8, #0x1
1006987a8:     	str	x8, [x24]
1006987ac:     	b.eq	0x1006987c8 <_impl_backend$services$canvas_collaboration$discussions$$$function__5_read_summary+0xb30>
1006987b0:     	cbnz	x27, 0x1006987dc <_impl_backend$services$canvas_collaboration$discussions$$$function__5_read_summary+0xb44>
1006987b4:     	b	0x10069881c <_impl_backend$services$canvas_collaboration$discussions$$$function__5_read_summary+0xb84>
1006987b8:     	ldr	x8, [x24]
1006987bc:     	subs	x8, x8, #0x1
1006987c0:     	str	x8, [x24]
1006987c4:     	b.ne	0x1006987b0 <_impl_backend$services$canvas_collaboration$discussions$$$function__5_read_summary+0xb18>
1006987c8:     	ldr	x8, [x24, #0x8]
1006987cc:     	ldr	x8, [x8, #0x30]
1006987d0:     	mov	x0, x24
1006987d4:     	blr	x8
1006987d8:     	cbz	x27, 0x10069881c <_impl_backend$services$canvas_collaboration$discussions$$$function__5_read_summary+0xb84>
1006987dc:     	ldr	x8, [x27]
1006987e0:     	subs	x8, x8, #0x1
1006987e4:     	str	x8, [x27]
1006987e8:     	b.ne	0x100698800 <_impl_backend$services$canvas_collaboration$discussions$$$function__5_read_summary+0xb68>
1006987ec:     	ldr	x8, [x27, #0x8]
1006987f0:     	ldr	x8, [x8, #0x30]
1006987f4:     	mov	x0, x27
1006987f8:     	blr	x8
1006987fc:     	ldr	x8, [x27]
100698800:     	subs	x8, x8, #0x1
100698804:     	str	x8, [x27]
100698808:     	b.ne	0x10069881c <_impl_backend$services$canvas_collaboration$discussions$$$function__5_read_summary+0xb84>
10069880c:     	ldr	x8, [x27, #0x8]
100698810:     	ldr	x8, [x8, #0x30]
100698814:     	mov	x0, x27
100698818:     	blr	x8
10069881c:     	mov	x0, x24
100698820:     	bl	0x1024941ec <_MAKE_ITERATOR>
100698824:     	str	x0, [sp, #0x30]
100698828:     	cbz	x0, 0x100698be4 <_impl_backend$services$canvas_collaboration$discussions$$$function__5_read_summary+0xf4c>
10069882c:     	mov	x27, #0x0               ; =0
100698830:     	ldr	x8, [sp, #0x30]
100698834:     	ldr	x8, [x8, #0x8]
100698838:     	ldr	x8, [x8, #0xe0]
10069883c:     	cbz	x8, 0x100698e00 <_impl_backend$services$canvas_collaboration$discussions$$$function__5_read_summary+0x1168>
100698840:     	ldr	x0, [sp, #0x30]
100698844:     	blr	x8
100698848:     	cbz	x0, 0x100698e10 <_impl_backend$services$canvas_collaboration$discussions$$$function__5_read_summary+0x1178>
10069884c:     	mov	x25, x0
100698850:     	cbz	x27, 0x1006988a4 <_impl_backend$services$canvas_collaboration$discussions$$$function__5_read_summary+0xc0c>
100698854:     	ldr	x8, [x27]
100698858:     	subs	x8, x8, #0x1
10069885c:     	str	x8, [x27]
100698860:     	b.ne	0x100698874 <_impl_backend$services$canvas_collaboration$discussions$$$function__5_read_summary+0xbdc>
100698864:     	ldr	x8, [x27, #0x8]
100698868:     	ldr	x8, [x8, #0x30]
10069886c:     	mov	x0, x27
100698870:     	blr	x8
100698874:     	ldr	x8, [x25]
100698878:     	add	x8, x8, #0x1
10069887c:     	str	x8, [x25]
100698880:     	ldr	x8, [x27]
100698884:     	subs	x8, x8, #0x1
100698888:     	str	x8, [x27]
10069888c:     	b.ne	0x1006988b0 <_impl_backend$services$canvas_collaboration$discussions$$$function__5_read_summary+0xc18>
100698890:     	ldr	x8, [x27, #0x8]
100698894:     	ldr	x8, [x8, #0x30]
100698898:     	mov	x0, x27
10069889c:     	blr	x8
1006988a0:     	b	0x1006988b0 <_impl_backend$services$canvas_collaboration$discussions$$$function__5_read_summary+0xc18>
1006988a4:     	ldr	x8, [x25]
1006988a8:     	add	x8, x8, #0x1
1006988ac:     	str	x8, [x25]
1006988b0:     	bl	0x1006948fc <_module_var_accessor_backend$services$canvas_collaboration$discussions$json>
1006988b4:     	cbz	x0, 0x100699028 <_impl_backend$services$canvas_collaboration$discussions$$$function__5_read_summary+0x1390>
1006988b8:     	mov	x1, x0
1006988bc:     	adrp	x8, 0x1025fc000 <__MergedGlobals.124+0x580>
1006988c0:     	ldr	x2, [x8, #0x728]
1006988c4:     	mov	x0, x21
1006988c8:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
1006988cc:     	cbz	x0, 0x100698c20 <_impl_backend$services$canvas_collaboration$discussions$$$function__5_read_summary+0xf88>
1006988d0:     	mov	x26, x0
1006988d4:     	adrp	x8, 0x1025fc000 <__MergedGlobals.124+0x580>
1006988d8:     	ldr	x2, [x8, #0x6b8]
1006988dc:     	mov	x0, x21
1006988e0:     	mov	x1, x25
1006988e4:     	bl	0x100694a20 <_LOOKUP_SUBSCRIPT>
1006988e8:     	cbz	x0, 0x100698c70 <_impl_backend$services$canvas_collaboration$discussions$$$function__5_read_summary+0xfd8>
1006988ec:     	mov	x27, x0
1006988f0:     	mov	w8, #0x29               ; =41
1006988f4:     	str	w8, [x22, #0x28]
1006988f8:     	mov	x0, x21
1006988fc:     	mov	x1, x26
100698900:     	mov	x2, x27
100698904:     	bl	0x10256a528 <_CALL_FUNCTION_WITH_SINGLE_ARG>
100698908:     	str	x0, [sp, #0x38]
10069890c:     	ldr	x8, [x26]
100698910:     	subs	x8, x8, #0x1
100698914:     	str	x8, [x26]
100698918:     	b.eq	0x100698938 <_impl_backend$services$canvas_collaboration$discussions$$$function__5_read_summary+0xca0>
10069891c:     	ldr	x8, [x27]
100698920:     	subs	x8, x8, #0x1
100698924:     	str	x8, [x27]
100698928:     	b.eq	0x100698958 <_impl_backend$services$canvas_collaboration$discussions$$$function__5_read_summary+0xcc0>
10069892c:     	ldr	x8, [sp, #0x38]
100698930:     	cbnz	x8, 0x100698970 <_impl_backend$services$canvas_collaboration$discussions$$$function__5_read_summary+0xcd8>
100698934:     	b	0x100698c20 <_impl_backend$services$canvas_collaboration$discussions$$$function__5_read_summary+0xf88>
100698938:     	ldr	x8, [x26, #0x8]
10069893c:     	ldr	x8, [x8, #0x30]
100698940:     	mov	x0, x26
100698944:     	blr	x8
100698948:     	ldr	x8, [x27]
10069894c:     	subs	x8, x8, #0x1
100698950:     	str	x8, [x27]
100698954:     	b.ne	0x10069892c <_impl_backend$services$canvas_collaboration$discussions$$$function__5_read_summary+0xc94>
100698958:     	ldr	x8, [x27, #0x8]
10069895c:     	ldr	x8, [x8, #0x30]
100698960:     	mov	x0, x27
100698964:     	blr	x8
100698968:     	ldr	x8, [sp, #0x38]
10069896c:     	cbz	x8, 0x100698c20 <_impl_backend$services$canvas_collaboration$discussions$$$function__5_read_summary+0xf88>
100698970:     	mov	x0, x21
100698974:     	mov	w1, #0x2                ; =2
100698978:     	bl	0x102416350 <_MAKE_TUPLE_EMPTY>
10069897c:     	str	x0, [sp, #0x28]
100698980:     	ldr	x8, [sp, #0x38]
100698984:     	str	x8, [x0, #0x18]
100698988:     	bl	0x1006948fc <_module_var_accessor_backend$services$canvas_collaboration$discussions$json>
10069898c:     	cbz	x0, 0x100699040 <_impl_backend$services$canvas_collaboration$discussions$$$function__5_read_summary+0x13a8>
100698990:     	mov	x1, x0
100698994:     	adrp	x8, 0x1025fc000 <__MergedGlobals.124+0x580>
100698998:     	ldr	x2, [x8, #0x728]
10069899c:     	mov	x0, x21
1006989a0:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
1006989a4:     	cbz	x0, 0x100698c40 <_impl_backend$services$canvas_collaboration$discussions$$$function__5_read_summary+0xfa8>
1006989a8:     	mov	x26, x0
1006989ac:     	adrp	x8, 0x1025fc000 <__MergedGlobals.124+0x580>
1006989b0:     	ldr	x2, [x8, #0x730]
1006989b4:     	mov	x0, x21
1006989b8:     	mov	x1, x25
1006989bc:     	bl	0x100694a20 <_LOOKUP_SUBSCRIPT>
1006989c0:     	cbz	x0, 0x100698ca8 <_impl_backend$services$canvas_collaboration$discussions$$$function__5_read_summary+0x1010>
1006989c4:     	mov	x27, x0
1006989c8:     	mov	w8, #0x29               ; =41
1006989cc:     	str	w8, [x22, #0x28]
1006989d0:     	mov	x0, x21
1006989d4:     	mov	x1, x26
1006989d8:     	mov	x2, x27
1006989dc:     	bl	0x10256a528 <_CALL_FUNCTION_WITH_SINGLE_ARG>
1006989e0:     	str	x0, [sp, #0x38]
1006989e4:     	ldr	x8, [x26]
1006989e8:     	subs	x8, x8, #0x1
1006989ec:     	str	x8, [x26]
1006989f0:     	b.eq	0x100698a10 <_impl_backend$services$canvas_collaboration$discussions$$$function__5_read_summary+0xd78>
1006989f4:     	ldr	x8, [x27]
1006989f8:     	subs	x8, x8, #0x1
1006989fc:     	str	x8, [x27]
100698a00:     	b.eq	0x100698a30 <_impl_backend$services$canvas_collaboration$discussions$$$function__5_read_summary+0xd98>
100698a04:     	ldr	x8, [sp, #0x38]
100698a08:     	cbnz	x8, 0x100698a48 <_impl_backend$services$canvas_collaboration$discussions$$$function__5_read_summary+0xdb0>
100698a0c:     	b	0x100698c40 <_impl_backend$services$canvas_collaboration$discussions$$$function__5_read_summary+0xfa8>
100698a10:     	ldr	x8, [x26, #0x8]
100698a14:     	ldr	x8, [x8, #0x30]
100698a18:     	mov	x0, x26
100698a1c:     	blr	x8
100698a20:     	ldr	x8, [x27]
100698a24:     	subs	x8, x8, #0x1
100698a28:     	str	x8, [x27]
100698a2c:     	b.ne	0x100698a04 <_impl_backend$services$canvas_collaboration$discussions$$$function__5_read_summary+0xd6c>
100698a30:     	ldr	x8, [x27, #0x8]
100698a34:     	ldr	x8, [x8, #0x30]
100698a38:     	mov	x0, x27
100698a3c:     	blr	x8
100698a40:     	ldr	x8, [sp, #0x38]
100698a44:     	cbz	x8, 0x100698c40 <_impl_backend$services$canvas_collaboration$discussions$$$function__5_read_summary+0xfa8>
100698a48:     	ldr	x27, [sp, #0x28]
100698a4c:     	ldr	x8, [sp, #0x38]
100698a50:     	str	x8, [x27, #0x20]
100698a54:     	mov	x0, x27
100698a58:     	bl	0x100696af0 <_MAKE_ITERATOR_INFALLIBLE>
100698a5c:     	mov	x26, x0
100698a60:     	ldr	x8, [x27]
100698a64:     	subs	x8, x8, #0x1
100698a68:     	str	x8, [x27]
100698a6c:     	b.ne	0x100698a80 <_impl_backend$services$canvas_collaboration$discussions$$$function__5_read_summary+0xde8>
100698a70:     	ldr	x0, [sp, #0x28]
100698a74:     	ldr	x8, [x0, #0x8]
100698a78:     	ldr	x8, [x8, #0x30]
100698a7c:     	blr	x8
100698a80:     	ldr	x8, [x26, #0x8]
100698a84:     	ldr	x8, [x8, #0xe0]
100698a88:     	mov	x0, x26
100698a8c:     	blr	x8
100698a90:     	mov	x27, x0
100698a94:     	cbz	x0, 0x10069906c <_impl_backend$services$canvas_collaboration$discussions$$$function__5_read_summary+0x13d4>
100698a98:     	ldr	x8, [x26, #0x8]
100698a9c:     	ldr	x8, [x8, #0xe0]
100698aa0:     	mov	x0, x26
100698aa4:     	blr	x8
100698aa8:     	str	x0, [sp, #0x38]
100698aac:     	cbz	x0, 0x100699084 <_impl_backend$services$canvas_collaboration$discussions$$$function__5_read_summary+0x13ec>
100698ab0:     	add	x1, sp, #0xa0
100698ab4:     	mov	x0, x21
100698ab8:     	mov	x2, x26
100698abc:     	mov	w3, #0x2                ; =2
100698ac0:     	bl	0x100696c50 <_UNPACK_ITERATOR_CHECK>
100698ac4:     	tbz	w0, #0x0, 0x1006990a0 <_impl_backend$services$canvas_collaboration$discussions$$$function__5_read_summary+0x1408>
100698ac8:     	ldr	x8, [x26]
100698acc:     	subs	x8, x8, #0x1
100698ad0:     	str	x8, [x26]
100698ad4:     	b.ne	0x100698ae8 <_impl_backend$services$canvas_collaboration$discussions$$$function__5_read_summary+0xe50>
100698ad8:     	ldr	x8, [x26, #0x8]
100698adc:     	ldr	x8, [x8, #0x30]
100698ae0:     	mov	x0, x26
100698ae4:     	blr	x8
100698ae8:     	adrp	x8, 0x1025fc000 <__MergedGlobals.124+0x580>
100698aec:     	ldr	x2, [x8, #0x6b8]
100698af0:     	mov	x0, x21
100698af4:     	mov	x1, x25
100698af8:     	mov	x3, x27
100698afc:     	bl	0x10069912c <_SET_SUBSCRIPT>
100698b00:     	tbz	w0, #0x0, 0x100698dd4 <_impl_backend$services$canvas_collaboration$discussions$$$function__5_read_summary+0x113c>
100698b04:     	ldr	x8, [x27]
100698b08:     	subs	x8, x8, #0x1
100698b0c:     	str	x8, [x27]
100698b10:     	b.ne	0x100698b24 <_impl_backend$services$canvas_collaboration$discussions$$$function__5_read_summary+0xe8c>
100698b14:     	ldr	x8, [x27, #0x8]
100698b18:     	ldr	x8, [x8, #0x30]
100698b1c:     	mov	x0, x27
100698b20:     	blr	x8
100698b24:     	adrp	x8, 0x1025fc000 <__MergedGlobals.124+0x580>
100698b28:     	ldr	x2, [x8, #0x730]
100698b2c:     	mov	x0, x21
100698b30:     	mov	x1, x25
100698b34:     	ldr	x3, [sp, #0x38]
100698b38:     	bl	0x10069912c <_SET_SUBSCRIPT>
100698b3c:     	tbz	w0, #0x0, 0x100698c24 <_impl_backend$services$canvas_collaboration$discussions$$$function__5_read_summary+0xf8c>
100698b40:     	ldr	x9, [sp, #0x38]
100698b44:     	ldr	x8, [x9]
100698b48:     	subs	x8, x8, #0x1
100698b4c:     	str	x8, [x9]
100698b50:     	b.ne	0x100698b64 <_impl_backend$services$canvas_collaboration$discussions$$$function__5_read_summary+0xecc>
100698b54:     	ldr	x0, [sp, #0x38]
100698b58:     	ldr	x8, [x0, #0x8]
100698b5c:     	ldr	x8, [x8, #0x30]
100698b60:     	blr	x8
100698b64:     	ldr	x26, [x21, #0x10]
100698b68:     	ldr	x8, [x26, #0x28]
100698b6c:     	add	x8, x8, #0x160
100698b70:     	ldar	w8, [x8]
100698b74:     	cbnz	w8, 0x100698b84 <_impl_backend$services$canvas_collaboration$discussions$$$function__5_read_summary+0xeec>
100698b78:     	add	x8, x26, #0x78
100698b7c:     	ldar	w8, [x8]
100698b80:     	cbz	w8, 0x100698b94 <_impl_backend$services$canvas_collaboration$discussions$$$function__5_read_summary+0xefc>
100698b84:     	bl	0x102592f7c <dyld_stub_binder+0x102592f7c>
100698b88:     	tbz	w0, #0x1f, 0x100698b94 <_impl_backend$services$canvas_collaboration$discussions$$$function__5_read_summary+0xefc>
100698b8c:     	ldur	x8, [x21, #0x60]
100698b90:     	cbnz	x8, 0x100698bc8 <_impl_backend$services$canvas_collaboration$discussions$$$function__5_read_summary+0xf30>
100698b94:     	add	x8, x26, #0x68
100698b98:     	ldar	w8, [x8]
100698b9c:     	cbz	w8, 0x100698bac <_impl_backend$services$canvas_collaboration$discussions$$$function__5_read_summary+0xf14>
100698ba0:     	bl	0x1025929b8 <dyld_stub_binder+0x1025929b8>
100698ba4:     	mov	x0, x21
100698ba8:     	bl	0x102592994 <dyld_stub_binder+0x102592994>
100698bac:     	ldr	x1, [x21, #0x90]
100698bb0:     	mov	x27, x25
100698bb4:     	cbz	x1, 0x100698830 <_impl_backend$services$canvas_collaboration$discussions$$$function__5_read_summary+0xb98>
100698bb8:     	str	xzr, [x21, #0x90]
100698bbc:     	mov	x0, x21
100698bc0:     	bl	0x100693644 <_SET_CURRENT_EXCEPTION_TYPE0>
100698bc4:     	ldr	x8, [x21, #0x60]
100698bc8:     	str	x8, [sp, #0xa0]
100698bcc:     	ldur	q0, [x21, #0x68]
100698bd0:     	stur	q0, [sp, #0xa8]
100698bd4:     	stp	xzr, xzr, [x21, #0x60]
100698bd8:     	stur	xzr, [x21, #0x70]
100698bdc:     	mov	w26, #0x28              ; =40
100698be0:     	b	0x100698d60 <_impl_backend$services$canvas_collaboration$discussions$$$function__5_read_summary+0x10c8>
100698be4:     	mov	x25, #0x0               ; =0
100698be8:     	ldr	q0, [x21, #0x60]
100698bec:     	str	q0, [sp, #0xa0]
100698bf0:     	ldr	x8, [x21, #0x70]
100698bf4:     	str	x8, [sp, #0xb0]
100698bf8:     	stp	xzr, xzr, [x21, #0x68]
100698bfc:     	stur	xzr, [x21, #0x60]
100698c00:     	mov	w1, #0x28               ; =40
100698c04:     	b	0x100697e70 <_impl_backend$services$canvas_collaboration$discussions$$$function__5_read_summary+0x1d8>
100698c08:     	bl	0x1025930f0 <dyld_stub_binder+0x1025930f0>
100698c0c:     	str	xzr, [x21, #0x90]
100698c10:     	mov	x0, x21
100698c14:     	bl	0x100693644 <_SET_CURRENT_EXCEPTION_TYPE0>
100698c18:     	ldr	x8, [x21, #0x60]
100698c1c:     	b	0x10069865c <_impl_backend$services$canvas_collaboration$discussions$$$function__5_read_summary+0x9c4>
100698c20:     	str	xzr, [sp, #0x38]
100698c24:     	ldr	q0, [x21, #0x60]
100698c28:     	str	q0, [sp, #0xa0]
100698c2c:     	ldr	x8, [x21, #0x70]
100698c30:     	str	x8, [sp, #0xb0]
100698c34:     	stp	xzr, xzr, [x21, #0x68]
100698c38:     	stur	xzr, [x21, #0x60]
100698c3c:     	b	0x100698d08 <_impl_backend$services$canvas_collaboration$discussions$$$function__5_read_summary+0x1070>
100698c40:     	ldr	q0, [x21, #0x60]
100698c44:     	str	q0, [sp, #0xa0]
100698c48:     	ldr	x8, [x21, #0x70]
100698c4c:     	str	x8, [sp, #0xb0]
100698c50:     	stp	xzr, xzr, [x21, #0x68]
100698c54:     	stur	xzr, [x21, #0x60]
100698c58:     	ldr	x9, [sp, #0x28]
100698c5c:     	ldr	x8, [x9]
100698c60:     	subs	x8, x8, #0x1
100698c64:     	str	x8, [x9]
100698c68:     	b.ne	0x100698d04 <_impl_backend$services$canvas_collaboration$discussions$$$function__5_read_summary+0x106c>
100698c6c:     	b	0x100698cf4 <_impl_backend$services$canvas_collaboration$discussions$$$function__5_read_summary+0x105c>
100698c70:     	ldr	q0, [x21, #0x60]
100698c74:     	str	q0, [sp, #0xa0]
100698c78:     	ldr	x8, [x21, #0x70]
100698c7c:     	str	x8, [sp, #0xb0]
100698c80:     	stp	xzr, xzr, [x21, #0x68]
100698c84:     	stur	xzr, [x21, #0x60]
100698c88:     	ldr	x8, [x26]
100698c8c:     	subs	x8, x8, #0x1
100698c90:     	str	x8, [x26]
100698c94:     	b.ne	0x100698d04 <_impl_backend$services$canvas_collaboration$discussions$$$function__5_read_summary+0x106c>
100698c98:     	ldr	x8, [x26, #0x8]
100698c9c:     	ldr	x8, [x8, #0x30]
100698ca0:     	mov	x0, x26
100698ca4:     	b	0x100698d00 <_impl_backend$services$canvas_collaboration$discussions$$$function__5_read_summary+0x1068>
100698ca8:     	ldr	q0, [x21, #0x60]
100698cac:     	str	q0, [sp, #0xa0]
100698cb0:     	ldr	x8, [x21, #0x70]
100698cb4:     	str	x8, [sp, #0xb0]
100698cb8:     	stp	xzr, xzr, [x21, #0x68]
100698cbc:     	stur	xzr, [x21, #0x60]
100698cc0:     	ldr	x8, [x26]
100698cc4:     	subs	x8, x8, #0x1
100698cc8:     	str	x8, [x26]
100698ccc:     	b.ne	0x100698ce0 <_impl_backend$services$canvas_collaboration$discussions$$$function__5_read_summary+0x1048>
100698cd0:     	ldr	x8, [x26, #0x8]
100698cd4:     	ldr	x8, [x8, #0x30]
100698cd8:     	mov	x0, x26
100698cdc:     	blr	x8
100698ce0:     	ldr	x9, [sp, #0x28]
100698ce4:     	ldr	x8, [x9]
100698ce8:     	subs	x8, x8, #0x1
100698cec:     	str	x8, [x9]
100698cf0:     	b.ne	0x100698d04 <_impl_backend$services$canvas_collaboration$discussions$$$function__5_read_summary+0x106c>
100698cf4:     	ldr	x0, [sp, #0x28]
100698cf8:     	ldr	x8, [x0, #0x8]
100698cfc:     	ldr	x8, [x8, #0x30]
100698d00:     	blr	x8
100698d04:     	str	xzr, [sp, #0x38]
100698d08:     	ldr	q0, [sp, #0xa0]
100698d0c:     	str	q0, [sp, #0x80]
100698d10:     	ldr	x8, [sp, #0xb0]
100698d14:     	str	x8, [sp, #0x90]
100698d18:     	stp	xzr, xzr, [sp, #0xa8]
100698d1c:     	str	xzr, [sp, #0xa0]
100698d20:     	ldr	x8, [sp, #0x38]
100698d24:     	cbz	x8, 0x100698d4c <_impl_backend$services$canvas_collaboration$discussions$$$function__5_read_summary+0x10b4>
100698d28:     	ldr	x9, [sp, #0x38]
100698d2c:     	ldr	x8, [x9]
100698d30:     	subs	x8, x8, #0x1
100698d34:     	str	x8, [x9]
100698d38:     	b.ne	0x100698d4c <_impl_backend$services$canvas_collaboration$discussions$$$function__5_read_summary+0x10b4>
100698d3c:     	ldr	x0, [sp, #0x38]
100698d40:     	ldr	x8, [x0, #0x8]
100698d44:     	ldr	x8, [x8, #0x30]
100698d48:     	blr	x8
100698d4c:     	ldr	q0, [sp, #0x80]
100698d50:     	str	q0, [sp, #0xa0]
100698d54:     	ldr	x8, [sp, #0x90]
100698d58:     	str	x8, [sp, #0xb0]
100698d5c:     	mov	w26, #0x29              ; =41
100698d60:     	ldr	q0, [sp, #0xa0]
100698d64:     	str	q0, [sp, #0x60]
100698d68:     	ldr	x8, [sp, #0xb0]
100698d6c:     	str	x8, [sp, #0x70]
100698d70:     	stp	xzr, xzr, [sp, #0xa8]
100698d74:     	str	xzr, [sp, #0xa0]
100698d78:     	ldr	x8, [x25]
100698d7c:     	subs	x8, x8, #0x1
100698d80:     	str	x8, [x25]
100698d84:     	b.ne	0x100698d98 <_impl_backend$services$canvas_collaboration$discussions$$$function__5_read_summary+0x1100>
100698d88:     	ldr	x8, [x25, #0x8]
100698d8c:     	ldr	x8, [x8, #0x30]
100698d90:     	mov	x0, x25
100698d94:     	blr	x8
100698d98:     	ldr	x9, [sp, #0x30]
100698d9c:     	ldr	x8, [x9]
100698da0:     	subs	x8, x8, #0x1
100698da4:     	str	x8, [x9]
100698da8:     	b.ne	0x100698dbc <_impl_backend$services$canvas_collaboration$discussions$$$function__5_read_summary+0x1124>
100698dac:     	ldr	x0, [sp, #0x30]
100698db0:     	ldr	x8, [x0, #0x8]
100698db4:     	ldr	x8, [x8, #0x30]
100698db8:     	blr	x8
100698dbc:     	ldr	q0, [sp, #0x60]
100698dc0:     	str	q0, [sp, #0xa0]
100698dc4:     	ldr	x8, [sp, #0x70]
100698dc8:     	str	x8, [sp, #0xb0]
100698dcc:     	mov	x1, x26
100698dd0:     	b	0x100697e70 <_impl_backend$services$canvas_collaboration$discussions$$$function__5_read_summary+0x1d8>
100698dd4:     	ldr	q0, [x21, #0x60]
100698dd8:     	str	q0, [sp, #0xa0]
100698ddc:     	ldr	x8, [x21, #0x70]
100698de0:     	stp	xzr, xzr, [x21, #0x68]
100698de4:     	stur	xzr, [x21, #0x60]
100698de8:     	str	x8, [sp, #0x90]
100698dec:     	ldr	q0, [sp, #0xa0]
100698df0:     	str	q0, [sp, #0x80]
100698df4:     	stp	xzr, xzr, [sp, #0xa8]
100698df8:     	str	xzr, [sp, #0xa0]
100698dfc:     	b	0x1006990f4 <_impl_backend$services$canvas_collaboration$discussions$$$function__5_read_summary+0x145c>
100698e00:     	adrp	x0, 0x102599000 <dyld_stub_binder+0x102599000>
100698e04:     	add	x0, x0, #0x9c7
100698e08:     	ldr	x1, [sp, #0x30]
100698e0c:     	bl	0x102406f00 <_SET_CURRENT_EXCEPTION_TYPE_COMPLAINT>
100698e10:     	mov	x0, x21
100698e14:     	bl	0x100693174 <_CHECK_AND_CLEAR_STOP_ITERATION_OCCURRED>
100698e18:     	tbz	w0, #0x0, 0x100698f28 <_impl_backend$services$canvas_collaboration$discussions$$$function__5_read_summary+0x1290>
100698e1c:     	cbz	x27, 0x100698e40 <_impl_backend$services$canvas_collaboration$discussions$$$function__5_read_summary+0x11a8>
100698e20:     	ldr	x8, [x27]
100698e24:     	subs	x8, x8, #0x1
100698e28:     	str	x8, [x27]
100698e2c:     	b.ne	0x100698e40 <_impl_backend$services$canvas_collaboration$discussions$$$function__5_read_summary+0x11a8>
100698e30:     	ldr	x8, [x27, #0x8]
100698e34:     	ldr	x8, [x8, #0x30]
100698e38:     	mov	x0, x27
100698e3c:     	blr	x8
100698e40:     	ldr	x9, [sp, #0x30]
100698e44:     	ldr	x8, [x9]
100698e48:     	subs	x8, x8, #0x1
100698e4c:     	str	x8, [x9]
100698e50:     	b.ne	0x100698e64 <_impl_backend$services$canvas_collaboration$discussions$$$function__5_read_summary+0x11cc>
100698e54:     	ldr	x0, [sp, #0x30]
100698e58:     	ldr	x8, [x0, #0x8]
100698e5c:     	ldr	x8, [x8, #0x30]
100698e60:     	blr	x8
100698e64:     	adrp	x26, 0x1025fc000 <__MergedGlobals.124+0x580>
100698e68:     	ldr	x25, [x26, #0x738]
100698e6c:     	bl	0x100699250 <_module_var_accessor_backend$services$canvas_collaboration$discussions$revision>
100698e70:     	cbz	x0, 0x100699118 <_impl_backend$services$canvas_collaboration$discussions$$$function__5_read_summary+0x1480>
100698e74:     	mov	x1, x0
100698e78:     	mov	w8, #0x2a               ; =42
100698e7c:     	str	w8, [x22, #0x28]
100698e80:     	stp	x20, x19, [x29, #-0x80]
100698e84:     	sub	x2, x29, #0x80
100698e88:     	mov	x0, x21
100698e8c:     	bl	0x10256ac34 <_CALL_FUNCTION_WITH_ARGS2>
100698e90:     	cbz	x0, 0x100698f78 <_impl_backend$services$canvas_collaboration$discussions$$$function__5_read_summary+0x12e0>
100698e94:     	mov	x26, x0
100698e98:     	mov	w0, #0x3                ; =3
100698e9c:     	bl	0x102592fd0 <dyld_stub_binder+0x102592fd0>
100698ea0:     	mov	x28, x0
100698ea4:     	mov	x1, x25
100698ea8:     	mov	x2, x26
100698eac:     	bl	0x102592904 <dyld_stub_binder+0x102592904>
100698eb0:     	ldr	x8, [x26]
100698eb4:     	subs	x8, x8, #0x1
100698eb8:     	str	x8, [x26]
100698ebc:     	b.ne	0x100698ed0 <_impl_backend$services$canvas_collaboration$discussions$$$function__5_read_summary+0x1238>
100698ec0:     	ldr	x8, [x26, #0x8]
100698ec4:     	ldr	x8, [x8, #0x30]
100698ec8:     	mov	x0, x26
100698ecc:     	blr	x8
100698ed0:     	adrp	x25, 0x1025fc000 <__MergedGlobals.124+0x580>
100698ed4:     	add	x25, x25, #0x740
100698ed8:     	ldr	x1, [x25]
100698edc:     	mov	x0, x28
100698ee0:     	mov	x2, x23
100698ee4:     	bl	0x102592904 <dyld_stub_binder+0x102592904>
100698ee8:     	ldr	x1, [x25, #0x8]
100698eec:     	mov	x0, x28
100698ef0:     	mov	x2, x24
100698ef4:     	bl	0x102592904 <dyld_stub_binder+0x102592904>
100698ef8:     	ldr	x0, [x21, #0x38]
100698efc:     	bl	0x1006926e0 <_popFrameStack>
100698f00:     	ldr	x8, [x23]
100698f04:     	subs	x8, x8, #0x1
100698f08:     	str	x8, [x23]
100698f0c:     	b.eq	0x100698f9c <_impl_backend$services$canvas_collaboration$discussions$$$function__5_read_summary+0x1304>
100698f10:     	ldr	x8, [x24]
100698f14:     	subs	x8, x8, #0x1
100698f18:     	str	x8, [x24]
100698f1c:     	b.eq	0x100698fbc <_impl_backend$services$canvas_collaboration$discussions$$$function__5_read_summary+0x1324>
100698f20:     	cbnz	x27, 0x100698fd0 <_impl_backend$services$canvas_collaboration$discussions$$$function__5_read_summary+0x1338>
100698f24:     	b	0x100698ff0 <_impl_backend$services$canvas_collaboration$discussions$$$function__5_read_summary+0x1358>
100698f28:     	ldr	q0, [x21, #0x60]
100698f2c:     	str	q0, [sp, #0xa0]
100698f30:     	ldr	x8, [x21, #0x70]
100698f34:     	stp	xzr, xzr, [x21, #0x68]
100698f38:     	stur	xzr, [x21, #0x60]
100698f3c:     	str	x8, [sp, #0x70]
100698f40:     	ldr	q0, [sp, #0xa0]
100698f44:     	str	q0, [sp, #0x60]
100698f48:     	stp	xzr, xzr, [sp, #0xa8]
100698f4c:     	str	xzr, [sp, #0xa0]
100698f50:     	mov	w26, #0x28              ; =40
100698f54:     	cbz	x27, 0x100698f70 <_impl_backend$services$canvas_collaboration$discussions$$$function__5_read_summary+0x12d8>
100698f58:     	mov	x25, x27
100698f5c:     	ldr	x8, [x27]
100698f60:     	subs	x8, x8, #0x1
100698f64:     	str	x8, [x27]
100698f68:     	b.ne	0x100698d98 <_impl_backend$services$canvas_collaboration$discussions$$$function__5_read_summary+0x1100>
100698f6c:     	b	0x100698d88 <_impl_backend$services$canvas_collaboration$discussions$$$function__5_read_summary+0x10f0>
100698f70:     	mov	x25, #0x0               ; =0
100698f74:     	b	0x100698d98 <_impl_backend$services$canvas_collaboration$discussions$$$function__5_read_summary+0x1100>
100698f78:     	ldr	q0, [x21, #0x60]
100698f7c:     	str	q0, [sp, #0xa0]
100698f80:     	ldr	x8, [x21, #0x70]
100698f84:     	str	x8, [sp, #0xb0]
100698f88:     	stp	xzr, xzr, [x21, #0x68]
100698f8c:     	stur	xzr, [x21, #0x60]
100698f90:     	mov	w1, #0x2a               ; =42
100698f94:     	mov	x25, x27
100698f98:     	b	0x100697e70 <_impl_backend$services$canvas_collaboration$discussions$$$function__5_read_summary+0x1d8>
100698f9c:     	ldr	x8, [x23, #0x8]
100698fa0:     	ldr	x8, [x8, #0x30]
100698fa4:     	mov	x0, x23
100698fa8:     	blr	x8
100698fac:     	ldr	x8, [x24]
100698fb0:     	subs	x8, x8, #0x1
100698fb4:     	str	x8, [x24]
100698fb8:     	b.ne	0x100698f20 <_impl_backend$services$canvas_collaboration$discussions$$$function__5_read_summary+0x1288>
100698fbc:     	ldr	x8, [x24, #0x8]
100698fc0:     	ldr	x8, [x8, #0x30]
100698fc4:     	mov	x0, x24
100698fc8:     	blr	x8
100698fcc:     	cbz	x27, 0x100698ff0 <_impl_backend$services$canvas_collaboration$discussions$$$function__5_read_summary+0x1358>
100698fd0:     	ldr	x8, [x27]
100698fd4:     	subs	x8, x8, #0x1
100698fd8:     	str	x8, [x27]
100698fdc:     	b.ne	0x100698ff0 <_impl_backend$services$canvas_collaboration$discussions$$$function__5_read_summary+0x1358>
100698fe0:     	ldr	x8, [x27, #0x8]
100698fe4:     	ldr	x8, [x8, #0x30]
100698fe8:     	mov	x0, x27
100698fec:     	blr	x8
100698ff0:     	ldr	x8, [x20]
100698ff4:     	subs	x8, x8, #0x1
100698ff8:     	str	x8, [x20]
100698ffc:     	b.ne	0x100699010 <_impl_backend$services$canvas_collaboration$discussions$$$function__5_read_summary+0x1378>
100699000:     	ldr	x8, [x20, #0x8]
100699004:     	ldr	x8, [x8, #0x30]
100699008:     	mov	x0, x20
10069900c:     	blr	x8
100699010:     	ldr	x8, [x19]
100699014:     	subs	x8, x8, #0x1
100699018:     	str	x8, [x19]
10069901c:     	mov	x0, x28
100699020:     	b.ne	0x1006980c4 <_impl_backend$services$canvas_collaboration$discussions$$$function__5_read_summary+0x42c>
100699024:     	b	0x1006980ac <_impl_backend$services$canvas_collaboration$discussions$$$function__5_read_summary+0x414>
100699028:     	adrp	x8, 0x1025fc000 <__MergedGlobals.124+0x580>
10069902c:     	ldr	x2, [x8, #0x660]
100699030:     	add	x1, sp, #0xa0
100699034:     	mov	x0, x21
100699038:     	bl	0x10256ea78 <_RAISE_CURRENT_EXCEPTION_NAME_ERROR>
10069903c:     	b	0x100698d04 <_impl_backend$services$canvas_collaboration$discussions$$$function__5_read_summary+0x106c>
100699040:     	adrp	x8, 0x1025fc000 <__MergedGlobals.124+0x580>
100699044:     	ldr	x2, [x8, #0x660]
100699048:     	add	x1, sp, #0xa0
10069904c:     	mov	x0, x21
100699050:     	bl	0x10256ea78 <_RAISE_CURRENT_EXCEPTION_NAME_ERROR>
100699054:     	ldr	x9, [sp, #0x28]
100699058:     	ldr	x8, [x9]
10069905c:     	subs	x8, x8, #0x1
100699060:     	str	x8, [x9]
100699064:     	b.ne	0x100698d04 <_impl_backend$services$canvas_collaboration$discussions$$$function__5_read_summary+0x106c>
100699068:     	b	0x100698cf4 <_impl_backend$services$canvas_collaboration$discussions$$$function__5_read_summary+0x105c>
10069906c:     	add	x0, x21, #0x60
100699070:     	add	x1, sp, #0xa0
100699074:     	sub	x3, x29, #0x80
100699078:     	mov	x2, x21
10069907c:     	bl	0x102494760 <_impl_backend$services$canvas_collaboration$discussions$$$function__5_read_summary.cold.2>
100699080:     	b	0x100699098 <_impl_backend$services$canvas_collaboration$discussions$$$function__5_read_summary+0x1400>
100699084:     	add	x0, x21, #0x60
100699088:     	add	x1, sp, #0xa0
10069908c:     	sub	x3, x29, #0x80
100699090:     	mov	x2, x21
100699094:     	bl	0x1024946ec <_impl_backend$services$canvas_collaboration$discussions$$$function__5_read_summary.cold.1>
100699098:     	ldur	x8, [x29, #-0x80]
10069909c:     	str	x8, [sp, #0x38]
1006990a0:     	ldr	q0, [sp, #0xa0]
1006990a4:     	stur	q0, [x29, #-0x80]
1006990a8:     	ldr	x8, [sp, #0xb0]
1006990ac:     	stur	x8, [x29, #-0x70]
1006990b0:     	stp	xzr, xzr, [sp, #0xa8]
1006990b4:     	str	xzr, [sp, #0xa0]
1006990b8:     	ldr	x8, [x26]
1006990bc:     	subs	x8, x8, #0x1
1006990c0:     	str	x8, [x26]
1006990c4:     	b.ne	0x1006990d8 <_impl_backend$services$canvas_collaboration$discussions$$$function__5_read_summary+0x1440>
1006990c8:     	ldr	x8, [x26, #0x8]
1006990cc:     	ldr	x8, [x8, #0x30]
1006990d0:     	mov	x0, x26
1006990d4:     	blr	x8
1006990d8:     	ldur	q0, [x29, #-0x80]
1006990dc:     	str	q0, [sp, #0x80]
1006990e0:     	ldur	x8, [x29, #-0x70]
1006990e4:     	str	x8, [sp, #0x90]
1006990e8:     	stp	xzr, xzr, [sp, #0xa8]
1006990ec:     	str	xzr, [sp, #0xa0]
1006990f0:     	cbz	x27, 0x100698d20 <_impl_backend$services$canvas_collaboration$discussions$$$function__5_read_summary+0x1088>
1006990f4:     	ldr	x8, [x27]
1006990f8:     	subs	x8, x8, #0x1
1006990fc:     	str	x8, [x27]
100699100:     	b.ne	0x100698d20 <_impl_backend$services$canvas_collaboration$discussions$$$function__5_read_summary+0x1088>
100699104:     	ldr	x8, [x27, #0x8]
100699108:     	ldr	x8, [x8, #0x30]
10069910c:     	mov	x0, x27
100699110:     	blr	x8
100699114:     	b	0x100698d20 <_impl_backend$services$canvas_collaboration$discussions$$$function__5_read_summary+0x1088>
100699118:     	ldr	x2, [x26, #0x738]
10069911c:     	add	x1, sp, #0xa0
100699120:     	mov	x0, x21
100699124:     	bl	0x10256ea78 <_RAISE_CURRENT_EXCEPTION_NAME_ERROR>
100699128:     	b	0x100698f90 <_impl_backend$services$canvas_collaboration$discussions$$$function__5_read_summary+0x12f8>

0000000100699374 <_impl_backend$services$canvas_collaboration$discussions$$$function__6_command>:
100699374:     	stp	x28, x27, [sp, #-0x60]!
100699378:     	stp	x26, x25, [sp, #0x10]
10069937c:     	stp	x24, x23, [sp, #0x20]
100699380:     	stp	x22, x21, [sp, #0x30]
100699384:     	stp	x20, x19, [sp, #0x40]
100699388:     	stp	x29, x30, [sp, #0x50]
10069938c:     	add	x29, sp, #0x50
100699390:     	sub	sp, sp, #0x220
100699394:     	mov	x27, x0
100699398:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
10069939c:     	ldr	x8, [x8, #0x10]
1006993a0:     	ldr	x8, [x8]
1006993a4:     	stur	x8, [x29, #-0x60]
1006993a8:     	ldp	x24, x28, [x2]
1006993ac:     	ldp	x8, x25, [x2, #0x10]
1006993b0:     	str	x8, [sp, #0x128]
1006993b4:     	ldp	x26, x23, [x2, #0x20]
1006993b8:     	ldr	x19, [x2, #0x30]
1006993bc:     	bl	0x102408960 <_Nuitka_Cell_NewEmpty>
1006993c0:     	str	x0, [sp, #0x120]
1006993c4:     	stp	xzr, xzr, [x29, #-0xd0]
1006993c8:     	stur	xzr, [x29, #-0xc0]
1006993cc:     	adrp	x8, 0x1025fc000 <__MergedGlobals.124+0x580>
1006993d0:     	ldr	x22, [x8, #0x5e8]
1006993d4:     	cbz	x22, 0x100699414 <_impl_backend$services$canvas_collaboration$discussions$$$function__6_command+0xa0>
1006993d8:     	ldr	x8, [x22]
1006993dc:     	cmp	x8, #0x2
1006993e0:     	b.lt	0x1006993f0 <_impl_backend$services$canvas_collaboration$discussions$$$function__6_command+0x7c>
1006993e4:     	sub	x8, x8, #0x1
1006993e8:     	str	x8, [x22]
1006993ec:     	b	0x100699414 <_impl_backend$services$canvas_collaboration$discussions$$$function__6_command+0xa0>
1006993f0:     	ldr	x9, [x22, #0x10]
1006993f4:     	cbz	x9, 0x10069943c <_impl_backend$services$canvas_collaboration$discussions$$$function__6_command+0xc8>
1006993f8:     	subs	x8, x8, #0x1
1006993fc:     	str	x8, [x22]
100699400:     	b.ne	0x100699414 <_impl_backend$services$canvas_collaboration$discussions$$$function__6_command+0xa0>
100699404:     	ldr	x8, [x22, #0x8]
100699408:     	ldr	x8, [x8, #0x30]
10069940c:     	mov	x0, x22
100699410:     	blr	x8
100699414:     	adrp	x20, 0x1025fc000 <__MergedGlobals.124+0x580>
100699418:     	add	x20, x20, #0x560
10069941c:     	ldr	x1, [x20]
100699420:     	adrp	x8, 0x1025d1000 <_global_constants+0x88>
100699424:     	ldr	x2, [x8, #0x920]
100699428:     	mov	x0, x27
10069942c:     	mov	w3, #0xb0               ; =176
100699430:     	bl	0x102407d40 <_MAKE_FUNCTION_FRAME>
100699434:     	mov	x22, x0
100699438:     	str	x0, [x20, #0x88]
10069943c:     	ldr	x9, [x27, #0x38]
100699440:     	add	x10, x22, #0x58
100699444:     	ldr	x8, [x9, #0x8]
100699448:     	str	x8, [x22, #0x88]
10069944c:     	str	x10, [x9, #0x8]
100699450:     	cbz	x8, 0x10069949c <_impl_backend$services$canvas_collaboration$discussions$$$function__6_command+0x128>
100699454:     	ldrb	w9, [x8, #0x45]
100699458:     	cmp	w9, #0x1
10069945c:     	b.eq	0x10069947c <_impl_backend$services$canvas_collaboration$discussions$$$function__6_command+0x108>
100699460:     	ldr	x9, [x8, #0x38]
100699464:     	ldr	x10, [x8, #0x20]
100699468:     	ldrsw	x11, [x10, #0xa8]
10069946c:     	add	x10, x10, x11, lsl #1
100699470:     	add	x10, x10, #0xb8
100699474:     	cmp	x9, x10
100699478:     	b.lo	0x10069949c <_impl_backend$services$canvas_collaboration$discussions$$$function__6_command+0x128>
10069947c:     	ldr	x9, [x22, #0x80]
100699480:     	cbz	x9, 0x10069949c <_impl_backend$services$canvas_collaboration$discussions$$$function__6_command+0x128>
100699484:     	ldr	x8, [x8, #0x28]
100699488:     	str	x8, [x9, #0x10]
10069948c:     	cbz	x8, 0x10069949c <_impl_backend$services$canvas_collaboration$discussions$$$function__6_command+0x128>
100699490:     	ldr	x9, [x8]
100699494:     	add	x9, x9, #0x1
100699498:     	str	x9, [x8]
10069949c:     	str	wzr, [x22, #0x40]
1006994a0:     	ldr	x8, [x22]
1006994a4:     	add	x8, x8, #0x1
1006994a8:     	str	x8, [x22]
1006994ac:     	adrp	x8, 0x1025fc000 <__MergedGlobals.124+0x580>
1006994b0:     	ldr	x2, [x8, #0x750]
1006994b4:     	mov	x0, x27
1006994b8:     	mov	x1, x23
1006994bc:     	bl	0x100694a20 <_LOOKUP_SUBSCRIPT>
1006994c0:     	str	x0, [sp, #0x158]
1006994c4:     	str	x23, [sp, #0xf0]
1006994c8:     	stp	x25, x26, [sp, #0x130]
1006994cc:     	stp	x28, x24, [sp, #0x140]
1006994d0:     	cbz	x0, 0x100699544 <_impl_backend$services$canvas_collaboration$discussions$$$function__6_command+0x1d0>
1006994d4:     	adrp	x8, 0x1025fc000 <__MergedGlobals.124+0x580>
1006994d8:     	ldr	x1, [x8, #0x758]
1006994dc:     	bl	0x10257f2ac <_RICH_COMPARE_EQ_NBOOL_OBJECT_UNICODE>
1006994e0:     	cmp	w0, #0x1
1006994e4:     	b.eq	0x100699598 <_impl_backend$services$canvas_collaboration$discussions$$$function__6_command+0x224>
1006994e8:     	cmn	w0, #0x1
1006994ec:     	b.ne	0x1006995d0 <_impl_backend$services$canvas_collaboration$discussions$$$function__6_command+0x25c>
1006994f0:     	mov	x16, #0x0               ; =0
1006994f4:     	mov	x28, #0x0               ; =0
1006994f8:     	mov	x2, #0x0                ; =0
1006994fc:     	mov	x25, #0x0               ; =0
100699500:     	mov	x14, #0x0               ; =0
100699504:     	mov	x15, #0x0               ; =0
100699508:     	mov	x12, #0x0               ; =0
10069950c:     	mov	x13, #0x0               ; =0
100699510:     	mov	x11, #0x0               ; =0
100699514:     	mov	x10, #0x0               ; =0
100699518:     	str	xzr, [sp, #0x110]
10069951c:     	str	xzr, [sp, #0x150]
100699520:     	mov	x9, #0x0                ; =0
100699524:     	ldr	q0, [x27, #0x60]
100699528:     	stur	q0, [x29, #-0xd0]
10069952c:     	ldr	x8, [x27, #0x70]
100699530:     	stur	x8, [x29, #-0xc0]
100699534:     	stp	xzr, xzr, [x27, #0x68]
100699538:     	str	xzr, [x27, #0x60]
10069953c:     	mov	w1, #0x2f               ; =47
100699540:     	b	0x100699974 <_impl_backend$services$canvas_collaboration$discussions$$$function__6_command+0x600>
100699544:     	mov	x16, #0x0               ; =0
100699548:     	mov	x28, #0x0               ; =0
10069954c:     	mov	x2, #0x0                ; =0
100699550:     	mov	x25, #0x0               ; =0
100699554:     	mov	x14, #0x0               ; =0
100699558:     	mov	x15, #0x0               ; =0
10069955c:     	mov	x12, #0x0               ; =0
100699560:     	mov	x13, #0x0               ; =0
100699564:     	mov	x11, #0x0               ; =0
100699568:     	mov	x10, #0x0               ; =0
10069956c:     	str	xzr, [sp, #0x110]
100699570:     	str	xzr, [sp, #0x150]
100699574:     	mov	x9, #0x0                ; =0
100699578:     	ldr	q0, [x27, #0x60]
10069957c:     	stur	q0, [x29, #-0xd0]
100699580:     	ldr	x8, [x27, #0x70]
100699584:     	stur	x8, [x29, #-0xc0]
100699588:     	stp	xzr, xzr, [x27, #0x68]
10069958c:     	str	xzr, [x27, #0x60]
100699590:     	mov	w1, #0x2e               ; =46
100699594:     	b	0x100699978 <_impl_backend$services$canvas_collaboration$discussions$$$function__6_command+0x604>
100699598:     	adrp	x8, 0x1025d1000 <_global_constants+0x88>
10069959c:     	ldr	x0, [x8, #0x928]
1006995a0:     	ldr	x20, [x0, #0x20]
1006995a4:     	ldrb	w8, [x20, #0xa]
1006995a8:     	cbz	w8, 0x10069aa30 <_impl_backend$services$canvas_collaboration$discussions$$$function__6_command+0x16bc>
1006995ac:     	ldr	w8, [x20, #0xc]
1006995b0:     	cbz	w8, 0x100699738 <_impl_backend$services$canvas_collaboration$discussions$$$function__6_command+0x3c4>
1006995b4:     	adrp	x9, 0x1025c9000 <__MergedGlobals+0x9c>
1006995b8:     	ldr	w10, [x9, #0x710]
1006995bc:     	cmp	w8, w10
1006995c0:     	b.ne	0x10069975c <_impl_backend$services$canvas_collaboration$discussions$$$function__6_command+0x3e8>
1006995c4:     	adrp	x8, 0x1025fc000 <__MergedGlobals.124+0x580>
1006995c8:     	ldr	x0, [x8, #0x5f0]
1006995cc:     	b	0x10069977c <_impl_backend$services$canvas_collaboration$discussions$$$function__6_command+0x408>
1006995d0:     	adrp	x8, 0x1025d0000 <_Nuitka_Loader_Type+0x30>
1006995d4:     	add	x8, x8, #0xf78
1006995d8:     	ldr	x2, [x8, #0x160]
1006995dc:     	mov	x0, x27
1006995e0:     	mov	x1, x23
1006995e4:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
1006995e8:     	cbz	x0, 0x100699924 <_impl_backend$services$canvas_collaboration$discussions$$$function__6_command+0x5b0>
1006995ec:     	mov	x20, x0
1006995f0:     	mov	w8, #0x31               ; =49
1006995f4:     	str	w8, [x22, #0x28]
1006995f8:     	adrp	x8, 0x1025fc000 <__MergedGlobals.124+0x580>
1006995fc:     	ldr	x2, [x8, #0x768]
100699600:     	mov	x0, x27
100699604:     	mov	x1, x20
100699608:     	bl	0x10257083c <_CALL_FUNCTION_WITH_POS_ARGS1>
10069960c:     	ldr	x8, [x20]
100699610:     	subs	x8, x8, #0x1
100699614:     	str	x8, [x20]
100699618:     	str	x0, [sp, #0xf8]
10069961c:     	b.eq	0x10069990c <_impl_backend$services$canvas_collaboration$discussions$$$function__6_command+0x598>
100699620:     	cbz	x0, 0x100699924 <_impl_backend$services$canvas_collaboration$discussions$$$function__6_command+0x5b0>
100699624:     	bl	0x10069ea68 <_module_var_accessor_backend$services$canvas_collaboration$discussions$require>
100699628:     	cbz	x0, 0x10069aac8 <_impl_backend$services$canvas_collaboration$discussions$$$function__6_command+0x1754>
10069962c:     	mov	x20, x0
100699630:     	bl	0x10069eb8c <_module_var_accessor_backend$services$canvas_collaboration$discussions$valid_id>
100699634:     	cbz	x0, 0x10069aad4 <_impl_backend$services$canvas_collaboration$discussions$$$function__6_command+0x1760>
100699638:     	mov	x1, x0
10069963c:     	mov	w23, #0x32              ; =50
100699640:     	str	w23, [x22, #0x28]
100699644:     	mov	x0, x27
100699648:     	ldr	x2, [sp, #0xf8]
10069964c:     	bl	0x10256a528 <_CALL_FUNCTION_WITH_SINGLE_ARG>
100699650:     	cbz	x0, 0x1006998b4 <_impl_backend$services$canvas_collaboration$discussions$$$function__6_command+0x540>
100699654:     	mov	x21, x0
100699658:     	str	w23, [x22, #0x28]
10069965c:     	stur	x0, [x29, #-0xb0]
100699660:     	adrp	x8, 0x1025fc000 <__MergedGlobals.124+0x580>
100699664:     	add	x8, x8, #0x780
100699668:     	ldr	q0, [x8]
10069966c:     	stur	q0, [x29, #-0xa8]
100699670:     	sub	x2, x29, #0xb0
100699674:     	mov	x0, x27
100699678:     	mov	x1, x20
10069967c:     	bl	0x10256b2c0 <_CALL_FUNCTION_WITH_ARGS3>
100699680:     	ldr	x8, [x21]
100699684:     	subs	x8, x8, #0x1
100699688:     	str	x8, [x21]
10069968c:     	b.ne	0x1006996a8 <_impl_backend$services$canvas_collaboration$discussions$$$function__6_command+0x334>
100699690:     	ldr	x8, [x21, #0x8]
100699694:     	ldr	x8, [x8, #0x30]
100699698:     	mov	x20, x0
10069969c:     	mov	x0, x21
1006996a0:     	blr	x8
1006996a4:     	mov	x0, x20
1006996a8:     	cbz	x0, 0x1006998b4 <_impl_backend$services$canvas_collaboration$discussions$$$function__6_command+0x540>
1006996ac:     	ldr	x8, [x0]
1006996b0:     	subs	x8, x8, #0x1
1006996b4:     	str	x8, [x0]
1006996b8:     	b.ne	0x1006996c8 <_impl_backend$services$canvas_collaboration$discussions$$$function__6_command+0x354>
1006996bc:     	ldr	x8, [x0, #0x8]
1006996c0:     	ldr	x8, [x8, #0x30]
1006996c4:     	blr	x8
1006996c8:     	adrp	x8, 0x1025fc000 <__MergedGlobals.124+0x580>
1006996cc:     	ldr	x1, [x8, #0x790]
1006996d0:     	ldr	x0, [sp, #0x158]
1006996d4:     	bl	0x10257f2ac <_RICH_COMPARE_EQ_NBOOL_OBJECT_UNICODE>
1006996d8:     	cmp	w0, #0x1
1006996dc:     	b.eq	0x10069a3b0 <_impl_backend$services$canvas_collaboration$discussions$$$function__6_command+0x103c>
1006996e0:     	cmn	w0, #0x1
1006996e4:     	b.ne	0x10069a4ac <_impl_backend$services$canvas_collaboration$discussions$$$function__6_command+0x1138>
1006996e8:     	mov	x16, #0x0               ; =0
1006996ec:     	mov	x28, #0x0               ; =0
1006996f0:     	mov	x2, #0x0                ; =0
1006996f4:     	mov	x25, #0x0               ; =0
1006996f8:     	mov	x14, #0x0               ; =0
1006996fc:     	mov	x15, #0x0               ; =0
100699700:     	mov	x12, #0x0               ; =0
100699704:     	mov	x13, #0x0               ; =0
100699708:     	mov	x11, #0x0               ; =0
10069970c:     	mov	x10, #0x0               ; =0
100699710:     	str	xzr, [sp, #0x110]
100699714:     	str	xzr, [sp, #0x150]
100699718:     	ldr	q0, [x27, #0x60]
10069971c:     	stur	q0, [x29, #-0xd0]
100699720:     	ldr	x8, [x27, #0x70]
100699724:     	stur	x8, [x29, #-0xc0]
100699728:     	stp	xzr, xzr, [x27, #0x68]
10069972c:     	str	xzr, [x27, #0x60]
100699730:     	mov	w1, #0x33               ; =51
100699734:     	b	0x100699900 <_impl_backend$services$canvas_collaboration$discussions$$$function__6_command+0x58c>
100699738:     	adrp	x9, 0x1025c9000 <__MergedGlobals+0x9c>
10069973c:     	ldr	w8, [x9, #0x704]
100699740:     	add	w10, w8, #0x1
100699744:     	str	w10, [x9, #0x704]
100699748:     	str	w8, [x20, #0xc]
10069974c:     	adrp	x9, 0x1025c9000 <__MergedGlobals+0x9c>
100699750:     	ldr	w10, [x9, #0x710]
100699754:     	cmp	w8, w10
100699758:     	b.eq	0x1006995c4 <_impl_backend$services$canvas_collaboration$discussions$$$function__6_command+0x250>
10069975c:     	str	w8, [x9, #0x710]
100699760:     	adrp	x21, 0x1025fc000 <__MergedGlobals.124+0x580>
100699764:     	add	x21, x21, #0x5f0
100699768:     	ldr	x1, [x21, #0x170]
10069976c:     	ldr	x2, [x1, #0x18]
100699770:     	mov	x0, x20
100699774:     	bl	0x10240ecb4 <_Nuitka_Py_unicodekeys_lookup_unicode>
100699778:     	str	x0, [x21]
10069977c:     	tbnz	x0, #0x3f, 0x10069aa74 <_impl_backend$services$canvas_collaboration$discussions$$$function__6_command+0x1700>
100699780:     	ldrb	w8, [x20, #0x9]
100699784:     	mov	w9, #0x1                ; =1
100699788:     	lsl	x8, x9, x8
10069978c:     	add	x8, x20, x8
100699790:     	add	x21, x8, #0x20
100699794:     	add	x8, x21, x0, lsl #4
100699798:     	ldr	x1, [x8, #0x8]
10069979c:     	cbz	x1, 0x10069aa44 <_impl_backend$services$canvas_collaboration$discussions$$$function__6_command+0x16d0>
1006997a0:     	mov	w8, #0x30               ; =48
1006997a4:     	str	w8, [x22, #0x28]
1006997a8:     	stp	x24, x28, [x29, #-0xb0]
1006997ac:     	sub	x2, x29, #0xb0
1006997b0:     	mov	x0, x27
1006997b4:     	bl	0x10256ac34 <_CALL_FUNCTION_WITH_ARGS2>
1006997b8:     	cbz	x0, 0x100699860 <_impl_backend$services$canvas_collaboration$discussions$$$function__6_command+0x4ec>
1006997bc:     	mov	x24, x0
1006997c0:     	str	xzr, [sp, #0x118]
1006997c4:     	mov	x28, #0x0               ; =0
1006997c8:     	stp	xzr, xzr, [sp, #0xe0]
1006997cc:     	mov	x25, #0x0               ; =0
1006997d0:     	stp	xzr, xzr, [sp, #0xc8]
1006997d4:     	str	xzr, [sp, #0xd8]
1006997d8:     	mov	x20, #0x0               ; =0
1006997dc:     	mov	x26, #0x0               ; =0
1006997e0:     	mov	x23, #0x0               ; =0
1006997e4:     	str	xzr, [sp, #0x150]
1006997e8:     	str	xzr, [sp, #0xf8]
1006997ec:     	ldr	x8, [x27, #0x38]
1006997f0:     	ldr	x9, [x8, #0x8]
1006997f4:     	ldp	x22, x9, [x9, #0x28]
1006997f8:     	str	x9, [x8, #0x8]
1006997fc:     	mov	w8, #-0x1               ; =-1
100699800:     	str	w8, [x22, #0x40]
100699804:     	ldr	x0, [x22, #0x10]
100699808:     	cbz	x0, 0x10069982c <_impl_backend$services$canvas_collaboration$discussions$$$function__6_command+0x4b8>
10069980c:     	str	xzr, [x22, #0x10]
100699810:     	ldr	x8, [x0]
100699814:     	subs	x8, x8, #0x1
100699818:     	str	x8, [x0]
10069981c:     	b.ne	0x10069982c <_impl_backend$services$canvas_collaboration$discussions$$$function__6_command+0x4b8>
100699820:     	ldr	x8, [x0, #0x8]
100699824:     	ldr	x8, [x8, #0x30]
100699828:     	blr	x8
10069982c:     	ldr	x8, [x22]
100699830:     	subs	x8, x8, #0x1
100699834:     	str	x8, [x22]
100699838:     	b.eq	0x10069a050 <_impl_backend$services$canvas_collaboration$discussions$$$function__6_command+0xcdc>
10069983c:     	str	xzr, [x22, #0x88]
100699840:     	ldr	x0, [sp, #0x158]
100699844:     	ldr	x8, [x0]
100699848:     	subs	x8, x8, #0x1
10069984c:     	str	x8, [x0]
100699850:     	b.eq	0x10069a078 <_impl_backend$services$canvas_collaboration$discussions$$$function__6_command+0xd04>
100699854:     	ldr	x0, [sp, #0xf8]
100699858:     	cbnz	x0, 0x10069a08c <_impl_backend$services$canvas_collaboration$discussions$$$function__6_command+0xd18>
10069985c:     	b	0x10069a0a8 <_impl_backend$services$canvas_collaboration$discussions$$$function__6_command+0xd34>
100699860:     	mov	x16, #0x0               ; =0
100699864:     	mov	x28, #0x0               ; =0
100699868:     	mov	x2, #0x0                ; =0
10069986c:     	mov	x25, #0x0               ; =0
100699870:     	mov	x14, #0x0               ; =0
100699874:     	mov	x15, #0x0               ; =0
100699878:     	mov	x12, #0x0               ; =0
10069987c:     	mov	x13, #0x0               ; =0
100699880:     	mov	x11, #0x0               ; =0
100699884:     	mov	x10, #0x0               ; =0
100699888:     	str	xzr, [sp, #0x110]
10069988c:     	str	xzr, [sp, #0x150]
100699890:     	mov	x9, #0x0                ; =0
100699894:     	ldr	q0, [x27, #0x60]
100699898:     	stur	q0, [x29, #-0xd0]
10069989c:     	ldr	x8, [x27, #0x70]
1006998a0:     	stur	x8, [x29, #-0xc0]
1006998a4:     	stp	xzr, xzr, [x27, #0x68]
1006998a8:     	str	xzr, [x27, #0x60]
1006998ac:     	mov	w1, #0x30               ; =48
1006998b0:     	b	0x100699974 <_impl_backend$services$canvas_collaboration$discussions$$$function__6_command+0x600>
1006998b4:     	mov	x16, #0x0               ; =0
1006998b8:     	mov	x28, #0x0               ; =0
1006998bc:     	mov	x2, #0x0                ; =0
1006998c0:     	mov	x25, #0x0               ; =0
1006998c4:     	mov	x14, #0x0               ; =0
1006998c8:     	mov	x15, #0x0               ; =0
1006998cc:     	mov	x12, #0x0               ; =0
1006998d0:     	mov	x13, #0x0               ; =0
1006998d4:     	mov	x11, #0x0               ; =0
1006998d8:     	mov	x10, #0x0               ; =0
1006998dc:     	str	xzr, [sp, #0x110]
1006998e0:     	str	xzr, [sp, #0x150]
1006998e4:     	ldr	q0, [x27, #0x60]
1006998e8:     	stur	q0, [x29, #-0xd0]
1006998ec:     	ldr	x8, [x27, #0x70]
1006998f0:     	stur	x8, [x29, #-0xc0]
1006998f4:     	stp	xzr, xzr, [x27, #0x68]
1006998f8:     	str	xzr, [x27, #0x60]
1006998fc:     	mov	w1, #0x32               ; =50
100699900:     	ldr	x0, [sp, #0x158]
100699904:     	ldr	x9, [sp, #0xf8]
100699908:     	b	0x100699978 <_impl_backend$services$canvas_collaboration$discussions$$$function__6_command+0x604>
10069990c:     	ldr	x8, [x20, #0x8]
100699910:     	ldr	x8, [x8, #0x30]
100699914:     	mov	x0, x20
100699918:     	blr	x8
10069991c:     	ldr	x0, [sp, #0xf8]
100699920:     	cbnz	x0, 0x100699624 <_impl_backend$services$canvas_collaboration$discussions$$$function__6_command+0x2b0>
100699924:     	mov	x16, #0x0               ; =0
100699928:     	mov	x28, #0x0               ; =0
10069992c:     	mov	x2, #0x0                ; =0
100699930:     	mov	x25, #0x0               ; =0
100699934:     	mov	x14, #0x0               ; =0
100699938:     	mov	x15, #0x0               ; =0
10069993c:     	mov	x12, #0x0               ; =0
100699940:     	mov	x13, #0x0               ; =0
100699944:     	mov	x11, #0x0               ; =0
100699948:     	mov	x10, #0x0               ; =0
10069994c:     	str	xzr, [sp, #0x110]
100699950:     	str	xzr, [sp, #0x150]
100699954:     	mov	x9, #0x0                ; =0
100699958:     	ldr	q0, [x27, #0x60]
10069995c:     	stur	q0, [x29, #-0xd0]
100699960:     	ldr	x8, [x27, #0x70]
100699964:     	stur	x8, [x29, #-0xc0]
100699968:     	stp	xzr, xzr, [x27, #0x68]
10069996c:     	str	xzr, [x27, #0x60]
100699970:     	mov	w1, #0x31               ; =49
100699974:     	ldr	x0, [sp, #0x158]
100699978:     	stp	x19, x27, [sp, #0x100]
10069997c:     	ldur	x23, [x29, #-0xc0]
100699980:     	str	x16, [sp, #0x118]
100699984:     	str	x28, [sp, #0xf8]
100699988:     	cbz	x23, 0x1006999e0 <_impl_backend$services$canvas_collaboration$discussions$$$function__6_command+0x66c>
10069998c:     	ldr	x8, [x23, #0x18]
100699990:     	cmp	x8, x22
100699994:     	b.eq	0x100699a70 <_impl_backend$services$canvas_collaboration$discussions$$$function__6_command+0x6fc>
100699998:     	str	x2, [sp, #0xe8]
10069999c:     	mov	x0, x22
1006999a0:     	mov	x28, x15
1006999a4:     	mov	x24, x25
1006999a8:     	mov	x27, x14
1006999ac:     	mov	x21, x13
1006999b0:     	mov	x25, x12
1006999b4:     	mov	x19, x11
1006999b8:     	mov	x20, x10
1006999bc:     	mov	x26, x9
1006999c0:     	bl	0x102443930 <_MAKE_TRACEBACK>
1006999c4:     	str	x23, [x0, #0x10]
1006999c8:     	ldr	x8, [x23]
1006999cc:     	add	x8, x8, #0x1
1006999d0:     	str	x8, [x23]
1006999d4:     	ldur	x8, [x29, #-0xc0]
1006999d8:     	cbnz	x8, 0x100699a14 <_impl_backend$services$canvas_collaboration$discussions$$$function__6_command+0x6a0>
1006999dc:     	b	0x100699a3c <_impl_backend$services$canvas_collaboration$discussions$$$function__6_command+0x6c8>
1006999e0:     	str	x2, [sp, #0xe8]
1006999e4:     	mov	x0, x22
1006999e8:     	mov	x28, x15
1006999ec:     	mov	x24, x25
1006999f0:     	mov	x27, x14
1006999f4:     	mov	x21, x13
1006999f8:     	mov	x25, x12
1006999fc:     	mov	x19, x11
100699a00:     	mov	x20, x10
100699a04:     	mov	x26, x9
100699a08:     	bl	0x102443930 <_MAKE_TRACEBACK>
100699a0c:     	ldur	x8, [x29, #-0xc0]
100699a10:     	cbz	x8, 0x100699a3c <_impl_backend$services$canvas_collaboration$discussions$$$function__6_command+0x6c8>
100699a14:     	ldr	x9, [x8]
100699a18:     	subs	x9, x9, #0x1
100699a1c:     	str	x9, [x8]
100699a20:     	b.ne	0x100699a3c <_impl_backend$services$canvas_collaboration$discussions$$$function__6_command+0x6c8>
100699a24:     	ldr	x9, [x8, #0x8]
100699a28:     	ldr	x9, [x9, #0x30]
100699a2c:     	mov	x23, x0
100699a30:     	mov	x0, x8
100699a34:     	blr	x9
100699a38:     	mov	x0, x23
100699a3c:     	stur	x0, [x29, #-0xc0]
100699a40:     	ldr	x0, [sp, #0x158]
100699a44:     	mov	x9, x26
100699a48:     	mov	x10, x20
100699a4c:     	mov	x11, x19
100699a50:     	mov	x12, x25
100699a54:     	mov	x13, x21
100699a58:     	mov	x14, x27
100699a5c:     	mov	x25, x24
100699a60:     	mov	x15, x28
100699a64:     	ldr	x2, [sp, #0xe8]
100699a68:     	ldr	x16, [sp, #0x118]
100699a6c:     	ldr	x28, [sp, #0xf8]
100699a70:     	stp	x28, x16, [sp, #0xa0]
100699a74:     	mov	x28, x2
100699a78:     	ldr	x8, [sp, #0x120]
100699a7c:     	stp	x8, x2, [sp, #0x90]
100699a80:     	str	x25, [sp, #0xe8]
100699a84:     	stp	x14, x25, [sp, #0x80]
100699a88:     	mov	x27, x14
100699a8c:     	mov	x24, x15
100699a90:     	stp	x12, x15, [sp, #0x70]
100699a94:     	mov	x25, x12
100699a98:     	mov	x21, x13
100699a9c:     	stp	x11, x13, [sp, #0x60]
100699aa0:     	mov	x19, x11
100699aa4:     	mov	x20, x10
100699aa8:     	ldr	x8, [sp, #0x110]
100699aac:     	stp	x8, x10, [sp, #0x50]
100699ab0:     	ldr	x8, [sp, #0x150]
100699ab4:     	stp	x9, x8, [sp, #0x40]
100699ab8:     	mov	x26, x9
100699abc:     	ldr	x8, [sp, #0x100]
100699ac0:     	stp	x8, x0, [sp, #0x30]
100699ac4:     	ldr	x23, [sp, #0xf0]
100699ac8:     	ldp	x8, x10, [sp, #0x130]
100699acc:     	stp	x10, x23, [sp, #0x20]
100699ad0:     	str	x8, [sp, #0x18]
100699ad4:     	ldr	x10, [sp, #0x128]
100699ad8:     	adrp	x1, 0x10259a000 <dyld_stub_binder+0x10259a000>
100699adc:     	add	x1, x1, #0x288
100699ae0:     	ldr	x8, [sp, #0x140]
100699ae4:     	stp	x8, x10, [sp, #0x8]
100699ae8:     	ldr	x8, [sp, #0x148]
100699aec:     	str	x8, [sp]
100699af0:     	mov	x0, x22
100699af4:     	bl	0x102408294 <_Nuitka_Frame_AttachLocals>
100699af8:     	adrp	x9, 0x1025fc000 <__MergedGlobals.124+0x580>
100699afc:     	ldr	x0, [x9, #0x5e8]
100699b00:     	cmp	x22, x0
100699b04:     	b.ne	0x100699b2c <_impl_backend$services$canvas_collaboration$discussions$$$function__6_command+0x7b8>
100699b08:     	ldr	x8, [x0]
100699b0c:     	subs	x8, x8, #0x1
100699b10:     	str	x8, [x0]
100699b14:     	b.ne	0x100699b28 <_impl_backend$services$canvas_collaboration$discussions$$$function__6_command+0x7b4>
100699b18:     	ldr	x8, [x0, #0x8]
100699b1c:     	ldr	x8, [x8, #0x30]
100699b20:     	blr	x8
100699b24:     	adrp	x9, 0x1025fc000 <__MergedGlobals.124+0x580>
100699b28:     	str	xzr, [x9, #0x5e8]
100699b2c:     	ldr	x8, [sp, #0x108]
100699b30:     	ldr	x8, [x8, #0x38]
100699b34:     	ldr	x9, [x8, #0x8]
100699b38:     	ldp	x22, x9, [x9, #0x28]
100699b3c:     	str	x9, [x8, #0x8]
100699b40:     	mov	w8, #-0x1               ; =-1
100699b44:     	str	w8, [x22, #0x40]
100699b48:     	ldr	x0, [x22, #0x10]
100699b4c:     	cbz	x0, 0x100699b64 <_impl_backend$services$canvas_collaboration$discussions$$$function__6_command+0x7f0>
100699b50:     	str	xzr, [x22, #0x10]
100699b54:     	ldr	x8, [x0]
100699b58:     	subs	x8, x8, #0x1
100699b5c:     	str	x8, [x0]
100699b60:     	b.eq	0x100699fe4 <_impl_backend$services$canvas_collaboration$discussions$$$function__6_command+0xc70>
100699b64:     	ldr	x8, [x22]
100699b68:     	subs	x8, x8, #0x1
100699b6c:     	str	x8, [x22]
100699b70:     	b.ne	0x100699b84 <_impl_backend$services$canvas_collaboration$discussions$$$function__6_command+0x810>
100699b74:     	ldr	x8, [x22, #0x8]
100699b78:     	ldr	x8, [x8, #0x30]
100699b7c:     	mov	x0, x22
100699b80:     	blr	x8
100699b84:     	str	xzr, [x22, #0x88]
100699b88:     	ldur	q0, [x29, #-0xd0]
100699b8c:     	str	q0, [sp, #0x160]
100699b90:     	ldur	x8, [x29, #-0xc0]
100699b94:     	str	x8, [sp, #0x170]
100699b98:     	stp	xzr, xzr, [x29, #-0xd0]
100699b9c:     	stur	xzr, [x29, #-0xc0]
100699ba0:     	ldr	x0, [sp, #0x158]
100699ba4:     	cbz	x0, 0x100699bc4 <_impl_backend$services$canvas_collaboration$discussions$$$function__6_command+0x850>
100699ba8:     	ldr	x8, [x0]
100699bac:     	subs	x8, x8, #0x1
100699bb0:     	str	x8, [x0]
100699bb4:     	b.ne	0x100699bc4 <_impl_backend$services$canvas_collaboration$discussions$$$function__6_command+0x850>
100699bb8:     	ldr	x8, [x0, #0x8]
100699bbc:     	ldr	x8, [x8, #0x30]
100699bc0:     	blr	x8
100699bc4:     	cbz	x26, 0x100699be8 <_impl_backend$services$canvas_collaboration$discussions$$$function__6_command+0x874>
100699bc8:     	ldr	x8, [x26]
100699bcc:     	subs	x8, x8, #0x1
100699bd0:     	str	x8, [x26]
100699bd4:     	b.ne	0x100699be8 <_impl_backend$services$canvas_collaboration$discussions$$$function__6_command+0x874>
100699bd8:     	ldr	x8, [x26, #0x8]
100699bdc:     	ldr	x8, [x8, #0x30]
100699be0:     	mov	x0, x26
100699be4:     	blr	x8
100699be8:     	mov	x22, x20
100699bec:     	mov	x26, x24
100699bf0:     	ldr	x0, [sp, #0x150]
100699bf4:     	cbz	x0, 0x100699c14 <_impl_backend$services$canvas_collaboration$discussions$$$function__6_command+0x8a0>
100699bf8:     	ldr	x8, [x0]
100699bfc:     	subs	x8, x8, #0x1
100699c00:     	str	x8, [x0]
100699c04:     	b.ne	0x100699c14 <_impl_backend$services$canvas_collaboration$discussions$$$function__6_command+0x8a0>
100699c08:     	ldr	x8, [x0, #0x8]
100699c0c:     	ldr	x8, [x8, #0x30]
100699c10:     	blr	x8
100699c14:     	mov	x20, x19
100699c18:     	ldr	x0, [sp, #0x110]
100699c1c:     	cbz	x0, 0x100699c3c <_impl_backend$services$canvas_collaboration$discussions$$$function__6_command+0x8c8>
100699c20:     	ldr	x8, [x0]
100699c24:     	subs	x8, x8, #0x1
100699c28:     	str	x8, [x0]
100699c2c:     	b.ne	0x100699c3c <_impl_backend$services$canvas_collaboration$discussions$$$function__6_command+0x8c8>
100699c30:     	ldr	x8, [x0, #0x8]
100699c34:     	ldr	x8, [x8, #0x30]
100699c38:     	blr	x8
100699c3c:     	ldr	x19, [sp, #0x100]
100699c40:     	cbz	x22, 0x100699c64 <_impl_backend$services$canvas_collaboration$discussions$$$function__6_command+0x8f0>
100699c44:     	ldr	x8, [x22]
100699c48:     	subs	x8, x8, #0x1
100699c4c:     	str	x8, [x22]
100699c50:     	b.ne	0x100699c64 <_impl_backend$services$canvas_collaboration$discussions$$$function__6_command+0x8f0>
100699c54:     	ldr	x8, [x22, #0x8]
100699c58:     	ldr	x8, [x8, #0x30]
100699c5c:     	mov	x0, x22
100699c60:     	blr	x8
100699c64:     	ldr	x24, [sp, #0x148]
100699c68:     	cbz	x20, 0x100699c8c <_impl_backend$services$canvas_collaboration$discussions$$$function__6_command+0x918>
100699c6c:     	ldr	x8, [x20]
100699c70:     	subs	x8, x8, #0x1
100699c74:     	str	x8, [x20]
100699c78:     	b.ne	0x100699c8c <_impl_backend$services$canvas_collaboration$discussions$$$function__6_command+0x918>
100699c7c:     	ldr	x8, [x20, #0x8]
100699c80:     	ldr	x8, [x8, #0x30]
100699c84:     	mov	x0, x20
100699c88:     	blr	x8
100699c8c:     	cbz	x21, 0x100699cb0 <_impl_backend$services$canvas_collaboration$discussions$$$function__6_command+0x93c>
100699c90:     	ldr	x8, [x21]
100699c94:     	subs	x8, x8, #0x1
100699c98:     	str	x8, [x21]
100699c9c:     	b.ne	0x100699cb0 <_impl_backend$services$canvas_collaboration$discussions$$$function__6_command+0x93c>
100699ca0:     	ldr	x8, [x21, #0x8]
100699ca4:     	ldr	x8, [x8, #0x30]
100699ca8:     	mov	x0, x21
100699cac:     	blr	x8
100699cb0:     	mov	x20, x27
100699cb4:     	cbz	x25, 0x100699cd8 <_impl_backend$services$canvas_collaboration$discussions$$$function__6_command+0x964>
100699cb8:     	ldr	x8, [x25]
100699cbc:     	subs	x8, x8, #0x1
100699cc0:     	str	x8, [x25]
100699cc4:     	b.ne	0x100699cd8 <_impl_backend$services$canvas_collaboration$discussions$$$function__6_command+0x964>
100699cc8:     	ldr	x8, [x25, #0x8]
100699ccc:     	ldr	x8, [x8, #0x30]
100699cd0:     	mov	x0, x25
100699cd4:     	blr	x8
100699cd8:     	ldr	x25, [sp, #0x108]
100699cdc:     	cbz	x26, 0x100699d00 <_impl_backend$services$canvas_collaboration$discussions$$$function__6_command+0x98c>
100699ce0:     	ldr	x8, [x26]
100699ce4:     	subs	x8, x8, #0x1
100699ce8:     	str	x8, [x26]
100699cec:     	b.ne	0x100699d00 <_impl_backend$services$canvas_collaboration$discussions$$$function__6_command+0x98c>
100699cf0:     	ldr	x8, [x26, #0x8]
100699cf4:     	ldr	x8, [x8, #0x30]
100699cf8:     	mov	x0, x26
100699cfc:     	blr	x8
100699d00:     	cbz	x20, 0x100699d14 <_impl_backend$services$canvas_collaboration$discussions$$$function__6_command+0x9a0>
100699d04:     	ldr	x8, [x20]
100699d08:     	subs	x8, x8, #0x1
100699d0c:     	str	x8, [x20]
100699d10:     	b.eq	0x10069a004 <_impl_backend$services$canvas_collaboration$discussions$$$function__6_command+0xc90>
100699d14:     	ldr	x21, [sp, #0x138]
100699d18:     	ldr	x22, [sp, #0x120]
100699d1c:     	ldr	x0, [sp, #0xe8]
100699d20:     	ldr	x26, [sp, #0xf8]
100699d24:     	cbz	x0, 0x100699d38 <_impl_backend$services$canvas_collaboration$discussions$$$function__6_command+0x9c4>
100699d28:     	ldr	x8, [x0]
100699d2c:     	subs	x8, x8, #0x1
100699d30:     	str	x8, [x0]
100699d34:     	b.eq	0x10069a02c <_impl_backend$services$canvas_collaboration$discussions$$$function__6_command+0xcb8>
100699d38:     	ldr	x8, [x22]
100699d3c:     	subs	x8, x8, #0x1
100699d40:     	str	x8, [x22]
100699d44:     	ldr	x20, [sp, #0x118]
100699d48:     	b.ne	0x100699d5c <_impl_backend$services$canvas_collaboration$discussions$$$function__6_command+0x9e8>
100699d4c:     	ldr	x8, [x22, #0x8]
100699d50:     	ldr	x8, [x8, #0x30]
100699d54:     	mov	x0, x22
100699d58:     	blr	x8
100699d5c:     	cbz	x28, 0x100699d80 <_impl_backend$services$canvas_collaboration$discussions$$$function__6_command+0xa0c>
100699d60:     	ldr	x8, [x28]
100699d64:     	subs	x8, x8, #0x1
100699d68:     	str	x8, [x28]
100699d6c:     	b.ne	0x100699d80 <_impl_backend$services$canvas_collaboration$discussions$$$function__6_command+0xa0c>
100699d70:     	ldr	x8, [x28, #0x8]
100699d74:     	ldr	x8, [x8, #0x30]
100699d78:     	mov	x0, x28
100699d7c:     	blr	x8
100699d80:     	cbz	x26, 0x100699da4 <_impl_backend$services$canvas_collaboration$discussions$$$function__6_command+0xa30>
100699d84:     	ldr	x8, [x26]
100699d88:     	subs	x8, x8, #0x1
100699d8c:     	str	x8, [x26]
100699d90:     	b.ne	0x100699da4 <_impl_backend$services$canvas_collaboration$discussions$$$function__6_command+0xa30>
100699d94:     	ldr	x8, [x26, #0x8]
100699d98:     	ldr	x8, [x8, #0x30]
100699d9c:     	mov	x0, x26
100699da0:     	blr	x8
100699da4:     	cbz	x20, 0x100699dc8 <_impl_backend$services$canvas_collaboration$discussions$$$function__6_command+0xa54>
100699da8:     	ldr	x8, [x20]
100699dac:     	subs	x8, x8, #0x1
100699db0:     	str	x8, [x20]
100699db4:     	b.ne	0x100699dc8 <_impl_backend$services$canvas_collaboration$discussions$$$function__6_command+0xa54>
100699db8:     	ldr	x8, [x20, #0x8]
100699dbc:     	ldr	x8, [x8, #0x30]
100699dc0:     	mov	x0, x20
100699dc4:     	blr	x8
100699dc8:     	ldr	q0, [sp, #0x160]
100699dcc:     	stur	q0, [x29, #-0xd0]
100699dd0:     	ldr	x8, [sp, #0x170]
100699dd4:     	stur	x8, [x29, #-0xc0]
100699dd8:     	ldr	x8, [x24]
100699ddc:     	subs	x8, x8, #0x1
100699de0:     	str	x8, [x24]
100699de4:     	ldp	x22, x20, [sp, #0x128]
100699de8:     	b.eq	0x100699f10 <_impl_backend$services$canvas_collaboration$discussions$$$function__6_command+0xb9c>
100699dec:     	ldr	x0, [sp, #0x140]
100699df0:     	ldr	x8, [x0]
100699df4:     	subs	x8, x8, #0x1
100699df8:     	str	x8, [x0]
100699dfc:     	b.eq	0x100699f34 <_impl_backend$services$canvas_collaboration$discussions$$$function__6_command+0xbc0>
100699e00:     	ldr	x8, [x22]
100699e04:     	subs	x8, x8, #0x1
100699e08:     	str	x8, [x22]
100699e0c:     	b.eq	0x100699f50 <_impl_backend$services$canvas_collaboration$discussions$$$function__6_command+0xbdc>
100699e10:     	ldr	x8, [x20]
100699e14:     	subs	x8, x8, #0x1
100699e18:     	str	x8, [x20]
100699e1c:     	b.eq	0x100699f70 <_impl_backend$services$canvas_collaboration$discussions$$$function__6_command+0xbfc>
100699e20:     	ldr	x8, [x21]
100699e24:     	subs	x8, x8, #0x1
100699e28:     	str	x8, [x21]
100699e2c:     	b.eq	0x100699f90 <_impl_backend$services$canvas_collaboration$discussions$$$function__6_command+0xc1c>
100699e30:     	ldr	x8, [x23]
100699e34:     	subs	x8, x8, #0x1
100699e38:     	str	x8, [x23]
100699e3c:     	b.eq	0x100699fb0 <_impl_backend$services$canvas_collaboration$discussions$$$function__6_command+0xc3c>
100699e40:     	ldr	x8, [x19]
100699e44:     	subs	x8, x8, #0x1
100699e48:     	str	x8, [x19]
100699e4c:     	b.eq	0x100699fd0 <_impl_backend$services$canvas_collaboration$discussions$$$function__6_command+0xc5c>
100699e50:     	ldur	x8, [x29, #-0xc0]
100699e54:     	ldp	x0, x20, [x25, #0x60]
100699e58:     	ldr	x19, [x25, #0x70]
100699e5c:     	ldur	q0, [x29, #-0xd0]
100699e60:     	str	q0, [x25, #0x60]
100699e64:     	str	x8, [x25, #0x70]
100699e68:     	cbz	x0, 0x100699e88 <_impl_backend$services$canvas_collaboration$discussions$$$function__6_command+0xb14>
100699e6c:     	ldr	x8, [x0]
100699e70:     	subs	x8, x8, #0x1
100699e74:     	str	x8, [x0]
100699e78:     	b.ne	0x100699e88 <_impl_backend$services$canvas_collaboration$discussions$$$function__6_command+0xb14>
100699e7c:     	ldr	x8, [x0, #0x8]
100699e80:     	ldr	x8, [x8, #0x30]
100699e84:     	blr	x8
100699e88:     	cbz	x20, 0x100699eac <_impl_backend$services$canvas_collaboration$discussions$$$function__6_command+0xb38>
100699e8c:     	ldr	x8, [x20]
100699e90:     	subs	x8, x8, #0x1
100699e94:     	str	x8, [x20]
100699e98:     	b.ne	0x100699eac <_impl_backend$services$canvas_collaboration$discussions$$$function__6_command+0xb38>
100699e9c:     	ldr	x8, [x20, #0x8]
100699ea0:     	ldr	x8, [x8, #0x30]
100699ea4:     	mov	x0, x20
100699ea8:     	blr	x8
100699eac:     	mov	x24, #0x0               ; =0
100699eb0:     	cbz	x19, 0x100699ed4 <_impl_backend$services$canvas_collaboration$discussions$$$function__6_command+0xb60>
100699eb4:     	ldr	x8, [x19]
100699eb8:     	subs	x8, x8, #0x1
100699ebc:     	str	x8, [x19]
100699ec0:     	b.ne	0x100699ed4 <_impl_backend$services$canvas_collaboration$discussions$$$function__6_command+0xb60>
100699ec4:     	ldr	x8, [x19, #0x8]
100699ec8:     	ldr	x8, [x8, #0x30]
100699ecc:     	mov	x0, x19
100699ed0:     	blr	x8
100699ed4:     	ldur	x8, [x29, #-0x60]
100699ed8:     	adrp	x9, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100699edc:     	ldr	x9, [x9, #0x10]
100699ee0:     	ldr	x9, [x9]
100699ee4:     	cmp	x9, x8
100699ee8:     	b.ne	0x10069b8f8 <_impl_backend$services$canvas_collaboration$discussions$$$function__6_command+0x2584>
100699eec:     	mov	x0, x24
100699ef0:     	add	sp, sp, #0x220
100699ef4:     	ldp	x29, x30, [sp, #0x50]
100699ef8:     	ldp	x20, x19, [sp, #0x40]
100699efc:     	ldp	x22, x21, [sp, #0x30]
100699f00:     	ldp	x24, x23, [sp, #0x20]
100699f04:     	ldp	x26, x25, [sp, #0x10]
100699f08:     	ldp	x28, x27, [sp], #0x60
100699f0c:     	ret
100699f10:     	ldr	x8, [x24, #0x8]
100699f14:     	ldr	x8, [x8, #0x30]
100699f18:     	mov	x0, x24
100699f1c:     	blr	x8
100699f20:     	ldr	x0, [sp, #0x140]
100699f24:     	ldr	x8, [x0]
100699f28:     	subs	x8, x8, #0x1
100699f2c:     	str	x8, [x0]
100699f30:     	b.ne	0x100699e00 <_impl_backend$services$canvas_collaboration$discussions$$$function__6_command+0xa8c>
100699f34:     	ldr	x8, [x0, #0x8]
100699f38:     	ldr	x8, [x8, #0x30]
100699f3c:     	blr	x8
100699f40:     	ldr	x8, [x22]
100699f44:     	subs	x8, x8, #0x1
100699f48:     	str	x8, [x22]
100699f4c:     	b.ne	0x100699e10 <_impl_backend$services$canvas_collaboration$discussions$$$function__6_command+0xa9c>
100699f50:     	ldr	x8, [x22, #0x8]
100699f54:     	ldr	x8, [x8, #0x30]
100699f58:     	mov	x0, x22
100699f5c:     	blr	x8
100699f60:     	ldr	x8, [x20]
100699f64:     	subs	x8, x8, #0x1
100699f68:     	str	x8, [x20]
100699f6c:     	b.ne	0x100699e20 <_impl_backend$services$canvas_collaboration$discussions$$$function__6_command+0xaac>
100699f70:     	ldr	x8, [x20, #0x8]
100699f74:     	ldr	x8, [x8, #0x30]
100699f78:     	mov	x0, x20
100699f7c:     	blr	x8
100699f80:     	ldr	x8, [x21]
100699f84:     	subs	x8, x8, #0x1
100699f88:     	str	x8, [x21]
100699f8c:     	b.ne	0x100699e30 <_impl_backend$services$canvas_collaboration$discussions$$$function__6_command+0xabc>
100699f90:     	ldr	x8, [x21, #0x8]
100699f94:     	ldr	x8, [x8, #0x30]
100699f98:     	mov	x0, x21
100699f9c:     	blr	x8
100699fa0:     	ldr	x8, [x23]
100699fa4:     	subs	x8, x8, #0x1
100699fa8:     	str	x8, [x23]
100699fac:     	b.ne	0x100699e40 <_impl_backend$services$canvas_collaboration$discussions$$$function__6_command+0xacc>
100699fb0:     	ldr	x8, [x23, #0x8]
100699fb4:     	ldr	x8, [x8, #0x30]
100699fb8:     	mov	x0, x23
100699fbc:     	blr	x8
100699fc0:     	ldr	x8, [x19]
100699fc4:     	subs	x8, x8, #0x1
100699fc8:     	str	x8, [x19]
100699fcc:     	b.ne	0x100699e50 <_impl_backend$services$canvas_collaboration$discussions$$$function__6_command+0xadc>
100699fd0:     	ldr	x8, [x19, #0x8]
100699fd4:     	ldr	x8, [x8, #0x30]
100699fd8:     	mov	x0, x19
100699fdc:     	blr	x8
100699fe0:     	b	0x100699e50 <_impl_backend$services$canvas_collaboration$discussions$$$function__6_command+0xadc>
100699fe4:     	ldr	x8, [x0, #0x8]
100699fe8:     	ldr	x8, [x8, #0x30]
100699fec:     	blr	x8
100699ff0:     	ldr	x8, [x22]
100699ff4:     	subs	x8, x8, #0x1
100699ff8:     	str	x8, [x22]
100699ffc:     	b.ne	0x100699b84 <_impl_backend$services$canvas_collaboration$discussions$$$function__6_command+0x810>
10069a000:     	b	0x100699b74 <_impl_backend$services$canvas_collaboration$discussions$$$function__6_command+0x800>
10069a004:     	ldr	x8, [x20, #0x8]
10069a008:     	ldr	x8, [x8, #0x30]
10069a00c:     	mov	x0, x20
10069a010:     	blr	x8
10069a014:     	ldr	x21, [sp, #0x138]
10069a018:     	ldr	x22, [sp, #0x120]
10069a01c:     	ldr	x0, [sp, #0xe8]
10069a020:     	ldr	x26, [sp, #0xf8]
10069a024:     	cbnz	x0, 0x100699d28 <_impl_backend$services$canvas_collaboration$discussions$$$function__6_command+0x9b4>
10069a028:     	b	0x100699d38 <_impl_backend$services$canvas_collaboration$discussions$$$function__6_command+0x9c4>
10069a02c:     	ldr	x8, [x0, #0x8]
10069a030:     	ldr	x8, [x8, #0x30]
10069a034:     	blr	x8
10069a038:     	ldr	x8, [x22]
10069a03c:     	subs	x8, x8, #0x1
10069a040:     	str	x8, [x22]
10069a044:     	ldr	x20, [sp, #0x118]
10069a048:     	b.ne	0x100699d5c <_impl_backend$services$canvas_collaboration$discussions$$$function__6_command+0x9e8>
10069a04c:     	b	0x100699d4c <_impl_backend$services$canvas_collaboration$discussions$$$function__6_command+0x9d8>
10069a050:     	ldr	x8, [x22, #0x8]
10069a054:     	ldr	x8, [x8, #0x30]
10069a058:     	mov	x0, x22
10069a05c:     	blr	x8
10069a060:     	str	xzr, [x22, #0x88]
10069a064:     	ldr	x0, [sp, #0x158]
10069a068:     	ldr	x8, [x0]
10069a06c:     	subs	x8, x8, #0x1
10069a070:     	str	x8, [x0]
10069a074:     	b.ne	0x100699854 <_impl_backend$services$canvas_collaboration$discussions$$$function__6_command+0x4e0>
10069a078:     	ldr	x8, [x0, #0x8]
10069a07c:     	ldr	x8, [x8, #0x30]
10069a080:     	blr	x8
10069a084:     	ldr	x0, [sp, #0xf8]
10069a088:     	cbz	x0, 0x10069a0a8 <_impl_backend$services$canvas_collaboration$discussions$$$function__6_command+0xd34>
10069a08c:     	ldr	x8, [x0]
10069a090:     	subs	x8, x8, #0x1
10069a094:     	str	x8, [x0]
10069a098:     	b.ne	0x10069a0a8 <_impl_backend$services$canvas_collaboration$discussions$$$function__6_command+0xd34>
10069a09c:     	ldr	x8, [x0, #0x8]
10069a0a0:     	ldr	x8, [x8, #0x30]
10069a0a4:     	blr	x8
10069a0a8:     	ldr	x0, [sp, #0x150]
10069a0ac:     	cbz	x0, 0x10069a0cc <_impl_backend$services$canvas_collaboration$discussions$$$function__6_command+0xd58>
10069a0b0:     	ldr	x8, [x0]
10069a0b4:     	subs	x8, x8, #0x1
10069a0b8:     	str	x8, [x0]
10069a0bc:     	b.ne	0x10069a0cc <_impl_backend$services$canvas_collaboration$discussions$$$function__6_command+0xd58>
10069a0c0:     	ldr	x8, [x0, #0x8]
10069a0c4:     	ldr	x8, [x8, #0x30]
10069a0c8:     	blr	x8
10069a0cc:     	cbz	x23, 0x10069a0f0 <_impl_backend$services$canvas_collaboration$discussions$$$function__6_command+0xd7c>
10069a0d0:     	ldr	x8, [x23]
10069a0d4:     	subs	x8, x8, #0x1
10069a0d8:     	str	x8, [x23]
10069a0dc:     	b.ne	0x10069a0f0 <_impl_backend$services$canvas_collaboration$discussions$$$function__6_command+0xd7c>
10069a0e0:     	ldr	x8, [x23, #0x8]
10069a0e4:     	ldr	x8, [x8, #0x30]
10069a0e8:     	mov	x0, x23
10069a0ec:     	blr	x8
10069a0f0:     	cbz	x26, 0x10069a114 <_impl_backend$services$canvas_collaboration$discussions$$$function__6_command+0xda0>
10069a0f4:     	ldr	x8, [x26]
10069a0f8:     	subs	x8, x8, #0x1
10069a0fc:     	str	x8, [x26]
10069a100:     	b.ne	0x10069a114 <_impl_backend$services$canvas_collaboration$discussions$$$function__6_command+0xda0>
10069a104:     	ldr	x8, [x26, #0x8]
10069a108:     	ldr	x8, [x8, #0x30]
10069a10c:     	mov	x0, x26
10069a110:     	blr	x8
10069a114:     	ldr	x21, [sp, #0xf0]
10069a118:     	cbz	x20, 0x10069a13c <_impl_backend$services$canvas_collaboration$discussions$$$function__6_command+0xdc8>
10069a11c:     	ldr	x8, [x20]
10069a120:     	subs	x8, x8, #0x1
10069a124:     	str	x8, [x20]
10069a128:     	b.ne	0x10069a13c <_impl_backend$services$canvas_collaboration$discussions$$$function__6_command+0xdc8>
10069a12c:     	ldr	x8, [x20, #0x8]
10069a130:     	ldr	x8, [x8, #0x30]
10069a134:     	mov	x0, x20
10069a138:     	blr	x8
10069a13c:     	ldp	x20, x0, [sp, #0xd0]
10069a140:     	mov	x26, x28
10069a144:     	cbz	x0, 0x10069a164 <_impl_backend$services$canvas_collaboration$discussions$$$function__6_command+0xdf0>
10069a148:     	ldr	x8, [x0]
10069a14c:     	subs	x8, x8, #0x1
10069a150:     	str	x8, [x0]
10069a154:     	b.ne	0x10069a164 <_impl_backend$services$canvas_collaboration$discussions$$$function__6_command+0xdf0>
10069a158:     	ldr	x8, [x0, #0x8]
10069a15c:     	ldr	x8, [x8, #0x30]
10069a160:     	blr	x8
10069a164:     	ldr	x0, [sp, #0xe0]
10069a168:     	ldr	x28, [sp, #0xc8]
10069a16c:     	cbz	x0, 0x10069a18c <_impl_backend$services$canvas_collaboration$discussions$$$function__6_command+0xe18>
10069a170:     	ldr	x8, [x0]
10069a174:     	subs	x8, x8, #0x1
10069a178:     	str	x8, [x0]
10069a17c:     	b.ne	0x10069a18c <_impl_backend$services$canvas_collaboration$discussions$$$function__6_command+0xe18>
10069a180:     	ldr	x8, [x0, #0x8]
10069a184:     	ldr	x8, [x8, #0x30]
10069a188:     	blr	x8
10069a18c:     	cbz	x20, 0x10069a1b0 <_impl_backend$services$canvas_collaboration$discussions$$$function__6_command+0xe3c>
10069a190:     	ldr	x8, [x20]
10069a194:     	subs	x8, x8, #0x1
10069a198:     	str	x8, [x20]
10069a19c:     	b.ne	0x10069a1b0 <_impl_backend$services$canvas_collaboration$discussions$$$function__6_command+0xe3c>
10069a1a0:     	ldr	x8, [x20, #0x8]
10069a1a4:     	ldr	x8, [x8, #0x30]
10069a1a8:     	mov	x0, x20
10069a1ac:     	blr	x8
10069a1b0:     	cbz	x28, 0x10069a1d4 <_impl_backend$services$canvas_collaboration$discussions$$$function__6_command+0xe60>
10069a1b4:     	ldr	x8, [x28]
10069a1b8:     	subs	x8, x8, #0x1
10069a1bc:     	str	x8, [x28]
10069a1c0:     	b.ne	0x10069a1d4 <_impl_backend$services$canvas_collaboration$discussions$$$function__6_command+0xe60>
10069a1c4:     	ldr	x8, [x28, #0x8]
10069a1c8:     	ldr	x8, [x8, #0x30]
10069a1cc:     	mov	x0, x28
10069a1d0:     	blr	x8
10069a1d4:     	ldr	x22, [sp, #0x138]
10069a1d8:     	ldr	x23, [sp, #0x120]
10069a1dc:     	cbz	x25, 0x10069a200 <_impl_backend$services$canvas_collaboration$discussions$$$function__6_command+0xe8c>
10069a1e0:     	ldr	x8, [x25]
10069a1e4:     	subs	x8, x8, #0x1
10069a1e8:     	str	x8, [x25]
10069a1ec:     	b.ne	0x10069a200 <_impl_backend$services$canvas_collaboration$discussions$$$function__6_command+0xe8c>
10069a1f0:     	ldr	x8, [x25, #0x8]
10069a1f4:     	ldr	x8, [x8, #0x30]
10069a1f8:     	mov	x0, x25
10069a1fc:     	blr	x8
10069a200:     	ldr	x8, [x23]
10069a204:     	subs	x8, x8, #0x1
10069a208:     	str	x8, [x23]
10069a20c:     	ldr	x20, [sp, #0xe8]
10069a210:     	b.ne	0x10069a224 <_impl_backend$services$canvas_collaboration$discussions$$$function__6_command+0xeb0>
10069a214:     	ldr	x8, [x23, #0x8]
10069a218:     	ldr	x8, [x8, #0x30]
10069a21c:     	mov	x0, x23
10069a220:     	blr	x8
10069a224:     	cbz	x20, 0x10069a248 <_impl_backend$services$canvas_collaboration$discussions$$$function__6_command+0xed4>
10069a228:     	ldr	x8, [x20]
10069a22c:     	subs	x8, x8, #0x1
10069a230:     	str	x8, [x20]
10069a234:     	b.ne	0x10069a248 <_impl_backend$services$canvas_collaboration$discussions$$$function__6_command+0xed4>
10069a238:     	ldr	x8, [x20, #0x8]
10069a23c:     	ldr	x8, [x8, #0x30]
10069a240:     	mov	x0, x20
10069a244:     	blr	x8
10069a248:     	cbz	x26, 0x10069a26c <_impl_backend$services$canvas_collaboration$discussions$$$function__6_command+0xef8>
10069a24c:     	ldr	x8, [x26]
10069a250:     	subs	x8, x8, #0x1
10069a254:     	str	x8, [x26]
10069a258:     	b.ne	0x10069a26c <_impl_backend$services$canvas_collaboration$discussions$$$function__6_command+0xef8>
10069a25c:     	ldr	x8, [x26, #0x8]
10069a260:     	ldr	x8, [x8, #0x30]
10069a264:     	mov	x0, x26
10069a268:     	blr	x8
10069a26c:     	ldr	x0, [sp, #0x118]
10069a270:     	cbz	x0, 0x10069a290 <_impl_backend$services$canvas_collaboration$discussions$$$function__6_command+0xf1c>
10069a274:     	ldr	x8, [x0]
10069a278:     	subs	x8, x8, #0x1
10069a27c:     	str	x8, [x0]
10069a280:     	b.ne	0x10069a290 <_impl_backend$services$canvas_collaboration$discussions$$$function__6_command+0xf1c>
10069a284:     	ldr	x8, [x0, #0x8]
10069a288:     	ldr	x8, [x8, #0x30]
10069a28c:     	blr	x8
10069a290:     	ldr	x0, [sp, #0x148]
10069a294:     	ldr	x8, [x0]
10069a298:     	subs	x8, x8, #0x1
10069a29c:     	str	x8, [x0]
10069a2a0:     	ldp	x23, x20, [sp, #0x128]
10069a2a4:     	b.eq	0x10069a300 <_impl_backend$services$canvas_collaboration$discussions$$$function__6_command+0xf8c>
10069a2a8:     	ldr	x0, [sp, #0x140]
10069a2ac:     	ldr	x8, [x0]
10069a2b0:     	subs	x8, x8, #0x1
10069a2b4:     	str	x8, [x0]
10069a2b8:     	b.eq	0x10069a320 <_impl_backend$services$canvas_collaboration$discussions$$$function__6_command+0xfac>
10069a2bc:     	ldr	x8, [x23]
10069a2c0:     	subs	x8, x8, #0x1
10069a2c4:     	str	x8, [x23]
10069a2c8:     	b.eq	0x10069a33c <_impl_backend$services$canvas_collaboration$discussions$$$function__6_command+0xfc8>
10069a2cc:     	ldr	x8, [x20]
10069a2d0:     	subs	x8, x8, #0x1
10069a2d4:     	str	x8, [x20]
10069a2d8:     	b.eq	0x10069a35c <_impl_backend$services$canvas_collaboration$discussions$$$function__6_command+0xfe8>
10069a2dc:     	ldr	x8, [x22]
10069a2e0:     	subs	x8, x8, #0x1
10069a2e4:     	str	x8, [x22]
10069a2e8:     	b.eq	0x10069a37c <_impl_backend$services$canvas_collaboration$discussions$$$function__6_command+0x1008>
10069a2ec:     	ldr	x8, [x21]
10069a2f0:     	subs	x8, x8, #0x1
10069a2f4:     	str	x8, [x21]
10069a2f8:     	b.ne	0x100699eb4 <_impl_backend$services$canvas_collaboration$discussions$$$function__6_command+0xb40>
10069a2fc:     	b	0x10069a39c <_impl_backend$services$canvas_collaboration$discussions$$$function__6_command+0x1028>
10069a300:     	ldr	x8, [x0, #0x8]
10069a304:     	ldr	x8, [x8, #0x30]
10069a308:     	blr	x8
10069a30c:     	ldr	x0, [sp, #0x140]
10069a310:     	ldr	x8, [x0]
10069a314:     	subs	x8, x8, #0x1
10069a318:     	str	x8, [x0]
10069a31c:     	b.ne	0x10069a2bc <_impl_backend$services$canvas_collaboration$discussions$$$function__6_command+0xf48>
10069a320:     	ldr	x8, [x0, #0x8]
10069a324:     	ldr	x8, [x8, #0x30]
10069a328:     	blr	x8
10069a32c:     	ldr	x8, [x23]
10069a330:     	subs	x8, x8, #0x1
10069a334:     	str	x8, [x23]
10069a338:     	b.ne	0x10069a2cc <_impl_backend$services$canvas_collaboration$discussions$$$function__6_command+0xf58>
10069a33c:     	ldr	x8, [x23, #0x8]
10069a340:     	ldr	x8, [x8, #0x30]
10069a344:     	mov	x0, x23
10069a348:     	blr	x8
10069a34c:     	ldr	x8, [x20]
10069a350:     	subs	x8, x8, #0x1
10069a354:     	str	x8, [x20]
10069a358:     	b.ne	0x10069a2dc <_impl_backend$services$canvas_collaboration$discussions$$$function__6_command+0xf68>
10069a35c:     	ldr	x8, [x20, #0x8]
10069a360:     	ldr	x8, [x8, #0x30]
10069a364:     	mov	x0, x20
10069a368:     	blr	x8
10069a36c:     	ldr	x8, [x22]
10069a370:     	subs	x8, x8, #0x1
10069a374:     	str	x8, [x22]
10069a378:     	b.ne	0x10069a2ec <_impl_backend$services$canvas_collaboration$discussions$$$function__6_command+0xf78>
10069a37c:     	ldr	x8, [x22, #0x8]
10069a380:     	ldr	x8, [x8, #0x30]
10069a384:     	mov	x0, x22
10069a388:     	blr	x8
10069a38c:     	ldr	x8, [x21]
10069a390:     	subs	x8, x8, #0x1
10069a394:     	str	x8, [x21]
10069a398:     	b.ne	0x100699eb4 <_impl_backend$services$canvas_collaboration$discussions$$$function__6_command+0xb40>
10069a39c:     	ldr	x8, [x21, #0x8]
10069a3a0:     	ldr	x8, [x8, #0x30]
10069a3a4:     	mov	x0, x21
10069a3a8:     	blr	x8
10069a3ac:     	b	0x100699eb4 <_impl_backend$services$canvas_collaboration$discussions$$$function__6_command+0xb40>
10069a3b0:     	adrp	x21, 0x1025fc000 <__MergedGlobals.124+0x580>
10069a3b4:     	add	x21, x21, #0x630
10069a3b8:     	ldr	x23, [x21, #0x168]
10069a3bc:     	mov	x0, x27
10069a3c0:     	mov	w1, #0x2                ; =2
10069a3c4:     	bl	0x102416350 <_MAKE_TUPLE_EMPTY>
10069a3c8:     	mov	x20, x0
10069a3cc:     	ldr	x8, [x28]
10069a3d0:     	add	x8, x8, #0x1
10069a3d4:     	str	x8, [x28]
10069a3d8:     	str	x28, [x0, #0x18]
10069a3dc:     	ldr	x9, [sp, #0xf8]
10069a3e0:     	ldr	x8, [x9]
10069a3e4:     	add	x8, x8, #0x1
10069a3e8:     	str	x8, [x9]
10069a3ec:     	str	x9, [x0, #0x20]
10069a3f0:     	mov	w8, #0x34               ; =52
10069a3f4:     	str	w8, [x22, #0x28]
10069a3f8:     	stp	x23, x0, [x29, #-0xb0]
10069a3fc:     	ldr	x2, [x21]
10069a400:     	sub	x3, x29, #0xb0
10069a404:     	mov	x0, x27
10069a408:     	mov	x1, x24
10069a40c:     	bl	0x102575604 <_CALL_METHOD_WITH_ARGS2>
10069a410:     	mov	x21, x0
10069a414:     	ldr	x8, [x20]
10069a418:     	subs	x8, x8, #0x1
10069a41c:     	str	x8, [x20]
10069a420:     	b.ne	0x10069a434 <_impl_backend$services$canvas_collaboration$discussions$$$function__6_command+0x10c0>
10069a424:     	ldr	x8, [x20, #0x8]
10069a428:     	ldr	x8, [x8, #0x30]
10069a42c:     	mov	x0, x20
10069a430:     	blr	x8
10069a434:     	cbnz	x21, 0x10069a8c0 <_impl_backend$services$canvas_collaboration$discussions$$$function__6_command+0x154c>
10069a438:     	ldr	q0, [x27, #0x60]
10069a43c:     	stur	q0, [x29, #-0xd0]
10069a440:     	ldr	x8, [x27, #0x70]
10069a444:     	stur	x8, [x29, #-0xc0]
10069a448:     	stp	xzr, xzr, [x27, #0x68]
10069a44c:     	str	xzr, [x27, #0x60]
10069a450:     	stur	x8, [x29, #-0xe0]
10069a454:     	ldur	q0, [x29, #-0xd0]
10069a458:     	stur	q0, [x29, #-0xf0]
10069a45c:     	ldr	x0, [sp, #0x158]
10069a460:     	ldr	x9, [sp, #0xf8]
10069a464:     	mov	x16, #0x0               ; =0
10069a468:     	mov	x28, #0x0               ; =0
10069a46c:     	mov	x2, #0x0                ; =0
10069a470:     	mov	x25, #0x0               ; =0
10069a474:     	mov	x14, #0x0               ; =0
10069a478:     	mov	x15, #0x0               ; =0
10069a47c:     	mov	x12, #0x0               ; =0
10069a480:     	mov	x13, #0x0               ; =0
10069a484:     	mov	x11, #0x0               ; =0
10069a488:     	mov	x10, #0x0               ; =0
10069a48c:     	str	xzr, [sp, #0x110]
10069a490:     	str	xzr, [sp, #0x150]
10069a494:     	ldur	q0, [x29, #-0xf0]
10069a498:     	stur	q0, [x29, #-0xd0]
10069a49c:     	ldur	x8, [x29, #-0xe0]
10069a4a0:     	stur	x8, [x29, #-0xc0]
10069a4a4:     	mov	w1, #0x34               ; =52
10069a4a8:     	b	0x100699978 <_impl_backend$services$canvas_collaboration$discussions$$$function__6_command+0x604>
10069a4ac:     	bl	0x1006948fc <_module_var_accessor_backend$services$canvas_collaboration$discussions$json>
10069a4b0:     	cbz	x0, 0x10069b024 <_impl_backend$services$canvas_collaboration$discussions$$$function__6_command+0x1cb0>
10069a4b4:     	mov	x1, x0
10069a4b8:     	adrp	x8, 0x1025fc000 <__MergedGlobals.124+0x580>
10069a4bc:     	ldr	x2, [x8, #0x728]
10069a4c0:     	mov	x0, x27
10069a4c4:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
10069a4c8:     	cbz	x0, 0x10069a870 <_impl_backend$services$canvas_collaboration$discussions$$$function__6_command+0x14fc>
10069a4cc:     	mov	x20, x0
10069a4d0:     	adrp	x8, 0x1025fc000 <__MergedGlobals.124+0x580>
10069a4d4:     	ldr	x2, [x8, #0x7a8]
10069a4d8:     	mov	x0, x27
10069a4dc:     	mov	x1, x26
10069a4e0:     	bl	0x100694a20 <_LOOKUP_SUBSCRIPT>
10069a4e4:     	cbz	x0, 0x10069a760 <_impl_backend$services$canvas_collaboration$discussions$$$function__6_command+0x13ec>
10069a4e8:     	mov	x21, x0
10069a4ec:     	mov	w8, #0x38               ; =56
10069a4f0:     	str	w8, [x22, #0x28]
10069a4f4:     	mov	x0, x27
10069a4f8:     	mov	x1, x20
10069a4fc:     	mov	x2, x21
10069a500:     	bl	0x10256a528 <_CALL_FUNCTION_WITH_SINGLE_ARG>
10069a504:     	str	x0, [sp, #0xc0]
10069a508:     	ldr	x8, [x20]
10069a50c:     	subs	x8, x8, #0x1
10069a510:     	str	x8, [x20]
10069a514:     	b.eq	0x10069a838 <_impl_backend$services$canvas_collaboration$discussions$$$function__6_command+0x14c4>
10069a518:     	ldr	x8, [x21]
10069a51c:     	subs	x8, x8, #0x1
10069a520:     	str	x8, [x21]
10069a524:     	b.eq	0x10069a858 <_impl_backend$services$canvas_collaboration$discussions$$$function__6_command+0x14e4>
10069a528:     	ldr	x8, [sp, #0xc0]
10069a52c:     	cbz	x8, 0x10069a870 <_impl_backend$services$canvas_collaboration$discussions$$$function__6_command+0x14fc>
10069a530:     	bl	0x10069ea68 <_module_var_accessor_backend$services$canvas_collaboration$discussions$require>
10069a534:     	cbz	x0, 0x10069b870 <_impl_backend$services$canvas_collaboration$discussions$$$function__6_command+0x24fc>
10069a538:     	mov	x20, x0
10069a53c:     	adrp	x8, 0x1025fc000 <__MergedGlobals.124+0x580>
10069a540:     	ldr	x2, [x8, #0x6b8]
10069a544:     	mov	x0, x27
10069a548:     	ldr	x1, [sp, #0xc0]
10069a54c:     	bl	0x100694a20 <_LOOKUP_SUBSCRIPT>
10069a550:     	cbz	x0, 0x10069a7e0 <_impl_backend$services$canvas_collaboration$discussions$$$function__6_command+0x146c>
10069a554:     	mov	x23, x0
10069a558:     	ldr	x1, [sp, #0xf8]
10069a55c:     	bl	0x102592d60 <dyld_stub_binder+0x102592d60>
10069a560:     	mov	x21, x0
10069a564:     	ldr	x8, [x23]
10069a568:     	subs	x8, x8, #0x1
10069a56c:     	str	x8, [x23]
10069a570:     	b.ne	0x10069a584 <_impl_backend$services$canvas_collaboration$discussions$$$function__6_command+0x1210>
10069a574:     	ldr	x8, [x23, #0x8]
10069a578:     	ldr	x8, [x8, #0x30]
10069a57c:     	mov	x0, x23
10069a580:     	blr	x8
10069a584:     	cmn	w21, #0x1
10069a588:     	b.eq	0x10069a7e0 <_impl_backend$services$canvas_collaboration$discussions$$$function__6_command+0x146c>
10069a58c:     	adrp	x28, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
10069a590:     	ldr	x28, [x28, #0x380]
10069a594:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
10069a598:     	ldr	x8, [x8, #0x3a0]
10069a59c:     	cmp	w21, #0x1
10069a5a0:     	csel	x8, x8, x28, eq
10069a5a4:     	mov	w9, #0x39               ; =57
10069a5a8:     	str	w9, [x22, #0x28]
10069a5ac:     	stur	x8, [x29, #-0xb0]
10069a5b0:     	adrp	x8, 0x1025fc000 <__MergedGlobals.124+0x580>
10069a5b4:     	add	x8, x8, #0x7b0
10069a5b8:     	ldr	q0, [x8]
10069a5bc:     	stur	q0, [x29, #-0xa8]
10069a5c0:     	sub	x2, x29, #0xb0
10069a5c4:     	mov	x0, x27
10069a5c8:     	mov	x1, x20
10069a5cc:     	bl	0x10256b2c0 <_CALL_FUNCTION_WITH_ARGS3>
10069a5d0:     	cbz	x0, 0x10069a7e0 <_impl_backend$services$canvas_collaboration$discussions$$$function__6_command+0x146c>
10069a5d4:     	ldr	x8, [x0]
10069a5d8:     	subs	x8, x8, #0x1
10069a5dc:     	str	x8, [x0]
10069a5e0:     	b.ne	0x10069a5f0 <_impl_backend$services$canvas_collaboration$discussions$$$function__6_command+0x127c>
10069a5e4:     	ldr	x8, [x0, #0x8]
10069a5e8:     	ldr	x8, [x8, #0x30]
10069a5ec:     	blr	x8
10069a5f0:     	adrp	x21, 0x1025fc000 <__MergedGlobals.124+0x580>
10069a5f4:     	add	x21, x21, #0x6b8
10069a5f8:     	ldr	x20, [x21, #0x10]
10069a5fc:     	mov	w0, #0x2                ; =2
10069a600:     	bl	0x102592fd0 <dyld_stub_binder+0x102592fd0>
10069a604:     	str	x0, [sp, #0xb8]
10069a608:     	mov	x1, x20
10069a60c:     	ldr	x24, [sp, #0xf8]
10069a610:     	mov	x2, x24
10069a614:     	bl	0x102592904 <dyld_stub_binder+0x102592904>
10069a618:     	adrp	x8, 0x1025d0000 <_Nuitka_Loader_Type+0x30>
10069a61c:     	add	x8, x8, #0xf78
10069a620:     	ldr	x20, [x8, #0x168]
10069a624:     	ldr	x2, [x21]
10069a628:     	mov	x0, x27
10069a62c:     	ldr	x1, [sp, #0xc0]
10069a630:     	bl	0x100694a20 <_LOOKUP_SUBSCRIPT>
10069a634:     	cbz	x0, 0x10069aa00 <_impl_backend$services$canvas_collaboration$discussions$$$function__6_command+0x168c>
10069a638:     	mov	x23, x0
10069a63c:     	mov	x0, x27
10069a640:     	mov	x1, x23
10069a644:     	mov	x2, x24
10069a648:     	bl	0x100694a20 <_LOOKUP_SUBSCRIPT>
10069a64c:     	mov	x21, x0
10069a650:     	ldr	x8, [x23]
10069a654:     	subs	x8, x8, #0x1
10069a658:     	str	x8, [x23]
10069a65c:     	b.ne	0x10069a670 <_impl_backend$services$canvas_collaboration$discussions$$$function__6_command+0x12fc>
10069a660:     	ldr	x8, [x23, #0x8]
10069a664:     	ldr	x8, [x8, #0x30]
10069a668:     	mov	x0, x23
10069a66c:     	blr	x8
10069a670:     	cbz	x21, 0x10069ac64 <_impl_backend$services$canvas_collaboration$discussions$$$function__6_command+0x18f0>
10069a674:     	adrp	x8, 0x1025d0000 <_Nuitka_Loader_Type+0x30>
10069a678:     	add	x8, x8, #0xf78
10069a67c:     	ldr	x2, [x8, #0x160]
10069a680:     	mov	x0, x27
10069a684:     	mov	x1, x21
10069a688:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
10069a68c:     	mov	x23, x0
10069a690:     	ldr	x8, [x21]
10069a694:     	subs	x8, x8, #0x1
10069a698:     	str	x8, [x21]
10069a69c:     	b.ne	0x10069a6b0 <_impl_backend$services$canvas_collaboration$discussions$$$function__6_command+0x133c>
10069a6a0:     	ldr	x8, [x21, #0x8]
10069a6a4:     	ldr	x8, [x8, #0x30]
10069a6a8:     	mov	x0, x21
10069a6ac:     	blr	x8
10069a6b0:     	cbz	x23, 0x10069ac64 <_impl_backend$services$canvas_collaboration$discussions$$$function__6_command+0x18f0>
10069a6b4:     	mov	w8, #0x3a               ; =58
10069a6b8:     	str	w8, [x22, #0x28]
10069a6bc:     	adrp	x8, 0x1025fc000 <__MergedGlobals.124+0x580>
10069a6c0:     	ldr	x2, [x8, #0x6e0]
10069a6c4:     	mov	x0, x27
10069a6c8:     	mov	x1, x23
10069a6cc:     	bl	0x10257083c <_CALL_FUNCTION_WITH_POS_ARGS1>
10069a6d0:     	mov	x21, x0
10069a6d4:     	ldr	x8, [x23]
10069a6d8:     	subs	x8, x8, #0x1
10069a6dc:     	str	x8, [x23]
10069a6e0:     	b.ne	0x10069a6f4 <_impl_backend$services$canvas_collaboration$discussions$$$function__6_command+0x1380>
10069a6e4:     	ldr	x8, [x23, #0x8]
10069a6e8:     	ldr	x8, [x8, #0x30]
10069a6ec:     	mov	x0, x23
10069a6f0:     	blr	x8
10069a6f4:     	cbz	x21, 0x10069ac64 <_impl_backend$services$canvas_collaboration$discussions$$$function__6_command+0x18f0>
10069a6f8:     	mov	x0, x21
10069a6fc:     	bl	0x100694c88 <_CHECK_IF_TRUE>
10069a700:     	cmp	w0, #0x1
10069a704:     	b.eq	0x10069ab60 <_impl_backend$services$canvas_collaboration$discussions$$$function__6_command+0x17ec>
10069a708:     	cmn	w0, #0x1
10069a70c:     	b.ne	0x10069ab30 <_impl_backend$services$canvas_collaboration$discussions$$$function__6_command+0x17bc>
10069a710:     	ldr	q0, [x27, #0x60]
10069a714:     	stur	q0, [x29, #-0xd0]
10069a718:     	ldr	x8, [x27, #0x70]
10069a71c:     	stur	x8, [x29, #-0xc0]
10069a720:     	stp	xzr, xzr, [x27, #0x68]
10069a724:     	str	xzr, [x27, #0x60]
10069a728:     	ldr	x8, [x21]
10069a72c:     	subs	x8, x8, #0x1
10069a730:     	str	x8, [x21]
10069a734:     	ldr	x0, [sp, #0x158]
10069a738:     	ldr	x9, [sp, #0xf8]
10069a73c:     	ldr	x20, [sp, #0xb8]
10069a740:     	b.ne	0x10069ac88 <_impl_backend$services$canvas_collaboration$discussions$$$function__6_command+0x1914>
10069a744:     	ldr	x8, [x21, #0x8]
10069a748:     	ldr	x8, [x8, #0x30]
10069a74c:     	mov	x0, x21
10069a750:     	blr	x8
10069a754:     	ldr	x9, [sp, #0xf8]
10069a758:     	ldr	x0, [sp, #0x158]
10069a75c:     	b	0x10069ac88 <_impl_backend$services$canvas_collaboration$discussions$$$function__6_command+0x1914>
10069a760:     	ldr	q0, [x27, #0x60]
10069a764:     	stur	q0, [x29, #-0xd0]
10069a768:     	ldr	x8, [x27, #0x70]
10069a76c:     	stur	x8, [x29, #-0xc0]
10069a770:     	stp	xzr, xzr, [x27, #0x68]
10069a774:     	str	xzr, [x27, #0x60]
10069a778:     	ldr	x8, [x20]
10069a77c:     	subs	x8, x8, #0x1
10069a780:     	str	x8, [x20]
10069a784:     	ldr	x0, [sp, #0x158]
10069a788:     	ldr	x9, [sp, #0xf8]
10069a78c:     	b.ne	0x10069a7a8 <_impl_backend$services$canvas_collaboration$discussions$$$function__6_command+0x1434>
10069a790:     	ldr	x8, [x20, #0x8]
10069a794:     	ldr	x8, [x8, #0x30]
10069a798:     	mov	x0, x20
10069a79c:     	blr	x8
10069a7a0:     	ldr	x9, [sp, #0xf8]
10069a7a4:     	ldr	x0, [sp, #0x158]
10069a7a8:     	mov	x16, #0x0               ; =0
10069a7ac:     	mov	x28, #0x0               ; =0
10069a7b0:     	mov	x2, #0x0                ; =0
10069a7b4:     	mov	x25, #0x0               ; =0
10069a7b8:     	mov	x14, #0x0               ; =0
10069a7bc:     	mov	x15, #0x0               ; =0
10069a7c0:     	mov	x12, #0x0               ; =0
10069a7c4:     	mov	x13, #0x0               ; =0
10069a7c8:     	mov	x11, #0x0               ; =0
10069a7cc:     	mov	x10, #0x0               ; =0
10069a7d0:     	str	xzr, [sp, #0x110]
10069a7d4:     	str	xzr, [sp, #0x150]
10069a7d8:     	mov	w1, #0x38               ; =56
10069a7dc:     	b	0x100699978 <_impl_backend$services$canvas_collaboration$discussions$$$function__6_command+0x604>
10069a7e0:     	mov	x16, #0x0               ; =0
10069a7e4:     	mov	x28, #0x0               ; =0
10069a7e8:     	mov	x2, #0x0                ; =0
10069a7ec:     	mov	x25, #0x0               ; =0
10069a7f0:     	mov	x14, #0x0               ; =0
10069a7f4:     	mov	x15, #0x0               ; =0
10069a7f8:     	mov	x12, #0x0               ; =0
10069a7fc:     	mov	x13, #0x0               ; =0
10069a800:     	mov	x11, #0x0               ; =0
10069a804:     	str	xzr, [sp, #0x110]
10069a808:     	str	xzr, [sp, #0x150]
10069a80c:     	ldr	q0, [x27, #0x60]
10069a810:     	stur	q0, [x29, #-0xd0]
10069a814:     	ldr	x8, [x27, #0x70]
10069a818:     	stur	x8, [x29, #-0xc0]
10069a81c:     	stp	xzr, xzr, [x27, #0x68]
10069a820:     	str	xzr, [x27, #0x60]
10069a824:     	mov	w1, #0x39               ; =57
10069a828:     	ldr	x0, [sp, #0x158]
10069a82c:     	ldr	x9, [sp, #0xf8]
10069a830:     	ldr	x10, [sp, #0xc0]
10069a834:     	b	0x100699978 <_impl_backend$services$canvas_collaboration$discussions$$$function__6_command+0x604>
10069a838:     	ldr	x8, [x20, #0x8]
10069a83c:     	ldr	x8, [x8, #0x30]
10069a840:     	mov	x0, x20
10069a844:     	blr	x8
10069a848:     	ldr	x8, [x21]
10069a84c:     	subs	x8, x8, #0x1
10069a850:     	str	x8, [x21]
10069a854:     	b.ne	0x10069a528 <_impl_backend$services$canvas_collaboration$discussions$$$function__6_command+0x11b4>
10069a858:     	ldr	x8, [x21, #0x8]
10069a85c:     	ldr	x8, [x8, #0x30]
10069a860:     	mov	x0, x21
10069a864:     	blr	x8
10069a868:     	ldr	x8, [sp, #0xc0]
10069a86c:     	cbnz	x8, 0x10069a530 <_impl_backend$services$canvas_collaboration$discussions$$$function__6_command+0x11bc>
10069a870:     	mov	x16, #0x0               ; =0
10069a874:     	mov	x28, #0x0               ; =0
10069a878:     	mov	x2, #0x0                ; =0
10069a87c:     	mov	x25, #0x0               ; =0
10069a880:     	mov	x14, #0x0               ; =0
10069a884:     	mov	x15, #0x0               ; =0
10069a888:     	mov	x12, #0x0               ; =0
10069a88c:     	mov	x13, #0x0               ; =0
10069a890:     	mov	x11, #0x0               ; =0
10069a894:     	mov	x10, #0x0               ; =0
10069a898:     	str	xzr, [sp, #0x110]
10069a89c:     	str	xzr, [sp, #0x150]
10069a8a0:     	ldr	q0, [x27, #0x60]
10069a8a4:     	stur	q0, [x29, #-0xd0]
10069a8a8:     	ldr	x8, [x27, #0x70]
10069a8ac:     	stur	x8, [x29, #-0xc0]
10069a8b0:     	stp	xzr, xzr, [x27, #0x68]
10069a8b4:     	str	xzr, [x27, #0x60]
10069a8b8:     	mov	w1, #0x38               ; =56
10069a8bc:     	b	0x100699900 <_impl_backend$services$canvas_collaboration$discussions$$$function__6_command+0x58c>
10069a8c0:     	mov	x0, x21
10069a8c4:     	bl	0x1024941ec <_MAKE_ITERATOR>
10069a8c8:     	mov	x20, x0
10069a8cc:     	ldr	x8, [x21]
10069a8d0:     	subs	x8, x8, #0x1
10069a8d4:     	str	x8, [x21]
10069a8d8:     	b.ne	0x10069a8ec <_impl_backend$services$canvas_collaboration$discussions$$$function__6_command+0x1578>
10069a8dc:     	ldr	x8, [x21, #0x8]
10069a8e0:     	ldr	x8, [x8, #0x30]
10069a8e4:     	mov	x0, x21
10069a8e8:     	blr	x8
10069a8ec:     	cbz	x20, 0x10069a438 <_impl_backend$services$canvas_collaboration$discussions$$$function__6_command+0x10c4>
10069a8f0:     	mov	x0, x27
10069a8f4:     	mov	x1, #0x0                ; =0
10069a8f8:     	bl	0x102411438 <_MAKE_LIST_EMPTY>
10069a8fc:     	str	x0, [sp, #0x150]
10069a900:     	mov	x24, #0x0               ; =0
10069a904:     	b	0x10069a914 <_impl_backend$services$canvas_collaboration$discussions$$$function__6_command+0x15a0>
10069a908:     	ldr	x1, [x27, #0x90]
10069a90c:     	mov	x24, x23
10069a910:     	cbnz	x1, 0x10069b858 <_impl_backend$services$canvas_collaboration$discussions$$$function__6_command+0x24e4>
10069a914:     	ldr	x8, [x20, #0x8]
10069a918:     	ldr	x8, [x8, #0xe0]
10069a91c:     	cbz	x8, 0x10069b3ac <_impl_backend$services$canvas_collaboration$discussions$$$function__6_command+0x2038>
10069a920:     	mov	x0, x20
10069a924:     	blr	x8
10069a928:     	cbz	x0, 0x10069b3bc <_impl_backend$services$canvas_collaboration$discussions$$$function__6_command+0x2048>
10069a92c:     	mov	x23, x0
10069a930:     	cbz	x24, 0x10069a984 <_impl_backend$services$canvas_collaboration$discussions$$$function__6_command+0x1610>
10069a934:     	ldr	x8, [x24]
10069a938:     	subs	x8, x8, #0x1
10069a93c:     	str	x8, [x24]
10069a940:     	b.ne	0x10069a954 <_impl_backend$services$canvas_collaboration$discussions$$$function__6_command+0x15e0>
10069a944:     	ldr	x8, [x24, #0x8]
10069a948:     	ldr	x8, [x8, #0x30]
10069a94c:     	mov	x0, x24
10069a950:     	blr	x8
10069a954:     	ldr	x8, [x23]
10069a958:     	add	x8, x8, #0x1
10069a95c:     	str	x8, [x23]
10069a960:     	ldr	x8, [x24]
10069a964:     	subs	x8, x8, #0x1
10069a968:     	str	x8, [x24]
10069a96c:     	b.ne	0x10069a990 <_impl_backend$services$canvas_collaboration$discussions$$$function__6_command+0x161c>
10069a970:     	ldr	x8, [x24, #0x8]
10069a974:     	ldr	x8, [x8, #0x30]
10069a978:     	mov	x0, x24
10069a97c:     	blr	x8
10069a980:     	b	0x10069a990 <_impl_backend$services$canvas_collaboration$discussions$$$function__6_command+0x161c>
10069a984:     	ldr	x8, [x23]
10069a988:     	add	x8, x8, #0x1
10069a98c:     	str	x8, [x23]
10069a990:     	mov	x0, x27
10069a994:     	mov	x1, x23
10069a998:     	mov	x2, #0x0                ; =0
10069a99c:     	bl	0x10240eedc <_TO_DICT>
10069a9a0:     	cbz	x0, 0x10069aa24 <_impl_backend$services$canvas_collaboration$discussions$$$function__6_command+0x16b0>
10069a9a4:     	mov	x1, x0
10069a9a8:     	ldr	x0, [sp, #0x150]
10069a9ac:     	bl	0x10241197c <_LIST_APPEND1>
10069a9b0:     	tbz	w0, #0x0, 0x10069aa24 <_impl_backend$services$canvas_collaboration$discussions$$$function__6_command+0x16b0>
10069a9b4:     	ldr	x24, [x27, #0x10]
10069a9b8:     	ldr	x8, [x24, #0x28]
10069a9bc:     	add	x8, x8, #0x160
10069a9c0:     	ldar	w8, [x8]
10069a9c4:     	cbnz	w8, 0x10069a9d4 <_impl_backend$services$canvas_collaboration$discussions$$$function__6_command+0x1660>
10069a9c8:     	add	x8, x24, #0x78
10069a9cc:     	ldar	w8, [x8]
10069a9d0:     	cbz	w8, 0x10069a9e4 <_impl_backend$services$canvas_collaboration$discussions$$$function__6_command+0x1670>
10069a9d4:     	bl	0x102592f7c <dyld_stub_binder+0x102592f7c>
10069a9d8:     	tbz	w0, #0x1f, 0x10069a9e4 <_impl_backend$services$canvas_collaboration$discussions$$$function__6_command+0x1670>
10069a9dc:     	ldur	x8, [x27, #0x60]
10069a9e0:     	cbnz	x8, 0x10069ab1c <_impl_backend$services$canvas_collaboration$discussions$$$function__6_command+0x17a8>
10069a9e4:     	add	x8, x24, #0x68
10069a9e8:     	ldar	w8, [x8]
10069a9ec:     	cbz	w8, 0x10069a908 <_impl_backend$services$canvas_collaboration$discussions$$$function__6_command+0x1594>
10069a9f0:     	bl	0x1025929b8 <dyld_stub_binder+0x1025929b8>
10069a9f4:     	mov	x0, x27
10069a9f8:     	bl	0x102592994 <dyld_stub_binder+0x102592994>
10069a9fc:     	b	0x10069a908 <_impl_backend$services$canvas_collaboration$discussions$$$function__6_command+0x1594>
10069aa00:     	ldr	q0, [x27, #0x60]
10069aa04:     	stur	q0, [x29, #-0xd0]
10069aa08:     	ldr	x8, [x27, #0x70]
10069aa0c:     	stur	x8, [x29, #-0xc0]
10069aa10:     	stp	xzr, xzr, [x27, #0x68]
10069aa14:     	str	xzr, [x27, #0x60]
10069aa18:     	ldr	x0, [sp, #0x158]
10069aa1c:     	mov	x9, x24
10069aa20:     	b	0x10069ac84 <_impl_backend$services$canvas_collaboration$discussions$$$function__6_command+0x1910>
10069aa24:     	ldur	x8, [x27, #0x60]
10069aa28:     	stur	x8, [x29, #-0xd0]
10069aa2c:     	b	0x10069b3d4 <_impl_backend$services$canvas_collaboration$discussions$$$function__6_command+0x2060>
10069aa30:     	adrp	x8, 0x1025fc000 <__MergedGlobals.124+0x580>
10069aa34:     	ldr	x1, [x8, #0x760]
10069aa38:     	bl	0x10069252c <_GET_STRING_DICT_VALUE>
10069aa3c:     	mov	x1, x0
10069aa40:     	b	0x10069aa70 <_impl_backend$services$canvas_collaboration$discussions$$$function__6_command+0x16fc>
10069aa44:     	adrp	x23, 0x1025fc000 <__MergedGlobals.124+0x580>
10069aa48:     	add	x23, x23, #0x5f0
10069aa4c:     	ldr	x1, [x23, #0x170]
10069aa50:     	ldr	x2, [x1, #0x18]
10069aa54:     	mov	x0, x20
10069aa58:     	bl	0x10240ecb4 <_Nuitka_Py_unicodekeys_lookup_unicode>
10069aa5c:     	str	x0, [x23]
10069aa60:     	ldr	x24, [sp, #0x148]
10069aa64:     	tbnz	x0, #0x3f, 0x10069aa74 <_impl_backend$services$canvas_collaboration$discussions$$$function__6_command+0x1700>
10069aa68:     	add	x8, x21, x0, lsl #4
10069aa6c:     	ldr	x1, [x8, #0x8]
10069aa70:     	cbnz	x1, 0x1006997a0 <_impl_backend$services$canvas_collaboration$discussions$$$function__6_command+0x42c>
10069aa74:     	sub	x1, x29, #0xd0
10069aa78:     	sub	x2, x29, #0xb0
10069aa7c:     	mov	x0, x27
10069aa80:     	bl	0x1024947d0 <_impl_backend$services$canvas_collaboration$discussions$$$function__6_command.cold.1>
10069aa84:     	tbz	w0, #0x0, 0x10069aac0 <_impl_backend$services$canvas_collaboration$discussions$$$function__6_command+0x174c>
10069aa88:     	mov	x16, #0x0               ; =0
10069aa8c:     	mov	x28, #0x0               ; =0
10069aa90:     	mov	x2, #0x0                ; =0
10069aa94:     	mov	x25, #0x0               ; =0
10069aa98:     	mov	x14, #0x0               ; =0
10069aa9c:     	mov	x15, #0x0               ; =0
10069aaa0:     	mov	x12, #0x0               ; =0
10069aaa4:     	mov	x13, #0x0               ; =0
10069aaa8:     	mov	x11, #0x0               ; =0
10069aaac:     	mov	x10, #0x0               ; =0
10069aab0:     	str	xzr, [sp, #0x110]
10069aab4:     	str	xzr, [sp, #0x150]
10069aab8:     	mov	x9, #0x0                ; =0
10069aabc:     	b	0x1006998ac <_impl_backend$services$canvas_collaboration$discussions$$$function__6_command+0x538>
10069aac0:     	ldur	x1, [x29, #-0xb0]
10069aac4:     	b	0x1006997a0 <_impl_backend$services$canvas_collaboration$discussions$$$function__6_command+0x42c>
10069aac8:     	adrp	x8, 0x1025fc000 <__MergedGlobals.124+0x580>
10069aacc:     	ldr	x2, [x8, #0x770]
10069aad0:     	b	0x10069aadc <_impl_backend$services$canvas_collaboration$discussions$$$function__6_command+0x1768>
10069aad4:     	adrp	x8, 0x1025fc000 <__MergedGlobals.124+0x580>
10069aad8:     	ldr	x2, [x8, #0x778]
10069aadc:     	sub	x1, x29, #0xd0
10069aae0:     	mov	x0, x27
10069aae4:     	bl	0x10256ea78 <_RAISE_CURRENT_EXCEPTION_NAME_ERROR>
10069aae8:     	mov	x16, #0x0               ; =0
10069aaec:     	mov	x28, #0x0               ; =0
10069aaf0:     	mov	x2, #0x0                ; =0
10069aaf4:     	mov	x25, #0x0               ; =0
10069aaf8:     	mov	x14, #0x0               ; =0
10069aafc:     	mov	x15, #0x0               ; =0
10069ab00:     	mov	x12, #0x0               ; =0
10069ab04:     	mov	x13, #0x0               ; =0
10069ab08:     	mov	x11, #0x0               ; =0
10069ab0c:     	mov	x10, #0x0               ; =0
10069ab10:     	str	xzr, [sp, #0x110]
10069ab14:     	str	xzr, [sp, #0x150]
10069ab18:     	b	0x1006998fc <_impl_backend$services$canvas_collaboration$discussions$$$function__6_command+0x588>
10069ab1c:     	mov	x9, x27
10069ab20:     	stur	x8, [x29, #-0xd0]
10069ab24:     	ldr	x0, [sp, #0x158]
10069ab28:     	mov	x27, x9
10069ab2c:     	b	0x10069b3d8 <_impl_backend$services$canvas_collaboration$discussions$$$function__6_command+0x2064>
10069ab30:     	ldr	x8, [x21]
10069ab34:     	subs	x8, x8, #0x1
10069ab38:     	str	x8, [x21]
10069ab3c:     	b.ne	0x10069ab50 <_impl_backend$services$canvas_collaboration$discussions$$$function__6_command+0x17dc>
10069ab40:     	ldr	x8, [x21, #0x8]
10069ab44:     	ldr	x8, [x8, #0x30]
10069ab48:     	mov	x0, x21
10069ab4c:     	blr	x8
10069ab50:     	ldr	x21, [sp, #0xf8]
10069ab54:     	ldr	x8, [x21]
10069ab58:     	add	x8, x8, #0x1
10069ab5c:     	str	x8, [x21]
10069ab60:     	mov	x0, x21
10069ab64:     	bl	0x10256f3f4 <_BUILTIN_UNICODE1>
10069ab68:     	mov	x23, x0
10069ab6c:     	ldr	x8, [x21]
10069ab70:     	subs	x8, x8, #0x1
10069ab74:     	str	x8, [x21]
10069ab78:     	b.ne	0x10069ab8c <_impl_backend$services$canvas_collaboration$discussions$$$function__6_command+0x1818>
10069ab7c:     	ldr	x8, [x21, #0x8]
10069ab80:     	ldr	x8, [x8, #0x30]
10069ab84:     	mov	x0, x21
10069ab88:     	blr	x8
10069ab8c:     	cbz	x23, 0x10069ac64 <_impl_backend$services$canvas_collaboration$discussions$$$function__6_command+0x18f0>
10069ab90:     	adrp	x8, 0x1025fc000 <__MergedGlobals.124+0x580>
10069ab94:     	ldr	x2, [x8, #0x6e8]
10069ab98:     	mov	x0, x27
10069ab9c:     	mov	x1, x23
10069aba0:     	bl	0x100694a20 <_LOOKUP_SUBSCRIPT>
10069aba4:     	mov	x21, x0
10069aba8:     	ldr	x8, [x23]
10069abac:     	subs	x8, x8, #0x1
10069abb0:     	str	x8, [x23]
10069abb4:     	b.ne	0x10069abc8 <_impl_backend$services$canvas_collaboration$discussions$$$function__6_command+0x1854>
10069abb8:     	ldr	x8, [x23, #0x8]
10069abbc:     	ldr	x8, [x8, #0x30]
10069abc0:     	mov	x0, x23
10069abc4:     	blr	x8
10069abc8:     	cbz	x21, 0x10069ac64 <_impl_backend$services$canvas_collaboration$discussions$$$function__6_command+0x18f0>
10069abcc:     	ldr	x0, [sp, #0xb8]
10069abd0:     	mov	x1, x20
10069abd4:     	mov	x2, x21
10069abd8:     	bl	0x102592904 <dyld_stub_binder+0x102592904>
10069abdc:     	ldr	x8, [x21]
10069abe0:     	subs	x8, x8, #0x1
10069abe4:     	str	x8, [x21]
10069abe8:     	b.ne	0x10069abfc <_impl_backend$services$canvas_collaboration$discussions$$$function__6_command+0x1888>
10069abec:     	ldr	x8, [x21, #0x8]
10069abf0:     	ldr	x8, [x8, #0x30]
10069abf4:     	mov	x0, x21
10069abf8:     	blr	x8
10069abfc:     	adrp	x8, 0x1025fc000 <__MergedGlobals.124+0x580>
10069ac00:     	ldr	x1, [x8, #0x7c0]
10069ac04:     	ldr	x0, [sp, #0x158]
10069ac08:     	bl	0x10257f2ac <_RICH_COMPARE_EQ_NBOOL_OBJECT_UNICODE>
10069ac0c:     	cmp	w0, #0x1
10069ac10:     	b.eq	0x10069ace8 <_impl_backend$services$canvas_collaboration$discussions$$$function__6_command+0x1974>
10069ac14:     	cmn	w0, #0x1
10069ac18:     	b.ne	0x10069afbc <_impl_backend$services$canvas_collaboration$discussions$$$function__6_command+0x1c48>
10069ac1c:     	mov	x16, #0x0               ; =0
10069ac20:     	mov	x28, #0x0               ; =0
10069ac24:     	mov	x2, #0x0                ; =0
10069ac28:     	mov	x25, #0x0               ; =0
10069ac2c:     	mov	x14, #0x0               ; =0
10069ac30:     	mov	x15, #0x0               ; =0
10069ac34:     	mov	x12, #0x0               ; =0
10069ac38:     	mov	x13, #0x0               ; =0
10069ac3c:     	str	xzr, [sp, #0x110]
10069ac40:     	str	xzr, [sp, #0x150]
10069ac44:     	ldr	q0, [x27, #0x60]
10069ac48:     	stur	q0, [x29, #-0xd0]
10069ac4c:     	ldr	x8, [x27, #0x70]
10069ac50:     	stur	x8, [x29, #-0xc0]
10069ac54:     	stp	xzr, xzr, [x27, #0x68]
10069ac58:     	str	xzr, [x27, #0x60]
10069ac5c:     	mov	w1, #0x3b               ; =59
10069ac60:     	b	0x10069bacc <_impl_backend$services$canvas_collaboration$discussions$$$function__6_command+0x2758>
10069ac64:     	ldr	q0, [x27, #0x60]
10069ac68:     	stur	q0, [x29, #-0xd0]
10069ac6c:     	ldr	x8, [x27, #0x70]
10069ac70:     	stur	x8, [x29, #-0xc0]
10069ac74:     	stp	xzr, xzr, [x27, #0x68]
10069ac78:     	str	xzr, [x27, #0x60]
10069ac7c:     	ldr	x0, [sp, #0x158]
10069ac80:     	ldr	x9, [sp, #0xf8]
10069ac84:     	ldr	x20, [sp, #0xb8]
10069ac88:     	ldr	x8, [x20]
10069ac8c:     	subs	x8, x8, #0x1
10069ac90:     	str	x8, [x20]
10069ac94:     	b.ne	0x10069acb0 <_impl_backend$services$canvas_collaboration$discussions$$$function__6_command+0x193c>
10069ac98:     	ldr	x8, [x20, #0x8]
10069ac9c:     	ldr	x8, [x8, #0x30]
10069aca0:     	mov	x0, x20
10069aca4:     	blr	x8
10069aca8:     	ldr	x9, [sp, #0xf8]
10069acac:     	ldr	x0, [sp, #0x158]
10069acb0:     	mov	x16, #0x0               ; =0
10069acb4:     	mov	x28, #0x0               ; =0
10069acb8:     	mov	x2, #0x0                ; =0
10069acbc:     	mov	x25, #0x0               ; =0
10069acc0:     	mov	x14, #0x0               ; =0
10069acc4:     	mov	x15, #0x0               ; =0
10069acc8:     	mov	x12, #0x0               ; =0
10069accc:     	mov	x13, #0x0               ; =0
10069acd0:     	mov	x11, #0x0               ; =0
10069acd4:     	str	xzr, [sp, #0x110]
10069acd8:     	str	xzr, [sp, #0x150]
10069acdc:     	mov	w1, #0x3a               ; =58
10069ace0:     	ldr	x10, [sp, #0xc0]
10069ace4:     	b	0x100699978 <_impl_backend$services$canvas_collaboration$discussions$$$function__6_command+0x604>
10069ace8:     	adrp	x8, 0x1025d0000 <_Nuitka_Loader_Type+0x30>
10069acec:     	add	x8, x8, #0xf78
10069acf0:     	ldr	x2, [x8, #0x160]
10069acf4:     	mov	x0, x27
10069acf8:     	ldr	x1, [sp, #0xf0]
10069acfc:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
10069ad00:     	cbz	x0, 0x10069b070 <_impl_backend$services$canvas_collaboration$discussions$$$function__6_command+0x1cfc>
10069ad04:     	mov	x20, x0
10069ad08:     	mov	w8, #0x3c               ; =60
10069ad0c:     	str	w8, [x22, #0x28]
10069ad10:     	adrp	x8, 0x1025fc000 <__MergedGlobals.124+0x580>
10069ad14:     	ldr	x2, [x8, #0x7c8]
10069ad18:     	mov	x0, x27
10069ad1c:     	mov	x1, x20
10069ad20:     	bl	0x10257083c <_CALL_FUNCTION_WITH_POS_ARGS1>
10069ad24:     	mov	x21, x0
10069ad28:     	ldr	x8, [x20]
10069ad2c:     	subs	x8, x8, #0x1
10069ad30:     	str	x8, [x20]
10069ad34:     	b.ne	0x10069ad48 <_impl_backend$services$canvas_collaboration$discussions$$$function__6_command+0x19d4>
10069ad38:     	ldr	x8, [x20, #0x8]
10069ad3c:     	ldr	x8, [x8, #0x30]
10069ad40:     	mov	x0, x20
10069ad44:     	blr	x8
10069ad48:     	cbz	x21, 0x10069b070 <_impl_backend$services$canvas_collaboration$discussions$$$function__6_command+0x1cfc>
10069ad4c:     	mov	x0, x27
10069ad50:     	mov	w1, #0x3                ; =3
10069ad54:     	bl	0x102416350 <_MAKE_TUPLE_EMPTY>
10069ad58:     	mov	x20, x0
10069ad5c:     	str	x21, [x0, #0x18]
10069ad60:     	adrp	x8, 0x1025d0000 <_Nuitka_Loader_Type+0x30>
10069ad64:     	add	x8, x8, #0xf78
10069ad68:     	ldr	x2, [x8, #0x160]
10069ad6c:     	mov	x0, x27
10069ad70:     	ldr	x1, [sp, #0xf0]
10069ad74:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
10069ad78:     	cbz	x0, 0x10069ba44 <_impl_backend$services$canvas_collaboration$discussions$$$function__6_command+0x26d0>
10069ad7c:     	mov	x21, x0
10069ad80:     	mov	w8, #0x3c               ; =60
10069ad84:     	str	w8, [x22, #0x28]
10069ad88:     	adrp	x8, 0x1025fc000 <__MergedGlobals.124+0x580>
10069ad8c:     	ldr	x2, [x8, #0x7d0]
10069ad90:     	mov	x0, x27
10069ad94:     	mov	x1, x21
10069ad98:     	bl	0x10257083c <_CALL_FUNCTION_WITH_POS_ARGS1>
10069ad9c:     	mov	x23, x0
10069ada0:     	ldr	x8, [x21]
10069ada4:     	subs	x8, x8, #0x1
10069ada8:     	str	x8, [x21]
10069adac:     	b.ne	0x10069adc0 <_impl_backend$services$canvas_collaboration$discussions$$$function__6_command+0x1a4c>
10069adb0:     	ldr	x8, [x21, #0x8]
10069adb4:     	ldr	x8, [x8, #0x30]
10069adb8:     	mov	x0, x21
10069adbc:     	blr	x8
10069adc0:     	cbz	x23, 0x10069ba44 <_impl_backend$services$canvas_collaboration$discussions$$$function__6_command+0x26d0>
10069adc4:     	str	x23, [x20, #0x20]
10069adc8:     	adrp	x8, 0x1025d0000 <_Nuitka_Loader_Type+0x30>
10069adcc:     	add	x8, x8, #0xf78
10069add0:     	ldr	x2, [x8, #0x160]
10069add4:     	mov	x0, x27
10069add8:     	ldr	x1, [sp, #0xf0]
10069addc:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
10069ade0:     	cbz	x0, 0x10069ba44 <_impl_backend$services$canvas_collaboration$discussions$$$function__6_command+0x26d0>
10069ade4:     	mov	x23, x0
10069ade8:     	adrp	x8, 0x1025fc000 <__MergedGlobals.124+0x580>
10069adec:     	ldr	x26, [x8, #0x730]
10069adf0:     	mov	x0, x27
10069adf4:     	mov	x1, #0x0                ; =0
10069adf8:     	bl	0x102411438 <_MAKE_LIST_EMPTY>
10069adfc:     	mov	x21, x0
10069ae00:     	mov	w8, #0x3c               ; =60
10069ae04:     	str	w8, [x22, #0x28]
10069ae08:     	stp	x26, x0, [x29, #-0xb0]
10069ae0c:     	sub	x2, x29, #0xb0
10069ae10:     	mov	x0, x27
10069ae14:     	mov	x1, x23
10069ae18:     	bl	0x10256ac34 <_CALL_FUNCTION_WITH_ARGS2>
10069ae1c:     	mov	x26, x0
10069ae20:     	ldr	x8, [x23]
10069ae24:     	subs	x8, x8, #0x1
10069ae28:     	str	x8, [x23]
10069ae2c:     	b.eq	0x10069ba10 <_impl_backend$services$canvas_collaboration$discussions$$$function__6_command+0x269c>
10069ae30:     	ldr	x8, [x21]
10069ae34:     	subs	x8, x8, #0x1
10069ae38:     	str	x8, [x21]
10069ae3c:     	b.eq	0x10069ba30 <_impl_backend$services$canvas_collaboration$discussions$$$function__6_command+0x26bc>
10069ae40:     	cbz	x26, 0x10069ba44 <_impl_backend$services$canvas_collaboration$discussions$$$function__6_command+0x26d0>
10069ae44:     	str	x26, [x20, #0x28]
10069ae48:     	mov	x0, x20
10069ae4c:     	bl	0x100696af0 <_MAKE_ITERATOR_INFALLIBLE>
10069ae50:     	mov	x21, x0
10069ae54:     	ldr	x8, [x20]
10069ae58:     	subs	x8, x8, #0x1
10069ae5c:     	str	x8, [x20]
10069ae60:     	b.ne	0x10069ae74 <_impl_backend$services$canvas_collaboration$discussions$$$function__6_command+0x1b00>
10069ae64:     	ldr	x8, [x20, #0x8]
10069ae68:     	ldr	x8, [x8, #0x30]
10069ae6c:     	mov	x0, x20
10069ae70:     	blr	x8
10069ae74:     	sub	x1, x29, #0xd0
10069ae78:     	mov	x0, x27
10069ae7c:     	mov	x2, x21
10069ae80:     	mov	w3, #0x0                ; =0
10069ae84:     	mov	w4, #0x3                ; =3
10069ae88:     	bl	0x100696bd4 <_UNPACK_NEXT>
10069ae8c:     	str	x0, [sp, #0xd8]
10069ae90:     	cbz	x0, 0x10069b938 <_impl_backend$services$canvas_collaboration$discussions$$$function__6_command+0x25c4>
10069ae94:     	sub	x1, x29, #0xd0
10069ae98:     	mov	x0, x27
10069ae9c:     	mov	x2, x21
10069aea0:     	mov	w3, #0x1                ; =1
10069aea4:     	mov	w4, #0x3                ; =3
10069aea8:     	bl	0x100696bd4 <_UNPACK_NEXT>
10069aeac:     	str	x0, [sp, #0xe0]
10069aeb0:     	cbz	x0, 0x10069b938 <_impl_backend$services$canvas_collaboration$discussions$$$function__6_command+0x25c4>
10069aeb4:     	sub	x1, x29, #0xd0
10069aeb8:     	mov	x0, x27
10069aebc:     	mov	x2, x21
10069aec0:     	mov	w3, #0x2                ; =2
10069aec4:     	mov	w4, #0x3                ; =3
10069aec8:     	bl	0x100696bd4 <_UNPACK_NEXT>
10069aecc:     	mov	x24, x0
10069aed0:     	cbz	x0, 0x10069b940 <_impl_backend$services$canvas_collaboration$discussions$$$function__6_command+0x25cc>
10069aed4:     	sub	x1, x29, #0xd0
10069aed8:     	mov	x0, x27
10069aedc:     	mov	x2, x21
10069aee0:     	mov	w3, #0x3                ; =3
10069aee4:     	bl	0x100696c50 <_UNPACK_ITERATOR_CHECK>
10069aee8:     	tbz	w0, #0x0, 0x10069b940 <_impl_backend$services$canvas_collaboration$discussions$$$function__6_command+0x25cc>
10069aeec:     	ldr	x8, [x21]
10069aef0:     	subs	x8, x8, #0x1
10069aef4:     	str	x8, [x21]
10069aef8:     	b.eq	0x10069bd6c <_impl_backend$services$canvas_collaboration$discussions$$$function__6_command+0x29f8>
10069aefc:     	ldr	x8, [sp, #0xd8]
10069af00:     	ldr	x8, [x8]
10069af04:     	cbz	x8, 0x10069bd88 <_impl_backend$services$canvas_collaboration$discussions$$$function__6_command+0x2a14>
10069af08:     	ldr	x8, [sp, #0xe0]
10069af0c:     	ldr	x8, [x8]
10069af10:     	cbz	x8, 0x10069bda4 <_impl_backend$services$canvas_collaboration$discussions$$$function__6_command+0x2a30>
10069af14:     	ldr	x8, [x24]
10069af18:     	cbz	x8, 0x10069bdbc <_impl_backend$services$canvas_collaboration$discussions$$$function__6_command+0x2a48>
10069af1c:     	bl	0x10069ea68 <_module_var_accessor_backend$services$canvas_collaboration$discussions$require>
10069af20:     	cbz	x0, 0x10069bdd4 <_impl_backend$services$canvas_collaboration$discussions$$$function__6_command+0x2a60>
10069af24:     	mov	x20, x0
10069af28:     	bl	0x10069eb8c <_module_var_accessor_backend$services$canvas_collaboration$discussions$valid_id>
10069af2c:     	cbz	x0, 0x10069ce7c <_impl_backend$services$canvas_collaboration$discussions$$$function__6_command+0x3b08>
10069af30:     	mov	x1, x0
10069af34:     	mov	w8, #0x3d               ; =61
10069af38:     	str	w8, [x22, #0x28]
10069af3c:     	mov	x0, x27
10069af40:     	ldr	x2, [sp, #0xd8]
10069af44:     	bl	0x10256a528 <_CALL_FUNCTION_WITH_SINGLE_ARG>
10069af48:     	cbz	x0, 0x10069c0f8 <_impl_backend$services$canvas_collaboration$discussions$$$function__6_command+0x2d84>
10069af4c:     	mov	x21, x0
10069af50:     	bl	0x100694c88 <_CHECK_IF_TRUE>
10069af54:     	cmp	w0, #0x1
10069af58:     	b.eq	0x10069bfc4 <_impl_backend$services$canvas_collaboration$discussions$$$function__6_command+0x2c50>
10069af5c:     	cmn	w0, #0x1
10069af60:     	b.ne	0x10069c030 <_impl_backend$services$canvas_collaboration$discussions$$$function__6_command+0x2cbc>
10069af64:     	ldr	q0, [x27, #0x60]
10069af68:     	stur	q0, [x29, #-0xd0]
10069af6c:     	ldr	x8, [x27, #0x70]
10069af70:     	stur	x8, [x29, #-0xc0]
10069af74:     	stp	xzr, xzr, [x27, #0x68]
10069af78:     	str	xzr, [x27, #0x60]
10069af7c:     	ldr	x8, [x21]
10069af80:     	subs	x8, x8, #0x1
10069af84:     	str	x8, [x21]
10069af88:     	b.ne	0x10069af9c <_impl_backend$services$canvas_collaboration$discussions$$$function__6_command+0x1c28>
10069af8c:     	ldr	x8, [x21, #0x8]
10069af90:     	ldr	x8, [x8, #0x30]
10069af94:     	mov	x0, x21
10069af98:     	blr	x8
10069af9c:     	mov	x16, #0x0               ; =0
10069afa0:     	mov	x28, #0x0               ; =0
10069afa4:     	mov	x2, #0x0                ; =0
10069afa8:     	mov	x25, #0x0               ; =0
10069afac:     	mov	x14, #0x0               ; =0
10069afb0:     	str	xzr, [sp, #0x110]
10069afb4:     	str	xzr, [sp, #0x150]
10069afb8:     	b	0x10069c12c <_impl_backend$services$canvas_collaboration$discussions$$$function__6_command+0x2db8>
10069afbc:     	adrp	x8, 0x1025fc000 <__MergedGlobals.124+0x580>
10069afc0:     	ldr	x1, [x8, #0x8d0]
10069afc4:     	ldr	x0, [sp, #0x158]
10069afc8:     	bl	0x10257f2ac <_RICH_COMPARE_EQ_NBOOL_OBJECT_UNICODE>
10069afcc:     	cmp	w0, #0x1
10069afd0:     	b.eq	0x10069b08c <_impl_backend$services$canvas_collaboration$discussions$$$function__6_command+0x1d18>
10069afd4:     	cmn	w0, #0x1
10069afd8:     	b.ne	0x10069b2cc <_impl_backend$services$canvas_collaboration$discussions$$$function__6_command+0x1f58>
10069afdc:     	mov	x16, #0x0               ; =0
10069afe0:     	mov	x28, #0x0               ; =0
10069afe4:     	mov	x2, #0x0                ; =0
10069afe8:     	mov	x25, #0x0               ; =0
10069afec:     	mov	x14, #0x0               ; =0
10069aff0:     	mov	x15, #0x0               ; =0
10069aff4:     	mov	x12, #0x0               ; =0
10069aff8:     	mov	x13, #0x0               ; =0
10069affc:     	str	xzr, [sp, #0x110]
10069b000:     	str	xzr, [sp, #0x150]
10069b004:     	ldr	q0, [x27, #0x60]
10069b008:     	stur	q0, [x29, #-0xd0]
10069b00c:     	ldr	x8, [x27, #0x70]
10069b010:     	stur	x8, [x29, #-0xc0]
10069b014:     	stp	xzr, xzr, [x27, #0x68]
10069b018:     	str	xzr, [x27, #0x60]
10069b01c:     	mov	w1, #0x50               ; =80
10069b020:     	b	0x10069bacc <_impl_backend$services$canvas_collaboration$discussions$$$function__6_command+0x2758>
10069b024:     	adrp	x8, 0x1025fc000 <__MergedGlobals.124+0x580>
10069b028:     	ldr	x2, [x8, #0x660]
10069b02c:     	sub	x1, x29, #0xd0
10069b030:     	mov	x0, x27
10069b034:     	bl	0x10256ea78 <_RAISE_CURRENT_EXCEPTION_NAME_ERROR>
10069b038:     	mov	x16, #0x0               ; =0
10069b03c:     	mov	x28, #0x0               ; =0
10069b040:     	mov	x2, #0x0                ; =0
10069b044:     	mov	x25, #0x0               ; =0
10069b048:     	mov	x14, #0x0               ; =0
10069b04c:     	mov	x15, #0x0               ; =0
10069b050:     	mov	x12, #0x0               ; =0
10069b054:     	mov	x13, #0x0               ; =0
10069b058:     	mov	x11, #0x0               ; =0
10069b05c:     	mov	x10, #0x0               ; =0
10069b060:     	str	xzr, [sp, #0x110]
10069b064:     	str	xzr, [sp, #0x150]
10069b068:     	mov	w1, #0x38               ; =56
10069b06c:     	b	0x100699900 <_impl_backend$services$canvas_collaboration$discussions$$$function__6_command+0x58c>
10069b070:     	ldr	q0, [x27, #0x60]
10069b074:     	stur	q0, [x29, #-0xd0]
10069b078:     	ldr	x8, [x27, #0x70]
10069b07c:     	stur	x8, [x29, #-0xc0]
10069b080:     	stp	xzr, xzr, [x27, #0x68]
10069b084:     	str	xzr, [x27, #0x60]
10069b088:     	b	0x10069ba80 <_impl_backend$services$canvas_collaboration$discussions$$$function__6_command+0x270c>
10069b08c:     	bl	0x10069ea68 <_module_var_accessor_backend$services$canvas_collaboration$discussions$require>
10069b090:     	cbz	x0, 0x10069c868 <_impl_backend$services$canvas_collaboration$discussions$$$function__6_command+0x34f4>
10069b094:     	mov	x20, x0
10069b098:     	bl	0x10069eb8c <_module_var_accessor_backend$services$canvas_collaboration$discussions$valid_id>
10069b09c:     	cbz	x0, 0x10069c874 <_impl_backend$services$canvas_collaboration$discussions$$$function__6_command+0x3500>
10069b0a0:     	mov	x21, x0
10069b0a4:     	adrp	x8, 0x1025d0000 <_Nuitka_Loader_Type+0x30>
10069b0a8:     	add	x8, x8, #0xf78
10069b0ac:     	ldr	x2, [x8, #0x160]
10069b0b0:     	mov	x0, x27
10069b0b4:     	ldr	x1, [sp, #0xf0]
10069b0b8:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
10069b0bc:     	cbz	x0, 0x10069b364 <_impl_backend$services$canvas_collaboration$discussions$$$function__6_command+0x1ff0>
10069b0c0:     	mov	x26, x0
10069b0c4:     	mov	w8, #0x51               ; =81
10069b0c8:     	str	w8, [x22, #0x28]
10069b0cc:     	adrp	x24, 0x1025fc000 <__MergedGlobals.124+0x580>
10069b0d0:     	ldr	x2, [x24, #0x7f8]
10069b0d4:     	mov	x0, x27
10069b0d8:     	mov	x1, x26
10069b0dc:     	bl	0x10257083c <_CALL_FUNCTION_WITH_POS_ARGS1>
10069b0e0:     	mov	x23, x0
10069b0e4:     	ldr	x8, [x26]
10069b0e8:     	subs	x8, x8, #0x1
10069b0ec:     	str	x8, [x26]
10069b0f0:     	b.ne	0x10069b104 <_impl_backend$services$canvas_collaboration$discussions$$$function__6_command+0x1d90>
10069b0f4:     	ldr	x8, [x26, #0x8]
10069b0f8:     	ldr	x8, [x8, #0x30]
10069b0fc:     	mov	x0, x26
10069b100:     	blr	x8
10069b104:     	cbz	x23, 0x10069b364 <_impl_backend$services$canvas_collaboration$discussions$$$function__6_command+0x1ff0>
10069b108:     	mov	w8, #0x51               ; =81
10069b10c:     	str	w8, [x22, #0x28]
10069b110:     	mov	x0, x27
10069b114:     	mov	x1, x21
10069b118:     	mov	x2, x23
10069b11c:     	bl	0x10256a528 <_CALL_FUNCTION_WITH_SINGLE_ARG>
10069b120:     	mov	x21, x0
10069b124:     	ldr	x8, [x23]
10069b128:     	subs	x8, x8, #0x1
10069b12c:     	str	x8, [x23]
10069b130:     	b.ne	0x10069b144 <_impl_backend$services$canvas_collaboration$discussions$$$function__6_command+0x1dd0>
10069b134:     	ldr	x8, [x23, #0x8]
10069b138:     	ldr	x8, [x8, #0x30]
10069b13c:     	mov	x0, x23
10069b140:     	blr	x8
10069b144:     	cbz	x21, 0x10069b364 <_impl_backend$services$canvas_collaboration$discussions$$$function__6_command+0x1ff0>
10069b148:     	adrp	x9, 0x1025fc000 <__MergedGlobals.124+0x580>
10069b14c:     	add	x9, x9, #0x780
10069b150:     	ldr	x8, [x9]
10069b154:     	ldr	x9, [x9, #0x158]
10069b158:     	mov	w10, #0x51              ; =81
10069b15c:     	str	w10, [x22, #0x28]
10069b160:     	stp	x21, x8, [x29, #-0xb0]
10069b164:     	stur	x9, [x29, #-0xa0]
10069b168:     	sub	x2, x29, #0xb0
10069b16c:     	mov	x0, x27
10069b170:     	mov	x1, x20
10069b174:     	bl	0x10256b2c0 <_CALL_FUNCTION_WITH_ARGS3>
10069b178:     	mov	x20, x0
10069b17c:     	ldr	x8, [x21]
10069b180:     	subs	x8, x8, #0x1
10069b184:     	str	x8, [x21]
10069b188:     	b.ne	0x10069b19c <_impl_backend$services$canvas_collaboration$discussions$$$function__6_command+0x1e28>
10069b18c:     	ldr	x8, [x21, #0x8]
10069b190:     	ldr	x8, [x8, #0x30]
10069b194:     	mov	x0, x21
10069b198:     	blr	x8
10069b19c:     	cbz	x20, 0x10069b364 <_impl_backend$services$canvas_collaboration$discussions$$$function__6_command+0x1ff0>
10069b1a0:     	ldr	x8, [x20]
10069b1a4:     	subs	x8, x8, #0x1
10069b1a8:     	str	x8, [x20]
10069b1ac:     	b.ne	0x10069b1c0 <_impl_backend$services$canvas_collaboration$discussions$$$function__6_command+0x1e4c>
10069b1b0:     	ldr	x8, [x20, #0x8]
10069b1b4:     	ldr	x8, [x8, #0x30]
10069b1b8:     	mov	x0, x20
10069b1bc:     	blr	x8
10069b1c0:     	adrp	x25, 0x1025fc000 <__MergedGlobals.124+0x580>
10069b1c4:     	ldr	x2, [x25, #0x630]
10069b1c8:     	mov	x0, x27
10069b1cc:     	ldr	x1, [sp, #0x148]
10069b1d0:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
10069b1d4:     	cbz	x0, 0x10069bd24 <_impl_backend$services$canvas_collaboration$discussions$$$function__6_command+0x29b0>
10069b1d8:     	mov	x21, x0
10069b1dc:     	adrp	x8, 0x1025fc000 <__MergedGlobals.124+0x580>
10069b1e0:     	ldr	x8, [x8, #0x850]
10069b1e4:     	str	x8, [sp, #0x150]
10069b1e8:     	mov	x0, x27
10069b1ec:     	mov	w1, #0x3                ; =3
10069b1f0:     	bl	0x102416350 <_MAKE_TUPLE_EMPTY>
10069b1f4:     	mov	x20, x0
10069b1f8:     	ldr	x9, [sp, #0x140]
10069b1fc:     	ldr	x8, [x9]
10069b200:     	add	x8, x8, #0x1
10069b204:     	str	x8, [x9]
10069b208:     	str	x9, [x0, #0x18]
10069b20c:     	ldp	x1, x9, [sp, #0xf0]
10069b210:     	ldr	x8, [x9]
10069b214:     	add	x8, x8, #0x1
10069b218:     	str	x8, [x9]
10069b21c:     	str	x9, [x0, #0x20]
10069b220:     	adrp	x8, 0x1025d0000 <_Nuitka_Loader_Type+0x30>
10069b224:     	add	x8, x8, #0xf78
10069b228:     	ldr	x2, [x8, #0x160]
10069b22c:     	mov	x0, x27
10069b230:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
10069b234:     	cbz	x0, 0x10069badc <_impl_backend$services$canvas_collaboration$discussions$$$function__6_command+0x2768>
10069b238:     	mov	x23, x0
10069b23c:     	mov	w8, #0x52               ; =82
10069b240:     	str	w8, [x22, #0x28]
10069b244:     	ldr	x2, [x24, #0x7f8]
10069b248:     	mov	x0, x27
10069b24c:     	mov	x1, x23
10069b250:     	bl	0x10257083c <_CALL_FUNCTION_WITH_POS_ARGS1>
10069b254:     	mov	x26, x0
10069b258:     	ldr	x8, [x23]
10069b25c:     	subs	x8, x8, #0x1
10069b260:     	str	x8, [x23]
10069b264:     	b.ne	0x10069b278 <_impl_backend$services$canvas_collaboration$discussions$$$function__6_command+0x1f04>
10069b268:     	ldr	x8, [x23, #0x8]
10069b26c:     	ldr	x8, [x8, #0x30]
10069b270:     	mov	x0, x23
10069b274:     	blr	x8
10069b278:     	cbz	x26, 0x10069badc <_impl_backend$services$canvas_collaboration$discussions$$$function__6_command+0x2768>
10069b27c:     	str	x26, [x20, #0x28]
10069b280:     	mov	w8, #0x52               ; =82
10069b284:     	str	w8, [x22, #0x28]
10069b288:     	ldr	x8, [sp, #0x150]
10069b28c:     	stp	x8, x20, [x29, #-0xb0]
10069b290:     	sub	x2, x29, #0xb0
10069b294:     	mov	x0, x27
10069b298:     	mov	x1, x21
10069b29c:     	bl	0x10256ac34 <_CALL_FUNCTION_WITH_ARGS2>
10069b2a0:     	mov	x23, x0
10069b2a4:     	ldr	x8, [x21]
10069b2a8:     	subs	x8, x8, #0x1
10069b2ac:     	str	x8, [x21]
10069b2b0:     	b.eq	0x10069bb64 <_impl_backend$services$canvas_collaboration$discussions$$$function__6_command+0x27f0>
10069b2b4:     	ldr	x8, [x20]
10069b2b8:     	subs	x8, x8, #0x1
10069b2bc:     	str	x8, [x20]
10069b2c0:     	b.eq	0x10069bb84 <_impl_backend$services$canvas_collaboration$discussions$$$function__6_command+0x2810>
10069b2c4:     	cbnz	x23, 0x10069bb98 <_impl_backend$services$canvas_collaboration$discussions$$$function__6_command+0x2824>
10069b2c8:     	b	0x10069bd24 <_impl_backend$services$canvas_collaboration$discussions$$$function__6_command+0x29b0>
10069b2cc:     	str	xzr, [sp, #0x118]
10069b2d0:     	mov	x28, #0x0               ; =0
10069b2d4:     	str	xzr, [sp, #0xe8]
10069b2d8:     	mov	x25, #0x0               ; =0
10069b2dc:     	stp	xzr, xzr, [sp, #0xc8]
10069b2e0:     	stp	xzr, xzr, [sp, #0xd8]
10069b2e4:     	adrp	x23, 0x1025fc000 <__MergedGlobals.124+0x580>
10069b2e8:     	ldr	x21, [x23, #0x738]
10069b2ec:     	bl	0x100699250 <_module_var_accessor_backend$services$canvas_collaboration$discussions$revision>
10069b2f0:     	cbz	x0, 0x10069c84c <_impl_backend$services$canvas_collaboration$discussions$$$function__6_command+0x34d8>
10069b2f4:     	mov	x1, x0
10069b2f8:     	mov	w8, #0x5a               ; =90
10069b2fc:     	str	w8, [x22, #0x28]
10069b300:     	ldp	x8, x9, [sp, #0x140]
10069b304:     	stp	x9, x8, [x29, #-0xb0]
10069b308:     	sub	x2, x29, #0xb0
10069b30c:     	mov	x0, x27
10069b310:     	bl	0x10256ac34 <_CALL_FUNCTION_WITH_ARGS2>
10069b314:     	cbz	x0, 0x10069b8b4 <_impl_backend$services$canvas_collaboration$discussions$$$function__6_command+0x2540>
10069b318:     	mov	x23, x0
10069b31c:     	mov	w0, #0x1                ; =1
10069b320:     	bl	0x102592fd0 <dyld_stub_binder+0x102592fd0>
10069b324:     	mov	x24, x0
10069b328:     	mov	x1, x21
10069b32c:     	mov	x2, x23
10069b330:     	bl	0x102592904 <dyld_stub_binder+0x102592904>
10069b334:     	ldr	x8, [x23]
10069b338:     	subs	x8, x8, #0x1
10069b33c:     	str	x8, [x23]
10069b340:     	b.ne	0x10069b354 <_impl_backend$services$canvas_collaboration$discussions$$$function__6_command+0x1fe0>
10069b344:     	ldr	x8, [x23, #0x8]
10069b348:     	ldr	x8, [x8, #0x30]
10069b34c:     	mov	x0, x23
10069b350:     	blr	x8
10069b354:     	mov	x23, #0x0               ; =0
10069b358:     	str	xzr, [sp, #0x150]
10069b35c:     	ldp	x20, x26, [sp, #0xb8]
10069b360:     	b	0x1006997ec <_impl_backend$services$canvas_collaboration$discussions$$$function__6_command+0x478>
10069b364:     	mov	x16, #0x0               ; =0
10069b368:     	mov	x28, #0x0               ; =0
10069b36c:     	mov	x2, #0x0                ; =0
10069b370:     	mov	x25, #0x0               ; =0
10069b374:     	mov	x14, #0x0               ; =0
10069b378:     	mov	x15, #0x0               ; =0
10069b37c:     	mov	x12, #0x0               ; =0
10069b380:     	mov	x13, #0x0               ; =0
10069b384:     	str	xzr, [sp, #0x110]
10069b388:     	str	xzr, [sp, #0x150]
10069b38c:     	ldr	q0, [x27, #0x60]
10069b390:     	stur	q0, [x29, #-0xd0]
10069b394:     	ldr	x8, [x27, #0x70]
10069b398:     	stur	x8, [x29, #-0xc0]
10069b39c:     	stp	xzr, xzr, [x27, #0x68]
10069b3a0:     	str	xzr, [x27, #0x60]
10069b3a4:     	mov	w1, #0x51               ; =81
10069b3a8:     	b	0x10069bacc <_impl_backend$services$canvas_collaboration$discussions$$$function__6_command+0x2758>
10069b3ac:     	adrp	x0, 0x102599000 <dyld_stub_binder+0x102599000>
10069b3b0:     	add	x0, x0, #0x9c7
10069b3b4:     	mov	x1, x20
10069b3b8:     	bl	0x102406f00 <_SET_CURRENT_EXCEPTION_TYPE_COMPLAINT>
10069b3bc:     	mov	x0, x27
10069b3c0:     	bl	0x100693174 <_CHECK_AND_CLEAR_STOP_ITERATION_OCCURRED>
10069b3c4:     	tbnz	w0, #0x0, 0x10069b4dc <_impl_backend$services$canvas_collaboration$discussions$$$function__6_command+0x2168>
10069b3c8:     	ldur	x8, [x27, #0x60]
10069b3cc:     	stur	x8, [x29, #-0xd0]
10069b3d0:     	mov	x23, x24
10069b3d4:     	ldr	x0, [sp, #0x158]
10069b3d8:     	ldp	x8, x9, [x27, #0x68]
10069b3dc:     	stur	x9, [x29, #-0xa0]
10069b3e0:     	stp	xzr, xzr, [x27, #0x68]
10069b3e4:     	stur	xzr, [x27, #0x60]
10069b3e8:     	stp	x8, xzr, [x29, #-0xc8]
10069b3ec:     	ldur	q0, [x29, #-0xd0]
10069b3f0:     	stur	q0, [x29, #-0xb0]
10069b3f4:     	stp	xzr, xzr, [x29, #-0xd0]
10069b3f8:     	ldr	x8, [x20]
10069b3fc:     	subs	x8, x8, #0x1
10069b400:     	str	x8, [x20]
10069b404:     	b.eq	0x10069b48c <_impl_backend$services$canvas_collaboration$discussions$$$function__6_command+0x2118>
10069b408:     	ldr	x9, [sp, #0x150]
10069b40c:     	ldr	x8, [x9]
10069b410:     	subs	x8, x8, #0x1
10069b414:     	str	x8, [x9]
10069b418:     	b.eq	0x10069b4b0 <_impl_backend$services$canvas_collaboration$discussions$$$function__6_command+0x213c>
10069b41c:     	cbz	x23, 0x10069b4c8 <_impl_backend$services$canvas_collaboration$discussions$$$function__6_command+0x2154>
10069b420:     	ldr	x8, [x23]
10069b424:     	subs	x8, x8, #0x1
10069b428:     	str	x8, [x23]
10069b42c:     	b.ne	0x10069b444 <_impl_backend$services$canvas_collaboration$discussions$$$function__6_command+0x20d0>
10069b430:     	ldr	x8, [x23, #0x8]
10069b434:     	ldr	x8, [x8, #0x30]
10069b438:     	mov	x0, x23
10069b43c:     	blr	x8
10069b440:     	ldr	x0, [sp, #0x158]
10069b444:     	ldur	q0, [x29, #-0xb0]
10069b448:     	stur	q0, [x29, #-0xf0]
10069b44c:     	ldur	x8, [x29, #-0xa0]
10069b450:     	stur	x8, [x29, #-0xe0]
10069b454:     	stp	xzr, xzr, [x29, #-0xc8]
10069b458:     	stur	xzr, [x29, #-0xd0]
10069b45c:     	ldr	x8, [x23]
10069b460:     	subs	x8, x8, #0x1
10069b464:     	str	x8, [x23]
10069b468:     	ldr	x9, [sp, #0xf8]
10069b46c:     	b.ne	0x10069a464 <_impl_backend$services$canvas_collaboration$discussions$$$function__6_command+0x10f0>
10069b470:     	ldr	x8, [x23, #0x8]
10069b474:     	ldr	x8, [x8, #0x30]
10069b478:     	mov	x0, x23
10069b47c:     	blr	x8
10069b480:     	ldr	x9, [sp, #0xf8]
10069b484:     	ldr	x0, [sp, #0x158]
10069b488:     	b	0x10069a464 <_impl_backend$services$canvas_collaboration$discussions$$$function__6_command+0x10f0>
10069b48c:     	ldr	x8, [x20, #0x8]
10069b490:     	ldr	x8, [x8, #0x30]
10069b494:     	mov	x0, x20
10069b498:     	blr	x8
10069b49c:     	ldp	x9, x0, [sp, #0x150]
10069b4a0:     	ldr	x8, [x9]
10069b4a4:     	subs	x8, x8, #0x1
10069b4a8:     	str	x8, [x9]
10069b4ac:     	b.ne	0x10069b41c <_impl_backend$services$canvas_collaboration$discussions$$$function__6_command+0x20a8>
10069b4b0:     	ldr	x8, [x9, #0x8]
10069b4b4:     	ldr	x8, [x8, #0x30]
10069b4b8:     	mov	x0, x9
10069b4bc:     	blr	x8
10069b4c0:     	ldr	x0, [sp, #0x158]
10069b4c4:     	cbnz	x23, 0x10069b420 <_impl_backend$services$canvas_collaboration$discussions$$$function__6_command+0x20ac>
10069b4c8:     	ldur	q0, [x29, #-0xb0]
10069b4cc:     	stur	q0, [x29, #-0xf0]
10069b4d0:     	ldur	x8, [x29, #-0xa0]
10069b4d4:     	stur	x8, [x29, #-0xe0]
10069b4d8:     	b	0x10069a460 <_impl_backend$services$canvas_collaboration$discussions$$$function__6_command+0x10ec>
10069b4dc:     	ldr	x9, [sp, #0x150]
10069b4e0:     	ldr	x8, [x9]
10069b4e4:     	add	x8, x8, #0x1
10069b4e8:     	str	x8, [x9]
10069b4ec:     	ldr	x8, [x20]
10069b4f0:     	subs	x8, x8, #0x1
10069b4f4:     	str	x8, [x20]
10069b4f8:     	b.ne	0x10069b528 <_impl_backend$services$canvas_collaboration$discussions$$$function__6_command+0x21b4>
10069b4fc:     	ldr	x8, [x20, #0x8]
10069b500:     	ldr	x8, [x8, #0x30]
10069b504:     	mov	x0, x20
10069b508:     	blr	x8
10069b50c:     	ldr	x9, [sp, #0x150]
10069b510:     	ldr	x8, [x9]
10069b514:     	subs	x8, x8, #0x1
10069b518:     	str	x8, [x9]
10069b51c:     	b.eq	0x10069b53c <_impl_backend$services$canvas_collaboration$discussions$$$function__6_command+0x21c8>
10069b520:     	cbnz	x24, 0x10069b550 <_impl_backend$services$canvas_collaboration$discussions$$$function__6_command+0x21dc>
10069b524:     	b	0x10069b590 <_impl_backend$services$canvas_collaboration$discussions$$$function__6_command+0x221c>
10069b528:     	ldr	x9, [sp, #0x150]
10069b52c:     	ldr	x8, [x9]
10069b530:     	subs	x8, x8, #0x1
10069b534:     	str	x8, [x9]
10069b538:     	b.ne	0x10069b520 <_impl_backend$services$canvas_collaboration$discussions$$$function__6_command+0x21ac>
10069b53c:     	ldr	x0, [sp, #0x150]
10069b540:     	ldr	x8, [x0, #0x8]
10069b544:     	ldr	x8, [x8, #0x30]
10069b548:     	blr	x8
10069b54c:     	cbz	x24, 0x10069b590 <_impl_backend$services$canvas_collaboration$discussions$$$function__6_command+0x221c>
10069b550:     	ldr	x8, [x24]
10069b554:     	subs	x8, x8, #0x1
10069b558:     	str	x8, [x24]
10069b55c:     	b.ne	0x10069b574 <_impl_backend$services$canvas_collaboration$discussions$$$function__6_command+0x2200>
10069b560:     	ldr	x8, [x24, #0x8]
10069b564:     	ldr	x8, [x8, #0x30]
10069b568:     	mov	x0, x24
10069b56c:     	blr	x8
10069b570:     	ldr	x8, [x24]
10069b574:     	subs	x8, x8, #0x1
10069b578:     	str	x8, [x24]
10069b57c:     	b.ne	0x10069b590 <_impl_backend$services$canvas_collaboration$discussions$$$function__6_command+0x221c>
10069b580:     	ldr	x8, [x24, #0x8]
10069b584:     	ldr	x8, [x8, #0x30]
10069b588:     	mov	x0, x24
10069b58c:     	blr	x8
10069b590:     	ldr	x0, [sp, #0x150]
10069b594:     	bl	0x1024941ec <_MAKE_ITERATOR>
10069b598:     	cbz	x0, 0x10069b74c <_impl_backend$services$canvas_collaboration$discussions$$$function__6_command+0x23d8>
10069b59c:     	mov	x20, x0
10069b5a0:     	mov	x23, #0x0               ; =0
10069b5a4:     	adrp	x21, 0x1025fc000 <__MergedGlobals.124+0x580>
10069b5a8:     	adrp	x28, 0x1025fc000 <__MergedGlobals.124+0x580>
10069b5ac:     	mov	w24, #0x36              ; =54
10069b5b0:     	ldr	x8, [x20, #0x8]
10069b5b4:     	ldr	x8, [x8, #0xe0]
10069b5b8:     	cbz	x8, 0x10069be24 <_impl_backend$services$canvas_collaboration$discussions$$$function__6_command+0x2ab0>
10069b5bc:     	mov	x0, x20
10069b5c0:     	blr	x8
10069b5c4:     	str	x0, [sp, #0x110]
10069b5c8:     	cbz	x0, 0x10069be34 <_impl_backend$services$canvas_collaboration$discussions$$$function__6_command+0x2ac0>
10069b5cc:     	cbz	x23, 0x10069b624 <_impl_backend$services$canvas_collaboration$discussions$$$function__6_command+0x22b0>
10069b5d0:     	ldr	x8, [x23]
10069b5d4:     	subs	x8, x8, #0x1
10069b5d8:     	str	x8, [x23]
10069b5dc:     	b.ne	0x10069b5f0 <_impl_backend$services$canvas_collaboration$discussions$$$function__6_command+0x227c>
10069b5e0:     	ldr	x8, [x23, #0x8]
10069b5e4:     	ldr	x8, [x8, #0x30]
10069b5e8:     	mov	x0, x23
10069b5ec:     	blr	x8
10069b5f0:     	ldr	x9, [sp, #0x110]
10069b5f4:     	ldr	x8, [x9]
10069b5f8:     	add	x8, x8, #0x1
10069b5fc:     	str	x8, [x9]
10069b600:     	ldr	x8, [x23]
10069b604:     	subs	x8, x8, #0x1
10069b608:     	str	x8, [x23]
10069b60c:     	b.ne	0x10069b634 <_impl_backend$services$canvas_collaboration$discussions$$$function__6_command+0x22c0>
10069b610:     	ldr	x8, [x23, #0x8]
10069b614:     	ldr	x8, [x8, #0x30]
10069b618:     	mov	x0, x23
10069b61c:     	blr	x8
10069b620:     	b	0x10069b634 <_impl_backend$services$canvas_collaboration$discussions$$$function__6_command+0x22c0>
10069b624:     	ldr	x9, [sp, #0x110]
10069b628:     	ldr	x8, [x9]
10069b62c:     	add	x8, x8, #0x1
10069b630:     	str	x8, [x9]
10069b634:     	bl	0x1006948fc <_module_var_accessor_backend$services$canvas_collaboration$discussions$json>
10069b638:     	cbz	x0, 0x10069c148 <_impl_backend$services$canvas_collaboration$discussions$$$function__6_command+0x2dd4>
10069b63c:     	mov	x1, x0
10069b640:     	ldr	x2, [x21, #0x728]
10069b644:     	mov	x0, x27
10069b648:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
10069b64c:     	cbz	x0, 0x10069b798 <_impl_backend$services$canvas_collaboration$discussions$$$function__6_command+0x2424>
10069b650:     	mov	x23, x0
10069b654:     	ldr	x2, [x28, #0x730]
10069b658:     	mov	x0, x27
10069b65c:     	ldr	x1, [sp, #0x110]
10069b660:     	bl	0x100694a20 <_LOOKUP_SUBSCRIPT>
10069b664:     	cbz	x0, 0x10069b8fc <_impl_backend$services$canvas_collaboration$discussions$$$function__6_command+0x2588>
10069b668:     	mov	x26, x0
10069b66c:     	str	w24, [x22, #0x28]
10069b670:     	mov	x0, x27
10069b674:     	mov	x1, x23
10069b678:     	mov	x2, x26
10069b67c:     	bl	0x10256a528 <_CALL_FUNCTION_WITH_SINGLE_ARG>
10069b680:     	mov	x25, x0
10069b684:     	ldr	x8, [x23]
10069b688:     	subs	x8, x8, #0x1
10069b68c:     	str	x8, [x23]
10069b690:     	b.eq	0x10069b6ac <_impl_backend$services$canvas_collaboration$discussions$$$function__6_command+0x2338>
10069b694:     	ldr	x8, [x26]
10069b698:     	subs	x8, x8, #0x1
10069b69c:     	str	x8, [x26]
10069b6a0:     	b.eq	0x10069b6cc <_impl_backend$services$canvas_collaboration$discussions$$$function__6_command+0x2358>
10069b6a4:     	cbnz	x25, 0x10069b6e0 <_impl_backend$services$canvas_collaboration$discussions$$$function__6_command+0x236c>
10069b6a8:     	b	0x10069b798 <_impl_backend$services$canvas_collaboration$discussions$$$function__6_command+0x2424>
10069b6ac:     	ldr	x8, [x23, #0x8]
10069b6b0:     	ldr	x8, [x8, #0x30]
10069b6b4:     	mov	x0, x23
10069b6b8:     	blr	x8
10069b6bc:     	ldr	x8, [x26]
10069b6c0:     	subs	x8, x8, #0x1
10069b6c4:     	str	x8, [x26]
10069b6c8:     	b.ne	0x10069b6a4 <_impl_backend$services$canvas_collaboration$discussions$$$function__6_command+0x2330>
10069b6cc:     	ldr	x8, [x26, #0x8]
10069b6d0:     	ldr	x8, [x8, #0x30]
10069b6d4:     	mov	x0, x26
10069b6d8:     	blr	x8
10069b6dc:     	cbz	x25, 0x10069b798 <_impl_backend$services$canvas_collaboration$discussions$$$function__6_command+0x2424>
10069b6e0:     	ldr	x2, [x28, #0x730]
10069b6e4:     	mov	x0, x27
10069b6e8:     	ldr	x1, [sp, #0x110]
10069b6ec:     	mov	x3, x25
10069b6f0:     	bl	0x10069912c <_SET_SUBSCRIPT>
10069b6f4:     	mov	x23, x0
10069b6f8:     	ldr	x8, [x25]
10069b6fc:     	subs	x8, x8, #0x1
10069b700:     	str	x8, [x25]
10069b704:     	b.ne	0x10069b718 <_impl_backend$services$canvas_collaboration$discussions$$$function__6_command+0x23a4>
10069b708:     	ldr	x8, [x25, #0x8]
10069b70c:     	ldr	x8, [x8, #0x30]
10069b710:     	mov	x0, x25
10069b714:     	blr	x8
10069b718:     	tbz	w23, #0x0, 0x10069b798 <_impl_backend$services$canvas_collaboration$discussions$$$function__6_command+0x2424>
10069b71c:     	mov	x0, x27
10069b720:     	bl	0x100693568 <_CONSIDER_THREADING>
10069b724:     	ldr	x23, [sp, #0x110]
10069b728:     	tbnz	w0, #0x0, 0x10069b5b0 <_impl_backend$services$canvas_collaboration$discussions$$$function__6_command+0x223c>
10069b72c:     	ldr	q0, [x27, #0x60]
10069b730:     	stur	q0, [x29, #-0xd0]
10069b734:     	ldr	x8, [x27, #0x70]
10069b738:     	stur	x8, [x29, #-0xc0]
10069b73c:     	stp	xzr, xzr, [x27, #0x68]
10069b740:     	stur	xzr, [x27, #0x60]
10069b744:     	mov	w21, #0x35              ; =53
10069b748:     	b	0x10069b7b4 <_impl_backend$services$canvas_collaboration$discussions$$$function__6_command+0x2440>
10069b74c:     	mov	x16, #0x0               ; =0
10069b750:     	mov	x28, #0x0               ; =0
10069b754:     	mov	x2, #0x0                ; =0
10069b758:     	mov	x25, #0x0               ; =0
10069b75c:     	mov	x14, #0x0               ; =0
10069b760:     	mov	x15, #0x0               ; =0
10069b764:     	mov	x12, #0x0               ; =0
10069b768:     	mov	x13, #0x0               ; =0
10069b76c:     	mov	x11, #0x0               ; =0
10069b770:     	mov	x10, #0x0               ; =0
10069b774:     	str	xzr, [sp, #0x110]
10069b778:     	ldr	q0, [x27, #0x60]
10069b77c:     	stur	q0, [x29, #-0xd0]
10069b780:     	ldr	x8, [x27, #0x70]
10069b784:     	stur	x8, [x29, #-0xc0]
10069b788:     	stp	xzr, xzr, [x27, #0x68]
10069b78c:     	stur	xzr, [x27, #0x60]
10069b790:     	mov	w1, #0x35               ; =53
10069b794:     	b	0x100699900 <_impl_backend$services$canvas_collaboration$discussions$$$function__6_command+0x58c>
10069b798:     	ldr	q0, [x27, #0x60]
10069b79c:     	stur	q0, [x29, #-0xd0]
10069b7a0:     	ldr	x8, [x27, #0x70]
10069b7a4:     	stur	x8, [x29, #-0xc0]
10069b7a8:     	stp	xzr, xzr, [x27, #0x68]
10069b7ac:     	stur	xzr, [x27, #0x60]
10069b7b0:     	mov	w21, #0x36              ; =54
10069b7b4:     	ldur	q0, [x29, #-0xd0]
10069b7b8:     	stur	q0, [x29, #-0xb0]
10069b7bc:     	ldur	x8, [x29, #-0xc0]
10069b7c0:     	stur	x8, [x29, #-0xa0]
10069b7c4:     	stp	xzr, xzr, [x29, #-0xc8]
10069b7c8:     	stur	xzr, [x29, #-0xd0]
10069b7cc:     	ldr	x9, [sp, #0x110]
10069b7d0:     	ldr	x8, [x9]
10069b7d4:     	subs	x8, x8, #0x1
10069b7d8:     	str	x8, [x9]
10069b7dc:     	b.ne	0x10069b7f0 <_impl_backend$services$canvas_collaboration$discussions$$$function__6_command+0x247c>
10069b7e0:     	ldr	x0, [sp, #0x110]
10069b7e4:     	ldr	x8, [x0, #0x8]
10069b7e8:     	ldr	x8, [x8, #0x30]
10069b7ec:     	blr	x8
10069b7f0:     	ldr	x8, [x20]
10069b7f4:     	subs	x8, x8, #0x1
10069b7f8:     	str	x8, [x20]
10069b7fc:     	b.ne	0x10069b810 <_impl_backend$services$canvas_collaboration$discussions$$$function__6_command+0x249c>
10069b800:     	ldr	x8, [x20, #0x8]
10069b804:     	ldr	x8, [x8, #0x30]
10069b808:     	mov	x0, x20
10069b80c:     	blr	x8
10069b810:     	mov	x16, #0x0               ; =0
10069b814:     	mov	x28, #0x0               ; =0
10069b818:     	mov	x2, #0x0                ; =0
10069b81c:     	mov	x25, #0x0               ; =0
10069b820:     	mov	x14, #0x0               ; =0
10069b824:     	mov	x15, #0x0               ; =0
10069b828:     	mov	x12, #0x0               ; =0
10069b82c:     	mov	x13, #0x0               ; =0
10069b830:     	mov	x11, #0x0               ; =0
10069b834:     	mov	x10, #0x0               ; =0
10069b838:     	ldur	q0, [x29, #-0xb0]
10069b83c:     	stur	q0, [x29, #-0xd0]
10069b840:     	ldur	x8, [x29, #-0xa0]
10069b844:     	stur	x8, [x29, #-0xc0]
10069b848:     	ldr	x0, [sp, #0x158]
10069b84c:     	ldr	x9, [sp, #0xf8]
10069b850:     	mov	x1, x21
10069b854:     	b	0x100699978 <_impl_backend$services$canvas_collaboration$discussions$$$function__6_command+0x604>
10069b858:     	str	xzr, [x27, #0x90]
10069b85c:     	mov	x0, x27
10069b860:     	bl	0x100693644 <_SET_CURRENT_EXCEPTION_TYPE0>
10069b864:     	mov	x9, x27
10069b868:     	ldr	x8, [x27, #0x60]
10069b86c:     	b	0x10069ab20 <_impl_backend$services$canvas_collaboration$discussions$$$function__6_command+0x17ac>
10069b870:     	adrp	x8, 0x1025fc000 <__MergedGlobals.124+0x580>
10069b874:     	ldr	x2, [x8, #0x770]
10069b878:     	sub	x1, x29, #0xd0
10069b87c:     	mov	x0, x27
10069b880:     	bl	0x10256ea78 <_RAISE_CURRENT_EXCEPTION_NAME_ERROR>
10069b884:     	mov	x16, #0x0               ; =0
10069b888:     	mov	x28, #0x0               ; =0
10069b88c:     	mov	x2, #0x0                ; =0
10069b890:     	mov	x25, #0x0               ; =0
10069b894:     	mov	x14, #0x0               ; =0
10069b898:     	mov	x15, #0x0               ; =0
10069b89c:     	mov	x12, #0x0               ; =0
10069b8a0:     	mov	x13, #0x0               ; =0
10069b8a4:     	mov	x11, #0x0               ; =0
10069b8a8:     	str	xzr, [sp, #0x110]
10069b8ac:     	str	xzr, [sp, #0x150]
10069b8b0:     	b	0x10069a824 <_impl_backend$services$canvas_collaboration$discussions$$$function__6_command+0x14b0>
10069b8b4:     	str	xzr, [sp, #0x110]
10069b8b8:     	str	xzr, [sp, #0x150]
10069b8bc:     	ldr	q0, [x27, #0x60]
10069b8c0:     	stur	q0, [x29, #-0xd0]
10069b8c4:     	ldr	x8, [x27, #0x70]
10069b8c8:     	stur	x8, [x29, #-0xc0]
10069b8cc:     	stp	xzr, xzr, [x27, #0x68]
10069b8d0:     	str	xzr, [x27, #0x60]
10069b8d4:     	mov	w1, #0x5a               ; =90
10069b8d8:     	ldr	x0, [sp, #0x158]
10069b8dc:     	ldr	x9, [sp, #0xf8]
10069b8e0:     	ldp	x11, x10, [sp, #0xb8]
10069b8e4:     	ldp	x13, x12, [sp, #0xd8]
10069b8e8:     	ldp	x14, x15, [sp, #0xc8]
10069b8ec:     	ldr	x2, [sp, #0xe8]
10069b8f0:     	ldr	x16, [sp, #0x118]
10069b8f4:     	b	0x100699978 <_impl_backend$services$canvas_collaboration$discussions$$$function__6_command+0x604>
10069b8f8:     	bl	0x1025930f0 <dyld_stub_binder+0x1025930f0>
10069b8fc:     	ldr	q0, [x27, #0x60]
10069b900:     	stur	q0, [x29, #-0xd0]
10069b904:     	ldr	x8, [x27, #0x70]
10069b908:     	stur	x8, [x29, #-0xc0]
10069b90c:     	stp	xzr, xzr, [x27, #0x68]
10069b910:     	stur	xzr, [x27, #0x60]
10069b914:     	ldr	x8, [x23]
10069b918:     	subs	x8, x8, #0x1
10069b91c:     	str	x8, [x23]
10069b920:     	b.ne	0x10069b7b0 <_impl_backend$services$canvas_collaboration$discussions$$$function__6_command+0x243c>
10069b924:     	ldr	x8, [x23, #0x8]
10069b928:     	ldr	x8, [x8, #0x30]
10069b92c:     	mov	x0, x23
10069b930:     	blr	x8
10069b934:     	b	0x10069b7b0 <_impl_backend$services$canvas_collaboration$discussions$$$function__6_command+0x243c>
10069b938:     	mov	x24, #0x0               ; =0
10069b93c:     	str	xzr, [sp, #0xe0]
10069b940:     	ldur	q0, [x29, #-0xd0]
10069b944:     	stur	q0, [x29, #-0xb0]
10069b948:     	ldur	x8, [x29, #-0xc0]
10069b94c:     	stur	x8, [x29, #-0xa0]
10069b950:     	stp	xzr, xzr, [x29, #-0xc8]
10069b954:     	stur	xzr, [x29, #-0xd0]
10069b958:     	ldr	x8, [x21]
10069b95c:     	subs	x8, x8, #0x1
10069b960:     	str	x8, [x21]
10069b964:     	b.ne	0x10069b978 <_impl_backend$services$canvas_collaboration$discussions$$$function__6_command+0x2604>
10069b968:     	ldr	x8, [x21, #0x8]
10069b96c:     	ldr	x8, [x8, #0x30]
10069b970:     	mov	x0, x21
10069b974:     	blr	x8
10069b978:     	ldur	q0, [x29, #-0xb0]
10069b97c:     	stur	q0, [x29, #-0xf0]
10069b980:     	ldur	x8, [x29, #-0xa0]
10069b984:     	stur	x8, [x29, #-0xe0]
10069b988:     	stp	xzr, xzr, [x29, #-0xc8]
10069b98c:     	stur	xzr, [x29, #-0xd0]
10069b990:     	ldr	x8, [sp, #0xd8]
10069b994:     	cbz	x8, 0x10069b9bc <_impl_backend$services$canvas_collaboration$discussions$$$function__6_command+0x2648>
10069b998:     	ldr	x9, [sp, #0xd8]
10069b99c:     	ldr	x8, [x9]
10069b9a0:     	subs	x8, x8, #0x1
10069b9a4:     	str	x8, [x9]
10069b9a8:     	b.ne	0x10069b9bc <_impl_backend$services$canvas_collaboration$discussions$$$function__6_command+0x2648>
10069b9ac:     	ldr	x0, [sp, #0xd8]
10069b9b0:     	ldr	x8, [x0, #0x8]
10069b9b4:     	ldr	x8, [x8, #0x30]
10069b9b8:     	blr	x8
10069b9bc:     	ldr	x8, [sp, #0xe0]
10069b9c0:     	cbz	x8, 0x10069b9e8 <_impl_backend$services$canvas_collaboration$discussions$$$function__6_command+0x2674>
10069b9c4:     	ldr	x9, [sp, #0xe0]
10069b9c8:     	ldr	x8, [x9]
10069b9cc:     	subs	x8, x8, #0x1
10069b9d0:     	str	x8, [x9]
10069b9d4:     	b.ne	0x10069b9e8 <_impl_backend$services$canvas_collaboration$discussions$$$function__6_command+0x2674>
10069b9d8:     	ldr	x0, [sp, #0xe0]
10069b9dc:     	ldr	x8, [x0, #0x8]
10069b9e0:     	ldr	x8, [x8, #0x30]
10069b9e4:     	blr	x8
10069b9e8:     	cbz	x24, 0x10069ba90 <_impl_backend$services$canvas_collaboration$discussions$$$function__6_command+0x271c>
10069b9ec:     	ldr	x8, [x24]
10069b9f0:     	subs	x8, x8, #0x1
10069b9f4:     	str	x8, [x24]
10069b9f8:     	b.ne	0x10069ba90 <_impl_backend$services$canvas_collaboration$discussions$$$function__6_command+0x271c>
10069b9fc:     	ldr	x8, [x24, #0x8]
10069ba00:     	ldr	x8, [x8, #0x30]
10069ba04:     	mov	x0, x24
10069ba08:     	blr	x8
10069ba0c:     	b	0x10069ba90 <_impl_backend$services$canvas_collaboration$discussions$$$function__6_command+0x271c>
10069ba10:     	ldr	x8, [x23, #0x8]
10069ba14:     	ldr	x8, [x8, #0x30]
10069ba18:     	mov	x0, x23
10069ba1c:     	blr	x8
10069ba20:     	ldr	x8, [x21]
10069ba24:     	subs	x8, x8, #0x1
10069ba28:     	str	x8, [x21]
10069ba2c:     	b.ne	0x10069ae40 <_impl_backend$services$canvas_collaboration$discussions$$$function__6_command+0x1acc>
10069ba30:     	ldr	x8, [x21, #0x8]
10069ba34:     	ldr	x8, [x8, #0x30]
10069ba38:     	mov	x0, x21
10069ba3c:     	blr	x8
10069ba40:     	cbnz	x26, 0x10069ae44 <_impl_backend$services$canvas_collaboration$discussions$$$function__6_command+0x1ad0>
10069ba44:     	mov	x8, x27
10069ba48:     	ldr	x11, [x8, #0x60]!
10069ba4c:     	ldp	x9, x10, [x27, #0x68]
10069ba50:     	stp	x11, x9, [x29, #-0xd0]
10069ba54:     	stur	x10, [x29, #-0xc0]
10069ba58:     	stp	xzr, xzr, [x8, #0x8]
10069ba5c:     	str	xzr, [x8]
10069ba60:     	ldr	x8, [x20]
10069ba64:     	subs	x8, x8, #0x1
10069ba68:     	str	x8, [x20]
10069ba6c:     	b.ne	0x10069ba80 <_impl_backend$services$canvas_collaboration$discussions$$$function__6_command+0x270c>
10069ba70:     	ldr	x8, [x20, #0x8]
10069ba74:     	ldr	x8, [x8, #0x30]
10069ba78:     	mov	x0, x20
10069ba7c:     	blr	x8
10069ba80:     	ldur	q0, [x29, #-0xd0]
10069ba84:     	stur	q0, [x29, #-0xf0]
10069ba88:     	ldur	x8, [x29, #-0xc0]
10069ba8c:     	stur	x8, [x29, #-0xe0]
10069ba90:     	mov	x16, #0x0               ; =0
10069ba94:     	mov	x28, #0x0               ; =0
10069ba98:     	mov	x2, #0x0                ; =0
10069ba9c:     	mov	x25, #0x0               ; =0
10069baa0:     	mov	x14, #0x0               ; =0
10069baa4:     	mov	x15, #0x0               ; =0
10069baa8:     	mov	x12, #0x0               ; =0
10069baac:     	mov	x13, #0x0               ; =0
10069bab0:     	str	xzr, [sp, #0x110]
10069bab4:     	str	xzr, [sp, #0x150]
10069bab8:     	ldur	q0, [x29, #-0xf0]
10069babc:     	stur	q0, [x29, #-0xd0]
10069bac0:     	ldur	x8, [x29, #-0xe0]
10069bac4:     	stur	x8, [x29, #-0xc0]
10069bac8:     	mov	w1, #0x3c               ; =60
10069bacc:     	ldr	x0, [sp, #0x158]
10069bad0:     	ldr	x9, [sp, #0xf8]
10069bad4:     	ldp	x11, x10, [sp, #0xb8]
10069bad8:     	b	0x100699978 <_impl_backend$services$canvas_collaboration$discussions$$$function__6_command+0x604>
10069badc:     	ldr	q0, [x27, #0x60]
10069bae0:     	stur	q0, [x29, #-0xd0]
10069bae4:     	ldr	x8, [x27, #0x70]
10069bae8:     	stur	x8, [x29, #-0xc0]
10069baec:     	stp	xzr, xzr, [x27, #0x68]
10069baf0:     	str	xzr, [x27, #0x60]
10069baf4:     	ldr	x8, [x21]
10069baf8:     	subs	x8, x8, #0x1
10069bafc:     	str	x8, [x21]
10069bb00:     	b.ne	0x10069bb14 <_impl_backend$services$canvas_collaboration$discussions$$$function__6_command+0x27a0>
10069bb04:     	ldr	x8, [x21, #0x8]
10069bb08:     	ldr	x8, [x8, #0x30]
10069bb0c:     	mov	x0, x21
10069bb10:     	blr	x8
10069bb14:     	ldr	x8, [x20]
10069bb18:     	subs	x8, x8, #0x1
10069bb1c:     	str	x8, [x20]
10069bb20:     	b.ne	0x10069bb34 <_impl_backend$services$canvas_collaboration$discussions$$$function__6_command+0x27c0>
10069bb24:     	ldr	x8, [x20, #0x8]
10069bb28:     	ldr	x8, [x8, #0x30]
10069bb2c:     	mov	x0, x20
10069bb30:     	blr	x8
10069bb34:     	mov	x16, #0x0               ; =0
10069bb38:     	mov	x28, #0x0               ; =0
10069bb3c:     	mov	x2, #0x0                ; =0
10069bb40:     	mov	x25, #0x0               ; =0
10069bb44:     	mov	x14, #0x0               ; =0
10069bb48:     	mov	x15, #0x0               ; =0
10069bb4c:     	mov	x12, #0x0               ; =0
10069bb50:     	mov	x13, #0x0               ; =0
10069bb54:     	str	xzr, [sp, #0x110]
10069bb58:     	str	xzr, [sp, #0x150]
10069bb5c:     	mov	w1, #0x52               ; =82
10069bb60:     	b	0x10069bacc <_impl_backend$services$canvas_collaboration$discussions$$$function__6_command+0x2758>
10069bb64:     	ldr	x8, [x21, #0x8]
10069bb68:     	ldr	x8, [x8, #0x30]
10069bb6c:     	mov	x0, x21
10069bb70:     	blr	x8
10069bb74:     	ldr	x8, [x20]
10069bb78:     	subs	x8, x8, #0x1
10069bb7c:     	str	x8, [x20]
10069bb80:     	b.ne	0x10069b2c4 <_impl_backend$services$canvas_collaboration$discussions$$$function__6_command+0x1f50>
10069bb84:     	ldr	x8, [x20, #0x8]
10069bb88:     	ldr	x8, [x8, #0x30]
10069bb8c:     	mov	x0, x20
10069bb90:     	blr	x8
10069bb94:     	cbz	x23, 0x10069bd24 <_impl_backend$services$canvas_collaboration$discussions$$$function__6_command+0x29b0>
10069bb98:     	mov	w8, #0x52               ; =82
10069bb9c:     	str	w8, [x22, #0x28]
10069bba0:     	adrp	x8, 0x1025fc000 <__MergedGlobals.124+0x580>
10069bba4:     	ldr	x2, [x8, #0x650]
10069bba8:     	mov	x0, x27
10069bbac:     	mov	x1, x23
10069bbb0:     	bl	0x1025753f4 <_CALL_METHOD_NO_ARGS>
10069bbb4:     	str	x0, [sp, #0xe8]
10069bbb8:     	ldr	x8, [x23]
10069bbbc:     	subs	x8, x8, #0x1
10069bbc0:     	str	x8, [x23]
10069bbc4:     	b.ne	0x10069bbd8 <_impl_backend$services$canvas_collaboration$discussions$$$function__6_command+0x2864>
10069bbc8:     	ldr	x8, [x23, #0x8]
10069bbcc:     	ldr	x8, [x8, #0x30]
10069bbd0:     	mov	x0, x23
10069bbd4:     	blr	x8
10069bbd8:     	ldr	x8, [sp, #0xe8]
10069bbdc:     	cbz	x8, 0x10069bd24 <_impl_backend$services$canvas_collaboration$discussions$$$function__6_command+0x29b0>
10069bbe0:     	bl	0x10069ea68 <_module_var_accessor_backend$services$canvas_collaboration$discussions$require>
10069bbe4:     	cbz	x0, 0x10069ce94 <_impl_backend$services$canvas_collaboration$discussions$$$function__6_command+0x3b20>
10069bbe8:     	mov	x1, x0
10069bbec:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
10069bbf0:     	ldr	x8, [x8, #0x388]
10069bbf4:     	ldr	x9, [sp, #0xe8]
10069bbf8:     	cmp	x9, x8
10069bbfc:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
10069bc00:     	ldr	x8, [x8, #0x3a0]
10069bc04:     	csel	x8, x28, x8, eq
10069bc08:     	adrp	x10, 0x1025fc000 <__MergedGlobals.124+0x580>
10069bc0c:     	add	x10, x10, #0x780
10069bc10:     	ldr	x9, [x10]
10069bc14:     	ldr	x10, [x10, #0x160]
10069bc18:     	mov	w11, #0x53              ; =83
10069bc1c:     	str	w11, [x22, #0x28]
10069bc20:     	stp	x8, x9, [x29, #-0xb0]
10069bc24:     	stur	x10, [x29, #-0xa0]
10069bc28:     	sub	x2, x29, #0xb0
10069bc2c:     	mov	x0, x27
10069bc30:     	bl	0x10256b2c0 <_CALL_FUNCTION_WITH_ARGS3>
10069bc34:     	cbz	x0, 0x10069bde0 <_impl_backend$services$canvas_collaboration$discussions$$$function__6_command+0x2a6c>
10069bc38:     	ldr	x8, [x0]
10069bc3c:     	subs	x8, x8, #0x1
10069bc40:     	str	x8, [x0]
10069bc44:     	b.ne	0x10069bc54 <_impl_backend$services$canvas_collaboration$discussions$$$function__6_command+0x28e0>
10069bc48:     	ldr	x8, [x0, #0x8]
10069bc4c:     	ldr	x8, [x8, #0x30]
10069bc50:     	blr	x8
10069bc54:     	bl	0x10069ea68 <_module_var_accessor_backend$services$canvas_collaboration$discussions$require>
10069bc58:     	cbz	x0, 0x10069cf50 <_impl_backend$services$canvas_collaboration$discussions$$$function__6_command+0x3bdc>
10069bc5c:     	mov	x21, x0
10069bc60:     	adrp	x8, 0x1025fc000 <__MergedGlobals.124+0x580>
10069bc64:     	ldr	x2, [x8, #0x708]
10069bc68:     	mov	x0, x27
10069bc6c:     	ldr	x1, [sp, #0xe8]
10069bc70:     	bl	0x100694a20 <_LOOKUP_SUBSCRIPT>
10069bc74:     	cbz	x0, 0x10069c410 <_impl_backend$services$canvas_collaboration$discussions$$$function__6_command+0x309c>
10069bc78:     	mov	x26, x0
10069bc7c:     	ldr	x1, [sp, #0x128]
10069bc80:     	bl	0x102430b38 <_RICH_COMPARE_EQ_OBJECT_OBJECT_OBJECT>
10069bc84:     	mov	x23, x0
10069bc88:     	ldr	x8, [x26]
10069bc8c:     	subs	x8, x8, #0x1
10069bc90:     	str	x8, [x26]
10069bc94:     	b.ne	0x10069bca8 <_impl_backend$services$canvas_collaboration$discussions$$$function__6_command+0x2934>
10069bc98:     	ldr	x8, [x26, #0x8]
10069bc9c:     	ldr	x8, [x8, #0x30]
10069bca0:     	mov	x0, x26
10069bca4:     	blr	x8
10069bca8:     	cbz	x23, 0x10069c410 <_impl_backend$services$canvas_collaboration$discussions$$$function__6_command+0x309c>
10069bcac:     	mov	x0, x23
10069bcb0:     	bl	0x100694c88 <_CHECK_IF_TRUE>
10069bcb4:     	cmp	w0, #0x1
10069bcb8:     	b.eq	0x10069c1f4 <_impl_backend$services$canvas_collaboration$discussions$$$function__6_command+0x2e80>
10069bcbc:     	cmn	w0, #0x1
10069bcc0:     	b.ne	0x10069c160 <_impl_backend$services$canvas_collaboration$discussions$$$function__6_command+0x2dec>
10069bcc4:     	ldr	q0, [x27, #0x60]
10069bcc8:     	stur	q0, [x29, #-0xd0]
10069bccc:     	ldr	x8, [x27, #0x70]
10069bcd0:     	stur	x8, [x29, #-0xc0]
10069bcd4:     	stp	xzr, xzr, [x27, #0x68]
10069bcd8:     	str	xzr, [x27, #0x60]
10069bcdc:     	ldr	x8, [x23]
10069bce0:     	subs	x8, x8, #0x1
10069bce4:     	str	x8, [x23]
10069bce8:     	b.ne	0x10069bcfc <_impl_backend$services$canvas_collaboration$discussions$$$function__6_command+0x2988>
10069bcec:     	ldr	x8, [x23, #0x8]
10069bcf0:     	ldr	x8, [x8, #0x30]
10069bcf4:     	mov	x0, x23
10069bcf8:     	blr	x8
10069bcfc:     	mov	x16, #0x0               ; =0
10069bd00:     	mov	x28, #0x0               ; =0
10069bd04:     	mov	x25, #0x0               ; =0
10069bd08:     	mov	x14, #0x0               ; =0
10069bd0c:     	mov	x15, #0x0               ; =0
10069bd10:     	mov	x12, #0x0               ; =0
10069bd14:     	mov	x13, #0x0               ; =0
10069bd18:     	str	xzr, [sp, #0x110]
10069bd1c:     	str	xzr, [sp, #0x150]
10069bd20:     	b	0x10069c44c <_impl_backend$services$canvas_collaboration$discussions$$$function__6_command+0x30d8>
10069bd24:     	mov	x16, #0x0               ; =0
10069bd28:     	mov	x28, #0x0               ; =0
10069bd2c:     	mov	x2, #0x0                ; =0
10069bd30:     	mov	x25, #0x0               ; =0
10069bd34:     	mov	x14, #0x0               ; =0
10069bd38:     	mov	x15, #0x0               ; =0
10069bd3c:     	mov	x12, #0x0               ; =0
10069bd40:     	mov	x13, #0x0               ; =0
10069bd44:     	str	xzr, [sp, #0x110]
10069bd48:     	str	xzr, [sp, #0x150]
10069bd4c:     	ldr	q0, [x27, #0x60]
10069bd50:     	stur	q0, [x29, #-0xd0]
10069bd54:     	ldr	x8, [x27, #0x70]
10069bd58:     	stur	x8, [x29, #-0xc0]
10069bd5c:     	stp	xzr, xzr, [x27, #0x68]
10069bd60:     	str	xzr, [x27, #0x60]
10069bd64:     	mov	w1, #0x52               ; =82
10069bd68:     	b	0x10069bacc <_impl_backend$services$canvas_collaboration$discussions$$$function__6_command+0x2758>
10069bd6c:     	ldr	x8, [x21, #0x8]
10069bd70:     	ldr	x8, [x8, #0x30]
10069bd74:     	mov	x0, x21
10069bd78:     	blr	x8
10069bd7c:     	ldr	x8, [sp, #0xd8]
10069bd80:     	ldr	x8, [x8]
10069bd84:     	cbnz	x8, 0x10069af08 <_impl_backend$services$canvas_collaboration$discussions$$$function__6_command+0x1b94>
10069bd88:     	ldr	x0, [sp, #0xd8]
10069bd8c:     	ldr	x8, [x0, #0x8]
10069bd90:     	ldr	x8, [x8, #0x30]
10069bd94:     	blr	x8
10069bd98:     	ldr	x8, [sp, #0xe0]
10069bd9c:     	ldr	x8, [x8]
10069bda0:     	cbnz	x8, 0x10069af14 <_impl_backend$services$canvas_collaboration$discussions$$$function__6_command+0x1ba0>
10069bda4:     	ldr	x0, [sp, #0xe0]
10069bda8:     	ldr	x8, [x0, #0x8]
10069bdac:     	ldr	x8, [x8, #0x30]
10069bdb0:     	blr	x8
10069bdb4:     	ldr	x8, [x24]
10069bdb8:     	cbnz	x8, 0x10069af1c <_impl_backend$services$canvas_collaboration$discussions$$$function__6_command+0x1ba8>
10069bdbc:     	ldr	x8, [x24, #0x8]
10069bdc0:     	ldr	x8, [x8, #0x30]
10069bdc4:     	mov	x0, x24
10069bdc8:     	blr	x8
10069bdcc:     	bl	0x10069ea68 <_module_var_accessor_backend$services$canvas_collaboration$discussions$require>
10069bdd0:     	cbnz	x0, 0x10069af24 <_impl_backend$services$canvas_collaboration$discussions$$$function__6_command+0x1bb0>
10069bdd4:     	adrp	x8, 0x1025fc000 <__MergedGlobals.124+0x580>
10069bdd8:     	ldr	x2, [x8, #0x770]
10069bddc:     	b	0x10069ce84 <_impl_backend$services$canvas_collaboration$discussions$$$function__6_command+0x3b10>
10069bde0:     	mov	x16, #0x0               ; =0
10069bde4:     	mov	x28, #0x0               ; =0
10069bde8:     	mov	x25, #0x0               ; =0
10069bdec:     	mov	x14, #0x0               ; =0
10069bdf0:     	mov	x15, #0x0               ; =0
10069bdf4:     	mov	x12, #0x0               ; =0
10069bdf8:     	mov	x13, #0x0               ; =0
10069bdfc:     	str	xzr, [sp, #0x110]
10069be00:     	str	xzr, [sp, #0x150]
10069be04:     	ldr	q0, [x27, #0x60]
10069be08:     	stur	q0, [x29, #-0xd0]
10069be0c:     	ldr	x8, [x27, #0x70]
10069be10:     	stur	x8, [x29, #-0xc0]
10069be14:     	stp	xzr, xzr, [x27, #0x68]
10069be18:     	str	xzr, [x27, #0x60]
10069be1c:     	mov	w1, #0x53               ; =83
10069be20:     	b	0x10069c450 <_impl_backend$services$canvas_collaboration$discussions$$$function__6_command+0x30dc>
10069be24:     	adrp	x0, 0x102599000 <dyld_stub_binder+0x102599000>
10069be28:     	add	x0, x0, #0x9c7
10069be2c:     	mov	x1, x20
10069be30:     	bl	0x102406f00 <_SET_CURRENT_EXCEPTION_TYPE_COMPLAINT>
10069be34:     	mov	x0, x27
10069be38:     	bl	0x100693174 <_CHECK_AND_CLEAR_STOP_ITERATION_OCCURRED>
10069be3c:     	tbz	w0, #0x0, 0x10069bf2c <_impl_backend$services$canvas_collaboration$discussions$$$function__6_command+0x2bb8>
10069be40:     	cbz	x23, 0x10069be64 <_impl_backend$services$canvas_collaboration$discussions$$$function__6_command+0x2af0>
10069be44:     	ldr	x8, [x23]
10069be48:     	subs	x8, x8, #0x1
10069be4c:     	str	x8, [x23]
10069be50:     	b.ne	0x10069be64 <_impl_backend$services$canvas_collaboration$discussions$$$function__6_command+0x2af0>
10069be54:     	ldr	x8, [x23, #0x8]
10069be58:     	ldr	x8, [x8, #0x30]
10069be5c:     	mov	x0, x23
10069be60:     	blr	x8
10069be64:     	ldr	x8, [x20]
10069be68:     	subs	x8, x8, #0x1
10069be6c:     	str	x8, [x20]
10069be70:     	b.ne	0x10069be84 <_impl_backend$services$canvas_collaboration$discussions$$$function__6_command+0x2b10>
10069be74:     	ldr	x8, [x20, #0x8]
10069be78:     	ldr	x8, [x8, #0x30]
10069be7c:     	mov	x0, x20
10069be80:     	blr	x8
10069be84:     	adrp	x24, 0x1025fc000 <__MergedGlobals.124+0x580>
10069be88:     	ldr	x20, [x24, #0x738]
10069be8c:     	bl	0x100699250 <_module_var_accessor_backend$services$canvas_collaboration$discussions$revision>
10069be90:     	cbz	x0, 0x10069c9d8 <_impl_backend$services$canvas_collaboration$discussions$$$function__6_command+0x3664>
10069be94:     	mov	x1, x0
10069be98:     	mov	w8, #0x37               ; =55
10069be9c:     	str	w8, [x22, #0x28]
10069bea0:     	ldp	x8, x9, [sp, #0x140]
10069bea4:     	stp	x9, x8, [x29, #-0xb0]
10069bea8:     	sub	x2, x29, #0xb0
10069beac:     	mov	x0, x27
10069beb0:     	bl	0x10256ac34 <_CALL_FUNCTION_WITH_ARGS2>
10069beb4:     	mov	x25, x0
10069beb8:     	cbz	x0, 0x10069bf7c <_impl_backend$services$canvas_collaboration$discussions$$$function__6_command+0x2c08>
10069bebc:     	mov	w0, #0x2                ; =2
10069bec0:     	bl	0x102592fd0 <dyld_stub_binder+0x102592fd0>
10069bec4:     	mov	x24, x0
10069bec8:     	mov	x1, x20
10069becc:     	mov	x2, x25
10069bed0:     	bl	0x102592904 <dyld_stub_binder+0x102592904>
10069bed4:     	ldr	x8, [x25]
10069bed8:     	subs	x8, x8, #0x1
10069bedc:     	str	x8, [x25]
10069bee0:     	b.ne	0x10069bef4 <_impl_backend$services$canvas_collaboration$discussions$$$function__6_command+0x2b80>
10069bee4:     	ldr	x8, [x25, #0x8]
10069bee8:     	ldr	x8, [x8, #0x30]
10069beec:     	mov	x0, x25
10069bef0:     	blr	x8
10069bef4:     	adrp	x8, 0x1025fc000 <__MergedGlobals.124+0x580>
10069bef8:     	ldr	x1, [x8, #0x7a0]
10069befc:     	mov	x0, x24
10069bf00:     	ldr	x2, [sp, #0x150]
10069bf04:     	bl	0x102592904 <dyld_stub_binder+0x102592904>
10069bf08:     	str	xzr, [sp, #0x118]
10069bf0c:     	mov	x28, #0x0               ; =0
10069bf10:     	stp	xzr, xzr, [sp, #0xe0]
10069bf14:     	mov	x25, #0x0               ; =0
10069bf18:     	stp	xzr, xzr, [sp, #0xc8]
10069bf1c:     	str	xzr, [sp, #0xd8]
10069bf20:     	mov	x20, #0x0               ; =0
10069bf24:     	mov	x26, #0x0               ; =0
10069bf28:     	b	0x1006997ec <_impl_backend$services$canvas_collaboration$discussions$$$function__6_command+0x478>
10069bf2c:     	ldr	q0, [x27, #0x60]
10069bf30:     	stur	q0, [x29, #-0xd0]
10069bf34:     	ldr	x8, [x27, #0x70]
10069bf38:     	stp	xzr, xzr, [x27, #0x68]
10069bf3c:     	stur	xzr, [x27, #0x60]
10069bf40:     	stur	x8, [x29, #-0xa0]
10069bf44:     	ldur	q0, [x29, #-0xd0]
10069bf48:     	stur	q0, [x29, #-0xb0]
10069bf4c:     	stp	xzr, xzr, [x29, #-0xc8]
10069bf50:     	stur	xzr, [x29, #-0xd0]
10069bf54:     	mov	w21, #0x35              ; =53
10069bf58:     	cbz	x23, 0x10069bf74 <_impl_backend$services$canvas_collaboration$discussions$$$function__6_command+0x2c00>
10069bf5c:     	str	x23, [sp, #0x110]
10069bf60:     	ldr	x8, [x23]
10069bf64:     	subs	x8, x8, #0x1
10069bf68:     	str	x8, [x23]
10069bf6c:     	b.ne	0x10069b7f0 <_impl_backend$services$canvas_collaboration$discussions$$$function__6_command+0x247c>
10069bf70:     	b	0x10069b7e0 <_impl_backend$services$canvas_collaboration$discussions$$$function__6_command+0x246c>
10069bf74:     	str	xzr, [sp, #0x110]
10069bf78:     	b	0x10069b7f0 <_impl_backend$services$canvas_collaboration$discussions$$$function__6_command+0x247c>
10069bf7c:     	mov	x16, #0x0               ; =0
10069bf80:     	mov	x28, #0x0               ; =0
10069bf84:     	mov	x2, #0x0                ; =0
10069bf88:     	mov	x14, #0x0               ; =0
10069bf8c:     	mov	x15, #0x0               ; =0
10069bf90:     	mov	x12, #0x0               ; =0
10069bf94:     	mov	x13, #0x0               ; =0
10069bf98:     	mov	x11, #0x0               ; =0
10069bf9c:     	mov	x10, #0x0               ; =0
10069bfa0:     	ldr	q0, [x27, #0x60]
10069bfa4:     	stur	q0, [x29, #-0xd0]
10069bfa8:     	ldr	x8, [x27, #0x70]
10069bfac:     	stur	x8, [x29, #-0xc0]
10069bfb0:     	stp	xzr, xzr, [x27, #0x68]
10069bfb4:     	stur	xzr, [x27, #0x60]
10069bfb8:     	mov	w1, #0x37               ; =55
10069bfbc:     	str	x23, [sp, #0x110]
10069bfc0:     	b	0x100699900 <_impl_backend$services$canvas_collaboration$discussions$$$function__6_command+0x58c>
10069bfc4:     	ldr	x8, [x21]
10069bfc8:     	subs	x8, x8, #0x1
10069bfcc:     	str	x8, [x21]
10069bfd0:     	b.ne	0x10069bfe4 <_impl_backend$services$canvas_collaboration$discussions$$$function__6_command+0x2c70>
10069bfd4:     	ldr	x8, [x21, #0x8]
10069bfd8:     	ldr	x8, [x8, #0x30]
10069bfdc:     	mov	x0, x21
10069bfe0:     	blr	x8
10069bfe4:     	adrp	x1, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
10069bfe8:     	ldr	x1, [x1, #0x2c0]
10069bfec:     	ldr	x0, [sp, #0xe0]
10069bff0:     	bl	0x102592cc4 <dyld_stub_binder+0x102592cc4>
10069bff4:     	cmn	w0, #0x1
10069bff8:     	b.eq	0x10069c0f8 <_impl_backend$services$canvas_collaboration$discussions$$$function__6_command+0x2d84>
10069bffc:     	cmp	w0, #0x0
10069c000:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
10069c004:     	ldr	x8, [x8, #0x3a0]
10069c008:     	csel	x21, x28, x8, eq
10069c00c:     	mov	x0, x21
10069c010:     	bl	0x100694c88 <_CHECK_IF_TRUE>
10069c014:     	cmp	w0, #0x1
10069c018:     	b.eq	0x10069c464 <_impl_backend$services$canvas_collaboration$discussions$$$function__6_command+0x30f0>
10069c01c:     	cmn	w0, #0x1
10069c020:     	b.eq	0x10069c0f8 <_impl_backend$services$canvas_collaboration$discussions$$$function__6_command+0x2d84>
10069c024:     	ldr	x8, [x21]
10069c028:     	add	x8, x8, #0x1
10069c02c:     	str	x8, [x21]
10069c030:     	adrp	x9, 0x1025fc000 <__MergedGlobals.124+0x580>
10069c034:     	add	x9, x9, #0x780
10069c038:     	ldr	x8, [x9]
10069c03c:     	ldr	x9, [x9, #0x60]
10069c040:     	mov	w10, #0x3d              ; =61
10069c044:     	str	w10, [x22, #0x28]
10069c048:     	stp	x21, x8, [x29, #-0xb0]
10069c04c:     	stur	x9, [x29, #-0xa0]
10069c050:     	sub	x2, x29, #0xb0
10069c054:     	mov	x0, x27
10069c058:     	mov	x1, x20
10069c05c:     	bl	0x10256b2c0 <_CALL_FUNCTION_WITH_ARGS3>
10069c060:     	mov	x20, x0
10069c064:     	ldr	x8, [x21]
10069c068:     	subs	x8, x8, #0x1
10069c06c:     	str	x8, [x21]
10069c070:     	b.ne	0x10069c084 <_impl_backend$services$canvas_collaboration$discussions$$$function__6_command+0x2d10>
10069c074:     	ldr	x8, [x21, #0x8]
10069c078:     	ldr	x8, [x8, #0x30]
10069c07c:     	mov	x0, x21
10069c080:     	blr	x8
10069c084:     	cbz	x20, 0x10069c0f8 <_impl_backend$services$canvas_collaboration$discussions$$$function__6_command+0x2d84>
10069c088:     	ldr	x8, [x20]
10069c08c:     	subs	x8, x8, #0x1
10069c090:     	str	x8, [x20]
10069c094:     	b.ne	0x10069c0a8 <_impl_backend$services$canvas_collaboration$discussions$$$function__6_command+0x2d34>
10069c098:     	ldr	x8, [x20, #0x8]
10069c09c:     	ldr	x8, [x8, #0x30]
10069c0a0:     	mov	x0, x20
10069c0a4:     	blr	x8
10069c0a8:     	bl	0x10069ea68 <_module_var_accessor_backend$services$canvas_collaboration$discussions$require>
10069c0ac:     	cbz	x0, 0x10069d1d4 <_impl_backend$services$canvas_collaboration$discussions$$$function__6_command+0x3e60>
10069c0b0:     	mov	x20, x0
10069c0b4:     	adrp	x1, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
10069c0b8:     	ldr	x1, [x1, #0x230]
10069c0bc:     	mov	x0, x24
10069c0c0:     	bl	0x102592cc4 <dyld_stub_binder+0x102592cc4>
10069c0c4:     	cmn	w0, #0x1
10069c0c8:     	b.eq	0x10069ccb0 <_impl_backend$services$canvas_collaboration$discussions$$$function__6_command+0x393c>
10069c0cc:     	cmp	w0, #0x0
10069c0d0:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
10069c0d4:     	ldr	x8, [x8, #0x3a0]
10069c0d8:     	csel	x21, x28, x8, eq
10069c0dc:     	mov	x0, x21
10069c0e0:     	bl	0x100694c88 <_CHECK_IF_TRUE>
10069c0e4:     	cmp	w0, #0x1
10069c0e8:     	b.eq	0x10069c56c <_impl_backend$services$canvas_collaboration$discussions$$$function__6_command+0x31f8>
10069c0ec:     	cmn	w0, #0x1
10069c0f0:     	b.eq	0x10069ccb0 <_impl_backend$services$canvas_collaboration$discussions$$$function__6_command+0x393c>
10069c0f4:     	b	0x10069c5cc <_impl_backend$services$canvas_collaboration$discussions$$$function__6_command+0x3258>
10069c0f8:     	mov	x16, #0x0               ; =0
10069c0fc:     	mov	x28, #0x0               ; =0
10069c100:     	mov	x2, #0x0                ; =0
10069c104:     	mov	x25, #0x0               ; =0
10069c108:     	mov	x14, #0x0               ; =0
10069c10c:     	str	xzr, [sp, #0x110]
10069c110:     	str	xzr, [sp, #0x150]
10069c114:     	ldr	q0, [x27, #0x60]
10069c118:     	stur	q0, [x29, #-0xd0]
10069c11c:     	ldr	x8, [x27, #0x70]
10069c120:     	stur	x8, [x29, #-0xc0]
10069c124:     	stp	xzr, xzr, [x27, #0x68]
10069c128:     	str	xzr, [x27, #0x60]
10069c12c:     	mov	w1, #0x3d               ; =61
10069c130:     	mov	x15, x24
10069c134:     	ldr	x0, [sp, #0x158]
10069c138:     	ldr	x9, [sp, #0xf8]
10069c13c:     	ldp	x11, x10, [sp, #0xb8]
10069c140:     	ldp	x13, x12, [sp, #0xd8]
10069c144:     	b	0x100699978 <_impl_backend$services$canvas_collaboration$discussions$$$function__6_command+0x604>
10069c148:     	adrp	x8, 0x1025fc000 <__MergedGlobals.124+0x580>
10069c14c:     	ldr	x2, [x8, #0x660]
10069c150:     	sub	x1, x29, #0xd0
10069c154:     	mov	x0, x27
10069c158:     	bl	0x10256ea78 <_RAISE_CURRENT_EXCEPTION_NAME_ERROR>
10069c15c:     	b	0x10069b7b0 <_impl_backend$services$canvas_collaboration$discussions$$$function__6_command+0x243c>
10069c160:     	ldr	x8, [x23]
10069c164:     	subs	x8, x8, #0x1
10069c168:     	str	x8, [x23]
10069c16c:     	b.ne	0x10069c180 <_impl_backend$services$canvas_collaboration$discussions$$$function__6_command+0x2e0c>
10069c170:     	ldr	x8, [x23, #0x8]
10069c174:     	ldr	x8, [x8, #0x30]
10069c178:     	mov	x0, x23
10069c17c:     	blr	x8
10069c180:     	adrp	x8, 0x1025fc000 <__MergedGlobals.124+0x580>
10069c184:     	ldr	x2, [x8, #0x8e8]
10069c188:     	mov	x0, x27
10069c18c:     	ldr	x1, [sp, #0x130]
10069c190:     	bl	0x100694a20 <_LOOKUP_SUBSCRIPT>
10069c194:     	cbz	x0, 0x10069c410 <_impl_backend$services$canvas_collaboration$discussions$$$function__6_command+0x309c>
10069c198:     	mov	x23, x0
10069c19c:     	adrp	x8, 0x1025fc000 <__MergedGlobals.124+0x580>
10069c1a0:     	ldr	x0, [x8, #0x8f0]
10069c1a4:     	mov	x1, x23
10069c1a8:     	bl	0x102592d9c <dyld_stub_binder+0x102592d9c>
10069c1ac:     	mov	x26, x0
10069c1b0:     	ldr	x8, [x23]
10069c1b4:     	subs	x8, x8, #0x1
10069c1b8:     	str	x8, [x23]
10069c1bc:     	b.ne	0x10069c1d0 <_impl_backend$services$canvas_collaboration$discussions$$$function__6_command+0x2e5c>
10069c1c0:     	ldr	x8, [x23, #0x8]
10069c1c4:     	ldr	x8, [x8, #0x30]
10069c1c8:     	mov	x0, x23
10069c1cc:     	blr	x8
10069c1d0:     	cmn	w26, #0x1
10069c1d4:     	b.eq	0x10069c410 <_impl_backend$services$canvas_collaboration$discussions$$$function__6_command+0x309c>
10069c1d8:     	cmp	w26, #0x1
10069c1dc:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
10069c1e0:     	ldr	x8, [x8, #0x3a0]
10069c1e4:     	csel	x23, x8, x28, eq
10069c1e8:     	ldr	x8, [x23]
10069c1ec:     	add	x8, x8, #0x1
10069c1f0:     	str	x8, [x23]
10069c1f4:     	adrp	x8, 0x1025fc000 <__MergedGlobals.124+0x580>
10069c1f8:     	add	x8, x8, #0x8f8
10069c1fc:     	ldr	x9, [x8, #0x10]
10069c200:     	mov	w10, #0x54              ; =84
10069c204:     	str	w10, [x22, #0x28]
10069c208:     	stur	x23, [x29, #-0xb0]
10069c20c:     	ldr	q0, [x8]
10069c210:     	stur	q0, [x29, #-0xa8]
10069c214:     	stur	x9, [x29, #-0x98]
10069c218:     	sub	x2, x29, #0xb0
10069c21c:     	mov	x0, x27
10069c220:     	mov	x1, x21
10069c224:     	bl	0x10256cfac <_CALL_FUNCTION_WITH_ARGS4>
10069c228:     	mov	x21, x0
10069c22c:     	ldr	x8, [x23]
10069c230:     	subs	x8, x8, #0x1
10069c234:     	str	x8, [x23]
10069c238:     	b.ne	0x10069c24c <_impl_backend$services$canvas_collaboration$discussions$$$function__6_command+0x2ed8>
10069c23c:     	ldr	x8, [x23, #0x8]
10069c240:     	ldr	x8, [x8, #0x30]
10069c244:     	mov	x0, x23
10069c248:     	blr	x8
10069c24c:     	cbz	x21, 0x10069c410 <_impl_backend$services$canvas_collaboration$discussions$$$function__6_command+0x309c>
10069c250:     	ldr	x8, [x21]
10069c254:     	subs	x8, x8, #0x1
10069c258:     	str	x8, [x21]
10069c25c:     	b.ne	0x10069c270 <_impl_backend$services$canvas_collaboration$discussions$$$function__6_command+0x2efc>
10069c260:     	ldr	x8, [x21, #0x8]
10069c264:     	ldr	x8, [x8, #0x30]
10069c268:     	mov	x0, x21
10069c26c:     	blr	x8
10069c270:     	adrp	x8, 0x1025d0000 <_Nuitka_Loader_Type+0x30>
10069c274:     	add	x8, x8, #0xf78
10069c278:     	ldr	x2, [x8, #0x160]
10069c27c:     	mov	x0, x27
10069c280:     	ldr	x1, [sp, #0xf0]
10069c284:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
10069c288:     	cbz	x0, 0x10069c808 <_impl_backend$services$canvas_collaboration$discussions$$$function__6_command+0x3494>
10069c28c:     	mov	x21, x0
10069c290:     	mov	w8, #0x55               ; =85
10069c294:     	str	w8, [x22, #0x28]
10069c298:     	adrp	x8, 0x1025fc000 <__MergedGlobals.124+0x580>
10069c29c:     	ldr	x2, [x8, #0x910]
10069c2a0:     	mov	x0, x27
10069c2a4:     	mov	x1, x21
10069c2a8:     	bl	0x10257083c <_CALL_FUNCTION_WITH_POS_ARGS1>
10069c2ac:     	str	x0, [sp, #0x118]
10069c2b0:     	ldr	x8, [x21]
10069c2b4:     	subs	x8, x8, #0x1
10069c2b8:     	str	x8, [x21]
10069c2bc:     	b.ne	0x10069c2d0 <_impl_backend$services$canvas_collaboration$discussions$$$function__6_command+0x2f5c>
10069c2c0:     	ldr	x8, [x21, #0x8]
10069c2c4:     	ldr	x8, [x8, #0x30]
10069c2c8:     	mov	x0, x21
10069c2cc:     	blr	x8
10069c2d0:     	ldr	x8, [sp, #0x118]
10069c2d4:     	cbz	x8, 0x10069c808 <_impl_backend$services$canvas_collaboration$discussions$$$function__6_command+0x3494>
10069c2d8:     	bl	0x10069ea68 <_module_var_accessor_backend$services$canvas_collaboration$discussions$require>
10069c2dc:     	cbz	x0, 0x10069d6ec <_impl_backend$services$canvas_collaboration$discussions$$$function__6_command+0x4378>
10069c2e0:     	mov	x21, x0
10069c2e4:     	adrp	x1, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
10069c2e8:     	ldr	x1, [x1, #0x38]
10069c2ec:     	ldr	x0, [sp, #0x118]
10069c2f0:     	bl	0x102592cc4 <dyld_stub_binder+0x102592cc4>
10069c2f4:     	cmn	w0, #0x1
10069c2f8:     	b.eq	0x10069c8f0 <_impl_backend$services$canvas_collaboration$discussions$$$function__6_command+0x357c>
10069c2fc:     	cmp	w0, #0x0
10069c300:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
10069c304:     	ldr	x8, [x8, #0x3a0]
10069c308:     	csel	x8, x28, x8, eq
10069c30c:     	adrp	x10, 0x1025fc000 <__MergedGlobals.124+0x580>
10069c310:     	add	x10, x10, #0x780
10069c314:     	ldr	x9, [x10]
10069c318:     	ldr	x10, [x10, #0x198]
10069c31c:     	mov	w11, #0x56              ; =86
10069c320:     	str	w11, [x22, #0x28]
10069c324:     	stp	x8, x9, [x29, #-0xb0]
10069c328:     	stur	x10, [x29, #-0xa0]
10069c32c:     	sub	x2, x29, #0xb0
10069c330:     	mov	x0, x27
10069c334:     	mov	x1, x21
10069c338:     	bl	0x10256b2c0 <_CALL_FUNCTION_WITH_ARGS3>
10069c33c:     	cbz	x0, 0x10069c8f0 <_impl_backend$services$canvas_collaboration$discussions$$$function__6_command+0x357c>
10069c340:     	ldr	x8, [x0]
10069c344:     	subs	x8, x8, #0x1
10069c348:     	str	x8, [x0]
10069c34c:     	b.ne	0x10069c35c <_impl_backend$services$canvas_collaboration$discussions$$$function__6_command+0x2fe8>
10069c350:     	ldr	x8, [x0, #0x8]
10069c354:     	ldr	x8, [x8, #0x30]
10069c358:     	blr	x8
10069c35c:     	adrp	x8, 0x1025fc000 <__MergedGlobals.124+0x580>
10069c360:     	ldr	x2, [x8, #0x858]
10069c364:     	mov	x0, x27
10069c368:     	ldr	x1, [sp, #0xe8]
10069c36c:     	bl	0x100694a20 <_LOOKUP_SUBSCRIPT>
10069c370:     	cbz	x0, 0x10069c3d0 <_impl_backend$services$canvas_collaboration$discussions$$$function__6_command+0x305c>
10069c374:     	mov	x21, x0
10069c378:     	bl	0x100694c88 <_CHECK_IF_TRUE>
10069c37c:     	mov	x23, x0
10069c380:     	ldr	x8, [x21]
10069c384:     	subs	x8, x8, #0x1
10069c388:     	str	x8, [x21]
10069c38c:     	b.ne	0x10069c3a0 <_impl_backend$services$canvas_collaboration$discussions$$$function__6_command+0x302c>
10069c390:     	ldr	x8, [x21, #0x8]
10069c394:     	ldr	x8, [x8, #0x30]
10069c398:     	mov	x0, x21
10069c39c:     	blr	x8
10069c3a0:     	cmn	w23, #0x1
10069c3a4:     	b.eq	0x10069c3d0 <_impl_backend$services$canvas_collaboration$discussions$$$function__6_command+0x305c>
10069c3a8:     	cmp	w23, #0x0
10069c3ac:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
10069c3b0:     	ldr	x8, [x8, #0x3a0]
10069c3b4:     	csel	x0, x28, x8, eq
10069c3b8:     	ldr	x1, [sp, #0x118]
10069c3bc:     	bl	0x1025898b4 <_RICH_COMPARE_NE_NBOOL_OBJECT_OBJECT>
10069c3c0:     	cmp	w0, #0x1
10069c3c4:     	b.eq	0x10069ccec <_impl_backend$services$canvas_collaboration$discussions$$$function__6_command+0x3978>
10069c3c8:     	cmn	w0, #0x1
10069c3cc:     	b.ne	0x10069ce64 <_impl_backend$services$canvas_collaboration$discussions$$$function__6_command+0x3af0>
10069c3d0:     	mov	x28, #0x0               ; =0
10069c3d4:     	mov	x25, #0x0               ; =0
10069c3d8:     	mov	x14, #0x0               ; =0
10069c3dc:     	mov	x15, #0x0               ; =0
10069c3e0:     	mov	x12, #0x0               ; =0
10069c3e4:     	mov	x13, #0x0               ; =0
10069c3e8:     	str	xzr, [sp, #0x110]
10069c3ec:     	str	xzr, [sp, #0x150]
10069c3f0:     	ldr	q0, [x27, #0x60]
10069c3f4:     	stur	q0, [x29, #-0xd0]
10069c3f8:     	ldr	x8, [x27, #0x70]
10069c3fc:     	stur	x8, [x29, #-0xc0]
10069c400:     	stp	xzr, xzr, [x27, #0x68]
10069c404:     	str	xzr, [x27, #0x60]
10069c408:     	mov	w1, #0x57               ; =87
10069c40c:     	b	0x10069c92c <_impl_backend$services$canvas_collaboration$discussions$$$function__6_command+0x35b8>
10069c410:     	mov	x16, #0x0               ; =0
10069c414:     	mov	x28, #0x0               ; =0
10069c418:     	mov	x25, #0x0               ; =0
10069c41c:     	mov	x14, #0x0               ; =0
10069c420:     	mov	x15, #0x0               ; =0
10069c424:     	mov	x12, #0x0               ; =0
10069c428:     	mov	x13, #0x0               ; =0
10069c42c:     	str	xzr, [sp, #0x110]
10069c430:     	str	xzr, [sp, #0x150]
10069c434:     	ldr	q0, [x27, #0x60]
10069c438:     	stur	q0, [x29, #-0xd0]
10069c43c:     	ldr	x8, [x27, #0x70]
10069c440:     	stur	x8, [x29, #-0xc0]
10069c444:     	stp	xzr, xzr, [x27, #0x68]
10069c448:     	str	xzr, [x27, #0x60]
10069c44c:     	mov	w1, #0x54               ; =84
10069c450:     	ldr	x0, [sp, #0x158]
10069c454:     	ldr	x9, [sp, #0xf8]
10069c458:     	ldp	x11, x10, [sp, #0xb8]
10069c45c:     	ldr	x2, [sp, #0xe8]
10069c460:     	b	0x100699978 <_impl_backend$services$canvas_collaboration$discussions$$$function__6_command+0x604>
10069c464:     	adrp	x8, 0x1025fc000 <__MergedGlobals.124+0x580>
10069c468:     	ldr	x2, [x8, #0x7d8]
10069c46c:     	mov	x0, x27
10069c470:     	ldr	x1, [sp, #0xe0]
10069c474:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
10069c478:     	cbz	x0, 0x10069c7b0 <_impl_backend$services$canvas_collaboration$discussions$$$function__6_command+0x343c>
10069c47c:     	mov	x23, x0
10069c480:     	mov	w8, #0x3d               ; =61
10069c484:     	str	w8, [x22, #0x28]
10069c488:     	mov	x0, x27
10069c48c:     	mov	x1, x23
10069c490:     	bl	0x102569fa0 <_CALL_FUNCTION_NO_ARGS>
10069c494:     	mov	x21, x0
10069c498:     	ldr	x8, [x23]
10069c49c:     	subs	x8, x8, #0x1
10069c4a0:     	str	x8, [x23]
10069c4a4:     	b.ne	0x10069c4b8 <_impl_backend$services$canvas_collaboration$discussions$$$function__6_command+0x3144>
10069c4a8:     	ldr	x8, [x23, #0x8]
10069c4ac:     	ldr	x8, [x8, #0x30]
10069c4b0:     	mov	x0, x23
10069c4b4:     	blr	x8
10069c4b8:     	cbz	x21, 0x10069c7b0 <_impl_backend$services$canvas_collaboration$discussions$$$function__6_command+0x343c>
10069c4bc:     	mov	x0, x27
10069c4c0:     	mov	x1, x21
10069c4c4:     	bl	0x10256fa2c <_BUILTIN_LEN>
10069c4c8:     	mov	x23, x0
10069c4cc:     	ldr	x8, [x21]
10069c4d0:     	subs	x8, x8, #0x1
10069c4d4:     	str	x8, [x21]
10069c4d8:     	b.ne	0x10069c4ec <_impl_backend$services$canvas_collaboration$discussions$$$function__6_command+0x3178>
10069c4dc:     	ldr	x8, [x21, #0x8]
10069c4e0:     	ldr	x8, [x8, #0x30]
10069c4e4:     	mov	x0, x21
10069c4e8:     	blr	x8
10069c4ec:     	cbz	x23, 0x10069c7b0 <_impl_backend$services$canvas_collaboration$discussions$$$function__6_command+0x343c>
10069c4f0:     	mov	x0, x23
10069c4f4:     	mov	x1, #0x0                ; =0
10069c4f8:     	bl	0x10243c5dc <_RICH_COMPARE_GT_CBOOL_LONG_DIGIT>
10069c4fc:     	cmp	w0, #0x0
10069c500:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
10069c504:     	ldr	x8, [x8, #0x3a0]
10069c508:     	csel	x21, x8, x28, ne
10069c50c:     	mov	x0, x21
10069c510:     	bl	0x100694c88 <_CHECK_IF_TRUE>
10069c514:     	cmn	w0, #0x1
10069c518:     	b.eq	0x10069c98c <_impl_backend$services$canvas_collaboration$discussions$$$function__6_command+0x3618>
10069c51c:     	cbz	w0, 0x10069c53c <_impl_backend$services$canvas_collaboration$discussions$$$function__6_command+0x31c8>
10069c520:     	mov	x0, x23
10069c524:     	mov	w1, #0x7d0              ; =2000
10069c528:     	bl	0x102435768 <_RICH_COMPARE_LE_CBOOL_LONG_DIGIT>
10069c52c:     	cmp	w0, #0x0
10069c530:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
10069c534:     	ldr	x8, [x8, #0x3a0]
10069c538:     	csel	x21, x8, x28, ne
10069c53c:     	ldr	x8, [x21]
10069c540:     	add	x8, x8, #0x1
10069c544:     	str	x8, [x21]
10069c548:     	ldr	x8, [x23]
10069c54c:     	subs	x8, x8, #0x1
10069c550:     	str	x8, [x23]
10069c554:     	b.ne	0x10069c030 <_impl_backend$services$canvas_collaboration$discussions$$$function__6_command+0x2cbc>
10069c558:     	ldr	x8, [x23, #0x8]
10069c55c:     	ldr	x8, [x8, #0x30]
10069c560:     	mov	x0, x23
10069c564:     	blr	x8
10069c568:     	b	0x10069c030 <_impl_backend$services$canvas_collaboration$discussions$$$function__6_command+0x2cbc>
10069c56c:     	mov	x0, x27
10069c570:     	mov	x1, x24
10069c574:     	bl	0x10256fa2c <_BUILTIN_LEN>
10069c578:     	cbz	x0, 0x10069ccb0 <_impl_backend$services$canvas_collaboration$discussions$$$function__6_command+0x393c>
10069c57c:     	mov	x21, x0
10069c580:     	mov	w1, #0x14               ; =20
10069c584:     	bl	0x102435768 <_RICH_COMPARE_LE_CBOOL_LONG_DIGIT>
10069c588:     	mov	x23, x0
10069c58c:     	ldr	x8, [x21]
10069c590:     	subs	x8, x8, #0x1
10069c594:     	str	x8, [x21]
10069c598:     	b.ne	0x10069c5ac <_impl_backend$services$canvas_collaboration$discussions$$$function__6_command+0x3238>
10069c59c:     	ldr	x8, [x21, #0x8]
10069c5a0:     	ldr	x8, [x8, #0x30]
10069c5a4:     	mov	x0, x21
10069c5a8:     	blr	x8
10069c5ac:     	cmp	w23, #0x0
10069c5b0:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
10069c5b4:     	ldr	x8, [x8, #0x3a0]
10069c5b8:     	csel	x21, x8, x28, ne
10069c5bc:     	mov	x0, x21
10069c5c0:     	bl	0x100694c88 <_CHECK_IF_TRUE>
10069c5c4:     	cmp	w0, #0x1
10069c5c8:     	b.eq	0x10069cc38 <_impl_backend$services$canvas_collaboration$discussions$$$function__6_command+0x38c4>
10069c5cc:     	ldr	x8, [x21]
10069c5d0:     	add	x8, x8, #0x1
10069c5d4:     	str	x8, [x21]
10069c5d8:     	adrp	x9, 0x1025fc000 <__MergedGlobals.124+0x580>
10069c5dc:     	add	x9, x9, #0x780
10069c5e0:     	ldr	x8, [x9]
10069c5e4:     	ldr	x9, [x9, #0x68]
10069c5e8:     	mov	w10, #0x3e              ; =62
10069c5ec:     	str	w10, [x22, #0x28]
10069c5f0:     	stp	x21, x8, [x29, #-0xb0]
10069c5f4:     	stur	x9, [x29, #-0xa0]
10069c5f8:     	sub	x2, x29, #0xb0
10069c5fc:     	mov	x0, x27
10069c600:     	mov	x1, x20
10069c604:     	bl	0x10256b2c0 <_CALL_FUNCTION_WITH_ARGS3>
10069c608:     	mov	x20, x0
10069c60c:     	ldr	x8, [x21]
10069c610:     	subs	x8, x8, #0x1
10069c614:     	str	x8, [x21]
10069c618:     	b.ne	0x10069c62c <_impl_backend$services$canvas_collaboration$discussions$$$function__6_command+0x32b8>
10069c61c:     	ldr	x8, [x21, #0x8]
10069c620:     	ldr	x8, [x8, #0x30]
10069c624:     	mov	x0, x21
10069c628:     	blr	x8
10069c62c:     	cbz	x20, 0x10069ccb0 <_impl_backend$services$canvas_collaboration$discussions$$$function__6_command+0x393c>
10069c630:     	ldr	x8, [x20]
10069c634:     	subs	x8, x8, #0x1
10069c638:     	str	x8, [x20]
10069c63c:     	b.ne	0x10069c650 <_impl_backend$services$canvas_collaboration$discussions$$$function__6_command+0x32dc>
10069c640:     	ldr	x8, [x20, #0x8]
10069c644:     	ldr	x8, [x8, #0x30]
10069c648:     	mov	x0, x20
10069c64c:     	blr	x8
10069c650:     	adrp	x8, 0x1025fc000 <__MergedGlobals.124+0x580>
10069c654:     	ldr	x0, [x8, #0x7f0]
10069c658:     	bl	0x10069ece4 <_LOOKUP_BUILTIN>
10069c65c:     	mov	x21, x0
10069c660:     	mov	x0, x24
10069c664:     	bl	0x102592da8 <dyld_stub_binder+0x102592da8>
10069c668:     	cbz	x0, 0x10069c8b4 <_impl_backend$services$canvas_collaboration$discussions$$$function__6_command+0x3540>
10069c66c:     	mov	x20, x0
10069c670:     	mov	w8, #0x3f               ; =63
10069c674:     	str	w8, [x22, #0x28]
10069c678:     	mov	x0, x27
10069c67c:     	mov	x1, x21
10069c680:     	mov	x2, x20
10069c684:     	bl	0x10256a528 <_CALL_FUNCTION_WITH_SINGLE_ARG>
10069c688:     	str	x0, [sp, #0xd0]
10069c68c:     	ldr	x8, [x20]
10069c690:     	subs	x8, x8, #0x1
10069c694:     	str	x8, [x20]
10069c698:     	b.ne	0x10069c6ac <_impl_backend$services$canvas_collaboration$discussions$$$function__6_command+0x3338>
10069c69c:     	ldr	x8, [x20, #0x8]
10069c6a0:     	ldr	x8, [x8, #0x30]
10069c6a4:     	mov	x0, x20
10069c6a8:     	blr	x8
10069c6ac:     	ldr	x8, [sp, #0xd0]
10069c6b0:     	cbz	x8, 0x10069c8b4 <_impl_backend$services$canvas_collaboration$discussions$$$function__6_command+0x3540>
10069c6b4:     	ldr	x8, [x24]
10069c6b8:     	subs	x8, x8, #0x1
10069c6bc:     	str	x8, [x24]
10069c6c0:     	b.ne	0x10069c6d4 <_impl_backend$services$canvas_collaboration$discussions$$$function__6_command+0x3360>
10069c6c4:     	ldr	x8, [x24, #0x8]
10069c6c8:     	ldr	x8, [x8, #0x30]
10069c6cc:     	mov	x0, x24
10069c6d0:     	blr	x8
10069c6d4:     	adrp	x8, 0x1025d0000 <_Nuitka_Loader_Type+0x30>
10069c6d8:     	add	x8, x8, #0xf78
10069c6dc:     	ldr	x2, [x8, #0x160]
10069c6e0:     	mov	x0, x27
10069c6e4:     	ldr	x1, [sp, #0xf0]
10069c6e8:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
10069c6ec:     	cbz	x0, 0x10069c93c <_impl_backend$services$canvas_collaboration$discussions$$$function__6_command+0x35c8>
10069c6f0:     	mov	x20, x0
10069c6f4:     	mov	w8, #0x40               ; =64
10069c6f8:     	str	w8, [x22, #0x28]
10069c6fc:     	adrp	x8, 0x1025fc000 <__MergedGlobals.124+0x580>
10069c700:     	ldr	x2, [x8, #0x7f8]
10069c704:     	mov	x0, x27
10069c708:     	mov	x1, x20
10069c70c:     	bl	0x10257083c <_CALL_FUNCTION_WITH_POS_ARGS1>
10069c710:     	str	x0, [sp, #0xc8]
10069c714:     	ldr	x8, [x20]
10069c718:     	subs	x8, x8, #0x1
10069c71c:     	str	x8, [x20]
10069c720:     	b.ne	0x10069c734 <_impl_backend$services$canvas_collaboration$discussions$$$function__6_command+0x33c0>
10069c724:     	ldr	x8, [x20, #0x8]
10069c728:     	ldr	x8, [x8, #0x30]
10069c72c:     	mov	x0, x20
10069c730:     	blr	x8
10069c734:     	ldr	x8, [sp, #0xc8]
10069c738:     	cbz	x8, 0x10069c93c <_impl_backend$services$canvas_collaboration$discussions$$$function__6_command+0x35c8>
10069c73c:     	ldr	x0, [sp, #0xc8]
10069c740:     	bl	0x100694c88 <_CHECK_IF_TRUE>
10069c744:     	cmp	w0, #0x1
10069c748:     	b.eq	0x10069ca4c <_impl_backend$services$canvas_collaboration$discussions$$$function__6_command+0x36d8>
10069c74c:     	cmn	w0, #0x1
10069c750:     	b.ne	0x10069ca14 <_impl_backend$services$canvas_collaboration$discussions$$$function__6_command+0x36a0>
10069c754:     	ldr	q0, [x27, #0x60]
10069c758:     	stur	q0, [x29, #-0xd0]
10069c75c:     	ldr	x8, [x27, #0x70]
10069c760:     	stur	x8, [x29, #-0xc0]
10069c764:     	stp	xzr, xzr, [x27, #0x68]
10069c768:     	str	xzr, [x27, #0x60]
10069c76c:     	ldr	x9, [sp, #0xc8]
10069c770:     	ldr	x8, [x9]
10069c774:     	subs	x8, x8, #0x1
10069c778:     	str	x8, [x9]
10069c77c:     	b.ne	0x10069c790 <_impl_backend$services$canvas_collaboration$discussions$$$function__6_command+0x341c>
10069c780:     	ldr	x0, [sp, #0xc8]
10069c784:     	ldr	x8, [x0, #0x8]
10069c788:     	ldr	x8, [x8, #0x30]
10069c78c:     	blr	x8
10069c790:     	mov	x16, #0x0               ; =0
10069c794:     	mov	x28, #0x0               ; =0
10069c798:     	mov	x2, #0x0                ; =0
10069c79c:     	mov	x25, #0x0               ; =0
10069c7a0:     	mov	x14, #0x0               ; =0
10069c7a4:     	str	xzr, [sp, #0x110]
10069c7a8:     	str	xzr, [sp, #0x150]
10069c7ac:     	b	0x10069c970 <_impl_backend$services$canvas_collaboration$discussions$$$function__6_command+0x35fc>
10069c7b0:     	mov	x8, x27
10069c7b4:     	ldr	x11, [x8, #0x60]!
10069c7b8:     	ldp	x9, x10, [x27, #0x68]
10069c7bc:     	stp	x11, x9, [x29, #-0xd0]
10069c7c0:     	stur	x10, [x29, #-0xc0]
10069c7c4:     	stp	xzr, xzr, [x8, #0x8]
10069c7c8:     	str	xzr, [x8]
10069c7cc:     	stur	x10, [x29, #-0xa0]
10069c7d0:     	ldur	q0, [x29, #-0xd0]
10069c7d4:     	stur	q0, [x29, #-0xb0]
10069c7d8:     	mov	x16, #0x0               ; =0
10069c7dc:     	mov	x28, #0x0               ; =0
10069c7e0:     	mov	x2, #0x0                ; =0
10069c7e4:     	mov	x25, #0x0               ; =0
10069c7e8:     	mov	x14, #0x0               ; =0
10069c7ec:     	str	xzr, [sp, #0x110]
10069c7f0:     	str	xzr, [sp, #0x150]
10069c7f4:     	ldur	q0, [x29, #-0xb0]
10069c7f8:     	stur	q0, [x29, #-0xd0]
10069c7fc:     	ldur	x8, [x29, #-0xa0]
10069c800:     	stur	x8, [x29, #-0xc0]
10069c804:     	b	0x10069c12c <_impl_backend$services$canvas_collaboration$discussions$$$function__6_command+0x2db8>
10069c808:     	mov	x16, #0x0               ; =0
10069c80c:     	mov	x28, #0x0               ; =0
10069c810:     	mov	x25, #0x0               ; =0
10069c814:     	mov	x14, #0x0               ; =0
10069c818:     	mov	x15, #0x0               ; =0
10069c81c:     	mov	x12, #0x0               ; =0
10069c820:     	mov	x13, #0x0               ; =0
10069c824:     	str	xzr, [sp, #0x110]
10069c828:     	str	xzr, [sp, #0x150]
10069c82c:     	ldr	q0, [x27, #0x60]
10069c830:     	stur	q0, [x29, #-0xd0]
10069c834:     	ldr	x8, [x27, #0x70]
10069c838:     	stur	x8, [x29, #-0xc0]
10069c83c:     	stp	xzr, xzr, [x27, #0x68]
10069c840:     	str	xzr, [x27, #0x60]
10069c844:     	mov	w1, #0x55               ; =85
10069c848:     	b	0x10069c450 <_impl_backend$services$canvas_collaboration$discussions$$$function__6_command+0x30dc>
10069c84c:     	ldr	x2, [x23, #0x738]
10069c850:     	sub	x1, x29, #0xd0
10069c854:     	mov	x0, x27
10069c858:     	bl	0x10256ea78 <_RAISE_CURRENT_EXCEPTION_NAME_ERROR>
10069c85c:     	str	xzr, [sp, #0x110]
10069c860:     	str	xzr, [sp, #0x150]
10069c864:     	b	0x10069b8d4 <_impl_backend$services$canvas_collaboration$discussions$$$function__6_command+0x2560>
10069c868:     	adrp	x8, 0x1025fc000 <__MergedGlobals.124+0x580>
10069c86c:     	ldr	x2, [x8, #0x770]
10069c870:     	b	0x10069c87c <_impl_backend$services$canvas_collaboration$discussions$$$function__6_command+0x3508>
10069c874:     	adrp	x8, 0x1025fc000 <__MergedGlobals.124+0x580>
10069c878:     	ldr	x2, [x8, #0x778]
10069c87c:     	sub	x1, x29, #0xd0
10069c880:     	mov	x0, x27
10069c884:     	bl	0x10256ea78 <_RAISE_CURRENT_EXCEPTION_NAME_ERROR>
10069c888:     	mov	x16, #0x0               ; =0
10069c88c:     	mov	x28, #0x0               ; =0
10069c890:     	mov	x2, #0x0                ; =0
10069c894:     	mov	x25, #0x0               ; =0
10069c898:     	mov	x14, #0x0               ; =0
10069c89c:     	mov	x15, #0x0               ; =0
10069c8a0:     	mov	x12, #0x0               ; =0
10069c8a4:     	mov	x13, #0x0               ; =0
10069c8a8:     	str	xzr, [sp, #0x110]
10069c8ac:     	str	xzr, [sp, #0x150]
10069c8b0:     	b	0x10069b3a4 <_impl_backend$services$canvas_collaboration$discussions$$$function__6_command+0x2030>
10069c8b4:     	mov	x16, #0x0               ; =0
10069c8b8:     	mov	x28, #0x0               ; =0
10069c8bc:     	mov	x2, #0x0                ; =0
10069c8c0:     	mov	x25, #0x0               ; =0
10069c8c4:     	mov	x14, #0x0               ; =0
10069c8c8:     	str	xzr, [sp, #0x110]
10069c8cc:     	str	xzr, [sp, #0x150]
10069c8d0:     	ldr	q0, [x27, #0x60]
10069c8d4:     	stur	q0, [x29, #-0xd0]
10069c8d8:     	ldr	x8, [x27, #0x70]
10069c8dc:     	stur	x8, [x29, #-0xc0]
10069c8e0:     	stp	xzr, xzr, [x27, #0x68]
10069c8e4:     	str	xzr, [x27, #0x60]
10069c8e8:     	mov	w1, #0x3f               ; =63
10069c8ec:     	b	0x10069c130 <_impl_backend$services$canvas_collaboration$discussions$$$function__6_command+0x2dbc>
10069c8f0:     	mov	x28, #0x0               ; =0
10069c8f4:     	mov	x25, #0x0               ; =0
10069c8f8:     	mov	x14, #0x0               ; =0
10069c8fc:     	mov	x15, #0x0               ; =0
10069c900:     	mov	x12, #0x0               ; =0
10069c904:     	mov	x13, #0x0               ; =0
10069c908:     	str	xzr, [sp, #0x110]
10069c90c:     	str	xzr, [sp, #0x150]
10069c910:     	ldr	q0, [x27, #0x60]
10069c914:     	stur	q0, [x29, #-0xd0]
10069c918:     	ldr	x8, [x27, #0x70]
10069c91c:     	stur	x8, [x29, #-0xc0]
10069c920:     	stp	xzr, xzr, [x27, #0x68]
10069c924:     	str	xzr, [x27, #0x60]
10069c928:     	mov	w1, #0x56               ; =86
10069c92c:     	ldr	x0, [sp, #0x158]
10069c930:     	ldr	x9, [sp, #0xf8]
10069c934:     	ldp	x11, x10, [sp, #0xb8]
10069c938:     	b	0x10069b8ec <_impl_backend$services$canvas_collaboration$discussions$$$function__6_command+0x2578>
10069c93c:     	mov	x16, #0x0               ; =0
10069c940:     	mov	x28, #0x0               ; =0
10069c944:     	mov	x2, #0x0                ; =0
10069c948:     	mov	x25, #0x0               ; =0
10069c94c:     	mov	x14, #0x0               ; =0
10069c950:     	str	xzr, [sp, #0x110]
10069c954:     	str	xzr, [sp, #0x150]
10069c958:     	ldr	q0, [x27, #0x60]
10069c95c:     	stur	q0, [x29, #-0xd0]
10069c960:     	ldr	x8, [x27, #0x70]
10069c964:     	stur	x8, [x29, #-0xc0]
10069c968:     	stp	xzr, xzr, [x27, #0x68]
10069c96c:     	str	xzr, [x27, #0x60]
10069c970:     	mov	w1, #0x40               ; =64
10069c974:     	ldr	x0, [sp, #0x158]
10069c978:     	ldr	x9, [sp, #0xf8]
10069c97c:     	ldp	x11, x10, [sp, #0xb8]
10069c980:     	ldp	x13, x12, [sp, #0xd8]
10069c984:     	ldr	x15, [sp, #0xd0]
10069c988:     	b	0x100699978 <_impl_backend$services$canvas_collaboration$discussions$$$function__6_command+0x604>
10069c98c:     	ldr	q0, [x27, #0x60]
10069c990:     	stur	q0, [x29, #-0xd0]
10069c994:     	ldr	x8, [x27, #0x70]
10069c998:     	stp	xzr, xzr, [x27, #0x68]
10069c99c:     	str	xzr, [x27, #0x60]
10069c9a0:     	stur	x8, [x29, #-0xa0]
10069c9a4:     	ldur	q0, [x29, #-0xd0]
10069c9a8:     	stur	q0, [x29, #-0xb0]
10069c9ac:     	stp	xzr, xzr, [x29, #-0xc8]
10069c9b0:     	stur	xzr, [x29, #-0xd0]
10069c9b4:     	ldr	x8, [x23]
10069c9b8:     	subs	x8, x8, #0x1
10069c9bc:     	str	x8, [x23]
10069c9c0:     	b.ne	0x10069c7d8 <_impl_backend$services$canvas_collaboration$discussions$$$function__6_command+0x3464>
10069c9c4:     	ldr	x8, [x23, #0x8]
10069c9c8:     	ldr	x8, [x8, #0x30]
10069c9cc:     	mov	x0, x23
10069c9d0:     	blr	x8
10069c9d4:     	b	0x10069c7d8 <_impl_backend$services$canvas_collaboration$discussions$$$function__6_command+0x3464>
10069c9d8:     	ldr	x2, [x24, #0x738]
10069c9dc:     	sub	x1, x29, #0xd0
10069c9e0:     	mov	x0, x27
10069c9e4:     	bl	0x10256ea78 <_RAISE_CURRENT_EXCEPTION_NAME_ERROR>
10069c9e8:     	mov	x16, #0x0               ; =0
10069c9ec:     	mov	x28, #0x0               ; =0
10069c9f0:     	mov	x2, #0x0                ; =0
10069c9f4:     	mov	x25, #0x0               ; =0
10069c9f8:     	mov	x14, #0x0               ; =0
10069c9fc:     	mov	x15, #0x0               ; =0
10069ca00:     	mov	x12, #0x0               ; =0
10069ca04:     	mov	x13, #0x0               ; =0
10069ca08:     	mov	x11, #0x0               ; =0
10069ca0c:     	mov	x10, #0x0               ; =0
10069ca10:     	b	0x10069bfb8 <_impl_backend$services$canvas_collaboration$discussions$$$function__6_command+0x2c44>
10069ca14:     	ldr	x9, [sp, #0xc8]
10069ca18:     	ldr	x8, [x9]
10069ca1c:     	subs	x8, x8, #0x1
10069ca20:     	str	x8, [x9]
10069ca24:     	b.ne	0x10069ca38 <_impl_backend$services$canvas_collaboration$discussions$$$function__6_command+0x36c4>
10069ca28:     	ldr	x0, [sp, #0xc8]
10069ca2c:     	ldr	x8, [x0, #0x8]
10069ca30:     	ldr	x8, [x8, #0x30]
10069ca34:     	blr	x8
10069ca38:     	ldr	x9, [sp, #0xd8]
10069ca3c:     	ldr	x8, [x9]
10069ca40:     	add	x8, x8, #0x1
10069ca44:     	str	x8, [x9]
10069ca48:     	str	x9, [sp, #0xc8]
10069ca4c:     	bl	0x10069ea68 <_module_var_accessor_backend$services$canvas_collaboration$discussions$require>
10069ca50:     	cbz	x0, 0x10069d770 <_impl_backend$services$canvas_collaboration$discussions$$$function__6_command+0x43fc>
10069ca54:     	mov	x20, x0
10069ca58:     	bl	0x10069eb8c <_module_var_accessor_backend$services$canvas_collaboration$discussions$valid_id>
10069ca5c:     	cbz	x0, 0x10069d77c <_impl_backend$services$canvas_collaboration$discussions$$$function__6_command+0x4408>
10069ca60:     	mov	x1, x0
10069ca64:     	mov	w23, #0x41              ; =65
10069ca68:     	str	w23, [x22, #0x28]
10069ca6c:     	mov	x0, x27
10069ca70:     	ldr	x2, [sp, #0xc8]
10069ca74:     	bl	0x10256a528 <_CALL_FUNCTION_WITH_SINGLE_ARG>
10069ca78:     	cbz	x0, 0x10069cc04 <_impl_backend$services$canvas_collaboration$discussions$$$function__6_command+0x3890>
10069ca7c:     	mov	x21, x0
10069ca80:     	adrp	x9, 0x1025fc000 <__MergedGlobals.124+0x580>
10069ca84:     	add	x9, x9, #0x780
10069ca88:     	ldr	x8, [x9]
10069ca8c:     	ldr	x9, [x9, #0x80]
10069ca90:     	str	w23, [x22, #0x28]
10069ca94:     	stp	x0, x8, [x29, #-0xb0]
10069ca98:     	stur	x9, [x29, #-0xa0]
10069ca9c:     	sub	x2, x29, #0xb0
10069caa0:     	mov	x0, x27
10069caa4:     	mov	x1, x20
10069caa8:     	bl	0x10256b2c0 <_CALL_FUNCTION_WITH_ARGS3>
10069caac:     	mov	x20, x0
10069cab0:     	ldr	x8, [x21]
10069cab4:     	subs	x8, x8, #0x1
10069cab8:     	str	x8, [x21]
10069cabc:     	b.ne	0x10069cad0 <_impl_backend$services$canvas_collaboration$discussions$$$function__6_command+0x375c>
10069cac0:     	ldr	x8, [x21, #0x8]
10069cac4:     	ldr	x8, [x8, #0x30]
10069cac8:     	mov	x0, x21
10069cacc:     	blr	x8
10069cad0:     	cbz	x20, 0x10069cc04 <_impl_backend$services$canvas_collaboration$discussions$$$function__6_command+0x3890>
10069cad4:     	ldr	x8, [x20]
10069cad8:     	subs	x8, x8, #0x1
10069cadc:     	str	x8, [x20]
10069cae0:     	b.ne	0x10069caf4 <_impl_backend$services$canvas_collaboration$discussions$$$function__6_command+0x3780>
10069cae4:     	ldr	x8, [x20, #0x8]
10069cae8:     	ldr	x8, [x8, #0x30]
10069caec:     	mov	x0, x20
10069caf0:     	blr	x8
10069caf4:     	adrp	x23, 0x1025fc000 <__MergedGlobals.124+0x580>
10069caf8:     	add	x23, x23, #0x630
10069cafc:     	ldr	x20, [x23, #0x1d8]
10069cb00:     	mov	x0, x27
10069cb04:     	mov	w1, #0x2                ; =2
10069cb08:     	bl	0x102416350 <_MAKE_TUPLE_EMPTY>
10069cb0c:     	mov	x21, x0
10069cb10:     	ldp	x9, x1, [sp, #0x140]
10069cb14:     	ldr	x8, [x9]
10069cb18:     	add	x8, x8, #0x1
10069cb1c:     	str	x8, [x9]
10069cb20:     	str	x9, [x0, #0x18]
10069cb24:     	ldr	x9, [sp, #0xd8]
10069cb28:     	ldr	x8, [x9]
10069cb2c:     	add	x8, x8, #0x1
10069cb30:     	str	x8, [x9]
10069cb34:     	str	x9, [x0, #0x20]
10069cb38:     	mov	w8, #0x42               ; =66
10069cb3c:     	str	w8, [x22, #0x28]
10069cb40:     	stp	x20, x0, [x29, #-0xb0]
10069cb44:     	ldr	x2, [x23]
10069cb48:     	sub	x3, x29, #0xb0
10069cb4c:     	mov	x0, x27
10069cb50:     	bl	0x102575604 <_CALL_METHOD_WITH_ARGS2>
10069cb54:     	mov	x20, x0
10069cb58:     	ldr	x8, [x21]
10069cb5c:     	subs	x8, x8, #0x1
10069cb60:     	str	x8, [x21]
10069cb64:     	b.ne	0x10069cb78 <_impl_backend$services$canvas_collaboration$discussions$$$function__6_command+0x3804>
10069cb68:     	ldr	x8, [x21, #0x8]
10069cb6c:     	ldr	x8, [x8, #0x30]
10069cb70:     	mov	x0, x21
10069cb74:     	blr	x8
10069cb78:     	cbz	x20, 0x10069ce6c <_impl_backend$services$canvas_collaboration$discussions$$$function__6_command+0x3af8>
10069cb7c:     	mov	w8, #0x42               ; =66
10069cb80:     	str	w8, [x22, #0x28]
10069cb84:     	adrp	x8, 0x1025fc000 <__MergedGlobals.124+0x580>
10069cb88:     	ldr	x2, [x8, #0x650]
10069cb8c:     	mov	x0, x27
10069cb90:     	mov	x1, x20
10069cb94:     	bl	0x1025753f4 <_CALL_METHOD_NO_ARGS>
10069cb98:     	mov	x25, x0
10069cb9c:     	ldr	x8, [x20]
10069cba0:     	subs	x8, x8, #0x1
10069cba4:     	str	x8, [x20]
10069cba8:     	b.ne	0x10069cbbc <_impl_backend$services$canvas_collaboration$discussions$$$function__6_command+0x3848>
10069cbac:     	ldr	x8, [x20, #0x8]
10069cbb0:     	ldr	x8, [x8, #0x30]
10069cbb4:     	mov	x0, x20
10069cbb8:     	blr	x8
10069cbbc:     	cbz	x25, 0x10069ced0 <_impl_backend$services$canvas_collaboration$discussions$$$function__6_command+0x3b5c>
10069cbc0:     	mov	x0, x25
10069cbc4:     	bl	0x100694c88 <_CHECK_IF_TRUE>
10069cbc8:     	cbz	w0, 0x10069cf68 <_impl_backend$services$canvas_collaboration$discussions$$$function__6_command+0x3bf4>
10069cbcc:     	cmn	w0, #0x1
10069cbd0:     	b.ne	0x10069d020 <_impl_backend$services$canvas_collaboration$discussions$$$function__6_command+0x3cac>
10069cbd4:     	mov	x16, #0x0               ; =0
10069cbd8:     	mov	x28, #0x0               ; =0
10069cbdc:     	str	xzr, [sp, #0x110]
10069cbe0:     	str	xzr, [sp, #0x150]
10069cbe4:     	ldr	q0, [x27, #0x60]
10069cbe8:     	stur	q0, [x29, #-0xd0]
10069cbec:     	ldr	x8, [x27, #0x70]
10069cbf0:     	stur	x8, [x29, #-0xc0]
10069cbf4:     	stp	xzr, xzr, [x27, #0x68]
10069cbf8:     	str	xzr, [x27, #0x60]
10069cbfc:     	mov	w1, #0x43               ; =67
10069cc00:     	b	0x10069cefc <_impl_backend$services$canvas_collaboration$discussions$$$function__6_command+0x3b88>
10069cc04:     	mov	x16, #0x0               ; =0
10069cc08:     	mov	x28, #0x0               ; =0
10069cc0c:     	mov	x25, #0x0               ; =0
10069cc10:     	str	xzr, [sp, #0x110]
10069cc14:     	str	xzr, [sp, #0x150]
10069cc18:     	ldr	q0, [x27, #0x60]
10069cc1c:     	stur	q0, [x29, #-0xd0]
10069cc20:     	ldr	x8, [x27, #0x70]
10069cc24:     	stur	x8, [x29, #-0xc0]
10069cc28:     	stp	xzr, xzr, [x27, #0x68]
10069cc2c:     	str	xzr, [x27, #0x60]
10069cc30:     	mov	w1, #0x41               ; =65
10069cc34:     	b	0x10069cefc <_impl_backend$services$canvas_collaboration$discussions$$$function__6_command+0x3b88>
10069cc38:     	mov	x0, x24
10069cc3c:     	bl	0x1024941ec <_MAKE_ITERATOR>
10069cc40:     	cbz	x0, 0x10069ccb0 <_impl_backend$services$canvas_collaboration$discussions$$$function__6_command+0x393c>
10069cc44:     	mov	x21, x0
10069cc48:     	bl	0x1024089e8 <_Nuitka_Cell_New0>
10069cc4c:     	stur	x0, [x29, #-0xb0]
10069cc50:     	sub	x0, x29, #0xb0
10069cc54:     	bl	0x10069ecb0 <_MAKE_GENERATOR_backend$services$canvas_collaboration$discussions$$$function__6_command$$$genexpr__1_genexpr>
10069cc58:     	mov	x23, x0
10069cc5c:     	ldr	x8, [x21]
10069cc60:     	subs	x8, x8, #0x1
10069cc64:     	str	x8, [x21]
10069cc68:     	b.ne	0x10069cc7c <_impl_backend$services$canvas_collaboration$discussions$$$function__6_command+0x3908>
10069cc6c:     	ldr	x8, [x21, #0x8]
10069cc70:     	ldr	x8, [x8, #0x30]
10069cc74:     	mov	x0, x21
10069cc78:     	blr	x8
10069cc7c:     	mov	x0, x27
10069cc80:     	mov	x1, x23
10069cc84:     	bl	0x10256f960 <_BUILTIN_ALL>
10069cc88:     	mov	x21, x0
10069cc8c:     	ldr	x8, [x23]
10069cc90:     	subs	x8, x8, #0x1
10069cc94:     	str	x8, [x23]
10069cc98:     	b.ne	0x10069ccac <_impl_backend$services$canvas_collaboration$discussions$$$function__6_command+0x3938>
10069cc9c:     	ldr	x8, [x23, #0x8]
10069cca0:     	ldr	x8, [x8, #0x30]
10069cca4:     	mov	x0, x23
10069cca8:     	blr	x8
10069ccac:     	cbnz	x21, 0x10069c5d8 <_impl_backend$services$canvas_collaboration$discussions$$$function__6_command+0x3264>
10069ccb0:     	mov	x16, #0x0               ; =0
10069ccb4:     	mov	x28, #0x0               ; =0
10069ccb8:     	mov	x2, #0x0                ; =0
10069ccbc:     	mov	x25, #0x0               ; =0
10069ccc0:     	mov	x14, #0x0               ; =0
10069ccc4:     	str	xzr, [sp, #0x110]
10069ccc8:     	str	xzr, [sp, #0x150]
10069cccc:     	ldr	q0, [x27, #0x60]
10069ccd0:     	stur	q0, [x29, #-0xd0]
10069ccd4:     	ldr	x8, [x27, #0x70]
10069ccd8:     	stur	x8, [x29, #-0xc0]
10069ccdc:     	stp	xzr, xzr, [x27, #0x68]
10069cce0:     	str	xzr, [x27, #0x60]
10069cce4:     	mov	w1, #0x3e               ; =62
10069cce8:     	b	0x10069c130 <_impl_backend$services$canvas_collaboration$discussions$$$function__6_command+0x2dbc>
10069ccec:     	ldr	x2, [x25, #0x630]
10069ccf0:     	mov	x0, x27
10069ccf4:     	ldr	x1, [sp, #0x148]
10069ccf8:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
10069ccfc:     	cbz	x0, 0x10069d194 <_impl_backend$services$canvas_collaboration$discussions$$$function__6_command+0x3e20>
10069cd00:     	mov	x21, x0
10069cd04:     	adrp	x8, 0x1025fc000 <__MergedGlobals.124+0x580>
10069cd08:     	ldr	x25, [x8, #0x920]
10069cd0c:     	ldr	x0, [sp, #0x118]
10069cd10:     	bl	0x102592bbc <dyld_stub_binder+0x102592bbc>
10069cd14:     	cbz	x0, 0x10069cf18 <_impl_backend$services$canvas_collaboration$discussions$$$function__6_command+0x3ba4>
10069cd18:     	mov	x24, x0
10069cd1c:     	mov	x0, x27
10069cd20:     	mov	w1, #0x3                ; =3
10069cd24:     	bl	0x102416350 <_MAKE_TUPLE_EMPTY>
10069cd28:     	mov	x23, x0
10069cd2c:     	str	x24, [x0, #0x18]
10069cd30:     	ldr	x9, [sp, #0x140]
10069cd34:     	ldr	x8, [x9]
10069cd38:     	add	x8, x8, #0x1
10069cd3c:     	str	x8, [x9]
10069cd40:     	str	x9, [x0, #0x20]
10069cd44:     	adrp	x8, 0x1025fc000 <__MergedGlobals.124+0x580>
10069cd48:     	ldr	x2, [x8, #0x6c8]
10069cd4c:     	mov	x0, x27
10069cd50:     	ldr	x1, [sp, #0xe8]
10069cd54:     	bl	0x100694a20 <_LOOKUP_SUBSCRIPT>
10069cd58:     	cbz	x0, 0x10069d0e0 <_impl_backend$services$canvas_collaboration$discussions$$$function__6_command+0x3d6c>
10069cd5c:     	str	x0, [x23, #0x28]
10069cd60:     	mov	w8, #0x58               ; =88
10069cd64:     	str	w8, [x22, #0x28]
10069cd68:     	stp	x25, x23, [x29, #-0xb0]
10069cd6c:     	sub	x2, x29, #0xb0
10069cd70:     	mov	x0, x27
10069cd74:     	mov	x1, x21
10069cd78:     	bl	0x10256ac34 <_CALL_FUNCTION_WITH_ARGS2>
10069cd7c:     	mov	x24, x0
10069cd80:     	ldr	x8, [x21]
10069cd84:     	subs	x8, x8, #0x1
10069cd88:     	str	x8, [x21]
10069cd8c:     	b.eq	0x10069d160 <_impl_backend$services$canvas_collaboration$discussions$$$function__6_command+0x3dec>
10069cd90:     	ldr	x8, [x23]
10069cd94:     	subs	x8, x8, #0x1
10069cd98:     	str	x8, [x23]
10069cd9c:     	b.eq	0x10069d180 <_impl_backend$services$canvas_collaboration$discussions$$$function__6_command+0x3e0c>
10069cda0:     	cbz	x24, 0x10069d194 <_impl_backend$services$canvas_collaboration$discussions$$$function__6_command+0x3e20>
10069cda4:     	ldr	x8, [x24]
10069cda8:     	subs	x8, x8, #0x1
10069cdac:     	str	x8, [x24]
10069cdb0:     	b.ne	0x10069cdc4 <_impl_backend$services$canvas_collaboration$discussions$$$function__6_command+0x3a50>
10069cdb4:     	ldr	x8, [x24, #0x8]
10069cdb8:     	ldr	x8, [x8, #0x30]
10069cdbc:     	mov	x0, x24
10069cdc0:     	blr	x8
10069cdc4:     	bl	0x100696de4 <_module_var_accessor_backend$services$canvas_collaboration$discussions$record>
10069cdc8:     	cbz	x0, 0x10069d7f8 <_impl_backend$services$canvas_collaboration$discussions$$$function__6_command+0x4484>
10069cdcc:     	mov	x23, x0
10069cdd0:     	adrp	x8, 0x1025d0000 <_Nuitka_Loader_Type+0x30>
10069cdd4:     	add	x8, x8, #0xf78
10069cdd8:     	ldr	x2, [x8, #0x168]
10069cddc:     	mov	x0, x27
10069cde0:     	ldr	x1, [sp, #0x130]
10069cde4:     	bl	0x100694a20 <_LOOKUP_SUBSCRIPT>
10069cde8:     	cbz	x0, 0x10069d4d0 <_impl_backend$services$canvas_collaboration$discussions$$$function__6_command+0x415c>
10069cdec:     	mov	x21, x0
10069cdf0:     	ldr	x0, [sp, #0x118]
10069cdf4:     	bl	0x100694c88 <_CHECK_IF_TRUE>
10069cdf8:     	cbz	w0, 0x10069d20c <_impl_backend$services$canvas_collaboration$discussions$$$function__6_command+0x3e98>
10069cdfc:     	cmn	w0, #0x1
10069ce00:     	b.ne	0x10069d218 <_impl_backend$services$canvas_collaboration$discussions$$$function__6_command+0x3ea4>
10069ce04:     	ldr	q0, [x27, #0x60]
10069ce08:     	stur	q0, [x29, #-0xd0]
10069ce0c:     	ldr	x8, [x27, #0x70]
10069ce10:     	stur	x8, [x29, #-0xc0]
10069ce14:     	stp	xzr, xzr, [x27, #0x68]
10069ce18:     	str	xzr, [x27, #0x60]
10069ce1c:     	ldr	x8, [x21]
10069ce20:     	subs	x8, x8, #0x1
10069ce24:     	str	x8, [x21]
10069ce28:     	b.ne	0x10069ce3c <_impl_backend$services$canvas_collaboration$discussions$$$function__6_command+0x3ac8>
10069ce2c:     	ldr	x8, [x21, #0x8]
10069ce30:     	ldr	x8, [x8, #0x30]
10069ce34:     	mov	x0, x21
10069ce38:     	blr	x8
10069ce3c:     	mov	x28, #0x0               ; =0
10069ce40:     	mov	x25, #0x0               ; =0
10069ce44:     	mov	x14, #0x0               ; =0
10069ce48:     	mov	x15, #0x0               ; =0
10069ce4c:     	mov	x12, #0x0               ; =0
10069ce50:     	mov	x13, #0x0               ; =0
10069ce54:     	str	xzr, [sp, #0x110]
10069ce58:     	str	xzr, [sp, #0x150]
10069ce5c:     	mov	w1, #0x59               ; =89
10069ce60:     	b	0x10069c92c <_impl_backend$services$canvas_collaboration$discussions$$$function__6_command+0x35b8>
10069ce64:     	mov	x28, #0x0               ; =0
10069ce68:     	b	0x10069b2d8 <_impl_backend$services$canvas_collaboration$discussions$$$function__6_command+0x1f64>
10069ce6c:     	mov	x16, #0x0               ; =0
10069ce70:     	mov	x28, #0x0               ; =0
10069ce74:     	mov	x25, #0x0               ; =0
10069ce78:     	b	0x10069ced8 <_impl_backend$services$canvas_collaboration$discussions$$$function__6_command+0x3b64>
10069ce7c:     	adrp	x8, 0x1025fc000 <__MergedGlobals.124+0x580>
10069ce80:     	ldr	x2, [x8, #0x778]
10069ce84:     	sub	x1, x29, #0xd0
10069ce88:     	mov	x0, x27
10069ce8c:     	bl	0x10256ea78 <_RAISE_CURRENT_EXCEPTION_NAME_ERROR>
10069ce90:     	b	0x10069af9c <_impl_backend$services$canvas_collaboration$discussions$$$function__6_command+0x1c28>
10069ce94:     	adrp	x8, 0x1025fc000 <__MergedGlobals.124+0x580>
10069ce98:     	ldr	x2, [x8, #0x770]
10069ce9c:     	sub	x1, x29, #0xd0
10069cea0:     	mov	x0, x27
10069cea4:     	bl	0x10256ea78 <_RAISE_CURRENT_EXCEPTION_NAME_ERROR>
10069cea8:     	mov	x16, #0x0               ; =0
10069ceac:     	mov	x28, #0x0               ; =0
10069ceb0:     	mov	x25, #0x0               ; =0
10069ceb4:     	mov	x14, #0x0               ; =0
10069ceb8:     	mov	x15, #0x0               ; =0
10069cebc:     	mov	x12, #0x0               ; =0
10069cec0:     	mov	x13, #0x0               ; =0
10069cec4:     	str	xzr, [sp, #0x110]
10069cec8:     	str	xzr, [sp, #0x150]
10069cecc:     	b	0x10069be1c <_impl_backend$services$canvas_collaboration$discussions$$$function__6_command+0x2aa8>
10069ced0:     	mov	x16, #0x0               ; =0
10069ced4:     	mov	x28, #0x0               ; =0
10069ced8:     	str	xzr, [sp, #0x110]
10069cedc:     	str	xzr, [sp, #0x150]
10069cee0:     	ldr	q0, [x27, #0x60]
10069cee4:     	stur	q0, [x29, #-0xd0]
10069cee8:     	ldr	x8, [x27, #0x70]
10069ceec:     	stur	x8, [x29, #-0xc0]
10069cef0:     	stp	xzr, xzr, [x27, #0x68]
10069cef4:     	str	xzr, [x27, #0x60]
10069cef8:     	mov	w1, #0x42               ; =66
10069cefc:     	ldr	x0, [sp, #0x158]
10069cf00:     	ldr	x9, [sp, #0xf8]
10069cf04:     	ldp	x11, x10, [sp, #0xb8]
10069cf08:     	ldp	x13, x12, [sp, #0xd8]
10069cf0c:     	ldp	x14, x15, [sp, #0xc8]
10069cf10:     	mov	x2, #0x0                ; =0
10069cf14:     	b	0x100699978 <_impl_backend$services$canvas_collaboration$discussions$$$function__6_command+0x604>
10069cf18:     	ldr	q0, [x27, #0x60]
10069cf1c:     	stur	q0, [x29, #-0xd0]
10069cf20:     	ldr	x8, [x27, #0x70]
10069cf24:     	stur	x8, [x29, #-0xc0]
10069cf28:     	stp	xzr, xzr, [x27, #0x68]
10069cf2c:     	str	xzr, [x27, #0x60]
10069cf30:     	ldr	x8, [x21]
10069cf34:     	subs	x8, x8, #0x1
10069cf38:     	str	x8, [x21]
10069cf3c:     	b.ne	0x10069d138 <_impl_backend$services$canvas_collaboration$discussions$$$function__6_command+0x3dc4>
10069cf40:     	ldr	x8, [x21, #0x8]
10069cf44:     	ldr	x8, [x8, #0x30]
10069cf48:     	mov	x0, x21
10069cf4c:     	b	0x10069d134 <_impl_backend$services$canvas_collaboration$discussions$$$function__6_command+0x3dc0>
10069cf50:     	adrp	x8, 0x1025fc000 <__MergedGlobals.124+0x580>
10069cf54:     	ldr	x2, [x8, #0x770]
10069cf58:     	sub	x1, x29, #0xd0
10069cf5c:     	mov	x0, x27
10069cf60:     	bl	0x10256ea78 <_RAISE_CURRENT_EXCEPTION_NAME_ERROR>
10069cf64:     	b	0x10069bcfc <_impl_backend$services$canvas_collaboration$discussions$$$function__6_command+0x2988>
10069cf68:     	ldr	x20, [x23, #0x210]
10069cf6c:     	mov	x0, x27
10069cf70:     	mov	w1, #0x1                ; =1
10069cf74:     	bl	0x102416350 <_MAKE_TUPLE_EMPTY>
10069cf78:     	mov	x21, x0
10069cf7c:     	ldp	x9, x1, [sp, #0x140]
10069cf80:     	ldr	x8, [x9]
10069cf84:     	add	x8, x8, #0x1
10069cf88:     	str	x8, [x9]
10069cf8c:     	str	x9, [x0, #0x18]
10069cf90:     	mov	w8, #0x46               ; =70
10069cf94:     	str	w8, [x22, #0x28]
10069cf98:     	stp	x20, x0, [x29, #-0xb0]
10069cf9c:     	ldr	x2, [x23]
10069cfa0:     	sub	x3, x29, #0xb0
10069cfa4:     	mov	x0, x27
10069cfa8:     	bl	0x102575604 <_CALL_METHOD_WITH_ARGS2>
10069cfac:     	mov	x20, x0
10069cfb0:     	ldr	x8, [x21]
10069cfb4:     	subs	x8, x8, #0x1
10069cfb8:     	str	x8, [x21]
10069cfbc:     	b.ne	0x10069cfd0 <_impl_backend$services$canvas_collaboration$discussions$$$function__6_command+0x3c5c>
10069cfc0:     	ldr	x8, [x21, #0x8]
10069cfc4:     	ldr	x8, [x8, #0x30]
10069cfc8:     	mov	x0, x21
10069cfcc:     	blr	x8
10069cfd0:     	cbnz	x20, 0x10069d510 <_impl_backend$services$canvas_collaboration$discussions$$$function__6_command+0x419c>
10069cfd4:     	ldr	q0, [x27, #0x60]
10069cfd8:     	stur	q0, [x29, #-0xd0]
10069cfdc:     	ldr	x8, [x27, #0x70]
10069cfe0:     	stur	x8, [x29, #-0xc0]
10069cfe4:     	stp	xzr, xzr, [x27, #0x68]
10069cfe8:     	str	xzr, [x27, #0x60]
10069cfec:     	stur	x8, [x29, #-0xe0]
10069cff0:     	ldur	q0, [x29, #-0xd0]
10069cff4:     	stur	q0, [x29, #-0xf0]
10069cff8:     	mov	x16, #0x0               ; =0
10069cffc:     	mov	x28, #0x0               ; =0
10069d000:     	str	xzr, [sp, #0x110]
10069d004:     	str	xzr, [sp, #0x150]
10069d008:     	ldur	q0, [x29, #-0xf0]
10069d00c:     	stur	q0, [x29, #-0xd0]
10069d010:     	ldur	x8, [x29, #-0xe0]
10069d014:     	stur	x8, [x29, #-0xc0]
10069d018:     	mov	w1, #0x46               ; =70
10069d01c:     	b	0x10069cefc <_impl_backend$services$canvas_collaboration$discussions$$$function__6_command+0x3b88>
10069d020:     	bl	0x10069ea68 <_module_var_accessor_backend$services$canvas_collaboration$discussions$require>
10069d024:     	cbz	x0, 0x10069d7e0 <_impl_backend$services$canvas_collaboration$discussions$$$function__6_command+0x446c>
10069d028:     	mov	x20, x0
10069d02c:     	adrp	x8, 0x1025fc000 <__MergedGlobals.124+0x580>
10069d030:     	ldr	x2, [x8, #0x708]
10069d034:     	mov	x0, x27
10069d038:     	mov	x1, x25
10069d03c:     	bl	0x100694a20 <_LOOKUP_SUBSCRIPT>
10069d040:     	cbz	x0, 0x10069e778 <_impl_backend$services$canvas_collaboration$discussions$$$function__6_command+0x5404>
10069d044:     	mov	x23, x0
10069d048:     	ldr	x1, [sp, #0x128]
10069d04c:     	bl	0x102430b38 <_RICH_COMPARE_EQ_OBJECT_OBJECT_OBJECT>
10069d050:     	mov	x21, x0
10069d054:     	ldr	x8, [x23]
10069d058:     	subs	x8, x8, #0x1
10069d05c:     	str	x8, [x23]
10069d060:     	b.ne	0x10069d074 <_impl_backend$services$canvas_collaboration$discussions$$$function__6_command+0x3d00>
10069d064:     	ldr	x8, [x23, #0x8]
10069d068:     	ldr	x8, [x8, #0x30]
10069d06c:     	mov	x0, x23
10069d070:     	blr	x8
10069d074:     	cbz	x21, 0x10069e778 <_impl_backend$services$canvas_collaboration$discussions$$$function__6_command+0x5404>
10069d078:     	mov	x0, x21
10069d07c:     	bl	0x100694c88 <_CHECK_IF_TRUE>
10069d080:     	cmp	w0, #0x1
10069d084:     	b.eq	0x10069d2d8 <_impl_backend$services$canvas_collaboration$discussions$$$function__6_command+0x3f64>
10069d088:     	cmn	w0, #0x1
10069d08c:     	b.ne	0x10069d928 <_impl_backend$services$canvas_collaboration$discussions$$$function__6_command+0x45b4>
10069d090:     	ldr	q0, [x27, #0x60]
10069d094:     	stur	q0, [x29, #-0xd0]
10069d098:     	ldr	x8, [x27, #0x70]
10069d09c:     	stur	x8, [x29, #-0xc0]
10069d0a0:     	stp	xzr, xzr, [x27, #0x68]
10069d0a4:     	str	xzr, [x27, #0x60]
10069d0a8:     	ldr	x8, [x21]
10069d0ac:     	subs	x8, x8, #0x1
10069d0b0:     	str	x8, [x21]
10069d0b4:     	b.ne	0x10069d0c8 <_impl_backend$services$canvas_collaboration$discussions$$$function__6_command+0x3d54>
10069d0b8:     	ldr	x8, [x21, #0x8]
10069d0bc:     	ldr	x8, [x8, #0x30]
10069d0c0:     	mov	x0, x21
10069d0c4:     	blr	x8
10069d0c8:     	mov	x16, #0x0               ; =0
10069d0cc:     	mov	x28, #0x0               ; =0
10069d0d0:     	str	xzr, [sp, #0x110]
10069d0d4:     	str	xzr, [sp, #0x150]
10069d0d8:     	mov	w1, #0x44               ; =68
10069d0dc:     	b	0x10069cefc <_impl_backend$services$canvas_collaboration$discussions$$$function__6_command+0x3b88>
10069d0e0:     	ldr	q0, [x27, #0x60]
10069d0e4:     	stur	q0, [x29, #-0xd0]
10069d0e8:     	ldr	x8, [x27, #0x70]
10069d0ec:     	stur	x8, [x29, #-0xc0]
10069d0f0:     	stp	xzr, xzr, [x27, #0x68]
10069d0f4:     	str	xzr, [x27, #0x60]
10069d0f8:     	ldr	x8, [x21]
10069d0fc:     	subs	x8, x8, #0x1
10069d100:     	str	x8, [x21]
10069d104:     	b.ne	0x10069d118 <_impl_backend$services$canvas_collaboration$discussions$$$function__6_command+0x3da4>
10069d108:     	ldr	x8, [x21, #0x8]
10069d10c:     	ldr	x8, [x8, #0x30]
10069d110:     	mov	x0, x21
10069d114:     	blr	x8
10069d118:     	ldr	x8, [x23]
10069d11c:     	subs	x8, x8, #0x1
10069d120:     	str	x8, [x23]
10069d124:     	b.ne	0x10069d138 <_impl_backend$services$canvas_collaboration$discussions$$$function__6_command+0x3dc4>
10069d128:     	ldr	x8, [x23, #0x8]
10069d12c:     	ldr	x8, [x8, #0x30]
10069d130:     	mov	x0, x23
10069d134:     	blr	x8
10069d138:     	mov	x28, #0x0               ; =0
10069d13c:     	mov	x25, #0x0               ; =0
10069d140:     	mov	x14, #0x0               ; =0
10069d144:     	mov	x15, #0x0               ; =0
10069d148:     	mov	x12, #0x0               ; =0
10069d14c:     	mov	x13, #0x0               ; =0
10069d150:     	str	xzr, [sp, #0x110]
10069d154:     	str	xzr, [sp, #0x150]
10069d158:     	mov	w1, #0x58               ; =88
10069d15c:     	b	0x10069c92c <_impl_backend$services$canvas_collaboration$discussions$$$function__6_command+0x35b8>
10069d160:     	ldr	x8, [x21, #0x8]
10069d164:     	ldr	x8, [x8, #0x30]
10069d168:     	mov	x0, x21
10069d16c:     	blr	x8
10069d170:     	ldr	x8, [x23]
10069d174:     	subs	x8, x8, #0x1
10069d178:     	str	x8, [x23]
10069d17c:     	b.ne	0x10069cda0 <_impl_backend$services$canvas_collaboration$discussions$$$function__6_command+0x3a2c>
10069d180:     	ldr	x8, [x23, #0x8]
10069d184:     	ldr	x8, [x8, #0x30]
10069d188:     	mov	x0, x23
10069d18c:     	blr	x8
10069d190:     	cbnz	x24, 0x10069cda4 <_impl_backend$services$canvas_collaboration$discussions$$$function__6_command+0x3a30>
10069d194:     	mov	x28, #0x0               ; =0
10069d198:     	mov	x25, #0x0               ; =0
10069d19c:     	mov	x14, #0x0               ; =0
10069d1a0:     	mov	x15, #0x0               ; =0
10069d1a4:     	mov	x12, #0x0               ; =0
10069d1a8:     	mov	x13, #0x0               ; =0
10069d1ac:     	str	xzr, [sp, #0x110]
10069d1b0:     	str	xzr, [sp, #0x150]
10069d1b4:     	ldr	q0, [x27, #0x60]
10069d1b8:     	stur	q0, [x29, #-0xd0]
10069d1bc:     	ldr	x8, [x27, #0x70]
10069d1c0:     	stur	x8, [x29, #-0xc0]
10069d1c4:     	stp	xzr, xzr, [x27, #0x68]
10069d1c8:     	str	xzr, [x27, #0x60]
10069d1cc:     	mov	w1, #0x58               ; =88
10069d1d0:     	b	0x10069c92c <_impl_backend$services$canvas_collaboration$discussions$$$function__6_command+0x35b8>
10069d1d4:     	adrp	x8, 0x1025fc000 <__MergedGlobals.124+0x580>
10069d1d8:     	ldr	x2, [x8, #0x770]
10069d1dc:     	sub	x1, x29, #0xd0
10069d1e0:     	mov	x0, x27
10069d1e4:     	bl	0x10256ea78 <_RAISE_CURRENT_EXCEPTION_NAME_ERROR>
10069d1e8:     	mov	x16, #0x0               ; =0
10069d1ec:     	mov	x28, #0x0               ; =0
10069d1f0:     	mov	x2, #0x0                ; =0
10069d1f4:     	mov	x25, #0x0               ; =0
10069d1f8:     	mov	x14, #0x0               ; =0
10069d1fc:     	str	xzr, [sp, #0x110]
10069d200:     	str	xzr, [sp, #0x150]
10069d204:     	mov	w1, #0x3e               ; =62
10069d208:     	b	0x10069c130 <_impl_backend$services$canvas_collaboration$discussions$$$function__6_command+0x2dbc>
10069d20c:     	adrp	x8, 0x1025fc000 <__MergedGlobals.124+0x580>
10069d210:     	add	x8, x8, #0x930
10069d214:     	b	0x10069d220 <_impl_backend$services$canvas_collaboration$discussions$$$function__6_command+0x3eac>
10069d218:     	adrp	x8, 0x1025fc000 <__MergedGlobals.124+0x580>
10069d21c:     	add	x8, x8, #0x928
10069d220:     	ldr	x24, [x8]
10069d224:     	mov	x0, x27
10069d228:     	mov	w1, #0x1                ; =1
10069d22c:     	bl	0x102411438 <_MAKE_LIST_EMPTY>
10069d230:     	mov	x25, x0
10069d234:     	ldr	x9, [sp, #0xb8]
10069d238:     	ldr	x8, [x9]
10069d23c:     	add	x8, x8, #0x1
10069d240:     	str	x8, [x9]
10069d244:     	ldr	x8, [x0, #0x18]
10069d248:     	str	x9, [x8]
10069d24c:     	mov	w8, #0x59               ; =89
10069d250:     	str	w8, [x22, #0x28]
10069d254:     	ldp	x8, x9, [sp, #0x140]
10069d258:     	stp	x9, x8, [x29, #-0xb0]
10069d25c:     	ldr	x8, [sp, #0x128]
10069d260:     	stp	x8, x21, [x29, #-0xa0]
10069d264:     	stp	x24, x0, [x29, #-0x90]
10069d268:     	stur	x19, [x29, #-0x80]
10069d26c:     	sub	x2, x29, #0xb0
10069d270:     	mov	x0, x27
10069d274:     	mov	x1, x23
10069d278:     	bl	0x102572234 <_CALL_FUNCTION_WITH_ARGS7>
10069d27c:     	mov	x24, x0
10069d280:     	ldr	x8, [x21]
10069d284:     	subs	x8, x8, #0x1
10069d288:     	str	x8, [x21]
10069d28c:     	b.eq	0x10069d49c <_impl_backend$services$canvas_collaboration$discussions$$$function__6_command+0x4128>
10069d290:     	ldr	x8, [x25]
10069d294:     	subs	x8, x8, #0x1
10069d298:     	str	x8, [x25]
10069d29c:     	b.eq	0x10069d4bc <_impl_backend$services$canvas_collaboration$discussions$$$function__6_command+0x4148>
10069d2a0:     	cbz	x24, 0x10069d4d0 <_impl_backend$services$canvas_collaboration$discussions$$$function__6_command+0x415c>
10069d2a4:     	mov	x28, #0x0               ; =0
10069d2a8:     	mov	x25, #0x0               ; =0
10069d2ac:     	stp	xzr, xzr, [sp, #0xc8]
10069d2b0:     	stp	xzr, xzr, [sp, #0xd8]
10069d2b4:     	ldr	x8, [x24]
10069d2b8:     	subs	x8, x8, #0x1
10069d2bc:     	str	x8, [x24]
10069d2c0:     	b.ne	0x10069b2e4 <_impl_backend$services$canvas_collaboration$discussions$$$function__6_command+0x1f70>
10069d2c4:     	ldr	x8, [x24, #0x8]
10069d2c8:     	ldr	x8, [x8, #0x30]
10069d2cc:     	mov	x0, x24
10069d2d0:     	blr	x8
10069d2d4:     	b	0x10069b2e4 <_impl_backend$services$canvas_collaboration$discussions$$$function__6_command+0x1f70>
10069d2d8:     	ldr	x8, [x21]
10069d2dc:     	subs	x8, x8, #0x1
10069d2e0:     	str	x8, [x21]
10069d2e4:     	b.ne	0x10069d2f8 <_impl_backend$services$canvas_collaboration$discussions$$$function__6_command+0x3f84>
10069d2e8:     	ldr	x8, [x21, #0x8]
10069d2ec:     	ldr	x8, [x8, #0x30]
10069d2f0:     	mov	x0, x21
10069d2f4:     	blr	x8
10069d2f8:     	adrp	x8, 0x1025fc000 <__MergedGlobals.124+0x580>
10069d2fc:     	ldr	x2, [x8, #0x810]
10069d300:     	mov	x0, x27
10069d304:     	mov	x1, x25
10069d308:     	bl	0x100694a20 <_LOOKUP_SUBSCRIPT>
10069d30c:     	cbz	x0, 0x10069e778 <_impl_backend$services$canvas_collaboration$discussions$$$function__6_command+0x5404>
10069d310:     	mov	x23, x0
10069d314:     	ldr	x1, [sp, #0xf8]
10069d318:     	bl	0x102430b38 <_RICH_COMPARE_EQ_OBJECT_OBJECT_OBJECT>
10069d31c:     	mov	x21, x0
10069d320:     	ldr	x8, [x23]
10069d324:     	subs	x8, x8, #0x1
10069d328:     	str	x8, [x23]
10069d32c:     	b.ne	0x10069d340 <_impl_backend$services$canvas_collaboration$discussions$$$function__6_command+0x3fcc>
10069d330:     	ldr	x8, [x23, #0x8]
10069d334:     	ldr	x8, [x8, #0x30]
10069d338:     	mov	x0, x23
10069d33c:     	blr	x8
10069d340:     	cbz	x21, 0x10069e778 <_impl_backend$services$canvas_collaboration$discussions$$$function__6_command+0x5404>
10069d344:     	mov	x0, x21
10069d348:     	bl	0x100694c88 <_CHECK_IF_TRUE>
10069d34c:     	cmp	w0, #0x1
10069d350:     	b.ne	0x10069d088 <_impl_backend$services$canvas_collaboration$discussions$$$function__6_command+0x3d14>
10069d354:     	ldr	x8, [x21]
10069d358:     	subs	x8, x8, #0x1
10069d35c:     	str	x8, [x21]
10069d360:     	b.ne	0x10069d374 <_impl_backend$services$canvas_collaboration$discussions$$$function__6_command+0x4000>
10069d364:     	ldr	x8, [x21, #0x8]
10069d368:     	ldr	x8, [x8, #0x30]
10069d36c:     	mov	x0, x21
10069d370:     	blr	x8
10069d374:     	adrp	x8, 0x1025fc000 <__MergedGlobals.124+0x580>
10069d378:     	ldr	x2, [x8, #0x818]
10069d37c:     	mov	x0, x27
10069d380:     	mov	x1, x25
10069d384:     	bl	0x100694a20 <_LOOKUP_SUBSCRIPT>
10069d388:     	cbz	x0, 0x10069e778 <_impl_backend$services$canvas_collaboration$discussions$$$function__6_command+0x5404>
10069d38c:     	mov	x23, x0
10069d390:     	ldr	x1, [sp, #0xc8]
10069d394:     	bl	0x102430b38 <_RICH_COMPARE_EQ_OBJECT_OBJECT_OBJECT>
10069d398:     	mov	x21, x0
10069d39c:     	ldr	x8, [x23]
10069d3a0:     	subs	x8, x8, #0x1
10069d3a4:     	str	x8, [x23]
10069d3a8:     	b.ne	0x10069d3bc <_impl_backend$services$canvas_collaboration$discussions$$$function__6_command+0x4048>
10069d3ac:     	ldr	x8, [x23, #0x8]
10069d3b0:     	ldr	x8, [x8, #0x30]
10069d3b4:     	mov	x0, x23
10069d3b8:     	blr	x8
10069d3bc:     	cbz	x21, 0x10069e778 <_impl_backend$services$canvas_collaboration$discussions$$$function__6_command+0x5404>
10069d3c0:     	mov	x0, x21
10069d3c4:     	bl	0x100694c88 <_CHECK_IF_TRUE>
10069d3c8:     	cmp	w0, #0x1
10069d3cc:     	b.ne	0x10069d088 <_impl_backend$services$canvas_collaboration$discussions$$$function__6_command+0x3d14>
10069d3d0:     	ldr	x8, [x21]
10069d3d4:     	subs	x8, x8, #0x1
10069d3d8:     	str	x8, [x21]
10069d3dc:     	b.ne	0x10069d3f0 <_impl_backend$services$canvas_collaboration$discussions$$$function__6_command+0x407c>
10069d3e0:     	ldr	x8, [x21, #0x8]
10069d3e4:     	ldr	x8, [x8, #0x30]
10069d3e8:     	mov	x0, x21
10069d3ec:     	blr	x8
10069d3f0:     	adrp	x8, 0x1025fc000 <__MergedGlobals.124+0x580>
10069d3f4:     	ldr	x2, [x8, #0x820]
10069d3f8:     	mov	x0, x27
10069d3fc:     	mov	x1, x25
10069d400:     	bl	0x100694a20 <_LOOKUP_SUBSCRIPT>
10069d404:     	cbz	x0, 0x10069e778 <_impl_backend$services$canvas_collaboration$discussions$$$function__6_command+0x5404>
10069d408:     	mov	x23, x0
10069d40c:     	adrp	x8, 0x1025fc000 <__MergedGlobals.124+0x580>
10069d410:     	ldr	x2, [x8, #0x7d8]
10069d414:     	mov	x0, x27
10069d418:     	ldr	x1, [sp, #0xe0]
10069d41c:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
10069d420:     	cbz	x0, 0x10069d7a8 <_impl_backend$services$canvas_collaboration$discussions$$$function__6_command+0x4434>
10069d424:     	mov	x21, x0
10069d428:     	mov	w8, #0x44               ; =68
10069d42c:     	str	w8, [x22, #0x28]
10069d430:     	mov	x0, x27
10069d434:     	mov	x1, x21
10069d438:     	bl	0x102569fa0 <_CALL_FUNCTION_NO_ARGS>
10069d43c:     	mov	x24, x0
10069d440:     	ldr	x8, [x21]
10069d444:     	subs	x8, x8, #0x1
10069d448:     	str	x8, [x21]
10069d44c:     	b.ne	0x10069d460 <_impl_backend$services$canvas_collaboration$discussions$$$function__6_command+0x40ec>
10069d450:     	ldr	x8, [x21, #0x8]
10069d454:     	ldr	x8, [x8, #0x30]
10069d458:     	mov	x0, x21
10069d45c:     	blr	x8
10069d460:     	cbz	x24, 0x10069d7a8 <_impl_backend$services$canvas_collaboration$discussions$$$function__6_command+0x4434>
10069d464:     	mov	x0, x23
10069d468:     	mov	x1, x24
10069d46c:     	bl	0x102430b38 <_RICH_COMPARE_EQ_OBJECT_OBJECT_OBJECT>
10069d470:     	mov	x21, x0
10069d474:     	ldr	x8, [x23]
10069d478:     	subs	x8, x8, #0x1
10069d47c:     	str	x8, [x23]
10069d480:     	b.eq	0x10069d810 <_impl_backend$services$canvas_collaboration$discussions$$$function__6_command+0x449c>
10069d484:     	ldr	x8, [x24]
10069d488:     	subs	x8, x8, #0x1
10069d48c:     	str	x8, [x24]
10069d490:     	b.eq	0x10069d830 <_impl_backend$services$canvas_collaboration$discussions$$$function__6_command+0x44bc>
10069d494:     	cbnz	x21, 0x10069d844 <_impl_backend$services$canvas_collaboration$discussions$$$function__6_command+0x44d0>
10069d498:     	b	0x10069e778 <_impl_backend$services$canvas_collaboration$discussions$$$function__6_command+0x5404>
10069d49c:     	ldr	x8, [x21, #0x8]
10069d4a0:     	ldr	x8, [x8, #0x30]
10069d4a4:     	mov	x0, x21
10069d4a8:     	blr	x8
10069d4ac:     	ldr	x8, [x25]
10069d4b0:     	subs	x8, x8, #0x1
10069d4b4:     	str	x8, [x25]
10069d4b8:     	b.ne	0x10069d2a0 <_impl_backend$services$canvas_collaboration$discussions$$$function__6_command+0x3f2c>
10069d4bc:     	ldr	x8, [x25, #0x8]
10069d4c0:     	ldr	x8, [x8, #0x30]
10069d4c4:     	mov	x0, x25
10069d4c8:     	blr	x8
10069d4cc:     	cbnz	x24, 0x10069d2a4 <_impl_backend$services$canvas_collaboration$discussions$$$function__6_command+0x3f30>
10069d4d0:     	mov	x28, #0x0               ; =0
10069d4d4:     	mov	x25, #0x0               ; =0
10069d4d8:     	mov	x14, #0x0               ; =0
10069d4dc:     	mov	x15, #0x0               ; =0
10069d4e0:     	mov	x12, #0x0               ; =0
10069d4e4:     	mov	x13, #0x0               ; =0
10069d4e8:     	str	xzr, [sp, #0x110]
10069d4ec:     	str	xzr, [sp, #0x150]
10069d4f0:     	ldr	q0, [x27, #0x60]
10069d4f4:     	stur	q0, [x29, #-0xd0]
10069d4f8:     	ldr	x8, [x27, #0x70]
10069d4fc:     	stur	x8, [x29, #-0xc0]
10069d500:     	stp	xzr, xzr, [x27, #0x68]
10069d504:     	str	xzr, [x27, #0x60]
10069d508:     	mov	w1, #0x59               ; =89
10069d50c:     	b	0x10069c92c <_impl_backend$services$canvas_collaboration$discussions$$$function__6_command+0x35b8>
10069d510:     	mov	x0, x20
10069d514:     	bl	0x1024941ec <_MAKE_ITERATOR>
10069d518:     	mov	x26, x0
10069d51c:     	ldr	x8, [x20]
10069d520:     	subs	x8, x8, #0x1
10069d524:     	str	x8, [x20]
10069d528:     	b.ne	0x10069d53c <_impl_backend$services$canvas_collaboration$discussions$$$function__6_command+0x41c8>
10069d52c:     	ldr	x8, [x20, #0x8]
10069d530:     	ldr	x8, [x8, #0x30]
10069d534:     	mov	x0, x20
10069d538:     	blr	x8
10069d53c:     	cbz	x26, 0x10069cfd4 <_impl_backend$services$canvas_collaboration$discussions$$$function__6_command+0x3c60>
10069d540:     	mov	x0, #0x0                ; =0
10069d544:     	bl	0x102592da8 <dyld_stub_binder+0x102592da8>
10069d548:     	str	x0, [sp, #0x150]
10069d54c:     	mov	x21, #0x0               ; =0
10069d550:     	ldr	x8, [x26, #0x8]
10069d554:     	ldr	x8, [x8, #0xe0]
10069d558:     	cbz	x8, 0x10069da54 <_impl_backend$services$canvas_collaboration$discussions$$$function__6_command+0x46e0>
10069d55c:     	mov	x0, x26
10069d560:     	blr	x8
10069d564:     	cbz	x0, 0x10069da64 <_impl_backend$services$canvas_collaboration$discussions$$$function__6_command+0x46f0>
10069d568:     	mov	x20, x0
10069d56c:     	cbz	x21, 0x10069d5c0 <_impl_backend$services$canvas_collaboration$discussions$$$function__6_command+0x424c>
10069d570:     	ldr	x8, [x21]
10069d574:     	subs	x8, x8, #0x1
10069d578:     	str	x8, [x21]
10069d57c:     	b.ne	0x10069d590 <_impl_backend$services$canvas_collaboration$discussions$$$function__6_command+0x421c>
10069d580:     	ldr	x8, [x21, #0x8]
10069d584:     	ldr	x8, [x8, #0x30]
10069d588:     	mov	x0, x21
10069d58c:     	blr	x8
10069d590:     	ldr	x8, [x20]
10069d594:     	add	x8, x8, #0x1
10069d598:     	str	x8, [x20]
10069d59c:     	ldr	x8, [x21]
10069d5a0:     	subs	x8, x8, #0x1
10069d5a4:     	str	x8, [x21]
10069d5a8:     	b.ne	0x10069d5cc <_impl_backend$services$canvas_collaboration$discussions$$$function__6_command+0x4258>
10069d5ac:     	ldr	x8, [x21, #0x8]
10069d5b0:     	ldr	x8, [x8, #0x30]
10069d5b4:     	mov	x0, x21
10069d5b8:     	blr	x8
10069d5bc:     	b	0x10069d5cc <_impl_backend$services$canvas_collaboration$discussions$$$function__6_command+0x4258>
10069d5c0:     	ldr	x8, [x20]
10069d5c4:     	add	x8, x8, #0x1
10069d5c8:     	str	x8, [x20]
10069d5cc:     	adrp	x8, 0x1025d0000 <_Nuitka_Loader_Type+0x30>
10069d5d0:     	add	x8, x8, #0xf78
10069d5d4:     	ldr	x2, [x8, #0x10]
10069d5d8:     	mov	x0, x27
10069d5dc:     	mov	x1, x20
10069d5e0:     	mov	x3, #0x0                ; =0
10069d5e4:     	bl	0x10069328c <_LOOKUP_SUBSCRIPT_CONST>
10069d5e8:     	cbz	x0, 0x10069d638 <_impl_backend$services$canvas_collaboration$discussions$$$function__6_command+0x42c4>
10069d5ec:     	mov	x21, x0
10069d5f0:     	ldr	x0, [sp, #0x150]
10069d5f4:     	mov	x1, x21
10069d5f8:     	bl	0x102592d90 <dyld_stub_binder+0x102592d90>
10069d5fc:     	mov	x24, x0
10069d600:     	ldr	x8, [x21]
10069d604:     	subs	x8, x8, #0x1
10069d608:     	str	x8, [x21]
10069d60c:     	b.ne	0x10069d620 <_impl_backend$services$canvas_collaboration$discussions$$$function__6_command+0x42ac>
10069d610:     	ldr	x8, [x21, #0x8]
10069d614:     	ldr	x8, [x8, #0x30]
10069d618:     	mov	x0, x21
10069d61c:     	blr	x8
10069d620:     	cmn	w24, #0x1
10069d624:     	b.eq	0x10069d638 <_impl_backend$services$canvas_collaboration$discussions$$$function__6_command+0x42c4>
10069d628:     	mov	x0, x27
10069d62c:     	bl	0x100693568 <_CONSIDER_THREADING>
10069d630:     	mov	x21, x20
10069d634:     	tbnz	w0, #0x0, 0x10069d550 <_impl_backend$services$canvas_collaboration$discussions$$$function__6_command+0x41dc>
10069d638:     	mov	x8, x27
10069d63c:     	ldr	x9, [x8, #0x60]!
10069d640:     	stur	x9, [x29, #-0xd0]
10069d644:     	mov	x21, x20
10069d648:     	ldp	x9, x10, [x27, #0x68]
10069d64c:     	stp	xzr, xzr, [x8, #0x8]
10069d650:     	str	xzr, [x8]
10069d654:     	stur	x10, [x29, #-0xa0]
10069d658:     	stp	x9, xzr, [x29, #-0xc8]
10069d65c:     	ldur	q0, [x29, #-0xd0]
10069d660:     	stur	q0, [x29, #-0xb0]
10069d664:     	stp	xzr, xzr, [x29, #-0xd0]
10069d668:     	ldr	x8, [x26]
10069d66c:     	subs	x8, x8, #0x1
10069d670:     	str	x8, [x26]
10069d674:     	b.eq	0x10069d724 <_impl_backend$services$canvas_collaboration$discussions$$$function__6_command+0x43b0>
10069d678:     	ldr	x9, [sp, #0x150]
10069d67c:     	ldr	x8, [x9]
10069d680:     	subs	x8, x8, #0x1
10069d684:     	str	x8, [x9]
10069d688:     	b.eq	0x10069d748 <_impl_backend$services$canvas_collaboration$discussions$$$function__6_command+0x43d4>
10069d68c:     	cbz	x21, 0x10069d75c <_impl_backend$services$canvas_collaboration$discussions$$$function__6_command+0x43e8>
10069d690:     	ldr	x8, [x21]
10069d694:     	subs	x8, x8, #0x1
10069d698:     	str	x8, [x21]
10069d69c:     	b.ne	0x10069d6b0 <_impl_backend$services$canvas_collaboration$discussions$$$function__6_command+0x433c>
10069d6a0:     	ldr	x8, [x21, #0x8]
10069d6a4:     	ldr	x8, [x8, #0x30]
10069d6a8:     	mov	x0, x21
10069d6ac:     	blr	x8
10069d6b0:     	ldur	q0, [x29, #-0xb0]
10069d6b4:     	stur	q0, [x29, #-0xf0]
10069d6b8:     	ldur	x8, [x29, #-0xa0]
10069d6bc:     	stur	x8, [x29, #-0xe0]
10069d6c0:     	stp	xzr, xzr, [x29, #-0xc8]
10069d6c4:     	stur	xzr, [x29, #-0xd0]
10069d6c8:     	ldr	x8, [x21]
10069d6cc:     	subs	x8, x8, #0x1
10069d6d0:     	str	x8, [x21]
10069d6d4:     	b.ne	0x10069cff8 <_impl_backend$services$canvas_collaboration$discussions$$$function__6_command+0x3c84>
10069d6d8:     	ldr	x8, [x21, #0x8]
10069d6dc:     	ldr	x8, [x8, #0x30]
10069d6e0:     	mov	x0, x21
10069d6e4:     	blr	x8
10069d6e8:     	b	0x10069cff8 <_impl_backend$services$canvas_collaboration$discussions$$$function__6_command+0x3c84>
10069d6ec:     	adrp	x8, 0x1025fc000 <__MergedGlobals.124+0x580>
10069d6f0:     	ldr	x2, [x8, #0x770]
10069d6f4:     	sub	x1, x29, #0xd0
10069d6f8:     	mov	x0, x27
10069d6fc:     	bl	0x10256ea78 <_RAISE_CURRENT_EXCEPTION_NAME_ERROR>
10069d700:     	mov	x28, #0x0               ; =0
10069d704:     	mov	x25, #0x0               ; =0
10069d708:     	mov	x14, #0x0               ; =0
10069d70c:     	mov	x15, #0x0               ; =0
10069d710:     	mov	x12, #0x0               ; =0
10069d714:     	mov	x13, #0x0               ; =0
10069d718:     	str	xzr, [sp, #0x110]
10069d71c:     	str	xzr, [sp, #0x150]
10069d720:     	b	0x10069c928 <_impl_backend$services$canvas_collaboration$discussions$$$function__6_command+0x35b4>
10069d724:     	ldr	x8, [x26, #0x8]
10069d728:     	ldr	x8, [x8, #0x30]
10069d72c:     	mov	x0, x26
10069d730:     	blr	x8
10069d734:     	ldr	x9, [sp, #0x150]
10069d738:     	ldr	x8, [x9]
10069d73c:     	subs	x8, x8, #0x1
10069d740:     	str	x8, [x9]
10069d744:     	b.ne	0x10069d68c <_impl_backend$services$canvas_collaboration$discussions$$$function__6_command+0x4318>
10069d748:     	ldr	x0, [sp, #0x150]
10069d74c:     	ldr	x8, [x0, #0x8]
10069d750:     	ldr	x8, [x8, #0x30]
10069d754:     	blr	x8
10069d758:     	cbnz	x21, 0x10069d690 <_impl_backend$services$canvas_collaboration$discussions$$$function__6_command+0x431c>
10069d75c:     	ldur	q0, [x29, #-0xb0]
10069d760:     	stur	q0, [x29, #-0xf0]
10069d764:     	ldur	x8, [x29, #-0xa0]
10069d768:     	stur	x8, [x29, #-0xe0]
10069d76c:     	b	0x10069cff8 <_impl_backend$services$canvas_collaboration$discussions$$$function__6_command+0x3c84>
10069d770:     	adrp	x8, 0x1025fc000 <__MergedGlobals.124+0x580>
10069d774:     	ldr	x2, [x8, #0x770]
10069d778:     	b	0x10069d784 <_impl_backend$services$canvas_collaboration$discussions$$$function__6_command+0x4410>
10069d77c:     	adrp	x8, 0x1025fc000 <__MergedGlobals.124+0x580>
10069d780:     	ldr	x2, [x8, #0x778]
10069d784:     	sub	x1, x29, #0xd0
10069d788:     	mov	x0, x27
10069d78c:     	bl	0x10256ea78 <_RAISE_CURRENT_EXCEPTION_NAME_ERROR>
10069d790:     	mov	x16, #0x0               ; =0
10069d794:     	mov	x28, #0x0               ; =0
10069d798:     	mov	x25, #0x0               ; =0
10069d79c:     	str	xzr, [sp, #0x110]
10069d7a0:     	str	xzr, [sp, #0x150]
10069d7a4:     	b	0x10069cc30 <_impl_backend$services$canvas_collaboration$discussions$$$function__6_command+0x38bc>
10069d7a8:     	ldr	q0, [x27, #0x60]
10069d7ac:     	stur	q0, [x29, #-0xd0]
10069d7b0:     	ldr	x8, [x27, #0x70]
10069d7b4:     	stur	x8, [x29, #-0xc0]
10069d7b8:     	stp	xzr, xzr, [x27, #0x68]
10069d7bc:     	str	xzr, [x27, #0x60]
10069d7c0:     	ldr	x8, [x23]
10069d7c4:     	subs	x8, x8, #0x1
10069d7c8:     	str	x8, [x23]
10069d7cc:     	b.ne	0x10069d0c8 <_impl_backend$services$canvas_collaboration$discussions$$$function__6_command+0x3d54>
10069d7d0:     	ldr	x8, [x23, #0x8]
10069d7d4:     	ldr	x8, [x8, #0x30]
10069d7d8:     	mov	x0, x23
10069d7dc:     	b	0x10069d0c4 <_impl_backend$services$canvas_collaboration$discussions$$$function__6_command+0x3d50>
10069d7e0:     	adrp	x8, 0x1025fc000 <__MergedGlobals.124+0x580>
10069d7e4:     	ldr	x2, [x8, #0x770]
10069d7e8:     	sub	x1, x29, #0xd0
10069d7ec:     	mov	x0, x27
10069d7f0:     	bl	0x10256ea78 <_RAISE_CURRENT_EXCEPTION_NAME_ERROR>
10069d7f4:     	b	0x10069d0c8 <_impl_backend$services$canvas_collaboration$discussions$$$function__6_command+0x3d54>
10069d7f8:     	adrp	x8, 0x1025fc000 <__MergedGlobals.124+0x580>
10069d7fc:     	ldr	x2, [x8, #0x6f0]
10069d800:     	sub	x1, x29, #0xd0
10069d804:     	mov	x0, x27
10069d808:     	bl	0x10256ea78 <_RAISE_CURRENT_EXCEPTION_NAME_ERROR>
10069d80c:     	b	0x10069ce3c <_impl_backend$services$canvas_collaboration$discussions$$$function__6_command+0x3ac8>
10069d810:     	ldr	x8, [x23, #0x8]
10069d814:     	ldr	x8, [x8, #0x30]
10069d818:     	mov	x0, x23
10069d81c:     	blr	x8
10069d820:     	ldr	x8, [x24]
10069d824:     	subs	x8, x8, #0x1
10069d828:     	str	x8, [x24]
10069d82c:     	b.ne	0x10069d494 <_impl_backend$services$canvas_collaboration$discussions$$$function__6_command+0x4120>
10069d830:     	ldr	x8, [x24, #0x8]
10069d834:     	ldr	x8, [x8, #0x30]
10069d838:     	mov	x0, x24
10069d83c:     	blr	x8
10069d840:     	cbz	x21, 0x10069e778 <_impl_backend$services$canvas_collaboration$discussions$$$function__6_command+0x5404>
10069d844:     	mov	x0, x21
10069d848:     	bl	0x100694c88 <_CHECK_IF_TRUE>
10069d84c:     	cmp	w0, #0x1
10069d850:     	b.ne	0x10069d088 <_impl_backend$services$canvas_collaboration$discussions$$$function__6_command+0x3d14>
10069d854:     	ldr	x8, [x21]
10069d858:     	subs	x8, x8, #0x1
10069d85c:     	str	x8, [x21]
10069d860:     	b.ne	0x10069d874 <_impl_backend$services$canvas_collaboration$discussions$$$function__6_command+0x4500>
10069d864:     	ldr	x8, [x21, #0x8]
10069d868:     	ldr	x8, [x8, #0x30]
10069d86c:     	mov	x0, x21
10069d870:     	blr	x8
10069d874:     	bl	0x1006948fc <_module_var_accessor_backend$services$canvas_collaboration$discussions$json>
10069d878:     	cbz	x0, 0x10069e7a8 <_impl_backend$services$canvas_collaboration$discussions$$$function__6_command+0x5434>
10069d87c:     	mov	x1, x0
10069d880:     	adrp	x8, 0x1025fc000 <__MergedGlobals.124+0x580>
10069d884:     	ldr	x2, [x8, #0x728]
10069d888:     	mov	x0, x27
10069d88c:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
10069d890:     	cbz	x0, 0x10069e778 <_impl_backend$services$canvas_collaboration$discussions$$$function__6_command+0x5404>
10069d894:     	mov	x21, x0
10069d898:     	adrp	x8, 0x1025fc000 <__MergedGlobals.124+0x580>
10069d89c:     	ldr	x2, [x8, #0x730]
10069d8a0:     	mov	x0, x27
10069d8a4:     	mov	x1, x25
10069d8a8:     	bl	0x100694a20 <_LOOKUP_SUBSCRIPT>
10069d8ac:     	cbz	x0, 0x10069d090 <_impl_backend$services$canvas_collaboration$discussions$$$function__6_command+0x3d1c>
10069d8b0:     	mov	x24, x0
10069d8b4:     	mov	w8, #0x44               ; =68
10069d8b8:     	str	w8, [x22, #0x28]
10069d8bc:     	mov	x0, x27
10069d8c0:     	mov	x1, x21
10069d8c4:     	mov	x2, x24
10069d8c8:     	bl	0x10256a528 <_CALL_FUNCTION_WITH_SINGLE_ARG>
10069d8cc:     	mov	x23, x0
10069d8d0:     	ldr	x8, [x21]
10069d8d4:     	subs	x8, x8, #0x1
10069d8d8:     	str	x8, [x21]
10069d8dc:     	b.eq	0x10069e744 <_impl_backend$services$canvas_collaboration$discussions$$$function__6_command+0x53d0>
10069d8e0:     	ldr	x8, [x24]
10069d8e4:     	subs	x8, x8, #0x1
10069d8e8:     	str	x8, [x24]
10069d8ec:     	b.eq	0x10069e764 <_impl_backend$services$canvas_collaboration$discussions$$$function__6_command+0x53f0>
10069d8f0:     	cbz	x23, 0x10069e778 <_impl_backend$services$canvas_collaboration$discussions$$$function__6_command+0x5404>
10069d8f4:     	mov	x0, x23
10069d8f8:     	ldr	x1, [sp, #0xd0]
10069d8fc:     	bl	0x102430b38 <_RICH_COMPARE_EQ_OBJECT_OBJECT_OBJECT>
10069d900:     	mov	x21, x0
10069d904:     	ldr	x8, [x23]
10069d908:     	subs	x8, x8, #0x1
10069d90c:     	str	x8, [x23]
10069d910:     	b.ne	0x10069d924 <_impl_backend$services$canvas_collaboration$discussions$$$function__6_command+0x45b0>
10069d914:     	ldr	x8, [x23, #0x8]
10069d918:     	ldr	x8, [x8, #0x30]
10069d91c:     	mov	x0, x23
10069d920:     	blr	x8
10069d924:     	cbz	x21, 0x10069e778 <_impl_backend$services$canvas_collaboration$discussions$$$function__6_command+0x5404>
10069d928:     	adrp	x8, 0x1025fc000 <__MergedGlobals.124+0x580>
10069d92c:     	add	x8, x8, #0x828
10069d930:     	ldr	x9, [x8, #0x10]
10069d934:     	mov	w10, #0x44              ; =68
10069d938:     	str	w10, [x22, #0x28]
10069d93c:     	stur	x21, [x29, #-0xb0]
10069d940:     	ldr	q0, [x8]
10069d944:     	stur	q0, [x29, #-0xa8]
10069d948:     	stur	x9, [x29, #-0x98]
10069d94c:     	sub	x2, x29, #0xb0
10069d950:     	mov	x0, x27
10069d954:     	mov	x1, x20
10069d958:     	bl	0x10256cfac <_CALL_FUNCTION_WITH_ARGS4>
10069d95c:     	mov	x20, x0
10069d960:     	ldr	x8, [x21]
10069d964:     	subs	x8, x8, #0x1
10069d968:     	str	x8, [x21]
10069d96c:     	b.ne	0x10069d980 <_impl_backend$services$canvas_collaboration$discussions$$$function__6_command+0x460c>
10069d970:     	ldr	x8, [x21, #0x8]
10069d974:     	ldr	x8, [x8, #0x30]
10069d978:     	mov	x0, x21
10069d97c:     	blr	x8
10069d980:     	cbz	x20, 0x10069e778 <_impl_backend$services$canvas_collaboration$discussions$$$function__6_command+0x5404>
10069d984:     	ldr	x8, [x20]
10069d988:     	subs	x8, x8, #0x1
10069d98c:     	str	x8, [x20]
10069d990:     	b.ne	0x10069d9a4 <_impl_backend$services$canvas_collaboration$discussions$$$function__6_command+0x4630>
10069d994:     	ldr	x8, [x20, #0x8]
10069d998:     	ldr	x8, [x8, #0x30]
10069d99c:     	mov	x0, x20
10069d9a0:     	blr	x8
10069d9a4:     	adrp	x21, 0x1025fc000 <__MergedGlobals.124+0x580>
10069d9a8:     	ldr	x20, [x21, #0x738]
10069d9ac:     	bl	0x100699250 <_module_var_accessor_backend$services$canvas_collaboration$discussions$revision>
10069d9b0:     	cbz	x0, 0x10069e6ec <_impl_backend$services$canvas_collaboration$discussions$$$function__6_command+0x5378>
10069d9b4:     	mov	x1, x0
10069d9b8:     	mov	w8, #0x45               ; =69
10069d9bc:     	str	w8, [x22, #0x28]
10069d9c0:     	ldp	x8, x9, [sp, #0x140]
10069d9c4:     	stp	x9, x8, [x29, #-0xb0]
10069d9c8:     	sub	x2, x29, #0xb0
10069d9cc:     	mov	x0, x27
10069d9d0:     	bl	0x10256ac34 <_CALL_FUNCTION_WITH_ARGS2>
10069d9d4:     	cbz	x0, 0x10069da24 <_impl_backend$services$canvas_collaboration$discussions$$$function__6_command+0x46b0>
10069d9d8:     	mov	x21, x0
10069d9dc:     	mov	w0, #0x1                ; =1
10069d9e0:     	bl	0x102592fd0 <dyld_stub_binder+0x102592fd0>
10069d9e4:     	mov	x24, x0
10069d9e8:     	mov	x1, x20
10069d9ec:     	mov	x2, x21
10069d9f0:     	bl	0x102592904 <dyld_stub_binder+0x102592904>
10069d9f4:     	ldr	x8, [x21]
10069d9f8:     	subs	x8, x8, #0x1
10069d9fc:     	str	x8, [x21]
10069da00:     	b.ne	0x10069da14 <_impl_backend$services$canvas_collaboration$discussions$$$function__6_command+0x46a0>
10069da04:     	ldr	x8, [x21, #0x8]
10069da08:     	ldr	x8, [x8, #0x30]
10069da0c:     	mov	x0, x21
10069da10:     	blr	x8
10069da14:     	str	xzr, [sp, #0x118]
10069da18:     	mov	x28, #0x0               ; =0
10069da1c:     	str	xzr, [sp, #0xe8]
10069da20:     	b	0x10069b354 <_impl_backend$services$canvas_collaboration$discussions$$$function__6_command+0x1fe0>
10069da24:     	mov	x16, #0x0               ; =0
10069da28:     	mov	x28, #0x0               ; =0
10069da2c:     	str	xzr, [sp, #0x110]
10069da30:     	str	xzr, [sp, #0x150]
10069da34:     	ldr	q0, [x27, #0x60]
10069da38:     	stur	q0, [x29, #-0xd0]
10069da3c:     	ldr	x8, [x27, #0x70]
10069da40:     	stur	x8, [x29, #-0xc0]
10069da44:     	stp	xzr, xzr, [x27, #0x68]
10069da48:     	str	xzr, [x27, #0x60]
10069da4c:     	mov	w1, #0x45               ; =69
10069da50:     	b	0x10069cefc <_impl_backend$services$canvas_collaboration$discussions$$$function__6_command+0x3b88>
10069da54:     	adrp	x0, 0x102599000 <dyld_stub_binder+0x102599000>
10069da58:     	add	x0, x0, #0x9c7
10069da5c:     	mov	x1, x26
10069da60:     	bl	0x102406f00 <_SET_CURRENT_EXCEPTION_TYPE_COMPLAINT>
10069da64:     	mov	x0, x27
10069da68:     	bl	0x100693174 <_CHECK_AND_CLEAR_STOP_ITERATION_OCCURRED>
10069da6c:     	tbz	w0, #0x0, 0x10069daac <_impl_backend$services$canvas_collaboration$discussions$$$function__6_command+0x4738>
10069da70:     	ldr	x9, [sp, #0x150]
10069da74:     	ldr	x8, [x9]
10069da78:     	add	x8, x8, #0x1
10069da7c:     	str	x8, [x9]
10069da80:     	ldr	x8, [x26]
10069da84:     	subs	x8, x8, #0x1
10069da88:     	str	x8, [x26]
10069da8c:     	b.eq	0x10069dabc <_impl_backend$services$canvas_collaboration$discussions$$$function__6_command+0x4748>
10069da90:     	ldr	x9, [sp, #0x150]
10069da94:     	ldr	x8, [x9]
10069da98:     	subs	x8, x8, #0x1
10069da9c:     	str	x8, [x9]
10069daa0:     	b.eq	0x10069dae0 <_impl_backend$services$canvas_collaboration$discussions$$$function__6_command+0x476c>
10069daa4:     	cbnz	x21, 0x10069daf4 <_impl_backend$services$canvas_collaboration$discussions$$$function__6_command+0x4780>
10069daa8:     	b	0x10069db34 <_impl_backend$services$canvas_collaboration$discussions$$$function__6_command+0x47c0>
10069daac:     	mov	x8, x27
10069dab0:     	ldr	x9, [x8, #0x60]!
10069dab4:     	stur	x9, [x29, #-0xd0]
10069dab8:     	b	0x10069d648 <_impl_backend$services$canvas_collaboration$discussions$$$function__6_command+0x42d4>
10069dabc:     	ldr	x8, [x26, #0x8]
10069dac0:     	ldr	x8, [x8, #0x30]
10069dac4:     	mov	x0, x26
10069dac8:     	blr	x8
10069dacc:     	ldr	x9, [sp, #0x150]
10069dad0:     	ldr	x8, [x9]
10069dad4:     	subs	x8, x8, #0x1
10069dad8:     	str	x8, [x9]
10069dadc:     	b.ne	0x10069daa4 <_impl_backend$services$canvas_collaboration$discussions$$$function__6_command+0x4730>
10069dae0:     	ldr	x0, [sp, #0x150]
10069dae4:     	ldr	x8, [x0, #0x8]
10069dae8:     	ldr	x8, [x8, #0x30]
10069daec:     	blr	x8
10069daf0:     	cbz	x21, 0x10069db34 <_impl_backend$services$canvas_collaboration$discussions$$$function__6_command+0x47c0>
10069daf4:     	ldr	x8, [x21]
10069daf8:     	subs	x8, x8, #0x1
10069dafc:     	str	x8, [x21]
10069db00:     	b.ne	0x10069db18 <_impl_backend$services$canvas_collaboration$discussions$$$function__6_command+0x47a4>
10069db04:     	ldr	x8, [x21, #0x8]
10069db08:     	ldr	x8, [x8, #0x30]
10069db0c:     	mov	x0, x21
10069db10:     	blr	x8
10069db14:     	ldr	x8, [x21]
10069db18:     	subs	x8, x8, #0x1
10069db1c:     	str	x8, [x21]
10069db20:     	b.ne	0x10069db34 <_impl_backend$services$canvas_collaboration$discussions$$$function__6_command+0x47c0>
10069db24:     	ldr	x8, [x21, #0x8]
10069db28:     	ldr	x8, [x8, #0x30]
10069db2c:     	mov	x0, x21
10069db30:     	blr	x8
10069db34:     	ldr	x8, [sp, #0x120]
10069db38:     	ldr	x0, [x8, #0x10]
10069db3c:     	ldr	x9, [sp, #0x150]
10069db40:     	str	x9, [x8, #0x10]
10069db44:     	cbz	x0, 0x10069db64 <_impl_backend$services$canvas_collaboration$discussions$$$function__6_command+0x47f0>
10069db48:     	ldr	x8, [x0]
10069db4c:     	subs	x8, x8, #0x1
10069db50:     	str	x8, [x0]
10069db54:     	b.ne	0x10069db64 <_impl_backend$services$canvas_collaboration$discussions$$$function__6_command+0x47f0>
10069db58:     	ldr	x8, [x0, #0x8]
10069db5c:     	ldr	x8, [x8, #0x30]
10069db60:     	blr	x8
10069db64:     	bl	0x10069ea68 <_module_var_accessor_backend$services$canvas_collaboration$discussions$require>
10069db68:     	cbz	x0, 0x10069e7b4 <_impl_backend$services$canvas_collaboration$discussions$$$function__6_command+0x5440>
10069db6c:     	mov	x20, x0
10069db70:     	ldr	x0, [sp, #0xd0]
10069db74:     	bl	0x1024941ec <_MAKE_ITERATOR>
10069db78:     	cbz	x0, 0x10069dcbc <_impl_backend$services$canvas_collaboration$discussions$$$function__6_command+0x4948>
10069db7c:     	mov	x21, x0
10069db80:     	bl	0x1024089e8 <_Nuitka_Cell_New0>
10069db84:     	ldr	x9, [sp, #0x120]
10069db88:     	stp	x0, x9, [x29, #-0xb0]
10069db8c:     	ldr	x8, [x9]
10069db90:     	add	x8, x8, #0x1
10069db94:     	str	x8, [x9]
10069db98:     	sub	x0, x29, #0xb0
10069db9c:     	bl	0x10069ed80 <_MAKE_GENERATOR_backend$services$canvas_collaboration$discussions$$$function__6_command$$$genexpr__2_genexpr>
10069dba0:     	mov	x24, x0
10069dba4:     	ldr	x8, [x21]
10069dba8:     	subs	x8, x8, #0x1
10069dbac:     	str	x8, [x21]
10069dbb0:     	b.ne	0x10069dbc4 <_impl_backend$services$canvas_collaboration$discussions$$$function__6_command+0x4850>
10069dbb4:     	ldr	x8, [x21, #0x8]
10069dbb8:     	ldr	x8, [x8, #0x30]
10069dbbc:     	mov	x0, x21
10069dbc0:     	blr	x8
10069dbc4:     	mov	x0, x27
10069dbc8:     	mov	x1, x24
10069dbcc:     	bl	0x10256f960 <_BUILTIN_ALL>
10069dbd0:     	mov	x21, x0
10069dbd4:     	ldr	x8, [x24]
10069dbd8:     	subs	x8, x8, #0x1
10069dbdc:     	str	x8, [x24]
10069dbe0:     	b.ne	0x10069dbf4 <_impl_backend$services$canvas_collaboration$discussions$$$function__6_command+0x4880>
10069dbe4:     	ldr	x8, [x24, #0x8]
10069dbe8:     	ldr	x8, [x8, #0x30]
10069dbec:     	mov	x0, x24
10069dbf0:     	blr	x8
10069dbf4:     	cbz	x21, 0x10069dcbc <_impl_backend$services$canvas_collaboration$discussions$$$function__6_command+0x4948>
10069dbf8:     	adrp	x9, 0x1025fc000 <__MergedGlobals.124+0x580>
10069dbfc:     	add	x9, x9, #0x780
10069dc00:     	ldr	x8, [x9]
10069dc04:     	ldr	x9, [x9, #0xc8]
10069dc08:     	mov	w10, #0x47              ; =71
10069dc0c:     	str	w10, [x22, #0x28]
10069dc10:     	stp	x21, x8, [x29, #-0xb0]
10069dc14:     	stur	x9, [x29, #-0xa0]
10069dc18:     	sub	x2, x29, #0xb0
10069dc1c:     	mov	x0, x27
10069dc20:     	mov	x1, x20
10069dc24:     	bl	0x10256b2c0 <_CALL_FUNCTION_WITH_ARGS3>
10069dc28:     	mov	x20, x0
10069dc2c:     	ldr	x8, [x21]
10069dc30:     	subs	x8, x8, #0x1
10069dc34:     	str	x8, [x21]
10069dc38:     	b.ne	0x10069dc4c <_impl_backend$services$canvas_collaboration$discussions$$$function__6_command+0x48d8>
10069dc3c:     	ldr	x8, [x21, #0x8]
10069dc40:     	ldr	x8, [x8, #0x30]
10069dc44:     	mov	x0, x21
10069dc48:     	blr	x8
10069dc4c:     	cbz	x20, 0x10069dcbc <_impl_backend$services$canvas_collaboration$discussions$$$function__6_command+0x4948>
10069dc50:     	ldr	x8, [x20]
10069dc54:     	subs	x8, x8, #0x1
10069dc58:     	str	x8, [x20]
10069dc5c:     	b.ne	0x10069dc70 <_impl_backend$services$canvas_collaboration$discussions$$$function__6_command+0x48fc>
10069dc60:     	ldr	x8, [x20, #0x8]
10069dc64:     	ldr	x8, [x8, #0x30]
10069dc68:     	mov	x0, x20
10069dc6c:     	blr	x8
10069dc70:     	ldr	x0, [sp, #0xc8]
10069dc74:     	ldr	x1, [sp, #0xd8]
10069dc78:     	bl	0x1025898b4 <_RICH_COMPARE_NE_NBOOL_OBJECT_OBJECT>
10069dc7c:     	cmp	w0, #0x1
10069dc80:     	b.eq	0x10069dcec <_impl_backend$services$canvas_collaboration$discussions$$$function__6_command+0x4978>
10069dc84:     	cmn	w0, #0x1
10069dc88:     	b.ne	0x10069deb8 <_impl_backend$services$canvas_collaboration$discussions$$$function__6_command+0x4b44>
10069dc8c:     	mov	x16, #0x0               ; =0
10069dc90:     	mov	x28, #0x0               ; =0
10069dc94:     	str	xzr, [sp, #0x110]
10069dc98:     	str	xzr, [sp, #0x150]
10069dc9c:     	ldr	q0, [x27, #0x60]
10069dca0:     	stur	q0, [x29, #-0xd0]
10069dca4:     	ldr	x8, [x27, #0x70]
10069dca8:     	stur	x8, [x29, #-0xc0]
10069dcac:     	stp	xzr, xzr, [x27, #0x68]
10069dcb0:     	str	xzr, [x27, #0x60]
10069dcb4:     	mov	w1, #0x48               ; =72
10069dcb8:     	b	0x10069cefc <_impl_backend$services$canvas_collaboration$discussions$$$function__6_command+0x3b88>
10069dcbc:     	mov	x16, #0x0               ; =0
10069dcc0:     	mov	x28, #0x0               ; =0
10069dcc4:     	str	xzr, [sp, #0x110]
10069dcc8:     	str	xzr, [sp, #0x150]
10069dccc:     	ldr	q0, [x27, #0x60]
10069dcd0:     	stur	q0, [x29, #-0xd0]
10069dcd4:     	ldr	x8, [x27, #0x70]
10069dcd8:     	stur	x8, [x29, #-0xc0]
10069dcdc:     	stp	xzr, xzr, [x27, #0x68]
10069dce0:     	str	xzr, [x27, #0x60]
10069dce4:     	mov	w1, #0x47               ; =71
10069dce8:     	b	0x10069cefc <_impl_backend$services$canvas_collaboration$discussions$$$function__6_command+0x3b88>
10069dcec:     	ldr	x21, [x23, #0x220]
10069dcf0:     	mov	x0, x27
10069dcf4:     	mov	w1, #0x3                ; =3
10069dcf8:     	bl	0x102416350 <_MAKE_TUPLE_EMPTY>
10069dcfc:     	mov	x20, x0
10069dd00:     	ldr	x9, [sp, #0x140]
10069dd04:     	ldr	x8, [x9]
10069dd08:     	add	x8, x8, #0x1
10069dd0c:     	str	x8, [x9]
10069dd10:     	str	x9, [x0, #0x18]
10069dd14:     	ldr	x9, [sp, #0xf8]
10069dd18:     	ldr	x8, [x9]
10069dd1c:     	add	x8, x8, #0x1
10069dd20:     	str	x8, [x9]
10069dd24:     	str	x9, [x0, #0x20]
10069dd28:     	ldr	x9, [sp, #0xc8]
10069dd2c:     	ldr	x8, [x9]
10069dd30:     	add	x8, x8, #0x1
10069dd34:     	str	x8, [x9]
10069dd38:     	str	x9, [x0, #0x28]
10069dd3c:     	mov	w8, #0x49               ; =73
10069dd40:     	str	w8, [x22, #0x28]
10069dd44:     	stp	x21, x0, [x29, #-0xb0]
10069dd48:     	ldr	x2, [x23]
10069dd4c:     	sub	x3, x29, #0xb0
10069dd50:     	mov	x0, x27
10069dd54:     	ldr	x1, [sp, #0x148]
10069dd58:     	bl	0x102575604 <_CALL_METHOD_WITH_ARGS2>
10069dd5c:     	mov	x21, x0
10069dd60:     	ldr	x8, [x20]
10069dd64:     	subs	x8, x8, #0x1
10069dd68:     	str	x8, [x20]
10069dd6c:     	b.ne	0x10069dd80 <_impl_backend$services$canvas_collaboration$discussions$$$function__6_command+0x4a0c>
10069dd70:     	ldr	x8, [x20, #0x8]
10069dd74:     	ldr	x8, [x8, #0x30]
10069dd78:     	mov	x0, x20
10069dd7c:     	blr	x8
10069dd80:     	cbz	x21, 0x10069e68c <_impl_backend$services$canvas_collaboration$discussions$$$function__6_command+0x5318>
10069dd84:     	mov	w8, #0x49               ; =73
10069dd88:     	str	w8, [x22, #0x28]
10069dd8c:     	adrp	x8, 0x1025fc000 <__MergedGlobals.124+0x580>
10069dd90:     	ldr	x2, [x8, #0x650]
10069dd94:     	mov	x0, x27
10069dd98:     	mov	x1, x21
10069dd9c:     	bl	0x1025753f4 <_CALL_METHOD_NO_ARGS>
10069dda0:     	str	x0, [sp, #0xe8]
10069dda4:     	ldr	x8, [x21]
10069dda8:     	subs	x8, x8, #0x1
10069ddac:     	str	x8, [x21]
10069ddb0:     	b.ne	0x10069ddc4 <_impl_backend$services$canvas_collaboration$discussions$$$function__6_command+0x4a50>
10069ddb4:     	ldr	x8, [x21, #0x8]
10069ddb8:     	ldr	x8, [x8, #0x30]
10069ddbc:     	mov	x0, x21
10069ddc0:     	blr	x8
10069ddc4:     	ldr	x8, [sp, #0xe8]
10069ddc8:     	cbz	x8, 0x10069e68c <_impl_backend$services$canvas_collaboration$discussions$$$function__6_command+0x5318>
10069ddcc:     	bl	0x10069ea68 <_module_var_accessor_backend$services$canvas_collaboration$discussions$require>
10069ddd0:     	cbz	x0, 0x10069e7e0 <_impl_backend$services$canvas_collaboration$discussions$$$function__6_command+0x546c>
10069ddd4:     	mov	x21, x0
10069ddd8:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
10069dddc:     	ldr	x8, [x8, #0x388]
10069dde0:     	ldr	x9, [sp, #0xe8]
10069dde4:     	cmp	x9, x8
10069dde8:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
10069ddec:     	ldr	x8, [x8, #0x3a0]
10069ddf0:     	csel	x20, x28, x8, eq
10069ddf4:     	mov	x0, x20
10069ddf8:     	bl	0x100694c88 <_CHECK_IF_TRUE>
10069ddfc:     	cmp	w0, #0x1
10069de00:     	b.ne	0x10069de60 <_impl_backend$services$canvas_collaboration$discussions$$$function__6_command+0x4aec>
10069de04:     	adrp	x8, 0x1025fc000 <__MergedGlobals.124+0x580>
10069de08:     	ldr	x2, [x8, #0x858]
10069de0c:     	mov	x0, x27
10069de10:     	ldr	x1, [sp, #0xe8]
10069de14:     	bl	0x100694a20 <_LOOKUP_SUBSCRIPT>
10069de18:     	cbz	x0, 0x10069e6bc <_impl_backend$services$canvas_collaboration$discussions$$$function__6_command+0x5348>
10069de1c:     	mov	x24, x0
10069de20:     	bl	0x100694c88 <_CHECK_IF_TRUE>
10069de24:     	mov	x20, x0
10069de28:     	ldr	x8, [x24]
10069de2c:     	subs	x8, x8, #0x1
10069de30:     	str	x8, [x24]
10069de34:     	b.ne	0x10069de48 <_impl_backend$services$canvas_collaboration$discussions$$$function__6_command+0x4ad4>
10069de38:     	ldr	x8, [x24, #0x8]
10069de3c:     	ldr	x8, [x8, #0x30]
10069de40:     	mov	x0, x24
10069de44:     	blr	x8
10069de48:     	cmn	w20, #0x1
10069de4c:     	b.eq	0x10069e6bc <_impl_backend$services$canvas_collaboration$discussions$$$function__6_command+0x5348>
10069de50:     	cmp	w20, #0x0
10069de54:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
10069de58:     	ldr	x8, [x8, #0x3a0]
10069de5c:     	csel	x20, x8, x28, eq
10069de60:     	adrp	x8, 0x1025fc000 <__MergedGlobals.124+0x580>
10069de64:     	add	x8, x8, #0x838
10069de68:     	ldr	x9, [x8]
10069de6c:     	mov	w10, #0x4a              ; =74
10069de70:     	str	w10, [x22, #0x28]
10069de74:     	stur	x20, [x29, #-0xb0]
10069de78:     	ldur	q0, [x8, #0x28]
10069de7c:     	stur	q0, [x29, #-0xa8]
10069de80:     	stur	x9, [x29, #-0x98]
10069de84:     	sub	x2, x29, #0xb0
10069de88:     	mov	x0, x27
10069de8c:     	mov	x1, x21
10069de90:     	bl	0x10256cfac <_CALL_FUNCTION_WITH_ARGS4>
10069de94:     	cbz	x0, 0x10069e6bc <_impl_backend$services$canvas_collaboration$discussions$$$function__6_command+0x5348>
10069de98:     	ldr	x8, [x0]
10069de9c:     	subs	x8, x8, #0x1
10069dea0:     	str	x8, [x0]
10069dea4:     	b.ne	0x10069debc <_impl_backend$services$canvas_collaboration$discussions$$$function__6_command+0x4b48>
10069dea8:     	ldr	x8, [x0, #0x8]
10069deac:     	ldr	x8, [x8, #0x30]
10069deb0:     	blr	x8
10069deb4:     	b	0x10069debc <_impl_backend$services$canvas_collaboration$discussions$$$function__6_command+0x4b48>
10069deb8:     	str	xzr, [sp, #0xe8]
10069debc:     	bl	0x10069ea68 <_module_var_accessor_backend$services$canvas_collaboration$discussions$require>
10069dec0:     	cbz	x0, 0x10069e808 <_impl_backend$services$canvas_collaboration$discussions$$$function__6_command+0x5494>
10069dec4:     	mov	x21, x0
10069dec8:     	ldr	x20, [x23, #0x240]
10069decc:     	mov	x0, x27
10069ded0:     	mov	w1, #0x2                ; =2
10069ded4:     	bl	0x102416350 <_MAKE_TUPLE_EMPTY>
10069ded8:     	mov	x24, x0
10069dedc:     	ldp	x9, x1, [sp, #0x140]
10069dee0:     	ldr	x8, [x9]
10069dee4:     	add	x8, x8, #0x1
10069dee8:     	str	x8, [x9]
10069deec:     	str	x9, [x0, #0x18]
10069def0:     	ldr	x9, [sp, #0xf8]
10069def4:     	ldr	x8, [x9]
10069def8:     	add	x8, x8, #0x1
10069defc:     	str	x8, [x9]
10069df00:     	str	x9, [x0, #0x20]
10069df04:     	mov	w8, #0x4b               ; =75
10069df08:     	str	w8, [x22, #0x28]
10069df0c:     	stp	x20, x0, [x29, #-0xb0]
10069df10:     	ldr	x2, [x23]
10069df14:     	sub	x3, x29, #0xb0
10069df18:     	mov	x0, x27
10069df1c:     	bl	0x102575604 <_CALL_METHOD_WITH_ARGS2>
10069df20:     	mov	x20, x0
10069df24:     	ldr	x8, [x24]
10069df28:     	subs	x8, x8, #0x1
10069df2c:     	str	x8, [x24]
10069df30:     	b.ne	0x10069df44 <_impl_backend$services$canvas_collaboration$discussions$$$function__6_command+0x4bd0>
10069df34:     	ldr	x8, [x24, #0x8]
10069df38:     	ldr	x8, [x8, #0x30]
10069df3c:     	mov	x0, x24
10069df40:     	blr	x8
10069df44:     	cbz	x20, 0x10069e644 <_impl_backend$services$canvas_collaboration$discussions$$$function__6_command+0x52d0>
10069df48:     	mov	w8, #0x4b               ; =75
10069df4c:     	str	w8, [x22, #0x28]
10069df50:     	adrp	x8, 0x1025fc000 <__MergedGlobals.124+0x580>
10069df54:     	ldr	x2, [x8, #0x650]
10069df58:     	mov	x0, x27
10069df5c:     	mov	x1, x20
10069df60:     	bl	0x1025753f4 <_CALL_METHOD_NO_ARGS>
10069df64:     	mov	x24, x0
10069df68:     	ldr	x8, [x20]
10069df6c:     	subs	x8, x8, #0x1
10069df70:     	str	x8, [x20]
10069df74:     	b.ne	0x10069df88 <_impl_backend$services$canvas_collaboration$discussions$$$function__6_command+0x4c14>
10069df78:     	ldr	x8, [x20, #0x8]
10069df7c:     	ldr	x8, [x8, #0x30]
10069df80:     	mov	x0, x20
10069df84:     	blr	x8
10069df88:     	cbz	x24, 0x10069e644 <_impl_backend$services$canvas_collaboration$discussions$$$function__6_command+0x52d0>
10069df8c:     	adrp	x8, 0x1025d0000 <_Nuitka_Loader_Type+0x30>
10069df90:     	add	x8, x8, #0xf78
10069df94:     	ldr	x2, [x8, #0x10]
10069df98:     	mov	x0, x27
10069df9c:     	mov	x1, x24
10069dfa0:     	mov	x3, #0x0                ; =0
10069dfa4:     	bl	0x10069328c <_LOOKUP_SUBSCRIPT_CONST>
10069dfa8:     	mov	x20, x0
10069dfac:     	ldr	x8, [x24]
10069dfb0:     	subs	x8, x8, #0x1
10069dfb4:     	str	x8, [x24]
10069dfb8:     	b.ne	0x10069dfcc <_impl_backend$services$canvas_collaboration$discussions$$$function__6_command+0x4c58>
10069dfbc:     	ldr	x8, [x24, #0x8]
10069dfc0:     	ldr	x8, [x8, #0x30]
10069dfc4:     	mov	x0, x24
10069dfc8:     	blr	x8
10069dfcc:     	cbz	x20, 0x10069e644 <_impl_backend$services$canvas_collaboration$discussions$$$function__6_command+0x52d0>
10069dfd0:     	adrp	x8, 0x1025fc000 <__MergedGlobals.124+0x580>
10069dfd4:     	ldr	x1, [x8, #0x878]
10069dfd8:     	mov	x0, x20
10069dfdc:     	bl	0x102436590 <_RICH_COMPARE_LT_OBJECT_OBJECT_LONG>
10069dfe0:     	mov	x24, x0
10069dfe4:     	ldr	x8, [x20]
10069dfe8:     	subs	x8, x8, #0x1
10069dfec:     	str	x8, [x20]
10069dff0:     	b.ne	0x10069e004 <_impl_backend$services$canvas_collaboration$discussions$$$function__6_command+0x4c90>
10069dff4:     	ldr	x8, [x20, #0x8]
10069dff8:     	ldr	x8, [x8, #0x30]
10069dffc:     	mov	x0, x20
10069e000:     	blr	x8
10069e004:     	cbz	x24, 0x10069e644 <_impl_backend$services$canvas_collaboration$discussions$$$function__6_command+0x52d0>
10069e008:     	mov	w8, #0x4b               ; =75
10069e00c:     	str	w8, [x22, #0x28]
10069e010:     	stur	x24, [x29, #-0xb0]
10069e014:     	adrp	x8, 0x1025fc000 <__MergedGlobals.124+0x580>
10069e018:     	add	x8, x8, #0x880
10069e01c:     	ldr	q0, [x8]
10069e020:     	stur	q0, [x29, #-0xa8]
10069e024:     	sub	x2, x29, #0xb0
10069e028:     	mov	x0, x27
10069e02c:     	mov	x1, x21
10069e030:     	bl	0x10256b2c0 <_CALL_FUNCTION_WITH_ARGS3>
10069e034:     	mov	x21, x0
10069e038:     	ldr	x8, [x24]
10069e03c:     	subs	x8, x8, #0x1
10069e040:     	str	x8, [x24]
10069e044:     	b.ne	0x10069e058 <_impl_backend$services$canvas_collaboration$discussions$$$function__6_command+0x4ce4>
10069e048:     	ldr	x8, [x24, #0x8]
10069e04c:     	ldr	x8, [x8, #0x30]
10069e050:     	mov	x0, x24
10069e054:     	blr	x8
10069e058:     	cbz	x21, 0x10069e644 <_impl_backend$services$canvas_collaboration$discussions$$$function__6_command+0x52d0>
10069e05c:     	ldr	x8, [x21]
10069e060:     	subs	x8, x8, #0x1
10069e064:     	str	x8, [x21]
10069e068:     	b.ne	0x10069e07c <_impl_backend$services$canvas_collaboration$discussions$$$function__6_command+0x4d08>
10069e06c:     	ldr	x8, [x21, #0x8]
10069e070:     	ldr	x8, [x8, #0x30]
10069e074:     	mov	x0, x21
10069e078:     	blr	x8
10069e07c:     	bl	0x10069ea68 <_module_var_accessor_backend$services$canvas_collaboration$discussions$require>
10069e080:     	cbz	x0, 0x10069e830 <_impl_backend$services$canvas_collaboration$discussions$$$function__6_command+0x54bc>
10069e084:     	mov	x21, x0
10069e088:     	ldr	x28, [x23, #0x260]
10069e08c:     	mov	x0, x27
10069e090:     	mov	w1, #0x1                ; =1
10069e094:     	bl	0x102416350 <_MAKE_TUPLE_EMPTY>
10069e098:     	mov	x24, x0
10069e09c:     	ldp	x9, x1, [sp, #0x140]
10069e0a0:     	ldr	x8, [x9]
10069e0a4:     	add	x8, x8, #0x1
10069e0a8:     	str	x8, [x9]
10069e0ac:     	str	x9, [x0, #0x18]
10069e0b0:     	mov	w8, #0x4c               ; =76
10069e0b4:     	str	w8, [x22, #0x28]
10069e0b8:     	stp	x28, x0, [x29, #-0xb0]
10069e0bc:     	ldr	x2, [x23]
10069e0c0:     	sub	x3, x29, #0xb0
10069e0c4:     	mov	x0, x27
10069e0c8:     	bl	0x102575604 <_CALL_METHOD_WITH_ARGS2>
10069e0cc:     	mov	x23, x0
10069e0d0:     	ldr	x8, [x24]
10069e0d4:     	subs	x8, x8, #0x1
10069e0d8:     	str	x8, [x24]
10069e0dc:     	b.ne	0x10069e0f0 <_impl_backend$services$canvas_collaboration$discussions$$$function__6_command+0x4d7c>
10069e0e0:     	ldr	x8, [x24, #0x8]
10069e0e4:     	ldr	x8, [x8, #0x30]
10069e0e8:     	mov	x0, x24
10069e0ec:     	blr	x8
10069e0f0:     	cbz	x23, 0x10069e714 <_impl_backend$services$canvas_collaboration$discussions$$$function__6_command+0x53a0>
10069e0f4:     	mov	w8, #0x4c               ; =76
10069e0f8:     	str	w8, [x22, #0x28]
10069e0fc:     	adrp	x8, 0x1025fc000 <__MergedGlobals.124+0x580>
10069e100:     	ldr	x2, [x8, #0x650]
10069e104:     	mov	x0, x27
10069e108:     	mov	x1, x23
10069e10c:     	bl	0x1025753f4 <_CALL_METHOD_NO_ARGS>
10069e110:     	mov	x24, x0
10069e114:     	ldr	x8, [x23]
10069e118:     	subs	x8, x8, #0x1
10069e11c:     	str	x8, [x23]
10069e120:     	b.ne	0x10069e134 <_impl_backend$services$canvas_collaboration$discussions$$$function__6_command+0x4dc0>
10069e124:     	ldr	x8, [x23, #0x8]
10069e128:     	ldr	x8, [x8, #0x30]
10069e12c:     	mov	x0, x23
10069e130:     	blr	x8
10069e134:     	cbz	x24, 0x10069e714 <_impl_backend$services$canvas_collaboration$discussions$$$function__6_command+0x53a0>
10069e138:     	adrp	x8, 0x1025d0000 <_Nuitka_Loader_Type+0x30>
10069e13c:     	add	x8, x8, #0xf78
10069e140:     	ldr	x2, [x8, #0x10]
10069e144:     	mov	x0, x27
10069e148:     	mov	x1, x24
10069e14c:     	mov	x3, #0x0                ; =0
10069e150:     	bl	0x10069328c <_LOOKUP_SUBSCRIPT_CONST>
10069e154:     	mov	x26, x0
10069e158:     	ldr	x8, [x24]
10069e15c:     	subs	x8, x8, #0x1
10069e160:     	str	x8, [x24]
10069e164:     	b.ne	0x10069e178 <_impl_backend$services$canvas_collaboration$discussions$$$function__6_command+0x4e04>
10069e168:     	ldr	x8, [x24, #0x8]
10069e16c:     	ldr	x8, [x8, #0x30]
10069e170:     	mov	x0, x24
10069e174:     	blr	x8
10069e178:     	cbz	x26, 0x10069e714 <_impl_backend$services$canvas_collaboration$discussions$$$function__6_command+0x53a0>
10069e17c:     	adrp	x8, 0x1025fc000 <__MergedGlobals.124+0x580>
10069e180:     	ldr	x1, [x8, #0x898]
10069e184:     	mov	x0, x26
10069e188:     	bl	0x102436590 <_RICH_COMPARE_LT_OBJECT_OBJECT_LONG>
10069e18c:     	mov	x23, x0
10069e190:     	ldr	x8, [x26]
10069e194:     	subs	x8, x8, #0x1
10069e198:     	str	x8, [x26]
10069e19c:     	b.ne	0x10069e1b0 <_impl_backend$services$canvas_collaboration$discussions$$$function__6_command+0x4e3c>
10069e1a0:     	ldr	x8, [x26, #0x8]
10069e1a4:     	ldr	x8, [x8, #0x30]
10069e1a8:     	mov	x0, x26
10069e1ac:     	blr	x8
10069e1b0:     	cbz	x23, 0x10069e714 <_impl_backend$services$canvas_collaboration$discussions$$$function__6_command+0x53a0>
10069e1b4:     	adrp	x9, 0x1025fc000 <__MergedGlobals.124+0x580>
10069e1b8:     	add	x9, x9, #0x880
10069e1bc:     	ldr	x8, [x9]
10069e1c0:     	ldr	x9, [x9, #0x20]
10069e1c4:     	mov	w10, #0x4c              ; =76
10069e1c8:     	str	w10, [x22, #0x28]
10069e1cc:     	stp	x23, x8, [x29, #-0xb0]
10069e1d0:     	stur	x9, [x29, #-0xa0]
10069e1d4:     	sub	x2, x29, #0xb0
10069e1d8:     	mov	x0, x27
10069e1dc:     	mov	x1, x21
10069e1e0:     	bl	0x10256b2c0 <_CALL_FUNCTION_WITH_ARGS3>
10069e1e4:     	mov	x21, x0
10069e1e8:     	ldr	x8, [x23]
10069e1ec:     	subs	x8, x8, #0x1
10069e1f0:     	str	x8, [x23]
10069e1f4:     	b.ne	0x10069e208 <_impl_backend$services$canvas_collaboration$discussions$$$function__6_command+0x4e94>
10069e1f8:     	ldr	x8, [x23, #0x8]
10069e1fc:     	ldr	x8, [x8, #0x30]
10069e200:     	mov	x0, x23
10069e204:     	blr	x8
10069e208:     	cbz	x21, 0x10069e714 <_impl_backend$services$canvas_collaboration$discussions$$$function__6_command+0x53a0>
10069e20c:     	ldr	x8, [x21]
10069e210:     	subs	x8, x8, #0x1
10069e214:     	str	x8, [x21]
10069e218:     	b.ne	0x10069e22c <_impl_backend$services$canvas_collaboration$discussions$$$function__6_command+0x4eb8>
10069e21c:     	ldr	x8, [x21, #0x8]
10069e220:     	ldr	x8, [x8, #0x30]
10069e224:     	mov	x0, x21
10069e228:     	blr	x8
10069e22c:     	adrp	x8, 0x1025fc000 <__MergedGlobals.124+0x580>
10069e230:     	ldr	x2, [x8, #0x630]
10069e234:     	mov	x0, x27
10069e238:     	ldr	x1, [sp, #0x148]
10069e23c:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
10069e240:     	cbz	x0, 0x10069e8f8 <_impl_backend$services$canvas_collaboration$discussions$$$function__6_command+0x5584>
10069e244:     	mov	x23, x0
10069e248:     	adrp	x8, 0x1025fc000 <__MergedGlobals.124+0x580>
10069e24c:     	ldr	x20, [x8, #0x8a8]
10069e250:     	mov	x0, x27
10069e254:     	mov	w1, #0x9                ; =9
10069e258:     	bl	0x102416350 <_MAKE_TUPLE_EMPTY>
10069e25c:     	mov	x21, x0
10069e260:     	ldr	x9, [sp, #0x140]
10069e264:     	ldr	x8, [x9]
10069e268:     	add	x8, x8, #0x1
10069e26c:     	str	x8, [x9]
10069e270:     	str	x9, [x0, #0x18]
10069e274:     	ldr	x9, [sp, #0xd8]
10069e278:     	ldr	x8, [x9]
10069e27c:     	add	x8, x8, #0x1
10069e280:     	str	x8, [x9]
10069e284:     	str	x9, [x0, #0x20]
10069e288:     	ldr	x9, [sp, #0xf8]
10069e28c:     	ldr	x8, [x9]
10069e290:     	add	x8, x8, #0x1
10069e294:     	str	x8, [x9]
10069e298:     	str	x9, [x0, #0x28]
10069e29c:     	ldr	x9, [sp, #0xc8]
10069e2a0:     	ldr	x8, [x9]
10069e2a4:     	add	x8, x8, #0x1
10069e2a8:     	str	x8, [x9]
10069e2ac:     	str	x9, [x0, #0x30]
10069e2b0:     	ldp	x9, x1, [sp, #0x128]
10069e2b4:     	ldr	x8, [x9]
10069e2b8:     	add	x8, x8, #0x1
10069e2bc:     	str	x8, [x9]
10069e2c0:     	str	x9, [x0, #0x38]
10069e2c4:     	adrp	x8, 0x1025d0000 <_Nuitka_Loader_Type+0x30>
10069e2c8:     	add	x8, x8, #0xf78
10069e2cc:     	ldr	x2, [x8, #0x168]
10069e2d0:     	mov	x0, x27
10069e2d4:     	bl	0x100694a20 <_LOOKUP_SUBSCRIPT>
10069e2d8:     	cbz	x0, 0x10069e874 <_impl_backend$services$canvas_collaboration$discussions$$$function__6_command+0x5500>
10069e2dc:     	str	x0, [x21, #0x40]
10069e2e0:     	adrp	x8, 0x1025fc000 <__MergedGlobals.124+0x580>
10069e2e4:     	ldr	x2, [x8, #0x7d8]
10069e2e8:     	mov	x0, x27
10069e2ec:     	ldr	x1, [sp, #0xe0]
10069e2f0:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
10069e2f4:     	cbz	x0, 0x10069e874 <_impl_backend$services$canvas_collaboration$discussions$$$function__6_command+0x5500>
10069e2f8:     	mov	x24, x0
10069e2fc:     	mov	w8, #0x4d               ; =77
10069e300:     	str	w8, [x22, #0x28]
10069e304:     	mov	x0, x27
10069e308:     	mov	x1, x24
10069e30c:     	bl	0x102569fa0 <_CALL_FUNCTION_NO_ARGS>
10069e310:     	mov	x26, x0
10069e314:     	ldr	x8, [x24]
10069e318:     	subs	x8, x8, #0x1
10069e31c:     	str	x8, [x24]
10069e320:     	b.ne	0x10069e334 <_impl_backend$services$canvas_collaboration$discussions$$$function__6_command+0x4fc0>
10069e324:     	ldr	x8, [x24, #0x8]
10069e328:     	ldr	x8, [x8, #0x30]
10069e32c:     	mov	x0, x24
10069e330:     	blr	x8
10069e334:     	cbz	x26, 0x10069e874 <_impl_backend$services$canvas_collaboration$discussions$$$function__6_command+0x5500>
10069e338:     	str	x26, [x21, #0x48]
10069e33c:     	bl	0x1006948fc <_module_var_accessor_backend$services$canvas_collaboration$discussions$json>
10069e340:     	cbz	x0, 0x10069e85c <_impl_backend$services$canvas_collaboration$discussions$$$function__6_command+0x54e8>
10069e344:     	mov	x1, x0
10069e348:     	mov	w24, #0x4d              ; =77
10069e34c:     	str	w24, [x22, #0x28]
10069e350:     	adrp	x8, 0x1025fc000 <__MergedGlobals.124+0x580>
10069e354:     	ldr	x2, [x8, #0x668]
10069e358:     	mov	x0, x27
10069e35c:     	ldr	x3, [sp, #0xd0]
10069e360:     	bl	0x102575514 <_CALL_METHOD_WITH_SINGLE_ARG>
10069e364:     	cbz	x0, 0x10069e874 <_impl_backend$services$canvas_collaboration$discussions$$$function__6_command+0x5500>
10069e368:     	str	x0, [x21, #0x50]
10069e36c:     	ldr	x8, [x19]
10069e370:     	add	x8, x8, #0x1
10069e374:     	str	x8, [x19]
10069e378:     	str	x19, [x21, #0x58]
10069e37c:     	str	w24, [x22, #0x28]
10069e380:     	stp	x20, x21, [x29, #-0xb0]
10069e384:     	sub	x2, x29, #0xb0
10069e388:     	mov	x0, x27
10069e38c:     	mov	x1, x23
10069e390:     	bl	0x10256ac34 <_CALL_FUNCTION_WITH_ARGS2>
10069e394:     	mov	x24, x0
10069e398:     	ldr	x8, [x23]
10069e39c:     	subs	x8, x8, #0x1
10069e3a0:     	str	x8, [x23]
10069e3a4:     	b.eq	0x10069e8d4 <_impl_backend$services$canvas_collaboration$discussions$$$function__6_command+0x5560>
10069e3a8:     	ldr	x8, [x21]
10069e3ac:     	subs	x8, x8, #0x1
10069e3b0:     	str	x8, [x21]
10069e3b4:     	b.ne	0x10069e8f4 <_impl_backend$services$canvas_collaboration$discussions$$$function__6_command+0x5580>
10069e3b8:     	ldr	x8, [x21, #0x8]
10069e3bc:     	ldr	x8, [x8, #0x30]
10069e3c0:     	mov	x0, x21
10069e3c4:     	blr	x8
10069e3c8:     	cbz	x24, 0x10069e8f8 <_impl_backend$services$canvas_collaboration$discussions$$$function__6_command+0x5584>
10069e3cc:     	ldr	x8, [x24]
10069e3d0:     	subs	x8, x8, #0x1
10069e3d4:     	str	x8, [x24]
10069e3d8:     	b.ne	0x10069e3ec <_impl_backend$services$canvas_collaboration$discussions$$$function__6_command+0x5078>
10069e3dc:     	ldr	x8, [x24, #0x8]
10069e3e0:     	ldr	x8, [x8, #0x30]
10069e3e4:     	mov	x0, x24
10069e3e8:     	blr	x8
10069e3ec:     	adrp	x8, 0x1025fc000 <__MergedGlobals.124+0x580>
10069e3f0:     	ldr	x21, [x8, #0x8b0]
10069e3f4:     	adrp	x8, 0x1025d0000 <_Nuitka_Loader_Type+0x30>
10069e3f8:     	add	x8, x8, #0xf78
10069e3fc:     	ldr	x2, [x8, #0x348]
10069e400:     	mov	x0, x27
10069e404:     	ldr	x1, [sp, #0xe0]
10069e408:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
10069e40c:     	cbz	x0, 0x10069e928 <_impl_backend$services$canvas_collaboration$discussions$$$function__6_command+0x55b4>
10069e410:     	mov	x24, x0
10069e414:     	mov	w8, #0x4e               ; =78
10069e418:     	str	w8, [x22, #0x28]
10069e41c:     	mov	x0, x27
10069e420:     	mov	x1, x24
10069e424:     	bl	0x102569fa0 <_CALL_FUNCTION_NO_ARGS>
10069e428:     	mov	x23, x0
10069e42c:     	ldr	x8, [x24]
10069e430:     	subs	x8, x8, #0x1
10069e434:     	str	x8, [x24]
10069e438:     	b.ne	0x10069e44c <_impl_backend$services$canvas_collaboration$discussions$$$function__6_command+0x50d8>
10069e43c:     	ldr	x8, [x24, #0x8]
10069e440:     	ldr	x8, [x8, #0x30]
10069e444:     	mov	x0, x24
10069e448:     	blr	x8
10069e44c:     	cbz	x23, 0x10069e928 <_impl_backend$services$canvas_collaboration$discussions$$$function__6_command+0x55b4>
10069e450:     	mov	x0, x27
10069e454:     	mov	x1, x21
10069e458:     	mov	x2, x23
10069e45c:     	bl	0x10241624c <_UNICODE_JOIN>
10069e460:     	mov	x28, x0
10069e464:     	ldr	x8, [x23]
10069e468:     	subs	x8, x8, #0x1
10069e46c:     	str	x8, [x23]
10069e470:     	b.ne	0x10069e484 <_impl_backend$services$canvas_collaboration$discussions$$$function__6_command+0x5110>
10069e474:     	ldr	x8, [x23, #0x8]
10069e478:     	ldr	x8, [x8, #0x30]
10069e47c:     	mov	x0, x23
10069e480:     	blr	x8
10069e484:     	cbz	x28, 0x10069e934 <_impl_backend$services$canvas_collaboration$discussions$$$function__6_command+0x55c0>
10069e488:     	bl	0x100696de4 <_module_var_accessor_backend$services$canvas_collaboration$discussions$record>
10069e48c:     	cbz	x0, 0x10069e960 <_impl_backend$services$canvas_collaboration$discussions$$$function__6_command+0x55ec>
10069e490:     	mov	x26, x0
10069e494:     	adrp	x8, 0x1025d0000 <_Nuitka_Loader_Type+0x30>
10069e498:     	add	x8, x8, #0xf78
10069e49c:     	ldr	x2, [x8, #0x168]
10069e4a0:     	mov	x0, x27
10069e4a4:     	ldr	x1, [sp, #0x130]
10069e4a8:     	bl	0x100694a20 <_LOOKUP_SUBSCRIPT>
10069e4ac:     	cbz	x0, 0x10069e618 <_impl_backend$services$canvas_collaboration$discussions$$$function__6_command+0x52a4>
10069e4b0:     	mov	x23, x0
10069e4b4:     	adrp	x24, 0x1025fc000 <__MergedGlobals.124+0x580>
10069e4b8:     	add	x24, x24, #0x8b8
10069e4bc:     	ldr	x8, [x24]
10069e4c0:     	str	x8, [sp, #0x150]
10069e4c4:     	mov	x0, x27
10069e4c8:     	mov	w1, #0x1                ; =1
10069e4cc:     	bl	0x102411438 <_MAKE_LIST_EMPTY>
10069e4d0:     	mov	x21, x0
10069e4d4:     	ldr	x9, [sp, #0xb8]
10069e4d8:     	ldr	x8, [x9]
10069e4dc:     	add	x8, x8, #0x1
10069e4e0:     	str	x8, [x9]
10069e4e4:     	ldr	x8, [x0, #0x18]
10069e4e8:     	str	x9, [x8]
10069e4ec:     	ldr	x2, [x24, #0x8]
10069e4f0:     	mov	x0, x27
10069e4f4:     	mov	x1, x28
10069e4f8:     	bl	0x100694a20 <_LOOKUP_SUBSCRIPT>
10069e4fc:     	cbz	x0, 0x10069e978 <_impl_backend$services$canvas_collaboration$discussions$$$function__6_command+0x5604>
10069e500:     	mov	x24, x0
10069e504:     	mov	x0, x27
10069e508:     	mov	x1, x28
10069e50c:     	bl	0x10256fa2c <_BUILTIN_LEN>
10069e510:     	mov	x20, x0
10069e514:     	mov	w1, #0x78               ; =120
10069e518:     	bl	0x10243c5dc <_RICH_COMPARE_GT_CBOOL_LONG_DIGIT>
10069e51c:     	str	w0, [sp, #0x118]
10069e520:     	ldr	x8, [x20]
10069e524:     	subs	x8, x8, #0x1
10069e528:     	str	x8, [x20]
10069e52c:     	b.ne	0x10069e540 <_impl_backend$services$canvas_collaboration$discussions$$$function__6_command+0x51cc>
10069e530:     	ldr	x8, [x20, #0x8]
10069e534:     	ldr	x8, [x8, #0x30]
10069e538:     	mov	x0, x20
10069e53c:     	blr	x8
10069e540:     	adrp	x8, 0x1025fc000 <__MergedGlobals.124+0x580>
10069e544:     	add	x8, x8, #0x8c8
10069e548:     	adrp	x9, 0x1025d0000 <_Nuitka_Loader_Type+0x30>
10069e54c:     	add	x9, x9, #0xf78
10069e550:     	add	x9, x9, #0x48
10069e554:     	ldr	w10, [sp, #0x118]
10069e558:     	cmp	w10, #0x0
10069e55c:     	csel	x8, x8, x9, ne
10069e560:     	ldr	x1, [x8]
10069e564:     	mov	x0, x24
10069e568:     	bl	0x1024236d0 <_BINARY_OPERATION_ADD_OBJECT_OBJECT_UNICODE>
10069e56c:     	mov	x20, x0
10069e570:     	ldr	x8, [x24]
10069e574:     	subs	x8, x8, #0x1
10069e578:     	str	x8, [x24]
10069e57c:     	b.ne	0x10069e590 <_impl_backend$services$canvas_collaboration$discussions$$$function__6_command+0x521c>
10069e580:     	ldr	x8, [x24, #0x8]
10069e584:     	ldr	x8, [x8, #0x30]
10069e588:     	mov	x0, x24
10069e58c:     	blr	x8
10069e590:     	cbz	x20, 0x10069e978 <_impl_backend$services$canvas_collaboration$discussions$$$function__6_command+0x5604>
10069e594:     	mov	w8, #0x4f               ; =79
10069e598:     	str	w8, [x22, #0x28]
10069e59c:     	ldp	x8, x9, [sp, #0x140]
10069e5a0:     	stp	x9, x8, [x29, #-0xb0]
10069e5a4:     	ldr	x8, [sp, #0x128]
10069e5a8:     	stp	x8, x23, [x29, #-0xa0]
10069e5ac:     	ldr	x8, [sp, #0x150]
10069e5b0:     	stp	x8, x21, [x29, #-0x90]
10069e5b4:     	ldr	x8, [sp, #0xd0]
10069e5b8:     	stp	x19, x8, [x29, #-0x80]
10069e5bc:     	stur	x20, [x29, #-0x70]
10069e5c0:     	sub	x2, x29, #0xb0
10069e5c4:     	mov	x0, x27
10069e5c8:     	mov	x1, x26
10069e5cc:     	bl	0x102573adc <_CALL_FUNCTION_WITH_ARGS9>
10069e5d0:     	mov	x24, x0
10069e5d4:     	ldr	x8, [x23]
10069e5d8:     	subs	x8, x8, #0x1
10069e5dc:     	str	x8, [x23]
10069e5e0:     	b.eq	0x10069e9e4 <_impl_backend$services$canvas_collaboration$discussions$$$function__6_command+0x5670>
10069e5e4:     	ldr	x8, [x21]
10069e5e8:     	subs	x8, x8, #0x1
10069e5ec:     	str	x8, [x21]
10069e5f0:     	b.ne	0x10069ea04 <_impl_backend$services$canvas_collaboration$discussions$$$function__6_command+0x5690>
10069e5f4:     	ldr	x8, [x21, #0x8]
10069e5f8:     	ldr	x8, [x8, #0x30]
10069e5fc:     	mov	x0, x21
10069e600:     	blr	x8
10069e604:     	ldr	x8, [x20]
10069e608:     	subs	x8, x8, #0x1
10069e60c:     	str	x8, [x20]
10069e610:     	b.eq	0x10069ea14 <_impl_backend$services$canvas_collaboration$discussions$$$function__6_command+0x56a0>
10069e614:     	cbnz	x24, 0x10069ea28 <_impl_backend$services$canvas_collaboration$discussions$$$function__6_command+0x56b4>
10069e618:     	mov	x16, #0x0               ; =0
10069e61c:     	str	xzr, [sp, #0x110]
10069e620:     	str	xzr, [sp, #0x150]
10069e624:     	ldr	q0, [x27, #0x60]
10069e628:     	stur	q0, [x29, #-0xd0]
10069e62c:     	ldr	x8, [x27, #0x70]
10069e630:     	stur	x8, [x29, #-0xc0]
10069e634:     	stp	xzr, xzr, [x27, #0x68]
10069e638:     	str	xzr, [x27, #0x60]
10069e63c:     	mov	w1, #0x4f               ; =79
10069e640:     	b	0x10069e670 <_impl_backend$services$canvas_collaboration$discussions$$$function__6_command+0x52fc>
10069e644:     	mov	x16, #0x0               ; =0
10069e648:     	mov	x28, #0x0               ; =0
10069e64c:     	str	xzr, [sp, #0x110]
10069e650:     	str	xzr, [sp, #0x150]
10069e654:     	ldr	q0, [x27, #0x60]
10069e658:     	stur	q0, [x29, #-0xd0]
10069e65c:     	ldr	x8, [x27, #0x70]
10069e660:     	stur	x8, [x29, #-0xc0]
10069e664:     	stp	xzr, xzr, [x27, #0x68]
10069e668:     	str	xzr, [x27, #0x60]
10069e66c:     	mov	w1, #0x4b               ; =75
10069e670:     	ldr	x0, [sp, #0x158]
10069e674:     	ldr	x9, [sp, #0xf8]
10069e678:     	ldp	x11, x10, [sp, #0xb8]
10069e67c:     	ldp	x13, x12, [sp, #0xd8]
10069e680:     	ldp	x14, x15, [sp, #0xc8]
10069e684:     	ldr	x2, [sp, #0xe8]
10069e688:     	b	0x100699978 <_impl_backend$services$canvas_collaboration$discussions$$$function__6_command+0x604>
10069e68c:     	mov	x16, #0x0               ; =0
10069e690:     	mov	x28, #0x0               ; =0
10069e694:     	str	xzr, [sp, #0x110]
10069e698:     	str	xzr, [sp, #0x150]
10069e69c:     	ldr	q0, [x27, #0x60]
10069e6a0:     	stur	q0, [x29, #-0xd0]
10069e6a4:     	ldr	x8, [x27, #0x70]
10069e6a8:     	stur	x8, [x29, #-0xc0]
10069e6ac:     	stp	xzr, xzr, [x27, #0x68]
10069e6b0:     	str	xzr, [x27, #0x60]
10069e6b4:     	mov	w1, #0x49               ; =73
10069e6b8:     	b	0x10069cefc <_impl_backend$services$canvas_collaboration$discussions$$$function__6_command+0x3b88>
10069e6bc:     	mov	x16, #0x0               ; =0
10069e6c0:     	mov	x28, #0x0               ; =0
10069e6c4:     	str	xzr, [sp, #0x110]
10069e6c8:     	str	xzr, [sp, #0x150]
10069e6cc:     	ldr	q0, [x27, #0x60]
10069e6d0:     	stur	q0, [x29, #-0xd0]
10069e6d4:     	ldr	x8, [x27, #0x70]
10069e6d8:     	stur	x8, [x29, #-0xc0]
10069e6dc:     	stp	xzr, xzr, [x27, #0x68]
10069e6e0:     	str	xzr, [x27, #0x60]
10069e6e4:     	mov	w1, #0x4a               ; =74
10069e6e8:     	b	0x10069e670 <_impl_backend$services$canvas_collaboration$discussions$$$function__6_command+0x52fc>
10069e6ec:     	ldr	x2, [x21, #0x738]
10069e6f0:     	sub	x1, x29, #0xd0
10069e6f4:     	mov	x0, x27
10069e6f8:     	bl	0x10256ea78 <_RAISE_CURRENT_EXCEPTION_NAME_ERROR>
10069e6fc:     	mov	x16, #0x0               ; =0
10069e700:     	mov	x28, #0x0               ; =0
10069e704:     	str	xzr, [sp, #0x110]
10069e708:     	str	xzr, [sp, #0x150]
10069e70c:     	mov	w1, #0x45               ; =69
10069e710:     	b	0x10069cefc <_impl_backend$services$canvas_collaboration$discussions$$$function__6_command+0x3b88>
10069e714:     	mov	x16, #0x0               ; =0
10069e718:     	mov	x28, #0x0               ; =0
10069e71c:     	str	xzr, [sp, #0x110]
10069e720:     	str	xzr, [sp, #0x150]
10069e724:     	ldr	q0, [x27, #0x60]
10069e728:     	stur	q0, [x29, #-0xd0]
10069e72c:     	ldr	x8, [x27, #0x70]
10069e730:     	stur	x8, [x29, #-0xc0]
10069e734:     	stp	xzr, xzr, [x27, #0x68]
10069e738:     	str	xzr, [x27, #0x60]
10069e73c:     	mov	w1, #0x4c               ; =76
10069e740:     	b	0x10069e670 <_impl_backend$services$canvas_collaboration$discussions$$$function__6_command+0x52fc>
10069e744:     	ldr	x8, [x21, #0x8]
10069e748:     	ldr	x8, [x8, #0x30]
10069e74c:     	mov	x0, x21
10069e750:     	blr	x8
10069e754:     	ldr	x8, [x24]
10069e758:     	subs	x8, x8, #0x1
10069e75c:     	str	x8, [x24]
10069e760:     	b.ne	0x10069d8f0 <_impl_backend$services$canvas_collaboration$discussions$$$function__6_command+0x457c>
10069e764:     	ldr	x8, [x24, #0x8]
10069e768:     	ldr	x8, [x8, #0x30]
10069e76c:     	mov	x0, x24
10069e770:     	blr	x8
10069e774:     	cbnz	x23, 0x10069d8f4 <_impl_backend$services$canvas_collaboration$discussions$$$function__6_command+0x4580>
10069e778:     	mov	x16, #0x0               ; =0
10069e77c:     	mov	x28, #0x0               ; =0
10069e780:     	str	xzr, [sp, #0x110]
10069e784:     	str	xzr, [sp, #0x150]
10069e788:     	ldr	q0, [x27, #0x60]
10069e78c:     	stur	q0, [x29, #-0xd0]
10069e790:     	ldr	x8, [x27, #0x70]
10069e794:     	stur	x8, [x29, #-0xc0]
10069e798:     	stp	xzr, xzr, [x27, #0x68]
10069e79c:     	str	xzr, [x27, #0x60]
10069e7a0:     	mov	w1, #0x44               ; =68
10069e7a4:     	b	0x10069cefc <_impl_backend$services$canvas_collaboration$discussions$$$function__6_command+0x3b88>
10069e7a8:     	adrp	x8, 0x1025fc000 <__MergedGlobals.124+0x580>
10069e7ac:     	ldr	x2, [x8, #0x660]
10069e7b0:     	b	0x10069d7e8 <_impl_backend$services$canvas_collaboration$discussions$$$function__6_command+0x4474>
10069e7b4:     	adrp	x8, 0x1025fc000 <__MergedGlobals.124+0x580>
10069e7b8:     	ldr	x2, [x8, #0x770]
10069e7bc:     	sub	x1, x29, #0xd0
10069e7c0:     	mov	x0, x27
10069e7c4:     	bl	0x10256ea78 <_RAISE_CURRENT_EXCEPTION_NAME_ERROR>
10069e7c8:     	mov	x16, #0x0               ; =0
10069e7cc:     	mov	x28, #0x0               ; =0
10069e7d0:     	str	xzr, [sp, #0x110]
10069e7d4:     	str	xzr, [sp, #0x150]
10069e7d8:     	mov	w1, #0x47               ; =71
10069e7dc:     	b	0x10069cefc <_impl_backend$services$canvas_collaboration$discussions$$$function__6_command+0x3b88>
10069e7e0:     	adrp	x8, 0x1025fc000 <__MergedGlobals.124+0x580>
10069e7e4:     	ldr	x2, [x8, #0x770]
10069e7e8:     	sub	x1, x29, #0xd0
10069e7ec:     	mov	x0, x27
10069e7f0:     	bl	0x10256ea78 <_RAISE_CURRENT_EXCEPTION_NAME_ERROR>
10069e7f4:     	mov	x16, #0x0               ; =0
10069e7f8:     	mov	x28, #0x0               ; =0
10069e7fc:     	str	xzr, [sp, #0x110]
10069e800:     	str	xzr, [sp, #0x150]
10069e804:     	b	0x10069e6e4 <_impl_backend$services$canvas_collaboration$discussions$$$function__6_command+0x5370>
10069e808:     	adrp	x8, 0x1025fc000 <__MergedGlobals.124+0x580>
10069e80c:     	ldr	x2, [x8, #0x770]
10069e810:     	sub	x1, x29, #0xd0
10069e814:     	mov	x0, x27
10069e818:     	bl	0x10256ea78 <_RAISE_CURRENT_EXCEPTION_NAME_ERROR>
10069e81c:     	mov	x16, #0x0               ; =0
10069e820:     	mov	x28, #0x0               ; =0
10069e824:     	str	xzr, [sp, #0x110]
10069e828:     	str	xzr, [sp, #0x150]
10069e82c:     	b	0x10069e66c <_impl_backend$services$canvas_collaboration$discussions$$$function__6_command+0x52f8>
10069e830:     	adrp	x8, 0x1025fc000 <__MergedGlobals.124+0x580>
10069e834:     	ldr	x2, [x8, #0x770]
10069e838:     	sub	x1, x29, #0xd0
10069e83c:     	mov	x0, x27
10069e840:     	bl	0x10256ea78 <_RAISE_CURRENT_EXCEPTION_NAME_ERROR>
10069e844:     	mov	x16, #0x0               ; =0
10069e848:     	mov	x28, #0x0               ; =0
10069e84c:     	str	xzr, [sp, #0x110]
10069e850:     	str	xzr, [sp, #0x150]
10069e854:     	mov	w1, #0x4c               ; =76
10069e858:     	b	0x10069e670 <_impl_backend$services$canvas_collaboration$discussions$$$function__6_command+0x52fc>
10069e85c:     	adrp	x8, 0x1025fc000 <__MergedGlobals.124+0x580>
10069e860:     	ldr	x2, [x8, #0x660]
10069e864:     	sub	x1, x29, #0xd0
10069e868:     	mov	x0, x27
10069e86c:     	bl	0x10256ea78 <_RAISE_CURRENT_EXCEPTION_NAME_ERROR>
10069e870:     	b	0x10069e88c <_impl_backend$services$canvas_collaboration$discussions$$$function__6_command+0x5518>
10069e874:     	ldr	q0, [x27, #0x60]
10069e878:     	stur	q0, [x29, #-0xd0]
10069e87c:     	ldr	x8, [x27, #0x70]
10069e880:     	stur	x8, [x29, #-0xc0]
10069e884:     	stp	xzr, xzr, [x27, #0x68]
10069e888:     	str	xzr, [x27, #0x60]
10069e88c:     	ldr	x8, [x23]
10069e890:     	subs	x8, x8, #0x1
10069e894:     	str	x8, [x23]
10069e898:     	b.ne	0x10069e8ac <_impl_backend$services$canvas_collaboration$discussions$$$function__6_command+0x5538>
10069e89c:     	ldr	x8, [x23, #0x8]
10069e8a0:     	ldr	x8, [x8, #0x30]
10069e8a4:     	mov	x0, x23
10069e8a8:     	blr	x8
10069e8ac:     	ldr	x8, [x21]
10069e8b0:     	subs	x8, x8, #0x1
10069e8b4:     	str	x8, [x21]
10069e8b8:     	b.eq	0x10069ea40 <_impl_backend$services$canvas_collaboration$discussions$$$function__6_command+0x56cc>
10069e8bc:     	mov	x16, #0x0               ; =0
10069e8c0:     	mov	x28, #0x0               ; =0
10069e8c4:     	str	xzr, [sp, #0x110]
10069e8c8:     	str	xzr, [sp, #0x150]
10069e8cc:     	mov	w1, #0x4d               ; =77
10069e8d0:     	b	0x10069e670 <_impl_backend$services$canvas_collaboration$discussions$$$function__6_command+0x52fc>
10069e8d4:     	ldr	x8, [x23, #0x8]
10069e8d8:     	ldr	x8, [x8, #0x30]
10069e8dc:     	mov	x0, x23
10069e8e0:     	blr	x8
10069e8e4:     	ldr	x8, [x21]
10069e8e8:     	subs	x8, x8, #0x1
10069e8ec:     	str	x8, [x21]
10069e8f0:     	b.eq	0x10069e3b8 <_impl_backend$services$canvas_collaboration$discussions$$$function__6_command+0x5044>
10069e8f4:     	cbnz	x24, 0x10069e3cc <_impl_backend$services$canvas_collaboration$discussions$$$function__6_command+0x5058>
10069e8f8:     	mov	x16, #0x0               ; =0
10069e8fc:     	mov	x28, #0x0               ; =0
10069e900:     	str	xzr, [sp, #0x110]
10069e904:     	str	xzr, [sp, #0x150]
10069e908:     	ldr	q0, [x27, #0x60]
10069e90c:     	stur	q0, [x29, #-0xd0]
10069e910:     	ldr	x8, [x27, #0x70]
10069e914:     	stur	x8, [x29, #-0xc0]
10069e918:     	stp	xzr, xzr, [x27, #0x68]
10069e91c:     	str	xzr, [x27, #0x60]
10069e920:     	mov	w1, #0x4d               ; =77
10069e924:     	b	0x10069e670 <_impl_backend$services$canvas_collaboration$discussions$$$function__6_command+0x52fc>
10069e928:     	mov	x16, #0x0               ; =0
10069e92c:     	mov	x28, #0x0               ; =0
10069e930:     	b	0x10069e938 <_impl_backend$services$canvas_collaboration$discussions$$$function__6_command+0x55c4>
10069e934:     	mov	x16, #0x0               ; =0
10069e938:     	str	xzr, [sp, #0x110]
10069e93c:     	str	xzr, [sp, #0x150]
10069e940:     	ldr	q0, [x27, #0x60]
10069e944:     	stur	q0, [x29, #-0xd0]
10069e948:     	ldr	x8, [x27, #0x70]
10069e94c:     	stur	x8, [x29, #-0xc0]
10069e950:     	stp	xzr, xzr, [x27, #0x68]
10069e954:     	str	xzr, [x27, #0x60]
10069e958:     	mov	w1, #0x4e               ; =78
10069e95c:     	b	0x10069e670 <_impl_backend$services$canvas_collaboration$discussions$$$function__6_command+0x52fc>
10069e960:     	adrp	x8, 0x1025fc000 <__MergedGlobals.124+0x580>
10069e964:     	ldr	x2, [x8, #0x6f0]
10069e968:     	sub	x1, x29, #0xd0
10069e96c:     	mov	x0, x27
10069e970:     	bl	0x10256ea78 <_RAISE_CURRENT_EXCEPTION_NAME_ERROR>
10069e974:     	b	0x10069e9d0 <_impl_backend$services$canvas_collaboration$discussions$$$function__6_command+0x565c>
10069e978:     	ldr	q0, [x27, #0x60]
10069e97c:     	stur	q0, [x29, #-0xd0]
10069e980:     	ldr	x8, [x27, #0x70]
10069e984:     	stur	x8, [x29, #-0xc0]
10069e988:     	stp	xzr, xzr, [x27, #0x68]
10069e98c:     	str	xzr, [x27, #0x60]
10069e990:     	ldr	x8, [x23]
10069e994:     	subs	x8, x8, #0x1
10069e998:     	str	x8, [x23]
10069e99c:     	b.ne	0x10069e9b0 <_impl_backend$services$canvas_collaboration$discussions$$$function__6_command+0x563c>
10069e9a0:     	ldr	x8, [x23, #0x8]
10069e9a4:     	ldr	x8, [x8, #0x30]
10069e9a8:     	mov	x0, x23
10069e9ac:     	blr	x8
10069e9b0:     	ldr	x8, [x21]
10069e9b4:     	subs	x8, x8, #0x1
10069e9b8:     	str	x8, [x21]
10069e9bc:     	b.ne	0x10069e9d0 <_impl_backend$services$canvas_collaboration$discussions$$$function__6_command+0x565c>
10069e9c0:     	ldr	x8, [x21, #0x8]
10069e9c4:     	ldr	x8, [x8, #0x30]
10069e9c8:     	mov	x0, x21
10069e9cc:     	blr	x8
10069e9d0:     	mov	x16, #0x0               ; =0
10069e9d4:     	str	xzr, [sp, #0x110]
10069e9d8:     	str	xzr, [sp, #0x150]
10069e9dc:     	mov	w1, #0x4f               ; =79
10069e9e0:     	b	0x10069e670 <_impl_backend$services$canvas_collaboration$discussions$$$function__6_command+0x52fc>
10069e9e4:     	ldr	x8, [x23, #0x8]
10069e9e8:     	ldr	x8, [x8, #0x30]
10069e9ec:     	mov	x0, x23
10069e9f0:     	blr	x8
10069e9f4:     	ldr	x8, [x21]
10069e9f8:     	subs	x8, x8, #0x1
10069e9fc:     	str	x8, [x21]
10069ea00:     	b.eq	0x10069e5f4 <_impl_backend$services$canvas_collaboration$discussions$$$function__6_command+0x5280>
10069ea04:     	ldr	x8, [x20]
10069ea08:     	subs	x8, x8, #0x1
10069ea0c:     	str	x8, [x20]
10069ea10:     	b.ne	0x10069e614 <_impl_backend$services$canvas_collaboration$discussions$$$function__6_command+0x52a0>
10069ea14:     	ldr	x8, [x20, #0x8]
10069ea18:     	ldr	x8, [x8, #0x30]
10069ea1c:     	mov	x0, x20
10069ea20:     	blr	x8
10069ea24:     	cbz	x24, 0x10069e618 <_impl_backend$services$canvas_collaboration$discussions$$$function__6_command+0x52a4>
10069ea28:     	str	xzr, [sp, #0x118]
10069ea2c:     	ldr	x8, [x24]
10069ea30:     	subs	x8, x8, #0x1
10069ea34:     	str	x8, [x24]
10069ea38:     	b.ne	0x10069b2e4 <_impl_backend$services$canvas_collaboration$discussions$$$function__6_command+0x1f70>
10069ea3c:     	b	0x10069d2c4 <_impl_backend$services$canvas_collaboration$discussions$$$function__6_command+0x3f50>
10069ea40:     	ldr	x8, [x21, #0x8]
10069ea44:     	ldr	x8, [x8, #0x30]
10069ea48:     	mov	x0, x21
10069ea4c:     	blr	x8
10069ea50:     	mov	x16, #0x0               ; =0
10069ea54:     	mov	x28, #0x0               ; =0
10069ea58:     	str	xzr, [sp, #0x110]
10069ea5c:     	str	xzr, [sp, #0x150]
10069ea60:     	mov	w1, #0x4d               ; =77
10069ea64:     	b	0x10069e670 <_impl_backend$services$canvas_collaboration$discussions$$$function__6_command+0x52fc>

