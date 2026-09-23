; ARM64/Nuitka disassembly recovered from shipped aicanvas-backend
; module: backend.services.custom_provider_documentation_transport
; NOT original source code.

0000000100960b48 <_impl_backend$services$custom_provider_documentation_transport$$$function__2__fetch_remote_document>:
100960b48:     	stp	x28, x27, [sp, #-0x60]!
100960b4c:     	stp	x26, x25, [sp, #0x10]
100960b50:     	stp	x24, x23, [sp, #0x20]
100960b54:     	stp	x22, x21, [sp, #0x30]
100960b58:     	stp	x20, x19, [sp, #0x40]
100960b5c:     	stp	x29, x30, [sp, #0x50]
100960b60:     	add	x29, sp, #0x50
100960b64:     	sub	sp, sp, #0x220
100960b68:     	mov	x22, x0
100960b6c:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100960b70:     	ldr	x8, [x8, #0x10]
100960b74:     	ldr	x8, [x8]
100960b78:     	stur	x8, [x29, #-0x60]
100960b7c:     	ldp	x8, x20, [x2]
100960b80:     	str	x8, [sp, #0xa0]
100960b84:     	ldr	x19, [x2, #0x10]
100960b88:     	stp	xzr, xzr, [x29, #-0xc0]
100960b8c:     	stur	xzr, [x29, #-0xb0]
100960b90:     	adrp	x8, 0x10260b000 <__MergedGlobals.147+0xe18>
100960b94:     	ldr	x23, [x8, #0x8e8]
100960b98:     	cbz	x23, 0x100960bd8 <_impl_backend$services$custom_provider_documentation_transport$$$function__2__fetch_remote_document+0x90>
100960b9c:     	ldr	x8, [x23]
100960ba0:     	cmp	x8, #0x2
100960ba4:     	b.lt	0x100960bb4 <_impl_backend$services$custom_provider_documentation_transport$$$function__2__fetch_remote_document+0x6c>
100960ba8:     	sub	x8, x8, #0x1
100960bac:     	str	x8, [x23]
100960bb0:     	b	0x100960bd8 <_impl_backend$services$custom_provider_documentation_transport$$$function__2__fetch_remote_document+0x90>
100960bb4:     	ldr	x9, [x23, #0x10]
100960bb8:     	cbz	x9, 0x100960c00 <_impl_backend$services$custom_provider_documentation_transport$$$function__2__fetch_remote_document+0xb8>
100960bbc:     	subs	x8, x8, #0x1
100960bc0:     	str	x8, [x23]
100960bc4:     	b.ne	0x100960bd8 <_impl_backend$services$custom_provider_documentation_transport$$$function__2__fetch_remote_document+0x90>
100960bc8:     	ldr	x8, [x23, #0x8]
100960bcc:     	ldr	x8, [x8, #0x30]
100960bd0:     	mov	x0, x23
100960bd4:     	blr	x8
100960bd8:     	adrp	x21, 0x10260b000 <__MergedGlobals.147+0xe18>
100960bdc:     	add	x21, x21, #0x8c8
100960be0:     	ldr	x1, [x21]
100960be4:     	adrp	x8, 0x1025d1000 <_global_constants+0x88>
100960be8:     	ldr	x2, [x8, #0xb90]
100960bec:     	mov	x0, x22
100960bf0:     	mov	w3, #0x78               ; =120
100960bf4:     	bl	0x102407d40 <_MAKE_FUNCTION_FRAME>
100960bf8:     	mov	x23, x0
100960bfc:     	str	x0, [x21, #0x20]
100960c00:     	ldr	x9, [x22, #0x38]
100960c04:     	add	x10, x23, #0x58
100960c08:     	ldr	x8, [x9, #0x8]
100960c0c:     	str	x8, [x23, #0x88]
100960c10:     	str	x10, [x9, #0x8]
100960c14:     	cbz	x8, 0x100960c60 <_impl_backend$services$custom_provider_documentation_transport$$$function__2__fetch_remote_document+0x118>
100960c18:     	ldrb	w9, [x8, #0x45]
100960c1c:     	cmp	w9, #0x1
100960c20:     	b.eq	0x100960c40 <_impl_backend$services$custom_provider_documentation_transport$$$function__2__fetch_remote_document+0xf8>
100960c24:     	ldr	x9, [x8, #0x38]
100960c28:     	ldr	x10, [x8, #0x20]
100960c2c:     	ldrsw	x11, [x10, #0xa8]
100960c30:     	add	x10, x10, x11, lsl #1
100960c34:     	add	x10, x10, #0xb8
100960c38:     	cmp	x9, x10
100960c3c:     	b.lo	0x100960c60 <_impl_backend$services$custom_provider_documentation_transport$$$function__2__fetch_remote_document+0x118>
100960c40:     	ldr	x9, [x23, #0x80]
100960c44:     	cbz	x9, 0x100960c60 <_impl_backend$services$custom_provider_documentation_transport$$$function__2__fetch_remote_document+0x118>
100960c48:     	ldr	x8, [x8, #0x28]
100960c4c:     	str	x8, [x9, #0x10]
100960c50:     	cbz	x8, 0x100960c60 <_impl_backend$services$custom_provider_documentation_transport$$$function__2__fetch_remote_document+0x118>
100960c54:     	ldr	x9, [x8]
100960c58:     	add	x9, x9, #0x1
100960c5c:     	str	x9, [x8]
100960c60:     	str	wzr, [x23, #0x40]
100960c64:     	ldr	x8, [x23]
100960c68:     	add	x8, x8, #0x1
100960c6c:     	str	x8, [x23]
100960c70:     	adrp	x8, 0x1025d1000 <_global_constants+0x88>
100960c74:     	ldr	x0, [x8, #0xb98]
100960c78:     	ldr	x24, [x0, #0x20]
100960c7c:     	ldrb	w8, [x24, #0xa]
100960c80:     	stp	x19, x22, [sp, #0xc0]
100960c84:     	str	x20, [sp, #0xb8]
100960c88:     	cbz	w8, 0x1009615e8 <_impl_backend$services$custom_provider_documentation_transport$$$function__2__fetch_remote_document+0xaa0>
100960c8c:     	ldr	w8, [x24, #0xc]
100960c90:     	cbz	w8, 0x100960cb4 <_impl_backend$services$custom_provider_documentation_transport$$$function__2__fetch_remote_document+0x16c>
100960c94:     	adrp	x9, 0x1025c9000 <__MergedGlobals+0x9c>
100960c98:     	ldr	w10, [x9, #0xbf8]
100960c9c:     	cmp	w8, w10
100960ca0:     	b.ne	0x100960cd8 <_impl_backend$services$custom_provider_documentation_transport$$$function__2__fetch_remote_document+0x190>
100960ca4:     	adrp	x8, 0x10260b000 <__MergedGlobals.147+0xe18>
100960ca8:     	ldr	x0, [x8, #0x8f0]
100960cac:     	tbz	x0, #0x3f, 0x100960cfc <_impl_backend$services$custom_provider_documentation_transport$$$function__2__fetch_remote_document+0x1b4>
100960cb0:     	b	0x100961644 <_impl_backend$services$custom_provider_documentation_transport$$$function__2__fetch_remote_document+0xafc>
100960cb4:     	adrp	x9, 0x1025c9000 <__MergedGlobals+0x9c>
100960cb8:     	ldr	w8, [x9, #0xbf4]
100960cbc:     	add	w10, w8, #0x1
100960cc0:     	str	w10, [x9, #0xbf4]
100960cc4:     	str	w8, [x24, #0xc]
100960cc8:     	adrp	x9, 0x1025c9000 <__MergedGlobals+0x9c>
100960ccc:     	ldr	w10, [x9, #0xbf8]
100960cd0:     	cmp	w8, w10
100960cd4:     	b.eq	0x100960ca4 <_impl_backend$services$custom_provider_documentation_transport$$$function__2__fetch_remote_document+0x15c>
100960cd8:     	str	w8, [x9, #0xbf8]
100960cdc:     	adrp	x21, 0x10260b000 <__MergedGlobals.147+0xe18>
100960ce0:     	add	x21, x21, #0x8f0
100960ce4:     	ldr	x1, [x21, #0x40]
100960ce8:     	ldr	x2, [x1, #0x18]
100960cec:     	mov	x0, x24
100960cf0:     	bl	0x10240ecb4 <_Nuitka_Py_unicodekeys_lookup_unicode>
100960cf4:     	str	x0, [x21]
100960cf8:     	tbnz	x0, #0x3f, 0x100961644 <_impl_backend$services$custom_provider_documentation_transport$$$function__2__fetch_remote_document+0xafc>
100960cfc:     	ldrb	w8, [x24, #0x9]
100960d00:     	mov	w9, #0x1                ; =1
100960d04:     	lsl	x8, x9, x8
100960d08:     	add	x8, x24, x8
100960d0c:     	add	x25, x8, #0x20
100960d10:     	add	x8, x25, x0, lsl #4
100960d14:     	ldr	x21, [x8, #0x8]
100960d18:     	cbz	x21, 0x100961618 <_impl_backend$services$custom_provider_documentation_transport$$$function__2__fetch_remote_document+0xad0>
100960d1c:     	adrp	x28, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100960d20:     	ldr	x28, [x28, #0x3a0]
100960d24:     	cmp	x20, x28
100960d28:     	b.eq	0x100960d7c <_impl_backend$services$custom_provider_documentation_transport$$$function__2__fetch_remote_document+0x234>
100960d2c:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100960d30:     	ldr	x8, [x8, #0x380]
100960d34:     	cmp	x20, x8
100960d38:     	b.eq	0x100960dc4 <_impl_backend$services$custom_provider_documentation_transport$$$function__2__fetch_remote_document+0x27c>
100960d3c:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100960d40:     	ldr	x8, [x8, #0x388]
100960d44:     	cmp	x20, x8
100960d48:     	b.eq	0x100960dc4 <_impl_backend$services$custom_provider_documentation_transport$$$function__2__fetch_remote_document+0x27c>
100960d4c:     	ldr	x8, [x20, #0x8]
100960d50:     	ldr	x9, [x8, #0x60]
100960d54:     	cbz	x9, 0x100960d84 <_impl_backend$services$custom_provider_documentation_transport$$$function__2__fetch_remote_document+0x23c>
100960d58:     	ldr	x9, [x9, #0x48]
100960d5c:     	cbz	x9, 0x100960d84 <_impl_backend$services$custom_provider_documentation_transport$$$function__2__fetch_remote_document+0x23c>
100960d60:     	mov	x0, x20
100960d64:     	blr	x9
100960d68:     	sxtw	x0, w0
100960d6c:     	mov	x8, x20
100960d70:     	cmp	x0, #0x0
100960d74:     	b.gt	0x100960dd0 <_impl_backend$services$custom_provider_documentation_transport$$$function__2__fetch_remote_document+0x288>
100960d78:     	b	0x100960dc0 <_impl_backend$services$custom_provider_documentation_transport$$$function__2__fetch_remote_document+0x278>
100960d7c:     	mov	x8, x28
100960d80:     	b	0x100960dd0 <_impl_backend$services$custom_provider_documentation_transport$$$function__2__fetch_remote_document+0x288>
100960d84:     	ldr	x9, [x8, #0x70]
100960d88:     	cbz	x9, 0x100960d94 <_impl_backend$services$custom_provider_documentation_transport$$$function__2__fetch_remote_document+0x24c>
100960d8c:     	ldr	x9, [x9]
100960d90:     	cbnz	x9, 0x100960dac <_impl_backend$services$custom_provider_documentation_transport$$$function__2__fetch_remote_document+0x264>
100960d94:     	ldr	x9, [x8, #0x68]
100960d98:     	mov	x8, x20
100960d9c:     	cbz	x9, 0x100960dd0 <_impl_backend$services$custom_provider_documentation_transport$$$function__2__fetch_remote_document+0x288>
100960da0:     	ldr	x9, [x9]
100960da4:     	mov	x8, x20
100960da8:     	cbz	x9, 0x100960dd0 <_impl_backend$services$custom_provider_documentation_transport$$$function__2__fetch_remote_document+0x288>
100960dac:     	mov	x0, x20
100960db0:     	blr	x9
100960db4:     	mov	x8, x20
100960db8:     	cmp	x0, #0x0
100960dbc:     	b.gt	0x100960dd0 <_impl_backend$services$custom_provider_documentation_transport$$$function__2__fetch_remote_document+0x288>
100960dc0:     	cbnz	x0, 0x100960ed8 <_impl_backend$services$custom_provider_documentation_transport$$$function__2__fetch_remote_document+0x390>
100960dc4:     	adrp	x8, 0x1025d0000 <_Nuitka_Loader_Type+0x30>
100960dc8:     	add	x8, x8, #0xf78
100960dcc:     	ldr	x8, [x8, #0x48]
100960dd0:     	mov	x0, x8
100960dd4:     	bl	0x10256f3f4 <_BUILTIN_UNICODE1>
100960dd8:     	cbz	x0, 0x100960ed8 <_impl_backend$services$custom_provider_documentation_transport$$$function__2__fetch_remote_document+0x390>
100960ddc:     	mov	x24, x0
100960de0:     	adrp	x27, 0x10260b000 <__MergedGlobals.147+0xe18>
100960de4:     	ldr	x2, [x27, #0x938]
100960de8:     	mov	x0, x22
100960dec:     	mov	x1, x24
100960df0:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
100960df4:     	mov	x25, x0
100960df8:     	ldr	x8, [x24]
100960dfc:     	subs	x8, x8, #0x1
100960e00:     	str	x8, [x24]
100960e04:     	b.eq	0x100960e10 <_impl_backend$services$custom_provider_documentation_transport$$$function__2__fetch_remote_document+0x2c8>
100960e08:     	cbnz	x25, 0x100960e24 <_impl_backend$services$custom_provider_documentation_transport$$$function__2__fetch_remote_document+0x2dc>
100960e0c:     	b	0x100960ed8 <_impl_backend$services$custom_provider_documentation_transport$$$function__2__fetch_remote_document+0x390>
100960e10:     	ldr	x8, [x24, #0x8]
100960e14:     	ldr	x8, [x8, #0x30]
100960e18:     	mov	x0, x24
100960e1c:     	blr	x8
100960e20:     	cbz	x25, 0x100960ed8 <_impl_backend$services$custom_provider_documentation_transport$$$function__2__fetch_remote_document+0x390>
100960e24:     	mov	w8, #0x12               ; =18
100960e28:     	str	w8, [x23, #0x28]
100960e2c:     	mov	x0, x22
100960e30:     	mov	x1, x25
100960e34:     	bl	0x102569fa0 <_CALL_FUNCTION_NO_ARGS>
100960e38:     	mov	x24, x0
100960e3c:     	ldr	x8, [x25]
100960e40:     	subs	x8, x8, #0x1
100960e44:     	str	x8, [x25]
100960e48:     	b.eq	0x100960ec4 <_impl_backend$services$custom_provider_documentation_transport$$$function__2__fetch_remote_document+0x37c>
100960e4c:     	cbz	x24, 0x100960ed8 <_impl_backend$services$custom_provider_documentation_transport$$$function__2__fetch_remote_document+0x390>
100960e50:     	adrp	x8, 0x10260b000 <__MergedGlobals.147+0xe18>
100960e54:     	ldr	x2, [x8, #0x940]
100960e58:     	mov	x0, x22
100960e5c:     	ldr	x1, [sp, #0xa0]
100960e60:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
100960e64:     	cbz	x0, 0x10096140c <_impl_backend$services$custom_provider_documentation_transport$$$function__2__fetch_remote_document+0x8c4>
100960e68:     	mov	x25, x0
100960e6c:     	mov	w8, #0x11               ; =17
100960e70:     	str	w8, [x23, #0x28]
100960e74:     	stur	x24, [x29, #-0x80]
100960e78:     	stur	x0, [x29, #-0xa0]
100960e7c:     	adrp	x8, 0x10260b000 <__MergedGlobals.147+0xe18>
100960e80:     	ldr	x4, [x8, #0x948]
100960e84:     	sub	x2, x29, #0x80
100960e88:     	sub	x3, x29, #0xa0
100960e8c:     	mov	x0, x22
100960e90:     	mov	x1, x21
100960e94:     	bl	0x10241b82c <_CALL_FUNCTION_WITH_ARGS1_KW_SPLIT>
100960e98:     	mov	x26, x0
100960e9c:     	ldr	x8, [x24]
100960ea0:     	subs	x8, x8, #0x1
100960ea4:     	str	x8, [x24]
100960ea8:     	b.eq	0x10096143c <_impl_backend$services$custom_provider_documentation_transport$$$function__2__fetch_remote_document+0x8f4>
100960eac:     	ldr	x8, [x25]
100960eb0:     	subs	x8, x8, #0x1
100960eb4:     	str	x8, [x25]
100960eb8:     	b.eq	0x10096145c <_impl_backend$services$custom_provider_documentation_transport$$$function__2__fetch_remote_document+0x914>
100960ebc:     	cbz	x26, 0x100961470 <_impl_backend$services$custom_provider_documentation_transport$$$function__2__fetch_remote_document+0x928>
100960ec0:     	b	0x1009614a8 <_impl_backend$services$custom_provider_documentation_transport$$$function__2__fetch_remote_document+0x960>
100960ec4:     	ldr	x8, [x25, #0x8]
100960ec8:     	ldr	x8, [x8, #0x30]
100960ecc:     	mov	x0, x25
100960ed0:     	blr	x8
100960ed4:     	cbnz	x24, 0x100960e50 <_impl_backend$services$custom_provider_documentation_transport$$$function__2__fetch_remote_document+0x308>
100960ed8:     	ldr	q0, [x22, #0x60]
100960edc:     	stur	q0, [x29, #-0xc0]
100960ee0:     	ldr	x8, [x22, #0x70]
100960ee4:     	stur	x8, [x29, #-0xb0]
100960ee8:     	stp	xzr, xzr, [x22, #0x68]
100960eec:     	str	xzr, [x22, #0x60]
100960ef0:     	mov	w12, #0x12              ; =18
100960ef4:     	ldur	q0, [x29, #-0xc0]
100960ef8:     	stur	q0, [x29, #-0xa0]
100960efc:     	ldur	x8, [x29, #-0xb0]
100960f00:     	stur	x8, [x29, #-0x90]
100960f04:     	mov	x27, #0x0               ; =0
100960f08:     	mov	x26, #0x0               ; =0
100960f0c:     	mov	x25, #0x0               ; =0
100960f10:     	mov	x11, #0x0               ; =0
100960f14:     	mov	x10, #0x0               ; =0
100960f18:     	mov	x24, #0x0               ; =0
100960f1c:     	mov	x19, #0x0               ; =0
100960f20:     	mov	x20, #0x0               ; =0
100960f24:     	mov	x1, #0x0                ; =0
100960f28:     	mov	x9, #0x0                ; =0
100960f2c:     	ldur	q0, [x29, #-0xa0]
100960f30:     	stur	q0, [x29, #-0xc0]
100960f34:     	ldur	x8, [x29, #-0x90]
100960f38:     	stur	x8, [x29, #-0xb0]
100960f3c:     	ldur	x21, [x29, #-0xb0]
100960f40:     	stp	x27, x26, [sp, #0xa8]
100960f44:     	cbz	x21, 0x100960f9c <_impl_backend$services$custom_provider_documentation_transport$$$function__2__fetch_remote_document+0x454>
100960f48:     	ldr	x8, [x21, #0x18]
100960f4c:     	cmp	x8, x23
100960f50:     	b.eq	0x100961020 <_impl_backend$services$custom_provider_documentation_transport$$$function__2__fetch_remote_document+0x4d8>
100960f54:     	mov	x0, x23
100960f58:     	mov	x28, x25
100960f5c:     	mov	x27, x11
100960f60:     	mov	x26, x10
100960f64:     	mov	x22, x24
100960f68:     	mov	x25, x19
100960f6c:     	mov	x19, x20
100960f70:     	mov	x20, x9
100960f74:     	mov	x24, x1
100960f78:     	mov	x1, x12
100960f7c:     	bl	0x102443930 <_MAKE_TRACEBACK>
100960f80:     	str	x21, [x0, #0x10]
100960f84:     	ldr	x8, [x21]
100960f88:     	add	x8, x8, #0x1
100960f8c:     	str	x8, [x21]
100960f90:     	ldur	x8, [x29, #-0xb0]
100960f94:     	cbnz	x8, 0x100960fd0 <_impl_backend$services$custom_provider_documentation_transport$$$function__2__fetch_remote_document+0x488>
100960f98:     	b	0x100960ff8 <_impl_backend$services$custom_provider_documentation_transport$$$function__2__fetch_remote_document+0x4b0>
100960f9c:     	mov	x0, x23
100960fa0:     	mov	x28, x25
100960fa4:     	mov	x27, x11
100960fa8:     	mov	x26, x10
100960fac:     	mov	x22, x24
100960fb0:     	mov	x25, x19
100960fb4:     	mov	x19, x20
100960fb8:     	mov	x20, x9
100960fbc:     	mov	x24, x1
100960fc0:     	mov	x1, x12
100960fc4:     	bl	0x102443930 <_MAKE_TRACEBACK>
100960fc8:     	ldur	x8, [x29, #-0xb0]
100960fcc:     	cbz	x8, 0x100960ff8 <_impl_backend$services$custom_provider_documentation_transport$$$function__2__fetch_remote_document+0x4b0>
100960fd0:     	ldr	x9, [x8]
100960fd4:     	subs	x9, x9, #0x1
100960fd8:     	str	x9, [x8]
100960fdc:     	b.ne	0x100960ff8 <_impl_backend$services$custom_provider_documentation_transport$$$function__2__fetch_remote_document+0x4b0>
100960fe0:     	ldr	x9, [x8, #0x8]
100960fe4:     	ldr	x9, [x9, #0x30]
100960fe8:     	mov	x21, x0
100960fec:     	mov	x0, x8
100960ff0:     	blr	x9
100960ff4:     	mov	x0, x21
100960ff8:     	stur	x0, [x29, #-0xb0]
100960ffc:     	mov	x1, x24
100961000:     	mov	x9, x20
100961004:     	mov	x20, x19
100961008:     	mov	x19, x25
10096100c:     	mov	x24, x22
100961010:     	mov	x10, x26
100961014:     	mov	x11, x27
100961018:     	mov	x25, x28
10096101c:     	ldp	x27, x26, [sp, #0xa8]
100961020:     	stp	x27, xzr, [sp, #0x68]
100961024:     	stp	xzr, x26, [sp, #0x58]
100961028:     	str	x25, [sp, #0x98]
10096102c:     	stp	x11, x25, [sp, #0x48]
100961030:     	mov	x27, x11
100961034:     	mov	x26, x10
100961038:     	stp	x24, x10, [sp, #0x38]
10096103c:     	mov	x22, x24
100961040:     	mov	x25, x19
100961044:     	stp	x20, x19, [sp, #0x28]
100961048:     	mov	x19, x20
10096104c:     	mov	x24, x1
100961050:     	stp	x9, x1, [sp, #0x18]
100961054:     	mov	x20, x9
100961058:     	ldp	x8, x10, [sp, #0xb8]
10096105c:     	stp	x8, x10, [sp, #0x8]
100961060:     	adrp	x1, 0x102599000 <dyld_stub_binder+0x102599000>
100961064:     	add	x1, x1, #0xc4c
100961068:     	ldr	x21, [sp, #0xa0]
10096106c:     	str	x21, [sp]
100961070:     	mov	x0, x23
100961074:     	bl	0x102408294 <_Nuitka_Frame_AttachLocals>
100961078:     	adrp	x28, 0x10260b000 <__MergedGlobals.147+0xe18>
10096107c:     	ldr	x0, [x28, #0x8e8]
100961080:     	cmp	x23, x0
100961084:     	b.ne	0x1009610a8 <_impl_backend$services$custom_provider_documentation_transport$$$function__2__fetch_remote_document+0x560>
100961088:     	ldr	x8, [x0]
10096108c:     	subs	x8, x8, #0x1
100961090:     	str	x8, [x0]
100961094:     	b.ne	0x1009610a4 <_impl_backend$services$custom_provider_documentation_transport$$$function__2__fetch_remote_document+0x55c>
100961098:     	ldr	x8, [x0, #0x8]
10096109c:     	ldr	x8, [x8, #0x30]
1009610a0:     	blr	x8
1009610a4:     	str	xzr, [x28, #0x8e8]
1009610a8:     	ldr	x8, [sp, #0xc8]
1009610ac:     	ldr	x8, [x8, #0x38]
1009610b0:     	ldr	x9, [x8, #0x8]
1009610b4:     	ldp	x23, x9, [x9, #0x28]
1009610b8:     	str	x9, [x8, #0x8]
1009610bc:     	mov	w8, #-0x1               ; =-1
1009610c0:     	str	w8, [x23, #0x40]
1009610c4:     	ldr	x0, [x23, #0x10]
1009610c8:     	cbz	x0, 0x1009610e0 <_impl_backend$services$custom_provider_documentation_transport$$$function__2__fetch_remote_document+0x598>
1009610cc:     	str	xzr, [x23, #0x10]
1009610d0:     	ldr	x8, [x0]
1009610d4:     	subs	x8, x8, #0x1
1009610d8:     	str	x8, [x0]
1009610dc:     	b.eq	0x1009613ec <_impl_backend$services$custom_provider_documentation_transport$$$function__2__fetch_remote_document+0x8a4>
1009610e0:     	ldr	x8, [x23]
1009610e4:     	subs	x8, x8, #0x1
1009610e8:     	str	x8, [x23]
1009610ec:     	b.ne	0x100961100 <_impl_backend$services$custom_provider_documentation_transport$$$function__2__fetch_remote_document+0x5b8>
1009610f0:     	ldr	x8, [x23, #0x8]
1009610f4:     	ldr	x8, [x8, #0x30]
1009610f8:     	mov	x0, x23
1009610fc:     	blr	x8
100961100:     	str	xzr, [x23, #0x88]
100961104:     	ldur	q0, [x29, #-0xc0]
100961108:     	str	q0, [sp, #0xd0]
10096110c:     	ldur	x8, [x29, #-0xb0]
100961110:     	str	x8, [sp, #0xe0]
100961114:     	stp	xzr, xzr, [x29, #-0xc0]
100961118:     	stur	xzr, [x29, #-0xb0]
10096111c:     	cbz	x20, 0x100961140 <_impl_backend$services$custom_provider_documentation_transport$$$function__2__fetch_remote_document+0x5f8>
100961120:     	ldr	x8, [x20]
100961124:     	subs	x8, x8, #0x1
100961128:     	str	x8, [x20]
10096112c:     	b.ne	0x100961140 <_impl_backend$services$custom_provider_documentation_transport$$$function__2__fetch_remote_document+0x5f8>
100961130:     	ldr	x8, [x20, #0x8]
100961134:     	ldr	x8, [x8, #0x30]
100961138:     	mov	x0, x20
10096113c:     	blr	x8
100961140:     	mov	x20, x19
100961144:     	cbz	x24, 0x100961168 <_impl_backend$services$custom_provider_documentation_transport$$$function__2__fetch_remote_document+0x620>
100961148:     	ldr	x8, [x24]
10096114c:     	subs	x8, x8, #0x1
100961150:     	str	x8, [x24]
100961154:     	b.ne	0x100961168 <_impl_backend$services$custom_provider_documentation_transport$$$function__2__fetch_remote_document+0x620>
100961158:     	ldr	x8, [x24, #0x8]
10096115c:     	ldr	x8, [x8, #0x30]
100961160:     	mov	x0, x24
100961164:     	blr	x8
100961168:     	mov	x23, x22
10096116c:     	cbz	x20, 0x100961190 <_impl_backend$services$custom_provider_documentation_transport$$$function__2__fetch_remote_document+0x648>
100961170:     	ldr	x8, [x20]
100961174:     	subs	x8, x8, #0x1
100961178:     	str	x8, [x20]
10096117c:     	b.ne	0x100961190 <_impl_backend$services$custom_provider_documentation_transport$$$function__2__fetch_remote_document+0x648>
100961180:     	ldr	x8, [x20, #0x8]
100961184:     	ldr	x8, [x8, #0x30]
100961188:     	mov	x0, x20
10096118c:     	blr	x8
100961190:     	ldr	x22, [sp, #0xc8]
100961194:     	cbz	x25, 0x1009611b8 <_impl_backend$services$custom_provider_documentation_transport$$$function__2__fetch_remote_document+0x670>
100961198:     	ldr	x8, [x25]
10096119c:     	subs	x8, x8, #0x1
1009611a0:     	str	x8, [x25]
1009611a4:     	b.ne	0x1009611b8 <_impl_backend$services$custom_provider_documentation_transport$$$function__2__fetch_remote_document+0x670>
1009611a8:     	ldr	x8, [x25, #0x8]
1009611ac:     	ldr	x8, [x8, #0x30]
1009611b0:     	mov	x0, x25
1009611b4:     	blr	x8
1009611b8:     	cbz	x23, 0x1009611dc <_impl_backend$services$custom_provider_documentation_transport$$$function__2__fetch_remote_document+0x694>
1009611bc:     	ldr	x8, [x23]
1009611c0:     	subs	x8, x8, #0x1
1009611c4:     	str	x8, [x23]
1009611c8:     	b.ne	0x1009611dc <_impl_backend$services$custom_provider_documentation_transport$$$function__2__fetch_remote_document+0x694>
1009611cc:     	ldr	x8, [x23, #0x8]
1009611d0:     	ldr	x8, [x8, #0x30]
1009611d4:     	mov	x0, x23
1009611d8:     	blr	x8
1009611dc:     	cbz	x26, 0x100961200 <_impl_backend$services$custom_provider_documentation_transport$$$function__2__fetch_remote_document+0x6b8>
1009611e0:     	ldr	x8, [x26]
1009611e4:     	subs	x8, x8, #0x1
1009611e8:     	str	x8, [x26]
1009611ec:     	b.ne	0x100961200 <_impl_backend$services$custom_provider_documentation_transport$$$function__2__fetch_remote_document+0x6b8>
1009611f0:     	ldr	x8, [x26, #0x8]
1009611f4:     	ldr	x8, [x8, #0x30]
1009611f8:     	mov	x0, x26
1009611fc:     	blr	x8
100961200:     	cbz	x27, 0x100961224 <_impl_backend$services$custom_provider_documentation_transport$$$function__2__fetch_remote_document+0x6dc>
100961204:     	ldr	x8, [x27]
100961208:     	subs	x8, x8, #0x1
10096120c:     	str	x8, [x27]
100961210:     	b.ne	0x100961224 <_impl_backend$services$custom_provider_documentation_transport$$$function__2__fetch_remote_document+0x6dc>
100961214:     	ldr	x8, [x27, #0x8]
100961218:     	ldr	x8, [x8, #0x30]
10096121c:     	mov	x0, x27
100961220:     	blr	x8
100961224:     	ldr	x0, [sp, #0x98]
100961228:     	cbz	x0, 0x100961248 <_impl_backend$services$custom_provider_documentation_transport$$$function__2__fetch_remote_document+0x700>
10096122c:     	ldr	x8, [x0]
100961230:     	subs	x8, x8, #0x1
100961234:     	str	x8, [x0]
100961238:     	b.ne	0x100961248 <_impl_backend$services$custom_provider_documentation_transport$$$function__2__fetch_remote_document+0x700>
10096123c:     	ldr	x8, [x0, #0x8]
100961240:     	ldr	x8, [x8, #0x30]
100961244:     	blr	x8
100961248:     	ldr	x0, [sp, #0xb0]
10096124c:     	cbz	x0, 0x10096126c <_impl_backend$services$custom_provider_documentation_transport$$$function__2__fetch_remote_document+0x724>
100961250:     	ldr	x8, [x0]
100961254:     	subs	x8, x8, #0x1
100961258:     	str	x8, [x0]
10096125c:     	b.ne	0x10096126c <_impl_backend$services$custom_provider_documentation_transport$$$function__2__fetch_remote_document+0x724>
100961260:     	ldr	x8, [x0, #0x8]
100961264:     	ldr	x8, [x8, #0x30]
100961268:     	blr	x8
10096126c:     	ldr	x0, [sp, #0xa8]
100961270:     	cbz	x0, 0x100961290 <_impl_backend$services$custom_provider_documentation_transport$$$function__2__fetch_remote_document+0x748>
100961274:     	ldr	x8, [x0]
100961278:     	subs	x8, x8, #0x1
10096127c:     	str	x8, [x0]
100961280:     	b.ne	0x100961290 <_impl_backend$services$custom_provider_documentation_transport$$$function__2__fetch_remote_document+0x748>
100961284:     	ldr	x8, [x0, #0x8]
100961288:     	ldr	x8, [x8, #0x30]
10096128c:     	blr	x8
100961290:     	ldr	q0, [sp, #0xd0]
100961294:     	stur	q0, [x29, #-0xc0]
100961298:     	ldr	x8, [sp, #0xe0]
10096129c:     	stur	x8, [x29, #-0xb0]
1009612a0:     	ldr	x8, [x21]
1009612a4:     	subs	x8, x8, #0x1
1009612a8:     	str	x8, [x21]
1009612ac:     	ldp	x20, x19, [sp, #0xb8]
1009612b0:     	b.eq	0x100961398 <_impl_backend$services$custom_provider_documentation_transport$$$function__2__fetch_remote_document+0x850>
1009612b4:     	ldr	x8, [x20]
1009612b8:     	subs	x8, x8, #0x1
1009612bc:     	str	x8, [x20]
1009612c0:     	b.eq	0x1009613b8 <_impl_backend$services$custom_provider_documentation_transport$$$function__2__fetch_remote_document+0x870>
1009612c4:     	ldr	x8, [x19]
1009612c8:     	subs	x8, x8, #0x1
1009612cc:     	str	x8, [x19]
1009612d0:     	b.eq	0x1009613d8 <_impl_backend$services$custom_provider_documentation_transport$$$function__2__fetch_remote_document+0x890>
1009612d4:     	ldur	x8, [x29, #-0xb0]
1009612d8:     	ldp	x0, x20, [x22, #0x60]
1009612dc:     	ldr	x19, [x22, #0x70]
1009612e0:     	ldur	q0, [x29, #-0xc0]
1009612e4:     	str	q0, [x22, #0x60]
1009612e8:     	str	x8, [x22, #0x70]
1009612ec:     	cbz	x0, 0x10096130c <_impl_backend$services$custom_provider_documentation_transport$$$function__2__fetch_remote_document+0x7c4>
1009612f0:     	ldr	x8, [x0]
1009612f4:     	subs	x8, x8, #0x1
1009612f8:     	str	x8, [x0]
1009612fc:     	b.ne	0x10096130c <_impl_backend$services$custom_provider_documentation_transport$$$function__2__fetch_remote_document+0x7c4>
100961300:     	ldr	x8, [x0, #0x8]
100961304:     	ldr	x8, [x8, #0x30]
100961308:     	blr	x8
10096130c:     	cbz	x20, 0x100961330 <_impl_backend$services$custom_provider_documentation_transport$$$function__2__fetch_remote_document+0x7e8>
100961310:     	ldr	x8, [x20]
100961314:     	subs	x8, x8, #0x1
100961318:     	str	x8, [x20]
10096131c:     	b.ne	0x100961330 <_impl_backend$services$custom_provider_documentation_transport$$$function__2__fetch_remote_document+0x7e8>
100961320:     	ldr	x8, [x20, #0x8]
100961324:     	ldr	x8, [x8, #0x30]
100961328:     	mov	x0, x20
10096132c:     	blr	x8
100961330:     	mov	x0, #0x0                ; =0
100961334:     	cbz	x19, 0x100961360 <_impl_backend$services$custom_provider_documentation_transport$$$function__2__fetch_remote_document+0x818>
100961338:     	ldr	x8, [x19]
10096133c:     	subs	x8, x8, #0x1
100961340:     	str	x8, [x19]
100961344:     	b.ne	0x100961360 <_impl_backend$services$custom_provider_documentation_transport$$$function__2__fetch_remote_document+0x818>
100961348:     	ldr	x8, [x19, #0x8]
10096134c:     	ldr	x8, [x8, #0x30]
100961350:     	mov	x20, x0
100961354:     	mov	x0, x19
100961358:     	blr	x8
10096135c:     	mov	x0, x20
100961360:     	ldur	x8, [x29, #-0x60]
100961364:     	adrp	x9, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100961368:     	ldr	x9, [x9, #0x10]
10096136c:     	ldr	x9, [x9]
100961370:     	cmp	x9, x8
100961374:     	b.ne	0x100961f00 <_impl_backend$services$custom_provider_documentation_transport$$$function__2__fetch_remote_document+0x13b8>
100961378:     	add	sp, sp, #0x220
10096137c:     	ldp	x29, x30, [sp, #0x50]
100961380:     	ldp	x20, x19, [sp, #0x40]
100961384:     	ldp	x22, x21, [sp, #0x30]
100961388:     	ldp	x24, x23, [sp, #0x20]
10096138c:     	ldp	x26, x25, [sp, #0x10]
100961390:     	ldp	x28, x27, [sp], #0x60
100961394:     	ret
100961398:     	ldr	x8, [x21, #0x8]
10096139c:     	ldr	x8, [x8, #0x30]
1009613a0:     	mov	x0, x21
1009613a4:     	blr	x8
1009613a8:     	ldr	x8, [x20]
1009613ac:     	subs	x8, x8, #0x1
1009613b0:     	str	x8, [x20]
1009613b4:     	b.ne	0x1009612c4 <_impl_backend$services$custom_provider_documentation_transport$$$function__2__fetch_remote_document+0x77c>
1009613b8:     	ldr	x8, [x20, #0x8]
1009613bc:     	ldr	x8, [x8, #0x30]
1009613c0:     	mov	x0, x20
1009613c4:     	blr	x8
1009613c8:     	ldr	x8, [x19]
1009613cc:     	subs	x8, x8, #0x1
1009613d0:     	str	x8, [x19]
1009613d4:     	b.ne	0x1009612d4 <_impl_backend$services$custom_provider_documentation_transport$$$function__2__fetch_remote_document+0x78c>
1009613d8:     	ldr	x8, [x19, #0x8]
1009613dc:     	ldr	x8, [x8, #0x30]
1009613e0:     	mov	x0, x19
1009613e4:     	blr	x8
1009613e8:     	b	0x1009612d4 <_impl_backend$services$custom_provider_documentation_transport$$$function__2__fetch_remote_document+0x78c>
1009613ec:     	ldr	x8, [x0, #0x8]
1009613f0:     	ldr	x8, [x8, #0x30]
1009613f4:     	blr	x8
1009613f8:     	ldr	x8, [x23]
1009613fc:     	subs	x8, x8, #0x1
100961400:     	str	x8, [x23]
100961404:     	b.ne	0x100961100 <_impl_backend$services$custom_provider_documentation_transport$$$function__2__fetch_remote_document+0x5b8>
100961408:     	b	0x1009610f0 <_impl_backend$services$custom_provider_documentation_transport$$$function__2__fetch_remote_document+0x5a8>
10096140c:     	ldr	q0, [x22, #0x60]
100961410:     	stur	q0, [x29, #-0xc0]
100961414:     	ldr	x8, [x22, #0x70]
100961418:     	stur	x8, [x29, #-0xb0]
10096141c:     	stp	xzr, xzr, [x22, #0x68]
100961420:     	str	xzr, [x22, #0x60]
100961424:     	ldr	x8, [x24]
100961428:     	subs	x8, x8, #0x1
10096142c:     	str	x8, [x24]
100961430:     	b.eq	0x100961490 <_impl_backend$services$custom_provider_documentation_transport$$$function__2__fetch_remote_document+0x948>
100961434:     	mov	w12, #0x13              ; =19
100961438:     	b	0x100960ef4 <_impl_backend$services$custom_provider_documentation_transport$$$function__2__fetch_remote_document+0x3ac>
10096143c:     	ldr	x8, [x24, #0x8]
100961440:     	ldr	x8, [x8, #0x30]
100961444:     	mov	x0, x24
100961448:     	blr	x8
10096144c:     	ldr	x8, [x25]
100961450:     	subs	x8, x8, #0x1
100961454:     	str	x8, [x25]
100961458:     	b.ne	0x100960ebc <_impl_backend$services$custom_provider_documentation_transport$$$function__2__fetch_remote_document+0x374>
10096145c:     	ldr	x8, [x25, #0x8]
100961460:     	ldr	x8, [x8, #0x30]
100961464:     	mov	x0, x25
100961468:     	blr	x8
10096146c:     	cbnz	x26, 0x1009614a8 <_impl_backend$services$custom_provider_documentation_transport$$$function__2__fetch_remote_document+0x960>
100961470:     	ldr	q0, [x22, #0x60]
100961474:     	stur	q0, [x29, #-0xc0]
100961478:     	ldr	x8, [x22, #0x70]
10096147c:     	stur	x8, [x29, #-0xb0]
100961480:     	stp	xzr, xzr, [x22, #0x68]
100961484:     	str	xzr, [x22, #0x60]
100961488:     	mov	w12, #0x11              ; =17
10096148c:     	b	0x100960ef4 <_impl_backend$services$custom_provider_documentation_transport$$$function__2__fetch_remote_document+0x3ac>
100961490:     	ldr	x8, [x24, #0x8]
100961494:     	ldr	x8, [x8, #0x30]
100961498:     	mov	x0, x24
10096149c:     	blr	x8
1009614a0:     	mov	w12, #0x13              ; =19
1009614a4:     	b	0x100960ef4 <_impl_backend$services$custom_provider_documentation_transport$$$function__2__fetch_remote_document+0x3ac>
1009614a8:     	mov	x0, x26
1009614ac:     	bl	0x1024a7048 <_MAKE_UNPACK_ITERATOR>
1009614b0:     	mov	x21, x0
1009614b4:     	ldr	x8, [x26]
1009614b8:     	subs	x8, x8, #0x1
1009614bc:     	str	x8, [x26]
1009614c0:     	b.ne	0x1009614d4 <_impl_backend$services$custom_provider_documentation_transport$$$function__2__fetch_remote_document+0x98c>
1009614c4:     	ldr	x8, [x26, #0x8]
1009614c8:     	ldr	x8, [x8, #0x30]
1009614cc:     	mov	x0, x26
1009614d0:     	blr	x8
1009614d4:     	cbz	x21, 0x100961470 <_impl_backend$services$custom_provider_documentation_transport$$$function__2__fetch_remote_document+0x928>
1009614d8:     	ldr	x8, [x21, #0x8]
1009614dc:     	ldr	x8, [x8, #0xe0]
1009614e0:     	mov	x0, x21
1009614e4:     	blr	x8
1009614e8:     	str	x0, [sp, #0x98]
1009614ec:     	cbz	x0, 0x100961e28 <_impl_backend$services$custom_provider_documentation_transport$$$function__2__fetch_remote_document+0x12e0>
1009614f0:     	ldr	x8, [x21, #0x8]
1009614f4:     	ldr	x8, [x8, #0xe0]
1009614f8:     	mov	x0, x21
1009614fc:     	blr	x8
100961500:     	str	x0, [sp, #0xb0]
100961504:     	sub	x1, x29, #0xc0
100961508:     	cbz	x0, 0x100961e3c <_impl_backend$services$custom_provider_documentation_transport$$$function__2__fetch_remote_document+0x12f4>
10096150c:     	mov	x0, x22
100961510:     	mov	x2, x21
100961514:     	bl	0x100963a3c <_UNPACK_ITERATOR_CHECK>
100961518:     	tbz	w0, #0x0, 0x100961e50 <_impl_backend$services$custom_provider_documentation_transport$$$function__2__fetch_remote_document+0x1308>
10096151c:     	ldr	x8, [x21]
100961520:     	subs	x8, x8, #0x1
100961524:     	str	x8, [x21]
100961528:     	ldr	x8, [sp, #0x98]
10096152c:     	b.eq	0x100961550 <_impl_backend$services$custom_provider_documentation_transport$$$function__2__fetch_remote_document+0xa08>
100961530:     	ldr	x8, [x8]
100961534:     	cbz	x8, 0x10096156c <_impl_backend$services$custom_provider_documentation_transport$$$function__2__fetch_remote_document+0xa24>
100961538:     	ldr	x1, [sp, #0xb0]
10096153c:     	ldr	x8, [x1]
100961540:     	cbz	x8, 0x100961588 <_impl_backend$services$custom_provider_documentation_transport$$$function__2__fetch_remote_document+0xa40>
100961544:     	cmp	x1, x28
100961548:     	b.ne	0x1009615a4 <_impl_backend$services$custom_provider_documentation_transport$$$function__2__fetch_remote_document+0xa5c>
10096154c:     	b	0x100961688 <_impl_backend$services$custom_provider_documentation_transport$$$function__2__fetch_remote_document+0xb40>
100961550:     	ldr	x8, [x21, #0x8]
100961554:     	ldr	x8, [x8, #0x30]
100961558:     	mov	x0, x21
10096155c:     	blr	x8
100961560:     	ldr	x8, [sp, #0x98]
100961564:     	ldr	x8, [x8]
100961568:     	cbnz	x8, 0x100961538 <_impl_backend$services$custom_provider_documentation_transport$$$function__2__fetch_remote_document+0x9f0>
10096156c:     	ldr	x0, [sp, #0x98]
100961570:     	ldr	x8, [x0, #0x8]
100961574:     	ldr	x8, [x8, #0x30]
100961578:     	blr	x8
10096157c:     	ldr	x1, [sp, #0xb0]
100961580:     	ldr	x8, [x1]
100961584:     	cbnz	x8, 0x100961544 <_impl_backend$services$custom_provider_documentation_transport$$$function__2__fetch_remote_document+0x9fc>
100961588:     	ldr	x8, [x1, #0x8]
10096158c:     	ldr	x8, [x8, #0x30]
100961590:     	mov	x0, x1
100961594:     	blr	x8
100961598:     	ldr	x1, [sp, #0xb0]
10096159c:     	cmp	x1, x28
1009615a0:     	b.eq	0x100961688 <_impl_backend$services$custom_provider_documentation_transport$$$function__2__fetch_remote_document+0xb40>
1009615a4:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
1009615a8:     	ldr	x8, [x8, #0x380]
1009615ac:     	cmp	x1, x8
1009615b0:     	b.eq	0x1009617fc <_impl_backend$services$custom_provider_documentation_transport$$$function__2__fetch_remote_document+0xcb4>
1009615b4:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
1009615b8:     	ldr	x8, [x8, #0x388]
1009615bc:     	cmp	x1, x8
1009615c0:     	b.eq	0x1009617fc <_impl_backend$services$custom_provider_documentation_transport$$$function__2__fetch_remote_document+0xcb4>
1009615c4:     	ldr	x8, [x1, #0x8]
1009615c8:     	ldr	x9, [x8, #0x60]
1009615cc:     	cbz	x9, 0x1009615fc <_impl_backend$services$custom_provider_documentation_transport$$$function__2__fetch_remote_document+0xab4>
1009615d0:     	ldr	x9, [x9, #0x48]
1009615d4:     	cbz	x9, 0x1009615fc <_impl_backend$services$custom_provider_documentation_transport$$$function__2__fetch_remote_document+0xab4>
1009615d8:     	ldr	x0, [sp, #0xb0]
1009615dc:     	blr	x9
1009615e0:     	sxtw	x0, w0
1009615e4:     	b	0x10096167c <_impl_backend$services$custom_provider_documentation_transport$$$function__2__fetch_remote_document+0xb34>
1009615e8:     	adrp	x8, 0x10260b000 <__MergedGlobals.147+0xe18>
1009615ec:     	ldr	x1, [x8, #0x930]
1009615f0:     	bl	0x10095fff8 <_GET_STRING_DICT_VALUE>
1009615f4:     	mov	x21, x0
1009615f8:     	b	0x100961640 <_impl_backend$services$custom_provider_documentation_transport$$$function__2__fetch_remote_document+0xaf8>
1009615fc:     	ldr	x9, [x8, #0x70]
100961600:     	cbz	x9, 0x100961660 <_impl_backend$services$custom_provider_documentation_transport$$$function__2__fetch_remote_document+0xb18>
100961604:     	ldr	x9, [x9]
100961608:     	cbz	x9, 0x100961660 <_impl_backend$services$custom_provider_documentation_transport$$$function__2__fetch_remote_document+0xb18>
10096160c:     	ldr	x0, [sp, #0xb0]
100961610:     	blr	x9
100961614:     	b	0x10096167c <_impl_backend$services$custom_provider_documentation_transport$$$function__2__fetch_remote_document+0xb34>
100961618:     	adrp	x21, 0x10260b000 <__MergedGlobals.147+0xe18>
10096161c:     	add	x21, x21, #0x8f0
100961620:     	ldr	x1, [x21, #0x40]
100961624:     	ldr	x2, [x1, #0x18]
100961628:     	mov	x0, x24
10096162c:     	bl	0x10240ecb4 <_Nuitka_Py_unicodekeys_lookup_unicode>
100961630:     	str	x0, [x21]
100961634:     	tbnz	x0, #0x3f, 0x100961644 <_impl_backend$services$custom_provider_documentation_transport$$$function__2__fetch_remote_document+0xafc>
100961638:     	add	x8, x25, x0, lsl #4
10096163c:     	ldr	x21, [x8, #0x8]
100961640:     	cbnz	x21, 0x100960d1c <_impl_backend$services$custom_provider_documentation_transport$$$function__2__fetch_remote_document+0x1d4>
100961644:     	sub	x1, x29, #0xc0
100961648:     	sub	x2, x29, #0x80
10096164c:     	mov	x0, x22
100961650:     	bl	0x1024a73a0 <_impl_backend$services$custom_provider_documentation_transport$$$function__2__fetch_remote_document.cold.1>
100961654:     	tbnz	w0, #0x0, 0x100961488 <_impl_backend$services$custom_provider_documentation_transport$$$function__2__fetch_remote_document+0x940>
100961658:     	ldur	x21, [x29, #-0x80]
10096165c:     	b	0x100960d1c <_impl_backend$services$custom_provider_documentation_transport$$$function__2__fetch_remote_document+0x1d4>
100961660:     	ldr	x8, [x8, #0x68]
100961664:     	ldr	x1, [sp, #0xb0]
100961668:     	cbz	x8, 0x100961688 <_impl_backend$services$custom_provider_documentation_transport$$$function__2__fetch_remote_document+0xb40>
10096166c:     	ldr	x8, [x8]
100961670:     	cbz	x8, 0x100961688 <_impl_backend$services$custom_provider_documentation_transport$$$function__2__fetch_remote_document+0xb40>
100961674:     	mov	x0, x1
100961678:     	blr	x8
10096167c:     	cmp	x0, #0x0
100961680:     	ldr	x1, [sp, #0xb0]
100961684:     	b.le	0x1009617b4 <_impl_backend$services$custom_provider_documentation_transport$$$function__2__fetch_remote_document+0xc6c>
100961688:     	adrp	x8, 0x10260b000 <__MergedGlobals.147+0xe18>
10096168c:     	ldr	x2, [x8, #0x950]
100961690:     	mov	x0, x22
100961694:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
100961698:     	mov	x24, x0
10096169c:     	cbz	x0, 0x10096175c <_impl_backend$services$custom_provider_documentation_transport$$$function__2__fetch_remote_document+0xc14>
1009616a0:     	mov	w8, #0x16               ; =22
1009616a4:     	str	w8, [x23, #0x28]
1009616a8:     	adrp	x8, 0x10260b000 <__MergedGlobals.147+0xe18>
1009616ac:     	ldr	x2, [x8, #0x958]
1009616b0:     	mov	x0, x22
1009616b4:     	mov	x1, x24
1009616b8:     	bl	0x1025700ec <_CALL_FUNCTION_WITH_POS_ARGS2>
1009616bc:     	mov	x21, x0
1009616c0:     	ldr	x8, [x24]
1009616c4:     	subs	x8, x8, #0x1
1009616c8:     	str	x8, [x24]
1009616cc:     	b.ne	0x1009616e0 <_impl_backend$services$custom_provider_documentation_transport$$$function__2__fetch_remote_document+0xb98>
1009616d0:     	ldr	x8, [x24, #0x8]
1009616d4:     	ldr	x8, [x8, #0x30]
1009616d8:     	mov	x0, x24
1009616dc:     	blr	x8
1009616e0:     	cbz	x21, 0x100961774 <_impl_backend$services$custom_provider_documentation_transport$$$function__2__fetch_remote_document+0xc2c>
1009616e4:     	mov	w8, #0x16               ; =22
1009616e8:     	str	w8, [x23, #0x28]
1009616ec:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
1009616f0:     	ldr	x8, [x8, #0x1e8]
1009616f4:     	ldr	x1, [x8]
1009616f8:     	mov	x0, x22
1009616fc:     	mov	x2, x21
100961700:     	bl	0x10256a528 <_CALL_FUNCTION_WITH_SINGLE_ARG>
100961704:     	mov	x24, x0
100961708:     	ldr	x8, [x21]
10096170c:     	subs	x8, x8, #0x1
100961710:     	str	x8, [x21]
100961714:     	b.ne	0x100961728 <_impl_backend$services$custom_provider_documentation_transport$$$function__2__fetch_remote_document+0xbe0>
100961718:     	ldr	x8, [x21, #0x8]
10096171c:     	ldr	x8, [x8, #0x30]
100961720:     	mov	x0, x21
100961724:     	blr	x8
100961728:     	stur	x24, [x29, #-0xc0]
10096172c:     	sub	x1, x29, #0xc0
100961730:     	mov	x0, x22
100961734:     	bl	0x102413e7c <_RAISE_EXCEPTION_WITH_TYPE>
100961738:     	mov	x27, #0x0               ; =0
10096173c:     	mov	x26, #0x0               ; =0
100961740:     	mov	x25, #0x0               ; =0
100961744:     	mov	x11, #0x0               ; =0
100961748:     	mov	x10, #0x0               ; =0
10096174c:     	mov	x24, #0x0               ; =0
100961750:     	mov	x19, #0x0               ; =0
100961754:     	mov	x20, #0x0               ; =0
100961758:     	b	0x1009617ac <_impl_backend$services$custom_provider_documentation_transport$$$function__2__fetch_remote_document+0xc64>
10096175c:     	mov	x27, #0x0               ; =0
100961760:     	mov	x26, #0x0               ; =0
100961764:     	mov	x25, #0x0               ; =0
100961768:     	mov	x11, #0x0               ; =0
10096176c:     	mov	x10, #0x0               ; =0
100961770:     	b	0x10096178c <_impl_backend$services$custom_provider_documentation_transport$$$function__2__fetch_remote_document+0xc44>
100961774:     	mov	x27, #0x0               ; =0
100961778:     	mov	x26, #0x0               ; =0
10096177c:     	mov	x25, #0x0               ; =0
100961780:     	mov	x11, #0x0               ; =0
100961784:     	mov	x10, #0x0               ; =0
100961788:     	mov	x24, #0x0               ; =0
10096178c:     	mov	x19, #0x0               ; =0
100961790:     	mov	x20, #0x0               ; =0
100961794:     	ldr	q0, [x22, #0x60]
100961798:     	stur	q0, [x29, #-0xc0]
10096179c:     	ldr	x8, [x22, #0x70]
1009617a0:     	stur	x8, [x29, #-0xb0]
1009617a4:     	stp	xzr, xzr, [x22, #0x68]
1009617a8:     	str	xzr, [x22, #0x60]
1009617ac:     	mov	w12, #0x16              ; =22
1009617b0:     	b	0x100961bc4 <_impl_backend$services$custom_provider_documentation_transport$$$function__2__fetch_remote_document+0x107c>
1009617b4:     	cbz	x0, 0x1009617fc <_impl_backend$services$custom_provider_documentation_transport$$$function__2__fetch_remote_document+0xcb4>
1009617b8:     	mov	x27, #0x0               ; =0
1009617bc:     	mov	x26, #0x0               ; =0
1009617c0:     	mov	x25, #0x0               ; =0
1009617c4:     	mov	x11, #0x0               ; =0
1009617c8:     	mov	x10, #0x0               ; =0
1009617cc:     	mov	x24, #0x0               ; =0
1009617d0:     	mov	x19, #0x0               ; =0
1009617d4:     	mov	x20, #0x0               ; =0
1009617d8:     	ldr	q0, [x22, #0x60]
1009617dc:     	stur	q0, [x29, #-0xc0]
1009617e0:     	ldr	x8, [x22, #0x70]
1009617e4:     	stur	x8, [x29, #-0xb0]
1009617e8:     	stp	xzr, xzr, [x22, #0x68]
1009617ec:     	str	xzr, [x22, #0x60]
1009617f0:     	mov	w12, #0x15              ; =21
1009617f4:     	ldr	x9, [sp, #0x98]
1009617f8:     	b	0x100960f3c <_impl_backend$services$custom_provider_documentation_transport$$$function__2__fetch_remote_document+0x3f4>
1009617fc:     	bl	0x10096021c <_module_var_accessor_backend$services$custom_provider_documentation_transport$urllib>
100961800:     	cbz	x0, 0x100961f04 <_impl_backend$services$custom_provider_documentation_transport$$$function__2__fetch_remote_document+0x13bc>
100961804:     	mov	x1, x0
100961808:     	adrp	x8, 0x10260b000 <__MergedGlobals.147+0xe18>
10096180c:     	ldr	x2, [x8, #0x968]
100961810:     	mov	x0, x22
100961814:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
100961818:     	mov	x24, x0
10096181c:     	cbz	x0, 0x100961b70 <_impl_backend$services$custom_provider_documentation_transport$$$function__2__fetch_remote_document+0x1028>
100961820:     	adrp	x8, 0x10260b000 <__MergedGlobals.147+0xe18>
100961824:     	ldr	x2, [x8, #0x970]
100961828:     	mov	x0, x22
10096182c:     	mov	x1, x24
100961830:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
100961834:     	mov	x21, x0
100961838:     	ldr	x8, [x24]
10096183c:     	subs	x8, x8, #0x1
100961840:     	str	x8, [x24]
100961844:     	b.ne	0x100961858 <_impl_backend$services$custom_provider_documentation_transport$$$function__2__fetch_remote_document+0xd10>
100961848:     	ldr	x8, [x24, #0x8]
10096184c:     	ldr	x8, [x8, #0x30]
100961850:     	mov	x0, x24
100961854:     	blr	x8
100961858:     	cbz	x21, 0x100961b88 <_impl_backend$services$custom_provider_documentation_transport$$$function__2__fetch_remote_document+0x1040>
10096185c:     	adrp	x25, 0x10260b000 <__MergedGlobals.147+0xe18>
100961860:     	add	x25, x25, #0x978
100961864:     	ldr	x1, [x25]
100961868:     	adrp	x2, 0x10259a000 <dyld_stub_binder+0x10259a000>
10096186c:     	add	x2, x2, #0x285
100961870:     	mov	x0, x22
100961874:     	bl	0x102421f5c <_DEEP_COPY_TUPLE_GUIDED>
100961878:     	mov	x24, x0
10096187c:     	mov	w8, #0x17               ; =23
100961880:     	str	w8, [x23, #0x28]
100961884:     	ldr	x8, [sp, #0x98]
100961888:     	stur	x8, [x29, #-0x80]
10096188c:     	ldr	x4, [x25, #0x8]
100961890:     	sub	x2, x29, #0x80
100961894:     	add	x3, x0, #0x18
100961898:     	mov	x0, x22
10096189c:     	mov	x1, x21
1009618a0:     	bl	0x10241b82c <_CALL_FUNCTION_WITH_ARGS1_KW_SPLIT>
1009618a4:     	mov	x20, x0
1009618a8:     	ldr	x8, [x21]
1009618ac:     	subs	x8, x8, #0x1
1009618b0:     	str	x8, [x21]
1009618b4:     	b.eq	0x100961bd0 <_impl_backend$services$custom_provider_documentation_transport$$$function__2__fetch_remote_document+0x1088>
1009618b8:     	ldr	x8, [x24]
1009618bc:     	subs	x8, x8, #0x1
1009618c0:     	str	x8, [x24]
1009618c4:     	b.eq	0x100961bf0 <_impl_backend$services$custom_provider_documentation_transport$$$function__2__fetch_remote_document+0x10a8>
1009618c8:     	cbz	x20, 0x100961c04 <_impl_backend$services$custom_provider_documentation_transport$$$function__2__fetch_remote_document+0x10bc>
1009618cc:     	bl	0x100963bc8 <_module_var_accessor_backend$services$custom_provider_documentation_transport$outbound_http_transport>
1009618d0:     	cbz	x0, 0x100962c8c <_impl_backend$services$custom_provider_documentation_transport$$$function__2__fetch_remote_document+0x2144>
1009618d4:     	mov	x1, x0
1009618d8:     	adrp	x8, 0x10260b000 <__MergedGlobals.147+0xe18>
1009618dc:     	ldr	x2, [x8, #0x990]
1009618e0:     	mov	x0, x22
1009618e4:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
1009618e8:     	cbz	x0, 0x100961c24 <_impl_backend$services$custom_provider_documentation_transport$$$function__2__fetch_remote_document+0x10dc>
1009618ec:     	mov	x21, x0
1009618f0:     	bl	0x100963cec <_module_var_accessor_backend$services$custom_provider_documentation_transport$_NoRedirectHandler>
1009618f4:     	cbz	x0, 0x100962d6c <_impl_backend$services$custom_provider_documentation_transport$$$function__2__fetch_remote_document+0x2224>
1009618f8:     	mov	x1, x0
1009618fc:     	mov	w25, #0x1f              ; =31
100961900:     	str	w25, [x23, #0x28]
100961904:     	mov	x0, x22
100961908:     	bl	0x102569fa0 <_CALL_FUNCTION_NO_ARGS>
10096190c:     	cbz	x0, 0x100961c60 <_impl_backend$services$custom_provider_documentation_transport$$$function__2__fetch_remote_document+0x1118>
100961910:     	mov	x24, x0
100961914:     	str	x23, [sp, #0x90]
100961918:     	str	w25, [x23, #0x28]
10096191c:     	mov	x0, x22
100961920:     	mov	x1, x21
100961924:     	mov	x2, x24
100961928:     	bl	0x10256a528 <_CALL_FUNCTION_WITH_SINGLE_ARG>
10096192c:     	mov	x19, x0
100961930:     	ldr	x8, [x21]
100961934:     	subs	x8, x8, #0x1
100961938:     	str	x8, [x21]
10096193c:     	b.eq	0x100961cbc <_impl_backend$services$custom_provider_documentation_transport$$$function__2__fetch_remote_document+0x1174>
100961940:     	ldr	x8, [x24]
100961944:     	subs	x8, x8, #0x1
100961948:     	str	x8, [x24]
10096194c:     	b.eq	0x100961cdc <_impl_backend$services$custom_provider_documentation_transport$$$function__2__fetch_remote_document+0x1194>
100961950:     	cbz	x19, 0x100961cf0 <_impl_backend$services$custom_provider_documentation_transport$$$function__2__fetch_remote_document+0x11a8>
100961954:     	mov	x1, x19
100961958:     	adrp	x8, 0x1025d0000 <_Nuitka_Loader_Type+0x30>
10096195c:     	add	x8, x8, #0xf78
100961960:     	ldr	x2, [x8, #0x118]
100961964:     	ldr	x0, [sp, #0xc8]
100961968:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
10096196c:     	cbz	x0, 0x100961de4 <_impl_backend$services$custom_provider_documentation_transport$$$function__2__fetch_remote_document+0x129c>
100961970:     	mov	x21, x0
100961974:     	ldr	x0, [sp, #0xc0]
100961978:     	bl	0x102592bbc <dyld_stub_binder+0x102592bbc>
10096197c:     	cbz	x0, 0x100961d34 <_impl_backend$services$custom_provider_documentation_transport$$$function__2__fetch_remote_document+0x11ec>
100961980:     	mov	x24, x0
100961984:     	mov	w8, #0x21               ; =33
100961988:     	ldr	x9, [sp, #0x90]
10096198c:     	str	w8, [x9, #0x28]
100961990:     	stur	x20, [x29, #-0x80]
100961994:     	stur	x0, [x29, #-0xa0]
100961998:     	adrp	x8, 0x10260b000 <__MergedGlobals.147+0xe18>
10096199c:     	ldr	x4, [x8, #0x9a0]
1009619a0:     	sub	x2, x29, #0x80
1009619a4:     	sub	x3, x29, #0xa0
1009619a8:     	ldr	x0, [sp, #0xc8]
1009619ac:     	mov	x1, x21
1009619b0:     	bl	0x10241b82c <_CALL_FUNCTION_WITH_ARGS1_KW_SPLIT>
1009619b4:     	mov	x26, x0
1009619b8:     	ldr	x8, [x21]
1009619bc:     	subs	x8, x8, #0x1
1009619c0:     	str	x8, [x21]
1009619c4:     	b.eq	0x100961db0 <_impl_backend$services$custom_provider_documentation_transport$$$function__2__fetch_remote_document+0x1268>
1009619c8:     	ldr	x8, [x24]
1009619cc:     	subs	x8, x8, #0x1
1009619d0:     	str	x8, [x24]
1009619d4:     	b.eq	0x100961dd0 <_impl_backend$services$custom_provider_documentation_transport$$$function__2__fetch_remote_document+0x1288>
1009619d8:     	cbz	x26, 0x100961de4 <_impl_backend$services$custom_provider_documentation_transport$$$function__2__fetch_remote_document+0x129c>
1009619dc:     	adrp	x8, 0x1025d0000 <_Nuitka_Loader_Type+0x30>
1009619e0:     	add	x8, x8, #0xf78
1009619e4:     	ldr	x2, [x8, #0xb0]
1009619e8:     	ldr	x0, [sp, #0xc8]
1009619ec:     	mov	x1, x26
1009619f0:     	bl	0x102421048 <_LOOKUP_SPECIAL>
1009619f4:     	cbz	x0, 0x100961d74 <_impl_backend$services$custom_provider_documentation_transport$$$function__2__fetch_remote_document+0x122c>
1009619f8:     	mov	x21, x0
1009619fc:     	mov	w8, #0x21               ; =33
100961a00:     	ldr	x9, [sp, #0x90]
100961a04:     	str	w8, [x9, #0x28]
100961a08:     	ldr	x0, [sp, #0xc8]
100961a0c:     	mov	x1, x21
100961a10:     	bl	0x102569fa0 <_CALL_FUNCTION_NO_ARGS>
100961a14:     	str	x0, [sp, #0x80]
100961a18:     	ldr	x8, [x21]
100961a1c:     	subs	x8, x8, #0x1
100961a20:     	str	x8, [x21]
100961a24:     	b.ne	0x100961a38 <_impl_backend$services$custom_provider_documentation_transport$$$function__2__fetch_remote_document+0xef0>
100961a28:     	ldr	x8, [x21, #0x8]
100961a2c:     	ldr	x8, [x8, #0x30]
100961a30:     	mov	x0, x21
100961a34:     	blr	x8
100961a38:     	ldr	x8, [sp, #0x80]
100961a3c:     	cbz	x8, 0x100961d74 <_impl_backend$services$custom_provider_documentation_transport$$$function__2__fetch_remote_document+0x122c>
100961a40:     	adrp	x8, 0x1025d0000 <_Nuitka_Loader_Type+0x30>
100961a44:     	add	x8, x8, #0xf78
100961a48:     	ldr	x2, [x8, #0xb8]
100961a4c:     	ldr	x0, [sp, #0xc8]
100961a50:     	mov	x1, x26
100961a54:     	bl	0x102421048 <_LOOKUP_SPECIAL>
100961a58:     	mov	x23, x0
100961a5c:     	cbz	x0, 0x100961d7c <_impl_backend$services$custom_provider_documentation_transport$$$function__2__fetch_remote_document+0x1234>
100961a60:     	ldr	x1, [sp, #0x80]
100961a64:     	ldr	x8, [x1]
100961a68:     	add	x8, x8, #0x1
100961a6c:     	str	x8, [x1]
100961a70:     	adrp	x28, 0x10260b000 <__MergedGlobals.147+0xe18>
100961a74:     	ldr	x2, [x28, #0x9a8]
100961a78:     	ldr	x0, [sp, #0xc8]
100961a7c:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
100961a80:     	cbz	x0, 0x10096202c <_impl_backend$services$custom_provider_documentation_transport$$$function__2__fetch_remote_document+0x14e4>
100961a84:     	mov	x24, x0
100961a88:     	adrp	x8, 0x1025d0000 <_Nuitka_Loader_Type+0x30>
100961a8c:     	add	x8, x8, #0xf78
100961a90:     	ldr	x2, [x8, #0x160]
100961a94:     	ldr	x0, [sp, #0xc8]
100961a98:     	mov	x1, x24
100961a9c:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
100961aa0:     	mov	x21, x0
100961aa4:     	ldr	x8, [x24]
100961aa8:     	subs	x8, x8, #0x1
100961aac:     	str	x8, [x24]
100961ab0:     	b.ne	0x100961ac4 <_impl_backend$services$custom_provider_documentation_transport$$$function__2__fetch_remote_document+0xf7c>
100961ab4:     	ldr	x8, [x24, #0x8]
100961ab8:     	ldr	x8, [x8, #0x30]
100961abc:     	mov	x0, x24
100961ac0:     	blr	x8
100961ac4:     	cbz	x21, 0x10096202c <_impl_backend$services$custom_provider_documentation_transport$$$function__2__fetch_remote_document+0x14e4>
100961ac8:     	mov	w8, #0x22               ; =34
100961acc:     	ldr	x9, [sp, #0x90]
100961ad0:     	str	w8, [x9, #0x28]
100961ad4:     	adrp	x8, 0x10260b000 <__MergedGlobals.147+0xe18>
100961ad8:     	ldr	x2, [x8, #0x9b0]
100961adc:     	ldr	x0, [sp, #0xc8]
100961ae0:     	mov	x1, x21
100961ae4:     	bl	0x10257083c <_CALL_FUNCTION_WITH_POS_ARGS1>
100961ae8:     	mov	x24, x0
100961aec:     	ldr	x8, [x21]
100961af0:     	subs	x8, x8, #0x1
100961af4:     	str	x8, [x21]
100961af8:     	b.ne	0x100961b0c <_impl_backend$services$custom_provider_documentation_transport$$$function__2__fetch_remote_document+0xfc4>
100961afc:     	ldr	x8, [x21, #0x8]
100961b00:     	ldr	x8, [x8, #0x30]
100961b04:     	mov	x0, x21
100961b08:     	blr	x8
100961b0c:     	cbz	x24, 0x10096202c <_impl_backend$services$custom_provider_documentation_transport$$$function__2__fetch_remote_document+0x14e4>
100961b10:     	mov	x0, x24
100961b14:     	bl	0x100960340 <_CHECK_IF_TRUE>
100961b18:     	cmp	w0, #0x1
100961b1c:     	b.eq	0x100961f74 <_impl_backend$services$custom_provider_documentation_transport$$$function__2__fetch_remote_document+0x142c>
100961b20:     	cmn	w0, #0x1
100961b24:     	b.ne	0x100961f3c <_impl_backend$services$custom_provider_documentation_transport$$$function__2__fetch_remote_document+0x13f4>
100961b28:     	ldr	x9, [sp, #0xc8]
100961b2c:     	ldr	q0, [x9, #0x60]
100961b30:     	stur	q0, [x29, #-0xc0]
100961b34:     	ldr	x8, [x9, #0x70]
100961b38:     	stur	x8, [x29, #-0xb0]
100961b3c:     	stp	xzr, xzr, [x9, #0x68]
100961b40:     	str	xzr, [x9, #0x60]
100961b44:     	ldr	x8, [x24]
100961b48:     	subs	x8, x8, #0x1
100961b4c:     	str	x8, [x24]
100961b50:     	b.ne	0x100961b64 <_impl_backend$services$custom_provider_documentation_transport$$$function__2__fetch_remote_document+0x101c>
100961b54:     	ldr	x8, [x24, #0x8]
100961b58:     	ldr	x8, [x8, #0x30]
100961b5c:     	mov	x0, x24
100961b60:     	blr	x8
100961b64:     	str	xzr, [sp, #0x88]
100961b68:     	mov	x22, #0x0               ; =0
100961b6c:     	b	0x100962050 <_impl_backend$services$custom_provider_documentation_transport$$$function__2__fetch_remote_document+0x1508>
100961b70:     	mov	x27, #0x0               ; =0
100961b74:     	mov	x26, #0x0               ; =0
100961b78:     	mov	x25, #0x0               ; =0
100961b7c:     	mov	x11, #0x0               ; =0
100961b80:     	mov	x10, #0x0               ; =0
100961b84:     	b	0x100961ba0 <_impl_backend$services$custom_provider_documentation_transport$$$function__2__fetch_remote_document+0x1058>
100961b88:     	mov	x27, #0x0               ; =0
100961b8c:     	mov	x26, #0x0               ; =0
100961b90:     	mov	x25, #0x0               ; =0
100961b94:     	mov	x11, #0x0               ; =0
100961b98:     	mov	x10, #0x0               ; =0
100961b9c:     	mov	x24, #0x0               ; =0
100961ba0:     	mov	x19, #0x0               ; =0
100961ba4:     	mov	x20, #0x0               ; =0
100961ba8:     	ldr	q0, [x22, #0x60]
100961bac:     	stur	q0, [x29, #-0xc0]
100961bb0:     	ldr	x8, [x22, #0x70]
100961bb4:     	stur	x8, [x29, #-0xb0]
100961bb8:     	stp	xzr, xzr, [x22, #0x68]
100961bbc:     	str	xzr, [x22, #0x60]
100961bc0:     	mov	w12, #0x17              ; =23
100961bc4:     	ldr	x1, [sp, #0xb0]
100961bc8:     	ldr	x9, [sp, #0x98]
100961bcc:     	b	0x100960f3c <_impl_backend$services$custom_provider_documentation_transport$$$function__2__fetch_remote_document+0x3f4>
100961bd0:     	ldr	x8, [x21, #0x8]
100961bd4:     	ldr	x8, [x8, #0x30]
100961bd8:     	mov	x0, x21
100961bdc:     	blr	x8
100961be0:     	ldr	x8, [x24]
100961be4:     	subs	x8, x8, #0x1
100961be8:     	str	x8, [x24]
100961bec:     	b.ne	0x1009618c8 <_impl_backend$services$custom_provider_documentation_transport$$$function__2__fetch_remote_document+0xd80>
100961bf0:     	ldr	x8, [x24, #0x8]
100961bf4:     	ldr	x8, [x8, #0x30]
100961bf8:     	mov	x0, x24
100961bfc:     	blr	x8
100961c00:     	cbnz	x20, 0x1009618cc <_impl_backend$services$custom_provider_documentation_transport$$$function__2__fetch_remote_document+0xd84>
100961c04:     	mov	x27, #0x0               ; =0
100961c08:     	mov	x26, #0x0               ; =0
100961c0c:     	mov	x25, #0x0               ; =0
100961c10:     	mov	x11, #0x0               ; =0
100961c14:     	mov	x10, #0x0               ; =0
100961c18:     	mov	x24, #0x0               ; =0
100961c1c:     	mov	x19, #0x0               ; =0
100961c20:     	b	0x100961ba8 <_impl_backend$services$custom_provider_documentation_transport$$$function__2__fetch_remote_document+0x1060>
100961c24:     	mov	x27, #0x0               ; =0
100961c28:     	mov	x26, #0x0               ; =0
100961c2c:     	mov	x25, #0x0               ; =0
100961c30:     	mov	x11, #0x0               ; =0
100961c34:     	mov	x10, #0x0               ; =0
100961c38:     	mov	x24, #0x0               ; =0
100961c3c:     	mov	x19, #0x0               ; =0
100961c40:     	ldr	q0, [x22, #0x60]
100961c44:     	stur	q0, [x29, #-0xc0]
100961c48:     	ldr	x8, [x22, #0x70]
100961c4c:     	stur	x8, [x29, #-0xb0]
100961c50:     	stp	xzr, xzr, [x22, #0x68]
100961c54:     	str	xzr, [x22, #0x60]
100961c58:     	mov	w12, #0x1f              ; =31
100961c5c:     	b	0x100961bc4 <_impl_backend$services$custom_provider_documentation_transport$$$function__2__fetch_remote_document+0x107c>
100961c60:     	ldr	q0, [x22, #0x60]
100961c64:     	stur	q0, [x29, #-0xc0]
100961c68:     	ldr	x8, [x22, #0x70]
100961c6c:     	stur	x8, [x29, #-0xb0]
100961c70:     	stp	xzr, xzr, [x22, #0x68]
100961c74:     	str	xzr, [x22, #0x60]
100961c78:     	ldr	x8, [x21]
100961c7c:     	subs	x8, x8, #0x1
100961c80:     	str	x8, [x21]
100961c84:     	b.ne	0x100961c98 <_impl_backend$services$custom_provider_documentation_transport$$$function__2__fetch_remote_document+0x1150>
100961c88:     	ldr	x8, [x21, #0x8]
100961c8c:     	ldr	x8, [x8, #0x30]
100961c90:     	mov	x0, x21
100961c94:     	blr	x8
100961c98:     	mov	x27, #0x0               ; =0
100961c9c:     	mov	x26, #0x0               ; =0
100961ca0:     	mov	x25, #0x0               ; =0
100961ca4:     	mov	x11, #0x0               ; =0
100961ca8:     	mov	x10, #0x0               ; =0
100961cac:     	mov	x24, #0x0               ; =0
100961cb0:     	mov	x19, #0x0               ; =0
100961cb4:     	mov	w12, #0x1f              ; =31
100961cb8:     	b	0x100961bc4 <_impl_backend$services$custom_provider_documentation_transport$$$function__2__fetch_remote_document+0x107c>
100961cbc:     	ldr	x8, [x21, #0x8]
100961cc0:     	ldr	x8, [x8, #0x30]
100961cc4:     	mov	x0, x21
100961cc8:     	blr	x8
100961ccc:     	ldr	x8, [x24]
100961cd0:     	subs	x8, x8, #0x1
100961cd4:     	str	x8, [x24]
100961cd8:     	b.ne	0x100961950 <_impl_backend$services$custom_provider_documentation_transport$$$function__2__fetch_remote_document+0xe08>
100961cdc:     	ldr	x8, [x24, #0x8]
100961ce0:     	ldr	x8, [x8, #0x30]
100961ce4:     	mov	x0, x24
100961ce8:     	blr	x8
100961cec:     	cbnz	x19, 0x100961954 <_impl_backend$services$custom_provider_documentation_transport$$$function__2__fetch_remote_document+0xe0c>
100961cf0:     	mov	x27, #0x0               ; =0
100961cf4:     	mov	x26, #0x0               ; =0
100961cf8:     	mov	x25, #0x0               ; =0
100961cfc:     	mov	x11, #0x0               ; =0
100961d00:     	mov	x10, #0x0               ; =0
100961d04:     	mov	x24, #0x0               ; =0
100961d08:     	ldr	x9, [sp, #0xc8]
100961d0c:     	ldr	q0, [x9, #0x60]
100961d10:     	stur	q0, [x29, #-0xc0]
100961d14:     	ldr	x8, [x9, #0x70]
100961d18:     	stur	x8, [x29, #-0xb0]
100961d1c:     	stp	xzr, xzr, [x9, #0x68]
100961d20:     	str	xzr, [x9, #0x60]
100961d24:     	mov	w12, #0x1f              ; =31
100961d28:     	ldr	x1, [sp, #0xb0]
100961d2c:     	ldp	x23, x9, [sp, #0x90]
100961d30:     	b	0x100960f3c <_impl_backend$services$custom_provider_documentation_transport$$$function__2__fetch_remote_document+0x3f4>
100961d34:     	ldr	x9, [sp, #0xc8]
100961d38:     	ldr	q0, [x9, #0x60]
100961d3c:     	stur	q0, [x29, #-0xc0]
100961d40:     	ldr	x8, [x9, #0x70]
100961d44:     	stur	x8, [x29, #-0xb0]
100961d48:     	stp	xzr, xzr, [x9, #0x68]
100961d4c:     	str	xzr, [x9, #0x60]
100961d50:     	ldr	x8, [x21]
100961d54:     	subs	x8, x8, #0x1
100961d58:     	str	x8, [x21]
100961d5c:     	b.ne	0x100961e00 <_impl_backend$services$custom_provider_documentation_transport$$$function__2__fetch_remote_document+0x12b8>
100961d60:     	ldr	x8, [x21, #0x8]
100961d64:     	ldr	x8, [x8, #0x30]
100961d68:     	mov	x0, x21
100961d6c:     	blr	x8
100961d70:     	b	0x100961e00 <_impl_backend$services$custom_provider_documentation_transport$$$function__2__fetch_remote_document+0x12b8>
100961d74:     	mov	x23, #0x0               ; =0
100961d78:     	str	xzr, [sp, #0x80]
100961d7c:     	mov	x25, #0x0               ; =0
100961d80:     	mov	x22, #0x0               ; =0
100961d84:     	str	xzr, [sp, #0x88]
100961d88:     	mov	x27, #0x0               ; =0
100961d8c:     	ldr	x9, [sp, #0xc8]
100961d90:     	ldr	q0, [x9, #0x60]
100961d94:     	stur	q0, [x29, #-0xc0]
100961d98:     	ldr	x8, [x9, #0x70]
100961d9c:     	stur	x8, [x29, #-0xb0]
100961da0:     	stp	xzr, xzr, [x9, #0x68]
100961da4:     	str	xzr, [x9, #0x60]
100961da8:     	mov	w28, #0x21              ; =33
100961dac:     	b	0x100962258 <_impl_backend$services$custom_provider_documentation_transport$$$function__2__fetch_remote_document+0x1710>
100961db0:     	ldr	x8, [x21, #0x8]
100961db4:     	ldr	x8, [x8, #0x30]
100961db8:     	mov	x0, x21
100961dbc:     	blr	x8
100961dc0:     	ldr	x8, [x24]
100961dc4:     	subs	x8, x8, #0x1
100961dc8:     	str	x8, [x24]
100961dcc:     	b.ne	0x1009619d8 <_impl_backend$services$custom_provider_documentation_transport$$$function__2__fetch_remote_document+0xe90>
100961dd0:     	ldr	x8, [x24, #0x8]
100961dd4:     	ldr	x8, [x8, #0x30]
100961dd8:     	mov	x0, x24
100961ddc:     	blr	x8
100961de0:     	cbnz	x26, 0x1009619dc <_impl_backend$services$custom_provider_documentation_transport$$$function__2__fetch_remote_document+0xe94>
100961de4:     	ldr	x9, [sp, #0xc8]
100961de8:     	ldr	q0, [x9, #0x60]
100961dec:     	stur	q0, [x29, #-0xc0]
100961df0:     	ldr	x8, [x9, #0x70]
100961df4:     	stur	x8, [x29, #-0xb0]
100961df8:     	stp	xzr, xzr, [x9, #0x68]
100961dfc:     	str	xzr, [x9, #0x60]
100961e00:     	mov	x24, #0x0               ; =0
100961e04:     	str	xzr, [sp, #0x88]
100961e08:     	mov	x22, #0x0               ; =0
100961e0c:     	mov	x25, #0x0               ; =0
100961e10:     	ldur	q0, [x29, #-0xc0]
100961e14:     	stur	q0, [x29, #-0x100]
100961e18:     	ldur	x8, [x29, #-0xb0]
100961e1c:     	stur	x8, [x29, #-0xf0]
100961e20:     	mov	w28, #0x21              ; =33
100961e24:     	b	0x1009622e4 <_impl_backend$services$custom_provider_documentation_transport$$$function__2__fetch_remote_document+0x179c>
100961e28:     	sub	x1, x29, #0xc0
100961e2c:     	sub	x2, x29, #0x80
100961e30:     	mov	x0, x22
100961e34:     	bl	0x1024a74cc <_impl_backend$services$custom_provider_documentation_transport$$$function__2__fetch_remote_document.cold.3>
100961e38:     	b	0x100961e48 <_impl_backend$services$custom_provider_documentation_transport$$$function__2__fetch_remote_document+0x1300>
100961e3c:     	sub	x2, x29, #0x80
100961e40:     	mov	x0, x22
100961e44:     	bl	0x1024a744c <_impl_backend$services$custom_provider_documentation_transport$$$function__2__fetch_remote_document.cold.2>
100961e48:     	ldur	x8, [x29, #-0x80]
100961e4c:     	str	x8, [sp, #0xb0]
100961e50:     	ldr	x9, [sp, #0x98]
100961e54:     	ldur	q0, [x29, #-0xc0]
100961e58:     	stur	q0, [x29, #-0x80]
100961e5c:     	ldur	x8, [x29, #-0xb0]
100961e60:     	stur	x8, [x29, #-0x70]
100961e64:     	stp	xzr, xzr, [x29, #-0xb8]
100961e68:     	stur	xzr, [x29, #-0xc0]
100961e6c:     	ldr	x8, [x21]
100961e70:     	subs	x8, x8, #0x1
100961e74:     	str	x8, [x21]
100961e78:     	ldr	x0, [sp, #0xb0]
100961e7c:     	b.ne	0x100961e98 <_impl_backend$services$custom_provider_documentation_transport$$$function__2__fetch_remote_document+0x1350>
100961e80:     	ldr	x8, [x21, #0x8]
100961e84:     	ldr	x8, [x8, #0x30]
100961e88:     	mov	x0, x21
100961e8c:     	blr	x8
100961e90:     	ldr	x9, [sp, #0x98]
100961e94:     	ldr	x0, [sp, #0xb0]
100961e98:     	ldur	q0, [x29, #-0x80]
100961e9c:     	stur	q0, [x29, #-0xa0]
100961ea0:     	ldur	x8, [x29, #-0x70]
100961ea4:     	stur	x8, [x29, #-0x90]
100961ea8:     	stp	xzr, xzr, [x29, #-0xb8]
100961eac:     	stur	xzr, [x29, #-0xc0]
100961eb0:     	cbz	x9, 0x100961ed8 <_impl_backend$services$custom_provider_documentation_transport$$$function__2__fetch_remote_document+0x1390>
100961eb4:     	ldr	x8, [x9]
100961eb8:     	subs	x8, x8, #0x1
100961ebc:     	str	x8, [x9]
100961ec0:     	b.ne	0x100961ed8 <_impl_backend$services$custom_provider_documentation_transport$$$function__2__fetch_remote_document+0x1390>
100961ec4:     	ldr	x8, [x9, #0x8]
100961ec8:     	ldr	x8, [x8, #0x30]
100961ecc:     	mov	x0, x9
100961ed0:     	blr	x8
100961ed4:     	ldr	x0, [sp, #0xb0]
100961ed8:     	cbz	x0, 0x100961ef8 <_impl_backend$services$custom_provider_documentation_transport$$$function__2__fetch_remote_document+0x13b0>
100961edc:     	ldr	x8, [x0]
100961ee0:     	subs	x8, x8, #0x1
100961ee4:     	str	x8, [x0]
100961ee8:     	b.ne	0x100961ef8 <_impl_backend$services$custom_provider_documentation_transport$$$function__2__fetch_remote_document+0x13b0>
100961eec:     	ldr	x8, [x0, #0x8]
100961ef0:     	ldr	x8, [x8, #0x30]
100961ef4:     	blr	x8
100961ef8:     	mov	w12, #0x11              ; =17
100961efc:     	b	0x100960f04 <_impl_backend$services$custom_provider_documentation_transport$$$function__2__fetch_remote_document+0x3bc>
100961f00:     	bl	0x1025930f0 <dyld_stub_binder+0x1025930f0>
100961f04:     	adrp	x8, 0x10260b000 <__MergedGlobals.147+0xe18>
100961f08:     	ldr	x2, [x8, #0x960]
100961f0c:     	sub	x1, x29, #0xc0
100961f10:     	mov	x0, x22
100961f14:     	bl	0x10256ea78 <_RAISE_CURRENT_EXCEPTION_NAME_ERROR>
100961f18:     	mov	x27, #0x0               ; =0
100961f1c:     	mov	x26, #0x0               ; =0
100961f20:     	mov	x25, #0x0               ; =0
100961f24:     	mov	x11, #0x0               ; =0
100961f28:     	mov	x10, #0x0               ; =0
100961f2c:     	mov	x24, #0x0               ; =0
100961f30:     	mov	x19, #0x0               ; =0
100961f34:     	mov	x20, #0x0               ; =0
100961f38:     	b	0x100961bc0 <_impl_backend$services$custom_provider_documentation_transport$$$function__2__fetch_remote_document+0x1078>
100961f3c:     	ldr	x8, [x24]
100961f40:     	subs	x8, x8, #0x1
100961f44:     	str	x8, [x24]
100961f48:     	b.ne	0x100961f5c <_impl_backend$services$custom_provider_documentation_transport$$$function__2__fetch_remote_document+0x1414>
100961f4c:     	ldr	x8, [x24, #0x8]
100961f50:     	ldr	x8, [x8, #0x30]
100961f54:     	mov	x0, x24
100961f58:     	blr	x8
100961f5c:     	adrp	x8, 0x1025d0000 <_Nuitka_Loader_Type+0x30>
100961f60:     	add	x8, x8, #0xf78
100961f64:     	ldr	x24, [x8, #0x10]
100961f68:     	ldr	x8, [x24]
100961f6c:     	add	x8, x8, #0x1
100961f70:     	str	x8, [x24]
100961f74:     	mov	x0, x24
100961f78:     	bl	0x102592bbc <dyld_stub_binder+0x102592bbc>
100961f7c:     	str	x0, [sp, #0x88]
100961f80:     	ldr	x8, [x24]
100961f84:     	subs	x8, x8, #0x1
100961f88:     	str	x8, [x24]
100961f8c:     	b.ne	0x100961fa0 <_impl_backend$services$custom_provider_documentation_transport$$$function__2__fetch_remote_document+0x1458>
100961f90:     	ldr	x8, [x24, #0x8]
100961f94:     	ldr	x8, [x8, #0x30]
100961f98:     	mov	x0, x24
100961f9c:     	blr	x8
100961fa0:     	ldr	x8, [sp, #0x88]
100961fa4:     	cbz	x8, 0x10096202c <_impl_backend$services$custom_provider_documentation_transport$$$function__2__fetch_remote_document+0x14e4>
100961fa8:     	adrp	x21, 0x10260b000 <__MergedGlobals.147+0xe18>
100961fac:     	ldr	x2, [x21, #0x9b8]
100961fb0:     	ldr	x0, [sp, #0xc8]
100961fb4:     	ldr	x1, [sp, #0xa0]
100961fb8:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
100961fbc:     	cbz	x0, 0x100962004 <_impl_backend$services$custom_provider_documentation_transport$$$function__2__fetch_remote_document+0x14bc>
100961fc0:     	mov	x24, x0
100961fc4:     	ldr	x0, [sp, #0x88]
100961fc8:     	mov	x1, x24
100961fcc:     	bl	0x102587508 <_RICH_COMPARE_GT_NBOOL_OBJECT_OBJECT>
100961fd0:     	mov	x25, x0
100961fd4:     	ldr	x8, [x24]
100961fd8:     	subs	x8, x8, #0x1
100961fdc:     	str	x8, [x24]
100961fe0:     	b.ne	0x100961ff4 <_impl_backend$services$custom_provider_documentation_transport$$$function__2__fetch_remote_document+0x14ac>
100961fe4:     	ldr	x8, [x24, #0x8]
100961fe8:     	ldr	x8, [x8, #0x30]
100961fec:     	mov	x0, x24
100961ff0:     	blr	x8
100961ff4:     	cmp	w25, #0x1
100961ff8:     	b.eq	0x100962d94 <_impl_backend$services$custom_provider_documentation_transport$$$function__2__fetch_remote_document+0x224c>
100961ffc:     	cmn	w25, #0x1
100962000:     	b.ne	0x100962dd8 <_impl_backend$services$custom_provider_documentation_transport$$$function__2__fetch_remote_document+0x2290>
100962004:     	mov	x22, #0x0               ; =0
100962008:     	ldr	x9, [sp, #0xc8]
10096200c:     	ldr	q0, [x9, #0x60]
100962010:     	stur	q0, [x29, #-0xc0]
100962014:     	ldr	x8, [x9, #0x70]
100962018:     	stur	x8, [x29, #-0xb0]
10096201c:     	stp	xzr, xzr, [x9, #0x68]
100962020:     	str	xzr, [x9, #0x60]
100962024:     	mov	w25, #0x23              ; =35
100962028:     	b	0x100962054 <_impl_backend$services$custom_provider_documentation_transport$$$function__2__fetch_remote_document+0x150c>
10096202c:     	str	xzr, [sp, #0x88]
100962030:     	mov	x22, #0x0               ; =0
100962034:     	ldr	x9, [sp, #0xc8]
100962038:     	ldr	q0, [x9, #0x60]
10096203c:     	stur	q0, [x29, #-0xc0]
100962040:     	ldr	x8, [x9, #0x70]
100962044:     	stur	x8, [x29, #-0xb0]
100962048:     	stp	xzr, xzr, [x9, #0x68]
10096204c:     	str	xzr, [x9, #0x60]
100962050:     	mov	w25, #0x22              ; =34
100962054:     	ldur	q0, [x29, #-0xc0]
100962058:     	stur	q0, [x29, #-0x80]
10096205c:     	ldur	x8, [x29, #-0xb0]
100962060:     	stur	x8, [x29, #-0x70]
100962064:     	stp	xzr, xzr, [x29, #-0xb8]
100962068:     	stur	xzr, [x29, #-0xc0]
10096206c:     	ldr	x8, [sp, #0xc8]
100962070:     	ldr	x24, [x8, #0x140]
100962074:     	cbz	x24, 0x100962084 <_impl_backend$services$custom_provider_documentation_transport$$$function__2__fetch_remote_document+0x153c>
100962078:     	ldr	x8, [x24]
10096207c:     	add	x8, x8, #0x1
100962080:     	str	x8, [x24]
100962084:     	ldur	x21, [x29, #-0x70]
100962088:     	ldr	x0, [sp, #0x90]
10096208c:     	mov	x1, x25
100962090:     	bl	0x102443930 <_MAKE_TRACEBACK>
100962094:     	mov	x25, x0
100962098:     	cbz	x21, 0x1009620ac <_impl_backend$services$custom_provider_documentation_transport$$$function__2__fetch_remote_document+0x1564>
10096209c:     	str	x21, [x25, #0x10]
1009620a0:     	ldr	x8, [x21]
1009620a4:     	add	x8, x8, #0x1
1009620a8:     	str	x8, [x21]
1009620ac:     	ldur	x0, [x29, #-0x70]
1009620b0:     	cbz	x0, 0x1009620d0 <_impl_backend$services$custom_provider_documentation_transport$$$function__2__fetch_remote_document+0x1588>
1009620b4:     	ldr	x8, [x0]
1009620b8:     	subs	x8, x8, #0x1
1009620bc:     	str	x8, [x0]
1009620c0:     	b.ne	0x1009620d0 <_impl_backend$services$custom_provider_documentation_transport$$$function__2__fetch_remote_document+0x1588>
1009620c4:     	ldr	x8, [x0, #0x8]
1009620c8:     	ldr	x8, [x8, #0x30]
1009620cc:     	blr	x8
1009620d0:     	stur	x25, [x29, #-0x70]
1009620d4:     	sub	x1, x29, #0x80
1009620d8:     	ldr	x21, [sp, #0xc8]
1009620dc:     	mov	x0, x21
1009620e0:     	bl	0x100963e10 <_PUBLISH_CURRENT_EXCEPTION>
1009620e4:     	ldr	x8, [x21, #0x140]
1009620e8:     	ldr	x1, [x8, #0x8]
1009620ec:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
1009620f0:     	ldr	x8, [x8, #0xc0]
1009620f4:     	ldr	x2, [x8]
1009620f8:     	mov	x0, x21
1009620fc:     	bl	0x100963f50 <_EXCEPTION_MATCH_BOOL>
100962100:     	mov	x21, x0
100962104:     	cbz	w0, 0x1009621a8 <_impl_backend$services$custom_provider_documentation_transport$$$function__2__fetch_remote_document+0x1660>
100962108:     	ldr	x0, [sp, #0xc8]
10096210c:     	ldr	x8, [x0, #0x140]
100962110:     	ldr	x9, [x8, #0x8]
100962114:     	ldr	x10, [x8, #0x28]
100962118:     	adrp	x11, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
10096211c:     	ldr	x11, [x11, #0x388]
100962120:     	cmp	x10, #0x0
100962124:     	csel	x10, x11, x10, eq
100962128:     	mov	w11, #0x21              ; =33
10096212c:     	ldr	x12, [sp, #0x90]
100962130:     	str	w11, [x12, #0x28]
100962134:     	stp	x9, x8, [x29, #-0xa0]
100962138:     	stur	x10, [x29, #-0x90]
10096213c:     	sub	x2, x29, #0xa0
100962140:     	mov	x1, x23
100962144:     	bl	0x10256b2c0 <_CALL_FUNCTION_WITH_ARGS3>
100962148:     	cbz	x0, 0x100962184 <_impl_backend$services$custom_provider_documentation_transport$$$function__2__fetch_remote_document+0x163c>
10096214c:     	mov	x28, x0
100962150:     	bl	0x100960340 <_CHECK_IF_TRUE>
100962154:     	mov	x25, x0
100962158:     	ldr	x8, [x28]
10096215c:     	subs	x8, x8, #0x1
100962160:     	str	x8, [x28]
100962164:     	b.ne	0x100962178 <_impl_backend$services$custom_provider_documentation_transport$$$function__2__fetch_remote_document+0x1630>
100962168:     	ldr	x8, [x28, #0x8]
10096216c:     	ldr	x8, [x8, #0x30]
100962170:     	mov	x0, x28
100962174:     	blr	x8
100962178:     	cbz	w25, 0x1009621a8 <_impl_backend$services$custom_provider_documentation_transport$$$function__2__fetch_remote_document+0x1660>
10096217c:     	cmn	w25, #0x1
100962180:     	b.ne	0x100962778 <_impl_backend$services$custom_provider_documentation_transport$$$function__2__fetch_remote_document+0x1c30>
100962184:     	ldr	x9, [sp, #0xc8]
100962188:     	ldr	q0, [x9, #0x60]
10096218c:     	stur	q0, [x29, #-0xc0]
100962190:     	ldr	x8, [x9, #0x70]
100962194:     	stur	x8, [x29, #-0xb0]
100962198:     	stp	xzr, xzr, [x9, #0x68]
10096219c:     	str	xzr, [x9, #0x60]
1009621a0:     	mov	w28, #0x21              ; =33
1009621a4:     	b	0x1009621e0 <_impl_backend$services$custom_provider_documentation_transport$$$function__2__fetch_remote_document+0x1698>
1009621a8:     	sub	x1, x29, #0xc0
1009621ac:     	ldr	x0, [sp, #0xc8]
1009621b0:     	bl	0x10241475c <_RERAISE_EXCEPTION>
1009621b4:     	tbz	w0, #0x0, 0x1009638bc <_impl_backend$services$custom_provider_documentation_transport$$$function__2__fetch_remote_document+0x2d74>
1009621b8:     	mov	w28, #0x0               ; =0
1009621bc:     	ldur	x8, [x29, #-0xb0]
1009621c0:     	cbz	x8, 0x1009621e0 <_impl_backend$services$custom_provider_documentation_transport$$$function__2__fetch_remote_document+0x1698>
1009621c4:     	ldr	x9, [x8, #0x18]
1009621c8:     	ldr	x10, [sp, #0x90]
1009621cc:     	cmp	x9, x10
1009621d0:     	b.ne	0x1009621e0 <_impl_backend$services$custom_provider_documentation_transport$$$function__2__fetch_remote_document+0x1698>
1009621d4:     	ldr	w8, [x8, #0x24]
1009621d8:     	ldr	x9, [sp, #0x90]
1009621dc:     	str	w8, [x9, #0x28]
1009621e0:     	ldur	q0, [x29, #-0xc0]
1009621e4:     	stur	q0, [x29, #-0xa0]
1009621e8:     	ldur	x8, [x29, #-0xb0]
1009621ec:     	stur	x8, [x29, #-0x90]
1009621f0:     	stp	xzr, xzr, [x29, #-0xb8]
1009621f4:     	stur	xzr, [x29, #-0xc0]
1009621f8:     	ldr	x8, [sp, #0xc8]
1009621fc:     	ldr	x0, [x8, #0x140]
100962200:     	str	x24, [x8, #0x140]
100962204:     	cbz	x0, 0x100962224 <_impl_backend$services$custom_provider_documentation_transport$$$function__2__fetch_remote_document+0x16dc>
100962208:     	ldr	x8, [x0]
10096220c:     	subs	x8, x8, #0x1
100962210:     	str	x8, [x0]
100962214:     	b.ne	0x100962224 <_impl_backend$services$custom_provider_documentation_transport$$$function__2__fetch_remote_document+0x16dc>
100962218:     	ldr	x8, [x0, #0x8]
10096221c:     	ldr	x8, [x8, #0x30]
100962220:     	blr	x8
100962224:     	ldur	q0, [x29, #-0xa0]
100962228:     	stur	q0, [x29, #-0xe0]
10096222c:     	ldur	x8, [x29, #-0x90]
100962230:     	stur	x8, [x29, #-0xd0]
100962234:     	stp	xzr, xzr, [x29, #-0xb8]
100962238:     	stur	xzr, [x29, #-0xc0]
10096223c:     	cbz	w21, 0x100962734 <_impl_backend$services$custom_provider_documentation_transport$$$function__2__fetch_remote_document+0x1bec>
100962240:     	mov	x25, #0x0               ; =0
100962244:     	ldur	q0, [x29, #-0xa0]
100962248:     	stur	q0, [x29, #-0xc0]
10096224c:     	ldur	x8, [x29, #-0x90]
100962250:     	stur	x8, [x29, #-0xb0]
100962254:     	ldr	x27, [sp, #0x80]
100962258:     	ldur	q0, [x29, #-0xc0]
10096225c:     	stur	q0, [x29, #-0x100]
100962260:     	ldur	x8, [x29, #-0xb0]
100962264:     	stur	x8, [x29, #-0xf0]
100962268:     	stp	xzr, xzr, [x29, #-0xb8]
10096226c:     	stur	xzr, [x29, #-0xc0]
100962270:     	ldr	x8, [x26]
100962274:     	subs	x8, x8, #0x1
100962278:     	str	x8, [x26]
10096227c:     	b.ne	0x100962290 <_impl_backend$services$custom_provider_documentation_transport$$$function__2__fetch_remote_document+0x1748>
100962280:     	ldr	x8, [x26, #0x8]
100962284:     	ldr	x8, [x8, #0x30]
100962288:     	mov	x0, x26
10096228c:     	blr	x8
100962290:     	ldr	x8, [sp, #0x80]
100962294:     	cbz	x8, 0x1009622bc <_impl_backend$services$custom_provider_documentation_transport$$$function__2__fetch_remote_document+0x1774>
100962298:     	ldr	x9, [sp, #0x80]
10096229c:     	ldr	x8, [x9]
1009622a0:     	subs	x8, x8, #0x1
1009622a4:     	str	x8, [x9]
1009622a8:     	b.ne	0x1009622bc <_impl_backend$services$custom_provider_documentation_transport$$$function__2__fetch_remote_document+0x1774>
1009622ac:     	ldr	x0, [sp, #0x80]
1009622b0:     	ldr	x8, [x0, #0x8]
1009622b4:     	ldr	x8, [x8, #0x30]
1009622b8:     	blr	x8
1009622bc:     	cbz	x23, 0x1009622e0 <_impl_backend$services$custom_provider_documentation_transport$$$function__2__fetch_remote_document+0x1798>
1009622c0:     	ldr	x8, [x23]
1009622c4:     	subs	x8, x8, #0x1
1009622c8:     	str	x8, [x23]
1009622cc:     	b.ne	0x1009622e0 <_impl_backend$services$custom_provider_documentation_transport$$$function__2__fetch_remote_document+0x1798>
1009622d0:     	ldr	x8, [x23, #0x8]
1009622d4:     	ldr	x8, [x8, #0x30]
1009622d8:     	mov	x0, x23
1009622dc:     	blr	x8
1009622e0:     	mov	x24, x27
1009622e4:     	ldur	q0, [x29, #-0x100]
1009622e8:     	str	q0, [sp, #0x150]
1009622ec:     	ldur	x8, [x29, #-0xf0]
1009622f0:     	str	x8, [sp, #0x160]
1009622f4:     	stp	xzr, xzr, [x29, #-0xb8]
1009622f8:     	stur	xzr, [x29, #-0xc0]
1009622fc:     	ldr	x8, [sp, #0xc8]
100962300:     	ldr	x23, [x8, #0x140]
100962304:     	cbz	x23, 0x100962314 <_impl_backend$services$custom_provider_documentation_transport$$$function__2__fetch_remote_document+0x17cc>
100962308:     	ldr	x8, [x23]
10096230c:     	add	x8, x8, #0x1
100962310:     	str	x8, [x23]
100962314:     	ldr	x21, [sp, #0x160]
100962318:     	cbz	x21, 0x100962344 <_impl_backend$services$custom_provider_documentation_transport$$$function__2__fetch_remote_document+0x17fc>
10096231c:     	cbz	w28, 0x10096237c <_impl_backend$services$custom_provider_documentation_transport$$$function__2__fetch_remote_document+0x1834>
100962320:     	ldr	x0, [sp, #0x90]
100962324:     	mov	x1, x28
100962328:     	bl	0x102443930 <_MAKE_TRACEBACK>
10096232c:     	mov	x26, x0
100962330:     	str	x21, [x0, #0x10]
100962334:     	ldr	x8, [x21]
100962338:     	add	x8, x8, #0x1
10096233c:     	str	x8, [x21]
100962340:     	b	0x100962354 <_impl_backend$services$custom_provider_documentation_transport$$$function__2__fetch_remote_document+0x180c>
100962344:     	ldr	x0, [sp, #0x90]
100962348:     	mov	x1, x28
10096234c:     	bl	0x102443930 <_MAKE_TRACEBACK>
100962350:     	mov	x26, x0
100962354:     	ldr	x0, [sp, #0x160]
100962358:     	cbz	x0, 0x100962378 <_impl_backend$services$custom_provider_documentation_transport$$$function__2__fetch_remote_document+0x1830>
10096235c:     	ldr	x8, [x0]
100962360:     	subs	x8, x8, #0x1
100962364:     	str	x8, [x0]
100962368:     	b.ne	0x100962378 <_impl_backend$services$custom_provider_documentation_transport$$$function__2__fetch_remote_document+0x1830>
10096236c:     	ldr	x8, [x0, #0x8]
100962370:     	ldr	x8, [x8, #0x30]
100962374:     	blr	x8
100962378:     	str	x26, [sp, #0x160]
10096237c:     	add	x1, sp, #0x150
100962380:     	ldr	x21, [sp, #0xc8]
100962384:     	mov	x0, x21
100962388:     	bl	0x100963e10 <_PUBLISH_CURRENT_EXCEPTION>
10096238c:     	ldr	x8, [x21, #0x140]
100962390:     	ldr	x26, [x8, #0x8]
100962394:     	bl	0x10096021c <_module_var_accessor_backend$services$custom_provider_documentation_transport$urllib>
100962398:     	cbz	x0, 0x100962f30 <_impl_backend$services$custom_provider_documentation_transport$$$function__2__fetch_remote_document+0x23e8>
10096239c:     	mov	x1, x0
1009623a0:     	adrp	x8, 0x10260b000 <__MergedGlobals.147+0xe18>
1009623a4:     	ldr	x2, [x8, #0x9d8]
1009623a8:     	ldr	x0, [sp, #0xc8]
1009623ac:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
1009623b0:     	cbz	x0, 0x100962434 <_impl_backend$services$custom_provider_documentation_transport$$$function__2__fetch_remote_document+0x18ec>
1009623b4:     	mov	x28, x0
1009623b8:     	adrp	x8, 0x10260b000 <__MergedGlobals.147+0xe18>
1009623bc:     	ldr	x2, [x8, #0x9e0]
1009623c0:     	ldr	x0, [sp, #0xc8]
1009623c4:     	mov	x1, x28
1009623c8:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
1009623cc:     	mov	x27, x0
1009623d0:     	ldr	x8, [x28]
1009623d4:     	subs	x8, x8, #0x1
1009623d8:     	str	x8, [x28]
1009623dc:     	b.ne	0x1009623f0 <_impl_backend$services$custom_provider_documentation_transport$$$function__2__fetch_remote_document+0x18a8>
1009623e0:     	ldr	x8, [x28, #0x8]
1009623e4:     	ldr	x8, [x8, #0x30]
1009623e8:     	mov	x0, x28
1009623ec:     	blr	x8
1009623f0:     	cbz	x27, 0x100962434 <_impl_backend$services$custom_provider_documentation_transport$$$function__2__fetch_remote_document+0x18ec>
1009623f4:     	ldr	x0, [sp, #0xc8]
1009623f8:     	mov	x1, x26
1009623fc:     	mov	x2, x27
100962400:     	bl	0x100963f50 <_EXCEPTION_MATCH_BOOL>
100962404:     	mov	x26, x0
100962408:     	ldr	x8, [x27]
10096240c:     	subs	x8, x8, #0x1
100962410:     	str	x8, [x27]
100962414:     	b.ne	0x100962428 <_impl_backend$services$custom_provider_documentation_transport$$$function__2__fetch_remote_document+0x18e0>
100962418:     	ldr	x8, [x27, #0x8]
10096241c:     	ldr	x8, [x8, #0x30]
100962420:     	mov	x0, x27
100962424:     	blr	x8
100962428:     	cbz	w26, 0x1009624c8 <_impl_backend$services$custom_provider_documentation_transport$$$function__2__fetch_remote_document+0x1980>
10096242c:     	cmn	w26, #0x1
100962430:     	b.ne	0x100962504 <_impl_backend$services$custom_provider_documentation_transport$$$function__2__fetch_remote_document+0x19bc>
100962434:     	ldr	x9, [sp, #0xc8]
100962438:     	ldr	q0, [x9, #0x60]
10096243c:     	stur	q0, [x29, #-0xc0]
100962440:     	ldr	x8, [x9, #0x70]
100962444:     	stur	x8, [x29, #-0xb0]
100962448:     	stp	xzr, xzr, [x9, #0x68]
10096244c:     	str	xzr, [x9, #0x60]
100962450:     	mov	w28, #0x29              ; =41
100962454:     	ldur	q0, [x29, #-0xc0]
100962458:     	str	q0, [sp, #0xf0]
10096245c:     	ldur	x8, [x29, #-0xb0]
100962460:     	str	x8, [sp, #0x100]
100962464:     	stp	xzr, xzr, [x29, #-0xb8]
100962468:     	stur	xzr, [x29, #-0xc0]
10096246c:     	ldr	x8, [sp, #0xc8]
100962470:     	ldr	x0, [x8, #0x140]
100962474:     	str	x23, [x8, #0x140]
100962478:     	cbz	x0, 0x100962498 <_impl_backend$services$custom_provider_documentation_transport$$$function__2__fetch_remote_document+0x1950>
10096247c:     	ldr	x8, [x0]
100962480:     	subs	x8, x8, #0x1
100962484:     	str	x8, [x0]
100962488:     	b.ne	0x100962498 <_impl_backend$services$custom_provider_documentation_transport$$$function__2__fetch_remote_document+0x1950>
10096248c:     	ldr	x8, [x0, #0x8]
100962490:     	ldr	x8, [x8, #0x30]
100962494:     	blr	x8
100962498:     	mov	x27, #0x0               ; =0
10096249c:     	mov	x26, #0x0               ; =0
1009624a0:     	ldr	q0, [sp, #0xf0]
1009624a4:     	stur	q0, [x29, #-0xc0]
1009624a8:     	ldr	x8, [sp, #0x100]
1009624ac:     	stur	x8, [x29, #-0xb0]
1009624b0:     	ldr	x1, [sp, #0xb0]
1009624b4:     	ldp	x23, x9, [sp, #0x90]
1009624b8:     	ldr	x10, [sp, #0x88]
1009624bc:     	mov	x11, x22
1009624c0:     	mov	x12, x28
1009624c4:     	b	0x100960f3c <_impl_backend$services$custom_provider_documentation_transport$$$function__2__fetch_remote_document+0x3f4>
1009624c8:     	sub	x1, x29, #0xc0
1009624cc:     	ldr	x0, [sp, #0xc8]
1009624d0:     	bl	0x10241475c <_RERAISE_EXCEPTION>
1009624d4:     	tbz	w0, #0x0, 0x1009636f0 <_impl_backend$services$custom_provider_documentation_transport$$$function__2__fetch_remote_document+0x2ba8>
1009624d8:     	mov	w28, #0x0               ; =0
1009624dc:     	ldur	x8, [x29, #-0xb0]
1009624e0:     	cbz	x8, 0x100962454 <_impl_backend$services$custom_provider_documentation_transport$$$function__2__fetch_remote_document+0x190c>
1009624e4:     	ldr	x9, [x8, #0x18]
1009624e8:     	ldr	x10, [sp, #0x90]
1009624ec:     	cmp	x9, x10
1009624f0:     	b.ne	0x100962454 <_impl_backend$services$custom_provider_documentation_transport$$$function__2__fetch_remote_document+0x190c>
1009624f4:     	ldr	w8, [x8, #0x24]
1009624f8:     	ldr	x9, [sp, #0x90]
1009624fc:     	str	w8, [x9, #0x28]
100962500:     	b	0x100962454 <_impl_backend$services$custom_provider_documentation_transport$$$function__2__fetch_remote_document+0x190c>
100962504:     	ldr	x0, [sp, #0xc8]
100962508:     	ldr	x26, [x0, #0x140]
10096250c:     	ldr	x8, [x26]
100962510:     	add	x8, x8, #0x1
100962514:     	str	x8, [x26]
100962518:     	adrp	x8, 0x10260b000 <__MergedGlobals.147+0xe18>
10096251c:     	ldr	x2, [x8, #0x9e8]
100962520:     	mov	x1, x26
100962524:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
100962528:     	cbz	x0, 0x1009626a8 <_impl_backend$services$custom_provider_documentation_transport$$$function__2__fetch_remote_document+0x1b60>
10096252c:     	mov	x27, x0
100962530:     	bl	0x100960340 <_CHECK_IF_TRUE>
100962534:     	cmp	w0, #0x1
100962538:     	b.eq	0x1009625bc <_impl_backend$services$custom_provider_documentation_transport$$$function__2__fetch_remote_document+0x1a74>
10096253c:     	cmn	w0, #0x1
100962540:     	b.ne	0x100962584 <_impl_backend$services$custom_provider_documentation_transport$$$function__2__fetch_remote_document+0x1a3c>
100962544:     	ldr	x9, [sp, #0xc8]
100962548:     	ldr	q0, [x9, #0x60]
10096254c:     	stur	q0, [x29, #-0xc0]
100962550:     	ldr	x8, [x9, #0x70]
100962554:     	stur	x8, [x29, #-0xb0]
100962558:     	stp	xzr, xzr, [x9, #0x68]
10096255c:     	str	xzr, [x9, #0x60]
100962560:     	ldr	x8, [x27]
100962564:     	subs	x8, x8, #0x1
100962568:     	str	x8, [x27]
10096256c:     	b.ne	0x1009626c4 <_impl_backend$services$custom_provider_documentation_transport$$$function__2__fetch_remote_document+0x1b7c>
100962570:     	ldr	x8, [x27, #0x8]
100962574:     	ldr	x8, [x8, #0x30]
100962578:     	mov	x0, x27
10096257c:     	blr	x8
100962580:     	b	0x1009626c4 <_impl_backend$services$custom_provider_documentation_transport$$$function__2__fetch_remote_document+0x1b7c>
100962584:     	ldr	x8, [x27]
100962588:     	subs	x8, x8, #0x1
10096258c:     	str	x8, [x27]
100962590:     	b.ne	0x1009625a4 <_impl_backend$services$custom_provider_documentation_transport$$$function__2__fetch_remote_document+0x1a5c>
100962594:     	ldr	x8, [x27, #0x8]
100962598:     	ldr	x8, [x8, #0x30]
10096259c:     	mov	x0, x27
1009625a0:     	blr	x8
1009625a4:     	adrp	x8, 0x1025d0000 <_Nuitka_Loader_Type+0x30>
1009625a8:     	add	x8, x8, #0xf78
1009625ac:     	ldr	x27, [x8, #0x10]
1009625b0:     	ldr	x8, [x27]
1009625b4:     	add	x8, x8, #0x1
1009625b8:     	str	x8, [x27]
1009625bc:     	mov	x0, x27
1009625c0:     	bl	0x102592bbc <dyld_stub_binder+0x102592bbc>
1009625c4:     	mov	x28, x0
1009625c8:     	ldr	x8, [x27]
1009625cc:     	subs	x8, x8, #0x1
1009625d0:     	str	x8, [x27]
1009625d4:     	b.ne	0x1009625e8 <_impl_backend$services$custom_provider_documentation_transport$$$function__2__fetch_remote_document+0x1aa0>
1009625d8:     	ldr	x8, [x27, #0x8]
1009625dc:     	ldr	x8, [x8, #0x30]
1009625e0:     	mov	x0, x27
1009625e4:     	blr	x8
1009625e8:     	cbz	x28, 0x1009626a8 <_impl_backend$services$custom_provider_documentation_transport$$$function__2__fetch_remote_document+0x1b60>
1009625ec:     	adrp	x8, 0x10260b000 <__MergedGlobals.147+0xe18>
1009625f0:     	ldr	x0, [x8, #0x9f0]
1009625f4:     	mov	x1, x28
1009625f8:     	bl	0x10243412c <_RICH_COMPARE_LE_OBJECT_LONG_OBJECT>
1009625fc:     	mov	x27, x0
100962600:     	cbz	x0, 0x100962630 <_impl_backend$services$custom_provider_documentation_transport$$$function__2__fetch_remote_document+0x1ae8>
100962604:     	mov	x0, x27
100962608:     	bl	0x100960340 <_CHECK_IF_TRUE>
10096260c:     	cbz	w0, 0x10096299c <_impl_backend$services$custom_provider_documentation_transport$$$function__2__fetch_remote_document+0x1e54>
100962610:     	cmn	w0, #0x1
100962614:     	b.eq	0x100962630 <_impl_backend$services$custom_provider_documentation_transport$$$function__2__fetch_remote_document+0x1ae8>
100962618:     	adrp	x8, 0x10260b000 <__MergedGlobals.147+0xe18>
10096261c:     	ldr	x1, [x8, #0x9f8]
100962620:     	mov	x0, x28
100962624:     	bl	0x102436590 <_RICH_COMPARE_LT_OBJECT_OBJECT_LONG>
100962628:     	mov	x21, x0
10096262c:     	cbnz	x0, 0x1009629ac <_impl_backend$services$custom_provider_documentation_transport$$$function__2__fetch_remote_document+0x1e64>
100962630:     	ldr	x8, [sp, #0xc8]
100962634:     	ldr	x11, [x8, #0x60]!
100962638:     	ldr	x10, [sp, #0xc8]
10096263c:     	ldp	x9, x10, [x10, #0x68]
100962640:     	stp	xzr, xzr, [x8, #0x8]
100962644:     	str	xzr, [x8]
100962648:     	str	x10, [sp, #0x140]
10096264c:     	stp	x11, x9, [x29, #-0xc0]
100962650:     	ldur	q0, [x29, #-0xc0]
100962654:     	str	q0, [sp, #0x130]
100962658:     	stp	xzr, xzr, [x29, #-0xb8]
10096265c:     	stur	xzr, [x29, #-0xc0]
100962660:     	ldr	x8, [x28]
100962664:     	subs	x8, x8, #0x1
100962668:     	str	x8, [x28]
10096266c:     	b.ne	0x100962680 <_impl_backend$services$custom_provider_documentation_transport$$$function__2__fetch_remote_document+0x1b38>
100962670:     	ldr	x8, [x28, #0x8]
100962674:     	ldr	x8, [x8, #0x30]
100962678:     	mov	x0, x28
10096267c:     	blr	x8
100962680:     	cbz	x27, 0x1009626d4 <_impl_backend$services$custom_provider_documentation_transport$$$function__2__fetch_remote_document+0x1b8c>
100962684:     	ldr	x8, [x27]
100962688:     	subs	x8, x8, #0x1
10096268c:     	str	x8, [x27]
100962690:     	b.ne	0x1009626d4 <_impl_backend$services$custom_provider_documentation_transport$$$function__2__fetch_remote_document+0x1b8c>
100962694:     	ldr	x8, [x27, #0x8]
100962698:     	ldr	x8, [x8, #0x30]
10096269c:     	mov	x0, x27
1009626a0:     	blr	x8
1009626a4:     	b	0x1009626d4 <_impl_backend$services$custom_provider_documentation_transport$$$function__2__fetch_remote_document+0x1b8c>
1009626a8:     	ldr	x9, [sp, #0xc8]
1009626ac:     	ldr	q0, [x9, #0x60]
1009626b0:     	stur	q0, [x29, #-0xc0]
1009626b4:     	ldr	x8, [x9, #0x70]
1009626b8:     	stur	x8, [x29, #-0xb0]
1009626bc:     	stp	xzr, xzr, [x9, #0x68]
1009626c0:     	str	xzr, [x9, #0x60]
1009626c4:     	ldur	q0, [x29, #-0xc0]
1009626c8:     	str	q0, [sp, #0x130]
1009626cc:     	ldur	x8, [x29, #-0xb0]
1009626d0:     	str	x8, [sp, #0x140]
1009626d4:     	ldr	q0, [sp, #0x130]
1009626d8:     	stur	q0, [x29, #-0xc0]
1009626dc:     	ldr	x8, [sp, #0x140]
1009626e0:     	stur	x8, [x29, #-0xb0]
1009626e4:     	mov	w28, #0x2a              ; =42
1009626e8:     	ldur	q0, [x29, #-0xc0]
1009626ec:     	str	q0, [sp, #0x110]
1009626f0:     	ldur	x8, [x29, #-0xb0]
1009626f4:     	str	x8, [sp, #0x120]
1009626f8:     	stp	xzr, xzr, [x29, #-0xb8]
1009626fc:     	stur	xzr, [x29, #-0xc0]
100962700:     	ldr	x8, [x26]
100962704:     	subs	x8, x8, #0x1
100962708:     	str	x8, [x26]
10096270c:     	b.ne	0x100962720 <_impl_backend$services$custom_provider_documentation_transport$$$function__2__fetch_remote_document+0x1bd8>
100962710:     	ldr	x8, [x26, #0x8]
100962714:     	ldr	x8, [x8, #0x30]
100962718:     	mov	x0, x26
10096271c:     	blr	x8
100962720:     	ldr	q0, [sp, #0x110]
100962724:     	stur	q0, [x29, #-0xc0]
100962728:     	ldr	x8, [sp, #0x120]
10096272c:     	stur	x8, [x29, #-0xb0]
100962730:     	b	0x100962454 <_impl_backend$services$custom_provider_documentation_transport$$$function__2__fetch_remote_document+0x190c>
100962734:     	mov	w8, #0x21               ; =33
100962738:     	ldr	x9, [sp, #0x90]
10096273c:     	str	w8, [x9, #0x28]
100962740:     	adrp	x8, 0x10260b000 <__MergedGlobals.147+0xe18>
100962744:     	ldr	x2, [x8, #0x9d0]
100962748:     	ldr	x0, [sp, #0xc8]
10096274c:     	mov	x1, x23
100962750:     	bl	0x102570d5c <_CALL_FUNCTION_WITH_POS_ARGS3>
100962754:     	cbz	x0, 0x10096296c <_impl_backend$services$custom_provider_documentation_transport$$$function__2__fetch_remote_document+0x1e24>
100962758:     	ldr	x8, [x0]
10096275c:     	subs	x8, x8, #0x1
100962760:     	str	x8, [x0]
100962764:     	b.ne	0x100962240 <_impl_backend$services$custom_provider_documentation_transport$$$function__2__fetch_remote_document+0x16f8>
100962768:     	ldr	x8, [x0, #0x8]
10096276c:     	ldr	x8, [x8, #0x30]
100962770:     	blr	x8
100962774:     	b	0x100962240 <_impl_backend$services$custom_provider_documentation_transport$$$function__2__fetch_remote_document+0x16f8>
100962778:     	ldr	x8, [sp, #0xc8]
10096277c:     	ldr	x0, [x8, #0x140]
100962780:     	str	x24, [x8, #0x140]
100962784:     	mov	x25, #0x0               ; =0
100962788:     	cbz	x0, 0x1009627a8 <_impl_backend$services$custom_provider_documentation_transport$$$function__2__fetch_remote_document+0x1c60>
10096278c:     	ldr	x8, [x0]
100962790:     	subs	x8, x8, #0x1
100962794:     	str	x8, [x0]
100962798:     	b.ne	0x1009627a8 <_impl_backend$services$custom_provider_documentation_transport$$$function__2__fetch_remote_document+0x1c60>
10096279c:     	ldr	x8, [x0, #0x8]
1009627a0:     	ldr	x8, [x8, #0x30]
1009627a4:     	blr	x8
1009627a8:     	ldr	x8, [x26]
1009627ac:     	subs	x8, x8, #0x1
1009627b0:     	str	x8, [x26]
1009627b4:     	b.eq	0x100962ac8 <_impl_backend$services$custom_provider_documentation_transport$$$function__2__fetch_remote_document+0x1f80>
1009627b8:     	ldr	x9, [sp, #0x80]
1009627bc:     	ldr	x8, [x9]
1009627c0:     	subs	x8, x8, #0x1
1009627c4:     	str	x8, [x9]
1009627c8:     	b.eq	0x100962aec <_impl_backend$services$custom_provider_documentation_transport$$$function__2__fetch_remote_document+0x1fa4>
1009627cc:     	ldr	x8, [x23]
1009627d0:     	subs	x8, x8, #0x1
1009627d4:     	str	x8, [x23]
1009627d8:     	b.eq	0x100962b0c <_impl_backend$services$custom_provider_documentation_transport$$$function__2__fetch_remote_document+0x1fc4>
1009627dc:     	bl	0x10096411c <_module_var_accessor_backend$services$custom_provider_documentation_transport$re>
1009627e0:     	cbz	x0, 0x100962b24 <_impl_backend$services$custom_provider_documentation_transport$$$function__2__fetch_remote_document+0x1fdc>
1009627e4:     	mov	x1, x0
1009627e8:     	adrp	x8, 0x10260b000 <__MergedGlobals.147+0xe18>
1009627ec:     	ldr	x2, [x8, #0xa18]
1009627f0:     	ldr	x0, [sp, #0xc8]
1009627f4:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
1009627f8:     	cbz	x0, 0x100962b3c <_impl_backend$services$custom_provider_documentation_transport$$$function__2__fetch_remote_document+0x1ff4>
1009627fc:     	mov	x28, x0
100962800:     	cbz	x25, 0x100962ca4 <_impl_backend$services$custom_provider_documentation_transport$$$function__2__fetch_remote_document+0x215c>
100962804:     	adrp	x8, 0x10260b000 <__MergedGlobals.147+0xe18>
100962808:     	ldr	x26, [x8, #0xa20]
10096280c:     	bl	0x10096411c <_module_var_accessor_backend$services$custom_provider_documentation_transport$re>
100962810:     	cbz	x0, 0x10096399c <_impl_backend$services$custom_provider_documentation_transport$$$function__2__fetch_remote_document+0x2e54>
100962814:     	mov	x1, x0
100962818:     	adrp	x8, 0x10260b000 <__MergedGlobals.147+0xe18>
10096281c:     	ldr	x2, [x8, #0xa30]
100962820:     	ldr	x0, [sp, #0xc8]
100962824:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
100962828:     	cbz	x0, 0x100962e98 <_impl_backend$services$custom_provider_documentation_transport$$$function__2__fetch_remote_document+0x2350>
10096282c:     	mov	x21, x0
100962830:     	mov	w8, #0x2f               ; =47
100962834:     	ldr	x9, [sp, #0x90]
100962838:     	str	w8, [x9, #0x28]
10096283c:     	stp	x26, x25, [x29, #-0xa0]
100962840:     	stur	x0, [x29, #-0x90]
100962844:     	sub	x2, x29, #0xa0
100962848:     	ldr	x0, [sp, #0xc8]
10096284c:     	mov	x1, x28
100962850:     	bl	0x10256b2c0 <_CALL_FUNCTION_WITH_ARGS3>
100962854:     	mov	x26, x0
100962858:     	ldr	x8, [x28]
10096285c:     	subs	x8, x8, #0x1
100962860:     	str	x8, [x28]
100962864:     	b.eq	0x100962ef4 <_impl_backend$services$custom_provider_documentation_transport$$$function__2__fetch_remote_document+0x23ac>
100962868:     	ldr	x8, [x21]
10096286c:     	subs	x8, x8, #0x1
100962870:     	str	x8, [x21]
100962874:     	b.eq	0x100962f14 <_impl_backend$services$custom_provider_documentation_transport$$$function__2__fetch_remote_document+0x23cc>
100962878:     	cbz	x26, 0x100962f28 <_impl_backend$services$custom_provider_documentation_transport$$$function__2__fetch_remote_document+0x23e0>
10096287c:     	mov	x0, x26
100962880:     	bl	0x100960340 <_CHECK_IF_TRUE>
100962884:     	cbz	w0, 0x100962fb8 <_impl_backend$services$custom_provider_documentation_transport$$$function__2__fetch_remote_document+0x2470>
100962888:     	cmn	w0, #0x1
10096288c:     	b.eq	0x100962944 <_impl_backend$services$custom_provider_documentation_transport$$$function__2__fetch_remote_document+0x1dfc>
100962890:     	mov	w8, #0x30               ; =48
100962894:     	ldr	x9, [sp, #0x90]
100962898:     	str	w8, [x9, #0x28]
10096289c:     	adrp	x8, 0x10260b000 <__MergedGlobals.147+0xe18>
1009628a0:     	add	x8, x8, #0xa38
1009628a4:     	ldp	x2, x8, [x8]
1009628a8:     	ldr	x3, [x8, #0x18]
1009628ac:     	ldr	x0, [sp, #0xc8]
1009628b0:     	mov	x1, x26
1009628b4:     	bl	0x102575514 <_CALL_METHOD_WITH_SINGLE_ARG>
1009628b8:     	cbz	x0, 0x100962944 <_impl_backend$services$custom_provider_documentation_transport$$$function__2__fetch_remote_document+0x1dfc>
1009628bc:     	mov	x28, x0
1009628c0:     	ldr	x2, [x27, #0x938]
1009628c4:     	ldr	x0, [sp, #0xc8]
1009628c8:     	mov	x1, x28
1009628cc:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
1009628d0:     	mov	x21, x0
1009628d4:     	ldr	x8, [x28]
1009628d8:     	subs	x8, x8, #0x1
1009628dc:     	str	x8, [x28]
1009628e0:     	b.ne	0x1009628f4 <_impl_backend$services$custom_provider_documentation_transport$$$function__2__fetch_remote_document+0x1dac>
1009628e4:     	ldr	x8, [x28, #0x8]
1009628e8:     	ldr	x8, [x8, #0x30]
1009628ec:     	mov	x0, x28
1009628f0:     	blr	x8
1009628f4:     	cbz	x21, 0x100962944 <_impl_backend$services$custom_provider_documentation_transport$$$function__2__fetch_remote_document+0x1dfc>
1009628f8:     	mov	w8, #0x30               ; =48
1009628fc:     	ldr	x9, [sp, #0x90]
100962900:     	str	w8, [x9, #0x28]
100962904:     	adrp	x8, 0x10260b000 <__MergedGlobals.147+0xe18>
100962908:     	ldr	x2, [x8, #0xa48]
10096290c:     	ldr	x0, [sp, #0xc8]
100962910:     	mov	x1, x21
100962914:     	bl	0x10257083c <_CALL_FUNCTION_WITH_POS_ARGS1>
100962918:     	str	x0, [sp, #0xa8]
10096291c:     	ldr	x8, [x21]
100962920:     	subs	x8, x8, #0x1
100962924:     	str	x8, [x21]
100962928:     	b.ne	0x10096293c <_impl_backend$services$custom_provider_documentation_transport$$$function__2__fetch_remote_document+0x1df4>
10096292c:     	ldr	x8, [x21, #0x8]
100962930:     	ldr	x8, [x8, #0x30]
100962934:     	mov	x0, x21
100962938:     	blr	x8
10096293c:     	ldr	x8, [sp, #0xa8]
100962940:     	cbnz	x8, 0x100962fd0 <_impl_backend$services$custom_provider_documentation_transport$$$function__2__fetch_remote_document+0x2488>
100962944:     	mov	x27, #0x0               ; =0
100962948:     	ldr	x9, [sp, #0xc8]
10096294c:     	ldr	q0, [x9, #0x60]
100962950:     	stur	q0, [x29, #-0xc0]
100962954:     	ldr	x8, [x9, #0x70]
100962958:     	stur	x8, [x29, #-0xb0]
10096295c:     	stp	xzr, xzr, [x9, #0x68]
100962960:     	str	xzr, [x9, #0x60]
100962964:     	mov	w12, #0x30              ; =48
100962968:     	b	0x100962ee0 <_impl_backend$services$custom_provider_documentation_transport$$$function__2__fetch_remote_document+0x2398>
10096296c:     	ldr	x9, [sp, #0xc8]
100962970:     	ldr	q0, [x9, #0x60]
100962974:     	stur	q0, [x29, #-0xc0]
100962978:     	ldr	x8, [x9, #0x70]
10096297c:     	stur	x8, [x29, #-0xb0]
100962980:     	stp	xzr, xzr, [x9, #0x68]
100962984:     	str	xzr, [x9, #0x60]
100962988:     	sub	x0, x29, #0xe0
10096298c:     	bl	0x100964084 <_RELEASE_ERROR_OCCURRED_STATE>
100962990:     	mov	x25, #0x0               ; =0
100962994:     	mov	w28, #0x21              ; =33
100962998:     	b	0x100962254 <_impl_backend$services$custom_provider_documentation_transport$$$function__2__fetch_remote_document+0x170c>
10096299c:     	ldr	x8, [x27]
1009629a0:     	add	x8, x8, #0x1
1009629a4:     	str	x8, [x27]
1009629a8:     	mov	x21, x27
1009629ac:     	ldr	x8, [x28]
1009629b0:     	subs	x8, x8, #0x1
1009629b4:     	str	x8, [x28]
1009629b8:     	b.eq	0x100962a48 <_impl_backend$services$custom_provider_documentation_transport$$$function__2__fetch_remote_document+0x1f00>
1009629bc:     	ldr	x8, [x27]
1009629c0:     	subs	x8, x8, #0x1
1009629c4:     	str	x8, [x27]
1009629c8:     	b.eq	0x100962a68 <_impl_backend$services$custom_provider_documentation_transport$$$function__2__fetch_remote_document+0x1f20>
1009629cc:     	mov	x0, x21
1009629d0:     	bl	0x100960340 <_CHECK_IF_TRUE>
1009629d4:     	cmn	w0, #0x1
1009629d8:     	b.eq	0x100962a88 <_impl_backend$services$custom_provider_documentation_transport$$$function__2__fetch_remote_document+0x1f40>
1009629dc:     	mov	x27, x0
1009629e0:     	ldr	x8, [x21]
1009629e4:     	subs	x8, x8, #0x1
1009629e8:     	str	x8, [x21]
1009629ec:     	b.ne	0x100962a00 <_impl_backend$services$custom_provider_documentation_transport$$$function__2__fetch_remote_document+0x1eb8>
1009629f0:     	ldr	x8, [x21, #0x8]
1009629f4:     	ldr	x8, [x8, #0x30]
1009629f8:     	mov	x0, x21
1009629fc:     	blr	x8
100962a00:     	cbz	w27, 0x100962b64 <_impl_backend$services$custom_provider_documentation_transport$$$function__2__fetch_remote_document+0x201c>
100962a04:     	adrp	x8, 0x10260b000 <__MergedGlobals.147+0xe18>
100962a08:     	ldr	x2, [x8, #0xa00]
100962a0c:     	mov	w9, #0x2b               ; =43
100962a10:     	ldr	x8, [sp, #0x90]
100962a14:     	mov	w28, #0x2b              ; =43
100962a18:     	str	w9, [x8, #0x28]
100962a1c:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100962a20:     	ldr	x8, [x8, #0x1e8]
100962a24:     	ldr	x1, [x8]
100962a28:     	ldr	x21, [sp, #0xc8]
100962a2c:     	mov	x0, x21
100962a30:     	bl	0x10256a528 <_CALL_FUNCTION_WITH_SINGLE_ARG>
100962a34:     	stur	x0, [x29, #-0xc0]
100962a38:     	sub	x1, x29, #0xc0
100962a3c:     	mov	x0, x21
100962a40:     	bl	0x102413e7c <_RAISE_EXCEPTION_WITH_TYPE>
100962a44:     	b	0x1009626e8 <_impl_backend$services$custom_provider_documentation_transport$$$function__2__fetch_remote_document+0x1ba0>
100962a48:     	ldr	x8, [x28, #0x8]
100962a4c:     	ldr	x8, [x8, #0x30]
100962a50:     	mov	x0, x28
100962a54:     	blr	x8
100962a58:     	ldr	x8, [x27]
100962a5c:     	subs	x8, x8, #0x1
100962a60:     	str	x8, [x27]
100962a64:     	b.ne	0x1009629cc <_impl_backend$services$custom_provider_documentation_transport$$$function__2__fetch_remote_document+0x1e84>
100962a68:     	ldr	x8, [x27, #0x8]
100962a6c:     	ldr	x8, [x8, #0x30]
100962a70:     	mov	x0, x27
100962a74:     	blr	x8
100962a78:     	mov	x0, x21
100962a7c:     	bl	0x100960340 <_CHECK_IF_TRUE>
100962a80:     	cmn	w0, #0x1
100962a84:     	b.ne	0x1009629dc <_impl_backend$services$custom_provider_documentation_transport$$$function__2__fetch_remote_document+0x1e94>
100962a88:     	ldr	x9, [sp, #0xc8]
100962a8c:     	ldr	q0, [x9, #0x60]
100962a90:     	stur	q0, [x29, #-0xc0]
100962a94:     	ldr	x8, [x9, #0x70]
100962a98:     	stur	x8, [x29, #-0xb0]
100962a9c:     	stp	xzr, xzr, [x9, #0x68]
100962aa0:     	str	xzr, [x9, #0x60]
100962aa4:     	ldr	x8, [x21]
100962aa8:     	subs	x8, x8, #0x1
100962aac:     	str	x8, [x21]
100962ab0:     	b.ne	0x1009626e4 <_impl_backend$services$custom_provider_documentation_transport$$$function__2__fetch_remote_document+0x1b9c>
100962ab4:     	ldr	x8, [x21, #0x8]
100962ab8:     	ldr	x8, [x8, #0x30]
100962abc:     	mov	x0, x21
100962ac0:     	blr	x8
100962ac4:     	b	0x1009626e4 <_impl_backend$services$custom_provider_documentation_transport$$$function__2__fetch_remote_document+0x1b9c>
100962ac8:     	ldr	x8, [x26, #0x8]
100962acc:     	ldr	x8, [x8, #0x30]
100962ad0:     	mov	x0, x26
100962ad4:     	blr	x8
100962ad8:     	ldr	x9, [sp, #0x80]
100962adc:     	ldr	x8, [x9]
100962ae0:     	subs	x8, x8, #0x1
100962ae4:     	str	x8, [x9]
100962ae8:     	b.ne	0x1009627cc <_impl_backend$services$custom_provider_documentation_transport$$$function__2__fetch_remote_document+0x1c84>
100962aec:     	ldr	x0, [sp, #0x80]
100962af0:     	ldr	x8, [x0, #0x8]
100962af4:     	ldr	x8, [x8, #0x30]
100962af8:     	blr	x8
100962afc:     	ldr	x8, [x23]
100962b00:     	subs	x8, x8, #0x1
100962b04:     	str	x8, [x23]
100962b08:     	b.ne	0x1009627dc <_impl_backend$services$custom_provider_documentation_transport$$$function__2__fetch_remote_document+0x1c94>
100962b0c:     	ldr	x8, [x23, #0x8]
100962b10:     	ldr	x8, [x8, #0x30]
100962b14:     	mov	x0, x23
100962b18:     	blr	x8
100962b1c:     	bl	0x10096411c <_module_var_accessor_backend$services$custom_provider_documentation_transport$re>
100962b20:     	cbnz	x0, 0x1009627e4 <_impl_backend$services$custom_provider_documentation_transport$$$function__2__fetch_remote_document+0x1c9c>
100962b24:     	adrp	x8, 0x10260b000 <__MergedGlobals.147+0xe18>
100962b28:     	ldr	x2, [x8, #0xa10]
100962b2c:     	sub	x1, x29, #0xc0
100962b30:     	ldr	x0, [sp, #0xc8]
100962b34:     	bl	0x10256ea78 <_RAISE_CURRENT_EXCEPTION_NAME_ERROR>
100962b38:     	b	0x100962ed4 <_impl_backend$services$custom_provider_documentation_transport$$$function__2__fetch_remote_document+0x238c>
100962b3c:     	mov	x27, #0x0               ; =0
100962b40:     	mov	x26, #0x0               ; =0
100962b44:     	ldr	x9, [sp, #0xc8]
100962b48:     	ldr	q0, [x9, #0x60]
100962b4c:     	stur	q0, [x29, #-0xc0]
100962b50:     	ldr	x8, [x9, #0x70]
100962b54:     	stur	x8, [x29, #-0xb0]
100962b58:     	stp	xzr, xzr, [x9, #0x68]
100962b5c:     	str	xzr, [x9, #0x60]
100962b60:     	b	0x100962edc <_impl_backend$services$custom_provider_documentation_transport$$$function__2__fetch_remote_document+0x2394>
100962b64:     	adrp	x8, 0x10260b000 <__MergedGlobals.147+0xe18>
100962b68:     	add	x8, x8, #0x9e8
100962b6c:     	ldr	x28, [x8, #0x20]
100962b70:     	ldr	x21, [sp, #0xc8]
100962b74:     	mov	x0, x21
100962b78:     	mov	w1, #0x2                ; =2
100962b7c:     	bl	0x102416350 <_MAKE_TUPLE_EMPTY>
100962b80:     	mov	x27, x0
100962b84:     	ldr	x8, [x28]
100962b88:     	add	x8, x8, #0x1
100962b8c:     	str	x8, [x28]
100962b90:     	str	x28, [x0, #0x18]
100962b94:     	adrp	x8, 0x10260b000 <__MergedGlobals.147+0xe18>
100962b98:     	add	x8, x8, #0x9e8
100962b9c:     	ldr	x2, [x8]
100962ba0:     	mov	x0, x21
100962ba4:     	mov	x1, x26
100962ba8:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
100962bac:     	cbz	x0, 0x100962d28 <_impl_backend$services$custom_provider_documentation_transport$$$function__2__fetch_remote_document+0x21e0>
100962bb0:     	mov	x28, x0
100962bb4:     	adrp	x8, 0x1025d0000 <_Nuitka_Loader_Type+0x30>
100962bb8:     	add	x8, x8, #0xf78
100962bbc:     	ldr	x2, [x8, #0x48]
100962bc0:     	ldr	x0, [sp, #0xc8]
100962bc4:     	mov	x1, x28
100962bc8:     	bl	0x10241882c <_BUILTIN_FORMAT>
100962bcc:     	mov	x21, x0
100962bd0:     	ldr	x8, [x28]
100962bd4:     	subs	x8, x8, #0x1
100962bd8:     	str	x8, [x28]
100962bdc:     	b.ne	0x100962bf0 <_impl_backend$services$custom_provider_documentation_transport$$$function__2__fetch_remote_document+0x20a8>
100962be0:     	ldr	x8, [x28, #0x8]
100962be4:     	ldr	x8, [x8, #0x30]
100962be8:     	mov	x0, x28
100962bec:     	blr	x8
100962bf0:     	cbz	x21, 0x100962d28 <_impl_backend$services$custom_provider_documentation_transport$$$function__2__fetch_remote_document+0x21e0>
100962bf4:     	str	x21, [x27, #0x20]
100962bf8:     	adrp	x8, 0x1025d0000 <_Nuitka_Loader_Type+0x30>
100962bfc:     	add	x8, x8, #0xf78
100962c00:     	ldr	x0, [x8, #0x48]
100962c04:     	mov	x1, x27
100962c08:     	bl	0x102592ee0 <dyld_stub_binder+0x102592ee0>
100962c0c:     	mov	x28, x0
100962c10:     	ldr	x8, [x27]
100962c14:     	subs	x8, x8, #0x1
100962c18:     	str	x8, [x27]
100962c1c:     	b.ne	0x100962c30 <_impl_backend$services$custom_provider_documentation_transport$$$function__2__fetch_remote_document+0x20e8>
100962c20:     	ldr	x8, [x27, #0x8]
100962c24:     	ldr	x8, [x8, #0x30]
100962c28:     	mov	x0, x27
100962c2c:     	blr	x8
100962c30:     	mov	w8, #0x2e               ; =46
100962c34:     	ldr	x9, [sp, #0x90]
100962c38:     	str	w8, [x9, #0x28]
100962c3c:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100962c40:     	ldr	x8, [x8, #0x188]
100962c44:     	ldr	x1, [x8]
100962c48:     	ldr	x0, [sp, #0xc8]
100962c4c:     	mov	x2, x28
100962c50:     	bl	0x10256a528 <_CALL_FUNCTION_WITH_SINGLE_ARG>
100962c54:     	mov	x27, x0
100962c58:     	ldr	x8, [x28]
100962c5c:     	subs	x8, x8, #0x1
100962c60:     	str	x8, [x28]
100962c64:     	b.ne	0x100962c78 <_impl_backend$services$custom_provider_documentation_transport$$$function__2__fetch_remote_document+0x2130>
100962c68:     	ldr	x8, [x28, #0x8]
100962c6c:     	ldr	x8, [x8, #0x30]
100962c70:     	mov	x0, x28
100962c74:     	blr	x8
100962c78:     	stur	x27, [x29, #-0xc0]
100962c7c:     	sub	x1, x29, #0xc0
100962c80:     	ldr	x0, [sp, #0xc8]
100962c84:     	bl	0x102413e7c <_RAISE_EXCEPTION_WITH_TYPE>
100962c88:     	b	0x100962d64 <_impl_backend$services$custom_provider_documentation_transport$$$function__2__fetch_remote_document+0x221c>
100962c8c:     	adrp	x8, 0x10260b000 <__MergedGlobals.147+0xe18>
100962c90:     	ldr	x2, [x8, #0x988]
100962c94:     	sub	x1, x29, #0xc0
100962c98:     	mov	x0, x22
100962c9c:     	bl	0x10256ea78 <_RAISE_CURRENT_EXCEPTION_NAME_ERROR>
100962ca0:     	b	0x100961c98 <_impl_backend$services$custom_provider_documentation_transport$$$function__2__fetch_remote_document+0x1150>
100962ca4:     	ldr	x8, [x28]
100962ca8:     	subs	x8, x8, #0x1
100962cac:     	str	x8, [x28]
100962cb0:     	b.ne	0x100962cc4 <_impl_backend$services$custom_provider_documentation_transport$$$function__2__fetch_remote_document+0x217c>
100962cb4:     	ldr	x8, [x28, #0x8]
100962cb8:     	ldr	x8, [x8, #0x30]
100962cbc:     	mov	x0, x28
100962cc0:     	blr	x8
100962cc4:     	adrp	x8, 0x10260b000 <__MergedGlobals.147+0xe18>
100962cc8:     	ldr	x2, [x8, #0xa28]
100962ccc:     	sub	x1, x29, #0xc0
100962cd0:     	ldr	x0, [sp, #0xc8]
100962cd4:     	bl	0x10240f32c <_FORMAT_UNBOUND_LOCAL_ERROR>
100962cd8:     	ldur	x8, [x29, #-0xc0]
100962cdc:     	adrp	x9, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100962ce0:     	ldr	x9, [x9, #0x388]
100962ce4:     	cmp	x8, x9
100962ce8:     	b.eq	0x100962d08 <_impl_backend$services$custom_provider_documentation_transport$$$function__2__fetch_remote_document+0x21c0>
100962cec:     	cbz	x8, 0x100962d08 <_impl_backend$services$custom_provider_documentation_transport$$$function__2__fetch_remote_document+0x21c0>
100962cf0:     	sub	x8, x29, #0xc0
100962cf4:     	sub	x1, x29, #0xc0
100962cf8:     	orr	x2, x8, #0x8
100962cfc:     	add	x3, x8, #0x10
100962d00:     	ldr	x0, [sp, #0xc8]
100962d04:     	bl	0x10240f500 <_Nuitka_Err_NormalizeException>
100962d08:     	ldur	x1, [x29, #-0xb8]
100962d0c:     	ldr	x8, [sp, #0xc8]
100962d10:     	ldr	x0, [x8, #0x140]
100962d14:     	bl	0x100964240 <_CHAIN_EXCEPTION>
100962d18:     	mov	x27, #0x0               ; =0
100962d1c:     	mov	x26, #0x0               ; =0
100962d20:     	mov	x25, #0x0               ; =0
100962d24:     	b	0x100962edc <_impl_backend$services$custom_provider_documentation_transport$$$function__2__fetch_remote_document+0x2394>
100962d28:     	ldr	x9, [sp, #0xc8]
100962d2c:     	ldr	q0, [x9, #0x60]
100962d30:     	stur	q0, [x29, #-0xc0]
100962d34:     	ldr	x8, [x9, #0x70]
100962d38:     	stur	x8, [x29, #-0xb0]
100962d3c:     	stp	xzr, xzr, [x9, #0x68]
100962d40:     	str	xzr, [x9, #0x60]
100962d44:     	ldr	x8, [x27]
100962d48:     	subs	x8, x8, #0x1
100962d4c:     	str	x8, [x27]
100962d50:     	b.ne	0x100962d64 <_impl_backend$services$custom_provider_documentation_transport$$$function__2__fetch_remote_document+0x221c>
100962d54:     	ldr	x8, [x27, #0x8]
100962d58:     	ldr	x8, [x8, #0x30]
100962d5c:     	mov	x0, x27
100962d60:     	blr	x8
100962d64:     	mov	w28, #0x2e              ; =46
100962d68:     	b	0x1009626e8 <_impl_backend$services$custom_provider_documentation_transport$$$function__2__fetch_remote_document+0x1ba0>
100962d6c:     	adrp	x8, 0x10260b000 <__MergedGlobals.147+0xe18>
100962d70:     	ldr	x2, [x8, #0x998]
100962d74:     	sub	x1, x29, #0xc0
100962d78:     	mov	x0, x22
100962d7c:     	bl	0x10256ea78 <_RAISE_CURRENT_EXCEPTION_NAME_ERROR>
100962d80:     	ldr	x8, [x21]
100962d84:     	subs	x8, x8, #0x1
100962d88:     	str	x8, [x21]
100962d8c:     	b.ne	0x100961c98 <_impl_backend$services$custom_provider_documentation_transport$$$function__2__fetch_remote_document+0x1150>
100962d90:     	b	0x100961c88 <_impl_backend$services$custom_provider_documentation_transport$$$function__2__fetch_remote_document+0x1140>
100962d94:     	adrp	x8, 0x10260b000 <__MergedGlobals.147+0xe18>
100962d98:     	ldr	x2, [x8, #0x9c0]
100962d9c:     	mov	w25, #0x24              ; =36
100962da0:     	ldr	x8, [sp, #0x90]
100962da4:     	str	w25, [x8, #0x28]
100962da8:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100962dac:     	ldr	x8, [x8, #0x1e8]
100962db0:     	ldr	x1, [x8]
100962db4:     	ldr	x21, [sp, #0xc8]
100962db8:     	mov	x0, x21
100962dbc:     	bl	0x10256a528 <_CALL_FUNCTION_WITH_SINGLE_ARG>
100962dc0:     	stur	x0, [x29, #-0xc0]
100962dc4:     	sub	x1, x29, #0xc0
100962dc8:     	mov	x0, x21
100962dcc:     	bl	0x102413e7c <_RAISE_EXCEPTION_WITH_TYPE>
100962dd0:     	mov	x22, #0x0               ; =0
100962dd4:     	b	0x100962054 <_impl_backend$services$custom_provider_documentation_transport$$$function__2__fetch_remote_document+0x150c>
100962dd8:     	adrp	x8, 0x1025d0000 <_Nuitka_Loader_Type+0x30>
100962ddc:     	add	x8, x8, #0xf78
100962de0:     	ldr	x2, [x8, #0x190]
100962de4:     	ldr	x0, [sp, #0xc8]
100962de8:     	ldr	x1, [sp, #0x80]
100962dec:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
100962df0:     	cbz	x0, 0x100962f90 <_impl_backend$services$custom_provider_documentation_transport$$$function__2__fetch_remote_document+0x2448>
100962df4:     	mov	x25, x0
100962df8:     	ldr	x2, [x21, #0x9b8]
100962dfc:     	ldr	x0, [sp, #0xc8]
100962e00:     	ldr	x1, [sp, #0xa0]
100962e04:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
100962e08:     	cbz	x0, 0x100962f48 <_impl_backend$services$custom_provider_documentation_transport$$$function__2__fetch_remote_document+0x2400>
100962e0c:     	mov	x24, x0
100962e10:     	adrp	x8, 0x1025d0000 <_Nuitka_Loader_Type+0x30>
100962e14:     	add	x8, x8, #0xf78
100962e18:     	ldr	x1, [x8, #0x18]
100962e1c:     	bl	0x10242246c <_BINARY_OPERATION_ADD_OBJECT_OBJECT_LONG>
100962e20:     	str	x0, [sp, #0xa8]
100962e24:     	ldr	x8, [x24]
100962e28:     	subs	x8, x8, #0x1
100962e2c:     	str	x8, [x24]
100962e30:     	b.ne	0x100962e44 <_impl_backend$services$custom_provider_documentation_transport$$$function__2__fetch_remote_document+0x22fc>
100962e34:     	ldr	x8, [x24, #0x8]
100962e38:     	ldr	x8, [x8, #0x30]
100962e3c:     	mov	x0, x24
100962e40:     	blr	x8
100962e44:     	ldr	x8, [sp, #0xa8]
100962e48:     	cbz	x8, 0x100962f48 <_impl_backend$services$custom_provider_documentation_transport$$$function__2__fetch_remote_document+0x2400>
100962e4c:     	mov	w8, #0x25               ; =37
100962e50:     	ldr	x9, [sp, #0x90]
100962e54:     	str	w8, [x9, #0x28]
100962e58:     	ldr	x0, [sp, #0xc8]
100962e5c:     	mov	x1, x25
100962e60:     	ldr	x2, [sp, #0xa8]
100962e64:     	bl	0x10256a528 <_CALL_FUNCTION_WITH_SINGLE_ARG>
100962e68:     	mov	x22, x0
100962e6c:     	ldr	x8, [x25]
100962e70:     	subs	x8, x8, #0x1
100962e74:     	str	x8, [x25]
100962e78:     	b.eq	0x100963308 <_impl_backend$services$custom_provider_documentation_transport$$$function__2__fetch_remote_document+0x27c0>
100962e7c:     	ldr	x9, [sp, #0xa8]
100962e80:     	ldr	x8, [x9]
100962e84:     	subs	x8, x8, #0x1
100962e88:     	str	x8, [x9]
100962e8c:     	b.eq	0x10096332c <_impl_backend$services$custom_provider_documentation_transport$$$function__2__fetch_remote_document+0x27e4>
100962e90:     	cbnz	x22, 0x100963340 <_impl_backend$services$custom_provider_documentation_transport$$$function__2__fetch_remote_document+0x27f8>
100962e94:     	b	0x100962f94 <_impl_backend$services$custom_provider_documentation_transport$$$function__2__fetch_remote_document+0x244c>
100962e98:     	ldr	x9, [sp, #0xc8]
100962e9c:     	ldr	q0, [x9, #0x60]
100962ea0:     	stur	q0, [x29, #-0xc0]
100962ea4:     	ldr	x8, [x9, #0x70]
100962ea8:     	stur	x8, [x29, #-0xb0]
100962eac:     	stp	xzr, xzr, [x9, #0x68]
100962eb0:     	str	xzr, [x9, #0x60]
100962eb4:     	ldr	x8, [x28]
100962eb8:     	subs	x8, x8, #0x1
100962ebc:     	str	x8, [x28]
100962ec0:     	b.ne	0x100962ed4 <_impl_backend$services$custom_provider_documentation_transport$$$function__2__fetch_remote_document+0x238c>
100962ec4:     	ldr	x8, [x28, #0x8]
100962ec8:     	ldr	x8, [x8, #0x30]
100962ecc:     	mov	x0, x28
100962ed0:     	blr	x8
100962ed4:     	mov	x27, #0x0               ; =0
100962ed8:     	mov	x26, #0x0               ; =0
100962edc:     	mov	w12, #0x2f              ; =47
100962ee0:     	ldr	x1, [sp, #0xb0]
100962ee4:     	ldp	x23, x9, [sp, #0x90]
100962ee8:     	ldp	x24, x10, [sp, #0x80]
100962eec:     	mov	x11, x22
100962ef0:     	b	0x100960f3c <_impl_backend$services$custom_provider_documentation_transport$$$function__2__fetch_remote_document+0x3f4>
100962ef4:     	ldr	x8, [x28, #0x8]
100962ef8:     	ldr	x8, [x8, #0x30]
100962efc:     	mov	x0, x28
100962f00:     	blr	x8
100962f04:     	ldr	x8, [x21]
100962f08:     	subs	x8, x8, #0x1
100962f0c:     	str	x8, [x21]
100962f10:     	b.ne	0x100962878 <_impl_backend$services$custom_provider_documentation_transport$$$function__2__fetch_remote_document+0x1d30>
100962f14:     	ldr	x8, [x21, #0x8]
100962f18:     	ldr	x8, [x8, #0x30]
100962f1c:     	mov	x0, x21
100962f20:     	blr	x8
100962f24:     	cbnz	x26, 0x10096287c <_impl_backend$services$custom_provider_documentation_transport$$$function__2__fetch_remote_document+0x1d34>
100962f28:     	mov	x27, #0x0               ; =0
100962f2c:     	b	0x100962b44 <_impl_backend$services$custom_provider_documentation_transport$$$function__2__fetch_remote_document+0x1ffc>
100962f30:     	adrp	x8, 0x10260b000 <__MergedGlobals.147+0xe18>
100962f34:     	ldr	x2, [x8, #0x960]
100962f38:     	sub	x1, x29, #0xc0
100962f3c:     	ldr	x0, [sp, #0xc8]
100962f40:     	bl	0x10256ea78 <_RAISE_CURRENT_EXCEPTION_NAME_ERROR>
100962f44:     	b	0x100962450 <_impl_backend$services$custom_provider_documentation_transport$$$function__2__fetch_remote_document+0x1908>
100962f48:     	ldr	x9, [sp, #0xc8]
100962f4c:     	ldr	q0, [x9, #0x60]
100962f50:     	stur	q0, [x29, #-0xc0]
100962f54:     	ldr	x8, [x9, #0x70]
100962f58:     	stur	x8, [x29, #-0xb0]
100962f5c:     	stp	xzr, xzr, [x9, #0x68]
100962f60:     	str	xzr, [x9, #0x60]
100962f64:     	ldr	x8, [x25]
100962f68:     	subs	x8, x8, #0x1
100962f6c:     	str	x8, [x25]
100962f70:     	b.ne	0x100962f84 <_impl_backend$services$custom_provider_documentation_transport$$$function__2__fetch_remote_document+0x243c>
100962f74:     	ldr	x8, [x25, #0x8]
100962f78:     	ldr	x8, [x8, #0x30]
100962f7c:     	mov	x0, x25
100962f80:     	blr	x8
100962f84:     	mov	x22, #0x0               ; =0
100962f88:     	mov	w25, #0x25              ; =37
100962f8c:     	b	0x100962054 <_impl_backend$services$custom_provider_documentation_transport$$$function__2__fetch_remote_document+0x150c>
100962f90:     	mov	x22, #0x0               ; =0
100962f94:     	ldr	x9, [sp, #0xc8]
100962f98:     	ldr	q0, [x9, #0x60]
100962f9c:     	stur	q0, [x29, #-0xc0]
100962fa0:     	ldr	x8, [x9, #0x70]
100962fa4:     	stur	x8, [x29, #-0xb0]
100962fa8:     	stp	xzr, xzr, [x9, #0x68]
100962fac:     	str	xzr, [x9, #0x60]
100962fb0:     	mov	w25, #0x25              ; =37
100962fb4:     	b	0x100962054 <_impl_backend$services$custom_provider_documentation_transport$$$function__2__fetch_remote_document+0x150c>
100962fb8:     	adrp	x8, 0x10260b000 <__MergedGlobals.147+0xe18>
100962fbc:     	ldr	x9, [x8, #0xa50]
100962fc0:     	ldr	x8, [x9]
100962fc4:     	add	x8, x8, #0x1
100962fc8:     	str	x9, [sp, #0xa8]
100962fcc:     	str	x8, [x9]
100962fd0:     	cbz	x22, 0x100963128 <_impl_backend$services$custom_provider_documentation_transport$$$function__2__fetch_remote_document+0x25e0>
100962fd4:     	adrp	x8, 0x10260b000 <__MergedGlobals.147+0xe18>
100962fd8:     	ldr	x2, [x8, #0xa60]
100962fdc:     	ldr	x0, [sp, #0xc8]
100962fe0:     	mov	x1, x22
100962fe4:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
100962fe8:     	cbz	x0, 0x100963108 <_impl_backend$services$custom_provider_documentation_transport$$$function__2__fetch_remote_document+0x25c0>
100962fec:     	mov	x28, x0
100962ff0:     	mov	w8, #0x32               ; =50
100962ff4:     	ldr	x9, [sp, #0x90]
100962ff8:     	str	w8, [x9, #0x28]
100962ffc:     	ldr	x8, [sp, #0xa8]
100963000:     	stur	x8, [x29, #-0xa0]
100963004:     	adrp	x8, 0x10260b000 <__MergedGlobals.147+0xe18>
100963008:     	add	x8, x8, #0xa68
10096300c:     	ldp	x9, x4, [x8]
100963010:     	sub	x2, x29, #0xa0
100963014:     	add	x3, x9, #0x18
100963018:     	ldr	x0, [sp, #0xc8]
10096301c:     	mov	x1, x28
100963020:     	bl	0x10241b82c <_CALL_FUNCTION_WITH_ARGS1_KW_SPLIT>
100963024:     	mov	x27, x0
100963028:     	ldr	x8, [x28]
10096302c:     	subs	x8, x8, #0x1
100963030:     	str	x8, [x28]
100963034:     	b.ne	0x100963048 <_impl_backend$services$custom_provider_documentation_transport$$$function__2__fetch_remote_document+0x2500>
100963038:     	ldr	x8, [x28, #0x8]
10096303c:     	ldr	x8, [x8, #0x30]
100963040:     	mov	x0, x28
100963044:     	blr	x8
100963048:     	cbz	x27, 0x100963108 <_impl_backend$services$custom_provider_documentation_transport$$$function__2__fetch_remote_document+0x25c0>
10096304c:     	adrp	x21, 0x10260b000 <__MergedGlobals.147+0xe18>
100963050:     	add	x21, x21, #0xa80
100963054:     	ldr	x23, [x21]
100963058:     	mov	w0, #0x3                ; =3
10096305c:     	bl	0x102592fd0 <dyld_stub_binder+0x102592fd0>
100963060:     	mov	x28, x0
100963064:     	mov	x1, x23
100963068:     	ldr	x24, [sp, #0x98]
10096306c:     	mov	x2, x24
100963070:     	bl	0x102592904 <dyld_stub_binder+0x102592904>
100963074:     	ldr	x1, [x21, #0x8]
100963078:     	mov	x0, x28
10096307c:     	mov	x2, x25
100963080:     	bl	0x102592904 <dyld_stub_binder+0x102592904>
100963084:     	ldr	x1, [x21, #0x10]
100963088:     	mov	x23, x28
10096308c:     	mov	x0, x28
100963090:     	mov	x2, x27
100963094:     	bl	0x102592904 <dyld_stub_binder+0x102592904>
100963098:     	ldr	x8, [sp, #0xc8]
10096309c:     	ldr	x0, [x8, #0x38]
1009630a0:     	bl	0x100960888 <_popFrameStack>
1009630a4:     	ldr	x8, [x24]
1009630a8:     	subs	x8, x8, #0x1
1009630ac:     	str	x8, [x24]
1009630b0:     	b.eq	0x1009634b4 <_impl_backend$services$custom_provider_documentation_transport$$$function__2__fetch_remote_document+0x296c>
1009630b4:     	ldr	x9, [sp, #0xb0]
1009630b8:     	ldr	x8, [x9]
1009630bc:     	subs	x8, x8, #0x1
1009630c0:     	str	x8, [x9]
1009630c4:     	b.eq	0x1009634d8 <_impl_backend$services$custom_provider_documentation_transport$$$function__2__fetch_remote_document+0x2990>
1009630c8:     	ldr	x8, [x20]
1009630cc:     	subs	x8, x8, #0x1
1009630d0:     	str	x8, [x20]
1009630d4:     	b.eq	0x1009634f8 <_impl_backend$services$custom_provider_documentation_transport$$$function__2__fetch_remote_document+0x29b0>
1009630d8:     	ldr	x8, [x19]
1009630dc:     	subs	x8, x8, #0x1
1009630e0:     	str	x8, [x19]
1009630e4:     	b.eq	0x100963518 <_impl_backend$services$custom_provider_documentation_transport$$$function__2__fetch_remote_document+0x29d0>
1009630e8:     	ldr	x9, [sp, #0x80]
1009630ec:     	ldr	x8, [x9]
1009630f0:     	subs	x8, x8, #0x1
1009630f4:     	str	x8, [x9]
1009630f8:     	b.eq	0x10096353c <_impl_backend$services$custom_provider_documentation_transport$$$function__2__fetch_remote_document+0x29f4>
1009630fc:     	ldr	x8, [sp, #0x88]
100963100:     	cbnz	x8, 0x100963554 <_impl_backend$services$custom_provider_documentation_transport$$$function__2__fetch_remote_document+0x2a0c>
100963104:     	b	0x100963578 <_impl_backend$services$custom_provider_documentation_transport$$$function__2__fetch_remote_document+0x2a30>
100963108:     	ldr	x9, [sp, #0xc8]
10096310c:     	ldr	q0, [x9, #0x60]
100963110:     	stur	q0, [x29, #-0xc0]
100963114:     	ldr	x8, [x9, #0x70]
100963118:     	stur	x8, [x29, #-0xb0]
10096311c:     	stp	xzr, xzr, [x9, #0x68]
100963120:     	str	xzr, [x9, #0x60]
100963124:     	b	0x10096317c <_impl_backend$services$custom_provider_documentation_transport$$$function__2__fetch_remote_document+0x2634>
100963128:     	adrp	x8, 0x10260b000 <__MergedGlobals.147+0xe18>
10096312c:     	ldr	x2, [x8, #0xa58]
100963130:     	sub	x1, x29, #0xc0
100963134:     	ldr	x0, [sp, #0xc8]
100963138:     	bl	0x10240f32c <_FORMAT_UNBOUND_LOCAL_ERROR>
10096313c:     	ldur	x8, [x29, #-0xc0]
100963140:     	adrp	x9, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100963144:     	ldr	x9, [x9, #0x388]
100963148:     	cmp	x8, x9
10096314c:     	b.eq	0x10096316c <_impl_backend$services$custom_provider_documentation_transport$$$function__2__fetch_remote_document+0x2624>
100963150:     	cbz	x8, 0x10096316c <_impl_backend$services$custom_provider_documentation_transport$$$function__2__fetch_remote_document+0x2624>
100963154:     	sub	x8, x29, #0xc0
100963158:     	sub	x1, x29, #0xc0
10096315c:     	orr	x2, x8, #0x8
100963160:     	add	x3, x8, #0x10
100963164:     	ldr	x0, [sp, #0xc8]
100963168:     	bl	0x10240f500 <_Nuitka_Err_NormalizeException>
10096316c:     	ldur	x1, [x29, #-0xb8]
100963170:     	ldr	x8, [sp, #0xc8]
100963174:     	ldr	x0, [x8, #0x140]
100963178:     	bl	0x100964240 <_CHAIN_EXCEPTION>
10096317c:     	ldur	q0, [x29, #-0xc0]
100963180:     	stur	q0, [x29, #-0xa0]
100963184:     	ldur	x8, [x29, #-0xb0]
100963188:     	stur	x8, [x29, #-0x90]
10096318c:     	stp	xzr, xzr, [x29, #-0xb8]
100963190:     	stur	xzr, [x29, #-0xc0]
100963194:     	ldr	x8, [sp, #0xc8]
100963198:     	ldr	x23, [x8, #0x140]
10096319c:     	cbz	x23, 0x1009631ac <_impl_backend$services$custom_provider_documentation_transport$$$function__2__fetch_remote_document+0x2664>
1009631a0:     	ldr	x8, [x23]
1009631a4:     	add	x8, x8, #0x1
1009631a8:     	str	x8, [x23]
1009631ac:     	ldur	x21, [x29, #-0x90]
1009631b0:     	ldr	x0, [sp, #0x90]
1009631b4:     	mov	w1, #0x32               ; =50
1009631b8:     	bl	0x102443930 <_MAKE_TRACEBACK>
1009631bc:     	mov	x28, x0
1009631c0:     	cbz	x21, 0x1009631d4 <_impl_backend$services$custom_provider_documentation_transport$$$function__2__fetch_remote_document+0x268c>
1009631c4:     	str	x21, [x28, #0x10]
1009631c8:     	ldr	x8, [x21]
1009631cc:     	add	x8, x8, #0x1
1009631d0:     	str	x8, [x21]
1009631d4:     	ldur	x0, [x29, #-0x90]
1009631d8:     	cbz	x0, 0x1009631f8 <_impl_backend$services$custom_provider_documentation_transport$$$function__2__fetch_remote_document+0x26b0>
1009631dc:     	ldr	x8, [x0]
1009631e0:     	subs	x8, x8, #0x1
1009631e4:     	str	x8, [x0]
1009631e8:     	b.ne	0x1009631f8 <_impl_backend$services$custom_provider_documentation_transport$$$function__2__fetch_remote_document+0x26b0>
1009631ec:     	ldr	x8, [x0, #0x8]
1009631f0:     	ldr	x8, [x8, #0x30]
1009631f4:     	blr	x8
1009631f8:     	stur	x28, [x29, #-0x90]
1009631fc:     	sub	x1, x29, #0xa0
100963200:     	ldr	x21, [sp, #0xc8]
100963204:     	mov	x0, x21
100963208:     	bl	0x100963e10 <_PUBLISH_CURRENT_EXCEPTION>
10096320c:     	ldr	x8, [x21, #0x140]
100963210:     	ldr	x1, [x8, #0x8]
100963214:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100963218:     	ldr	x8, [x8, #0x140]
10096321c:     	ldr	x2, [x8]
100963220:     	mov	x0, x21
100963224:     	bl	0x100963f50 <_EXCEPTION_MATCH_BOOL>
100963228:     	cbz	w0, 0x1009632cc <_impl_backend$services$custom_provider_documentation_transport$$$function__2__fetch_remote_document+0x2784>
10096322c:     	cbz	x22, 0x1009633f0 <_impl_backend$services$custom_provider_documentation_transport$$$function__2__fetch_remote_document+0x28a8>
100963230:     	adrp	x8, 0x10260b000 <__MergedGlobals.147+0xe18>
100963234:     	ldr	x2, [x8, #0xa60]
100963238:     	ldr	x0, [sp, #0xc8]
10096323c:     	mov	x1, x22
100963240:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
100963244:     	cbz	x0, 0x1009633d0 <_impl_backend$services$custom_provider_documentation_transport$$$function__2__fetch_remote_document+0x2888>
100963248:     	mov	x28, x0
10096324c:     	mov	w8, #0x34               ; =52
100963250:     	ldr	x9, [sp, #0x90]
100963254:     	str	w8, [x9, #0x28]
100963258:     	adrp	x8, 0x10260b000 <__MergedGlobals.147+0xe18>
10096325c:     	add	x8, x8, #0xa70
100963260:     	ldp	x3, x9, [x8]
100963264:     	add	x2, x9, #0x18
100963268:     	ldr	x0, [sp, #0xc8]
10096326c:     	mov	x1, x28
100963270:     	bl	0x10241b5fc <_CALL_FUNCTION_WITH_ARGS1_VECTORCALL>
100963274:     	mov	x27, x0
100963278:     	ldr	x8, [x28]
10096327c:     	subs	x8, x8, #0x1
100963280:     	str	x8, [x28]
100963284:     	b.ne	0x100963298 <_impl_backend$services$custom_provider_documentation_transport$$$function__2__fetch_remote_document+0x2750>
100963288:     	ldr	x8, [x28, #0x8]
10096328c:     	ldr	x8, [x8, #0x30]
100963290:     	mov	x0, x28
100963294:     	blr	x8
100963298:     	cbz	x27, 0x1009633d0 <_impl_backend$services$custom_provider_documentation_transport$$$function__2__fetch_remote_document+0x2888>
10096329c:     	ldr	x8, [sp, #0xc8]
1009632a0:     	ldr	x0, [x8, #0x140]
1009632a4:     	str	x23, [x8, #0x140]
1009632a8:     	cbz	x0, 0x10096304c <_impl_backend$services$custom_provider_documentation_transport$$$function__2__fetch_remote_document+0x2504>
1009632ac:     	ldr	x8, [x0]
1009632b0:     	subs	x8, x8, #0x1
1009632b4:     	str	x8, [x0]
1009632b8:     	b.ne	0x10096304c <_impl_backend$services$custom_provider_documentation_transport$$$function__2__fetch_remote_document+0x2504>
1009632bc:     	ldr	x8, [x0, #0x8]
1009632c0:     	ldr	x8, [x8, #0x30]
1009632c4:     	blr	x8
1009632c8:     	b	0x10096304c <_impl_backend$services$custom_provider_documentation_transport$$$function__2__fetch_remote_document+0x2504>
1009632cc:     	sub	x1, x29, #0xc0
1009632d0:     	ldr	x0, [sp, #0xc8]
1009632d4:     	bl	0x10241475c <_RERAISE_EXCEPTION>
1009632d8:     	tbz	w0, #0x0, 0x1009639c4 <_impl_backend$services$custom_provider_documentation_transport$$$function__2__fetch_remote_document+0x2e7c>
1009632dc:     	mov	w21, #0x0               ; =0
1009632e0:     	ldur	x8, [x29, #-0xb0]
1009632e4:     	cbz	x8, 0x100963448 <_impl_backend$services$custom_provider_documentation_transport$$$function__2__fetch_remote_document+0x2900>
1009632e8:     	ldr	x9, [x8, #0x18]
1009632ec:     	ldr	x10, [sp, #0x90]
1009632f0:     	cmp	x9, x10
1009632f4:     	b.ne	0x100963448 <_impl_backend$services$custom_provider_documentation_transport$$$function__2__fetch_remote_document+0x2900>
1009632f8:     	ldr	w8, [x8, #0x24]
1009632fc:     	ldr	x9, [sp, #0x90]
100963300:     	str	w8, [x9, #0x28]
100963304:     	b	0x100963448 <_impl_backend$services$custom_provider_documentation_transport$$$function__2__fetch_remote_document+0x2900>
100963308:     	ldr	x8, [x25, #0x8]
10096330c:     	ldr	x8, [x8, #0x30]
100963310:     	mov	x0, x25
100963314:     	blr	x8
100963318:     	ldr	x9, [sp, #0xa8]
10096331c:     	ldr	x8, [x9]
100963320:     	subs	x8, x8, #0x1
100963324:     	str	x8, [x9]
100963328:     	b.ne	0x100962e90 <_impl_backend$services$custom_provider_documentation_transport$$$function__2__fetch_remote_document+0x2348>
10096332c:     	ldr	x0, [sp, #0xa8]
100963330:     	ldr	x8, [x0, #0x8]
100963334:     	ldr	x8, [x8, #0x30]
100963338:     	blr	x8
10096333c:     	cbz	x22, 0x100962f94 <_impl_backend$services$custom_provider_documentation_transport$$$function__2__fetch_remote_document+0x244c>
100963340:     	ldr	x0, [sp, #0xc8]
100963344:     	mov	x1, x22
100963348:     	bl	0x10256fa2c <_BUILTIN_LEN>
10096334c:     	cbz	x0, 0x1009633ac <_impl_backend$services$custom_provider_documentation_transport$$$function__2__fetch_remote_document+0x2864>
100963350:     	mov	x25, x0
100963354:     	ldr	x2, [x21, #0x9b8]
100963358:     	ldr	x0, [sp, #0xc8]
10096335c:     	ldr	x1, [sp, #0xa0]
100963360:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
100963364:     	cbz	x0, 0x100963700 <_impl_backend$services$custom_provider_documentation_transport$$$function__2__fetch_remote_document+0x2bb8>
100963368:     	mov	x21, x0
10096336c:     	mov	x0, x25
100963370:     	mov	x1, x21
100963374:     	bl	0x1025885b0 <_RICH_COMPARE_GT_NBOOL_LONG_OBJECT>
100963378:     	mov	x24, x0
10096337c:     	ldr	x8, [x25]
100963380:     	subs	x8, x8, #0x1
100963384:     	str	x8, [x25]
100963388:     	b.eq	0x100963734 <_impl_backend$services$custom_provider_documentation_transport$$$function__2__fetch_remote_document+0x2bec>
10096338c:     	ldr	x8, [x21]
100963390:     	subs	x8, x8, #0x1
100963394:     	str	x8, [x21]
100963398:     	b.eq	0x100963754 <_impl_backend$services$custom_provider_documentation_transport$$$function__2__fetch_remote_document+0x2c0c>
10096339c:     	cmp	w24, #0x1
1009633a0:     	b.eq	0x10096376c <_impl_backend$services$custom_provider_documentation_transport$$$function__2__fetch_remote_document+0x2c24>
1009633a4:     	cmn	w24, #0x1
1009633a8:     	b.ne	0x1009637ac <_impl_backend$services$custom_provider_documentation_transport$$$function__2__fetch_remote_document+0x2c64>
1009633ac:     	ldr	x9, [sp, #0xc8]
1009633b0:     	ldr	q0, [x9, #0x60]
1009633b4:     	stur	q0, [x29, #-0xc0]
1009633b8:     	ldr	x8, [x9, #0x70]
1009633bc:     	stur	x8, [x29, #-0xb0]
1009633c0:     	stp	xzr, xzr, [x9, #0x68]
1009633c4:     	str	xzr, [x9, #0x60]
1009633c8:     	mov	w25, #0x26              ; =38
1009633cc:     	b	0x100962054 <_impl_backend$services$custom_provider_documentation_transport$$$function__2__fetch_remote_document+0x150c>
1009633d0:     	ldr	x9, [sp, #0xc8]
1009633d4:     	ldr	q0, [x9, #0x60]
1009633d8:     	stur	q0, [x29, #-0xc0]
1009633dc:     	ldr	x8, [x9, #0x70]
1009633e0:     	stur	x8, [x29, #-0xb0]
1009633e4:     	stp	xzr, xzr, [x9, #0x68]
1009633e8:     	str	xzr, [x9, #0x60]
1009633ec:     	b	0x100963444 <_impl_backend$services$custom_provider_documentation_transport$$$function__2__fetch_remote_document+0x28fc>
1009633f0:     	adrp	x8, 0x10260b000 <__MergedGlobals.147+0xe18>
1009633f4:     	ldr	x2, [x8, #0xa58]
1009633f8:     	sub	x1, x29, #0xc0
1009633fc:     	ldr	x0, [sp, #0xc8]
100963400:     	bl	0x10240f32c <_FORMAT_UNBOUND_LOCAL_ERROR>
100963404:     	ldur	x8, [x29, #-0xc0]
100963408:     	adrp	x9, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
10096340c:     	ldr	x9, [x9, #0x388]
100963410:     	cmp	x8, x9
100963414:     	b.eq	0x100963434 <_impl_backend$services$custom_provider_documentation_transport$$$function__2__fetch_remote_document+0x28ec>
100963418:     	cbz	x8, 0x100963434 <_impl_backend$services$custom_provider_documentation_transport$$$function__2__fetch_remote_document+0x28ec>
10096341c:     	sub	x8, x29, #0xc0
100963420:     	sub	x1, x29, #0xc0
100963424:     	orr	x2, x8, #0x8
100963428:     	add	x3, x8, #0x10
10096342c:     	ldr	x0, [sp, #0xc8]
100963430:     	bl	0x10240f500 <_Nuitka_Err_NormalizeException>
100963434:     	ldur	x1, [x29, #-0xb8]
100963438:     	ldr	x8, [sp, #0xc8]
10096343c:     	ldr	x0, [x8, #0x140]
100963440:     	bl	0x100964240 <_CHAIN_EXCEPTION>
100963444:     	mov	w21, #0x34              ; =52
100963448:     	ldur	q0, [x29, #-0xc0]
10096344c:     	stur	q0, [x29, #-0xe0]
100963450:     	ldur	x8, [x29, #-0xb0]
100963454:     	stur	x8, [x29, #-0xd0]
100963458:     	stp	xzr, xzr, [x29, #-0xb8]
10096345c:     	stur	xzr, [x29, #-0xc0]
100963460:     	ldr	x8, [sp, #0xc8]
100963464:     	ldr	x0, [x8, #0x140]
100963468:     	str	x23, [x8, #0x140]
10096346c:     	cbz	x0, 0x10096348c <_impl_backend$services$custom_provider_documentation_transport$$$function__2__fetch_remote_document+0x2944>
100963470:     	ldr	x8, [x0]
100963474:     	subs	x8, x8, #0x1
100963478:     	str	x8, [x0]
10096347c:     	b.ne	0x10096348c <_impl_backend$services$custom_provider_documentation_transport$$$function__2__fetch_remote_document+0x2944>
100963480:     	ldr	x8, [x0, #0x8]
100963484:     	ldr	x8, [x8, #0x30]
100963488:     	blr	x8
10096348c:     	ldur	q0, [x29, #-0xe0]
100963490:     	stur	q0, [x29, #-0xc0]
100963494:     	ldur	x8, [x29, #-0xd0]
100963498:     	stur	x8, [x29, #-0xb0]
10096349c:     	ldp	x27, x1, [sp, #0xa8]
1009634a0:     	ldp	x23, x9, [sp, #0x90]
1009634a4:     	ldp	x24, x10, [sp, #0x80]
1009634a8:     	mov	x11, x22
1009634ac:     	mov	x12, x21
1009634b0:     	b	0x100960f3c <_impl_backend$services$custom_provider_documentation_transport$$$function__2__fetch_remote_document+0x3f4>
1009634b4:     	ldr	x0, [sp, #0x98]
1009634b8:     	ldr	x8, [x0, #0x8]
1009634bc:     	ldr	x8, [x8, #0x30]
1009634c0:     	blr	x8
1009634c4:     	ldr	x9, [sp, #0xb0]
1009634c8:     	ldr	x8, [x9]
1009634cc:     	subs	x8, x8, #0x1
1009634d0:     	str	x8, [x9]
1009634d4:     	b.ne	0x1009630c8 <_impl_backend$services$custom_provider_documentation_transport$$$function__2__fetch_remote_document+0x2580>
1009634d8:     	ldr	x0, [sp, #0xb0]
1009634dc:     	ldr	x8, [x0, #0x8]
1009634e0:     	ldr	x8, [x8, #0x30]
1009634e4:     	blr	x8
1009634e8:     	ldr	x8, [x20]
1009634ec:     	subs	x8, x8, #0x1
1009634f0:     	str	x8, [x20]
1009634f4:     	b.ne	0x1009630d8 <_impl_backend$services$custom_provider_documentation_transport$$$function__2__fetch_remote_document+0x2590>
1009634f8:     	ldr	x8, [x20, #0x8]
1009634fc:     	ldr	x8, [x8, #0x30]
100963500:     	mov	x0, x20
100963504:     	blr	x8
100963508:     	ldr	x8, [x19]
10096350c:     	subs	x8, x8, #0x1
100963510:     	str	x8, [x19]
100963514:     	b.ne	0x1009630e8 <_impl_backend$services$custom_provider_documentation_transport$$$function__2__fetch_remote_document+0x25a0>
100963518:     	ldr	x8, [x19, #0x8]
10096351c:     	ldr	x8, [x8, #0x30]
100963520:     	mov	x0, x19
100963524:     	blr	x8
100963528:     	ldr	x9, [sp, #0x80]
10096352c:     	ldr	x8, [x9]
100963530:     	subs	x8, x8, #0x1
100963534:     	str	x8, [x9]
100963538:     	b.ne	0x1009630fc <_impl_backend$services$custom_provider_documentation_transport$$$function__2__fetch_remote_document+0x25b4>
10096353c:     	ldr	x0, [sp, #0x80]
100963540:     	ldr	x8, [x0, #0x8]
100963544:     	ldr	x8, [x8, #0x30]
100963548:     	blr	x8
10096354c:     	ldr	x8, [sp, #0x88]
100963550:     	cbz	x8, 0x100963578 <_impl_backend$services$custom_provider_documentation_transport$$$function__2__fetch_remote_document+0x2a30>
100963554:     	ldr	x9, [sp, #0x88]
100963558:     	ldr	x8, [x9]
10096355c:     	subs	x8, x8, #0x1
100963560:     	str	x8, [x9]
100963564:     	b.ne	0x100963578 <_impl_backend$services$custom_provider_documentation_transport$$$function__2__fetch_remote_document+0x2a30>
100963568:     	ldr	x0, [sp, #0x88]
10096356c:     	ldr	x8, [x0, #0x8]
100963570:     	ldr	x8, [x8, #0x30]
100963574:     	blr	x8
100963578:     	ldr	x8, [x22]
10096357c:     	subs	x8, x8, #0x1
100963580:     	str	x8, [x22]
100963584:     	b.eq	0x100963610 <_impl_backend$services$custom_provider_documentation_transport$$$function__2__fetch_remote_document+0x2ac8>
100963588:     	ldr	x8, [x25]
10096358c:     	subs	x8, x8, #0x1
100963590:     	str	x8, [x25]
100963594:     	b.eq	0x100963630 <_impl_backend$services$custom_provider_documentation_transport$$$function__2__fetch_remote_document+0x2ae8>
100963598:     	ldr	x8, [x26]
10096359c:     	subs	x8, x8, #0x1
1009635a0:     	str	x8, [x26]
1009635a4:     	b.eq	0x100963650 <_impl_backend$services$custom_provider_documentation_transport$$$function__2__fetch_remote_document+0x2b08>
1009635a8:     	ldr	x9, [sp, #0xa8]
1009635ac:     	ldr	x8, [x9]
1009635b0:     	subs	x8, x8, #0x1
1009635b4:     	str	x8, [x9]
1009635b8:     	b.eq	0x100963674 <_impl_backend$services$custom_provider_documentation_transport$$$function__2__fetch_remote_document+0x2b2c>
1009635bc:     	ldr	x8, [x27]
1009635c0:     	subs	x8, x8, #0x1
1009635c4:     	str	x8, [x27]
1009635c8:     	b.eq	0x100963694 <_impl_backend$services$custom_provider_documentation_transport$$$function__2__fetch_remote_document+0x2b4c>
1009635cc:     	ldr	x9, [sp, #0xa0]
1009635d0:     	ldr	x8, [x9]
1009635d4:     	subs	x8, x8, #0x1
1009635d8:     	str	x8, [x9]
1009635dc:     	b.eq	0x1009636b8 <_impl_backend$services$custom_provider_documentation_transport$$$function__2__fetch_remote_document+0x2b70>
1009635e0:     	ldr	x9, [sp, #0xb8]
1009635e4:     	ldr	x8, [x9]
1009635e8:     	subs	x8, x8, #0x1
1009635ec:     	str	x8, [x9]
1009635f0:     	b.eq	0x1009636dc <_impl_backend$services$custom_provider_documentation_transport$$$function__2__fetch_remote_document+0x2b94>
1009635f4:     	ldr	x19, [sp, #0xc0]
1009635f8:     	ldr	x8, [x19]
1009635fc:     	subs	x8, x8, #0x1
100963600:     	str	x8, [x19]
100963604:     	mov	x0, x23
100963608:     	b.ne	0x100961360 <_impl_backend$services$custom_provider_documentation_transport$$$function__2__fetch_remote_document+0x818>
10096360c:     	b	0x100961348 <_impl_backend$services$custom_provider_documentation_transport$$$function__2__fetch_remote_document+0x800>
100963610:     	ldr	x8, [x22, #0x8]
100963614:     	ldr	x8, [x8, #0x30]
100963618:     	mov	x0, x22
10096361c:     	blr	x8
100963620:     	ldr	x8, [x25]
100963624:     	subs	x8, x8, #0x1
100963628:     	str	x8, [x25]
10096362c:     	b.ne	0x100963598 <_impl_backend$services$custom_provider_documentation_transport$$$function__2__fetch_remote_document+0x2a50>
100963630:     	ldr	x8, [x25, #0x8]
100963634:     	ldr	x8, [x8, #0x30]
100963638:     	mov	x0, x25
10096363c:     	blr	x8
100963640:     	ldr	x8, [x26]
100963644:     	subs	x8, x8, #0x1
100963648:     	str	x8, [x26]
10096364c:     	b.ne	0x1009635a8 <_impl_backend$services$custom_provider_documentation_transport$$$function__2__fetch_remote_document+0x2a60>
100963650:     	ldr	x8, [x26, #0x8]
100963654:     	ldr	x8, [x8, #0x30]
100963658:     	mov	x0, x26
10096365c:     	blr	x8
100963660:     	ldr	x9, [sp, #0xa8]
100963664:     	ldr	x8, [x9]
100963668:     	subs	x8, x8, #0x1
10096366c:     	str	x8, [x9]
100963670:     	b.ne	0x1009635bc <_impl_backend$services$custom_provider_documentation_transport$$$function__2__fetch_remote_document+0x2a74>
100963674:     	ldr	x0, [sp, #0xa8]
100963678:     	ldr	x8, [x0, #0x8]
10096367c:     	ldr	x8, [x8, #0x30]
100963680:     	blr	x8
100963684:     	ldr	x8, [x27]
100963688:     	subs	x8, x8, #0x1
10096368c:     	str	x8, [x27]
100963690:     	b.ne	0x1009635cc <_impl_backend$services$custom_provider_documentation_transport$$$function__2__fetch_remote_document+0x2a84>
100963694:     	ldr	x8, [x27, #0x8]
100963698:     	ldr	x8, [x8, #0x30]
10096369c:     	mov	x0, x27
1009636a0:     	blr	x8
1009636a4:     	ldr	x9, [sp, #0xa0]
1009636a8:     	ldr	x8, [x9]
1009636ac:     	subs	x8, x8, #0x1
1009636b0:     	str	x8, [x9]
1009636b4:     	b.ne	0x1009635e0 <_impl_backend$services$custom_provider_documentation_transport$$$function__2__fetch_remote_document+0x2a98>
1009636b8:     	ldr	x0, [sp, #0xa0]
1009636bc:     	ldr	x8, [x0, #0x8]
1009636c0:     	ldr	x8, [x8, #0x30]
1009636c4:     	blr	x8
1009636c8:     	ldr	x9, [sp, #0xb8]
1009636cc:     	ldr	x8, [x9]
1009636d0:     	subs	x8, x8, #0x1
1009636d4:     	str	x8, [x9]
1009636d8:     	b.ne	0x1009635f4 <_impl_backend$services$custom_provider_documentation_transport$$$function__2__fetch_remote_document+0x2aac>
1009636dc:     	ldr	x0, [sp, #0xb8]
1009636e0:     	ldr	x8, [x0, #0x8]
1009636e4:     	ldr	x8, [x8, #0x30]
1009636e8:     	blr	x8
1009636ec:     	b	0x1009635f4 <_impl_backend$services$custom_provider_documentation_transport$$$function__2__fetch_remote_document+0x2aac>
1009636f0:     	mov	w28, #0x20              ; =32
1009636f4:     	ldur	x8, [x29, #-0xb0]
1009636f8:     	cbnz	x8, 0x1009624e4 <_impl_backend$services$custom_provider_documentation_transport$$$function__2__fetch_remote_document+0x199c>
1009636fc:     	b	0x100962454 <_impl_backend$services$custom_provider_documentation_transport$$$function__2__fetch_remote_document+0x190c>
100963700:     	ldr	x9, [sp, #0xc8]
100963704:     	ldr	q0, [x9, #0x60]
100963708:     	stur	q0, [x29, #-0xc0]
10096370c:     	ldr	x8, [x9, #0x70]
100963710:     	stur	x8, [x29, #-0xb0]
100963714:     	stp	xzr, xzr, [x9, #0x68]
100963718:     	str	xzr, [x9, #0x60]
10096371c:     	ldr	x8, [x25]
100963720:     	subs	x8, x8, #0x1
100963724:     	str	x8, [x25]
100963728:     	b.eq	0x1009638a4 <_impl_backend$services$custom_provider_documentation_transport$$$function__2__fetch_remote_document+0x2d5c>
10096372c:     	mov	w25, #0x26              ; =38
100963730:     	b	0x100962054 <_impl_backend$services$custom_provider_documentation_transport$$$function__2__fetch_remote_document+0x150c>
100963734:     	ldr	x8, [x25, #0x8]
100963738:     	ldr	x8, [x8, #0x30]
10096373c:     	mov	x0, x25
100963740:     	blr	x8
100963744:     	ldr	x8, [x21]
100963748:     	subs	x8, x8, #0x1
10096374c:     	str	x8, [x21]
100963750:     	b.ne	0x10096339c <_impl_backend$services$custom_provider_documentation_transport$$$function__2__fetch_remote_document+0x2854>
100963754:     	ldr	x8, [x21, #0x8]
100963758:     	ldr	x8, [x8, #0x30]
10096375c:     	mov	x0, x21
100963760:     	blr	x8
100963764:     	cmp	w24, #0x1
100963768:     	b.ne	0x1009633a4 <_impl_backend$services$custom_provider_documentation_transport$$$function__2__fetch_remote_document+0x285c>
10096376c:     	adrp	x8, 0x10260b000 <__MergedGlobals.147+0xe18>
100963770:     	ldr	x2, [x8, #0x9c0]
100963774:     	mov	w25, #0x27              ; =39
100963778:     	ldr	x8, [sp, #0x90]
10096377c:     	str	w25, [x8, #0x28]
100963780:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100963784:     	ldr	x8, [x8, #0x1e8]
100963788:     	ldr	x1, [x8]
10096378c:     	ldr	x21, [sp, #0xc8]
100963790:     	mov	x0, x21
100963794:     	bl	0x10256a528 <_CALL_FUNCTION_WITH_SINGLE_ARG>
100963798:     	stur	x0, [x29, #-0xc0]
10096379c:     	sub	x1, x29, #0xc0
1009637a0:     	mov	x0, x21
1009637a4:     	bl	0x102413e7c <_RAISE_EXCEPTION_WITH_TYPE>
1009637a8:     	b	0x100962054 <_impl_backend$services$custom_provider_documentation_transport$$$function__2__fetch_remote_document+0x150c>
1009637ac:     	ldr	x2, [x28, #0x9a8]
1009637b0:     	ldr	x0, [sp, #0xc8]
1009637b4:     	ldr	x1, [sp, #0x80]
1009637b8:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
1009637bc:     	cbz	x0, 0x100963978 <_impl_backend$services$custom_provider_documentation_transport$$$function__2__fetch_remote_document+0x2e30>
1009637c0:     	mov	x28, x0
1009637c4:     	adrp	x8, 0x1025d0000 <_Nuitka_Loader_Type+0x30>
1009637c8:     	add	x8, x8, #0xf78
1009637cc:     	ldr	x2, [x8, #0x160]
1009637d0:     	ldr	x0, [sp, #0xc8]
1009637d4:     	mov	x1, x28
1009637d8:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
1009637dc:     	mov	x25, x0
1009637e0:     	ldr	x8, [x28]
1009637e4:     	subs	x8, x8, #0x1
1009637e8:     	str	x8, [x28]
1009637ec:     	b.ne	0x100963800 <_impl_backend$services$custom_provider_documentation_transport$$$function__2__fetch_remote_document+0x2cb8>
1009637f0:     	ldr	x8, [x28, #0x8]
1009637f4:     	ldr	x8, [x8, #0x30]
1009637f8:     	mov	x0, x28
1009637fc:     	blr	x8
100963800:     	cbz	x25, 0x100963978 <_impl_backend$services$custom_provider_documentation_transport$$$function__2__fetch_remote_document+0x2e30>
100963804:     	mov	w8, #0x28               ; =40
100963808:     	ldr	x9, [sp, #0x90]
10096380c:     	str	w8, [x9, #0x28]
100963810:     	adrp	x8, 0x10260b000 <__MergedGlobals.147+0xe18>
100963814:     	ldr	x2, [x8, #0x9c8]
100963818:     	ldr	x0, [sp, #0xc8]
10096381c:     	mov	x1, x25
100963820:     	bl	0x10257083c <_CALL_FUNCTION_WITH_POS_ARGS1>
100963824:     	mov	x28, x0
100963828:     	ldr	x8, [x25]
10096382c:     	subs	x8, x8, #0x1
100963830:     	str	x8, [x25]
100963834:     	b.ne	0x100963848 <_impl_backend$services$custom_provider_documentation_transport$$$function__2__fetch_remote_document+0x2d00>
100963838:     	ldr	x8, [x25, #0x8]
10096383c:     	ldr	x8, [x8, #0x30]
100963840:     	mov	x0, x25
100963844:     	blr	x8
100963848:     	cbz	x28, 0x100963978 <_impl_backend$services$custom_provider_documentation_transport$$$function__2__fetch_remote_document+0x2e30>
10096384c:     	mov	x0, x28
100963850:     	bl	0x100960340 <_CHECK_IF_TRUE>
100963854:     	cmp	w0, #0x1
100963858:     	b.eq	0x100963904 <_impl_backend$services$custom_provider_documentation_transport$$$function__2__fetch_remote_document+0x2dbc>
10096385c:     	cmn	w0, #0x1
100963860:     	b.ne	0x1009638cc <_impl_backend$services$custom_provider_documentation_transport$$$function__2__fetch_remote_document+0x2d84>
100963864:     	ldr	x9, [sp, #0xc8]
100963868:     	ldr	q0, [x9, #0x60]
10096386c:     	stur	q0, [x29, #-0xc0]
100963870:     	ldr	x8, [x9, #0x70]
100963874:     	stur	x8, [x29, #-0xb0]
100963878:     	stp	xzr, xzr, [x9, #0x68]
10096387c:     	str	xzr, [x9, #0x60]
100963880:     	ldr	x8, [x28]
100963884:     	subs	x8, x8, #0x1
100963888:     	str	x8, [x28]
10096388c:     	b.ne	0x100963994 <_impl_backend$services$custom_provider_documentation_transport$$$function__2__fetch_remote_document+0x2e4c>
100963890:     	ldr	x8, [x28, #0x8]
100963894:     	ldr	x8, [x8, #0x30]
100963898:     	mov	x0, x28
10096389c:     	blr	x8
1009638a0:     	b	0x100963994 <_impl_backend$services$custom_provider_documentation_transport$$$function__2__fetch_remote_document+0x2e4c>
1009638a4:     	ldr	x8, [x25, #0x8]
1009638a8:     	ldr	x8, [x8, #0x30]
1009638ac:     	mov	x0, x25
1009638b0:     	blr	x8
1009638b4:     	mov	w25, #0x26              ; =38
1009638b8:     	b	0x100962054 <_impl_backend$services$custom_provider_documentation_transport$$$function__2__fetch_remote_document+0x150c>
1009638bc:     	mov	w28, #0x21              ; =33
1009638c0:     	ldur	x8, [x29, #-0xb0]
1009638c4:     	cbnz	x8, 0x1009621c4 <_impl_backend$services$custom_provider_documentation_transport$$$function__2__fetch_remote_document+0x167c>
1009638c8:     	b	0x1009621e0 <_impl_backend$services$custom_provider_documentation_transport$$$function__2__fetch_remote_document+0x1698>
1009638cc:     	ldr	x8, [x28]
1009638d0:     	subs	x8, x8, #0x1
1009638d4:     	str	x8, [x28]
1009638d8:     	b.ne	0x1009638ec <_impl_backend$services$custom_provider_documentation_transport$$$function__2__fetch_remote_document+0x2da4>
1009638dc:     	ldr	x8, [x28, #0x8]
1009638e0:     	ldr	x8, [x8, #0x30]
1009638e4:     	mov	x0, x28
1009638e8:     	blr	x8
1009638ec:     	adrp	x8, 0x1025d0000 <_Nuitka_Loader_Type+0x30>
1009638f0:     	add	x8, x8, #0xf78
1009638f4:     	ldr	x28, [x8, #0x48]
1009638f8:     	ldr	x8, [x28]
1009638fc:     	add	x8, x8, #0x1
100963900:     	str	x8, [x28]
100963904:     	mov	x0, x28
100963908:     	bl	0x10256f3f4 <_BUILTIN_UNICODE1>
10096390c:     	mov	x25, x0
100963910:     	ldr	x8, [x28]
100963914:     	subs	x8, x8, #0x1
100963918:     	str	x8, [x28]
10096391c:     	b.ne	0x100963930 <_impl_backend$services$custom_provider_documentation_transport$$$function__2__fetch_remote_document+0x2de8>
100963920:     	ldr	x8, [x28, #0x8]
100963924:     	ldr	x8, [x8, #0x30]
100963928:     	mov	x0, x28
10096392c:     	blr	x8
100963930:     	cbz	x25, 0x100963978 <_impl_backend$services$custom_provider_documentation_transport$$$function__2__fetch_remote_document+0x2e30>
100963934:     	mov	w8, #0x21               ; =33
100963938:     	ldr	x9, [sp, #0x90]
10096393c:     	str	w8, [x9, #0x28]
100963940:     	adrp	x8, 0x10260b000 <__MergedGlobals.147+0xe18>
100963944:     	ldr	x2, [x8, #0x9d0]
100963948:     	ldr	x0, [sp, #0xc8]
10096394c:     	mov	x1, x23
100963950:     	bl	0x102570d5c <_CALL_FUNCTION_WITH_POS_ARGS3>
100963954:     	cbnz	x0, 0x10096278c <_impl_backend$services$custom_provider_documentation_transport$$$function__2__fetch_remote_document+0x1c44>
100963958:     	ldr	x9, [sp, #0xc8]
10096395c:     	ldr	q0, [x9, #0x60]
100963960:     	stur	q0, [x29, #-0xc0]
100963964:     	ldr	x8, [x9, #0x70]
100963968:     	stur	x8, [x29, #-0xb0]
10096396c:     	stp	xzr, xzr, [x9, #0x68]
100963970:     	str	xzr, [x9, #0x60]
100963974:     	b	0x100962994 <_impl_backend$services$custom_provider_documentation_transport$$$function__2__fetch_remote_document+0x1e4c>
100963978:     	ldr	x9, [sp, #0xc8]
10096397c:     	ldr	q0, [x9, #0x60]
100963980:     	stur	q0, [x29, #-0xc0]
100963984:     	ldr	x8, [x9, #0x70]
100963988:     	stur	x8, [x29, #-0xb0]
10096398c:     	stp	xzr, xzr, [x9, #0x68]
100963990:     	str	xzr, [x9, #0x60]
100963994:     	mov	w25, #0x28              ; =40
100963998:     	b	0x100962054 <_impl_backend$services$custom_provider_documentation_transport$$$function__2__fetch_remote_document+0x150c>
10096399c:     	adrp	x8, 0x10260b000 <__MergedGlobals.147+0xe18>
1009639a0:     	ldr	x2, [x8, #0xa10]
1009639a4:     	sub	x1, x29, #0xc0
1009639a8:     	ldr	x0, [sp, #0xc8]
1009639ac:     	bl	0x10256ea78 <_RAISE_CURRENT_EXCEPTION_NAME_ERROR>
1009639b0:     	ldr	x8, [x28]
1009639b4:     	subs	x8, x8, #0x1
1009639b8:     	str	x8, [x28]
1009639bc:     	b.ne	0x100962ed4 <_impl_backend$services$custom_provider_documentation_transport$$$function__2__fetch_remote_document+0x238c>
1009639c0:     	b	0x100962ec4 <_impl_backend$services$custom_provider_documentation_transport$$$function__2__fetch_remote_document+0x237c>
1009639c4:     	mov	w21, #0x31              ; =49
1009639c8:     	ldur	x8, [x29, #-0xb0]
1009639cc:     	cbnz	x8, 0x1009632e8 <_impl_backend$services$custom_provider_documentation_transport$$$function__2__fetch_remote_document+0x27a0>
1009639d0:     	b	0x100963448 <_impl_backend$services$custom_provider_documentation_transport$$$function__2__fetch_remote_document+0x2900>

00000001009643f4 <_impl_backend$services$custom_provider_documentation_transport$$$function__3__prepare_remote_document_snapshot>:
1009643f4:     	sub	sp, sp, #0x110
1009643f8:     	stp	x28, x27, [sp, #0xb0]
1009643fc:     	stp	x26, x25, [sp, #0xc0]
100964400:     	stp	x24, x23, [sp, #0xd0]
100964404:     	stp	x22, x21, [sp, #0xe0]
100964408:     	stp	x20, x19, [sp, #0xf0]
10096440c:     	stp	x29, x30, [sp, #0x100]
100964410:     	add	x29, sp, #0x100
100964414:     	mov	x22, x0
100964418:     	ldp	x25, x20, [x2]
10096441c:     	ldr	x21, [x2, #0x10]
100964420:     	stp	xzr, xzr, [x29, #-0x70]
100964424:     	stur	xzr, [x29, #-0x60]
100964428:     	adrp	x8, 0x10260b000 <__MergedGlobals.147+0xe18>
10096442c:     	ldr	x23, [x8, #0x910]
100964430:     	cbz	x23, 0x100964470 <_impl_backend$services$custom_provider_documentation_transport$$$function__3__prepare_remote_document_snapshot+0x7c>
100964434:     	ldr	x8, [x23]
100964438:     	cmp	x8, #0x2
10096443c:     	b.lt	0x10096444c <_impl_backend$services$custom_provider_documentation_transport$$$function__3__prepare_remote_document_snapshot+0x58>
100964440:     	sub	x8, x8, #0x1
100964444:     	str	x8, [x23]
100964448:     	b	0x100964470 <_impl_backend$services$custom_provider_documentation_transport$$$function__3__prepare_remote_document_snapshot+0x7c>
10096444c:     	ldr	x9, [x23, #0x10]
100964450:     	cbz	x9, 0x100964498 <_impl_backend$services$custom_provider_documentation_transport$$$function__3__prepare_remote_document_snapshot+0xa4>
100964454:     	subs	x8, x8, #0x1
100964458:     	str	x8, [x23]
10096445c:     	b.ne	0x100964470 <_impl_backend$services$custom_provider_documentation_transport$$$function__3__prepare_remote_document_snapshot+0x7c>
100964460:     	ldr	x8, [x23, #0x8]
100964464:     	ldr	x8, [x8, #0x30]
100964468:     	mov	x0, x23
10096446c:     	blr	x8
100964470:     	adrp	x19, 0x10260b000 <__MergedGlobals.147+0xe18>
100964474:     	add	x19, x19, #0x8d0
100964478:     	ldr	x1, [x19]
10096447c:     	adrp	x8, 0x1025d1000 <_global_constants+0x88>
100964480:     	ldr	x2, [x8, #0xb90]
100964484:     	mov	x0, x22
100964488:     	mov	w3, #0x40               ; =64
10096448c:     	bl	0x102407d40 <_MAKE_FUNCTION_FRAME>
100964490:     	mov	x23, x0
100964494:     	str	x0, [x19, #0x40]
100964498:     	ldr	x9, [x22, #0x38]
10096449c:     	add	x10, x23, #0x58
1009644a0:     	ldr	x8, [x9, #0x8]
1009644a4:     	str	x8, [x23, #0x88]
1009644a8:     	str	x10, [x9, #0x8]
1009644ac:     	cbz	x8, 0x1009644f8 <_impl_backend$services$custom_provider_documentation_transport$$$function__3__prepare_remote_document_snapshot+0x104>
1009644b0:     	ldrb	w9, [x8, #0x45]
1009644b4:     	cmp	w9, #0x1
1009644b8:     	b.eq	0x1009644d8 <_impl_backend$services$custom_provider_documentation_transport$$$function__3__prepare_remote_document_snapshot+0xe4>
1009644bc:     	ldr	x9, [x8, #0x38]
1009644c0:     	ldr	x10, [x8, #0x20]
1009644c4:     	ldrsw	x11, [x10, #0xa8]
1009644c8:     	add	x10, x10, x11, lsl #1
1009644cc:     	add	x10, x10, #0xb8
1009644d0:     	cmp	x9, x10
1009644d4:     	b.lo	0x1009644f8 <_impl_backend$services$custom_provider_documentation_transport$$$function__3__prepare_remote_document_snapshot+0x104>
1009644d8:     	ldr	x9, [x23, #0x80]
1009644dc:     	cbz	x9, 0x1009644f8 <_impl_backend$services$custom_provider_documentation_transport$$$function__3__prepare_remote_document_snapshot+0x104>
1009644e0:     	ldr	x8, [x8, #0x28]
1009644e4:     	str	x8, [x9, #0x10]
1009644e8:     	cbz	x8, 0x1009644f8 <_impl_backend$services$custom_provider_documentation_transport$$$function__3__prepare_remote_document_snapshot+0x104>
1009644ec:     	ldr	x9, [x8]
1009644f0:     	add	x9, x9, #0x1
1009644f4:     	str	x9, [x8]
1009644f8:     	str	x21, [sp, #0x60]
1009644fc:     	str	wzr, [x23, #0x40]
100964500:     	ldr	x8, [x23]
100964504:     	add	x8, x8, #0x1
100964508:     	str	x8, [x23]
10096450c:     	adrp	x1, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100964510:     	ldr	x1, [x1, #0x98]
100964514:     	mov	x0, x20
100964518:     	bl	0x102592cc4 <dyld_stub_binder+0x102592cc4>
10096451c:     	str	x25, [sp, #0x68]
100964520:     	cbz	w0, 0x100964560 <_impl_backend$services$custom_provider_documentation_transport$$$function__3__prepare_remote_document_snapshot+0x16c>
100964524:     	cmn	w0, #0x1
100964528:     	b.ne	0x1009645ac <_impl_backend$services$custom_provider_documentation_transport$$$function__3__prepare_remote_document_snapshot+0x1b8>
10096452c:     	mov	x28, #0x0               ; =0
100964530:     	mov	x27, #0x0               ; =0
100964534:     	mov	x26, #0x0               ; =0
100964538:     	mov	x25, #0x0               ; =0
10096453c:     	mov	x24, #0x0               ; =0
100964540:     	ldr	q0, [x22, #0x60]
100964544:     	stur	q0, [x29, #-0x70]
100964548:     	ldr	x8, [x22, #0x70]
10096454c:     	stur	x8, [x29, #-0x60]
100964550:     	stp	xzr, xzr, [x22, #0x68]
100964554:     	str	xzr, [x22, #0x60]
100964558:     	mov	w19, #0x3d              ; =61
10096455c:     	b	0x1009646a4 <_impl_backend$services$custom_provider_documentation_transport$$$function__3__prepare_remote_document_snapshot+0x2b0>
100964560:     	adrp	x8, 0x10260b000 <__MergedGlobals.147+0xe18>
100964564:     	ldr	x2, [x8, #0xa98]
100964568:     	mov	w19, #0x3e              ; =62
10096456c:     	str	w19, [x23, #0x28]
100964570:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100964574:     	ldr	x8, [x8, #0x1e8]
100964578:     	ldr	x1, [x8]
10096457c:     	mov	x0, x22
100964580:     	bl	0x10256a528 <_CALL_FUNCTION_WITH_SINGLE_ARG>
100964584:     	stur	x0, [x29, #-0x70]
100964588:     	sub	x1, x29, #0x70
10096458c:     	mov	x0, x22
100964590:     	bl	0x102413e7c <_RAISE_EXCEPTION_WITH_TYPE>
100964594:     	mov	x28, #0x0               ; =0
100964598:     	mov	x27, #0x0               ; =0
10096459c:     	mov	x26, #0x0               ; =0
1009645a0:     	mov	x25, #0x0               ; =0
1009645a4:     	mov	x24, #0x0               ; =0
1009645a8:     	b	0x1009646a4 <_impl_backend$services$custom_provider_documentation_transport$$$function__3__prepare_remote_document_snapshot+0x2b0>
1009645ac:     	adrp	x26, 0x1025d0000 <_Nuitka_Loader_Type+0x30>
1009645b0:     	add	x26, x26, #0xf78
1009645b4:     	ldr	x2, [x26, #0x160]
1009645b8:     	mov	x0, x22
1009645bc:     	mov	x1, x20
1009645c0:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
1009645c4:     	cbz	x0, 0x10096464c <_impl_backend$services$custom_provider_documentation_transport$$$function__3__prepare_remote_document_snapshot+0x258>
1009645c8:     	mov	x19, x0
1009645cc:     	mov	w8, #0x3f               ; =63
1009645d0:     	str	w8, [x23, #0x28]
1009645d4:     	adrp	x8, 0x10260b000 <__MergedGlobals.147+0xe18>
1009645d8:     	ldr	x2, [x8, #0xaa0]
1009645dc:     	mov	x0, x22
1009645e0:     	mov	x1, x19
1009645e4:     	bl	0x10257083c <_CALL_FUNCTION_WITH_POS_ARGS1>
1009645e8:     	mov	x24, x0
1009645ec:     	ldr	x8, [x19]
1009645f0:     	subs	x8, x8, #0x1
1009645f4:     	str	x8, [x19]
1009645f8:     	b.eq	0x100964664 <_impl_backend$services$custom_provider_documentation_transport$$$function__3__prepare_remote_document_snapshot+0x270>
1009645fc:     	cbz	x24, 0x100964678 <_impl_backend$services$custom_provider_documentation_transport$$$function__3__prepare_remote_document_snapshot+0x284>
100964600:     	adrp	x1, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100964604:     	ldr	x1, [x1, #0x2c0]
100964608:     	mov	x0, x24
10096460c:     	bl	0x102592cc4 <dyld_stub_binder+0x102592cc4>
100964610:     	cbz	w0, 0x1009649f8 <_impl_backend$services$custom_provider_documentation_transport$$$function__3__prepare_remote_document_snapshot+0x604>
100964614:     	cmn	w0, #0x1
100964618:     	b.ne	0x100964a40 <_impl_backend$services$custom_provider_documentation_transport$$$function__3__prepare_remote_document_snapshot+0x64c>
10096461c:     	mov	x28, #0x0               ; =0
100964620:     	mov	x27, #0x0               ; =0
100964624:     	mov	x26, #0x0               ; =0
100964628:     	mov	x25, #0x0               ; =0
10096462c:     	ldr	q0, [x22, #0x60]
100964630:     	stur	q0, [x29, #-0x70]
100964634:     	ldr	x8, [x22, #0x70]
100964638:     	stur	x8, [x29, #-0x60]
10096463c:     	stp	xzr, xzr, [x22, #0x68]
100964640:     	str	xzr, [x22, #0x60]
100964644:     	mov	w19, #0x40              ; =64
100964648:     	b	0x1009646a4 <_impl_backend$services$custom_provider_documentation_transport$$$function__3__prepare_remote_document_snapshot+0x2b0>
10096464c:     	mov	x28, #0x0               ; =0
100964650:     	mov	x27, #0x0               ; =0
100964654:     	mov	x26, #0x0               ; =0
100964658:     	mov	x25, #0x0               ; =0
10096465c:     	mov	x24, #0x0               ; =0
100964660:     	b	0x100964688 <_impl_backend$services$custom_provider_documentation_transport$$$function__3__prepare_remote_document_snapshot+0x294>
100964664:     	ldr	x8, [x19, #0x8]
100964668:     	ldr	x8, [x8, #0x30]
10096466c:     	mov	x0, x19
100964670:     	blr	x8
100964674:     	cbnz	x24, 0x100964600 <_impl_backend$services$custom_provider_documentation_transport$$$function__3__prepare_remote_document_snapshot+0x20c>
100964678:     	mov	x28, #0x0               ; =0
10096467c:     	mov	x27, #0x0               ; =0
100964680:     	mov	x26, #0x0               ; =0
100964684:     	mov	x25, #0x0               ; =0
100964688:     	ldr	q0, [x22, #0x60]
10096468c:     	stur	q0, [x29, #-0x70]
100964690:     	ldr	x8, [x22, #0x70]
100964694:     	stur	x8, [x29, #-0x60]
100964698:     	stp	xzr, xzr, [x22, #0x68]
10096469c:     	str	xzr, [x22, #0x60]
1009646a0:     	mov	w19, #0x3f              ; =63
1009646a4:     	ldur	x21, [x29, #-0x60]
1009646a8:     	cbz	x21, 0x1009646e0 <_impl_backend$services$custom_provider_documentation_transport$$$function__3__prepare_remote_document_snapshot+0x2ec>
1009646ac:     	ldr	x8, [x21, #0x18]
1009646b0:     	cmp	x8, x23
1009646b4:     	b.eq	0x100964720 <_impl_backend$services$custom_provider_documentation_transport$$$function__3__prepare_remote_document_snapshot+0x32c>
1009646b8:     	mov	x0, x23
1009646bc:     	mov	x1, x19
1009646c0:     	bl	0x102443930 <_MAKE_TRACEBACK>
1009646c4:     	str	x21, [x0, #0x10]
1009646c8:     	ldr	x8, [x21]
1009646cc:     	add	x8, x8, #0x1
1009646d0:     	str	x8, [x21]
1009646d4:     	ldur	x8, [x29, #-0x60]
1009646d8:     	cbnz	x8, 0x1009646f4 <_impl_backend$services$custom_provider_documentation_transport$$$function__3__prepare_remote_document_snapshot+0x300>
1009646dc:     	b	0x10096471c <_impl_backend$services$custom_provider_documentation_transport$$$function__3__prepare_remote_document_snapshot+0x328>
1009646e0:     	mov	x0, x23
1009646e4:     	mov	x1, x19
1009646e8:     	bl	0x102443930 <_MAKE_TRACEBACK>
1009646ec:     	ldur	x8, [x29, #-0x60]
1009646f0:     	cbz	x8, 0x10096471c <_impl_backend$services$custom_provider_documentation_transport$$$function__3__prepare_remote_document_snapshot+0x328>
1009646f4:     	ldr	x9, [x8]
1009646f8:     	subs	x9, x9, #0x1
1009646fc:     	str	x9, [x8]
100964700:     	b.ne	0x10096471c <_impl_backend$services$custom_provider_documentation_transport$$$function__3__prepare_remote_document_snapshot+0x328>
100964704:     	ldr	x9, [x8, #0x8]
100964708:     	ldr	x9, [x9, #0x30]
10096470c:     	mov	x19, x0
100964710:     	mov	x0, x8
100964714:     	blr	x9
100964718:     	mov	x0, x19
10096471c:     	stur	x0, [x29, #-0x60]
100964720:     	stp	x27, x28, [sp, #0x30]
100964724:     	stp	x25, x26, [sp, #0x20]
100964728:     	ldp	x21, x8, [sp, #0x60]
10096472c:     	stp	x21, x24, [sp, #0x10]
100964730:     	adrp	x1, 0x102599000 <dyld_stub_binder+0x102599000>
100964734:     	add	x1, x1, #0xbd2
100964738:     	stp	x8, x20, [sp]
10096473c:     	mov	x0, x23
100964740:     	bl	0x102408294 <_Nuitka_Frame_AttachLocals>
100964744:     	adrp	x19, 0x10260b000 <__MergedGlobals.147+0xe18>
100964748:     	ldr	x0, [x19, #0x910]
10096474c:     	cmp	x23, x0
100964750:     	b.ne	0x100964774 <_impl_backend$services$custom_provider_documentation_transport$$$function__3__prepare_remote_document_snapshot+0x380>
100964754:     	ldr	x8, [x0]
100964758:     	subs	x8, x8, #0x1
10096475c:     	str	x8, [x0]
100964760:     	b.ne	0x100964770 <_impl_backend$services$custom_provider_documentation_transport$$$function__3__prepare_remote_document_snapshot+0x37c>
100964764:     	ldr	x8, [x0, #0x8]
100964768:     	ldr	x8, [x8, #0x30]
10096476c:     	blr	x8
100964770:     	str	xzr, [x19, #0x910]
100964774:     	ldr	x8, [x22, #0x38]
100964778:     	ldr	x9, [x8, #0x8]
10096477c:     	ldp	x19, x9, [x9, #0x28]
100964780:     	str	x9, [x8, #0x8]
100964784:     	mov	w8, #-0x1               ; =-1
100964788:     	str	w8, [x19, #0x40]
10096478c:     	ldr	x0, [x19, #0x10]
100964790:     	cbz	x0, 0x1009647a8 <_impl_backend$services$custom_provider_documentation_transport$$$function__3__prepare_remote_document_snapshot+0x3b4>
100964794:     	str	xzr, [x19, #0x10]
100964798:     	ldr	x8, [x0]
10096479c:     	subs	x8, x8, #0x1
1009647a0:     	str	x8, [x0]
1009647a4:     	b.eq	0x1009649d8 <_impl_backend$services$custom_provider_documentation_transport$$$function__3__prepare_remote_document_snapshot+0x5e4>
1009647a8:     	ldr	x8, [x19]
1009647ac:     	subs	x8, x8, #0x1
1009647b0:     	str	x8, [x19]
1009647b4:     	b.ne	0x1009647c8 <_impl_backend$services$custom_provider_documentation_transport$$$function__3__prepare_remote_document_snapshot+0x3d4>
1009647b8:     	ldr	x8, [x19, #0x8]
1009647bc:     	ldr	x8, [x8, #0x30]
1009647c0:     	mov	x0, x19
1009647c4:     	blr	x8
1009647c8:     	str	xzr, [x19, #0x88]
1009647cc:     	ldur	q0, [x29, #-0x70]
1009647d0:     	str	q0, [sp, #0x70]
1009647d4:     	ldur	x8, [x29, #-0x60]
1009647d8:     	str	x8, [sp, #0x80]
1009647dc:     	stp	xzr, xzr, [x29, #-0x70]
1009647e0:     	stur	xzr, [x29, #-0x60]
1009647e4:     	cbz	x24, 0x100964808 <_impl_backend$services$custom_provider_documentation_transport$$$function__3__prepare_remote_document_snapshot+0x414>
1009647e8:     	ldr	x8, [x24]
1009647ec:     	subs	x8, x8, #0x1
1009647f0:     	str	x8, [x24]
1009647f4:     	b.ne	0x100964808 <_impl_backend$services$custom_provider_documentation_transport$$$function__3__prepare_remote_document_snapshot+0x414>
1009647f8:     	ldr	x8, [x24, #0x8]
1009647fc:     	ldr	x8, [x8, #0x30]
100964800:     	mov	x0, x24
100964804:     	blr	x8
100964808:     	cbz	x25, 0x10096482c <_impl_backend$services$custom_provider_documentation_transport$$$function__3__prepare_remote_document_snapshot+0x438>
10096480c:     	ldr	x8, [x25]
100964810:     	subs	x8, x8, #0x1
100964814:     	str	x8, [x25]
100964818:     	b.ne	0x10096482c <_impl_backend$services$custom_provider_documentation_transport$$$function__3__prepare_remote_document_snapshot+0x438>
10096481c:     	ldr	x8, [x25, #0x8]
100964820:     	ldr	x8, [x8, #0x30]
100964824:     	mov	x0, x25
100964828:     	blr	x8
10096482c:     	cbz	x26, 0x100964850 <_impl_backend$services$custom_provider_documentation_transport$$$function__3__prepare_remote_document_snapshot+0x45c>
100964830:     	ldr	x8, [x26]
100964834:     	subs	x8, x8, #0x1
100964838:     	str	x8, [x26]
10096483c:     	b.ne	0x100964850 <_impl_backend$services$custom_provider_documentation_transport$$$function__3__prepare_remote_document_snapshot+0x45c>
100964840:     	ldr	x8, [x26, #0x8]
100964844:     	ldr	x8, [x8, #0x30]
100964848:     	mov	x0, x26
10096484c:     	blr	x8
100964850:     	ldr	x19, [sp, #0x68]
100964854:     	cbz	x27, 0x100964878 <_impl_backend$services$custom_provider_documentation_transport$$$function__3__prepare_remote_document_snapshot+0x484>
100964858:     	ldr	x8, [x27]
10096485c:     	subs	x8, x8, #0x1
100964860:     	str	x8, [x27]
100964864:     	b.ne	0x100964878 <_impl_backend$services$custom_provider_documentation_transport$$$function__3__prepare_remote_document_snapshot+0x484>
100964868:     	ldr	x8, [x27, #0x8]
10096486c:     	ldr	x8, [x8, #0x30]
100964870:     	mov	x0, x27
100964874:     	blr	x8
100964878:     	cbz	x28, 0x10096489c <_impl_backend$services$custom_provider_documentation_transport$$$function__3__prepare_remote_document_snapshot+0x4a8>
10096487c:     	ldr	x8, [x28]
100964880:     	subs	x8, x8, #0x1
100964884:     	str	x8, [x28]
100964888:     	b.ne	0x10096489c <_impl_backend$services$custom_provider_documentation_transport$$$function__3__prepare_remote_document_snapshot+0x4a8>
10096488c:     	ldr	x8, [x28, #0x8]
100964890:     	ldr	x8, [x8, #0x30]
100964894:     	mov	x0, x28
100964898:     	blr	x8
10096489c:     	ldr	q0, [sp, #0x70]
1009648a0:     	stur	q0, [x29, #-0x70]
1009648a4:     	ldr	x8, [sp, #0x80]
1009648a8:     	stur	x8, [x29, #-0x60]
1009648ac:     	ldr	x8, [x19]
1009648b0:     	subs	x8, x8, #0x1
1009648b4:     	str	x8, [x19]
1009648b8:     	b.eq	0x100964984 <_impl_backend$services$custom_provider_documentation_transport$$$function__3__prepare_remote_document_snapshot+0x590>
1009648bc:     	ldr	x8, [x20]
1009648c0:     	subs	x8, x8, #0x1
1009648c4:     	str	x8, [x20]
1009648c8:     	b.eq	0x1009649a4 <_impl_backend$services$custom_provider_documentation_transport$$$function__3__prepare_remote_document_snapshot+0x5b0>
1009648cc:     	ldr	x8, [x21]
1009648d0:     	subs	x8, x8, #0x1
1009648d4:     	str	x8, [x21]
1009648d8:     	b.eq	0x1009649c4 <_impl_backend$services$custom_provider_documentation_transport$$$function__3__prepare_remote_document_snapshot+0x5d0>
1009648dc:     	ldur	x8, [x29, #-0x60]
1009648e0:     	ldp	x0, x20, [x22, #0x60]
1009648e4:     	ldr	x19, [x22, #0x70]
1009648e8:     	ldur	q0, [x29, #-0x70]
1009648ec:     	str	q0, [x22, #0x60]
1009648f0:     	str	x8, [x22, #0x70]
1009648f4:     	cbz	x0, 0x100964914 <_impl_backend$services$custom_provider_documentation_transport$$$function__3__prepare_remote_document_snapshot+0x520>
1009648f8:     	ldr	x8, [x0]
1009648fc:     	subs	x8, x8, #0x1
100964900:     	str	x8, [x0]
100964904:     	b.ne	0x100964914 <_impl_backend$services$custom_provider_documentation_transport$$$function__3__prepare_remote_document_snapshot+0x520>
100964908:     	ldr	x8, [x0, #0x8]
10096490c:     	ldr	x8, [x8, #0x30]
100964910:     	blr	x8
100964914:     	cbz	x20, 0x100964938 <_impl_backend$services$custom_provider_documentation_transport$$$function__3__prepare_remote_document_snapshot+0x544>
100964918:     	ldr	x8, [x20]
10096491c:     	subs	x8, x8, #0x1
100964920:     	str	x8, [x20]
100964924:     	b.ne	0x100964938 <_impl_backend$services$custom_provider_documentation_transport$$$function__3__prepare_remote_document_snapshot+0x544>
100964928:     	ldr	x8, [x20, #0x8]
10096492c:     	ldr	x8, [x8, #0x30]
100964930:     	mov	x0, x20
100964934:     	blr	x8
100964938:     	cbz	x19, 0x10096495c <_impl_backend$services$custom_provider_documentation_transport$$$function__3__prepare_remote_document_snapshot+0x568>
10096493c:     	ldr	x8, [x19]
100964940:     	subs	x8, x8, #0x1
100964944:     	str	x8, [x19]
100964948:     	b.ne	0x10096495c <_impl_backend$services$custom_provider_documentation_transport$$$function__3__prepare_remote_document_snapshot+0x568>
10096494c:     	ldr	x8, [x19, #0x8]
100964950:     	ldr	x8, [x8, #0x30]
100964954:     	mov	x0, x19
100964958:     	blr	x8
10096495c:     	mov	x21, #0x0               ; =0
100964960:     	mov	x0, x21
100964964:     	ldp	x29, x30, [sp, #0x100]
100964968:     	ldp	x20, x19, [sp, #0xf0]
10096496c:     	ldp	x22, x21, [sp, #0xe0]
100964970:     	ldp	x24, x23, [sp, #0xd0]
100964974:     	ldp	x26, x25, [sp, #0xc0]
100964978:     	ldp	x28, x27, [sp, #0xb0]
10096497c:     	add	sp, sp, #0x110
100964980:     	ret
100964984:     	ldr	x8, [x19, #0x8]
100964988:     	ldr	x8, [x8, #0x30]
10096498c:     	mov	x0, x19
100964990:     	blr	x8
100964994:     	ldr	x8, [x20]
100964998:     	subs	x8, x8, #0x1
10096499c:     	str	x8, [x20]
1009649a0:     	b.ne	0x1009648cc <_impl_backend$services$custom_provider_documentation_transport$$$function__3__prepare_remote_document_snapshot+0x4d8>
1009649a4:     	ldr	x8, [x20, #0x8]
1009649a8:     	ldr	x8, [x8, #0x30]
1009649ac:     	mov	x0, x20
1009649b0:     	blr	x8
1009649b4:     	ldr	x8, [x21]
1009649b8:     	subs	x8, x8, #0x1
1009649bc:     	str	x8, [x21]
1009649c0:     	b.ne	0x1009648dc <_impl_backend$services$custom_provider_documentation_transport$$$function__3__prepare_remote_document_snapshot+0x4e8>
1009649c4:     	ldr	x8, [x21, #0x8]
1009649c8:     	ldr	x8, [x8, #0x30]
1009649cc:     	mov	x0, x21
1009649d0:     	blr	x8
1009649d4:     	b	0x1009648dc <_impl_backend$services$custom_provider_documentation_transport$$$function__3__prepare_remote_document_snapshot+0x4e8>
1009649d8:     	ldr	x8, [x0, #0x8]
1009649dc:     	ldr	x8, [x8, #0x30]
1009649e0:     	blr	x8
1009649e4:     	ldr	x8, [x19]
1009649e8:     	subs	x8, x8, #0x1
1009649ec:     	str	x8, [x19]
1009649f0:     	b.ne	0x1009647c8 <_impl_backend$services$custom_provider_documentation_transport$$$function__3__prepare_remote_document_snapshot+0x3d4>
1009649f4:     	b	0x1009647b8 <_impl_backend$services$custom_provider_documentation_transport$$$function__3__prepare_remote_document_snapshot+0x3c4>
1009649f8:     	adrp	x8, 0x10260b000 <__MergedGlobals.147+0xe18>
1009649fc:     	ldr	x2, [x8, #0xaa8]
100964a00:     	mov	w19, #0x41              ; =65
100964a04:     	str	w19, [x23, #0x28]
100964a08:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100964a0c:     	ldr	x8, [x8, #0x1e8]
100964a10:     	ldr	x1, [x8]
100964a14:     	mov	x0, x22
100964a18:     	bl	0x10256a528 <_CALL_FUNCTION_WITH_SINGLE_ARG>
100964a1c:     	stur	x0, [x29, #-0x70]
100964a20:     	sub	x1, x29, #0x70
100964a24:     	mov	x0, x22
100964a28:     	bl	0x102413e7c <_RAISE_EXCEPTION_WITH_TYPE>
100964a2c:     	mov	x28, #0x0               ; =0
100964a30:     	mov	x27, #0x0               ; =0
100964a34:     	mov	x26, #0x0               ; =0
100964a38:     	mov	x25, #0x0               ; =0
100964a3c:     	b	0x1009646a4 <_impl_backend$services$custom_provider_documentation_transport$$$function__3__prepare_remote_document_snapshot+0x2b0>
100964a40:     	adrp	x8, 0x10260b000 <__MergedGlobals.147+0xe18>
100964a44:     	ldr	x2, [x8, #0xab0]
100964a48:     	mov	x0, x22
100964a4c:     	mov	x1, x24
100964a50:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
100964a54:     	cbz	x0, 0x100964b30 <_impl_backend$services$custom_provider_documentation_transport$$$function__3__prepare_remote_document_snapshot+0x73c>
100964a58:     	mov	x19, x0
100964a5c:     	mov	w8, #0x42               ; =66
100964a60:     	str	w8, [x23, #0x28]
100964a64:     	adrp	x8, 0x10260b000 <__MergedGlobals.147+0xe18>
100964a68:     	ldr	x2, [x8, #0xab8]
100964a6c:     	mov	x0, x22
100964a70:     	mov	x1, x19
100964a74:     	bl	0x10257083c <_CALL_FUNCTION_WITH_POS_ARGS1>
100964a78:     	mov	x21, x0
100964a7c:     	ldr	x8, [x19]
100964a80:     	subs	x8, x8, #0x1
100964a84:     	str	x8, [x19]
100964a88:     	b.ne	0x100964a9c <_impl_backend$services$custom_provider_documentation_transport$$$function__3__prepare_remote_document_snapshot+0x6a8>
100964a8c:     	ldr	x8, [x19, #0x8]
100964a90:     	ldr	x8, [x8, #0x30]
100964a94:     	mov	x0, x19
100964a98:     	blr	x8
100964a9c:     	cbz	x21, 0x100964b30 <_impl_backend$services$custom_provider_documentation_transport$$$function__3__prepare_remote_document_snapshot+0x73c>
100964aa0:     	mov	x0, x22
100964aa4:     	mov	x1, x21
100964aa8:     	bl	0x10256fa2c <_BUILTIN_LEN>
100964aac:     	mov	x19, x0
100964ab0:     	ldr	x8, [x21]
100964ab4:     	subs	x8, x8, #0x1
100964ab8:     	str	x8, [x21]
100964abc:     	b.ne	0x100964ad0 <_impl_backend$services$custom_provider_documentation_transport$$$function__3__prepare_remote_document_snapshot+0x6dc>
100964ac0:     	ldr	x8, [x21, #0x8]
100964ac4:     	ldr	x8, [x8, #0x30]
100964ac8:     	mov	x0, x21
100964acc:     	blr	x8
100964ad0:     	cbz	x19, 0x100964b30 <_impl_backend$services$custom_provider_documentation_transport$$$function__3__prepare_remote_document_snapshot+0x73c>
100964ad4:     	adrp	x8, 0x10260b000 <__MergedGlobals.147+0xe18>
100964ad8:     	ldr	x2, [x8, #0x9b8]
100964adc:     	mov	x0, x22
100964ae0:     	mov	x1, x25
100964ae4:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
100964ae8:     	cbz	x0, 0x100964b60 <_impl_backend$services$custom_provider_documentation_transport$$$function__3__prepare_remote_document_snapshot+0x76c>
100964aec:     	mov	x21, x0
100964af0:     	mov	x0, x19
100964af4:     	mov	x1, x21
100964af8:     	bl	0x1025885b0 <_RICH_COMPARE_GT_NBOOL_LONG_OBJECT>
100964afc:     	mov	x25, x0
100964b00:     	ldr	x8, [x19]
100964b04:     	subs	x8, x8, #0x1
100964b08:     	str	x8, [x19]
100964b0c:     	b.eq	0x100964bb0 <_impl_backend$services$custom_provider_documentation_transport$$$function__3__prepare_remote_document_snapshot+0x7bc>
100964b10:     	ldr	x8, [x21]
100964b14:     	subs	x8, x8, #0x1
100964b18:     	str	x8, [x21]
100964b1c:     	b.eq	0x100964bd0 <_impl_backend$services$custom_provider_documentation_transport$$$function__3__prepare_remote_document_snapshot+0x7dc>
100964b20:     	cmp	w25, #0x1
100964b24:     	b.eq	0x100964be8 <_impl_backend$services$custom_provider_documentation_transport$$$function__3__prepare_remote_document_snapshot+0x7f4>
100964b28:     	cmn	w25, #0x1
100964b2c:     	b.ne	0x100964bf8 <_impl_backend$services$custom_provider_documentation_transport$$$function__3__prepare_remote_document_snapshot+0x804>
100964b30:     	mov	x28, #0x0               ; =0
100964b34:     	mov	x27, #0x0               ; =0
100964b38:     	mov	x26, #0x0               ; =0
100964b3c:     	mov	x25, #0x0               ; =0
100964b40:     	ldr	q0, [x22, #0x60]
100964b44:     	stur	q0, [x29, #-0x70]
100964b48:     	ldr	x8, [x22, #0x70]
100964b4c:     	stur	x8, [x29, #-0x60]
100964b50:     	stp	xzr, xzr, [x22, #0x68]
100964b54:     	str	xzr, [x22, #0x60]
100964b58:     	mov	w19, #0x42              ; =66
100964b5c:     	b	0x1009646a4 <_impl_backend$services$custom_provider_documentation_transport$$$function__3__prepare_remote_document_snapshot+0x2b0>
100964b60:     	ldr	q0, [x22, #0x60]
100964b64:     	stur	q0, [x29, #-0x70]
100964b68:     	ldr	x8, [x22, #0x70]
100964b6c:     	stur	x8, [x29, #-0x60]
100964b70:     	stp	xzr, xzr, [x22, #0x68]
100964b74:     	str	xzr, [x22, #0x60]
100964b78:     	ldr	x8, [x19]
100964b7c:     	subs	x8, x8, #0x1
100964b80:     	str	x8, [x19]
100964b84:     	b.ne	0x100964b98 <_impl_backend$services$custom_provider_documentation_transport$$$function__3__prepare_remote_document_snapshot+0x7a4>
100964b88:     	ldr	x8, [x19, #0x8]
100964b8c:     	ldr	x8, [x8, #0x30]
100964b90:     	mov	x0, x19
100964b94:     	blr	x8
100964b98:     	mov	x28, #0x0               ; =0
100964b9c:     	mov	x27, #0x0               ; =0
100964ba0:     	mov	x26, #0x0               ; =0
100964ba4:     	mov	x25, #0x0               ; =0
100964ba8:     	mov	w19, #0x42              ; =66
100964bac:     	b	0x1009646a4 <_impl_backend$services$custom_provider_documentation_transport$$$function__3__prepare_remote_document_snapshot+0x2b0>
100964bb0:     	ldr	x8, [x19, #0x8]
100964bb4:     	ldr	x8, [x8, #0x30]
100964bb8:     	mov	x0, x19
100964bbc:     	blr	x8
100964bc0:     	ldr	x8, [x21]
100964bc4:     	subs	x8, x8, #0x1
100964bc8:     	str	x8, [x21]
100964bcc:     	b.ne	0x100964b20 <_impl_backend$services$custom_provider_documentation_transport$$$function__3__prepare_remote_document_snapshot+0x72c>
100964bd0:     	ldr	x8, [x21, #0x8]
100964bd4:     	ldr	x8, [x8, #0x30]
100964bd8:     	mov	x0, x21
100964bdc:     	blr	x8
100964be0:     	cmp	w25, #0x1
100964be4:     	b.ne	0x100964b28 <_impl_backend$services$custom_provider_documentation_transport$$$function__3__prepare_remote_document_snapshot+0x734>
100964be8:     	adrp	x8, 0x10260b000 <__MergedGlobals.147+0xe18>
100964bec:     	ldr	x2, [x8, #0xac0]
100964bf0:     	mov	w19, #0x43              ; =67
100964bf4:     	b	0x100964a04 <_impl_backend$services$custom_provider_documentation_transport$$$function__3__prepare_remote_document_snapshot+0x610>
100964bf8:     	ldr	x2, [x26, #0x160]
100964bfc:     	mov	x0, x22
100964c00:     	mov	x1, x20
100964c04:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
100964c08:     	cbz	x0, 0x100964e90 <_impl_backend$services$custom_provider_documentation_transport$$$function__3__prepare_remote_document_snapshot+0xa9c>
100964c0c:     	mov	x21, x0
100964c10:     	mov	w8, #0x44               ; =68
100964c14:     	str	w8, [x23, #0x28]
100964c18:     	adrp	x8, 0x10260b000 <__MergedGlobals.147+0xe18>
100964c1c:     	ldr	x2, [x8, #0xac8]
100964c20:     	mov	x0, x22
100964c24:     	mov	x1, x21
100964c28:     	bl	0x10257083c <_CALL_FUNCTION_WITH_POS_ARGS1>
100964c2c:     	mov	x19, x0
100964c30:     	ldr	x8, [x21]
100964c34:     	subs	x8, x8, #0x1
100964c38:     	str	x8, [x21]
100964c3c:     	b.ne	0x100964c50 <_impl_backend$services$custom_provider_documentation_transport$$$function__3__prepare_remote_document_snapshot+0x85c>
100964c40:     	ldr	x8, [x21, #0x8]
100964c44:     	ldr	x8, [x8, #0x30]
100964c48:     	mov	x0, x21
100964c4c:     	blr	x8
100964c50:     	cbz	x19, 0x100964e90 <_impl_backend$services$custom_provider_documentation_transport$$$function__3__prepare_remote_document_snapshot+0xa9c>
100964c54:     	mov	x0, x19
100964c58:     	bl	0x100960340 <_CHECK_IF_TRUE>
100964c5c:     	cmp	w0, #0x1
100964c60:     	b.eq	0x100964cec <_impl_backend$services$custom_provider_documentation_transport$$$function__3__prepare_remote_document_snapshot+0x8f8>
100964c64:     	cmn	w0, #0x1
100964c68:     	b.ne	0x100964cbc <_impl_backend$services$custom_provider_documentation_transport$$$function__3__prepare_remote_document_snapshot+0x8c8>
100964c6c:     	ldr	q0, [x22, #0x60]
100964c70:     	stur	q0, [x29, #-0x70]
100964c74:     	ldr	x8, [x22, #0x70]
100964c78:     	stur	x8, [x29, #-0x60]
100964c7c:     	stp	xzr, xzr, [x22, #0x68]
100964c80:     	str	xzr, [x22, #0x60]
100964c84:     	ldr	x8, [x19]
100964c88:     	subs	x8, x8, #0x1
100964c8c:     	str	x8, [x19]
100964c90:     	b.ne	0x100964ca4 <_impl_backend$services$custom_provider_documentation_transport$$$function__3__prepare_remote_document_snapshot+0x8b0>
100964c94:     	ldr	x8, [x19, #0x8]
100964c98:     	ldr	x8, [x8, #0x30]
100964c9c:     	mov	x0, x19
100964ca0:     	blr	x8
100964ca4:     	mov	x28, #0x0               ; =0
100964ca8:     	mov	x27, #0x0               ; =0
100964cac:     	mov	x26, #0x0               ; =0
100964cb0:     	mov	x25, #0x0               ; =0
100964cb4:     	mov	w19, #0x44              ; =68
100964cb8:     	b	0x1009646a4 <_impl_backend$services$custom_provider_documentation_transport$$$function__3__prepare_remote_document_snapshot+0x2b0>
100964cbc:     	ldr	x8, [x19]
100964cc0:     	subs	x8, x8, #0x1
100964cc4:     	str	x8, [x19]
100964cc8:     	b.ne	0x100964cdc <_impl_backend$services$custom_provider_documentation_transport$$$function__3__prepare_remote_document_snapshot+0x8e8>
100964ccc:     	ldr	x8, [x19, #0x8]
100964cd0:     	ldr	x8, [x8, #0x30]
100964cd4:     	mov	x0, x19
100964cd8:     	blr	x8
100964cdc:     	ldr	x19, [x26, #0x48]
100964ce0:     	ldr	x8, [x19]
100964ce4:     	add	x8, x8, #0x1
100964ce8:     	str	x8, [x19]
100964cec:     	mov	x0, x19
100964cf0:     	bl	0x10256f3f4 <_BUILTIN_UNICODE1>
100964cf4:     	mov	x21, x0
100964cf8:     	ldr	x8, [x19]
100964cfc:     	subs	x8, x8, #0x1
100964d00:     	str	x8, [x19]
100964d04:     	b.ne	0x100964d18 <_impl_backend$services$custom_provider_documentation_transport$$$function__3__prepare_remote_document_snapshot+0x924>
100964d08:     	ldr	x8, [x19, #0x8]
100964d0c:     	ldr	x8, [x8, #0x30]
100964d10:     	mov	x0, x19
100964d14:     	blr	x8
100964d18:     	cbz	x21, 0x100964e90 <_impl_backend$services$custom_provider_documentation_transport$$$function__3__prepare_remote_document_snapshot+0xa9c>
100964d1c:     	adrp	x27, 0x10260b000 <__MergedGlobals.147+0xe18>
100964d20:     	ldr	x2, [x27, #0x938]
100964d24:     	mov	x0, x22
100964d28:     	mov	x1, x21
100964d2c:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
100964d30:     	mov	x19, x0
100964d34:     	ldr	x8, [x21]
100964d38:     	subs	x8, x8, #0x1
100964d3c:     	str	x8, [x21]
100964d40:     	b.ne	0x100964d54 <_impl_backend$services$custom_provider_documentation_transport$$$function__3__prepare_remote_document_snapshot+0x960>
100964d44:     	ldr	x8, [x21, #0x8]
100964d48:     	ldr	x8, [x8, #0x30]
100964d4c:     	mov	x0, x21
100964d50:     	blr	x8
100964d54:     	cbz	x19, 0x100964e90 <_impl_backend$services$custom_provider_documentation_transport$$$function__3__prepare_remote_document_snapshot+0xa9c>
100964d58:     	mov	w8, #0x44               ; =68
100964d5c:     	str	w8, [x23, #0x28]
100964d60:     	mov	x0, x22
100964d64:     	mov	x1, x19
100964d68:     	bl	0x102569fa0 <_CALL_FUNCTION_NO_ARGS>
100964d6c:     	mov	x25, x0
100964d70:     	ldr	x8, [x19]
100964d74:     	subs	x8, x8, #0x1
100964d78:     	str	x8, [x19]
100964d7c:     	ldr	x21, [sp, #0x60]
100964d80:     	b.ne	0x100964d94 <_impl_backend$services$custom_provider_documentation_transport$$$function__3__prepare_remote_document_snapshot+0x9a0>
100964d84:     	ldr	x8, [x19, #0x8]
100964d88:     	ldr	x8, [x8, #0x30]
100964d8c:     	mov	x0, x19
100964d90:     	blr	x8
100964d94:     	cbz	x25, 0x100964eec <_impl_backend$services$custom_provider_documentation_transport$$$function__3__prepare_remote_document_snapshot+0xaf8>
100964d98:     	mov	x0, x21
100964d9c:     	bl	0x100960340 <_CHECK_IF_TRUE>
100964da0:     	cmp	w0, #0x1
100964da4:     	b.eq	0x100964db4 <_impl_backend$services$custom_provider_documentation_transport$$$function__3__prepare_remote_document_snapshot+0x9c0>
100964da8:     	cmn	w0, #0x1
100964dac:     	b.eq	0x100964ec0 <_impl_backend$services$custom_provider_documentation_transport$$$function__3__prepare_remote_document_snapshot+0xacc>
100964db0:     	ldr	x21, [x26, #0x48]
100964db4:     	mov	x0, x21
100964db8:     	bl	0x10256f3f4 <_BUILTIN_UNICODE1>
100964dbc:     	cbz	x0, 0x100964ec0 <_impl_backend$services$custom_provider_documentation_transport$$$function__3__prepare_remote_document_snapshot+0xacc>
100964dc0:     	mov	x21, x0
100964dc4:     	ldr	x2, [x27, #0x938]
100964dc8:     	mov	x0, x22
100964dcc:     	mov	x1, x21
100964dd0:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
100964dd4:     	mov	x19, x0
100964dd8:     	ldr	x8, [x21]
100964ddc:     	subs	x8, x8, #0x1
100964de0:     	str	x8, [x21]
100964de4:     	b.ne	0x100964df8 <_impl_backend$services$custom_provider_documentation_transport$$$function__3__prepare_remote_document_snapshot+0xa04>
100964de8:     	ldr	x8, [x21, #0x8]
100964dec:     	ldr	x8, [x8, #0x30]
100964df0:     	mov	x0, x21
100964df4:     	blr	x8
100964df8:     	cbz	x19, 0x100964ec0 <_impl_backend$services$custom_provider_documentation_transport$$$function__3__prepare_remote_document_snapshot+0xacc>
100964dfc:     	mov	w8, #0x45               ; =69
100964e00:     	str	w8, [x23, #0x28]
100964e04:     	mov	x0, x22
100964e08:     	mov	x1, x19
100964e0c:     	bl	0x102569fa0 <_CALL_FUNCTION_NO_ARGS>
100964e10:     	mov	x26, x0
100964e14:     	ldr	x8, [x19]
100964e18:     	subs	x8, x8, #0x1
100964e1c:     	str	x8, [x19]
100964e20:     	b.ne	0x100964e34 <_impl_backend$services$custom_provider_documentation_transport$$$function__3__prepare_remote_document_snapshot+0xa40>
100964e24:     	ldr	x8, [x19, #0x8]
100964e28:     	ldr	x8, [x8, #0x30]
100964e2c:     	mov	x0, x19
100964e30:     	blr	x8
100964e34:     	cbz	x26, 0x100964efc <_impl_backend$services$custom_provider_documentation_transport$$$function__3__prepare_remote_document_snapshot+0xb08>
100964e38:     	mov	x0, x25
100964e3c:     	bl	0x100960340 <_CHECK_IF_TRUE>
100964e40:     	cbz	w0, 0x100964f08 <_impl_backend$services$custom_provider_documentation_transport$$$function__3__prepare_remote_document_snapshot+0xb14>
100964e44:     	cmn	w0, #0x1
100964e48:     	b.eq	0x100964e68 <_impl_backend$services$custom_provider_documentation_transport$$$function__3__prepare_remote_document_snapshot+0xa74>
100964e4c:     	mov	x0, x25
100964e50:     	mov	x1, x26
100964e54:     	bl	0x1025898b4 <_RICH_COMPARE_NE_NBOOL_OBJECT_OBJECT>
100964e58:     	cmp	w0, #0x1
100964e5c:     	b.eq	0x100964f08 <_impl_backend$services$custom_provider_documentation_transport$$$function__3__prepare_remote_document_snapshot+0xb14>
100964e60:     	cmn	w0, #0x1
100964e64:     	b.ne	0x100964f48 <_impl_backend$services$custom_provider_documentation_transport$$$function__3__prepare_remote_document_snapshot+0xb54>
100964e68:     	mov	x28, #0x0               ; =0
100964e6c:     	mov	x27, #0x0               ; =0
100964e70:     	ldr	q0, [x22, #0x60]
100964e74:     	stur	q0, [x29, #-0x70]
100964e78:     	ldr	x8, [x22, #0x70]
100964e7c:     	stur	x8, [x29, #-0x60]
100964e80:     	stp	xzr, xzr, [x22, #0x68]
100964e84:     	str	xzr, [x22, #0x60]
100964e88:     	mov	w19, #0x46              ; =70
100964e8c:     	b	0x1009646a4 <_impl_backend$services$custom_provider_documentation_transport$$$function__3__prepare_remote_document_snapshot+0x2b0>
100964e90:     	mov	x28, #0x0               ; =0
100964e94:     	mov	x27, #0x0               ; =0
100964e98:     	mov	x26, #0x0               ; =0
100964e9c:     	mov	x25, #0x0               ; =0
100964ea0:     	ldr	q0, [x22, #0x60]
100964ea4:     	stur	q0, [x29, #-0x70]
100964ea8:     	ldr	x8, [x22, #0x70]
100964eac:     	stur	x8, [x29, #-0x60]
100964eb0:     	stp	xzr, xzr, [x22, #0x68]
100964eb4:     	str	xzr, [x22, #0x60]
100964eb8:     	mov	w19, #0x44              ; =68
100964ebc:     	b	0x1009646a4 <_impl_backend$services$custom_provider_documentation_transport$$$function__3__prepare_remote_document_snapshot+0x2b0>
100964ec0:     	mov	x28, #0x0               ; =0
100964ec4:     	mov	x27, #0x0               ; =0
100964ec8:     	mov	x26, #0x0               ; =0
100964ecc:     	ldr	q0, [x22, #0x60]
100964ed0:     	stur	q0, [x29, #-0x70]
100964ed4:     	ldr	x8, [x22, #0x70]
100964ed8:     	stur	x8, [x29, #-0x60]
100964edc:     	stp	xzr, xzr, [x22, #0x68]
100964ee0:     	str	xzr, [x22, #0x60]
100964ee4:     	mov	w19, #0x45              ; =69
100964ee8:     	b	0x1009646a4 <_impl_backend$services$custom_provider_documentation_transport$$$function__3__prepare_remote_document_snapshot+0x2b0>
100964eec:     	mov	x28, #0x0               ; =0
100964ef0:     	mov	x27, #0x0               ; =0
100964ef4:     	mov	x26, #0x0               ; =0
100964ef8:     	b	0x100964ea0 <_impl_backend$services$custom_provider_documentation_transport$$$function__3__prepare_remote_document_snapshot+0xaac>
100964efc:     	mov	x28, #0x0               ; =0
100964f00:     	mov	x27, #0x0               ; =0
100964f04:     	b	0x100964ecc <_impl_backend$services$custom_provider_documentation_transport$$$function__3__prepare_remote_document_snapshot+0xad8>
100964f08:     	adrp	x8, 0x10260b000 <__MergedGlobals.147+0xe18>
100964f0c:     	ldr	x2, [x8, #0xad0]
100964f10:     	mov	w19, #0x47              ; =71
100964f14:     	str	w19, [x23, #0x28]
100964f18:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100964f1c:     	ldr	x8, [x8, #0x1e8]
100964f20:     	ldr	x1, [x8]
100964f24:     	mov	x0, x22
100964f28:     	bl	0x10256a528 <_CALL_FUNCTION_WITH_SINGLE_ARG>
100964f2c:     	stur	x0, [x29, #-0x70]
100964f30:     	sub	x1, x29, #0x70
100964f34:     	mov	x0, x22
100964f38:     	bl	0x102413e7c <_RAISE_EXCEPTION_WITH_TYPE>
100964f3c:     	mov	x28, #0x0               ; =0
100964f40:     	mov	x27, #0x0               ; =0
100964f44:     	b	0x1009646a4 <_impl_backend$services$custom_provider_documentation_transport$$$function__3__prepare_remote_document_snapshot+0x2b0>
100964f48:     	adrp	x8, 0x1025d0000 <_Nuitka_Loader_Type+0x30>
100964f4c:     	add	x8, x8, #0xf78
100964f50:     	ldr	x2, [x8, #0x160]
100964f54:     	mov	x0, x22
100964f58:     	mov	x1, x20
100964f5c:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
100964f60:     	cbz	x0, 0x10096512c <_impl_backend$services$custom_provider_documentation_transport$$$function__3__prepare_remote_document_snapshot+0xd38>
100964f64:     	mov	x21, x0
100964f68:     	mov	w8, #0x4a               ; =74
100964f6c:     	str	w8, [x23, #0x28]
100964f70:     	adrp	x8, 0x10260b000 <__MergedGlobals.147+0xe18>
100964f74:     	ldr	x2, [x8, #0xad8]
100964f78:     	mov	x0, x22
100964f7c:     	mov	x1, x21
100964f80:     	bl	0x10257083c <_CALL_FUNCTION_WITH_POS_ARGS1>
100964f84:     	mov	x19, x0
100964f88:     	ldr	x8, [x21]
100964f8c:     	subs	x8, x8, #0x1
100964f90:     	str	x8, [x21]
100964f94:     	b.ne	0x100964fa8 <_impl_backend$services$custom_provider_documentation_transport$$$function__3__prepare_remote_document_snapshot+0xbb4>
100964f98:     	ldr	x8, [x21, #0x8]
100964f9c:     	ldr	x8, [x8, #0x30]
100964fa0:     	mov	x0, x21
100964fa4:     	blr	x8
100964fa8:     	cbz	x19, 0x10096512c <_impl_backend$services$custom_provider_documentation_transport$$$function__3__prepare_remote_document_snapshot+0xd38>
100964fac:     	mov	x0, x19
100964fb0:     	bl	0x100960340 <_CHECK_IF_TRUE>
100964fb4:     	cmp	w0, #0x1
100964fb8:     	b.eq	0x100965044 <_impl_backend$services$custom_provider_documentation_transport$$$function__3__prepare_remote_document_snapshot+0xc50>
100964fbc:     	cmn	w0, #0x1
100964fc0:     	b.ne	0x10096500c <_impl_backend$services$custom_provider_documentation_transport$$$function__3__prepare_remote_document_snapshot+0xc18>
100964fc4:     	ldr	q0, [x22, #0x60]
100964fc8:     	stur	q0, [x29, #-0x70]
100964fcc:     	ldr	x8, [x22, #0x70]
100964fd0:     	stur	x8, [x29, #-0x60]
100964fd4:     	stp	xzr, xzr, [x22, #0x68]
100964fd8:     	str	xzr, [x22, #0x60]
100964fdc:     	ldr	x8, [x19]
100964fe0:     	subs	x8, x8, #0x1
100964fe4:     	str	x8, [x19]
100964fe8:     	b.ne	0x100964ffc <_impl_backend$services$custom_provider_documentation_transport$$$function__3__prepare_remote_document_snapshot+0xc08>
100964fec:     	ldr	x8, [x19, #0x8]
100964ff0:     	ldr	x8, [x8, #0x30]
100964ff4:     	mov	x0, x19
100964ff8:     	blr	x8
100964ffc:     	mov	x28, #0x0               ; =0
100965000:     	mov	x27, #0x0               ; =0
100965004:     	mov	w19, #0x4a              ; =74
100965008:     	b	0x1009646a4 <_impl_backend$services$custom_provider_documentation_transport$$$function__3__prepare_remote_document_snapshot+0x2b0>
10096500c:     	ldr	x8, [x19]
100965010:     	subs	x8, x8, #0x1
100965014:     	str	x8, [x19]
100965018:     	b.ne	0x10096502c <_impl_backend$services$custom_provider_documentation_transport$$$function__3__prepare_remote_document_snapshot+0xc38>
10096501c:     	ldr	x8, [x19, #0x8]
100965020:     	ldr	x8, [x8, #0x30]
100965024:     	mov	x0, x19
100965028:     	blr	x8
10096502c:     	adrp	x8, 0x1025d0000 <_Nuitka_Loader_Type+0x30>
100965030:     	add	x8, x8, #0xf78
100965034:     	ldr	x19, [x8, #0x48]
100965038:     	ldr	x8, [x19]
10096503c:     	add	x8, x8, #0x1
100965040:     	str	x8, [x19]
100965044:     	mov	x0, x19
100965048:     	bl	0x10256f3f4 <_BUILTIN_UNICODE1>
10096504c:     	mov	x21, x0
100965050:     	ldr	x8, [x19]
100965054:     	subs	x8, x8, #0x1
100965058:     	str	x8, [x19]
10096505c:     	b.ne	0x100965070 <_impl_backend$services$custom_provider_documentation_transport$$$function__3__prepare_remote_document_snapshot+0xc7c>
100965060:     	ldr	x8, [x19, #0x8]
100965064:     	ldr	x8, [x8, #0x30]
100965068:     	mov	x0, x19
10096506c:     	blr	x8
100965070:     	cbz	x21, 0x10096512c <_impl_backend$services$custom_provider_documentation_transport$$$function__3__prepare_remote_document_snapshot+0xd38>
100965074:     	adrp	x8, 0x10260b000 <__MergedGlobals.147+0xe18>
100965078:     	ldr	x2, [x8, #0x938]
10096507c:     	mov	x0, x22
100965080:     	mov	x1, x21
100965084:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
100965088:     	mov	x19, x0
10096508c:     	ldr	x8, [x21]
100965090:     	subs	x8, x8, #0x1
100965094:     	str	x8, [x21]
100965098:     	b.ne	0x1009650ac <_impl_backend$services$custom_provider_documentation_transport$$$function__3__prepare_remote_document_snapshot+0xcb8>
10096509c:     	ldr	x8, [x21, #0x8]
1009650a0:     	ldr	x8, [x8, #0x30]
1009650a4:     	mov	x0, x21
1009650a8:     	blr	x8
1009650ac:     	cbz	x19, 0x10096512c <_impl_backend$services$custom_provider_documentation_transport$$$function__3__prepare_remote_document_snapshot+0xd38>
1009650b0:     	mov	w8, #0x4a               ; =74
1009650b4:     	str	w8, [x23, #0x28]
1009650b8:     	mov	x0, x22
1009650bc:     	mov	x1, x19
1009650c0:     	bl	0x102569fa0 <_CALL_FUNCTION_NO_ARGS>
1009650c4:     	mov	x27, x0
1009650c8:     	ldr	x8, [x19]
1009650cc:     	subs	x8, x8, #0x1
1009650d0:     	str	x8, [x19]
1009650d4:     	b.ne	0x1009650e8 <_impl_backend$services$custom_provider_documentation_transport$$$function__3__prepare_remote_document_snapshot+0xcf4>
1009650d8:     	ldr	x8, [x19, #0x8]
1009650dc:     	ldr	x8, [x8, #0x30]
1009650e0:     	mov	x0, x19
1009650e4:     	blr	x8
1009650e8:     	cbz	x27, 0x100965154 <_impl_backend$services$custom_provider_documentation_transport$$$function__3__prepare_remote_document_snapshot+0xd60>
1009650ec:     	adrp	x8, 0x10260b000 <__MergedGlobals.147+0xe18>
1009650f0:     	ldr	x0, [x8, #0xae0]
1009650f4:     	mov	x1, x27
1009650f8:     	bl	0x102592d60 <dyld_stub_binder+0x102592d60>
1009650fc:     	cbz	w0, 0x10096515c <_impl_backend$services$custom_provider_documentation_transport$$$function__3__prepare_remote_document_snapshot+0xd68>
100965100:     	cmn	w0, #0x1
100965104:     	b.ne	0x100965198 <_impl_backend$services$custom_provider_documentation_transport$$$function__3__prepare_remote_document_snapshot+0xda4>
100965108:     	mov	x28, #0x0               ; =0
10096510c:     	ldr	q0, [x22, #0x60]
100965110:     	stur	q0, [x29, #-0x70]
100965114:     	ldr	x8, [x22, #0x70]
100965118:     	stur	x8, [x29, #-0x60]
10096511c:     	stp	xzr, xzr, [x22, #0x68]
100965120:     	str	xzr, [x22, #0x60]
100965124:     	mov	w19, #0x4b              ; =75
100965128:     	b	0x1009646a4 <_impl_backend$services$custom_provider_documentation_transport$$$function__3__prepare_remote_document_snapshot+0x2b0>
10096512c:     	mov	x28, #0x0               ; =0
100965130:     	mov	x27, #0x0               ; =0
100965134:     	ldr	q0, [x22, #0x60]
100965138:     	stur	q0, [x29, #-0x70]
10096513c:     	ldr	x8, [x22, #0x70]
100965140:     	stur	x8, [x29, #-0x60]
100965144:     	stp	xzr, xzr, [x22, #0x68]
100965148:     	str	xzr, [x22, #0x60]
10096514c:     	mov	w19, #0x4a              ; =74
100965150:     	b	0x1009646a4 <_impl_backend$services$custom_provider_documentation_transport$$$function__3__prepare_remote_document_snapshot+0x2b0>
100965154:     	mov	x28, #0x0               ; =0
100965158:     	b	0x100965134 <_impl_backend$services$custom_provider_documentation_transport$$$function__3__prepare_remote_document_snapshot+0xd40>
10096515c:     	adrp	x8, 0x10260b000 <__MergedGlobals.147+0xe18>
100965160:     	ldr	x2, [x8, #0xae8]
100965164:     	mov	w19, #0x4c              ; =76
100965168:     	str	w19, [x23, #0x28]
10096516c:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100965170:     	ldr	x8, [x8, #0x1e8]
100965174:     	ldr	x1, [x8]
100965178:     	mov	x0, x22
10096517c:     	bl	0x10256a528 <_CALL_FUNCTION_WITH_SINGLE_ARG>
100965180:     	stur	x0, [x29, #-0x70]
100965184:     	sub	x1, x29, #0x70
100965188:     	mov	x0, x22
10096518c:     	bl	0x102413e7c <_RAISE_EXCEPTION_WITH_TYPE>
100965190:     	mov	x28, #0x0               ; =0
100965194:     	b	0x1009646a4 <_impl_backend$services$custom_provider_documentation_transport$$$function__3__prepare_remote_document_snapshot+0x2b0>
100965198:     	adrp	x8, 0x1025d0000 <_Nuitka_Loader_Type+0x30>
10096519c:     	add	x8, x8, #0xf78
1009651a0:     	ldr	x2, [x8, #0x160]
1009651a4:     	mov	x0, x22
1009651a8:     	mov	x1, x20
1009651ac:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
1009651b0:     	cbz	x0, 0x1009653d4 <_impl_backend$services$custom_provider_documentation_transport$$$function__3__prepare_remote_document_snapshot+0xfe0>
1009651b4:     	mov	x21, x0
1009651b8:     	mov	w8, #0x4d               ; =77
1009651bc:     	str	w8, [x23, #0x28]
1009651c0:     	adrp	x8, 0x10260b000 <__MergedGlobals.147+0xe18>
1009651c4:     	ldr	x2, [x8, #0xaf0]
1009651c8:     	mov	x0, x22
1009651cc:     	mov	x1, x21
1009651d0:     	bl	0x10257083c <_CALL_FUNCTION_WITH_POS_ARGS1>
1009651d4:     	mov	x19, x0
1009651d8:     	ldr	x8, [x21]
1009651dc:     	subs	x8, x8, #0x1
1009651e0:     	str	x8, [x21]
1009651e4:     	b.ne	0x1009651f8 <_impl_backend$services$custom_provider_documentation_transport$$$function__3__prepare_remote_document_snapshot+0xe04>
1009651e8:     	ldr	x8, [x21, #0x8]
1009651ec:     	ldr	x8, [x8, #0x30]
1009651f0:     	mov	x0, x21
1009651f4:     	blr	x8
1009651f8:     	cbz	x19, 0x1009653d4 <_impl_backend$services$custom_provider_documentation_transport$$$function__3__prepare_remote_document_snapshot+0xfe0>
1009651fc:     	mov	x0, x19
100965200:     	bl	0x100960340 <_CHECK_IF_TRUE>
100965204:     	cmp	w0, #0x1
100965208:     	b.eq	0x100965290 <_impl_backend$services$custom_provider_documentation_transport$$$function__3__prepare_remote_document_snapshot+0xe9c>
10096520c:     	cmn	w0, #0x1
100965210:     	b.ne	0x100965258 <_impl_backend$services$custom_provider_documentation_transport$$$function__3__prepare_remote_document_snapshot+0xe64>
100965214:     	ldr	q0, [x22, #0x60]
100965218:     	stur	q0, [x29, #-0x70]
10096521c:     	ldr	x8, [x22, #0x70]
100965220:     	stur	x8, [x29, #-0x60]
100965224:     	stp	xzr, xzr, [x22, #0x68]
100965228:     	str	xzr, [x22, #0x60]
10096522c:     	ldr	x8, [x19]
100965230:     	subs	x8, x8, #0x1
100965234:     	str	x8, [x19]
100965238:     	b.ne	0x10096524c <_impl_backend$services$custom_provider_documentation_transport$$$function__3__prepare_remote_document_snapshot+0xe58>
10096523c:     	ldr	x8, [x19, #0x8]
100965240:     	ldr	x8, [x8, #0x30]
100965244:     	mov	x0, x19
100965248:     	blr	x8
10096524c:     	mov	x28, #0x0               ; =0
100965250:     	mov	w19, #0x4d              ; =77
100965254:     	b	0x1009646a4 <_impl_backend$services$custom_provider_documentation_transport$$$function__3__prepare_remote_document_snapshot+0x2b0>
100965258:     	ldr	x8, [x19]
10096525c:     	subs	x8, x8, #0x1
100965260:     	str	x8, [x19]
100965264:     	b.ne	0x100965278 <_impl_backend$services$custom_provider_documentation_transport$$$function__3__prepare_remote_document_snapshot+0xe84>
100965268:     	ldr	x8, [x19, #0x8]
10096526c:     	ldr	x8, [x8, #0x30]
100965270:     	mov	x0, x19
100965274:     	blr	x8
100965278:     	adrp	x8, 0x1025d0000 <_Nuitka_Loader_Type+0x30>
10096527c:     	add	x8, x8, #0xf78
100965280:     	ldr	x19, [x8, #0x48]
100965284:     	ldr	x8, [x19]
100965288:     	add	x8, x8, #0x1
10096528c:     	str	x8, [x19]
100965290:     	mov	x0, x19
100965294:     	bl	0x10256f3f4 <_BUILTIN_UNICODE1>
100965298:     	mov	x21, x0
10096529c:     	ldr	x8, [x19]
1009652a0:     	subs	x8, x8, #0x1
1009652a4:     	str	x8, [x19]
1009652a8:     	b.ne	0x1009652bc <_impl_backend$services$custom_provider_documentation_transport$$$function__3__prepare_remote_document_snapshot+0xec8>
1009652ac:     	ldr	x8, [x19, #0x8]
1009652b0:     	ldr	x8, [x8, #0x30]
1009652b4:     	mov	x0, x19
1009652b8:     	blr	x8
1009652bc:     	cbz	x21, 0x1009653d4 <_impl_backend$services$custom_provider_documentation_transport$$$function__3__prepare_remote_document_snapshot+0xfe0>
1009652c0:     	adrp	x8, 0x10260b000 <__MergedGlobals.147+0xe18>
1009652c4:     	ldr	x2, [x8, #0x938]
1009652c8:     	mov	x0, x22
1009652cc:     	mov	x1, x21
1009652d0:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
1009652d4:     	mov	x19, x0
1009652d8:     	ldr	x8, [x21]
1009652dc:     	subs	x8, x8, #0x1
1009652e0:     	str	x8, [x21]
1009652e4:     	b.ne	0x1009652f8 <_impl_backend$services$custom_provider_documentation_transport$$$function__3__prepare_remote_document_snapshot+0xf04>
1009652e8:     	ldr	x8, [x21, #0x8]
1009652ec:     	ldr	x8, [x8, #0x30]
1009652f0:     	mov	x0, x21
1009652f4:     	blr	x8
1009652f8:     	cbz	x19, 0x1009653d4 <_impl_backend$services$custom_provider_documentation_transport$$$function__3__prepare_remote_document_snapshot+0xfe0>
1009652fc:     	mov	w8, #0x4d               ; =77
100965300:     	str	w8, [x23, #0x28]
100965304:     	mov	x0, x22
100965308:     	mov	x1, x19
10096530c:     	bl	0x102569fa0 <_CALL_FUNCTION_NO_ARGS>
100965310:     	mov	x28, x0
100965314:     	ldr	x8, [x19]
100965318:     	subs	x8, x8, #0x1
10096531c:     	str	x8, [x19]
100965320:     	b.ne	0x100965334 <_impl_backend$services$custom_provider_documentation_transport$$$function__3__prepare_remote_document_snapshot+0xf40>
100965324:     	ldr	x8, [x19, #0x8]
100965328:     	ldr	x8, [x8, #0x30]
10096532c:     	mov	x0, x19
100965330:     	blr	x8
100965334:     	cbz	x28, 0x1009653d8 <_impl_backend$services$custom_provider_documentation_transport$$$function__3__prepare_remote_document_snapshot+0xfe4>
100965338:     	mov	x0, x28
10096533c:     	bl	0x100960340 <_CHECK_IF_TRUE>
100965340:     	cbz	w0, 0x1009653f8 <_impl_backend$services$custom_provider_documentation_transport$$$function__3__prepare_remote_document_snapshot+0x1004>
100965344:     	cmn	w0, #0x1
100965348:     	b.eq	0x1009653b4 <_impl_backend$services$custom_provider_documentation_transport$$$function__3__prepare_remote_document_snapshot+0xfc0>
10096534c:     	mov	w8, #0x4e               ; =78
100965350:     	str	w8, [x23, #0x28]
100965354:     	adrp	x8, 0x10260b000 <__MergedGlobals.147+0xe18>
100965358:     	ldr	x2, [x8, #0xaf8]
10096535c:     	mov	x0, x22
100965360:     	ldr	x1, [sp, #0x68]
100965364:     	mov	x3, x24
100965368:     	bl	0x102575514 <_CALL_METHOD_WITH_SINGLE_ARG>
10096536c:     	cbz	x0, 0x1009653b4 <_impl_backend$services$custom_provider_documentation_transport$$$function__3__prepare_remote_document_snapshot+0xfc0>
100965370:     	mov	x19, x0
100965374:     	mov	x0, x28
100965378:     	mov	x1, x19
10096537c:     	bl	0x1025898b4 <_RICH_COMPARE_NE_NBOOL_OBJECT_OBJECT>
100965380:     	mov	x21, x0
100965384:     	ldr	x8, [x19]
100965388:     	subs	x8, x8, #0x1
10096538c:     	str	x8, [x19]
100965390:     	b.ne	0x1009653a4 <_impl_backend$services$custom_provider_documentation_transport$$$function__3__prepare_remote_document_snapshot+0xfb0>
100965394:     	ldr	x8, [x19, #0x8]
100965398:     	ldr	x8, [x8, #0x30]
10096539c:     	mov	x0, x19
1009653a0:     	blr	x8
1009653a4:     	cmp	w21, #0x1
1009653a8:     	b.eq	0x1009653f8 <_impl_backend$services$custom_provider_documentation_transport$$$function__3__prepare_remote_document_snapshot+0x1004>
1009653ac:     	cmn	w21, #0x1
1009653b0:     	b.ne	0x100965430 <_impl_backend$services$custom_provider_documentation_transport$$$function__3__prepare_remote_document_snapshot+0x103c>
1009653b4:     	ldr	q0, [x22, #0x60]
1009653b8:     	stur	q0, [x29, #-0x70]
1009653bc:     	ldr	x8, [x22, #0x70]
1009653c0:     	stur	x8, [x29, #-0x60]
1009653c4:     	stp	xzr, xzr, [x22, #0x68]
1009653c8:     	str	xzr, [x22, #0x60]
1009653cc:     	mov	w19, #0x4e              ; =78
1009653d0:     	b	0x1009646a4 <_impl_backend$services$custom_provider_documentation_transport$$$function__3__prepare_remote_document_snapshot+0x2b0>
1009653d4:     	mov	x28, #0x0               ; =0
1009653d8:     	ldr	q0, [x22, #0x60]
1009653dc:     	stur	q0, [x29, #-0x70]
1009653e0:     	ldr	x8, [x22, #0x70]
1009653e4:     	stur	x8, [x29, #-0x60]
1009653e8:     	stp	xzr, xzr, [x22, #0x68]
1009653ec:     	str	xzr, [x22, #0x60]
1009653f0:     	mov	w19, #0x4d              ; =77
1009653f4:     	b	0x1009646a4 <_impl_backend$services$custom_provider_documentation_transport$$$function__3__prepare_remote_document_snapshot+0x2b0>
1009653f8:     	adrp	x8, 0x10260b000 <__MergedGlobals.147+0xe18>
1009653fc:     	ldr	x2, [x8, #0xb00]
100965400:     	mov	w19, #0x4f              ; =79
100965404:     	str	w19, [x23, #0x28]
100965408:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
10096540c:     	ldr	x8, [x8, #0x1e8]
100965410:     	ldr	x1, [x8]
100965414:     	mov	x0, x22
100965418:     	bl	0x10256a528 <_CALL_FUNCTION_WITH_SINGLE_ARG>
10096541c:     	stur	x0, [x29, #-0x70]
100965420:     	sub	x1, x29, #0x70
100965424:     	mov	x0, x22
100965428:     	bl	0x102413e7c <_RAISE_EXCEPTION_WITH_TYPE>
10096542c:     	b	0x1009646a4 <_impl_backend$services$custom_provider_documentation_transport$$$function__3__prepare_remote_document_snapshot+0x2b0>
100965430:     	adrp	x8, 0x10260b000 <__MergedGlobals.147+0xe18>
100965434:     	add	x8, x8, #0xa80
100965438:     	ldr	x19, [x8]
10096543c:     	mov	w0, #0x3                ; =3
100965440:     	bl	0x102592fd0 <dyld_stub_binder+0x102592fd0>
100965444:     	mov	x21, x0
100965448:     	mov	x1, x19
10096544c:     	mov	x2, x25
100965450:     	bl	0x102592904 <dyld_stub_binder+0x102592904>
100965454:     	adrp	x8, 0x10260b000 <__MergedGlobals.147+0xe18>
100965458:     	add	x8, x8, #0xa80
10096545c:     	ldr	x8, [x8, #0x8]
100965460:     	str	x8, [sp, #0x50]
100965464:     	adrp	x8, 0x1025d0000 <_Nuitka_Loader_Type+0x30>
100965468:     	add	x8, x8, #0xf78
10096546c:     	ldr	x2, [x8, #0x160]
100965470:     	mov	x0, x22
100965474:     	mov	x1, x20
100965478:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
10096547c:     	cbz	x0, 0x100965528 <_impl_backend$services$custom_provider_documentation_transport$$$function__3__prepare_remote_document_snapshot+0x1134>
100965480:     	mov	x19, x0
100965484:     	mov	w8, #0x55               ; =85
100965488:     	str	w8, [x23, #0x28]
10096548c:     	adrp	x8, 0x10260b000 <__MergedGlobals.147+0xe18>
100965490:     	ldr	x2, [x8, #0xb08]
100965494:     	mov	x0, x22
100965498:     	mov	x1, x19
10096549c:     	bl	0x10257083c <_CALL_FUNCTION_WITH_POS_ARGS1>
1009654a0:     	str	x0, [sp, #0x58]
1009654a4:     	ldr	x8, [x19]
1009654a8:     	subs	x8, x8, #0x1
1009654ac:     	str	x8, [x19]
1009654b0:     	b.ne	0x1009654c4 <_impl_backend$services$custom_provider_documentation_transport$$$function__3__prepare_remote_document_snapshot+0x10d0>
1009654b4:     	ldr	x8, [x19, #0x8]
1009654b8:     	ldr	x8, [x8, #0x30]
1009654bc:     	mov	x0, x19
1009654c0:     	blr	x8
1009654c4:     	ldr	x8, [sp, #0x58]
1009654c8:     	cbz	x8, 0x100965528 <_impl_backend$services$custom_provider_documentation_transport$$$function__3__prepare_remote_document_snapshot+0x1134>
1009654cc:     	ldr	x0, [sp, #0x58]
1009654d0:     	bl	0x100960340 <_CHECK_IF_TRUE>
1009654d4:     	cmp	w0, #0x1
1009654d8:     	b.eq	0x100965584 <_impl_backend$services$custom_provider_documentation_transport$$$function__3__prepare_remote_document_snapshot+0x1190>
1009654dc:     	cmn	w0, #0x1
1009654e0:     	b.ne	0x100965548 <_impl_backend$services$custom_provider_documentation_transport$$$function__3__prepare_remote_document_snapshot+0x1154>
1009654e4:     	ldr	q0, [x22, #0x60]
1009654e8:     	stur	q0, [x29, #-0x70]
1009654ec:     	ldr	x8, [x22, #0x70]
1009654f0:     	stur	x8, [x29, #-0x60]
1009654f4:     	stp	xzr, xzr, [x22, #0x68]
1009654f8:     	str	xzr, [x22, #0x60]
1009654fc:     	ldr	x9, [sp, #0x58]
100965500:     	ldr	x8, [x9]
100965504:     	subs	x8, x8, #0x1
100965508:     	str	x8, [x9]
10096550c:     	b.ne	0x100965520 <_impl_backend$services$custom_provider_documentation_transport$$$function__3__prepare_remote_document_snapshot+0x112c>
100965510:     	ldr	x0, [sp, #0x58]
100965514:     	ldr	x8, [x0, #0x8]
100965518:     	ldr	x8, [x8, #0x30]
10096551c:     	blr	x8
100965520:     	mov	w19, #0x55              ; =85
100965524:     	b	0x10096577c <_impl_backend$services$custom_provider_documentation_transport$$$function__3__prepare_remote_document_snapshot+0x1388>
100965528:     	ldr	q0, [x22, #0x60]
10096552c:     	stur	q0, [x29, #-0x70]
100965530:     	ldr	x8, [x22, #0x70]
100965534:     	stur	x8, [x29, #-0x60]
100965538:     	stp	xzr, xzr, [x22, #0x68]
10096553c:     	str	xzr, [x22, #0x60]
100965540:     	mov	w19, #0x55              ; =85
100965544:     	b	0x10096577c <_impl_backend$services$custom_provider_documentation_transport$$$function__3__prepare_remote_document_snapshot+0x1388>
100965548:     	ldr	x9, [sp, #0x58]
10096554c:     	ldr	x8, [x9]
100965550:     	subs	x8, x8, #0x1
100965554:     	str	x8, [x9]
100965558:     	b.ne	0x10096556c <_impl_backend$services$custom_provider_documentation_transport$$$function__3__prepare_remote_document_snapshot+0x1178>
10096555c:     	ldr	x0, [sp, #0x58]
100965560:     	ldr	x8, [x0, #0x8]
100965564:     	ldr	x8, [x8, #0x30]
100965568:     	blr	x8
10096556c:     	adrp	x8, 0x10260b000 <__MergedGlobals.147+0xe18>
100965570:     	ldr	x9, [x8, #0xb10]
100965574:     	ldr	x8, [x9]
100965578:     	add	x8, x8, #0x1
10096557c:     	str	x9, [sp, #0x58]
100965580:     	str	x8, [x9]
100965584:     	ldr	x19, [sp, #0x58]
100965588:     	mov	x0, x19
10096558c:     	bl	0x10256f3f4 <_BUILTIN_UNICODE1>
100965590:     	str	x0, [sp, #0x48]
100965594:     	ldr	x8, [x19]
100965598:     	subs	x8, x8, #0x1
10096559c:     	str	x8, [x19]
1009655a0:     	b.ne	0x1009655b4 <_impl_backend$services$custom_provider_documentation_transport$$$function__3__prepare_remote_document_snapshot+0x11c0>
1009655a4:     	ldr	x0, [sp, #0x58]
1009655a8:     	ldr	x8, [x0, #0x8]
1009655ac:     	ldr	x8, [x8, #0x30]
1009655b0:     	blr	x8
1009655b4:     	ldr	x8, [sp, #0x48]
1009655b8:     	cbz	x8, 0x100965760 <_impl_backend$services$custom_provider_documentation_transport$$$function__3__prepare_remote_document_snapshot+0x136c>
1009655bc:     	adrp	x8, 0x10260b000 <__MergedGlobals.147+0xe18>
1009655c0:     	ldr	x2, [x8, #0x938]
1009655c4:     	mov	x0, x22
1009655c8:     	ldr	x19, [sp, #0x48]
1009655cc:     	mov	x1, x19
1009655d0:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
1009655d4:     	str	x0, [sp, #0x58]
1009655d8:     	ldr	x8, [x19]
1009655dc:     	subs	x8, x8, #0x1
1009655e0:     	str	x8, [x19]
1009655e4:     	b.ne	0x1009655f8 <_impl_backend$services$custom_provider_documentation_transport$$$function__3__prepare_remote_document_snapshot+0x1204>
1009655e8:     	ldr	x0, [sp, #0x48]
1009655ec:     	ldr	x8, [x0, #0x8]
1009655f0:     	ldr	x8, [x8, #0x30]
1009655f4:     	blr	x8
1009655f8:     	ldr	x8, [sp, #0x58]
1009655fc:     	cbz	x8, 0x100965760 <_impl_backend$services$custom_provider_documentation_transport$$$function__3__prepare_remote_document_snapshot+0x136c>
100965600:     	mov	w8, #0x54               ; =84
100965604:     	str	w8, [x23, #0x28]
100965608:     	mov	x0, x22
10096560c:     	ldr	x19, [sp, #0x58]
100965610:     	mov	x1, x19
100965614:     	bl	0x102569fa0 <_CALL_FUNCTION_NO_ARGS>
100965618:     	str	x0, [sp, #0x48]
10096561c:     	ldr	x8, [x19]
100965620:     	subs	x8, x8, #0x1
100965624:     	str	x8, [x19]
100965628:     	b.ne	0x10096563c <_impl_backend$services$custom_provider_documentation_transport$$$function__3__prepare_remote_document_snapshot+0x1248>
10096562c:     	ldr	x0, [sp, #0x58]
100965630:     	ldr	x8, [x0, #0x8]
100965634:     	ldr	x8, [x8, #0x30]
100965638:     	blr	x8
10096563c:     	ldr	x8, [sp, #0x48]
100965640:     	cbz	x8, 0x100965760 <_impl_backend$services$custom_provider_documentation_transport$$$function__3__prepare_remote_document_snapshot+0x136c>
100965644:     	adrp	x8, 0x10260b000 <__MergedGlobals.147+0xe18>
100965648:     	ldr	x2, [x8, #0xb18]
10096564c:     	mov	x0, x22
100965650:     	ldr	x19, [sp, #0x48]
100965654:     	mov	x1, x19
100965658:     	bl	0x10096589c <_LOOKUP_SUBSCRIPT>
10096565c:     	str	x0, [sp, #0x58]
100965660:     	ldr	x8, [x19]
100965664:     	subs	x8, x8, #0x1
100965668:     	str	x8, [x19]
10096566c:     	b.ne	0x100965680 <_impl_backend$services$custom_provider_documentation_transport$$$function__3__prepare_remote_document_snapshot+0x128c>
100965670:     	ldr	x0, [sp, #0x48]
100965674:     	ldr	x8, [x0, #0x8]
100965678:     	ldr	x8, [x8, #0x30]
10096567c:     	blr	x8
100965680:     	ldr	x8, [sp, #0x58]
100965684:     	cbz	x8, 0x100965760 <_impl_backend$services$custom_provider_documentation_transport$$$function__3__prepare_remote_document_snapshot+0x136c>
100965688:     	mov	x0, x21
10096568c:     	ldp	x1, x19, [sp, #0x50]
100965690:     	mov	x2, x19
100965694:     	bl	0x102592904 <dyld_stub_binder+0x102592904>
100965698:     	ldr	x8, [x19]
10096569c:     	subs	x8, x8, #0x1
1009656a0:     	str	x8, [x19]
1009656a4:     	b.ne	0x1009656b8 <_impl_backend$services$custom_provider_documentation_transport$$$function__3__prepare_remote_document_snapshot+0x12c4>
1009656a8:     	ldr	x0, [sp, #0x58]
1009656ac:     	ldr	x8, [x0, #0x8]
1009656b0:     	ldr	x8, [x8, #0x30]
1009656b4:     	blr	x8
1009656b8:     	adrp	x8, 0x10260b000 <__MergedGlobals.147+0xe18>
1009656bc:     	ldr	x1, [x8, #0xa90]
1009656c0:     	mov	x0, x21
1009656c4:     	mov	x2, x24
1009656c8:     	bl	0x102592904 <dyld_stub_binder+0x102592904>
1009656cc:     	ldr	x0, [x22, #0x38]
1009656d0:     	bl	0x100960888 <_popFrameStack>
1009656d4:     	ldr	x8, [x24]
1009656d8:     	subs	x8, x8, #0x1
1009656dc:     	str	x8, [x24]
1009656e0:     	b.eq	0x1009657a0 <_impl_backend$services$custom_provider_documentation_transport$$$function__3__prepare_remote_document_snapshot+0x13ac>
1009656e4:     	ldr	x8, [x25]
1009656e8:     	subs	x8, x8, #0x1
1009656ec:     	str	x8, [x25]
1009656f0:     	b.eq	0x1009657c0 <_impl_backend$services$custom_provider_documentation_transport$$$function__3__prepare_remote_document_snapshot+0x13cc>
1009656f4:     	ldr	x8, [x26]
1009656f8:     	subs	x8, x8, #0x1
1009656fc:     	str	x8, [x26]
100965700:     	b.eq	0x1009657e0 <_impl_backend$services$custom_provider_documentation_transport$$$function__3__prepare_remote_document_snapshot+0x13ec>
100965704:     	ldr	x8, [x27]
100965708:     	subs	x8, x8, #0x1
10096570c:     	str	x8, [x27]
100965710:     	b.eq	0x100965800 <_impl_backend$services$custom_provider_documentation_transport$$$function__3__prepare_remote_document_snapshot+0x140c>
100965714:     	ldr	x8, [x28]
100965718:     	subs	x8, x8, #0x1
10096571c:     	str	x8, [x28]
100965720:     	b.eq	0x100965820 <_impl_backend$services$custom_provider_documentation_transport$$$function__3__prepare_remote_document_snapshot+0x142c>
100965724:     	ldr	x9, [sp, #0x68]
100965728:     	ldr	x8, [x9]
10096572c:     	subs	x8, x8, #0x1
100965730:     	str	x8, [x9]
100965734:     	b.eq	0x100965844 <_impl_backend$services$custom_provider_documentation_transport$$$function__3__prepare_remote_document_snapshot+0x1450>
100965738:     	ldr	x8, [x20]
10096573c:     	subs	x8, x8, #0x1
100965740:     	str	x8, [x20]
100965744:     	b.eq	0x100965864 <_impl_backend$services$custom_provider_documentation_transport$$$function__3__prepare_remote_document_snapshot+0x1470>
100965748:     	ldr	x9, [sp, #0x60]
10096574c:     	ldr	x8, [x9]
100965750:     	subs	x8, x8, #0x1
100965754:     	str	x8, [x9]
100965758:     	b.ne	0x100964960 <_impl_backend$services$custom_provider_documentation_transport$$$function__3__prepare_remote_document_snapshot+0x56c>
10096575c:     	b	0x100965888 <_impl_backend$services$custom_provider_documentation_transport$$$function__3__prepare_remote_document_snapshot+0x1494>
100965760:     	ldr	q0, [x22, #0x60]
100965764:     	stur	q0, [x29, #-0x70]
100965768:     	ldr	x8, [x22, #0x70]
10096576c:     	stur	x8, [x29, #-0x60]
100965770:     	stp	xzr, xzr, [x22, #0x68]
100965774:     	str	xzr, [x22, #0x60]
100965778:     	mov	w19, #0x54              ; =84
10096577c:     	ldr	x8, [x21]
100965780:     	subs	x8, x8, #0x1
100965784:     	str	x8, [x21]
100965788:     	b.ne	0x1009646a4 <_impl_backend$services$custom_provider_documentation_transport$$$function__3__prepare_remote_document_snapshot+0x2b0>
10096578c:     	ldr	x8, [x21, #0x8]
100965790:     	ldr	x8, [x8, #0x30]
100965794:     	mov	x0, x21
100965798:     	blr	x8
10096579c:     	b	0x1009646a4 <_impl_backend$services$custom_provider_documentation_transport$$$function__3__prepare_remote_document_snapshot+0x2b0>
1009657a0:     	ldr	x8, [x24, #0x8]
1009657a4:     	ldr	x8, [x8, #0x30]
1009657a8:     	mov	x0, x24
1009657ac:     	blr	x8
1009657b0:     	ldr	x8, [x25]
1009657b4:     	subs	x8, x8, #0x1
1009657b8:     	str	x8, [x25]
1009657bc:     	b.ne	0x1009656f4 <_impl_backend$services$custom_provider_documentation_transport$$$function__3__prepare_remote_document_snapshot+0x1300>
1009657c0:     	ldr	x8, [x25, #0x8]
1009657c4:     	ldr	x8, [x8, #0x30]
1009657c8:     	mov	x0, x25
1009657cc:     	blr	x8
1009657d0:     	ldr	x8, [x26]
1009657d4:     	subs	x8, x8, #0x1
1009657d8:     	str	x8, [x26]
1009657dc:     	b.ne	0x100965704 <_impl_backend$services$custom_provider_documentation_transport$$$function__3__prepare_remote_document_snapshot+0x1310>
1009657e0:     	ldr	x8, [x26, #0x8]
1009657e4:     	ldr	x8, [x8, #0x30]
1009657e8:     	mov	x0, x26
1009657ec:     	blr	x8
1009657f0:     	ldr	x8, [x27]
1009657f4:     	subs	x8, x8, #0x1
1009657f8:     	str	x8, [x27]
1009657fc:     	b.ne	0x100965714 <_impl_backend$services$custom_provider_documentation_transport$$$function__3__prepare_remote_document_snapshot+0x1320>
100965800:     	ldr	x8, [x27, #0x8]
100965804:     	ldr	x8, [x8, #0x30]
100965808:     	mov	x0, x27
10096580c:     	blr	x8
100965810:     	ldr	x8, [x28]
100965814:     	subs	x8, x8, #0x1
100965818:     	str	x8, [x28]
10096581c:     	b.ne	0x100965724 <_impl_backend$services$custom_provider_documentation_transport$$$function__3__prepare_remote_document_snapshot+0x1330>
100965820:     	ldr	x8, [x28, #0x8]
100965824:     	ldr	x8, [x8, #0x30]
100965828:     	mov	x0, x28
10096582c:     	blr	x8
100965830:     	ldr	x9, [sp, #0x68]
100965834:     	ldr	x8, [x9]
100965838:     	subs	x8, x8, #0x1
10096583c:     	str	x8, [x9]
100965840:     	b.ne	0x100965738 <_impl_backend$services$custom_provider_documentation_transport$$$function__3__prepare_remote_document_snapshot+0x1344>
100965844:     	ldr	x0, [sp, #0x68]
100965848:     	ldr	x8, [x0, #0x8]
10096584c:     	ldr	x8, [x8, #0x30]
100965850:     	blr	x8
100965854:     	ldr	x8, [x20]
100965858:     	subs	x8, x8, #0x1
10096585c:     	str	x8, [x20]
100965860:     	b.ne	0x100965748 <_impl_backend$services$custom_provider_documentation_transport$$$function__3__prepare_remote_document_snapshot+0x1354>
100965864:     	ldr	x8, [x20, #0x8]
100965868:     	ldr	x8, [x8, #0x30]
10096586c:     	mov	x0, x20
100965870:     	blr	x8
100965874:     	ldr	x9, [sp, #0x60]
100965878:     	ldr	x8, [x9]
10096587c:     	subs	x8, x8, #0x1
100965880:     	str	x8, [x9]
100965884:     	b.ne	0x100964960 <_impl_backend$services$custom_provider_documentation_transport$$$function__3__prepare_remote_document_snapshot+0x56c>
100965888:     	ldr	x0, [sp, #0x60]
10096588c:     	ldr	x8, [x0, #0x8]
100965890:     	ldr	x8, [x8, #0x30]
100965894:     	blr	x8
100965898:     	b	0x100964960 <_impl_backend$services$custom_provider_documentation_transport$$$function__3__prepare_remote_document_snapshot+0x56c>

0000000100965b04 <_impl_backend$services$custom_provider_documentation_transport$$$function__4__fetch_apifox_detail_documents>:
100965b04:     	stp	x28, x27, [sp, #-0x60]!
100965b08:     	stp	x26, x25, [sp, #0x10]
100965b0c:     	stp	x24, x23, [sp, #0x20]
100965b10:     	stp	x22, x21, [sp, #0x30]
100965b14:     	stp	x20, x19, [sp, #0x40]
100965b18:     	stp	x29, x30, [sp, #0x50]
100965b1c:     	add	x29, sp, #0x50
100965b20:     	sub	sp, sp, #0x1f0
100965b24:     	mov	x22, x0
100965b28:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100965b2c:     	ldr	x8, [x8, #0x10]
100965b30:     	ldr	x8, [x8]
100965b34:     	stur	x8, [x29, #-0x60]
100965b38:     	ldp	x26, x19, [x2]
100965b3c:     	stp	xzr, xzr, [x29, #-0xc0]
100965b40:     	stur	xzr, [x29, #-0xb0]
100965b44:     	bl	0x10240c230 <_MAKE_DICT_EMPTY>
100965b48:     	mov	x21, x0
100965b4c:     	adrp	x8, 0x10260b000 <__MergedGlobals.147+0xe18>
100965b50:     	ldr	x24, [x8, #0x918]
100965b54:     	cbz	x24, 0x100965b94 <_impl_backend$services$custom_provider_documentation_transport$$$function__4__fetch_apifox_detail_documents+0x90>
100965b58:     	ldr	x8, [x24]
100965b5c:     	cmp	x8, #0x2
100965b60:     	b.lt	0x100965b70 <_impl_backend$services$custom_provider_documentation_transport$$$function__4__fetch_apifox_detail_documents+0x6c>
100965b64:     	sub	x8, x8, #0x1
100965b68:     	str	x8, [x24]
100965b6c:     	b	0x100965b94 <_impl_backend$services$custom_provider_documentation_transport$$$function__4__fetch_apifox_detail_documents+0x90>
100965b70:     	ldr	x9, [x24, #0x10]
100965b74:     	cbz	x9, 0x100965bbc <_impl_backend$services$custom_provider_documentation_transport$$$function__4__fetch_apifox_detail_documents+0xb8>
100965b78:     	subs	x8, x8, #0x1
100965b7c:     	str	x8, [x24]
100965b80:     	b.ne	0x100965b94 <_impl_backend$services$custom_provider_documentation_transport$$$function__4__fetch_apifox_detail_documents+0x90>
100965b84:     	ldr	x8, [x24, #0x8]
100965b88:     	ldr	x8, [x8, #0x30]
100965b8c:     	mov	x0, x24
100965b90:     	blr	x8
100965b94:     	adrp	x20, 0x10260b000 <__MergedGlobals.147+0xe18>
100965b98:     	add	x20, x20, #0x8c0
100965b9c:     	ldr	x1, [x20]
100965ba0:     	adrp	x8, 0x1025d1000 <_global_constants+0x88>
100965ba4:     	ldr	x2, [x8, #0xb90]
100965ba8:     	mov	x0, x22
100965bac:     	mov	w3, #0x40               ; =64
100965bb0:     	bl	0x102407d40 <_MAKE_FUNCTION_FRAME>
100965bb4:     	mov	x24, x0
100965bb8:     	str	x0, [x20, #0x58]
100965bbc:     	ldr	x9, [x22, #0x38]
100965bc0:     	add	x10, x24, #0x58
100965bc4:     	ldr	x8, [x9, #0x8]
100965bc8:     	str	x8, [x24, #0x88]
100965bcc:     	str	x10, [x9, #0x8]
100965bd0:     	cbz	x8, 0x100965c1c <_impl_backend$services$custom_provider_documentation_transport$$$function__4__fetch_apifox_detail_documents+0x118>
100965bd4:     	ldrb	w9, [x8, #0x45]
100965bd8:     	cmp	w9, #0x1
100965bdc:     	b.eq	0x100965bfc <_impl_backend$services$custom_provider_documentation_transport$$$function__4__fetch_apifox_detail_documents+0xf8>
100965be0:     	ldr	x9, [x8, #0x38]
100965be4:     	ldr	x10, [x8, #0x20]
100965be8:     	ldrsw	x11, [x10, #0xa8]
100965bec:     	add	x10, x10, x11, lsl #1
100965bf0:     	add	x10, x10, #0xb8
100965bf4:     	cmp	x9, x10
100965bf8:     	b.lo	0x100965c1c <_impl_backend$services$custom_provider_documentation_transport$$$function__4__fetch_apifox_detail_documents+0x118>
100965bfc:     	ldr	x9, [x24, #0x80]
100965c00:     	cbz	x9, 0x100965c1c <_impl_backend$services$custom_provider_documentation_transport$$$function__4__fetch_apifox_detail_documents+0x118>
100965c04:     	ldr	x8, [x8, #0x28]
100965c08:     	str	x8, [x9, #0x10]
100965c0c:     	cbz	x8, 0x100965c1c <_impl_backend$services$custom_provider_documentation_transport$$$function__4__fetch_apifox_detail_documents+0x118>
100965c10:     	ldr	x9, [x8]
100965c14:     	add	x9, x9, #0x1
100965c18:     	str	x9, [x8]
100965c1c:     	str	wzr, [x24, #0x40]
100965c20:     	ldr	x8, [x24]
100965c24:     	add	x8, x8, #0x1
100965c28:     	str	x8, [x24]
100965c2c:     	adrp	x8, 0x10260b000 <__MergedGlobals.147+0xe18>
100965c30:     	ldr	x20, [x8, #0xb20]
100965c34:     	adrp	x8, 0x1025d1000 <_global_constants+0x88>
100965c38:     	add	x8, x8, #0x390
100965c3c:     	ldr	x23, [x8]
100965c40:     	ldr	x2, [x20, #0x18]
100965c44:     	cmn	x2, #0x1
100965c48:     	b.ne	0x100965c64 <_impl_backend$services$custom_provider_documentation_transport$$$function__4__fetch_apifox_detail_documents+0x160>
100965c4c:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100965c50:     	ldr	x8, [x8, #0x2c0]
100965c54:     	ldr	x8, [x8, #0x78]
100965c58:     	mov	x0, x20
100965c5c:     	blr	x8
100965c60:     	mov	x2, x0
100965c64:     	ldr	x8, [x23, #0x20]
100965c68:     	ldrb	w8, [x8, #0xa]
100965c6c:     	cbz	w8, 0x100966e70 <_impl_backend$services$custom_provider_documentation_transport$$$function__4__fetch_apifox_detail_documents+0x136c>
100965c70:     	sub	x3, x29, #0x80
100965c74:     	mov	x0, x23
100965c78:     	mov	x1, x20
100965c7c:     	bl	0x10240ee48 <_Nuitka_PyDictLookupStr>
100965c80:     	ldur	x8, [x29, #-0x80]
100965c84:     	cbz	x8, 0x100966e88 <_impl_backend$services$custom_provider_documentation_transport$$$function__4__fetch_apifox_detail_documents+0x1384>
100965c88:     	ldr	x23, [x8]
100965c8c:     	cbz	x23, 0x100966e88 <_impl_backend$services$custom_provider_documentation_transport$$$function__4__fetch_apifox_detail_documents+0x1384>
100965c90:     	adrp	x8, 0x10260b000 <__MergedGlobals.147+0xe18>
100965c94:     	ldr	x2, [x8, #0xb28]
100965c98:     	mov	x0, x22
100965c9c:     	mov	x1, x26
100965ca0:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
100965ca4:     	str	x26, [sp, #0x90]
100965ca8:     	cbz	x0, 0x100965e0c <_impl_backend$services$custom_provider_documentation_transport$$$function__4__fetch_apifox_detail_documents+0x308>
100965cac:     	mov	x20, x0
100965cb0:     	mov	x0, x22
100965cb4:     	mov	x1, x19
100965cb8:     	bl	0x10256fa2c <_BUILTIN_LEN>
100965cbc:     	cbz	x0, 0x100965d5c <_impl_backend$services$custom_provider_documentation_transport$$$function__4__fetch_apifox_detail_documents+0x258>
100965cc0:     	mov	x25, x0
100965cc4:     	mov	w8, #0x5c               ; =92
100965cc8:     	str	w8, [x24, #0x28]
100965ccc:     	stp	x20, x0, [x29, #-0x80]
100965cd0:     	sub	x2, x29, #0x80
100965cd4:     	mov	x0, x22
100965cd8:     	mov	x1, x23
100965cdc:     	bl	0x10256ac34 <_CALL_FUNCTION_WITH_ARGS2>
100965ce0:     	str	x0, [sp, #0x98]
100965ce4:     	ldr	x8, [x20]
100965ce8:     	subs	x8, x8, #0x1
100965cec:     	str	x8, [x20]
100965cf0:     	b.eq	0x100965dd4 <_impl_backend$services$custom_provider_documentation_transport$$$function__4__fetch_apifox_detail_documents+0x2d0>
100965cf4:     	ldr	x8, [x25]
100965cf8:     	subs	x8, x8, #0x1
100965cfc:     	str	x8, [x25]
100965d00:     	b.eq	0x100965df4 <_impl_backend$services$custom_provider_documentation_transport$$$function__4__fetch_apifox_detail_documents+0x2f0>
100965d04:     	ldr	x0, [sp, #0x98]
100965d08:     	cbz	x0, 0x100965e0c <_impl_backend$services$custom_provider_documentation_transport$$$function__4__fetch_apifox_detail_documents+0x308>
100965d0c:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100965d10:     	ldr	x8, [x8, #0x3a0]
100965d14:     	cmp	x0, x8
100965d18:     	b.eq	0x1009661cc <_impl_backend$services$custom_provider_documentation_transport$$$function__4__fetch_apifox_detail_documents+0x6c8>
100965d1c:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100965d20:     	ldr	x8, [x8, #0x380]
100965d24:     	cmp	x0, x8
100965d28:     	b.eq	0x100966440 <_impl_backend$services$custom_provider_documentation_transport$$$function__4__fetch_apifox_detail_documents+0x93c>
100965d2c:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100965d30:     	ldr	x8, [x8, #0x388]
100965d34:     	cmp	x0, x8
100965d38:     	b.eq	0x100966440 <_impl_backend$services$custom_provider_documentation_transport$$$function__4__fetch_apifox_detail_documents+0x93c>
100965d3c:     	ldr	x8, [x0, #0x8]
100965d40:     	ldr	x9, [x8, #0x60]
100965d44:     	cbz	x9, 0x100966198 <_impl_backend$services$custom_provider_documentation_transport$$$function__4__fetch_apifox_detail_documents+0x694>
100965d48:     	ldr	x9, [x9, #0x48]
100965d4c:     	cbz	x9, 0x100966198 <_impl_backend$services$custom_provider_documentation_transport$$$function__4__fetch_apifox_detail_documents+0x694>
100965d50:     	blr	x9
100965d54:     	sxtw	x0, w0
100965d58:     	b	0x1009661c4 <_impl_backend$services$custom_provider_documentation_transport$$$function__4__fetch_apifox_detail_documents+0x6c0>
100965d5c:     	ldr	q0, [x22, #0x60]
100965d60:     	stur	q0, [x29, #-0xc0]
100965d64:     	ldr	x8, [x22, #0x70]
100965d68:     	stur	x8, [x29, #-0xb0]
100965d6c:     	stp	xzr, xzr, [x22, #0x68]
100965d70:     	str	xzr, [x22, #0x60]
100965d74:     	ldr	x8, [x20]
100965d78:     	subs	x8, x8, #0x1
100965d7c:     	str	x8, [x20]
100965d80:     	b.ne	0x100965d94 <_impl_backend$services$custom_provider_documentation_transport$$$function__4__fetch_apifox_detail_documents+0x290>
100965d84:     	ldr	x8, [x20, #0x8]
100965d88:     	ldr	x8, [x8, #0x30]
100965d8c:     	mov	x0, x20
100965d90:     	blr	x8
100965d94:     	str	xzr, [sp, #0x98]
100965d98:     	mov	x27, #0x0               ; =0
100965d9c:     	mov	x28, #0x0               ; =0
100965da0:     	mov	x9, #0x0                ; =0
100965da4:     	mov	x10, #0x0               ; =0
100965da8:     	mov	w20, #0x5c              ; =92
100965dac:     	ldur	x26, [x29, #-0xb0]
100965db0:     	cbnz	x26, 0x100965e44 <_impl_backend$services$custom_provider_documentation_transport$$$function__4__fetch_apifox_detail_documents+0x340>
100965db4:     	mov	x23, x10
100965db8:     	mov	x25, x9
100965dbc:     	mov	x0, x24
100965dc0:     	mov	x1, x20
100965dc4:     	bl	0x102443930 <_MAKE_TRACEBACK>
100965dc8:     	ldur	x8, [x29, #-0xb0]
100965dcc:     	cbnz	x8, 0x100965e7c <_impl_backend$services$custom_provider_documentation_transport$$$function__4__fetch_apifox_detail_documents+0x378>
100965dd0:     	b	0x100965ea4 <_impl_backend$services$custom_provider_documentation_transport$$$function__4__fetch_apifox_detail_documents+0x3a0>
100965dd4:     	ldr	x8, [x20, #0x8]
100965dd8:     	ldr	x8, [x8, #0x30]
100965ddc:     	mov	x0, x20
100965de0:     	blr	x8
100965de4:     	ldr	x8, [x25]
100965de8:     	subs	x8, x8, #0x1
100965dec:     	str	x8, [x25]
100965df0:     	b.ne	0x100965d04 <_impl_backend$services$custom_provider_documentation_transport$$$function__4__fetch_apifox_detail_documents+0x200>
100965df4:     	ldr	x8, [x25, #0x8]
100965df8:     	ldr	x8, [x8, #0x30]
100965dfc:     	mov	x0, x25
100965e00:     	blr	x8
100965e04:     	ldr	x0, [sp, #0x98]
100965e08:     	cbnz	x0, 0x100965d0c <_impl_backend$services$custom_provider_documentation_transport$$$function__4__fetch_apifox_detail_documents+0x208>
100965e0c:     	str	xzr, [sp, #0x98]
100965e10:     	mov	x27, #0x0               ; =0
100965e14:     	mov	x28, #0x0               ; =0
100965e18:     	mov	x9, #0x0                ; =0
100965e1c:     	mov	x10, #0x0               ; =0
100965e20:     	ldr	q0, [x22, #0x60]
100965e24:     	stur	q0, [x29, #-0xc0]
100965e28:     	ldr	x8, [x22, #0x70]
100965e2c:     	stur	x8, [x29, #-0xb0]
100965e30:     	stp	xzr, xzr, [x22, #0x68]
100965e34:     	str	xzr, [x22, #0x60]
100965e38:     	mov	w20, #0x5c              ; =92
100965e3c:     	mov	x26, x8
100965e40:     	cbz	x8, 0x100965db4 <_impl_backend$services$custom_provider_documentation_transport$$$function__4__fetch_apifox_detail_documents+0x2b0>
100965e44:     	ldr	x8, [x26, #0x18]
100965e48:     	cmp	x8, x24
100965e4c:     	b.eq	0x100965eb0 <_impl_backend$services$custom_provider_documentation_transport$$$function__4__fetch_apifox_detail_documents+0x3ac>
100965e50:     	mov	x23, x10
100965e54:     	mov	x25, x9
100965e58:     	mov	x0, x24
100965e5c:     	mov	x1, x20
100965e60:     	bl	0x102443930 <_MAKE_TRACEBACK>
100965e64:     	str	x26, [x0, #0x10]
100965e68:     	ldr	x8, [x26]
100965e6c:     	add	x8, x8, #0x1
100965e70:     	str	x8, [x26]
100965e74:     	ldur	x8, [x29, #-0xb0]
100965e78:     	cbz	x8, 0x100965ea4 <_impl_backend$services$custom_provider_documentation_transport$$$function__4__fetch_apifox_detail_documents+0x3a0>
100965e7c:     	ldr	x9, [x8]
100965e80:     	subs	x9, x9, #0x1
100965e84:     	str	x9, [x8]
100965e88:     	b.ne	0x100965ea4 <_impl_backend$services$custom_provider_documentation_transport$$$function__4__fetch_apifox_detail_documents+0x3a0>
100965e8c:     	ldr	x9, [x8, #0x8]
100965e90:     	ldr	x9, [x9, #0x30]
100965e94:     	mov	x20, x0
100965e98:     	mov	x0, x8
100965e9c:     	blr	x9
100965ea0:     	mov	x0, x20
100965ea4:     	stur	x0, [x29, #-0xb0]
100965ea8:     	mov	x9, x25
100965eac:     	mov	x10, x23
100965eb0:     	stp	x28, x27, [sp, #0x30]
100965eb4:     	mov	x25, x9
100965eb8:     	stp	x10, x9, [sp, #0x20]
100965ebc:     	mov	x23, x10
100965ec0:     	ldp	x26, x8, [sp, #0x90]
100965ec4:     	stp	x21, x8, [sp, #0x10]
100965ec8:     	adrp	x1, 0x102599000 <dyld_stub_binder+0x102599000>
100965ecc:     	add	x1, x1, #0xbd2
100965ed0:     	stp	x26, x19, [sp]
100965ed4:     	mov	x0, x24
100965ed8:     	bl	0x102408294 <_Nuitka_Frame_AttachLocals>
100965edc:     	adrp	x20, 0x10260b000 <__MergedGlobals.147+0xe18>
100965ee0:     	ldr	x0, [x20, #0x918]
100965ee4:     	cmp	x24, x0
100965ee8:     	b.ne	0x100965f0c <_impl_backend$services$custom_provider_documentation_transport$$$function__4__fetch_apifox_detail_documents+0x408>
100965eec:     	ldr	x8, [x0]
100965ef0:     	subs	x8, x8, #0x1
100965ef4:     	str	x8, [x0]
100965ef8:     	b.ne	0x100965f08 <_impl_backend$services$custom_provider_documentation_transport$$$function__4__fetch_apifox_detail_documents+0x404>
100965efc:     	ldr	x8, [x0, #0x8]
100965f00:     	ldr	x8, [x8, #0x30]
100965f04:     	blr	x8
100965f08:     	str	xzr, [x20, #0x918]
100965f0c:     	ldr	x8, [x22, #0x38]
100965f10:     	ldr	x9, [x8, #0x8]
100965f14:     	ldp	x20, x9, [x9, #0x28]
100965f18:     	str	x9, [x8, #0x8]
100965f1c:     	mov	w8, #-0x1               ; =-1
100965f20:     	str	w8, [x20, #0x40]
100965f24:     	ldr	x0, [x20, #0x10]
100965f28:     	cbz	x0, 0x100965f40 <_impl_backend$services$custom_provider_documentation_transport$$$function__4__fetch_apifox_detail_documents+0x43c>
100965f2c:     	str	xzr, [x20, #0x10]
100965f30:     	ldr	x8, [x0]
100965f34:     	subs	x8, x8, #0x1
100965f38:     	str	x8, [x0]
100965f3c:     	b.eq	0x100966178 <_impl_backend$services$custom_provider_documentation_transport$$$function__4__fetch_apifox_detail_documents+0x674>
100965f40:     	ldr	x8, [x20]
100965f44:     	subs	x8, x8, #0x1
100965f48:     	str	x8, [x20]
100965f4c:     	b.ne	0x100965f60 <_impl_backend$services$custom_provider_documentation_transport$$$function__4__fetch_apifox_detail_documents+0x45c>
100965f50:     	ldr	x8, [x20, #0x8]
100965f54:     	ldr	x8, [x8, #0x30]
100965f58:     	mov	x0, x20
100965f5c:     	blr	x8
100965f60:     	str	xzr, [x20, #0x88]
100965f64:     	ldur	q0, [x29, #-0xc0]
100965f68:     	str	q0, [sp, #0xa0]
100965f6c:     	ldur	x8, [x29, #-0xb0]
100965f70:     	str	x8, [sp, #0xb0]
100965f74:     	stp	xzr, xzr, [x29, #-0xc0]
100965f78:     	stur	xzr, [x29, #-0xb0]
100965f7c:     	cbz	x21, 0x100965fa0 <_impl_backend$services$custom_provider_documentation_transport$$$function__4__fetch_apifox_detail_documents+0x49c>
100965f80:     	ldr	x8, [x21]
100965f84:     	subs	x8, x8, #0x1
100965f88:     	str	x8, [x21]
100965f8c:     	b.ne	0x100965fa0 <_impl_backend$services$custom_provider_documentation_transport$$$function__4__fetch_apifox_detail_documents+0x49c>
100965f90:     	ldr	x8, [x21, #0x8]
100965f94:     	ldr	x8, [x8, #0x30]
100965f98:     	mov	x0, x21
100965f9c:     	blr	x8
100965fa0:     	ldr	x0, [sp, #0x98]
100965fa4:     	cbz	x0, 0x100965fc4 <_impl_backend$services$custom_provider_documentation_transport$$$function__4__fetch_apifox_detail_documents+0x4c0>
100965fa8:     	ldr	x8, [x0]
100965fac:     	subs	x8, x8, #0x1
100965fb0:     	str	x8, [x0]
100965fb4:     	b.ne	0x100965fc4 <_impl_backend$services$custom_provider_documentation_transport$$$function__4__fetch_apifox_detail_documents+0x4c0>
100965fb8:     	ldr	x8, [x0, #0x8]
100965fbc:     	ldr	x8, [x8, #0x30]
100965fc0:     	blr	x8
100965fc4:     	cbz	x23, 0x100965fe8 <_impl_backend$services$custom_provider_documentation_transport$$$function__4__fetch_apifox_detail_documents+0x4e4>
100965fc8:     	ldr	x8, [x23]
100965fcc:     	subs	x8, x8, #0x1
100965fd0:     	str	x8, [x23]
100965fd4:     	b.ne	0x100965fe8 <_impl_backend$services$custom_provider_documentation_transport$$$function__4__fetch_apifox_detail_documents+0x4e4>
100965fd8:     	ldr	x8, [x23, #0x8]
100965fdc:     	ldr	x8, [x8, #0x30]
100965fe0:     	mov	x0, x23
100965fe4:     	blr	x8
100965fe8:     	cbz	x25, 0x10096600c <_impl_backend$services$custom_provider_documentation_transport$$$function__4__fetch_apifox_detail_documents+0x508>
100965fec:     	ldr	x8, [x25]
100965ff0:     	subs	x8, x8, #0x1
100965ff4:     	str	x8, [x25]
100965ff8:     	b.ne	0x10096600c <_impl_backend$services$custom_provider_documentation_transport$$$function__4__fetch_apifox_detail_documents+0x508>
100965ffc:     	ldr	x8, [x25, #0x8]
100966000:     	ldr	x8, [x8, #0x30]
100966004:     	mov	x0, x25
100966008:     	blr	x8
10096600c:     	cbz	x28, 0x100966030 <_impl_backend$services$custom_provider_documentation_transport$$$function__4__fetch_apifox_detail_documents+0x52c>
100966010:     	ldr	x8, [x28]
100966014:     	subs	x8, x8, #0x1
100966018:     	str	x8, [x28]
10096601c:     	b.ne	0x100966030 <_impl_backend$services$custom_provider_documentation_transport$$$function__4__fetch_apifox_detail_documents+0x52c>
100966020:     	ldr	x8, [x28, #0x8]
100966024:     	ldr	x8, [x8, #0x30]
100966028:     	mov	x0, x28
10096602c:     	blr	x8
100966030:     	cbz	x27, 0x100966054 <_impl_backend$services$custom_provider_documentation_transport$$$function__4__fetch_apifox_detail_documents+0x550>
100966034:     	ldr	x8, [x27]
100966038:     	subs	x8, x8, #0x1
10096603c:     	str	x8, [x27]
100966040:     	b.ne	0x100966054 <_impl_backend$services$custom_provider_documentation_transport$$$function__4__fetch_apifox_detail_documents+0x550>
100966044:     	ldr	x8, [x27, #0x8]
100966048:     	ldr	x8, [x8, #0x30]
10096604c:     	mov	x0, x27
100966050:     	blr	x8
100966054:     	ldr	q0, [sp, #0xa0]
100966058:     	stur	q0, [x29, #-0xc0]
10096605c:     	ldr	x8, [sp, #0xb0]
100966060:     	stur	x8, [x29, #-0xb0]
100966064:     	ldr	x8, [x26]
100966068:     	subs	x8, x8, #0x1
10096606c:     	str	x8, [x26]
100966070:     	b.eq	0x100966144 <_impl_backend$services$custom_provider_documentation_transport$$$function__4__fetch_apifox_detail_documents+0x640>
100966074:     	ldr	x8, [x19]
100966078:     	subs	x8, x8, #0x1
10096607c:     	str	x8, [x19]
100966080:     	b.eq	0x100966164 <_impl_backend$services$custom_provider_documentation_transport$$$function__4__fetch_apifox_detail_documents+0x660>
100966084:     	ldur	x8, [x29, #-0xb0]
100966088:     	ldp	x0, x20, [x22, #0x60]
10096608c:     	ldr	x19, [x22, #0x70]
100966090:     	ldur	q0, [x29, #-0xc0]
100966094:     	str	q0, [x22, #0x60]
100966098:     	str	x8, [x22, #0x70]
10096609c:     	cbz	x0, 0x1009660bc <_impl_backend$services$custom_provider_documentation_transport$$$function__4__fetch_apifox_detail_documents+0x5b8>
1009660a0:     	ldr	x8, [x0]
1009660a4:     	subs	x8, x8, #0x1
1009660a8:     	str	x8, [x0]
1009660ac:     	b.ne	0x1009660bc <_impl_backend$services$custom_provider_documentation_transport$$$function__4__fetch_apifox_detail_documents+0x5b8>
1009660b0:     	ldr	x8, [x0, #0x8]
1009660b4:     	ldr	x8, [x8, #0x30]
1009660b8:     	blr	x8
1009660bc:     	cbz	x20, 0x1009660e0 <_impl_backend$services$custom_provider_documentation_transport$$$function__4__fetch_apifox_detail_documents+0x5dc>
1009660c0:     	ldr	x8, [x20]
1009660c4:     	subs	x8, x8, #0x1
1009660c8:     	str	x8, [x20]
1009660cc:     	b.ne	0x1009660e0 <_impl_backend$services$custom_provider_documentation_transport$$$function__4__fetch_apifox_detail_documents+0x5dc>
1009660d0:     	ldr	x8, [x20, #0x8]
1009660d4:     	ldr	x8, [x8, #0x30]
1009660d8:     	mov	x0, x20
1009660dc:     	blr	x8
1009660e0:     	mov	x21, #0x0               ; =0
1009660e4:     	cbz	x19, 0x100966108 <_impl_backend$services$custom_provider_documentation_transport$$$function__4__fetch_apifox_detail_documents+0x604>
1009660e8:     	ldr	x8, [x19]
1009660ec:     	subs	x8, x8, #0x1
1009660f0:     	str	x8, [x19]
1009660f4:     	b.ne	0x100966108 <_impl_backend$services$custom_provider_documentation_transport$$$function__4__fetch_apifox_detail_documents+0x604>
1009660f8:     	ldr	x8, [x19, #0x8]
1009660fc:     	ldr	x8, [x8, #0x30]
100966100:     	mov	x0, x19
100966104:     	blr	x8
100966108:     	ldur	x8, [x29, #-0x60]
10096610c:     	adrp	x9, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100966110:     	ldr	x9, [x9, #0x10]
100966114:     	ldr	x9, [x9]
100966118:     	cmp	x9, x8
10096611c:     	b.ne	0x100967144 <_impl_backend$services$custom_provider_documentation_transport$$$function__4__fetch_apifox_detail_documents+0x1640>
100966120:     	mov	x0, x21
100966124:     	add	sp, sp, #0x1f0
100966128:     	ldp	x29, x30, [sp, #0x50]
10096612c:     	ldp	x20, x19, [sp, #0x40]
100966130:     	ldp	x22, x21, [sp, #0x30]
100966134:     	ldp	x24, x23, [sp, #0x20]
100966138:     	ldp	x26, x25, [sp, #0x10]
10096613c:     	ldp	x28, x27, [sp], #0x60
100966140:     	ret
100966144:     	ldr	x8, [x26, #0x8]
100966148:     	ldr	x8, [x8, #0x30]
10096614c:     	mov	x0, x26
100966150:     	blr	x8
100966154:     	ldr	x8, [x19]
100966158:     	subs	x8, x8, #0x1
10096615c:     	str	x8, [x19]
100966160:     	b.ne	0x100966084 <_impl_backend$services$custom_provider_documentation_transport$$$function__4__fetch_apifox_detail_documents+0x580>
100966164:     	ldr	x8, [x19, #0x8]
100966168:     	ldr	x8, [x8, #0x30]
10096616c:     	mov	x0, x19
100966170:     	blr	x8
100966174:     	b	0x100966084 <_impl_backend$services$custom_provider_documentation_transport$$$function__4__fetch_apifox_detail_documents+0x580>
100966178:     	ldr	x8, [x0, #0x8]
10096617c:     	ldr	x8, [x8, #0x30]
100966180:     	blr	x8
100966184:     	ldr	x8, [x20]
100966188:     	subs	x8, x8, #0x1
10096618c:     	str	x8, [x20]
100966190:     	b.ne	0x100965f60 <_impl_backend$services$custom_provider_documentation_transport$$$function__4__fetch_apifox_detail_documents+0x45c>
100966194:     	b	0x100965f50 <_impl_backend$services$custom_provider_documentation_transport$$$function__4__fetch_apifox_detail_documents+0x44c>
100966198:     	ldr	x9, [x8, #0x70]
10096619c:     	cbz	x9, 0x1009661b0 <_impl_backend$services$custom_provider_documentation_transport$$$function__4__fetch_apifox_detail_documents+0x6ac>
1009661a0:     	ldr	x9, [x9]
1009661a4:     	cbz	x9, 0x1009661b0 <_impl_backend$services$custom_provider_documentation_transport$$$function__4__fetch_apifox_detail_documents+0x6ac>
1009661a8:     	blr	x9
1009661ac:     	b	0x1009661c4 <_impl_backend$services$custom_provider_documentation_transport$$$function__4__fetch_apifox_detail_documents+0x6c0>
1009661b0:     	ldr	x8, [x8, #0x68]
1009661b4:     	cbz	x8, 0x1009661cc <_impl_backend$services$custom_provider_documentation_transport$$$function__4__fetch_apifox_detail_documents+0x6c8>
1009661b8:     	ldr	x8, [x8]
1009661bc:     	cbz	x8, 0x1009661cc <_impl_backend$services$custom_provider_documentation_transport$$$function__4__fetch_apifox_detail_documents+0x6c8>
1009661c0:     	blr	x8
1009661c4:     	cmp	x0, #0x0
1009661c8:     	b.le	0x100966404 <_impl_backend$services$custom_provider_documentation_transport$$$function__4__fetch_apifox_detail_documents+0x900>
1009661cc:     	adrp	x8, 0x1025d1000 <_global_constants+0x88>
1009661d0:     	ldr	x0, [x8, #0xb98]
1009661d4:     	ldr	x20, [x0, #0x20]
1009661d8:     	ldrb	w8, [x20, #0xa]
1009661dc:     	cbz	w8, 0x100966e8c <_impl_backend$services$custom_provider_documentation_transport$$$function__4__fetch_apifox_detail_documents+0x1388>
1009661e0:     	ldr	w8, [x20, #0xc]
1009661e4:     	cbz	w8, 0x100966204 <_impl_backend$services$custom_provider_documentation_transport$$$function__4__fetch_apifox_detail_documents+0x700>
1009661e8:     	adrp	x9, 0x1025c9000 <__MergedGlobals+0x9c>
1009661ec:     	ldr	w10, [x9, #0xc08]
1009661f0:     	cmp	w8, w10
1009661f4:     	b.ne	0x100966228 <_impl_backend$services$custom_provider_documentation_transport$$$function__4__fetch_apifox_detail_documents+0x724>
1009661f8:     	adrp	x8, 0x10260b000 <__MergedGlobals.147+0xe18>
1009661fc:     	ldr	x0, [x8, #0x920]
100966200:     	b	0x100966248 <_impl_backend$services$custom_provider_documentation_transport$$$function__4__fetch_apifox_detail_documents+0x744>
100966204:     	adrp	x9, 0x1025c9000 <__MergedGlobals+0x9c>
100966208:     	ldr	w8, [x9, #0xbf4]
10096620c:     	add	w10, w8, #0x1
100966210:     	str	w10, [x9, #0xbf4]
100966214:     	str	w8, [x20, #0xc]
100966218:     	adrp	x9, 0x1025c9000 <__MergedGlobals+0x9c>
10096621c:     	ldr	w10, [x9, #0xc08]
100966220:     	cmp	w8, w10
100966224:     	b.eq	0x1009661f8 <_impl_backend$services$custom_provider_documentation_transport$$$function__4__fetch_apifox_detail_documents+0x6f4>
100966228:     	str	w8, [x9, #0xc08]
10096622c:     	adrp	x25, 0x10260b000 <__MergedGlobals.147+0xe18>
100966230:     	add	x25, x25, #0x920
100966234:     	ldr	x1, [x25, #0x210]
100966238:     	ldr	x2, [x1, #0x18]
10096623c:     	mov	x0, x20
100966240:     	bl	0x10240ecb4 <_Nuitka_Py_unicodekeys_lookup_unicode>
100966244:     	str	x0, [x25]
100966248:     	tbnz	x0, #0x3f, 0x100966ecc <_impl_backend$services$custom_provider_documentation_transport$$$function__4__fetch_apifox_detail_documents+0x13c8>
10096624c:     	ldrb	w8, [x20, #0x9]
100966250:     	mov	w9, #0x1                ; =1
100966254:     	lsl	x8, x9, x8
100966258:     	add	x8, x20, x8
10096625c:     	add	x25, x8, #0x20
100966260:     	add	x8, x25, x0, lsl #4
100966264:     	ldr	x1, [x8, #0x8]
100966268:     	cbz	x1, 0x100966ea0 <_impl_backend$services$custom_provider_documentation_transport$$$function__4__fetch_apifox_detail_documents+0x139c>
10096626c:     	mov	w8, #0x5f               ; =95
100966270:     	str	w8, [x24, #0x28]
100966274:     	ldr	x8, [sp, #0x98]
100966278:     	stur	x8, [x29, #-0x80]
10096627c:     	adrp	x8, 0x10260b000 <__MergedGlobals.147+0xe18>
100966280:     	ldr	x3, [x8, #0xb38]
100966284:     	sub	x2, x29, #0x80
100966288:     	mov	x0, x22
10096628c:     	bl	0x10241b480 <_CALL_FUNCTION_WITH_NO_ARGS_KW_SPLIT>
100966290:     	cbz	x0, 0x100966390 <_impl_backend$services$custom_provider_documentation_transport$$$function__4__fetch_apifox_detail_documents+0x88c>
100966294:     	mov	x25, x0
100966298:     	adrp	x26, 0x1025d0000 <_Nuitka_Loader_Type+0x30>
10096629c:     	add	x26, x26, #0xf78
1009662a0:     	ldr	x2, [x26, #0xb0]
1009662a4:     	mov	x0, x22
1009662a8:     	mov	x1, x25
1009662ac:     	bl	0x102421048 <_LOOKUP_SPECIAL>
1009662b0:     	cbz	x0, 0x1009663d0 <_impl_backend$services$custom_provider_documentation_transport$$$function__4__fetch_apifox_detail_documents+0x8cc>
1009662b4:     	mov	x20, x0
1009662b8:     	str	x25, [sp, #0x80]
1009662bc:     	mov	w8, #0x5f               ; =95
1009662c0:     	str	w8, [x24, #0x28]
1009662c4:     	mov	x0, x22
1009662c8:     	mov	x1, x20
1009662cc:     	bl	0x102569fa0 <_CALL_FUNCTION_NO_ARGS>
1009662d0:     	ldr	x8, [x20]
1009662d4:     	subs	x8, x8, #0x1
1009662d8:     	str	x8, [x20]
1009662dc:     	str	x0, [sp, #0x88]
1009662e0:     	b.ne	0x1009662f8 <_impl_backend$services$custom_provider_documentation_transport$$$function__4__fetch_apifox_detail_documents+0x7f4>
1009662e4:     	ldr	x8, [x20, #0x8]
1009662e8:     	ldr	x8, [x8, #0x30]
1009662ec:     	mov	x0, x20
1009662f0:     	blr	x8
1009662f4:     	ldr	x0, [sp, #0x88]
1009662f8:     	cbz	x0, 0x1009665d4 <_impl_backend$services$custom_provider_documentation_transport$$$function__4__fetch_apifox_detail_documents+0xad0>
1009662fc:     	ldr	x2, [x26, #0xb8]
100966300:     	mov	x0, x22
100966304:     	ldr	x1, [sp, #0x80]
100966308:     	bl	0x102421048 <_LOOKUP_SPECIAL>
10096630c:     	mov	x23, x0
100966310:     	cbz	x0, 0x100966608 <_impl_backend$services$custom_provider_documentation_transport$$$function__4__fetch_apifox_detail_documents+0xb04>
100966314:     	ldr	x9, [sp, #0x88]
100966318:     	ldr	x8, [x9]
10096631c:     	add	x8, x8, #0x1
100966320:     	str	x8, [x9]
100966324:     	adrp	x8, 0x10260b000 <__MergedGlobals.147+0xe18>
100966328:     	ldr	x2, [x8, #0xb40]
10096632c:     	mov	x0, x22
100966330:     	mov	x1, x19
100966334:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
100966338:     	cbz	x0, 0x10096663c <_impl_backend$services$custom_provider_documentation_transport$$$function__4__fetch_apifox_detail_documents+0xb38>
10096633c:     	mov	x26, x0
100966340:     	mov	w8, #0x66               ; =102
100966344:     	str	w8, [x24, #0x28]
100966348:     	mov	x0, x22
10096634c:     	mov	x1, x26
100966350:     	bl	0x102569fa0 <_CALL_FUNCTION_NO_ARGS>
100966354:     	mov	x20, x0
100966358:     	ldr	x8, [x26]
10096635c:     	subs	x8, x8, #0x1
100966360:     	str	x8, [x26]
100966364:     	b.ne	0x100966378 <_impl_backend$services$custom_provider_documentation_transport$$$function__4__fetch_apifox_detail_documents+0x874>
100966368:     	ldr	x8, [x26, #0x8]
10096636c:     	ldr	x8, [x8, #0x30]
100966370:     	mov	x0, x26
100966374:     	blr	x8
100966378:     	ldr	x26, [sp, #0x90]
10096637c:     	cbnz	x20, 0x100966b28 <_impl_backend$services$custom_provider_documentation_transport$$$function__4__fetch_apifox_detail_documents+0x1024>
100966380:     	mov	x8, x22
100966384:     	ldr	x9, [x8, #0x60]!
100966388:     	stur	x9, [x29, #-0xc0]
10096638c:     	b	0x10096664c <_impl_backend$services$custom_provider_documentation_transport$$$function__4__fetch_apifox_detail_documents+0xb48>
100966390:     	ldr	q0, [x22, #0x60]
100966394:     	stur	q0, [x29, #-0xc0]
100966398:     	ldr	x8, [x22, #0x70]
10096639c:     	stur	x8, [x29, #-0xb0]
1009663a0:     	stp	xzr, xzr, [x22, #0x68]
1009663a4:     	str	xzr, [x22, #0x60]
1009663a8:     	mov	x26, #0x0               ; =0
1009663ac:     	mov	x9, #0x0                ; =0
1009663b0:     	mov	x28, #0x0               ; =0
1009663b4:     	mov	x27, #0x0               ; =0
1009663b8:     	ldur	q0, [x29, #-0xc0]
1009663bc:     	str	q0, [sp, #0xc0]
1009663c0:     	ldur	x8, [x29, #-0xb0]
1009663c4:     	str	x8, [sp, #0xd0]
1009663c8:     	mov	w20, #0x5f              ; =95
1009663cc:     	b	0x100966950 <_impl_backend$services$custom_provider_documentation_transport$$$function__4__fetch_apifox_detail_documents+0xe4c>
1009663d0:     	mov	x23, #0x0               ; =0
1009663d4:     	mov	x27, #0x0               ; =0
1009663d8:     	mov	x28, #0x0               ; =0
1009663dc:     	mov	x9, #0x0                ; =0
1009663e0:     	mov	x26, #0x0               ; =0
1009663e4:     	ldr	q0, [x22, #0x60]
1009663e8:     	stur	q0, [x29, #-0xc0]
1009663ec:     	ldr	x8, [x22, #0x70]
1009663f0:     	stur	x8, [x29, #-0xb0]
1009663f4:     	stp	xzr, xzr, [x22, #0x68]
1009663f8:     	str	xzr, [x22, #0x60]
1009663fc:     	mov	w20, #0x5f              ; =95
100966400:     	b	0x100966898 <_impl_backend$services$custom_provider_documentation_transport$$$function__4__fetch_apifox_detail_documents+0xd94>
100966404:     	cbz	x0, 0x100966440 <_impl_backend$services$custom_provider_documentation_transport$$$function__4__fetch_apifox_detail_documents+0x93c>
100966408:     	mov	x27, #0x0               ; =0
10096640c:     	mov	x28, #0x0               ; =0
100966410:     	mov	x9, #0x0                ; =0
100966414:     	mov	x10, #0x0               ; =0
100966418:     	ldr	q0, [x22, #0x60]
10096641c:     	stur	q0, [x29, #-0xc0]
100966420:     	ldr	x8, [x22, #0x70]
100966424:     	stur	x8, [x29, #-0xb0]
100966428:     	stp	xzr, xzr, [x22, #0x68]
10096642c:     	str	xzr, [x22, #0x60]
100966430:     	mov	w20, #0x5d              ; =93
100966434:     	mov	x26, x8
100966438:     	cbnz	x8, 0x100965e44 <_impl_backend$services$custom_provider_documentation_transport$$$function__4__fetch_apifox_detail_documents+0x340>
10096643c:     	b	0x100965db4 <_impl_backend$services$custom_provider_documentation_transport$$$function__4__fetch_apifox_detail_documents+0x2b0>
100966440:     	ldr	x8, [x21]
100966444:     	add	x8, x8, #0x1
100966448:     	str	x8, [x21]
10096644c:     	ldr	x8, [x22, #0x38]
100966450:     	ldr	x9, [x8, #0x8]
100966454:     	ldp	x20, x9, [x9, #0x28]
100966458:     	str	x9, [x8, #0x8]
10096645c:     	mov	w8, #-0x1               ; =-1
100966460:     	str	w8, [x20, #0x40]
100966464:     	ldr	x0, [x20, #0x10]
100966468:     	cbz	x0, 0x10096648c <_impl_backend$services$custom_provider_documentation_transport$$$function__4__fetch_apifox_detail_documents+0x988>
10096646c:     	str	xzr, [x20, #0x10]
100966470:     	ldr	x8, [x0]
100966474:     	subs	x8, x8, #0x1
100966478:     	str	x8, [x0]
10096647c:     	b.ne	0x10096648c <_impl_backend$services$custom_provider_documentation_transport$$$function__4__fetch_apifox_detail_documents+0x988>
100966480:     	ldr	x8, [x0, #0x8]
100966484:     	ldr	x8, [x8, #0x30]
100966488:     	blr	x8
10096648c:     	ldr	x8, [x20]
100966490:     	subs	x8, x8, #0x1
100966494:     	str	x8, [x20]
100966498:     	b.ne	0x1009664ac <_impl_backend$services$custom_provider_documentation_transport$$$function__4__fetch_apifox_detail_documents+0x9a8>
10096649c:     	ldr	x8, [x20, #0x8]
1009664a0:     	ldr	x8, [x8, #0x30]
1009664a4:     	mov	x0, x20
1009664a8:     	blr	x8
1009664ac:     	mov	x27, #0x0               ; =0
1009664b0:     	mov	x28, #0x0               ; =0
1009664b4:     	mov	x0, #0x0                ; =0
1009664b8:     	str	xzr, [sp, #0x88]
1009664bc:     	str	xzr, [x20, #0x88]
1009664c0:     	ldr	x8, [x21]
1009664c4:     	subs	x8, x8, #0x1
1009664c8:     	str	x8, [x21]
1009664cc:     	ldr	x26, [sp, #0x90]
1009664d0:     	b.ne	0x1009664ec <_impl_backend$services$custom_provider_documentation_transport$$$function__4__fetch_apifox_detail_documents+0x9e8>
1009664d4:     	ldr	x8, [x21, #0x8]
1009664d8:     	ldr	x8, [x8, #0x30]
1009664dc:     	mov	x20, x0
1009664e0:     	mov	x0, x21
1009664e4:     	blr	x8
1009664e8:     	mov	x0, x20
1009664ec:     	ldr	x9, [sp, #0x98]
1009664f0:     	ldr	x8, [x9]
1009664f4:     	subs	x8, x8, #0x1
1009664f8:     	str	x8, [x9]
1009664fc:     	b.ne	0x100966518 <_impl_backend$services$custom_provider_documentation_transport$$$function__4__fetch_apifox_detail_documents+0xa14>
100966500:     	ldr	x8, [x9, #0x8]
100966504:     	ldr	x8, [x8, #0x30]
100966508:     	mov	x20, x0
10096650c:     	mov	x0, x9
100966510:     	blr	x8
100966514:     	mov	x0, x20
100966518:     	ldr	x25, [sp, #0x88]
10096651c:     	cbz	x25, 0x100966548 <_impl_backend$services$custom_provider_documentation_transport$$$function__4__fetch_apifox_detail_documents+0xa44>
100966520:     	ldr	x8, [x25]
100966524:     	subs	x8, x8, #0x1
100966528:     	str	x8, [x25]
10096652c:     	b.ne	0x100966548 <_impl_backend$services$custom_provider_documentation_transport$$$function__4__fetch_apifox_detail_documents+0xa44>
100966530:     	ldr	x8, [x25, #0x8]
100966534:     	ldr	x8, [x8, #0x30]
100966538:     	mov	x20, x0
10096653c:     	mov	x0, x25
100966540:     	blr	x8
100966544:     	mov	x0, x20
100966548:     	cbz	x0, 0x100966568 <_impl_backend$services$custom_provider_documentation_transport$$$function__4__fetch_apifox_detail_documents+0xa64>
10096654c:     	ldr	x8, [x0]
100966550:     	subs	x8, x8, #0x1
100966554:     	str	x8, [x0]
100966558:     	b.ne	0x100966568 <_impl_backend$services$custom_provider_documentation_transport$$$function__4__fetch_apifox_detail_documents+0xa64>
10096655c:     	ldr	x8, [x0, #0x8]
100966560:     	ldr	x8, [x8, #0x30]
100966564:     	blr	x8
100966568:     	cbz	x28, 0x10096658c <_impl_backend$services$custom_provider_documentation_transport$$$function__4__fetch_apifox_detail_documents+0xa88>
10096656c:     	ldr	x8, [x28]
100966570:     	subs	x8, x8, #0x1
100966574:     	str	x8, [x28]
100966578:     	b.ne	0x10096658c <_impl_backend$services$custom_provider_documentation_transport$$$function__4__fetch_apifox_detail_documents+0xa88>
10096657c:     	ldr	x8, [x28, #0x8]
100966580:     	ldr	x8, [x8, #0x30]
100966584:     	mov	x0, x28
100966588:     	blr	x8
10096658c:     	cbz	x27, 0x1009665b0 <_impl_backend$services$custom_provider_documentation_transport$$$function__4__fetch_apifox_detail_documents+0xaac>
100966590:     	ldr	x8, [x27]
100966594:     	subs	x8, x8, #0x1
100966598:     	str	x8, [x27]
10096659c:     	b.ne	0x1009665b0 <_impl_backend$services$custom_provider_documentation_transport$$$function__4__fetch_apifox_detail_documents+0xaac>
1009665a0:     	ldr	x8, [x27, #0x8]
1009665a4:     	ldr	x8, [x8, #0x30]
1009665a8:     	mov	x0, x27
1009665ac:     	blr	x8
1009665b0:     	ldr	x8, [x26]
1009665b4:     	subs	x8, x8, #0x1
1009665b8:     	str	x8, [x26]
1009665bc:     	b.ne	0x1009660e8 <_impl_backend$services$custom_provider_documentation_transport$$$function__4__fetch_apifox_detail_documents+0x5e4>
1009665c0:     	ldr	x8, [x26, #0x8]
1009665c4:     	ldr	x8, [x8, #0x30]
1009665c8:     	mov	x0, x26
1009665cc:     	blr	x8
1009665d0:     	b	0x1009660e8 <_impl_backend$services$custom_provider_documentation_transport$$$function__4__fetch_apifox_detail_documents+0x5e4>
1009665d4:     	mov	x23, #0x0               ; =0
1009665d8:     	mov	x27, #0x0               ; =0
1009665dc:     	mov	x28, #0x0               ; =0
1009665e0:     	mov	x9, #0x0                ; =0
1009665e4:     	mov	x26, #0x0               ; =0
1009665e8:     	ldr	q0, [x22, #0x60]
1009665ec:     	stur	q0, [x29, #-0xc0]
1009665f0:     	ldr	x8, [x22, #0x70]
1009665f4:     	stur	x8, [x29, #-0xb0]
1009665f8:     	stp	xzr, xzr, [x22, #0x68]
1009665fc:     	str	xzr, [x22, #0x60]
100966600:     	mov	w20, #0x5f              ; =95
100966604:     	b	0x100966894 <_impl_backend$services$custom_provider_documentation_transport$$$function__4__fetch_apifox_detail_documents+0xd90>
100966608:     	mov	x27, #0x0               ; =0
10096660c:     	mov	x28, #0x0               ; =0
100966610:     	mov	x9, #0x0                ; =0
100966614:     	mov	x26, #0x0               ; =0
100966618:     	ldr	q0, [x22, #0x60]
10096661c:     	stur	q0, [x29, #-0xc0]
100966620:     	ldr	x8, [x22, #0x70]
100966624:     	stur	x8, [x29, #-0xb0]
100966628:     	stp	xzr, xzr, [x22, #0x68]
10096662c:     	str	xzr, [x22, #0x60]
100966630:     	mov	w20, #0x5f              ; =95
100966634:     	ldr	x0, [sp, #0x88]
100966638:     	b	0x100966894 <_impl_backend$services$custom_provider_documentation_transport$$$function__4__fetch_apifox_detail_documents+0xd90>
10096663c:     	mov	x8, x22
100966640:     	ldr	x9, [x8, #0x60]!
100966644:     	stur	x9, [x29, #-0xc0]
100966648:     	ldr	x26, [sp, #0x90]
10096664c:     	ldp	x9, x10, [x22, #0x68]
100966650:     	stp	x9, x10, [x29, #-0xb8]
100966654:     	stp	xzr, xzr, [x8, #0x8]
100966658:     	str	xzr, [x8]
10096665c:     	str	x10, [sp, #0x130]
100966660:     	ldur	q0, [x29, #-0xc0]
100966664:     	str	q0, [sp, #0x120]
100966668:     	mov	x9, #0x0                ; =0
10096666c:     	mov	x27, #0x0               ; =0
100966670:     	mov	x28, #0x0               ; =0
100966674:     	ldr	q0, [sp, #0x120]
100966678:     	stur	q0, [x29, #-0xc0]
10096667c:     	ldr	x8, [sp, #0x130]
100966680:     	stur	x8, [x29, #-0xb0]
100966684:     	mov	w1, #0x60               ; =96
100966688:     	ldur	q0, [x29, #-0xc0]
10096668c:     	str	q0, [sp, #0x100]
100966690:     	ldur	x8, [x29, #-0xb0]
100966694:     	str	x8, [sp, #0x110]
100966698:     	stp	xzr, xzr, [x29, #-0xb8]
10096669c:     	stur	xzr, [x29, #-0xc0]
1009666a0:     	ldr	x25, [x22, #0x140]
1009666a4:     	cbz	x25, 0x1009666b4 <_impl_backend$services$custom_provider_documentation_transport$$$function__4__fetch_apifox_detail_documents+0xbb0>
1009666a8:     	ldr	x8, [x25]
1009666ac:     	add	x8, x8, #0x1
1009666b0:     	str	x8, [x25]
1009666b4:     	stp	x25, x9, [sp, #0x70]
1009666b8:     	ldr	x20, [sp, #0x110]
1009666bc:     	cbz	x20, 0x1009666e0 <_impl_backend$services$custom_provider_documentation_transport$$$function__4__fetch_apifox_detail_documents+0xbdc>
1009666c0:     	cbz	w1, 0x10096671c <_impl_backend$services$custom_provider_documentation_transport$$$function__4__fetch_apifox_detail_documents+0xc18>
1009666c4:     	mov	x0, x24
1009666c8:     	bl	0x102443930 <_MAKE_TRACEBACK>
1009666cc:     	str	x20, [x0, #0x10]
1009666d0:     	ldr	x8, [x20]
1009666d4:     	add	x8, x8, #0x1
1009666d8:     	str	x8, [x20]
1009666dc:     	b	0x1009666e8 <_impl_backend$services$custom_provider_documentation_transport$$$function__4__fetch_apifox_detail_documents+0xbe4>
1009666e0:     	mov	x0, x24
1009666e4:     	bl	0x102443930 <_MAKE_TRACEBACK>
1009666e8:     	ldr	x8, [sp, #0x110]
1009666ec:     	cbz	x8, 0x100966718 <_impl_backend$services$custom_provider_documentation_transport$$$function__4__fetch_apifox_detail_documents+0xc14>
1009666f0:     	ldr	x9, [x8]
1009666f4:     	subs	x9, x9, #0x1
1009666f8:     	str	x9, [x8]
1009666fc:     	b.ne	0x100966718 <_impl_backend$services$custom_provider_documentation_transport$$$function__4__fetch_apifox_detail_documents+0xc14>
100966700:     	ldr	x9, [x8, #0x8]
100966704:     	ldr	x9, [x9, #0x30]
100966708:     	mov	x20, x0
10096670c:     	mov	x0, x8
100966710:     	blr	x9
100966714:     	mov	x0, x20
100966718:     	str	x0, [sp, #0x110]
10096671c:     	add	x1, sp, #0x100
100966720:     	mov	x0, x22
100966724:     	bl	0x100963e10 <_PUBLISH_CURRENT_EXCEPTION>
100966728:     	ldr	x8, [x22, #0x140]
10096672c:     	ldr	x1, [x8, #0x8]
100966730:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100966734:     	ldr	x8, [x8, #0xc0]
100966738:     	ldr	x2, [x8]
10096673c:     	mov	x0, x22
100966740:     	bl	0x100963f50 <_EXCEPTION_MATCH_BOOL>
100966744:     	mov	x25, x0
100966748:     	cbz	w0, 0x1009667e8 <_impl_backend$services$custom_provider_documentation_transport$$$function__4__fetch_apifox_detail_documents+0xce4>
10096674c:     	ldr	x8, [x22, #0x140]
100966750:     	ldr	x9, [x8, #0x8]
100966754:     	ldr	x10, [x8, #0x28]
100966758:     	adrp	x11, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
10096675c:     	ldr	x11, [x11, #0x388]
100966760:     	cmp	x10, #0x0
100966764:     	csel	x10, x11, x10, eq
100966768:     	mov	w11, #0x5f              ; =95
10096676c:     	str	w11, [x24, #0x28]
100966770:     	stp	x9, x8, [x29, #-0xa0]
100966774:     	stur	x10, [x29, #-0x90]
100966778:     	sub	x2, x29, #0xa0
10096677c:     	mov	x0, x22
100966780:     	mov	x1, x23
100966784:     	bl	0x10256b2c0 <_CALL_FUNCTION_WITH_ARGS3>
100966788:     	cbz	x0, 0x1009667c8 <_impl_backend$services$custom_provider_documentation_transport$$$function__4__fetch_apifox_detail_documents+0xcc4>
10096678c:     	mov	x20, x0
100966790:     	bl	0x100960340 <_CHECK_IF_TRUE>
100966794:     	ldr	x8, [x20]
100966798:     	subs	x8, x8, #0x1
10096679c:     	str	x8, [x20]
1009667a0:     	b.ne	0x1009667bc <_impl_backend$services$custom_provider_documentation_transport$$$function__4__fetch_apifox_detail_documents+0xcb8>
1009667a4:     	ldr	x8, [x20, #0x8]
1009667a8:     	ldr	x8, [x8, #0x30]
1009667ac:     	str	w0, [sp, #0x68]
1009667b0:     	mov	x0, x20
1009667b4:     	blr	x8
1009667b8:     	ldr	w0, [sp, #0x68]
1009667bc:     	cbz	w0, 0x1009667e8 <_impl_backend$services$custom_provider_documentation_transport$$$function__4__fetch_apifox_detail_documents+0xce4>
1009667c0:     	cmn	w0, #0x1
1009667c4:     	b.ne	0x1009669b0 <_impl_backend$services$custom_provider_documentation_transport$$$function__4__fetch_apifox_detail_documents+0xeac>
1009667c8:     	ldr	q0, [x22, #0x60]
1009667cc:     	stur	q0, [x29, #-0xc0]
1009667d0:     	ldr	x8, [x22, #0x70]
1009667d4:     	stur	x8, [x29, #-0xb0]
1009667d8:     	stp	xzr, xzr, [x22, #0x68]
1009667dc:     	str	xzr, [x22, #0x60]
1009667e0:     	mov	w20, #0x5f              ; =95
1009667e4:     	b	0x100966818 <_impl_backend$services$custom_provider_documentation_transport$$$function__4__fetch_apifox_detail_documents+0xd14>
1009667e8:     	sub	x1, x29, #0xc0
1009667ec:     	mov	x0, x22
1009667f0:     	bl	0x10241475c <_RERAISE_EXCEPTION>
1009667f4:     	tbz	w0, #0x0, 0x100967134 <_impl_backend$services$custom_provider_documentation_transport$$$function__4__fetch_apifox_detail_documents+0x1630>
1009667f8:     	mov	w20, #0x0               ; =0
1009667fc:     	ldur	x8, [x29, #-0xb0]
100966800:     	cbz	x8, 0x100966818 <_impl_backend$services$custom_provider_documentation_transport$$$function__4__fetch_apifox_detail_documents+0xd14>
100966804:     	ldr	x9, [x8, #0x18]
100966808:     	cmp	x9, x24
10096680c:     	b.ne	0x100966818 <_impl_backend$services$custom_provider_documentation_transport$$$function__4__fetch_apifox_detail_documents+0xd14>
100966810:     	ldr	w8, [x8, #0x24]
100966814:     	str	w8, [x24, #0x28]
100966818:     	ldur	q0, [x29, #-0xc0]
10096681c:     	stur	q0, [x29, #-0xa0]
100966820:     	ldur	x8, [x29, #-0xb0]
100966824:     	stur	x8, [x29, #-0x90]
100966828:     	stp	xzr, xzr, [x29, #-0xb8]
10096682c:     	stur	xzr, [x29, #-0xc0]
100966830:     	ldr	x0, [x22, #0x140]
100966834:     	ldr	x8, [sp, #0x70]
100966838:     	str	x8, [x22, #0x140]
10096683c:     	cbz	x0, 0x10096685c <_impl_backend$services$custom_provider_documentation_transport$$$function__4__fetch_apifox_detail_documents+0xd58>
100966840:     	ldr	x8, [x0]
100966844:     	subs	x8, x8, #0x1
100966848:     	str	x8, [x0]
10096684c:     	b.ne	0x10096685c <_impl_backend$services$custom_provider_documentation_transport$$$function__4__fetch_apifox_detail_documents+0xd58>
100966850:     	ldr	x8, [x0, #0x8]
100966854:     	ldr	x8, [x8, #0x30]
100966858:     	blr	x8
10096685c:     	ldur	q0, [x29, #-0xa0]
100966860:     	str	q0, [sp, #0xe0]
100966864:     	ldur	x8, [x29, #-0x90]
100966868:     	str	x8, [sp, #0xf0]
10096686c:     	stp	xzr, xzr, [x29, #-0xb8]
100966870:     	stur	xzr, [x29, #-0xc0]
100966874:     	cbz	w25, 0x100966970 <_impl_backend$services$custom_provider_documentation_transport$$$function__4__fetch_apifox_detail_documents+0xe6c>
100966878:     	ldur	q0, [x29, #-0xa0]
10096687c:     	stur	q0, [x29, #-0xc0]
100966880:     	ldur	x8, [x29, #-0x90]
100966884:     	stur	x8, [x29, #-0xb0]
100966888:     	ldr	x0, [sp, #0x88]
10096688c:     	mov	x26, x0
100966890:     	ldr	x9, [sp, #0x78]
100966894:     	ldr	x25, [sp, #0x80]
100966898:     	ldur	q0, [x29, #-0xc0]
10096689c:     	str	q0, [sp, #0xc0]
1009668a0:     	ldur	x8, [x29, #-0xb0]
1009668a4:     	str	x8, [sp, #0xd0]
1009668a8:     	stp	xzr, xzr, [x29, #-0xb8]
1009668ac:     	stur	xzr, [x29, #-0xc0]
1009668b0:     	ldr	x8, [x25]
1009668b4:     	subs	x8, x8, #0x1
1009668b8:     	str	x8, [x25]
1009668bc:     	b.ne	0x1009668fc <_impl_backend$services$custom_provider_documentation_transport$$$function__4__fetch_apifox_detail_documents+0xdf8>
1009668c0:     	ldr	x8, [x25, #0x8]
1009668c4:     	ldr	x8, [x8, #0x30]
1009668c8:     	mov	x10, x25
1009668cc:     	mov	x25, x9
1009668d0:     	str	x21, [sp, #0x88]
1009668d4:     	mov	x21, x26
1009668d8:     	mov	x26, x23
1009668dc:     	mov	x23, x0
1009668e0:     	mov	x0, x10
1009668e4:     	blr	x8
1009668e8:     	mov	x0, x23
1009668ec:     	mov	x23, x26
1009668f0:     	mov	x26, x21
1009668f4:     	ldr	x21, [sp, #0x88]
1009668f8:     	mov	x9, x25
1009668fc:     	cbz	x0, 0x100966924 <_impl_backend$services$custom_provider_documentation_transport$$$function__4__fetch_apifox_detail_documents+0xe20>
100966900:     	ldr	x8, [x0]
100966904:     	subs	x8, x8, #0x1
100966908:     	str	x8, [x0]
10096690c:     	b.ne	0x100966924 <_impl_backend$services$custom_provider_documentation_transport$$$function__4__fetch_apifox_detail_documents+0xe20>
100966910:     	ldr	x8, [x0, #0x8]
100966914:     	ldr	x8, [x8, #0x30]
100966918:     	mov	x25, x9
10096691c:     	blr	x8
100966920:     	mov	x9, x25
100966924:     	cbz	x23, 0x100966950 <_impl_backend$services$custom_provider_documentation_transport$$$function__4__fetch_apifox_detail_documents+0xe4c>
100966928:     	ldr	x8, [x23]
10096692c:     	subs	x8, x8, #0x1
100966930:     	str	x8, [x23]
100966934:     	b.ne	0x100966950 <_impl_backend$services$custom_provider_documentation_transport$$$function__4__fetch_apifox_detail_documents+0xe4c>
100966938:     	ldr	x8, [x23, #0x8]
10096693c:     	ldr	x8, [x8, #0x30]
100966940:     	mov	x25, x9
100966944:     	mov	x0, x23
100966948:     	blr	x8
10096694c:     	mov	x9, x25
100966950:     	ldr	q0, [sp, #0xc0]
100966954:     	stur	q0, [x29, #-0xc0]
100966958:     	ldr	x8, [sp, #0xd0]
10096695c:     	stur	x8, [x29, #-0xb0]
100966960:     	mov	x10, x26
100966964:     	mov	x26, x8
100966968:     	cbnz	x8, 0x100965e44 <_impl_backend$services$custom_provider_documentation_transport$$$function__4__fetch_apifox_detail_documents+0x340>
10096696c:     	b	0x100965db4 <_impl_backend$services$custom_provider_documentation_transport$$$function__4__fetch_apifox_detail_documents+0x2b0>
100966970:     	mov	w8, #0x5f               ; =95
100966974:     	str	w8, [x24, #0x28]
100966978:     	adrp	x8, 0x10260b000 <__MergedGlobals.147+0xe18>
10096697c:     	ldr	x2, [x8, #0x9d0]
100966980:     	mov	x0, x22
100966984:     	mov	x1, x23
100966988:     	bl	0x102570d5c <_CALL_FUNCTION_WITH_POS_ARGS3>
10096698c:     	cbz	x0, 0x100966a44 <_impl_backend$services$custom_provider_documentation_transport$$$function__4__fetch_apifox_detail_documents+0xf40>
100966990:     	ldr	x8, [x0]
100966994:     	subs	x8, x8, #0x1
100966998:     	str	x8, [x0]
10096699c:     	b.ne	0x100966878 <_impl_backend$services$custom_provider_documentation_transport$$$function__4__fetch_apifox_detail_documents+0xd74>
1009669a0:     	ldr	x8, [x0, #0x8]
1009669a4:     	ldr	x8, [x8, #0x30]
1009669a8:     	blr	x8
1009669ac:     	b	0x100966878 <_impl_backend$services$custom_provider_documentation_transport$$$function__4__fetch_apifox_detail_documents+0xd74>
1009669b0:     	ldr	x0, [x22, #0x140]
1009669b4:     	ldr	x8, [sp, #0x70]
1009669b8:     	str	x8, [x22, #0x140]
1009669bc:     	cbz	x0, 0x1009669dc <_impl_backend$services$custom_provider_documentation_transport$$$function__4__fetch_apifox_detail_documents+0xed8>
1009669c0:     	ldr	x8, [x0]
1009669c4:     	subs	x8, x8, #0x1
1009669c8:     	str	x8, [x0]
1009669cc:     	b.ne	0x1009669dc <_impl_backend$services$custom_provider_documentation_transport$$$function__4__fetch_apifox_detail_documents+0xed8>
1009669d0:     	ldr	x8, [x0, #0x8]
1009669d4:     	ldr	x8, [x8, #0x30]
1009669d8:     	blr	x8
1009669dc:     	ldr	x0, [sp, #0x80]
1009669e0:     	ldr	x8, [x0]
1009669e4:     	subs	x8, x8, #0x1
1009669e8:     	str	x8, [x0]
1009669ec:     	b.eq	0x100966a6c <_impl_backend$services$custom_provider_documentation_transport$$$function__4__fetch_apifox_detail_documents+0xf68>
1009669f0:     	ldr	x9, [sp, #0x88]
1009669f4:     	ldr	x8, [x9]
1009669f8:     	subs	x8, x8, #0x1
1009669fc:     	str	x8, [x9]
100966a00:     	b.eq	0x100966a8c <_impl_backend$services$custom_provider_documentation_transport$$$function__4__fetch_apifox_detail_documents+0xf88>
100966a04:     	ldr	x8, [x23]
100966a08:     	subs	x8, x8, #0x1
100966a0c:     	str	x8, [x23]
100966a10:     	b.eq	0x100966aac <_impl_backend$services$custom_provider_documentation_transport$$$function__4__fetch_apifox_detail_documents+0xfa8>
100966a14:     	cbz	x21, 0x100966ac0 <_impl_backend$services$custom_provider_documentation_transport$$$function__4__fetch_apifox_detail_documents+0xfbc>
100966a18:     	ldr	x8, [x21]
100966a1c:     	add	x8, x8, #0x1
100966a20:     	str	x8, [x21]
100966a24:     	ldr	x0, [x22, #0x38]
100966a28:     	bl	0x100960888 <_popFrameStack>
100966a2c:     	ldr	x8, [x21]
100966a30:     	subs	x8, x8, #0x1
100966a34:     	str	x8, [x21]
100966a38:     	ldr	x0, [sp, #0x78]
100966a3c:     	b.ne	0x1009664ec <_impl_backend$services$custom_provider_documentation_transport$$$function__4__fetch_apifox_detail_documents+0x9e8>
100966a40:     	b	0x1009664d4 <_impl_backend$services$custom_provider_documentation_transport$$$function__4__fetch_apifox_detail_documents+0x9d0>
100966a44:     	ldr	q0, [x22, #0x60]
100966a48:     	stur	q0, [x29, #-0xc0]
100966a4c:     	ldr	x8, [x22, #0x70]
100966a50:     	stur	x8, [x29, #-0xb0]
100966a54:     	stp	xzr, xzr, [x22, #0x68]
100966a58:     	str	xzr, [x22, #0x60]
100966a5c:     	add	x0, sp, #0xe0
100966a60:     	bl	0x100964084 <_RELEASE_ERROR_OCCURRED_STATE>
100966a64:     	mov	w20, #0x5f              ; =95
100966a68:     	b	0x100966888 <_impl_backend$services$custom_provider_documentation_transport$$$function__4__fetch_apifox_detail_documents+0xd84>
100966a6c:     	ldr	x8, [x0, #0x8]
100966a70:     	ldr	x8, [x8, #0x30]
100966a74:     	blr	x8
100966a78:     	ldr	x9, [sp, #0x88]
100966a7c:     	ldr	x8, [x9]
100966a80:     	subs	x8, x8, #0x1
100966a84:     	str	x8, [x9]
100966a88:     	b.ne	0x100966a04 <_impl_backend$services$custom_provider_documentation_transport$$$function__4__fetch_apifox_detail_documents+0xf00>
100966a8c:     	ldr	x8, [x9, #0x8]
100966a90:     	ldr	x8, [x8, #0x30]
100966a94:     	ldr	x0, [sp, #0x88]
100966a98:     	blr	x8
100966a9c:     	ldr	x8, [x23]
100966aa0:     	subs	x8, x8, #0x1
100966aa4:     	str	x8, [x23]
100966aa8:     	b.ne	0x100966a14 <_impl_backend$services$custom_provider_documentation_transport$$$function__4__fetch_apifox_detail_documents+0xf10>
100966aac:     	ldr	x8, [x23, #0x8]
100966ab0:     	ldr	x8, [x8, #0x30]
100966ab4:     	mov	x0, x23
100966ab8:     	blr	x8
100966abc:     	cbnz	x21, 0x100966a18 <_impl_backend$services$custom_provider_documentation_transport$$$function__4__fetch_apifox_detail_documents+0xf14>
100966ac0:     	adrp	x8, 0x10260b000 <__MergedGlobals.147+0xe18>
100966ac4:     	ldr	x2, [x8, #0xb88]
100966ac8:     	sub	x1, x29, #0xc0
100966acc:     	mov	x0, x22
100966ad0:     	bl	0x10240f32c <_FORMAT_UNBOUND_LOCAL_ERROR>
100966ad4:     	ldur	x8, [x29, #-0xc0]
100966ad8:     	adrp	x9, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100966adc:     	ldr	x9, [x9, #0x388]
100966ae0:     	cmp	x8, x9
100966ae4:     	b.eq	0x100966b04 <_impl_backend$services$custom_provider_documentation_transport$$$function__4__fetch_apifox_detail_documents+0x1000>
100966ae8:     	cbz	x8, 0x100966b04 <_impl_backend$services$custom_provider_documentation_transport$$$function__4__fetch_apifox_detail_documents+0x1000>
100966aec:     	sub	x8, x29, #0xc0
100966af0:     	sub	x1, x29, #0xc0
100966af4:     	orr	x2, x8, #0x8
100966af8:     	add	x3, x8, #0x10
100966afc:     	mov	x0, x22
100966b00:     	bl	0x10240f500 <_Nuitka_Err_NormalizeException>
100966b04:     	ldur	x1, [x29, #-0xb8]
100966b08:     	ldr	x0, [x22, #0x140]
100966b0c:     	bl	0x100964240 <_CHAIN_EXCEPTION>
100966b10:     	mov	w20, #0x70              ; =112
100966b14:     	ldr	x9, [sp, #0x78]
100966b18:     	ldr	x10, [sp, #0x88]
100966b1c:     	ldur	x26, [x29, #-0xb0]
100966b20:     	cbnz	x26, 0x100965e44 <_impl_backend$services$custom_provider_documentation_transport$$$function__4__fetch_apifox_detail_documents+0x340>
100966b24:     	b	0x100965db4 <_impl_backend$services$custom_provider_documentation_transport$$$function__4__fetch_apifox_detail_documents+0x2b0>
100966b28:     	mov	x0, x20
100966b2c:     	bl	0x1024a7174 <_MAKE_ITERATOR>
100966b30:     	mov	x27, x0
100966b34:     	ldr	x8, [x20]
100966b38:     	subs	x8, x8, #0x1
100966b3c:     	str	x8, [x20]
100966b40:     	b.ne	0x100966b54 <_impl_backend$services$custom_provider_documentation_transport$$$function__4__fetch_apifox_detail_documents+0x1050>
100966b44:     	ldr	x8, [x20, #0x8]
100966b48:     	ldr	x8, [x8, #0x30]
100966b4c:     	mov	x0, x20
100966b50:     	blr	x8
100966b54:     	cbz	x27, 0x100966380 <_impl_backend$services$custom_provider_documentation_transport$$$function__4__fetch_apifox_detail_documents+0x87c>
100966b58:     	mov	x0, x22
100966b5c:     	bl	0x10240c230 <_MAKE_DICT_EMPTY>
100966b60:     	str	x0, [sp, #0x78]
100966b64:     	mov	x20, #0x0               ; =0
100966b68:     	stp	xzr, xzr, [sp, #0x58]
100966b6c:     	str	x27, [sp, #0x50]
100966b70:     	ldr	x8, [x27, #0x8]
100966b74:     	ldr	x8, [x8, #0xe0]
100966b78:     	cbz	x8, 0x100967148 <_impl_backend$services$custom_provider_documentation_transport$$$function__4__fetch_apifox_detail_documents+0x1644>
100966b7c:     	mov	x0, x27
100966b80:     	blr	x8
100966b84:     	cbz	x0, 0x100967158 <_impl_backend$services$custom_provider_documentation_transport$$$function__4__fetch_apifox_detail_documents+0x1654>
100966b88:     	mov	x28, x0
100966b8c:     	cbz	x20, 0x100966bb0 <_impl_backend$services$custom_provider_documentation_transport$$$function__4__fetch_apifox_detail_documents+0x10ac>
100966b90:     	ldr	x8, [x20]
100966b94:     	subs	x8, x8, #0x1
100966b98:     	str	x8, [x20]
100966b9c:     	b.ne	0x100966bb0 <_impl_backend$services$custom_provider_documentation_transport$$$function__4__fetch_apifox_detail_documents+0x10ac>
100966ba0:     	ldr	x8, [x20, #0x8]
100966ba4:     	ldr	x8, [x8, #0x30]
100966ba8:     	mov	x0, x20
100966bac:     	blr	x8
100966bb0:     	mov	x0, x28
100966bb4:     	bl	0x1024a7048 <_MAKE_UNPACK_ITERATOR>
100966bb8:     	cbz	x0, 0x100966fa8 <_impl_backend$services$custom_provider_documentation_transport$$$function__4__fetch_apifox_detail_documents+0x14a4>
100966bbc:     	mov	x20, x0
100966bc0:     	sub	x1, x29, #0xc0
100966bc4:     	mov	x0, x22
100966bc8:     	mov	x2, x20
100966bcc:     	mov	w3, #0x0                ; =0
100966bd0:     	bl	0x1009639d4 <_UNPACK_NEXT>
100966bd4:     	str	x0, [sp, #0x68]
100966bd8:     	cbz	x0, 0x100966ee8 <_impl_backend$services$custom_provider_documentation_transport$$$function__4__fetch_apifox_detail_documents+0x13e4>
100966bdc:     	sub	x1, x29, #0xc0
100966be0:     	mov	x0, x22
100966be4:     	mov	x2, x20
100966be8:     	mov	w3, #0x1                ; =1
100966bec:     	bl	0x1009639d4 <_UNPACK_NEXT>
100966bf0:     	str	x0, [sp, #0x70]
100966bf4:     	cbz	x0, 0x100966ee8 <_impl_backend$services$custom_provider_documentation_transport$$$function__4__fetch_apifox_detail_documents+0x13e4>
100966bf8:     	sub	x1, x29, #0xc0
100966bfc:     	mov	x0, x22
100966c00:     	mov	x2, x20
100966c04:     	bl	0x100963a3c <_UNPACK_ITERATOR_CHECK>
100966c08:     	tbz	w0, #0x0, 0x100966eec <_impl_backend$services$custom_provider_documentation_transport$$$function__4__fetch_apifox_detail_documents+0x13e8>
100966c0c:     	ldr	x8, [x20]
100966c10:     	subs	x8, x8, #0x1
100966c14:     	str	x8, [x20]
100966c18:     	b.ne	0x100966c2c <_impl_backend$services$custom_provider_documentation_transport$$$function__4__fetch_apifox_detail_documents+0x1128>
100966c1c:     	ldr	x8, [x20, #0x8]
100966c20:     	ldr	x8, [x8, #0x30]
100966c24:     	mov	x0, x20
100966c28:     	blr	x8
100966c2c:     	ldp	x0, x20, [sp, #0x60]
100966c30:     	ldr	x8, [x20]
100966c34:     	add	x8, x8, #0x1
100966c38:     	str	x8, [x20]
100966c3c:     	cbz	x0, 0x100966c5c <_impl_backend$services$custom_provider_documentation_transport$$$function__4__fetch_apifox_detail_documents+0x1158>
100966c40:     	ldr	x8, [x0]
100966c44:     	subs	x8, x8, #0x1
100966c48:     	str	x8, [x0]
100966c4c:     	b.ne	0x100966c5c <_impl_backend$services$custom_provider_documentation_transport$$$function__4__fetch_apifox_detail_documents+0x1158>
100966c50:     	ldr	x8, [x0, #0x8]
100966c54:     	ldr	x8, [x8, #0x30]
100966c58:     	blr	x8
100966c5c:     	ldr	x8, [x20]
100966c60:     	subs	x8, x8, #0x1
100966c64:     	str	x8, [x20]
100966c68:     	ldr	x20, [sp, #0x58]
100966c6c:     	b.ne	0x100966c80 <_impl_backend$services$custom_provider_documentation_transport$$$function__4__fetch_apifox_detail_documents+0x117c>
100966c70:     	ldr	x0, [sp, #0x68]
100966c74:     	ldr	x8, [x0, #0x8]
100966c78:     	ldr	x8, [x8, #0x30]
100966c7c:     	blr	x8
100966c80:     	ldr	x9, [sp, #0x70]
100966c84:     	ldr	x8, [x9]
100966c88:     	add	x8, x8, #0x1
100966c8c:     	str	x8, [x9]
100966c90:     	cbz	x20, 0x100966cb8 <_impl_backend$services$custom_provider_documentation_transport$$$function__4__fetch_apifox_detail_documents+0x11b4>
100966c94:     	ldr	x8, [x20]
100966c98:     	subs	x8, x8, #0x1
100966c9c:     	str	x8, [x20]
100966ca0:     	b.ne	0x100966cb8 <_impl_backend$services$custom_provider_documentation_transport$$$function__4__fetch_apifox_detail_documents+0x11b4>
100966ca4:     	ldr	x8, [x20, #0x8]
100966ca8:     	ldr	x8, [x8, #0x30]
100966cac:     	mov	x0, x20
100966cb0:     	blr	x8
100966cb4:     	ldr	x9, [sp, #0x70]
100966cb8:     	ldr	x8, [x9]
100966cbc:     	subs	x8, x8, #0x1
100966cc0:     	str	x8, [x9]
100966cc4:     	b.ne	0x100966cd8 <_impl_backend$services$custom_provider_documentation_transport$$$function__4__fetch_apifox_detail_documents+0x11d4>
100966cc8:     	ldr	x0, [sp, #0x70]
100966ccc:     	ldr	x8, [x0, #0x8]
100966cd0:     	ldr	x8, [x8, #0x30]
100966cd4:     	blr	x8
100966cd8:     	adrp	x8, 0x10260b000 <__MergedGlobals.147+0xe18>
100966cdc:     	ldr	x2, [x8, #0xb50]
100966ce0:     	mov	x0, x22
100966ce4:     	ldr	x1, [sp, #0x88]
100966ce8:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
100966cec:     	cbz	x0, 0x100966f88 <_impl_backend$services$custom_provider_documentation_transport$$$function__4__fetch_apifox_detail_documents+0x1484>
100966cf0:     	mov	x20, x0
100966cf4:     	str	x28, [sp, #0x48]
100966cf8:     	cbz	x26, 0x100966fec <_impl_backend$services$custom_provider_documentation_transport$$$function__4__fetch_apifox_detail_documents+0x14e8>
100966cfc:     	adrp	x8, 0x10260b000 <__MergedGlobals.147+0xe18>
100966d00:     	ldr	x2, [x8, #0xb60]
100966d04:     	mov	x0, x22
100966d08:     	mov	x1, x26
100966d0c:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
100966d10:     	cbz	x0, 0x100967060 <_impl_backend$services$custom_provider_documentation_transport$$$function__4__fetch_apifox_detail_documents+0x155c>
100966d14:     	mov	x28, x0
100966d18:     	adrp	x8, 0x10260b000 <__MergedGlobals.147+0xe18>
100966d1c:     	ldr	x2, [x8, #0xb68]
100966d20:     	mov	x0, x22
100966d24:     	mov	x1, x26
100966d28:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
100966d2c:     	cbz	x0, 0x100967098 <_impl_backend$services$custom_provider_documentation_transport$$$function__4__fetch_apifox_detail_documents+0x1594>
100966d30:     	mov	x27, x0
100966d34:     	mov	w8, #0x61               ; =97
100966d38:     	str	w8, [x24, #0x28]
100966d3c:     	ldr	x8, [sp, #0x70]
100966d40:     	stp	x28, x8, [x29, #-0x80]
100966d44:     	stur	x0, [x29, #-0x70]
100966d48:     	sub	x2, x29, #0x80
100966d4c:     	mov	x0, x22
100966d50:     	mov	x1, x20
100966d54:     	bl	0x10256b2c0 <_CALL_FUNCTION_WITH_ARGS3>
100966d58:     	mov	x25, x0
100966d5c:     	ldr	x8, [x20]
100966d60:     	subs	x8, x8, #0x1
100966d64:     	str	x8, [x20]
100966d68:     	b.eq	0x100966d9c <_impl_backend$services$custom_provider_documentation_transport$$$function__4__fetch_apifox_detail_documents+0x1298>
100966d6c:     	ldr	x8, [x28]
100966d70:     	subs	x8, x8, #0x1
100966d74:     	str	x8, [x28]
100966d78:     	b.eq	0x100966dbc <_impl_backend$services$custom_provider_documentation_transport$$$function__4__fetch_apifox_detail_documents+0x12b8>
100966d7c:     	ldr	x8, [x27]
100966d80:     	subs	x8, x8, #0x1
100966d84:     	str	x8, [x27]
100966d88:     	ldr	x20, [sp, #0x68]
100966d8c:     	b.eq	0x100966de0 <_impl_backend$services$custom_provider_documentation_transport$$$function__4__fetch_apifox_detail_documents+0x12dc>
100966d90:     	ldp	x28, x27, [sp, #0x48]
100966d94:     	cbnz	x25, 0x100966df8 <_impl_backend$services$custom_provider_documentation_transport$$$function__4__fetch_apifox_detail_documents+0x12f4>
100966d98:     	b	0x100967108 <_impl_backend$services$custom_provider_documentation_transport$$$function__4__fetch_apifox_detail_documents+0x1604>
100966d9c:     	ldr	x8, [x20, #0x8]
100966da0:     	ldr	x8, [x8, #0x30]
100966da4:     	mov	x0, x20
100966da8:     	blr	x8
100966dac:     	ldr	x8, [x28]
100966db0:     	subs	x8, x8, #0x1
100966db4:     	str	x8, [x28]
100966db8:     	b.ne	0x100966d7c <_impl_backend$services$custom_provider_documentation_transport$$$function__4__fetch_apifox_detail_documents+0x1278>
100966dbc:     	ldr	x8, [x28, #0x8]
100966dc0:     	ldr	x8, [x8, #0x30]
100966dc4:     	mov	x0, x28
100966dc8:     	blr	x8
100966dcc:     	ldr	x8, [x27]
100966dd0:     	subs	x8, x8, #0x1
100966dd4:     	str	x8, [x27]
100966dd8:     	ldr	x20, [sp, #0x68]
100966ddc:     	b.ne	0x100966d90 <_impl_backend$services$custom_provider_documentation_transport$$$function__4__fetch_apifox_detail_documents+0x128c>
100966de0:     	ldr	x8, [x27, #0x8]
100966de4:     	ldr	x8, [x8, #0x30]
100966de8:     	mov	x0, x27
100966dec:     	blr	x8
100966df0:     	ldp	x28, x27, [sp, #0x48]
100966df4:     	cbz	x25, 0x100967108 <_impl_backend$services$custom_provider_documentation_transport$$$function__4__fetch_apifox_detail_documents+0x1604>
100966df8:     	ldr	x0, [sp, #0x78]
100966dfc:     	mov	x1, x25
100966e00:     	mov	x2, x20
100966e04:     	bl	0x102592904 <dyld_stub_binder+0x102592904>
100966e08:     	ldr	x8, [x25]
100966e0c:     	subs	x8, x8, #0x1
100966e10:     	str	x8, [x25]
100966e14:     	b.ne	0x100966e30 <_impl_backend$services$custom_provider_documentation_transport$$$function__4__fetch_apifox_detail_documents+0x132c>
100966e18:     	ldr	x8, [x25, #0x8]
100966e1c:     	ldr	x8, [x8, #0x30]
100966e20:     	mov	x20, x0
100966e24:     	mov	x0, x25
100966e28:     	blr	x8
100966e2c:     	mov	x0, x20
100966e30:     	cbnz	w0, 0x100966f88 <_impl_backend$services$custom_provider_documentation_transport$$$function__4__fetch_apifox_detail_documents+0x1484>
100966e34:     	mov	x0, x22
100966e38:     	bl	0x100967d38 <_CONSIDER_THREADING>
100966e3c:     	mov	x20, x28
100966e40:     	ldp	x9, x10, [sp, #0x68]
100966e44:     	stp	x10, x9, [sp, #0x58]
100966e48:     	tbnz	w0, #0x0, 0x100966b70 <_impl_backend$services$custom_provider_documentation_transport$$$function__4__fetch_apifox_detail_documents+0x106c>
100966e4c:     	ldr	q0, [x22, #0x60]
100966e50:     	stur	q0, [x29, #-0xc0]
100966e54:     	ldr	x8, [x22, #0x70]
100966e58:     	stur	x8, [x29, #-0xb0]
100966e5c:     	stp	xzr, xzr, [x22, #0x68]
100966e60:     	str	xzr, [x22, #0x60]
100966e64:     	mov	x20, x10
100966e68:     	str	x9, [sp, #0x60]
100966e6c:     	b	0x10096712c <_impl_backend$services$custom_provider_documentation_transport$$$function__4__fetch_apifox_detail_documents+0x1628>
100966e70:     	sub	x3, x29, #0x80
100966e74:     	mov	x0, x23
100966e78:     	mov	x1, x20
100966e7c:     	bl	0x10256bc04 <_Nuitka_PyDictLookup>
100966e80:     	ldur	x8, [x29, #-0x80]
100966e84:     	cbnz	x8, 0x100965c88 <_impl_backend$services$custom_provider_documentation_transport$$$function__4__fetch_apifox_detail_documents+0x184>
100966e88:     	bl	0x1024a7724 <_impl_backend$services$custom_provider_documentation_transport$$$function__4__fetch_apifox_detail_documents.cold.2>
100966e8c:     	adrp	x8, 0x10260b000 <__MergedGlobals.147+0xe18>
100966e90:     	ldr	x1, [x8, #0xb30]
100966e94:     	bl	0x10095fff8 <_GET_STRING_DICT_VALUE>
100966e98:     	mov	x1, x0
100966e9c:     	b	0x100966ec8 <_impl_backend$services$custom_provider_documentation_transport$$$function__4__fetch_apifox_detail_documents+0x13c4>
100966ea0:     	adrp	x26, 0x10260b000 <__MergedGlobals.147+0xe18>
100966ea4:     	add	x26, x26, #0x920
100966ea8:     	ldr	x1, [x26, #0x210]
100966eac:     	ldr	x2, [x1, #0x18]
100966eb0:     	mov	x0, x20
100966eb4:     	bl	0x10240ecb4 <_Nuitka_Py_unicodekeys_lookup_unicode>
100966eb8:     	str	x0, [x26]
100966ebc:     	tbnz	x0, #0x3f, 0x100966ecc <_impl_backend$services$custom_provider_documentation_transport$$$function__4__fetch_apifox_detail_documents+0x13c8>
100966ec0:     	add	x8, x25, x0, lsl #4
100966ec4:     	ldr	x1, [x8, #0x8]
100966ec8:     	cbnz	x1, 0x10096626c <_impl_backend$services$custom_provider_documentation_transport$$$function__4__fetch_apifox_detail_documents+0x768>
100966ecc:     	sub	x1, x29, #0xc0
100966ed0:     	sub	x2, x29, #0x80
100966ed4:     	mov	x0, x22
100966ed8:     	bl	0x1024a7678 <_impl_backend$services$custom_provider_documentation_transport$$$function__4__fetch_apifox_detail_documents.cold.1>
100966edc:     	tbnz	w0, #0x0, 0x1009663a8 <_impl_backend$services$custom_provider_documentation_transport$$$function__4__fetch_apifox_detail_documents+0x8a4>
100966ee0:     	ldur	x1, [x29, #-0x80]
100966ee4:     	b	0x10096626c <_impl_backend$services$custom_provider_documentation_transport$$$function__4__fetch_apifox_detail_documents+0x768>
100966ee8:     	str	xzr, [sp, #0x70]
100966eec:     	ldur	q0, [x29, #-0xc0]
100966ef0:     	stur	q0, [x29, #-0x80]
100966ef4:     	ldur	x8, [x29, #-0xb0]
100966ef8:     	stur	x8, [x29, #-0x70]
100966efc:     	stp	xzr, xzr, [x29, #-0xb8]
100966f00:     	stur	xzr, [x29, #-0xc0]
100966f04:     	ldr	x8, [x20]
100966f08:     	subs	x8, x8, #0x1
100966f0c:     	str	x8, [x20]
100966f10:     	b.ne	0x100966f24 <_impl_backend$services$custom_provider_documentation_transport$$$function__4__fetch_apifox_detail_documents+0x1420>
100966f14:     	ldr	x8, [x20, #0x8]
100966f18:     	ldr	x8, [x8, #0x30]
100966f1c:     	mov	x0, x20
100966f20:     	blr	x8
100966f24:     	ldur	q0, [x29, #-0x80]
100966f28:     	stur	q0, [x29, #-0xe0]
100966f2c:     	ldur	x8, [x29, #-0x70]
100966f30:     	stur	x8, [x29, #-0xd0]
100966f34:     	stp	xzr, xzr, [x29, #-0xb8]
100966f38:     	stur	xzr, [x29, #-0xc0]
100966f3c:     	ldr	x0, [sp, #0x68]
100966f40:     	cbz	x0, 0x100966f60 <_impl_backend$services$custom_provider_documentation_transport$$$function__4__fetch_apifox_detail_documents+0x145c>
100966f44:     	ldr	x8, [x0]
100966f48:     	subs	x8, x8, #0x1
100966f4c:     	str	x8, [x0]
100966f50:     	b.ne	0x100966f60 <_impl_backend$services$custom_provider_documentation_transport$$$function__4__fetch_apifox_detail_documents+0x145c>
100966f54:     	ldr	x8, [x0, #0x8]
100966f58:     	ldr	x8, [x8, #0x30]
100966f5c:     	blr	x8
100966f60:     	ldr	x0, [sp, #0x70]
100966f64:     	cbz	x0, 0x100966fcc <_impl_backend$services$custom_provider_documentation_transport$$$function__4__fetch_apifox_detail_documents+0x14c8>
100966f68:     	ldr	x8, [x0]
100966f6c:     	subs	x8, x8, #0x1
100966f70:     	str	x8, [x0]
100966f74:     	b.ne	0x100966fcc <_impl_backend$services$custom_provider_documentation_transport$$$function__4__fetch_apifox_detail_documents+0x14c8>
100966f78:     	ldr	x8, [x0, #0x8]
100966f7c:     	ldr	x8, [x8, #0x30]
100966f80:     	blr	x8
100966f84:     	b	0x100966fcc <_impl_backend$services$custom_provider_documentation_transport$$$function__4__fetch_apifox_detail_documents+0x14c8>
100966f88:     	ldr	q0, [x22, #0x60]
100966f8c:     	stur	q0, [x29, #-0xc0]
100966f90:     	ldr	x8, [x22, #0x70]
100966f94:     	stur	x8, [x29, #-0xb0]
100966f98:     	stp	xzr, xzr, [x22, #0x68]
100966f9c:     	str	xzr, [x22, #0x60]
100966fa0:     	ldp	x8, x20, [sp, #0x68]
100966fa4:     	b	0x100967128 <_impl_backend$services$custom_provider_documentation_transport$$$function__4__fetch_apifox_detail_documents+0x1624>
100966fa8:     	ldr	q0, [x22, #0x60]
100966fac:     	stur	q0, [x29, #-0xc0]
100966fb0:     	ldr	x8, [x22, #0x70]
100966fb4:     	stur	x8, [x29, #-0xb0]
100966fb8:     	stp	xzr, xzr, [x22, #0x68]
100966fbc:     	str	xzr, [x22, #0x60]
100966fc0:     	stur	x8, [x29, #-0xd0]
100966fc4:     	ldur	q0, [x29, #-0xc0]
100966fc8:     	stur	q0, [x29, #-0xe0]
100966fcc:     	ldur	q0, [x29, #-0xe0]
100966fd0:     	stur	q0, [x29, #-0xc0]
100966fd4:     	ldur	x8, [x29, #-0xd0]
100966fd8:     	stur	x8, [x29, #-0xb0]
100966fdc:     	ldr	x26, [sp, #0x90]
100966fe0:     	ldr	x0, [sp, #0x78]
100966fe4:     	ldp	x27, x20, [sp, #0x50]
100966fe8:     	b	0x1009671c0 <_impl_backend$services$custom_provider_documentation_transport$$$function__4__fetch_apifox_detail_documents+0x16bc>
100966fec:     	ldr	x8, [x20]
100966ff0:     	subs	x8, x8, #0x1
100966ff4:     	str	x8, [x20]
100966ff8:     	b.ne	0x10096700c <_impl_backend$services$custom_provider_documentation_transport$$$function__4__fetch_apifox_detail_documents+0x1508>
100966ffc:     	ldr	x8, [x20, #0x8]
100967000:     	ldr	x8, [x8, #0x30]
100967004:     	mov	x0, x20
100967008:     	blr	x8
10096700c:     	adrp	x8, 0x10260b000 <__MergedGlobals.147+0xe18>
100967010:     	ldr	x2, [x8, #0xb58]
100967014:     	sub	x1, x29, #0xc0
100967018:     	mov	x0, x22
10096701c:     	bl	0x10240f380 <_FORMAT_UNBOUND_CLOSURE_ERROR>
100967020:     	ldur	x8, [x29, #-0xc0]
100967024:     	adrp	x9, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100967028:     	ldr	x9, [x9, #0x388]
10096702c:     	cmp	x8, x9
100967030:     	b.eq	0x100967050 <_impl_backend$services$custom_provider_documentation_transport$$$function__4__fetch_apifox_detail_documents+0x154c>
100967034:     	cbz	x8, 0x100967050 <_impl_backend$services$custom_provider_documentation_transport$$$function__4__fetch_apifox_detail_documents+0x154c>
100967038:     	sub	x8, x29, #0xc0
10096703c:     	sub	x1, x29, #0xc0
100967040:     	orr	x2, x8, #0x8
100967044:     	add	x3, x8, #0x10
100967048:     	mov	x0, x22
10096704c:     	bl	0x10240f500 <_Nuitka_Err_NormalizeException>
100967050:     	ldur	x1, [x29, #-0xb8]
100967054:     	ldr	x0, [x22, #0x140]
100967058:     	bl	0x100964240 <_CHAIN_EXCEPTION>
10096705c:     	b	0x1009670f0 <_impl_backend$services$custom_provider_documentation_transport$$$function__4__fetch_apifox_detail_documents+0x15ec>
100967060:     	ldr	q0, [x22, #0x60]
100967064:     	stur	q0, [x29, #-0xc0]
100967068:     	ldr	x8, [x22, #0x70]
10096706c:     	stur	x8, [x29, #-0xb0]
100967070:     	stp	xzr, xzr, [x22, #0x68]
100967074:     	str	xzr, [x22, #0x60]
100967078:     	ldr	x8, [x20]
10096707c:     	subs	x8, x8, #0x1
100967080:     	str	x8, [x20]
100967084:     	b.ne	0x1009670f0 <_impl_backend$services$custom_provider_documentation_transport$$$function__4__fetch_apifox_detail_documents+0x15ec>
100967088:     	ldr	x8, [x20, #0x8]
10096708c:     	ldr	x8, [x8, #0x30]
100967090:     	mov	x0, x20
100967094:     	b	0x1009670ec <_impl_backend$services$custom_provider_documentation_transport$$$function__4__fetch_apifox_detail_documents+0x15e8>
100967098:     	ldr	q0, [x22, #0x60]
10096709c:     	stur	q0, [x29, #-0xc0]
1009670a0:     	ldr	x8, [x22, #0x70]
1009670a4:     	stur	x8, [x29, #-0xb0]
1009670a8:     	stp	xzr, xzr, [x22, #0x68]
1009670ac:     	str	xzr, [x22, #0x60]
1009670b0:     	ldr	x8, [x20]
1009670b4:     	subs	x8, x8, #0x1
1009670b8:     	str	x8, [x20]
1009670bc:     	b.ne	0x1009670d0 <_impl_backend$services$custom_provider_documentation_transport$$$function__4__fetch_apifox_detail_documents+0x15cc>
1009670c0:     	ldr	x8, [x20, #0x8]
1009670c4:     	ldr	x8, [x8, #0x30]
1009670c8:     	mov	x0, x20
1009670cc:     	blr	x8
1009670d0:     	ldr	x8, [x28]
1009670d4:     	subs	x8, x8, #0x1
1009670d8:     	str	x8, [x28]
1009670dc:     	b.ne	0x1009670f0 <_impl_backend$services$custom_provider_documentation_transport$$$function__4__fetch_apifox_detail_documents+0x15ec>
1009670e0:     	ldr	x8, [x28, #0x8]
1009670e4:     	ldr	x8, [x8, #0x30]
1009670e8:     	mov	x0, x28
1009670ec:     	blr	x8
1009670f0:     	ldp	x8, x20, [sp, #0x68]
1009670f4:     	str	x8, [sp, #0x60]
1009670f8:     	ldr	x26, [sp, #0x90]
1009670fc:     	ldr	x0, [sp, #0x78]
100967100:     	ldp	x28, x27, [sp, #0x48]
100967104:     	b	0x1009671c0 <_impl_backend$services$custom_provider_documentation_transport$$$function__4__fetch_apifox_detail_documents+0x16bc>
100967108:     	ldr	q0, [x22, #0x60]
10096710c:     	stur	q0, [x29, #-0xc0]
100967110:     	ldr	x8, [x22, #0x70]
100967114:     	stur	x8, [x29, #-0xb0]
100967118:     	stp	xzr, xzr, [x22, #0x68]
10096711c:     	str	xzr, [x22, #0x60]
100967120:     	mov	x8, x20
100967124:     	ldr	x20, [sp, #0x70]
100967128:     	str	x8, [sp, #0x60]
10096712c:     	ldr	x0, [sp, #0x78]
100967130:     	b	0x1009671c0 <_impl_backend$services$custom_provider_documentation_transport$$$function__4__fetch_apifox_detail_documents+0x16bc>
100967134:     	mov	w20, #0x5f              ; =95
100967138:     	ldur	x8, [x29, #-0xb0]
10096713c:     	cbnz	x8, 0x100966804 <_impl_backend$services$custom_provider_documentation_transport$$$function__4__fetch_apifox_detail_documents+0xd00>
100967140:     	b	0x100966818 <_impl_backend$services$custom_provider_documentation_transport$$$function__4__fetch_apifox_detail_documents+0xd14>
100967144:     	bl	0x1025930f0 <dyld_stub_binder+0x1025930f0>
100967148:     	adrp	x0, 0x102599000 <dyld_stub_binder+0x102599000>
10096714c:     	add	x0, x0, #0x9c7
100967150:     	mov	x1, x27
100967154:     	bl	0x102406f00 <_SET_CURRENT_EXCEPTION_TYPE_COMPLAINT>
100967158:     	mov	x0, x22
10096715c:     	bl	0x100967c20 <_CHECK_AND_CLEAR_STOP_ITERATION_OCCURRED>
100967160:     	tbz	w0, #0x0, 0x10096719c <_impl_backend$services$custom_provider_documentation_transport$$$function__4__fetch_apifox_detail_documents+0x1698>
100967164:     	ldr	x9, [sp, #0x78]
100967168:     	ldr	x8, [x9]
10096716c:     	add	x8, x8, #0x1
100967170:     	str	x8, [x9]
100967174:     	ldr	x8, [x27]
100967178:     	subs	x8, x8, #0x1
10096717c:     	str	x8, [x27]
100967180:     	b.eq	0x1009672b8 <_impl_backend$services$custom_provider_documentation_transport$$$function__4__fetch_apifox_detail_documents+0x17b4>
100967184:     	ldr	x8, [x9]
100967188:     	subs	x8, x8, #0x1
10096718c:     	str	x8, [x9]
100967190:     	b.eq	0x1009672dc <_impl_backend$services$custom_provider_documentation_transport$$$function__4__fetch_apifox_detail_documents+0x17d8>
100967194:     	cbnz	x20, 0x1009672f0 <_impl_backend$services$custom_provider_documentation_transport$$$function__4__fetch_apifox_detail_documents+0x17ec>
100967198:     	b	0x100967310 <_impl_backend$services$custom_provider_documentation_transport$$$function__4__fetch_apifox_detail_documents+0x180c>
10096719c:     	ldr	q0, [x22, #0x60]
1009671a0:     	stur	q0, [x29, #-0xc0]
1009671a4:     	ldr	x8, [x22, #0x70]
1009671a8:     	stur	x8, [x29, #-0xb0]
1009671ac:     	stp	xzr, xzr, [x22, #0x68]
1009671b0:     	str	xzr, [x22, #0x60]
1009671b4:     	mov	x28, x20
1009671b8:     	ldr	x0, [sp, #0x78]
1009671bc:     	ldr	x20, [sp, #0x58]
1009671c0:     	ldur	q0, [x29, #-0xc0]
1009671c4:     	stur	q0, [x29, #-0x100]
1009671c8:     	ldur	x8, [x29, #-0xb0]
1009671cc:     	stur	x8, [x29, #-0xf0]
1009671d0:     	stp	xzr, xzr, [x29, #-0xb8]
1009671d4:     	stur	xzr, [x29, #-0xc0]
1009671d8:     	ldr	x8, [x27]
1009671dc:     	subs	x8, x8, #0x1
1009671e0:     	str	x8, [x27]
1009671e4:     	b.eq	0x100967200 <_impl_backend$services$custom_provider_documentation_transport$$$function__4__fetch_apifox_detail_documents+0x16fc>
1009671e8:     	ldr	x8, [x0]
1009671ec:     	subs	x8, x8, #0x1
1009671f0:     	str	x8, [x0]
1009671f4:     	b.eq	0x100967224 <_impl_backend$services$custom_provider_documentation_transport$$$function__4__fetch_apifox_detail_documents+0x1720>
1009671f8:     	cbnz	x28, 0x100967234 <_impl_backend$services$custom_provider_documentation_transport$$$function__4__fetch_apifox_detail_documents+0x1730>
1009671fc:     	b	0x100967254 <_impl_backend$services$custom_provider_documentation_transport$$$function__4__fetch_apifox_detail_documents+0x1750>
100967200:     	ldr	x8, [x27, #0x8]
100967204:     	ldr	x8, [x8, #0x30]
100967208:     	mov	x0, x27
10096720c:     	blr	x8
100967210:     	ldr	x0, [sp, #0x78]
100967214:     	ldr	x8, [x0]
100967218:     	subs	x8, x8, #0x1
10096721c:     	str	x8, [x0]
100967220:     	b.ne	0x1009671f8 <_impl_backend$services$custom_provider_documentation_transport$$$function__4__fetch_apifox_detail_documents+0x16f4>
100967224:     	ldr	x8, [x0, #0x8]
100967228:     	ldr	x8, [x8, #0x30]
10096722c:     	blr	x8
100967230:     	cbz	x28, 0x100967254 <_impl_backend$services$custom_provider_documentation_transport$$$function__4__fetch_apifox_detail_documents+0x1750>
100967234:     	ldr	x8, [x28]
100967238:     	subs	x8, x8, #0x1
10096723c:     	str	x8, [x28]
100967240:     	b.ne	0x100967254 <_impl_backend$services$custom_provider_documentation_transport$$$function__4__fetch_apifox_detail_documents+0x1750>
100967244:     	ldr	x8, [x28, #0x8]
100967248:     	ldr	x8, [x8, #0x30]
10096724c:     	mov	x0, x28
100967250:     	blr	x8
100967254:     	ldur	q0, [x29, #-0x100]
100967258:     	str	q0, [sp, #0x120]
10096725c:     	ldur	x8, [x29, #-0xf0]
100967260:     	str	x8, [sp, #0x130]
100967264:     	stp	xzr, xzr, [x29, #-0xb8]
100967268:     	stur	xzr, [x29, #-0xc0]
10096726c:     	ldr	x0, [sp, #0x60]
100967270:     	cbz	x0, 0x100967290 <_impl_backend$services$custom_provider_documentation_transport$$$function__4__fetch_apifox_detail_documents+0x178c>
100967274:     	ldr	x8, [x0]
100967278:     	subs	x8, x8, #0x1
10096727c:     	str	x8, [x0]
100967280:     	b.ne	0x100967290 <_impl_backend$services$custom_provider_documentation_transport$$$function__4__fetch_apifox_detail_documents+0x178c>
100967284:     	ldr	x8, [x0, #0x8]
100967288:     	ldr	x8, [x8, #0x30]
10096728c:     	blr	x8
100967290:     	cbz	x20, 0x100966668 <_impl_backend$services$custom_provider_documentation_transport$$$function__4__fetch_apifox_detail_documents+0xb64>
100967294:     	ldr	x8, [x20]
100967298:     	subs	x8, x8, #0x1
10096729c:     	str	x8, [x20]
1009672a0:     	b.ne	0x100966668 <_impl_backend$services$custom_provider_documentation_transport$$$function__4__fetch_apifox_detail_documents+0xb64>
1009672a4:     	ldr	x8, [x20, #0x8]
1009672a8:     	ldr	x8, [x8, #0x30]
1009672ac:     	mov	x0, x20
1009672b0:     	blr	x8
1009672b4:     	b	0x100966668 <_impl_backend$services$custom_provider_documentation_transport$$$function__4__fetch_apifox_detail_documents+0xb64>
1009672b8:     	ldr	x8, [x27, #0x8]
1009672bc:     	ldr	x8, [x8, #0x30]
1009672c0:     	mov	x0, x27
1009672c4:     	blr	x8
1009672c8:     	ldr	x9, [sp, #0x78]
1009672cc:     	ldr	x8, [x9]
1009672d0:     	subs	x8, x8, #0x1
1009672d4:     	str	x8, [x9]
1009672d8:     	b.ne	0x100967194 <_impl_backend$services$custom_provider_documentation_transport$$$function__4__fetch_apifox_detail_documents+0x1690>
1009672dc:     	ldr	x8, [x9, #0x8]
1009672e0:     	ldr	x8, [x8, #0x30]
1009672e4:     	ldr	x0, [sp, #0x78]
1009672e8:     	blr	x8
1009672ec:     	cbz	x20, 0x100967310 <_impl_backend$services$custom_provider_documentation_transport$$$function__4__fetch_apifox_detail_documents+0x180c>
1009672f0:     	ldr	x8, [x20]
1009672f4:     	subs	x8, x8, #0x1
1009672f8:     	str	x8, [x20]
1009672fc:     	b.ne	0x100967310 <_impl_backend$services$custom_provider_documentation_transport$$$function__4__fetch_apifox_detail_documents+0x180c>
100967300:     	ldr	x8, [x20, #0x8]
100967304:     	ldr	x8, [x8, #0x30]
100967308:     	mov	x0, x20
10096730c:     	blr	x8
100967310:     	ldr	x0, [sp, #0x60]
100967314:     	cbz	x0, 0x100967334 <_impl_backend$services$custom_provider_documentation_transport$$$function__4__fetch_apifox_detail_documents+0x1830>
100967318:     	ldr	x8, [x0]
10096731c:     	subs	x8, x8, #0x1
100967320:     	str	x8, [x0]
100967324:     	b.ne	0x100967334 <_impl_backend$services$custom_provider_documentation_transport$$$function__4__fetch_apifox_detail_documents+0x1830>
100967328:     	ldr	x8, [x0, #0x8]
10096732c:     	ldr	x8, [x8, #0x30]
100967330:     	blr	x8
100967334:     	ldr	x0, [sp, #0x58]
100967338:     	cbz	x0, 0x100967358 <_impl_backend$services$custom_provider_documentation_transport$$$function__4__fetch_apifox_detail_documents+0x1854>
10096733c:     	ldr	x8, [x0]
100967340:     	subs	x8, x8, #0x1
100967344:     	str	x8, [x0]
100967348:     	b.ne	0x100967358 <_impl_backend$services$custom_provider_documentation_transport$$$function__4__fetch_apifox_detail_documents+0x1854>
10096734c:     	ldr	x8, [x0, #0x8]
100967350:     	ldr	x8, [x8, #0x30]
100967354:     	blr	x8
100967358:     	bl	0x100967dd4 <_module_var_accessor_backend$services$custom_provider_documentation_transport$as_completed>
10096735c:     	cbz	x0, 0x100967ab0 <_impl_backend$services$custom_provider_documentation_transport$$$function__4__fetch_apifox_detail_documents+0x1fac>
100967360:     	mov	x1, x0
100967364:     	mov	w8, #0x68               ; =104
100967368:     	str	w8, [x24, #0x28]
10096736c:     	mov	x0, x22
100967370:     	ldr	x2, [sp, #0x78]
100967374:     	bl	0x10256a528 <_CALL_FUNCTION_WITH_SINGLE_ARG>
100967378:     	cbnz	x0, 0x1009673a8 <_impl_backend$services$custom_provider_documentation_transport$$$function__4__fetch_apifox_detail_documents+0x18a4>
10096737c:     	mov	x27, #0x0               ; =0
100967380:     	mov	x28, #0x0               ; =0
100967384:     	ldr	q0, [x22, #0x60]
100967388:     	stur	q0, [x29, #-0xc0]
10096738c:     	ldr	x8, [x22, #0x70]
100967390:     	stur	x8, [x29, #-0xb0]
100967394:     	stp	xzr, xzr, [x22, #0x68]
100967398:     	str	xzr, [x22, #0x60]
10096739c:     	mov	w1, #0x68               ; =104
1009673a0:     	ldr	x9, [sp, #0x78]
1009673a4:     	b	0x100966688 <_impl_backend$services$custom_provider_documentation_transport$$$function__4__fetch_apifox_detail_documents+0xb84>
1009673a8:     	str	x23, [sp, #0x58]
1009673ac:     	mov	x20, x0
1009673b0:     	bl	0x1024a7174 <_MAKE_ITERATOR>
1009673b4:     	str	x0, [sp, #0x68]
1009673b8:     	ldr	x8, [x20]
1009673bc:     	subs	x8, x8, #0x1
1009673c0:     	str	x8, [x20]
1009673c4:     	b.ne	0x1009673d8 <_impl_backend$services$custom_provider_documentation_transport$$$function__4__fetch_apifox_detail_documents+0x18d4>
1009673c8:     	mov	x0, x20
1009673cc:     	ldr	x8, [x20, #0x8]
1009673d0:     	ldr	x8, [x8, #0x30]
1009673d4:     	blr	x8
1009673d8:     	ldr	x8, [sp, #0x68]
1009673dc:     	cbz	x8, 0x100967864 <_impl_backend$services$custom_provider_documentation_transport$$$function__4__fetch_apifox_detail_documents+0x1d60>
1009673e0:     	str	xzr, [sp, #0x70]
1009673e4:     	mov	x23, #0x0               ; =0
1009673e8:     	b	0x1009673f8 <_impl_backend$services$custom_provider_documentation_transport$$$function__4__fetch_apifox_detail_documents+0x18f4>
1009673ec:     	mov	x0, x22
1009673f0:     	bl	0x100967d38 <_CONSIDER_THREADING>
1009673f4:     	tbz	w0, #0x0, 0x100967998 <_impl_backend$services$custom_provider_documentation_transport$$$function__4__fetch_apifox_detail_documents+0x1e94>
1009673f8:     	mov	x28, x23
1009673fc:     	ldp	x8, x27, [sp, #0x68]
100967400:     	ldr	x8, [x8, #0x8]
100967404:     	ldr	x8, [x8, #0xe0]
100967408:     	cbz	x8, 0x100967ad0 <_impl_backend$services$custom_provider_documentation_transport$$$function__4__fetch_apifox_detail_documents+0x1fcc>
10096740c:     	ldr	x0, [sp, #0x68]
100967410:     	blr	x8
100967414:     	cbz	x0, 0x100967ae0 <_impl_backend$services$custom_provider_documentation_transport$$$function__4__fetch_apifox_detail_documents+0x1fdc>
100967418:     	mov	x23, x0
10096741c:     	cbz	x28, 0x100967470 <_impl_backend$services$custom_provider_documentation_transport$$$function__4__fetch_apifox_detail_documents+0x196c>
100967420:     	ldr	x8, [x28]
100967424:     	subs	x8, x8, #0x1
100967428:     	str	x8, [x28]
10096742c:     	b.ne	0x100967440 <_impl_backend$services$custom_provider_documentation_transport$$$function__4__fetch_apifox_detail_documents+0x193c>
100967430:     	ldr	x8, [x28, #0x8]
100967434:     	ldr	x8, [x8, #0x30]
100967438:     	mov	x0, x28
10096743c:     	blr	x8
100967440:     	ldr	x8, [x23]
100967444:     	add	x8, x8, #0x1
100967448:     	str	x8, [x23]
10096744c:     	ldr	x8, [x28]
100967450:     	subs	x8, x8, #0x1
100967454:     	str	x8, [x28]
100967458:     	b.ne	0x10096747c <_impl_backend$services$custom_provider_documentation_transport$$$function__4__fetch_apifox_detail_documents+0x1978>
10096745c:     	ldr	x8, [x28, #0x8]
100967460:     	ldr	x8, [x8, #0x30]
100967464:     	mov	x0, x28
100967468:     	blr	x8
10096746c:     	b	0x10096747c <_impl_backend$services$custom_provider_documentation_transport$$$function__4__fetch_apifox_detail_documents+0x1978>
100967470:     	ldr	x8, [x23]
100967474:     	add	x8, x8, #0x1
100967478:     	str	x8, [x23]
10096747c:     	mov	x0, x22
100967480:     	ldr	x1, [sp, #0x78]
100967484:     	mov	x2, x23
100967488:     	bl	0x10096589c <_LOOKUP_SUBSCRIPT>
10096748c:     	str	x0, [sp, #0x70]
100967490:     	cbz	x0, 0x1009678c8 <_impl_backend$services$custom_provider_documentation_transport$$$function__4__fetch_apifox_detail_documents+0x1dc4>
100967494:     	cbz	x27, 0x1009674b8 <_impl_backend$services$custom_provider_documentation_transport$$$function__4__fetch_apifox_detail_documents+0x19b4>
100967498:     	ldr	x8, [x27]
10096749c:     	subs	x8, x8, #0x1
1009674a0:     	str	x8, [x27]
1009674a4:     	b.ne	0x1009674b8 <_impl_backend$services$custom_provider_documentation_transport$$$function__4__fetch_apifox_detail_documents+0x19b4>
1009674a8:     	ldr	x8, [x27, #0x8]
1009674ac:     	ldr	x8, [x8, #0x30]
1009674b0:     	mov	x0, x27
1009674b4:     	blr	x8
1009674b8:     	ldr	x8, [sp, #0x90]
1009674bc:     	cbz	x8, 0x100967544 <_impl_backend$services$custom_provider_documentation_transport$$$function__4__fetch_apifox_detail_documents+0x1a40>
1009674c0:     	adrp	x8, 0x10260b000 <__MergedGlobals.147+0xe18>
1009674c4:     	ldr	x2, [x8, #0xb78]
1009674c8:     	mov	x0, x22
1009674cc:     	ldr	x1, [sp, #0x90]
1009674d0:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
1009674d4:     	cbz	x0, 0x100967638 <_impl_backend$services$custom_provider_documentation_transport$$$function__4__fetch_apifox_detail_documents+0x1b34>
1009674d8:     	mov	x27, x0
1009674dc:     	mov	w8, #0x6c               ; =108
1009674e0:     	str	w8, [x24, #0x28]
1009674e4:     	adrp	x8, 0x10260b000 <__MergedGlobals.147+0xe18>
1009674e8:     	ldr	x2, [x8, #0xb80]
1009674ec:     	mov	x0, x22
1009674f0:     	mov	x1, x23
1009674f4:     	bl	0x1025753f4 <_CALL_METHOD_NO_ARGS>
1009674f8:     	cbz	x0, 0x100967598 <_impl_backend$services$custom_provider_documentation_transport$$$function__4__fetch_apifox_detail_documents+0x1a94>
1009674fc:     	mov	x28, x0
100967500:     	mov	w8, #0x6b               ; =107
100967504:     	str	w8, [x24, #0x28]
100967508:     	mov	x0, x22
10096750c:     	mov	x1, x27
100967510:     	mov	x2, x28
100967514:     	bl	0x10256a528 <_CALL_FUNCTION_WITH_SINGLE_ARG>
100967518:     	mov	x20, x0
10096751c:     	ldr	x8, [x27]
100967520:     	subs	x8, x8, #0x1
100967524:     	str	x8, [x27]
100967528:     	b.eq	0x1009675c8 <_impl_backend$services$custom_provider_documentation_transport$$$function__4__fetch_apifox_detail_documents+0x1ac4>
10096752c:     	ldr	x8, [x28]
100967530:     	subs	x8, x8, #0x1
100967534:     	str	x8, [x28]
100967538:     	b.eq	0x1009675e8 <_impl_backend$services$custom_provider_documentation_transport$$$function__4__fetch_apifox_detail_documents+0x1ae4>
10096753c:     	cbnz	x20, 0x1009675fc <_impl_backend$services$custom_provider_documentation_transport$$$function__4__fetch_apifox_detail_documents+0x1af8>
100967540:     	b	0x100967638 <_impl_backend$services$custom_provider_documentation_transport$$$function__4__fetch_apifox_detail_documents+0x1b34>
100967544:     	adrp	x8, 0x10260b000 <__MergedGlobals.147+0xe18>
100967548:     	ldr	x2, [x8, #0xb58]
10096754c:     	sub	x1, x29, #0xc0
100967550:     	mov	x0, x22
100967554:     	bl	0x10240f32c <_FORMAT_UNBOUND_LOCAL_ERROR>
100967558:     	ldur	x8, [x29, #-0xc0]
10096755c:     	adrp	x9, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100967560:     	ldr	x9, [x9, #0x388]
100967564:     	cmp	x8, x9
100967568:     	b.eq	0x100967588 <_impl_backend$services$custom_provider_documentation_transport$$$function__4__fetch_apifox_detail_documents+0x1a84>
10096756c:     	cbz	x8, 0x100967588 <_impl_backend$services$custom_provider_documentation_transport$$$function__4__fetch_apifox_detail_documents+0x1a84>
100967570:     	sub	x1, x29, #0xc0
100967574:     	sub	x8, x29, #0xc0
100967578:     	orr	x2, x8, #0x8
10096757c:     	add	x3, x8, #0x10
100967580:     	mov	x0, x22
100967584:     	bl	0x10240f500 <_Nuitka_Err_NormalizeException>
100967588:     	ldur	x1, [x29, #-0xb8]
10096758c:     	ldr	x0, [x22, #0x140]
100967590:     	bl	0x100964240 <_CHAIN_EXCEPTION>
100967594:     	b	0x100967650 <_impl_backend$services$custom_provider_documentation_transport$$$function__4__fetch_apifox_detail_documents+0x1b4c>
100967598:     	ldr	q0, [x22, #0x60]
10096759c:     	stur	q0, [x29, #-0xc0]
1009675a0:     	ldr	x8, [x22, #0x70]
1009675a4:     	stur	x8, [x29, #-0xb0]
1009675a8:     	stp	xzr, xzr, [x22, #0x68]
1009675ac:     	stur	xzr, [x22, #0x60]
1009675b0:     	ldr	x8, [x27]
1009675b4:     	subs	x8, x8, #0x1
1009675b8:     	str	x8, [x27]
1009675bc:     	b.eq	0x10096784c <_impl_backend$services$custom_provider_documentation_transport$$$function__4__fetch_apifox_detail_documents+0x1d48>
1009675c0:     	mov	w1, #0x6c               ; =108
1009675c4:     	b	0x100967654 <_impl_backend$services$custom_provider_documentation_transport$$$function__4__fetch_apifox_detail_documents+0x1b50>
1009675c8:     	ldr	x8, [x27, #0x8]
1009675cc:     	ldr	x8, [x8, #0x30]
1009675d0:     	mov	x0, x27
1009675d4:     	blr	x8
1009675d8:     	ldr	x8, [x28]
1009675dc:     	subs	x8, x8, #0x1
1009675e0:     	str	x8, [x28]
1009675e4:     	b.ne	0x10096753c <_impl_backend$services$custom_provider_documentation_transport$$$function__4__fetch_apifox_detail_documents+0x1a38>
1009675e8:     	ldr	x8, [x28, #0x8]
1009675ec:     	ldr	x8, [x8, #0x30]
1009675f0:     	mov	x0, x28
1009675f4:     	blr	x8
1009675f8:     	cbz	x20, 0x100967638 <_impl_backend$services$custom_provider_documentation_transport$$$function__4__fetch_apifox_detail_documents+0x1b34>
1009675fc:     	cbz	x21, 0x100967820 <_impl_backend$services$custom_provider_documentation_transport$$$function__4__fetch_apifox_detail_documents+0x1d1c>
100967600:     	mov	x0, x21
100967604:     	ldr	x1, [sp, #0x70]
100967608:     	mov	x2, x20
10096760c:     	bl	0x102592904 <dyld_stub_binder+0x102592904>
100967610:     	mov	x27, x0
100967614:     	ldr	x8, [x20]
100967618:     	subs	x8, x8, #0x1
10096761c:     	str	x8, [x20]
100967620:     	b.ne	0x100967634 <_impl_backend$services$custom_provider_documentation_transport$$$function__4__fetch_apifox_detail_documents+0x1b30>
100967624:     	ldr	x8, [x20, #0x8]
100967628:     	ldr	x8, [x8, #0x30]
10096762c:     	mov	x0, x20
100967630:     	blr	x8
100967634:     	cbz	w27, 0x1009673ec <_impl_backend$services$custom_provider_documentation_transport$$$function__4__fetch_apifox_detail_documents+0x18e8>
100967638:     	ldr	q0, [x22, #0x60]
10096763c:     	stur	q0, [x29, #-0xc0]
100967640:     	ldr	x8, [x22, #0x70]
100967644:     	stur	x8, [x29, #-0xb0]
100967648:     	stp	xzr, xzr, [x22, #0x68]
10096764c:     	stur	xzr, [x22, #0x60]
100967650:     	mov	w1, #0x6b               ; =107
100967654:     	ldur	q0, [x29, #-0xc0]
100967658:     	stur	q0, [x29, #-0x80]
10096765c:     	ldur	x8, [x29, #-0xb0]
100967660:     	stur	x8, [x29, #-0x70]
100967664:     	stp	xzr, xzr, [x29, #-0xb8]
100967668:     	stur	xzr, [x29, #-0xc0]
10096766c:     	ldr	x8, [x22, #0x140]
100967670:     	str	x8, [sp, #0x60]
100967674:     	cbz	x8, 0x100967688 <_impl_backend$services$custom_provider_documentation_transport$$$function__4__fetch_apifox_detail_documents+0x1b84>
100967678:     	ldr	x9, [sp, #0x60]
10096767c:     	ldr	x8, [x9]
100967680:     	add	x8, x8, #0x1
100967684:     	str	x8, [x9]
100967688:     	ldur	x26, [x29, #-0x70]
10096768c:     	mov	x0, x24
100967690:     	bl	0x102443930 <_MAKE_TRACEBACK>
100967694:     	mov	x20, x0
100967698:     	cbz	x26, 0x1009676ac <_impl_backend$services$custom_provider_documentation_transport$$$function__4__fetch_apifox_detail_documents+0x1ba8>
10096769c:     	str	x26, [x20, #0x10]
1009676a0:     	ldr	x8, [x26]
1009676a4:     	add	x8, x8, #0x1
1009676a8:     	str	x8, [x26]
1009676ac:     	ldur	x0, [x29, #-0x70]
1009676b0:     	cbz	x0, 0x1009676d0 <_impl_backend$services$custom_provider_documentation_transport$$$function__4__fetch_apifox_detail_documents+0x1bcc>
1009676b4:     	ldr	x8, [x0]
1009676b8:     	subs	x8, x8, #0x1
1009676bc:     	str	x8, [x0]
1009676c0:     	b.ne	0x1009676d0 <_impl_backend$services$custom_provider_documentation_transport$$$function__4__fetch_apifox_detail_documents+0x1bcc>
1009676c4:     	ldr	x8, [x0, #0x8]
1009676c8:     	ldr	x8, [x8, #0x30]
1009676cc:     	blr	x8
1009676d0:     	stur	x20, [x29, #-0x70]
1009676d4:     	sub	x1, x29, #0x80
1009676d8:     	mov	x0, x22
1009676dc:     	bl	0x100963e10 <_PUBLISH_CURRENT_EXCEPTION>
1009676e0:     	ldr	x8, [x22, #0x140]
1009676e4:     	ldr	x25, [x8, #0x8]
1009676e8:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
1009676ec:     	ldr	x8, [x8, #0x188]
1009676f0:     	ldr	x26, [x8]
1009676f4:     	mov	x0, x22
1009676f8:     	mov	w1, #0x3                ; =3
1009676fc:     	bl	0x102416350 <_MAKE_TUPLE_EMPTY>
100967700:     	mov	x20, x0
100967704:     	ldr	x8, [x26]
100967708:     	add	x8, x8, #0x1
10096770c:     	str	x8, [x26]
100967710:     	str	x26, [x0, #0x18]
100967714:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100967718:     	ldr	x8, [x8, #0x1e8]
10096771c:     	ldr	x8, [x8]
100967720:     	ldr	x9, [x8]
100967724:     	add	x9, x9, #0x1
100967728:     	str	x9, [x8]
10096772c:     	str	x8, [x0, #0x20]
100967730:     	bl	0x10096021c <_module_var_accessor_backend$services$custom_provider_documentation_transport$urllib>
100967734:     	cbz	x0, 0x100967be8 <_impl_backend$services$custom_provider_documentation_transport$$$function__4__fetch_apifox_detail_documents+0x20e4>
100967738:     	mov	x1, x0
10096773c:     	adrp	x8, 0x10260b000 <__MergedGlobals.147+0xe18>
100967740:     	ldr	x2, [x8, #0x9d8]
100967744:     	mov	x0, x22
100967748:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
10096774c:     	cbz	x0, 0x10096788c <_impl_backend$services$custom_provider_documentation_transport$$$function__4__fetch_apifox_detail_documents+0x1d88>
100967750:     	mov	x28, x0
100967754:     	adrp	x8, 0x10260b000 <__MergedGlobals.147+0xe18>
100967758:     	ldr	x2, [x8, #0xb90]
10096775c:     	mov	x0, x22
100967760:     	mov	x1, x28
100967764:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
100967768:     	mov	x27, x0
10096776c:     	ldr	x8, [x28]
100967770:     	subs	x8, x8, #0x1
100967774:     	str	x8, [x28]
100967778:     	b.ne	0x10096778c <_impl_backend$services$custom_provider_documentation_transport$$$function__4__fetch_apifox_detail_documents+0x1c88>
10096777c:     	ldr	x8, [x28, #0x8]
100967780:     	ldr	x8, [x8, #0x30]
100967784:     	mov	x0, x28
100967788:     	blr	x8
10096778c:     	cbz	x27, 0x10096788c <_impl_backend$services$custom_provider_documentation_transport$$$function__4__fetch_apifox_detail_documents+0x1d88>
100967790:     	str	x27, [x20, #0x28]
100967794:     	mov	x0, x22
100967798:     	mov	x1, x25
10096779c:     	mov	x2, x20
1009677a0:     	bl	0x100963f50 <_EXCEPTION_MATCH_BOOL>
1009677a4:     	mov	x27, x0
1009677a8:     	ldr	x8, [x20]
1009677ac:     	subs	x8, x8, #0x1
1009677b0:     	str	x8, [x20]
1009677b4:     	b.ne	0x1009677c8 <_impl_backend$services$custom_provider_documentation_transport$$$function__4__fetch_apifox_detail_documents+0x1cc4>
1009677b8:     	ldr	x8, [x20, #0x8]
1009677bc:     	ldr	x8, [x8, #0x30]
1009677c0:     	mov	x0, x20
1009677c4:     	blr	x8
1009677c8:     	cbz	w27, 0x1009678ec <_impl_backend$services$custom_provider_documentation_transport$$$function__4__fetch_apifox_detail_documents+0x1de8>
1009677cc:     	cmn	w27, #0x1
1009677d0:     	b.eq	0x100967920 <_impl_backend$services$custom_provider_documentation_transport$$$function__4__fetch_apifox_detail_documents+0x1e1c>
1009677d4:     	cbz	x21, 0x100967940 <_impl_backend$services$custom_provider_documentation_transport$$$function__4__fetch_apifox_detail_documents+0x1e3c>
1009677d8:     	mov	x0, x21
1009677dc:     	ldr	x1, [sp, #0x70]
1009677e0:     	adrp	x2, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
1009677e4:     	ldr	x2, [x2, #0x388]
1009677e8:     	bl	0x102592904 <dyld_stub_binder+0x102592904>
1009677ec:     	cbnz	w0, 0x1009679b8 <_impl_backend$services$custom_provider_documentation_transport$$$function__4__fetch_apifox_detail_documents+0x1eb4>
1009677f0:     	ldr	x0, [x22, #0x140]
1009677f4:     	ldr	x8, [sp, #0x60]
1009677f8:     	str	x8, [x22, #0x140]
1009677fc:     	cbz	x0, 0x1009673ec <_impl_backend$services$custom_provider_documentation_transport$$$function__4__fetch_apifox_detail_documents+0x18e8>
100967800:     	ldr	x8, [x0]
100967804:     	subs	x8, x8, #0x1
100967808:     	str	x8, [x0]
10096780c:     	b.ne	0x1009673ec <_impl_backend$services$custom_provider_documentation_transport$$$function__4__fetch_apifox_detail_documents+0x18e8>
100967810:     	ldr	x8, [x0, #0x8]
100967814:     	ldr	x8, [x8, #0x30]
100967818:     	blr	x8
10096781c:     	b	0x1009673ec <_impl_backend$services$custom_provider_documentation_transport$$$function__4__fetch_apifox_detail_documents+0x18e8>
100967820:     	ldr	x8, [x20]
100967824:     	subs	x8, x8, #0x1
100967828:     	str	x8, [x20]
10096782c:     	b.ne	0x100967840 <_impl_backend$services$custom_provider_documentation_transport$$$function__4__fetch_apifox_detail_documents+0x1d3c>
100967830:     	ldr	x8, [x20, #0x8]
100967834:     	ldr	x8, [x8, #0x30]
100967838:     	mov	x0, x20
10096783c:     	blr	x8
100967840:     	adrp	x8, 0x10260b000 <__MergedGlobals.147+0xe18>
100967844:     	ldr	x2, [x8, #0xb88]
100967848:     	b	0x10096754c <_impl_backend$services$custom_provider_documentation_transport$$$function__4__fetch_apifox_detail_documents+0x1a48>
10096784c:     	ldr	x8, [x27, #0x8]
100967850:     	ldr	x8, [x8, #0x30]
100967854:     	mov	x0, x27
100967858:     	blr	x8
10096785c:     	mov	w1, #0x6c               ; =108
100967860:     	b	0x100967654 <_impl_backend$services$custom_provider_documentation_transport$$$function__4__fetch_apifox_detail_documents+0x1b50>
100967864:     	mov	x27, #0x0               ; =0
100967868:     	mov	x28, #0x0               ; =0
10096786c:     	ldr	q0, [x22, #0x60]
100967870:     	stur	q0, [x29, #-0xc0]
100967874:     	ldr	x8, [x22, #0x70]
100967878:     	stur	x8, [x29, #-0xb0]
10096787c:     	stp	xzr, xzr, [x22, #0x68]
100967880:     	str	xzr, [x22, #0x60]
100967884:     	mov	w1, #0x68               ; =104
100967888:     	b	0x100967aa0 <_impl_backend$services$custom_provider_documentation_transport$$$function__4__fetch_apifox_detail_documents+0x1f9c>
10096788c:     	ldr	q0, [x22, #0x60]
100967890:     	stur	q0, [x29, #-0xc0]
100967894:     	ldr	x8, [x22, #0x70]
100967898:     	stur	x8, [x29, #-0xb0]
10096789c:     	stp	xzr, xzr, [x22, #0x68]
1009678a0:     	stur	xzr, [x22, #0x60]
1009678a4:     	ldr	x8, [x20]
1009678a8:     	subs	x8, x8, #0x1
1009678ac:     	str	x8, [x20]
1009678b0:     	b.ne	0x100967938 <_impl_backend$services$custom_provider_documentation_transport$$$function__4__fetch_apifox_detail_documents+0x1e34>
1009678b4:     	ldr	x8, [x20, #0x8]
1009678b8:     	ldr	x8, [x8, #0x30]
1009678bc:     	mov	x0, x20
1009678c0:     	blr	x8
1009678c4:     	b	0x100967938 <_impl_backend$services$custom_provider_documentation_transport$$$function__4__fetch_apifox_detail_documents+0x1e34>
1009678c8:     	ldr	q0, [x22, #0x60]
1009678cc:     	stur	q0, [x29, #-0xc0]
1009678d0:     	ldr	x8, [x22, #0x70]
1009678d4:     	stur	x8, [x29, #-0xb0]
1009678d8:     	stp	xzr, xzr, [x22, #0x68]
1009678dc:     	stur	xzr, [x22, #0x60]
1009678e0:     	mov	w20, #0x69              ; =105
1009678e4:     	str	x27, [sp, #0x70]
1009678e8:     	b	0x100967a28 <_impl_backend$services$custom_provider_documentation_transport$$$function__4__fetch_apifox_detail_documents+0x1f24>
1009678ec:     	sub	x1, x29, #0xc0
1009678f0:     	mov	x0, x22
1009678f4:     	bl	0x10241475c <_RERAISE_EXCEPTION>
1009678f8:     	tbz	w0, #0x0, 0x100967c10 <_impl_backend$services$custom_provider_documentation_transport$$$function__4__fetch_apifox_detail_documents+0x210c>
1009678fc:     	mov	w20, #0x0               ; =0
100967900:     	ldur	x8, [x29, #-0xb0]
100967904:     	cbz	x8, 0x1009679d4 <_impl_backend$services$custom_provider_documentation_transport$$$function__4__fetch_apifox_detail_documents+0x1ed0>
100967908:     	ldr	x9, [x8, #0x18]
10096790c:     	cmp	x9, x24
100967910:     	b.ne	0x1009679d4 <_impl_backend$services$custom_provider_documentation_transport$$$function__4__fetch_apifox_detail_documents+0x1ed0>
100967914:     	ldr	w8, [x8, #0x24]
100967918:     	str	w8, [x24, #0x28]
10096791c:     	b	0x1009679d4 <_impl_backend$services$custom_provider_documentation_transport$$$function__4__fetch_apifox_detail_documents+0x1ed0>
100967920:     	ldr	q0, [x22, #0x60]
100967924:     	stur	q0, [x29, #-0xc0]
100967928:     	ldr	x8, [x22, #0x70]
10096792c:     	stur	x8, [x29, #-0xb0]
100967930:     	stp	xzr, xzr, [x22, #0x68]
100967934:     	stur	xzr, [x22, #0x60]
100967938:     	mov	w20, #0x6e              ; =110
10096793c:     	b	0x1009679d4 <_impl_backend$services$custom_provider_documentation_transport$$$function__4__fetch_apifox_detail_documents+0x1ed0>
100967940:     	adrp	x8, 0x10260b000 <__MergedGlobals.147+0xe18>
100967944:     	ldr	x2, [x8, #0xb88]
100967948:     	sub	x1, x29, #0xc0
10096794c:     	mov	x0, x22
100967950:     	bl	0x10240f32c <_FORMAT_UNBOUND_LOCAL_ERROR>
100967954:     	ldur	x8, [x29, #-0xc0]
100967958:     	adrp	x9, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
10096795c:     	ldr	x9, [x9, #0x388]
100967960:     	cmp	x8, x9
100967964:     	b.eq	0x100967984 <_impl_backend$services$custom_provider_documentation_transport$$$function__4__fetch_apifox_detail_documents+0x1e80>
100967968:     	cbz	x8, 0x100967984 <_impl_backend$services$custom_provider_documentation_transport$$$function__4__fetch_apifox_detail_documents+0x1e80>
10096796c:     	sub	x1, x29, #0xc0
100967970:     	sub	x8, x29, #0xc0
100967974:     	orr	x2, x8, #0x8
100967978:     	add	x3, x8, #0x10
10096797c:     	mov	x0, x22
100967980:     	bl	0x10240f500 <_Nuitka_Err_NormalizeException>
100967984:     	ldur	x1, [x29, #-0xb8]
100967988:     	ldr	x0, [x22, #0x140]
10096798c:     	bl	0x100964240 <_CHAIN_EXCEPTION>
100967990:     	mov	w20, #0x6f              ; =111
100967994:     	b	0x1009679d4 <_impl_backend$services$custom_provider_documentation_transport$$$function__4__fetch_apifox_detail_documents+0x1ed0>
100967998:     	ldr	q0, [x22, #0x60]
10096799c:     	stur	q0, [x29, #-0xc0]
1009679a0:     	ldr	x8, [x22, #0x70]
1009679a4:     	stur	x8, [x29, #-0xb0]
1009679a8:     	stp	xzr, xzr, [x22, #0x68]
1009679ac:     	stur	xzr, [x22, #0x60]
1009679b0:     	mov	w20, #0x68              ; =104
1009679b4:     	b	0x100967a28 <_impl_backend$services$custom_provider_documentation_transport$$$function__4__fetch_apifox_detail_documents+0x1f24>
1009679b8:     	ldr	q0, [x22, #0x60]
1009679bc:     	stur	q0, [x29, #-0xc0]
1009679c0:     	ldr	x8, [x22, #0x70]
1009679c4:     	stur	x8, [x29, #-0xb0]
1009679c8:     	stp	xzr, xzr, [x22, #0x68]
1009679cc:     	stur	xzr, [x22, #0x60]
1009679d0:     	mov	w20, #0x6f              ; =111
1009679d4:     	ldur	q0, [x29, #-0xc0]
1009679d8:     	stur	q0, [x29, #-0xe0]
1009679dc:     	ldur	x8, [x29, #-0xb0]
1009679e0:     	stur	x8, [x29, #-0xd0]
1009679e4:     	stp	xzr, xzr, [x29, #-0xb8]
1009679e8:     	stur	xzr, [x29, #-0xc0]
1009679ec:     	ldr	x0, [x22, #0x140]
1009679f0:     	ldr	x8, [sp, #0x60]
1009679f4:     	str	x8, [x22, #0x140]
1009679f8:     	cbz	x0, 0x100967a18 <_impl_backend$services$custom_provider_documentation_transport$$$function__4__fetch_apifox_detail_documents+0x1f14>
1009679fc:     	ldr	x8, [x0]
100967a00:     	subs	x8, x8, #0x1
100967a04:     	str	x8, [x0]
100967a08:     	b.ne	0x100967a18 <_impl_backend$services$custom_provider_documentation_transport$$$function__4__fetch_apifox_detail_documents+0x1f14>
100967a0c:     	ldr	x8, [x0, #0x8]
100967a10:     	ldr	x8, [x8, #0x30]
100967a14:     	blr	x8
100967a18:     	ldur	q0, [x29, #-0xe0]
100967a1c:     	stur	q0, [x29, #-0xc0]
100967a20:     	ldur	x8, [x29, #-0xd0]
100967a24:     	stur	x8, [x29, #-0xb0]
100967a28:     	ldur	q0, [x29, #-0xc0]
100967a2c:     	stur	q0, [x29, #-0x100]
100967a30:     	ldur	x8, [x29, #-0xb0]
100967a34:     	stur	x8, [x29, #-0xf0]
100967a38:     	stp	xzr, xzr, [x29, #-0xb8]
100967a3c:     	stur	xzr, [x29, #-0xc0]
100967a40:     	ldr	x27, [sp, #0x70]
100967a44:     	ldr	x8, [x23]
100967a48:     	subs	x8, x8, #0x1
100967a4c:     	str	x8, [x23]
100967a50:     	b.ne	0x100967a64 <_impl_backend$services$custom_provider_documentation_transport$$$function__4__fetch_apifox_detail_documents+0x1f60>
100967a54:     	ldr	x8, [x23, #0x8]
100967a58:     	ldr	x8, [x8, #0x30]
100967a5c:     	mov	x0, x23
100967a60:     	blr	x8
100967a64:     	mov	x28, x23
100967a68:     	ldr	x9, [sp, #0x68]
100967a6c:     	ldr	x8, [x9]
100967a70:     	subs	x8, x8, #0x1
100967a74:     	str	x8, [x9]
100967a78:     	b.ne	0x100967a8c <_impl_backend$services$custom_provider_documentation_transport$$$function__4__fetch_apifox_detail_documents+0x1f88>
100967a7c:     	ldr	x0, [sp, #0x68]
100967a80:     	ldr	x8, [x0, #0x8]
100967a84:     	ldr	x8, [x8, #0x30]
100967a88:     	blr	x8
100967a8c:     	ldur	q0, [x29, #-0x100]
100967a90:     	stur	q0, [x29, #-0xc0]
100967a94:     	ldur	x8, [x29, #-0xf0]
100967a98:     	stur	x8, [x29, #-0xb0]
100967a9c:     	mov	x1, x20
100967aa0:     	ldr	x26, [sp, #0x90]
100967aa4:     	ldr	x9, [sp, #0x78]
100967aa8:     	ldr	x23, [sp, #0x58]
100967aac:     	b	0x100966688 <_impl_backend$services$custom_provider_documentation_transport$$$function__4__fetch_apifox_detail_documents+0xb84>
100967ab0:     	adrp	x8, 0x10260b000 <__MergedGlobals.147+0xe18>
100967ab4:     	ldr	x2, [x8, #0xb70]
100967ab8:     	sub	x1, x29, #0xc0
100967abc:     	mov	x0, x22
100967ac0:     	bl	0x10256ea78 <_RAISE_CURRENT_EXCEPTION_NAME_ERROR>
100967ac4:     	mov	x27, #0x0               ; =0
100967ac8:     	mov	x28, #0x0               ; =0
100967acc:     	b	0x10096739c <_impl_backend$services$custom_provider_documentation_transport$$$function__4__fetch_apifox_detail_documents+0x1898>
100967ad0:     	adrp	x0, 0x102599000 <dyld_stub_binder+0x102599000>
100967ad4:     	add	x0, x0, #0x9c7
100967ad8:     	ldr	x1, [sp, #0x68]
100967adc:     	bl	0x102406f00 <_SET_CURRENT_EXCEPTION_TYPE_COMPLAINT>
100967ae0:     	mov	x0, x22
100967ae4:     	bl	0x100967c20 <_CHECK_AND_CLEAR_STOP_ITERATION_OCCURRED>
100967ae8:     	tbz	w0, #0x0, 0x100967b70 <_impl_backend$services$custom_provider_documentation_transport$$$function__4__fetch_apifox_detail_documents+0x206c>
100967aec:     	cbz	x28, 0x100967b10 <_impl_backend$services$custom_provider_documentation_transport$$$function__4__fetch_apifox_detail_documents+0x200c>
100967af0:     	ldr	x8, [x28]
100967af4:     	subs	x8, x8, #0x1
100967af8:     	str	x8, [x28]
100967afc:     	b.ne	0x100967b10 <_impl_backend$services$custom_provider_documentation_transport$$$function__4__fetch_apifox_detail_documents+0x200c>
100967b00:     	ldr	x8, [x28, #0x8]
100967b04:     	ldr	x8, [x8, #0x30]
100967b08:     	mov	x0, x28
100967b0c:     	blr	x8
100967b10:     	ldr	x9, [sp, #0x68]
100967b14:     	ldr	x8, [x9]
100967b18:     	subs	x8, x8, #0x1
100967b1c:     	str	x8, [x9]
100967b20:     	b.ne	0x100967b34 <_impl_backend$services$custom_provider_documentation_transport$$$function__4__fetch_apifox_detail_documents+0x2030>
100967b24:     	ldr	x0, [sp, #0x68]
100967b28:     	ldr	x8, [x0, #0x8]
100967b2c:     	ldr	x8, [x8, #0x30]
100967b30:     	blr	x8
100967b34:     	mov	w8, #0x5f               ; =95
100967b38:     	str	w8, [x24, #0x28]
100967b3c:     	adrp	x8, 0x10260b000 <__MergedGlobals.147+0xe18>
100967b40:     	ldr	x2, [x8, #0x9d0]
100967b44:     	mov	x0, x22
100967b48:     	ldr	x1, [sp, #0x58]
100967b4c:     	bl	0x102570d5c <_CALL_FUNCTION_WITH_POS_ARGS3>
100967b50:     	cbz	x0, 0x100967bb8 <_impl_backend$services$custom_provider_documentation_transport$$$function__4__fetch_apifox_detail_documents+0x20b4>
100967b54:     	ldr	x8, [x0]
100967b58:     	subs	x8, x8, #0x1
100967b5c:     	str	x8, [x0]
100967b60:     	ldr	x26, [sp, #0x90]
100967b64:     	ldr	x23, [sp, #0x58]
100967b68:     	b.ne	0x1009669dc <_impl_backend$services$custom_provider_documentation_transport$$$function__4__fetch_apifox_detail_documents+0xed8>
100967b6c:     	b	0x1009669d0 <_impl_backend$services$custom_provider_documentation_transport$$$function__4__fetch_apifox_detail_documents+0xecc>
100967b70:     	ldr	q0, [x22, #0x60]
100967b74:     	stur	q0, [x29, #-0xc0]
100967b78:     	ldr	x8, [x22, #0x70]
100967b7c:     	stp	xzr, xzr, [x22, #0x68]
100967b80:     	stur	xzr, [x22, #0x60]
100967b84:     	stur	x8, [x29, #-0xf0]
100967b88:     	ldur	q0, [x29, #-0xc0]
100967b8c:     	stur	q0, [x29, #-0x100]
100967b90:     	stp	xzr, xzr, [x29, #-0xb8]
100967b94:     	stur	xzr, [x29, #-0xc0]
100967b98:     	mov	w20, #0x68              ; =104
100967b9c:     	cbz	x28, 0x100967a68 <_impl_backend$services$custom_provider_documentation_transport$$$function__4__fetch_apifox_detail_documents+0x1f64>
100967ba0:     	mov	x23, x28
100967ba4:     	ldr	x8, [x23]
100967ba8:     	subs	x8, x8, #0x1
100967bac:     	str	x8, [x23]
100967bb0:     	b.ne	0x100967a64 <_impl_backend$services$custom_provider_documentation_transport$$$function__4__fetch_apifox_detail_documents+0x1f60>
100967bb4:     	b	0x100967a54 <_impl_backend$services$custom_provider_documentation_transport$$$function__4__fetch_apifox_detail_documents+0x1f50>
100967bb8:     	ldr	q0, [x22, #0x60]
100967bbc:     	stur	q0, [x29, #-0xc0]
100967bc0:     	ldr	x8, [x22, #0x70]
100967bc4:     	stur	x8, [x29, #-0xb0]
100967bc8:     	stp	xzr, xzr, [x22, #0x68]
100967bcc:     	stur	xzr, [x22, #0x60]
100967bd0:     	mov	w20, #0x5f              ; =95
100967bd4:     	ldr	x0, [sp, #0x88]
100967bd8:     	mov	x26, x0
100967bdc:     	ldr	x9, [sp, #0x78]
100967be0:     	ldr	x23, [sp, #0x58]
100967be4:     	b	0x100966894 <_impl_backend$services$custom_provider_documentation_transport$$$function__4__fetch_apifox_detail_documents+0xd90>
100967be8:     	adrp	x8, 0x10260b000 <__MergedGlobals.147+0xe18>
100967bec:     	ldr	x2, [x8, #0x960]
100967bf0:     	sub	x1, x29, #0xc0
100967bf4:     	mov	x0, x22
100967bf8:     	bl	0x10256ea78 <_RAISE_CURRENT_EXCEPTION_NAME_ERROR>
100967bfc:     	ldr	x8, [x20]
100967c00:     	subs	x8, x8, #0x1
100967c04:     	str	x8, [x20]
100967c08:     	b.ne	0x100967938 <_impl_backend$services$custom_provider_documentation_transport$$$function__4__fetch_apifox_detail_documents+0x1e34>
100967c0c:     	b	0x1009678b4 <_impl_backend$services$custom_provider_documentation_transport$$$function__4__fetch_apifox_detail_documents+0x1db0>
100967c10:     	mov	w20, #0x6a              ; =106
100967c14:     	ldur	x8, [x29, #-0xb0]
100967c18:     	cbnz	x8, 0x100967908 <_impl_backend$services$custom_provider_documentation_transport$$$function__4__fetch_apifox_detail_documents+0x1e04>
100967c1c:     	b	0x1009679d4 <_impl_backend$services$custom_provider_documentation_transport$$$function__4__fetch_apifox_detail_documents+0x1ed0>

00000001024a73a0 <_impl_backend$services$custom_provider_documentation_transport$$$function__2__fetch_remote_document.cold.1>:
1024a73a0:     	sub	sp, sp, #0x50
1024a73a4:     	stp	x24, x23, [sp, #0x10]
1024a73a8:     	stp	x22, x21, [sp, #0x20]
1024a73ac:     	stp	x20, x19, [sp, #0x30]
1024a73b0:     	stp	x29, x30, [sp, #0x40]
1024a73b4:     	add	x29, sp, #0x40
1024a73b8:     	mov	x21, x2
1024a73bc:     	mov	x19, x1
1024a73c0:     	mov	x20, x0
1024a73c4:     	adrp	x8, 0x1025d1000 <_global_constants+0x88>
1024a73c8:     	add	x8, x8, #0x390
1024a73cc:     	ldr	x22, [x8]
1024a73d0:     	adrp	x24, 0x10260b000 <__MergedGlobals.147+0xe18>
1024a73d4:     	ldr	x23, [x24, #0x930]
1024a73d8:     	ldr	x2, [x23, #0x18]
1024a73dc:     	cmn	x2, #0x1
1024a73e0:     	b.ne	0x1024a73fc <_impl_backend$services$custom_provider_documentation_transport$$$function__2__fetch_remote_document.cold.1+0x5c>
1024a73e4:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
1024a73e8:     	ldr	x8, [x8, #0x2c0]
1024a73ec:     	ldr	x8, [x8, #0x78]
1024a73f0:     	mov	x0, x23
1024a73f4:     	blr	x8
1024a73f8:     	mov	x2, x0
1024a73fc:     	ldr	x8, [x22, #0x20]
1024a7400:     	ldrb	w8, [x8, #0xa]
1024a7404:     	cbz	w8, 0x1024a7440 <_impl_backend$services$custom_provider_documentation_transport$$$function__2__fetch_remote_document.cold.1+0xa0>
1024a7408:     	bl	0x100967fb8 <_OUTLINED_FUNCTION_1>
1024a740c:     	bl	0x10240ee48 <_Nuitka_PyDictLookupStr>
1024a7410:     	ldr	x8, [sp, #0x8]
1024a7414:     	cbz	x8, 0x1024a742c <_impl_backend$services$custom_provider_documentation_transport$$$function__2__fetch_remote_document.cold.1+0x8c>
1024a7418:     	ldr	x8, [x8]
1024a741c:     	str	x8, [x21]
1024a7420:     	cbz	x8, 0x1024a742c <_impl_backend$services$custom_provider_documentation_transport$$$function__2__fetch_remote_document.cold.1+0x8c>
1024a7424:     	mov	w0, #0x0                ; =0
1024a7428:     	b	0x1024a7438 <_impl_backend$services$custom_provider_documentation_transport$$$function__2__fetch_remote_document.cold.1+0x98>
1024a742c:     	ldr	x2, [x24, #0x930]
1024a7430:     	bl	0x1009680bc <_OUTLINED_FUNCTION_14>
1024a7434:     	mov	w0, #0x1                ; =1
1024a7438:     	ldp	x29, x30, [sp, #0x40]
1024a743c:     	b	0x100968010 <_OUTLINED_FUNCTION_5>
1024a7440:     	bl	0x100967fb8 <_OUTLINED_FUNCTION_1>
1024a7444:     	bl	0x10256bc04 <_Nuitka_PyDictLookup>
1024a7448:     	b	0x1024a7410 <_impl_backend$services$custom_provider_documentation_transport$$$function__2__fetch_remote_document.cold.1+0x70>

00000001024a744c <_impl_backend$services$custom_provider_documentation_transport$$$function__2__fetch_remote_document.cold.2>:
1024a744c:     	sub	sp, sp, #0x40
1024a7450:     	stp	x22, x21, [sp, #0x10]
1024a7454:     	stp	x20, x19, [sp, #0x20]
1024a7458:     	stp	x29, x30, [sp, #0x30]
1024a745c:     	add	x29, sp, #0x30
1024a7460:     	mov	x19, x2
1024a7464:     	mov	x20, x1
1024a7468:     	bl	0x100968098 <_OUTLINED_FUNCTION_11>
1024a746c:     	cbz	x0, 0x1024a7488 <_impl_backend$services$custom_provider_documentation_transport$$$function__2__fetch_remote_document.cold.2+0x3c>
1024a7470:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
1024a7474:     	ldr	x8, [x8, #0x198]
1024a7478:     	ldr	x1, [x8]
1024a747c:     	bl	0x100964310 <_EXCEPTION_MATCH_BOOL_SINGLE>
1024a7480:     	cbz	w0, 0x1024a74bc <_impl_backend$services$custom_provider_documentation_transport$$$function__2__fetch_remote_document.cold.2+0x70>
1024a7484:     	bl	0x1009680a8 <_OUTLINED_FUNCTION_12>
1024a7488:     	mov	w8, #0x1                ; =1
1024a748c:     	mov	w9, #0x2                ; =2
1024a7490:     	stp	x9, x8, [sp]
1024a7494:     	adrp	x0, 0x102599000 <dyld_stub_binder+0x102599000>
1024a7498:     	add	x0, x0, #0xa98
1024a749c:     	bl	0x102592e8c <dyld_stub_binder+0x102592e8c>
1024a74a0:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
1024a74a4:     	ldr	x8, [x8, #0x1e8]
1024a74a8:     	ldr	x8, [x8]
1024a74ac:     	bl	0x100968000 <_OUTLINED_FUNCTION_4>
1024a74b0:     	stp	x8, x0, [x20]
1024a74b4:     	str	xzr, [x20, #0x10]
1024a74b8:     	b	0x1024a74c0 <_impl_backend$services$custom_provider_documentation_transport$$$function__2__fetch_remote_document.cold.2+0x74>
1024a74bc:     	bl	0x100968034 <_OUTLINED_FUNCTION_7>
1024a74c0:     	str	xzr, [x19]
1024a74c4:     	ldp	x29, x30, [sp, #0x30]
1024a74c8:     	b	0x100967fa8 <_OUTLINED_FUNCTION_0>

00000001024a74cc <_impl_backend$services$custom_provider_documentation_transport$$$function__2__fetch_remote_document.cold.3>:
1024a74cc:     	sub	sp, sp, #0x40
1024a74d0:     	stp	x22, x21, [sp, #0x10]
1024a74d4:     	stp	x20, x19, [sp, #0x20]
1024a74d8:     	stp	x29, x30, [sp, #0x30]
1024a74dc:     	add	x29, sp, #0x30
1024a74e0:     	mov	x19, x2
1024a74e4:     	mov	x20, x1
1024a74e8:     	bl	0x100968098 <_OUTLINED_FUNCTION_11>
1024a74ec:     	cbz	x0, 0x1024a7508 <_impl_backend$services$custom_provider_documentation_transport$$$function__2__fetch_remote_document.cold.3+0x3c>
1024a74f0:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
1024a74f4:     	ldr	x8, [x8, #0x198]
1024a74f8:     	ldr	x1, [x8]
1024a74fc:     	bl	0x100964310 <_EXCEPTION_MATCH_BOOL_SINGLE>
1024a7500:     	cbz	w0, 0x1024a7538 <_impl_backend$services$custom_provider_documentation_transport$$$function__2__fetch_remote_document.cold.3+0x6c>
1024a7504:     	bl	0x1009680a8 <_OUTLINED_FUNCTION_12>
1024a7508:     	mov	w8, #0x2                ; =2
1024a750c:     	stp	x8, xzr, [sp]
1024a7510:     	adrp	x0, 0x102599000 <dyld_stub_binder+0x102599000>
1024a7514:     	add	x0, x0, #0xa98
1024a7518:     	bl	0x102592e8c <dyld_stub_binder+0x102592e8c>
1024a751c:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
1024a7520:     	ldr	x8, [x8, #0x1e8]
1024a7524:     	ldr	x8, [x8]
1024a7528:     	bl	0x100968000 <_OUTLINED_FUNCTION_4>
1024a752c:     	stp	x8, x0, [x20]
1024a7530:     	str	xzr, [x20, #0x10]
1024a7534:     	b	0x1024a753c <_impl_backend$services$custom_provider_documentation_transport$$$function__2__fetch_remote_document.cold.3+0x70>
1024a7538:     	bl	0x100968034 <_OUTLINED_FUNCTION_7>
1024a753c:     	str	xzr, [x19]
1024a7540:     	ldp	x29, x30, [sp, #0x30]
1024a7544:     	b	0x100967fa8 <_OUTLINED_FUNCTION_0>

00000001024a7678 <_impl_backend$services$custom_provider_documentation_transport$$$function__4__fetch_apifox_detail_documents.cold.1>:
1024a7678:     	sub	sp, sp, #0x50
1024a767c:     	stp	x24, x23, [sp, #0x10]
1024a7680:     	stp	x22, x21, [sp, #0x20]
1024a7684:     	stp	x20, x19, [sp, #0x30]
1024a7688:     	stp	x29, x30, [sp, #0x40]
1024a768c:     	add	x29, sp, #0x40
1024a7690:     	mov	x21, x2
1024a7694:     	mov	x19, x1
1024a7698:     	mov	x20, x0
1024a769c:     	adrp	x8, 0x1025d1000 <_global_constants+0x88>
1024a76a0:     	add	x8, x8, #0x390
1024a76a4:     	ldr	x22, [x8]
1024a76a8:     	adrp	x24, 0x10260b000 <__MergedGlobals.147+0xe18>
1024a76ac:     	ldr	x23, [x24, #0xb30]
1024a76b0:     	ldr	x2, [x23, #0x18]
1024a76b4:     	cmn	x2, #0x1
1024a76b8:     	b.ne	0x1024a76d4 <_impl_backend$services$custom_provider_documentation_transport$$$function__4__fetch_apifox_detail_documents.cold.1+0x5c>
1024a76bc:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
1024a76c0:     	ldr	x8, [x8, #0x2c0]
1024a76c4:     	ldr	x8, [x8, #0x78]
1024a76c8:     	mov	x0, x23
1024a76cc:     	blr	x8
1024a76d0:     	mov	x2, x0
1024a76d4:     	ldr	x8, [x22, #0x20]
1024a76d8:     	ldrb	w8, [x8, #0xa]
1024a76dc:     	cbz	w8, 0x1024a7718 <_impl_backend$services$custom_provider_documentation_transport$$$function__4__fetch_apifox_detail_documents.cold.1+0xa0>
1024a76e0:     	bl	0x100967fb8 <_OUTLINED_FUNCTION_1>
1024a76e4:     	bl	0x10240ee48 <_Nuitka_PyDictLookupStr>
1024a76e8:     	ldr	x8, [sp, #0x8]
1024a76ec:     	cbz	x8, 0x1024a7704 <_impl_backend$services$custom_provider_documentation_transport$$$function__4__fetch_apifox_detail_documents.cold.1+0x8c>
1024a76f0:     	ldr	x8, [x8]
1024a76f4:     	str	x8, [x21]
1024a76f8:     	cbz	x8, 0x1024a7704 <_impl_backend$services$custom_provider_documentation_transport$$$function__4__fetch_apifox_detail_documents.cold.1+0x8c>
1024a76fc:     	mov	w0, #0x0                ; =0
1024a7700:     	b	0x1024a7710 <_impl_backend$services$custom_provider_documentation_transport$$$function__4__fetch_apifox_detail_documents.cold.1+0x98>
1024a7704:     	ldr	x2, [x24, #0xb30]
1024a7708:     	bl	0x1009680bc <_OUTLINED_FUNCTION_14>
1024a770c:     	mov	w0, #0x1                ; =1
1024a7710:     	ldp	x29, x30, [sp, #0x40]
1024a7714:     	b	0x100968010 <_OUTLINED_FUNCTION_5>
1024a7718:     	bl	0x100967fb8 <_OUTLINED_FUNCTION_1>
1024a771c:     	bl	0x10256bc04 <_Nuitka_PyDictLookup>
1024a7720:     	b	0x1024a76e8 <_impl_backend$services$custom_provider_documentation_transport$$$function__4__fetch_apifox_detail_documents.cold.1+0x70>

00000001024a7724 <_impl_backend$services$custom_provider_documentation_transport$$$function__4__fetch_apifox_detail_documents.cold.2>:
1024a7724:     	stp	x29, x30, [sp, #-0x10]!
1024a7728:     	mov	x29, sp
1024a772c:     	mov	w0, #0x0                ; =0
1024a7730:     	bl	0x102592964 <dyld_stub_binder+0x102592964>
1024a7734:     	mov	w0, #0x1                ; =1
1024a7738:     	bl	0x102592f4c <dyld_stub_binder+0x102592f4c>

