; ARM64/Nuitka disassembly recovered from shipped aicanvas-backend
; module: backend.services.subscription_gate_manifest
; NOT original source code.

0000000100e808d0 <_impl_backend$services$subscription_gate_manifest$$$function__1__runninghub_model_id>:
100e808d0:     	sub	sp, sp, #0x70
100e808d4:     	stp	x26, x25, [sp, #0x20]
100e808d8:     	stp	x24, x23, [sp, #0x30]
100e808dc:     	stp	x22, x21, [sp, #0x40]
100e808e0:     	stp	x20, x19, [sp, #0x50]
100e808e4:     	stp	x29, x30, [sp, #0x60]
100e808e8:     	add	x29, sp, #0x60
100e808ec:     	mov	x20, x0
100e808f0:     	ldr	x19, [x2]
100e808f4:     	adrp	x25, 0x102625000 <__MergedGlobals.107+0x618>
100e808f8:     	ldr	x21, [x25, #0x360]
100e808fc:     	cbz	x21, 0x100e8093c <_impl_backend$services$subscription_gate_manifest$$$function__1__runninghub_model_id+0x6c>
100e80900:     	ldr	x8, [x21]
100e80904:     	cmp	x8, #0x2
100e80908:     	b.lt	0x100e80918 <_impl_backend$services$subscription_gate_manifest$$$function__1__runninghub_model_id+0x48>
100e8090c:     	sub	x8, x8, #0x1
100e80910:     	str	x8, [x21]
100e80914:     	b	0x100e8093c <_impl_backend$services$subscription_gate_manifest$$$function__1__runninghub_model_id+0x6c>
100e80918:     	ldr	x9, [x21, #0x10]
100e8091c:     	cbz	x9, 0x100e80964 <_impl_backend$services$subscription_gate_manifest$$$function__1__runninghub_model_id+0x94>
100e80920:     	subs	x8, x8, #0x1
100e80924:     	str	x8, [x21]
100e80928:     	b.ne	0x100e8093c <_impl_backend$services$subscription_gate_manifest$$$function__1__runninghub_model_id+0x6c>
100e8092c:     	ldr	x8, [x21, #0x8]
100e80930:     	ldr	x8, [x8, #0x30]
100e80934:     	mov	x0, x21
100e80938:     	blr	x8
100e8093c:     	adrp	x22, 0x102625000 <__MergedGlobals.107+0x618>
100e80940:     	add	x22, x22, #0x310
100e80944:     	ldr	x1, [x22]
100e80948:     	adrp	x8, 0x1025d1000 <_global_constants+0x88>
100e8094c:     	ldr	x2, [x8, #0xe20]
100e80950:     	mov	x0, x20
100e80954:     	mov	w3, #0x10               ; =16
100e80958:     	bl	0x102407d40 <_MAKE_FUNCTION_FRAME>
100e8095c:     	mov	x21, x0
100e80960:     	str	x0, [x22, #0x50]
100e80964:     	ldr	x9, [x20, #0x38]
100e80968:     	add	x10, x21, #0x58
100e8096c:     	ldr	x8, [x9, #0x8]
100e80970:     	str	x8, [x21, #0x88]
100e80974:     	str	x10, [x9, #0x8]
100e80978:     	cbz	x8, 0x100e809c4 <_impl_backend$services$subscription_gate_manifest$$$function__1__runninghub_model_id+0xf4>
100e8097c:     	ldrb	w9, [x8, #0x45]
100e80980:     	cmp	w9, #0x1
100e80984:     	b.eq	0x100e809a4 <_impl_backend$services$subscription_gate_manifest$$$function__1__runninghub_model_id+0xd4>
100e80988:     	ldr	x9, [x8, #0x38]
100e8098c:     	ldr	x10, [x8, #0x20]
100e80990:     	ldrsw	x11, [x10, #0xa8]
100e80994:     	add	x10, x10, x11, lsl #1
100e80998:     	add	x10, x10, #0xb8
100e8099c:     	cmp	x9, x10
100e809a0:     	b.lo	0x100e809c4 <_impl_backend$services$subscription_gate_manifest$$$function__1__runninghub_model_id+0xf4>
100e809a4:     	ldr	x9, [x21, #0x80]
100e809a8:     	cbz	x9, 0x100e809c4 <_impl_backend$services$subscription_gate_manifest$$$function__1__runninghub_model_id+0xf4>
100e809ac:     	ldr	x8, [x8, #0x28]
100e809b0:     	str	x8, [x9, #0x10]
100e809b4:     	cbz	x8, 0x100e809c4 <_impl_backend$services$subscription_gate_manifest$$$function__1__runninghub_model_id+0xf4>
100e809b8:     	ldr	x9, [x8]
100e809bc:     	add	x9, x9, #0x1
100e809c0:     	str	x9, [x8]
100e809c4:     	str	wzr, [x21, #0x40]
100e809c8:     	ldr	x8, [x21]
100e809cc:     	add	x8, x8, #0x1
100e809d0:     	str	x8, [x21]
100e809d4:     	adrp	x24, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100e809d8:     	ldr	x24, [x24, #0x3a0]
100e809dc:     	cmp	x19, x24
100e809e0:     	b.eq	0x100e80a34 <_impl_backend$services$subscription_gate_manifest$$$function__1__runninghub_model_id+0x164>
100e809e4:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100e809e8:     	ldr	x8, [x8, #0x380]
100e809ec:     	cmp	x19, x8
100e809f0:     	b.eq	0x100e80a7c <_impl_backend$services$subscription_gate_manifest$$$function__1__runninghub_model_id+0x1ac>
100e809f4:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100e809f8:     	ldr	x8, [x8, #0x388]
100e809fc:     	cmp	x19, x8
100e80a00:     	b.eq	0x100e80a7c <_impl_backend$services$subscription_gate_manifest$$$function__1__runninghub_model_id+0x1ac>
100e80a04:     	ldr	x8, [x19, #0x8]
100e80a08:     	ldr	x9, [x8, #0x60]
100e80a0c:     	cbz	x9, 0x100e80a3c <_impl_backend$services$subscription_gate_manifest$$$function__1__runninghub_model_id+0x16c>
100e80a10:     	ldr	x9, [x9, #0x48]
100e80a14:     	cbz	x9, 0x100e80a3c <_impl_backend$services$subscription_gate_manifest$$$function__1__runninghub_model_id+0x16c>
100e80a18:     	mov	x0, x19
100e80a1c:     	blr	x9
100e80a20:     	sxtw	x0, w0
100e80a24:     	mov	x8, x19
100e80a28:     	cmp	x0, #0x0
100e80a2c:     	b.gt	0x100e80a88 <_impl_backend$services$subscription_gate_manifest$$$function__1__runninghub_model_id+0x1b8>
100e80a30:     	b	0x100e80a78 <_impl_backend$services$subscription_gate_manifest$$$function__1__runninghub_model_id+0x1a8>
100e80a34:     	mov	x8, x24
100e80a38:     	b	0x100e80a88 <_impl_backend$services$subscription_gate_manifest$$$function__1__runninghub_model_id+0x1b8>
100e80a3c:     	ldr	x9, [x8, #0x70]
100e80a40:     	cbz	x9, 0x100e80a4c <_impl_backend$services$subscription_gate_manifest$$$function__1__runninghub_model_id+0x17c>
100e80a44:     	ldr	x9, [x9]
100e80a48:     	cbnz	x9, 0x100e80a64 <_impl_backend$services$subscription_gate_manifest$$$function__1__runninghub_model_id+0x194>
100e80a4c:     	ldr	x9, [x8, #0x68]
100e80a50:     	mov	x8, x19
100e80a54:     	cbz	x9, 0x100e80a88 <_impl_backend$services$subscription_gate_manifest$$$function__1__runninghub_model_id+0x1b8>
100e80a58:     	ldr	x9, [x9]
100e80a5c:     	mov	x8, x19
100e80a60:     	cbz	x9, 0x100e80a88 <_impl_backend$services$subscription_gate_manifest$$$function__1__runninghub_model_id+0x1b8>
100e80a64:     	mov	x0, x19
100e80a68:     	blr	x9
100e80a6c:     	mov	x8, x19
100e80a70:     	cmp	x0, #0x0
100e80a74:     	b.gt	0x100e80a88 <_impl_backend$services$subscription_gate_manifest$$$function__1__runninghub_model_id+0x1b8>
100e80a78:     	cbnz	x0, 0x100e80b08 <_impl_backend$services$subscription_gate_manifest$$$function__1__runninghub_model_id+0x238>
100e80a7c:     	adrp	x8, 0x1025d0000 <_Nuitka_Loader_Type+0x30>
100e80a80:     	add	x8, x8, #0xf78
100e80a84:     	ldr	x8, [x8, #0x48]
100e80a88:     	mov	x0, x8
100e80a8c:     	bl	0x10256f3f4 <_BUILTIN_UNICODE1>
100e80a90:     	mov	x22, x0
100e80a94:     	cbz	x0, 0x100e80b0c <_impl_backend$services$subscription_gate_manifest$$$function__1__runninghub_model_id+0x23c>
100e80a98:     	adrp	x8, 0x102625000 <__MergedGlobals.107+0x618>
100e80a9c:     	ldr	x2, [x8, #0x460]
100e80aa0:     	mov	x0, x20
100e80aa4:     	mov	x1, x22
100e80aa8:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
100e80aac:     	mov	x23, x0
100e80ab0:     	ldr	x8, [x22]
100e80ab4:     	subs	x8, x8, #0x1
100e80ab8:     	str	x8, [x22]
100e80abc:     	b.eq	0x100e80af4 <_impl_backend$services$subscription_gate_manifest$$$function__1__runninghub_model_id+0x224>
100e80ac0:     	cbz	x23, 0x100e80b08 <_impl_backend$services$subscription_gate_manifest$$$function__1__runninghub_model_id+0x238>
100e80ac4:     	mov	w8, #0x13               ; =19
100e80ac8:     	str	w8, [x21, #0x28]
100e80acc:     	mov	x0, x20
100e80ad0:     	mov	x1, x23
100e80ad4:     	bl	0x102569fa0 <_CALL_FUNCTION_NO_ARGS>
100e80ad8:     	mov	x22, x0
100e80adc:     	ldr	x8, [x23]
100e80ae0:     	subs	x8, x8, #0x1
100e80ae4:     	str	x8, [x23]
100e80ae8:     	b.eq	0x100e80b68 <_impl_backend$services$subscription_gate_manifest$$$function__1__runninghub_model_id+0x298>
100e80aec:     	cbnz	x22, 0x100e80b7c <_impl_backend$services$subscription_gate_manifest$$$function__1__runninghub_model_id+0x2ac>
100e80af0:     	b	0x100e80b0c <_impl_backend$services$subscription_gate_manifest$$$function__1__runninghub_model_id+0x23c>
100e80af4:     	ldr	x8, [x22, #0x8]
100e80af8:     	ldr	x8, [x8, #0x30]
100e80afc:     	mov	x0, x22
100e80b00:     	blr	x8
100e80b04:     	cbnz	x23, 0x100e80ac4 <_impl_backend$services$subscription_gate_manifest$$$function__1__runninghub_model_id+0x1f4>
100e80b08:     	mov	x22, #0x0               ; =0
100e80b0c:     	ldr	q0, [x20, #0x60]
100e80b10:     	str	q0, [sp, #0x10]
100e80b14:     	ldr	x23, [x20, #0x70]
100e80b18:     	str	xzr, [x20, #0x70]
100e80b1c:     	mov	w1, #0x13               ; =19
100e80b20:     	stp	xzr, xzr, [x20, #0x60]
100e80b24:     	cbz	x23, 0x100e80cbc <_impl_backend$services$subscription_gate_manifest$$$function__1__runninghub_model_id+0x3ec>
100e80b28:     	ldr	x8, [x23, #0x18]
100e80b2c:     	cmp	x8, x21
100e80b30:     	b.eq	0x100e80b60 <_impl_backend$services$subscription_gate_manifest$$$function__1__runninghub_model_id+0x290>
100e80b34:     	mov	x0, x21
100e80b38:     	bl	0x102443930 <_MAKE_TRACEBACK>
100e80b3c:     	mov	x24, x0
100e80b40:     	str	x23, [x0, #0x10]
100e80b44:     	ldr	x8, [x23]
100e80b48:     	cbnz	x8, 0x100e80cc8 <_impl_backend$services$subscription_gate_manifest$$$function__1__runninghub_model_id+0x3f8>
100e80b4c:     	ldr	x8, [x23, #0x8]
100e80b50:     	ldr	x8, [x8, #0x30]
100e80b54:     	mov	x0, x23
100e80b58:     	blr	x8
100e80b5c:     	b	0x100e80cc8 <_impl_backend$services$subscription_gate_manifest$$$function__1__runninghub_model_id+0x3f8>
100e80b60:     	mov	x24, x23
100e80b64:     	b	0x100e80cc8 <_impl_backend$services$subscription_gate_manifest$$$function__1__runninghub_model_id+0x3f8>
100e80b68:     	ldr	x8, [x23, #0x8]
100e80b6c:     	ldr	x8, [x8, #0x30]
100e80b70:     	mov	x0, x23
100e80b74:     	blr	x8
100e80b78:     	cbz	x22, 0x100e80b0c <_impl_backend$services$subscription_gate_manifest$$$function__1__runninghub_model_id+0x23c>
100e80b7c:     	cmp	x22, x24
100e80b80:     	b.eq	0x100e80c04 <_impl_backend$services$subscription_gate_manifest$$$function__1__runninghub_model_id+0x334>
100e80b84:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100e80b88:     	ldr	x8, [x8, #0x380]
100e80b8c:     	cmp	x22, x8
100e80b90:     	b.eq	0x100e80e9c <_impl_backend$services$subscription_gate_manifest$$$function__1__runninghub_model_id+0x5cc>
100e80b94:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100e80b98:     	ldr	x8, [x8, #0x388]
100e80b9c:     	cmp	x22, x8
100e80ba0:     	b.eq	0x100e80e9c <_impl_backend$services$subscription_gate_manifest$$$function__1__runninghub_model_id+0x5cc>
100e80ba4:     	ldr	x8, [x22, #0x8]
100e80ba8:     	ldr	x9, [x8, #0x60]
100e80bac:     	cbz	x9, 0x100e80bc8 <_impl_backend$services$subscription_gate_manifest$$$function__1__runninghub_model_id+0x2f8>
100e80bb0:     	ldr	x9, [x9, #0x48]
100e80bb4:     	cbz	x9, 0x100e80bc8 <_impl_backend$services$subscription_gate_manifest$$$function__1__runninghub_model_id+0x2f8>
100e80bb8:     	mov	x0, x22
100e80bbc:     	blr	x9
100e80bc0:     	sxtw	x0, w0
100e80bc4:     	b	0x100e80bfc <_impl_backend$services$subscription_gate_manifest$$$function__1__runninghub_model_id+0x32c>
100e80bc8:     	ldr	x9, [x8, #0x70]
100e80bcc:     	cbz	x9, 0x100e80be4 <_impl_backend$services$subscription_gate_manifest$$$function__1__runninghub_model_id+0x314>
100e80bd0:     	ldr	x9, [x9]
100e80bd4:     	cbz	x9, 0x100e80be4 <_impl_backend$services$subscription_gate_manifest$$$function__1__runninghub_model_id+0x314>
100e80bd8:     	mov	x0, x22
100e80bdc:     	blr	x9
100e80be0:     	b	0x100e80bfc <_impl_backend$services$subscription_gate_manifest$$$function__1__runninghub_model_id+0x32c>
100e80be4:     	ldr	x8, [x8, #0x68]
100e80be8:     	cbz	x8, 0x100e80c04 <_impl_backend$services$subscription_gate_manifest$$$function__1__runninghub_model_id+0x334>
100e80bec:     	ldr	x8, [x8]
100e80bf0:     	cbz	x8, 0x100e80c04 <_impl_backend$services$subscription_gate_manifest$$$function__1__runninghub_model_id+0x334>
100e80bf4:     	mov	x0, x22
100e80bf8:     	blr	x8
100e80bfc:     	cmp	x0, #0x0
100e80c00:     	b.le	0x100e80e78 <_impl_backend$services$subscription_gate_manifest$$$function__1__runninghub_model_id+0x5a8>
100e80c04:     	adrp	x8, 0x102625000 <__MergedGlobals.107+0x618>
100e80c08:     	ldr	x23, [x8, #0x468]
100e80c0c:     	mov	x0, x20
100e80c10:     	mov	w1, #0x2                ; =2
100e80c14:     	bl	0x102416350 <_MAKE_TUPLE_EMPTY>
100e80c18:     	mov	x24, x0
100e80c1c:     	ldr	x8, [x23]
100e80c20:     	add	x8, x8, #0x1
100e80c24:     	str	x8, [x23]
100e80c28:     	str	x23, [x0, #0x18]
100e80c2c:     	adrp	x23, 0x1025d0000 <_Nuitka_Loader_Type+0x30>
100e80c30:     	add	x23, x23, #0xf78
100e80c34:     	ldr	x2, [x23, #0x48]
100e80c38:     	mov	x0, x20
100e80c3c:     	mov	x1, x22
100e80c40:     	bl	0x10241882c <_BUILTIN_FORMAT>
100e80c44:     	cbz	x0, 0x100e80c80 <_impl_backend$services$subscription_gate_manifest$$$function__1__runninghub_model_id+0x3b0>
100e80c48:     	str	x0, [x24, #0x20]
100e80c4c:     	ldr	x0, [x23, #0x48]
100e80c50:     	mov	x1, x24
100e80c54:     	bl	0x102592ee0 <dyld_stub_binder+0x102592ee0>
100e80c58:     	mov	x21, x0
100e80c5c:     	ldr	x8, [x24]
100e80c60:     	subs	x8, x8, #0x1
100e80c64:     	str	x8, [x24]
100e80c68:     	b.ne	0x100e80eb4 <_impl_backend$services$subscription_gate_manifest$$$function__1__runninghub_model_id+0x5e4>
100e80c6c:     	ldr	x8, [x24, #0x8]
100e80c70:     	ldr	x8, [x8, #0x30]
100e80c74:     	mov	x0, x24
100e80c78:     	blr	x8
100e80c7c:     	b	0x100e80eb4 <_impl_backend$services$subscription_gate_manifest$$$function__1__runninghub_model_id+0x5e4>
100e80c80:     	ldr	q0, [x20, #0x60]
100e80c84:     	str	q0, [sp, #0x10]
100e80c88:     	ldr	x23, [x20, #0x70]
100e80c8c:     	stp	xzr, xzr, [x20, #0x68]
100e80c90:     	str	xzr, [x20, #0x60]
100e80c94:     	ldr	x8, [x24]
100e80c98:     	subs	x8, x8, #0x1
100e80c9c:     	str	x8, [x24]
100e80ca0:     	b.ne	0x100e80cb4 <_impl_backend$services$subscription_gate_manifest$$$function__1__runninghub_model_id+0x3e4>
100e80ca4:     	ldr	x8, [x24, #0x8]
100e80ca8:     	ldr	x8, [x8, #0x30]
100e80cac:     	mov	x0, x24
100e80cb0:     	blr	x8
100e80cb4:     	mov	w1, #0x14               ; =20
100e80cb8:     	cbnz	x23, 0x100e80b28 <_impl_backend$services$subscription_gate_manifest$$$function__1__runninghub_model_id+0x258>
100e80cbc:     	mov	x0, x21
100e80cc0:     	bl	0x102443930 <_MAKE_TRACEBACK>
100e80cc4:     	mov	x24, x0
100e80cc8:     	stp	x19, x22, [sp]
100e80ccc:     	adrp	x1, 0x102599000 <dyld_stub_binder+0x102599000>
100e80cd0:     	add	x1, x1, #0x9e6
100e80cd4:     	mov	x0, x21
100e80cd8:     	bl	0x102408294 <_Nuitka_Frame_AttachLocals>
100e80cdc:     	ldr	x0, [x25, #0x360]
100e80ce0:     	cmp	x21, x0
100e80ce4:     	b.ne	0x100e80d08 <_impl_backend$services$subscription_gate_manifest$$$function__1__runninghub_model_id+0x438>
100e80ce8:     	ldr	x8, [x0]
100e80cec:     	subs	x8, x8, #0x1
100e80cf0:     	str	x8, [x0]
100e80cf4:     	b.ne	0x100e80d04 <_impl_backend$services$subscription_gate_manifest$$$function__1__runninghub_model_id+0x434>
100e80cf8:     	ldr	x8, [x0, #0x8]
100e80cfc:     	ldr	x8, [x8, #0x30]
100e80d00:     	blr	x8
100e80d04:     	str	xzr, [x25, #0x360]
100e80d08:     	ldr	x8, [x20, #0x38]
100e80d0c:     	ldr	x9, [x8, #0x8]
100e80d10:     	ldp	x21, x9, [x9, #0x28]
100e80d14:     	str	x9, [x8, #0x8]
100e80d18:     	mov	w8, #-0x1               ; =-1
100e80d1c:     	str	w8, [x21, #0x40]
100e80d20:     	ldr	x0, [x21, #0x10]
100e80d24:     	cbz	x0, 0x100e80d3c <_impl_backend$services$subscription_gate_manifest$$$function__1__runninghub_model_id+0x46c>
100e80d28:     	str	xzr, [x21, #0x10]
100e80d2c:     	ldr	x8, [x0]
100e80d30:     	subs	x8, x8, #0x1
100e80d34:     	str	x8, [x0]
100e80d38:     	b.eq	0x100e80e34 <_impl_backend$services$subscription_gate_manifest$$$function__1__runninghub_model_id+0x564>
100e80d3c:     	ldr	x8, [x21]
100e80d40:     	subs	x8, x8, #0x1
100e80d44:     	str	x8, [x21]
100e80d48:     	b.ne	0x100e80d5c <_impl_backend$services$subscription_gate_manifest$$$function__1__runninghub_model_id+0x48c>
100e80d4c:     	ldr	x8, [x21, #0x8]
100e80d50:     	ldr	x8, [x8, #0x30]
100e80d54:     	mov	x0, x21
100e80d58:     	blr	x8
100e80d5c:     	str	xzr, [x21, #0x88]
100e80d60:     	cbz	x22, 0x100e80d74 <_impl_backend$services$subscription_gate_manifest$$$function__1__runninghub_model_id+0x4a4>
100e80d64:     	ldr	x8, [x22]
100e80d68:     	subs	x8, x8, #0x1
100e80d6c:     	str	x8, [x22]
100e80d70:     	b.eq	0x100e80e54 <_impl_backend$services$subscription_gate_manifest$$$function__1__runninghub_model_id+0x584>
100e80d74:     	ldr	x8, [x19]
100e80d78:     	subs	x8, x8, #0x1
100e80d7c:     	str	x8, [x19]
100e80d80:     	b.ne	0x100e80d94 <_impl_backend$services$subscription_gate_manifest$$$function__1__runninghub_model_id+0x4c4>
100e80d84:     	ldr	x8, [x19, #0x8]
100e80d88:     	ldr	x8, [x8, #0x30]
100e80d8c:     	mov	x0, x19
100e80d90:     	blr	x8
100e80d94:     	ldp	x0, x21, [x20, #0x60]
100e80d98:     	ldr	x19, [x20, #0x70]
100e80d9c:     	ldr	q0, [sp, #0x10]
100e80da0:     	str	q0, [x20, #0x60]
100e80da4:     	str	x24, [x20, #0x70]
100e80da8:     	cbz	x0, 0x100e80dc8 <_impl_backend$services$subscription_gate_manifest$$$function__1__runninghub_model_id+0x4f8>
100e80dac:     	ldr	x8, [x0]
100e80db0:     	subs	x8, x8, #0x1
100e80db4:     	str	x8, [x0]
100e80db8:     	b.ne	0x100e80dc8 <_impl_backend$services$subscription_gate_manifest$$$function__1__runninghub_model_id+0x4f8>
100e80dbc:     	ldr	x8, [x0, #0x8]
100e80dc0:     	ldr	x8, [x8, #0x30]
100e80dc4:     	blr	x8
100e80dc8:     	cbz	x21, 0x100e80dec <_impl_backend$services$subscription_gate_manifest$$$function__1__runninghub_model_id+0x51c>
100e80dcc:     	ldr	x8, [x21]
100e80dd0:     	subs	x8, x8, #0x1
100e80dd4:     	str	x8, [x21]
100e80dd8:     	b.ne	0x100e80dec <_impl_backend$services$subscription_gate_manifest$$$function__1__runninghub_model_id+0x51c>
100e80ddc:     	ldr	x8, [x21, #0x8]
100e80de0:     	ldr	x8, [x8, #0x30]
100e80de4:     	mov	x0, x21
100e80de8:     	blr	x8
100e80dec:     	mov	x21, #0x0               ; =0
100e80df0:     	cbz	x19, 0x100e80e14 <_impl_backend$services$subscription_gate_manifest$$$function__1__runninghub_model_id+0x544>
100e80df4:     	ldr	x8, [x19]
100e80df8:     	subs	x8, x8, #0x1
100e80dfc:     	str	x8, [x19]
100e80e00:     	b.ne	0x100e80e14 <_impl_backend$services$subscription_gate_manifest$$$function__1__runninghub_model_id+0x544>
100e80e04:     	ldr	x8, [x19, #0x8]
100e80e08:     	ldr	x8, [x8, #0x30]
100e80e0c:     	mov	x0, x19
100e80e10:     	blr	x8
100e80e14:     	mov	x0, x21
100e80e18:     	ldp	x29, x30, [sp, #0x60]
100e80e1c:     	ldp	x20, x19, [sp, #0x50]
100e80e20:     	ldp	x22, x21, [sp, #0x40]
100e80e24:     	ldp	x24, x23, [sp, #0x30]
100e80e28:     	ldp	x26, x25, [sp, #0x20]
100e80e2c:     	add	sp, sp, #0x70
100e80e30:     	ret
100e80e34:     	ldr	x8, [x0, #0x8]
100e80e38:     	ldr	x8, [x8, #0x30]
100e80e3c:     	blr	x8
100e80e40:     	ldr	x8, [x21]
100e80e44:     	subs	x8, x8, #0x1
100e80e48:     	str	x8, [x21]
100e80e4c:     	b.ne	0x100e80d5c <_impl_backend$services$subscription_gate_manifest$$$function__1__runninghub_model_id+0x48c>
100e80e50:     	b	0x100e80d4c <_impl_backend$services$subscription_gate_manifest$$$function__1__runninghub_model_id+0x47c>
100e80e54:     	ldr	x8, [x22, #0x8]
100e80e58:     	ldr	x8, [x8, #0x30]
100e80e5c:     	mov	x0, x22
100e80e60:     	blr	x8
100e80e64:     	ldr	x8, [x19]
100e80e68:     	subs	x8, x8, #0x1
100e80e6c:     	str	x8, [x19]
100e80e70:     	b.ne	0x100e80d94 <_impl_backend$services$subscription_gate_manifest$$$function__1__runninghub_model_id+0x4c4>
100e80e74:     	b	0x100e80d84 <_impl_backend$services$subscription_gate_manifest$$$function__1__runninghub_model_id+0x4b4>
100e80e78:     	cbz	x0, 0x100e80e9c <_impl_backend$services$subscription_gate_manifest$$$function__1__runninghub_model_id+0x5cc>
100e80e7c:     	ldr	q0, [x20, #0x60]
100e80e80:     	str	q0, [sp, #0x10]
100e80e84:     	ldr	x23, [x20, #0x70]
100e80e88:     	str	xzr, [x20, #0x70]
100e80e8c:     	mov	w1, #0x14               ; =20
100e80e90:     	stp	xzr, xzr, [x20, #0x60]
100e80e94:     	cbnz	x23, 0x100e80b28 <_impl_backend$services$subscription_gate_manifest$$$function__1__runninghub_model_id+0x258>
100e80e98:     	b	0x100e80cbc <_impl_backend$services$subscription_gate_manifest$$$function__1__runninghub_model_id+0x3ec>
100e80e9c:     	adrp	x8, 0x1025d0000 <_Nuitka_Loader_Type+0x30>
100e80ea0:     	add	x8, x8, #0xf78
100e80ea4:     	ldr	x21, [x8, #0x48]
100e80ea8:     	ldr	x8, [x21]
100e80eac:     	add	x8, x8, #0x1
100e80eb0:     	str	x8, [x21]
100e80eb4:     	ldr	x8, [x20, #0x38]
100e80eb8:     	ldr	x9, [x8, #0x8]
100e80ebc:     	ldp	x20, x9, [x9, #0x28]
100e80ec0:     	str	x9, [x8, #0x8]
100e80ec4:     	mov	w8, #-0x1               ; =-1
100e80ec8:     	str	w8, [x20, #0x40]
100e80ecc:     	ldr	x0, [x20, #0x10]
100e80ed0:     	cbz	x0, 0x100e80ef4 <_impl_backend$services$subscription_gate_manifest$$$function__1__runninghub_model_id+0x624>
100e80ed4:     	str	xzr, [x20, #0x10]
100e80ed8:     	ldr	x8, [x0]
100e80edc:     	subs	x8, x8, #0x1
100e80ee0:     	str	x8, [x0]
100e80ee4:     	b.ne	0x100e80ef4 <_impl_backend$services$subscription_gate_manifest$$$function__1__runninghub_model_id+0x624>
100e80ee8:     	ldr	x8, [x0, #0x8]
100e80eec:     	ldr	x8, [x8, #0x30]
100e80ef0:     	blr	x8
100e80ef4:     	ldr	x8, [x20]
100e80ef8:     	subs	x8, x8, #0x1
100e80efc:     	str	x8, [x20]
100e80f00:     	b.ne	0x100e80f14 <_impl_backend$services$subscription_gate_manifest$$$function__1__runninghub_model_id+0x644>
100e80f04:     	ldr	x8, [x20, #0x8]
100e80f08:     	ldr	x8, [x8, #0x30]
100e80f0c:     	mov	x0, x20
100e80f10:     	blr	x8
100e80f14:     	str	xzr, [x20, #0x88]
100e80f18:     	ldr	x8, [x22]
100e80f1c:     	subs	x8, x8, #0x1
100e80f20:     	str	x8, [x22]
100e80f24:     	b.ne	0x100e80df4 <_impl_backend$services$subscription_gate_manifest$$$function__1__runninghub_model_id+0x524>
100e80f28:     	ldr	x8, [x22, #0x8]
100e80f2c:     	ldr	x8, [x8, #0x30]
100e80f30:     	mov	x0, x22
100e80f34:     	blr	x8
100e80f38:     	b	0x100e80df4 <_impl_backend$services$subscription_gate_manifest$$$function__1__runninghub_model_id+0x524>

0000000100e80f3c <_impl_backend$services$subscription_gate_manifest$$$function__2__string_tuple>:
100e80f3c:     	sub	sp, sp, #0x100
100e80f40:     	stp	x28, x27, [sp, #0xa0]
100e80f44:     	stp	x26, x25, [sp, #0xb0]
100e80f48:     	stp	x24, x23, [sp, #0xc0]
100e80f4c:     	stp	x22, x21, [sp, #0xd0]
100e80f50:     	stp	x20, x19, [sp, #0xe0]
100e80f54:     	stp	x29, x30, [sp, #0xf0]
100e80f58:     	add	x29, sp, #0xf0
100e80f5c:     	mov	x21, x0
100e80f60:     	ldp	x20, x19, [x2]
100e80f64:     	stp	xzr, xzr, [x29, #-0x70]
100e80f68:     	stur	xzr, [x29, #-0x60]
100e80f6c:     	adrp	x26, 0x102625000 <__MergedGlobals.107+0x618>
100e80f70:     	ldr	x23, [x26, #0x368]
100e80f74:     	cbz	x23, 0x100e80fb4 <_impl_backend$services$subscription_gate_manifest$$$function__2__string_tuple+0x78>
100e80f78:     	ldr	x8, [x23]
100e80f7c:     	cmp	x8, #0x2
100e80f80:     	b.lt	0x100e80f90 <_impl_backend$services$subscription_gate_manifest$$$function__2__string_tuple+0x54>
100e80f84:     	sub	x8, x8, #0x1
100e80f88:     	str	x8, [x23]
100e80f8c:     	b	0x100e80fb4 <_impl_backend$services$subscription_gate_manifest$$$function__2__string_tuple+0x78>
100e80f90:     	ldr	x9, [x23, #0x10]
100e80f94:     	cbz	x9, 0x100e80fdc <_impl_backend$services$subscription_gate_manifest$$$function__2__string_tuple+0xa0>
100e80f98:     	subs	x8, x8, #0x1
100e80f9c:     	str	x8, [x23]
100e80fa0:     	b.ne	0x100e80fb4 <_impl_backend$services$subscription_gate_manifest$$$function__2__string_tuple+0x78>
100e80fa4:     	ldr	x8, [x23, #0x8]
100e80fa8:     	ldr	x8, [x8, #0x30]
100e80fac:     	mov	x0, x23
100e80fb0:     	blr	x8
100e80fb4:     	adrp	x22, 0x102625000 <__MergedGlobals.107+0x618>
100e80fb8:     	add	x22, x22, #0x318
100e80fbc:     	ldr	x1, [x22]
100e80fc0:     	adrp	x8, 0x1025d1000 <_global_constants+0x88>
100e80fc4:     	ldr	x2, [x8, #0xe20]
100e80fc8:     	mov	x0, x21
100e80fcc:     	mov	w3, #0x28               ; =40
100e80fd0:     	bl	0x102407d40 <_MAKE_FUNCTION_FRAME>
100e80fd4:     	mov	x23, x0
100e80fd8:     	str	x0, [x22, #0x50]
100e80fdc:     	ldr	x9, [x21, #0x38]
100e80fe0:     	add	x10, x23, #0x58
100e80fe4:     	ldr	x8, [x9, #0x8]
100e80fe8:     	str	x8, [x23, #0x88]
100e80fec:     	str	x10, [x9, #0x8]
100e80ff0:     	cbz	x8, 0x100e8103c <_impl_backend$services$subscription_gate_manifest$$$function__2__string_tuple+0x100>
100e80ff4:     	ldrb	w9, [x8, #0x45]
100e80ff8:     	cmp	w9, #0x1
100e80ffc:     	b.eq	0x100e8101c <_impl_backend$services$subscription_gate_manifest$$$function__2__string_tuple+0xe0>
100e81000:     	ldr	x9, [x8, #0x38]
100e81004:     	ldr	x10, [x8, #0x20]
100e81008:     	ldrsw	x11, [x10, #0xa8]
100e8100c:     	add	x10, x10, x11, lsl #1
100e81010:     	add	x10, x10, #0xb8
100e81014:     	cmp	x9, x10
100e81018:     	b.lo	0x100e8103c <_impl_backend$services$subscription_gate_manifest$$$function__2__string_tuple+0x100>
100e8101c:     	ldr	x9, [x23, #0x80]
100e81020:     	cbz	x9, 0x100e8103c <_impl_backend$services$subscription_gate_manifest$$$function__2__string_tuple+0x100>
100e81024:     	ldr	x8, [x8, #0x28]
100e81028:     	str	x8, [x9, #0x10]
100e8102c:     	cbz	x8, 0x100e8103c <_impl_backend$services$subscription_gate_manifest$$$function__2__string_tuple+0x100>
100e81030:     	ldr	x9, [x8]
100e81034:     	add	x9, x9, #0x1
100e81038:     	str	x9, [x8]
100e8103c:     	str	wzr, [x23, #0x40]
100e81040:     	ldr	x8, [x23]
100e81044:     	add	x8, x8, #0x1
100e81048:     	str	x8, [x23]
100e8104c:     	adrp	x8, 0x102625000 <__MergedGlobals.107+0x618>
100e81050:     	ldr	x1, [x8, #0x470]
100e81054:     	mov	x0, x20
100e81058:     	bl	0x102592cc4 <dyld_stub_binder+0x102592cc4>
100e8105c:     	cbz	w0, 0x100e810c8 <_impl_backend$services$subscription_gate_manifest$$$function__2__string_tuple+0x18c>
100e81060:     	cmn	w0, #0x1
100e81064:     	b.ne	0x100e814cc <_impl_backend$services$subscription_gate_manifest$$$function__2__string_tuple+0x590>
100e81068:     	mov	x24, #0x0               ; =0
100e8106c:     	mov	x27, #0x0               ; =0
100e81070:     	mov	x22, #0x0               ; =0
100e81074:     	ldr	q0, [x21, #0x60]
100e81078:     	stur	q0, [x29, #-0x70]
100e8107c:     	ldr	x8, [x21, #0x70]
100e81080:     	stur	x8, [x29, #-0x60]
100e81084:     	stp	xzr, xzr, [x21, #0x68]
100e81088:     	str	xzr, [x21, #0x60]
100e8108c:     	mov	w1, #0x18               ; =24
100e81090:     	ldur	x25, [x29, #-0x60]
100e81094:     	cbz	x25, 0x100e811b4 <_impl_backend$services$subscription_gate_manifest$$$function__2__string_tuple+0x278>
100e81098:     	ldr	x8, [x25, #0x18]
100e8109c:     	cmp	x8, x23
100e810a0:     	b.eq	0x100e811f0 <_impl_backend$services$subscription_gate_manifest$$$function__2__string_tuple+0x2b4>
100e810a4:     	mov	x0, x23
100e810a8:     	bl	0x102443930 <_MAKE_TRACEBACK>
100e810ac:     	str	x25, [x0, #0x10]
100e810b0:     	ldr	x8, [x25]
100e810b4:     	add	x8, x8, #0x1
100e810b8:     	str	x8, [x25]
100e810bc:     	ldur	x8, [x29, #-0x60]
100e810c0:     	cbnz	x8, 0x100e811c4 <_impl_backend$services$subscription_gate_manifest$$$function__2__string_tuple+0x288>
100e810c4:     	b	0x100e811ec <_impl_backend$services$subscription_gate_manifest$$$function__2__string_tuple+0x2b0>
100e810c8:     	mov	x24, #0x0               ; =0
100e810cc:     	mov	x27, #0x0               ; =0
100e810d0:     	mov	x22, #0x0               ; =0
100e810d4:     	adrp	x8, 0x1025d0000 <_Nuitka_Loader_Type+0x30>
100e810d8:     	add	x8, x8, #0xf78
100e810dc:     	ldr	x25, [x8]
100e810e0:     	ldr	x8, [x25]
100e810e4:     	add	x8, x8, #0x1
100e810e8:     	str	x8, [x25]
100e810ec:     	ldr	x8, [x21, #0x38]
100e810f0:     	ldr	x9, [x8, #0x8]
100e810f4:     	ldp	x21, x9, [x9, #0x28]
100e810f8:     	str	x9, [x8, #0x8]
100e810fc:     	mov	w8, #-0x1               ; =-1
100e81100:     	str	w8, [x21, #0x40]
100e81104:     	ldr	x0, [x21, #0x10]
100e81108:     	cbz	x0, 0x100e81120 <_impl_backend$services$subscription_gate_manifest$$$function__2__string_tuple+0x1e4>
100e8110c:     	str	xzr, [x21, #0x10]
100e81110:     	ldr	x8, [x0]
100e81114:     	subs	x8, x8, #0x1
100e81118:     	str	x8, [x0]
100e8111c:     	b.eq	0x100e81420 <_impl_backend$services$subscription_gate_manifest$$$function__2__string_tuple+0x4e4>
100e81120:     	ldr	x8, [x21]
100e81124:     	subs	x8, x8, #0x1
100e81128:     	str	x8, [x21]
100e8112c:     	b.ne	0x100e81140 <_impl_backend$services$subscription_gate_manifest$$$function__2__string_tuple+0x204>
100e81130:     	ldr	x8, [x21, #0x8]
100e81134:     	ldr	x8, [x8, #0x30]
100e81138:     	mov	x0, x21
100e8113c:     	blr	x8
100e81140:     	str	xzr, [x21, #0x88]
100e81144:     	cbz	x22, 0x100e81168 <_impl_backend$services$subscription_gate_manifest$$$function__2__string_tuple+0x22c>
100e81148:     	ldr	x8, [x22]
100e8114c:     	subs	x8, x8, #0x1
100e81150:     	str	x8, [x22]
100e81154:     	b.ne	0x100e81168 <_impl_backend$services$subscription_gate_manifest$$$function__2__string_tuple+0x22c>
100e81158:     	ldr	x8, [x22, #0x8]
100e8115c:     	ldr	x8, [x8, #0x30]
100e81160:     	mov	x0, x22
100e81164:     	blr	x8
100e81168:     	cbz	x27, 0x100e8117c <_impl_backend$services$subscription_gate_manifest$$$function__2__string_tuple+0x240>
100e8116c:     	ldr	x8, [x27]
100e81170:     	subs	x8, x8, #0x1
100e81174:     	str	x8, [x27]
100e81178:     	b.eq	0x100e81440 <_impl_backend$services$subscription_gate_manifest$$$function__2__string_tuple+0x504>
100e8117c:     	cbz	x24, 0x100e81190 <_impl_backend$services$subscription_gate_manifest$$$function__2__string_tuple+0x254>
100e81180:     	ldr	x8, [x24]
100e81184:     	subs	x8, x8, #0x1
100e81188:     	str	x8, [x24]
100e8118c:     	b.eq	0x100e81458 <_impl_backend$services$subscription_gate_manifest$$$function__2__string_tuple+0x51c>
100e81190:     	ldr	x8, [x20]
100e81194:     	subs	x8, x8, #0x1
100e81198:     	str	x8, [x20]
100e8119c:     	b.eq	0x100e81478 <_impl_backend$services$subscription_gate_manifest$$$function__2__string_tuple+0x53c>
100e811a0:     	ldr	x8, [x19]
100e811a4:     	subs	x8, x8, #0x1
100e811a8:     	str	x8, [x19]
100e811ac:     	b.ne	0x100e814a8 <_impl_backend$services$subscription_gate_manifest$$$function__2__string_tuple+0x56c>
100e811b0:     	b	0x100e81498 <_impl_backend$services$subscription_gate_manifest$$$function__2__string_tuple+0x55c>
100e811b4:     	mov	x0, x23
100e811b8:     	bl	0x102443930 <_MAKE_TRACEBACK>
100e811bc:     	ldur	x8, [x29, #-0x60]
100e811c0:     	cbz	x8, 0x100e811ec <_impl_backend$services$subscription_gate_manifest$$$function__2__string_tuple+0x2b0>
100e811c4:     	ldr	x9, [x8]
100e811c8:     	subs	x9, x9, #0x1
100e811cc:     	str	x9, [x8]
100e811d0:     	b.ne	0x100e811ec <_impl_backend$services$subscription_gate_manifest$$$function__2__string_tuple+0x2b0>
100e811d4:     	ldr	x9, [x8, #0x8]
100e811d8:     	ldr	x9, [x9, #0x30]
100e811dc:     	mov	x25, x0
100e811e0:     	mov	x0, x8
100e811e4:     	blr	x9
100e811e8:     	mov	x0, x25
100e811ec:     	stur	x0, [x29, #-0x60]
100e811f0:     	stp	x27, x24, [sp, #0x18]
100e811f4:     	stp	x19, x22, [sp, #0x8]
100e811f8:     	str	x20, [sp]
100e811fc:     	adrp	x1, 0x102599000 <dyld_stub_binder+0x102599000>
100e81200:     	add	x1, x1, #0xbcc
100e81204:     	mov	x0, x23
100e81208:     	bl	0x102408294 <_Nuitka_Frame_AttachLocals>
100e8120c:     	ldr	x0, [x26, #0x368]
100e81210:     	cmp	x23, x0
100e81214:     	b.ne	0x100e81238 <_impl_backend$services$subscription_gate_manifest$$$function__2__string_tuple+0x2fc>
100e81218:     	ldr	x8, [x0]
100e8121c:     	subs	x8, x8, #0x1
100e81220:     	str	x8, [x0]
100e81224:     	b.ne	0x100e81234 <_impl_backend$services$subscription_gate_manifest$$$function__2__string_tuple+0x2f8>
100e81228:     	ldr	x8, [x0, #0x8]
100e8122c:     	ldr	x8, [x8, #0x30]
100e81230:     	blr	x8
100e81234:     	str	xzr, [x26, #0x368]
100e81238:     	ldr	x8, [x21, #0x38]
100e8123c:     	ldr	x9, [x8, #0x8]
100e81240:     	ldp	x23, x9, [x9, #0x28]
100e81244:     	str	x9, [x8, #0x8]
100e81248:     	mov	w8, #-0x1               ; =-1
100e8124c:     	str	w8, [x23, #0x40]
100e81250:     	ldr	x0, [x23, #0x10]
100e81254:     	cbz	x0, 0x100e8126c <_impl_backend$services$subscription_gate_manifest$$$function__2__string_tuple+0x330>
100e81258:     	str	xzr, [x23, #0x10]
100e8125c:     	ldr	x8, [x0]
100e81260:     	subs	x8, x8, #0x1
100e81264:     	str	x8, [x0]
100e81268:     	b.eq	0x100e81400 <_impl_backend$services$subscription_gate_manifest$$$function__2__string_tuple+0x4c4>
100e8126c:     	ldr	x8, [x23]
100e81270:     	subs	x8, x8, #0x1
100e81274:     	str	x8, [x23]
100e81278:     	b.ne	0x100e8128c <_impl_backend$services$subscription_gate_manifest$$$function__2__string_tuple+0x350>
100e8127c:     	ldr	x8, [x23, #0x8]
100e81280:     	ldr	x8, [x8, #0x30]
100e81284:     	mov	x0, x23
100e81288:     	blr	x8
100e8128c:     	str	xzr, [x23, #0x88]
100e81290:     	ldur	q0, [x29, #-0x70]
100e81294:     	str	q0, [sp, #0x40]
100e81298:     	ldur	x8, [x29, #-0x60]
100e8129c:     	str	x8, [sp, #0x50]
100e812a0:     	stp	xzr, xzr, [x29, #-0x70]
100e812a4:     	stur	xzr, [x29, #-0x60]
100e812a8:     	cbz	x22, 0x100e812cc <_impl_backend$services$subscription_gate_manifest$$$function__2__string_tuple+0x390>
100e812ac:     	ldr	x8, [x22]
100e812b0:     	subs	x8, x8, #0x1
100e812b4:     	str	x8, [x22]
100e812b8:     	b.ne	0x100e812cc <_impl_backend$services$subscription_gate_manifest$$$function__2__string_tuple+0x390>
100e812bc:     	ldr	x8, [x22, #0x8]
100e812c0:     	ldr	x8, [x8, #0x30]
100e812c4:     	mov	x0, x22
100e812c8:     	blr	x8
100e812cc:     	cbz	x27, 0x100e812f0 <_impl_backend$services$subscription_gate_manifest$$$function__2__string_tuple+0x3b4>
100e812d0:     	ldr	x8, [x27]
100e812d4:     	subs	x8, x8, #0x1
100e812d8:     	str	x8, [x27]
100e812dc:     	b.ne	0x100e812f0 <_impl_backend$services$subscription_gate_manifest$$$function__2__string_tuple+0x3b4>
100e812e0:     	ldr	x8, [x27, #0x8]
100e812e4:     	ldr	x8, [x8, #0x30]
100e812e8:     	mov	x0, x27
100e812ec:     	blr	x8
100e812f0:     	cbz	x24, 0x100e81314 <_impl_backend$services$subscription_gate_manifest$$$function__2__string_tuple+0x3d8>
100e812f4:     	ldr	x8, [x24]
100e812f8:     	subs	x8, x8, #0x1
100e812fc:     	str	x8, [x24]
100e81300:     	b.ne	0x100e81314 <_impl_backend$services$subscription_gate_manifest$$$function__2__string_tuple+0x3d8>
100e81304:     	ldr	x8, [x24, #0x8]
100e81308:     	ldr	x8, [x8, #0x30]
100e8130c:     	mov	x0, x24
100e81310:     	blr	x8
100e81314:     	ldr	q0, [sp, #0x40]
100e81318:     	stur	q0, [x29, #-0x70]
100e8131c:     	ldr	x8, [sp, #0x50]
100e81320:     	stur	x8, [x29, #-0x60]
100e81324:     	ldr	x8, [x20]
100e81328:     	subs	x8, x8, #0x1
100e8132c:     	str	x8, [x20]
100e81330:     	b.eq	0x100e813cc <_impl_backend$services$subscription_gate_manifest$$$function__2__string_tuple+0x490>
100e81334:     	ldr	x8, [x19]
100e81338:     	subs	x8, x8, #0x1
100e8133c:     	str	x8, [x19]
100e81340:     	b.eq	0x100e813ec <_impl_backend$services$subscription_gate_manifest$$$function__2__string_tuple+0x4b0>
100e81344:     	ldur	x8, [x29, #-0x60]
100e81348:     	ldp	x0, x20, [x21, #0x60]
100e8134c:     	ldr	x19, [x21, #0x70]
100e81350:     	ldur	q0, [x29, #-0x70]
100e81354:     	str	q0, [x21, #0x60]
100e81358:     	str	x8, [x21, #0x70]
100e8135c:     	cbz	x0, 0x100e8137c <_impl_backend$services$subscription_gate_manifest$$$function__2__string_tuple+0x440>
100e81360:     	ldr	x8, [x0]
100e81364:     	subs	x8, x8, #0x1
100e81368:     	str	x8, [x0]
100e8136c:     	b.ne	0x100e8137c <_impl_backend$services$subscription_gate_manifest$$$function__2__string_tuple+0x440>
100e81370:     	ldr	x8, [x0, #0x8]
100e81374:     	ldr	x8, [x8, #0x30]
100e81378:     	blr	x8
100e8137c:     	cbz	x20, 0x100e813a0 <_impl_backend$services$subscription_gate_manifest$$$function__2__string_tuple+0x464>
100e81380:     	ldr	x8, [x20]
100e81384:     	subs	x8, x8, #0x1
100e81388:     	str	x8, [x20]
100e8138c:     	b.ne	0x100e813a0 <_impl_backend$services$subscription_gate_manifest$$$function__2__string_tuple+0x464>
100e81390:     	ldr	x8, [x20, #0x8]
100e81394:     	ldr	x8, [x8, #0x30]
100e81398:     	mov	x0, x20
100e8139c:     	blr	x8
100e813a0:     	cbz	x19, 0x100e813c4 <_impl_backend$services$subscription_gate_manifest$$$function__2__string_tuple+0x488>
100e813a4:     	ldr	x8, [x19]
100e813a8:     	subs	x8, x8, #0x1
100e813ac:     	str	x8, [x19]
100e813b0:     	b.ne	0x100e813c4 <_impl_backend$services$subscription_gate_manifest$$$function__2__string_tuple+0x488>
100e813b4:     	ldr	x8, [x19, #0x8]
100e813b8:     	ldr	x8, [x8, #0x30]
100e813bc:     	mov	x0, x19
100e813c0:     	blr	x8
100e813c4:     	mov	x25, #0x0               ; =0
100e813c8:     	b	0x100e814a8 <_impl_backend$services$subscription_gate_manifest$$$function__2__string_tuple+0x56c>
100e813cc:     	ldr	x8, [x20, #0x8]
100e813d0:     	ldr	x8, [x8, #0x30]
100e813d4:     	mov	x0, x20
100e813d8:     	blr	x8
100e813dc:     	ldr	x8, [x19]
100e813e0:     	subs	x8, x8, #0x1
100e813e4:     	str	x8, [x19]
100e813e8:     	b.ne	0x100e81344 <_impl_backend$services$subscription_gate_manifest$$$function__2__string_tuple+0x408>
100e813ec:     	ldr	x8, [x19, #0x8]
100e813f0:     	ldr	x8, [x8, #0x30]
100e813f4:     	mov	x0, x19
100e813f8:     	blr	x8
100e813fc:     	b	0x100e81344 <_impl_backend$services$subscription_gate_manifest$$$function__2__string_tuple+0x408>
100e81400:     	ldr	x8, [x0, #0x8]
100e81404:     	ldr	x8, [x8, #0x30]
100e81408:     	blr	x8
100e8140c:     	ldr	x8, [x23]
100e81410:     	subs	x8, x8, #0x1
100e81414:     	str	x8, [x23]
100e81418:     	b.ne	0x100e8128c <_impl_backend$services$subscription_gate_manifest$$$function__2__string_tuple+0x350>
100e8141c:     	b	0x100e8127c <_impl_backend$services$subscription_gate_manifest$$$function__2__string_tuple+0x340>
100e81420:     	ldr	x8, [x0, #0x8]
100e81424:     	ldr	x8, [x8, #0x30]
100e81428:     	blr	x8
100e8142c:     	ldr	x8, [x21]
100e81430:     	subs	x8, x8, #0x1
100e81434:     	str	x8, [x21]
100e81438:     	b.ne	0x100e81140 <_impl_backend$services$subscription_gate_manifest$$$function__2__string_tuple+0x204>
100e8143c:     	b	0x100e81130 <_impl_backend$services$subscription_gate_manifest$$$function__2__string_tuple+0x1f4>
100e81440:     	ldr	x8, [x27, #0x8]
100e81444:     	ldr	x8, [x8, #0x30]
100e81448:     	mov	x0, x27
100e8144c:     	blr	x8
100e81450:     	cbnz	x24, 0x100e81180 <_impl_backend$services$subscription_gate_manifest$$$function__2__string_tuple+0x244>
100e81454:     	b	0x100e81190 <_impl_backend$services$subscription_gate_manifest$$$function__2__string_tuple+0x254>
100e81458:     	ldr	x8, [x24, #0x8]
100e8145c:     	ldr	x8, [x8, #0x30]
100e81460:     	mov	x0, x24
100e81464:     	blr	x8
100e81468:     	ldr	x8, [x20]
100e8146c:     	subs	x8, x8, #0x1
100e81470:     	str	x8, [x20]
100e81474:     	b.ne	0x100e811a0 <_impl_backend$services$subscription_gate_manifest$$$function__2__string_tuple+0x264>
100e81478:     	ldr	x8, [x20, #0x8]
100e8147c:     	ldr	x8, [x8, #0x30]
100e81480:     	mov	x0, x20
100e81484:     	blr	x8
100e81488:     	ldr	x8, [x19]
100e8148c:     	subs	x8, x8, #0x1
100e81490:     	str	x8, [x19]
100e81494:     	b.ne	0x100e814a8 <_impl_backend$services$subscription_gate_manifest$$$function__2__string_tuple+0x56c>
100e81498:     	ldr	x8, [x19, #0x8]
100e8149c:     	ldr	x8, [x8, #0x30]
100e814a0:     	mov	x0, x19
100e814a4:     	blr	x8
100e814a8:     	mov	x0, x25
100e814ac:     	ldp	x29, x30, [sp, #0xf0]
100e814b0:     	ldp	x20, x19, [sp, #0xe0]
100e814b4:     	ldp	x22, x21, [sp, #0xd0]
100e814b8:     	ldp	x24, x23, [sp, #0xc0]
100e814bc:     	ldp	x26, x25, [sp, #0xb0]
100e814c0:     	ldp	x28, x27, [sp, #0xa0]
100e814c4:     	add	sp, sp, #0x100
100e814c8:     	ret
100e814cc:     	mov	x0, x21
100e814d0:     	mov	x1, #0x0                ; =0
100e814d4:     	bl	0x102411438 <_MAKE_LIST_EMPTY>
100e814d8:     	mov	x22, x0
100e814dc:     	mov	x0, x20
100e814e0:     	bl	0x1024c43b8 <_MAKE_ITERATOR>
100e814e4:     	cbz	x0, 0x100e81924 <_impl_backend$services$subscription_gate_manifest$$$function__2__string_tuple+0x9e8>
100e814e8:     	mov	x25, x0
100e814ec:     	mov	x24, #0x0               ; =0
100e814f0:     	mov	x27, #0x0               ; =0
100e814f4:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100e814f8:     	ldr	x8, [x8, #0x380]
100e814fc:     	cmp	x19, x8
100e81500:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100e81504:     	ldr	x8, [x8, #0x388]
100e81508:     	ccmp	x19, x8, #0x4, ne
100e8150c:     	adrp	x28, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100e81510:     	ldr	x28, [x28, #0x3a0]
100e81514:     	cset	w8, eq
100e81518:     	str	w8, [sp, #0x34]
100e8151c:     	str	x0, [sp, #0x38]
100e81520:     	b	0x100e81530 <_impl_backend$services$subscription_gate_manifest$$$function__2__string_tuple+0x5f4>
100e81524:     	ldr	x1, [x21, #0x90]
100e81528:     	mov	x27, x26
100e8152c:     	cbnz	x1, 0x100e81be0 <_impl_backend$services$subscription_gate_manifest$$$function__2__string_tuple+0xca4>
100e81530:     	ldr	x8, [x25, #0x8]
100e81534:     	ldr	x8, [x8, #0xe0]
100e81538:     	cbz	x8, 0x100e81ac4 <_impl_backend$services$subscription_gate_manifest$$$function__2__string_tuple+0xb88>
100e8153c:     	mov	x0, x25
100e81540:     	blr	x8
100e81544:     	cbz	x0, 0x100e81ad4 <_impl_backend$services$subscription_gate_manifest$$$function__2__string_tuple+0xb98>
100e81548:     	mov	x26, x0
100e8154c:     	cbz	x27, 0x100e815a0 <_impl_backend$services$subscription_gate_manifest$$$function__2__string_tuple+0x664>
100e81550:     	ldr	x8, [x27]
100e81554:     	subs	x8, x8, #0x1
100e81558:     	str	x8, [x27]
100e8155c:     	b.ne	0x100e81570 <_impl_backend$services$subscription_gate_manifest$$$function__2__string_tuple+0x634>
100e81560:     	ldr	x8, [x27, #0x8]
100e81564:     	ldr	x8, [x8, #0x30]
100e81568:     	mov	x0, x27
100e8156c:     	blr	x8
100e81570:     	ldr	x8, [x26]
100e81574:     	add	x8, x8, #0x1
100e81578:     	str	x8, [x26]
100e8157c:     	ldr	x8, [x27]
100e81580:     	subs	x8, x8, #0x1
100e81584:     	str	x8, [x27]
100e81588:     	b.ne	0x100e815ac <_impl_backend$services$subscription_gate_manifest$$$function__2__string_tuple+0x670>
100e8158c:     	ldr	x8, [x27, #0x8]
100e81590:     	ldr	x8, [x8, #0x30]
100e81594:     	mov	x0, x27
100e81598:     	blr	x8
100e8159c:     	b	0x100e815ac <_impl_backend$services$subscription_gate_manifest$$$function__2__string_tuple+0x670>
100e815a0:     	ldr	x8, [x26]
100e815a4:     	add	x8, x8, #0x1
100e815a8:     	str	x8, [x26]
100e815ac:     	cmp	x26, x28
100e815b0:     	b.eq	0x100e815f4 <_impl_backend$services$subscription_gate_manifest$$$function__2__string_tuple+0x6b8>
100e815b4:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100e815b8:     	ldr	x8, [x8, #0x380]
100e815bc:     	cmp	x26, x8
100e815c0:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100e815c4:     	ldr	x8, [x8, #0x388]
100e815c8:     	ccmp	x26, x8, #0x4, ne
100e815cc:     	b.eq	0x100e8163c <_impl_backend$services$subscription_gate_manifest$$$function__2__string_tuple+0x700>
100e815d0:     	ldr	x8, [x26, #0x8]
100e815d4:     	ldr	x9, [x8, #0x60]
100e815d8:     	cbz	x9, 0x100e815fc <_impl_backend$services$subscription_gate_manifest$$$function__2__string_tuple+0x6c0>
100e815dc:     	ldr	x9, [x9, #0x48]
100e815e0:     	cbz	x9, 0x100e815fc <_impl_backend$services$subscription_gate_manifest$$$function__2__string_tuple+0x6c0>
100e815e4:     	mov	x0, x26
100e815e8:     	blr	x9
100e815ec:     	sxtw	x0, w0
100e815f0:     	b	0x100e8162c <_impl_backend$services$subscription_gate_manifest$$$function__2__string_tuple+0x6f0>
100e815f4:     	mov	x8, x28
100e815f8:     	b	0x100e81648 <_impl_backend$services$subscription_gate_manifest$$$function__2__string_tuple+0x70c>
100e815fc:     	ldr	x9, [x8, #0x70]
100e81600:     	cbz	x9, 0x100e8160c <_impl_backend$services$subscription_gate_manifest$$$function__2__string_tuple+0x6d0>
100e81604:     	ldr	x9, [x9]
100e81608:     	cbnz	x9, 0x100e81624 <_impl_backend$services$subscription_gate_manifest$$$function__2__string_tuple+0x6e8>
100e8160c:     	ldr	x9, [x8, #0x68]
100e81610:     	mov	x8, x26
100e81614:     	cbz	x9, 0x100e81648 <_impl_backend$services$subscription_gate_manifest$$$function__2__string_tuple+0x70c>
100e81618:     	ldr	x9, [x9]
100e8161c:     	mov	x8, x26
100e81620:     	cbz	x9, 0x100e81648 <_impl_backend$services$subscription_gate_manifest$$$function__2__string_tuple+0x70c>
100e81624:     	mov	x0, x26
100e81628:     	blr	x9
100e8162c:     	mov	x8, x26
100e81630:     	cmp	x0, #0x0
100e81634:     	b.gt	0x100e81648 <_impl_backend$services$subscription_gate_manifest$$$function__2__string_tuple+0x70c>
100e81638:     	cbnz	x0, 0x100e81970 <_impl_backend$services$subscription_gate_manifest$$$function__2__string_tuple+0xa34>
100e8163c:     	adrp	x8, 0x1025d0000 <_Nuitka_Loader_Type+0x30>
100e81640:     	add	x8, x8, #0xf78
100e81644:     	ldr	x8, [x8, #0x48]
100e81648:     	mov	x0, x8
100e8164c:     	bl	0x10256f3f4 <_BUILTIN_UNICODE1>
100e81650:     	cbz	x0, 0x100e81970 <_impl_backend$services$subscription_gate_manifest$$$function__2__string_tuple+0xa34>
100e81654:     	mov	x27, x0
100e81658:     	mov	x25, x28
100e8165c:     	adrp	x8, 0x102625000 <__MergedGlobals.107+0x618>
100e81660:     	ldr	x2, [x8, #0x460]
100e81664:     	mov	x0, x21
100e81668:     	mov	x1, x27
100e8166c:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
100e81670:     	mov	x28, x0
100e81674:     	ldr	x8, [x27]
100e81678:     	subs	x8, x8, #0x1
100e8167c:     	str	x8, [x27]
100e81680:     	b.ne	0x100e81694 <_impl_backend$services$subscription_gate_manifest$$$function__2__string_tuple+0x758>
100e81684:     	ldr	x8, [x27, #0x8]
100e81688:     	ldr	x8, [x8, #0x30]
100e8168c:     	mov	x0, x27
100e81690:     	blr	x8
100e81694:     	cbz	x28, 0x100e8194c <_impl_backend$services$subscription_gate_manifest$$$function__2__string_tuple+0xa10>
100e81698:     	mov	w8, #0x1c               ; =28
100e8169c:     	str	w8, [x23, #0x28]
100e816a0:     	mov	x0, x21
100e816a4:     	mov	x1, x28
100e816a8:     	bl	0x102569fa0 <_CALL_FUNCTION_NO_ARGS>
100e816ac:     	mov	x27, x0
100e816b0:     	ldr	x8, [x28]
100e816b4:     	subs	x8, x8, #0x1
100e816b8:     	str	x8, [x28]
100e816bc:     	b.ne	0x100e816d0 <_impl_backend$services$subscription_gate_manifest$$$function__2__string_tuple+0x794>
100e816c0:     	ldr	x8, [x28, #0x8]
100e816c4:     	ldr	x8, [x8, #0x30]
100e816c8:     	mov	x0, x28
100e816cc:     	blr	x8
100e816d0:     	cbz	x27, 0x100e8194c <_impl_backend$services$subscription_gate_manifest$$$function__2__string_tuple+0xa10>
100e816d4:     	cbz	x24, 0x100e816f8 <_impl_backend$services$subscription_gate_manifest$$$function__2__string_tuple+0x7bc>
100e816d8:     	ldr	x8, [x24]
100e816dc:     	subs	x8, x8, #0x1
100e816e0:     	str	x8, [x24]
100e816e4:     	b.ne	0x100e816f8 <_impl_backend$services$subscription_gate_manifest$$$function__2__string_tuple+0x7bc>
100e816e8:     	ldr	x8, [x24, #0x8]
100e816ec:     	ldr	x8, [x8, #0x30]
100e816f0:     	mov	x0, x24
100e816f4:     	blr	x8
100e816f8:     	cmp	x19, x25
100e816fc:     	b.eq	0x100e81780 <_impl_backend$services$subscription_gate_manifest$$$function__2__string_tuple+0x844>
100e81700:     	mov	x28, x25
100e81704:     	ldr	w8, [sp, #0x34]
100e81708:     	tbz	w8, #0x0, 0x100e81720 <_impl_backend$services$subscription_gate_manifest$$$function__2__string_tuple+0x7e4>
100e8170c:     	mov	x24, x27
100e81710:     	ldr	x25, [sp, #0x38]
100e81714:     	cmp	x27, x28
100e81718:     	b.ne	0x100e8180c <_impl_backend$services$subscription_gate_manifest$$$function__2__string_tuple+0x8d0>
100e8171c:     	b	0x100e8188c <_impl_backend$services$subscription_gate_manifest$$$function__2__string_tuple+0x950>
100e81720:     	ldr	x8, [x19, #0x8]
100e81724:     	ldr	x9, [x8, #0x60]
100e81728:     	cbz	x9, 0x100e81744 <_impl_backend$services$subscription_gate_manifest$$$function__2__string_tuple+0x808>
100e8172c:     	ldr	x9, [x9, #0x48]
100e81730:     	cbz	x9, 0x100e81744 <_impl_backend$services$subscription_gate_manifest$$$function__2__string_tuple+0x808>
100e81734:     	mov	x0, x19
100e81738:     	blr	x9
100e8173c:     	sxtw	x0, w0
100e81740:     	b	0x100e81778 <_impl_backend$services$subscription_gate_manifest$$$function__2__string_tuple+0x83c>
100e81744:     	ldr	x9, [x8, #0x70]
100e81748:     	cbz	x9, 0x100e81760 <_impl_backend$services$subscription_gate_manifest$$$function__2__string_tuple+0x824>
100e8174c:     	ldr	x9, [x9]
100e81750:     	cbz	x9, 0x100e81760 <_impl_backend$services$subscription_gate_manifest$$$function__2__string_tuple+0x824>
100e81754:     	mov	x0, x19
100e81758:     	blr	x9
100e8175c:     	b	0x100e81778 <_impl_backend$services$subscription_gate_manifest$$$function__2__string_tuple+0x83c>
100e81760:     	ldr	x8, [x8, #0x68]
100e81764:     	cbz	x8, 0x100e81780 <_impl_backend$services$subscription_gate_manifest$$$function__2__string_tuple+0x844>
100e81768:     	ldr	x8, [x8]
100e8176c:     	cbz	x8, 0x100e81780 <_impl_backend$services$subscription_gate_manifest$$$function__2__string_tuple+0x844>
100e81770:     	mov	x0, x19
100e81774:     	blr	x8
100e81778:     	cmp	x0, #0x0
100e8177c:     	b.le	0x100e818e8 <_impl_backend$services$subscription_gate_manifest$$$function__2__string_tuple+0x9ac>
100e81780:     	adrp	x8, 0x1025d0000 <_Nuitka_Loader_Type+0x30>
100e81784:     	add	x8, x8, #0xf78
100e81788:     	ldr	x2, [x8, #0x1b8]
100e8178c:     	mov	x0, x21
100e81790:     	mov	x1, x27
100e81794:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
100e81798:     	cbz	x0, 0x100e81990 <_impl_backend$services$subscription_gate_manifest$$$function__2__string_tuple+0xa54>
100e8179c:     	mov	x28, x0
100e817a0:     	mov	w8, #0x1e               ; =30
100e817a4:     	str	w8, [x23, #0x28]
100e817a8:     	mov	x0, x21
100e817ac:     	mov	x1, x28
100e817b0:     	bl	0x102569fa0 <_CALL_FUNCTION_NO_ARGS>
100e817b4:     	mov	x24, x0
100e817b8:     	ldr	x8, [x28]
100e817bc:     	subs	x8, x8, #0x1
100e817c0:     	str	x8, [x28]
100e817c4:     	b.ne	0x100e817d8 <_impl_backend$services$subscription_gate_manifest$$$function__2__string_tuple+0x89c>
100e817c8:     	ldr	x8, [x28, #0x8]
100e817cc:     	ldr	x8, [x8, #0x30]
100e817d0:     	mov	x0, x28
100e817d4:     	blr	x8
100e817d8:     	cbz	x24, 0x100e81990 <_impl_backend$services$subscription_gate_manifest$$$function__2__string_tuple+0xa54>
100e817dc:     	ldr	x8, [x27]
100e817e0:     	subs	x8, x8, #0x1
100e817e4:     	str	x8, [x27]
100e817e8:     	b.ne	0x100e817fc <_impl_backend$services$subscription_gate_manifest$$$function__2__string_tuple+0x8c0>
100e817ec:     	ldr	x8, [x27, #0x8]
100e817f0:     	ldr	x8, [x8, #0x30]
100e817f4:     	mov	x0, x27
100e817f8:     	blr	x8
100e817fc:     	mov	x28, x25
100e81800:     	ldr	x25, [sp, #0x38]
100e81804:     	cmp	x24, x28
100e81808:     	b.eq	0x100e8188c <_impl_backend$services$subscription_gate_manifest$$$function__2__string_tuple+0x950>
100e8180c:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100e81810:     	ldr	x8, [x8, #0x380]
100e81814:     	cmp	x24, x8
100e81818:     	b.eq	0x100e8189c <_impl_backend$services$subscription_gate_manifest$$$function__2__string_tuple+0x960>
100e8181c:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100e81820:     	ldr	x8, [x8, #0x388]
100e81824:     	cmp	x24, x8
100e81828:     	b.eq	0x100e8189c <_impl_backend$services$subscription_gate_manifest$$$function__2__string_tuple+0x960>
100e8182c:     	ldr	x8, [x24, #0x8]
100e81830:     	ldr	x9, [x8, #0x60]
100e81834:     	cbz	x9, 0x100e81850 <_impl_backend$services$subscription_gate_manifest$$$function__2__string_tuple+0x914>
100e81838:     	ldr	x9, [x9, #0x48]
100e8183c:     	cbz	x9, 0x100e81850 <_impl_backend$services$subscription_gate_manifest$$$function__2__string_tuple+0x914>
100e81840:     	mov	x0, x24
100e81844:     	blr	x9
100e81848:     	sxtw	x0, w0
100e8184c:     	b	0x100e81884 <_impl_backend$services$subscription_gate_manifest$$$function__2__string_tuple+0x948>
100e81850:     	ldr	x9, [x8, #0x70]
100e81854:     	cbz	x9, 0x100e8186c <_impl_backend$services$subscription_gate_manifest$$$function__2__string_tuple+0x930>
100e81858:     	ldr	x9, [x9]
100e8185c:     	cbz	x9, 0x100e8186c <_impl_backend$services$subscription_gate_manifest$$$function__2__string_tuple+0x930>
100e81860:     	mov	x0, x24
100e81864:     	blr	x9
100e81868:     	b	0x100e81884 <_impl_backend$services$subscription_gate_manifest$$$function__2__string_tuple+0x948>
100e8186c:     	ldr	x8, [x8, #0x68]
100e81870:     	cbz	x8, 0x100e8188c <_impl_backend$services$subscription_gate_manifest$$$function__2__string_tuple+0x950>
100e81874:     	ldr	x8, [x8]
100e81878:     	cbz	x8, 0x100e8188c <_impl_backend$services$subscription_gate_manifest$$$function__2__string_tuple+0x950>
100e8187c:     	mov	x0, x24
100e81880:     	blr	x8
100e81884:     	cmp	x0, #0x0
100e81888:     	b.le	0x100e81900 <_impl_backend$services$subscription_gate_manifest$$$function__2__string_tuple+0x9c4>
100e8188c:     	cbz	x22, 0x100e819b8 <_impl_backend$services$subscription_gate_manifest$$$function__2__string_tuple+0xa7c>
100e81890:     	mov	x0, x22
100e81894:     	mov	x1, x24
100e81898:     	bl	0x102411a30 <_LIST_APPEND0>
100e8189c:     	ldr	x27, [x21, #0x10]
100e818a0:     	ldr	x8, [x27, #0x28]
100e818a4:     	add	x8, x8, #0x160
100e818a8:     	ldar	w8, [x8]
100e818ac:     	cbnz	w8, 0x100e818bc <_impl_backend$services$subscription_gate_manifest$$$function__2__string_tuple+0x980>
100e818b0:     	add	x8, x27, #0x78
100e818b4:     	ldar	w8, [x8]
100e818b8:     	cbz	w8, 0x100e818cc <_impl_backend$services$subscription_gate_manifest$$$function__2__string_tuple+0x990>
100e818bc:     	bl	0x102592f7c <dyld_stub_binder+0x102592f7c>
100e818c0:     	tbz	w0, #0x1f, 0x100e818cc <_impl_backend$services$subscription_gate_manifest$$$function__2__string_tuple+0x990>
100e818c4:     	ldur	x8, [x21, #0x60]
100e818c8:     	cbnz	x8, 0x100e81bf0 <_impl_backend$services$subscription_gate_manifest$$$function__2__string_tuple+0xcb4>
100e818cc:     	add	x8, x27, #0x68
100e818d0:     	ldar	w8, [x8]
100e818d4:     	cbz	w8, 0x100e81524 <_impl_backend$services$subscription_gate_manifest$$$function__2__string_tuple+0x5e8>
100e818d8:     	bl	0x1025929b8 <dyld_stub_binder+0x1025929b8>
100e818dc:     	mov	x0, x21
100e818e0:     	bl	0x102592994 <dyld_stub_binder+0x102592994>
100e818e4:     	b	0x100e81524 <_impl_backend$services$subscription_gate_manifest$$$function__2__string_tuple+0x5e8>
100e818e8:     	ldr	x25, [sp, #0x38]
100e818ec:     	cbnz	x0, 0x100e81a8c <_impl_backend$services$subscription_gate_manifest$$$function__2__string_tuple+0xb50>
100e818f0:     	mov	x24, x27
100e818f4:     	cmp	x27, x28
100e818f8:     	b.ne	0x100e8180c <_impl_backend$services$subscription_gate_manifest$$$function__2__string_tuple+0x8d0>
100e818fc:     	b	0x100e8188c <_impl_backend$services$subscription_gate_manifest$$$function__2__string_tuple+0x950>
100e81900:     	cbz	x0, 0x100e8189c <_impl_backend$services$subscription_gate_manifest$$$function__2__string_tuple+0x960>
100e81904:     	ldr	q0, [x21, #0x60]
100e81908:     	stur	q0, [x29, #-0x70]
100e8190c:     	ldr	x8, [x21, #0x70]
100e81910:     	stur	x8, [x29, #-0x60]
100e81914:     	stp	xzr, xzr, [x21, #0x68]
100e81918:     	stur	xzr, [x21, #0x60]
100e8191c:     	mov	w1, #0x1f               ; =31
100e81920:     	b	0x100e81c08 <_impl_backend$services$subscription_gate_manifest$$$function__2__string_tuple+0xccc>
100e81924:     	mov	x24, #0x0               ; =0
100e81928:     	mov	x27, #0x0               ; =0
100e8192c:     	ldr	q0, [x21, #0x60]
100e81930:     	stur	q0, [x29, #-0x70]
100e81934:     	ldr	x8, [x21, #0x70]
100e81938:     	stur	x8, [x29, #-0x60]
100e8193c:     	stp	xzr, xzr, [x21, #0x68]
100e81940:     	str	xzr, [x21, #0x60]
100e81944:     	mov	w1, #0x1b               ; =27
100e81948:     	b	0x100e81090 <_impl_backend$services$subscription_gate_manifest$$$function__2__string_tuple+0x154>
100e8194c:     	ldr	q0, [x21, #0x60]
100e81950:     	stur	q0, [x29, #-0x70]
100e81954:     	ldr	x8, [x21, #0x70]
100e81958:     	stur	x8, [x29, #-0x60]
100e8195c:     	stp	xzr, xzr, [x21, #0x68]
100e81960:     	stur	xzr, [x21, #0x60]
100e81964:     	mov	w1, #0x1c               ; =28
100e81968:     	ldr	x25, [sp, #0x38]
100e8196c:     	b	0x100e81c08 <_impl_backend$services$subscription_gate_manifest$$$function__2__string_tuple+0xccc>
100e81970:     	ldr	q0, [x21, #0x60]
100e81974:     	stur	q0, [x29, #-0x70]
100e81978:     	ldr	x8, [x21, #0x70]
100e8197c:     	stur	x8, [x29, #-0x60]
100e81980:     	stp	xzr, xzr, [x21, #0x68]
100e81984:     	stur	xzr, [x21, #0x60]
100e81988:     	mov	w1, #0x1c               ; =28
100e8198c:     	b	0x100e81c08 <_impl_backend$services$subscription_gate_manifest$$$function__2__string_tuple+0xccc>
100e81990:     	ldr	q0, [x21, #0x60]
100e81994:     	stur	q0, [x29, #-0x70]
100e81998:     	ldr	x8, [x21, #0x70]
100e8199c:     	stur	x8, [x29, #-0x60]
100e819a0:     	stp	xzr, xzr, [x21, #0x68]
100e819a4:     	stur	xzr, [x21, #0x60]
100e819a8:     	mov	w1, #0x1e               ; =30
100e819ac:     	mov	x24, x27
100e819b0:     	ldr	x25, [sp, #0x38]
100e819b4:     	b	0x100e81c08 <_impl_backend$services$subscription_gate_manifest$$$function__2__string_tuple+0xccc>
100e819b8:     	adrp	x8, 0x102625000 <__MergedGlobals.107+0x618>
100e819bc:     	ldr	x2, [x8, #0x478]
100e819c0:     	sub	x1, x29, #0x70
100e819c4:     	mov	x0, x21
100e819c8:     	bl	0x10240f32c <_FORMAT_UNBOUND_LOCAL_ERROR>
100e819cc:     	ldur	x8, [x29, #-0x70]
100e819d0:     	adrp	x9, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100e819d4:     	ldr	x9, [x9, #0x388]
100e819d8:     	cmp	x8, x9
100e819dc:     	b.eq	0x100e819fc <_impl_backend$services$subscription_gate_manifest$$$function__2__string_tuple+0xac0>
100e819e0:     	cbz	x8, 0x100e819fc <_impl_backend$services$subscription_gate_manifest$$$function__2__string_tuple+0xac0>
100e819e4:     	sub	x8, x29, #0x70
100e819e8:     	sub	x1, x29, #0x70
100e819ec:     	orr	x2, x8, #0x8
100e819f0:     	add	x3, x8, #0x10
100e819f4:     	mov	x0, x21
100e819f8:     	bl	0x10240f500 <_Nuitka_Err_NormalizeException>
100e819fc:     	ldur	x27, [x29, #-0x68]
100e81a00:     	ldr	x28, [x21, #0x140]
100e81a04:     	mov	w1, #0x20               ; =32
100e81a08:     	cmp	x28, x27
100e81a0c:     	b.eq	0x100e81c08 <_impl_backend$services$subscription_gate_manifest$$$function__2__string_tuple+0xccc>
100e81a10:     	cbz	x28, 0x100e81c08 <_impl_backend$services$subscription_gate_manifest$$$function__2__string_tuple+0xccc>
100e81a14:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100e81a18:     	ldr	x8, [x8, #0x388]
100e81a1c:     	cmp	x28, x8
100e81a20:     	b.eq	0x100e81c08 <_impl_backend$services$subscription_gate_manifest$$$function__2__string_tuple+0xccc>
100e81a24:     	mov	x0, x28
100e81a28:     	mov	x8, x0
100e81a2c:     	ldr	x0, [x0, #0x30]
100e81a30:     	cbz	x0, 0x100e81a5c <_impl_backend$services$subscription_gate_manifest$$$function__2__string_tuple+0xb20>
100e81a34:     	cmp	x0, x27
100e81a38:     	b.ne	0x100e81a28 <_impl_backend$services$subscription_gate_manifest$$$function__2__string_tuple+0xaec>
100e81a3c:     	str	xzr, [x8, #0x30]
100e81a40:     	ldr	x8, [x0]
100e81a44:     	subs	x8, x8, #0x1
100e81a48:     	str	x8, [x0]
100e81a4c:     	b.ne	0x100e81a5c <_impl_backend$services$subscription_gate_manifest$$$function__2__string_tuple+0xb20>
100e81a50:     	ldr	x8, [x0, #0x8]
100e81a54:     	ldr	x8, [x8, #0x30]
100e81a58:     	blr	x8
100e81a5c:     	ldr	x8, [x28]
100e81a60:     	add	x8, x8, #0x1
100e81a64:     	str	x8, [x28]
100e81a68:     	ldr	x0, [x27, #0x30]
100e81a6c:     	str	x28, [x27, #0x30]
100e81a70:     	cbz	x0, 0x100e81a84 <_impl_backend$services$subscription_gate_manifest$$$function__2__string_tuple+0xb48>
100e81a74:     	ldr	x8, [x0]
100e81a78:     	subs	x8, x8, #0x1
100e81a7c:     	str	x8, [x0]
100e81a80:     	b.eq	0x100e81ab0 <_impl_backend$services$subscription_gate_manifest$$$function__2__string_tuple+0xb74>
100e81a84:     	mov	w1, #0x20               ; =32
100e81a88:     	b	0x100e81c08 <_impl_backend$services$subscription_gate_manifest$$$function__2__string_tuple+0xccc>
100e81a8c:     	ldr	q0, [x21, #0x60]
100e81a90:     	stur	q0, [x29, #-0x70]
100e81a94:     	ldr	x8, [x21, #0x70]
100e81a98:     	stur	x8, [x29, #-0x60]
100e81a9c:     	stp	xzr, xzr, [x21, #0x68]
100e81aa0:     	stur	xzr, [x21, #0x60]
100e81aa4:     	mov	w1, #0x1d               ; =29
100e81aa8:     	mov	x24, x27
100e81aac:     	b	0x100e81c08 <_impl_backend$services$subscription_gate_manifest$$$function__2__string_tuple+0xccc>
100e81ab0:     	ldr	x8, [x0, #0x8]
100e81ab4:     	ldr	x8, [x8, #0x30]
100e81ab8:     	blr	x8
100e81abc:     	mov	w1, #0x20               ; =32
100e81ac0:     	b	0x100e81c08 <_impl_backend$services$subscription_gate_manifest$$$function__2__string_tuple+0xccc>
100e81ac4:     	adrp	x0, 0x102599000 <dyld_stub_binder+0x102599000>
100e81ac8:     	add	x0, x0, #0x9c7
100e81acc:     	mov	x1, x25
100e81ad0:     	bl	0x102406f00 <_SET_CURRENT_EXCEPTION_TYPE_COMPLAINT>
100e81ad4:     	mov	x0, x21
100e81ad8:     	bl	0x100e81c90 <_CHECK_AND_CLEAR_STOP_ITERATION_OCCURRED>
100e81adc:     	tbz	w0, #0x0, 0x100e81b40 <_impl_backend$services$subscription_gate_manifest$$$function__2__string_tuple+0xc04>
100e81ae0:     	cbz	x27, 0x100e81b04 <_impl_backend$services$subscription_gate_manifest$$$function__2__string_tuple+0xbc8>
100e81ae4:     	ldr	x8, [x27]
100e81ae8:     	subs	x8, x8, #0x1
100e81aec:     	str	x8, [x27]
100e81af0:     	b.ne	0x100e81b04 <_impl_backend$services$subscription_gate_manifest$$$function__2__string_tuple+0xbc8>
100e81af4:     	ldr	x8, [x27, #0x8]
100e81af8:     	ldr	x8, [x8, #0x30]
100e81afc:     	mov	x0, x27
100e81b00:     	blr	x8
100e81b04:     	ldr	x8, [x25]
100e81b08:     	subs	x8, x8, #0x1
100e81b0c:     	str	x8, [x25]
100e81b10:     	adrp	x26, 0x102625000 <__MergedGlobals.107+0x618>
100e81b14:     	b.ne	0x100e81b28 <_impl_backend$services$subscription_gate_manifest$$$function__2__string_tuple+0xbec>
100e81b18:     	ldr	x8, [x25, #0x8]
100e81b1c:     	ldr	x8, [x8, #0x30]
100e81b20:     	mov	x0, x25
100e81b24:     	blr	x8
100e81b28:     	cbz	x22, 0x100e81b64 <_impl_backend$services$subscription_gate_manifest$$$function__2__string_tuple+0xc28>
100e81b2c:     	mov	x0, x22
100e81b30:     	bl	0x102592d84 <dyld_stub_binder+0x102592d84>
100e81b34:     	cbz	x0, 0x100e81bc0 <_impl_backend$services$subscription_gate_manifest$$$function__2__string_tuple+0xc84>
100e81b38:     	mov	x25, x0
100e81b3c:     	b	0x100e810ec <_impl_backend$services$subscription_gate_manifest$$$function__2__string_tuple+0x1b0>
100e81b40:     	ldr	q0, [x21, #0x60]
100e81b44:     	stur	q0, [x29, #-0x70]
100e81b48:     	ldr	x8, [x21, #0x70]
100e81b4c:     	stur	x8, [x29, #-0x60]
100e81b50:     	stp	xzr, xzr, [x21, #0x68]
100e81b54:     	stur	xzr, [x21, #0x60]
100e81b58:     	mov	w1, #0x1b               ; =27
100e81b5c:     	mov	x26, x27
100e81b60:     	b	0x100e81c08 <_impl_backend$services$subscription_gate_manifest$$$function__2__string_tuple+0xccc>
100e81b64:     	adrp	x8, 0x102625000 <__MergedGlobals.107+0x618>
100e81b68:     	ldr	x2, [x8, #0x478]
100e81b6c:     	sub	x1, x29, #0x70
100e81b70:     	mov	x0, x21
100e81b74:     	bl	0x10240f32c <_FORMAT_UNBOUND_LOCAL_ERROR>
100e81b78:     	ldur	x8, [x29, #-0x70]
100e81b7c:     	adrp	x9, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100e81b80:     	ldr	x9, [x9, #0x388]
100e81b84:     	cmp	x8, x9
100e81b88:     	b.eq	0x100e81ba8 <_impl_backend$services$subscription_gate_manifest$$$function__2__string_tuple+0xc6c>
100e81b8c:     	cbz	x8, 0x100e81ba8 <_impl_backend$services$subscription_gate_manifest$$$function__2__string_tuple+0xc6c>
100e81b90:     	sub	x8, x29, #0x70
100e81b94:     	sub	x1, x29, #0x70
100e81b98:     	orr	x2, x8, #0x8
100e81b9c:     	add	x3, x8, #0x10
100e81ba0:     	mov	x0, x21
100e81ba4:     	bl	0x10240f500 <_Nuitka_Err_NormalizeException>
100e81ba8:     	ldur	x1, [x29, #-0x68]
100e81bac:     	ldr	x0, [x21, #0x140]
100e81bb0:     	bl	0x100e81da8 <_CHAIN_EXCEPTION>
100e81bb4:     	mov	x22, #0x0               ; =0
100e81bb8:     	mov	w1, #0x21               ; =33
100e81bbc:     	b	0x100e81090 <_impl_backend$services$subscription_gate_manifest$$$function__2__string_tuple+0x154>
100e81bc0:     	ldr	q0, [x21, #0x60]
100e81bc4:     	stur	q0, [x29, #-0x70]
100e81bc8:     	ldr	x8, [x21, #0x70]
100e81bcc:     	stur	x8, [x29, #-0x60]
100e81bd0:     	stp	xzr, xzr, [x21, #0x68]
100e81bd4:     	stur	xzr, [x21, #0x60]
100e81bd8:     	mov	w1, #0x21               ; =33
100e81bdc:     	b	0x100e81090 <_impl_backend$services$subscription_gate_manifest$$$function__2__string_tuple+0x154>
100e81be0:     	str	xzr, [x21, #0x90]
100e81be4:     	mov	x0, x21
100e81be8:     	bl	0x100e81f54 <_SET_CURRENT_EXCEPTION_TYPE0>
100e81bec:     	ldr	x8, [x21, #0x60]
100e81bf0:     	stur	x8, [x29, #-0x70]
100e81bf4:     	ldur	q0, [x21, #0x68]
100e81bf8:     	stur	q0, [x29, #-0x68]
100e81bfc:     	stp	xzr, xzr, [x21, #0x60]
100e81c00:     	stur	xzr, [x21, #0x70]
100e81c04:     	mov	w1, #0x1b               ; =27
100e81c08:     	ldur	q0, [x29, #-0x70]
100e81c0c:     	str	q0, [sp, #0x60]
100e81c10:     	ldur	x8, [x29, #-0x60]
100e81c14:     	str	x8, [sp, #0x70]
100e81c18:     	stp	xzr, xzr, [x29, #-0x68]
100e81c1c:     	stur	xzr, [x29, #-0x70]
100e81c20:     	cbz	x26, 0x100e81c4c <_impl_backend$services$subscription_gate_manifest$$$function__2__string_tuple+0xd10>
100e81c24:     	ldr	x8, [x26]
100e81c28:     	subs	x8, x8, #0x1
100e81c2c:     	str	x8, [x26]
100e81c30:     	b.ne	0x100e81c4c <_impl_backend$services$subscription_gate_manifest$$$function__2__string_tuple+0xd10>
100e81c34:     	ldr	x8, [x26, #0x8]
100e81c38:     	ldr	x8, [x8, #0x30]
100e81c3c:     	mov	x0, x26
100e81c40:     	mov	x27, x1
100e81c44:     	blr	x8
100e81c48:     	mov	x1, x27
100e81c4c:     	ldr	x8, [x25]
100e81c50:     	subs	x8, x8, #0x1
100e81c54:     	str	x8, [x25]
100e81c58:     	b.ne	0x100e81c74 <_impl_backend$services$subscription_gate_manifest$$$function__2__string_tuple+0xd38>
100e81c5c:     	ldr	x8, [x25, #0x8]
100e81c60:     	ldr	x8, [x8, #0x30]
100e81c64:     	mov	x0, x25
100e81c68:     	mov	x25, x1
100e81c6c:     	blr	x8
100e81c70:     	mov	x1, x25
100e81c74:     	ldr	q0, [sp, #0x60]
100e81c78:     	stur	q0, [x29, #-0x70]
100e81c7c:     	ldr	x8, [sp, #0x70]
100e81c80:     	stur	x8, [x29, #-0x60]
100e81c84:     	mov	x27, x26
100e81c88:     	adrp	x26, 0x102625000 <__MergedGlobals.107+0x618>
100e81c8c:     	b	0x100e81090 <_impl_backend$services$subscription_gate_manifest$$$function__2__string_tuple+0x154>

0000000100e82004 <_impl_backend$services$subscription_gate_manifest$$$function__3__legacy_alias_tuple>:
100e82004:     	sub	sp, sp, #0x180
100e82008:     	stp	x28, x27, [sp, #0x120]
100e8200c:     	stp	x26, x25, [sp, #0x130]
100e82010:     	stp	x24, x23, [sp, #0x140]
100e82014:     	stp	x22, x21, [sp, #0x150]
100e82018:     	stp	x20, x19, [sp, #0x160]
100e8201c:     	stp	x29, x30, [sp, #0x170]
100e82020:     	add	x29, sp, #0x170
100e82024:     	mov	x21, x0
100e82028:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100e8202c:     	ldr	x8, [x8, #0x10]
100e82030:     	ldr	x8, [x8]
100e82034:     	stur	x8, [x29, #-0x60]
100e82038:     	ldp	x20, x19, [x2]
100e8203c:     	stp	xzr, xzr, [x29, #-0xa0]
100e82040:     	stur	xzr, [x29, #-0x90]
100e82044:     	adrp	x8, 0x102625000 <__MergedGlobals.107+0x618>
100e82048:     	ldr	x23, [x8, #0x370]
100e8204c:     	cbz	x23, 0x100e8208c <_impl_backend$services$subscription_gate_manifest$$$function__3__legacy_alias_tuple+0x88>
100e82050:     	ldr	x8, [x23]
100e82054:     	cmp	x8, #0x2
100e82058:     	b.lt	0x100e82068 <_impl_backend$services$subscription_gate_manifest$$$function__3__legacy_alias_tuple+0x64>
100e8205c:     	sub	x8, x8, #0x1
100e82060:     	str	x8, [x23]
100e82064:     	b	0x100e8208c <_impl_backend$services$subscription_gate_manifest$$$function__3__legacy_alias_tuple+0x88>
100e82068:     	ldr	x9, [x23, #0x10]
100e8206c:     	cbz	x9, 0x100e820b4 <_impl_backend$services$subscription_gate_manifest$$$function__3__legacy_alias_tuple+0xb0>
100e82070:     	subs	x8, x8, #0x1
100e82074:     	str	x8, [x23]
100e82078:     	b.ne	0x100e8208c <_impl_backend$services$subscription_gate_manifest$$$function__3__legacy_alias_tuple+0x88>
100e8207c:     	ldr	x8, [x23, #0x8]
100e82080:     	ldr	x8, [x8, #0x30]
100e82084:     	mov	x0, x23
100e82088:     	blr	x8
100e8208c:     	adrp	x22, 0x102625000 <__MergedGlobals.107+0x618>
100e82090:     	add	x22, x22, #0x2e8
100e82094:     	ldr	x1, [x22]
100e82098:     	adrp	x8, 0x1025d1000 <_global_constants+0x88>
100e8209c:     	ldr	x2, [x8, #0xe20]
100e820a0:     	mov	x0, x21
100e820a4:     	mov	w3, #0x38               ; =56
100e820a8:     	bl	0x102407d40 <_MAKE_FUNCTION_FRAME>
100e820ac:     	mov	x23, x0
100e820b0:     	str	x0, [x22, #0x88]
100e820b4:     	ldr	x9, [x21, #0x38]
100e820b8:     	add	x10, x23, #0x58
100e820bc:     	ldr	x8, [x9, #0x8]
100e820c0:     	str	x8, [x23, #0x88]
100e820c4:     	str	x10, [x9, #0x8]
100e820c8:     	cbz	x8, 0x100e82114 <_impl_backend$services$subscription_gate_manifest$$$function__3__legacy_alias_tuple+0x110>
100e820cc:     	ldrb	w9, [x8, #0x45]
100e820d0:     	cmp	w9, #0x1
100e820d4:     	b.eq	0x100e820f4 <_impl_backend$services$subscription_gate_manifest$$$function__3__legacy_alias_tuple+0xf0>
100e820d8:     	ldr	x9, [x8, #0x38]
100e820dc:     	ldr	x10, [x8, #0x20]
100e820e0:     	ldrsw	x11, [x10, #0xa8]
100e820e4:     	add	x10, x10, x11, lsl #1
100e820e8:     	add	x10, x10, #0xb8
100e820ec:     	cmp	x9, x10
100e820f0:     	b.lo	0x100e82114 <_impl_backend$services$subscription_gate_manifest$$$function__3__legacy_alias_tuple+0x110>
100e820f4:     	ldr	x9, [x23, #0x80]
100e820f8:     	cbz	x9, 0x100e82114 <_impl_backend$services$subscription_gate_manifest$$$function__3__legacy_alias_tuple+0x110>
100e820fc:     	ldr	x8, [x8, #0x28]
100e82100:     	str	x8, [x9, #0x10]
100e82104:     	cbz	x8, 0x100e82114 <_impl_backend$services$subscription_gate_manifest$$$function__3__legacy_alias_tuple+0x110>
100e82108:     	ldr	x9, [x8]
100e8210c:     	add	x9, x9, #0x1
100e82110:     	str	x9, [x8]
100e82114:     	str	wzr, [x23, #0x40]
100e82118:     	ldr	x8, [x23]
100e8211c:     	add	x8, x8, #0x1
100e82120:     	str	x8, [x23]
100e82124:     	adrp	x8, 0x102625000 <__MergedGlobals.107+0x618>
100e82128:     	ldr	x1, [x8, #0x470]
100e8212c:     	mov	x0, x20
100e82130:     	bl	0x102592cc4 <dyld_stub_binder+0x102592cc4>
100e82134:     	str	x20, [sp, #0x68]
100e82138:     	cbz	w0, 0x100e82178 <_impl_backend$services$subscription_gate_manifest$$$function__3__legacy_alias_tuple+0x174>
100e8213c:     	cmn	w0, #0x1
100e82140:     	b.ne	0x100e822c4 <_impl_backend$services$subscription_gate_manifest$$$function__3__legacy_alias_tuple+0x2c0>
100e82144:     	mov	x25, #0x0               ; =0
100e82148:     	mov	x27, #0x0               ; =0
100e8214c:     	mov	x28, #0x0               ; =0
100e82150:     	mov	x24, #0x0               ; =0
100e82154:     	mov	x20, #0x0               ; =0
100e82158:     	ldr	q0, [x21, #0x60]
100e8215c:     	stur	q0, [x29, #-0xa0]
100e82160:     	ldr	x8, [x21, #0x70]
100e82164:     	stur	x8, [x29, #-0x90]
100e82168:     	stp	xzr, xzr, [x21, #0x68]
100e8216c:     	str	xzr, [x21, #0x60]
100e82170:     	mov	w26, #0x25              ; =37
100e82174:     	b	0x100e82338 <_impl_backend$services$subscription_gate_manifest$$$function__3__legacy_alias_tuple+0x334>
100e82178:     	mov	x25, #0x0               ; =0
100e8217c:     	mov	x27, #0x0               ; =0
100e82180:     	mov	x28, #0x0               ; =0
100e82184:     	mov	x24, #0x0               ; =0
100e82188:     	mov	x22, #0x0               ; =0
100e8218c:     	adrp	x8, 0x1025d0000 <_Nuitka_Loader_Type+0x30>
100e82190:     	add	x8, x8, #0xf78
100e82194:     	ldr	x26, [x8]
100e82198:     	ldr	x8, [x26]
100e8219c:     	add	x8, x8, #0x1
100e821a0:     	str	x8, [x26]
100e821a4:     	ldr	x8, [x21, #0x38]
100e821a8:     	ldr	x9, [x8, #0x8]
100e821ac:     	ldp	x21, x9, [x9, #0x28]
100e821b0:     	str	x9, [x8, #0x8]
100e821b4:     	mov	w8, #-0x1               ; =-1
100e821b8:     	str	w8, [x21, #0x40]
100e821bc:     	ldr	x0, [x21, #0x10]
100e821c0:     	cbz	x0, 0x100e821d8 <_impl_backend$services$subscription_gate_manifest$$$function__3__legacy_alias_tuple+0x1d4>
100e821c4:     	str	xzr, [x21, #0x10]
100e821c8:     	ldr	x8, [x0]
100e821cc:     	subs	x8, x8, #0x1
100e821d0:     	str	x8, [x0]
100e821d4:     	b.eq	0x100e82670 <_impl_backend$services$subscription_gate_manifest$$$function__3__legacy_alias_tuple+0x66c>
100e821d8:     	ldr	x8, [x21]
100e821dc:     	subs	x8, x8, #0x1
100e821e0:     	str	x8, [x21]
100e821e4:     	b.ne	0x100e821f8 <_impl_backend$services$subscription_gate_manifest$$$function__3__legacy_alias_tuple+0x1f4>
100e821e8:     	ldr	x8, [x21, #0x8]
100e821ec:     	ldr	x8, [x8, #0x30]
100e821f0:     	mov	x0, x21
100e821f4:     	blr	x8
100e821f8:     	str	xzr, [x21, #0x88]
100e821fc:     	cbz	x22, 0x100e82220 <_impl_backend$services$subscription_gate_manifest$$$function__3__legacy_alias_tuple+0x21c>
100e82200:     	ldr	x8, [x22]
100e82204:     	subs	x8, x8, #0x1
100e82208:     	str	x8, [x22]
100e8220c:     	b.ne	0x100e82220 <_impl_backend$services$subscription_gate_manifest$$$function__3__legacy_alias_tuple+0x21c>
100e82210:     	ldr	x8, [x22, #0x8]
100e82214:     	ldr	x8, [x8, #0x30]
100e82218:     	mov	x0, x22
100e8221c:     	blr	x8
100e82220:     	cbz	x24, 0x100e82244 <_impl_backend$services$subscription_gate_manifest$$$function__3__legacy_alias_tuple+0x240>
100e82224:     	ldr	x8, [x24]
100e82228:     	subs	x8, x8, #0x1
100e8222c:     	str	x8, [x24]
100e82230:     	b.ne	0x100e82244 <_impl_backend$services$subscription_gate_manifest$$$function__3__legacy_alias_tuple+0x240>
100e82234:     	ldr	x8, [x24, #0x8]
100e82238:     	ldr	x8, [x8, #0x30]
100e8223c:     	mov	x0, x24
100e82240:     	blr	x8
100e82244:     	cbz	x28, 0x100e82268 <_impl_backend$services$subscription_gate_manifest$$$function__3__legacy_alias_tuple+0x264>
100e82248:     	ldr	x8, [x28]
100e8224c:     	subs	x8, x8, #0x1
100e82250:     	str	x8, [x28]
100e82254:     	b.ne	0x100e82268 <_impl_backend$services$subscription_gate_manifest$$$function__3__legacy_alias_tuple+0x264>
100e82258:     	ldr	x8, [x28, #0x8]
100e8225c:     	ldr	x8, [x8, #0x30]
100e82260:     	mov	x0, x28
100e82264:     	blr	x8
100e82268:     	cbz	x27, 0x100e8228c <_impl_backend$services$subscription_gate_manifest$$$function__3__legacy_alias_tuple+0x288>
100e8226c:     	ldr	x8, [x27]
100e82270:     	subs	x8, x8, #0x1
100e82274:     	str	x8, [x27]
100e82278:     	b.ne	0x100e8228c <_impl_backend$services$subscription_gate_manifest$$$function__3__legacy_alias_tuple+0x288>
100e8227c:     	ldr	x8, [x27, #0x8]
100e82280:     	ldr	x8, [x8, #0x30]
100e82284:     	mov	x0, x27
100e82288:     	blr	x8
100e8228c:     	cbz	x25, 0x100e822a0 <_impl_backend$services$subscription_gate_manifest$$$function__3__legacy_alias_tuple+0x29c>
100e82290:     	ldr	x8, [x25]
100e82294:     	subs	x8, x8, #0x1
100e82298:     	str	x8, [x25]
100e8229c:     	b.eq	0x100e82690 <_impl_backend$services$subscription_gate_manifest$$$function__3__legacy_alias_tuple+0x68c>
100e822a0:     	ldr	x0, [sp, #0x68]
100e822a4:     	ldr	x8, [x0]
100e822a8:     	subs	x8, x8, #0x1
100e822ac:     	str	x8, [x0]
100e822b0:     	b.ne	0x100e825c0 <_impl_backend$services$subscription_gate_manifest$$$function__3__legacy_alias_tuple+0x5bc>
100e822b4:     	ldr	x8, [x0, #0x8]
100e822b8:     	ldr	x8, [x8, #0x30]
100e822bc:     	blr	x8
100e822c0:     	b	0x100e825c0 <_impl_backend$services$subscription_gate_manifest$$$function__3__legacy_alias_tuple+0x5bc>
100e822c4:     	mov	x0, x21
100e822c8:     	mov	x1, #0x0                ; =0
100e822cc:     	bl	0x102411438 <_MAKE_LIST_EMPTY>
100e822d0:     	mov	x22, x0
100e822d4:     	mov	w8, #0x28               ; =40
100e822d8:     	str	w8, [x23, #0x28]
100e822dc:     	stur	x20, [x29, #-0x80]
100e822e0:     	adrp	x8, 0x102625000 <__MergedGlobals.107+0x618>
100e822e4:     	add	x8, x8, #0x480
100e822e8:     	ldp	x9, x4, [x8]
100e822ec:     	adrp	x1, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100e822f0:     	ldr	x1, [x1, #0xa8]
100e822f4:     	sub	x2, x29, #0x80
100e822f8:     	add	x3, x9, #0x18
100e822fc:     	mov	x0, x21
100e82300:     	bl	0x10241b82c <_CALL_FUNCTION_WITH_ARGS1_KW_SPLIT>
100e82304:     	cbnz	x0, 0x100e826b8 <_impl_backend$services$subscription_gate_manifest$$$function__3__legacy_alias_tuple+0x6b4>
100e82308:     	mov	x20, x22
100e8230c:     	mov	x25, #0x0               ; =0
100e82310:     	mov	x27, #0x0               ; =0
100e82314:     	mov	x28, #0x0               ; =0
100e82318:     	mov	x24, #0x0               ; =0
100e8231c:     	ldr	q0, [x21, #0x60]
100e82320:     	stur	q0, [x29, #-0xa0]
100e82324:     	ldr	x8, [x21, #0x70]
100e82328:     	stur	x8, [x29, #-0x90]
100e8232c:     	stp	xzr, xzr, [x21, #0x68]
100e82330:     	str	xzr, [x21, #0x60]
100e82334:     	mov	w26, #0x28              ; =40
100e82338:     	ldur	x22, [x29, #-0x90]
100e8233c:     	cbz	x22, 0x100e82374 <_impl_backend$services$subscription_gate_manifest$$$function__3__legacy_alias_tuple+0x370>
100e82340:     	ldr	x8, [x22, #0x18]
100e82344:     	cmp	x8, x23
100e82348:     	b.eq	0x100e823b4 <_impl_backend$services$subscription_gate_manifest$$$function__3__legacy_alias_tuple+0x3b0>
100e8234c:     	mov	x0, x23
100e82350:     	mov	x1, x26
100e82354:     	bl	0x102443930 <_MAKE_TRACEBACK>
100e82358:     	str	x22, [x0, #0x10]
100e8235c:     	ldr	x8, [x22]
100e82360:     	add	x8, x8, #0x1
100e82364:     	str	x8, [x22]
100e82368:     	ldur	x8, [x29, #-0x90]
100e8236c:     	cbnz	x8, 0x100e82388 <_impl_backend$services$subscription_gate_manifest$$$function__3__legacy_alias_tuple+0x384>
100e82370:     	b	0x100e823b0 <_impl_backend$services$subscription_gate_manifest$$$function__3__legacy_alias_tuple+0x3ac>
100e82374:     	mov	x0, x23
100e82378:     	mov	x1, x26
100e8237c:     	bl	0x102443930 <_MAKE_TRACEBACK>
100e82380:     	ldur	x8, [x29, #-0x90]
100e82384:     	cbz	x8, 0x100e823b0 <_impl_backend$services$subscription_gate_manifest$$$function__3__legacy_alias_tuple+0x3ac>
100e82388:     	ldr	x9, [x8]
100e8238c:     	subs	x9, x9, #0x1
100e82390:     	str	x9, [x8]
100e82394:     	b.ne	0x100e823b0 <_impl_backend$services$subscription_gate_manifest$$$function__3__legacy_alias_tuple+0x3ac>
100e82398:     	ldr	x9, [x8, #0x8]
100e8239c:     	ldr	x9, [x9, #0x30]
100e823a0:     	mov	x22, x0
100e823a4:     	mov	x0, x8
100e823a8:     	blr	x9
100e823ac:     	mov	x0, x22
100e823b0:     	stur	x0, [x29, #-0x90]
100e823b4:     	stp	x27, x25, [sp, #0x28]
100e823b8:     	stp	x24, x28, [sp, #0x18]
100e823bc:     	stp	x19, x20, [sp, #0x8]
100e823c0:     	adrp	x1, 0x102599000 <dyld_stub_binder+0x102599000>
100e823c4:     	add	x1, x1, #0xbb8
100e823c8:     	ldr	x26, [sp, #0x68]
100e823cc:     	str	x26, [sp]
100e823d0:     	mov	x0, x23
100e823d4:     	bl	0x102408294 <_Nuitka_Frame_AttachLocals>
100e823d8:     	adrp	x22, 0x102625000 <__MergedGlobals.107+0x618>
100e823dc:     	ldr	x0, [x22, #0x370]
100e823e0:     	cmp	x23, x0
100e823e4:     	b.ne	0x100e82408 <_impl_backend$services$subscription_gate_manifest$$$function__3__legacy_alias_tuple+0x404>
100e823e8:     	ldr	x8, [x0]
100e823ec:     	subs	x8, x8, #0x1
100e823f0:     	str	x8, [x0]
100e823f4:     	b.ne	0x100e82404 <_impl_backend$services$subscription_gate_manifest$$$function__3__legacy_alias_tuple+0x400>
100e823f8:     	ldr	x8, [x0, #0x8]
100e823fc:     	ldr	x8, [x8, #0x30]
100e82400:     	blr	x8
100e82404:     	str	xzr, [x22, #0x370]
100e82408:     	ldr	x8, [x21, #0x38]
100e8240c:     	ldr	x9, [x8, #0x8]
100e82410:     	ldp	x23, x9, [x9, #0x28]
100e82414:     	str	x9, [x8, #0x8]
100e82418:     	mov	w8, #-0x1               ; =-1
100e8241c:     	str	w8, [x23, #0x40]
100e82420:     	ldr	x0, [x23, #0x10]
100e82424:     	cbz	x0, 0x100e8243c <_impl_backend$services$subscription_gate_manifest$$$function__3__legacy_alias_tuple+0x438>
100e82428:     	str	xzr, [x23, #0x10]
100e8242c:     	ldr	x8, [x0]
100e82430:     	subs	x8, x8, #0x1
100e82434:     	str	x8, [x0]
100e82438:     	b.eq	0x100e82650 <_impl_backend$services$subscription_gate_manifest$$$function__3__legacy_alias_tuple+0x64c>
100e8243c:     	ldr	x8, [x23]
100e82440:     	subs	x8, x8, #0x1
100e82444:     	str	x8, [x23]
100e82448:     	b.ne	0x100e8245c <_impl_backend$services$subscription_gate_manifest$$$function__3__legacy_alias_tuple+0x458>
100e8244c:     	ldr	x8, [x23, #0x8]
100e82450:     	ldr	x8, [x8, #0x30]
100e82454:     	mov	x0, x23
100e82458:     	blr	x8
100e8245c:     	str	xzr, [x23, #0x88]
100e82460:     	ldur	q0, [x29, #-0xa0]
100e82464:     	str	q0, [sp, #0x70]
100e82468:     	ldur	x8, [x29, #-0x90]
100e8246c:     	str	x8, [sp, #0x80]
100e82470:     	stp	xzr, xzr, [x29, #-0xa0]
100e82474:     	stur	xzr, [x29, #-0x90]
100e82478:     	cbz	x20, 0x100e8249c <_impl_backend$services$subscription_gate_manifest$$$function__3__legacy_alias_tuple+0x498>
100e8247c:     	ldr	x8, [x20]
100e82480:     	subs	x8, x8, #0x1
100e82484:     	str	x8, [x20]
100e82488:     	b.ne	0x100e8249c <_impl_backend$services$subscription_gate_manifest$$$function__3__legacy_alias_tuple+0x498>
100e8248c:     	ldr	x8, [x20, #0x8]
100e82490:     	ldr	x8, [x8, #0x30]
100e82494:     	mov	x0, x20
100e82498:     	blr	x8
100e8249c:     	cbz	x24, 0x100e824c0 <_impl_backend$services$subscription_gate_manifest$$$function__3__legacy_alias_tuple+0x4bc>
100e824a0:     	ldr	x8, [x24]
100e824a4:     	subs	x8, x8, #0x1
100e824a8:     	str	x8, [x24]
100e824ac:     	b.ne	0x100e824c0 <_impl_backend$services$subscription_gate_manifest$$$function__3__legacy_alias_tuple+0x4bc>
100e824b0:     	ldr	x8, [x24, #0x8]
100e824b4:     	ldr	x8, [x8, #0x30]
100e824b8:     	mov	x0, x24
100e824bc:     	blr	x8
100e824c0:     	cbz	x28, 0x100e824e4 <_impl_backend$services$subscription_gate_manifest$$$function__3__legacy_alias_tuple+0x4e0>
100e824c4:     	ldr	x8, [x28]
100e824c8:     	subs	x8, x8, #0x1
100e824cc:     	str	x8, [x28]
100e824d0:     	b.ne	0x100e824e4 <_impl_backend$services$subscription_gate_manifest$$$function__3__legacy_alias_tuple+0x4e0>
100e824d4:     	ldr	x8, [x28, #0x8]
100e824d8:     	ldr	x8, [x8, #0x30]
100e824dc:     	mov	x0, x28
100e824e0:     	blr	x8
100e824e4:     	cbz	x27, 0x100e82508 <_impl_backend$services$subscription_gate_manifest$$$function__3__legacy_alias_tuple+0x504>
100e824e8:     	ldr	x8, [x27]
100e824ec:     	subs	x8, x8, #0x1
100e824f0:     	str	x8, [x27]
100e824f4:     	b.ne	0x100e82508 <_impl_backend$services$subscription_gate_manifest$$$function__3__legacy_alias_tuple+0x504>
100e824f8:     	ldr	x8, [x27, #0x8]
100e824fc:     	ldr	x8, [x8, #0x30]
100e82500:     	mov	x0, x27
100e82504:     	blr	x8
100e82508:     	cbz	x25, 0x100e8252c <_impl_backend$services$subscription_gate_manifest$$$function__3__legacy_alias_tuple+0x528>
100e8250c:     	ldr	x8, [x25]
100e82510:     	subs	x8, x8, #0x1
100e82514:     	str	x8, [x25]
100e82518:     	b.ne	0x100e8252c <_impl_backend$services$subscription_gate_manifest$$$function__3__legacy_alias_tuple+0x528>
100e8251c:     	ldr	x8, [x25, #0x8]
100e82520:     	ldr	x8, [x8, #0x30]
100e82524:     	mov	x0, x25
100e82528:     	blr	x8
100e8252c:     	ldr	q0, [sp, #0x70]
100e82530:     	stur	q0, [x29, #-0xa0]
100e82534:     	ldr	x8, [sp, #0x80]
100e82538:     	stur	x8, [x29, #-0x90]
100e8253c:     	ldr	x8, [x26]
100e82540:     	subs	x8, x8, #0x1
100e82544:     	str	x8, [x26]
100e82548:     	b.eq	0x100e8261c <_impl_backend$services$subscription_gate_manifest$$$function__3__legacy_alias_tuple+0x618>
100e8254c:     	ldr	x8, [x19]
100e82550:     	subs	x8, x8, #0x1
100e82554:     	str	x8, [x19]
100e82558:     	b.eq	0x100e8263c <_impl_backend$services$subscription_gate_manifest$$$function__3__legacy_alias_tuple+0x638>
100e8255c:     	ldur	x8, [x29, #-0x90]
100e82560:     	ldp	x0, x20, [x21, #0x60]
100e82564:     	ldr	x19, [x21, #0x70]
100e82568:     	ldur	q0, [x29, #-0xa0]
100e8256c:     	str	q0, [x21, #0x60]
100e82570:     	str	x8, [x21, #0x70]
100e82574:     	cbz	x0, 0x100e82594 <_impl_backend$services$subscription_gate_manifest$$$function__3__legacy_alias_tuple+0x590>
100e82578:     	ldr	x8, [x0]
100e8257c:     	subs	x8, x8, #0x1
100e82580:     	str	x8, [x0]
100e82584:     	b.ne	0x100e82594 <_impl_backend$services$subscription_gate_manifest$$$function__3__legacy_alias_tuple+0x590>
100e82588:     	ldr	x8, [x0, #0x8]
100e8258c:     	ldr	x8, [x8, #0x30]
100e82590:     	blr	x8
100e82594:     	cbz	x20, 0x100e825b8 <_impl_backend$services$subscription_gate_manifest$$$function__3__legacy_alias_tuple+0x5b4>
100e82598:     	ldr	x8, [x20]
100e8259c:     	subs	x8, x8, #0x1
100e825a0:     	str	x8, [x20]
100e825a4:     	b.ne	0x100e825b8 <_impl_backend$services$subscription_gate_manifest$$$function__3__legacy_alias_tuple+0x5b4>
100e825a8:     	ldr	x8, [x20, #0x8]
100e825ac:     	ldr	x8, [x8, #0x30]
100e825b0:     	mov	x0, x20
100e825b4:     	blr	x8
100e825b8:     	mov	x26, #0x0               ; =0
100e825bc:     	cbz	x19, 0x100e825e0 <_impl_backend$services$subscription_gate_manifest$$$function__3__legacy_alias_tuple+0x5dc>
100e825c0:     	ldr	x8, [x19]
100e825c4:     	subs	x8, x8, #0x1
100e825c8:     	str	x8, [x19]
100e825cc:     	b.ne	0x100e825e0 <_impl_backend$services$subscription_gate_manifest$$$function__3__legacy_alias_tuple+0x5dc>
100e825d0:     	ldr	x8, [x19, #0x8]
100e825d4:     	ldr	x8, [x8, #0x30]
100e825d8:     	mov	x0, x19
100e825dc:     	blr	x8
100e825e0:     	ldur	x8, [x29, #-0x60]
100e825e4:     	adrp	x9, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100e825e8:     	ldr	x9, [x9, #0x10]
100e825ec:     	ldr	x9, [x9]
100e825f0:     	cmp	x9, x8
100e825f4:     	b.ne	0x100e836ac <_impl_backend$services$subscription_gate_manifest$$$function__3__legacy_alias_tuple+0x16a8>
100e825f8:     	mov	x0, x26
100e825fc:     	ldp	x29, x30, [sp, #0x170]
100e82600:     	ldp	x20, x19, [sp, #0x160]
100e82604:     	ldp	x22, x21, [sp, #0x150]
100e82608:     	ldp	x24, x23, [sp, #0x140]
100e8260c:     	ldp	x26, x25, [sp, #0x130]
100e82610:     	ldp	x28, x27, [sp, #0x120]
100e82614:     	add	sp, sp, #0x180
100e82618:     	ret
100e8261c:     	ldr	x8, [x26, #0x8]
100e82620:     	ldr	x8, [x8, #0x30]
100e82624:     	mov	x0, x26
100e82628:     	blr	x8
100e8262c:     	ldr	x8, [x19]
100e82630:     	subs	x8, x8, #0x1
100e82634:     	str	x8, [x19]
100e82638:     	b.ne	0x100e8255c <_impl_backend$services$subscription_gate_manifest$$$function__3__legacy_alias_tuple+0x558>
100e8263c:     	ldr	x8, [x19, #0x8]
100e82640:     	ldr	x8, [x8, #0x30]
100e82644:     	mov	x0, x19
100e82648:     	blr	x8
100e8264c:     	b	0x100e8255c <_impl_backend$services$subscription_gate_manifest$$$function__3__legacy_alias_tuple+0x558>
100e82650:     	ldr	x8, [x0, #0x8]
100e82654:     	ldr	x8, [x8, #0x30]
100e82658:     	blr	x8
100e8265c:     	ldr	x8, [x23]
100e82660:     	subs	x8, x8, #0x1
100e82664:     	str	x8, [x23]
100e82668:     	b.ne	0x100e8245c <_impl_backend$services$subscription_gate_manifest$$$function__3__legacy_alias_tuple+0x458>
100e8266c:     	b	0x100e8244c <_impl_backend$services$subscription_gate_manifest$$$function__3__legacy_alias_tuple+0x448>
100e82670:     	ldr	x8, [x0, #0x8]
100e82674:     	ldr	x8, [x8, #0x30]
100e82678:     	blr	x8
100e8267c:     	ldr	x8, [x21]
100e82680:     	subs	x8, x8, #0x1
100e82684:     	str	x8, [x21]
100e82688:     	b.ne	0x100e821f8 <_impl_backend$services$subscription_gate_manifest$$$function__3__legacy_alias_tuple+0x1f4>
100e8268c:     	b	0x100e821e8 <_impl_backend$services$subscription_gate_manifest$$$function__3__legacy_alias_tuple+0x1e4>
100e82690:     	ldr	x8, [x25, #0x8]
100e82694:     	ldr	x8, [x8, #0x30]
100e82698:     	mov	x0, x25
100e8269c:     	blr	x8
100e826a0:     	ldr	x0, [sp, #0x68]
100e826a4:     	ldr	x8, [x0]
100e826a8:     	subs	x8, x8, #0x1
100e826ac:     	str	x8, [x0]
100e826b0:     	b.ne	0x100e825c0 <_impl_backend$services$subscription_gate_manifest$$$function__3__legacy_alias_tuple+0x5bc>
100e826b4:     	b	0x100e822b4 <_impl_backend$services$subscription_gate_manifest$$$function__3__legacy_alias_tuple+0x2b0>
100e826b8:     	mov	x24, x0
100e826bc:     	bl	0x1024c43b8 <_MAKE_ITERATOR>
100e826c0:     	mov	x26, x0
100e826c4:     	ldr	x8, [x24]
100e826c8:     	subs	x8, x8, #0x1
100e826cc:     	str	x8, [x24]
100e826d0:     	b.ne	0x100e826e4 <_impl_backend$services$subscription_gate_manifest$$$function__3__legacy_alias_tuple+0x6e0>
100e826d4:     	ldr	x8, [x24, #0x8]
100e826d8:     	ldr	x8, [x8, #0x30]
100e826dc:     	mov	x0, x24
100e826e0:     	blr	x8
100e826e4:     	cbz	x26, 0x100e82308 <_impl_backend$services$subscription_gate_manifest$$$function__3__legacy_alias_tuple+0x304>
100e826e8:     	mov	x8, #0x0                ; =0
100e826ec:     	mov	x25, #0x0               ; =0
100e826f0:     	mov	x27, #0x0               ; =0
100e826f4:     	mov	x28, #0x0               ; =0
100e826f8:     	mov	x24, #0x0               ; =0
100e826fc:     	str	x26, [sp, #0x40]
100e82700:     	mov	x9, x26
100e82704:     	str	x8, [sp, #0x60]
100e82708:     	ldr	x8, [x9, #0x8]
100e8270c:     	ldr	x8, [x8, #0xe0]
100e82710:     	mov	x26, x9
100e82714:     	cbz	x8, 0x100e83424 <_impl_backend$services$subscription_gate_manifest$$$function__3__legacy_alias_tuple+0x1420>
100e82718:     	mov	x0, x26
100e8271c:     	blr	x8
100e82720:     	str	x0, [sp, #0x58]
100e82724:     	cbz	x0, 0x100e83434 <_impl_backend$services$subscription_gate_manifest$$$function__3__legacy_alias_tuple+0x1430>
100e82728:     	ldr	x0, [sp, #0x60]
100e8272c:     	cbz	x0, 0x100e8274c <_impl_backend$services$subscription_gate_manifest$$$function__3__legacy_alias_tuple+0x748>
100e82730:     	ldr	x8, [x0]
100e82734:     	subs	x8, x8, #0x1
100e82738:     	str	x8, [x0]
100e8273c:     	b.ne	0x100e8274c <_impl_backend$services$subscription_gate_manifest$$$function__3__legacy_alias_tuple+0x748>
100e82740:     	ldr	x8, [x0, #0x8]
100e82744:     	ldr	x8, [x8, #0x30]
100e82748:     	blr	x8
100e8274c:     	ldr	x20, [sp, #0x58]
100e82750:     	mov	x0, x20
100e82754:     	bl	0x1024c44b8 <_MAKE_UNPACK_ITERATOR>
100e82758:     	cbz	x0, 0x100e82edc <_impl_backend$services$subscription_gate_manifest$$$function__3__legacy_alias_tuple+0xed8>
100e8275c:     	mov	x26, x0
100e82760:     	ldr	x8, [x0, #0x8]
100e82764:     	ldr	x8, [x8, #0xe0]
100e82768:     	blr	x8
100e8276c:     	str	x0, [sp, #0x60]
100e82770:     	cbz	x0, 0x100e8355c <_impl_backend$services$subscription_gate_manifest$$$function__3__legacy_alias_tuple+0x1558>
100e82774:     	ldr	x8, [x26, #0x8]
100e82778:     	ldr	x8, [x8, #0xe0]
100e8277c:     	mov	x0, x26
100e82780:     	blr	x8
100e82784:     	str	x0, [sp, #0x50]
100e82788:     	cbz	x0, 0x100e83574 <_impl_backend$services$subscription_gate_manifest$$$function__3__legacy_alias_tuple+0x1570>
100e8278c:     	sub	x1, x29, #0xa0
100e82790:     	mov	x0, x21
100e82794:     	mov	x2, x26
100e82798:     	bl	0x100e83718 <_UNPACK_ITERATOR_CHECK>
100e8279c:     	tbz	w0, #0x0, 0x100e83590 <_impl_backend$services$subscription_gate_manifest$$$function__3__legacy_alias_tuple+0x158c>
100e827a0:     	ldr	x8, [x26]
100e827a4:     	subs	x8, x8, #0x1
100e827a8:     	str	x8, [x26]
100e827ac:     	b.ne	0x100e827c0 <_impl_backend$services$subscription_gate_manifest$$$function__3__legacy_alias_tuple+0x7bc>
100e827b0:     	ldr	x8, [x26, #0x8]
100e827b4:     	ldr	x8, [x8, #0x30]
100e827b8:     	mov	x0, x26
100e827bc:     	blr	x8
100e827c0:     	ldr	x26, [sp, #0x60]
100e827c4:     	ldr	x8, [x26]
100e827c8:     	add	x8, x8, #0x1
100e827cc:     	str	x8, [x26]
100e827d0:     	cbz	x24, 0x100e827f4 <_impl_backend$services$subscription_gate_manifest$$$function__3__legacy_alias_tuple+0x7f0>
100e827d4:     	ldr	x8, [x24]
100e827d8:     	subs	x8, x8, #0x1
100e827dc:     	str	x8, [x24]
100e827e0:     	b.ne	0x100e827f4 <_impl_backend$services$subscription_gate_manifest$$$function__3__legacy_alias_tuple+0x7f0>
100e827e4:     	ldr	x8, [x24, #0x8]
100e827e8:     	ldr	x8, [x8, #0x30]
100e827ec:     	mov	x0, x24
100e827f0:     	blr	x8
100e827f4:     	ldr	x8, [x26]
100e827f8:     	subs	x8, x8, #0x1
100e827fc:     	str	x8, [x26]
100e82800:     	b.ne	0x100e82814 <_impl_backend$services$subscription_gate_manifest$$$function__3__legacy_alias_tuple+0x810>
100e82804:     	ldr	x8, [x26, #0x8]
100e82808:     	ldr	x8, [x8, #0x30]
100e8280c:     	mov	x0, x26
100e82810:     	blr	x8
100e82814:     	ldr	x9, [sp, #0x50]
100e82818:     	ldr	x8, [x9]
100e8281c:     	add	x8, x8, #0x1
100e82820:     	str	x8, [x9]
100e82824:     	cbz	x28, 0x100e82848 <_impl_backend$services$subscription_gate_manifest$$$function__3__legacy_alias_tuple+0x844>
100e82828:     	ldr	x8, [x28]
100e8282c:     	subs	x8, x8, #0x1
100e82830:     	str	x8, [x28]
100e82834:     	b.ne	0x100e82848 <_impl_backend$services$subscription_gate_manifest$$$function__3__legacy_alias_tuple+0x844>
100e82838:     	ldr	x8, [x28, #0x8]
100e8283c:     	ldr	x8, [x8, #0x30]
100e82840:     	mov	x0, x28
100e82844:     	blr	x8
100e82848:     	ldr	x28, [sp, #0x50]
100e8284c:     	ldr	x8, [x28]
100e82850:     	subs	x8, x8, #0x1
100e82854:     	str	x8, [x28]
100e82858:     	b.ne	0x100e8286c <_impl_backend$services$subscription_gate_manifest$$$function__3__legacy_alias_tuple+0x868>
100e8285c:     	ldr	x8, [x28, #0x8]
100e82860:     	ldr	x8, [x8, #0x30]
100e82864:     	mov	x0, x28
100e82868:     	blr	x8
100e8286c:     	mov	x0, x28
100e82870:     	adrp	x1, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100e82874:     	ldr	x1, [x1, #0x98]
100e82878:     	bl	0x102592cc4 <dyld_stub_binder+0x102592cc4>
100e8287c:     	cbz	w0, 0x100e82f04 <_impl_backend$services$subscription_gate_manifest$$$function__3__legacy_alias_tuple+0xf00>
100e82880:     	cmn	w0, #0x1
100e82884:     	b.eq	0x100e83030 <_impl_backend$services$subscription_gate_manifest$$$function__3__legacy_alias_tuple+0x102c>
100e82888:     	adrp	x8, 0x1025d0000 <_Nuitka_Loader_Type+0x30>
100e8288c:     	add	x8, x8, #0xf78
100e82890:     	ldr	x2, [x8, #0x160]
100e82894:     	mov	x0, x21
100e82898:     	mov	x1, x28
100e8289c:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
100e828a0:     	cbz	x0, 0x100e82e90 <_impl_backend$services$subscription_gate_manifest$$$function__3__legacy_alias_tuple+0xe8c>
100e828a4:     	mov	x26, x0
100e828a8:     	mov	w8, #0x2d               ; =45
100e828ac:     	str	w8, [x23, #0x28]
100e828b0:     	adrp	x8, 0x102625000 <__MergedGlobals.107+0x618>
100e828b4:     	ldr	x2, [x8, #0x4a8]
100e828b8:     	mov	x0, x21
100e828bc:     	mov	x1, x26
100e828c0:     	bl	0x10257083c <_CALL_FUNCTION_WITH_POS_ARGS1>
100e828c4:     	mov	x24, x0
100e828c8:     	ldr	x8, [x26]
100e828cc:     	subs	x8, x8, #0x1
100e828d0:     	str	x8, [x26]
100e828d4:     	b.ne	0x100e828e8 <_impl_backend$services$subscription_gate_manifest$$$function__3__legacy_alias_tuple+0x8e4>
100e828d8:     	ldr	x8, [x26, #0x8]
100e828dc:     	ldr	x8, [x8, #0x30]
100e828e0:     	mov	x0, x26
100e828e4:     	blr	x8
100e828e8:     	cbz	x24, 0x100e82e90 <_impl_backend$services$subscription_gate_manifest$$$function__3__legacy_alias_tuple+0xe8c>
100e828ec:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100e828f0:     	ldr	x8, [x8, #0x3a0]
100e828f4:     	cmp	x24, x8
100e828f8:     	b.eq	0x100e82940 <_impl_backend$services$subscription_gate_manifest$$$function__3__legacy_alias_tuple+0x93c>
100e828fc:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100e82900:     	ldr	x8, [x8, #0x380]
100e82904:     	cmp	x24, x8
100e82908:     	b.eq	0x100e82988 <_impl_backend$services$subscription_gate_manifest$$$function__3__legacy_alias_tuple+0x984>
100e8290c:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100e82910:     	ldr	x8, [x8, #0x388]
100e82914:     	cmp	x24, x8
100e82918:     	b.eq	0x100e82988 <_impl_backend$services$subscription_gate_manifest$$$function__3__legacy_alias_tuple+0x984>
100e8291c:     	ldr	x8, [x24, #0x8]
100e82920:     	ldr	x9, [x8, #0x60]
100e82924:     	cbz	x9, 0x100e82948 <_impl_backend$services$subscription_gate_manifest$$$function__3__legacy_alias_tuple+0x944>
100e82928:     	ldr	x9, [x9, #0x48]
100e8292c:     	cbz	x9, 0x100e82948 <_impl_backend$services$subscription_gate_manifest$$$function__3__legacy_alias_tuple+0x944>
100e82930:     	mov	x0, x24
100e82934:     	blr	x9
100e82938:     	sxtw	x0, w0
100e8293c:     	b	0x100e8297c <_impl_backend$services$subscription_gate_manifest$$$function__3__legacy_alias_tuple+0x978>
100e82940:     	mov	x24, x8
100e82944:     	b	0x100e829c0 <_impl_backend$services$subscription_gate_manifest$$$function__3__legacy_alias_tuple+0x9bc>
100e82948:     	ldr	x9, [x8, #0x70]
100e8294c:     	cbz	x9, 0x100e82964 <_impl_backend$services$subscription_gate_manifest$$$function__3__legacy_alias_tuple+0x960>
100e82950:     	ldr	x9, [x9]
100e82954:     	cbz	x9, 0x100e82964 <_impl_backend$services$subscription_gate_manifest$$$function__3__legacy_alias_tuple+0x960>
100e82958:     	mov	x0, x24
100e8295c:     	blr	x9
100e82960:     	b	0x100e8297c <_impl_backend$services$subscription_gate_manifest$$$function__3__legacy_alias_tuple+0x978>
100e82964:     	ldr	x8, [x8, #0x68]
100e82968:     	cbz	x8, 0x100e829c0 <_impl_backend$services$subscription_gate_manifest$$$function__3__legacy_alias_tuple+0x9bc>
100e8296c:     	ldr	x8, [x8]
100e82970:     	cbz	x8, 0x100e829c0 <_impl_backend$services$subscription_gate_manifest$$$function__3__legacy_alias_tuple+0x9bc>
100e82974:     	mov	x0, x24
100e82978:     	blr	x8
100e8297c:     	cmp	x0, #0x0
100e82980:     	b.gt	0x100e829c0 <_impl_backend$services$subscription_gate_manifest$$$function__3__legacy_alias_tuple+0x9bc>
100e82984:     	cbnz	x0, 0x100e83394 <_impl_backend$services$subscription_gate_manifest$$$function__3__legacy_alias_tuple+0x1390>
100e82988:     	ldr	x8, [x24]
100e8298c:     	subs	x8, x8, #0x1
100e82990:     	str	x8, [x24]
100e82994:     	b.ne	0x100e829a8 <_impl_backend$services$subscription_gate_manifest$$$function__3__legacy_alias_tuple+0x9a4>
100e82998:     	ldr	x8, [x24, #0x8]
100e8299c:     	ldr	x8, [x8, #0x30]
100e829a0:     	mov	x0, x24
100e829a4:     	blr	x8
100e829a8:     	adrp	x8, 0x1025d0000 <_Nuitka_Loader_Type+0x30>
100e829ac:     	add	x8, x8, #0xf78
100e829b0:     	ldr	x24, [x8, #0x48]
100e829b4:     	ldr	x8, [x24]
100e829b8:     	add	x8, x8, #0x1
100e829bc:     	str	x8, [x24]
100e829c0:     	mov	x0, x24
100e829c4:     	bl	0x10256f3f4 <_BUILTIN_UNICODE1>
100e829c8:     	mov	x26, x0
100e829cc:     	ldr	x8, [x24]
100e829d0:     	subs	x8, x8, #0x1
100e829d4:     	str	x8, [x24]
100e829d8:     	b.ne	0x100e829ec <_impl_backend$services$subscription_gate_manifest$$$function__3__legacy_alias_tuple+0x9e8>
100e829dc:     	ldr	x8, [x24, #0x8]
100e829e0:     	ldr	x8, [x8, #0x30]
100e829e4:     	mov	x0, x24
100e829e8:     	blr	x8
100e829ec:     	cbz	x26, 0x100e82e90 <_impl_backend$services$subscription_gate_manifest$$$function__3__legacy_alias_tuple+0xe8c>
100e829f0:     	adrp	x8, 0x102625000 <__MergedGlobals.107+0x618>
100e829f4:     	ldr	x2, [x8, #0x460]
100e829f8:     	mov	x0, x21
100e829fc:     	mov	x1, x26
100e82a00:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
100e82a04:     	mov	x24, x0
100e82a08:     	ldr	x8, [x26]
100e82a0c:     	subs	x8, x8, #0x1
100e82a10:     	str	x8, [x26]
100e82a14:     	b.ne	0x100e82a28 <_impl_backend$services$subscription_gate_manifest$$$function__3__legacy_alias_tuple+0xa24>
100e82a18:     	ldr	x8, [x26, #0x8]
100e82a1c:     	ldr	x8, [x8, #0x30]
100e82a20:     	mov	x0, x26
100e82a24:     	blr	x8
100e82a28:     	cbz	x24, 0x100e82e90 <_impl_backend$services$subscription_gate_manifest$$$function__3__legacy_alias_tuple+0xe8c>
100e82a2c:     	mov	w8, #0x2d               ; =45
100e82a30:     	str	w8, [x23, #0x28]
100e82a34:     	mov	x0, x21
100e82a38:     	mov	x1, x24
100e82a3c:     	bl	0x102569fa0 <_CALL_FUNCTION_NO_ARGS>
100e82a40:     	ldr	x8, [x24]
100e82a44:     	subs	x8, x8, #0x1
100e82a48:     	str	x8, [x24]
100e82a4c:     	b.ne	0x100e82a68 <_impl_backend$services$subscription_gate_manifest$$$function__3__legacy_alias_tuple+0xa64>
100e82a50:     	ldr	x8, [x24, #0x8]
100e82a54:     	ldr	x8, [x8, #0x30]
100e82a58:     	mov	x26, x0
100e82a5c:     	mov	x0, x24
100e82a60:     	blr	x8
100e82a64:     	mov	x0, x26
100e82a68:     	cbz	x0, 0x100e82e90 <_impl_backend$services$subscription_gate_manifest$$$function__3__legacy_alias_tuple+0xe8c>
100e82a6c:     	str	x0, [sp, #0x38]
100e82a70:     	cbz	x27, 0x100e82a94 <_impl_backend$services$subscription_gate_manifest$$$function__3__legacy_alias_tuple+0xa90>
100e82a74:     	ldr	x8, [x27]
100e82a78:     	subs	x8, x8, #0x1
100e82a7c:     	str	x8, [x27]
100e82a80:     	b.ne	0x100e82a94 <_impl_backend$services$subscription_gate_manifest$$$function__3__legacy_alias_tuple+0xa90>
100e82a84:     	ldr	x8, [x27, #0x8]
100e82a88:     	ldr	x8, [x8, #0x30]
100e82a8c:     	mov	x0, x27
100e82a90:     	blr	x8
100e82a94:     	adrp	x27, 0x1025d0000 <_Nuitka_Loader_Type+0x30>
100e82a98:     	add	x27, x27, #0xf78
100e82a9c:     	ldr	x2, [x27, #0x160]
100e82aa0:     	mov	x0, x21
100e82aa4:     	mov	x1, x28
100e82aa8:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
100e82aac:     	cbz	x0, 0x100e82eb4 <_impl_backend$services$subscription_gate_manifest$$$function__3__legacy_alias_tuple+0xeb0>
100e82ab0:     	mov	x26, x0
100e82ab4:     	mov	w8, #0x2e               ; =46
100e82ab8:     	str	w8, [x23, #0x28]
100e82abc:     	adrp	x8, 0x102625000 <__MergedGlobals.107+0x618>
100e82ac0:     	ldr	x2, [x8, #0x4b0]
100e82ac4:     	mov	x0, x21
100e82ac8:     	mov	x1, x26
100e82acc:     	bl	0x10257083c <_CALL_FUNCTION_WITH_POS_ARGS1>
100e82ad0:     	mov	x24, x0
100e82ad4:     	ldr	x8, [x26]
100e82ad8:     	subs	x8, x8, #0x1
100e82adc:     	str	x8, [x26]
100e82ae0:     	b.ne	0x100e82af4 <_impl_backend$services$subscription_gate_manifest$$$function__3__legacy_alias_tuple+0xaf0>
100e82ae4:     	ldr	x8, [x26, #0x8]
100e82ae8:     	ldr	x8, [x8, #0x30]
100e82aec:     	mov	x0, x26
100e82af0:     	blr	x8
100e82af4:     	cbz	x24, 0x100e82eb4 <_impl_backend$services$subscription_gate_manifest$$$function__3__legacy_alias_tuple+0xeb0>
100e82af8:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100e82afc:     	ldr	x8, [x8, #0x3a0]
100e82b00:     	cmp	x24, x8
100e82b04:     	b.eq	0x100e82b4c <_impl_backend$services$subscription_gate_manifest$$$function__3__legacy_alias_tuple+0xb48>
100e82b08:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100e82b0c:     	ldr	x8, [x8, #0x380]
100e82b10:     	cmp	x24, x8
100e82b14:     	b.eq	0x100e82b94 <_impl_backend$services$subscription_gate_manifest$$$function__3__legacy_alias_tuple+0xb90>
100e82b18:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100e82b1c:     	ldr	x8, [x8, #0x388]
100e82b20:     	cmp	x24, x8
100e82b24:     	b.eq	0x100e82b94 <_impl_backend$services$subscription_gate_manifest$$$function__3__legacy_alias_tuple+0xb90>
100e82b28:     	ldr	x8, [x24, #0x8]
100e82b2c:     	ldr	x9, [x8, #0x60]
100e82b30:     	cbz	x9, 0x100e82b54 <_impl_backend$services$subscription_gate_manifest$$$function__3__legacy_alias_tuple+0xb50>
100e82b34:     	ldr	x9, [x9, #0x48]
100e82b38:     	cbz	x9, 0x100e82b54 <_impl_backend$services$subscription_gate_manifest$$$function__3__legacy_alias_tuple+0xb50>
100e82b3c:     	mov	x0, x24
100e82b40:     	blr	x9
100e82b44:     	sxtw	x0, w0
100e82b48:     	b	0x100e82b88 <_impl_backend$services$subscription_gate_manifest$$$function__3__legacy_alias_tuple+0xb84>
100e82b4c:     	mov	x24, x8
100e82b50:     	b	0x100e82bc4 <_impl_backend$services$subscription_gate_manifest$$$function__3__legacy_alias_tuple+0xbc0>
100e82b54:     	ldr	x9, [x8, #0x70]
100e82b58:     	cbz	x9, 0x100e82b70 <_impl_backend$services$subscription_gate_manifest$$$function__3__legacy_alias_tuple+0xb6c>
100e82b5c:     	ldr	x9, [x9]
100e82b60:     	cbz	x9, 0x100e82b70 <_impl_backend$services$subscription_gate_manifest$$$function__3__legacy_alias_tuple+0xb6c>
100e82b64:     	mov	x0, x24
100e82b68:     	blr	x9
100e82b6c:     	b	0x100e82b88 <_impl_backend$services$subscription_gate_manifest$$$function__3__legacy_alias_tuple+0xb84>
100e82b70:     	ldr	x8, [x8, #0x68]
100e82b74:     	cbz	x8, 0x100e82bc4 <_impl_backend$services$subscription_gate_manifest$$$function__3__legacy_alias_tuple+0xbc0>
100e82b78:     	ldr	x8, [x8]
100e82b7c:     	cbz	x8, 0x100e82bc4 <_impl_backend$services$subscription_gate_manifest$$$function__3__legacy_alias_tuple+0xbc0>
100e82b80:     	mov	x0, x24
100e82b84:     	blr	x8
100e82b88:     	cmp	x0, #0x0
100e82b8c:     	b.gt	0x100e82bc4 <_impl_backend$services$subscription_gate_manifest$$$function__3__legacy_alias_tuple+0xbc0>
100e82b90:     	cbnz	x0, 0x100e833dc <_impl_backend$services$subscription_gate_manifest$$$function__3__legacy_alias_tuple+0x13d8>
100e82b94:     	ldr	x8, [x24]
100e82b98:     	subs	x8, x8, #0x1
100e82b9c:     	str	x8, [x24]
100e82ba0:     	b.ne	0x100e82bb4 <_impl_backend$services$subscription_gate_manifest$$$function__3__legacy_alias_tuple+0xbb0>
100e82ba4:     	ldr	x8, [x24, #0x8]
100e82ba8:     	ldr	x8, [x8, #0x30]
100e82bac:     	mov	x0, x24
100e82bb0:     	blr	x8
100e82bb4:     	ldr	x24, [x27, #0x48]
100e82bb8:     	ldr	x8, [x24]
100e82bbc:     	add	x8, x8, #0x1
100e82bc0:     	str	x8, [x24]
100e82bc4:     	mov	x0, x24
100e82bc8:     	bl	0x10256f3f4 <_BUILTIN_UNICODE1>
100e82bcc:     	mov	x26, x0
100e82bd0:     	ldr	x8, [x24]
100e82bd4:     	subs	x8, x8, #0x1
100e82bd8:     	str	x8, [x24]
100e82bdc:     	b.ne	0x100e82bf0 <_impl_backend$services$subscription_gate_manifest$$$function__3__legacy_alias_tuple+0xbec>
100e82be0:     	ldr	x8, [x24, #0x8]
100e82be4:     	ldr	x8, [x8, #0x30]
100e82be8:     	mov	x0, x24
100e82bec:     	blr	x8
100e82bf0:     	cbz	x26, 0x100e82eb4 <_impl_backend$services$subscription_gate_manifest$$$function__3__legacy_alias_tuple+0xeb0>
100e82bf4:     	adrp	x8, 0x102625000 <__MergedGlobals.107+0x618>
100e82bf8:     	ldr	x2, [x8, #0x460]
100e82bfc:     	mov	x0, x21
100e82c00:     	mov	x1, x26
100e82c04:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
100e82c08:     	mov	x24, x0
100e82c0c:     	ldr	x8, [x26]
100e82c10:     	subs	x8, x8, #0x1
100e82c14:     	str	x8, [x26]
100e82c18:     	b.ne	0x100e82c2c <_impl_backend$services$subscription_gate_manifest$$$function__3__legacy_alias_tuple+0xc28>
100e82c1c:     	ldr	x8, [x26, #0x8]
100e82c20:     	ldr	x8, [x8, #0x30]
100e82c24:     	mov	x0, x26
100e82c28:     	blr	x8
100e82c2c:     	cbz	x24, 0x100e82eb4 <_impl_backend$services$subscription_gate_manifest$$$function__3__legacy_alias_tuple+0xeb0>
100e82c30:     	mov	w8, #0x2e               ; =46
100e82c34:     	str	w8, [x23, #0x28]
100e82c38:     	mov	x0, x21
100e82c3c:     	mov	x1, x24
100e82c40:     	bl	0x102569fa0 <_CALL_FUNCTION_NO_ARGS>
100e82c44:     	mov	x10, x0
100e82c48:     	ldr	x8, [x24]
100e82c4c:     	subs	x8, x8, #0x1
100e82c50:     	str	x8, [x24]
100e82c54:     	str	x0, [sp, #0x48]
100e82c58:     	b.ne	0x100e82c70 <_impl_backend$services$subscription_gate_manifest$$$function__3__legacy_alias_tuple+0xc6c>
100e82c5c:     	ldr	x8, [x24, #0x8]
100e82c60:     	ldr	x8, [x8, #0x30]
100e82c64:     	mov	x0, x24
100e82c68:     	blr	x8
100e82c6c:     	ldr	x10, [sp, #0x48]
100e82c70:     	cbz	x10, 0x100e83050 <_impl_backend$services$subscription_gate_manifest$$$function__3__legacy_alias_tuple+0x104c>
100e82c74:     	cbz	x25, 0x100e82c9c <_impl_backend$services$subscription_gate_manifest$$$function__3__legacy_alias_tuple+0xc98>
100e82c78:     	ldr	x8, [x25]
100e82c7c:     	subs	x8, x8, #0x1
100e82c80:     	str	x8, [x25]
100e82c84:     	b.ne	0x100e82c9c <_impl_backend$services$subscription_gate_manifest$$$function__3__legacy_alias_tuple+0xc98>
100e82c88:     	ldr	x8, [x25, #0x8]
100e82c8c:     	ldr	x8, [x8, #0x30]
100e82c90:     	mov	x0, x25
100e82c94:     	blr	x8
100e82c98:     	ldr	x10, [sp, #0x48]
100e82c9c:     	ldr	x26, [sp, #0x38]
100e82ca0:     	adrp	x24, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100e82ca4:     	ldr	x24, [x24, #0x3a0]
100e82ca8:     	cmp	x26, x24
100e82cac:     	ldr	x25, [sp, #0x60]
100e82cb0:     	b.eq	0x100e82d38 <_impl_backend$services$subscription_gate_manifest$$$function__3__legacy_alias_tuple+0xd34>
100e82cb4:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100e82cb8:     	ldr	x8, [x8, #0x380]
100e82cbc:     	cmp	x26, x8
100e82cc0:     	b.eq	0x100e8321c <_impl_backend$services$subscription_gate_manifest$$$function__3__legacy_alias_tuple+0x1218>
100e82cc4:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100e82cc8:     	ldr	x8, [x8, #0x388]
100e82ccc:     	cmp	x26, x8
100e82cd0:     	b.eq	0x100e8321c <_impl_backend$services$subscription_gate_manifest$$$function__3__legacy_alias_tuple+0x1218>
100e82cd4:     	ldr	x8, [x26, #0x8]
100e82cd8:     	ldr	x9, [x8, #0x60]
100e82cdc:     	cbz	x9, 0x100e82cf8 <_impl_backend$services$subscription_gate_manifest$$$function__3__legacy_alias_tuple+0xcf4>
100e82ce0:     	ldr	x9, [x9, #0x48]
100e82ce4:     	cbz	x9, 0x100e82cf8 <_impl_backend$services$subscription_gate_manifest$$$function__3__legacy_alias_tuple+0xcf4>
100e82ce8:     	mov	x0, x26
100e82cec:     	blr	x9
100e82cf0:     	sxtw	x0, w0
100e82cf4:     	b	0x100e82d2c <_impl_backend$services$subscription_gate_manifest$$$function__3__legacy_alias_tuple+0xd28>
100e82cf8:     	ldr	x9, [x8, #0x70]
100e82cfc:     	cbz	x9, 0x100e82d14 <_impl_backend$services$subscription_gate_manifest$$$function__3__legacy_alias_tuple+0xd10>
100e82d00:     	ldr	x9, [x9]
100e82d04:     	cbz	x9, 0x100e82d14 <_impl_backend$services$subscription_gate_manifest$$$function__3__legacy_alias_tuple+0xd10>
100e82d08:     	mov	x0, x26
100e82d0c:     	blr	x9
100e82d10:     	b	0x100e82d2c <_impl_backend$services$subscription_gate_manifest$$$function__3__legacy_alias_tuple+0xd28>
100e82d14:     	ldr	x8, [x8, #0x68]
100e82d18:     	cbz	x8, 0x100e82d38 <_impl_backend$services$subscription_gate_manifest$$$function__3__legacy_alias_tuple+0xd34>
100e82d1c:     	ldr	x8, [x8]
100e82d20:     	cbz	x8, 0x100e82d38 <_impl_backend$services$subscription_gate_manifest$$$function__3__legacy_alias_tuple+0xd34>
100e82d24:     	mov	x0, x26
100e82d28:     	blr	x8
100e82d2c:     	cmp	x0, #0x0
100e82d30:     	ldr	x10, [sp, #0x48]
100e82d34:     	b.le	0x100e831b4 <_impl_backend$services$subscription_gate_manifest$$$function__3__legacy_alias_tuple+0x11b0>
100e82d38:     	cmp	x10, x24
100e82d3c:     	b.eq	0x100e82dc4 <_impl_backend$services$subscription_gate_manifest$$$function__3__legacy_alias_tuple+0xdc0>
100e82d40:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100e82d44:     	ldr	x8, [x8, #0x380]
100e82d48:     	cmp	x10, x8
100e82d4c:     	b.eq	0x100e8321c <_impl_backend$services$subscription_gate_manifest$$$function__3__legacy_alias_tuple+0x1218>
100e82d50:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100e82d54:     	ldr	x8, [x8, #0x388]
100e82d58:     	cmp	x10, x8
100e82d5c:     	b.eq	0x100e8321c <_impl_backend$services$subscription_gate_manifest$$$function__3__legacy_alias_tuple+0x1218>
100e82d60:     	ldr	x8, [x10, #0x8]
100e82d64:     	ldr	x9, [x8, #0x60]
100e82d68:     	cbz	x9, 0x100e82d84 <_impl_backend$services$subscription_gate_manifest$$$function__3__legacy_alias_tuple+0xd80>
100e82d6c:     	ldr	x9, [x9, #0x48]
100e82d70:     	cbz	x9, 0x100e82d84 <_impl_backend$services$subscription_gate_manifest$$$function__3__legacy_alias_tuple+0xd80>
100e82d74:     	mov	x0, x10
100e82d78:     	blr	x9
100e82d7c:     	sxtw	x0, w0
100e82d80:     	b	0x100e82db8 <_impl_backend$services$subscription_gate_manifest$$$function__3__legacy_alias_tuple+0xdb4>
100e82d84:     	ldr	x9, [x8, #0x70]
100e82d88:     	cbz	x9, 0x100e82da0 <_impl_backend$services$subscription_gate_manifest$$$function__3__legacy_alias_tuple+0xd9c>
100e82d8c:     	ldr	x9, [x9]
100e82d90:     	cbz	x9, 0x100e82da0 <_impl_backend$services$subscription_gate_manifest$$$function__3__legacy_alias_tuple+0xd9c>
100e82d94:     	mov	x0, x10
100e82d98:     	blr	x9
100e82d9c:     	b	0x100e82db8 <_impl_backend$services$subscription_gate_manifest$$$function__3__legacy_alias_tuple+0xdb4>
100e82da0:     	ldr	x8, [x8, #0x68]
100e82da4:     	cbz	x8, 0x100e82dc4 <_impl_backend$services$subscription_gate_manifest$$$function__3__legacy_alias_tuple+0xdc0>
100e82da8:     	ldr	x8, [x8]
100e82dac:     	cbz	x8, 0x100e82dc4 <_impl_backend$services$subscription_gate_manifest$$$function__3__legacy_alias_tuple+0xdc0>
100e82db0:     	mov	x0, x10
100e82db4:     	blr	x8
100e82db8:     	cmp	x0, #0x0
100e82dbc:     	ldr	x9, [sp, #0x48]
100e82dc0:     	b.le	0x100e831e8 <_impl_backend$services$subscription_gate_manifest$$$function__3__legacy_alias_tuple+0x11e4>
100e82dc4:     	cbz	x22, 0x100e8307c <_impl_backend$services$subscription_gate_manifest$$$function__3__legacy_alias_tuple+0x1078>
100e82dc8:     	adrp	x27, 0x102625000 <__MergedGlobals.107+0x618>
100e82dcc:     	add	x27, x27, #0x4c0
100e82dd0:     	ldr	x24, [x27]
100e82dd4:     	mov	w0, #0x2                ; =2
100e82dd8:     	bl	0x102592fd0 <dyld_stub_binder+0x102592fd0>
100e82ddc:     	mov	x25, x0
100e82de0:     	mov	x1, x24
100e82de4:     	mov	x2, x26
100e82de8:     	bl	0x102592904 <dyld_stub_binder+0x102592904>
100e82dec:     	ldr	x1, [x27, #0x8]
100e82df0:     	mov	x0, x25
100e82df4:     	ldr	x2, [sp, #0x48]
100e82df8:     	bl	0x102592904 <dyld_stub_binder+0x102592904>
100e82dfc:     	mov	x0, x22
100e82e00:     	mov	x1, x25
100e82e04:     	bl	0x10241197c <_LIST_APPEND1>
100e82e08:     	ldr	x24, [x21, #0x10]
100e82e0c:     	ldr	x8, [x24, #0x28]
100e82e10:     	add	x8, x8, #0x160
100e82e14:     	ldar	w8, [x8]
100e82e18:     	cbnz	w8, 0x100e82e28 <_impl_backend$services$subscription_gate_manifest$$$function__3__legacy_alias_tuple+0xe24>
100e82e1c:     	add	x8, x24, #0x78
100e82e20:     	ldar	w8, [x8]
100e82e24:     	cbz	w8, 0x100e82e38 <_impl_backend$services$subscription_gate_manifest$$$function__3__legacy_alias_tuple+0xe34>
100e82e28:     	bl	0x102592f7c <dyld_stub_binder+0x102592f7c>
100e82e2c:     	tbz	w0, #0x1f, 0x100e82e38 <_impl_backend$services$subscription_gate_manifest$$$function__3__legacy_alias_tuple+0xe34>
100e82e30:     	ldur	x8, [x21, #0x60]
100e82e34:     	cbnz	x8, 0x100e82e74 <_impl_backend$services$subscription_gate_manifest$$$function__3__legacy_alias_tuple+0xe70>
100e82e38:     	add	x8, x24, #0x68
100e82e3c:     	ldar	w8, [x8]
100e82e40:     	cbz	w8, 0x100e82e50 <_impl_backend$services$subscription_gate_manifest$$$function__3__legacy_alias_tuple+0xe4c>
100e82e44:     	bl	0x1025929b8 <dyld_stub_binder+0x1025929b8>
100e82e48:     	mov	x0, x21
100e82e4c:     	bl	0x102592994 <dyld_stub_binder+0x102592994>
100e82e50:     	ldp	x8, x24, [sp, #0x58]
100e82e54:     	ldr	x1, [x21, #0x90]
100e82e58:     	ldp	x9, x25, [sp, #0x40]
100e82e5c:     	mov	x27, x26
100e82e60:     	cbz	x1, 0x100e82704 <_impl_backend$services$subscription_gate_manifest$$$function__3__legacy_alias_tuple+0x700>
100e82e64:     	str	xzr, [x21, #0x90]
100e82e68:     	mov	x0, x21
100e82e6c:     	bl	0x100e81f54 <_SET_CURRENT_EXCEPTION_TYPE0>
100e82e70:     	ldr	x8, [x21, #0x60]
100e82e74:     	stur	x8, [x29, #-0xa0]
100e82e78:     	ldur	q0, [x21, #0x68]
100e82e7c:     	stur	q0, [x29, #-0x98]
100e82e80:     	mov	w26, #0x28              ; =40
100e82e84:     	stp	xzr, xzr, [x21, #0x60]
100e82e88:     	stur	xzr, [x21, #0x70]
100e82e8c:     	b	0x100e83334 <_impl_backend$services$subscription_gate_manifest$$$function__3__legacy_alias_tuple+0x1330>
100e82e90:     	ldr	q0, [x21, #0x60]
100e82e94:     	stur	q0, [x29, #-0xa0]
100e82e98:     	ldr	x8, [x21, #0x70]
100e82e9c:     	stur	x8, [x29, #-0x90]
100e82ea0:     	stp	xzr, xzr, [x21, #0x68]
100e82ea4:     	stur	xzr, [x21, #0x60]
100e82ea8:     	mov	w26, #0x2d              ; =45
100e82eac:     	ldr	x24, [sp, #0x60]
100e82eb0:     	b	0x100e8363c <_impl_backend$services$subscription_gate_manifest$$$function__3__legacy_alias_tuple+0x1638>
100e82eb4:     	ldr	q0, [x21, #0x60]
100e82eb8:     	stur	q0, [x29, #-0xa0]
100e82ebc:     	ldr	x8, [x21, #0x70]
100e82ec0:     	stur	x8, [x29, #-0x90]
100e82ec4:     	stp	xzr, xzr, [x21, #0x68]
100e82ec8:     	stur	xzr, [x21, #0x60]
100e82ecc:     	mov	w26, #0x2e              ; =46
100e82ed0:     	ldr	x24, [sp, #0x60]
100e82ed4:     	ldr	x27, [sp, #0x38]
100e82ed8:     	b	0x100e8363c <_impl_backend$services$subscription_gate_manifest$$$function__3__legacy_alias_tuple+0x1638>
100e82edc:     	ldr	q0, [x21, #0x60]
100e82ee0:     	stur	q0, [x29, #-0xa0]
100e82ee4:     	ldr	x8, [x21, #0x70]
100e82ee8:     	stur	x8, [x29, #-0x90]
100e82eec:     	stp	xzr, xzr, [x21, #0x68]
100e82ef0:     	stur	xzr, [x21, #0x60]
100e82ef4:     	str	x8, [sp, #0xc0]
100e82ef8:     	ldur	q0, [x29, #-0xa0]
100e82efc:     	str	q0, [sp, #0xb0]
100e82f00:     	b	0x100e83628 <_impl_backend$services$subscription_gate_manifest$$$function__3__legacy_alias_tuple+0x1624>
100e82f04:     	mov	x20, x22
100e82f08:     	adrp	x8, 0x102625000 <__MergedGlobals.107+0x618>
100e82f0c:     	ldr	x22, [x8, #0x490]
100e82f10:     	mov	x0, x21
100e82f14:     	mov	w1, #0x5                ; =5
100e82f18:     	bl	0x102416350 <_MAKE_TUPLE_EMPTY>
100e82f1c:     	mov	x24, x0
100e82f20:     	ldr	x8, [x22]
100e82f24:     	add	x8, x8, #0x1
100e82f28:     	str	x8, [x22]
100e82f2c:     	str	x22, [x0, #0x18]
100e82f30:     	adrp	x22, 0x1025d0000 <_Nuitka_Loader_Type+0x30>
100e82f34:     	add	x22, x22, #0xf78
100e82f38:     	ldr	x2, [x22, #0x48]
100e82f3c:     	mov	x0, x21
100e82f40:     	mov	x1, x19
100e82f44:     	bl	0x10241882c <_BUILTIN_FORMAT>
100e82f48:     	cbz	x0, 0x100e8316c <_impl_backend$services$subscription_gate_manifest$$$function__3__legacy_alias_tuple+0x1168>
100e82f4c:     	str	x0, [x24, #0x20]
100e82f50:     	adrp	x8, 0x102625000 <__MergedGlobals.107+0x618>
100e82f54:     	ldr	x8, [x8, #0x498]
100e82f58:     	ldr	x9, [x8]
100e82f5c:     	add	x9, x9, #0x1
100e82f60:     	str	x9, [x8]
100e82f64:     	str	x8, [x24, #0x28]
100e82f68:     	ldr	x2, [x22, #0x48]
100e82f6c:     	mov	x0, x21
100e82f70:     	mov	x1, x26
100e82f74:     	bl	0x10241882c <_BUILTIN_FORMAT>
100e82f78:     	cbz	x0, 0x100e8316c <_impl_backend$services$subscription_gate_manifest$$$function__3__legacy_alias_tuple+0x1168>
100e82f7c:     	str	x0, [x24, #0x30]
100e82f80:     	adrp	x8, 0x102625000 <__MergedGlobals.107+0x618>
100e82f84:     	ldr	x8, [x8, #0x4a0]
100e82f88:     	ldr	x9, [x8]
100e82f8c:     	add	x9, x9, #0x1
100e82f90:     	str	x9, [x8]
100e82f94:     	str	x8, [x24, #0x38]
100e82f98:     	ldr	x0, [x22, #0x48]
100e82f9c:     	mov	x1, x24
100e82fa0:     	bl	0x102592ee0 <dyld_stub_binder+0x102592ee0>
100e82fa4:     	mov	x26, x0
100e82fa8:     	ldr	x8, [x24]
100e82fac:     	subs	x8, x8, #0x1
100e82fb0:     	str	x8, [x24]
100e82fb4:     	mov	x22, x20
100e82fb8:     	b.ne	0x100e82fcc <_impl_backend$services$subscription_gate_manifest$$$function__3__legacy_alias_tuple+0xfc8>
100e82fbc:     	ldr	x8, [x24, #0x8]
100e82fc0:     	ldr	x8, [x8, #0x30]
100e82fc4:     	mov	x0, x24
100e82fc8:     	blr	x8
100e82fcc:     	mov	w8, #0x2a               ; =42
100e82fd0:     	str	w8, [x23, #0x28]
100e82fd4:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100e82fd8:     	ldr	x8, [x8, #0x1e8]
100e82fdc:     	ldr	x1, [x8]
100e82fe0:     	mov	x0, x21
100e82fe4:     	mov	x2, x26
100e82fe8:     	bl	0x10256a528 <_CALL_FUNCTION_WITH_SINGLE_ARG>
100e82fec:     	ldr	x8, [x26]
100e82ff0:     	subs	x8, x8, #0x1
100e82ff4:     	str	x8, [x26]
100e82ff8:     	b.ne	0x100e83018 <_impl_backend$services$subscription_gate_manifest$$$function__3__legacy_alias_tuple+0x1014>
100e82ffc:     	ldr	x8, [x26, #0x8]
100e83000:     	ldr	x8, [x8, #0x30]
100e83004:     	mov	x22, x0
100e83008:     	mov	x0, x26
100e8300c:     	blr	x8
100e83010:     	mov	x0, x22
100e83014:     	mov	x22, x20
100e83018:     	stur	x0, [x29, #-0xa0]
100e8301c:     	sub	x1, x29, #0xa0
100e83020:     	mov	x0, x21
100e83024:     	bl	0x102413e7c <_RAISE_EXCEPTION_WITH_TYPE>
100e83028:     	mov	w26, #0x2a              ; =42
100e8302c:     	b	0x100e831ac <_impl_backend$services$subscription_gate_manifest$$$function__3__legacy_alias_tuple+0x11a8>
100e83030:     	ldr	q0, [x21, #0x60]
100e83034:     	stur	q0, [x29, #-0xa0]
100e83038:     	ldr	x8, [x21, #0x70]
100e8303c:     	stur	x8, [x29, #-0x90]
100e83040:     	stp	xzr, xzr, [x21, #0x68]
100e83044:     	stur	xzr, [x21, #0x60]
100e83048:     	mov	w26, #0x29              ; =41
100e8304c:     	b	0x100e82eac <_impl_backend$services$subscription_gate_manifest$$$function__3__legacy_alias_tuple+0xea8>
100e83050:     	ldr	q0, [x21, #0x60]
100e83054:     	stur	q0, [x29, #-0xa0]
100e83058:     	ldr	x8, [x21, #0x70]
100e8305c:     	stur	x8, [x29, #-0x90]
100e83060:     	stp	xzr, xzr, [x21, #0x68]
100e83064:     	stur	xzr, [x21, #0x60]
100e83068:     	mov	w26, #0x2e              ; =46
100e8306c:     	ldr	x24, [sp, #0x60]
100e83070:     	ldr	x27, [sp, #0x38]
100e83074:     	ldr	x20, [sp, #0x58]
100e83078:     	b	0x100e8363c <_impl_backend$services$subscription_gate_manifest$$$function__3__legacy_alias_tuple+0x1638>
100e8307c:     	adrp	x8, 0x102625000 <__MergedGlobals.107+0x618>
100e83080:     	ldr	x2, [x8, #0x478]
100e83084:     	sub	x1, x29, #0xa0
100e83088:     	mov	x0, x21
100e8308c:     	bl	0x10240f32c <_FORMAT_UNBOUND_LOCAL_ERROR>
100e83090:     	ldur	x8, [x29, #-0xa0]
100e83094:     	adrp	x9, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100e83098:     	ldr	x9, [x9, #0x388]
100e8309c:     	cmp	x8, x9
100e830a0:     	b.eq	0x100e830c0 <_impl_backend$services$subscription_gate_manifest$$$function__3__legacy_alias_tuple+0x10bc>
100e830a4:     	cbz	x8, 0x100e830c0 <_impl_backend$services$subscription_gate_manifest$$$function__3__legacy_alias_tuple+0x10bc>
100e830a8:     	sub	x8, x29, #0xa0
100e830ac:     	sub	x1, x29, #0xa0
100e830b0:     	orr	x2, x8, #0x8
100e830b4:     	add	x3, x8, #0x10
100e830b8:     	mov	x0, x21
100e830bc:     	bl	0x10240f500 <_Nuitka_Err_NormalizeException>
100e830c0:     	ldur	x24, [x29, #-0x98]
100e830c4:     	ldr	x25, [x21, #0x140]
100e830c8:     	mov	w26, #0x33              ; =51
100e830cc:     	cmp	x25, x24
100e830d0:     	b.eq	0x100e83334 <_impl_backend$services$subscription_gate_manifest$$$function__3__legacy_alias_tuple+0x1330>
100e830d4:     	cbz	x25, 0x100e83334 <_impl_backend$services$subscription_gate_manifest$$$function__3__legacy_alias_tuple+0x1330>
100e830d8:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100e830dc:     	ldr	x8, [x8, #0x388]
100e830e0:     	cmp	x25, x8
100e830e4:     	b.eq	0x100e83334 <_impl_backend$services$subscription_gate_manifest$$$function__3__legacy_alias_tuple+0x1330>
100e830e8:     	mov	x0, x25
100e830ec:     	mov	x8, x0
100e830f0:     	ldr	x0, [x0, #0x30]
100e830f4:     	cbz	x0, 0x100e83120 <_impl_backend$services$subscription_gate_manifest$$$function__3__legacy_alias_tuple+0x111c>
100e830f8:     	cmp	x0, x24
100e830fc:     	b.ne	0x100e830ec <_impl_backend$services$subscription_gate_manifest$$$function__3__legacy_alias_tuple+0x10e8>
100e83100:     	str	xzr, [x8, #0x30]
100e83104:     	ldr	x8, [x0]
100e83108:     	subs	x8, x8, #0x1
100e8310c:     	str	x8, [x0]
100e83110:     	b.ne	0x100e83120 <_impl_backend$services$subscription_gate_manifest$$$function__3__legacy_alias_tuple+0x111c>
100e83114:     	ldr	x8, [x0, #0x8]
100e83118:     	ldr	x8, [x8, #0x30]
100e8311c:     	blr	x8
100e83120:     	ldr	x8, [x25]
100e83124:     	add	x8, x8, #0x1
100e83128:     	str	x8, [x25]
100e8312c:     	ldr	x0, [x24, #0x30]
100e83130:     	str	x25, [x24, #0x30]
100e83134:     	cbz	x0, 0x100e83154 <_impl_backend$services$subscription_gate_manifest$$$function__3__legacy_alias_tuple+0x1150>
100e83138:     	ldr	x8, [x0]
100e8313c:     	subs	x8, x8, #0x1
100e83140:     	str	x8, [x0]
100e83144:     	b.ne	0x100e83154 <_impl_backend$services$subscription_gate_manifest$$$function__3__legacy_alias_tuple+0x1150>
100e83148:     	ldr	x8, [x0, #0x8]
100e8314c:     	ldr	x8, [x8, #0x30]
100e83150:     	blr	x8
100e83154:     	mov	w26, #0x33              ; =51
100e83158:     	ldp	x28, x9, [sp, #0x50]
100e8315c:     	ldr	x25, [sp, #0x48]
100e83160:     	ldr	x27, [sp, #0x38]
100e83164:     	ldr	x24, [sp, #0x60]
100e83168:     	b	0x100e834bc <_impl_backend$services$subscription_gate_manifest$$$function__3__legacy_alias_tuple+0x14b8>
100e8316c:     	ldr	q0, [x21, #0x60]
100e83170:     	stur	q0, [x29, #-0xa0]
100e83174:     	ldr	x8, [x21, #0x70]
100e83178:     	stur	x8, [x29, #-0x90]
100e8317c:     	stp	xzr, xzr, [x21, #0x68]
100e83180:     	stur	xzr, [x21, #0x60]
100e83184:     	ldr	x8, [x24]
100e83188:     	subs	x8, x8, #0x1
100e8318c:     	str	x8, [x24]
100e83190:     	mov	x22, x20
100e83194:     	b.ne	0x100e831a8 <_impl_backend$services$subscription_gate_manifest$$$function__3__legacy_alias_tuple+0x11a4>
100e83198:     	ldr	x8, [x24, #0x8]
100e8319c:     	ldr	x8, [x8, #0x30]
100e831a0:     	mov	x0, x24
100e831a4:     	blr	x8
100e831a8:     	mov	w26, #0x2b              ; =43
100e831ac:     	ldp	x20, x24, [sp, #0x58]
100e831b0:     	b	0x100e8363c <_impl_backend$services$subscription_gate_manifest$$$function__3__legacy_alias_tuple+0x1638>
100e831b4:     	cbz	x0, 0x100e8321c <_impl_backend$services$subscription_gate_manifest$$$function__3__legacy_alias_tuple+0x1218>
100e831b8:     	ldr	q0, [x21, #0x60]
100e831bc:     	stur	q0, [x29, #-0xa0]
100e831c0:     	ldr	x8, [x21, #0x70]
100e831c4:     	stur	x8, [x29, #-0x90]
100e831c8:     	stp	xzr, xzr, [x21, #0x68]
100e831cc:     	mov	x27, x26
100e831d0:     	mov	w26, #0x2f              ; =47
100e831d4:     	stur	xzr, [x21, #0x60]
100e831d8:     	mov	x24, x25
100e831dc:     	mov	x25, x10
100e831e0:     	ldr	x20, [sp, #0x58]
100e831e4:     	b	0x100e8363c <_impl_backend$services$subscription_gate_manifest$$$function__3__legacy_alias_tuple+0x1638>
100e831e8:     	cbz	x0, 0x100e8321c <_impl_backend$services$subscription_gate_manifest$$$function__3__legacy_alias_tuple+0x1218>
100e831ec:     	ldr	q0, [x21, #0x60]
100e831f0:     	stur	q0, [x29, #-0xa0]
100e831f4:     	ldr	x8, [x21, #0x70]
100e831f8:     	stur	x8, [x29, #-0x90]
100e831fc:     	stp	xzr, xzr, [x21, #0x68]
100e83200:     	mov	x27, x26
100e83204:     	mov	w26, #0x2f              ; =47
100e83208:     	stur	xzr, [x21, #0x60]
100e8320c:     	mov	x24, x25
100e83210:     	mov	x25, x9
100e83214:     	ldr	x20, [sp, #0x58]
100e83218:     	b	0x100e8363c <_impl_backend$services$subscription_gate_manifest$$$function__3__legacy_alias_tuple+0x1638>
100e8321c:     	mov	x20, x22
100e83220:     	adrp	x8, 0x102625000 <__MergedGlobals.107+0x618>
100e83224:     	ldr	x22, [x8, #0x490]
100e83228:     	mov	x0, x21
100e8322c:     	mov	w1, #0x5                ; =5
100e83230:     	bl	0x102416350 <_MAKE_TUPLE_EMPTY>
100e83234:     	mov	x24, x0
100e83238:     	ldr	x8, [x22]
100e8323c:     	add	x8, x8, #0x1
100e83240:     	str	x8, [x22]
100e83244:     	str	x22, [x0, #0x18]
100e83248:     	ldr	x2, [x27, #0x48]
100e8324c:     	mov	x0, x21
100e83250:     	mov	x1, x19
100e83254:     	bl	0x10241882c <_BUILTIN_FORMAT>
100e83258:     	cbz	x0, 0x100e83344 <_impl_backend$services$subscription_gate_manifest$$$function__3__legacy_alias_tuple+0x1340>
100e8325c:     	str	x0, [x24, #0x20]
100e83260:     	adrp	x8, 0x102625000 <__MergedGlobals.107+0x618>
100e83264:     	ldr	x8, [x8, #0x498]
100e83268:     	ldr	x9, [x8]
100e8326c:     	add	x9, x9, #0x1
100e83270:     	str	x9, [x8]
100e83274:     	str	x8, [x24, #0x28]
100e83278:     	ldr	x2, [x27, #0x48]
100e8327c:     	mov	x0, x21
100e83280:     	mov	x1, x25
100e83284:     	bl	0x10241882c <_BUILTIN_FORMAT>
100e83288:     	cbz	x0, 0x100e83344 <_impl_backend$services$subscription_gate_manifest$$$function__3__legacy_alias_tuple+0x1340>
100e8328c:     	str	x0, [x24, #0x30]
100e83290:     	adrp	x8, 0x102625000 <__MergedGlobals.107+0x618>
100e83294:     	ldr	x8, [x8, #0x4b8]
100e83298:     	ldr	x9, [x8]
100e8329c:     	add	x9, x9, #0x1
100e832a0:     	str	x9, [x8]
100e832a4:     	str	x8, [x24, #0x38]
100e832a8:     	ldr	x0, [x27, #0x48]
100e832ac:     	mov	x1, x24
100e832b0:     	bl	0x102592ee0 <dyld_stub_binder+0x102592ee0>
100e832b4:     	mov	x25, x0
100e832b8:     	ldr	x8, [x24]
100e832bc:     	subs	x8, x8, #0x1
100e832c0:     	str	x8, [x24]
100e832c4:     	b.ne	0x100e832d8 <_impl_backend$services$subscription_gate_manifest$$$function__3__legacy_alias_tuple+0x12d4>
100e832c8:     	ldr	x8, [x24, #0x8]
100e832cc:     	ldr	x8, [x8, #0x30]
100e832d0:     	mov	x0, x24
100e832d4:     	blr	x8
100e832d8:     	mov	w8, #0x30               ; =48
100e832dc:     	str	w8, [x23, #0x28]
100e832e0:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100e832e4:     	ldr	x8, [x8, #0x1e8]
100e832e8:     	ldr	x1, [x8]
100e832ec:     	mov	x0, x21
100e832f0:     	mov	x2, x25
100e832f4:     	bl	0x10256a528 <_CALL_FUNCTION_WITH_SINGLE_ARG>
100e832f8:     	mov	x24, x0
100e832fc:     	ldr	x8, [x25]
100e83300:     	subs	x8, x8, #0x1
100e83304:     	str	x8, [x25]
100e83308:     	mov	x22, x20
100e8330c:     	b.ne	0x100e83320 <_impl_backend$services$subscription_gate_manifest$$$function__3__legacy_alias_tuple+0x131c>
100e83310:     	ldr	x8, [x25, #0x8]
100e83314:     	ldr	x8, [x8, #0x30]
100e83318:     	mov	x0, x25
100e8331c:     	blr	x8
100e83320:     	stur	x24, [x29, #-0xa0]
100e83324:     	sub	x1, x29, #0xa0
100e83328:     	mov	x0, x21
100e8332c:     	bl	0x102413e7c <_RAISE_EXCEPTION_WITH_TYPE>
100e83330:     	mov	w26, #0x30              ; =48
100e83334:     	ldp	x20, x24, [sp, #0x58]
100e83338:     	ldr	x27, [sp, #0x38]
100e8333c:     	ldr	x25, [sp, #0x48]
100e83340:     	b	0x100e8363c <_impl_backend$services$subscription_gate_manifest$$$function__3__legacy_alias_tuple+0x1638>
100e83344:     	ldr	q0, [x21, #0x60]
100e83348:     	stur	q0, [x29, #-0xa0]
100e8334c:     	ldr	x8, [x21, #0x70]
100e83350:     	stur	x8, [x29, #-0x90]
100e83354:     	stp	xzr, xzr, [x21, #0x68]
100e83358:     	stur	xzr, [x21, #0x60]
100e8335c:     	ldr	x8, [x24]
100e83360:     	subs	x8, x8, #0x1
100e83364:     	str	x8, [x24]
100e83368:     	b.ne	0x100e8337c <_impl_backend$services$subscription_gate_manifest$$$function__3__legacy_alias_tuple+0x1378>
100e8336c:     	ldr	x8, [x24, #0x8]
100e83370:     	ldr	x8, [x8, #0x30]
100e83374:     	mov	x0, x24
100e83378:     	blr	x8
100e8337c:     	mov	w26, #0x31              ; =49
100e83380:     	ldr	x27, [sp, #0x38]
100e83384:     	ldr	x25, [sp, #0x48]
100e83388:     	mov	x22, x20
100e8338c:     	ldp	x20, x24, [sp, #0x58]
100e83390:     	b	0x100e8363c <_impl_backend$services$subscription_gate_manifest$$$function__3__legacy_alias_tuple+0x1638>
100e83394:     	ldr	q0, [x21, #0x60]
100e83398:     	stur	q0, [x29, #-0xa0]
100e8339c:     	ldr	x8, [x21, #0x70]
100e833a0:     	stur	x8, [x29, #-0x90]
100e833a4:     	stp	xzr, xzr, [x21, #0x68]
100e833a8:     	stur	xzr, [x21, #0x60]
100e833ac:     	ldr	x8, [x24]
100e833b0:     	subs	x8, x8, #0x1
100e833b4:     	str	x8, [x24]
100e833b8:     	b.ne	0x100e833cc <_impl_backend$services$subscription_gate_manifest$$$function__3__legacy_alias_tuple+0x13c8>
100e833bc:     	ldr	x8, [x24, #0x8]
100e833c0:     	ldr	x8, [x8, #0x30]
100e833c4:     	mov	x0, x24
100e833c8:     	blr	x8
100e833cc:     	mov	w26, #0x2d              ; =45
100e833d0:     	ldp	x20, x24, [sp, #0x58]
100e833d4:     	ldr	x28, [sp, #0x50]
100e833d8:     	b	0x100e8363c <_impl_backend$services$subscription_gate_manifest$$$function__3__legacy_alias_tuple+0x1638>
100e833dc:     	ldr	q0, [x21, #0x60]
100e833e0:     	stur	q0, [x29, #-0xa0]
100e833e4:     	ldr	x8, [x21, #0x70]
100e833e8:     	stur	x8, [x29, #-0x90]
100e833ec:     	stp	xzr, xzr, [x21, #0x68]
100e833f0:     	stur	xzr, [x21, #0x60]
100e833f4:     	ldr	x8, [x24]
100e833f8:     	subs	x8, x8, #0x1
100e833fc:     	str	x8, [x24]
100e83400:     	b.ne	0x100e83414 <_impl_backend$services$subscription_gate_manifest$$$function__3__legacy_alias_tuple+0x1410>
100e83404:     	ldr	x8, [x24, #0x8]
100e83408:     	ldr	x8, [x8, #0x30]
100e8340c:     	mov	x0, x24
100e83410:     	blr	x8
100e83414:     	mov	w26, #0x2e              ; =46
100e83418:     	ldr	x24, [sp, #0x60]
100e8341c:     	ldr	x28, [sp, #0x50]
100e83420:     	b	0x100e83070 <_impl_backend$services$subscription_gate_manifest$$$function__3__legacy_alias_tuple+0x106c>
100e83424:     	adrp	x0, 0x102599000 <dyld_stub_binder+0x102599000>
100e83428:     	add	x0, x0, #0x9c7
100e8342c:     	mov	x1, x26
100e83430:     	bl	0x102406f00 <_SET_CURRENT_EXCEPTION_TYPE_COMPLAINT>
100e83434:     	mov	x0, x21
100e83438:     	bl	0x100e81c90 <_CHECK_AND_CLEAR_STOP_ITERATION_OCCURRED>
100e8343c:     	tbz	w0, #0x0, 0x100e8349c <_impl_backend$services$subscription_gate_manifest$$$function__3__legacy_alias_tuple+0x1498>
100e83440:     	ldr	x0, [sp, #0x60]
100e83444:     	cbz	x0, 0x100e83464 <_impl_backend$services$subscription_gate_manifest$$$function__3__legacy_alias_tuple+0x1460>
100e83448:     	ldr	x8, [x0]
100e8344c:     	subs	x8, x8, #0x1
100e83450:     	str	x8, [x0]
100e83454:     	b.ne	0x100e83464 <_impl_backend$services$subscription_gate_manifest$$$function__3__legacy_alias_tuple+0x1460>
100e83458:     	ldr	x8, [x0, #0x8]
100e8345c:     	ldr	x8, [x8, #0x30]
100e83460:     	blr	x8
100e83464:     	ldr	x8, [x26]
100e83468:     	subs	x8, x8, #0x1
100e8346c:     	str	x8, [x26]
100e83470:     	b.ne	0x100e83484 <_impl_backend$services$subscription_gate_manifest$$$function__3__legacy_alias_tuple+0x1480>
100e83474:     	ldr	x8, [x26, #0x8]
100e83478:     	ldr	x8, [x8, #0x30]
100e8347c:     	mov	x0, x26
100e83480:     	blr	x8
100e83484:     	cbz	x22, 0x100e834e0 <_impl_backend$services$subscription_gate_manifest$$$function__3__legacy_alias_tuple+0x14dc>
100e83488:     	mov	x0, x22
100e8348c:     	bl	0x102592d84 <dyld_stub_binder+0x102592d84>
100e83490:     	cbz	x0, 0x100e83538 <_impl_backend$services$subscription_gate_manifest$$$function__3__legacy_alias_tuple+0x1534>
100e83494:     	mov	x26, x0
100e83498:     	b	0x100e821a4 <_impl_backend$services$subscription_gate_manifest$$$function__3__legacy_alias_tuple+0x1a0>
100e8349c:     	ldr	q0, [x21, #0x60]
100e834a0:     	stur	q0, [x29, #-0xa0]
100e834a4:     	ldr	x8, [x21, #0x70]
100e834a8:     	stur	x8, [x29, #-0x90]
100e834ac:     	stp	xzr, xzr, [x21, #0x68]
100e834b0:     	stur	xzr, [x21, #0x60]
100e834b4:     	mov	w26, #0x28              ; =40
100e834b8:     	ldr	x9, [sp, #0x60]
100e834bc:     	ldur	q0, [x29, #-0xa0]
100e834c0:     	str	q0, [sp, #0x90]
100e834c4:     	ldur	x8, [x29, #-0x90]
100e834c8:     	str	x8, [sp, #0xa0]
100e834cc:     	stp	xzr, xzr, [x29, #-0x98]
100e834d0:     	stur	xzr, [x29, #-0xa0]
100e834d4:     	mov	x20, x9
100e834d8:     	cbnz	x9, 0x100e83654 <_impl_backend$services$subscription_gate_manifest$$$function__3__legacy_alias_tuple+0x1650>
100e834dc:     	b	0x100e83674 <_impl_backend$services$subscription_gate_manifest$$$function__3__legacy_alias_tuple+0x1670>
100e834e0:     	adrp	x8, 0x102625000 <__MergedGlobals.107+0x618>
100e834e4:     	ldr	x2, [x8, #0x478]
100e834e8:     	sub	x1, x29, #0xa0
100e834ec:     	mov	x0, x21
100e834f0:     	bl	0x10240f32c <_FORMAT_UNBOUND_LOCAL_ERROR>
100e834f4:     	ldur	x8, [x29, #-0xa0]
100e834f8:     	adrp	x9, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100e834fc:     	ldr	x9, [x9, #0x388]
100e83500:     	cmp	x8, x9
100e83504:     	b.eq	0x100e83524 <_impl_backend$services$subscription_gate_manifest$$$function__3__legacy_alias_tuple+0x1520>
100e83508:     	cbz	x8, 0x100e83524 <_impl_backend$services$subscription_gate_manifest$$$function__3__legacy_alias_tuple+0x1520>
100e8350c:     	sub	x8, x29, #0xa0
100e83510:     	sub	x1, x29, #0xa0
100e83514:     	orr	x2, x8, #0x8
100e83518:     	add	x3, x8, #0x10
100e8351c:     	mov	x0, x21
100e83520:     	bl	0x10240f500 <_Nuitka_Err_NormalizeException>
100e83524:     	ldur	x1, [x29, #-0x98]
100e83528:     	ldr	x0, [x21, #0x140]
100e8352c:     	bl	0x100e81da8 <_CHAIN_EXCEPTION>
100e83530:     	mov	x20, #0x0               ; =0
100e83534:     	b	0x100e83554 <_impl_backend$services$subscription_gate_manifest$$$function__3__legacy_alias_tuple+0x1550>
100e83538:     	mov	x20, x22
100e8353c:     	ldr	q0, [x21, #0x60]
100e83540:     	stur	q0, [x29, #-0xa0]
100e83544:     	ldr	x8, [x21, #0x70]
100e83548:     	stur	x8, [x29, #-0x90]
100e8354c:     	stp	xzr, xzr, [x21, #0x68]
100e83550:     	stur	xzr, [x21, #0x60]
100e83554:     	mov	w26, #0x34              ; =52
100e83558:     	b	0x100e82338 <_impl_backend$services$subscription_gate_manifest$$$function__3__legacy_alias_tuple+0x334>
100e8355c:     	add	x0, x21, #0x60
100e83560:     	sub	x1, x29, #0xa0
100e83564:     	sub	x3, x29, #0x80
100e83568:     	mov	x2, x21
100e8356c:     	bl	0x1024c480c <_impl_backend$services$subscription_gate_manifest$$$function__3__legacy_alias_tuple.cold.2>
100e83570:     	b	0x100e83588 <_impl_backend$services$subscription_gate_manifest$$$function__3__legacy_alias_tuple+0x1584>
100e83574:     	add	x0, x21, #0x60
100e83578:     	sub	x1, x29, #0xa0
100e8357c:     	sub	x3, x29, #0x80
100e83580:     	mov	x2, x21
100e83584:     	bl	0x1024c478c <_impl_backend$services$subscription_gate_manifest$$$function__3__legacy_alias_tuple.cold.1>
100e83588:     	ldur	x8, [x29, #-0x80]
100e8358c:     	str	x8, [sp, #0x50]
100e83590:     	ldur	q0, [x29, #-0xa0]
100e83594:     	stur	q0, [x29, #-0x80]
100e83598:     	ldur	x8, [x29, #-0x90]
100e8359c:     	stur	x8, [x29, #-0x70]
100e835a0:     	stp	xzr, xzr, [x29, #-0x98]
100e835a4:     	stur	xzr, [x29, #-0xa0]
100e835a8:     	ldr	x8, [x26]
100e835ac:     	subs	x8, x8, #0x1
100e835b0:     	str	x8, [x26]
100e835b4:     	b.ne	0x100e835c8 <_impl_backend$services$subscription_gate_manifest$$$function__3__legacy_alias_tuple+0x15c4>
100e835b8:     	ldr	x8, [x26, #0x8]
100e835bc:     	ldr	x8, [x8, #0x30]
100e835c0:     	mov	x0, x26
100e835c4:     	blr	x8
100e835c8:     	ldur	q0, [x29, #-0x80]
100e835cc:     	str	q0, [sp, #0xb0]
100e835d0:     	ldur	x8, [x29, #-0x70]
100e835d4:     	str	x8, [sp, #0xc0]
100e835d8:     	stp	xzr, xzr, [x29, #-0x98]
100e835dc:     	stur	xzr, [x29, #-0xa0]
100e835e0:     	ldr	x0, [sp, #0x60]
100e835e4:     	cbz	x0, 0x100e83604 <_impl_backend$services$subscription_gate_manifest$$$function__3__legacy_alias_tuple+0x1600>
100e835e8:     	ldr	x8, [x0]
100e835ec:     	subs	x8, x8, #0x1
100e835f0:     	str	x8, [x0]
100e835f4:     	b.ne	0x100e83604 <_impl_backend$services$subscription_gate_manifest$$$function__3__legacy_alias_tuple+0x1600>
100e835f8:     	ldr	x8, [x0, #0x8]
100e835fc:     	ldr	x8, [x8, #0x30]
100e83600:     	blr	x8
100e83604:     	ldr	x0, [sp, #0x50]
100e83608:     	cbz	x0, 0x100e83628 <_impl_backend$services$subscription_gate_manifest$$$function__3__legacy_alias_tuple+0x1624>
100e8360c:     	ldr	x8, [x0]
100e83610:     	subs	x8, x8, #0x1
100e83614:     	str	x8, [x0]
100e83618:     	b.ne	0x100e83628 <_impl_backend$services$subscription_gate_manifest$$$function__3__legacy_alias_tuple+0x1624>
100e8361c:     	ldr	x8, [x0, #0x8]
100e83620:     	ldr	x8, [x8, #0x30]
100e83624:     	blr	x8
100e83628:     	ldr	q0, [sp, #0xb0]
100e8362c:     	stur	q0, [x29, #-0xa0]
100e83630:     	ldr	x8, [sp, #0xc0]
100e83634:     	stur	x8, [x29, #-0x90]
100e83638:     	mov	w26, #0x28              ; =40
100e8363c:     	ldur	q0, [x29, #-0xa0]
100e83640:     	str	q0, [sp, #0x90]
100e83644:     	ldur	x8, [x29, #-0x90]
100e83648:     	str	x8, [sp, #0xa0]
100e8364c:     	stp	xzr, xzr, [x29, #-0x98]
100e83650:     	stur	xzr, [x29, #-0xa0]
100e83654:     	ldr	x8, [x20]
100e83658:     	subs	x8, x8, #0x1
100e8365c:     	str	x8, [x20]
100e83660:     	b.ne	0x100e83674 <_impl_backend$services$subscription_gate_manifest$$$function__3__legacy_alias_tuple+0x1670>
100e83664:     	ldr	x8, [x20, #0x8]
100e83668:     	ldr	x8, [x8, #0x30]
100e8366c:     	mov	x0, x20
100e83670:     	blr	x8
100e83674:     	mov	x20, x22
100e83678:     	ldr	x0, [sp, #0x40]
100e8367c:     	ldr	x8, [x0]
100e83680:     	subs	x8, x8, #0x1
100e83684:     	str	x8, [x0]
100e83688:     	b.ne	0x100e83698 <_impl_backend$services$subscription_gate_manifest$$$function__3__legacy_alias_tuple+0x1694>
100e8368c:     	ldr	x8, [x0, #0x8]
100e83690:     	ldr	x8, [x8, #0x30]
100e83694:     	blr	x8
100e83698:     	ldr	q0, [sp, #0x90]
100e8369c:     	stur	q0, [x29, #-0xa0]
100e836a0:     	ldr	x8, [sp, #0xa0]
100e836a4:     	stur	x8, [x29, #-0x90]
100e836a8:     	b	0x100e82338 <_impl_backend$services$subscription_gate_manifest$$$function__3__legacy_alias_tuple+0x334>
100e836ac:     	bl	0x1025930f0 <dyld_stub_binder+0x1025930f0>

0000000100e83948 <_impl_backend$services$subscription_gate_manifest$$$function__4__load_subscription_gate_document>:
100e83948:     	sub	sp, sp, #0x150
100e8394c:     	stp	x28, x27, [sp, #0xf0]
100e83950:     	stp	x26, x25, [sp, #0x100]
100e83954:     	stp	x24, x23, [sp, #0x110]
100e83958:     	stp	x22, x21, [sp, #0x120]
100e8395c:     	stp	x20, x19, [sp, #0x130]
100e83960:     	stp	x29, x30, [sp, #0x140]
100e83964:     	add	x29, sp, #0x140
100e83968:     	mov	x19, x0
100e8396c:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100e83970:     	ldr	x8, [x8, #0x10]
100e83974:     	ldr	x8, [x8]
100e83978:     	stur	x8, [x29, #-0x60]
100e8397c:     	stp	xzr, xzr, [sp, #0xa0]
100e83980:     	str	xzr, [sp, #0xb0]
100e83984:     	adrp	x26, 0x102625000 <__MergedGlobals.107+0x618>
100e83988:     	ldr	x20, [x26, #0x378]
100e8398c:     	cbz	x20, 0x100e839cc <_impl_backend$services$subscription_gate_manifest$$$function__4__load_subscription_gate_document+0x84>
100e83990:     	ldr	x8, [x20]
100e83994:     	cmp	x8, #0x2
100e83998:     	b.lt	0x100e839a8 <_impl_backend$services$subscription_gate_manifest$$$function__4__load_subscription_gate_document+0x60>
100e8399c:     	sub	x8, x8, #0x1
100e839a0:     	str	x8, [x20]
100e839a4:     	b	0x100e839cc <_impl_backend$services$subscription_gate_manifest$$$function__4__load_subscription_gate_document+0x84>
100e839a8:     	ldr	x9, [x20, #0x10]
100e839ac:     	cbz	x9, 0x100e839f4 <_impl_backend$services$subscription_gate_manifest$$$function__4__load_subscription_gate_document+0xac>
100e839b0:     	subs	x8, x8, #0x1
100e839b4:     	str	x8, [x20]
100e839b8:     	b.ne	0x100e839cc <_impl_backend$services$subscription_gate_manifest$$$function__4__load_subscription_gate_document+0x84>
100e839bc:     	ldr	x8, [x20, #0x8]
100e839c0:     	ldr	x8, [x8, #0x30]
100e839c4:     	mov	x0, x20
100e839c8:     	blr	x8
100e839cc:     	adrp	x21, 0x102625000 <__MergedGlobals.107+0x618>
100e839d0:     	add	x21, x21, #0x2f8
100e839d4:     	ldr	x1, [x21]
100e839d8:     	adrp	x8, 0x1025d1000 <_global_constants+0x88>
100e839dc:     	ldr	x2, [x8, #0xe20]
100e839e0:     	mov	x0, x19
100e839e4:     	mov	w3, #0x10               ; =16
100e839e8:     	bl	0x102407d40 <_MAKE_FUNCTION_FRAME>
100e839ec:     	mov	x20, x0
100e839f0:     	str	x0, [x21, #0x80]
100e839f4:     	ldr	x9, [x19, #0x38]
100e839f8:     	add	x10, x20, #0x58
100e839fc:     	ldr	x8, [x9, #0x8]
100e83a00:     	str	x8, [x20, #0x88]
100e83a04:     	str	x10, [x9, #0x8]
100e83a08:     	cbz	x8, 0x100e83a54 <_impl_backend$services$subscription_gate_manifest$$$function__4__load_subscription_gate_document+0x10c>
100e83a0c:     	ldrb	w9, [x8, #0x45]
100e83a10:     	cmp	w9, #0x1
100e83a14:     	b.eq	0x100e83a34 <_impl_backend$services$subscription_gate_manifest$$$function__4__load_subscription_gate_document+0xec>
100e83a18:     	ldr	x9, [x8, #0x38]
100e83a1c:     	ldr	x10, [x8, #0x20]
100e83a20:     	ldrsw	x11, [x10, #0xa8]
100e83a24:     	add	x10, x10, x11, lsl #1
100e83a28:     	add	x10, x10, #0xb8
100e83a2c:     	cmp	x9, x10
100e83a30:     	b.lo	0x100e83a54 <_impl_backend$services$subscription_gate_manifest$$$function__4__load_subscription_gate_document+0x10c>
100e83a34:     	ldr	x9, [x20, #0x80]
100e83a38:     	cbz	x9, 0x100e83a54 <_impl_backend$services$subscription_gate_manifest$$$function__4__load_subscription_gate_document+0x10c>
100e83a3c:     	ldr	x8, [x8, #0x28]
100e83a40:     	str	x8, [x9, #0x10]
100e83a44:     	cbz	x8, 0x100e83a54 <_impl_backend$services$subscription_gate_manifest$$$function__4__load_subscription_gate_document+0x10c>
100e83a48:     	ldr	x9, [x8]
100e83a4c:     	add	x9, x9, #0x1
100e83a50:     	str	x9, [x8]
100e83a54:     	str	wzr, [x20, #0x40]
100e83a58:     	ldr	x8, [x20]
100e83a5c:     	add	x8, x8, #0x1
100e83a60:     	str	x8, [x20]
100e83a64:     	bl	0x100e847ac <_module_var_accessor_backend$services$subscription_gate_manifest$_SUBSCRIPTION_GATE_MANIFEST_PATH>
100e83a68:     	cbz	x0, 0x100e846c4 <_impl_backend$services$subscription_gate_manifest$$$function__4__load_subscription_gate_document+0xd7c>
100e83a6c:     	mov	x1, x0
100e83a70:     	adrp	x27, 0x1025d0000 <_Nuitka_Loader_Type+0x30>
100e83a74:     	add	x27, x27, #0xf78
100e83a78:     	ldr	x2, [x27, #0x118]
100e83a7c:     	mov	x0, x19
100e83a80:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
100e83a84:     	cbz	x0, 0x100e83b7c <_impl_backend$services$subscription_gate_manifest$$$function__4__load_subscription_gate_document+0x234>
100e83a88:     	mov	x21, x0
100e83a8c:     	mov	w8, #0x38               ; =56
100e83a90:     	str	w8, [x20, #0x28]
100e83a94:     	adrp	x8, 0x102625000 <__MergedGlobals.107+0x618>
100e83a98:     	add	x8, x8, #0x4d8
100e83a9c:     	ldp	x9, x3, [x8]
100e83aa0:     	add	x2, x9, #0x18
100e83aa4:     	mov	x0, x19
100e83aa8:     	mov	x1, x21
100e83aac:     	bl	0x10241b5fc <_CALL_FUNCTION_WITH_ARGS1_VECTORCALL>
100e83ab0:     	mov	x23, x0
100e83ab4:     	ldr	x8, [x21]
100e83ab8:     	subs	x8, x8, #0x1
100e83abc:     	str	x8, [x21]
100e83ac0:     	b.eq	0x100e83b68 <_impl_backend$services$subscription_gate_manifest$$$function__4__load_subscription_gate_document+0x220>
100e83ac4:     	cbz	x23, 0x100e83b7c <_impl_backend$services$subscription_gate_manifest$$$function__4__load_subscription_gate_document+0x234>
100e83ac8:     	ldr	x2, [x27, #0xb0]
100e83acc:     	mov	x0, x19
100e83ad0:     	mov	x1, x23
100e83ad4:     	bl	0x102421048 <_LOOKUP_SPECIAL>
100e83ad8:     	mov	x22, x0
100e83adc:     	cbz	x0, 0x100e83e3c <_impl_backend$services$subscription_gate_manifest$$$function__4__load_subscription_gate_document+0x4f4>
100e83ae0:     	mov	w8, #0x38               ; =56
100e83ae4:     	str	w8, [x20, #0x28]
100e83ae8:     	mov	x0, x19
100e83aec:     	mov	x1, x22
100e83af0:     	bl	0x102569fa0 <_CALL_FUNCTION_NO_ARGS>
100e83af4:     	mov	x21, x0
100e83af8:     	ldr	x8, [x22]
100e83afc:     	subs	x8, x8, #0x1
100e83b00:     	str	x8, [x22]
100e83b04:     	b.eq	0x100e83e48 <_impl_backend$services$subscription_gate_manifest$$$function__4__load_subscription_gate_document+0x500>
100e83b08:     	cbz	x21, 0x100e83e5c <_impl_backend$services$subscription_gate_manifest$$$function__4__load_subscription_gate_document+0x514>
100e83b0c:     	ldr	x2, [x27, #0xb8]
100e83b10:     	mov	x0, x19
100e83b14:     	mov	x1, x23
100e83b18:     	bl	0x102421048 <_LOOKUP_SPECIAL>
100e83b1c:     	mov	x24, x0
100e83b20:     	cbz	x0, 0x100e83e60 <_impl_backend$services$subscription_gate_manifest$$$function__4__load_subscription_gate_document+0x518>
100e83b24:     	ldr	x8, [x21]
100e83b28:     	add	x8, x8, #0x1
100e83b2c:     	str	x8, [x21]
100e83b30:     	adrp	x8, 0x1025d1000 <_global_constants+0x88>
100e83b34:     	ldr	x0, [x8, #0xe28]
100e83b38:     	ldr	x22, [x0, #0x20]
100e83b3c:     	ldrb	w8, [x22, #0xa]
100e83b40:     	cbz	w8, 0x100e8473c <_impl_backend$services$subscription_gate_manifest$$$function__4__load_subscription_gate_document+0xdf4>
100e83b44:     	ldr	w8, [x22, #0xc]
100e83b48:     	cbz	w8, 0x100e83f08 <_impl_backend$services$subscription_gate_manifest$$$function__4__load_subscription_gate_document+0x5c0>
100e83b4c:     	adrp	x9, 0x1025ca000 <__MergedGlobals+0x18>
100e83b50:     	ldr	w10, [x9, #0x2d8]
100e83b54:     	cmp	w8, w10
100e83b58:     	b.ne	0x100e83f2c <_impl_backend$services$subscription_gate_manifest$$$function__4__load_subscription_gate_document+0x5e4>
100e83b5c:     	adrp	x8, 0x102625000 <__MergedGlobals.107+0x618>
100e83b60:     	ldr	x0, [x8, #0x388]
100e83b64:     	b	0x100e83f4c <_impl_backend$services$subscription_gate_manifest$$$function__4__load_subscription_gate_document+0x604>
100e83b68:     	ldr	x8, [x21, #0x8]
100e83b6c:     	ldr	x8, [x8, #0x30]
100e83b70:     	mov	x0, x21
100e83b74:     	blr	x8
100e83b78:     	cbnz	x23, 0x100e83ac8 <_impl_backend$services$subscription_gate_manifest$$$function__4__load_subscription_gate_document+0x180>
100e83b7c:     	ldr	q0, [x19, #0x60]
100e83b80:     	str	q0, [sp, #0xa0]
100e83b84:     	ldr	x8, [x19, #0x70]
100e83b88:     	str	x8, [sp, #0xb0]
100e83b8c:     	stp	xzr, xzr, [x19, #0x68]
100e83b90:     	str	xzr, [x19, #0x60]
100e83b94:     	mov	x27, #0x0               ; =0
100e83b98:     	mov	x22, #0x0               ; =0
100e83b9c:     	ldr	q0, [sp, #0xa0]
100e83ba0:     	str	q0, [sp, #0x40]
100e83ba4:     	ldr	x8, [sp, #0xb0]
100e83ba8:     	str	x8, [sp, #0x50]
100e83bac:     	mov	w25, #0x38              ; =56
100e83bb0:     	ldr	q0, [sp, #0x40]
100e83bb4:     	str	q0, [sp, #0xa0]
100e83bb8:     	ldr	x8, [sp, #0x50]
100e83bbc:     	str	x8, [sp, #0xb0]
100e83bc0:     	mov	x21, x27
100e83bc4:     	ldr	x23, [sp, #0xb0]
100e83bc8:     	cbz	x23, 0x100e83c00 <_impl_backend$services$subscription_gate_manifest$$$function__4__load_subscription_gate_document+0x2b8>
100e83bcc:     	ldr	x8, [x23, #0x18]
100e83bd0:     	cmp	x8, x20
100e83bd4:     	b.eq	0x100e83c40 <_impl_backend$services$subscription_gate_manifest$$$function__4__load_subscription_gate_document+0x2f8>
100e83bd8:     	mov	x0, x20
100e83bdc:     	mov	x1, x25
100e83be0:     	bl	0x102443930 <_MAKE_TRACEBACK>
100e83be4:     	str	x23, [x0, #0x10]
100e83be8:     	ldr	x8, [x23]
100e83bec:     	add	x8, x8, #0x1
100e83bf0:     	str	x8, [x23]
100e83bf4:     	ldr	x8, [sp, #0xb0]
100e83bf8:     	cbnz	x8, 0x100e83c14 <_impl_backend$services$subscription_gate_manifest$$$function__4__load_subscription_gate_document+0x2cc>
100e83bfc:     	b	0x100e83c3c <_impl_backend$services$subscription_gate_manifest$$$function__4__load_subscription_gate_document+0x2f4>
100e83c00:     	mov	x0, x20
100e83c04:     	mov	x1, x25
100e83c08:     	bl	0x102443930 <_MAKE_TRACEBACK>
100e83c0c:     	ldr	x8, [sp, #0xb0]
100e83c10:     	cbz	x8, 0x100e83c3c <_impl_backend$services$subscription_gate_manifest$$$function__4__load_subscription_gate_document+0x2f4>
100e83c14:     	ldr	x9, [x8]
100e83c18:     	subs	x9, x9, #0x1
100e83c1c:     	str	x9, [x8]
100e83c20:     	b.ne	0x100e83c3c <_impl_backend$services$subscription_gate_manifest$$$function__4__load_subscription_gate_document+0x2f4>
100e83c24:     	ldr	x9, [x8, #0x8]
100e83c28:     	ldr	x9, [x9, #0x30]
100e83c2c:     	mov	x23, x0
100e83c30:     	mov	x0, x8
100e83c34:     	blr	x9
100e83c38:     	mov	x0, x23
100e83c3c:     	str	x0, [sp, #0xb0]
100e83c40:     	stp	x21, x22, [sp]
100e83c44:     	adrp	x1, 0x102599000 <dyld_stub_binder+0x102599000>
100e83c48:     	add	x1, x1, #0x9e6
100e83c4c:     	mov	x0, x20
100e83c50:     	bl	0x102408294 <_Nuitka_Frame_AttachLocals>
100e83c54:     	ldr	x0, [x26, #0x378]
100e83c58:     	cmp	x20, x0
100e83c5c:     	b.ne	0x100e83c80 <_impl_backend$services$subscription_gate_manifest$$$function__4__load_subscription_gate_document+0x338>
100e83c60:     	ldr	x8, [x0]
100e83c64:     	subs	x8, x8, #0x1
100e83c68:     	str	x8, [x0]
100e83c6c:     	b.ne	0x100e83c7c <_impl_backend$services$subscription_gate_manifest$$$function__4__load_subscription_gate_document+0x334>
100e83c70:     	ldr	x8, [x0, #0x8]
100e83c74:     	ldr	x8, [x8, #0x30]
100e83c78:     	blr	x8
100e83c7c:     	str	xzr, [x26, #0x378]
100e83c80:     	ldr	x8, [x19, #0x38]
100e83c84:     	ldr	x9, [x8, #0x8]
100e83c88:     	ldp	x20, x9, [x9, #0x28]
100e83c8c:     	str	x9, [x8, #0x8]
100e83c90:     	mov	w8, #-0x1               ; =-1
100e83c94:     	str	w8, [x20, #0x40]
100e83c98:     	ldr	x0, [x20, #0x10]
100e83c9c:     	cbz	x0, 0x100e83cb4 <_impl_backend$services$subscription_gate_manifest$$$function__4__load_subscription_gate_document+0x36c>
100e83ca0:     	str	xzr, [x20, #0x10]
100e83ca4:     	ldr	x8, [x0]
100e83ca8:     	subs	x8, x8, #0x1
100e83cac:     	str	x8, [x0]
100e83cb0:     	b.eq	0x100e83db8 <_impl_backend$services$subscription_gate_manifest$$$function__4__load_subscription_gate_document+0x470>
100e83cb4:     	ldr	x8, [x20]
100e83cb8:     	subs	x8, x8, #0x1
100e83cbc:     	str	x8, [x20]
100e83cc0:     	b.ne	0x100e83cd4 <_impl_backend$services$subscription_gate_manifest$$$function__4__load_subscription_gate_document+0x38c>
100e83cc4:     	ldr	x8, [x20, #0x8]
100e83cc8:     	ldr	x8, [x8, #0x30]
100e83ccc:     	mov	x0, x20
100e83cd0:     	blr	x8
100e83cd4:     	str	xzr, [x20, #0x88]
100e83cd8:     	ldr	q0, [sp, #0xa0]
100e83cdc:     	str	q0, [sp, #0x20]
100e83ce0:     	ldr	x8, [sp, #0xb0]
100e83ce4:     	str	x8, [sp, #0x30]
100e83ce8:     	stp	xzr, xzr, [sp, #0xa0]
100e83cec:     	str	xzr, [sp, #0xb0]
100e83cf0:     	cbz	x21, 0x100e83d14 <_impl_backend$services$subscription_gate_manifest$$$function__4__load_subscription_gate_document+0x3cc>
100e83cf4:     	ldr	x8, [x21]
100e83cf8:     	subs	x8, x8, #0x1
100e83cfc:     	str	x8, [x21]
100e83d00:     	b.ne	0x100e83d14 <_impl_backend$services$subscription_gate_manifest$$$function__4__load_subscription_gate_document+0x3cc>
100e83d04:     	ldr	x8, [x21, #0x8]
100e83d08:     	ldr	x8, [x8, #0x30]
100e83d0c:     	mov	x0, x21
100e83d10:     	blr	x8
100e83d14:     	cbz	x22, 0x100e83d38 <_impl_backend$services$subscription_gate_manifest$$$function__4__load_subscription_gate_document+0x3f0>
100e83d18:     	ldr	x8, [x22]
100e83d1c:     	subs	x8, x8, #0x1
100e83d20:     	str	x8, [x22]
100e83d24:     	b.ne	0x100e83d38 <_impl_backend$services$subscription_gate_manifest$$$function__4__load_subscription_gate_document+0x3f0>
100e83d28:     	ldr	x8, [x22, #0x8]
100e83d2c:     	ldr	x8, [x8, #0x30]
100e83d30:     	mov	x0, x22
100e83d34:     	blr	x8
100e83d38:     	ldr	q0, [sp, #0x20]
100e83d3c:     	str	q0, [sp, #0xa0]
100e83d40:     	ldr	x8, [sp, #0x30]
100e83d44:     	str	x8, [sp, #0xb0]
100e83d48:     	ldp	x0, x20, [x19, #0x60]
100e83d4c:     	ldr	x22, [x19, #0x70]
100e83d50:     	ldr	q0, [sp, #0xa0]
100e83d54:     	str	q0, [x19, #0x60]
100e83d58:     	str	x8, [x19, #0x70]
100e83d5c:     	cbz	x0, 0x100e83d70 <_impl_backend$services$subscription_gate_manifest$$$function__4__load_subscription_gate_document+0x428>
100e83d60:     	ldr	x8, [x0]
100e83d64:     	subs	x8, x8, #0x1
100e83d68:     	str	x8, [x0]
100e83d6c:     	b.eq	0x100e83dd8 <_impl_backend$services$subscription_gate_manifest$$$function__4__load_subscription_gate_document+0x490>
100e83d70:     	cbz	x20, 0x100e83d84 <_impl_backend$services$subscription_gate_manifest$$$function__4__load_subscription_gate_document+0x43c>
100e83d74:     	ldr	x8, [x20]
100e83d78:     	subs	x8, x8, #0x1
100e83d7c:     	str	x8, [x20]
100e83d80:     	b.eq	0x100e83dec <_impl_backend$services$subscription_gate_manifest$$$function__4__load_subscription_gate_document+0x4a4>
100e83d84:     	cbz	x22, 0x100e83e00 <_impl_backend$services$subscription_gate_manifest$$$function__4__load_subscription_gate_document+0x4b8>
100e83d88:     	mov	x19, #0x0               ; =0
100e83d8c:     	mov	x0, #0x0                ; =0
100e83d90:     	ldr	x8, [x22]
100e83d94:     	subs	x8, x8, #0x1
100e83d98:     	str	x8, [x22]
100e83d9c:     	b.ne	0x100e83e04 <_impl_backend$services$subscription_gate_manifest$$$function__4__load_subscription_gate_document+0x4bc>
100e83da0:     	ldr	x8, [x22, #0x8]
100e83da4:     	ldr	x8, [x8, #0x30]
100e83da8:     	mov	x0, x22
100e83dac:     	blr	x8
100e83db0:     	mov	x0, x19
100e83db4:     	b	0x100e83e04 <_impl_backend$services$subscription_gate_manifest$$$function__4__load_subscription_gate_document+0x4bc>
100e83db8:     	ldr	x8, [x0, #0x8]
100e83dbc:     	ldr	x8, [x8, #0x30]
100e83dc0:     	blr	x8
100e83dc4:     	ldr	x8, [x20]
100e83dc8:     	subs	x8, x8, #0x1
100e83dcc:     	str	x8, [x20]
100e83dd0:     	b.ne	0x100e83cd4 <_impl_backend$services$subscription_gate_manifest$$$function__4__load_subscription_gate_document+0x38c>
100e83dd4:     	b	0x100e83cc4 <_impl_backend$services$subscription_gate_manifest$$$function__4__load_subscription_gate_document+0x37c>
100e83dd8:     	ldr	x8, [x0, #0x8]
100e83ddc:     	ldr	x8, [x8, #0x30]
100e83de0:     	blr	x8
100e83de4:     	cbnz	x20, 0x100e83d74 <_impl_backend$services$subscription_gate_manifest$$$function__4__load_subscription_gate_document+0x42c>
100e83de8:     	b	0x100e83d84 <_impl_backend$services$subscription_gate_manifest$$$function__4__load_subscription_gate_document+0x43c>
100e83dec:     	ldr	x8, [x20, #0x8]
100e83df0:     	ldr	x8, [x8, #0x30]
100e83df4:     	mov	x0, x20
100e83df8:     	blr	x8
100e83dfc:     	cbnz	x22, 0x100e83d88 <_impl_backend$services$subscription_gate_manifest$$$function__4__load_subscription_gate_document+0x440>
100e83e00:     	mov	x0, #0x0                ; =0
100e83e04:     	ldur	x8, [x29, #-0x60]
100e83e08:     	adrp	x9, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100e83e0c:     	ldr	x9, [x9, #0x10]
100e83e10:     	ldr	x9, [x9]
100e83e14:     	cmp	x9, x8
100e83e18:     	b.ne	0x100e847a8 <_impl_backend$services$subscription_gate_manifest$$$function__4__load_subscription_gate_document+0xe60>
100e83e1c:     	ldp	x29, x30, [sp, #0x140]
100e83e20:     	ldp	x20, x19, [sp, #0x130]
100e83e24:     	ldp	x22, x21, [sp, #0x120]
100e83e28:     	ldp	x24, x23, [sp, #0x110]
100e83e2c:     	ldp	x26, x25, [sp, #0x100]
100e83e30:     	ldp	x28, x27, [sp, #0xf0]
100e83e34:     	add	sp, sp, #0x150
100e83e38:     	ret
100e83e3c:     	mov	x24, #0x0               ; =0
100e83e40:     	mov	x21, #0x0               ; =0
100e83e44:     	b	0x100e83e64 <_impl_backend$services$subscription_gate_manifest$$$function__4__load_subscription_gate_document+0x51c>
100e83e48:     	ldr	x8, [x22, #0x8]
100e83e4c:     	ldr	x8, [x8, #0x30]
100e83e50:     	mov	x0, x22
100e83e54:     	blr	x8
100e83e58:     	cbnz	x21, 0x100e83b0c <_impl_backend$services$subscription_gate_manifest$$$function__4__load_subscription_gate_document+0x1c4>
100e83e5c:     	mov	x24, #0x0               ; =0
100e83e60:     	mov	x22, #0x0               ; =0
100e83e64:     	mov	x27, #0x0               ; =0
100e83e68:     	ldr	q0, [x19, #0x60]
100e83e6c:     	str	q0, [sp, #0xa0]
100e83e70:     	ldr	x8, [x19, #0x70]
100e83e74:     	str	x8, [sp, #0xb0]
100e83e78:     	stp	xzr, xzr, [x19, #0x68]
100e83e7c:     	str	xzr, [x19, #0x60]
100e83e80:     	mov	w25, #0x38              ; =56
100e83e84:     	ldr	q0, [sp, #0xa0]
100e83e88:     	str	q0, [sp, #0x40]
100e83e8c:     	ldr	x8, [sp, #0xb0]
100e83e90:     	str	x8, [sp, #0x50]
100e83e94:     	stp	xzr, xzr, [sp, #0xa8]
100e83e98:     	str	xzr, [sp, #0xa0]
100e83e9c:     	ldr	x8, [x23]
100e83ea0:     	subs	x8, x8, #0x1
100e83ea4:     	str	x8, [x23]
100e83ea8:     	b.ne	0x100e83ebc <_impl_backend$services$subscription_gate_manifest$$$function__4__load_subscription_gate_document+0x574>
100e83eac:     	ldr	x8, [x23, #0x8]
100e83eb0:     	ldr	x8, [x8, #0x30]
100e83eb4:     	mov	x0, x23
100e83eb8:     	blr	x8
100e83ebc:     	cbz	x21, 0x100e83ee0 <_impl_backend$services$subscription_gate_manifest$$$function__4__load_subscription_gate_document+0x598>
100e83ec0:     	ldr	x8, [x21]
100e83ec4:     	subs	x8, x8, #0x1
100e83ec8:     	str	x8, [x21]
100e83ecc:     	b.ne	0x100e83ee0 <_impl_backend$services$subscription_gate_manifest$$$function__4__load_subscription_gate_document+0x598>
100e83ed0:     	ldr	x8, [x21, #0x8]
100e83ed4:     	ldr	x8, [x8, #0x30]
100e83ed8:     	mov	x0, x21
100e83edc:     	blr	x8
100e83ee0:     	cbz	x24, 0x100e83bb0 <_impl_backend$services$subscription_gate_manifest$$$function__4__load_subscription_gate_document+0x268>
100e83ee4:     	ldr	x8, [x24]
100e83ee8:     	subs	x8, x8, #0x1
100e83eec:     	str	x8, [x24]
100e83ef0:     	b.ne	0x100e83bb0 <_impl_backend$services$subscription_gate_manifest$$$function__4__load_subscription_gate_document+0x268>
100e83ef4:     	ldr	x8, [x24, #0x8]
100e83ef8:     	ldr	x8, [x8, #0x30]
100e83efc:     	mov	x0, x24
100e83f00:     	blr	x8
100e83f04:     	b	0x100e83bb0 <_impl_backend$services$subscription_gate_manifest$$$function__4__load_subscription_gate_document+0x268>
100e83f08:     	adrp	x9, 0x1025ca000 <__MergedGlobals+0x18>
100e83f0c:     	ldr	w8, [x9, #0x2d4]
100e83f10:     	add	w10, w8, #0x1
100e83f14:     	str	w10, [x9, #0x2d4]
100e83f18:     	str	w8, [x22, #0xc]
100e83f1c:     	adrp	x9, 0x1025ca000 <__MergedGlobals+0x18>
100e83f20:     	ldr	w10, [x9, #0x2d8]
100e83f24:     	cmp	w8, w10
100e83f28:     	b.eq	0x100e83b5c <_impl_backend$services$subscription_gate_manifest$$$function__4__load_subscription_gate_document+0x214>
100e83f2c:     	str	w8, [x9, #0x2d8]
100e83f30:     	adrp	x25, 0x102625000 <__MergedGlobals.107+0x618>
100e83f34:     	add	x25, x25, #0x388
100e83f38:     	ldr	x1, [x25, #0x160]
100e83f3c:     	ldr	x2, [x1, #0x18]
100e83f40:     	mov	x0, x22
100e83f44:     	bl	0x10240ecb4 <_Nuitka_Py_unicodekeys_lookup_unicode>
100e83f48:     	str	x0, [x25]
100e83f4c:     	tbnz	x0, #0x3f, 0x100e8477c <_impl_backend$services$subscription_gate_manifest$$$function__4__load_subscription_gate_document+0xe34>
100e83f50:     	ldrb	w8, [x22, #0x9]
100e83f54:     	mov	w9, #0x1                ; =1
100e83f58:     	lsl	x8, x9, x8
100e83f5c:     	add	x8, x22, x8
100e83f60:     	add	x25, x8, #0x20
100e83f64:     	add	x8, x25, x0, lsl #4
100e83f68:     	ldr	x1, [x8, #0x8]
100e83f6c:     	cbz	x1, 0x100e84750 <_impl_backend$services$subscription_gate_manifest$$$function__4__load_subscription_gate_document+0xe08>
100e83f70:     	mov	w8, #0x39               ; =57
100e83f74:     	str	w8, [x20, #0x28]
100e83f78:     	adrp	x8, 0x102625000 <__MergedGlobals.107+0x618>
100e83f7c:     	ldr	x2, [x8, #0x4f0]
100e83f80:     	mov	x0, x19
100e83f84:     	mov	x3, x21
100e83f88:     	bl	0x102575514 <_CALL_METHOD_WITH_SINGLE_ARG>
100e83f8c:     	cbz	x0, 0x100e84060 <_impl_backend$services$subscription_gate_manifest$$$function__4__load_subscription_gate_document+0x718>
100e83f90:     	mov	x22, x0
100e83f94:     	mov	w8, #0x38               ; =56
100e83f98:     	str	w8, [x20, #0x28]
100e83f9c:     	adrp	x8, 0x102625000 <__MergedGlobals.107+0x618>
100e83fa0:     	ldr	x2, [x8, #0x4f8]
100e83fa4:     	mov	x0, x19
100e83fa8:     	mov	x1, x24
100e83fac:     	bl	0x102570d5c <_CALL_FUNCTION_WITH_POS_ARGS3>
100e83fb0:     	cbz	x0, 0x100e842a8 <_impl_backend$services$subscription_gate_manifest$$$function__4__load_subscription_gate_document+0x960>
100e83fb4:     	ldr	x8, [x0]
100e83fb8:     	subs	x8, x8, #0x1
100e83fbc:     	str	x8, [x0]
100e83fc0:     	b.ne	0x100e83fd0 <_impl_backend$services$subscription_gate_manifest$$$function__4__load_subscription_gate_document+0x688>
100e83fc4:     	ldr	x8, [x0, #0x8]
100e83fc8:     	ldr	x8, [x8, #0x30]
100e83fcc:     	blr	x8
100e83fd0:     	ldr	x8, [x23]
100e83fd4:     	subs	x8, x8, #0x1
100e83fd8:     	str	x8, [x23]
100e83fdc:     	b.eq	0x100e84370 <_impl_backend$services$subscription_gate_manifest$$$function__4__load_subscription_gate_document+0xa28>
100e83fe0:     	ldr	x8, [x21]
100e83fe4:     	subs	x8, x8, #0x1
100e83fe8:     	str	x8, [x21]
100e83fec:     	b.eq	0x100e84390 <_impl_backend$services$subscription_gate_manifest$$$function__4__load_subscription_gate_document+0xa48>
100e83ff0:     	ldr	x8, [x24]
100e83ff4:     	subs	x8, x8, #0x1
100e83ff8:     	str	x8, [x24]
100e83ffc:     	b.eq	0x100e843b0 <_impl_backend$services$subscription_gate_manifest$$$function__4__load_subscription_gate_document+0xa68>
100e84000:     	cbz	x22, 0x100e843c4 <_impl_backend$services$subscription_gate_manifest$$$function__4__load_subscription_gate_document+0xa7c>
100e84004:     	adrp	x1, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100e84008:     	ldr	x1, [x1, #0x98]
100e8400c:     	mov	x0, x22
100e84010:     	bl	0x102592cc4 <dyld_stub_binder+0x102592cc4>
100e84014:     	cmn	w0, #0x1
100e84018:     	b.eq	0x100e84044 <_impl_backend$services$subscription_gate_manifest$$$function__4__load_subscription_gate_document+0x6fc>
100e8401c:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100e84020:     	ldr	x8, [x8, #0x3a0]
100e84024:     	adrp	x9, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100e84028:     	ldr	x9, [x9, #0x380]
100e8402c:     	cmp	w0, #0x0
100e84030:     	csel	x0, x9, x8, eq
100e84034:     	bl	0x100e7fa98 <_CHECK_IF_TRUE>
100e84038:     	cbz	w0, 0x100e84460 <_impl_backend$services$subscription_gate_manifest$$$function__4__load_subscription_gate_document+0xb18>
100e8403c:     	cmn	w0, #0x1
100e84040:     	b.ne	0x100e84498 <_impl_backend$services$subscription_gate_manifest$$$function__4__load_subscription_gate_document+0xb50>
100e84044:     	ldr	q0, [x19, #0x60]
100e84048:     	str	q0, [sp, #0xa0]
100e8404c:     	ldr	x8, [x19, #0x70]
100e84050:     	str	x8, [sp, #0xb0]
100e84054:     	stp	xzr, xzr, [x19, #0x68]
100e84058:     	str	xzr, [x19, #0x60]
100e8405c:     	b	0x100e84418 <_impl_backend$services$subscription_gate_manifest$$$function__4__load_subscription_gate_document+0xad0>
100e84060:     	ldr	q0, [x19, #0x60]
100e84064:     	str	q0, [sp, #0xa0]
100e84068:     	ldr	x8, [x19, #0x70]
100e8406c:     	str	x8, [sp, #0xb0]
100e84070:     	stp	xzr, xzr, [x19, #0x68]
100e84074:     	str	xzr, [x19, #0x60]
100e84078:     	ldr	q0, [sp, #0xa0]
100e8407c:     	str	q0, [sp, #0x80]
100e84080:     	ldr	x8, [sp, #0xb0]
100e84084:     	str	x8, [sp, #0x90]
100e84088:     	stp	xzr, xzr, [sp, #0xa8]
100e8408c:     	str	xzr, [sp, #0xa0]
100e84090:     	ldr	x28, [x19, #0x140]
100e84094:     	cbz	x28, 0x100e840a4 <_impl_backend$services$subscription_gate_manifest$$$function__4__load_subscription_gate_document+0x75c>
100e84098:     	ldr	x8, [x28]
100e8409c:     	add	x8, x8, #0x1
100e840a0:     	str	x8, [x28]
100e840a4:     	ldr	x22, [sp, #0x90]
100e840a8:     	mov	x0, x20
100e840ac:     	mov	w1, #0x39               ; =57
100e840b0:     	bl	0x102443930 <_MAKE_TRACEBACK>
100e840b4:     	cbz	x22, 0x100e840c8 <_impl_backend$services$subscription_gate_manifest$$$function__4__load_subscription_gate_document+0x780>
100e840b8:     	str	x22, [x0, #0x10]
100e840bc:     	ldr	x8, [x22]
100e840c0:     	add	x8, x8, #0x1
100e840c4:     	str	x8, [x22]
100e840c8:     	ldr	x8, [sp, #0x90]
100e840cc:     	cbz	x8, 0x100e840f8 <_impl_backend$services$subscription_gate_manifest$$$function__4__load_subscription_gate_document+0x7b0>
100e840d0:     	ldr	x9, [x8]
100e840d4:     	subs	x9, x9, #0x1
100e840d8:     	str	x9, [x8]
100e840dc:     	b.ne	0x100e840f8 <_impl_backend$services$subscription_gate_manifest$$$function__4__load_subscription_gate_document+0x7b0>
100e840e0:     	ldr	x9, [x8, #0x8]
100e840e4:     	ldr	x9, [x9, #0x30]
100e840e8:     	mov	x22, x0
100e840ec:     	mov	x0, x8
100e840f0:     	blr	x9
100e840f4:     	mov	x0, x22
100e840f8:     	str	x0, [sp, #0x90]
100e840fc:     	ldr	x8, [sp, #0x80]
100e84100:     	adrp	x25, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100e84104:     	ldr	x25, [x25, #0x388]
100e84108:     	cmp	x8, x25
100e8410c:     	b.eq	0x100e84134 <_impl_backend$services$subscription_gate_manifest$$$function__4__load_subscription_gate_document+0x7ec>
100e84110:     	cbz	x8, 0x100e84134 <_impl_backend$services$subscription_gate_manifest$$$function__4__load_subscription_gate_document+0x7ec>
100e84114:     	add	x8, sp, #0x80
100e84118:     	add	x9, sp, #0x80
100e8411c:     	add	x1, sp, #0x80
100e84120:     	orr	x2, x9, #0x8
100e84124:     	add	x3, x8, #0x10
100e84128:     	mov	x0, x19
100e8412c:     	bl	0x10240f500 <_Nuitka_Err_NormalizeException>
100e84130:     	ldr	x0, [sp, #0x90]
100e84134:     	ldr	x8, [sp, #0x88]
100e84138:     	cmp	x0, x25
100e8413c:     	csel	x9, xzr, x0, eq
100e84140:     	ldr	x0, [x8, #0x28]
100e84144:     	cbz	x9, 0x100e84154 <_impl_backend$services$subscription_gate_manifest$$$function__4__load_subscription_gate_document+0x80c>
100e84148:     	ldr	x10, [x9]
100e8414c:     	add	x10, x10, #0x1
100e84150:     	str	x10, [x9]
100e84154:     	str	x9, [x8, #0x28]
100e84158:     	cbz	x0, 0x100e8417c <_impl_backend$services$subscription_gate_manifest$$$function__4__load_subscription_gate_document+0x834>
100e8415c:     	ldr	x9, [x0]
100e84160:     	subs	x9, x9, #0x1
100e84164:     	str	x9, [x0]
100e84168:     	b.ne	0x100e8417c <_impl_backend$services$subscription_gate_manifest$$$function__4__load_subscription_gate_document+0x834>
100e8416c:     	ldr	x8, [x0, #0x8]
100e84170:     	ldr	x8, [x8, #0x30]
100e84174:     	blr	x8
100e84178:     	ldr	x8, [sp, #0x88]
100e8417c:     	ldr	x0, [x19, #0x140]
100e84180:     	str	x8, [x19, #0x140]
100e84184:     	cbz	x0, 0x100e841a4 <_impl_backend$services$subscription_gate_manifest$$$function__4__load_subscription_gate_document+0x85c>
100e84188:     	ldr	x8, [x0]
100e8418c:     	subs	x8, x8, #0x1
100e84190:     	str	x8, [x0]
100e84194:     	b.ne	0x100e841a4 <_impl_backend$services$subscription_gate_manifest$$$function__4__load_subscription_gate_document+0x85c>
100e84198:     	ldr	x8, [x0, #0x8]
100e8419c:     	ldr	x8, [x8, #0x30]
100e841a0:     	blr	x8
100e841a4:     	ldr	x0, [sp, #0x80]
100e841a8:     	ldr	x8, [x0]
100e841ac:     	subs	x8, x8, #0x1
100e841b0:     	str	x8, [x0]
100e841b4:     	b.ne	0x100e841c4 <_impl_backend$services$subscription_gate_manifest$$$function__4__load_subscription_gate_document+0x87c>
100e841b8:     	ldr	x8, [x0, #0x8]
100e841bc:     	ldr	x8, [x8, #0x30]
100e841c0:     	blr	x8
100e841c4:     	ldr	x0, [sp, #0x90]
100e841c8:     	cbz	x0, 0x100e841e8 <_impl_backend$services$subscription_gate_manifest$$$function__4__load_subscription_gate_document+0x8a0>
100e841cc:     	ldr	x8, [x0]
100e841d0:     	subs	x8, x8, #0x1
100e841d4:     	str	x8, [x0]
100e841d8:     	b.ne	0x100e841e8 <_impl_backend$services$subscription_gate_manifest$$$function__4__load_subscription_gate_document+0x8a0>
100e841dc:     	ldr	x8, [x0, #0x8]
100e841e0:     	ldr	x8, [x8, #0x30]
100e841e4:     	blr	x8
100e841e8:     	stp	xzr, xzr, [sp, #0x80]
100e841ec:     	str	xzr, [sp, #0x90]
100e841f0:     	ldr	x8, [x19, #0x140]
100e841f4:     	ldr	x1, [x8, #0x8]
100e841f8:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100e841fc:     	ldr	x8, [x8, #0xc0]
100e84200:     	ldr	x2, [x8]
100e84204:     	mov	x0, x19
100e84208:     	bl	0x100e848d0 <_EXCEPTION_MATCH_BOOL>
100e8420c:     	mov	x22, x0
100e84210:     	cbz	w0, 0x100e842c8 <_impl_backend$services$subscription_gate_manifest$$$function__4__load_subscription_gate_document+0x980>
100e84214:     	ldr	x8, [x19, #0x140]
100e84218:     	ldr	x9, [x8, #0x8]
100e8421c:     	ldr	x10, [x8, #0x28]
100e84220:     	cmp	x10, #0x0
100e84224:     	csel	x10, x25, x10, eq
100e84228:     	mov	w11, #0x38              ; =56
100e8422c:     	str	w11, [x20, #0x28]
100e84230:     	stp	x9, x8, [x29, #-0x80]
100e84234:     	stur	x10, [x29, #-0x70]
100e84238:     	sub	x2, x29, #0x80
100e8423c:     	mov	x0, x19
100e84240:     	mov	x1, x24
100e84244:     	bl	0x10256b2c0 <_CALL_FUNCTION_WITH_ARGS3>
100e84248:     	cbz	x0, 0x100e84288 <_impl_backend$services$subscription_gate_manifest$$$function__4__load_subscription_gate_document+0x940>
100e8424c:     	mov	x25, x0
100e84250:     	bl	0x100e7fa98 <_CHECK_IF_TRUE>
100e84254:     	ldr	x8, [x25]
100e84258:     	subs	x8, x8, #0x1
100e8425c:     	str	x8, [x25]
100e84260:     	b.ne	0x100e8427c <_impl_backend$services$subscription_gate_manifest$$$function__4__load_subscription_gate_document+0x934>
100e84264:     	ldr	x8, [x25, #0x8]
100e84268:     	ldr	x8, [x8, #0x30]
100e8426c:     	str	w0, [sp, #0x1c]
100e84270:     	mov	x0, x25
100e84274:     	blr	x8
100e84278:     	ldr	w0, [sp, #0x1c]
100e8427c:     	cbz	w0, 0x100e842c8 <_impl_backend$services$subscription_gate_manifest$$$function__4__load_subscription_gate_document+0x980>
100e84280:     	cmn	w0, #0x1
100e84284:     	b.ne	0x100e8454c <_impl_backend$services$subscription_gate_manifest$$$function__4__load_subscription_gate_document+0xc04>
100e84288:     	ldr	q0, [x19, #0x60]
100e8428c:     	str	q0, [sp, #0xa0]
100e84290:     	ldr	x8, [x19, #0x70]
100e84294:     	str	x8, [sp, #0xb0]
100e84298:     	stp	xzr, xzr, [x19, #0x68]
100e8429c:     	str	xzr, [x19, #0x60]
100e842a0:     	mov	w25, #0x38              ; =56
100e842a4:     	b	0x100e842f8 <_impl_backend$services$subscription_gate_manifest$$$function__4__load_subscription_gate_document+0x9b0>
100e842a8:     	ldr	q0, [x19, #0x60]
100e842ac:     	str	q0, [sp, #0xa0]
100e842b0:     	ldr	x8, [x19, #0x70]
100e842b4:     	str	x8, [sp, #0xb0]
100e842b8:     	stp	xzr, xzr, [x19, #0x68]
100e842bc:     	str	xzr, [x19, #0x60]
100e842c0:     	mov	w25, #0x38              ; =56
100e842c4:     	b	0x100e84368 <_impl_backend$services$subscription_gate_manifest$$$function__4__load_subscription_gate_document+0xa20>
100e842c8:     	add	x1, sp, #0xa0
100e842cc:     	mov	x0, x19
100e842d0:     	bl	0x10241475c <_RERAISE_EXCEPTION>
100e842d4:     	tbz	w0, #0x0, 0x100e84798 <_impl_backend$services$subscription_gate_manifest$$$function__4__load_subscription_gate_document+0xe50>
100e842d8:     	mov	w25, #0x0               ; =0
100e842dc:     	ldr	x8, [sp, #0xb0]
100e842e0:     	cbz	x8, 0x100e842f8 <_impl_backend$services$subscription_gate_manifest$$$function__4__load_subscription_gate_document+0x9b0>
100e842e4:     	ldr	x9, [x8, #0x18]
100e842e8:     	cmp	x9, x20
100e842ec:     	b.ne	0x100e842f8 <_impl_backend$services$subscription_gate_manifest$$$function__4__load_subscription_gate_document+0x9b0>
100e842f0:     	ldr	w8, [x8, #0x24]
100e842f4:     	str	w8, [x20, #0x28]
100e842f8:     	ldr	q0, [sp, #0xa0]
100e842fc:     	stur	q0, [x29, #-0x80]
100e84300:     	ldr	x8, [sp, #0xb0]
100e84304:     	stur	x8, [x29, #-0x70]
100e84308:     	stp	xzr, xzr, [sp, #0xa8]
100e8430c:     	str	xzr, [sp, #0xa0]
100e84310:     	ldr	x0, [x19, #0x140]
100e84314:     	str	x28, [x19, #0x140]
100e84318:     	cbz	x0, 0x100e84338 <_impl_backend$services$subscription_gate_manifest$$$function__4__load_subscription_gate_document+0x9f0>
100e8431c:     	ldr	x8, [x0]
100e84320:     	subs	x8, x8, #0x1
100e84324:     	str	x8, [x0]
100e84328:     	b.ne	0x100e84338 <_impl_backend$services$subscription_gate_manifest$$$function__4__load_subscription_gate_document+0x9f0>
100e8432c:     	ldr	x8, [x0, #0x8]
100e84330:     	ldr	x8, [x8, #0x30]
100e84334:     	blr	x8
100e84338:     	ldur	q0, [x29, #-0x80]
100e8433c:     	str	q0, [sp, #0x60]
100e84340:     	ldur	x8, [x29, #-0x70]
100e84344:     	str	x8, [sp, #0x70]
100e84348:     	stp	xzr, xzr, [sp, #0xa8]
100e8434c:     	str	xzr, [sp, #0xa0]
100e84350:     	cbz	w22, 0x100e84420 <_impl_backend$services$subscription_gate_manifest$$$function__4__load_subscription_gate_document+0xad8>
100e84354:     	mov	x22, #0x0               ; =0
100e84358:     	ldur	q0, [x29, #-0x80]
100e8435c:     	str	q0, [sp, #0xa0]
100e84360:     	ldur	x8, [x29, #-0x70]
100e84364:     	str	x8, [sp, #0xb0]
100e84368:     	mov	x27, x21
100e8436c:     	b	0x100e83e84 <_impl_backend$services$subscription_gate_manifest$$$function__4__load_subscription_gate_document+0x53c>
100e84370:     	ldr	x8, [x23, #0x8]
100e84374:     	ldr	x8, [x8, #0x30]
100e84378:     	mov	x0, x23
100e8437c:     	blr	x8
100e84380:     	ldr	x8, [x21]
100e84384:     	subs	x8, x8, #0x1
100e84388:     	str	x8, [x21]
100e8438c:     	b.ne	0x100e83ff0 <_impl_backend$services$subscription_gate_manifest$$$function__4__load_subscription_gate_document+0x6a8>
100e84390:     	ldr	x8, [x21, #0x8]
100e84394:     	ldr	x8, [x8, #0x30]
100e84398:     	mov	x0, x21
100e8439c:     	blr	x8
100e843a0:     	ldr	x8, [x24]
100e843a4:     	subs	x8, x8, #0x1
100e843a8:     	str	x8, [x24]
100e843ac:     	b.ne	0x100e84000 <_impl_backend$services$subscription_gate_manifest$$$function__4__load_subscription_gate_document+0x6b8>
100e843b0:     	ldr	x8, [x24, #0x8]
100e843b4:     	ldr	x8, [x8, #0x30]
100e843b8:     	mov	x0, x24
100e843bc:     	blr	x8
100e843c0:     	cbnz	x22, 0x100e84004 <_impl_backend$services$subscription_gate_manifest$$$function__4__load_subscription_gate_document+0x6bc>
100e843c4:     	adrp	x8, 0x102625000 <__MergedGlobals.107+0x618>
100e843c8:     	ldr	x2, [x8, #0x500]
100e843cc:     	add	x1, sp, #0xa0
100e843d0:     	mov	x0, x19
100e843d4:     	bl	0x10240f32c <_FORMAT_UNBOUND_LOCAL_ERROR>
100e843d8:     	ldr	x8, [sp, #0xa0]
100e843dc:     	adrp	x9, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100e843e0:     	ldr	x9, [x9, #0x388]
100e843e4:     	cmp	x8, x9
100e843e8:     	b.eq	0x100e84408 <_impl_backend$services$subscription_gate_manifest$$$function__4__load_subscription_gate_document+0xac0>
100e843ec:     	cbz	x8, 0x100e84408 <_impl_backend$services$subscription_gate_manifest$$$function__4__load_subscription_gate_document+0xac0>
100e843f0:     	add	x8, sp, #0xa0
100e843f4:     	add	x1, sp, #0xa0
100e843f8:     	orr	x2, x8, #0x8
100e843fc:     	add	x3, x8, #0x10
100e84400:     	mov	x0, x19
100e84404:     	bl	0x10240f500 <_Nuitka_Err_NormalizeException>
100e84408:     	ldr	x1, [sp, #0xa8]
100e8440c:     	ldr	x0, [x19, #0x140]
100e84410:     	bl	0x100e81da8 <_CHAIN_EXCEPTION>
100e84414:     	mov	x22, #0x0               ; =0
100e84418:     	mov	w25, #0x3a              ; =58
100e8441c:     	b	0x100e83bc4 <_impl_backend$services$subscription_gate_manifest$$$function__4__load_subscription_gate_document+0x27c>
100e84420:     	mov	w8, #0x38               ; =56
100e84424:     	str	w8, [x20, #0x28]
100e84428:     	adrp	x8, 0x102625000 <__MergedGlobals.107+0x618>
100e8442c:     	ldr	x2, [x8, #0x4f8]
100e84430:     	mov	x0, x19
100e84434:     	mov	x1, x24
100e84438:     	bl	0x102570d5c <_CALL_FUNCTION_WITH_POS_ARGS3>
100e8443c:     	cbz	x0, 0x100e84560 <_impl_backend$services$subscription_gate_manifest$$$function__4__load_subscription_gate_document+0xc18>
100e84440:     	ldr	x8, [x0]
100e84444:     	subs	x8, x8, #0x1
100e84448:     	str	x8, [x0]
100e8444c:     	b.ne	0x100e84354 <_impl_backend$services$subscription_gate_manifest$$$function__4__load_subscription_gate_document+0xa0c>
100e84450:     	ldr	x8, [x0, #0x8]
100e84454:     	ldr	x8, [x8, #0x30]
100e84458:     	blr	x8
100e8445c:     	b	0x100e84354 <_impl_backend$services$subscription_gate_manifest$$$function__4__load_subscription_gate_document+0xa0c>
100e84460:     	adrp	x8, 0x102625000 <__MergedGlobals.107+0x618>
100e84464:     	ldr	x2, [x8, #0x508]
100e84468:     	mov	w25, #0x3b              ; =59
100e8446c:     	str	w25, [x20, #0x28]
100e84470:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100e84474:     	ldr	x8, [x8, #0x1e8]
100e84478:     	ldr	x1, [x8]
100e8447c:     	mov	x0, x19
100e84480:     	bl	0x10256a528 <_CALL_FUNCTION_WITH_SINGLE_ARG>
100e84484:     	str	x0, [sp, #0xa0]
100e84488:     	add	x1, sp, #0xa0
100e8448c:     	mov	x0, x19
100e84490:     	bl	0x102413e7c <_RAISE_EXCEPTION_WITH_TYPE>
100e84494:     	b	0x100e83bc4 <_impl_backend$services$subscription_gate_manifest$$$function__4__load_subscription_gate_document+0x27c>
100e84498:     	ldr	x2, [x27, #0x160]
100e8449c:     	mov	x0, x19
100e844a0:     	mov	x1, x22
100e844a4:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
100e844a8:     	cbz	x0, 0x100e846a4 <_impl_backend$services$subscription_gate_manifest$$$function__4__load_subscription_gate_document+0xd5c>
100e844ac:     	mov	x24, x0
100e844b0:     	mov	w8, #0x3c               ; =60
100e844b4:     	str	w8, [x20, #0x28]
100e844b8:     	adrp	x8, 0x102625000 <__MergedGlobals.107+0x618>
100e844bc:     	ldr	x2, [x8, #0x510]
100e844c0:     	mov	x0, x19
100e844c4:     	mov	x1, x24
100e844c8:     	bl	0x10257083c <_CALL_FUNCTION_WITH_POS_ARGS1>
100e844cc:     	mov	x23, x0
100e844d0:     	ldr	x8, [x24]
100e844d4:     	subs	x8, x8, #0x1
100e844d8:     	str	x8, [x24]
100e844dc:     	b.ne	0x100e844f0 <_impl_backend$services$subscription_gate_manifest$$$function__4__load_subscription_gate_document+0xba8>
100e844e0:     	ldr	x8, [x24, #0x8]
100e844e4:     	ldr	x8, [x8, #0x30]
100e844e8:     	mov	x0, x24
100e844ec:     	blr	x8
100e844f0:     	cbz	x23, 0x100e846a4 <_impl_backend$services$subscription_gate_manifest$$$function__4__load_subscription_gate_document+0xd5c>
100e844f4:     	mov	x0, x23
100e844f8:     	bl	0x100e7fa98 <_CHECK_IF_TRUE>
100e844fc:     	cmp	w0, #0x1
100e84500:     	b.eq	0x100e845b8 <_impl_backend$services$subscription_gate_manifest$$$function__4__load_subscription_gate_document+0xc70>
100e84504:     	cmn	w0, #0x1
100e84508:     	b.ne	0x100e84588 <_impl_backend$services$subscription_gate_manifest$$$function__4__load_subscription_gate_document+0xc40>
100e8450c:     	ldr	q0, [x19, #0x60]
100e84510:     	str	q0, [sp, #0xa0]
100e84514:     	ldr	x8, [x19, #0x70]
100e84518:     	str	x8, [sp, #0xb0]
100e8451c:     	stp	xzr, xzr, [x19, #0x68]
100e84520:     	str	xzr, [x19, #0x60]
100e84524:     	ldr	x8, [x23]
100e84528:     	subs	x8, x8, #0x1
100e8452c:     	str	x8, [x23]
100e84530:     	b.ne	0x100e84544 <_impl_backend$services$subscription_gate_manifest$$$function__4__load_subscription_gate_document+0xbfc>
100e84534:     	ldr	x8, [x23, #0x8]
100e84538:     	ldr	x8, [x8, #0x30]
100e8453c:     	mov	x0, x23
100e84540:     	blr	x8
100e84544:     	mov	w25, #0x3c              ; =60
100e84548:     	b	0x100e83bc4 <_impl_backend$services$subscription_gate_manifest$$$function__4__load_subscription_gate_document+0x27c>
100e8454c:     	ldr	x0, [x19, #0x140]
100e84550:     	str	x28, [x19, #0x140]
100e84554:     	mov	x22, #0x0               ; =0
100e84558:     	cbnz	x0, 0x100e83fb4 <_impl_backend$services$subscription_gate_manifest$$$function__4__load_subscription_gate_document+0x66c>
100e8455c:     	b	0x100e83fd0 <_impl_backend$services$subscription_gate_manifest$$$function__4__load_subscription_gate_document+0x688>
100e84560:     	ldr	q0, [x19, #0x60]
100e84564:     	str	q0, [sp, #0xa0]
100e84568:     	ldr	x8, [x19, #0x70]
100e8456c:     	str	x8, [sp, #0xb0]
100e84570:     	stp	xzr, xzr, [x19, #0x68]
100e84574:     	str	xzr, [x19, #0x60]
100e84578:     	add	x0, sp, #0x60
100e8457c:     	bl	0x100e84a04 <_RELEASE_ERROR_OCCURRED_STATE>
100e84580:     	mov	x22, #0x0               ; =0
100e84584:     	b	0x100e842c0 <_impl_backend$services$subscription_gate_manifest$$$function__4__load_subscription_gate_document+0x978>
100e84588:     	ldr	x8, [x23]
100e8458c:     	subs	x8, x8, #0x1
100e84590:     	str	x8, [x23]
100e84594:     	b.ne	0x100e845a8 <_impl_backend$services$subscription_gate_manifest$$$function__4__load_subscription_gate_document+0xc60>
100e84598:     	ldr	x8, [x23, #0x8]
100e8459c:     	ldr	x8, [x8, #0x30]
100e845a0:     	mov	x0, x23
100e845a4:     	blr	x8
100e845a8:     	ldr	x23, [x27, #0x48]
100e845ac:     	ldr	x8, [x23]
100e845b0:     	add	x8, x8, #0x1
100e845b4:     	str	x8, [x23]
100e845b8:     	mov	x0, x23
100e845bc:     	bl	0x10256f3f4 <_BUILTIN_UNICODE1>
100e845c0:     	mov	x24, x0
100e845c4:     	ldr	x8, [x23]
100e845c8:     	subs	x8, x8, #0x1
100e845cc:     	str	x8, [x23]
100e845d0:     	b.ne	0x100e845e4 <_impl_backend$services$subscription_gate_manifest$$$function__4__load_subscription_gate_document+0xc9c>
100e845d4:     	ldr	x8, [x23, #0x8]
100e845d8:     	ldr	x8, [x8, #0x30]
100e845dc:     	mov	x0, x23
100e845e0:     	blr	x8
100e845e4:     	cbz	x24, 0x100e846a4 <_impl_backend$services$subscription_gate_manifest$$$function__4__load_subscription_gate_document+0xd5c>
100e845e8:     	adrp	x8, 0x102625000 <__MergedGlobals.107+0x618>
100e845ec:     	ldr	x2, [x8, #0x460]
100e845f0:     	mov	x0, x19
100e845f4:     	mov	x1, x24
100e845f8:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
100e845fc:     	mov	x23, x0
100e84600:     	ldr	x8, [x24]
100e84604:     	subs	x8, x8, #0x1
100e84608:     	str	x8, [x24]
100e8460c:     	b.ne	0x100e84620 <_impl_backend$services$subscription_gate_manifest$$$function__4__load_subscription_gate_document+0xcd8>
100e84610:     	ldr	x8, [x24, #0x8]
100e84614:     	ldr	x8, [x8, #0x30]
100e84618:     	mov	x0, x24
100e8461c:     	blr	x8
100e84620:     	cbz	x23, 0x100e846a4 <_impl_backend$services$subscription_gate_manifest$$$function__4__load_subscription_gate_document+0xd5c>
100e84624:     	mov	w8, #0x3c               ; =60
100e84628:     	str	w8, [x20, #0x28]
100e8462c:     	mov	x0, x19
100e84630:     	mov	x1, x23
100e84634:     	bl	0x102569fa0 <_CALL_FUNCTION_NO_ARGS>
100e84638:     	mov	x24, x0
100e8463c:     	ldr	x8, [x23]
100e84640:     	subs	x8, x8, #0x1
100e84644:     	str	x8, [x23]
100e84648:     	b.ne	0x100e8465c <_impl_backend$services$subscription_gate_manifest$$$function__4__load_subscription_gate_document+0xd14>
100e8464c:     	ldr	x8, [x23, #0x8]
100e84650:     	ldr	x8, [x8, #0x30]
100e84654:     	mov	x0, x23
100e84658:     	blr	x8
100e8465c:     	cbz	x24, 0x100e846a4 <_impl_backend$services$subscription_gate_manifest$$$function__4__load_subscription_gate_document+0xd5c>
100e84660:     	adrp	x8, 0x102625000 <__MergedGlobals.107+0x618>
100e84664:     	ldr	x1, [x8, #0x518]
100e84668:     	mov	x0, x24
100e8466c:     	bl	0x102589ab0 <_RICH_COMPARE_NE_NBOOL_OBJECT_UNICODE>
100e84670:     	mov	x23, x0
100e84674:     	ldr	x8, [x24]
100e84678:     	subs	x8, x8, #0x1
100e8467c:     	str	x8, [x24]
100e84680:     	b.ne	0x100e84694 <_impl_backend$services$subscription_gate_manifest$$$function__4__load_subscription_gate_document+0xd4c>
100e84684:     	ldr	x8, [x24, #0x8]
100e84688:     	ldr	x8, [x8, #0x30]
100e8468c:     	mov	x0, x24
100e84690:     	blr	x8
100e84694:     	cmp	w23, #0x1
100e84698:     	b.eq	0x100e846dc <_impl_backend$services$subscription_gate_manifest$$$function__4__load_subscription_gate_document+0xd94>
100e8469c:     	cmn	w23, #0x1
100e846a0:     	b.ne	0x100e846ec <_impl_backend$services$subscription_gate_manifest$$$function__4__load_subscription_gate_document+0xda4>
100e846a4:     	ldr	q0, [x19, #0x60]
100e846a8:     	str	q0, [sp, #0xa0]
100e846ac:     	ldr	x8, [x19, #0x70]
100e846b0:     	str	x8, [sp, #0xb0]
100e846b4:     	stp	xzr, xzr, [x19, #0x68]
100e846b8:     	str	xzr, [x19, #0x60]
100e846bc:     	mov	w25, #0x3c              ; =60
100e846c0:     	b	0x100e83bc4 <_impl_backend$services$subscription_gate_manifest$$$function__4__load_subscription_gate_document+0x27c>
100e846c4:     	adrp	x8, 0x102625000 <__MergedGlobals.107+0x618>
100e846c8:     	ldr	x2, [x8, #0x4d0]
100e846cc:     	add	x1, sp, #0xa0
100e846d0:     	mov	x0, x19
100e846d4:     	bl	0x10256ea78 <_RAISE_CURRENT_EXCEPTION_NAME_ERROR>
100e846d8:     	b	0x100e83b94 <_impl_backend$services$subscription_gate_manifest$$$function__4__load_subscription_gate_document+0x24c>
100e846dc:     	adrp	x8, 0x102625000 <__MergedGlobals.107+0x618>
100e846e0:     	ldr	x2, [x8, #0x520]
100e846e4:     	mov	w25, #0x3d              ; =61
100e846e8:     	b	0x100e8446c <_impl_backend$services$subscription_gate_manifest$$$function__4__load_subscription_gate_document+0xb24>
100e846ec:     	ldr	x8, [x22]
100e846f0:     	add	x8, x8, #0x1
100e846f4:     	str	x8, [x22]
100e846f8:     	ldr	x0, [x19, #0x38]
100e846fc:     	bl	0x100e80718 <_popFrameStack>
100e84700:     	ldr	x8, [x21]
100e84704:     	subs	x8, x8, #0x1
100e84708:     	str	x8, [x21]
100e8470c:     	b.ne	0x100e84720 <_impl_backend$services$subscription_gate_manifest$$$function__4__load_subscription_gate_document+0xdd8>
100e84710:     	ldr	x8, [x21, #0x8]
100e84714:     	ldr	x8, [x8, #0x30]
100e84718:     	mov	x0, x21
100e8471c:     	blr	x8
100e84720:     	ldr	x8, [x22]
100e84724:     	mov	x19, x22
100e84728:     	mov	x0, x22
100e8472c:     	subs	x8, x8, #0x1
100e84730:     	str	x8, [x22]
100e84734:     	b.ne	0x100e83e04 <_impl_backend$services$subscription_gate_manifest$$$function__4__load_subscription_gate_document+0x4bc>
100e84738:     	b	0x100e83da0 <_impl_backend$services$subscription_gate_manifest$$$function__4__load_subscription_gate_document+0x458>
100e8473c:     	adrp	x8, 0x102625000 <__MergedGlobals.107+0x618>
100e84740:     	ldr	x1, [x8, #0x4e8]
100e84744:     	bl	0x100e7f81c <_GET_STRING_DICT_VALUE>
100e84748:     	mov	x1, x0
100e8474c:     	b	0x100e84778 <_impl_backend$services$subscription_gate_manifest$$$function__4__load_subscription_gate_document+0xe30>
100e84750:     	adrp	x28, 0x102625000 <__MergedGlobals.107+0x618>
100e84754:     	add	x28, x28, #0x388
100e84758:     	ldr	x1, [x28, #0x160]
100e8475c:     	ldr	x2, [x1, #0x18]
100e84760:     	mov	x0, x22
100e84764:     	bl	0x10240ecb4 <_Nuitka_Py_unicodekeys_lookup_unicode>
100e84768:     	str	x0, [x28]
100e8476c:     	tbnz	x0, #0x3f, 0x100e8477c <_impl_backend$services$subscription_gate_manifest$$$function__4__load_subscription_gate_document+0xe34>
100e84770:     	add	x8, x25, x0, lsl #4
100e84774:     	ldr	x1, [x8, #0x8]
100e84778:     	cbnz	x1, 0x100e83f70 <_impl_backend$services$subscription_gate_manifest$$$function__4__load_subscription_gate_document+0x628>
100e8477c:     	add	x1, sp, #0xa0
100e84780:     	add	x2, sp, #0x80
100e84784:     	mov	x0, x19
100e84788:     	bl	0x1024c4978 <_impl_backend$services$subscription_gate_manifest$$$function__4__load_subscription_gate_document.cold.1>
100e8478c:     	tbnz	w0, #0x0, 0x100e84078 <_impl_backend$services$subscription_gate_manifest$$$function__4__load_subscription_gate_document+0x730>
100e84790:     	ldr	x1, [sp, #0x80]
100e84794:     	b	0x100e83f70 <_impl_backend$services$subscription_gate_manifest$$$function__4__load_subscription_gate_document+0x628>
100e84798:     	mov	w25, #0x38              ; =56
100e8479c:     	ldr	x8, [sp, #0xb0]
100e847a0:     	cbnz	x8, 0x100e842e4 <_impl_backend$services$subscription_gate_manifest$$$function__4__load_subscription_gate_document+0x99c>
100e847a4:     	b	0x100e842f8 <_impl_backend$services$subscription_gate_manifest$$$function__4__load_subscription_gate_document+0x9b0>
100e847a8:     	bl	0x1025930f0 <dyld_stub_binder+0x1025930f0>

0000000100e84a9c <_impl_backend$services$subscription_gate_manifest$$$function__5__normalize_gate_entry>:
100e84a9c:     	sub	sp, sp, #0xd0
100e84aa0:     	stp	x28, x27, [sp, #0x70]
100e84aa4:     	stp	x26, x25, [sp, #0x80]
100e84aa8:     	stp	x24, x23, [sp, #0x90]
100e84aac:     	stp	x22, x21, [sp, #0xa0]
100e84ab0:     	stp	x20, x19, [sp, #0xb0]
100e84ab4:     	stp	x29, x30, [sp, #0xc0]
100e84ab8:     	add	x29, sp, #0xc0
100e84abc:     	mov	x21, x0
100e84ac0:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100e84ac4:     	ldr	x8, [x8, #0x10]
100e84ac8:     	ldr	x8, [x8]
100e84acc:     	stur	x8, [x29, #-0x58]
100e84ad0:     	ldp	x20, x19, [x2]
100e84ad4:     	stp	xzr, xzr, [sp, #0x30]
100e84ad8:     	str	xzr, [sp, #0x40]
100e84adc:     	adrp	x28, 0x102625000 <__MergedGlobals.107+0x618>
100e84ae0:     	ldr	x22, [x28, #0x390]
100e84ae4:     	cbz	x22, 0x100e84b24 <_impl_backend$services$subscription_gate_manifest$$$function__5__normalize_gate_entry+0x88>
100e84ae8:     	ldr	x8, [x22]
100e84aec:     	cmp	x8, #0x2
100e84af0:     	b.lt	0x100e84b00 <_impl_backend$services$subscription_gate_manifest$$$function__5__normalize_gate_entry+0x64>
100e84af4:     	sub	x8, x8, #0x1
100e84af8:     	str	x8, [x22]
100e84afc:     	b	0x100e84b24 <_impl_backend$services$subscription_gate_manifest$$$function__5__normalize_gate_entry+0x88>
100e84b00:     	ldr	x9, [x22, #0x10]
100e84b04:     	cbz	x9, 0x100e84b4c <_impl_backend$services$subscription_gate_manifest$$$function__5__normalize_gate_entry+0xb0>
100e84b08:     	subs	x8, x8, #0x1
100e84b0c:     	str	x8, [x22]
100e84b10:     	b.ne	0x100e84b24 <_impl_backend$services$subscription_gate_manifest$$$function__5__normalize_gate_entry+0x88>
100e84b14:     	ldr	x8, [x22, #0x8]
100e84b18:     	ldr	x8, [x8, #0x30]
100e84b1c:     	mov	x0, x22
100e84b20:     	blr	x8
100e84b24:     	adrp	x23, 0x102625000 <__MergedGlobals.107+0x618>
100e84b28:     	add	x23, x23, #0x308
100e84b2c:     	ldr	x1, [x23]
100e84b30:     	adrp	x8, 0x1025d1000 <_global_constants+0x88>
100e84b34:     	ldr	x2, [x8, #0xe20]
100e84b38:     	mov	x0, x21
100e84b3c:     	mov	w3, #0x18               ; =24
100e84b40:     	bl	0x102407d40 <_MAKE_FUNCTION_FRAME>
100e84b44:     	mov	x22, x0
100e84b48:     	str	x0, [x23, #0x88]
100e84b4c:     	ldr	x9, [x21, #0x38]
100e84b50:     	add	x10, x22, #0x58
100e84b54:     	ldr	x8, [x9, #0x8]
100e84b58:     	str	x8, [x22, #0x88]
100e84b5c:     	str	x10, [x9, #0x8]
100e84b60:     	cbz	x8, 0x100e84bac <_impl_backend$services$subscription_gate_manifest$$$function__5__normalize_gate_entry+0x110>
100e84b64:     	ldrb	w9, [x8, #0x45]
100e84b68:     	cmp	w9, #0x1
100e84b6c:     	b.eq	0x100e84b8c <_impl_backend$services$subscription_gate_manifest$$$function__5__normalize_gate_entry+0xf0>
100e84b70:     	ldr	x9, [x8, #0x38]
100e84b74:     	ldr	x10, [x8, #0x20]
100e84b78:     	ldrsw	x11, [x10, #0xa8]
100e84b7c:     	add	x10, x10, x11, lsl #1
100e84b80:     	add	x10, x10, #0xb8
100e84b84:     	cmp	x9, x10
100e84b88:     	b.lo	0x100e84bac <_impl_backend$services$subscription_gate_manifest$$$function__5__normalize_gate_entry+0x110>
100e84b8c:     	ldr	x9, [x22, #0x80]
100e84b90:     	cbz	x9, 0x100e84bac <_impl_backend$services$subscription_gate_manifest$$$function__5__normalize_gate_entry+0x110>
100e84b94:     	ldr	x8, [x8, #0x28]
100e84b98:     	str	x8, [x9, #0x10]
100e84b9c:     	cbz	x8, 0x100e84bac <_impl_backend$services$subscription_gate_manifest$$$function__5__normalize_gate_entry+0x110>
100e84ba0:     	ldr	x9, [x8]
100e84ba4:     	add	x9, x9, #0x1
100e84ba8:     	str	x9, [x8]
100e84bac:     	str	wzr, [x22, #0x40]
100e84bb0:     	ldr	x8, [x22]
100e84bb4:     	add	x8, x8, #0x1
100e84bb8:     	str	x8, [x22]
100e84bbc:     	adrp	x1, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100e84bc0:     	ldr	x1, [x1, #0x98]
100e84bc4:     	mov	x0, x20
100e84bc8:     	bl	0x102592cc4 <dyld_stub_binder+0x102592cc4>
100e84bcc:     	cbz	w0, 0x100e84bfc <_impl_backend$services$subscription_gate_manifest$$$function__5__normalize_gate_entry+0x160>
100e84bd0:     	cmn	w0, #0x1
100e84bd4:     	b.ne	0x100e84ce4 <_impl_backend$services$subscription_gate_manifest$$$function__5__normalize_gate_entry+0x248>
100e84bd8:     	mov	x23, #0x0               ; =0
100e84bdc:     	ldr	q0, [x21, #0x60]
100e84be0:     	str	q0, [sp, #0x30]
100e84be4:     	ldr	x8, [x21, #0x70]
100e84be8:     	str	x8, [sp, #0x40]
100e84bec:     	stp	xzr, xzr, [x21, #0x68]
100e84bf0:     	str	xzr, [x21, #0x60]
100e84bf4:     	mov	w1, #0x42               ; =66
100e84bf8:     	b	0x100e84fbc <_impl_backend$services$subscription_gate_manifest$$$function__5__normalize_gate_entry+0x520>
100e84bfc:     	adrp	x8, 0x102625000 <__MergedGlobals.107+0x618>
100e84c00:     	ldr	x24, [x8, #0x490]
100e84c04:     	mov	x0, x21
100e84c08:     	mov	w1, #0x3                ; =3
100e84c0c:     	bl	0x102416350 <_MAKE_TUPLE_EMPTY>
100e84c10:     	mov	x23, x0
100e84c14:     	ldr	x8, [x24]
100e84c18:     	add	x8, x8, #0x1
100e84c1c:     	str	x8, [x24]
100e84c20:     	str	x24, [x0, #0x18]
100e84c24:     	adrp	x24, 0x1025d0000 <_Nuitka_Loader_Type+0x30>
100e84c28:     	add	x24, x24, #0xf78
100e84c2c:     	ldr	x2, [x24, #0x48]
100e84c30:     	mov	x0, x21
100e84c34:     	mov	x1, x19
100e84c38:     	bl	0x10241882c <_BUILTIN_FORMAT>
100e84c3c:     	cbz	x0, 0x100e84d3c <_impl_backend$services$subscription_gate_manifest$$$function__5__normalize_gate_entry+0x2a0>
100e84c40:     	str	x0, [x23, #0x20]
100e84c44:     	adrp	x8, 0x102625000 <__MergedGlobals.107+0x618>
100e84c48:     	ldr	x8, [x8, #0x4a0]
100e84c4c:     	ldr	x9, [x8]
100e84c50:     	add	x9, x9, #0x1
100e84c54:     	str	x9, [x8]
100e84c58:     	str	x8, [x23, #0x28]
100e84c5c:     	ldr	x0, [x24, #0x48]
100e84c60:     	mov	x1, x23
100e84c64:     	bl	0x102592ee0 <dyld_stub_binder+0x102592ee0>
100e84c68:     	mov	x24, x0
100e84c6c:     	ldr	x8, [x23]
100e84c70:     	subs	x8, x8, #0x1
100e84c74:     	str	x8, [x23]
100e84c78:     	b.ne	0x100e84c8c <_impl_backend$services$subscription_gate_manifest$$$function__5__normalize_gate_entry+0x1f0>
100e84c7c:     	ldr	x8, [x23, #0x8]
100e84c80:     	ldr	x8, [x8, #0x30]
100e84c84:     	mov	x0, x23
100e84c88:     	blr	x8
100e84c8c:     	mov	w8, #0x43               ; =67
100e84c90:     	str	w8, [x22, #0x28]
100e84c94:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100e84c98:     	ldr	x8, [x8, #0x1e8]
100e84c9c:     	ldr	x1, [x8]
100e84ca0:     	mov	x0, x21
100e84ca4:     	mov	x2, x24
100e84ca8:     	bl	0x10256a528 <_CALL_FUNCTION_WITH_SINGLE_ARG>
100e84cac:     	mov	x23, x0
100e84cb0:     	ldr	x8, [x24]
100e84cb4:     	subs	x8, x8, #0x1
100e84cb8:     	str	x8, [x24]
100e84cbc:     	b.ne	0x100e84cd0 <_impl_backend$services$subscription_gate_manifest$$$function__5__normalize_gate_entry+0x234>
100e84cc0:     	ldr	x8, [x24, #0x8]
100e84cc4:     	ldr	x8, [x8, #0x30]
100e84cc8:     	mov	x0, x24
100e84ccc:     	blr	x8
100e84cd0:     	str	x23, [sp, #0x30]
100e84cd4:     	add	x1, sp, #0x30
100e84cd8:     	mov	x0, x21
100e84cdc:     	bl	0x102413e7c <_RAISE_EXCEPTION_WITH_TYPE>
100e84ce0:     	b	0x100e84d74 <_impl_backend$services$subscription_gate_manifest$$$function__5__normalize_gate_entry+0x2d8>
100e84ce4:     	adrp	x26, 0x1025d0000 <_Nuitka_Loader_Type+0x30>
100e84ce8:     	add	x26, x26, #0xf78
100e84cec:     	ldr	x2, [x26, #0x160]
100e84cf0:     	mov	x0, x21
100e84cf4:     	mov	x1, x20
100e84cf8:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
100e84cfc:     	cbz	x0, 0x100e84f9c <_impl_backend$services$subscription_gate_manifest$$$function__5__normalize_gate_entry+0x500>
100e84d00:     	mov	x24, x0
100e84d04:     	mov	w8, #0x44               ; =68
100e84d08:     	str	w8, [x22, #0x28]
100e84d0c:     	adrp	x8, 0x102625000 <__MergedGlobals.107+0x618>
100e84d10:     	ldr	x2, [x8, #0x528]
100e84d14:     	mov	x0, x21
100e84d18:     	mov	x1, x24
100e84d1c:     	bl	0x10257083c <_CALL_FUNCTION_WITH_POS_ARGS1>
100e84d20:     	mov	x23, x0
100e84d24:     	ldr	x8, [x24]
100e84d28:     	subs	x8, x8, #0x1
100e84d2c:     	str	x8, [x24]
100e84d30:     	b.eq	0x100e84d80 <_impl_backend$services$subscription_gate_manifest$$$function__5__normalize_gate_entry+0x2e4>
100e84d34:     	cbnz	x23, 0x100e84d94 <_impl_backend$services$subscription_gate_manifest$$$function__5__normalize_gate_entry+0x2f8>
100e84d38:     	b	0x100e84fa0 <_impl_backend$services$subscription_gate_manifest$$$function__5__normalize_gate_entry+0x504>
100e84d3c:     	ldr	q0, [x21, #0x60]
100e84d40:     	str	q0, [sp, #0x30]
100e84d44:     	ldr	x8, [x21, #0x70]
100e84d48:     	str	x8, [sp, #0x40]
100e84d4c:     	stp	xzr, xzr, [x21, #0x68]
100e84d50:     	str	xzr, [x21, #0x60]
100e84d54:     	ldr	x8, [x23]
100e84d58:     	subs	x8, x8, #0x1
100e84d5c:     	str	x8, [x23]
100e84d60:     	b.ne	0x100e84d74 <_impl_backend$services$subscription_gate_manifest$$$function__5__normalize_gate_entry+0x2d8>
100e84d64:     	ldr	x8, [x23, #0x8]
100e84d68:     	ldr	x8, [x8, #0x30]
100e84d6c:     	mov	x0, x23
100e84d70:     	blr	x8
100e84d74:     	mov	x23, #0x0               ; =0
100e84d78:     	mov	w1, #0x43               ; =67
100e84d7c:     	b	0x100e84fbc <_impl_backend$services$subscription_gate_manifest$$$function__5__normalize_gate_entry+0x520>
100e84d80:     	ldr	x8, [x24, #0x8]
100e84d84:     	ldr	x8, [x8, #0x30]
100e84d88:     	mov	x0, x24
100e84d8c:     	blr	x8
100e84d90:     	cbz	x23, 0x100e84fa0 <_impl_backend$services$subscription_gate_manifest$$$function__5__normalize_gate_entry+0x504>
100e84d94:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100e84d98:     	ldr	x8, [x8, #0x3a0]
100e84d9c:     	cmp	x23, x8
100e84da0:     	b.eq	0x100e84de8 <_impl_backend$services$subscription_gate_manifest$$$function__5__normalize_gate_entry+0x34c>
100e84da4:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100e84da8:     	ldr	x8, [x8, #0x380]
100e84dac:     	cmp	x23, x8
100e84db0:     	b.eq	0x100e84e70 <_impl_backend$services$subscription_gate_manifest$$$function__5__normalize_gate_entry+0x3d4>
100e84db4:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100e84db8:     	ldr	x8, [x8, #0x388]
100e84dbc:     	cmp	x23, x8
100e84dc0:     	b.eq	0x100e84e70 <_impl_backend$services$subscription_gate_manifest$$$function__5__normalize_gate_entry+0x3d4>
100e84dc4:     	ldr	x8, [x23, #0x8]
100e84dc8:     	ldr	x9, [x8, #0x60]
100e84dcc:     	cbz	x9, 0x100e84df0 <_impl_backend$services$subscription_gate_manifest$$$function__5__normalize_gate_entry+0x354>
100e84dd0:     	ldr	x9, [x9, #0x48]
100e84dd4:     	cbz	x9, 0x100e84df0 <_impl_backend$services$subscription_gate_manifest$$$function__5__normalize_gate_entry+0x354>
100e84dd8:     	mov	x0, x23
100e84ddc:     	blr	x9
100e84de0:     	sxtw	x0, w0
100e84de4:     	b	0x100e84e24 <_impl_backend$services$subscription_gate_manifest$$$function__5__normalize_gate_entry+0x388>
100e84de8:     	mov	x23, x8
100e84dec:     	b	0x100e84ea0 <_impl_backend$services$subscription_gate_manifest$$$function__5__normalize_gate_entry+0x404>
100e84df0:     	ldr	x9, [x8, #0x70]
100e84df4:     	cbz	x9, 0x100e84e0c <_impl_backend$services$subscription_gate_manifest$$$function__5__normalize_gate_entry+0x370>
100e84df8:     	ldr	x9, [x9]
100e84dfc:     	cbz	x9, 0x100e84e0c <_impl_backend$services$subscription_gate_manifest$$$function__5__normalize_gate_entry+0x370>
100e84e00:     	mov	x0, x23
100e84e04:     	blr	x9
100e84e08:     	b	0x100e84e24 <_impl_backend$services$subscription_gate_manifest$$$function__5__normalize_gate_entry+0x388>
100e84e0c:     	ldr	x8, [x8, #0x68]
100e84e10:     	cbz	x8, 0x100e84ea0 <_impl_backend$services$subscription_gate_manifest$$$function__5__normalize_gate_entry+0x404>
100e84e14:     	ldr	x8, [x8]
100e84e18:     	cbz	x8, 0x100e84ea0 <_impl_backend$services$subscription_gate_manifest$$$function__5__normalize_gate_entry+0x404>
100e84e1c:     	mov	x0, x23
100e84e20:     	blr	x8
100e84e24:     	cmp	x0, #0x0
100e84e28:     	b.gt	0x100e84ea0 <_impl_backend$services$subscription_gate_manifest$$$function__5__normalize_gate_entry+0x404>
100e84e2c:     	cbz	x0, 0x100e84e70 <_impl_backend$services$subscription_gate_manifest$$$function__5__normalize_gate_entry+0x3d4>
100e84e30:     	ldr	q0, [x21, #0x60]
100e84e34:     	str	q0, [sp, #0x30]
100e84e38:     	ldr	x8, [x21, #0x70]
100e84e3c:     	str	x8, [sp, #0x40]
100e84e40:     	stp	xzr, xzr, [x21, #0x68]
100e84e44:     	str	xzr, [x21, #0x60]
100e84e48:     	ldr	x8, [x23]
100e84e4c:     	subs	x8, x8, #0x1
100e84e50:     	str	x8, [x23]
100e84e54:     	b.ne	0x100e84e68 <_impl_backend$services$subscription_gate_manifest$$$function__5__normalize_gate_entry+0x3cc>
100e84e58:     	ldr	x8, [x23, #0x8]
100e84e5c:     	ldr	x8, [x8, #0x30]
100e84e60:     	mov	x0, x23
100e84e64:     	blr	x8
100e84e68:     	mov	x23, #0x0               ; =0
100e84e6c:     	b	0x100e84fb8 <_impl_backend$services$subscription_gate_manifest$$$function__5__normalize_gate_entry+0x51c>
100e84e70:     	ldr	x8, [x23]
100e84e74:     	subs	x8, x8, #0x1
100e84e78:     	str	x8, [x23]
100e84e7c:     	b.ne	0x100e84e90 <_impl_backend$services$subscription_gate_manifest$$$function__5__normalize_gate_entry+0x3f4>
100e84e80:     	ldr	x8, [x23, #0x8]
100e84e84:     	ldr	x8, [x8, #0x30]
100e84e88:     	mov	x0, x23
100e84e8c:     	blr	x8
100e84e90:     	ldr	x23, [x26, #0x48]
100e84e94:     	ldr	x8, [x23]
100e84e98:     	add	x8, x8, #0x1
100e84e9c:     	str	x8, [x23]
100e84ea0:     	mov	x0, x23
100e84ea4:     	bl	0x10256f3f4 <_BUILTIN_UNICODE1>
100e84ea8:     	mov	x24, x0
100e84eac:     	ldr	x8, [x23]
100e84eb0:     	subs	x8, x8, #0x1
100e84eb4:     	str	x8, [x23]
100e84eb8:     	b.ne	0x100e84ecc <_impl_backend$services$subscription_gate_manifest$$$function__5__normalize_gate_entry+0x430>
100e84ebc:     	ldr	x8, [x23, #0x8]
100e84ec0:     	ldr	x8, [x8, #0x30]
100e84ec4:     	mov	x0, x23
100e84ec8:     	blr	x8
100e84ecc:     	cbz	x24, 0x100e84f9c <_impl_backend$services$subscription_gate_manifest$$$function__5__normalize_gate_entry+0x500>
100e84ed0:     	adrp	x27, 0x102625000 <__MergedGlobals.107+0x618>
100e84ed4:     	ldr	x2, [x27, #0x460]
100e84ed8:     	mov	x0, x21
100e84edc:     	mov	x1, x24
100e84ee0:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
100e84ee4:     	mov	x25, x0
100e84ee8:     	ldr	x8, [x24]
100e84eec:     	subs	x8, x8, #0x1
100e84ef0:     	str	x8, [x24]
100e84ef4:     	b.ne	0x100e84f08 <_impl_backend$services$subscription_gate_manifest$$$function__5__normalize_gate_entry+0x46c>
100e84ef8:     	ldr	x8, [x24, #0x8]
100e84efc:     	ldr	x8, [x8, #0x30]
100e84f00:     	mov	x0, x24
100e84f04:     	blr	x8
100e84f08:     	cbz	x25, 0x100e84f9c <_impl_backend$services$subscription_gate_manifest$$$function__5__normalize_gate_entry+0x500>
100e84f0c:     	mov	w8, #0x44               ; =68
100e84f10:     	str	w8, [x22, #0x28]
100e84f14:     	mov	x0, x21
100e84f18:     	mov	x1, x25
100e84f1c:     	bl	0x102569fa0 <_CALL_FUNCTION_NO_ARGS>
100e84f20:     	mov	x23, x0
100e84f24:     	ldr	x8, [x25]
100e84f28:     	subs	x8, x8, #0x1
100e84f2c:     	str	x8, [x25]
100e84f30:     	b.ne	0x100e84f44 <_impl_backend$services$subscription_gate_manifest$$$function__5__normalize_gate_entry+0x4a8>
100e84f34:     	ldr	x8, [x25, #0x8]
100e84f38:     	ldr	x8, [x8, #0x30]
100e84f3c:     	mov	x0, x25
100e84f40:     	blr	x8
100e84f44:     	cbz	x23, 0x100e84fa0 <_impl_backend$services$subscription_gate_manifest$$$function__5__normalize_gate_entry+0x504>
100e84f48:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100e84f4c:     	ldr	x8, [x8, #0x3a0]
100e84f50:     	cmp	x23, x8
100e84f54:     	b.eq	0x100e8528c <_impl_backend$services$subscription_gate_manifest$$$function__5__normalize_gate_entry+0x7f0>
100e84f58:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100e84f5c:     	ldr	x8, [x8, #0x380]
100e84f60:     	cmp	x23, x8
100e84f64:     	b.eq	0x100e8535c <_impl_backend$services$subscription_gate_manifest$$$function__5__normalize_gate_entry+0x8c0>
100e84f68:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100e84f6c:     	ldr	x8, [x8, #0x388]
100e84f70:     	cmp	x23, x8
100e84f74:     	b.eq	0x100e8535c <_impl_backend$services$subscription_gate_manifest$$$function__5__normalize_gate_entry+0x8c0>
100e84f78:     	ldr	x8, [x23, #0x8]
100e84f7c:     	ldr	x9, [x8, #0x60]
100e84f80:     	cbz	x9, 0x100e85250 <_impl_backend$services$subscription_gate_manifest$$$function__5__normalize_gate_entry+0x7b4>
100e84f84:     	ldr	x9, [x9, #0x48]
100e84f88:     	cbz	x9, 0x100e85250 <_impl_backend$services$subscription_gate_manifest$$$function__5__normalize_gate_entry+0x7b4>
100e84f8c:     	mov	x0, x23
100e84f90:     	blr	x9
100e84f94:     	sxtw	x0, w0
100e84f98:     	b	0x100e85284 <_impl_backend$services$subscription_gate_manifest$$$function__5__normalize_gate_entry+0x7e8>
100e84f9c:     	mov	x23, #0x0               ; =0
100e84fa0:     	ldr	q0, [x21, #0x60]
100e84fa4:     	str	q0, [sp, #0x30]
100e84fa8:     	ldr	x8, [x21, #0x70]
100e84fac:     	str	x8, [sp, #0x40]
100e84fb0:     	stp	xzr, xzr, [x21, #0x68]
100e84fb4:     	str	xzr, [x21, #0x60]
100e84fb8:     	mov	w1, #0x44               ; =68
100e84fbc:     	ldr	x24, [sp, #0x40]
100e84fc0:     	cbz	x24, 0x100e84ff4 <_impl_backend$services$subscription_gate_manifest$$$function__5__normalize_gate_entry+0x558>
100e84fc4:     	ldr	x8, [x24, #0x18]
100e84fc8:     	cmp	x8, x22
100e84fcc:     	b.eq	0x100e85030 <_impl_backend$services$subscription_gate_manifest$$$function__5__normalize_gate_entry+0x594>
100e84fd0:     	mov	x0, x22
100e84fd4:     	bl	0x102443930 <_MAKE_TRACEBACK>
100e84fd8:     	str	x24, [x0, #0x10]
100e84fdc:     	ldr	x8, [x24]
100e84fe0:     	add	x8, x8, #0x1
100e84fe4:     	str	x8, [x24]
100e84fe8:     	ldr	x8, [sp, #0x40]
100e84fec:     	cbnz	x8, 0x100e85004 <_impl_backend$services$subscription_gate_manifest$$$function__5__normalize_gate_entry+0x568>
100e84ff0:     	b	0x100e8502c <_impl_backend$services$subscription_gate_manifest$$$function__5__normalize_gate_entry+0x590>
100e84ff4:     	mov	x0, x22
100e84ff8:     	bl	0x102443930 <_MAKE_TRACEBACK>
100e84ffc:     	ldr	x8, [sp, #0x40]
100e85000:     	cbz	x8, 0x100e8502c <_impl_backend$services$subscription_gate_manifest$$$function__5__normalize_gate_entry+0x590>
100e85004:     	ldr	x9, [x8]
100e85008:     	subs	x9, x9, #0x1
100e8500c:     	str	x9, [x8]
100e85010:     	b.ne	0x100e8502c <_impl_backend$services$subscription_gate_manifest$$$function__5__normalize_gate_entry+0x590>
100e85014:     	ldr	x9, [x8, #0x8]
100e85018:     	ldr	x9, [x9, #0x30]
100e8501c:     	mov	x24, x0
100e85020:     	mov	x0, x8
100e85024:     	blr	x9
100e85028:     	mov	x0, x24
100e8502c:     	str	x0, [sp, #0x40]
100e85030:     	stp	x19, x23, [sp, #0x8]
100e85034:     	str	x20, [sp]
100e85038:     	adrp	x1, 0x102599000 <dyld_stub_binder+0x102599000>
100e8503c:     	add	x1, x1, #0x97d
100e85040:     	mov	x0, x22
100e85044:     	bl	0x102408294 <_Nuitka_Frame_AttachLocals>
100e85048:     	ldr	x0, [x28, #0x390]
100e8504c:     	cmp	x22, x0
100e85050:     	b.ne	0x100e85074 <_impl_backend$services$subscription_gate_manifest$$$function__5__normalize_gate_entry+0x5d8>
100e85054:     	ldr	x8, [x0]
100e85058:     	subs	x8, x8, #0x1
100e8505c:     	str	x8, [x0]
100e85060:     	b.ne	0x100e85070 <_impl_backend$services$subscription_gate_manifest$$$function__5__normalize_gate_entry+0x5d4>
100e85064:     	ldr	x8, [x0, #0x8]
100e85068:     	ldr	x8, [x8, #0x30]
100e8506c:     	blr	x8
100e85070:     	str	xzr, [x28, #0x390]
100e85074:     	ldr	x8, [x21, #0x38]
100e85078:     	ldr	x9, [x8, #0x8]
100e8507c:     	ldp	x22, x9, [x9, #0x28]
100e85080:     	str	x9, [x8, #0x8]
100e85084:     	mov	w8, #-0x1               ; =-1
100e85088:     	str	w8, [x22, #0x40]
100e8508c:     	ldr	x0, [x22, #0x10]
100e85090:     	cbz	x0, 0x100e850a8 <_impl_backend$services$subscription_gate_manifest$$$function__5__normalize_gate_entry+0x60c>
100e85094:     	str	xzr, [x22, #0x10]
100e85098:     	ldr	x8, [x0]
100e8509c:     	subs	x8, x8, #0x1
100e850a0:     	str	x8, [x0]
100e850a4:     	b.eq	0x100e85230 <_impl_backend$services$subscription_gate_manifest$$$function__5__normalize_gate_entry+0x794>
100e850a8:     	ldr	x8, [x22]
100e850ac:     	subs	x8, x8, #0x1
100e850b0:     	str	x8, [x22]
100e850b4:     	b.ne	0x100e850c8 <_impl_backend$services$subscription_gate_manifest$$$function__5__normalize_gate_entry+0x62c>
100e850b8:     	ldr	x8, [x22, #0x8]
100e850bc:     	ldr	x8, [x8, #0x30]
100e850c0:     	mov	x0, x22
100e850c4:     	blr	x8
100e850c8:     	str	xzr, [x22, #0x88]
100e850cc:     	ldr	q0, [sp, #0x30]
100e850d0:     	str	q0, [sp, #0x50]
100e850d4:     	ldr	x8, [sp, #0x40]
100e850d8:     	str	x8, [sp, #0x60]
100e850dc:     	stp	xzr, xzr, [sp, #0x30]
100e850e0:     	str	xzr, [sp, #0x40]
100e850e4:     	cbz	x23, 0x100e85108 <_impl_backend$services$subscription_gate_manifest$$$function__5__normalize_gate_entry+0x66c>
100e850e8:     	ldr	x8, [x23]
100e850ec:     	subs	x8, x8, #0x1
100e850f0:     	str	x8, [x23]
100e850f4:     	b.ne	0x100e85108 <_impl_backend$services$subscription_gate_manifest$$$function__5__normalize_gate_entry+0x66c>
100e850f8:     	ldr	x8, [x23, #0x8]
100e850fc:     	ldr	x8, [x8, #0x30]
100e85100:     	mov	x0, x23
100e85104:     	blr	x8
100e85108:     	ldr	q0, [sp, #0x50]
100e8510c:     	str	q0, [sp, #0x30]
100e85110:     	ldr	x8, [sp, #0x60]
100e85114:     	str	x8, [sp, #0x40]
100e85118:     	ldr	x8, [x20]
100e8511c:     	subs	x8, x8, #0x1
100e85120:     	str	x8, [x20]
100e85124:     	b.eq	0x100e851fc <_impl_backend$services$subscription_gate_manifest$$$function__5__normalize_gate_entry+0x760>
100e85128:     	ldr	x8, [x19]
100e8512c:     	subs	x8, x8, #0x1
100e85130:     	str	x8, [x19]
100e85134:     	b.eq	0x100e8521c <_impl_backend$services$subscription_gate_manifest$$$function__5__normalize_gate_entry+0x780>
100e85138:     	ldr	x8, [sp, #0x40]
100e8513c:     	ldp	x0, x20, [x21, #0x60]
100e85140:     	ldr	x19, [x21, #0x70]
100e85144:     	ldr	q0, [sp, #0x30]
100e85148:     	str	q0, [x21, #0x60]
100e8514c:     	str	x8, [x21, #0x70]
100e85150:     	cbz	x0, 0x100e85170 <_impl_backend$services$subscription_gate_manifest$$$function__5__normalize_gate_entry+0x6d4>
100e85154:     	ldr	x8, [x0]
100e85158:     	subs	x8, x8, #0x1
100e8515c:     	str	x8, [x0]
100e85160:     	b.ne	0x100e85170 <_impl_backend$services$subscription_gate_manifest$$$function__5__normalize_gate_entry+0x6d4>
100e85164:     	ldr	x8, [x0, #0x8]
100e85168:     	ldr	x8, [x8, #0x30]
100e8516c:     	blr	x8
100e85170:     	cbz	x20, 0x100e85194 <_impl_backend$services$subscription_gate_manifest$$$function__5__normalize_gate_entry+0x6f8>
100e85174:     	ldr	x8, [x20]
100e85178:     	subs	x8, x8, #0x1
100e8517c:     	str	x8, [x20]
100e85180:     	b.ne	0x100e85194 <_impl_backend$services$subscription_gate_manifest$$$function__5__normalize_gate_entry+0x6f8>
100e85184:     	ldr	x8, [x20, #0x8]
100e85188:     	ldr	x8, [x8, #0x30]
100e8518c:     	mov	x0, x20
100e85190:     	blr	x8
100e85194:     	mov	x0, #0x0                ; =0
100e85198:     	cbz	x19, 0x100e851c4 <_impl_backend$services$subscription_gate_manifest$$$function__5__normalize_gate_entry+0x728>
100e8519c:     	ldr	x8, [x19]
100e851a0:     	subs	x8, x8, #0x1
100e851a4:     	str	x8, [x19]
100e851a8:     	b.ne	0x100e851c4 <_impl_backend$services$subscription_gate_manifest$$$function__5__normalize_gate_entry+0x728>
100e851ac:     	ldr	x8, [x19, #0x8]
100e851b0:     	ldr	x8, [x8, #0x30]
100e851b4:     	mov	x20, x0
100e851b8:     	mov	x0, x19
100e851bc:     	blr	x8
100e851c0:     	mov	x0, x20
100e851c4:     	ldur	x8, [x29, #-0x58]
100e851c8:     	adrp	x9, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100e851cc:     	ldr	x9, [x9, #0x10]
100e851d0:     	ldr	x9, [x9]
100e851d4:     	cmp	x9, x8
100e851d8:     	b.ne	0x100e85fe8 <_impl_backend$services$subscription_gate_manifest$$$function__5__normalize_gate_entry+0x154c>
100e851dc:     	ldp	x29, x30, [sp, #0xc0]
100e851e0:     	ldp	x20, x19, [sp, #0xb0]
100e851e4:     	ldp	x22, x21, [sp, #0xa0]
100e851e8:     	ldp	x24, x23, [sp, #0x90]
100e851ec:     	ldp	x26, x25, [sp, #0x80]
100e851f0:     	ldp	x28, x27, [sp, #0x70]
100e851f4:     	add	sp, sp, #0xd0
100e851f8:     	ret
100e851fc:     	ldr	x8, [x20, #0x8]
100e85200:     	ldr	x8, [x8, #0x30]
100e85204:     	mov	x0, x20
100e85208:     	blr	x8
100e8520c:     	ldr	x8, [x19]
100e85210:     	subs	x8, x8, #0x1
100e85214:     	str	x8, [x19]
100e85218:     	b.ne	0x100e85138 <_impl_backend$services$subscription_gate_manifest$$$function__5__normalize_gate_entry+0x69c>
100e8521c:     	ldr	x8, [x19, #0x8]
100e85220:     	ldr	x8, [x8, #0x30]
100e85224:     	mov	x0, x19
100e85228:     	blr	x8
100e8522c:     	b	0x100e85138 <_impl_backend$services$subscription_gate_manifest$$$function__5__normalize_gate_entry+0x69c>
100e85230:     	ldr	x8, [x0, #0x8]
100e85234:     	ldr	x8, [x8, #0x30]
100e85238:     	blr	x8
100e8523c:     	ldr	x8, [x22]
100e85240:     	subs	x8, x8, #0x1
100e85244:     	str	x8, [x22]
100e85248:     	b.ne	0x100e850c8 <_impl_backend$services$subscription_gate_manifest$$$function__5__normalize_gate_entry+0x62c>
100e8524c:     	b	0x100e850b8 <_impl_backend$services$subscription_gate_manifest$$$function__5__normalize_gate_entry+0x61c>
100e85250:     	ldr	x9, [x8, #0x70]
100e85254:     	cbz	x9, 0x100e8526c <_impl_backend$services$subscription_gate_manifest$$$function__5__normalize_gate_entry+0x7d0>
100e85258:     	ldr	x9, [x9]
100e8525c:     	cbz	x9, 0x100e8526c <_impl_backend$services$subscription_gate_manifest$$$function__5__normalize_gate_entry+0x7d0>
100e85260:     	mov	x0, x23
100e85264:     	blr	x9
100e85268:     	b	0x100e85284 <_impl_backend$services$subscription_gate_manifest$$$function__5__normalize_gate_entry+0x7e8>
100e8526c:     	ldr	x8, [x8, #0x68]
100e85270:     	cbz	x8, 0x100e8528c <_impl_backend$services$subscription_gate_manifest$$$function__5__normalize_gate_entry+0x7f0>
100e85274:     	ldr	x8, [x8]
100e85278:     	cbz	x8, 0x100e8528c <_impl_backend$services$subscription_gate_manifest$$$function__5__normalize_gate_entry+0x7f0>
100e8527c:     	mov	x0, x23
100e85280:     	blr	x8
100e85284:     	cmp	x0, #0x0
100e85288:     	b.le	0x100e85338 <_impl_backend$services$subscription_gate_manifest$$$function__5__normalize_gate_entry+0x89c>
100e8528c:     	adrp	x8, 0x102625000 <__MergedGlobals.107+0x618>
100e85290:     	ldr	x25, [x8, #0x538]
100e85294:     	ldr	x2, [x26, #0x160]
100e85298:     	mov	x0, x21
100e8529c:     	mov	x1, x20
100e852a0:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
100e852a4:     	cbz	x0, 0x100e85668 <_impl_backend$services$subscription_gate_manifest$$$function__5__normalize_gate_entry+0xbcc>
100e852a8:     	mov	x26, x0
100e852ac:     	mov	w8, #0x48               ; =72
100e852b0:     	str	w8, [x22, #0x28]
100e852b4:     	adrp	x8, 0x102625000 <__MergedGlobals.107+0x618>
100e852b8:     	ldr	x2, [x8, #0x540]
100e852bc:     	mov	x0, x21
100e852c0:     	mov	x1, x26
100e852c4:     	bl	0x10257083c <_CALL_FUNCTION_WITH_POS_ARGS1>
100e852c8:     	mov	x24, x0
100e852cc:     	ldr	x8, [x26]
100e852d0:     	subs	x8, x8, #0x1
100e852d4:     	str	x8, [x26]
100e852d8:     	b.ne	0x100e852ec <_impl_backend$services$subscription_gate_manifest$$$function__5__normalize_gate_entry+0x850>
100e852dc:     	ldr	x8, [x26, #0x8]
100e852e0:     	ldr	x8, [x8, #0x30]
100e852e4:     	mov	x0, x26
100e852e8:     	blr	x8
100e852ec:     	cbz	x24, 0x100e85668 <_impl_backend$services$subscription_gate_manifest$$$function__5__normalize_gate_entry+0xbcc>
100e852f0:     	mov	x0, x24
100e852f4:     	bl	0x100e7fa98 <_CHECK_IF_TRUE>
100e852f8:     	cmp	w0, #0x1
100e852fc:     	b.eq	0x100e854b8 <_impl_backend$services$subscription_gate_manifest$$$function__5__normalize_gate_entry+0xa1c>
100e85300:     	cmn	w0, #0x1
100e85304:     	b.ne	0x100e85480 <_impl_backend$services$subscription_gate_manifest$$$function__5__normalize_gate_entry+0x9e4>
100e85308:     	ldr	q0, [x21, #0x60]
100e8530c:     	str	q0, [sp, #0x30]
100e85310:     	ldr	x8, [x21, #0x70]
100e85314:     	str	x8, [sp, #0x40]
100e85318:     	stp	xzr, xzr, [x21, #0x68]
100e8531c:     	str	xzr, [x21, #0x60]
100e85320:     	ldr	x8, [x24]
100e85324:     	subs	x8, x8, #0x1
100e85328:     	str	x8, [x24]
100e8532c:     	b.eq	0x100e85688 <_impl_backend$services$subscription_gate_manifest$$$function__5__normalize_gate_entry+0xbec>
100e85330:     	mov	w1, #0x48               ; =72
100e85334:     	b	0x100e84fbc <_impl_backend$services$subscription_gate_manifest$$$function__5__normalize_gate_entry+0x520>
100e85338:     	cbz	x0, 0x100e8535c <_impl_backend$services$subscription_gate_manifest$$$function__5__normalize_gate_entry+0x8c0>
100e8533c:     	ldr	q0, [x21, #0x60]
100e85340:     	str	q0, [sp, #0x30]
100e85344:     	ldr	x8, [x21, #0x70]
100e85348:     	str	x8, [sp, #0x40]
100e8534c:     	stp	xzr, xzr, [x21, #0x68]
100e85350:     	str	xzr, [x21, #0x60]
100e85354:     	mov	w1, #0x45               ; =69
100e85358:     	b	0x100e84fbc <_impl_backend$services$subscription_gate_manifest$$$function__5__normalize_gate_entry+0x520>
100e8535c:     	adrp	x8, 0x102625000 <__MergedGlobals.107+0x618>
100e85360:     	ldr	x25, [x8, #0x490]
100e85364:     	mov	x0, x21
100e85368:     	mov	w1, #0x3                ; =3
100e8536c:     	bl	0x102416350 <_MAKE_TUPLE_EMPTY>
100e85370:     	mov	x24, x0
100e85374:     	ldr	x8, [x25]
100e85378:     	add	x8, x8, #0x1
100e8537c:     	str	x8, [x25]
100e85380:     	str	x25, [x0, #0x18]
100e85384:     	ldr	x2, [x26, #0x48]
100e85388:     	mov	x0, x21
100e8538c:     	mov	x1, x19
100e85390:     	bl	0x10241882c <_BUILTIN_FORMAT>
100e85394:     	cbz	x0, 0x100e85440 <_impl_backend$services$subscription_gate_manifest$$$function__5__normalize_gate_entry+0x9a4>
100e85398:     	str	x0, [x24, #0x20]
100e8539c:     	adrp	x8, 0x102625000 <__MergedGlobals.107+0x618>
100e853a0:     	ldr	x8, [x8, #0x530]
100e853a4:     	ldr	x9, [x8]
100e853a8:     	add	x9, x9, #0x1
100e853ac:     	str	x9, [x8]
100e853b0:     	str	x8, [x24, #0x28]
100e853b4:     	ldr	x0, [x26, #0x48]
100e853b8:     	mov	x1, x24
100e853bc:     	bl	0x102592ee0 <dyld_stub_binder+0x102592ee0>
100e853c0:     	mov	x25, x0
100e853c4:     	ldr	x8, [x24]
100e853c8:     	subs	x8, x8, #0x1
100e853cc:     	str	x8, [x24]
100e853d0:     	b.ne	0x100e853e4 <_impl_backend$services$subscription_gate_manifest$$$function__5__normalize_gate_entry+0x948>
100e853d4:     	ldr	x8, [x24, #0x8]
100e853d8:     	ldr	x8, [x8, #0x30]
100e853dc:     	mov	x0, x24
100e853e0:     	blr	x8
100e853e4:     	mov	w8, #0x46               ; =70
100e853e8:     	str	w8, [x22, #0x28]
100e853ec:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100e853f0:     	ldr	x8, [x8, #0x1e8]
100e853f4:     	ldr	x1, [x8]
100e853f8:     	mov	x0, x21
100e853fc:     	mov	x2, x25
100e85400:     	bl	0x10256a528 <_CALL_FUNCTION_WITH_SINGLE_ARG>
100e85404:     	mov	x24, x0
100e85408:     	ldr	x8, [x25]
100e8540c:     	subs	x8, x8, #0x1
100e85410:     	str	x8, [x25]
100e85414:     	b.ne	0x100e85428 <_impl_backend$services$subscription_gate_manifest$$$function__5__normalize_gate_entry+0x98c>
100e85418:     	ldr	x8, [x25, #0x8]
100e8541c:     	ldr	x8, [x8, #0x30]
100e85420:     	mov	x0, x25
100e85424:     	blr	x8
100e85428:     	str	x24, [sp, #0x30]
100e8542c:     	add	x1, sp, #0x30
100e85430:     	mov	x0, x21
100e85434:     	bl	0x102413e7c <_RAISE_EXCEPTION_WITH_TYPE>
100e85438:     	mov	w1, #0x46               ; =70
100e8543c:     	b	0x100e84fbc <_impl_backend$services$subscription_gate_manifest$$$function__5__normalize_gate_entry+0x520>
100e85440:     	ldr	q0, [x21, #0x60]
100e85444:     	str	q0, [sp, #0x30]
100e85448:     	ldr	x8, [x21, #0x70]
100e8544c:     	str	x8, [sp, #0x40]
100e85450:     	stp	xzr, xzr, [x21, #0x68]
100e85454:     	str	xzr, [x21, #0x60]
100e85458:     	ldr	x8, [x24]
100e8545c:     	subs	x8, x8, #0x1
100e85460:     	str	x8, [x24]
100e85464:     	b.ne	0x100e85478 <_impl_backend$services$subscription_gate_manifest$$$function__5__normalize_gate_entry+0x9dc>
100e85468:     	ldr	x8, [x24, #0x8]
100e8546c:     	ldr	x8, [x8, #0x30]
100e85470:     	mov	x0, x24
100e85474:     	blr	x8
100e85478:     	mov	w1, #0x46               ; =70
100e8547c:     	b	0x100e84fbc <_impl_backend$services$subscription_gate_manifest$$$function__5__normalize_gate_entry+0x520>
100e85480:     	ldr	x8, [x24]
100e85484:     	subs	x8, x8, #0x1
100e85488:     	str	x8, [x24]
100e8548c:     	b.ne	0x100e854a0 <_impl_backend$services$subscription_gate_manifest$$$function__5__normalize_gate_entry+0xa04>
100e85490:     	ldr	x8, [x24, #0x8]
100e85494:     	ldr	x8, [x8, #0x30]
100e85498:     	mov	x0, x24
100e8549c:     	blr	x8
100e854a0:     	adrp	x8, 0x1025d0000 <_Nuitka_Loader_Type+0x30>
100e854a4:     	add	x8, x8, #0xf78
100e854a8:     	ldr	x24, [x8, #0x48]
100e854ac:     	ldr	x8, [x24]
100e854b0:     	add	x8, x8, #0x1
100e854b4:     	str	x8, [x24]
100e854b8:     	mov	x0, x24
100e854bc:     	bl	0x10256f3f4 <_BUILTIN_UNICODE1>
100e854c0:     	mov	x26, x0
100e854c4:     	ldr	x8, [x24]
100e854c8:     	subs	x8, x8, #0x1
100e854cc:     	str	x8, [x24]
100e854d0:     	b.ne	0x100e854e4 <_impl_backend$services$subscription_gate_manifest$$$function__5__normalize_gate_entry+0xa48>
100e854d4:     	ldr	x8, [x24, #0x8]
100e854d8:     	ldr	x8, [x8, #0x30]
100e854dc:     	mov	x0, x24
100e854e0:     	blr	x8
100e854e4:     	cbz	x26, 0x100e85668 <_impl_backend$services$subscription_gate_manifest$$$function__5__normalize_gate_entry+0xbcc>
100e854e8:     	ldr	x2, [x27, #0x460]
100e854ec:     	mov	x0, x21
100e854f0:     	mov	x1, x26
100e854f4:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
100e854f8:     	mov	x24, x0
100e854fc:     	ldr	x8, [x26]
100e85500:     	subs	x8, x8, #0x1
100e85504:     	str	x8, [x26]
100e85508:     	b.ne	0x100e8551c <_impl_backend$services$subscription_gate_manifest$$$function__5__normalize_gate_entry+0xa80>
100e8550c:     	ldr	x8, [x26, #0x8]
100e85510:     	ldr	x8, [x8, #0x30]
100e85514:     	mov	x0, x26
100e85518:     	blr	x8
100e8551c:     	cbz	x24, 0x100e85668 <_impl_backend$services$subscription_gate_manifest$$$function__5__normalize_gate_entry+0xbcc>
100e85520:     	mov	w8, #0x48               ; =72
100e85524:     	str	w8, [x22, #0x28]
100e85528:     	mov	x0, x21
100e8552c:     	mov	x1, x24
100e85530:     	bl	0x102569fa0 <_CALL_FUNCTION_NO_ARGS>
100e85534:     	mov	x26, x0
100e85538:     	ldr	x8, [x24]
100e8553c:     	subs	x8, x8, #0x1
100e85540:     	str	x8, [x24]
100e85544:     	b.ne	0x100e85558 <_impl_backend$services$subscription_gate_manifest$$$function__5__normalize_gate_entry+0xabc>
100e85548:     	ldr	x8, [x24, #0x8]
100e8554c:     	ldr	x8, [x8, #0x30]
100e85550:     	mov	x0, x24
100e85554:     	blr	x8
100e85558:     	cbz	x26, 0x100e85668 <_impl_backend$services$subscription_gate_manifest$$$function__5__normalize_gate_entry+0xbcc>
100e8555c:     	mov	w0, #0xa                ; =10
100e85560:     	bl	0x102592fd0 <dyld_stub_binder+0x102592fd0>
100e85564:     	str	x0, [sp, #0x28]
100e85568:     	mov	x1, x25
100e8556c:     	mov	x2, x26
100e85570:     	bl	0x102592904 <dyld_stub_binder+0x102592904>
100e85574:     	ldr	x8, [x26]
100e85578:     	subs	x8, x8, #0x1
100e8557c:     	str	x8, [x26]
100e85580:     	b.ne	0x100e85594 <_impl_backend$services$subscription_gate_manifest$$$function__5__normalize_gate_entry+0xaf8>
100e85584:     	ldr	x8, [x26, #0x8]
100e85588:     	ldr	x8, [x8, #0x30]
100e8558c:     	mov	x0, x26
100e85590:     	blr	x8
100e85594:     	adrp	x24, 0x102625000 <__MergedGlobals.107+0x618>
100e85598:     	add	x24, x24, #0x548
100e8559c:     	ldr	x1, [x24]
100e855a0:     	ldr	x0, [sp, #0x28]
100e855a4:     	mov	x2, x23
100e855a8:     	bl	0x102592904 <dyld_stub_binder+0x102592904>
100e855ac:     	ldr	x25, [x24, #0x8]
100e855b0:     	adrp	x8, 0x1025d0000 <_Nuitka_Loader_Type+0x30>
100e855b4:     	add	x8, x8, #0xf78
100e855b8:     	ldr	x2, [x8, #0x160]
100e855bc:     	mov	x0, x21
100e855c0:     	mov	x1, x20
100e855c4:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
100e855c8:     	cbz	x0, 0x100e8594c <_impl_backend$services$subscription_gate_manifest$$$function__5__normalize_gate_entry+0xeb0>
100e855cc:     	mov	x24, x0
100e855d0:     	mov	w8, #0x4a               ; =74
100e855d4:     	str	w8, [x22, #0x28]
100e855d8:     	adrp	x8, 0x102625000 <__MergedGlobals.107+0x618>
100e855dc:     	ldr	x2, [x8, #0x558]
100e855e0:     	mov	x0, x21
100e855e4:     	mov	x1, x24
100e855e8:     	bl	0x10257083c <_CALL_FUNCTION_WITH_POS_ARGS1>
100e855ec:     	mov	x26, x0
100e855f0:     	ldr	x8, [x24]
100e855f4:     	subs	x8, x8, #0x1
100e855f8:     	str	x8, [x24]
100e855fc:     	b.ne	0x100e85610 <_impl_backend$services$subscription_gate_manifest$$$function__5__normalize_gate_entry+0xb74>
100e85600:     	ldr	x8, [x24, #0x8]
100e85604:     	ldr	x8, [x8, #0x30]
100e85608:     	mov	x0, x24
100e8560c:     	blr	x8
100e85610:     	cbz	x26, 0x100e8594c <_impl_backend$services$subscription_gate_manifest$$$function__5__normalize_gate_entry+0xeb0>
100e85614:     	mov	x0, x26
100e85618:     	bl	0x100e7fa98 <_CHECK_IF_TRUE>
100e8561c:     	cmp	w0, #0x1
100e85620:     	b.eq	0x100e856d8 <_impl_backend$services$subscription_gate_manifest$$$function__5__normalize_gate_entry+0xc3c>
100e85624:     	cmn	w0, #0x1
100e85628:     	b.ne	0x100e856a0 <_impl_backend$services$subscription_gate_manifest$$$function__5__normalize_gate_entry+0xc04>
100e8562c:     	ldr	q0, [x21, #0x60]
100e85630:     	str	q0, [sp, #0x30]
100e85634:     	ldr	x8, [x21, #0x70]
100e85638:     	str	x8, [sp, #0x40]
100e8563c:     	stp	xzr, xzr, [x21, #0x68]
100e85640:     	str	xzr, [x21, #0x60]
100e85644:     	ldr	x8, [x26]
100e85648:     	subs	x8, x8, #0x1
100e8564c:     	str	x8, [x26]
100e85650:     	b.ne	0x100e85964 <_impl_backend$services$subscription_gate_manifest$$$function__5__normalize_gate_entry+0xec8>
100e85654:     	ldr	x8, [x26, #0x8]
100e85658:     	ldr	x8, [x8, #0x30]
100e8565c:     	mov	x0, x26
100e85660:     	blr	x8
100e85664:     	b	0x100e85964 <_impl_backend$services$subscription_gate_manifest$$$function__5__normalize_gate_entry+0xec8>
100e85668:     	ldr	q0, [x21, #0x60]
100e8566c:     	str	q0, [sp, #0x30]
100e85670:     	ldr	x8, [x21, #0x70]
100e85674:     	str	x8, [sp, #0x40]
100e85678:     	stp	xzr, xzr, [x21, #0x68]
100e8567c:     	str	xzr, [x21, #0x60]
100e85680:     	mov	w1, #0x48               ; =72
100e85684:     	b	0x100e84fbc <_impl_backend$services$subscription_gate_manifest$$$function__5__normalize_gate_entry+0x520>
100e85688:     	ldr	x8, [x24, #0x8]
100e8568c:     	ldr	x8, [x8, #0x30]
100e85690:     	mov	x0, x24
100e85694:     	blr	x8
100e85698:     	mov	w1, #0x48               ; =72
100e8569c:     	b	0x100e84fbc <_impl_backend$services$subscription_gate_manifest$$$function__5__normalize_gate_entry+0x520>
100e856a0:     	ldr	x8, [x26]
100e856a4:     	subs	x8, x8, #0x1
100e856a8:     	str	x8, [x26]
100e856ac:     	b.ne	0x100e856c0 <_impl_backend$services$subscription_gate_manifest$$$function__5__normalize_gate_entry+0xc24>
100e856b0:     	ldr	x8, [x26, #0x8]
100e856b4:     	ldr	x8, [x8, #0x30]
100e856b8:     	mov	x0, x26
100e856bc:     	blr	x8
100e856c0:     	adrp	x8, 0x1025d0000 <_Nuitka_Loader_Type+0x30>
100e856c4:     	add	x8, x8, #0xf78
100e856c8:     	ldr	x26, [x8, #0x48]
100e856cc:     	ldr	x8, [x26]
100e856d0:     	add	x8, x8, #0x1
100e856d4:     	str	x8, [x26]
100e856d8:     	mov	x0, x26
100e856dc:     	bl	0x10256f3f4 <_BUILTIN_UNICODE1>
100e856e0:     	mov	x24, x0
100e856e4:     	ldr	x8, [x26]
100e856e8:     	subs	x8, x8, #0x1
100e856ec:     	str	x8, [x26]
100e856f0:     	b.ne	0x100e85704 <_impl_backend$services$subscription_gate_manifest$$$function__5__normalize_gate_entry+0xc68>
100e856f4:     	ldr	x8, [x26, #0x8]
100e856f8:     	ldr	x8, [x8, #0x30]
100e856fc:     	mov	x0, x26
100e85700:     	blr	x8
100e85704:     	cbz	x24, 0x100e8594c <_impl_backend$services$subscription_gate_manifest$$$function__5__normalize_gate_entry+0xeb0>
100e85708:     	ldr	x2, [x27, #0x460]
100e8570c:     	mov	x0, x21
100e85710:     	mov	x1, x24
100e85714:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
100e85718:     	mov	x26, x0
100e8571c:     	ldr	x8, [x24]
100e85720:     	subs	x8, x8, #0x1
100e85724:     	str	x8, [x24]
100e85728:     	b.ne	0x100e8573c <_impl_backend$services$subscription_gate_manifest$$$function__5__normalize_gate_entry+0xca0>
100e8572c:     	ldr	x8, [x24, #0x8]
100e85730:     	ldr	x8, [x8, #0x30]
100e85734:     	mov	x0, x24
100e85738:     	blr	x8
100e8573c:     	cbz	x26, 0x100e8594c <_impl_backend$services$subscription_gate_manifest$$$function__5__normalize_gate_entry+0xeb0>
100e85740:     	mov	w8, #0x4a               ; =74
100e85744:     	str	w8, [x22, #0x28]
100e85748:     	mov	x0, x21
100e8574c:     	mov	x1, x26
100e85750:     	bl	0x102569fa0 <_CALL_FUNCTION_NO_ARGS>
100e85754:     	mov	x24, x0
100e85758:     	ldr	x8, [x26]
100e8575c:     	subs	x8, x8, #0x1
100e85760:     	str	x8, [x26]
100e85764:     	b.ne	0x100e85778 <_impl_backend$services$subscription_gate_manifest$$$function__5__normalize_gate_entry+0xcdc>
100e85768:     	ldr	x8, [x26, #0x8]
100e8576c:     	ldr	x8, [x8, #0x30]
100e85770:     	mov	x0, x26
100e85774:     	blr	x8
100e85778:     	cbz	x24, 0x100e8594c <_impl_backend$services$subscription_gate_manifest$$$function__5__normalize_gate_entry+0xeb0>
100e8577c:     	ldr	x0, [sp, #0x28]
100e85780:     	mov	x1, x25
100e85784:     	mov	x2, x24
100e85788:     	bl	0x102592904 <dyld_stub_binder+0x102592904>
100e8578c:     	ldr	x8, [x24]
100e85790:     	subs	x8, x8, #0x1
100e85794:     	str	x8, [x24]
100e85798:     	b.ne	0x100e857ac <_impl_backend$services$subscription_gate_manifest$$$function__5__normalize_gate_entry+0xd10>
100e8579c:     	ldr	x8, [x24, #0x8]
100e857a0:     	ldr	x8, [x8, #0x30]
100e857a4:     	mov	x0, x24
100e857a8:     	blr	x8
100e857ac:     	adrp	x8, 0x102625000 <__MergedGlobals.107+0x618>
100e857b0:     	ldr	x8, [x8, #0x560]
100e857b4:     	str	x8, [sp, #0x20]
100e857b8:     	bl	0x100e86160 <_module_var_accessor_backend$services$subscription_gate_manifest$_string_tuple>
100e857bc:     	cbz	x0, 0x100e8602c <_impl_backend$services$subscription_gate_manifest$$$function__5__normalize_gate_entry+0x1590>
100e857c0:     	mov	x24, x0
100e857c4:     	adrp	x8, 0x1025d0000 <_Nuitka_Loader_Type+0x30>
100e857c8:     	add	x8, x8, #0xf78
100e857cc:     	ldr	x2, [x8, #0x160]
100e857d0:     	mov	x0, x21
100e857d4:     	mov	x1, x20
100e857d8:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
100e857dc:     	cbz	x0, 0x100e85994 <_impl_backend$services$subscription_gate_manifest$$$function__5__normalize_gate_entry+0xef8>
100e857e0:     	mov	x25, x0
100e857e4:     	mov	w8, #0x4b               ; =75
100e857e8:     	str	w8, [x22, #0x28]
100e857ec:     	adrp	x8, 0x102625000 <__MergedGlobals.107+0x618>
100e857f0:     	ldr	x2, [x8, #0x570]
100e857f4:     	mov	x0, x21
100e857f8:     	mov	x1, x25
100e857fc:     	bl	0x10257083c <_CALL_FUNCTION_WITH_POS_ARGS1>
100e85800:     	mov	x26, x0
100e85804:     	ldr	x8, [x25]
100e85808:     	subs	x8, x8, #0x1
100e8580c:     	str	x8, [x25]
100e85810:     	b.ne	0x100e85824 <_impl_backend$services$subscription_gate_manifest$$$function__5__normalize_gate_entry+0xd88>
100e85814:     	ldr	x8, [x25, #0x8]
100e85818:     	ldr	x8, [x8, #0x30]
100e8581c:     	mov	x0, x25
100e85820:     	blr	x8
100e85824:     	cbz	x26, 0x100e85994 <_impl_backend$services$subscription_gate_manifest$$$function__5__normalize_gate_entry+0xef8>
100e85828:     	mov	w8, #0x4b               ; =75
100e8582c:     	str	w8, [x22, #0x28]
100e85830:     	mov	x0, x21
100e85834:     	mov	x1, x24
100e85838:     	mov	x2, x26
100e8583c:     	bl	0x10256a528 <_CALL_FUNCTION_WITH_SINGLE_ARG>
100e85840:     	mov	x24, x0
100e85844:     	ldr	x8, [x26]
100e85848:     	subs	x8, x8, #0x1
100e8584c:     	str	x8, [x26]
100e85850:     	b.ne	0x100e85864 <_impl_backend$services$subscription_gate_manifest$$$function__5__normalize_gate_entry+0xdc8>
100e85854:     	ldr	x8, [x26, #0x8]
100e85858:     	ldr	x8, [x8, #0x30]
100e8585c:     	mov	x0, x26
100e85860:     	blr	x8
100e85864:     	cbz	x24, 0x100e85994 <_impl_backend$services$subscription_gate_manifest$$$function__5__normalize_gate_entry+0xef8>
100e85868:     	ldp	x1, x0, [sp, #0x20]
100e8586c:     	mov	x2, x24
100e85870:     	bl	0x102592904 <dyld_stub_binder+0x102592904>
100e85874:     	ldr	x8, [x24]
100e85878:     	subs	x8, x8, #0x1
100e8587c:     	str	x8, [x24]
100e85880:     	b.ne	0x100e85894 <_impl_backend$services$subscription_gate_manifest$$$function__5__normalize_gate_entry+0xdf8>
100e85884:     	ldr	x8, [x24, #0x8]
100e85888:     	ldr	x8, [x8, #0x30]
100e8588c:     	mov	x0, x24
100e85890:     	blr	x8
100e85894:     	adrp	x8, 0x102625000 <__MergedGlobals.107+0x618>
100e85898:     	ldr	x8, [x8, #0x578]
100e8589c:     	str	x8, [sp, #0x20]
100e858a0:     	adrp	x8, 0x1025d0000 <_Nuitka_Loader_Type+0x30>
100e858a4:     	add	x8, x8, #0xf78
100e858a8:     	ldr	x2, [x8, #0x160]
100e858ac:     	mov	x0, x21
100e858b0:     	mov	x1, x20
100e858b4:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
100e858b8:     	cbz	x0, 0x100e85fb0 <_impl_backend$services$subscription_gate_manifest$$$function__5__normalize_gate_entry+0x1514>
100e858bc:     	mov	x24, x0
100e858c0:     	mov	w8, #0x4c               ; =76
100e858c4:     	str	w8, [x22, #0x28]
100e858c8:     	adrp	x8, 0x102625000 <__MergedGlobals.107+0x618>
100e858cc:     	ldr	x2, [x8, #0x580]
100e858d0:     	mov	x0, x21
100e858d4:     	mov	x1, x24
100e858d8:     	bl	0x10257083c <_CALL_FUNCTION_WITH_POS_ARGS1>
100e858dc:     	mov	x26, x0
100e858e0:     	ldr	x8, [x24]
100e858e4:     	subs	x8, x8, #0x1
100e858e8:     	str	x8, [x24]
100e858ec:     	b.ne	0x100e85900 <_impl_backend$services$subscription_gate_manifest$$$function__5__normalize_gate_entry+0xe64>
100e858f0:     	ldr	x8, [x24, #0x8]
100e858f4:     	ldr	x8, [x8, #0x30]
100e858f8:     	mov	x0, x24
100e858fc:     	blr	x8
100e85900:     	cbz	x26, 0x100e85fb0 <_impl_backend$services$subscription_gate_manifest$$$function__5__normalize_gate_entry+0x1514>
100e85904:     	mov	x0, x26
100e85908:     	bl	0x100e7fa98 <_CHECK_IF_TRUE>
100e8590c:     	cmp	w0, #0x1
100e85910:     	b.eq	0x100e859ec <_impl_backend$services$subscription_gate_manifest$$$function__5__normalize_gate_entry+0xf50>
100e85914:     	cmn	w0, #0x1
100e85918:     	b.ne	0x100e859b4 <_impl_backend$services$subscription_gate_manifest$$$function__5__normalize_gate_entry+0xf18>
100e8591c:     	ldr	q0, [x21, #0x60]
100e85920:     	str	q0, [sp, #0x30]
100e85924:     	ldr	x8, [x21, #0x70]
100e85928:     	str	x8, [sp, #0x40]
100e8592c:     	stp	xzr, xzr, [x21, #0x68]
100e85930:     	str	xzr, [x21, #0x60]
100e85934:     	ldr	x8, [x26]
100e85938:     	subs	x8, x8, #0x1
100e8593c:     	str	x8, [x26]
100e85940:     	b.eq	0x100e85fd0 <_impl_backend$services$subscription_gate_manifest$$$function__5__normalize_gate_entry+0x1534>
100e85944:     	mov	w1, #0x4c               ; =76
100e85948:     	b	0x100e85968 <_impl_backend$services$subscription_gate_manifest$$$function__5__normalize_gate_entry+0xecc>
100e8594c:     	ldr	q0, [x21, #0x60]
100e85950:     	str	q0, [sp, #0x30]
100e85954:     	ldr	x8, [x21, #0x70]
100e85958:     	str	x8, [sp, #0x40]
100e8595c:     	stp	xzr, xzr, [x21, #0x68]
100e85960:     	str	xzr, [x21, #0x60]
100e85964:     	mov	w1, #0x4a               ; =74
100e85968:     	ldr	x0, [sp, #0x28]
100e8596c:     	ldr	x8, [x0]
100e85970:     	subs	x8, x8, #0x1
100e85974:     	str	x8, [x0]
100e85978:     	b.ne	0x100e84fbc <_impl_backend$services$subscription_gate_manifest$$$function__5__normalize_gate_entry+0x520>
100e8597c:     	ldr	x8, [x0, #0x8]
100e85980:     	ldr	x8, [x8, #0x30]
100e85984:     	mov	x24, x1
100e85988:     	blr	x8
100e8598c:     	mov	x1, x24
100e85990:     	b	0x100e84fbc <_impl_backend$services$subscription_gate_manifest$$$function__5__normalize_gate_entry+0x520>
100e85994:     	ldr	q0, [x21, #0x60]
100e85998:     	str	q0, [sp, #0x30]
100e8599c:     	ldr	x8, [x21, #0x70]
100e859a0:     	str	x8, [sp, #0x40]
100e859a4:     	stp	xzr, xzr, [x21, #0x68]
100e859a8:     	str	xzr, [x21, #0x60]
100e859ac:     	mov	w1, #0x4b               ; =75
100e859b0:     	b	0x100e85968 <_impl_backend$services$subscription_gate_manifest$$$function__5__normalize_gate_entry+0xecc>
100e859b4:     	ldr	x8, [x26]
100e859b8:     	subs	x8, x8, #0x1
100e859bc:     	str	x8, [x26]
100e859c0:     	b.ne	0x100e859d4 <_impl_backend$services$subscription_gate_manifest$$$function__5__normalize_gate_entry+0xf38>
100e859c4:     	ldr	x8, [x26, #0x8]
100e859c8:     	ldr	x8, [x8, #0x30]
100e859cc:     	mov	x0, x26
100e859d0:     	blr	x8
100e859d4:     	adrp	x8, 0x1025d0000 <_Nuitka_Loader_Type+0x30>
100e859d8:     	add	x8, x8, #0xf78
100e859dc:     	ldr	x26, [x8, #0x48]
100e859e0:     	ldr	x8, [x26]
100e859e4:     	add	x8, x8, #0x1
100e859e8:     	str	x8, [x26]
100e859ec:     	mov	x0, x26
100e859f0:     	bl	0x10256f3f4 <_BUILTIN_UNICODE1>
100e859f4:     	mov	x24, x0
100e859f8:     	ldr	x8, [x26]
100e859fc:     	subs	x8, x8, #0x1
100e85a00:     	str	x8, [x26]
100e85a04:     	b.ne	0x100e85a18 <_impl_backend$services$subscription_gate_manifest$$$function__5__normalize_gate_entry+0xf7c>
100e85a08:     	ldr	x8, [x26, #0x8]
100e85a0c:     	ldr	x8, [x8, #0x30]
100e85a10:     	mov	x0, x26
100e85a14:     	blr	x8
100e85a18:     	cbz	x24, 0x100e85fb0 <_impl_backend$services$subscription_gate_manifest$$$function__5__normalize_gate_entry+0x1514>
100e85a1c:     	ldr	x2, [x27, #0x460]
100e85a20:     	mov	x0, x21
100e85a24:     	mov	x1, x24
100e85a28:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
100e85a2c:     	mov	x25, x0
100e85a30:     	ldr	x8, [x24]
100e85a34:     	subs	x8, x8, #0x1
100e85a38:     	str	x8, [x24]
100e85a3c:     	b.ne	0x100e85a50 <_impl_backend$services$subscription_gate_manifest$$$function__5__normalize_gate_entry+0xfb4>
100e85a40:     	ldr	x8, [x24, #0x8]
100e85a44:     	ldr	x8, [x8, #0x30]
100e85a48:     	mov	x0, x24
100e85a4c:     	blr	x8
100e85a50:     	cbz	x25, 0x100e85fb0 <_impl_backend$services$subscription_gate_manifest$$$function__5__normalize_gate_entry+0x1514>
100e85a54:     	mov	w8, #0x4c               ; =76
100e85a58:     	str	w8, [x22, #0x28]
100e85a5c:     	mov	x0, x21
100e85a60:     	mov	x1, x25
100e85a64:     	bl	0x102569fa0 <_CALL_FUNCTION_NO_ARGS>
100e85a68:     	mov	x26, x0
100e85a6c:     	ldr	x8, [x25]
100e85a70:     	subs	x8, x8, #0x1
100e85a74:     	str	x8, [x25]
100e85a78:     	b.ne	0x100e85a8c <_impl_backend$services$subscription_gate_manifest$$$function__5__normalize_gate_entry+0xff0>
100e85a7c:     	ldr	x8, [x25, #0x8]
100e85a80:     	ldr	x8, [x8, #0x30]
100e85a84:     	mov	x0, x25
100e85a88:     	blr	x8
100e85a8c:     	cbz	x26, 0x100e85fb0 <_impl_backend$services$subscription_gate_manifest$$$function__5__normalize_gate_entry+0x1514>
100e85a90:     	mov	x0, x26
100e85a94:     	bl	0x100e7fa98 <_CHECK_IF_TRUE>
100e85a98:     	cmp	w0, #0x1
100e85a9c:     	b.eq	0x100e85ad8 <_impl_backend$services$subscription_gate_manifest$$$function__5__normalize_gate_entry+0x103c>
100e85aa0:     	cmn	w0, #0x1
100e85aa4:     	b.eq	0x100e8591c <_impl_backend$services$subscription_gate_manifest$$$function__5__normalize_gate_entry+0xe80>
100e85aa8:     	ldr	x8, [x26]
100e85aac:     	subs	x8, x8, #0x1
100e85ab0:     	str	x8, [x26]
100e85ab4:     	b.ne	0x100e85ac8 <_impl_backend$services$subscription_gate_manifest$$$function__5__normalize_gate_entry+0x102c>
100e85ab8:     	ldr	x8, [x26, #0x8]
100e85abc:     	ldr	x8, [x8, #0x30]
100e85ac0:     	mov	x0, x26
100e85ac4:     	blr	x8
100e85ac8:     	ldr	x8, [x23]
100e85acc:     	add	x8, x8, #0x1
100e85ad0:     	str	x8, [x23]
100e85ad4:     	mov	x26, x23
100e85ad8:     	ldp	x1, x0, [sp, #0x20]
100e85adc:     	mov	x2, x26
100e85ae0:     	bl	0x102592904 <dyld_stub_binder+0x102592904>
100e85ae4:     	ldr	x8, [x26]
100e85ae8:     	subs	x8, x8, #0x1
100e85aec:     	str	x8, [x26]
100e85af0:     	b.ne	0x100e85b04 <_impl_backend$services$subscription_gate_manifest$$$function__5__normalize_gate_entry+0x1068>
100e85af4:     	ldr	x8, [x26, #0x8]
100e85af8:     	ldr	x8, [x8, #0x30]
100e85afc:     	mov	x0, x26
100e85b00:     	blr	x8
100e85b04:     	adrp	x8, 0x102625000 <__MergedGlobals.107+0x618>
100e85b08:     	ldr	x24, [x8, #0x588]
100e85b0c:     	bl	0x100e86160 <_module_var_accessor_backend$services$subscription_gate_manifest$_string_tuple>
100e85b10:     	cbz	x0, 0x100e860f0 <_impl_backend$services$subscription_gate_manifest$$$function__5__normalize_gate_entry+0x1654>
100e85b14:     	mov	x26, x0
100e85b18:     	adrp	x8, 0x1025d0000 <_Nuitka_Loader_Type+0x30>
100e85b1c:     	add	x8, x8, #0xf78
100e85b20:     	ldr	x2, [x8, #0x160]
100e85b24:     	mov	x0, x21
100e85b28:     	mov	x1, x20
100e85b2c:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
100e85b30:     	cbz	x0, 0x100e85fec <_impl_backend$services$subscription_gate_manifest$$$function__5__normalize_gate_entry+0x1550>
100e85b34:     	mov	x25, x0
100e85b38:     	mov	w8, #0x4d               ; =77
100e85b3c:     	str	w8, [x22, #0x28]
100e85b40:     	adrp	x8, 0x102625000 <__MergedGlobals.107+0x618>
100e85b44:     	ldr	x2, [x8, #0x590]
100e85b48:     	mov	x0, x21
100e85b4c:     	mov	x1, x25
100e85b50:     	bl	0x10257083c <_CALL_FUNCTION_WITH_POS_ARGS1>
100e85b54:     	mov	x27, x0
100e85b58:     	ldr	x8, [x25]
100e85b5c:     	subs	x8, x8, #0x1
100e85b60:     	str	x8, [x25]
100e85b64:     	b.ne	0x100e85b78 <_impl_backend$services$subscription_gate_manifest$$$function__5__normalize_gate_entry+0x10dc>
100e85b68:     	ldr	x8, [x25, #0x8]
100e85b6c:     	ldr	x8, [x8, #0x30]
100e85b70:     	mov	x0, x25
100e85b74:     	blr	x8
100e85b78:     	cbz	x27, 0x100e85fec <_impl_backend$services$subscription_gate_manifest$$$function__5__normalize_gate_entry+0x1550>
100e85b7c:     	mov	w8, #0x4d               ; =77
100e85b80:     	str	w8, [x22, #0x28]
100e85b84:     	mov	x0, x21
100e85b88:     	mov	x1, x26
100e85b8c:     	mov	x2, x27
100e85b90:     	bl	0x10256a528 <_CALL_FUNCTION_WITH_SINGLE_ARG>
100e85b94:     	mov	x26, x0
100e85b98:     	ldr	x8, [x27]
100e85b9c:     	subs	x8, x8, #0x1
100e85ba0:     	str	x8, [x27]
100e85ba4:     	b.ne	0x100e85bb8 <_impl_backend$services$subscription_gate_manifest$$$function__5__normalize_gate_entry+0x111c>
100e85ba8:     	ldr	x8, [x27, #0x8]
100e85bac:     	ldr	x8, [x8, #0x30]
100e85bb0:     	mov	x0, x27
100e85bb4:     	blr	x8
100e85bb8:     	cbz	x26, 0x100e85fec <_impl_backend$services$subscription_gate_manifest$$$function__5__normalize_gate_entry+0x1550>
100e85bbc:     	ldr	x0, [sp, #0x28]
100e85bc0:     	mov	x1, x24
100e85bc4:     	mov	x2, x26
100e85bc8:     	bl	0x102592904 <dyld_stub_binder+0x102592904>
100e85bcc:     	ldr	x8, [x26]
100e85bd0:     	subs	x8, x8, #0x1
100e85bd4:     	str	x8, [x26]
100e85bd8:     	b.ne	0x100e85bec <_impl_backend$services$subscription_gate_manifest$$$function__5__normalize_gate_entry+0x1150>
100e85bdc:     	ldr	x8, [x26, #0x8]
100e85be0:     	ldr	x8, [x8, #0x30]
100e85be4:     	mov	x0, x26
100e85be8:     	blr	x8
100e85bec:     	adrp	x8, 0x102625000 <__MergedGlobals.107+0x618>
100e85bf0:     	ldr	x24, [x8, #0x598]
100e85bf4:     	bl	0x100e86284 <_module_var_accessor_backend$services$subscription_gate_manifest$_legacy_alias_tuple>
100e85bf8:     	cbz	x0, 0x100e8610c <_impl_backend$services$subscription_gate_manifest$$$function__5__normalize_gate_entry+0x1670>
100e85bfc:     	mov	x26, x0
100e85c00:     	adrp	x8, 0x1025d0000 <_Nuitka_Loader_Type+0x30>
100e85c04:     	add	x8, x8, #0xf78
100e85c08:     	ldr	x2, [x8, #0x160]
100e85c0c:     	mov	x0, x21
100e85c10:     	mov	x1, x20
100e85c14:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
100e85c18:     	cbz	x0, 0x100e8600c <_impl_backend$services$subscription_gate_manifest$$$function__5__normalize_gate_entry+0x1570>
100e85c1c:     	mov	x25, x0
100e85c20:     	mov	w8, #0x4e               ; =78
100e85c24:     	str	w8, [x22, #0x28]
100e85c28:     	adrp	x8, 0x102625000 <__MergedGlobals.107+0x618>
100e85c2c:     	ldr	x2, [x8, #0x5a8]
100e85c30:     	mov	x0, x21
100e85c34:     	mov	x1, x25
100e85c38:     	bl	0x10257083c <_CALL_FUNCTION_WITH_POS_ARGS1>
100e85c3c:     	mov	x27, x0
100e85c40:     	ldr	x8, [x25]
100e85c44:     	subs	x8, x8, #0x1
100e85c48:     	str	x8, [x25]
100e85c4c:     	b.ne	0x100e85c60 <_impl_backend$services$subscription_gate_manifest$$$function__5__normalize_gate_entry+0x11c4>
100e85c50:     	ldr	x8, [x25, #0x8]
100e85c54:     	ldr	x8, [x8, #0x30]
100e85c58:     	mov	x0, x25
100e85c5c:     	blr	x8
100e85c60:     	cbz	x27, 0x100e8600c <_impl_backend$services$subscription_gate_manifest$$$function__5__normalize_gate_entry+0x1570>
100e85c64:     	mov	w8, #0x4e               ; =78
100e85c68:     	str	w8, [x22, #0x28]
100e85c6c:     	stp	x27, x19, [sp, #0x50]
100e85c70:     	add	x2, sp, #0x50
100e85c74:     	mov	x0, x21
100e85c78:     	mov	x1, x26
100e85c7c:     	bl	0x10256ac34 <_CALL_FUNCTION_WITH_ARGS2>
100e85c80:     	mov	x26, x0
100e85c84:     	ldr	x8, [x27]
100e85c88:     	subs	x8, x8, #0x1
100e85c8c:     	str	x8, [x27]
100e85c90:     	b.ne	0x100e85ca4 <_impl_backend$services$subscription_gate_manifest$$$function__5__normalize_gate_entry+0x1208>
100e85c94:     	ldr	x8, [x27, #0x8]
100e85c98:     	ldr	x8, [x8, #0x30]
100e85c9c:     	mov	x0, x27
100e85ca0:     	blr	x8
100e85ca4:     	cbz	x26, 0x100e8600c <_impl_backend$services$subscription_gate_manifest$$$function__5__normalize_gate_entry+0x1570>
100e85ca8:     	ldr	x0, [sp, #0x28]
100e85cac:     	mov	x1, x24
100e85cb0:     	mov	x2, x26
100e85cb4:     	bl	0x102592904 <dyld_stub_binder+0x102592904>
100e85cb8:     	ldr	x8, [x26]
100e85cbc:     	subs	x8, x8, #0x1
100e85cc0:     	str	x8, [x26]
100e85cc4:     	b.ne	0x100e85cd8 <_impl_backend$services$subscription_gate_manifest$$$function__5__normalize_gate_entry+0x123c>
100e85cc8:     	ldr	x8, [x26, #0x8]
100e85ccc:     	ldr	x8, [x8, #0x30]
100e85cd0:     	mov	x0, x26
100e85cd4:     	blr	x8
100e85cd8:     	adrp	x8, 0x102625000 <__MergedGlobals.107+0x618>
100e85cdc:     	ldr	x24, [x8, #0x5b0]
100e85ce0:     	bl	0x100e86160 <_module_var_accessor_backend$services$subscription_gate_manifest$_string_tuple>
100e85ce4:     	cbz	x0, 0x100e86128 <_impl_backend$services$subscription_gate_manifest$$$function__5__normalize_gate_entry+0x168c>
100e85ce8:     	mov	x26, x0
100e85cec:     	adrp	x8, 0x1025d0000 <_Nuitka_Loader_Type+0x30>
100e85cf0:     	add	x8, x8, #0xf78
100e85cf4:     	ldr	x2, [x8, #0x160]
100e85cf8:     	mov	x0, x21
100e85cfc:     	mov	x1, x20
100e85d00:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
100e85d04:     	cbz	x0, 0x100e86048 <_impl_backend$services$subscription_gate_manifest$$$function__5__normalize_gate_entry+0x15ac>
100e85d08:     	mov	x25, x0
100e85d0c:     	mov	w8, #0x4f               ; =79
100e85d10:     	str	w8, [x22, #0x28]
100e85d14:     	adrp	x8, 0x102625000 <__MergedGlobals.107+0x618>
100e85d18:     	ldr	x2, [x8, #0x5b8]
100e85d1c:     	mov	x0, x21
100e85d20:     	mov	x1, x25
100e85d24:     	bl	0x10257083c <_CALL_FUNCTION_WITH_POS_ARGS1>
100e85d28:     	mov	x27, x0
100e85d2c:     	ldr	x8, [x25]
100e85d30:     	subs	x8, x8, #0x1
100e85d34:     	str	x8, [x25]
100e85d38:     	b.ne	0x100e85d4c <_impl_backend$services$subscription_gate_manifest$$$function__5__normalize_gate_entry+0x12b0>
100e85d3c:     	ldr	x8, [x25, #0x8]
100e85d40:     	ldr	x8, [x8, #0x30]
100e85d44:     	mov	x0, x25
100e85d48:     	blr	x8
100e85d4c:     	cbz	x27, 0x100e86048 <_impl_backend$services$subscription_gate_manifest$$$function__5__normalize_gate_entry+0x15ac>
100e85d50:     	mov	w8, #0x4f               ; =79
100e85d54:     	str	w8, [x22, #0x28]
100e85d58:     	str	x27, [sp, #0x50]
100e85d5c:     	adrp	x8, 0x102625000 <__MergedGlobals.107+0x618>
100e85d60:     	add	x8, x8, #0x5c0
100e85d64:     	ldp	x9, x4, [x8]
100e85d68:     	add	x2, sp, #0x50
100e85d6c:     	add	x3, x9, #0x18
100e85d70:     	mov	x0, x21
100e85d74:     	mov	x1, x26
100e85d78:     	bl	0x10241b82c <_CALL_FUNCTION_WITH_ARGS1_KW_SPLIT>
100e85d7c:     	mov	x26, x0
100e85d80:     	ldr	x8, [x27]
100e85d84:     	subs	x8, x8, #0x1
100e85d88:     	str	x8, [x27]
100e85d8c:     	b.ne	0x100e85da0 <_impl_backend$services$subscription_gate_manifest$$$function__5__normalize_gate_entry+0x1304>
100e85d90:     	ldr	x8, [x27, #0x8]
100e85d94:     	ldr	x8, [x8, #0x30]
100e85d98:     	mov	x0, x27
100e85d9c:     	blr	x8
100e85da0:     	cbz	x26, 0x100e86048 <_impl_backend$services$subscription_gate_manifest$$$function__5__normalize_gate_entry+0x15ac>
100e85da4:     	ldr	x0, [sp, #0x28]
100e85da8:     	mov	x1, x24
100e85dac:     	mov	x2, x26
100e85db0:     	bl	0x102592904 <dyld_stub_binder+0x102592904>
100e85db4:     	ldr	x8, [x26]
100e85db8:     	subs	x8, x8, #0x1
100e85dbc:     	str	x8, [x26]
100e85dc0:     	b.ne	0x100e85dd4 <_impl_backend$services$subscription_gate_manifest$$$function__5__normalize_gate_entry+0x1338>
100e85dc4:     	ldr	x8, [x26, #0x8]
100e85dc8:     	ldr	x8, [x8, #0x30]
100e85dcc:     	mov	x0, x26
100e85dd0:     	blr	x8
100e85dd4:     	adrp	x8, 0x102625000 <__MergedGlobals.107+0x618>
100e85dd8:     	ldr	x24, [x8, #0x5d0]
100e85ddc:     	bl	0x100e86160 <_module_var_accessor_backend$services$subscription_gate_manifest$_string_tuple>
100e85de0:     	cbz	x0, 0x100e86144 <_impl_backend$services$subscription_gate_manifest$$$function__5__normalize_gate_entry+0x16a8>
100e85de4:     	mov	x26, x0
100e85de8:     	adrp	x8, 0x1025d0000 <_Nuitka_Loader_Type+0x30>
100e85dec:     	add	x8, x8, #0xf78
100e85df0:     	ldr	x2, [x8, #0x160]
100e85df4:     	mov	x0, x21
100e85df8:     	mov	x1, x20
100e85dfc:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
100e85e00:     	cbz	x0, 0x100e86068 <_impl_backend$services$subscription_gate_manifest$$$function__5__normalize_gate_entry+0x15cc>
100e85e04:     	mov	x25, x0
100e85e08:     	mov	w8, #0x50               ; =80
100e85e0c:     	str	w8, [x22, #0x28]
100e85e10:     	adrp	x8, 0x102625000 <__MergedGlobals.107+0x618>
100e85e14:     	ldr	x2, [x8, #0x5d8]
100e85e18:     	mov	x0, x21
100e85e1c:     	mov	x1, x25
100e85e20:     	bl	0x10257083c <_CALL_FUNCTION_WITH_POS_ARGS1>
100e85e24:     	mov	x27, x0
100e85e28:     	ldr	x8, [x25]
100e85e2c:     	subs	x8, x8, #0x1
100e85e30:     	str	x8, [x25]
100e85e34:     	b.ne	0x100e85e48 <_impl_backend$services$subscription_gate_manifest$$$function__5__normalize_gate_entry+0x13ac>
100e85e38:     	ldr	x8, [x25, #0x8]
100e85e3c:     	ldr	x8, [x8, #0x30]
100e85e40:     	mov	x0, x25
100e85e44:     	blr	x8
100e85e48:     	cbz	x27, 0x100e86068 <_impl_backend$services$subscription_gate_manifest$$$function__5__normalize_gate_entry+0x15cc>
100e85e4c:     	mov	w8, #0x50               ; =80
100e85e50:     	str	w8, [x22, #0x28]
100e85e54:     	mov	x0, x21
100e85e58:     	mov	x1, x26
100e85e5c:     	mov	x2, x27
100e85e60:     	bl	0x10256a528 <_CALL_FUNCTION_WITH_SINGLE_ARG>
100e85e64:     	mov	x26, x0
100e85e68:     	ldr	x8, [x27]
100e85e6c:     	subs	x8, x8, #0x1
100e85e70:     	str	x8, [x27]
100e85e74:     	b.ne	0x100e85e88 <_impl_backend$services$subscription_gate_manifest$$$function__5__normalize_gate_entry+0x13ec>
100e85e78:     	ldr	x8, [x27, #0x8]
100e85e7c:     	ldr	x8, [x8, #0x30]
100e85e80:     	mov	x0, x27
100e85e84:     	blr	x8
100e85e88:     	cbz	x26, 0x100e86068 <_impl_backend$services$subscription_gate_manifest$$$function__5__normalize_gate_entry+0x15cc>
100e85e8c:     	ldr	x0, [sp, #0x28]
100e85e90:     	mov	x1, x24
100e85e94:     	mov	x2, x26
100e85e98:     	bl	0x102592904 <dyld_stub_binder+0x102592904>
100e85e9c:     	ldr	x8, [x26]
100e85ea0:     	subs	x8, x8, #0x1
100e85ea4:     	str	x8, [x26]
100e85ea8:     	b.ne	0x100e85ebc <_impl_backend$services$subscription_gate_manifest$$$function__5__normalize_gate_entry+0x1420>
100e85eac:     	ldr	x8, [x26, #0x8]
100e85eb0:     	ldr	x8, [x8, #0x30]
100e85eb4:     	mov	x0, x26
100e85eb8:     	blr	x8
100e85ebc:     	adrp	x8, 0x102625000 <__MergedGlobals.107+0x618>
100e85ec0:     	ldr	x25, [x8, #0x5e0]
100e85ec4:     	adrp	x8, 0x1025d0000 <_Nuitka_Loader_Type+0x30>
100e85ec8:     	add	x8, x8, #0xf78
100e85ecc:     	ldr	x2, [x8, #0x160]
100e85ed0:     	mov	x0, x21
100e85ed4:     	mov	x1, x20
100e85ed8:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
100e85edc:     	cbz	x0, 0x100e86088 <_impl_backend$services$subscription_gate_manifest$$$function__5__normalize_gate_entry+0x15ec>
100e85ee0:     	mov	x27, x0
100e85ee4:     	mov	w8, #0x51               ; =81
100e85ee8:     	str	w8, [x22, #0x28]
100e85eec:     	adrp	x8, 0x102625000 <__MergedGlobals.107+0x618>
100e85ef0:     	ldr	x2, [x8, #0x5e8]
100e85ef4:     	mov	x0, x21
100e85ef8:     	mov	x1, x27
100e85efc:     	bl	0x10257083c <_CALL_FUNCTION_WITH_POS_ARGS1>
100e85f00:     	mov	x26, x0
100e85f04:     	ldr	x8, [x27]
100e85f08:     	subs	x8, x8, #0x1
100e85f0c:     	str	x8, [x27]
100e85f10:     	b.ne	0x100e85f24 <_impl_backend$services$subscription_gate_manifest$$$function__5__normalize_gate_entry+0x1488>
100e85f14:     	ldr	x8, [x27, #0x8]
100e85f18:     	ldr	x8, [x8, #0x30]
100e85f1c:     	mov	x0, x27
100e85f20:     	blr	x8
100e85f24:     	cbz	x26, 0x100e86088 <_impl_backend$services$subscription_gate_manifest$$$function__5__normalize_gate_entry+0x15ec>
100e85f28:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100e85f2c:     	ldr	x8, [x8, #0x380]
100e85f30:     	adrp	x9, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100e85f34:     	ldr	x9, [x9, #0x3a0]
100e85f38:     	cmp	x26, x9
100e85f3c:     	csel	x22, x9, x8, eq
100e85f40:     	ldr	x8, [x26]
100e85f44:     	subs	x8, x8, #0x1
100e85f48:     	str	x8, [x26]
100e85f4c:     	b.ne	0x100e85f60 <_impl_backend$services$subscription_gate_manifest$$$function__5__normalize_gate_entry+0x14c4>
100e85f50:     	ldr	x8, [x26, #0x8]
100e85f54:     	ldr	x8, [x8, #0x30]
100e85f58:     	mov	x0, x26
100e85f5c:     	blr	x8
100e85f60:     	ldr	x0, [sp, #0x28]
100e85f64:     	mov	x1, x25
100e85f68:     	mov	x2, x22
100e85f6c:     	bl	0x102592904 <dyld_stub_binder+0x102592904>
100e85f70:     	ldr	x0, [x21, #0x38]
100e85f74:     	bl	0x100e80718 <_popFrameStack>
100e85f78:     	ldr	x8, [x23]
100e85f7c:     	subs	x8, x8, #0x1
100e85f80:     	str	x8, [x23]
100e85f84:     	b.eq	0x100e860a8 <_impl_backend$services$subscription_gate_manifest$$$function__5__normalize_gate_entry+0x160c>
100e85f88:     	ldr	x8, [x20]
100e85f8c:     	subs	x8, x8, #0x1
100e85f90:     	str	x8, [x20]
100e85f94:     	b.eq	0x100e860c8 <_impl_backend$services$subscription_gate_manifest$$$function__5__normalize_gate_entry+0x162c>
100e85f98:     	ldr	x8, [x19]
100e85f9c:     	subs	x8, x8, #0x1
100e85fa0:     	str	x8, [x19]
100e85fa4:     	ldr	x0, [sp, #0x28]
100e85fa8:     	b.ne	0x100e851c4 <_impl_backend$services$subscription_gate_manifest$$$function__5__normalize_gate_entry+0x728>
100e85fac:     	b	0x100e851ac <_impl_backend$services$subscription_gate_manifest$$$function__5__normalize_gate_entry+0x710>
100e85fb0:     	ldr	q0, [x21, #0x60]
100e85fb4:     	str	q0, [sp, #0x30]
100e85fb8:     	ldr	x8, [x21, #0x70]
100e85fbc:     	str	x8, [sp, #0x40]
100e85fc0:     	stp	xzr, xzr, [x21, #0x68]
100e85fc4:     	str	xzr, [x21, #0x60]
100e85fc8:     	mov	w1, #0x4c               ; =76
100e85fcc:     	b	0x100e85968 <_impl_backend$services$subscription_gate_manifest$$$function__5__normalize_gate_entry+0xecc>
100e85fd0:     	ldr	x8, [x26, #0x8]
100e85fd4:     	ldr	x8, [x8, #0x30]
100e85fd8:     	mov	x0, x26
100e85fdc:     	blr	x8
100e85fe0:     	mov	w1, #0x4c               ; =76
100e85fe4:     	b	0x100e85968 <_impl_backend$services$subscription_gate_manifest$$$function__5__normalize_gate_entry+0xecc>
100e85fe8:     	bl	0x1025930f0 <dyld_stub_binder+0x1025930f0>
100e85fec:     	ldr	q0, [x21, #0x60]
100e85ff0:     	str	q0, [sp, #0x30]
100e85ff4:     	ldr	x8, [x21, #0x70]
100e85ff8:     	str	x8, [sp, #0x40]
100e85ffc:     	stp	xzr, xzr, [x21, #0x68]
100e86000:     	str	xzr, [x21, #0x60]
100e86004:     	mov	w1, #0x4d               ; =77
100e86008:     	b	0x100e85968 <_impl_backend$services$subscription_gate_manifest$$$function__5__normalize_gate_entry+0xecc>
100e8600c:     	ldr	q0, [x21, #0x60]
100e86010:     	str	q0, [sp, #0x30]
100e86014:     	ldr	x8, [x21, #0x70]
100e86018:     	str	x8, [sp, #0x40]
100e8601c:     	stp	xzr, xzr, [x21, #0x68]
100e86020:     	str	xzr, [x21, #0x60]
100e86024:     	mov	w1, #0x4e               ; =78
100e86028:     	b	0x100e85968 <_impl_backend$services$subscription_gate_manifest$$$function__5__normalize_gate_entry+0xecc>
100e8602c:     	adrp	x8, 0x102625000 <__MergedGlobals.107+0x618>
100e86030:     	ldr	x2, [x8, #0x568]
100e86034:     	add	x1, sp, #0x30
100e86038:     	mov	x0, x21
100e8603c:     	bl	0x10256ea78 <_RAISE_CURRENT_EXCEPTION_NAME_ERROR>
100e86040:     	mov	w1, #0x4b               ; =75
100e86044:     	b	0x100e85968 <_impl_backend$services$subscription_gate_manifest$$$function__5__normalize_gate_entry+0xecc>
100e86048:     	ldr	q0, [x21, #0x60]
100e8604c:     	str	q0, [sp, #0x30]
100e86050:     	ldr	x8, [x21, #0x70]
100e86054:     	str	x8, [sp, #0x40]
100e86058:     	stp	xzr, xzr, [x21, #0x68]
100e8605c:     	str	xzr, [x21, #0x60]
100e86060:     	mov	w1, #0x4f               ; =79
100e86064:     	b	0x100e85968 <_impl_backend$services$subscription_gate_manifest$$$function__5__normalize_gate_entry+0xecc>
100e86068:     	ldr	q0, [x21, #0x60]
100e8606c:     	str	q0, [sp, #0x30]
100e86070:     	ldr	x8, [x21, #0x70]
100e86074:     	str	x8, [sp, #0x40]
100e86078:     	stp	xzr, xzr, [x21, #0x68]
100e8607c:     	str	xzr, [x21, #0x60]
100e86080:     	mov	w1, #0x50               ; =80
100e86084:     	b	0x100e85968 <_impl_backend$services$subscription_gate_manifest$$$function__5__normalize_gate_entry+0xecc>
100e86088:     	ldr	q0, [x21, #0x60]
100e8608c:     	str	q0, [sp, #0x30]
100e86090:     	ldr	x8, [x21, #0x70]
100e86094:     	str	x8, [sp, #0x40]
100e86098:     	stp	xzr, xzr, [x21, #0x68]
100e8609c:     	str	xzr, [x21, #0x60]
100e860a0:     	mov	w1, #0x51               ; =81
100e860a4:     	b	0x100e85968 <_impl_backend$services$subscription_gate_manifest$$$function__5__normalize_gate_entry+0xecc>
100e860a8:     	ldr	x8, [x23, #0x8]
100e860ac:     	ldr	x8, [x8, #0x30]
100e860b0:     	mov	x0, x23
100e860b4:     	blr	x8
100e860b8:     	ldr	x8, [x20]
100e860bc:     	subs	x8, x8, #0x1
100e860c0:     	str	x8, [x20]
100e860c4:     	b.ne	0x100e85f98 <_impl_backend$services$subscription_gate_manifest$$$function__5__normalize_gate_entry+0x14fc>
100e860c8:     	ldr	x8, [x20, #0x8]
100e860cc:     	ldr	x8, [x8, #0x30]
100e860d0:     	mov	x0, x20
100e860d4:     	blr	x8
100e860d8:     	ldr	x8, [x19]
100e860dc:     	subs	x8, x8, #0x1
100e860e0:     	str	x8, [x19]
100e860e4:     	ldr	x0, [sp, #0x28]
100e860e8:     	b.ne	0x100e851c4 <_impl_backend$services$subscription_gate_manifest$$$function__5__normalize_gate_entry+0x728>
100e860ec:     	b	0x100e851ac <_impl_backend$services$subscription_gate_manifest$$$function__5__normalize_gate_entry+0x710>
100e860f0:     	adrp	x8, 0x102625000 <__MergedGlobals.107+0x618>
100e860f4:     	ldr	x2, [x8, #0x568]
100e860f8:     	add	x1, sp, #0x30
100e860fc:     	mov	x0, x21
100e86100:     	bl	0x10256ea78 <_RAISE_CURRENT_EXCEPTION_NAME_ERROR>
100e86104:     	mov	w1, #0x4d               ; =77
100e86108:     	b	0x100e85968 <_impl_backend$services$subscription_gate_manifest$$$function__5__normalize_gate_entry+0xecc>
100e8610c:     	adrp	x8, 0x102625000 <__MergedGlobals.107+0x618>
100e86110:     	ldr	x2, [x8, #0x5a0]
100e86114:     	add	x1, sp, #0x30
100e86118:     	mov	x0, x21
100e8611c:     	bl	0x10256ea78 <_RAISE_CURRENT_EXCEPTION_NAME_ERROR>
100e86120:     	mov	w1, #0x4e               ; =78
100e86124:     	b	0x100e85968 <_impl_backend$services$subscription_gate_manifest$$$function__5__normalize_gate_entry+0xecc>
100e86128:     	adrp	x8, 0x102625000 <__MergedGlobals.107+0x618>
100e8612c:     	ldr	x2, [x8, #0x568]
100e86130:     	add	x1, sp, #0x30
100e86134:     	mov	x0, x21
100e86138:     	bl	0x10256ea78 <_RAISE_CURRENT_EXCEPTION_NAME_ERROR>
100e8613c:     	mov	w1, #0x4f               ; =79
100e86140:     	b	0x100e85968 <_impl_backend$services$subscription_gate_manifest$$$function__5__normalize_gate_entry+0xecc>
100e86144:     	adrp	x8, 0x102625000 <__MergedGlobals.107+0x618>
100e86148:     	ldr	x2, [x8, #0x568]
100e8614c:     	add	x1, sp, #0x30
100e86150:     	mov	x0, x21
100e86154:     	bl	0x10256ea78 <_RAISE_CURRENT_EXCEPTION_NAME_ERROR>
100e86158:     	mov	w1, #0x50               ; =80
100e8615c:     	b	0x100e85968 <_impl_backend$services$subscription_gate_manifest$$$function__5__normalize_gate_entry+0xecc>

0000000100e863a8 <_impl_backend$services$subscription_gate_manifest$$$function__6__load_subscription_gate_manifests>:
100e863a8:     	sub	sp, sp, #0xb0
100e863ac:     	stp	x26, x25, [sp, #0x60]
100e863b0:     	stp	x24, x23, [sp, #0x70]
100e863b4:     	stp	x22, x21, [sp, #0x80]
100e863b8:     	stp	x20, x19, [sp, #0x90]
100e863bc:     	stp	x29, x30, [sp, #0xa0]
100e863c0:     	add	x29, sp, #0xa0
100e863c4:     	mov	x19, x0
100e863c8:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100e863cc:     	ldr	x8, [x8, #0x10]
100e863d0:     	ldr	x8, [x8]
100e863d4:     	stur	x8, [x29, #-0x48]
100e863d8:     	stp	xzr, xzr, [sp, #0x20]
100e863dc:     	str	xzr, [sp, #0x30]
100e863e0:     	adrp	x25, 0x102625000 <__MergedGlobals.107+0x618>
100e863e4:     	ldr	x20, [x25, #0x3a8]
100e863e8:     	cbz	x20, 0x100e86428 <_impl_backend$services$subscription_gate_manifest$$$function__6__load_subscription_gate_manifests+0x80>
100e863ec:     	ldr	x8, [x20]
100e863f0:     	cmp	x8, #0x2
100e863f4:     	b.lt	0x100e86404 <_impl_backend$services$subscription_gate_manifest$$$function__6__load_subscription_gate_manifests+0x5c>
100e863f8:     	sub	x8, x8, #0x1
100e863fc:     	str	x8, [x20]
100e86400:     	b	0x100e86428 <_impl_backend$services$subscription_gate_manifest$$$function__6__load_subscription_gate_manifests+0x80>
100e86404:     	ldr	x9, [x20, #0x10]
100e86408:     	cbz	x9, 0x100e86450 <_impl_backend$services$subscription_gate_manifest$$$function__6__load_subscription_gate_manifests+0xa8>
100e8640c:     	subs	x8, x8, #0x1
100e86410:     	str	x8, [x20]
100e86414:     	b.ne	0x100e86428 <_impl_backend$services$subscription_gate_manifest$$$function__6__load_subscription_gate_manifests+0x80>
100e86418:     	ldr	x8, [x20, #0x8]
100e8641c:     	ldr	x8, [x8, #0x30]
100e86420:     	mov	x0, x20
100e86424:     	blr	x8
100e86428:     	adrp	x21, 0x102625000 <__MergedGlobals.107+0x618>
100e8642c:     	add	x21, x21, #0x300
100e86430:     	ldr	x1, [x21]
100e86434:     	adrp	x8, 0x1025d1000 <_global_constants+0x88>
100e86438:     	ldr	x2, [x8, #0xe20]
100e8643c:     	mov	x0, x19
100e86440:     	mov	w3, #0x18               ; =24
100e86444:     	bl	0x102407d40 <_MAKE_FUNCTION_FRAME>
100e86448:     	mov	x20, x0
100e8644c:     	str	x0, [x21, #0xa8]
100e86450:     	ldr	x9, [x19, #0x38]
100e86454:     	add	x10, x20, #0x58
100e86458:     	ldr	x8, [x9, #0x8]
100e8645c:     	str	x8, [x20, #0x88]
100e86460:     	str	x10, [x9, #0x8]
100e86464:     	cbz	x8, 0x100e864b0 <_impl_backend$services$subscription_gate_manifest$$$function__6__load_subscription_gate_manifests+0x108>
100e86468:     	ldrb	w9, [x8, #0x45]
100e8646c:     	cmp	w9, #0x1
100e86470:     	b.eq	0x100e86490 <_impl_backend$services$subscription_gate_manifest$$$function__6__load_subscription_gate_manifests+0xe8>
100e86474:     	ldr	x9, [x8, #0x38]
100e86478:     	ldr	x10, [x8, #0x20]
100e8647c:     	ldrsw	x11, [x10, #0xa8]
100e86480:     	add	x10, x10, x11, lsl #1
100e86484:     	add	x10, x10, #0xb8
100e86488:     	cmp	x9, x10
100e8648c:     	b.lo	0x100e864b0 <_impl_backend$services$subscription_gate_manifest$$$function__6__load_subscription_gate_manifests+0x108>
100e86490:     	ldr	x9, [x20, #0x80]
100e86494:     	cbz	x9, 0x100e864b0 <_impl_backend$services$subscription_gate_manifest$$$function__6__load_subscription_gate_manifests+0x108>
100e86498:     	ldr	x8, [x8, #0x28]
100e8649c:     	str	x8, [x9, #0x10]
100e864a0:     	cbz	x8, 0x100e864b0 <_impl_backend$services$subscription_gate_manifest$$$function__6__load_subscription_gate_manifests+0x108>
100e864a4:     	ldr	x9, [x8]
100e864a8:     	add	x9, x9, #0x1
100e864ac:     	str	x9, [x8]
100e864b0:     	str	wzr, [x20, #0x40]
100e864b4:     	ldr	x8, [x20]
100e864b8:     	add	x8, x8, #0x1
100e864bc:     	str	x8, [x20]
100e864c0:     	bl	0x100e86b48 <_module_var_accessor_backend$services$subscription_gate_manifest$_load_subscription_gate_document>
100e864c4:     	cbz	x0, 0x100e86a38 <_impl_backend$services$subscription_gate_manifest$$$function__6__load_subscription_gate_manifests+0x690>
100e864c8:     	mov	x1, x0
100e864cc:     	mov	w8, #0x56               ; =86
100e864d0:     	str	w8, [x20, #0x28]
100e864d4:     	mov	x0, x19
100e864d8:     	bl	0x102569fa0 <_CALL_FUNCTION_NO_ARGS>
100e864dc:     	mov	x21, x0
100e864e0:     	cbz	x0, 0x100e86578 <_impl_backend$services$subscription_gate_manifest$$$function__6__load_subscription_gate_manifests+0x1d0>
100e864e4:     	adrp	x8, 0x1025d0000 <_Nuitka_Loader_Type+0x30>
100e864e8:     	add	x8, x8, #0xf78
100e864ec:     	ldr	x2, [x8, #0x160]
100e864f0:     	mov	x0, x19
100e864f4:     	mov	x1, x21
100e864f8:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
100e864fc:     	mov	x23, x0
100e86500:     	cbz	x0, 0x100e865a0 <_impl_backend$services$subscription_gate_manifest$$$function__6__load_subscription_gate_manifests+0x1f8>
100e86504:     	mov	w8, #0x57               ; =87
100e86508:     	str	w8, [x20, #0x28]
100e8650c:     	adrp	x8, 0x102625000 <__MergedGlobals.107+0x618>
100e86510:     	ldr	x2, [x8, #0x5f8]
100e86514:     	mov	x0, x19
100e86518:     	mov	x1, x23
100e8651c:     	bl	0x10257083c <_CALL_FUNCTION_WITH_POS_ARGS1>
100e86520:     	mov	x22, x0
100e86524:     	ldr	x8, [x23]
100e86528:     	subs	x8, x8, #0x1
100e8652c:     	str	x8, [x23]
100e86530:     	b.eq	0x100e865a8 <_impl_backend$services$subscription_gate_manifest$$$function__6__load_subscription_gate_manifests+0x200>
100e86534:     	cbz	x22, 0x100e865bc <_impl_backend$services$subscription_gate_manifest$$$function__6__load_subscription_gate_manifests+0x214>
100e86538:     	adrp	x1, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100e8653c:     	ldr	x1, [x1, #0x230]
100e86540:     	mov	x0, x22
100e86544:     	bl	0x102592cc4 <dyld_stub_binder+0x102592cc4>
100e86548:     	cbz	w0, 0x100e86868 <_impl_backend$services$subscription_gate_manifest$$$function__6__load_subscription_gate_manifests+0x4c0>
100e8654c:     	cmn	w0, #0x1
100e86550:     	b.ne	0x100e868a8 <_impl_backend$services$subscription_gate_manifest$$$function__6__load_subscription_gate_manifests+0x500>
100e86554:     	mov	x23, #0x0               ; =0
100e86558:     	ldr	q0, [x19, #0x60]
100e8655c:     	str	q0, [sp, #0x20]
100e86560:     	ldr	x8, [x19, #0x70]
100e86564:     	str	x8, [sp, #0x30]
100e86568:     	stp	xzr, xzr, [x19, #0x68]
100e8656c:     	str	xzr, [x19, #0x60]
100e86570:     	mov	w1, #0x58               ; =88
100e86574:     	b	0x100e865dc <_impl_backend$services$subscription_gate_manifest$$$function__6__load_subscription_gate_manifests+0x234>
100e86578:     	mov	x23, #0x0               ; =0
100e8657c:     	mov	x22, #0x0               ; =0
100e86580:     	ldr	q0, [x19, #0x60]
100e86584:     	str	q0, [sp, #0x20]
100e86588:     	ldr	x8, [x19, #0x70]
100e8658c:     	str	x8, [sp, #0x30]
100e86590:     	stp	xzr, xzr, [x19, #0x68]
100e86594:     	str	xzr, [x19, #0x60]
100e86598:     	mov	w1, #0x56               ; =86
100e8659c:     	b	0x100e865dc <_impl_backend$services$subscription_gate_manifest$$$function__6__load_subscription_gate_manifests+0x234>
100e865a0:     	mov	x22, #0x0               ; =0
100e865a4:     	b	0x100e865c0 <_impl_backend$services$subscription_gate_manifest$$$function__6__load_subscription_gate_manifests+0x218>
100e865a8:     	ldr	x8, [x23, #0x8]
100e865ac:     	ldr	x8, [x8, #0x30]
100e865b0:     	mov	x0, x23
100e865b4:     	blr	x8
100e865b8:     	cbnz	x22, 0x100e86538 <_impl_backend$services$subscription_gate_manifest$$$function__6__load_subscription_gate_manifests+0x190>
100e865bc:     	mov	x23, #0x0               ; =0
100e865c0:     	ldr	q0, [x19, #0x60]
100e865c4:     	str	q0, [sp, #0x20]
100e865c8:     	ldr	x8, [x19, #0x70]
100e865cc:     	str	x8, [sp, #0x30]
100e865d0:     	stp	xzr, xzr, [x19, #0x68]
100e865d4:     	str	xzr, [x19, #0x60]
100e865d8:     	mov	w1, #0x57               ; =87
100e865dc:     	ldr	x24, [sp, #0x30]
100e865e0:     	cbz	x24, 0x100e86614 <_impl_backend$services$subscription_gate_manifest$$$function__6__load_subscription_gate_manifests+0x26c>
100e865e4:     	ldr	x8, [x24, #0x18]
100e865e8:     	cmp	x8, x20
100e865ec:     	b.eq	0x100e86650 <_impl_backend$services$subscription_gate_manifest$$$function__6__load_subscription_gate_manifests+0x2a8>
100e865f0:     	mov	x0, x20
100e865f4:     	bl	0x102443930 <_MAKE_TRACEBACK>
100e865f8:     	str	x24, [x0, #0x10]
100e865fc:     	ldr	x8, [x24]
100e86600:     	add	x8, x8, #0x1
100e86604:     	str	x8, [x24]
100e86608:     	ldr	x8, [sp, #0x30]
100e8660c:     	cbnz	x8, 0x100e86624 <_impl_backend$services$subscription_gate_manifest$$$function__6__load_subscription_gate_manifests+0x27c>
100e86610:     	b	0x100e8664c <_impl_backend$services$subscription_gate_manifest$$$function__6__load_subscription_gate_manifests+0x2a4>
100e86614:     	mov	x0, x20
100e86618:     	bl	0x102443930 <_MAKE_TRACEBACK>
100e8661c:     	ldr	x8, [sp, #0x30]
100e86620:     	cbz	x8, 0x100e8664c <_impl_backend$services$subscription_gate_manifest$$$function__6__load_subscription_gate_manifests+0x2a4>
100e86624:     	ldr	x9, [x8]
100e86628:     	subs	x9, x9, #0x1
100e8662c:     	str	x9, [x8]
100e86630:     	b.ne	0x100e8664c <_impl_backend$services$subscription_gate_manifest$$$function__6__load_subscription_gate_manifests+0x2a4>
100e86634:     	ldr	x9, [x8, #0x8]
100e86638:     	ldr	x9, [x9, #0x30]
100e8663c:     	mov	x24, x0
100e86640:     	mov	x0, x8
100e86644:     	blr	x9
100e86648:     	mov	x0, x24
100e8664c:     	str	x0, [sp, #0x30]
100e86650:     	stp	x22, x23, [sp, #0x8]
100e86654:     	str	x21, [sp]
100e86658:     	adrp	x1, 0x102599000 <dyld_stub_binder+0x102599000>
100e8665c:     	add	x1, x1, #0x97d
100e86660:     	mov	x0, x20
100e86664:     	bl	0x102408294 <_Nuitka_Frame_AttachLocals>
100e86668:     	ldr	x0, [x25, #0x3a8]
100e8666c:     	cmp	x20, x0
100e86670:     	b.ne	0x100e86694 <_impl_backend$services$subscription_gate_manifest$$$function__6__load_subscription_gate_manifests+0x2ec>
100e86674:     	ldr	x8, [x0]
100e86678:     	subs	x8, x8, #0x1
100e8667c:     	str	x8, [x0]
100e86680:     	b.ne	0x100e86690 <_impl_backend$services$subscription_gate_manifest$$$function__6__load_subscription_gate_manifests+0x2e8>
100e86684:     	ldr	x8, [x0, #0x8]
100e86688:     	ldr	x8, [x8, #0x30]
100e8668c:     	blr	x8
100e86690:     	str	xzr, [x25, #0x3a8]
100e86694:     	ldr	x8, [x19, #0x38]
100e86698:     	ldr	x9, [x8, #0x8]
100e8669c:     	ldp	x20, x9, [x9, #0x28]
100e866a0:     	str	x9, [x8, #0x8]
100e866a4:     	mov	w8, #-0x1               ; =-1
100e866a8:     	str	w8, [x20, #0x40]
100e866ac:     	ldr	x0, [x20, #0x10]
100e866b0:     	cbz	x0, 0x100e866c8 <_impl_backend$services$subscription_gate_manifest$$$function__6__load_subscription_gate_manifests+0x320>
100e866b4:     	str	xzr, [x20, #0x10]
100e866b8:     	ldr	x8, [x0]
100e866bc:     	subs	x8, x8, #0x1
100e866c0:     	str	x8, [x0]
100e866c4:     	b.eq	0x100e867fc <_impl_backend$services$subscription_gate_manifest$$$function__6__load_subscription_gate_manifests+0x454>
100e866c8:     	ldr	x8, [x20]
100e866cc:     	subs	x8, x8, #0x1
100e866d0:     	str	x8, [x20]
100e866d4:     	b.ne	0x100e866e8 <_impl_backend$services$subscription_gate_manifest$$$function__6__load_subscription_gate_manifests+0x340>
100e866d8:     	ldr	x8, [x20, #0x8]
100e866dc:     	ldr	x8, [x8, #0x30]
100e866e0:     	mov	x0, x20
100e866e4:     	blr	x8
100e866e8:     	str	xzr, [x20, #0x88]
100e866ec:     	ldr	q0, [sp, #0x20]
100e866f0:     	str	q0, [sp, #0x40]
100e866f4:     	ldr	x8, [sp, #0x30]
100e866f8:     	str	x8, [sp, #0x50]
100e866fc:     	stp	xzr, xzr, [sp, #0x20]
100e86700:     	str	xzr, [sp, #0x30]
100e86704:     	cbz	x21, 0x100e86728 <_impl_backend$services$subscription_gate_manifest$$$function__6__load_subscription_gate_manifests+0x380>
100e86708:     	ldr	x8, [x21]
100e8670c:     	subs	x8, x8, #0x1
100e86710:     	str	x8, [x21]
100e86714:     	b.ne	0x100e86728 <_impl_backend$services$subscription_gate_manifest$$$function__6__load_subscription_gate_manifests+0x380>
100e86718:     	ldr	x8, [x21, #0x8]
100e8671c:     	ldr	x8, [x8, #0x30]
100e86720:     	mov	x0, x21
100e86724:     	blr	x8
100e86728:     	cbz	x22, 0x100e8674c <_impl_backend$services$subscription_gate_manifest$$$function__6__load_subscription_gate_manifests+0x3a4>
100e8672c:     	ldr	x8, [x22]
100e86730:     	subs	x8, x8, #0x1
100e86734:     	str	x8, [x22]
100e86738:     	b.ne	0x100e8674c <_impl_backend$services$subscription_gate_manifest$$$function__6__load_subscription_gate_manifests+0x3a4>
100e8673c:     	ldr	x8, [x22, #0x8]
100e86740:     	ldr	x8, [x8, #0x30]
100e86744:     	mov	x0, x22
100e86748:     	blr	x8
100e8674c:     	cbz	x23, 0x100e86770 <_impl_backend$services$subscription_gate_manifest$$$function__6__load_subscription_gate_manifests+0x3c8>
100e86750:     	ldr	x8, [x23]
100e86754:     	subs	x8, x8, #0x1
100e86758:     	str	x8, [x23]
100e8675c:     	b.ne	0x100e86770 <_impl_backend$services$subscription_gate_manifest$$$function__6__load_subscription_gate_manifests+0x3c8>
100e86760:     	ldr	x8, [x23, #0x8]
100e86764:     	ldr	x8, [x8, #0x30]
100e86768:     	mov	x0, x23
100e8676c:     	blr	x8
100e86770:     	ldr	q0, [sp, #0x40]
100e86774:     	str	q0, [sp, #0x20]
100e86778:     	ldr	x8, [sp, #0x50]
100e8677c:     	str	x8, [sp, #0x30]
100e86780:     	ldp	x0, x20, [x19, #0x60]
100e86784:     	ldr	x23, [x19, #0x70]
100e86788:     	ldr	q0, [sp, #0x20]
100e8678c:     	str	q0, [x19, #0x60]
100e86790:     	str	x8, [x19, #0x70]
100e86794:     	cbz	x0, 0x100e867b4 <_impl_backend$services$subscription_gate_manifest$$$function__6__load_subscription_gate_manifests+0x40c>
100e86798:     	ldr	x8, [x0]
100e8679c:     	subs	x8, x8, #0x1
100e867a0:     	str	x8, [x0]
100e867a4:     	b.ne	0x100e867b4 <_impl_backend$services$subscription_gate_manifest$$$function__6__load_subscription_gate_manifests+0x40c>
100e867a8:     	ldr	x8, [x0, #0x8]
100e867ac:     	ldr	x8, [x8, #0x30]
100e867b0:     	blr	x8
100e867b4:     	cbz	x20, 0x100e867c8 <_impl_backend$services$subscription_gate_manifest$$$function__6__load_subscription_gate_manifests+0x420>
100e867b8:     	ldr	x8, [x20]
100e867bc:     	subs	x8, x8, #0x1
100e867c0:     	str	x8, [x20]
100e867c4:     	b.eq	0x100e8681c <_impl_backend$services$subscription_gate_manifest$$$function__6__load_subscription_gate_manifests+0x474>
100e867c8:     	cbz	x23, 0x100e86830 <_impl_backend$services$subscription_gate_manifest$$$function__6__load_subscription_gate_manifests+0x488>
100e867cc:     	mov	x19, #0x0               ; =0
100e867d0:     	mov	x0, #0x0                ; =0
100e867d4:     	ldr	x8, [x23]
100e867d8:     	subs	x8, x8, #0x1
100e867dc:     	str	x8, [x23]
100e867e0:     	b.ne	0x100e86834 <_impl_backend$services$subscription_gate_manifest$$$function__6__load_subscription_gate_manifests+0x48c>
100e867e4:     	ldr	x8, [x23, #0x8]
100e867e8:     	ldr	x8, [x8, #0x30]
100e867ec:     	mov	x0, x23
100e867f0:     	blr	x8
100e867f4:     	mov	x0, x19
100e867f8:     	b	0x100e86834 <_impl_backend$services$subscription_gate_manifest$$$function__6__load_subscription_gate_manifests+0x48c>
100e867fc:     	ldr	x8, [x0, #0x8]
100e86800:     	ldr	x8, [x8, #0x30]
100e86804:     	blr	x8
100e86808:     	ldr	x8, [x20]
100e8680c:     	subs	x8, x8, #0x1
100e86810:     	str	x8, [x20]
100e86814:     	b.ne	0x100e866e8 <_impl_backend$services$subscription_gate_manifest$$$function__6__load_subscription_gate_manifests+0x340>
100e86818:     	b	0x100e866d8 <_impl_backend$services$subscription_gate_manifest$$$function__6__load_subscription_gate_manifests+0x330>
100e8681c:     	ldr	x8, [x20, #0x8]
100e86820:     	ldr	x8, [x8, #0x30]
100e86824:     	mov	x0, x20
100e86828:     	blr	x8
100e8682c:     	cbnz	x23, 0x100e867cc <_impl_backend$services$subscription_gate_manifest$$$function__6__load_subscription_gate_manifests+0x424>
100e86830:     	mov	x0, #0x0                ; =0
100e86834:     	ldur	x8, [x29, #-0x48]
100e86838:     	adrp	x9, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100e8683c:     	ldr	x9, [x9, #0x10]
100e86840:     	ldr	x9, [x9]
100e86844:     	cmp	x9, x8
100e86848:     	b.ne	0x100e86b44 <_impl_backend$services$subscription_gate_manifest$$$function__6__load_subscription_gate_manifests+0x79c>
100e8684c:     	ldp	x29, x30, [sp, #0xa0]
100e86850:     	ldp	x20, x19, [sp, #0x90]
100e86854:     	ldp	x22, x21, [sp, #0x80]
100e86858:     	ldp	x24, x23, [sp, #0x70]
100e8685c:     	ldp	x26, x25, [sp, #0x60]
100e86860:     	add	sp, sp, #0xb0
100e86864:     	ret
100e86868:     	adrp	x8, 0x102625000 <__MergedGlobals.107+0x618>
100e8686c:     	ldr	x2, [x8, #0x600]
100e86870:     	mov	w8, #0x59               ; =89
100e86874:     	str	w8, [x20, #0x28]
100e86878:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100e8687c:     	ldr	x8, [x8, #0x1e8]
100e86880:     	ldr	x1, [x8]
100e86884:     	mov	x0, x19
100e86888:     	bl	0x10256a528 <_CALL_FUNCTION_WITH_SINGLE_ARG>
100e8688c:     	str	x0, [sp, #0x20]
100e86890:     	add	x1, sp, #0x20
100e86894:     	mov	x0, x19
100e86898:     	bl	0x102413e7c <_RAISE_EXCEPTION_WITH_TYPE>
100e8689c:     	mov	w1, #0x59               ; =89
100e868a0:     	mov	x23, #0x0               ; =0
100e868a4:     	b	0x100e865dc <_impl_backend$services$subscription_gate_manifest$$$function__6__load_subscription_gate_manifests+0x234>
100e868a8:     	mov	w8, #0x5c               ; =92
100e868ac:     	str	w8, [x20, #0x28]
100e868b0:     	str	x22, [sp, #0x40]
100e868b4:     	adrp	x8, 0x102625000 <__MergedGlobals.107+0x618>
100e868b8:     	add	x8, x8, #0x480
100e868bc:     	ldp	x9, x4, [x8]
100e868c0:     	adrp	x1, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100e868c4:     	ldr	x1, [x1, #0xa8]
100e868c8:     	add	x2, sp, #0x40
100e868cc:     	add	x3, x9, #0x18
100e868d0:     	mov	x0, x19
100e868d4:     	bl	0x10241b82c <_CALL_FUNCTION_WITH_ARGS1_KW_SPLIT>
100e868d8:     	cbnz	x0, 0x100e86900 <_impl_backend$services$subscription_gate_manifest$$$function__6__load_subscription_gate_manifests+0x558>
100e868dc:     	mov	x23, #0x0               ; =0
100e868e0:     	ldr	q0, [x19, #0x60]
100e868e4:     	str	q0, [sp, #0x20]
100e868e8:     	ldr	x8, [x19, #0x70]
100e868ec:     	str	x8, [sp, #0x30]
100e868f0:     	stp	xzr, xzr, [x19, #0x68]
100e868f4:     	str	xzr, [x19, #0x60]
100e868f8:     	mov	w1, #0x5c               ; =92
100e868fc:     	b	0x100e865dc <_impl_backend$services$subscription_gate_manifest$$$function__6__load_subscription_gate_manifests+0x234>
100e86900:     	mov	x24, x0
100e86904:     	bl	0x1024c43b8 <_MAKE_ITERATOR>
100e86908:     	mov	x23, x0
100e8690c:     	ldr	x8, [x24]
100e86910:     	subs	x8, x8, #0x1
100e86914:     	str	x8, [x24]
100e86918:     	b.ne	0x100e8692c <_impl_backend$services$subscription_gate_manifest$$$function__6__load_subscription_gate_manifests+0x584>
100e8691c:     	ldr	x8, [x24, #0x8]
100e86920:     	ldr	x8, [x8, #0x30]
100e86924:     	mov	x0, x24
100e86928:     	blr	x8
100e8692c:     	cbz	x23, 0x100e86a18 <_impl_backend$services$subscription_gate_manifest$$$function__6__load_subscription_gate_manifests+0x670>
100e86930:     	mov	x0, x23
100e86934:     	bl	0x1024089e8 <_Nuitka_Cell_New0>
100e86938:     	str	x0, [sp, #0x40]
100e8693c:     	adrp	x8, 0x1025d1000 <_global_constants+0x88>
100e86940:     	ldr	x1, [x8, #0xe20]
100e86944:     	adrp	x8, 0x102625000 <__MergedGlobals.107+0x618>
100e86948:     	add	x8, x8, #0x2b8
100e8694c:     	ldr	x2, [x8, #0x360]
100e86950:     	ldr	x3, [x8, #0x368]
100e86954:     	ldr	x4, [x8]
100e86958:     	adrp	x0, 0x100e86000 <_impl_backend$services$subscription_gate_manifest$$$function__5__normalize_gate_entry+0x1564>
100e8695c:     	add	x0, x0, #0xc6c
100e86960:     	add	x5, sp, #0x40
100e86964:     	mov	w6, #0x1                ; =1
100e86968:     	mov	w7, #0x4d8              ; =1240
100e8696c:     	bl	0x102405f44 <_Nuitka_Generator_New>
100e86970:     	mov	x24, x0
100e86974:     	ldr	x8, [x23]
100e86978:     	subs	x8, x8, #0x1
100e8697c:     	str	x8, [x23]
100e86980:     	b.ne	0x100e86994 <_impl_backend$services$subscription_gate_manifest$$$function__6__load_subscription_gate_manifests+0x5ec>
100e86984:     	ldr	x8, [x23, #0x8]
100e86988:     	ldr	x8, [x8, #0x30]
100e8698c:     	mov	x0, x23
100e86990:     	blr	x8
100e86994:     	mov	x0, x24
100e86998:     	bl	0x102592d84 <dyld_stub_binder+0x102592d84>
100e8699c:     	mov	x23, x0
100e869a0:     	ldr	x8, [x24]
100e869a4:     	subs	x8, x8, #0x1
100e869a8:     	str	x8, [x24]
100e869ac:     	b.ne	0x100e869c0 <_impl_backend$services$subscription_gate_manifest$$$function__6__load_subscription_gate_manifests+0x618>
100e869b0:     	ldr	x8, [x24, #0x8]
100e869b4:     	ldr	x8, [x8, #0x30]
100e869b8:     	mov	x0, x24
100e869bc:     	blr	x8
100e869c0:     	cbz	x23, 0x100e86a18 <_impl_backend$services$subscription_gate_manifest$$$function__6__load_subscription_gate_manifests+0x670>
100e869c4:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100e869c8:     	ldr	x8, [x8, #0x3a0]
100e869cc:     	cmp	x23, x8
100e869d0:     	b.eq	0x100e86a98 <_impl_backend$services$subscription_gate_manifest$$$function__6__load_subscription_gate_manifests+0x6f0>
100e869d4:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100e869d8:     	ldr	x8, [x8, #0x380]
100e869dc:     	cmp	x23, x8
100e869e0:     	b.eq	0x100e86b08 <_impl_backend$services$subscription_gate_manifest$$$function__6__load_subscription_gate_manifests+0x760>
100e869e4:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100e869e8:     	ldr	x8, [x8, #0x388]
100e869ec:     	cmp	x23, x8
100e869f0:     	b.eq	0x100e86b08 <_impl_backend$services$subscription_gate_manifest$$$function__6__load_subscription_gate_manifests+0x760>
100e869f4:     	ldr	x8, [x23, #0x8]
100e869f8:     	ldr	x9, [x8, #0x60]
100e869fc:     	cbz	x9, 0x100e86a60 <_impl_backend$services$subscription_gate_manifest$$$function__6__load_subscription_gate_manifests+0x6b8>
100e86a00:     	ldr	x9, [x9, #0x48]
100e86a04:     	cbz	x9, 0x100e86a60 <_impl_backend$services$subscription_gate_manifest$$$function__6__load_subscription_gate_manifests+0x6b8>
100e86a08:     	mov	x0, x23
100e86a0c:     	blr	x9
100e86a10:     	sxtw	x0, w0
100e86a14:     	b	0x100e86a94 <_impl_backend$services$subscription_gate_manifest$$$function__6__load_subscription_gate_manifests+0x6ec>
100e86a18:     	ldr	q0, [x19, #0x60]
100e86a1c:     	str	q0, [sp, #0x20]
100e86a20:     	ldr	x8, [x19, #0x70]
100e86a24:     	str	x8, [sp, #0x30]
100e86a28:     	stp	xzr, xzr, [x19, #0x68]
100e86a2c:     	str	xzr, [x19, #0x60]
100e86a30:     	mov	w1, #0x5a               ; =90
100e86a34:     	b	0x100e865dc <_impl_backend$services$subscription_gate_manifest$$$function__6__load_subscription_gate_manifests+0x234>
100e86a38:     	adrp	x8, 0x102625000 <__MergedGlobals.107+0x618>
100e86a3c:     	ldr	x2, [x8, #0x5f0]
100e86a40:     	add	x1, sp, #0x20
100e86a44:     	mov	x0, x19
100e86a48:     	bl	0x10256ea78 <_RAISE_CURRENT_EXCEPTION_NAME_ERROR>
100e86a4c:     	mov	x21, #0x0               ; =0
100e86a50:     	mov	x23, #0x0               ; =0
100e86a54:     	mov	x22, #0x0               ; =0
100e86a58:     	mov	w1, #0x56               ; =86
100e86a5c:     	b	0x100e865dc <_impl_backend$services$subscription_gate_manifest$$$function__6__load_subscription_gate_manifests+0x234>
100e86a60:     	ldr	x9, [x8, #0x70]
100e86a64:     	cbz	x9, 0x100e86a7c <_impl_backend$services$subscription_gate_manifest$$$function__6__load_subscription_gate_manifests+0x6d4>
100e86a68:     	ldr	x9, [x9]
100e86a6c:     	cbz	x9, 0x100e86a7c <_impl_backend$services$subscription_gate_manifest$$$function__6__load_subscription_gate_manifests+0x6d4>
100e86a70:     	mov	x0, x23
100e86a74:     	blr	x9
100e86a78:     	b	0x100e86a94 <_impl_backend$services$subscription_gate_manifest$$$function__6__load_subscription_gate_manifests+0x6ec>
100e86a7c:     	ldr	x8, [x8, #0x68]
100e86a80:     	cbz	x8, 0x100e86a98 <_impl_backend$services$subscription_gate_manifest$$$function__6__load_subscription_gate_manifests+0x6f0>
100e86a84:     	ldr	x8, [x8]
100e86a88:     	cbz	x8, 0x100e86a98 <_impl_backend$services$subscription_gate_manifest$$$function__6__load_subscription_gate_manifests+0x6f0>
100e86a8c:     	mov	x0, x23
100e86a90:     	blr	x8
100e86a94:     	cbz	x0, 0x100e86b08 <_impl_backend$services$subscription_gate_manifest$$$function__6__load_subscription_gate_manifests+0x760>
100e86a98:     	ldr	x0, [x19, #0x38]
100e86a9c:     	bl	0x100e80718 <_popFrameStack>
100e86aa0:     	ldr	x8, [x23]
100e86aa4:     	add	x8, x8, #0x1
100e86aa8:     	str	x8, [x23]
100e86aac:     	ldr	x8, [x21]
100e86ab0:     	subs	x8, x8, #0x1
100e86ab4:     	str	x8, [x21]
100e86ab8:     	b.ne	0x100e86acc <_impl_backend$services$subscription_gate_manifest$$$function__6__load_subscription_gate_manifests+0x724>
100e86abc:     	ldr	x8, [x21, #0x8]
100e86ac0:     	ldr	x8, [x8, #0x30]
100e86ac4:     	mov	x0, x21
100e86ac8:     	blr	x8
100e86acc:     	ldr	x8, [x22]
100e86ad0:     	subs	x8, x8, #0x1
100e86ad4:     	str	x8, [x22]
100e86ad8:     	b.ne	0x100e86aec <_impl_backend$services$subscription_gate_manifest$$$function__6__load_subscription_gate_manifests+0x744>
100e86adc:     	ldr	x8, [x22, #0x8]
100e86ae0:     	ldr	x8, [x8, #0x30]
100e86ae4:     	mov	x0, x22
100e86ae8:     	blr	x8
100e86aec:     	ldr	x8, [x23]
100e86af0:     	mov	x19, x23
100e86af4:     	mov	x0, x23
100e86af8:     	subs	x8, x8, #0x1
100e86afc:     	str	x8, [x23]
100e86b00:     	b.ne	0x100e86834 <_impl_backend$services$subscription_gate_manifest$$$function__6__load_subscription_gate_manifests+0x48c>
100e86b04:     	b	0x100e867e4 <_impl_backend$services$subscription_gate_manifest$$$function__6__load_subscription_gate_manifests+0x43c>
100e86b08:     	adrp	x8, 0x102625000 <__MergedGlobals.107+0x618>
100e86b0c:     	ldr	x2, [x8, #0x608]
100e86b10:     	mov	w8, #0x5f               ; =95
100e86b14:     	str	w8, [x20, #0x28]
100e86b18:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100e86b1c:     	ldr	x8, [x8, #0x1e8]
100e86b20:     	ldr	x1, [x8]
100e86b24:     	mov	x0, x19
100e86b28:     	bl	0x10256a528 <_CALL_FUNCTION_WITH_SINGLE_ARG>
100e86b2c:     	str	x0, [sp, #0x20]
100e86b30:     	add	x1, sp, #0x20
100e86b34:     	mov	x0, x19
100e86b38:     	bl	0x102413e7c <_RAISE_EXCEPTION_WITH_TYPE>
100e86b3c:     	mov	w1, #0x5f               ; =95
100e86b40:     	b	0x100e865dc <_impl_backend$services$subscription_gate_manifest$$$function__6__load_subscription_gate_manifests+0x234>
100e86b44:     	bl	0x1025930f0 <dyld_stub_binder+0x1025930f0>

0000000100e87920 <_impl_backend$services$subscription_gate_manifest$$$function__7__load_canonical_excludes>:
100e87920:     	sub	sp, sp, #0xa0
100e87924:     	stp	x26, x25, [sp, #0x50]
100e87928:     	stp	x24, x23, [sp, #0x60]
100e8792c:     	stp	x22, x21, [sp, #0x70]
100e87930:     	stp	x20, x19, [sp, #0x80]
100e87934:     	stp	x29, x30, [sp, #0x90]
100e87938:     	add	x29, sp, #0x90
100e8793c:     	mov	x19, x0
100e87940:     	stp	xzr, xzr, [sp, #0x30]
100e87944:     	str	xzr, [sp, #0x40]
100e87948:     	adrp	x25, 0x102625000 <__MergedGlobals.107+0x618>
100e8794c:     	ldr	x21, [x25, #0x3c8]
100e87950:     	cbz	x21, 0x100e87990 <_impl_backend$services$subscription_gate_manifest$$$function__7__load_canonical_excludes+0x70>
100e87954:     	ldr	x8, [x21]
100e87958:     	cmp	x8, #0x2
100e8795c:     	b.lt	0x100e8796c <_impl_backend$services$subscription_gate_manifest$$$function__7__load_canonical_excludes+0x4c>
100e87960:     	sub	x8, x8, #0x1
100e87964:     	str	x8, [x21]
100e87968:     	b	0x100e87990 <_impl_backend$services$subscription_gate_manifest$$$function__7__load_canonical_excludes+0x70>
100e8796c:     	ldr	x9, [x21, #0x10]
100e87970:     	cbz	x9, 0x100e879b8 <_impl_backend$services$subscription_gate_manifest$$$function__7__load_canonical_excludes+0x98>
100e87974:     	subs	x8, x8, #0x1
100e87978:     	str	x8, [x21]
100e8797c:     	b.ne	0x100e87990 <_impl_backend$services$subscription_gate_manifest$$$function__7__load_canonical_excludes+0x70>
100e87980:     	ldr	x8, [x21, #0x8]
100e87984:     	ldr	x8, [x8, #0x30]
100e87988:     	mov	x0, x21
100e8798c:     	blr	x8
100e87990:     	adrp	x20, 0x102625000 <__MergedGlobals.107+0x618>
100e87994:     	add	x20, x20, #0x2f0
100e87998:     	ldr	x1, [x20]
100e8799c:     	adrp	x8, 0x1025d1000 <_global_constants+0x88>
100e879a0:     	ldr	x2, [x8, #0xe20]
100e879a4:     	mov	x0, x19
100e879a8:     	mov	w3, #0x8                ; =8
100e879ac:     	bl	0x102407d40 <_MAKE_FUNCTION_FRAME>
100e879b0:     	mov	x21, x0
100e879b4:     	str	x0, [x20, #0xd8]
100e879b8:     	ldr	x9, [x19, #0x38]
100e879bc:     	add	x10, x21, #0x58
100e879c0:     	ldr	x8, [x9, #0x8]
100e879c4:     	str	x8, [x21, #0x88]
100e879c8:     	str	x10, [x9, #0x8]
100e879cc:     	cbz	x8, 0x100e87a18 <_impl_backend$services$subscription_gate_manifest$$$function__7__load_canonical_excludes+0xf8>
100e879d0:     	ldrb	w9, [x8, #0x45]
100e879d4:     	cmp	w9, #0x1
100e879d8:     	b.eq	0x100e879f8 <_impl_backend$services$subscription_gate_manifest$$$function__7__load_canonical_excludes+0xd8>
100e879dc:     	ldr	x9, [x8, #0x38]
100e879e0:     	ldr	x10, [x8, #0x20]
100e879e4:     	ldrsw	x11, [x10, #0xa8]
100e879e8:     	add	x10, x10, x11, lsl #1
100e879ec:     	add	x10, x10, #0xb8
100e879f0:     	cmp	x9, x10
100e879f4:     	b.lo	0x100e87a18 <_impl_backend$services$subscription_gate_manifest$$$function__7__load_canonical_excludes+0xf8>
100e879f8:     	ldr	x9, [x21, #0x80]
100e879fc:     	cbz	x9, 0x100e87a18 <_impl_backend$services$subscription_gate_manifest$$$function__7__load_canonical_excludes+0xf8>
100e87a00:     	ldr	x8, [x8, #0x28]
100e87a04:     	str	x8, [x9, #0x10]
100e87a08:     	cbz	x8, 0x100e87a18 <_impl_backend$services$subscription_gate_manifest$$$function__7__load_canonical_excludes+0xf8>
100e87a0c:     	ldr	x9, [x8]
100e87a10:     	add	x9, x9, #0x1
100e87a14:     	str	x9, [x8]
100e87a18:     	str	wzr, [x21, #0x40]
100e87a1c:     	ldr	x8, [x21]
100e87a20:     	add	x8, x8, #0x1
100e87a24:     	str	x8, [x21]
100e87a28:     	bl	0x100e86b48 <_module_var_accessor_backend$services$subscription_gate_manifest$_load_subscription_gate_document>
100e87a2c:     	cbz	x0, 0x100e87c64 <_impl_backend$services$subscription_gate_manifest$$$function__7__load_canonical_excludes+0x344>
100e87a30:     	mov	x1, x0
100e87a34:     	mov	w8, #0x64               ; =100
100e87a38:     	str	w8, [x21, #0x28]
100e87a3c:     	mov	x0, x19
100e87a40:     	bl	0x102569fa0 <_CALL_FUNCTION_NO_ARGS>
100e87a44:     	mov	x20, x0
100e87a48:     	cbz	x0, 0x100e87ab0 <_impl_backend$services$subscription_gate_manifest$$$function__7__load_canonical_excludes+0x190>
100e87a4c:     	bl	0x100e86160 <_module_var_accessor_backend$services$subscription_gate_manifest$_string_tuple>
100e87a50:     	cbz	x0, 0x100e87e64 <_impl_backend$services$subscription_gate_manifest$$$function__7__load_canonical_excludes+0x544>
100e87a54:     	mov	x22, x0
100e87a58:     	adrp	x8, 0x1025d0000 <_Nuitka_Loader_Type+0x30>
100e87a5c:     	add	x8, x8, #0xf78
100e87a60:     	ldr	x2, [x8, #0x160]
100e87a64:     	mov	x0, x19
100e87a68:     	mov	x1, x20
100e87a6c:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
100e87a70:     	cbz	x0, 0x100e87c10 <_impl_backend$services$subscription_gate_manifest$$$function__7__load_canonical_excludes+0x2f0>
100e87a74:     	mov	x24, x0
100e87a78:     	mov	w8, #0x65               ; =101
100e87a7c:     	str	w8, [x21, #0x28]
100e87a80:     	adrp	x8, 0x102625000 <__MergedGlobals.107+0x618>
100e87a84:     	ldr	x2, [x8, #0x628]
100e87a88:     	mov	x0, x19
100e87a8c:     	mov	x1, x24
100e87a90:     	bl	0x10257083c <_CALL_FUNCTION_WITH_POS_ARGS1>
100e87a94:     	mov	x23, x0
100e87a98:     	ldr	x8, [x24]
100e87a9c:     	subs	x8, x8, #0x1
100e87aa0:     	str	x8, [x24]
100e87aa4:     	b.eq	0x100e87ad8 <_impl_backend$services$subscription_gate_manifest$$$function__7__load_canonical_excludes+0x1b8>
100e87aa8:     	cbnz	x23, 0x100e87aec <_impl_backend$services$subscription_gate_manifest$$$function__7__load_canonical_excludes+0x1cc>
100e87aac:     	b	0x100e87c10 <_impl_backend$services$subscription_gate_manifest$$$function__7__load_canonical_excludes+0x2f0>
100e87ab0:     	ldr	q0, [x19, #0x60]
100e87ab4:     	str	q0, [sp, #0x30]
100e87ab8:     	ldr	x8, [x19, #0x70]
100e87abc:     	str	x8, [sp, #0x40]
100e87ac0:     	stp	xzr, xzr, [x19, #0x68]
100e87ac4:     	str	xzr, [x19, #0x60]
100e87ac8:     	mov	w1, #0x64               ; =100
100e87acc:     	mov	x22, x8
100e87ad0:     	cbnz	x8, 0x100e87c34 <_impl_backend$services$subscription_gate_manifest$$$function__7__load_canonical_excludes+0x314>
100e87ad4:     	b	0x100e87c88 <_impl_backend$services$subscription_gate_manifest$$$function__7__load_canonical_excludes+0x368>
100e87ad8:     	ldr	x8, [x24, #0x8]
100e87adc:     	ldr	x8, [x8, #0x30]
100e87ae0:     	mov	x0, x24
100e87ae4:     	blr	x8
100e87ae8:     	cbz	x23, 0x100e87c10 <_impl_backend$services$subscription_gate_manifest$$$function__7__load_canonical_excludes+0x2f0>
100e87aec:     	mov	w8, #0x65               ; =101
100e87af0:     	str	w8, [x21, #0x28]
100e87af4:     	mov	x0, x19
100e87af8:     	mov	x1, x22
100e87afc:     	mov	x2, x23
100e87b00:     	bl	0x10256a528 <_CALL_FUNCTION_WITH_SINGLE_ARG>
100e87b04:     	mov	x22, x0
100e87b08:     	ldr	x8, [x23]
100e87b0c:     	subs	x8, x8, #0x1
100e87b10:     	str	x8, [x23]
100e87b14:     	b.eq	0x100e87b20 <_impl_backend$services$subscription_gate_manifest$$$function__7__load_canonical_excludes+0x200>
100e87b18:     	cbnz	x22, 0x100e87b34 <_impl_backend$services$subscription_gate_manifest$$$function__7__load_canonical_excludes+0x214>
100e87b1c:     	b	0x100e87c10 <_impl_backend$services$subscription_gate_manifest$$$function__7__load_canonical_excludes+0x2f0>
100e87b20:     	ldr	x8, [x23, #0x8]
100e87b24:     	ldr	x8, [x8, #0x30]
100e87b28:     	mov	x0, x23
100e87b2c:     	blr	x8
100e87b30:     	cbz	x22, 0x100e87c10 <_impl_backend$services$subscription_gate_manifest$$$function__7__load_canonical_excludes+0x2f0>
100e87b34:     	mov	x0, x22
100e87b38:     	bl	0x1025929dc <dyld_stub_binder+0x1025929dc>
100e87b3c:     	ldr	x8, [x22]
100e87b40:     	subs	x8, x8, #0x1
100e87b44:     	str	x8, [x22]
100e87b48:     	b.eq	0x100e87bf4 <_impl_backend$services$subscription_gate_manifest$$$function__7__load_canonical_excludes+0x2d4>
100e87b4c:     	cbz	x0, 0x100e87c10 <_impl_backend$services$subscription_gate_manifest$$$function__7__load_canonical_excludes+0x2f0>
100e87b50:     	ldr	x8, [x19, #0x38]
100e87b54:     	ldr	x9, [x8, #0x8]
100e87b58:     	ldp	x19, x9, [x9, #0x28]
100e87b5c:     	str	x9, [x8, #0x8]
100e87b60:     	mov	w8, #-0x1               ; =-1
100e87b64:     	str	w8, [x19, #0x40]
100e87b68:     	ldr	x8, [x19, #0x10]
100e87b6c:     	cbz	x8, 0x100e87b9c <_impl_backend$services$subscription_gate_manifest$$$function__7__load_canonical_excludes+0x27c>
100e87b70:     	str	xzr, [x19, #0x10]
100e87b74:     	ldr	x9, [x8]
100e87b78:     	subs	x9, x9, #0x1
100e87b7c:     	str	x9, [x8]
100e87b80:     	b.ne	0x100e87b9c <_impl_backend$services$subscription_gate_manifest$$$function__7__load_canonical_excludes+0x27c>
100e87b84:     	ldr	x9, [x8, #0x8]
100e87b88:     	ldr	x9, [x9, #0x30]
100e87b8c:     	mov	x21, x0
100e87b90:     	mov	x0, x8
100e87b94:     	blr	x9
100e87b98:     	mov	x0, x21
100e87b9c:     	ldr	x8, [x19]
100e87ba0:     	subs	x8, x8, #0x1
100e87ba4:     	str	x8, [x19]
100e87ba8:     	b.ne	0x100e87bc4 <_impl_backend$services$subscription_gate_manifest$$$function__7__load_canonical_excludes+0x2a4>
100e87bac:     	ldr	x8, [x19, #0x8]
100e87bb0:     	ldr	x8, [x8, #0x30]
100e87bb4:     	mov	x21, x0
100e87bb8:     	mov	x0, x19
100e87bbc:     	blr	x8
100e87bc0:     	mov	x0, x21
100e87bc4:     	str	xzr, [x19, #0x88]
100e87bc8:     	ldr	x8, [x20]
100e87bcc:     	subs	x8, x8, #0x1
100e87bd0:     	str	x8, [x20]
100e87bd4:     	b.ne	0x100e87e28 <_impl_backend$services$subscription_gate_manifest$$$function__7__load_canonical_excludes+0x508>
100e87bd8:     	ldr	x8, [x20, #0x8]
100e87bdc:     	ldr	x8, [x8, #0x30]
100e87be0:     	mov	x19, x0
100e87be4:     	mov	x0, x20
100e87be8:     	blr	x8
100e87bec:     	mov	x0, x19
100e87bf0:     	b	0x100e87e28 <_impl_backend$services$subscription_gate_manifest$$$function__7__load_canonical_excludes+0x508>
100e87bf4:     	ldr	x8, [x22, #0x8]
100e87bf8:     	ldr	x8, [x8, #0x30]
100e87bfc:     	mov	x23, x0
100e87c00:     	mov	x0, x22
100e87c04:     	blr	x8
100e87c08:     	mov	x0, x23
100e87c0c:     	cbnz	x23, 0x100e87b50 <_impl_backend$services$subscription_gate_manifest$$$function__7__load_canonical_excludes+0x230>
100e87c10:     	ldr	q0, [x19, #0x60]
100e87c14:     	str	q0, [sp, #0x30]
100e87c18:     	ldr	x8, [x19, #0x70]
100e87c1c:     	str	x8, [sp, #0x40]
100e87c20:     	stp	xzr, xzr, [x19, #0x68]
100e87c24:     	str	xzr, [x19, #0x60]
100e87c28:     	mov	w1, #0x65               ; =101
100e87c2c:     	mov	x22, x8
100e87c30:     	cbz	x8, 0x100e87c88 <_impl_backend$services$subscription_gate_manifest$$$function__7__load_canonical_excludes+0x368>
100e87c34:     	ldr	x8, [x22, #0x18]
100e87c38:     	cmp	x8, x21
100e87c3c:     	b.eq	0x100e87cc4 <_impl_backend$services$subscription_gate_manifest$$$function__7__load_canonical_excludes+0x3a4>
100e87c40:     	mov	x0, x21
100e87c44:     	bl	0x102443930 <_MAKE_TRACEBACK>
100e87c48:     	str	x22, [x0, #0x10]
100e87c4c:     	ldr	x8, [x22]
100e87c50:     	add	x8, x8, #0x1
100e87c54:     	str	x8, [x22]
100e87c58:     	ldr	x8, [sp, #0x40]
100e87c5c:     	cbnz	x8, 0x100e87c98 <_impl_backend$services$subscription_gate_manifest$$$function__7__load_canonical_excludes+0x378>
100e87c60:     	b	0x100e87cc0 <_impl_backend$services$subscription_gate_manifest$$$function__7__load_canonical_excludes+0x3a0>
100e87c64:     	adrp	x8, 0x102625000 <__MergedGlobals.107+0x618>
100e87c68:     	ldr	x2, [x8, #0x5f0]
100e87c6c:     	add	x1, sp, #0x30
100e87c70:     	mov	x0, x19
100e87c74:     	bl	0x10256ea78 <_RAISE_CURRENT_EXCEPTION_NAME_ERROR>
100e87c78:     	mov	x20, #0x0               ; =0
100e87c7c:     	mov	w1, #0x64               ; =100
100e87c80:     	ldr	x22, [sp, #0x40]
100e87c84:     	cbnz	x22, 0x100e87c34 <_impl_backend$services$subscription_gate_manifest$$$function__7__load_canonical_excludes+0x314>
100e87c88:     	mov	x0, x21
100e87c8c:     	bl	0x102443930 <_MAKE_TRACEBACK>
100e87c90:     	ldr	x8, [sp, #0x40]
100e87c94:     	cbz	x8, 0x100e87cc0 <_impl_backend$services$subscription_gate_manifest$$$function__7__load_canonical_excludes+0x3a0>
100e87c98:     	ldr	x9, [x8]
100e87c9c:     	subs	x9, x9, #0x1
100e87ca0:     	str	x9, [x8]
100e87ca4:     	b.ne	0x100e87cc0 <_impl_backend$services$subscription_gate_manifest$$$function__7__load_canonical_excludes+0x3a0>
100e87ca8:     	ldr	x9, [x8, #0x8]
100e87cac:     	ldr	x9, [x9, #0x30]
100e87cb0:     	mov	x22, x0
100e87cb4:     	mov	x0, x8
100e87cb8:     	blr	x9
100e87cbc:     	mov	x0, x22
100e87cc0:     	str	x0, [sp, #0x40]
100e87cc4:     	str	x20, [sp]
100e87cc8:     	adrp	x1, 0x102599000 <dyld_stub_binder+0x102599000>
100e87ccc:     	add	x1, x1, #0xb26
100e87cd0:     	mov	x0, x21
100e87cd4:     	bl	0x102408294 <_Nuitka_Frame_AttachLocals>
100e87cd8:     	ldr	x0, [x25, #0x3c8]
100e87cdc:     	cmp	x21, x0
100e87ce0:     	b.ne	0x100e87d04 <_impl_backend$services$subscription_gate_manifest$$$function__7__load_canonical_excludes+0x3e4>
100e87ce4:     	ldr	x8, [x0]
100e87ce8:     	subs	x8, x8, #0x1
100e87cec:     	str	x8, [x0]
100e87cf0:     	b.ne	0x100e87d00 <_impl_backend$services$subscription_gate_manifest$$$function__7__load_canonical_excludes+0x3e0>
100e87cf4:     	ldr	x8, [x0, #0x8]
100e87cf8:     	ldr	x8, [x8, #0x30]
100e87cfc:     	blr	x8
100e87d00:     	str	xzr, [x25, #0x3c8]
100e87d04:     	ldr	x8, [x19, #0x38]
100e87d08:     	ldr	x9, [x8, #0x8]
100e87d0c:     	ldp	x21, x9, [x9, #0x28]
100e87d10:     	str	x9, [x8, #0x8]
100e87d14:     	mov	w8, #-0x1               ; =-1
100e87d18:     	str	w8, [x21, #0x40]
100e87d1c:     	ldr	x0, [x21, #0x10]
100e87d20:     	cbz	x0, 0x100e87d38 <_impl_backend$services$subscription_gate_manifest$$$function__7__load_canonical_excludes+0x418>
100e87d24:     	str	xzr, [x21, #0x10]
100e87d28:     	ldr	x8, [x0]
100e87d2c:     	subs	x8, x8, #0x1
100e87d30:     	str	x8, [x0]
100e87d34:     	b.eq	0x100e87e44 <_impl_backend$services$subscription_gate_manifest$$$function__7__load_canonical_excludes+0x524>
100e87d38:     	ldr	x8, [x21]
100e87d3c:     	subs	x8, x8, #0x1
100e87d40:     	str	x8, [x21]
100e87d44:     	b.ne	0x100e87d58 <_impl_backend$services$subscription_gate_manifest$$$function__7__load_canonical_excludes+0x438>
100e87d48:     	ldr	x8, [x21, #0x8]
100e87d4c:     	ldr	x8, [x8, #0x30]
100e87d50:     	mov	x0, x21
100e87d54:     	blr	x8
100e87d58:     	str	xzr, [x21, #0x88]
100e87d5c:     	ldr	q0, [sp, #0x30]
100e87d60:     	str	q0, [sp, #0x10]
100e87d64:     	ldr	x8, [sp, #0x40]
100e87d68:     	str	x8, [sp, #0x20]
100e87d6c:     	stp	xzr, xzr, [sp, #0x30]
100e87d70:     	str	xzr, [sp, #0x40]
100e87d74:     	cbz	x20, 0x100e87d98 <_impl_backend$services$subscription_gate_manifest$$$function__7__load_canonical_excludes+0x478>
100e87d78:     	ldr	x8, [x20]
100e87d7c:     	subs	x8, x8, #0x1
100e87d80:     	str	x8, [x20]
100e87d84:     	b.ne	0x100e87d98 <_impl_backend$services$subscription_gate_manifest$$$function__7__load_canonical_excludes+0x478>
100e87d88:     	ldr	x8, [x20, #0x8]
100e87d8c:     	ldr	x8, [x8, #0x30]
100e87d90:     	mov	x0, x20
100e87d94:     	blr	x8
100e87d98:     	ldr	q0, [sp, #0x10]
100e87d9c:     	str	q0, [sp, #0x30]
100e87da0:     	ldr	x8, [sp, #0x20]
100e87da4:     	str	x8, [sp, #0x40]
100e87da8:     	ldp	x0, x21, [x19, #0x60]
100e87dac:     	ldr	x20, [x19, #0x70]
100e87db0:     	ldr	q0, [sp, #0x30]
100e87db4:     	str	q0, [x19, #0x60]
100e87db8:     	str	x8, [x19, #0x70]
100e87dbc:     	cbz	x0, 0x100e87ddc <_impl_backend$services$subscription_gate_manifest$$$function__7__load_canonical_excludes+0x4bc>
100e87dc0:     	ldr	x8, [x0]
100e87dc4:     	subs	x8, x8, #0x1
100e87dc8:     	str	x8, [x0]
100e87dcc:     	b.ne	0x100e87ddc <_impl_backend$services$subscription_gate_manifest$$$function__7__load_canonical_excludes+0x4bc>
100e87dd0:     	ldr	x8, [x0, #0x8]
100e87dd4:     	ldr	x8, [x8, #0x30]
100e87dd8:     	blr	x8
100e87ddc:     	cbz	x21, 0x100e87e00 <_impl_backend$services$subscription_gate_manifest$$$function__7__load_canonical_excludes+0x4e0>
100e87de0:     	ldr	x8, [x21]
100e87de4:     	subs	x8, x8, #0x1
100e87de8:     	str	x8, [x21]
100e87dec:     	b.ne	0x100e87e00 <_impl_backend$services$subscription_gate_manifest$$$function__7__load_canonical_excludes+0x4e0>
100e87df0:     	ldr	x8, [x21, #0x8]
100e87df4:     	ldr	x8, [x8, #0x30]
100e87df8:     	mov	x0, x21
100e87dfc:     	blr	x8
100e87e00:     	cbz	x20, 0x100e87e24 <_impl_backend$services$subscription_gate_manifest$$$function__7__load_canonical_excludes+0x504>
100e87e04:     	ldr	x8, [x20]
100e87e08:     	subs	x8, x8, #0x1
100e87e0c:     	str	x8, [x20]
100e87e10:     	b.ne	0x100e87e24 <_impl_backend$services$subscription_gate_manifest$$$function__7__load_canonical_excludes+0x504>
100e87e14:     	ldr	x8, [x20, #0x8]
100e87e18:     	ldr	x8, [x8, #0x30]
100e87e1c:     	mov	x0, x20
100e87e20:     	blr	x8
100e87e24:     	mov	x0, #0x0                ; =0
100e87e28:     	ldp	x29, x30, [sp, #0x90]
100e87e2c:     	ldp	x20, x19, [sp, #0x80]
100e87e30:     	ldp	x22, x21, [sp, #0x70]
100e87e34:     	ldp	x24, x23, [sp, #0x60]
100e87e38:     	ldp	x26, x25, [sp, #0x50]
100e87e3c:     	add	sp, sp, #0xa0
100e87e40:     	ret
100e87e44:     	ldr	x8, [x0, #0x8]
100e87e48:     	ldr	x8, [x8, #0x30]
100e87e4c:     	blr	x8
100e87e50:     	ldr	x8, [x21]
100e87e54:     	subs	x8, x8, #0x1
100e87e58:     	str	x8, [x21]
100e87e5c:     	b.ne	0x100e87d58 <_impl_backend$services$subscription_gate_manifest$$$function__7__load_canonical_excludes+0x438>
100e87e60:     	b	0x100e87d48 <_impl_backend$services$subscription_gate_manifest$$$function__7__load_canonical_excludes+0x428>
100e87e64:     	adrp	x8, 0x102625000 <__MergedGlobals.107+0x618>
100e87e68:     	ldr	x2, [x8, #0x568]
100e87e6c:     	add	x1, sp, #0x30
100e87e70:     	mov	x0, x19
100e87e74:     	bl	0x10256ea78 <_RAISE_CURRENT_EXCEPTION_NAME_ERROR>
100e87e78:     	mov	w1, #0x65               ; =101
100e87e7c:     	ldr	x22, [sp, #0x40]
100e87e80:     	cbnz	x22, 0x100e87c34 <_impl_backend$services$subscription_gate_manifest$$$function__7__load_canonical_excludes+0x314>
100e87e84:     	b	0x100e87c88 <_impl_backend$services$subscription_gate_manifest$$$function__7__load_canonical_excludes+0x368>

0000000100e87e88 <_impl_backend$services$subscription_gate_manifest$$$function__8_get_subscription_gate_manifest_path>:
100e87e88:     	sub	sp, sp, #0x50
100e87e8c:     	stp	x22, x21, [sp, #0x20]
100e87e90:     	stp	x20, x19, [sp, #0x30]
100e87e94:     	stp	x29, x30, [sp, #0x40]
100e87e98:     	add	x29, sp, #0x40
100e87e9c:     	mov	x19, x0
100e87ea0:     	stp	xzr, xzr, [sp]
100e87ea4:     	str	xzr, [sp, #0x10]
100e87ea8:     	adrp	x21, 0x102625000 <__MergedGlobals.107+0x618>
100e87eac:     	ldr	x20, [x21, #0x3d0]
100e87eb0:     	cbz	x20, 0x100e87ef0 <_impl_backend$services$subscription_gate_manifest$$$function__8_get_subscription_gate_manifest_path+0x68>
100e87eb4:     	ldr	x8, [x20]
100e87eb8:     	cmp	x8, #0x2
100e87ebc:     	b.lt	0x100e87ecc <_impl_backend$services$subscription_gate_manifest$$$function__8_get_subscription_gate_manifest_path+0x44>
100e87ec0:     	sub	x8, x8, #0x1
100e87ec4:     	str	x8, [x20]
100e87ec8:     	b	0x100e87ef0 <_impl_backend$services$subscription_gate_manifest$$$function__8_get_subscription_gate_manifest_path+0x68>
100e87ecc:     	ldr	x9, [x20, #0x10]
100e87ed0:     	cbz	x9, 0x100e87f18 <_impl_backend$services$subscription_gate_manifest$$$function__8_get_subscription_gate_manifest_path+0x90>
100e87ed4:     	subs	x8, x8, #0x1
100e87ed8:     	str	x8, [x20]
100e87edc:     	b.ne	0x100e87ef0 <_impl_backend$services$subscription_gate_manifest$$$function__8_get_subscription_gate_manifest_path+0x68>
100e87ee0:     	ldr	x8, [x20, #0x8]
100e87ee4:     	ldr	x8, [x8, #0x30]
100e87ee8:     	mov	x0, x20
100e87eec:     	blr	x8
100e87ef0:     	adrp	x22, 0x102625000 <__MergedGlobals.107+0x618>
100e87ef4:     	add	x22, x22, #0x330
100e87ef8:     	ldr	x1, [x22]
100e87efc:     	adrp	x8, 0x1025d1000 <_global_constants+0x88>
100e87f00:     	ldr	x2, [x8, #0xe20]
100e87f04:     	mov	x0, x19
100e87f08:     	mov	x3, #0x0                ; =0
100e87f0c:     	bl	0x102407d40 <_MAKE_FUNCTION_FRAME>
100e87f10:     	mov	x20, x0
100e87f14:     	str	x0, [x22, #0xa0]
100e87f18:     	ldr	x9, [x19, #0x38]
100e87f1c:     	add	x10, x20, #0x58
100e87f20:     	ldr	x8, [x9, #0x8]
100e87f24:     	str	x8, [x20, #0x88]
100e87f28:     	str	x10, [x9, #0x8]
100e87f2c:     	cbz	x8, 0x100e87f78 <_impl_backend$services$subscription_gate_manifest$$$function__8_get_subscription_gate_manifest_path+0xf0>
100e87f30:     	ldrb	w9, [x8, #0x45]
100e87f34:     	cmp	w9, #0x1
100e87f38:     	b.eq	0x100e87f58 <_impl_backend$services$subscription_gate_manifest$$$function__8_get_subscription_gate_manifest_path+0xd0>
100e87f3c:     	ldr	x9, [x8, #0x38]
100e87f40:     	ldr	x10, [x8, #0x20]
100e87f44:     	ldrsw	x11, [x10, #0xa8]
100e87f48:     	add	x10, x10, x11, lsl #1
100e87f4c:     	add	x10, x10, #0xb8
100e87f50:     	cmp	x9, x10
100e87f54:     	b.lo	0x100e87f78 <_impl_backend$services$subscription_gate_manifest$$$function__8_get_subscription_gate_manifest_path+0xf0>
100e87f58:     	ldr	x9, [x20, #0x80]
100e87f5c:     	cbz	x9, 0x100e87f78 <_impl_backend$services$subscription_gate_manifest$$$function__8_get_subscription_gate_manifest_path+0xf0>
100e87f60:     	ldr	x8, [x8, #0x28]
100e87f64:     	str	x8, [x9, #0x10]
100e87f68:     	cbz	x8, 0x100e87f78 <_impl_backend$services$subscription_gate_manifest$$$function__8_get_subscription_gate_manifest_path+0xf0>
100e87f6c:     	ldr	x9, [x8]
100e87f70:     	add	x9, x9, #0x1
100e87f74:     	str	x9, [x8]
100e87f78:     	str	wzr, [x20, #0x40]
100e87f7c:     	ldr	x8, [x20]
100e87f80:     	add	x8, x8, #0x1
100e87f84:     	str	x8, [x20]
100e87f88:     	bl	0x100e847ac <_module_var_accessor_backend$services$subscription_gate_manifest$_SUBSCRIPTION_GATE_MANIFEST_PATH>
100e87f8c:     	cbz	x0, 0x100e88088 <_impl_backend$services$subscription_gate_manifest$$$function__8_get_subscription_gate_manifest_path+0x200>
100e87f90:     	bl	0x10256f3f4 <_BUILTIN_UNICODE1>
100e87f94:     	cbz	x0, 0x100e8800c <_impl_backend$services$subscription_gate_manifest$$$function__8_get_subscription_gate_manifest_path+0x184>
100e87f98:     	ldr	x8, [x19, #0x38]
100e87f9c:     	ldr	x9, [x8, #0x8]
100e87fa0:     	ldp	x19, x9, [x9, #0x28]
100e87fa4:     	str	x9, [x8, #0x8]
100e87fa8:     	mov	w8, #-0x1               ; =-1
100e87fac:     	str	w8, [x19, #0x40]
100e87fb0:     	ldr	x8, [x19, #0x10]
100e87fb4:     	cbz	x8, 0x100e87fcc <_impl_backend$services$subscription_gate_manifest$$$function__8_get_subscription_gate_manifest_path+0x144>
100e87fb8:     	str	xzr, [x19, #0x10]
100e87fbc:     	ldr	x9, [x8]
100e87fc0:     	subs	x9, x9, #0x1
100e87fc4:     	str	x9, [x8]
100e87fc8:     	b.eq	0x100e8805c <_impl_backend$services$subscription_gate_manifest$$$function__8_get_subscription_gate_manifest_path+0x1d4>
100e87fcc:     	ldr	x8, [x19]
100e87fd0:     	subs	x8, x8, #0x1
100e87fd4:     	str	x8, [x19]
100e87fd8:     	b.ne	0x100e87ff4 <_impl_backend$services$subscription_gate_manifest$$$function__8_get_subscription_gate_manifest_path+0x16c>
100e87fdc:     	ldr	x8, [x19, #0x8]
100e87fe0:     	ldr	x8, [x8, #0x30]
100e87fe4:     	mov	x20, x0
100e87fe8:     	mov	x0, x19
100e87fec:     	blr	x8
100e87ff0:     	mov	x0, x20
100e87ff4:     	str	xzr, [x19, #0x88]
100e87ff8:     	ldp	x29, x30, [sp, #0x40]
100e87ffc:     	ldp	x20, x19, [sp, #0x30]
100e88000:     	ldp	x22, x21, [sp, #0x20]
100e88004:     	add	sp, sp, #0x50
100e88008:     	ret
100e8800c:     	ldr	q0, [x19, #0x60]
100e88010:     	str	q0, [sp]
100e88014:     	ldr	x22, [x19, #0x70]
100e88018:     	str	x22, [sp, #0x10]
100e8801c:     	stp	xzr, xzr, [x19, #0x68]
100e88020:     	str	xzr, [x19, #0x60]
100e88024:     	cbz	x22, 0x100e880a4 <_impl_backend$services$subscription_gate_manifest$$$function__8_get_subscription_gate_manifest_path+0x21c>
100e88028:     	ldr	x8, [x22, #0x18]
100e8802c:     	cmp	x8, x20
100e88030:     	b.eq	0x100e880e4 <_impl_backend$services$subscription_gate_manifest$$$function__8_get_subscription_gate_manifest_path+0x25c>
100e88034:     	mov	x0, x20
100e88038:     	mov	w1, #0x6d               ; =109
100e8803c:     	bl	0x102443930 <_MAKE_TRACEBACK>
100e88040:     	str	x22, [x0, #0x10]
100e88044:     	ldr	x8, [x22]
100e88048:     	add	x8, x8, #0x1
100e8804c:     	str	x8, [x22]
100e88050:     	ldr	x8, [sp, #0x10]
100e88054:     	cbnz	x8, 0x100e880b8 <_impl_backend$services$subscription_gate_manifest$$$function__8_get_subscription_gate_manifest_path+0x230>
100e88058:     	b	0x100e880e0 <_impl_backend$services$subscription_gate_manifest$$$function__8_get_subscription_gate_manifest_path+0x258>
100e8805c:     	ldr	x9, [x8, #0x8]
100e88060:     	ldr	x9, [x9, #0x30]
100e88064:     	mov	x20, x0
100e88068:     	mov	x0, x8
100e8806c:     	blr	x9
100e88070:     	mov	x0, x20
100e88074:     	ldr	x8, [x19]
100e88078:     	subs	x8, x8, #0x1
100e8807c:     	str	x8, [x19]
100e88080:     	b.ne	0x100e87ff4 <_impl_backend$services$subscription_gate_manifest$$$function__8_get_subscription_gate_manifest_path+0x16c>
100e88084:     	b	0x100e87fdc <_impl_backend$services$subscription_gate_manifest$$$function__8_get_subscription_gate_manifest_path+0x154>
100e88088:     	adrp	x8, 0x102625000 <__MergedGlobals.107+0x618>
100e8808c:     	ldr	x2, [x8, #0x4d0]
100e88090:     	mov	x1, sp
100e88094:     	mov	x0, x19
100e88098:     	bl	0x10256ea78 <_RAISE_CURRENT_EXCEPTION_NAME_ERROR>
100e8809c:     	ldr	x22, [sp, #0x10]
100e880a0:     	cbnz	x22, 0x100e88028 <_impl_backend$services$subscription_gate_manifest$$$function__8_get_subscription_gate_manifest_path+0x1a0>
100e880a4:     	mov	x0, x20
100e880a8:     	mov	w1, #0x6d               ; =109
100e880ac:     	bl	0x102443930 <_MAKE_TRACEBACK>
100e880b0:     	ldr	x8, [sp, #0x10]
100e880b4:     	cbz	x8, 0x100e880e0 <_impl_backend$services$subscription_gate_manifest$$$function__8_get_subscription_gate_manifest_path+0x258>
100e880b8:     	ldr	x9, [x8]
100e880bc:     	subs	x9, x9, #0x1
100e880c0:     	str	x9, [x8]
100e880c4:     	b.ne	0x100e880e0 <_impl_backend$services$subscription_gate_manifest$$$function__8_get_subscription_gate_manifest_path+0x258>
100e880c8:     	ldr	x9, [x8, #0x8]
100e880cc:     	ldr	x9, [x9, #0x30]
100e880d0:     	mov	x22, x0
100e880d4:     	mov	x0, x8
100e880d8:     	blr	x9
100e880dc:     	mov	x0, x22
100e880e0:     	str	x0, [sp, #0x10]
100e880e4:     	mov	x0, x20
100e880e8:     	mov	x1, #0x0                ; =0
100e880ec:     	bl	0x102408294 <_Nuitka_Frame_AttachLocals>
100e880f0:     	ldr	x0, [x21, #0x3d0]
100e880f4:     	cmp	x20, x0
100e880f8:     	b.ne	0x100e8811c <_impl_backend$services$subscription_gate_manifest$$$function__8_get_subscription_gate_manifest_path+0x294>
100e880fc:     	ldr	x8, [x0]
100e88100:     	subs	x8, x8, #0x1
100e88104:     	str	x8, [x0]
100e88108:     	b.ne	0x100e88118 <_impl_backend$services$subscription_gate_manifest$$$function__8_get_subscription_gate_manifest_path+0x290>
100e8810c:     	ldr	x8, [x0, #0x8]
100e88110:     	ldr	x8, [x8, #0x30]
100e88114:     	blr	x8
100e88118:     	str	xzr, [x21, #0x3d0]
100e8811c:     	ldr	x8, [x19, #0x38]
100e88120:     	ldr	x9, [x8, #0x8]
100e88124:     	ldp	x20, x9, [x9, #0x28]
100e88128:     	str	x9, [x8, #0x8]
100e8812c:     	mov	w8, #-0x1               ; =-1
100e88130:     	str	w8, [x20, #0x40]
100e88134:     	ldr	x0, [x20, #0x10]
100e88138:     	cbz	x0, 0x100e88150 <_impl_backend$services$subscription_gate_manifest$$$function__8_get_subscription_gate_manifest_path+0x2c8>
100e8813c:     	str	xzr, [x20, #0x10]
100e88140:     	ldr	x8, [x0]
100e88144:     	subs	x8, x8, #0x1
100e88148:     	str	x8, [x0]
100e8814c:     	b.eq	0x100e881fc <_impl_backend$services$subscription_gate_manifest$$$function__8_get_subscription_gate_manifest_path+0x374>
100e88150:     	ldr	x8, [x20]
100e88154:     	subs	x8, x8, #0x1
100e88158:     	str	x8, [x20]
100e8815c:     	b.ne	0x100e88170 <_impl_backend$services$subscription_gate_manifest$$$function__8_get_subscription_gate_manifest_path+0x2e8>
100e88160:     	ldr	x8, [x20, #0x8]
100e88164:     	ldr	x8, [x8, #0x30]
100e88168:     	mov	x0, x20
100e8816c:     	blr	x8
100e88170:     	str	xzr, [x20, #0x88]
100e88174:     	ldr	x8, [sp, #0x10]
100e88178:     	ldp	x0, x21, [x19, #0x60]
100e8817c:     	ldr	x20, [x19, #0x70]
100e88180:     	ldr	q0, [sp]
100e88184:     	str	q0, [x19, #0x60]
100e88188:     	str	x8, [x19, #0x70]
100e8818c:     	cbz	x0, 0x100e881ac <_impl_backend$services$subscription_gate_manifest$$$function__8_get_subscription_gate_manifest_path+0x324>
100e88190:     	ldr	x8, [x0]
100e88194:     	subs	x8, x8, #0x1
100e88198:     	str	x8, [x0]
100e8819c:     	b.ne	0x100e881ac <_impl_backend$services$subscription_gate_manifest$$$function__8_get_subscription_gate_manifest_path+0x324>
100e881a0:     	ldr	x8, [x0, #0x8]
100e881a4:     	ldr	x8, [x8, #0x30]
100e881a8:     	blr	x8
100e881ac:     	cbz	x21, 0x100e881d0 <_impl_backend$services$subscription_gate_manifest$$$function__8_get_subscription_gate_manifest_path+0x348>
100e881b0:     	ldr	x8, [x21]
100e881b4:     	subs	x8, x8, #0x1
100e881b8:     	str	x8, [x21]
100e881bc:     	b.ne	0x100e881d0 <_impl_backend$services$subscription_gate_manifest$$$function__8_get_subscription_gate_manifest_path+0x348>
100e881c0:     	ldr	x8, [x21, #0x8]
100e881c4:     	ldr	x8, [x8, #0x30]
100e881c8:     	mov	x0, x21
100e881cc:     	blr	x8
100e881d0:     	cbz	x20, 0x100e881e4 <_impl_backend$services$subscription_gate_manifest$$$function__8_get_subscription_gate_manifest_path+0x35c>
100e881d4:     	ldr	x8, [x20]
100e881d8:     	subs	x8, x8, #0x1
100e881dc:     	str	x8, [x20]
100e881e0:     	b.eq	0x100e8821c <_impl_backend$services$subscription_gate_manifest$$$function__8_get_subscription_gate_manifest_path+0x394>
100e881e4:     	mov	x0, #0x0                ; =0
100e881e8:     	ldp	x29, x30, [sp, #0x40]
100e881ec:     	ldp	x20, x19, [sp, #0x30]
100e881f0:     	ldp	x22, x21, [sp, #0x20]
100e881f4:     	add	sp, sp, #0x50
100e881f8:     	ret
100e881fc:     	ldr	x8, [x0, #0x8]
100e88200:     	ldr	x8, [x8, #0x30]
100e88204:     	blr	x8
100e88208:     	ldr	x8, [x20]
100e8820c:     	subs	x8, x8, #0x1
100e88210:     	str	x8, [x20]
100e88214:     	b.ne	0x100e88170 <_impl_backend$services$subscription_gate_manifest$$$function__8_get_subscription_gate_manifest_path+0x2e8>
100e88218:     	b	0x100e88160 <_impl_backend$services$subscription_gate_manifest$$$function__8_get_subscription_gate_manifest_path+0x2d8>
100e8821c:     	ldr	x8, [x20, #0x8]
100e88220:     	ldr	x8, [x8, #0x30]
100e88224:     	mov	x0, x20
100e88228:     	blr	x8
100e8822c:     	mov	x0, #0x0                ; =0
100e88230:     	ldp	x29, x30, [sp, #0x40]
100e88234:     	ldp	x20, x19, [sp, #0x30]
100e88238:     	ldp	x22, x21, [sp, #0x20]
100e8823c:     	add	sp, sp, #0x50
100e88240:     	ret

0000000100e88244 <_impl_backend$services$subscription_gate_manifest$$$function__9_iter_subscription_gate_manifests>:
100e88244:     	sub	sp, sp, #0x70
100e88248:     	stp	x24, x23, [sp, #0x30]
100e8824c:     	stp	x22, x21, [sp, #0x40]
100e88250:     	stp	x20, x19, [sp, #0x50]
100e88254:     	stp	x29, x30, [sp, #0x60]
100e88258:     	add	x29, sp, #0x60
100e8825c:     	mov	x19, x0
100e88260:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100e88264:     	ldr	x8, [x8, #0x10]
100e88268:     	ldr	x8, [x8]
100e8826c:     	str	x8, [sp, #0x28]
100e88270:     	stp	xzr, xzr, [sp]
100e88274:     	str	xzr, [sp, #0x10]
100e88278:     	adrp	x23, 0x102625000 <__MergedGlobals.107+0x618>
100e8827c:     	ldr	x20, [x23, #0x3d8]
100e88280:     	adrp	x22, 0x1025d1000 <_global_constants+0x88>
100e88284:     	cbz	x20, 0x100e882c4 <_impl_backend$services$subscription_gate_manifest$$$function__9_iter_subscription_gate_manifests+0x80>
100e88288:     	ldr	x8, [x20]
100e8828c:     	cmp	x8, #0x2
100e88290:     	b.lt	0x100e882a0 <_impl_backend$services$subscription_gate_manifest$$$function__9_iter_subscription_gate_manifests+0x5c>
100e88294:     	sub	x8, x8, #0x1
100e88298:     	str	x8, [x20]
100e8829c:     	b	0x100e882c4 <_impl_backend$services$subscription_gate_manifest$$$function__9_iter_subscription_gate_manifests+0x80>
100e882a0:     	ldr	x9, [x20, #0x10]
100e882a4:     	cbz	x9, 0x100e882e8 <_impl_backend$services$subscription_gate_manifest$$$function__9_iter_subscription_gate_manifests+0xa4>
100e882a8:     	subs	x8, x8, #0x1
100e882ac:     	str	x8, [x20]
100e882b0:     	b.ne	0x100e882c4 <_impl_backend$services$subscription_gate_manifest$$$function__9_iter_subscription_gate_manifests+0x80>
100e882b4:     	ldr	x8, [x20, #0x8]
100e882b8:     	ldr	x8, [x8, #0x30]
100e882bc:     	mov	x0, x20
100e882c0:     	blr	x8
100e882c4:     	adrp	x21, 0x102625000 <__MergedGlobals.107+0x618>
100e882c8:     	add	x21, x21, #0x350
100e882cc:     	ldr	x1, [x21]
100e882d0:     	ldr	x2, [x22, #0xe20]
100e882d4:     	mov	x0, x19
100e882d8:     	mov	x3, #0x0                ; =0
100e882dc:     	bl	0x102407d40 <_MAKE_FUNCTION_FRAME>
100e882e0:     	mov	x20, x0
100e882e4:     	str	x0, [x21, #0x88]
100e882e8:     	ldr	x9, [x19, #0x38]
100e882ec:     	add	x10, x20, #0x58
100e882f0:     	ldr	x8, [x9, #0x8]
100e882f4:     	str	x8, [x20, #0x88]
100e882f8:     	str	x10, [x9, #0x8]
100e882fc:     	cbz	x8, 0x100e88348 <_impl_backend$services$subscription_gate_manifest$$$function__9_iter_subscription_gate_manifests+0x104>
100e88300:     	ldrb	w9, [x8, #0x45]
100e88304:     	cmp	w9, #0x1
100e88308:     	b.eq	0x100e88328 <_impl_backend$services$subscription_gate_manifest$$$function__9_iter_subscription_gate_manifests+0xe4>
100e8830c:     	ldr	x9, [x8, #0x38]
100e88310:     	ldr	x10, [x8, #0x20]
100e88314:     	ldrsw	x11, [x10, #0xa8]
100e88318:     	add	x10, x10, x11, lsl #1
100e8831c:     	add	x10, x10, #0xb8
100e88320:     	cmp	x9, x10
100e88324:     	b.lo	0x100e88348 <_impl_backend$services$subscription_gate_manifest$$$function__9_iter_subscription_gate_manifests+0x104>
100e88328:     	ldr	x9, [x20, #0x80]
100e8832c:     	cbz	x9, 0x100e88348 <_impl_backend$services$subscription_gate_manifest$$$function__9_iter_subscription_gate_manifests+0x104>
100e88330:     	ldr	x8, [x8, #0x28]
100e88334:     	str	x8, [x9, #0x10]
100e88338:     	cbz	x8, 0x100e88348 <_impl_backend$services$subscription_gate_manifest$$$function__9_iter_subscription_gate_manifests+0x104>
100e8833c:     	ldr	x9, [x8]
100e88340:     	add	x9, x9, #0x1
100e88344:     	str	x9, [x8]
100e88348:     	str	wzr, [x20, #0x40]
100e8834c:     	ldr	x8, [x20]
100e88350:     	add	x8, x8, #0x1
100e88354:     	str	x8, [x20]
100e88358:     	bl	0x100e886bc <_module_var_accessor_backend$services$subscription_gate_manifest$SUBSCRIPTION_GATE_MANIFESTS>
100e8835c:     	cbz	x0, 0x100e884f8 <_impl_backend$services$subscription_gate_manifest$$$function__9_iter_subscription_gate_manifests+0x2b4>
100e88360:     	bl	0x1024c43b8 <_MAKE_ITERATOR>
100e88364:     	cbz	x0, 0x100e8847c <_impl_backend$services$subscription_gate_manifest$$$function__9_iter_subscription_gate_manifests+0x238>
100e88368:     	mov	x21, x0
100e8836c:     	bl	0x1024089e8 <_Nuitka_Cell_New0>
100e88370:     	str	x0, [sp, #0x20]
100e88374:     	ldr	x1, [x22, #0xe20]
100e88378:     	adrp	x8, 0x102625000 <__MergedGlobals.107+0x618>
100e8837c:     	add	x8, x8, #0x2d0
100e88380:     	ldr	x2, [x8, #0x348]
100e88384:     	ldr	x3, [x8, #0x368]
100e88388:     	ldr	x4, [x8]
100e8838c:     	adrp	x0, 0x100e88000 <_impl_backend$services$subscription_gate_manifest$$$function__8_get_subscription_gate_manifest_path+0x178>
100e88390:     	add	x0, x0, #0x7e0
100e88394:     	add	x5, sp, #0x20
100e88398:     	mov	w6, #0x1                ; =1
100e8839c:     	mov	w7, #0x478              ; =1144
100e883a0:     	bl	0x102405f44 <_Nuitka_Generator_New>
100e883a4:     	mov	x22, x0
100e883a8:     	ldr	x8, [x21]
100e883ac:     	subs	x8, x8, #0x1
100e883b0:     	str	x8, [x21]
100e883b4:     	b.eq	0x100e88438 <_impl_backend$services$subscription_gate_manifest$$$function__9_iter_subscription_gate_manifests+0x1f4>
100e883b8:     	mov	x0, x22
100e883bc:     	bl	0x102592d84 <dyld_stub_binder+0x102592d84>
100e883c0:     	ldr	x8, [x22]
100e883c4:     	subs	x8, x8, #0x1
100e883c8:     	str	x8, [x22]
100e883cc:     	b.eq	0x100e88460 <_impl_backend$services$subscription_gate_manifest$$$function__9_iter_subscription_gate_manifests+0x21c>
100e883d0:     	cbz	x0, 0x100e8847c <_impl_backend$services$subscription_gate_manifest$$$function__9_iter_subscription_gate_manifests+0x238>
100e883d4:     	ldr	x8, [x19, #0x38]
100e883d8:     	ldr	x9, [x8, #0x8]
100e883dc:     	ldp	x19, x9, [x9, #0x28]
100e883e0:     	str	x9, [x8, #0x8]
100e883e4:     	mov	w8, #-0x1               ; =-1
100e883e8:     	str	w8, [x19, #0x40]
100e883ec:     	ldr	x8, [x19, #0x10]
100e883f0:     	cbz	x8, 0x100e88408 <_impl_backend$services$subscription_gate_manifest$$$function__9_iter_subscription_gate_manifests+0x1c4>
100e883f4:     	str	xzr, [x19, #0x10]
100e883f8:     	ldr	x9, [x8]
100e883fc:     	subs	x9, x9, #0x1
100e88400:     	str	x9, [x8]
100e88404:     	b.eq	0x100e884cc <_impl_backend$services$subscription_gate_manifest$$$function__9_iter_subscription_gate_manifests+0x288>
100e88408:     	ldr	x8, [x19]
100e8840c:     	subs	x8, x8, #0x1
100e88410:     	str	x8, [x19]
100e88414:     	b.ne	0x100e88430 <_impl_backend$services$subscription_gate_manifest$$$function__9_iter_subscription_gate_manifests+0x1ec>
100e88418:     	ldr	x8, [x19, #0x8]
100e8841c:     	ldr	x8, [x8, #0x30]
100e88420:     	mov	x20, x0
100e88424:     	mov	x0, x19
100e88428:     	blr	x8
100e8842c:     	mov	x0, x20
100e88430:     	str	xzr, [x19, #0x88]
100e88434:     	b	0x100e88668 <_impl_backend$services$subscription_gate_manifest$$$function__9_iter_subscription_gate_manifests+0x424>
100e88438:     	ldr	x8, [x21, #0x8]
100e8843c:     	ldr	x8, [x8, #0x30]
100e88440:     	mov	x0, x21
100e88444:     	blr	x8
100e88448:     	mov	x0, x22
100e8844c:     	bl	0x102592d84 <dyld_stub_binder+0x102592d84>
100e88450:     	ldr	x8, [x22]
100e88454:     	subs	x8, x8, #0x1
100e88458:     	str	x8, [x22]
100e8845c:     	b.ne	0x100e883d0 <_impl_backend$services$subscription_gate_manifest$$$function__9_iter_subscription_gate_manifests+0x18c>
100e88460:     	ldr	x8, [x22, #0x8]
100e88464:     	ldr	x8, [x8, #0x30]
100e88468:     	mov	x21, x0
100e8846c:     	mov	x0, x22
100e88470:     	blr	x8
100e88474:     	mov	x0, x21
100e88478:     	cbnz	x21, 0x100e883d4 <_impl_backend$services$subscription_gate_manifest$$$function__9_iter_subscription_gate_manifests+0x190>
100e8847c:     	ldr	q0, [x19, #0x60]
100e88480:     	str	q0, [sp]
100e88484:     	ldr	x21, [x19, #0x70]
100e88488:     	str	x21, [sp, #0x10]
100e8848c:     	stp	xzr, xzr, [x19, #0x68]
100e88490:     	str	xzr, [x19, #0x60]
100e88494:     	cbz	x21, 0x100e88514 <_impl_backend$services$subscription_gate_manifest$$$function__9_iter_subscription_gate_manifests+0x2d0>
100e88498:     	ldr	x8, [x21, #0x18]
100e8849c:     	cmp	x8, x20
100e884a0:     	b.eq	0x100e88554 <_impl_backend$services$subscription_gate_manifest$$$function__9_iter_subscription_gate_manifests+0x310>
100e884a4:     	mov	x0, x20
100e884a8:     	mov	w1, #0x71               ; =113
100e884ac:     	bl	0x102443930 <_MAKE_TRACEBACK>
100e884b0:     	str	x21, [x0, #0x10]
100e884b4:     	ldr	x8, [x21]
100e884b8:     	add	x8, x8, #0x1
100e884bc:     	str	x8, [x21]
100e884c0:     	ldr	x8, [sp, #0x10]
100e884c4:     	cbnz	x8, 0x100e88528 <_impl_backend$services$subscription_gate_manifest$$$function__9_iter_subscription_gate_manifests+0x2e4>
100e884c8:     	b	0x100e88550 <_impl_backend$services$subscription_gate_manifest$$$function__9_iter_subscription_gate_manifests+0x30c>
100e884cc:     	ldr	x9, [x8, #0x8]
100e884d0:     	ldr	x9, [x9, #0x30]
100e884d4:     	mov	x20, x0
100e884d8:     	mov	x0, x8
100e884dc:     	blr	x9
100e884e0:     	mov	x0, x20
100e884e4:     	ldr	x8, [x19]
100e884e8:     	subs	x8, x8, #0x1
100e884ec:     	str	x8, [x19]
100e884f0:     	b.ne	0x100e88430 <_impl_backend$services$subscription_gate_manifest$$$function__9_iter_subscription_gate_manifests+0x1ec>
100e884f4:     	b	0x100e88418 <_impl_backend$services$subscription_gate_manifest$$$function__9_iter_subscription_gate_manifests+0x1d4>
100e884f8:     	adrp	x8, 0x102625000 <__MergedGlobals.107+0x618>
100e884fc:     	ldr	x2, [x8, #0x630]
100e88500:     	mov	x1, sp
100e88504:     	mov	x0, x19
100e88508:     	bl	0x10256ea78 <_RAISE_CURRENT_EXCEPTION_NAME_ERROR>
100e8850c:     	ldr	x21, [sp, #0x10]
100e88510:     	cbnz	x21, 0x100e88498 <_impl_backend$services$subscription_gate_manifest$$$function__9_iter_subscription_gate_manifests+0x254>
100e88514:     	mov	x0, x20
100e88518:     	mov	w1, #0x71               ; =113
100e8851c:     	bl	0x102443930 <_MAKE_TRACEBACK>
100e88520:     	ldr	x8, [sp, #0x10]
100e88524:     	cbz	x8, 0x100e88550 <_impl_backend$services$subscription_gate_manifest$$$function__9_iter_subscription_gate_manifests+0x30c>
100e88528:     	ldr	x9, [x8]
100e8852c:     	subs	x9, x9, #0x1
100e88530:     	str	x9, [x8]
100e88534:     	b.ne	0x100e88550 <_impl_backend$services$subscription_gate_manifest$$$function__9_iter_subscription_gate_manifests+0x30c>
100e88538:     	ldr	x9, [x8, #0x8]
100e8853c:     	ldr	x9, [x9, #0x30]
100e88540:     	mov	x21, x0
100e88544:     	mov	x0, x8
100e88548:     	blr	x9
100e8854c:     	mov	x0, x21
100e88550:     	str	x0, [sp, #0x10]
100e88554:     	mov	x0, x20
100e88558:     	mov	x1, #0x0                ; =0
100e8855c:     	bl	0x102408294 <_Nuitka_Frame_AttachLocals>
100e88560:     	ldr	x0, [x23, #0x3d8]
100e88564:     	cmp	x20, x0
100e88568:     	b.ne	0x100e8858c <_impl_backend$services$subscription_gate_manifest$$$function__9_iter_subscription_gate_manifests+0x348>
100e8856c:     	ldr	x8, [x0]
100e88570:     	subs	x8, x8, #0x1
100e88574:     	str	x8, [x0]
100e88578:     	b.ne	0x100e88588 <_impl_backend$services$subscription_gate_manifest$$$function__9_iter_subscription_gate_manifests+0x344>
100e8857c:     	ldr	x8, [x0, #0x8]
100e88580:     	ldr	x8, [x8, #0x30]
100e88584:     	blr	x8
100e88588:     	str	xzr, [x23, #0x3d8]
100e8858c:     	ldr	x8, [x19, #0x38]
100e88590:     	ldr	x9, [x8, #0x8]
100e88594:     	ldp	x20, x9, [x9, #0x28]
100e88598:     	str	x9, [x8, #0x8]
100e8859c:     	mov	w8, #-0x1               ; =-1
100e885a0:     	str	w8, [x20, #0x40]
100e885a4:     	ldr	x0, [x20, #0x10]
100e885a8:     	cbz	x0, 0x100e885c0 <_impl_backend$services$subscription_gate_manifest$$$function__9_iter_subscription_gate_manifests+0x37c>
100e885ac:     	str	xzr, [x20, #0x10]
100e885b0:     	ldr	x8, [x0]
100e885b4:     	subs	x8, x8, #0x1
100e885b8:     	str	x8, [x0]
100e885bc:     	b.eq	0x100e88698 <_impl_backend$services$subscription_gate_manifest$$$function__9_iter_subscription_gate_manifests+0x454>
100e885c0:     	ldr	x8, [x20]
100e885c4:     	subs	x8, x8, #0x1
100e885c8:     	str	x8, [x20]
100e885cc:     	b.ne	0x100e885e0 <_impl_backend$services$subscription_gate_manifest$$$function__9_iter_subscription_gate_manifests+0x39c>
100e885d0:     	ldr	x8, [x20, #0x8]
100e885d4:     	ldr	x8, [x8, #0x30]
100e885d8:     	mov	x0, x20
100e885dc:     	blr	x8
100e885e0:     	str	xzr, [x20, #0x88]
100e885e4:     	ldr	x8, [sp, #0x10]
100e885e8:     	ldp	x0, x21, [x19, #0x60]
100e885ec:     	ldr	x20, [x19, #0x70]
100e885f0:     	ldr	q0, [sp]
100e885f4:     	str	q0, [x19, #0x60]
100e885f8:     	str	x8, [x19, #0x70]
100e885fc:     	cbz	x0, 0x100e8861c <_impl_backend$services$subscription_gate_manifest$$$function__9_iter_subscription_gate_manifests+0x3d8>
100e88600:     	ldr	x8, [x0]
100e88604:     	subs	x8, x8, #0x1
100e88608:     	str	x8, [x0]
100e8860c:     	b.ne	0x100e8861c <_impl_backend$services$subscription_gate_manifest$$$function__9_iter_subscription_gate_manifests+0x3d8>
100e88610:     	ldr	x8, [x0, #0x8]
100e88614:     	ldr	x8, [x8, #0x30]
100e88618:     	blr	x8
100e8861c:     	cbz	x21, 0x100e88640 <_impl_backend$services$subscription_gate_manifest$$$function__9_iter_subscription_gate_manifests+0x3fc>
100e88620:     	ldr	x8, [x21]
100e88624:     	subs	x8, x8, #0x1
100e88628:     	str	x8, [x21]
100e8862c:     	b.ne	0x100e88640 <_impl_backend$services$subscription_gate_manifest$$$function__9_iter_subscription_gate_manifests+0x3fc>
100e88630:     	ldr	x8, [x21, #0x8]
100e88634:     	ldr	x8, [x8, #0x30]
100e88638:     	mov	x0, x21
100e8863c:     	blr	x8
100e88640:     	cbz	x20, 0x100e88664 <_impl_backend$services$subscription_gate_manifest$$$function__9_iter_subscription_gate_manifests+0x420>
100e88644:     	ldr	x8, [x20]
100e88648:     	subs	x8, x8, #0x1
100e8864c:     	str	x8, [x20]
100e88650:     	b.ne	0x100e88664 <_impl_backend$services$subscription_gate_manifest$$$function__9_iter_subscription_gate_manifests+0x420>
100e88654:     	ldr	x8, [x20, #0x8]
100e88658:     	ldr	x8, [x8, #0x30]
100e8865c:     	mov	x0, x20
100e88660:     	blr	x8
100e88664:     	mov	x0, #0x0                ; =0
100e88668:     	ldr	x8, [sp, #0x28]
100e8866c:     	adrp	x9, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100e88670:     	ldr	x9, [x9, #0x10]
100e88674:     	ldr	x9, [x9]
100e88678:     	cmp	x9, x8
100e8867c:     	b.ne	0x100e886b8 <_impl_backend$services$subscription_gate_manifest$$$function__9_iter_subscription_gate_manifests+0x474>
100e88680:     	ldp	x29, x30, [sp, #0x60]
100e88684:     	ldp	x20, x19, [sp, #0x50]
100e88688:     	ldp	x22, x21, [sp, #0x40]
100e8868c:     	ldp	x24, x23, [sp, #0x30]
100e88690:     	add	sp, sp, #0x70
100e88694:     	ret
100e88698:     	ldr	x8, [x0, #0x8]
100e8869c:     	ldr	x8, [x8, #0x30]
100e886a0:     	blr	x8
100e886a4:     	ldr	x8, [x20]
100e886a8:     	subs	x8, x8, #0x1
100e886ac:     	str	x8, [x20]
100e886b0:     	b.ne	0x100e885e0 <_impl_backend$services$subscription_gate_manifest$$$function__9_iter_subscription_gate_manifests+0x39c>
100e886b4:     	b	0x100e885d0 <_impl_backend$services$subscription_gate_manifest$$$function__9_iter_subscription_gate_manifests+0x38c>
100e886b8:     	bl	0x1025930f0 <dyld_stub_binder+0x1025930f0>

0000000100e88e28 <_impl_backend$services$subscription_gate_manifest$$$function__10_get_subscription_gate_model_ids>:
100e88e28:     	sub	sp, sp, #0x70
100e88e2c:     	stp	x24, x23, [sp, #0x30]
100e88e30:     	stp	x22, x21, [sp, #0x40]
100e88e34:     	stp	x20, x19, [sp, #0x50]
100e88e38:     	stp	x29, x30, [sp, #0x60]
100e88e3c:     	add	x29, sp, #0x60
100e88e40:     	mov	x19, x0
100e88e44:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100e88e48:     	ldr	x8, [x8, #0x10]
100e88e4c:     	ldr	x8, [x8]
100e88e50:     	str	x8, [sp, #0x28]
100e88e54:     	stp	xzr, xzr, [sp]
100e88e58:     	str	xzr, [sp, #0x10]
100e88e5c:     	adrp	x23, 0x102625000 <__MergedGlobals.107+0x618>
100e88e60:     	ldr	x20, [x23, #0x3f0]
100e88e64:     	adrp	x22, 0x1025d1000 <_global_constants+0x88>
100e88e68:     	cbz	x20, 0x100e88ea8 <_impl_backend$services$subscription_gate_manifest$$$function__10_get_subscription_gate_model_ids+0x80>
100e88e6c:     	ldr	x8, [x20]
100e88e70:     	cmp	x8, #0x2
100e88e74:     	b.lt	0x100e88e84 <_impl_backend$services$subscription_gate_manifest$$$function__10_get_subscription_gate_model_ids+0x5c>
100e88e78:     	sub	x8, x8, #0x1
100e88e7c:     	str	x8, [x20]
100e88e80:     	b	0x100e88ea8 <_impl_backend$services$subscription_gate_manifest$$$function__10_get_subscription_gate_model_ids+0x80>
100e88e84:     	ldr	x9, [x20, #0x10]
100e88e88:     	cbz	x9, 0x100e88ecc <_impl_backend$services$subscription_gate_manifest$$$function__10_get_subscription_gate_model_ids+0xa4>
100e88e8c:     	subs	x8, x8, #0x1
100e88e90:     	str	x8, [x20]
100e88e94:     	b.ne	0x100e88ea8 <_impl_backend$services$subscription_gate_manifest$$$function__10_get_subscription_gate_model_ids+0x80>
100e88e98:     	ldr	x8, [x20, #0x8]
100e88e9c:     	ldr	x8, [x8, #0x30]
100e88ea0:     	mov	x0, x20
100e88ea4:     	blr	x8
100e88ea8:     	adrp	x21, 0x102625000 <__MergedGlobals.107+0x618>
100e88eac:     	add	x21, x21, #0x340
100e88eb0:     	ldr	x1, [x21]
100e88eb4:     	ldr	x2, [x22, #0xe20]
100e88eb8:     	mov	x0, x19
100e88ebc:     	mov	x3, #0x0                ; =0
100e88ec0:     	bl	0x102407d40 <_MAKE_FUNCTION_FRAME>
100e88ec4:     	mov	x20, x0
100e88ec8:     	str	x0, [x21, #0xb0]
100e88ecc:     	ldr	x9, [x19, #0x38]
100e88ed0:     	add	x10, x20, #0x58
100e88ed4:     	ldr	x8, [x9, #0x8]
100e88ed8:     	str	x8, [x20, #0x88]
100e88edc:     	str	x10, [x9, #0x8]
100e88ee0:     	cbz	x8, 0x100e88f2c <_impl_backend$services$subscription_gate_manifest$$$function__10_get_subscription_gate_model_ids+0x104>
100e88ee4:     	ldrb	w9, [x8, #0x45]
100e88ee8:     	cmp	w9, #0x1
100e88eec:     	b.eq	0x100e88f0c <_impl_backend$services$subscription_gate_manifest$$$function__10_get_subscription_gate_model_ids+0xe4>
100e88ef0:     	ldr	x9, [x8, #0x38]
100e88ef4:     	ldr	x10, [x8, #0x20]
100e88ef8:     	ldrsw	x11, [x10, #0xa8]
100e88efc:     	add	x10, x10, x11, lsl #1
100e88f00:     	add	x10, x10, #0xb8
100e88f04:     	cmp	x9, x10
100e88f08:     	b.lo	0x100e88f2c <_impl_backend$services$subscription_gate_manifest$$$function__10_get_subscription_gate_model_ids+0x104>
100e88f0c:     	ldr	x9, [x20, #0x80]
100e88f10:     	cbz	x9, 0x100e88f2c <_impl_backend$services$subscription_gate_manifest$$$function__10_get_subscription_gate_model_ids+0x104>
100e88f14:     	ldr	x8, [x8, #0x28]
100e88f18:     	str	x8, [x9, #0x10]
100e88f1c:     	cbz	x8, 0x100e88f2c <_impl_backend$services$subscription_gate_manifest$$$function__10_get_subscription_gate_model_ids+0x104>
100e88f20:     	ldr	x9, [x8]
100e88f24:     	add	x9, x9, #0x1
100e88f28:     	str	x9, [x8]
100e88f2c:     	str	wzr, [x20, #0x40]
100e88f30:     	ldr	x8, [x20]
100e88f34:     	add	x8, x8, #0x1
100e88f38:     	str	x8, [x20]
100e88f3c:     	bl	0x100e886bc <_module_var_accessor_backend$services$subscription_gate_manifest$SUBSCRIPTION_GATE_MANIFESTS>
100e88f40:     	cbz	x0, 0x100e890dc <_impl_backend$services$subscription_gate_manifest$$$function__10_get_subscription_gate_model_ids+0x2b4>
100e88f44:     	bl	0x1024c43b8 <_MAKE_ITERATOR>
100e88f48:     	cbz	x0, 0x100e89060 <_impl_backend$services$subscription_gate_manifest$$$function__10_get_subscription_gate_model_ids+0x238>
100e88f4c:     	mov	x21, x0
100e88f50:     	bl	0x1024089e8 <_Nuitka_Cell_New0>
100e88f54:     	str	x0, [sp, #0x20]
100e88f58:     	ldr	x1, [x22, #0xe20]
100e88f5c:     	adrp	x8, 0x102625000 <__MergedGlobals.107+0x618>
100e88f60:     	add	x8, x8, #0x2c8
100e88f64:     	ldr	x2, [x8, #0x350]
100e88f68:     	ldr	x3, [x8, #0x378]
100e88f6c:     	ldr	x4, [x8]
100e88f70:     	adrp	x0, 0x100e89000 <_impl_backend$services$subscription_gate_manifest$$$function__10_get_subscription_gate_model_ids+0x1d8>
100e88f74:     	add	x0, x0, #0x2a0
100e88f78:     	add	x5, sp, #0x20
100e88f7c:     	mov	w6, #0x1                ; =1
100e88f80:     	mov	w7, #0x478              ; =1144
100e88f84:     	bl	0x102405f44 <_Nuitka_Generator_New>
100e88f88:     	mov	x22, x0
100e88f8c:     	ldr	x8, [x21]
100e88f90:     	subs	x8, x8, #0x1
100e88f94:     	str	x8, [x21]
100e88f98:     	b.eq	0x100e8901c <_impl_backend$services$subscription_gate_manifest$$$function__10_get_subscription_gate_model_ids+0x1f4>
100e88f9c:     	mov	x0, x22
100e88fa0:     	bl	0x102592d84 <dyld_stub_binder+0x102592d84>
100e88fa4:     	ldr	x8, [x22]
100e88fa8:     	subs	x8, x8, #0x1
100e88fac:     	str	x8, [x22]
100e88fb0:     	b.eq	0x100e89044 <_impl_backend$services$subscription_gate_manifest$$$function__10_get_subscription_gate_model_ids+0x21c>
100e88fb4:     	cbz	x0, 0x100e89060 <_impl_backend$services$subscription_gate_manifest$$$function__10_get_subscription_gate_model_ids+0x238>
100e88fb8:     	ldr	x8, [x19, #0x38]
100e88fbc:     	ldr	x9, [x8, #0x8]
100e88fc0:     	ldp	x19, x9, [x9, #0x28]
100e88fc4:     	str	x9, [x8, #0x8]
100e88fc8:     	mov	w8, #-0x1               ; =-1
100e88fcc:     	str	w8, [x19, #0x40]
100e88fd0:     	ldr	x8, [x19, #0x10]
100e88fd4:     	cbz	x8, 0x100e88fec <_impl_backend$services$subscription_gate_manifest$$$function__10_get_subscription_gate_model_ids+0x1c4>
100e88fd8:     	str	xzr, [x19, #0x10]
100e88fdc:     	ldr	x9, [x8]
100e88fe0:     	subs	x9, x9, #0x1
100e88fe4:     	str	x9, [x8]
100e88fe8:     	b.eq	0x100e890b0 <_impl_backend$services$subscription_gate_manifest$$$function__10_get_subscription_gate_model_ids+0x288>
100e88fec:     	ldr	x8, [x19]
100e88ff0:     	subs	x8, x8, #0x1
100e88ff4:     	str	x8, [x19]
100e88ff8:     	b.ne	0x100e89014 <_impl_backend$services$subscription_gate_manifest$$$function__10_get_subscription_gate_model_ids+0x1ec>
100e88ffc:     	ldr	x8, [x19, #0x8]
100e89000:     	ldr	x8, [x8, #0x30]
100e89004:     	mov	x20, x0
100e89008:     	mov	x0, x19
100e8900c:     	blr	x8
100e89010:     	mov	x0, x20
100e89014:     	str	xzr, [x19, #0x88]
100e89018:     	b	0x100e8924c <_impl_backend$services$subscription_gate_manifest$$$function__10_get_subscription_gate_model_ids+0x424>
100e8901c:     	ldr	x8, [x21, #0x8]
100e89020:     	ldr	x8, [x8, #0x30]
100e89024:     	mov	x0, x21
100e89028:     	blr	x8
100e8902c:     	mov	x0, x22
100e89030:     	bl	0x102592d84 <dyld_stub_binder+0x102592d84>
100e89034:     	ldr	x8, [x22]
100e89038:     	subs	x8, x8, #0x1
100e8903c:     	str	x8, [x22]
100e89040:     	b.ne	0x100e88fb4 <_impl_backend$services$subscription_gate_manifest$$$function__10_get_subscription_gate_model_ids+0x18c>
100e89044:     	ldr	x8, [x22, #0x8]
100e89048:     	ldr	x8, [x8, #0x30]
100e8904c:     	mov	x21, x0
100e89050:     	mov	x0, x22
100e89054:     	blr	x8
100e89058:     	mov	x0, x21
100e8905c:     	cbnz	x21, 0x100e88fb8 <_impl_backend$services$subscription_gate_manifest$$$function__10_get_subscription_gate_model_ids+0x190>
100e89060:     	ldr	q0, [x19, #0x60]
100e89064:     	str	q0, [sp]
100e89068:     	ldr	x21, [x19, #0x70]
100e8906c:     	str	x21, [sp, #0x10]
100e89070:     	stp	xzr, xzr, [x19, #0x68]
100e89074:     	str	xzr, [x19, #0x60]
100e89078:     	mov	w1, #0x75               ; =117
100e8907c:     	cbz	x21, 0x100e890fc <_impl_backend$services$subscription_gate_manifest$$$function__10_get_subscription_gate_model_ids+0x2d4>
100e89080:     	ldr	x8, [x21, #0x18]
100e89084:     	cmp	x8, x20
100e89088:     	b.eq	0x100e89138 <_impl_backend$services$subscription_gate_manifest$$$function__10_get_subscription_gate_model_ids+0x310>
100e8908c:     	mov	x0, x20
100e89090:     	bl	0x102443930 <_MAKE_TRACEBACK>
100e89094:     	str	x21, [x0, #0x10]
100e89098:     	ldr	x8, [x21]
100e8909c:     	add	x8, x8, #0x1
100e890a0:     	str	x8, [x21]
100e890a4:     	ldr	x8, [sp, #0x10]
100e890a8:     	cbnz	x8, 0x100e8910c <_impl_backend$services$subscription_gate_manifest$$$function__10_get_subscription_gate_model_ids+0x2e4>
100e890ac:     	b	0x100e89134 <_impl_backend$services$subscription_gate_manifest$$$function__10_get_subscription_gate_model_ids+0x30c>
100e890b0:     	ldr	x9, [x8, #0x8]
100e890b4:     	ldr	x9, [x9, #0x30]
100e890b8:     	mov	x20, x0
100e890bc:     	mov	x0, x8
100e890c0:     	blr	x9
100e890c4:     	mov	x0, x20
100e890c8:     	ldr	x8, [x19]
100e890cc:     	subs	x8, x8, #0x1
100e890d0:     	str	x8, [x19]
100e890d4:     	b.ne	0x100e89014 <_impl_backend$services$subscription_gate_manifest$$$function__10_get_subscription_gate_model_ids+0x1ec>
100e890d8:     	b	0x100e88ffc <_impl_backend$services$subscription_gate_manifest$$$function__10_get_subscription_gate_model_ids+0x1d4>
100e890dc:     	adrp	x8, 0x102625000 <__MergedGlobals.107+0x618>
100e890e0:     	ldr	x2, [x8, #0x630]
100e890e4:     	mov	x1, sp
100e890e8:     	mov	x0, x19
100e890ec:     	bl	0x10256ea78 <_RAISE_CURRENT_EXCEPTION_NAME_ERROR>
100e890f0:     	mov	w1, #0x77               ; =119
100e890f4:     	ldr	x21, [sp, #0x10]
100e890f8:     	cbnz	x21, 0x100e89080 <_impl_backend$services$subscription_gate_manifest$$$function__10_get_subscription_gate_model_ids+0x258>
100e890fc:     	mov	x0, x20
100e89100:     	bl	0x102443930 <_MAKE_TRACEBACK>
100e89104:     	ldr	x8, [sp, #0x10]
100e89108:     	cbz	x8, 0x100e89134 <_impl_backend$services$subscription_gate_manifest$$$function__10_get_subscription_gate_model_ids+0x30c>
100e8910c:     	ldr	x9, [x8]
100e89110:     	subs	x9, x9, #0x1
100e89114:     	str	x9, [x8]
100e89118:     	b.ne	0x100e89134 <_impl_backend$services$subscription_gate_manifest$$$function__10_get_subscription_gate_model_ids+0x30c>
100e8911c:     	ldr	x9, [x8, #0x8]
100e89120:     	ldr	x9, [x9, #0x30]
100e89124:     	mov	x21, x0
100e89128:     	mov	x0, x8
100e8912c:     	blr	x9
100e89130:     	mov	x0, x21
100e89134:     	str	x0, [sp, #0x10]
100e89138:     	mov	x0, x20
100e8913c:     	mov	x1, #0x0                ; =0
100e89140:     	bl	0x102408294 <_Nuitka_Frame_AttachLocals>
100e89144:     	ldr	x0, [x23, #0x3f0]
100e89148:     	cmp	x20, x0
100e8914c:     	b.ne	0x100e89170 <_impl_backend$services$subscription_gate_manifest$$$function__10_get_subscription_gate_model_ids+0x348>
100e89150:     	ldr	x8, [x0]
100e89154:     	subs	x8, x8, #0x1
100e89158:     	str	x8, [x0]
100e8915c:     	b.ne	0x100e8916c <_impl_backend$services$subscription_gate_manifest$$$function__10_get_subscription_gate_model_ids+0x344>
100e89160:     	ldr	x8, [x0, #0x8]
100e89164:     	ldr	x8, [x8, #0x30]
100e89168:     	blr	x8
100e8916c:     	str	xzr, [x23, #0x3f0]
100e89170:     	ldr	x8, [x19, #0x38]
100e89174:     	ldr	x9, [x8, #0x8]
100e89178:     	ldp	x20, x9, [x9, #0x28]
100e8917c:     	str	x9, [x8, #0x8]
100e89180:     	mov	w8, #-0x1               ; =-1
100e89184:     	str	w8, [x20, #0x40]
100e89188:     	ldr	x0, [x20, #0x10]
100e8918c:     	cbz	x0, 0x100e891a4 <_impl_backend$services$subscription_gate_manifest$$$function__10_get_subscription_gate_model_ids+0x37c>
100e89190:     	str	xzr, [x20, #0x10]
100e89194:     	ldr	x8, [x0]
100e89198:     	subs	x8, x8, #0x1
100e8919c:     	str	x8, [x0]
100e891a0:     	b.eq	0x100e8927c <_impl_backend$services$subscription_gate_manifest$$$function__10_get_subscription_gate_model_ids+0x454>
100e891a4:     	ldr	x8, [x20]
100e891a8:     	subs	x8, x8, #0x1
100e891ac:     	str	x8, [x20]
100e891b0:     	b.ne	0x100e891c4 <_impl_backend$services$subscription_gate_manifest$$$function__10_get_subscription_gate_model_ids+0x39c>
100e891b4:     	ldr	x8, [x20, #0x8]
100e891b8:     	ldr	x8, [x8, #0x30]
100e891bc:     	mov	x0, x20
100e891c0:     	blr	x8
100e891c4:     	str	xzr, [x20, #0x88]
100e891c8:     	ldr	x8, [sp, #0x10]
100e891cc:     	ldp	x0, x21, [x19, #0x60]
100e891d0:     	ldr	x20, [x19, #0x70]
100e891d4:     	ldr	q0, [sp]
100e891d8:     	str	q0, [x19, #0x60]
100e891dc:     	str	x8, [x19, #0x70]
100e891e0:     	cbz	x0, 0x100e89200 <_impl_backend$services$subscription_gate_manifest$$$function__10_get_subscription_gate_model_ids+0x3d8>
100e891e4:     	ldr	x8, [x0]
100e891e8:     	subs	x8, x8, #0x1
100e891ec:     	str	x8, [x0]
100e891f0:     	b.ne	0x100e89200 <_impl_backend$services$subscription_gate_manifest$$$function__10_get_subscription_gate_model_ids+0x3d8>
100e891f4:     	ldr	x8, [x0, #0x8]
100e891f8:     	ldr	x8, [x8, #0x30]
100e891fc:     	blr	x8
100e89200:     	cbz	x21, 0x100e89224 <_impl_backend$services$subscription_gate_manifest$$$function__10_get_subscription_gate_model_ids+0x3fc>
100e89204:     	ldr	x8, [x21]
100e89208:     	subs	x8, x8, #0x1
100e8920c:     	str	x8, [x21]
100e89210:     	b.ne	0x100e89224 <_impl_backend$services$subscription_gate_manifest$$$function__10_get_subscription_gate_model_ids+0x3fc>
100e89214:     	ldr	x8, [x21, #0x8]
100e89218:     	ldr	x8, [x8, #0x30]
100e8921c:     	mov	x0, x21
100e89220:     	blr	x8
100e89224:     	cbz	x20, 0x100e89248 <_impl_backend$services$subscription_gate_manifest$$$function__10_get_subscription_gate_model_ids+0x420>
100e89228:     	ldr	x8, [x20]
100e8922c:     	subs	x8, x8, #0x1
100e89230:     	str	x8, [x20]
100e89234:     	b.ne	0x100e89248 <_impl_backend$services$subscription_gate_manifest$$$function__10_get_subscription_gate_model_ids+0x420>
100e89238:     	ldr	x8, [x20, #0x8]
100e8923c:     	ldr	x8, [x8, #0x30]
100e89240:     	mov	x0, x20
100e89244:     	blr	x8
100e89248:     	mov	x0, #0x0                ; =0
100e8924c:     	ldr	x8, [sp, #0x28]
100e89250:     	adrp	x9, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100e89254:     	ldr	x9, [x9, #0x10]
100e89258:     	ldr	x9, [x9]
100e8925c:     	cmp	x9, x8
100e89260:     	b.ne	0x100e8929c <_impl_backend$services$subscription_gate_manifest$$$function__10_get_subscription_gate_model_ids+0x474>
100e89264:     	ldp	x29, x30, [sp, #0x60]
100e89268:     	ldp	x20, x19, [sp, #0x50]
100e8926c:     	ldp	x22, x21, [sp, #0x40]
100e89270:     	ldp	x24, x23, [sp, #0x30]
100e89274:     	add	sp, sp, #0x70
100e89278:     	ret
100e8927c:     	ldr	x8, [x0, #0x8]
100e89280:     	ldr	x8, [x8, #0x30]
100e89284:     	blr	x8
100e89288:     	ldr	x8, [x20]
100e8928c:     	subs	x8, x8, #0x1
100e89290:     	str	x8, [x20]
100e89294:     	b.ne	0x100e891c4 <_impl_backend$services$subscription_gate_manifest$$$function__10_get_subscription_gate_model_ids+0x39c>
100e89298:     	b	0x100e891b4 <_impl_backend$services$subscription_gate_manifest$$$function__10_get_subscription_gate_model_ids+0x38c>
100e8929c:     	bl	0x1025930f0 <dyld_stub_binder+0x1025930f0>

0000000100e89ec0 <_impl_backend$services$subscription_gate_manifest$$$function__11_get_subscription_gate_model_id_by_key>:
100e89ec0:     	sub	sp, sp, #0xe0
100e89ec4:     	stp	x28, x27, [sp, #0x80]
100e89ec8:     	stp	x26, x25, [sp, #0x90]
100e89ecc:     	stp	x24, x23, [sp, #0xa0]
100e89ed0:     	stp	x22, x21, [sp, #0xb0]
100e89ed4:     	stp	x20, x19, [sp, #0xc0]
100e89ed8:     	stp	x29, x30, [sp, #0xd0]
100e89edc:     	add	x29, sp, #0xd0
100e89ee0:     	mov	x20, x0
100e89ee4:     	ldr	x19, [x2]
100e89ee8:     	stp	xzr, xzr, [sp, #0x60]
100e89eec:     	str	xzr, [sp, #0x70]
100e89ef0:     	adrp	x24, 0x102625000 <__MergedGlobals.107+0x618>
100e89ef4:     	ldr	x21, [x24, #0x400]
100e89ef8:     	cbz	x21, 0x100e89f38 <_impl_backend$services$subscription_gate_manifest$$$function__11_get_subscription_gate_model_id_by_key+0x78>
100e89efc:     	ldr	x8, [x21]
100e89f00:     	cmp	x8, #0x2
100e89f04:     	b.lt	0x100e89f14 <_impl_backend$services$subscription_gate_manifest$$$function__11_get_subscription_gate_model_id_by_key+0x54>
100e89f08:     	sub	x8, x8, #0x1
100e89f0c:     	str	x8, [x21]
100e89f10:     	b	0x100e89f38 <_impl_backend$services$subscription_gate_manifest$$$function__11_get_subscription_gate_model_id_by_key+0x78>
100e89f14:     	ldr	x9, [x21, #0x10]
100e89f18:     	cbz	x9, 0x100e89f60 <_impl_backend$services$subscription_gate_manifest$$$function__11_get_subscription_gate_model_id_by_key+0xa0>
100e89f1c:     	subs	x8, x8, #0x1
100e89f20:     	str	x8, [x21]
100e89f24:     	b.ne	0x100e89f38 <_impl_backend$services$subscription_gate_manifest$$$function__11_get_subscription_gate_model_id_by_key+0x78>
100e89f28:     	ldr	x8, [x21, #0x8]
100e89f2c:     	ldr	x8, [x8, #0x30]
100e89f30:     	mov	x0, x21
100e89f34:     	blr	x8
100e89f38:     	adrp	x22, 0x102625000 <__MergedGlobals.107+0x618>
100e89f3c:     	add	x22, x22, #0x338
100e89f40:     	ldr	x1, [x22]
100e89f44:     	adrp	x8, 0x1025d1000 <_global_constants+0x88>
100e89f48:     	ldr	x2, [x8, #0xe20]
100e89f4c:     	mov	x0, x20
100e89f50:     	mov	w3, #0x18               ; =24
100e89f54:     	bl	0x102407d40 <_MAKE_FUNCTION_FRAME>
100e89f58:     	mov	x21, x0
100e89f5c:     	str	x0, [x22, #0xc8]
100e89f60:     	ldr	x9, [x20, #0x38]
100e89f64:     	add	x10, x21, #0x58
100e89f68:     	ldr	x8, [x9, #0x8]
100e89f6c:     	str	x8, [x21, #0x88]
100e89f70:     	str	x10, [x9, #0x8]
100e89f74:     	cbz	x8, 0x100e89fc0 <_impl_backend$services$subscription_gate_manifest$$$function__11_get_subscription_gate_model_id_by_key+0x100>
100e89f78:     	ldrb	w9, [x8, #0x45]
100e89f7c:     	cmp	w9, #0x1
100e89f80:     	b.eq	0x100e89fa0 <_impl_backend$services$subscription_gate_manifest$$$function__11_get_subscription_gate_model_id_by_key+0xe0>
100e89f84:     	ldr	x9, [x8, #0x38]
100e89f88:     	ldr	x10, [x8, #0x20]
100e89f8c:     	ldrsw	x11, [x10, #0xa8]
100e89f90:     	add	x10, x10, x11, lsl #1
100e89f94:     	add	x10, x10, #0xb8
100e89f98:     	cmp	x9, x10
100e89f9c:     	b.lo	0x100e89fc0 <_impl_backend$services$subscription_gate_manifest$$$function__11_get_subscription_gate_model_id_by_key+0x100>
100e89fa0:     	ldr	x9, [x21, #0x80]
100e89fa4:     	cbz	x9, 0x100e89fc0 <_impl_backend$services$subscription_gate_manifest$$$function__11_get_subscription_gate_model_id_by_key+0x100>
100e89fa8:     	ldr	x8, [x8, #0x28]
100e89fac:     	str	x8, [x9, #0x10]
100e89fb0:     	cbz	x8, 0x100e89fc0 <_impl_backend$services$subscription_gate_manifest$$$function__11_get_subscription_gate_model_id_by_key+0x100>
100e89fb4:     	ldr	x9, [x8]
100e89fb8:     	add	x9, x9, #0x1
100e89fbc:     	str	x9, [x8]
100e89fc0:     	str	wzr, [x21, #0x40]
100e89fc4:     	ldr	x8, [x21]
100e89fc8:     	add	x8, x8, #0x1
100e89fcc:     	str	x8, [x21]
100e89fd0:     	adrp	x28, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100e89fd4:     	ldr	x28, [x28, #0x3a0]
100e89fd8:     	cmp	x19, x28
100e89fdc:     	b.eq	0x100e8a030 <_impl_backend$services$subscription_gate_manifest$$$function__11_get_subscription_gate_model_id_by_key+0x170>
100e89fe0:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100e89fe4:     	ldr	x8, [x8, #0x380]
100e89fe8:     	cmp	x19, x8
100e89fec:     	b.eq	0x100e8a078 <_impl_backend$services$subscription_gate_manifest$$$function__11_get_subscription_gate_model_id_by_key+0x1b8>
100e89ff0:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100e89ff4:     	ldr	x8, [x8, #0x388]
100e89ff8:     	cmp	x19, x8
100e89ffc:     	b.eq	0x100e8a078 <_impl_backend$services$subscription_gate_manifest$$$function__11_get_subscription_gate_model_id_by_key+0x1b8>
100e8a000:     	ldr	x8, [x19, #0x8]
100e8a004:     	ldr	x9, [x8, #0x60]
100e8a008:     	cbz	x9, 0x100e8a038 <_impl_backend$services$subscription_gate_manifest$$$function__11_get_subscription_gate_model_id_by_key+0x178>
100e8a00c:     	ldr	x9, [x9, #0x48]
100e8a010:     	cbz	x9, 0x100e8a038 <_impl_backend$services$subscription_gate_manifest$$$function__11_get_subscription_gate_model_id_by_key+0x178>
100e8a014:     	mov	x0, x19
100e8a018:     	blr	x9
100e8a01c:     	sxtw	x0, w0
100e8a020:     	mov	x8, x19
100e8a024:     	cmp	x0, #0x0
100e8a028:     	b.gt	0x100e8a084 <_impl_backend$services$subscription_gate_manifest$$$function__11_get_subscription_gate_model_id_by_key+0x1c4>
100e8a02c:     	b	0x100e8a074 <_impl_backend$services$subscription_gate_manifest$$$function__11_get_subscription_gate_model_id_by_key+0x1b4>
100e8a030:     	mov	x8, x28
100e8a034:     	b	0x100e8a084 <_impl_backend$services$subscription_gate_manifest$$$function__11_get_subscription_gate_model_id_by_key+0x1c4>
100e8a038:     	ldr	x9, [x8, #0x70]
100e8a03c:     	cbz	x9, 0x100e8a048 <_impl_backend$services$subscription_gate_manifest$$$function__11_get_subscription_gate_model_id_by_key+0x188>
100e8a040:     	ldr	x9, [x9]
100e8a044:     	cbnz	x9, 0x100e8a060 <_impl_backend$services$subscription_gate_manifest$$$function__11_get_subscription_gate_model_id_by_key+0x1a0>
100e8a048:     	ldr	x9, [x8, #0x68]
100e8a04c:     	mov	x8, x19
100e8a050:     	cbz	x9, 0x100e8a084 <_impl_backend$services$subscription_gate_manifest$$$function__11_get_subscription_gate_model_id_by_key+0x1c4>
100e8a054:     	ldr	x9, [x9]
100e8a058:     	mov	x8, x19
100e8a05c:     	cbz	x9, 0x100e8a084 <_impl_backend$services$subscription_gate_manifest$$$function__11_get_subscription_gate_model_id_by_key+0x1c4>
100e8a060:     	mov	x0, x19
100e8a064:     	blr	x9
100e8a068:     	mov	x8, x19
100e8a06c:     	cmp	x0, #0x0
100e8a070:     	b.gt	0x100e8a084 <_impl_backend$services$subscription_gate_manifest$$$function__11_get_subscription_gate_model_id_by_key+0x1c4>
100e8a074:     	cbnz	x0, 0x100e8a104 <_impl_backend$services$subscription_gate_manifest$$$function__11_get_subscription_gate_model_id_by_key+0x244>
100e8a078:     	adrp	x8, 0x1025d0000 <_Nuitka_Loader_Type+0x30>
100e8a07c:     	add	x8, x8, #0xf78
100e8a080:     	ldr	x8, [x8, #0x48]
100e8a084:     	mov	x0, x8
100e8a088:     	bl	0x10256f3f4 <_BUILTIN_UNICODE1>
100e8a08c:     	mov	x22, x0
100e8a090:     	cbz	x0, 0x100e8a108 <_impl_backend$services$subscription_gate_manifest$$$function__11_get_subscription_gate_model_id_by_key+0x248>
100e8a094:     	adrp	x27, 0x102625000 <__MergedGlobals.107+0x618>
100e8a098:     	ldr	x2, [x27, #0x460]
100e8a09c:     	mov	x0, x20
100e8a0a0:     	mov	x1, x22
100e8a0a4:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
100e8a0a8:     	mov	x23, x0
100e8a0ac:     	ldr	x8, [x22]
100e8a0b0:     	subs	x8, x8, #0x1
100e8a0b4:     	str	x8, [x22]
100e8a0b8:     	b.eq	0x100e8a0f0 <_impl_backend$services$subscription_gate_manifest$$$function__11_get_subscription_gate_model_id_by_key+0x230>
100e8a0bc:     	cbz	x23, 0x100e8a104 <_impl_backend$services$subscription_gate_manifest$$$function__11_get_subscription_gate_model_id_by_key+0x244>
100e8a0c0:     	mov	w8, #0x7d               ; =125
100e8a0c4:     	str	w8, [x21, #0x28]
100e8a0c8:     	mov	x0, x20
100e8a0cc:     	mov	x1, x23
100e8a0d0:     	bl	0x102569fa0 <_CALL_FUNCTION_NO_ARGS>
100e8a0d4:     	mov	x22, x0
100e8a0d8:     	ldr	x8, [x23]
100e8a0dc:     	subs	x8, x8, #0x1
100e8a0e0:     	str	x8, [x23]
100e8a0e4:     	b.eq	0x100e8a38c <_impl_backend$services$subscription_gate_manifest$$$function__11_get_subscription_gate_model_id_by_key+0x4cc>
100e8a0e8:     	cbnz	x22, 0x100e8a3a0 <_impl_backend$services$subscription_gate_manifest$$$function__11_get_subscription_gate_model_id_by_key+0x4e0>
100e8a0ec:     	b	0x100e8a108 <_impl_backend$services$subscription_gate_manifest$$$function__11_get_subscription_gate_model_id_by_key+0x248>
100e8a0f0:     	ldr	x8, [x22, #0x8]
100e8a0f4:     	ldr	x8, [x8, #0x30]
100e8a0f8:     	mov	x0, x22
100e8a0fc:     	blr	x8
100e8a100:     	cbnz	x23, 0x100e8a0c0 <_impl_backend$services$subscription_gate_manifest$$$function__11_get_subscription_gate_model_id_by_key+0x200>
100e8a104:     	mov	x22, #0x0               ; =0
100e8a108:     	mov	x25, #0x0               ; =0
100e8a10c:     	ldr	q0, [x20, #0x60]
100e8a110:     	str	q0, [sp, #0x60]
100e8a114:     	ldr	x8, [x20, #0x70]
100e8a118:     	str	x8, [sp, #0x70]
100e8a11c:     	stp	xzr, xzr, [x20, #0x68]
100e8a120:     	str	xzr, [x20, #0x60]
100e8a124:     	mov	w1, #0x7d               ; =125
100e8a128:     	ldr	x23, [sp, #0x70]
100e8a12c:     	cbz	x23, 0x100e8a160 <_impl_backend$services$subscription_gate_manifest$$$function__11_get_subscription_gate_model_id_by_key+0x2a0>
100e8a130:     	ldr	x8, [x23, #0x18]
100e8a134:     	cmp	x8, x21
100e8a138:     	b.eq	0x100e8a19c <_impl_backend$services$subscription_gate_manifest$$$function__11_get_subscription_gate_model_id_by_key+0x2dc>
100e8a13c:     	mov	x0, x21
100e8a140:     	bl	0x102443930 <_MAKE_TRACEBACK>
100e8a144:     	str	x23, [x0, #0x10]
100e8a148:     	ldr	x8, [x23]
100e8a14c:     	add	x8, x8, #0x1
100e8a150:     	str	x8, [x23]
100e8a154:     	ldr	x8, [sp, #0x70]
100e8a158:     	cbnz	x8, 0x100e8a170 <_impl_backend$services$subscription_gate_manifest$$$function__11_get_subscription_gate_model_id_by_key+0x2b0>
100e8a15c:     	b	0x100e8a198 <_impl_backend$services$subscription_gate_manifest$$$function__11_get_subscription_gate_model_id_by_key+0x2d8>
100e8a160:     	mov	x0, x21
100e8a164:     	bl	0x102443930 <_MAKE_TRACEBACK>
100e8a168:     	ldr	x8, [sp, #0x70]
100e8a16c:     	cbz	x8, 0x100e8a198 <_impl_backend$services$subscription_gate_manifest$$$function__11_get_subscription_gate_model_id_by_key+0x2d8>
100e8a170:     	ldr	x9, [x8]
100e8a174:     	subs	x9, x9, #0x1
100e8a178:     	str	x9, [x8]
100e8a17c:     	b.ne	0x100e8a198 <_impl_backend$services$subscription_gate_manifest$$$function__11_get_subscription_gate_model_id_by_key+0x2d8>
100e8a180:     	ldr	x9, [x8, #0x8]
100e8a184:     	ldr	x9, [x9, #0x30]
100e8a188:     	mov	x23, x0
100e8a18c:     	mov	x0, x8
100e8a190:     	blr	x9
100e8a194:     	mov	x0, x23
100e8a198:     	str	x0, [sp, #0x70]
100e8a19c:     	stp	x22, x25, [sp, #0x8]
100e8a1a0:     	str	x19, [sp]
100e8a1a4:     	adrp	x1, 0x102599000 <dyld_stub_binder+0x102599000>
100e8a1a8:     	add	x1, x1, #0x97d
100e8a1ac:     	mov	x0, x21
100e8a1b0:     	bl	0x102408294 <_Nuitka_Frame_AttachLocals>
100e8a1b4:     	ldr	x0, [x24, #0x400]
100e8a1b8:     	cmp	x21, x0
100e8a1bc:     	b.ne	0x100e8a1e0 <_impl_backend$services$subscription_gate_manifest$$$function__11_get_subscription_gate_model_id_by_key+0x320>
100e8a1c0:     	ldr	x8, [x0]
100e8a1c4:     	subs	x8, x8, #0x1
100e8a1c8:     	str	x8, [x0]
100e8a1cc:     	b.ne	0x100e8a1dc <_impl_backend$services$subscription_gate_manifest$$$function__11_get_subscription_gate_model_id_by_key+0x31c>
100e8a1d0:     	ldr	x8, [x0, #0x8]
100e8a1d4:     	ldr	x8, [x8, #0x30]
100e8a1d8:     	blr	x8
100e8a1dc:     	str	xzr, [x24, #0x400]
100e8a1e0:     	ldr	x8, [x20, #0x38]
100e8a1e4:     	ldr	x9, [x8, #0x8]
100e8a1e8:     	ldp	x21, x9, [x9, #0x28]
100e8a1ec:     	str	x9, [x8, #0x8]
100e8a1f0:     	mov	w8, #-0x1               ; =-1
100e8a1f4:     	str	w8, [x21, #0x40]
100e8a1f8:     	ldr	x0, [x21, #0x10]
100e8a1fc:     	cbz	x0, 0x100e8a214 <_impl_backend$services$subscription_gate_manifest$$$function__11_get_subscription_gate_model_id_by_key+0x354>
100e8a200:     	str	xzr, [x21, #0x10]
100e8a204:     	ldr	x8, [x0]
100e8a208:     	subs	x8, x8, #0x1
100e8a20c:     	str	x8, [x0]
100e8a210:     	b.eq	0x100e8a36c <_impl_backend$services$subscription_gate_manifest$$$function__11_get_subscription_gate_model_id_by_key+0x4ac>
100e8a214:     	ldr	x8, [x21]
100e8a218:     	subs	x8, x8, #0x1
100e8a21c:     	str	x8, [x21]
100e8a220:     	b.ne	0x100e8a234 <_impl_backend$services$subscription_gate_manifest$$$function__11_get_subscription_gate_model_id_by_key+0x374>
100e8a224:     	ldr	x8, [x21, #0x8]
100e8a228:     	ldr	x8, [x8, #0x30]
100e8a22c:     	mov	x0, x21
100e8a230:     	blr	x8
100e8a234:     	str	xzr, [x21, #0x88]
100e8a238:     	ldr	q0, [sp, #0x60]
100e8a23c:     	str	q0, [sp, #0x20]
100e8a240:     	ldr	x8, [sp, #0x70]
100e8a244:     	str	x8, [sp, #0x30]
100e8a248:     	stp	xzr, xzr, [sp, #0x60]
100e8a24c:     	str	xzr, [sp, #0x70]
100e8a250:     	cbz	x22, 0x100e8a274 <_impl_backend$services$subscription_gate_manifest$$$function__11_get_subscription_gate_model_id_by_key+0x3b4>
100e8a254:     	ldr	x8, [x22]
100e8a258:     	subs	x8, x8, #0x1
100e8a25c:     	str	x8, [x22]
100e8a260:     	b.ne	0x100e8a274 <_impl_backend$services$subscription_gate_manifest$$$function__11_get_subscription_gate_model_id_by_key+0x3b4>
100e8a264:     	ldr	x8, [x22, #0x8]
100e8a268:     	ldr	x8, [x8, #0x30]
100e8a26c:     	mov	x0, x22
100e8a270:     	blr	x8
100e8a274:     	cbz	x25, 0x100e8a298 <_impl_backend$services$subscription_gate_manifest$$$function__11_get_subscription_gate_model_id_by_key+0x3d8>
100e8a278:     	ldr	x8, [x25]
100e8a27c:     	subs	x8, x8, #0x1
100e8a280:     	str	x8, [x25]
100e8a284:     	b.ne	0x100e8a298 <_impl_backend$services$subscription_gate_manifest$$$function__11_get_subscription_gate_model_id_by_key+0x3d8>
100e8a288:     	ldr	x8, [x25, #0x8]
100e8a28c:     	ldr	x8, [x8, #0x30]
100e8a290:     	mov	x0, x25
100e8a294:     	blr	x8
100e8a298:     	ldr	q0, [sp, #0x20]
100e8a29c:     	str	q0, [sp, #0x60]
100e8a2a0:     	ldr	x8, [sp, #0x30]
100e8a2a4:     	str	x8, [sp, #0x70]
100e8a2a8:     	ldr	x8, [x19]
100e8a2ac:     	subs	x8, x8, #0x1
100e8a2b0:     	str	x8, [x19]
100e8a2b4:     	b.ne	0x100e8a2c8 <_impl_backend$services$subscription_gate_manifest$$$function__11_get_subscription_gate_model_id_by_key+0x408>
100e8a2b8:     	ldr	x8, [x19, #0x8]
100e8a2bc:     	ldr	x8, [x8, #0x30]
100e8a2c0:     	mov	x0, x19
100e8a2c4:     	blr	x8
100e8a2c8:     	ldr	x8, [sp, #0x70]
100e8a2cc:     	ldp	x0, x21, [x20, #0x60]
100e8a2d0:     	ldr	x19, [x20, #0x70]
100e8a2d4:     	ldr	q0, [sp, #0x60]
100e8a2d8:     	str	q0, [x20, #0x60]
100e8a2dc:     	str	x8, [x20, #0x70]
100e8a2e0:     	cbz	x0, 0x100e8a300 <_impl_backend$services$subscription_gate_manifest$$$function__11_get_subscription_gate_model_id_by_key+0x440>
100e8a2e4:     	ldr	x8, [x0]
100e8a2e8:     	subs	x8, x8, #0x1
100e8a2ec:     	str	x8, [x0]
100e8a2f0:     	b.ne	0x100e8a300 <_impl_backend$services$subscription_gate_manifest$$$function__11_get_subscription_gate_model_id_by_key+0x440>
100e8a2f4:     	ldr	x8, [x0, #0x8]
100e8a2f8:     	ldr	x8, [x8, #0x30]
100e8a2fc:     	blr	x8
100e8a300:     	cbz	x21, 0x100e8a324 <_impl_backend$services$subscription_gate_manifest$$$function__11_get_subscription_gate_model_id_by_key+0x464>
100e8a304:     	ldr	x8, [x21]
100e8a308:     	subs	x8, x8, #0x1
100e8a30c:     	str	x8, [x21]
100e8a310:     	b.ne	0x100e8a324 <_impl_backend$services$subscription_gate_manifest$$$function__11_get_subscription_gate_model_id_by_key+0x464>
100e8a314:     	ldr	x8, [x21, #0x8]
100e8a318:     	ldr	x8, [x8, #0x30]
100e8a31c:     	mov	x0, x21
100e8a320:     	blr	x8
100e8a324:     	cbz	x19, 0x100e8a348 <_impl_backend$services$subscription_gate_manifest$$$function__11_get_subscription_gate_model_id_by_key+0x488>
100e8a328:     	ldr	x8, [x19]
100e8a32c:     	subs	x8, x8, #0x1
100e8a330:     	str	x8, [x19]
100e8a334:     	b.ne	0x100e8a348 <_impl_backend$services$subscription_gate_manifest$$$function__11_get_subscription_gate_model_id_by_key+0x488>
100e8a338:     	ldr	x8, [x19, #0x8]
100e8a33c:     	ldr	x8, [x8, #0x30]
100e8a340:     	mov	x0, x19
100e8a344:     	blr	x8
100e8a348:     	mov	x0, #0x0                ; =0
100e8a34c:     	ldp	x29, x30, [sp, #0xd0]
100e8a350:     	ldp	x20, x19, [sp, #0xc0]
100e8a354:     	ldp	x22, x21, [sp, #0xb0]
100e8a358:     	ldp	x24, x23, [sp, #0xa0]
100e8a35c:     	ldp	x26, x25, [sp, #0x90]
100e8a360:     	ldp	x28, x27, [sp, #0x80]
100e8a364:     	add	sp, sp, #0xe0
100e8a368:     	ret
100e8a36c:     	ldr	x8, [x0, #0x8]
100e8a370:     	ldr	x8, [x8, #0x30]
100e8a374:     	blr	x8
100e8a378:     	ldr	x8, [x21]
100e8a37c:     	subs	x8, x8, #0x1
100e8a380:     	str	x8, [x21]
100e8a384:     	b.ne	0x100e8a234 <_impl_backend$services$subscription_gate_manifest$$$function__11_get_subscription_gate_model_id_by_key+0x374>
100e8a388:     	b	0x100e8a224 <_impl_backend$services$subscription_gate_manifest$$$function__11_get_subscription_gate_model_id_by_key+0x364>
100e8a38c:     	ldr	x8, [x23, #0x8]
100e8a390:     	ldr	x8, [x8, #0x30]
100e8a394:     	mov	x0, x23
100e8a398:     	blr	x8
100e8a39c:     	cbz	x22, 0x100e8a108 <_impl_backend$services$subscription_gate_manifest$$$function__11_get_subscription_gate_model_id_by_key+0x248>
100e8a3a0:     	cmp	x22, x28
100e8a3a4:     	b.eq	0x100e8a428 <_impl_backend$services$subscription_gate_manifest$$$function__11_get_subscription_gate_model_id_by_key+0x568>
100e8a3a8:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100e8a3ac:     	ldr	x8, [x8, #0x380]
100e8a3b0:     	cmp	x22, x8
100e8a3b4:     	b.eq	0x100e8a824 <_impl_backend$services$subscription_gate_manifest$$$function__11_get_subscription_gate_model_id_by_key+0x964>
100e8a3b8:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100e8a3bc:     	ldr	x8, [x8, #0x388]
100e8a3c0:     	cmp	x22, x8
100e8a3c4:     	b.eq	0x100e8a824 <_impl_backend$services$subscription_gate_manifest$$$function__11_get_subscription_gate_model_id_by_key+0x964>
100e8a3c8:     	ldr	x8, [x22, #0x8]
100e8a3cc:     	ldr	x9, [x8, #0x60]
100e8a3d0:     	cbz	x9, 0x100e8a3ec <_impl_backend$services$subscription_gate_manifest$$$function__11_get_subscription_gate_model_id_by_key+0x52c>
100e8a3d4:     	ldr	x9, [x9, #0x48]
100e8a3d8:     	cbz	x9, 0x100e8a3ec <_impl_backend$services$subscription_gate_manifest$$$function__11_get_subscription_gate_model_id_by_key+0x52c>
100e8a3dc:     	mov	x0, x22
100e8a3e0:     	blr	x9
100e8a3e4:     	sxtw	x0, w0
100e8a3e8:     	b	0x100e8a420 <_impl_backend$services$subscription_gate_manifest$$$function__11_get_subscription_gate_model_id_by_key+0x560>
100e8a3ec:     	ldr	x9, [x8, #0x70]
100e8a3f0:     	cbz	x9, 0x100e8a408 <_impl_backend$services$subscription_gate_manifest$$$function__11_get_subscription_gate_model_id_by_key+0x548>
100e8a3f4:     	ldr	x9, [x9]
100e8a3f8:     	cbz	x9, 0x100e8a408 <_impl_backend$services$subscription_gate_manifest$$$function__11_get_subscription_gate_model_id_by_key+0x548>
100e8a3fc:     	mov	x0, x22
100e8a400:     	blr	x9
100e8a404:     	b	0x100e8a420 <_impl_backend$services$subscription_gate_manifest$$$function__11_get_subscription_gate_model_id_by_key+0x560>
100e8a408:     	ldr	x8, [x8, #0x68]
100e8a40c:     	cbz	x8, 0x100e8a428 <_impl_backend$services$subscription_gate_manifest$$$function__11_get_subscription_gate_model_id_by_key+0x568>
100e8a410:     	ldr	x8, [x8]
100e8a414:     	cbz	x8, 0x100e8a428 <_impl_backend$services$subscription_gate_manifest$$$function__11_get_subscription_gate_model_id_by_key+0x568>
100e8a418:     	mov	x0, x22
100e8a41c:     	blr	x8
100e8a420:     	cmp	x0, #0x0
100e8a424:     	b.le	0x100e8a7fc <_impl_backend$services$subscription_gate_manifest$$$function__11_get_subscription_gate_model_id_by_key+0x93c>
100e8a428:     	bl	0x100e886bc <_module_var_accessor_backend$services$subscription_gate_manifest$SUBSCRIPTION_GATE_MANIFESTS>
100e8a42c:     	cbz	x0, 0x100e8ad70 <_impl_backend$services$subscription_gate_manifest$$$function__11_get_subscription_gate_model_id_by_key+0xeb0>
100e8a430:     	bl	0x1024c43b8 <_MAKE_ITERATOR>
100e8a434:     	cbz	x0, 0x100e8a7d8 <_impl_backend$services$subscription_gate_manifest$$$function__11_get_subscription_gate_model_id_by_key+0x918>
100e8a438:     	mov	x23, x0
100e8a43c:     	mov	x25, #0x0               ; =0
100e8a440:     	b	0x100e8a450 <_impl_backend$services$subscription_gate_manifest$$$function__11_get_subscription_gate_model_id_by_key+0x590>
100e8a444:     	ldr	x1, [x20, #0x90]
100e8a448:     	mov	x25, x24
100e8a44c:     	cbnz	x1, 0x100e8ad44 <_impl_backend$services$subscription_gate_manifest$$$function__11_get_subscription_gate_model_id_by_key+0xe84>
100e8a450:     	ldr	x8, [x23, #0x8]
100e8a454:     	ldr	x8, [x8, #0xe0]
100e8a458:     	cbz	x8, 0x100e8ab84 <_impl_backend$services$subscription_gate_manifest$$$function__11_get_subscription_gate_model_id_by_key+0xcc4>
100e8a45c:     	mov	x0, x23
100e8a460:     	blr	x8
100e8a464:     	cbz	x0, 0x100e8ab94 <_impl_backend$services$subscription_gate_manifest$$$function__11_get_subscription_gate_model_id_by_key+0xcd4>
100e8a468:     	mov	x24, x0
100e8a46c:     	cbz	x25, 0x100e8a4c0 <_impl_backend$services$subscription_gate_manifest$$$function__11_get_subscription_gate_model_id_by_key+0x600>
100e8a470:     	ldr	x8, [x25]
100e8a474:     	subs	x8, x8, #0x1
100e8a478:     	str	x8, [x25]
100e8a47c:     	b.ne	0x100e8a490 <_impl_backend$services$subscription_gate_manifest$$$function__11_get_subscription_gate_model_id_by_key+0x5d0>
100e8a480:     	ldr	x8, [x25, #0x8]
100e8a484:     	ldr	x8, [x8, #0x30]
100e8a488:     	mov	x0, x25
100e8a48c:     	blr	x8
100e8a490:     	ldr	x8, [x24]
100e8a494:     	add	x8, x8, #0x1
100e8a498:     	str	x8, [x24]
100e8a49c:     	ldr	x8, [x25]
100e8a4a0:     	subs	x8, x8, #0x1
100e8a4a4:     	str	x8, [x25]
100e8a4a8:     	b.ne	0x100e8a4cc <_impl_backend$services$subscription_gate_manifest$$$function__11_get_subscription_gate_model_id_by_key+0x60c>
100e8a4ac:     	ldr	x8, [x25, #0x8]
100e8a4b0:     	ldr	x8, [x8, #0x30]
100e8a4b4:     	mov	x0, x25
100e8a4b8:     	blr	x8
100e8a4bc:     	b	0x100e8a4cc <_impl_backend$services$subscription_gate_manifest$$$function__11_get_subscription_gate_model_id_by_key+0x60c>
100e8a4c0:     	ldr	x8, [x24]
100e8a4c4:     	add	x8, x8, #0x1
100e8a4c8:     	str	x8, [x24]
100e8a4cc:     	adrp	x8, 0x1025d0000 <_Nuitka_Loader_Type+0x30>
100e8a4d0:     	add	x8, x8, #0xf78
100e8a4d4:     	ldr	x2, [x8, #0x160]
100e8a4d8:     	mov	x0, x20
100e8a4dc:     	mov	x1, x24
100e8a4e0:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
100e8a4e4:     	cbz	x0, 0x100e8a738 <_impl_backend$services$subscription_gate_manifest$$$function__11_get_subscription_gate_model_id_by_key+0x878>
100e8a4e8:     	mov	x26, x0
100e8a4ec:     	mov	w8, #0x81               ; =129
100e8a4f0:     	str	w8, [x21, #0x28]
100e8a4f4:     	adrp	x8, 0x102625000 <__MergedGlobals.107+0x618>
100e8a4f8:     	ldr	x2, [x8, #0x540]
100e8a4fc:     	mov	x0, x20
100e8a500:     	mov	x1, x26
100e8a504:     	bl	0x10257083c <_CALL_FUNCTION_WITH_POS_ARGS1>
100e8a508:     	mov	x25, x0
100e8a50c:     	ldr	x8, [x26]
100e8a510:     	subs	x8, x8, #0x1
100e8a514:     	str	x8, [x26]
100e8a518:     	b.ne	0x100e8a52c <_impl_backend$services$subscription_gate_manifest$$$function__11_get_subscription_gate_model_id_by_key+0x66c>
100e8a51c:     	ldr	x8, [x26, #0x8]
100e8a520:     	ldr	x8, [x8, #0x30]
100e8a524:     	mov	x0, x26
100e8a528:     	blr	x8
100e8a52c:     	cbz	x25, 0x100e8a738 <_impl_backend$services$subscription_gate_manifest$$$function__11_get_subscription_gate_model_id_by_key+0x878>
100e8a530:     	cmp	x25, x28
100e8a534:     	b.eq	0x100e8a580 <_impl_backend$services$subscription_gate_manifest$$$function__11_get_subscription_gate_model_id_by_key+0x6c0>
100e8a538:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100e8a53c:     	ldr	x8, [x8, #0x380]
100e8a540:     	cmp	x25, x8
100e8a544:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100e8a548:     	ldr	x8, [x8, #0x388]
100e8a54c:     	ccmp	x25, x8, #0x4, ne
100e8a550:     	b.eq	0x100e8a5d0 <_impl_backend$services$subscription_gate_manifest$$$function__11_get_subscription_gate_model_id_by_key+0x710>
100e8a554:     	ldr	x8, [x25, #0x8]
100e8a558:     	ldr	x9, [x8, #0x60]
100e8a55c:     	cbz	x9, 0x100e8a588 <_impl_backend$services$subscription_gate_manifest$$$function__11_get_subscription_gate_model_id_by_key+0x6c8>
100e8a560:     	ldr	x9, [x9, #0x48]
100e8a564:     	cbz	x9, 0x100e8a588 <_impl_backend$services$subscription_gate_manifest$$$function__11_get_subscription_gate_model_id_by_key+0x6c8>
100e8a568:     	mov	x0, x25
100e8a56c:     	blr	x9
100e8a570:     	sxtw	x0, w0
100e8a574:     	cmp	x0, #0x0
100e8a578:     	b.gt	0x100e8a608 <_impl_backend$services$subscription_gate_manifest$$$function__11_get_subscription_gate_model_id_by_key+0x748>
100e8a57c:     	b	0x100e8a5cc <_impl_backend$services$subscription_gate_manifest$$$function__11_get_subscription_gate_model_id_by_key+0x70c>
100e8a580:     	mov	x25, x28
100e8a584:     	b	0x100e8a608 <_impl_backend$services$subscription_gate_manifest$$$function__11_get_subscription_gate_model_id_by_key+0x748>
100e8a588:     	ldr	x9, [x8, #0x70]
100e8a58c:     	cbz	x9, 0x100e8a5ac <_impl_backend$services$subscription_gate_manifest$$$function__11_get_subscription_gate_model_id_by_key+0x6ec>
100e8a590:     	ldr	x9, [x9]
100e8a594:     	cbz	x9, 0x100e8a5ac <_impl_backend$services$subscription_gate_manifest$$$function__11_get_subscription_gate_model_id_by_key+0x6ec>
100e8a598:     	mov	x0, x25
100e8a59c:     	blr	x9
100e8a5a0:     	cmp	x0, #0x0
100e8a5a4:     	b.gt	0x100e8a608 <_impl_backend$services$subscription_gate_manifest$$$function__11_get_subscription_gate_model_id_by_key+0x748>
100e8a5a8:     	b	0x100e8a5cc <_impl_backend$services$subscription_gate_manifest$$$function__11_get_subscription_gate_model_id_by_key+0x70c>
100e8a5ac:     	ldr	x8, [x8, #0x68]
100e8a5b0:     	cbz	x8, 0x100e8a608 <_impl_backend$services$subscription_gate_manifest$$$function__11_get_subscription_gate_model_id_by_key+0x748>
100e8a5b4:     	ldr	x8, [x8]
100e8a5b8:     	cbz	x8, 0x100e8a608 <_impl_backend$services$subscription_gate_manifest$$$function__11_get_subscription_gate_model_id_by_key+0x748>
100e8a5bc:     	mov	x0, x25
100e8a5c0:     	blr	x8
100e8a5c4:     	cmp	x0, #0x0
100e8a5c8:     	b.gt	0x100e8a608 <_impl_backend$services$subscription_gate_manifest$$$function__11_get_subscription_gate_model_id_by_key+0x748>
100e8a5cc:     	cbnz	x0, 0x100e8ab48 <_impl_backend$services$subscription_gate_manifest$$$function__11_get_subscription_gate_model_id_by_key+0xc88>
100e8a5d0:     	ldr	x8, [x25]
100e8a5d4:     	subs	x8, x8, #0x1
100e8a5d8:     	str	x8, [x25]
100e8a5dc:     	b.ne	0x100e8a5f0 <_impl_backend$services$subscription_gate_manifest$$$function__11_get_subscription_gate_model_id_by_key+0x730>
100e8a5e0:     	ldr	x8, [x25, #0x8]
100e8a5e4:     	ldr	x8, [x8, #0x30]
100e8a5e8:     	mov	x0, x25
100e8a5ec:     	blr	x8
100e8a5f0:     	adrp	x8, 0x1025d0000 <_Nuitka_Loader_Type+0x30>
100e8a5f4:     	add	x8, x8, #0xf78
100e8a5f8:     	ldr	x25, [x8, #0x48]
100e8a5fc:     	ldr	x8, [x25]
100e8a600:     	add	x8, x8, #0x1
100e8a604:     	str	x8, [x25]
100e8a608:     	mov	x0, x25
100e8a60c:     	bl	0x10256f3f4 <_BUILTIN_UNICODE1>
100e8a610:     	mov	x26, x0
100e8a614:     	ldr	x8, [x25]
100e8a618:     	subs	x8, x8, #0x1
100e8a61c:     	str	x8, [x25]
100e8a620:     	b.ne	0x100e8a634 <_impl_backend$services$subscription_gate_manifest$$$function__11_get_subscription_gate_model_id_by_key+0x774>
100e8a624:     	ldr	x8, [x25, #0x8]
100e8a628:     	ldr	x8, [x8, #0x30]
100e8a62c:     	mov	x0, x25
100e8a630:     	blr	x8
100e8a634:     	cbz	x26, 0x100e8a738 <_impl_backend$services$subscription_gate_manifest$$$function__11_get_subscription_gate_model_id_by_key+0x878>
100e8a638:     	ldr	x2, [x27, #0x460]
100e8a63c:     	mov	x0, x20
100e8a640:     	mov	x1, x26
100e8a644:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
100e8a648:     	mov	x25, x0
100e8a64c:     	ldr	x8, [x26]
100e8a650:     	subs	x8, x8, #0x1
100e8a654:     	str	x8, [x26]
100e8a658:     	b.ne	0x100e8a66c <_impl_backend$services$subscription_gate_manifest$$$function__11_get_subscription_gate_model_id_by_key+0x7ac>
100e8a65c:     	ldr	x8, [x26, #0x8]
100e8a660:     	ldr	x8, [x8, #0x30]
100e8a664:     	mov	x0, x26
100e8a668:     	blr	x8
100e8a66c:     	cbz	x25, 0x100e8a738 <_impl_backend$services$subscription_gate_manifest$$$function__11_get_subscription_gate_model_id_by_key+0x878>
100e8a670:     	mov	w8, #0x81               ; =129
100e8a674:     	str	w8, [x21, #0x28]
100e8a678:     	mov	x0, x20
100e8a67c:     	mov	x1, x25
100e8a680:     	bl	0x102569fa0 <_CALL_FUNCTION_NO_ARGS>
100e8a684:     	mov	x26, x0
100e8a688:     	ldr	x8, [x25]
100e8a68c:     	subs	x8, x8, #0x1
100e8a690:     	str	x8, [x25]
100e8a694:     	b.ne	0x100e8a6a8 <_impl_backend$services$subscription_gate_manifest$$$function__11_get_subscription_gate_model_id_by_key+0x7e8>
100e8a698:     	ldr	x8, [x25, #0x8]
100e8a69c:     	ldr	x8, [x8, #0x30]
100e8a6a0:     	mov	x0, x25
100e8a6a4:     	blr	x8
100e8a6a8:     	cbz	x26, 0x100e8a738 <_impl_backend$services$subscription_gate_manifest$$$function__11_get_subscription_gate_model_id_by_key+0x878>
100e8a6ac:     	mov	x0, x26
100e8a6b0:     	mov	x1, x22
100e8a6b4:     	bl	0x10256cdb0 <_RICH_COMPARE_EQ_NBOOL_OBJECT_OBJECT>
100e8a6b8:     	mov	x25, x0
100e8a6bc:     	ldr	x8, [x26]
100e8a6c0:     	subs	x8, x8, #0x1
100e8a6c4:     	str	x8, [x26]
100e8a6c8:     	b.ne	0x100e8a6dc <_impl_backend$services$subscription_gate_manifest$$$function__11_get_subscription_gate_model_id_by_key+0x81c>
100e8a6cc:     	ldr	x8, [x26, #0x8]
100e8a6d0:     	ldr	x8, [x8, #0x30]
100e8a6d4:     	mov	x0, x26
100e8a6d8:     	blr	x8
100e8a6dc:     	cmp	w25, #0x1
100e8a6e0:     	b.eq	0x100e8a944 <_impl_backend$services$subscription_gate_manifest$$$function__11_get_subscription_gate_model_id_by_key+0xa84>
100e8a6e4:     	cmn	w25, #0x1
100e8a6e8:     	b.eq	0x100e8a738 <_impl_backend$services$subscription_gate_manifest$$$function__11_get_subscription_gate_model_id_by_key+0x878>
100e8a6ec:     	ldr	x25, [x20, #0x10]
100e8a6f0:     	ldr	x8, [x25, #0x28]
100e8a6f4:     	add	x8, x8, #0x160
100e8a6f8:     	ldar	w8, [x8]
100e8a6fc:     	cbnz	w8, 0x100e8a70c <_impl_backend$services$subscription_gate_manifest$$$function__11_get_subscription_gate_model_id_by_key+0x84c>
100e8a700:     	add	x8, x25, #0x78
100e8a704:     	ldar	w8, [x8]
100e8a708:     	cbz	w8, 0x100e8a71c <_impl_backend$services$subscription_gate_manifest$$$function__11_get_subscription_gate_model_id_by_key+0x85c>
100e8a70c:     	bl	0x102592f7c <dyld_stub_binder+0x102592f7c>
100e8a710:     	tbz	w0, #0x1f, 0x100e8a71c <_impl_backend$services$subscription_gate_manifest$$$function__11_get_subscription_gate_model_id_by_key+0x85c>
100e8a714:     	ldur	x8, [x20, #0x60]
100e8a718:     	cbnz	x8, 0x100e8ad54 <_impl_backend$services$subscription_gate_manifest$$$function__11_get_subscription_gate_model_id_by_key+0xe94>
100e8a71c:     	add	x8, x25, #0x68
100e8a720:     	ldar	w8, [x8]
100e8a724:     	cbz	w8, 0x100e8a444 <_impl_backend$services$subscription_gate_manifest$$$function__11_get_subscription_gate_model_id_by_key+0x584>
100e8a728:     	bl	0x1025929b8 <dyld_stub_binder+0x1025929b8>
100e8a72c:     	mov	x0, x20
100e8a730:     	bl	0x102592994 <dyld_stub_binder+0x102592994>
100e8a734:     	b	0x100e8a444 <_impl_backend$services$subscription_gate_manifest$$$function__11_get_subscription_gate_model_id_by_key+0x584>
100e8a738:     	ldr	q0, [x20, #0x60]
100e8a73c:     	str	q0, [sp, #0x60]
100e8a740:     	ldr	x8, [x20, #0x70]
100e8a744:     	str	x8, [sp, #0x70]
100e8a748:     	stp	xzr, xzr, [x20, #0x68]
100e8a74c:     	stur	xzr, [x20, #0x60]
100e8a750:     	mov	w1, #0x81               ; =129
100e8a754:     	ldr	q0, [sp, #0x60]
100e8a758:     	str	q0, [sp, #0x40]
100e8a75c:     	ldr	x8, [sp, #0x70]
100e8a760:     	str	x8, [sp, #0x50]
100e8a764:     	stp	xzr, xzr, [sp, #0x68]
100e8a768:     	str	xzr, [sp, #0x60]
100e8a76c:     	ldr	x8, [x24]
100e8a770:     	subs	x8, x8, #0x1
100e8a774:     	str	x8, [x24]
100e8a778:     	b.ne	0x100e8a794 <_impl_backend$services$subscription_gate_manifest$$$function__11_get_subscription_gate_model_id_by_key+0x8d4>
100e8a77c:     	ldr	x8, [x24, #0x8]
100e8a780:     	ldr	x8, [x8, #0x30]
100e8a784:     	mov	x0, x24
100e8a788:     	mov	x25, x1
100e8a78c:     	blr	x8
100e8a790:     	mov	x1, x25
100e8a794:     	mov	x25, x24
100e8a798:     	ldr	x8, [x23]
100e8a79c:     	subs	x8, x8, #0x1
100e8a7a0:     	str	x8, [x23]
100e8a7a4:     	adrp	x24, 0x102625000 <__MergedGlobals.107+0x618>
100e8a7a8:     	b.ne	0x100e8a7c4 <_impl_backend$services$subscription_gate_manifest$$$function__11_get_subscription_gate_model_id_by_key+0x904>
100e8a7ac:     	ldr	x8, [x23, #0x8]
100e8a7b0:     	ldr	x8, [x8, #0x30]
100e8a7b4:     	mov	x0, x23
100e8a7b8:     	mov	x23, x1
100e8a7bc:     	blr	x8
100e8a7c0:     	mov	x1, x23
100e8a7c4:     	ldr	q0, [sp, #0x40]
100e8a7c8:     	str	q0, [sp, #0x60]
100e8a7cc:     	ldr	x8, [sp, #0x50]
100e8a7d0:     	str	x8, [sp, #0x70]
100e8a7d4:     	b	0x100e8a128 <_impl_backend$services$subscription_gate_manifest$$$function__11_get_subscription_gate_model_id_by_key+0x268>
100e8a7d8:     	mov	x25, #0x0               ; =0
100e8a7dc:     	ldr	q0, [x20, #0x60]
100e8a7e0:     	str	q0, [sp, #0x60]
100e8a7e4:     	ldr	x8, [x20, #0x70]
100e8a7e8:     	str	x8, [sp, #0x70]
100e8a7ec:     	stp	xzr, xzr, [x20, #0x68]
100e8a7f0:     	stur	xzr, [x20, #0x60]
100e8a7f4:     	mov	w1, #0x80               ; =128
100e8a7f8:     	b	0x100e8a128 <_impl_backend$services$subscription_gate_manifest$$$function__11_get_subscription_gate_model_id_by_key+0x268>
100e8a7fc:     	cbz	x0, 0x100e8a824 <_impl_backend$services$subscription_gate_manifest$$$function__11_get_subscription_gate_model_id_by_key+0x964>
100e8a800:     	mov	x25, #0x0               ; =0
100e8a804:     	ldr	q0, [x20, #0x60]
100e8a808:     	str	q0, [sp, #0x60]
100e8a80c:     	ldr	x8, [x20, #0x70]
100e8a810:     	str	x8, [sp, #0x70]
100e8a814:     	stp	xzr, xzr, [x20, #0x68]
100e8a818:     	str	xzr, [x20, #0x60]
100e8a81c:     	mov	w1, #0x7e               ; =126
100e8a820:     	b	0x100e8a128 <_impl_backend$services$subscription_gate_manifest$$$function__11_get_subscription_gate_model_id_by_key+0x268>
100e8a824:     	mov	x24, #0x0               ; =0
100e8a828:     	adrp	x8, 0x1025d0000 <_Nuitka_Loader_Type+0x30>
100e8a82c:     	add	x8, x8, #0xf78
100e8a830:     	ldr	x0, [x8, #0x48]
100e8a834:     	ldr	x8, [x0]
100e8a838:     	add	x8, x8, #0x1
100e8a83c:     	str	x8, [x0]
100e8a840:     	ldr	x8, [x20, #0x38]
100e8a844:     	ldr	x9, [x8, #0x8]
100e8a848:     	ldp	x20, x9, [x9, #0x28]
100e8a84c:     	str	x9, [x8, #0x8]
100e8a850:     	mov	w8, #-0x1               ; =-1
100e8a854:     	str	w8, [x20, #0x40]
100e8a858:     	ldr	x8, [x20, #0x10]
100e8a85c:     	mov	x21, x0
100e8a860:     	cbz	x8, 0x100e8a88c <_impl_backend$services$subscription_gate_manifest$$$function__11_get_subscription_gate_model_id_by_key+0x9cc>
100e8a864:     	str	xzr, [x20, #0x10]
100e8a868:     	ldr	x9, [x8]
100e8a86c:     	subs	x9, x9, #0x1
100e8a870:     	str	x9, [x8]
100e8a874:     	b.ne	0x100e8a88c <_impl_backend$services$subscription_gate_manifest$$$function__11_get_subscription_gate_model_id_by_key+0x9cc>
100e8a878:     	ldr	x9, [x8, #0x8]
100e8a87c:     	ldr	x9, [x9, #0x30]
100e8a880:     	mov	x0, x8
100e8a884:     	blr	x9
100e8a888:     	mov	x0, x21
100e8a88c:     	ldr	x8, [x20]
100e8a890:     	subs	x8, x8, #0x1
100e8a894:     	str	x8, [x20]
100e8a898:     	b.eq	0x100e8a8b8 <_impl_backend$services$subscription_gate_manifest$$$function__11_get_subscription_gate_model_id_by_key+0x9f8>
100e8a89c:     	str	xzr, [x20, #0x88]
100e8a8a0:     	ldr	x8, [x22]
100e8a8a4:     	subs	x8, x8, #0x1
100e8a8a8:     	str	x8, [x22]
100e8a8ac:     	b.eq	0x100e8a8e0 <_impl_backend$services$subscription_gate_manifest$$$function__11_get_subscription_gate_model_id_by_key+0xa20>
100e8a8b0:     	cbnz	x24, 0x100e8a8f8 <_impl_backend$services$subscription_gate_manifest$$$function__11_get_subscription_gate_model_id_by_key+0xa38>
100e8a8b4:     	b	0x100e8a91c <_impl_backend$services$subscription_gate_manifest$$$function__11_get_subscription_gate_model_id_by_key+0xa5c>
100e8a8b8:     	ldr	x8, [x20, #0x8]
100e8a8bc:     	ldr	x8, [x8, #0x30]
100e8a8c0:     	mov	x0, x20
100e8a8c4:     	blr	x8
100e8a8c8:     	mov	x0, x21
100e8a8cc:     	str	xzr, [x20, #0x88]
100e8a8d0:     	ldr	x8, [x22]
100e8a8d4:     	subs	x8, x8, #0x1
100e8a8d8:     	str	x8, [x22]
100e8a8dc:     	b.ne	0x100e8a8b0 <_impl_backend$services$subscription_gate_manifest$$$function__11_get_subscription_gate_model_id_by_key+0x9f0>
100e8a8e0:     	ldr	x8, [x22, #0x8]
100e8a8e4:     	ldr	x8, [x8, #0x30]
100e8a8e8:     	mov	x0, x22
100e8a8ec:     	blr	x8
100e8a8f0:     	mov	x0, x21
100e8a8f4:     	cbz	x24, 0x100e8a91c <_impl_backend$services$subscription_gate_manifest$$$function__11_get_subscription_gate_model_id_by_key+0xa5c>
100e8a8f8:     	ldr	x8, [x24]
100e8a8fc:     	subs	x8, x8, #0x1
100e8a900:     	str	x8, [x24]
100e8a904:     	b.ne	0x100e8a91c <_impl_backend$services$subscription_gate_manifest$$$function__11_get_subscription_gate_model_id_by_key+0xa5c>
100e8a908:     	ldr	x8, [x24, #0x8]
100e8a90c:     	ldr	x8, [x8, #0x30]
100e8a910:     	mov	x0, x24
100e8a914:     	blr	x8
100e8a918:     	mov	x0, x21
100e8a91c:     	ldr	x8, [x19]
100e8a920:     	subs	x8, x8, #0x1
100e8a924:     	str	x8, [x19]
100e8a928:     	b.ne	0x100e8a34c <_impl_backend$services$subscription_gate_manifest$$$function__11_get_subscription_gate_model_id_by_key+0x48c>
100e8a92c:     	ldr	x8, [x19, #0x8]
100e8a930:     	ldr	x8, [x8, #0x30]
100e8a934:     	mov	x0, x19
100e8a938:     	blr	x8
100e8a93c:     	mov	x0, x21
100e8a940:     	b	0x100e8a34c <_impl_backend$services$subscription_gate_manifest$$$function__11_get_subscription_gate_model_id_by_key+0x48c>
100e8a944:     	adrp	x28, 0x1025d0000 <_Nuitka_Loader_Type+0x30>
100e8a948:     	add	x28, x28, #0xf78
100e8a94c:     	ldr	x2, [x28, #0x160]
100e8a950:     	mov	x0, x20
100e8a954:     	mov	x1, x24
100e8a958:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
100e8a95c:     	cbz	x0, 0x100e8ab28 <_impl_backend$services$subscription_gate_manifest$$$function__11_get_subscription_gate_model_id_by_key+0xc68>
100e8a960:     	mov	x26, x0
100e8a964:     	mov	w8, #0x82               ; =130
100e8a968:     	str	w8, [x21, #0x28]
100e8a96c:     	adrp	x8, 0x102625000 <__MergedGlobals.107+0x618>
100e8a970:     	ldr	x2, [x8, #0x528]
100e8a974:     	mov	x0, x20
100e8a978:     	mov	x1, x26
100e8a97c:     	bl	0x10257083c <_CALL_FUNCTION_WITH_POS_ARGS1>
100e8a980:     	mov	x25, x0
100e8a984:     	ldr	x8, [x26]
100e8a988:     	subs	x8, x8, #0x1
100e8a98c:     	str	x8, [x26]
100e8a990:     	b.ne	0x100e8a9a4 <_impl_backend$services$subscription_gate_manifest$$$function__11_get_subscription_gate_model_id_by_key+0xae4>
100e8a994:     	ldr	x8, [x26, #0x8]
100e8a998:     	ldr	x8, [x8, #0x30]
100e8a99c:     	mov	x0, x26
100e8a9a0:     	blr	x8
100e8a9a4:     	cbz	x25, 0x100e8ab28 <_impl_backend$services$subscription_gate_manifest$$$function__11_get_subscription_gate_model_id_by_key+0xc68>
100e8a9a8:     	mov	x0, x25
100e8a9ac:     	bl	0x100e7fa98 <_CHECK_IF_TRUE>
100e8a9b0:     	cmp	w0, #0x1
100e8a9b4:     	b.eq	0x100e8aa2c <_impl_backend$services$subscription_gate_manifest$$$function__11_get_subscription_gate_model_id_by_key+0xb6c>
100e8a9b8:     	cmn	w0, #0x1
100e8a9bc:     	b.ne	0x100e8a9fc <_impl_backend$services$subscription_gate_manifest$$$function__11_get_subscription_gate_model_id_by_key+0xb3c>
100e8a9c0:     	ldr	q0, [x20, #0x60]
100e8a9c4:     	str	q0, [sp, #0x60]
100e8a9c8:     	ldr	x8, [x20, #0x70]
100e8a9cc:     	str	x8, [sp, #0x70]
100e8a9d0:     	stp	xzr, xzr, [x20, #0x68]
100e8a9d4:     	stur	xzr, [x20, #0x60]
100e8a9d8:     	ldr	x8, [x25]
100e8a9dc:     	subs	x8, x8, #0x1
100e8a9e0:     	str	x8, [x25]
100e8a9e4:     	b.ne	0x100e8ab40 <_impl_backend$services$subscription_gate_manifest$$$function__11_get_subscription_gate_model_id_by_key+0xc80>
100e8a9e8:     	ldr	x8, [x25, #0x8]
100e8a9ec:     	ldr	x8, [x8, #0x30]
100e8a9f0:     	mov	x0, x25
100e8a9f4:     	blr	x8
100e8a9f8:     	b	0x100e8ab40 <_impl_backend$services$subscription_gate_manifest$$$function__11_get_subscription_gate_model_id_by_key+0xc80>
100e8a9fc:     	ldr	x8, [x25]
100e8aa00:     	subs	x8, x8, #0x1
100e8aa04:     	str	x8, [x25]
100e8aa08:     	b.ne	0x100e8aa1c <_impl_backend$services$subscription_gate_manifest$$$function__11_get_subscription_gate_model_id_by_key+0xb5c>
100e8aa0c:     	ldr	x8, [x25, #0x8]
100e8aa10:     	ldr	x8, [x8, #0x30]
100e8aa14:     	mov	x0, x25
100e8aa18:     	blr	x8
100e8aa1c:     	ldr	x25, [x28, #0x48]
100e8aa20:     	ldr	x8, [x25]
100e8aa24:     	add	x8, x8, #0x1
100e8aa28:     	str	x8, [x25]
100e8aa2c:     	mov	x0, x25
100e8aa30:     	bl	0x10256f3f4 <_BUILTIN_UNICODE1>
100e8aa34:     	mov	x26, x0
100e8aa38:     	ldr	x8, [x25]
100e8aa3c:     	subs	x8, x8, #0x1
100e8aa40:     	str	x8, [x25]
100e8aa44:     	b.ne	0x100e8aa58 <_impl_backend$services$subscription_gate_manifest$$$function__11_get_subscription_gate_model_id_by_key+0xb98>
100e8aa48:     	ldr	x8, [x25, #0x8]
100e8aa4c:     	ldr	x8, [x8, #0x30]
100e8aa50:     	mov	x0, x25
100e8aa54:     	blr	x8
100e8aa58:     	cbz	x26, 0x100e8ab28 <_impl_backend$services$subscription_gate_manifest$$$function__11_get_subscription_gate_model_id_by_key+0xc68>
100e8aa5c:     	ldr	x2, [x27, #0x460]
100e8aa60:     	mov	x0, x20
100e8aa64:     	mov	x1, x26
100e8aa68:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
100e8aa6c:     	mov	x25, x0
100e8aa70:     	ldr	x8, [x26]
100e8aa74:     	subs	x8, x8, #0x1
100e8aa78:     	str	x8, [x26]
100e8aa7c:     	b.ne	0x100e8aa90 <_impl_backend$services$subscription_gate_manifest$$$function__11_get_subscription_gate_model_id_by_key+0xbd0>
100e8aa80:     	ldr	x8, [x26, #0x8]
100e8aa84:     	ldr	x8, [x8, #0x30]
100e8aa88:     	mov	x0, x26
100e8aa8c:     	blr	x8
100e8aa90:     	cbz	x25, 0x100e8ab28 <_impl_backend$services$subscription_gate_manifest$$$function__11_get_subscription_gate_model_id_by_key+0xc68>
100e8aa94:     	mov	w8, #0x82               ; =130
100e8aa98:     	str	w8, [x21, #0x28]
100e8aa9c:     	mov	x0, x20
100e8aaa0:     	mov	x1, x25
100e8aaa4:     	bl	0x102569fa0 <_CALL_FUNCTION_NO_ARGS>
100e8aaa8:     	ldr	x8, [x25]
100e8aaac:     	subs	x8, x8, #0x1
100e8aab0:     	str	x8, [x25]
100e8aab4:     	b.ne	0x100e8aad0 <_impl_backend$services$subscription_gate_manifest$$$function__11_get_subscription_gate_model_id_by_key+0xc10>
100e8aab8:     	ldr	x8, [x25, #0x8]
100e8aabc:     	ldr	x8, [x8, #0x30]
100e8aac0:     	mov	x26, x0
100e8aac4:     	mov	x0, x25
100e8aac8:     	blr	x8
100e8aacc:     	mov	x0, x26
100e8aad0:     	cbz	x0, 0x100e8ab28 <_impl_backend$services$subscription_gate_manifest$$$function__11_get_subscription_gate_model_id_by_key+0xc68>
100e8aad4:     	ldr	x8, [x24]
100e8aad8:     	subs	x8, x8, #0x1
100e8aadc:     	str	x8, [x24]
100e8aae0:     	b.ne	0x100e8aafc <_impl_backend$services$subscription_gate_manifest$$$function__11_get_subscription_gate_model_id_by_key+0xc3c>
100e8aae4:     	ldr	x8, [x24, #0x8]
100e8aae8:     	ldr	x8, [x8, #0x30]
100e8aaec:     	mov	x21, x0
100e8aaf0:     	mov	x0, x24
100e8aaf4:     	blr	x8
100e8aaf8:     	mov	x0, x21
100e8aafc:     	ldr	x8, [x23]
100e8ab00:     	subs	x8, x8, #0x1
100e8ab04:     	str	x8, [x23]
100e8ab08:     	b.ne	0x100e8a840 <_impl_backend$services$subscription_gate_manifest$$$function__11_get_subscription_gate_model_id_by_key+0x980>
100e8ab0c:     	ldr	x8, [x23, #0x8]
100e8ab10:     	ldr	x8, [x8, #0x30]
100e8ab14:     	mov	x21, x0
100e8ab18:     	mov	x0, x23
100e8ab1c:     	blr	x8
100e8ab20:     	mov	x0, x21
100e8ab24:     	b	0x100e8a840 <_impl_backend$services$subscription_gate_manifest$$$function__11_get_subscription_gate_model_id_by_key+0x980>
100e8ab28:     	ldr	q0, [x20, #0x60]
100e8ab2c:     	str	q0, [sp, #0x60]
100e8ab30:     	ldr	x8, [x20, #0x70]
100e8ab34:     	str	x8, [sp, #0x70]
100e8ab38:     	stp	xzr, xzr, [x20, #0x68]
100e8ab3c:     	stur	xzr, [x20, #0x60]
100e8ab40:     	mov	w1, #0x82               ; =130
100e8ab44:     	b	0x100e8a754 <_impl_backend$services$subscription_gate_manifest$$$function__11_get_subscription_gate_model_id_by_key+0x894>
100e8ab48:     	ldr	q0, [x20, #0x60]
100e8ab4c:     	str	q0, [sp, #0x60]
100e8ab50:     	ldr	x8, [x20, #0x70]
100e8ab54:     	str	x8, [sp, #0x70]
100e8ab58:     	stp	xzr, xzr, [x20, #0x68]
100e8ab5c:     	stur	xzr, [x20, #0x60]
100e8ab60:     	ldr	x8, [x25]
100e8ab64:     	subs	x8, x8, #0x1
100e8ab68:     	str	x8, [x25]
100e8ab6c:     	b.ne	0x100e8a750 <_impl_backend$services$subscription_gate_manifest$$$function__11_get_subscription_gate_model_id_by_key+0x890>
100e8ab70:     	ldr	x8, [x25, #0x8]
100e8ab74:     	ldr	x8, [x8, #0x30]
100e8ab78:     	mov	x0, x25
100e8ab7c:     	blr	x8
100e8ab80:     	b	0x100e8a750 <_impl_backend$services$subscription_gate_manifest$$$function__11_get_subscription_gate_model_id_by_key+0x890>
100e8ab84:     	adrp	x0, 0x102599000 <dyld_stub_binder+0x102599000>
100e8ab88:     	add	x0, x0, #0x9c7
100e8ab8c:     	mov	x1, x23
100e8ab90:     	bl	0x102406f00 <_SET_CURRENT_EXCEPTION_TYPE_COMPLAINT>
100e8ab94:     	mov	x0, x20
100e8ab98:     	bl	0x100e81c90 <_CHECK_AND_CLEAR_STOP_ITERATION_OCCURRED>
100e8ab9c:     	tbz	w0, #0x0, 0x100e8acb8 <_impl_backend$services$subscription_gate_manifest$$$function__11_get_subscription_gate_model_id_by_key+0xdf8>
100e8aba0:     	cbz	x25, 0x100e8abc4 <_impl_backend$services$subscription_gate_manifest$$$function__11_get_subscription_gate_model_id_by_key+0xd04>
100e8aba4:     	ldr	x8, [x25]
100e8aba8:     	subs	x8, x8, #0x1
100e8abac:     	str	x8, [x25]
100e8abb0:     	b.ne	0x100e8abc4 <_impl_backend$services$subscription_gate_manifest$$$function__11_get_subscription_gate_model_id_by_key+0xd04>
100e8abb4:     	ldr	x8, [x25, #0x8]
100e8abb8:     	ldr	x8, [x8, #0x30]
100e8abbc:     	mov	x0, x25
100e8abc0:     	blr	x8
100e8abc4:     	ldr	x8, [x23]
100e8abc8:     	subs	x8, x8, #0x1
100e8abcc:     	str	x8, [x23]
100e8abd0:     	adrp	x26, 0x1025d0000 <_Nuitka_Loader_Type+0x30>
100e8abd4:     	add	x26, x26, #0xf78
100e8abd8:     	b.ne	0x100e8abec <_impl_backend$services$subscription_gate_manifest$$$function__11_get_subscription_gate_model_id_by_key+0xd2c>
100e8abdc:     	ldr	x8, [x23, #0x8]
100e8abe0:     	ldr	x8, [x8, #0x30]
100e8abe4:     	mov	x0, x23
100e8abe8:     	blr	x8
100e8abec:     	adrp	x8, 0x102625000 <__MergedGlobals.107+0x618>
100e8abf0:     	ldr	x24, [x8, #0x648]
100e8abf4:     	mov	x0, x20
100e8abf8:     	mov	w1, #0x2                ; =2
100e8abfc:     	bl	0x102416350 <_MAKE_TUPLE_EMPTY>
100e8ac00:     	mov	x23, x0
100e8ac04:     	ldr	x8, [x24]
100e8ac08:     	add	x8, x8, #0x1
100e8ac0c:     	str	x8, [x24]
100e8ac10:     	str	x24, [x0, #0x18]
100e8ac14:     	ldr	x2, [x26, #0x48]
100e8ac18:     	mov	x0, x20
100e8ac1c:     	mov	x1, x22
100e8ac20:     	bl	0x10241882c <_BUILTIN_FORMAT>
100e8ac24:     	cbz	x0, 0x100e8ad00 <_impl_backend$services$subscription_gate_manifest$$$function__11_get_subscription_gate_model_id_by_key+0xe40>
100e8ac28:     	str	x0, [x23, #0x20]
100e8ac2c:     	ldr	x0, [x26, #0x48]
100e8ac30:     	mov	x1, x23
100e8ac34:     	bl	0x102592ee0 <dyld_stub_binder+0x102592ee0>
100e8ac38:     	mov	x24, x0
100e8ac3c:     	ldr	x8, [x23]
100e8ac40:     	subs	x8, x8, #0x1
100e8ac44:     	str	x8, [x23]
100e8ac48:     	b.ne	0x100e8ac5c <_impl_backend$services$subscription_gate_manifest$$$function__11_get_subscription_gate_model_id_by_key+0xd9c>
100e8ac4c:     	ldr	x8, [x23, #0x8]
100e8ac50:     	ldr	x8, [x8, #0x30]
100e8ac54:     	mov	x0, x23
100e8ac58:     	blr	x8
100e8ac5c:     	mov	w8, #0x83               ; =131
100e8ac60:     	str	w8, [x21, #0x28]
100e8ac64:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100e8ac68:     	ldr	x8, [x8, #0x130]
100e8ac6c:     	ldr	x1, [x8]
100e8ac70:     	mov	x0, x20
100e8ac74:     	mov	x2, x24
100e8ac78:     	bl	0x10256a528 <_CALL_FUNCTION_WITH_SINGLE_ARG>
100e8ac7c:     	ldr	x8, [x24]
100e8ac80:     	subs	x8, x8, #0x1
100e8ac84:     	str	x8, [x24]
100e8ac88:     	b.ne	0x100e8aca4 <_impl_backend$services$subscription_gate_manifest$$$function__11_get_subscription_gate_model_id_by_key+0xde4>
100e8ac8c:     	ldr	x8, [x24, #0x8]
100e8ac90:     	ldr	x8, [x8, #0x30]
100e8ac94:     	mov	x23, x0
100e8ac98:     	mov	x0, x24
100e8ac9c:     	blr	x8
100e8aca0:     	mov	x0, x23
100e8aca4:     	str	x0, [sp, #0x60]
100e8aca8:     	add	x1, sp, #0x60
100e8acac:     	mov	x0, x20
100e8acb0:     	bl	0x102413e7c <_RAISE_EXCEPTION_WITH_TYPE>
100e8acb4:     	b	0x100e8ad38 <_impl_backend$services$subscription_gate_manifest$$$function__11_get_subscription_gate_model_id_by_key+0xe78>
100e8acb8:     	ldr	q0, [x20, #0x60]
100e8acbc:     	str	q0, [sp, #0x60]
100e8acc0:     	ldr	x8, [x20, #0x70]
100e8acc4:     	stp	xzr, xzr, [x20, #0x68]
100e8acc8:     	stur	xzr, [x20, #0x60]
100e8accc:     	str	x8, [sp, #0x50]
100e8acd0:     	ldr	q0, [sp, #0x60]
100e8acd4:     	str	q0, [sp, #0x40]
100e8acd8:     	stp	xzr, xzr, [sp, #0x68]
100e8acdc:     	str	xzr, [sp, #0x60]
100e8ace0:     	mov	w1, #0x80               ; =128
100e8ace4:     	cbz	x25, 0x100e8a798 <_impl_backend$services$subscription_gate_manifest$$$function__11_get_subscription_gate_model_id_by_key+0x8d8>
100e8ace8:     	mov	x24, x25
100e8acec:     	ldr	x8, [x25]
100e8acf0:     	subs	x8, x8, #0x1
100e8acf4:     	str	x8, [x25]
100e8acf8:     	b.ne	0x100e8a794 <_impl_backend$services$subscription_gate_manifest$$$function__11_get_subscription_gate_model_id_by_key+0x8d4>
100e8acfc:     	b	0x100e8a77c <_impl_backend$services$subscription_gate_manifest$$$function__11_get_subscription_gate_model_id_by_key+0x8bc>
100e8ad00:     	ldr	q0, [x20, #0x60]
100e8ad04:     	str	q0, [sp, #0x60]
100e8ad08:     	ldr	x8, [x20, #0x70]
100e8ad0c:     	str	x8, [sp, #0x70]
100e8ad10:     	stp	xzr, xzr, [x20, #0x68]
100e8ad14:     	stur	xzr, [x20, #0x60]
100e8ad18:     	ldr	x8, [x23]
100e8ad1c:     	subs	x8, x8, #0x1
100e8ad20:     	str	x8, [x23]
100e8ad24:     	b.ne	0x100e8ad38 <_impl_backend$services$subscription_gate_manifest$$$function__11_get_subscription_gate_model_id_by_key+0xe78>
100e8ad28:     	ldr	x8, [x23, #0x8]
100e8ad2c:     	ldr	x8, [x8, #0x30]
100e8ad30:     	mov	x0, x23
100e8ad34:     	blr	x8
100e8ad38:     	mov	w1, #0x83               ; =131
100e8ad3c:     	adrp	x24, 0x102625000 <__MergedGlobals.107+0x618>
100e8ad40:     	b	0x100e8a128 <_impl_backend$services$subscription_gate_manifest$$$function__11_get_subscription_gate_model_id_by_key+0x268>
100e8ad44:     	str	xzr, [x20, #0x90]
100e8ad48:     	mov	x0, x20
100e8ad4c:     	bl	0x100e81f54 <_SET_CURRENT_EXCEPTION_TYPE0>
100e8ad50:     	ldr	x8, [x20, #0x60]
100e8ad54:     	str	x8, [sp, #0x60]
100e8ad58:     	ldur	q0, [x20, #0x68]
100e8ad5c:     	stur	q0, [sp, #0x68]
100e8ad60:     	stp	xzr, xzr, [x20, #0x60]
100e8ad64:     	stur	xzr, [x20, #0x70]
100e8ad68:     	mov	w1, #0x80               ; =128
100e8ad6c:     	b	0x100e8a754 <_impl_backend$services$subscription_gate_manifest$$$function__11_get_subscription_gate_model_id_by_key+0x894>
100e8ad70:     	adrp	x8, 0x102625000 <__MergedGlobals.107+0x618>
100e8ad74:     	ldr	x2, [x8, #0x630]
100e8ad78:     	add	x1, sp, #0x60
100e8ad7c:     	mov	x0, x20
100e8ad80:     	bl	0x10256ea78 <_RAISE_CURRENT_EXCEPTION_NAME_ERROR>
100e8ad84:     	mov	x25, #0x0               ; =0
100e8ad88:     	b	0x100e8a7f4 <_impl_backend$services$subscription_gate_manifest$$$function__11_get_subscription_gate_model_id_by_key+0x934>

0000000100e8ad8c <_impl_backend$services$subscription_gate_manifest$$$function__12_get_subscription_gate_model_name_map>:
100e8ad8c:     	sub	sp, sp, #0xc0
100e8ad90:     	stp	x28, x27, [sp, #0x60]
100e8ad94:     	stp	x26, x25, [sp, #0x70]
100e8ad98:     	stp	x24, x23, [sp, #0x80]
100e8ad9c:     	stp	x22, x21, [sp, #0x90]
100e8ada0:     	stp	x20, x19, [sp, #0xa0]
100e8ada4:     	stp	x29, x30, [sp, #0xb0]
100e8ada8:     	add	x29, sp, #0xb0
100e8adac:     	mov	x19, x0
100e8adb0:     	stp	xzr, xzr, [sp, #0x40]
100e8adb4:     	str	xzr, [sp, #0x50]
100e8adb8:     	adrp	x26, 0x102625000 <__MergedGlobals.107+0x618>
100e8adbc:     	ldr	x20, [x26, #0x408]
100e8adc0:     	cbz	x20, 0x100e8ae00 <_impl_backend$services$subscription_gate_manifest$$$function__12_get_subscription_gate_model_name_map+0x74>
100e8adc4:     	ldr	x8, [x20]
100e8adc8:     	cmp	x8, #0x2
100e8adcc:     	b.lt	0x100e8addc <_impl_backend$services$subscription_gate_manifest$$$function__12_get_subscription_gate_model_name_map+0x50>
100e8add0:     	sub	x8, x8, #0x1
100e8add4:     	str	x8, [x20]
100e8add8:     	b	0x100e8ae00 <_impl_backend$services$subscription_gate_manifest$$$function__12_get_subscription_gate_model_name_map+0x74>
100e8addc:     	ldr	x9, [x20, #0x10]
100e8ade0:     	cbz	x9, 0x100e8ae28 <_impl_backend$services$subscription_gate_manifest$$$function__12_get_subscription_gate_model_name_map+0x9c>
100e8ade4:     	subs	x8, x8, #0x1
100e8ade8:     	str	x8, [x20]
100e8adec:     	b.ne	0x100e8ae00 <_impl_backend$services$subscription_gate_manifest$$$function__12_get_subscription_gate_model_name_map+0x74>
100e8adf0:     	ldr	x8, [x20, #0x8]
100e8adf4:     	ldr	x8, [x8, #0x30]
100e8adf8:     	mov	x0, x20
100e8adfc:     	blr	x8
100e8ae00:     	adrp	x21, 0x102625000 <__MergedGlobals.107+0x618>
100e8ae04:     	add	x21, x21, #0x348
100e8ae08:     	ldr	x1, [x21]
100e8ae0c:     	adrp	x8, 0x1025d1000 <_global_constants+0x88>
100e8ae10:     	ldr	x2, [x8, #0xe20]
100e8ae14:     	mov	x0, x19
100e8ae18:     	mov	x3, #0x0                ; =0
100e8ae1c:     	bl	0x102407d40 <_MAKE_FUNCTION_FRAME>
100e8ae20:     	mov	x20, x0
100e8ae24:     	str	x0, [x21, #0xc0]
100e8ae28:     	ldr	x9, [x19, #0x38]
100e8ae2c:     	add	x10, x20, #0x58
100e8ae30:     	ldr	x8, [x9, #0x8]
100e8ae34:     	str	x8, [x20, #0x88]
100e8ae38:     	str	x10, [x9, #0x8]
100e8ae3c:     	cbz	x8, 0x100e8ae88 <_impl_backend$services$subscription_gate_manifest$$$function__12_get_subscription_gate_model_name_map+0xfc>
100e8ae40:     	ldrb	w9, [x8, #0x45]
100e8ae44:     	cmp	w9, #0x1
100e8ae48:     	b.eq	0x100e8ae68 <_impl_backend$services$subscription_gate_manifest$$$function__12_get_subscription_gate_model_name_map+0xdc>
100e8ae4c:     	ldr	x9, [x8, #0x38]
100e8ae50:     	ldr	x10, [x8, #0x20]
100e8ae54:     	ldrsw	x11, [x10, #0xa8]
100e8ae58:     	add	x10, x10, x11, lsl #1
100e8ae5c:     	add	x10, x10, #0xb8
100e8ae60:     	cmp	x9, x10
100e8ae64:     	b.lo	0x100e8ae88 <_impl_backend$services$subscription_gate_manifest$$$function__12_get_subscription_gate_model_name_map+0xfc>
100e8ae68:     	ldr	x9, [x20, #0x80]
100e8ae6c:     	cbz	x9, 0x100e8ae88 <_impl_backend$services$subscription_gate_manifest$$$function__12_get_subscription_gate_model_name_map+0xfc>
100e8ae70:     	ldr	x8, [x8, #0x28]
100e8ae74:     	str	x8, [x9, #0x10]
100e8ae78:     	cbz	x8, 0x100e8ae88 <_impl_backend$services$subscription_gate_manifest$$$function__12_get_subscription_gate_model_name_map+0xfc>
100e8ae7c:     	ldr	x9, [x8]
100e8ae80:     	add	x9, x9, #0x1
100e8ae84:     	str	x9, [x8]
100e8ae88:     	str	wzr, [x20, #0x40]
100e8ae8c:     	ldr	x8, [x20]
100e8ae90:     	add	x8, x8, #0x1
100e8ae94:     	str	x8, [x20]
100e8ae98:     	bl	0x100e886bc <_module_var_accessor_backend$services$subscription_gate_manifest$SUBSCRIPTION_GATE_MANIFESTS>
100e8ae9c:     	cbz	x0, 0x100e8bbdc <_impl_backend$services$subscription_gate_manifest$$$function__12_get_subscription_gate_model_name_map+0xe50>
100e8aea0:     	bl	0x1024c43b8 <_MAKE_ITERATOR>
100e8aea4:     	cbz	x0, 0x100e8b758 <_impl_backend$services$subscription_gate_manifest$$$function__12_get_subscription_gate_model_name_map+0x9cc>
100e8aea8:     	mov	x22, x0
100e8aeac:     	mov	x0, x19
100e8aeb0:     	bl	0x10240c230 <_MAKE_DICT_EMPTY>
100e8aeb4:     	mov	x21, x0
100e8aeb8:     	mov	x24, #0x0               ; =0
100e8aebc:     	adrp	x28, 0x1025d0000 <_Nuitka_Loader_Type+0x30>
100e8aec0:     	add	x28, x28, #0xf78
100e8aec4:     	adrp	x27, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100e8aec8:     	ldr	x27, [x27, #0x3a0]
100e8aecc:     	ldr	x8, [x22, #0x8]
100e8aed0:     	ldr	x8, [x8, #0xe0]
100e8aed4:     	cbz	x8, 0x100e8ba90 <_impl_backend$services$subscription_gate_manifest$$$function__12_get_subscription_gate_model_name_map+0xd04>
100e8aed8:     	mov	x0, x22
100e8aedc:     	blr	x8
100e8aee0:     	cbz	x0, 0x100e8baa0 <_impl_backend$services$subscription_gate_manifest$$$function__12_get_subscription_gate_model_name_map+0xd14>
100e8aee4:     	mov	x23, x0
100e8aee8:     	cbz	x24, 0x100e8af3c <_impl_backend$services$subscription_gate_manifest$$$function__12_get_subscription_gate_model_name_map+0x1b0>
100e8aeec:     	ldr	x8, [x24]
100e8aef0:     	subs	x8, x8, #0x1
100e8aef4:     	str	x8, [x24]
100e8aef8:     	b.ne	0x100e8af0c <_impl_backend$services$subscription_gate_manifest$$$function__12_get_subscription_gate_model_name_map+0x180>
100e8aefc:     	ldr	x8, [x24, #0x8]
100e8af00:     	ldr	x8, [x8, #0x30]
100e8af04:     	mov	x0, x24
100e8af08:     	blr	x8
100e8af0c:     	ldr	x8, [x23]
100e8af10:     	add	x8, x8, #0x1
100e8af14:     	str	x8, [x23]
100e8af18:     	ldr	x8, [x24]
100e8af1c:     	subs	x8, x8, #0x1
100e8af20:     	str	x8, [x24]
100e8af24:     	b.ne	0x100e8af48 <_impl_backend$services$subscription_gate_manifest$$$function__12_get_subscription_gate_model_name_map+0x1bc>
100e8af28:     	ldr	x8, [x24, #0x8]
100e8af2c:     	ldr	x8, [x8, #0x30]
100e8af30:     	mov	x0, x24
100e8af34:     	blr	x8
100e8af38:     	b	0x100e8af48 <_impl_backend$services$subscription_gate_manifest$$$function__12_get_subscription_gate_model_name_map+0x1bc>
100e8af3c:     	ldr	x8, [x23]
100e8af40:     	add	x8, x8, #0x1
100e8af44:     	str	x8, [x23]
100e8af48:     	ldr	x2, [x28, #0x160]
100e8af4c:     	mov	x0, x19
100e8af50:     	mov	x1, x23
100e8af54:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
100e8af58:     	cbz	x0, 0x100e8b690 <_impl_backend$services$subscription_gate_manifest$$$function__12_get_subscription_gate_model_name_map+0x904>
100e8af5c:     	mov	x25, x0
100e8af60:     	mov	w8, #0x8a               ; =138
100e8af64:     	str	w8, [x20, #0x28]
100e8af68:     	adrp	x8, 0x102625000 <__MergedGlobals.107+0x618>
100e8af6c:     	ldr	x2, [x8, #0x528]
100e8af70:     	mov	x0, x19
100e8af74:     	mov	x1, x25
100e8af78:     	bl	0x10257083c <_CALL_FUNCTION_WITH_POS_ARGS1>
100e8af7c:     	mov	x24, x0
100e8af80:     	ldr	x8, [x25]
100e8af84:     	subs	x8, x8, #0x1
100e8af88:     	str	x8, [x25]
100e8af8c:     	b.ne	0x100e8afa0 <_impl_backend$services$subscription_gate_manifest$$$function__12_get_subscription_gate_model_name_map+0x214>
100e8af90:     	ldr	x8, [x25, #0x8]
100e8af94:     	ldr	x8, [x8, #0x30]
100e8af98:     	mov	x0, x25
100e8af9c:     	blr	x8
100e8afa0:     	cbz	x24, 0x100e8b690 <_impl_backend$services$subscription_gate_manifest$$$function__12_get_subscription_gate_model_name_map+0x904>
100e8afa4:     	cmp	x24, x27
100e8afa8:     	b.eq	0x100e8aff4 <_impl_backend$services$subscription_gate_manifest$$$function__12_get_subscription_gate_model_name_map+0x268>
100e8afac:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100e8afb0:     	ldr	x8, [x8, #0x380]
100e8afb4:     	cmp	x24, x8
100e8afb8:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100e8afbc:     	ldr	x8, [x8, #0x388]
100e8afc0:     	ccmp	x24, x8, #0x4, ne
100e8afc4:     	b.eq	0x100e8b044 <_impl_backend$services$subscription_gate_manifest$$$function__12_get_subscription_gate_model_name_map+0x2b8>
100e8afc8:     	ldr	x8, [x24, #0x8]
100e8afcc:     	ldr	x9, [x8, #0x60]
100e8afd0:     	cbz	x9, 0x100e8affc <_impl_backend$services$subscription_gate_manifest$$$function__12_get_subscription_gate_model_name_map+0x270>
100e8afd4:     	ldr	x9, [x9, #0x48]
100e8afd8:     	cbz	x9, 0x100e8affc <_impl_backend$services$subscription_gate_manifest$$$function__12_get_subscription_gate_model_name_map+0x270>
100e8afdc:     	mov	x0, x24
100e8afe0:     	blr	x9
100e8afe4:     	sxtw	x0, w0
100e8afe8:     	cmp	x0, #0x0
100e8afec:     	b.gt	0x100e8b074 <_impl_backend$services$subscription_gate_manifest$$$function__12_get_subscription_gate_model_name_map+0x2e8>
100e8aff0:     	b	0x100e8b040 <_impl_backend$services$subscription_gate_manifest$$$function__12_get_subscription_gate_model_name_map+0x2b4>
100e8aff4:     	mov	x24, x27
100e8aff8:     	b	0x100e8b074 <_impl_backend$services$subscription_gate_manifest$$$function__12_get_subscription_gate_model_name_map+0x2e8>
100e8affc:     	ldr	x9, [x8, #0x70]
100e8b000:     	cbz	x9, 0x100e8b020 <_impl_backend$services$subscription_gate_manifest$$$function__12_get_subscription_gate_model_name_map+0x294>
100e8b004:     	ldr	x9, [x9]
100e8b008:     	cbz	x9, 0x100e8b020 <_impl_backend$services$subscription_gate_manifest$$$function__12_get_subscription_gate_model_name_map+0x294>
100e8b00c:     	mov	x0, x24
100e8b010:     	blr	x9
100e8b014:     	cmp	x0, #0x0
100e8b018:     	b.gt	0x100e8b074 <_impl_backend$services$subscription_gate_manifest$$$function__12_get_subscription_gate_model_name_map+0x2e8>
100e8b01c:     	b	0x100e8b040 <_impl_backend$services$subscription_gate_manifest$$$function__12_get_subscription_gate_model_name_map+0x2b4>
100e8b020:     	ldr	x8, [x8, #0x68]
100e8b024:     	cbz	x8, 0x100e8b074 <_impl_backend$services$subscription_gate_manifest$$$function__12_get_subscription_gate_model_name_map+0x2e8>
100e8b028:     	ldr	x8, [x8]
100e8b02c:     	cbz	x8, 0x100e8b074 <_impl_backend$services$subscription_gate_manifest$$$function__12_get_subscription_gate_model_name_map+0x2e8>
100e8b030:     	mov	x0, x24
100e8b034:     	blr	x8
100e8b038:     	cmp	x0, #0x0
100e8b03c:     	b.gt	0x100e8b074 <_impl_backend$services$subscription_gate_manifest$$$function__12_get_subscription_gate_model_name_map+0x2e8>
100e8b040:     	cbnz	x0, 0x100e8b9b8 <_impl_backend$services$subscription_gate_manifest$$$function__12_get_subscription_gate_model_name_map+0xc2c>
100e8b044:     	ldr	x8, [x24]
100e8b048:     	subs	x8, x8, #0x1
100e8b04c:     	str	x8, [x24]
100e8b050:     	b.ne	0x100e8b064 <_impl_backend$services$subscription_gate_manifest$$$function__12_get_subscription_gate_model_name_map+0x2d8>
100e8b054:     	ldr	x8, [x24, #0x8]
100e8b058:     	ldr	x8, [x8, #0x30]
100e8b05c:     	mov	x0, x24
100e8b060:     	blr	x8
100e8b064:     	ldr	x24, [x28, #0x48]
100e8b068:     	ldr	x8, [x24]
100e8b06c:     	add	x8, x8, #0x1
100e8b070:     	str	x8, [x24]
100e8b074:     	mov	x0, x24
100e8b078:     	bl	0x10256f3f4 <_BUILTIN_UNICODE1>
100e8b07c:     	mov	x25, x0
100e8b080:     	ldr	x8, [x24]
100e8b084:     	subs	x8, x8, #0x1
100e8b088:     	str	x8, [x24]
100e8b08c:     	b.ne	0x100e8b0a0 <_impl_backend$services$subscription_gate_manifest$$$function__12_get_subscription_gate_model_name_map+0x314>
100e8b090:     	ldr	x8, [x24, #0x8]
100e8b094:     	ldr	x8, [x8, #0x30]
100e8b098:     	mov	x0, x24
100e8b09c:     	blr	x8
100e8b0a0:     	cbz	x25, 0x100e8b690 <_impl_backend$services$subscription_gate_manifest$$$function__12_get_subscription_gate_model_name_map+0x904>
100e8b0a4:     	adrp	x8, 0x102625000 <__MergedGlobals.107+0x618>
100e8b0a8:     	ldr	x2, [x8, #0x460]
100e8b0ac:     	mov	x0, x19
100e8b0b0:     	mov	x1, x25
100e8b0b4:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
100e8b0b8:     	mov	x26, x0
100e8b0bc:     	ldr	x8, [x25]
100e8b0c0:     	subs	x8, x8, #0x1
100e8b0c4:     	str	x8, [x25]
100e8b0c8:     	b.ne	0x100e8b0dc <_impl_backend$services$subscription_gate_manifest$$$function__12_get_subscription_gate_model_name_map+0x350>
100e8b0cc:     	ldr	x8, [x25, #0x8]
100e8b0d0:     	ldr	x8, [x8, #0x30]
100e8b0d4:     	mov	x0, x25
100e8b0d8:     	blr	x8
100e8b0dc:     	cbz	x26, 0x100e8b690 <_impl_backend$services$subscription_gate_manifest$$$function__12_get_subscription_gate_model_name_map+0x904>
100e8b0e0:     	mov	w8, #0x8a               ; =138
100e8b0e4:     	str	w8, [x20, #0x28]
100e8b0e8:     	mov	x0, x19
100e8b0ec:     	mov	x1, x26
100e8b0f0:     	bl	0x102569fa0 <_CALL_FUNCTION_NO_ARGS>
100e8b0f4:     	mov	x24, x0
100e8b0f8:     	ldr	x8, [x26]
100e8b0fc:     	subs	x8, x8, #0x1
100e8b100:     	str	x8, [x26]
100e8b104:     	b.ne	0x100e8b118 <_impl_backend$services$subscription_gate_manifest$$$function__12_get_subscription_gate_model_name_map+0x38c>
100e8b108:     	ldr	x8, [x26, #0x8]
100e8b10c:     	ldr	x8, [x8, #0x30]
100e8b110:     	mov	x0, x26
100e8b114:     	blr	x8
100e8b118:     	cbz	x24, 0x100e8b690 <_impl_backend$services$subscription_gate_manifest$$$function__12_get_subscription_gate_model_name_map+0x904>
100e8b11c:     	cmp	x24, x27
100e8b120:     	b.eq	0x100e8b1b8 <_impl_backend$services$subscription_gate_manifest$$$function__12_get_subscription_gate_model_name_map+0x42c>
100e8b124:     	mov	w25, #0x1               ; =1
100e8b128:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100e8b12c:     	ldr	x8, [x8, #0x380]
100e8b130:     	cmp	x24, x8
100e8b134:     	b.eq	0x100e8b1bc <_impl_backend$services$subscription_gate_manifest$$$function__12_get_subscription_gate_model_name_map+0x430>
100e8b138:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100e8b13c:     	ldr	x8, [x8, #0x388]
100e8b140:     	cmp	x24, x8
100e8b144:     	b.eq	0x100e8b1bc <_impl_backend$services$subscription_gate_manifest$$$function__12_get_subscription_gate_model_name_map+0x430>
100e8b148:     	ldr	x8, [x24, #0x8]
100e8b14c:     	ldr	x9, [x8, #0x60]
100e8b150:     	cbz	x9, 0x100e8b174 <_impl_backend$services$subscription_gate_manifest$$$function__12_get_subscription_gate_model_name_map+0x3e8>
100e8b154:     	ldr	x9, [x9, #0x48]
100e8b158:     	cbz	x9, 0x100e8b174 <_impl_backend$services$subscription_gate_manifest$$$function__12_get_subscription_gate_model_name_map+0x3e8>
100e8b15c:     	mov	x0, x24
100e8b160:     	blr	x9
100e8b164:     	sxtw	x0, w0
100e8b168:     	cmp	x0, #0x0
100e8b16c:     	b.gt	0x100e8b1b8 <_impl_backend$services$subscription_gate_manifest$$$function__12_get_subscription_gate_model_name_map+0x42c>
100e8b170:     	b	0x100e8b2a0 <_impl_backend$services$subscription_gate_manifest$$$function__12_get_subscription_gate_model_name_map+0x514>
100e8b174:     	ldr	x9, [x8, #0x70]
100e8b178:     	cbz	x9, 0x100e8b198 <_impl_backend$services$subscription_gate_manifest$$$function__12_get_subscription_gate_model_name_map+0x40c>
100e8b17c:     	ldr	x9, [x9]
100e8b180:     	cbz	x9, 0x100e8b198 <_impl_backend$services$subscription_gate_manifest$$$function__12_get_subscription_gate_model_name_map+0x40c>
100e8b184:     	mov	x0, x24
100e8b188:     	blr	x9
100e8b18c:     	cmp	x0, #0x0
100e8b190:     	b.gt	0x100e8b1b8 <_impl_backend$services$subscription_gate_manifest$$$function__12_get_subscription_gate_model_name_map+0x42c>
100e8b194:     	b	0x100e8b2a0 <_impl_backend$services$subscription_gate_manifest$$$function__12_get_subscription_gate_model_name_map+0x514>
100e8b198:     	ldr	x8, [x8, #0x68]
100e8b19c:     	cbz	x8, 0x100e8b1b8 <_impl_backend$services$subscription_gate_manifest$$$function__12_get_subscription_gate_model_name_map+0x42c>
100e8b1a0:     	ldr	x8, [x8]
100e8b1a4:     	cbz	x8, 0x100e8b1b8 <_impl_backend$services$subscription_gate_manifest$$$function__12_get_subscription_gate_model_name_map+0x42c>
100e8b1a8:     	mov	x0, x24
100e8b1ac:     	blr	x8
100e8b1b0:     	cmp	x0, #0x0
100e8b1b4:     	b.le	0x100e8b2a0 <_impl_backend$services$subscription_gate_manifest$$$function__12_get_subscription_gate_model_name_map+0x514>
100e8b1b8:     	mov	w25, #0x0               ; =0
100e8b1bc:     	ldr	x8, [x24]
100e8b1c0:     	subs	x8, x8, #0x1
100e8b1c4:     	str	x8, [x24]
100e8b1c8:     	b.eq	0x100e8b1d4 <_impl_backend$services$subscription_gate_manifest$$$function__12_get_subscription_gate_model_name_map+0x448>
100e8b1cc:     	tbz	w25, #0x0, 0x100e8b1e8 <_impl_backend$services$subscription_gate_manifest$$$function__12_get_subscription_gate_model_name_map+0x45c>
100e8b1d0:     	b	0x100e8b610 <_impl_backend$services$subscription_gate_manifest$$$function__12_get_subscription_gate_model_name_map+0x884>
100e8b1d4:     	ldr	x8, [x24, #0x8]
100e8b1d8:     	ldr	x8, [x8, #0x30]
100e8b1dc:     	mov	x0, x24
100e8b1e0:     	blr	x8
100e8b1e4:     	tbnz	w25, #0x0, 0x100e8b610 <_impl_backend$services$subscription_gate_manifest$$$function__12_get_subscription_gate_model_name_map+0x884>
100e8b1e8:     	ldr	x2, [x28, #0x160]
100e8b1ec:     	mov	x0, x19
100e8b1f0:     	mov	x1, x23
100e8b1f4:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
100e8b1f8:     	cbz	x0, 0x100e8b690 <_impl_backend$services$subscription_gate_manifest$$$function__12_get_subscription_gate_model_name_map+0x904>
100e8b1fc:     	mov	x25, x0
100e8b200:     	mov	w8, #0x88               ; =136
100e8b204:     	str	w8, [x20, #0x28]
100e8b208:     	adrp	x8, 0x102625000 <__MergedGlobals.107+0x618>
100e8b20c:     	ldr	x2, [x8, #0x528]
100e8b210:     	mov	x0, x19
100e8b214:     	mov	x1, x25
100e8b218:     	bl	0x10257083c <_CALL_FUNCTION_WITH_POS_ARGS1>
100e8b21c:     	mov	x24, x0
100e8b220:     	ldr	x8, [x25]
100e8b224:     	subs	x8, x8, #0x1
100e8b228:     	str	x8, [x25]
100e8b22c:     	b.ne	0x100e8b240 <_impl_backend$services$subscription_gate_manifest$$$function__12_get_subscription_gate_model_name_map+0x4b4>
100e8b230:     	ldr	x8, [x25, #0x8]
100e8b234:     	ldr	x8, [x8, #0x30]
100e8b238:     	mov	x0, x25
100e8b23c:     	blr	x8
100e8b240:     	cbz	x24, 0x100e8b690 <_impl_backend$services$subscription_gate_manifest$$$function__12_get_subscription_gate_model_name_map+0x904>
100e8b244:     	cmp	x24, x27
100e8b248:     	b.eq	0x100e8b298 <_impl_backend$services$subscription_gate_manifest$$$function__12_get_subscription_gate_model_name_map+0x50c>
100e8b24c:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100e8b250:     	ldr	x8, [x8, #0x380]
100e8b254:     	cmp	x24, x8
100e8b258:     	b.eq	0x100e8b2f0 <_impl_backend$services$subscription_gate_manifest$$$function__12_get_subscription_gate_model_name_map+0x564>
100e8b25c:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100e8b260:     	ldr	x8, [x8, #0x388]
100e8b264:     	cmp	x24, x8
100e8b268:     	b.eq	0x100e8b2f0 <_impl_backend$services$subscription_gate_manifest$$$function__12_get_subscription_gate_model_name_map+0x564>
100e8b26c:     	ldr	x8, [x24, #0x8]
100e8b270:     	ldr	x9, [x8, #0x60]
100e8b274:     	cbz	x9, 0x100e8b2a8 <_impl_backend$services$subscription_gate_manifest$$$function__12_get_subscription_gate_model_name_map+0x51c>
100e8b278:     	ldr	x9, [x9, #0x48]
100e8b27c:     	cbz	x9, 0x100e8b2a8 <_impl_backend$services$subscription_gate_manifest$$$function__12_get_subscription_gate_model_name_map+0x51c>
100e8b280:     	mov	x0, x24
100e8b284:     	blr	x9
100e8b288:     	sxtw	x0, w0
100e8b28c:     	cmp	x0, #0x0
100e8b290:     	b.gt	0x100e8b320 <_impl_backend$services$subscription_gate_manifest$$$function__12_get_subscription_gate_model_name_map+0x594>
100e8b294:     	b	0x100e8b2ec <_impl_backend$services$subscription_gate_manifest$$$function__12_get_subscription_gate_model_name_map+0x560>
100e8b298:     	mov	x24, x27
100e8b29c:     	b	0x100e8b320 <_impl_backend$services$subscription_gate_manifest$$$function__12_get_subscription_gate_model_name_map+0x594>
100e8b2a0:     	cbz	x0, 0x100e8b1bc <_impl_backend$services$subscription_gate_manifest$$$function__12_get_subscription_gate_model_name_map+0x430>
100e8b2a4:     	b	0x100e8b9b8 <_impl_backend$services$subscription_gate_manifest$$$function__12_get_subscription_gate_model_name_map+0xc2c>
100e8b2a8:     	ldr	x9, [x8, #0x70]
100e8b2ac:     	cbz	x9, 0x100e8b2cc <_impl_backend$services$subscription_gate_manifest$$$function__12_get_subscription_gate_model_name_map+0x540>
100e8b2b0:     	ldr	x9, [x9]
100e8b2b4:     	cbz	x9, 0x100e8b2cc <_impl_backend$services$subscription_gate_manifest$$$function__12_get_subscription_gate_model_name_map+0x540>
100e8b2b8:     	mov	x0, x24
100e8b2bc:     	blr	x9
100e8b2c0:     	cmp	x0, #0x0
100e8b2c4:     	b.gt	0x100e8b320 <_impl_backend$services$subscription_gate_manifest$$$function__12_get_subscription_gate_model_name_map+0x594>
100e8b2c8:     	b	0x100e8b2ec <_impl_backend$services$subscription_gate_manifest$$$function__12_get_subscription_gate_model_name_map+0x560>
100e8b2cc:     	ldr	x8, [x8, #0x68]
100e8b2d0:     	cbz	x8, 0x100e8b320 <_impl_backend$services$subscription_gate_manifest$$$function__12_get_subscription_gate_model_name_map+0x594>
100e8b2d4:     	ldr	x8, [x8]
100e8b2d8:     	cbz	x8, 0x100e8b320 <_impl_backend$services$subscription_gate_manifest$$$function__12_get_subscription_gate_model_name_map+0x594>
100e8b2dc:     	mov	x0, x24
100e8b2e0:     	blr	x8
100e8b2e4:     	cmp	x0, #0x0
100e8b2e8:     	b.gt	0x100e8b320 <_impl_backend$services$subscription_gate_manifest$$$function__12_get_subscription_gate_model_name_map+0x594>
100e8b2ec:     	cbnz	x0, 0x100e8b9b8 <_impl_backend$services$subscription_gate_manifest$$$function__12_get_subscription_gate_model_name_map+0xc2c>
100e8b2f0:     	ldr	x8, [x24]
100e8b2f4:     	subs	x8, x8, #0x1
100e8b2f8:     	str	x8, [x24]
100e8b2fc:     	b.ne	0x100e8b310 <_impl_backend$services$subscription_gate_manifest$$$function__12_get_subscription_gate_model_name_map+0x584>
100e8b300:     	ldr	x8, [x24, #0x8]
100e8b304:     	ldr	x8, [x8, #0x30]
100e8b308:     	mov	x0, x24
100e8b30c:     	blr	x8
100e8b310:     	ldr	x24, [x28, #0x48]
100e8b314:     	ldr	x8, [x24]
100e8b318:     	add	x8, x8, #0x1
100e8b31c:     	str	x8, [x24]
100e8b320:     	mov	x0, x24
100e8b324:     	bl	0x10256f3f4 <_BUILTIN_UNICODE1>
100e8b328:     	mov	x25, x0
100e8b32c:     	ldr	x8, [x24]
100e8b330:     	subs	x8, x8, #0x1
100e8b334:     	str	x8, [x24]
100e8b338:     	b.ne	0x100e8b34c <_impl_backend$services$subscription_gate_manifest$$$function__12_get_subscription_gate_model_name_map+0x5c0>
100e8b33c:     	ldr	x8, [x24, #0x8]
100e8b340:     	ldr	x8, [x8, #0x30]
100e8b344:     	mov	x0, x24
100e8b348:     	blr	x8
100e8b34c:     	cbz	x25, 0x100e8b690 <_impl_backend$services$subscription_gate_manifest$$$function__12_get_subscription_gate_model_name_map+0x904>
100e8b350:     	adrp	x8, 0x102625000 <__MergedGlobals.107+0x618>
100e8b354:     	ldr	x2, [x8, #0x460]
100e8b358:     	mov	x0, x19
100e8b35c:     	mov	x1, x25
100e8b360:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
100e8b364:     	mov	x26, x0
100e8b368:     	ldr	x8, [x25]
100e8b36c:     	subs	x8, x8, #0x1
100e8b370:     	str	x8, [x25]
100e8b374:     	b.ne	0x100e8b388 <_impl_backend$services$subscription_gate_manifest$$$function__12_get_subscription_gate_model_name_map+0x5fc>
100e8b378:     	ldr	x8, [x25, #0x8]
100e8b37c:     	ldr	x8, [x8, #0x30]
100e8b380:     	mov	x0, x25
100e8b384:     	blr	x8
100e8b388:     	cbz	x26, 0x100e8b690 <_impl_backend$services$subscription_gate_manifest$$$function__12_get_subscription_gate_model_name_map+0x904>
100e8b38c:     	mov	w8, #0x88               ; =136
100e8b390:     	str	w8, [x20, #0x28]
100e8b394:     	mov	x0, x19
100e8b398:     	mov	x1, x26
100e8b39c:     	bl	0x102569fa0 <_CALL_FUNCTION_NO_ARGS>
100e8b3a0:     	mov	x24, x0
100e8b3a4:     	ldr	x8, [x26]
100e8b3a8:     	subs	x8, x8, #0x1
100e8b3ac:     	str	x8, [x26]
100e8b3b0:     	b.ne	0x100e8b3c4 <_impl_backend$services$subscription_gate_manifest$$$function__12_get_subscription_gate_model_name_map+0x638>
100e8b3b4:     	ldr	x8, [x26, #0x8]
100e8b3b8:     	ldr	x8, [x8, #0x30]
100e8b3bc:     	mov	x0, x26
100e8b3c0:     	blr	x8
100e8b3c4:     	cbz	x24, 0x100e8b690 <_impl_backend$services$subscription_gate_manifest$$$function__12_get_subscription_gate_model_name_map+0x904>
100e8b3c8:     	ldr	x2, [x28, #0x160]
100e8b3cc:     	mov	x0, x19
100e8b3d0:     	mov	x1, x23
100e8b3d4:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
100e8b3d8:     	cbz	x0, 0x100e8b9f4 <_impl_backend$services$subscription_gate_manifest$$$function__12_get_subscription_gate_model_name_map+0xc68>
100e8b3dc:     	mov	x26, x0
100e8b3e0:     	mov	w8, #0x88               ; =136
100e8b3e4:     	str	w8, [x20, #0x28]
100e8b3e8:     	adrp	x8, 0x102625000 <__MergedGlobals.107+0x618>
100e8b3ec:     	ldr	x2, [x8, #0x580]
100e8b3f0:     	mov	x0, x19
100e8b3f4:     	mov	x1, x26
100e8b3f8:     	bl	0x10257083c <_CALL_FUNCTION_WITH_POS_ARGS1>
100e8b3fc:     	mov	x25, x0
100e8b400:     	ldr	x8, [x26]
100e8b404:     	subs	x8, x8, #0x1
100e8b408:     	str	x8, [x26]
100e8b40c:     	b.ne	0x100e8b420 <_impl_backend$services$subscription_gate_manifest$$$function__12_get_subscription_gate_model_name_map+0x694>
100e8b410:     	ldr	x8, [x26, #0x8]
100e8b414:     	ldr	x8, [x8, #0x30]
100e8b418:     	mov	x0, x26
100e8b41c:     	blr	x8
100e8b420:     	cbz	x25, 0x100e8b9b8 <_impl_backend$services$subscription_gate_manifest$$$function__12_get_subscription_gate_model_name_map+0xc2c>
100e8b424:     	cmp	x25, x27
100e8b428:     	b.eq	0x100e8b478 <_impl_backend$services$subscription_gate_manifest$$$function__12_get_subscription_gate_model_name_map+0x6ec>
100e8b42c:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100e8b430:     	ldr	x8, [x8, #0x380]
100e8b434:     	cmp	x25, x8
100e8b438:     	b.eq	0x100e8b4c8 <_impl_backend$services$subscription_gate_manifest$$$function__12_get_subscription_gate_model_name_map+0x73c>
100e8b43c:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100e8b440:     	ldr	x8, [x8, #0x388]
100e8b444:     	cmp	x25, x8
100e8b448:     	b.eq	0x100e8b4c8 <_impl_backend$services$subscription_gate_manifest$$$function__12_get_subscription_gate_model_name_map+0x73c>
100e8b44c:     	ldr	x8, [x25, #0x8]
100e8b450:     	ldr	x9, [x8, #0x60]
100e8b454:     	cbz	x9, 0x100e8b480 <_impl_backend$services$subscription_gate_manifest$$$function__12_get_subscription_gate_model_name_map+0x6f4>
100e8b458:     	ldr	x9, [x9, #0x48]
100e8b45c:     	cbz	x9, 0x100e8b480 <_impl_backend$services$subscription_gate_manifest$$$function__12_get_subscription_gate_model_name_map+0x6f4>
100e8b460:     	mov	x0, x25
100e8b464:     	blr	x9
100e8b468:     	sxtw	x0, w0
100e8b46c:     	cmp	x0, #0x0
100e8b470:     	b.gt	0x100e8b4f8 <_impl_backend$services$subscription_gate_manifest$$$function__12_get_subscription_gate_model_name_map+0x76c>
100e8b474:     	b	0x100e8b4c4 <_impl_backend$services$subscription_gate_manifest$$$function__12_get_subscription_gate_model_name_map+0x738>
100e8b478:     	mov	x25, x27
100e8b47c:     	b	0x100e8b4f8 <_impl_backend$services$subscription_gate_manifest$$$function__12_get_subscription_gate_model_name_map+0x76c>
100e8b480:     	ldr	x9, [x8, #0x70]
100e8b484:     	cbz	x9, 0x100e8b4a4 <_impl_backend$services$subscription_gate_manifest$$$function__12_get_subscription_gate_model_name_map+0x718>
100e8b488:     	ldr	x9, [x9]
100e8b48c:     	cbz	x9, 0x100e8b4a4 <_impl_backend$services$subscription_gate_manifest$$$function__12_get_subscription_gate_model_name_map+0x718>
100e8b490:     	mov	x0, x25
100e8b494:     	blr	x9
100e8b498:     	cmp	x0, #0x0
100e8b49c:     	b.gt	0x100e8b4f8 <_impl_backend$services$subscription_gate_manifest$$$function__12_get_subscription_gate_model_name_map+0x76c>
100e8b4a0:     	b	0x100e8b4c4 <_impl_backend$services$subscription_gate_manifest$$$function__12_get_subscription_gate_model_name_map+0x738>
100e8b4a4:     	ldr	x8, [x8, #0x68]
100e8b4a8:     	cbz	x8, 0x100e8b4f8 <_impl_backend$services$subscription_gate_manifest$$$function__12_get_subscription_gate_model_name_map+0x76c>
100e8b4ac:     	ldr	x8, [x8]
100e8b4b0:     	cbz	x8, 0x100e8b4f8 <_impl_backend$services$subscription_gate_manifest$$$function__12_get_subscription_gate_model_name_map+0x76c>
100e8b4b4:     	mov	x0, x25
100e8b4b8:     	blr	x8
100e8b4bc:     	cmp	x0, #0x0
100e8b4c0:     	b.gt	0x100e8b4f8 <_impl_backend$services$subscription_gate_manifest$$$function__12_get_subscription_gate_model_name_map+0x76c>
100e8b4c4:     	cbnz	x0, 0x100e8ba34 <_impl_backend$services$subscription_gate_manifest$$$function__12_get_subscription_gate_model_name_map+0xca8>
100e8b4c8:     	ldr	x8, [x25]
100e8b4cc:     	subs	x8, x8, #0x1
100e8b4d0:     	str	x8, [x25]
100e8b4d4:     	b.ne	0x100e8b4e8 <_impl_backend$services$subscription_gate_manifest$$$function__12_get_subscription_gate_model_name_map+0x75c>
100e8b4d8:     	ldr	x8, [x25, #0x8]
100e8b4dc:     	ldr	x8, [x8, #0x30]
100e8b4e0:     	mov	x0, x25
100e8b4e4:     	blr	x8
100e8b4e8:     	ldr	x25, [x28, #0x48]
100e8b4ec:     	ldr	x8, [x25]
100e8b4f0:     	add	x8, x8, #0x1
100e8b4f4:     	str	x8, [x25]
100e8b4f8:     	mov	x0, x25
100e8b4fc:     	bl	0x10256f3f4 <_BUILTIN_UNICODE1>
100e8b500:     	mov	x26, x0
100e8b504:     	ldr	x8, [x25]
100e8b508:     	subs	x8, x8, #0x1
100e8b50c:     	str	x8, [x25]
100e8b510:     	b.ne	0x100e8b524 <_impl_backend$services$subscription_gate_manifest$$$function__12_get_subscription_gate_model_name_map+0x798>
100e8b514:     	ldr	x8, [x25, #0x8]
100e8b518:     	ldr	x8, [x8, #0x30]
100e8b51c:     	mov	x0, x25
100e8b520:     	blr	x8
100e8b524:     	cbz	x26, 0x100e8b9b8 <_impl_backend$services$subscription_gate_manifest$$$function__12_get_subscription_gate_model_name_map+0xc2c>
100e8b528:     	adrp	x8, 0x102625000 <__MergedGlobals.107+0x618>
100e8b52c:     	ldr	x2, [x8, #0x460]
100e8b530:     	mov	x0, x19
100e8b534:     	mov	x1, x26
100e8b538:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
100e8b53c:     	mov	x25, x0
100e8b540:     	ldr	x8, [x26]
100e8b544:     	subs	x8, x8, #0x1
100e8b548:     	str	x8, [x26]
100e8b54c:     	b.ne	0x100e8b560 <_impl_backend$services$subscription_gate_manifest$$$function__12_get_subscription_gate_model_name_map+0x7d4>
100e8b550:     	ldr	x8, [x26, #0x8]
100e8b554:     	ldr	x8, [x8, #0x30]
100e8b558:     	mov	x0, x26
100e8b55c:     	blr	x8
100e8b560:     	cbz	x25, 0x100e8b9b8 <_impl_backend$services$subscription_gate_manifest$$$function__12_get_subscription_gate_model_name_map+0xc2c>
100e8b564:     	mov	w8, #0x88               ; =136
100e8b568:     	str	w8, [x20, #0x28]
100e8b56c:     	mov	x0, x19
100e8b570:     	mov	x1, x25
100e8b574:     	bl	0x102569fa0 <_CALL_FUNCTION_NO_ARGS>
100e8b578:     	mov	x26, x0
100e8b57c:     	ldr	x8, [x25]
100e8b580:     	subs	x8, x8, #0x1
100e8b584:     	str	x8, [x25]
100e8b588:     	b.ne	0x100e8b59c <_impl_backend$services$subscription_gate_manifest$$$function__12_get_subscription_gate_model_name_map+0x810>
100e8b58c:     	ldr	x8, [x25, #0x8]
100e8b590:     	ldr	x8, [x8, #0x30]
100e8b594:     	mov	x0, x25
100e8b598:     	blr	x8
100e8b59c:     	cbz	x26, 0x100e8b9b8 <_impl_backend$services$subscription_gate_manifest$$$function__12_get_subscription_gate_model_name_map+0xc2c>
100e8b5a0:     	mov	x0, x21
100e8b5a4:     	mov	x1, x24
100e8b5a8:     	mov	x2, x26
100e8b5ac:     	bl	0x102592904 <dyld_stub_binder+0x102592904>
100e8b5b0:     	mov	x25, x0
100e8b5b4:     	ldr	x8, [x26]
100e8b5b8:     	subs	x8, x8, #0x1
100e8b5bc:     	str	x8, [x26]
100e8b5c0:     	b.eq	0x100e8b5dc <_impl_backend$services$subscription_gate_manifest$$$function__12_get_subscription_gate_model_name_map+0x850>
100e8b5c4:     	ldr	x8, [x24]
100e8b5c8:     	subs	x8, x8, #0x1
100e8b5cc:     	str	x8, [x24]
100e8b5d0:     	b.eq	0x100e8b5fc <_impl_backend$services$subscription_gate_manifest$$$function__12_get_subscription_gate_model_name_map+0x870>
100e8b5d4:     	cbz	w25, 0x100e8b610 <_impl_backend$services$subscription_gate_manifest$$$function__12_get_subscription_gate_model_name_map+0x884>
100e8b5d8:     	b	0x100e8b690 <_impl_backend$services$subscription_gate_manifest$$$function__12_get_subscription_gate_model_name_map+0x904>
100e8b5dc:     	ldr	x8, [x26, #0x8]
100e8b5e0:     	ldr	x8, [x8, #0x30]
100e8b5e4:     	mov	x0, x26
100e8b5e8:     	blr	x8
100e8b5ec:     	ldr	x8, [x24]
100e8b5f0:     	subs	x8, x8, #0x1
100e8b5f4:     	str	x8, [x24]
100e8b5f8:     	b.ne	0x100e8b5d4 <_impl_backend$services$subscription_gate_manifest$$$function__12_get_subscription_gate_model_name_map+0x848>
100e8b5fc:     	ldr	x8, [x24, #0x8]
100e8b600:     	ldr	x8, [x8, #0x30]
100e8b604:     	mov	x0, x24
100e8b608:     	blr	x8
100e8b60c:     	cbnz	w25, 0x100e8b690 <_impl_backend$services$subscription_gate_manifest$$$function__12_get_subscription_gate_model_name_map+0x904>
100e8b610:     	ldr	x24, [x19, #0x10]
100e8b614:     	ldr	x8, [x24, #0x28]
100e8b618:     	add	x8, x8, #0x160
100e8b61c:     	ldar	w8, [x8]
100e8b620:     	cbnz	w8, 0x100e8b630 <_impl_backend$services$subscription_gate_manifest$$$function__12_get_subscription_gate_model_name_map+0x8a4>
100e8b624:     	add	x8, x24, #0x78
100e8b628:     	ldar	w8, [x8]
100e8b62c:     	cbz	w8, 0x100e8b640 <_impl_backend$services$subscription_gate_manifest$$$function__12_get_subscription_gate_model_name_map+0x8b4>
100e8b630:     	bl	0x102592f7c <dyld_stub_binder+0x102592f7c>
100e8b634:     	tbz	w0, #0x1f, 0x100e8b640 <_impl_backend$services$subscription_gate_manifest$$$function__12_get_subscription_gate_model_name_map+0x8b4>
100e8b638:     	ldur	x8, [x19, #0x60]
100e8b63c:     	cbnz	x8, 0x100e8b674 <_impl_backend$services$subscription_gate_manifest$$$function__12_get_subscription_gate_model_name_map+0x8e8>
100e8b640:     	add	x8, x24, #0x68
100e8b644:     	ldar	w8, [x8]
100e8b648:     	cbz	w8, 0x100e8b658 <_impl_backend$services$subscription_gate_manifest$$$function__12_get_subscription_gate_model_name_map+0x8cc>
100e8b64c:     	bl	0x1025929b8 <dyld_stub_binder+0x1025929b8>
100e8b650:     	mov	x0, x19
100e8b654:     	bl	0x102592994 <dyld_stub_binder+0x102592994>
100e8b658:     	ldr	x1, [x19, #0x90]
100e8b65c:     	mov	x24, x23
100e8b660:     	cbz	x1, 0x100e8aecc <_impl_backend$services$subscription_gate_manifest$$$function__12_get_subscription_gate_model_name_map+0x140>
100e8b664:     	str	xzr, [x19, #0x90]
100e8b668:     	mov	x0, x19
100e8b66c:     	bl	0x100e81f54 <_SET_CURRENT_EXCEPTION_TYPE0>
100e8b670:     	ldr	x8, [x19, #0x60]
100e8b674:     	adrp	x26, 0x102625000 <__MergedGlobals.107+0x618>
100e8b678:     	str	x8, [sp, #0x40]
100e8b67c:     	ldur	q0, [x19, #0x68]
100e8b680:     	stur	q0, [sp, #0x48]
100e8b684:     	stp	xzr, xzr, [x19, #0x60]
100e8b688:     	stur	xzr, [x19, #0x70]
100e8b68c:     	b	0x100e8b6ac <_impl_backend$services$subscription_gate_manifest$$$function__12_get_subscription_gate_model_name_map+0x920>
100e8b690:     	ldr	q0, [x19, #0x60]
100e8b694:     	str	q0, [sp, #0x40]
100e8b698:     	ldr	x8, [x19, #0x70]
100e8b69c:     	str	x8, [sp, #0x50]
100e8b6a0:     	stp	xzr, xzr, [x19, #0x68]
100e8b6a4:     	stur	xzr, [x19, #0x60]
100e8b6a8:     	adrp	x26, 0x102625000 <__MergedGlobals.107+0x618>
100e8b6ac:     	ldr	q0, [sp, #0x40]
100e8b6b0:     	str	q0, [sp, #0x20]
100e8b6b4:     	ldr	x8, [sp, #0x50]
100e8b6b8:     	str	x8, [sp, #0x30]
100e8b6bc:     	stp	xzr, xzr, [sp, #0x48]
100e8b6c0:     	str	xzr, [sp, #0x40]
100e8b6c4:     	ldr	x8, [x22]
100e8b6c8:     	subs	x8, x8, #0x1
100e8b6cc:     	str	x8, [x22]
100e8b6d0:     	b.eq	0x100e8b7c8 <_impl_backend$services$subscription_gate_manifest$$$function__12_get_subscription_gate_model_name_map+0xa3c>
100e8b6d4:     	ldr	x8, [x21]
100e8b6d8:     	subs	x8, x8, #0x1
100e8b6dc:     	str	x8, [x21]
100e8b6e0:     	b.eq	0x100e8b7e8 <_impl_backend$services$subscription_gate_manifest$$$function__12_get_subscription_gate_model_name_map+0xa5c>
100e8b6e4:     	cbz	x23, 0x100e8b7fc <_impl_backend$services$subscription_gate_manifest$$$function__12_get_subscription_gate_model_name_map+0xa70>
100e8b6e8:     	ldr	x8, [x23]
100e8b6ec:     	subs	x8, x8, #0x1
100e8b6f0:     	str	x8, [x23]
100e8b6f4:     	b.ne	0x100e8b708 <_impl_backend$services$subscription_gate_manifest$$$function__12_get_subscription_gate_model_name_map+0x97c>
100e8b6f8:     	ldr	x8, [x23, #0x8]
100e8b6fc:     	ldr	x8, [x8, #0x30]
100e8b700:     	mov	x0, x23
100e8b704:     	blr	x8
100e8b708:     	ldr	q0, [sp, #0x20]
100e8b70c:     	str	q0, [sp]
100e8b710:     	ldr	x8, [sp, #0x30]
100e8b714:     	str	x8, [sp, #0x10]
100e8b718:     	stp	xzr, xzr, [sp, #0x48]
100e8b71c:     	str	xzr, [sp, #0x40]
100e8b720:     	ldr	x8, [x23]
100e8b724:     	subs	x8, x8, #0x1
100e8b728:     	str	x8, [x23]
100e8b72c:     	b.ne	0x100e8b780 <_impl_backend$services$subscription_gate_manifest$$$function__12_get_subscription_gate_model_name_map+0x9f4>
100e8b730:     	ldr	x8, [x23, #0x8]
100e8b734:     	ldr	x8, [x8, #0x30]
100e8b738:     	mov	x0, x23
100e8b73c:     	blr	x8
100e8b740:     	ldr	q0, [sp]
100e8b744:     	str	q0, [sp, #0x40]
100e8b748:     	ldr	x21, [sp, #0x10]
100e8b74c:     	str	x21, [sp, #0x50]
100e8b750:     	cbnz	x21, 0x100e8b794 <_impl_backend$services$subscription_gate_manifest$$$function__12_get_subscription_gate_model_name_map+0xa08>
100e8b754:     	b	0x100e8b820 <_impl_backend$services$subscription_gate_manifest$$$function__12_get_subscription_gate_model_name_map+0xa94>
100e8b758:     	ldr	q0, [x19, #0x60]
100e8b75c:     	str	q0, [sp, #0x40]
100e8b760:     	ldr	x8, [x19, #0x70]
100e8b764:     	str	x8, [sp, #0x50]
100e8b768:     	stp	xzr, xzr, [x19, #0x68]
100e8b76c:     	str	xzr, [x19, #0x60]
100e8b770:     	ldr	q0, [sp, #0x40]
100e8b774:     	str	q0, [sp]
100e8b778:     	ldr	x8, [sp, #0x50]
100e8b77c:     	str	x8, [sp, #0x10]
100e8b780:     	ldr	q0, [sp]
100e8b784:     	str	q0, [sp, #0x40]
100e8b788:     	ldr	x21, [sp, #0x10]
100e8b78c:     	str	x21, [sp, #0x50]
100e8b790:     	cbz	x21, 0x100e8b820 <_impl_backend$services$subscription_gate_manifest$$$function__12_get_subscription_gate_model_name_map+0xa94>
100e8b794:     	ldr	x8, [x21, #0x18]
100e8b798:     	cmp	x8, x20
100e8b79c:     	b.eq	0x100e8b860 <_impl_backend$services$subscription_gate_manifest$$$function__12_get_subscription_gate_model_name_map+0xad4>
100e8b7a0:     	mov	x0, x20
100e8b7a4:     	mov	w1, #0x87               ; =135
100e8b7a8:     	bl	0x102443930 <_MAKE_TRACEBACK>
100e8b7ac:     	str	x21, [x0, #0x10]
100e8b7b0:     	ldr	x8, [x21]
100e8b7b4:     	add	x8, x8, #0x1
100e8b7b8:     	str	x8, [x21]
100e8b7bc:     	ldr	x8, [sp, #0x50]
100e8b7c0:     	cbnz	x8, 0x100e8b834 <_impl_backend$services$subscription_gate_manifest$$$function__12_get_subscription_gate_model_name_map+0xaa8>
100e8b7c4:     	b	0x100e8b85c <_impl_backend$services$subscription_gate_manifest$$$function__12_get_subscription_gate_model_name_map+0xad0>
100e8b7c8:     	ldr	x8, [x22, #0x8]
100e8b7cc:     	ldr	x8, [x8, #0x30]
100e8b7d0:     	mov	x0, x22
100e8b7d4:     	blr	x8
100e8b7d8:     	ldr	x8, [x21]
100e8b7dc:     	subs	x8, x8, #0x1
100e8b7e0:     	str	x8, [x21]
100e8b7e4:     	b.ne	0x100e8b6e4 <_impl_backend$services$subscription_gate_manifest$$$function__12_get_subscription_gate_model_name_map+0x958>
100e8b7e8:     	ldr	x8, [x21, #0x8]
100e8b7ec:     	ldr	x8, [x8, #0x30]
100e8b7f0:     	mov	x0, x21
100e8b7f4:     	blr	x8
100e8b7f8:     	cbnz	x23, 0x100e8b6e8 <_impl_backend$services$subscription_gate_manifest$$$function__12_get_subscription_gate_model_name_map+0x95c>
100e8b7fc:     	ldr	q0, [sp, #0x20]
100e8b800:     	str	q0, [sp]
100e8b804:     	ldr	x8, [sp, #0x30]
100e8b808:     	str	x8, [sp, #0x10]
100e8b80c:     	ldr	q0, [sp]
100e8b810:     	str	q0, [sp, #0x40]
100e8b814:     	mov	x21, x8
100e8b818:     	str	x8, [sp, #0x50]
100e8b81c:     	cbnz	x8, 0x100e8b794 <_impl_backend$services$subscription_gate_manifest$$$function__12_get_subscription_gate_model_name_map+0xa08>
100e8b820:     	mov	x0, x20
100e8b824:     	mov	w1, #0x87               ; =135
100e8b828:     	bl	0x102443930 <_MAKE_TRACEBACK>
100e8b82c:     	ldr	x8, [sp, #0x50]
100e8b830:     	cbz	x8, 0x100e8b85c <_impl_backend$services$subscription_gate_manifest$$$function__12_get_subscription_gate_model_name_map+0xad0>
100e8b834:     	ldr	x9, [x8]
100e8b838:     	subs	x9, x9, #0x1
100e8b83c:     	str	x9, [x8]
100e8b840:     	b.ne	0x100e8b85c <_impl_backend$services$subscription_gate_manifest$$$function__12_get_subscription_gate_model_name_map+0xad0>
100e8b844:     	ldr	x9, [x8, #0x8]
100e8b848:     	ldr	x9, [x9, #0x30]
100e8b84c:     	mov	x21, x0
100e8b850:     	mov	x0, x8
100e8b854:     	blr	x9
100e8b858:     	mov	x0, x21
100e8b85c:     	str	x0, [sp, #0x50]
100e8b860:     	mov	x0, x20
100e8b864:     	mov	x1, #0x0                ; =0
100e8b868:     	bl	0x102408294 <_Nuitka_Frame_AttachLocals>
100e8b86c:     	ldr	x0, [x26, #0x408]
100e8b870:     	cmp	x20, x0
100e8b874:     	b.ne	0x100e8b898 <_impl_backend$services$subscription_gate_manifest$$$function__12_get_subscription_gate_model_name_map+0xb0c>
100e8b878:     	ldr	x8, [x0]
100e8b87c:     	subs	x8, x8, #0x1
100e8b880:     	str	x8, [x0]
100e8b884:     	b.ne	0x100e8b894 <_impl_backend$services$subscription_gate_manifest$$$function__12_get_subscription_gate_model_name_map+0xb08>
100e8b888:     	ldr	x8, [x0, #0x8]
100e8b88c:     	ldr	x8, [x8, #0x30]
100e8b890:     	blr	x8
100e8b894:     	str	xzr, [x26, #0x408]
100e8b898:     	ldr	x8, [x19, #0x38]
100e8b89c:     	ldr	x9, [x8, #0x8]
100e8b8a0:     	ldp	x20, x9, [x9, #0x28]
100e8b8a4:     	str	x9, [x8, #0x8]
100e8b8a8:     	mov	w8, #-0x1               ; =-1
100e8b8ac:     	str	w8, [x20, #0x40]
100e8b8b0:     	ldr	x0, [x20, #0x10]
100e8b8b4:     	cbz	x0, 0x100e8b8cc <_impl_backend$services$subscription_gate_manifest$$$function__12_get_subscription_gate_model_name_map+0xb40>
100e8b8b8:     	str	xzr, [x20, #0x10]
100e8b8bc:     	ldr	x8, [x0]
100e8b8c0:     	subs	x8, x8, #0x1
100e8b8c4:     	str	x8, [x0]
100e8b8c8:     	b.eq	0x100e8b998 <_impl_backend$services$subscription_gate_manifest$$$function__12_get_subscription_gate_model_name_map+0xc0c>
100e8b8cc:     	ldr	x8, [x20]
100e8b8d0:     	subs	x8, x8, #0x1
100e8b8d4:     	str	x8, [x20]
100e8b8d8:     	b.ne	0x100e8b8ec <_impl_backend$services$subscription_gate_manifest$$$function__12_get_subscription_gate_model_name_map+0xb60>
100e8b8dc:     	ldr	x8, [x20, #0x8]
100e8b8e0:     	ldr	x8, [x8, #0x30]
100e8b8e4:     	mov	x0, x20
100e8b8e8:     	blr	x8
100e8b8ec:     	str	xzr, [x20, #0x88]
100e8b8f0:     	ldr	x8, [sp, #0x50]
100e8b8f4:     	ldp	x0, x21, [x19, #0x60]
100e8b8f8:     	ldr	x20, [x19, #0x70]
100e8b8fc:     	ldr	q0, [sp, #0x40]
100e8b900:     	str	q0, [x19, #0x60]
100e8b904:     	str	x8, [x19, #0x70]
100e8b908:     	cbz	x0, 0x100e8b928 <_impl_backend$services$subscription_gate_manifest$$$function__12_get_subscription_gate_model_name_map+0xb9c>
100e8b90c:     	ldr	x8, [x0]
100e8b910:     	subs	x8, x8, #0x1
100e8b914:     	str	x8, [x0]
100e8b918:     	b.ne	0x100e8b928 <_impl_backend$services$subscription_gate_manifest$$$function__12_get_subscription_gate_model_name_map+0xb9c>
100e8b91c:     	ldr	x8, [x0, #0x8]
100e8b920:     	ldr	x8, [x8, #0x30]
100e8b924:     	blr	x8
100e8b928:     	cbz	x21, 0x100e8b94c <_impl_backend$services$subscription_gate_manifest$$$function__12_get_subscription_gate_model_name_map+0xbc0>
100e8b92c:     	ldr	x8, [x21]
100e8b930:     	subs	x8, x8, #0x1
100e8b934:     	str	x8, [x21]
100e8b938:     	b.ne	0x100e8b94c <_impl_backend$services$subscription_gate_manifest$$$function__12_get_subscription_gate_model_name_map+0xbc0>
100e8b93c:     	ldr	x8, [x21, #0x8]
100e8b940:     	ldr	x8, [x8, #0x30]
100e8b944:     	mov	x0, x21
100e8b948:     	blr	x8
100e8b94c:     	cbz	x20, 0x100e8b970 <_impl_backend$services$subscription_gate_manifest$$$function__12_get_subscription_gate_model_name_map+0xbe4>
100e8b950:     	ldr	x8, [x20]
100e8b954:     	subs	x8, x8, #0x1
100e8b958:     	str	x8, [x20]
100e8b95c:     	b.ne	0x100e8b970 <_impl_backend$services$subscription_gate_manifest$$$function__12_get_subscription_gate_model_name_map+0xbe4>
100e8b960:     	ldr	x8, [x20, #0x8]
100e8b964:     	ldr	x8, [x8, #0x30]
100e8b968:     	mov	x0, x20
100e8b96c:     	blr	x8
100e8b970:     	mov	x21, #0x0               ; =0
100e8b974:     	mov	x0, x21
100e8b978:     	ldp	x29, x30, [sp, #0xb0]
100e8b97c:     	ldp	x20, x19, [sp, #0xa0]
100e8b980:     	ldp	x22, x21, [sp, #0x90]
100e8b984:     	ldp	x24, x23, [sp, #0x80]
100e8b988:     	ldp	x26, x25, [sp, #0x70]
100e8b98c:     	ldp	x28, x27, [sp, #0x60]
100e8b990:     	add	sp, sp, #0xc0
100e8b994:     	ret
100e8b998:     	ldr	x8, [x0, #0x8]
100e8b99c:     	ldr	x8, [x8, #0x30]
100e8b9a0:     	blr	x8
100e8b9a4:     	ldr	x8, [x20]
100e8b9a8:     	subs	x8, x8, #0x1
100e8b9ac:     	str	x8, [x20]
100e8b9b0:     	b.ne	0x100e8b8ec <_impl_backend$services$subscription_gate_manifest$$$function__12_get_subscription_gate_model_name_map+0xb60>
100e8b9b4:     	b	0x100e8b8dc <_impl_backend$services$subscription_gate_manifest$$$function__12_get_subscription_gate_model_name_map+0xb50>
100e8b9b8:     	ldr	q0, [x19, #0x60]
100e8b9bc:     	str	q0, [sp, #0x40]
100e8b9c0:     	ldr	x8, [x19, #0x70]
100e8b9c4:     	str	x8, [sp, #0x50]
100e8b9c8:     	stp	xzr, xzr, [x19, #0x68]
100e8b9cc:     	stur	xzr, [x19, #0x60]
100e8b9d0:     	ldr	x8, [x24]
100e8b9d4:     	subs	x8, x8, #0x1
100e8b9d8:     	str	x8, [x24]
100e8b9dc:     	b.ne	0x100e8b6a8 <_impl_backend$services$subscription_gate_manifest$$$function__12_get_subscription_gate_model_name_map+0x91c>
100e8b9e0:     	ldr	x8, [x24, #0x8]
100e8b9e4:     	ldr	x8, [x8, #0x30]
100e8b9e8:     	mov	x0, x24
100e8b9ec:     	blr	x8
100e8b9f0:     	b	0x100e8b6a8 <_impl_backend$services$subscription_gate_manifest$$$function__12_get_subscription_gate_model_name_map+0x91c>
100e8b9f4:     	ldr	q0, [x19, #0x60]
100e8b9f8:     	str	q0, [sp, #0x40]
100e8b9fc:     	ldr	x8, [x19, #0x70]
100e8ba00:     	str	x8, [sp, #0x50]
100e8ba04:     	stp	xzr, xzr, [x19, #0x68]
100e8ba08:     	stur	xzr, [x19, #0x60]
100e8ba0c:     	ldr	x8, [x24]
100e8ba10:     	subs	x8, x8, #0x1
100e8ba14:     	str	x8, [x24]
100e8ba18:     	adrp	x26, 0x102625000 <__MergedGlobals.107+0x618>
100e8ba1c:     	b.ne	0x100e8b6ac <_impl_backend$services$subscription_gate_manifest$$$function__12_get_subscription_gate_model_name_map+0x920>
100e8ba20:     	ldr	x8, [x24, #0x8]
100e8ba24:     	ldr	x8, [x8, #0x30]
100e8ba28:     	mov	x0, x24
100e8ba2c:     	blr	x8
100e8ba30:     	b	0x100e8b6ac <_impl_backend$services$subscription_gate_manifest$$$function__12_get_subscription_gate_model_name_map+0x920>
100e8ba34:     	ldr	q0, [x19, #0x60]
100e8ba38:     	str	q0, [sp, #0x40]
100e8ba3c:     	ldr	x8, [x19, #0x70]
100e8ba40:     	str	x8, [sp, #0x50]
100e8ba44:     	stp	xzr, xzr, [x19, #0x68]
100e8ba48:     	stur	xzr, [x19, #0x60]
100e8ba4c:     	ldr	x8, [x24]
100e8ba50:     	subs	x8, x8, #0x1
100e8ba54:     	str	x8, [x24]
100e8ba58:     	b.ne	0x100e8ba6c <_impl_backend$services$subscription_gate_manifest$$$function__12_get_subscription_gate_model_name_map+0xce0>
100e8ba5c:     	ldr	x8, [x24, #0x8]
100e8ba60:     	ldr	x8, [x8, #0x30]
100e8ba64:     	mov	x0, x24
100e8ba68:     	blr	x8
100e8ba6c:     	ldr	x8, [x25]
100e8ba70:     	subs	x8, x8, #0x1
100e8ba74:     	str	x8, [x25]
100e8ba78:     	adrp	x26, 0x102625000 <__MergedGlobals.107+0x618>
100e8ba7c:     	b.ne	0x100e8b6ac <_impl_backend$services$subscription_gate_manifest$$$function__12_get_subscription_gate_model_name_map+0x920>
100e8ba80:     	ldr	x8, [x25, #0x8]
100e8ba84:     	ldr	x8, [x8, #0x30]
100e8ba88:     	mov	x0, x25
100e8ba8c:     	b	0x100e8ba2c <_impl_backend$services$subscription_gate_manifest$$$function__12_get_subscription_gate_model_name_map+0xca0>
100e8ba90:     	adrp	x0, 0x102599000 <dyld_stub_binder+0x102599000>
100e8ba94:     	add	x0, x0, #0x9c7
100e8ba98:     	mov	x1, x22
100e8ba9c:     	bl	0x102406f00 <_SET_CURRENT_EXCEPTION_TYPE_COMPLAINT>
100e8baa0:     	mov	x0, x19
100e8baa4:     	bl	0x100e81c90 <_CHECK_AND_CLEAR_STOP_ITERATION_OCCURRED>
100e8baa8:     	tbz	w0, #0x0, 0x100e8bae0 <_impl_backend$services$subscription_gate_manifest$$$function__12_get_subscription_gate_model_name_map+0xd54>
100e8baac:     	ldr	x8, [x21]
100e8bab0:     	add	x8, x8, #0x1
100e8bab4:     	str	x8, [x21]
100e8bab8:     	ldr	x8, [x22]
100e8babc:     	subs	x8, x8, #0x1
100e8bac0:     	str	x8, [x22]
100e8bac4:     	b.eq	0x100e8bb00 <_impl_backend$services$subscription_gate_manifest$$$function__12_get_subscription_gate_model_name_map+0xd74>
100e8bac8:     	ldr	x8, [x21]
100e8bacc:     	subs	x8, x8, #0x1
100e8bad0:     	str	x8, [x21]
100e8bad4:     	b.eq	0x100e8bb20 <_impl_backend$services$subscription_gate_manifest$$$function__12_get_subscription_gate_model_name_map+0xd94>
100e8bad8:     	cbnz	x24, 0x100e8bb34 <_impl_backend$services$subscription_gate_manifest$$$function__12_get_subscription_gate_model_name_map+0xda8>
100e8badc:     	b	0x100e8bb74 <_impl_backend$services$subscription_gate_manifest$$$function__12_get_subscription_gate_model_name_map+0xde8>
100e8bae0:     	ldr	q0, [x19, #0x60]
100e8bae4:     	str	q0, [sp, #0x40]
100e8bae8:     	ldr	x8, [x19, #0x70]
100e8baec:     	str	x8, [sp, #0x50]
100e8baf0:     	stp	xzr, xzr, [x19, #0x68]
100e8baf4:     	stur	xzr, [x19, #0x60]
100e8baf8:     	mov	x23, x24
100e8bafc:     	b	0x100e8b6a8 <_impl_backend$services$subscription_gate_manifest$$$function__12_get_subscription_gate_model_name_map+0x91c>
100e8bb00:     	ldr	x8, [x22, #0x8]
100e8bb04:     	ldr	x8, [x8, #0x30]
100e8bb08:     	mov	x0, x22
100e8bb0c:     	blr	x8
100e8bb10:     	ldr	x8, [x21]
100e8bb14:     	subs	x8, x8, #0x1
100e8bb18:     	str	x8, [x21]
100e8bb1c:     	b.ne	0x100e8bad8 <_impl_backend$services$subscription_gate_manifest$$$function__12_get_subscription_gate_model_name_map+0xd4c>
100e8bb20:     	ldr	x8, [x21, #0x8]
100e8bb24:     	ldr	x8, [x8, #0x30]
100e8bb28:     	mov	x0, x21
100e8bb2c:     	blr	x8
100e8bb30:     	cbz	x24, 0x100e8bb74 <_impl_backend$services$subscription_gate_manifest$$$function__12_get_subscription_gate_model_name_map+0xde8>
100e8bb34:     	ldr	x8, [x24]
100e8bb38:     	subs	x8, x8, #0x1
100e8bb3c:     	str	x8, [x24]
100e8bb40:     	b.ne	0x100e8bb58 <_impl_backend$services$subscription_gate_manifest$$$function__12_get_subscription_gate_model_name_map+0xdcc>
100e8bb44:     	ldr	x8, [x24, #0x8]
100e8bb48:     	ldr	x8, [x8, #0x30]
100e8bb4c:     	mov	x0, x24
100e8bb50:     	blr	x8
100e8bb54:     	ldr	x8, [x24]
100e8bb58:     	subs	x8, x8, #0x1
100e8bb5c:     	str	x8, [x24]
100e8bb60:     	b.ne	0x100e8bb74 <_impl_backend$services$subscription_gate_manifest$$$function__12_get_subscription_gate_model_name_map+0xde8>
100e8bb64:     	ldr	x8, [x24, #0x8]
100e8bb68:     	ldr	x8, [x8, #0x30]
100e8bb6c:     	mov	x0, x24
100e8bb70:     	blr	x8
100e8bb74:     	ldr	x8, [x19, #0x38]
100e8bb78:     	ldr	x9, [x8, #0x8]
100e8bb7c:     	ldp	x19, x9, [x9, #0x28]
100e8bb80:     	str	x9, [x8, #0x8]
100e8bb84:     	mov	w8, #-0x1               ; =-1
100e8bb88:     	str	w8, [x19, #0x40]
100e8bb8c:     	ldr	x0, [x19, #0x10]
100e8bb90:     	cbz	x0, 0x100e8bbb4 <_impl_backend$services$subscription_gate_manifest$$$function__12_get_subscription_gate_model_name_map+0xe28>
100e8bb94:     	str	xzr, [x19, #0x10]
100e8bb98:     	ldr	x8, [x0]
100e8bb9c:     	subs	x8, x8, #0x1
100e8bba0:     	str	x8, [x0]
100e8bba4:     	b.ne	0x100e8bbb4 <_impl_backend$services$subscription_gate_manifest$$$function__12_get_subscription_gate_model_name_map+0xe28>
100e8bba8:     	ldr	x8, [x0, #0x8]
100e8bbac:     	ldr	x8, [x8, #0x30]
100e8bbb0:     	blr	x8
100e8bbb4:     	ldr	x8, [x19]
100e8bbb8:     	subs	x8, x8, #0x1
100e8bbbc:     	str	x8, [x19]
100e8bbc0:     	b.ne	0x100e8bbd4 <_impl_backend$services$subscription_gate_manifest$$$function__12_get_subscription_gate_model_name_map+0xe48>
100e8bbc4:     	ldr	x8, [x19, #0x8]
100e8bbc8:     	ldr	x8, [x8, #0x30]
100e8bbcc:     	mov	x0, x19
100e8bbd0:     	blr	x8
100e8bbd4:     	str	xzr, [x19, #0x88]
100e8bbd8:     	b	0x100e8b974 <_impl_backend$services$subscription_gate_manifest$$$function__12_get_subscription_gate_model_name_map+0xbe8>
100e8bbdc:     	adrp	x8, 0x102625000 <__MergedGlobals.107+0x618>
100e8bbe0:     	ldr	x2, [x8, #0x630]
100e8bbe4:     	add	x1, sp, #0x40
100e8bbe8:     	mov	x0, x19
100e8bbec:     	bl	0x10256ea78 <_RAISE_CURRENT_EXCEPTION_NAME_ERROR>
100e8bbf0:     	b	0x100e8b770 <_impl_backend$services$subscription_gate_manifest$$$function__12_get_subscription_gate_model_name_map+0x9e4>

0000000100e8bbf4 <_impl_backend$services$subscription_gate_manifest$$$function__13_get_subscription_gate_active_only_model_ids>:
100e8bbf4:     	sub	sp, sp, #0x70
100e8bbf8:     	stp	x24, x23, [sp, #0x30]
100e8bbfc:     	stp	x22, x21, [sp, #0x40]
100e8bc00:     	stp	x20, x19, [sp, #0x50]
100e8bc04:     	stp	x29, x30, [sp, #0x60]
100e8bc08:     	add	x29, sp, #0x60
100e8bc0c:     	mov	x19, x0
100e8bc10:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100e8bc14:     	ldr	x8, [x8, #0x10]
100e8bc18:     	ldr	x8, [x8]
100e8bc1c:     	str	x8, [sp, #0x28]
100e8bc20:     	stp	xzr, xzr, [sp]
100e8bc24:     	str	xzr, [sp, #0x10]
100e8bc28:     	adrp	x23, 0x102625000 <__MergedGlobals.107+0x618>
100e8bc2c:     	ldr	x20, [x23, #0x410]
100e8bc30:     	adrp	x22, 0x1025d1000 <_global_constants+0x88>
100e8bc34:     	cbz	x20, 0x100e8bc74 <_impl_backend$services$subscription_gate_manifest$$$function__13_get_subscription_gate_active_only_model_ids+0x80>
100e8bc38:     	ldr	x8, [x20]
100e8bc3c:     	cmp	x8, #0x2
100e8bc40:     	b.lt	0x100e8bc50 <_impl_backend$services$subscription_gate_manifest$$$function__13_get_subscription_gate_active_only_model_ids+0x5c>
100e8bc44:     	sub	x8, x8, #0x1
100e8bc48:     	str	x8, [x20]
100e8bc4c:     	b	0x100e8bc74 <_impl_backend$services$subscription_gate_manifest$$$function__13_get_subscription_gate_active_only_model_ids+0x80>
100e8bc50:     	ldr	x9, [x20, #0x10]
100e8bc54:     	cbz	x9, 0x100e8bc98 <_impl_backend$services$subscription_gate_manifest$$$function__13_get_subscription_gate_active_only_model_ids+0xa4>
100e8bc58:     	subs	x8, x8, #0x1
100e8bc5c:     	str	x8, [x20]
100e8bc60:     	b.ne	0x100e8bc74 <_impl_backend$services$subscription_gate_manifest$$$function__13_get_subscription_gate_active_only_model_ids+0x80>
100e8bc64:     	ldr	x8, [x20, #0x8]
100e8bc68:     	ldr	x8, [x8, #0x30]
100e8bc6c:     	mov	x0, x20
100e8bc70:     	blr	x8
100e8bc74:     	adrp	x21, 0x102625000 <__MergedGlobals.107+0x618>
100e8bc78:     	add	x21, x21, #0x328
100e8bc7c:     	ldr	x1, [x21]
100e8bc80:     	ldr	x2, [x22, #0xe20]
100e8bc84:     	mov	x0, x19
100e8bc88:     	mov	x3, #0x0                ; =0
100e8bc8c:     	bl	0x102407d40 <_MAKE_FUNCTION_FRAME>
100e8bc90:     	mov	x20, x0
100e8bc94:     	str	x0, [x21, #0xe8]
100e8bc98:     	ldr	x9, [x19, #0x38]
100e8bc9c:     	add	x10, x20, #0x58
100e8bca0:     	ldr	x8, [x9, #0x8]
100e8bca4:     	str	x8, [x20, #0x88]
100e8bca8:     	str	x10, [x9, #0x8]
100e8bcac:     	cbz	x8, 0x100e8bcf8 <_impl_backend$services$subscription_gate_manifest$$$function__13_get_subscription_gate_active_only_model_ids+0x104>
100e8bcb0:     	ldrb	w9, [x8, #0x45]
100e8bcb4:     	cmp	w9, #0x1
100e8bcb8:     	b.eq	0x100e8bcd8 <_impl_backend$services$subscription_gate_manifest$$$function__13_get_subscription_gate_active_only_model_ids+0xe4>
100e8bcbc:     	ldr	x9, [x8, #0x38]
100e8bcc0:     	ldr	x10, [x8, #0x20]
100e8bcc4:     	ldrsw	x11, [x10, #0xa8]
100e8bcc8:     	add	x10, x10, x11, lsl #1
100e8bccc:     	add	x10, x10, #0xb8
100e8bcd0:     	cmp	x9, x10
100e8bcd4:     	b.lo	0x100e8bcf8 <_impl_backend$services$subscription_gate_manifest$$$function__13_get_subscription_gate_active_only_model_ids+0x104>
100e8bcd8:     	ldr	x9, [x20, #0x80]
100e8bcdc:     	cbz	x9, 0x100e8bcf8 <_impl_backend$services$subscription_gate_manifest$$$function__13_get_subscription_gate_active_only_model_ids+0x104>
100e8bce0:     	ldr	x8, [x8, #0x28]
100e8bce4:     	str	x8, [x9, #0x10]
100e8bce8:     	cbz	x8, 0x100e8bcf8 <_impl_backend$services$subscription_gate_manifest$$$function__13_get_subscription_gate_active_only_model_ids+0x104>
100e8bcec:     	ldr	x9, [x8]
100e8bcf0:     	add	x9, x9, #0x1
100e8bcf4:     	str	x9, [x8]
100e8bcf8:     	str	wzr, [x20, #0x40]
100e8bcfc:     	ldr	x8, [x20]
100e8bd00:     	add	x8, x8, #0x1
100e8bd04:     	str	x8, [x20]
100e8bd08:     	bl	0x100e886bc <_module_var_accessor_backend$services$subscription_gate_manifest$SUBSCRIPTION_GATE_MANIFESTS>
100e8bd0c:     	cbz	x0, 0x100e8bea8 <_impl_backend$services$subscription_gate_manifest$$$function__13_get_subscription_gate_active_only_model_ids+0x2b4>
100e8bd10:     	bl	0x1024c43b8 <_MAKE_ITERATOR>
100e8bd14:     	cbz	x0, 0x100e8be2c <_impl_backend$services$subscription_gate_manifest$$$function__13_get_subscription_gate_active_only_model_ids+0x238>
100e8bd18:     	mov	x21, x0
100e8bd1c:     	bl	0x1024089e8 <_Nuitka_Cell_New0>
100e8bd20:     	str	x0, [sp, #0x20]
100e8bd24:     	ldr	x1, [x22, #0xe20]
100e8bd28:     	adrp	x8, 0x102625000 <__MergedGlobals.107+0x618>
100e8bd2c:     	add	x8, x8, #0x2c0
100e8bd30:     	ldr	x2, [x8, #0x358]
100e8bd34:     	ldr	x3, [x8, #0x390]
100e8bd38:     	ldr	x4, [x8]
100e8bd3c:     	adrp	x0, 0x100e8c000 <_impl_backend$services$subscription_gate_manifest$$$function__13_get_subscription_gate_active_only_model_ids+0x40c>
100e8bd40:     	add	x0, x0, #0x6c
100e8bd44:     	add	x5, sp, #0x20
100e8bd48:     	mov	w6, #0x1                ; =1
100e8bd4c:     	mov	w7, #0x478              ; =1144
100e8bd50:     	bl	0x102405f44 <_Nuitka_Generator_New>
100e8bd54:     	mov	x22, x0
100e8bd58:     	ldr	x8, [x21]
100e8bd5c:     	subs	x8, x8, #0x1
100e8bd60:     	str	x8, [x21]
100e8bd64:     	b.eq	0x100e8bde8 <_impl_backend$services$subscription_gate_manifest$$$function__13_get_subscription_gate_active_only_model_ids+0x1f4>
100e8bd68:     	mov	x0, x22
100e8bd6c:     	bl	0x102592d84 <dyld_stub_binder+0x102592d84>
100e8bd70:     	ldr	x8, [x22]
100e8bd74:     	subs	x8, x8, #0x1
100e8bd78:     	str	x8, [x22]
100e8bd7c:     	b.eq	0x100e8be10 <_impl_backend$services$subscription_gate_manifest$$$function__13_get_subscription_gate_active_only_model_ids+0x21c>
100e8bd80:     	cbz	x0, 0x100e8be2c <_impl_backend$services$subscription_gate_manifest$$$function__13_get_subscription_gate_active_only_model_ids+0x238>
100e8bd84:     	ldr	x8, [x19, #0x38]
100e8bd88:     	ldr	x9, [x8, #0x8]
100e8bd8c:     	ldp	x19, x9, [x9, #0x28]
100e8bd90:     	str	x9, [x8, #0x8]
100e8bd94:     	mov	w8, #-0x1               ; =-1
100e8bd98:     	str	w8, [x19, #0x40]
100e8bd9c:     	ldr	x8, [x19, #0x10]
100e8bda0:     	cbz	x8, 0x100e8bdb8 <_impl_backend$services$subscription_gate_manifest$$$function__13_get_subscription_gate_active_only_model_ids+0x1c4>
100e8bda4:     	str	xzr, [x19, #0x10]
100e8bda8:     	ldr	x9, [x8]
100e8bdac:     	subs	x9, x9, #0x1
100e8bdb0:     	str	x9, [x8]
100e8bdb4:     	b.eq	0x100e8be7c <_impl_backend$services$subscription_gate_manifest$$$function__13_get_subscription_gate_active_only_model_ids+0x288>
100e8bdb8:     	ldr	x8, [x19]
100e8bdbc:     	subs	x8, x8, #0x1
100e8bdc0:     	str	x8, [x19]
100e8bdc4:     	b.ne	0x100e8bde0 <_impl_backend$services$subscription_gate_manifest$$$function__13_get_subscription_gate_active_only_model_ids+0x1ec>
100e8bdc8:     	ldr	x8, [x19, #0x8]
100e8bdcc:     	ldr	x8, [x8, #0x30]
100e8bdd0:     	mov	x20, x0
100e8bdd4:     	mov	x0, x19
100e8bdd8:     	blr	x8
100e8bddc:     	mov	x0, x20
100e8bde0:     	str	xzr, [x19, #0x88]
100e8bde4:     	b	0x100e8c018 <_impl_backend$services$subscription_gate_manifest$$$function__13_get_subscription_gate_active_only_model_ids+0x424>
100e8bde8:     	ldr	x8, [x21, #0x8]
100e8bdec:     	ldr	x8, [x8, #0x30]
100e8bdf0:     	mov	x0, x21
100e8bdf4:     	blr	x8
100e8bdf8:     	mov	x0, x22
100e8bdfc:     	bl	0x102592d84 <dyld_stub_binder+0x102592d84>
100e8be00:     	ldr	x8, [x22]
100e8be04:     	subs	x8, x8, #0x1
100e8be08:     	str	x8, [x22]
100e8be0c:     	b.ne	0x100e8bd80 <_impl_backend$services$subscription_gate_manifest$$$function__13_get_subscription_gate_active_only_model_ids+0x18c>
100e8be10:     	ldr	x8, [x22, #0x8]
100e8be14:     	ldr	x8, [x8, #0x30]
100e8be18:     	mov	x21, x0
100e8be1c:     	mov	x0, x22
100e8be20:     	blr	x8
100e8be24:     	mov	x0, x21
100e8be28:     	cbnz	x21, 0x100e8bd84 <_impl_backend$services$subscription_gate_manifest$$$function__13_get_subscription_gate_active_only_model_ids+0x190>
100e8be2c:     	ldr	q0, [x19, #0x60]
100e8be30:     	str	q0, [sp]
100e8be34:     	ldr	x21, [x19, #0x70]
100e8be38:     	str	x21, [sp, #0x10]
100e8be3c:     	stp	xzr, xzr, [x19, #0x68]
100e8be40:     	str	xzr, [x19, #0x60]
100e8be44:     	mov	w1, #0x8f               ; =143
100e8be48:     	cbz	x21, 0x100e8bec8 <_impl_backend$services$subscription_gate_manifest$$$function__13_get_subscription_gate_active_only_model_ids+0x2d4>
100e8be4c:     	ldr	x8, [x21, #0x18]
100e8be50:     	cmp	x8, x20
100e8be54:     	b.eq	0x100e8bf04 <_impl_backend$services$subscription_gate_manifest$$$function__13_get_subscription_gate_active_only_model_ids+0x310>
100e8be58:     	mov	x0, x20
100e8be5c:     	bl	0x102443930 <_MAKE_TRACEBACK>
100e8be60:     	str	x21, [x0, #0x10]
100e8be64:     	ldr	x8, [x21]
100e8be68:     	add	x8, x8, #0x1
100e8be6c:     	str	x8, [x21]
100e8be70:     	ldr	x8, [sp, #0x10]
100e8be74:     	cbnz	x8, 0x100e8bed8 <_impl_backend$services$subscription_gate_manifest$$$function__13_get_subscription_gate_active_only_model_ids+0x2e4>
100e8be78:     	b	0x100e8bf00 <_impl_backend$services$subscription_gate_manifest$$$function__13_get_subscription_gate_active_only_model_ids+0x30c>
100e8be7c:     	ldr	x9, [x8, #0x8]
100e8be80:     	ldr	x9, [x9, #0x30]
100e8be84:     	mov	x20, x0
100e8be88:     	mov	x0, x8
100e8be8c:     	blr	x9
100e8be90:     	mov	x0, x20
100e8be94:     	ldr	x8, [x19]
100e8be98:     	subs	x8, x8, #0x1
100e8be9c:     	str	x8, [x19]
100e8bea0:     	b.ne	0x100e8bde0 <_impl_backend$services$subscription_gate_manifest$$$function__13_get_subscription_gate_active_only_model_ids+0x1ec>
100e8bea4:     	b	0x100e8bdc8 <_impl_backend$services$subscription_gate_manifest$$$function__13_get_subscription_gate_active_only_model_ids+0x1d4>
100e8bea8:     	adrp	x8, 0x102625000 <__MergedGlobals.107+0x618>
100e8beac:     	ldr	x2, [x8, #0x630]
100e8beb0:     	mov	x1, sp
100e8beb4:     	mov	x0, x19
100e8beb8:     	bl	0x10256ea78 <_RAISE_CURRENT_EXCEPTION_NAME_ERROR>
100e8bebc:     	mov	w1, #0x91               ; =145
100e8bec0:     	ldr	x21, [sp, #0x10]
100e8bec4:     	cbnz	x21, 0x100e8be4c <_impl_backend$services$subscription_gate_manifest$$$function__13_get_subscription_gate_active_only_model_ids+0x258>
100e8bec8:     	mov	x0, x20
100e8becc:     	bl	0x102443930 <_MAKE_TRACEBACK>
100e8bed0:     	ldr	x8, [sp, #0x10]
100e8bed4:     	cbz	x8, 0x100e8bf00 <_impl_backend$services$subscription_gate_manifest$$$function__13_get_subscription_gate_active_only_model_ids+0x30c>
100e8bed8:     	ldr	x9, [x8]
100e8bedc:     	subs	x9, x9, #0x1
100e8bee0:     	str	x9, [x8]
100e8bee4:     	b.ne	0x100e8bf00 <_impl_backend$services$subscription_gate_manifest$$$function__13_get_subscription_gate_active_only_model_ids+0x30c>
100e8bee8:     	ldr	x9, [x8, #0x8]
100e8beec:     	ldr	x9, [x9, #0x30]
100e8bef0:     	mov	x21, x0
100e8bef4:     	mov	x0, x8
100e8bef8:     	blr	x9
100e8befc:     	mov	x0, x21
100e8bf00:     	str	x0, [sp, #0x10]
100e8bf04:     	mov	x0, x20
100e8bf08:     	mov	x1, #0x0                ; =0
100e8bf0c:     	bl	0x102408294 <_Nuitka_Frame_AttachLocals>
100e8bf10:     	ldr	x0, [x23, #0x410]
100e8bf14:     	cmp	x20, x0
100e8bf18:     	b.ne	0x100e8bf3c <_impl_backend$services$subscription_gate_manifest$$$function__13_get_subscription_gate_active_only_model_ids+0x348>
100e8bf1c:     	ldr	x8, [x0]
100e8bf20:     	subs	x8, x8, #0x1
100e8bf24:     	str	x8, [x0]
100e8bf28:     	b.ne	0x100e8bf38 <_impl_backend$services$subscription_gate_manifest$$$function__13_get_subscription_gate_active_only_model_ids+0x344>
100e8bf2c:     	ldr	x8, [x0, #0x8]
100e8bf30:     	ldr	x8, [x8, #0x30]
100e8bf34:     	blr	x8
100e8bf38:     	str	xzr, [x23, #0x410]
100e8bf3c:     	ldr	x8, [x19, #0x38]
100e8bf40:     	ldr	x9, [x8, #0x8]
100e8bf44:     	ldp	x20, x9, [x9, #0x28]
100e8bf48:     	str	x9, [x8, #0x8]
100e8bf4c:     	mov	w8, #-0x1               ; =-1
100e8bf50:     	str	w8, [x20, #0x40]
100e8bf54:     	ldr	x0, [x20, #0x10]
100e8bf58:     	cbz	x0, 0x100e8bf70 <_impl_backend$services$subscription_gate_manifest$$$function__13_get_subscription_gate_active_only_model_ids+0x37c>
100e8bf5c:     	str	xzr, [x20, #0x10]
100e8bf60:     	ldr	x8, [x0]
100e8bf64:     	subs	x8, x8, #0x1
100e8bf68:     	str	x8, [x0]
100e8bf6c:     	b.eq	0x100e8c048 <_impl_backend$services$subscription_gate_manifest$$$function__13_get_subscription_gate_active_only_model_ids+0x454>
100e8bf70:     	ldr	x8, [x20]
100e8bf74:     	subs	x8, x8, #0x1
100e8bf78:     	str	x8, [x20]
100e8bf7c:     	b.ne	0x100e8bf90 <_impl_backend$services$subscription_gate_manifest$$$function__13_get_subscription_gate_active_only_model_ids+0x39c>
100e8bf80:     	ldr	x8, [x20, #0x8]
100e8bf84:     	ldr	x8, [x8, #0x30]
100e8bf88:     	mov	x0, x20
100e8bf8c:     	blr	x8
100e8bf90:     	str	xzr, [x20, #0x88]
100e8bf94:     	ldr	x8, [sp, #0x10]
100e8bf98:     	ldp	x0, x21, [x19, #0x60]
100e8bf9c:     	ldr	x20, [x19, #0x70]
100e8bfa0:     	ldr	q0, [sp]
100e8bfa4:     	str	q0, [x19, #0x60]
100e8bfa8:     	str	x8, [x19, #0x70]
100e8bfac:     	cbz	x0, 0x100e8bfcc <_impl_backend$services$subscription_gate_manifest$$$function__13_get_subscription_gate_active_only_model_ids+0x3d8>
100e8bfb0:     	ldr	x8, [x0]
100e8bfb4:     	subs	x8, x8, #0x1
100e8bfb8:     	str	x8, [x0]
100e8bfbc:     	b.ne	0x100e8bfcc <_impl_backend$services$subscription_gate_manifest$$$function__13_get_subscription_gate_active_only_model_ids+0x3d8>
100e8bfc0:     	ldr	x8, [x0, #0x8]
100e8bfc4:     	ldr	x8, [x8, #0x30]
100e8bfc8:     	blr	x8
100e8bfcc:     	cbz	x21, 0x100e8bff0 <_impl_backend$services$subscription_gate_manifest$$$function__13_get_subscription_gate_active_only_model_ids+0x3fc>
100e8bfd0:     	ldr	x8, [x21]
100e8bfd4:     	subs	x8, x8, #0x1
100e8bfd8:     	str	x8, [x21]
100e8bfdc:     	b.ne	0x100e8bff0 <_impl_backend$services$subscription_gate_manifest$$$function__13_get_subscription_gate_active_only_model_ids+0x3fc>
100e8bfe0:     	ldr	x8, [x21, #0x8]
100e8bfe4:     	ldr	x8, [x8, #0x30]
100e8bfe8:     	mov	x0, x21
100e8bfec:     	blr	x8
100e8bff0:     	cbz	x20, 0x100e8c014 <_impl_backend$services$subscription_gate_manifest$$$function__13_get_subscription_gate_active_only_model_ids+0x420>
100e8bff4:     	ldr	x8, [x20]
100e8bff8:     	subs	x8, x8, #0x1
100e8bffc:     	str	x8, [x20]
100e8c000:     	b.ne	0x100e8c014 <_impl_backend$services$subscription_gate_manifest$$$function__13_get_subscription_gate_active_only_model_ids+0x420>
100e8c004:     	ldr	x8, [x20, #0x8]
100e8c008:     	ldr	x8, [x8, #0x30]
100e8c00c:     	mov	x0, x20
100e8c010:     	blr	x8
100e8c014:     	mov	x0, #0x0                ; =0
100e8c018:     	ldr	x8, [sp, #0x28]
100e8c01c:     	adrp	x9, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100e8c020:     	ldr	x9, [x9, #0x10]
100e8c024:     	ldr	x9, [x9]
100e8c028:     	cmp	x9, x8
100e8c02c:     	b.ne	0x100e8c068 <_impl_backend$services$subscription_gate_manifest$$$function__13_get_subscription_gate_active_only_model_ids+0x474>
100e8c030:     	ldp	x29, x30, [sp, #0x60]
100e8c034:     	ldp	x20, x19, [sp, #0x50]
100e8c038:     	ldp	x22, x21, [sp, #0x40]
100e8c03c:     	ldp	x24, x23, [sp, #0x30]
100e8c040:     	add	sp, sp, #0x70
100e8c044:     	ret
100e8c048:     	ldr	x8, [x0, #0x8]
100e8c04c:     	ldr	x8, [x8, #0x30]
100e8c050:     	blr	x8
100e8c054:     	ldr	x8, [x20]
100e8c058:     	subs	x8, x8, #0x1
100e8c05c:     	str	x8, [x20]
100e8c060:     	b.ne	0x100e8bf90 <_impl_backend$services$subscription_gate_manifest$$$function__13_get_subscription_gate_active_only_model_ids+0x39c>
100e8c064:     	b	0x100e8bf80 <_impl_backend$services$subscription_gate_manifest$$$function__13_get_subscription_gate_active_only_model_ids+0x38c>
100e8c068:     	bl	0x1025930f0 <dyld_stub_binder+0x1025930f0>

0000000100e8cd70 <_impl_backend$services$subscription_gate_manifest$$$function__14_get_runninghub_subscription_workflow_ids>:
100e8cd70:     	sub	sp, sp, #0xe0
100e8cd74:     	stp	x28, x27, [sp, #0x80]
100e8cd78:     	stp	x26, x25, [sp, #0x90]
100e8cd7c:     	stp	x24, x23, [sp, #0xa0]
100e8cd80:     	stp	x22, x21, [sp, #0xb0]
100e8cd84:     	stp	x20, x19, [sp, #0xc0]
100e8cd88:     	stp	x29, x30, [sp, #0xd0]
100e8cd8c:     	add	x29, sp, #0xd0
100e8cd90:     	mov	x20, x0
100e8cd94:     	stp	xzr, xzr, [sp, #0x60]
100e8cd98:     	str	xzr, [sp, #0x70]
100e8cd9c:     	mov	x0, #0x0                ; =0
100e8cda0:     	bl	0x102592da8 <dyld_stub_binder+0x102592da8>
100e8cda4:     	mov	x19, x0
100e8cda8:     	adrp	x28, 0x102625000 <__MergedGlobals.107+0x618>
100e8cdac:     	ldr	x21, [x28, #0x420]
100e8cdb0:     	cbz	x21, 0x100e8cdf0 <_impl_backend$services$subscription_gate_manifest$$$function__14_get_runninghub_subscription_workflow_ids+0x80>
100e8cdb4:     	ldr	x8, [x21]
100e8cdb8:     	cmp	x8, #0x2
100e8cdbc:     	b.lt	0x100e8cdcc <_impl_backend$services$subscription_gate_manifest$$$function__14_get_runninghub_subscription_workflow_ids+0x5c>
100e8cdc0:     	sub	x8, x8, #0x1
100e8cdc4:     	str	x8, [x21]
100e8cdc8:     	b	0x100e8cdf0 <_impl_backend$services$subscription_gate_manifest$$$function__14_get_runninghub_subscription_workflow_ids+0x80>
100e8cdcc:     	ldr	x9, [x21, #0x10]
100e8cdd0:     	cbz	x9, 0x100e8ce18 <_impl_backend$services$subscription_gate_manifest$$$function__14_get_runninghub_subscription_workflow_ids+0xa8>
100e8cdd4:     	subs	x8, x8, #0x1
100e8cdd8:     	str	x8, [x21]
100e8cddc:     	b.ne	0x100e8cdf0 <_impl_backend$services$subscription_gate_manifest$$$function__14_get_runninghub_subscription_workflow_ids+0x80>
100e8cde0:     	ldr	x8, [x21, #0x8]
100e8cde4:     	ldr	x8, [x8, #0x30]
100e8cde8:     	mov	x0, x21
100e8cdec:     	blr	x8
100e8cdf0:     	adrp	x22, 0x102625000 <__MergedGlobals.107+0x618>
100e8cdf4:     	add	x22, x22, #0x320
100e8cdf8:     	ldr	x1, [x22]
100e8cdfc:     	adrp	x8, 0x1025d1000 <_global_constants+0x88>
100e8ce00:     	ldr	x2, [x8, #0xe20]
100e8ce04:     	mov	x0, x20
100e8ce08:     	mov	w3, #0x18               ; =24
100e8ce0c:     	bl	0x102407d40 <_MAKE_FUNCTION_FRAME>
100e8ce10:     	mov	x21, x0
100e8ce14:     	str	x0, [x22, #0x100]
100e8ce18:     	ldr	x9, [x20, #0x38]
100e8ce1c:     	add	x10, x21, #0x58
100e8ce20:     	ldr	x8, [x9, #0x8]
100e8ce24:     	str	x8, [x21, #0x88]
100e8ce28:     	str	x10, [x9, #0x8]
100e8ce2c:     	cbz	x8, 0x100e8ce78 <_impl_backend$services$subscription_gate_manifest$$$function__14_get_runninghub_subscription_workflow_ids+0x108>
100e8ce30:     	ldrb	w9, [x8, #0x45]
100e8ce34:     	cmp	w9, #0x1
100e8ce38:     	b.eq	0x100e8ce58 <_impl_backend$services$subscription_gate_manifest$$$function__14_get_runninghub_subscription_workflow_ids+0xe8>
100e8ce3c:     	ldr	x9, [x8, #0x38]
100e8ce40:     	ldr	x10, [x8, #0x20]
100e8ce44:     	ldrsw	x11, [x10, #0xa8]
100e8ce48:     	add	x10, x10, x11, lsl #1
100e8ce4c:     	add	x10, x10, #0xb8
100e8ce50:     	cmp	x9, x10
100e8ce54:     	b.lo	0x100e8ce78 <_impl_backend$services$subscription_gate_manifest$$$function__14_get_runninghub_subscription_workflow_ids+0x108>
100e8ce58:     	ldr	x9, [x21, #0x80]
100e8ce5c:     	cbz	x9, 0x100e8ce78 <_impl_backend$services$subscription_gate_manifest$$$function__14_get_runninghub_subscription_workflow_ids+0x108>
100e8ce60:     	ldr	x8, [x8, #0x28]
100e8ce64:     	str	x8, [x9, #0x10]
100e8ce68:     	cbz	x8, 0x100e8ce78 <_impl_backend$services$subscription_gate_manifest$$$function__14_get_runninghub_subscription_workflow_ids+0x108>
100e8ce6c:     	ldr	x9, [x8]
100e8ce70:     	add	x9, x9, #0x1
100e8ce74:     	str	x9, [x8]
100e8ce78:     	str	wzr, [x21, #0x40]
100e8ce7c:     	ldr	x8, [x21]
100e8ce80:     	add	x8, x8, #0x1
100e8ce84:     	str	x8, [x21]
100e8ce88:     	bl	0x100e886bc <_module_var_accessor_backend$services$subscription_gate_manifest$SUBSCRIPTION_GATE_MANIFESTS>
100e8ce8c:     	cbz	x0, 0x100e8e0b4 <_impl_backend$services$subscription_gate_manifest$$$function__14_get_runninghub_subscription_workflow_ids+0x1344>
100e8ce90:     	bl	0x1024c43b8 <_MAKE_ITERATOR>
100e8ce94:     	cbz	x0, 0x100e8d880 <_impl_backend$services$subscription_gate_manifest$$$function__14_get_runninghub_subscription_workflow_ids+0xb10>
100e8ce98:     	mov	x23, x0
100e8ce9c:     	mov	x25, #0x0               ; =0
100e8cea0:     	mov	x22, #0x0               ; =0
100e8cea4:     	mov	w28, #0x9a              ; =154
100e8cea8:     	mov	x24, x25
100e8ceac:     	mov	x27, x22
100e8ceb0:     	b	0x100e8ced0 <_impl_backend$services$subscription_gate_manifest$$$function__14_get_runninghub_subscription_workflow_ids+0x160>
100e8ceb4:     	mov	w26, #0x1               ; =1
100e8ceb8:     	ldr	x8, [x25]
100e8cebc:     	subs	x8, x8, #0x1
100e8cec0:     	str	x8, [x25]
100e8cec4:     	b.eq	0x100e8d264 <_impl_backend$services$subscription_gate_manifest$$$function__14_get_runninghub_subscription_workflow_ids+0x4f4>
100e8cec8:     	mov	x27, x22
100e8cecc:     	cbnz	w26, 0x100e8d298 <_impl_backend$services$subscription_gate_manifest$$$function__14_get_runninghub_subscription_workflow_ids+0x528>
100e8ced0:     	ldr	x8, [x23, #0x8]
100e8ced4:     	ldr	x8, [x8, #0xe0]
100e8ced8:     	cbz	x8, 0x100e8dc04 <_impl_backend$services$subscription_gate_manifest$$$function__14_get_runninghub_subscription_workflow_ids+0xe94>
100e8cedc:     	mov	x0, x23
100e8cee0:     	blr	x8
100e8cee4:     	cbz	x0, 0x100e8dc14 <_impl_backend$services$subscription_gate_manifest$$$function__14_get_runninghub_subscription_workflow_ids+0xea4>
100e8cee8:     	mov	x22, x0
100e8ceec:     	cbz	x27, 0x100e8cf40 <_impl_backend$services$subscription_gate_manifest$$$function__14_get_runninghub_subscription_workflow_ids+0x1d0>
100e8cef0:     	ldr	x8, [x27]
100e8cef4:     	subs	x8, x8, #0x1
100e8cef8:     	str	x8, [x27]
100e8cefc:     	b.ne	0x100e8cf10 <_impl_backend$services$subscription_gate_manifest$$$function__14_get_runninghub_subscription_workflow_ids+0x1a0>
100e8cf00:     	ldr	x8, [x27, #0x8]
100e8cf04:     	ldr	x8, [x8, #0x30]
100e8cf08:     	mov	x0, x27
100e8cf0c:     	blr	x8
100e8cf10:     	ldr	x8, [x22]
100e8cf14:     	add	x8, x8, #0x1
100e8cf18:     	str	x8, [x22]
100e8cf1c:     	ldr	x8, [x27]
100e8cf20:     	subs	x8, x8, #0x1
100e8cf24:     	str	x8, [x27]
100e8cf28:     	b.ne	0x100e8cf4c <_impl_backend$services$subscription_gate_manifest$$$function__14_get_runninghub_subscription_workflow_ids+0x1dc>
100e8cf2c:     	ldr	x8, [x27, #0x8]
100e8cf30:     	ldr	x8, [x8, #0x30]
100e8cf34:     	mov	x0, x27
100e8cf38:     	blr	x8
100e8cf3c:     	b	0x100e8cf4c <_impl_backend$services$subscription_gate_manifest$$$function__14_get_runninghub_subscription_workflow_ids+0x1dc>
100e8cf40:     	ldr	x8, [x22]
100e8cf44:     	add	x8, x8, #0x1
100e8cf48:     	str	x8, [x22]
100e8cf4c:     	adrp	x8, 0x1025d0000 <_Nuitka_Loader_Type+0x30>
100e8cf50:     	add	x8, x8, #0xf78
100e8cf54:     	ldr	x2, [x8, #0x160]
100e8cf58:     	mov	x0, x20
100e8cf5c:     	mov	x1, x22
100e8cf60:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
100e8cf64:     	cbz	x0, 0x100e8d7ec <_impl_backend$services$subscription_gate_manifest$$$function__14_get_runninghub_subscription_workflow_ids+0xa7c>
100e8cf68:     	mov	x26, x0
100e8cf6c:     	str	w28, [x21, #0x28]
100e8cf70:     	adrp	x8, 0x102625000 <__MergedGlobals.107+0x618>
100e8cf74:     	ldr	x2, [x8, #0x528]
100e8cf78:     	mov	x0, x20
100e8cf7c:     	mov	x1, x26
100e8cf80:     	bl	0x10257083c <_CALL_FUNCTION_WITH_POS_ARGS1>
100e8cf84:     	mov	x25, x0
100e8cf88:     	ldr	x8, [x26]
100e8cf8c:     	subs	x8, x8, #0x1
100e8cf90:     	str	x8, [x26]
100e8cf94:     	b.ne	0x100e8cfa8 <_impl_backend$services$subscription_gate_manifest$$$function__14_get_runninghub_subscription_workflow_ids+0x238>
100e8cf98:     	ldr	x8, [x26, #0x8]
100e8cf9c:     	ldr	x8, [x8, #0x30]
100e8cfa0:     	mov	x0, x26
100e8cfa4:     	blr	x8
100e8cfa8:     	cbz	x25, 0x100e8d7ec <_impl_backend$services$subscription_gate_manifest$$$function__14_get_runninghub_subscription_workflow_ids+0xa7c>
100e8cfac:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100e8cfb0:     	ldr	x8, [x8, #0x3a0]
100e8cfb4:     	cmp	x25, x8
100e8cfb8:     	b.eq	0x100e8d004 <_impl_backend$services$subscription_gate_manifest$$$function__14_get_runninghub_subscription_workflow_ids+0x294>
100e8cfbc:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100e8cfc0:     	ldr	x8, [x8, #0x380]
100e8cfc4:     	cmp	x25, x8
100e8cfc8:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100e8cfcc:     	ldr	x8, [x8, #0x388]
100e8cfd0:     	ccmp	x25, x8, #0x4, ne
100e8cfd4:     	b.eq	0x100e8d054 <_impl_backend$services$subscription_gate_manifest$$$function__14_get_runninghub_subscription_workflow_ids+0x2e4>
100e8cfd8:     	ldr	x8, [x25, #0x8]
100e8cfdc:     	ldr	x9, [x8, #0x60]
100e8cfe0:     	cbz	x9, 0x100e8d00c <_impl_backend$services$subscription_gate_manifest$$$function__14_get_runninghub_subscription_workflow_ids+0x29c>
100e8cfe4:     	ldr	x9, [x9, #0x48]
100e8cfe8:     	cbz	x9, 0x100e8d00c <_impl_backend$services$subscription_gate_manifest$$$function__14_get_runninghub_subscription_workflow_ids+0x29c>
100e8cfec:     	mov	x0, x25
100e8cff0:     	blr	x9
100e8cff4:     	sxtw	x0, w0
100e8cff8:     	cmp	x0, #0x0
100e8cffc:     	b.gt	0x100e8d08c <_impl_backend$services$subscription_gate_manifest$$$function__14_get_runninghub_subscription_workflow_ids+0x31c>
100e8d000:     	b	0x100e8d050 <_impl_backend$services$subscription_gate_manifest$$$function__14_get_runninghub_subscription_workflow_ids+0x2e0>
100e8d004:     	mov	x25, x8
100e8d008:     	b	0x100e8d08c <_impl_backend$services$subscription_gate_manifest$$$function__14_get_runninghub_subscription_workflow_ids+0x31c>
100e8d00c:     	ldr	x9, [x8, #0x70]
100e8d010:     	cbz	x9, 0x100e8d030 <_impl_backend$services$subscription_gate_manifest$$$function__14_get_runninghub_subscription_workflow_ids+0x2c0>
100e8d014:     	ldr	x9, [x9]
100e8d018:     	cbz	x9, 0x100e8d030 <_impl_backend$services$subscription_gate_manifest$$$function__14_get_runninghub_subscription_workflow_ids+0x2c0>
100e8d01c:     	mov	x0, x25
100e8d020:     	blr	x9
100e8d024:     	cmp	x0, #0x0
100e8d028:     	b.gt	0x100e8d08c <_impl_backend$services$subscription_gate_manifest$$$function__14_get_runninghub_subscription_workflow_ids+0x31c>
100e8d02c:     	b	0x100e8d050 <_impl_backend$services$subscription_gate_manifest$$$function__14_get_runninghub_subscription_workflow_ids+0x2e0>
100e8d030:     	ldr	x8, [x8, #0x68]
100e8d034:     	cbz	x8, 0x100e8d08c <_impl_backend$services$subscription_gate_manifest$$$function__14_get_runninghub_subscription_workflow_ids+0x31c>
100e8d038:     	ldr	x8, [x8]
100e8d03c:     	cbz	x8, 0x100e8d08c <_impl_backend$services$subscription_gate_manifest$$$function__14_get_runninghub_subscription_workflow_ids+0x31c>
100e8d040:     	mov	x0, x25
100e8d044:     	blr	x8
100e8d048:     	cmp	x0, #0x0
100e8d04c:     	b.gt	0x100e8d08c <_impl_backend$services$subscription_gate_manifest$$$function__14_get_runninghub_subscription_workflow_ids+0x31c>
100e8d050:     	cbnz	x0, 0x100e8db34 <_impl_backend$services$subscription_gate_manifest$$$function__14_get_runninghub_subscription_workflow_ids+0xdc4>
100e8d054:     	ldr	x8, [x25]
100e8d058:     	subs	x8, x8, #0x1
100e8d05c:     	str	x8, [x25]
100e8d060:     	b.ne	0x100e8d074 <_impl_backend$services$subscription_gate_manifest$$$function__14_get_runninghub_subscription_workflow_ids+0x304>
100e8d064:     	ldr	x8, [x25, #0x8]
100e8d068:     	ldr	x8, [x8, #0x30]
100e8d06c:     	mov	x0, x25
100e8d070:     	blr	x8
100e8d074:     	adrp	x8, 0x1025d0000 <_Nuitka_Loader_Type+0x30>
100e8d078:     	add	x8, x8, #0xf78
100e8d07c:     	ldr	x25, [x8, #0x48]
100e8d080:     	ldr	x8, [x25]
100e8d084:     	add	x8, x8, #0x1
100e8d088:     	str	x8, [x25]
100e8d08c:     	mov	x0, x25
100e8d090:     	bl	0x10256f3f4 <_BUILTIN_UNICODE1>
100e8d094:     	mov	x26, x0
100e8d098:     	ldr	x8, [x25]
100e8d09c:     	subs	x8, x8, #0x1
100e8d0a0:     	str	x8, [x25]
100e8d0a4:     	b.ne	0x100e8d0b8 <_impl_backend$services$subscription_gate_manifest$$$function__14_get_runninghub_subscription_workflow_ids+0x348>
100e8d0a8:     	ldr	x8, [x25, #0x8]
100e8d0ac:     	ldr	x8, [x8, #0x30]
100e8d0b0:     	mov	x0, x25
100e8d0b4:     	blr	x8
100e8d0b8:     	cbz	x26, 0x100e8d7ec <_impl_backend$services$subscription_gate_manifest$$$function__14_get_runninghub_subscription_workflow_ids+0xa7c>
100e8d0bc:     	adrp	x8, 0x102625000 <__MergedGlobals.107+0x618>
100e8d0c0:     	ldr	x2, [x8, #0x460]
100e8d0c4:     	mov	x0, x20
100e8d0c8:     	mov	x1, x26
100e8d0cc:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
100e8d0d0:     	mov	x27, x0
100e8d0d4:     	ldr	x8, [x26]
100e8d0d8:     	subs	x8, x8, #0x1
100e8d0dc:     	str	x8, [x26]
100e8d0e0:     	b.ne	0x100e8d0f4 <_impl_backend$services$subscription_gate_manifest$$$function__14_get_runninghub_subscription_workflow_ids+0x384>
100e8d0e4:     	ldr	x8, [x26, #0x8]
100e8d0e8:     	ldr	x8, [x8, #0x30]
100e8d0ec:     	mov	x0, x26
100e8d0f0:     	blr	x8
100e8d0f4:     	cbz	x27, 0x100e8d7ec <_impl_backend$services$subscription_gate_manifest$$$function__14_get_runninghub_subscription_workflow_ids+0xa7c>
100e8d0f8:     	str	w28, [x21, #0x28]
100e8d0fc:     	mov	x0, x20
100e8d100:     	mov	x1, x27
100e8d104:     	bl	0x102569fa0 <_CALL_FUNCTION_NO_ARGS>
100e8d108:     	mov	x25, x0
100e8d10c:     	ldr	x8, [x27]
100e8d110:     	subs	x8, x8, #0x1
100e8d114:     	str	x8, [x27]
100e8d118:     	b.ne	0x100e8d12c <_impl_backend$services$subscription_gate_manifest$$$function__14_get_runninghub_subscription_workflow_ids+0x3bc>
100e8d11c:     	ldr	x8, [x27, #0x8]
100e8d120:     	ldr	x8, [x8, #0x30]
100e8d124:     	mov	x0, x27
100e8d128:     	blr	x8
100e8d12c:     	cbz	x25, 0x100e8d7ec <_impl_backend$services$subscription_gate_manifest$$$function__14_get_runninghub_subscription_workflow_ids+0xa7c>
100e8d130:     	adrp	x8, 0x102625000 <__MergedGlobals.107+0x618>
100e8d134:     	ldr	x2, [x8, #0x658]
100e8d138:     	mov	x0, x20
100e8d13c:     	mov	x1, x25
100e8d140:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
100e8d144:     	mov	x26, x0
100e8d148:     	ldr	x8, [x25]
100e8d14c:     	subs	x8, x8, #0x1
100e8d150:     	str	x8, [x25]
100e8d154:     	b.ne	0x100e8d168 <_impl_backend$services$subscription_gate_manifest$$$function__14_get_runninghub_subscription_workflow_ids+0x3f8>
100e8d158:     	ldr	x8, [x25, #0x8]
100e8d15c:     	ldr	x8, [x8, #0x30]
100e8d160:     	mov	x0, x25
100e8d164:     	blr	x8
100e8d168:     	cbz	x26, 0x100e8d7ec <_impl_backend$services$subscription_gate_manifest$$$function__14_get_runninghub_subscription_workflow_ids+0xa7c>
100e8d16c:     	str	w28, [x21, #0x28]
100e8d170:     	adrp	x8, 0x102625000 <__MergedGlobals.107+0x618>
100e8d174:     	ldr	x2, [x8, #0x660]
100e8d178:     	mov	x0, x20
100e8d17c:     	mov	x1, x26
100e8d180:     	bl	0x10257083c <_CALL_FUNCTION_WITH_POS_ARGS1>
100e8d184:     	mov	x25, x0
100e8d188:     	ldr	x8, [x26]
100e8d18c:     	subs	x8, x8, #0x1
100e8d190:     	str	x8, [x26]
100e8d194:     	b.ne	0x100e8d1a8 <_impl_backend$services$subscription_gate_manifest$$$function__14_get_runninghub_subscription_workflow_ids+0x438>
100e8d198:     	ldr	x8, [x26, #0x8]
100e8d19c:     	ldr	x8, [x8, #0x30]
100e8d1a0:     	mov	x0, x26
100e8d1a4:     	blr	x8
100e8d1a8:     	cbz	x25, 0x100e8d7ec <_impl_backend$services$subscription_gate_manifest$$$function__14_get_runninghub_subscription_workflow_ids+0xa7c>
100e8d1ac:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100e8d1b0:     	ldr	x8, [x8, #0x3a0]
100e8d1b4:     	cmp	x25, x8
100e8d1b8:     	b.eq	0x100e8d250 <_impl_backend$services$subscription_gate_manifest$$$function__14_get_runninghub_subscription_workflow_ids+0x4e0>
100e8d1bc:     	mov	w26, #0x0               ; =0
100e8d1c0:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100e8d1c4:     	ldr	x8, [x8, #0x380]
100e8d1c8:     	cmp	x25, x8
100e8d1cc:     	b.eq	0x100e8ceb8 <_impl_backend$services$subscription_gate_manifest$$$function__14_get_runninghub_subscription_workflow_ids+0x148>
100e8d1d0:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100e8d1d4:     	ldr	x8, [x8, #0x388]
100e8d1d8:     	cmp	x25, x8
100e8d1dc:     	b.eq	0x100e8ceb8 <_impl_backend$services$subscription_gate_manifest$$$function__14_get_runninghub_subscription_workflow_ids+0x148>
100e8d1e0:     	ldr	x8, [x25, #0x8]
100e8d1e4:     	ldr	x9, [x8, #0x60]
100e8d1e8:     	cbz	x9, 0x100e8d20c <_impl_backend$services$subscription_gate_manifest$$$function__14_get_runninghub_subscription_workflow_ids+0x49c>
100e8d1ec:     	ldr	x9, [x9, #0x48]
100e8d1f0:     	cbz	x9, 0x100e8d20c <_impl_backend$services$subscription_gate_manifest$$$function__14_get_runninghub_subscription_workflow_ids+0x49c>
100e8d1f4:     	mov	x0, x25
100e8d1f8:     	blr	x9
100e8d1fc:     	sxtw	x0, w0
100e8d200:     	cmp	x0, #0x0
100e8d204:     	b.gt	0x100e8d250 <_impl_backend$services$subscription_gate_manifest$$$function__14_get_runninghub_subscription_workflow_ids+0x4e0>
100e8d208:     	b	0x100e8d280 <_impl_backend$services$subscription_gate_manifest$$$function__14_get_runninghub_subscription_workflow_ids+0x510>
100e8d20c:     	ldr	x9, [x8, #0x70]
100e8d210:     	cbz	x9, 0x100e8d230 <_impl_backend$services$subscription_gate_manifest$$$function__14_get_runninghub_subscription_workflow_ids+0x4c0>
100e8d214:     	ldr	x9, [x9]
100e8d218:     	cbz	x9, 0x100e8d230 <_impl_backend$services$subscription_gate_manifest$$$function__14_get_runninghub_subscription_workflow_ids+0x4c0>
100e8d21c:     	mov	x0, x25
100e8d220:     	blr	x9
100e8d224:     	cmp	x0, #0x0
100e8d228:     	b.gt	0x100e8d250 <_impl_backend$services$subscription_gate_manifest$$$function__14_get_runninghub_subscription_workflow_ids+0x4e0>
100e8d22c:     	b	0x100e8d280 <_impl_backend$services$subscription_gate_manifest$$$function__14_get_runninghub_subscription_workflow_ids+0x510>
100e8d230:     	ldr	x8, [x8, #0x68]
100e8d234:     	cbz	x8, 0x100e8ceb4 <_impl_backend$services$subscription_gate_manifest$$$function__14_get_runninghub_subscription_workflow_ids+0x144>
100e8d238:     	ldr	x8, [x8]
100e8d23c:     	cbz	x8, 0x100e8d250 <_impl_backend$services$subscription_gate_manifest$$$function__14_get_runninghub_subscription_workflow_ids+0x4e0>
100e8d240:     	mov	x0, x25
100e8d244:     	blr	x8
100e8d248:     	cmp	x0, #0x0
100e8d24c:     	b.le	0x100e8d280 <_impl_backend$services$subscription_gate_manifest$$$function__14_get_runninghub_subscription_workflow_ids+0x510>
100e8d250:     	mov	w26, #0x1               ; =1
100e8d254:     	ldr	x8, [x25]
100e8d258:     	subs	x8, x8, #0x1
100e8d25c:     	str	x8, [x25]
100e8d260:     	b.ne	0x100e8cec8 <_impl_backend$services$subscription_gate_manifest$$$function__14_get_runninghub_subscription_workflow_ids+0x158>
100e8d264:     	ldr	x8, [x25, #0x8]
100e8d268:     	ldr	x8, [x8, #0x30]
100e8d26c:     	mov	x0, x25
100e8d270:     	blr	x8
100e8d274:     	mov	x27, x22
100e8d278:     	cbz	w26, 0x100e8ced0 <_impl_backend$services$subscription_gate_manifest$$$function__14_get_runninghub_subscription_workflow_ids+0x160>
100e8d27c:     	b	0x100e8d298 <_impl_backend$services$subscription_gate_manifest$$$function__14_get_runninghub_subscription_workflow_ids+0x528>
100e8d280:     	csetm	w26, ne
100e8d284:     	ldr	x8, [x25]
100e8d288:     	subs	x8, x8, #0x1
100e8d28c:     	str	x8, [x25]
100e8d290:     	b.ne	0x100e8cec8 <_impl_backend$services$subscription_gate_manifest$$$function__14_get_runninghub_subscription_workflow_ids+0x158>
100e8d294:     	b	0x100e8d264 <_impl_backend$services$subscription_gate_manifest$$$function__14_get_runninghub_subscription_workflow_ids+0x4f4>
100e8d298:     	cmn	w26, #0x1
100e8d29c:     	b.eq	0x100e8d7ec <_impl_backend$services$subscription_gate_manifest$$$function__14_get_runninghub_subscription_workflow_ids+0xa7c>
100e8d2a0:     	adrp	x8, 0x1025d0000 <_Nuitka_Loader_Type+0x30>
100e8d2a4:     	add	x8, x8, #0xf78
100e8d2a8:     	ldr	x2, [x8, #0x160]
100e8d2ac:     	mov	x0, x20
100e8d2b0:     	mov	x1, x22
100e8d2b4:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
100e8d2b8:     	cbz	x0, 0x100e8db14 <_impl_backend$services$subscription_gate_manifest$$$function__14_get_runninghub_subscription_workflow_ids+0xda4>
100e8d2bc:     	mov	x26, x0
100e8d2c0:     	mov	w8, #0x9c               ; =156
100e8d2c4:     	str	w8, [x21, #0x28]
100e8d2c8:     	adrp	x8, 0x102625000 <__MergedGlobals.107+0x618>
100e8d2cc:     	ldr	x2, [x8, #0x558]
100e8d2d0:     	mov	x0, x20
100e8d2d4:     	mov	x1, x26
100e8d2d8:     	bl	0x10257083c <_CALL_FUNCTION_WITH_POS_ARGS1>
100e8d2dc:     	mov	x25, x0
100e8d2e0:     	ldr	x8, [x26]
100e8d2e4:     	subs	x8, x8, #0x1
100e8d2e8:     	str	x8, [x26]
100e8d2ec:     	b.ne	0x100e8d300 <_impl_backend$services$subscription_gate_manifest$$$function__14_get_runninghub_subscription_workflow_ids+0x590>
100e8d2f0:     	ldr	x8, [x26, #0x8]
100e8d2f4:     	ldr	x8, [x8, #0x30]
100e8d2f8:     	mov	x0, x26
100e8d2fc:     	blr	x8
100e8d300:     	cbz	x25, 0x100e8db14 <_impl_backend$services$subscription_gate_manifest$$$function__14_get_runninghub_subscription_workflow_ids+0xda4>
100e8d304:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100e8d308:     	ldr	x8, [x8, #0x3a0]
100e8d30c:     	cmp	x25, x8
100e8d310:     	b.eq	0x100e8d358 <_impl_backend$services$subscription_gate_manifest$$$function__14_get_runninghub_subscription_workflow_ids+0x5e8>
100e8d314:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100e8d318:     	ldr	x8, [x8, #0x380]
100e8d31c:     	cmp	x25, x8
100e8d320:     	b.eq	0x100e8d3a0 <_impl_backend$services$subscription_gate_manifest$$$function__14_get_runninghub_subscription_workflow_ids+0x630>
100e8d324:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100e8d328:     	ldr	x8, [x8, #0x388]
100e8d32c:     	cmp	x25, x8
100e8d330:     	b.eq	0x100e8d3a0 <_impl_backend$services$subscription_gate_manifest$$$function__14_get_runninghub_subscription_workflow_ids+0x630>
100e8d334:     	ldr	x8, [x25, #0x8]
100e8d338:     	ldr	x9, [x8, #0x60]
100e8d33c:     	cbz	x9, 0x100e8d360 <_impl_backend$services$subscription_gate_manifest$$$function__14_get_runninghub_subscription_workflow_ids+0x5f0>
100e8d340:     	ldr	x9, [x9, #0x48]
100e8d344:     	cbz	x9, 0x100e8d360 <_impl_backend$services$subscription_gate_manifest$$$function__14_get_runninghub_subscription_workflow_ids+0x5f0>
100e8d348:     	mov	x0, x25
100e8d34c:     	blr	x9
100e8d350:     	sxtw	x0, w0
100e8d354:     	b	0x100e8d394 <_impl_backend$services$subscription_gate_manifest$$$function__14_get_runninghub_subscription_workflow_ids+0x624>
100e8d358:     	mov	x25, x8
100e8d35c:     	b	0x100e8d3d8 <_impl_backend$services$subscription_gate_manifest$$$function__14_get_runninghub_subscription_workflow_ids+0x668>
100e8d360:     	ldr	x9, [x8, #0x70]
100e8d364:     	cbz	x9, 0x100e8d37c <_impl_backend$services$subscription_gate_manifest$$$function__14_get_runninghub_subscription_workflow_ids+0x60c>
100e8d368:     	ldr	x9, [x9]
100e8d36c:     	cbz	x9, 0x100e8d37c <_impl_backend$services$subscription_gate_manifest$$$function__14_get_runninghub_subscription_workflow_ids+0x60c>
100e8d370:     	mov	x0, x25
100e8d374:     	blr	x9
100e8d378:     	b	0x100e8d394 <_impl_backend$services$subscription_gate_manifest$$$function__14_get_runninghub_subscription_workflow_ids+0x624>
100e8d37c:     	ldr	x8, [x8, #0x68]
100e8d380:     	cbz	x8, 0x100e8d3d8 <_impl_backend$services$subscription_gate_manifest$$$function__14_get_runninghub_subscription_workflow_ids+0x668>
100e8d384:     	ldr	x8, [x8]
100e8d388:     	cbz	x8, 0x100e8d3d8 <_impl_backend$services$subscription_gate_manifest$$$function__14_get_runninghub_subscription_workflow_ids+0x668>
100e8d38c:     	mov	x0, x25
100e8d390:     	blr	x8
100e8d394:     	cmp	x0, #0x0
100e8d398:     	b.gt	0x100e8d3d8 <_impl_backend$services$subscription_gate_manifest$$$function__14_get_runninghub_subscription_workflow_ids+0x668>
100e8d39c:     	cbnz	x0, 0x100e8e0d4 <_impl_backend$services$subscription_gate_manifest$$$function__14_get_runninghub_subscription_workflow_ids+0x1364>
100e8d3a0:     	ldr	x8, [x25]
100e8d3a4:     	subs	x8, x8, #0x1
100e8d3a8:     	str	x8, [x25]
100e8d3ac:     	b.ne	0x100e8d3c0 <_impl_backend$services$subscription_gate_manifest$$$function__14_get_runninghub_subscription_workflow_ids+0x650>
100e8d3b0:     	ldr	x8, [x25, #0x8]
100e8d3b4:     	ldr	x8, [x8, #0x30]
100e8d3b8:     	mov	x0, x25
100e8d3bc:     	blr	x8
100e8d3c0:     	adrp	x8, 0x1025d0000 <_Nuitka_Loader_Type+0x30>
100e8d3c4:     	add	x8, x8, #0xf78
100e8d3c8:     	ldr	x25, [x8, #0x48]
100e8d3cc:     	ldr	x8, [x25]
100e8d3d0:     	add	x8, x8, #0x1
100e8d3d4:     	str	x8, [x25]
100e8d3d8:     	mov	x0, x25
100e8d3dc:     	bl	0x10256f3f4 <_BUILTIN_UNICODE1>
100e8d3e0:     	mov	x26, x0
100e8d3e4:     	ldr	x8, [x25]
100e8d3e8:     	subs	x8, x8, #0x1
100e8d3ec:     	str	x8, [x25]
100e8d3f0:     	b.ne	0x100e8d404 <_impl_backend$services$subscription_gate_manifest$$$function__14_get_runninghub_subscription_workflow_ids+0x694>
100e8d3f4:     	ldr	x8, [x25, #0x8]
100e8d3f8:     	ldr	x8, [x8, #0x30]
100e8d3fc:     	mov	x0, x25
100e8d400:     	blr	x8
100e8d404:     	cbz	x26, 0x100e8db14 <_impl_backend$services$subscription_gate_manifest$$$function__14_get_runninghub_subscription_workflow_ids+0xda4>
100e8d408:     	adrp	x8, 0x102625000 <__MergedGlobals.107+0x618>
100e8d40c:     	ldr	x2, [x8, #0x460]
100e8d410:     	mov	x0, x20
100e8d414:     	mov	x1, x26
100e8d418:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
100e8d41c:     	mov	x27, x0
100e8d420:     	ldr	x8, [x26]
100e8d424:     	subs	x8, x8, #0x1
100e8d428:     	str	x8, [x26]
100e8d42c:     	b.ne	0x100e8d440 <_impl_backend$services$subscription_gate_manifest$$$function__14_get_runninghub_subscription_workflow_ids+0x6d0>
100e8d430:     	ldr	x8, [x26, #0x8]
100e8d434:     	ldr	x8, [x8, #0x30]
100e8d438:     	mov	x0, x26
100e8d43c:     	blr	x8
100e8d440:     	cbz	x27, 0x100e8db14 <_impl_backend$services$subscription_gate_manifest$$$function__14_get_runninghub_subscription_workflow_ids+0xda4>
100e8d444:     	mov	w8, #0x9c               ; =156
100e8d448:     	str	w8, [x21, #0x28]
100e8d44c:     	mov	x0, x20
100e8d450:     	mov	x1, x27
100e8d454:     	bl	0x102569fa0 <_CALL_FUNCTION_NO_ARGS>
100e8d458:     	mov	x25, x0
100e8d45c:     	ldr	x8, [x27]
100e8d460:     	subs	x8, x8, #0x1
100e8d464:     	str	x8, [x27]
100e8d468:     	b.ne	0x100e8d47c <_impl_backend$services$subscription_gate_manifest$$$function__14_get_runninghub_subscription_workflow_ids+0x70c>
100e8d46c:     	ldr	x8, [x27, #0x8]
100e8d470:     	ldr	x8, [x8, #0x30]
100e8d474:     	mov	x0, x27
100e8d478:     	blr	x8
100e8d47c:     	cbz	x25, 0x100e8db14 <_impl_backend$services$subscription_gate_manifest$$$function__14_get_runninghub_subscription_workflow_ids+0xda4>
100e8d480:     	cbz	x24, 0x100e8d4a4 <_impl_backend$services$subscription_gate_manifest$$$function__14_get_runninghub_subscription_workflow_ids+0x734>
100e8d484:     	ldr	x8, [x24]
100e8d488:     	subs	x8, x8, #0x1
100e8d48c:     	str	x8, [x24]
100e8d490:     	b.ne	0x100e8d4a4 <_impl_backend$services$subscription_gate_manifest$$$function__14_get_runninghub_subscription_workflow_ids+0x734>
100e8d494:     	ldr	x8, [x24, #0x8]
100e8d498:     	ldr	x8, [x8, #0x30]
100e8d49c:     	mov	x0, x24
100e8d4a0:     	blr	x8
100e8d4a4:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100e8d4a8:     	ldr	x8, [x8, #0x3a0]
100e8d4ac:     	cmp	x25, x8
100e8d4b0:     	b.eq	0x100e8d534 <_impl_backend$services$subscription_gate_manifest$$$function__14_get_runninghub_subscription_workflow_ids+0x7c4>
100e8d4b4:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100e8d4b8:     	ldr	x8, [x8, #0x380]
100e8d4bc:     	cmp	x25, x8
100e8d4c0:     	b.eq	0x100e8d580 <_impl_backend$services$subscription_gate_manifest$$$function__14_get_runninghub_subscription_workflow_ids+0x810>
100e8d4c4:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100e8d4c8:     	ldr	x8, [x8, #0x388]
100e8d4cc:     	cmp	x25, x8
100e8d4d0:     	b.eq	0x100e8d580 <_impl_backend$services$subscription_gate_manifest$$$function__14_get_runninghub_subscription_workflow_ids+0x810>
100e8d4d4:     	ldr	x8, [x25, #0x8]
100e8d4d8:     	ldr	x9, [x8, #0x60]
100e8d4dc:     	cbz	x9, 0x100e8d4f8 <_impl_backend$services$subscription_gate_manifest$$$function__14_get_runninghub_subscription_workflow_ids+0x788>
100e8d4e0:     	ldr	x9, [x9, #0x48]
100e8d4e4:     	cbz	x9, 0x100e8d4f8 <_impl_backend$services$subscription_gate_manifest$$$function__14_get_runninghub_subscription_workflow_ids+0x788>
100e8d4e8:     	mov	x0, x25
100e8d4ec:     	blr	x9
100e8d4f0:     	sxtw	x0, w0
100e8d4f4:     	b	0x100e8d52c <_impl_backend$services$subscription_gate_manifest$$$function__14_get_runninghub_subscription_workflow_ids+0x7bc>
100e8d4f8:     	ldr	x9, [x8, #0x70]
100e8d4fc:     	cbz	x9, 0x100e8d514 <_impl_backend$services$subscription_gate_manifest$$$function__14_get_runninghub_subscription_workflow_ids+0x7a4>
100e8d500:     	ldr	x9, [x9]
100e8d504:     	cbz	x9, 0x100e8d514 <_impl_backend$services$subscription_gate_manifest$$$function__14_get_runninghub_subscription_workflow_ids+0x7a4>
100e8d508:     	mov	x0, x25
100e8d50c:     	blr	x9
100e8d510:     	b	0x100e8d52c <_impl_backend$services$subscription_gate_manifest$$$function__14_get_runninghub_subscription_workflow_ids+0x7bc>
100e8d514:     	ldr	x8, [x8, #0x68]
100e8d518:     	cbz	x8, 0x100e8d534 <_impl_backend$services$subscription_gate_manifest$$$function__14_get_runninghub_subscription_workflow_ids+0x7c4>
100e8d51c:     	ldr	x8, [x8]
100e8d520:     	cbz	x8, 0x100e8d534 <_impl_backend$services$subscription_gate_manifest$$$function__14_get_runninghub_subscription_workflow_ids+0x7c4>
100e8d524:     	mov	x0, x25
100e8d528:     	blr	x8
100e8d52c:     	cmp	x0, #0x0
100e8d530:     	b.le	0x100e8d57c <_impl_backend$services$subscription_gate_manifest$$$function__14_get_runninghub_subscription_workflow_ids+0x80c>
100e8d534:     	cbz	x19, 0x100e8deac <_impl_backend$services$subscription_gate_manifest$$$function__14_get_runninghub_subscription_workflow_ids+0x113c>
100e8d538:     	mov	w8, #0x9e               ; =158
100e8d53c:     	str	w8, [x21, #0x28]
100e8d540:     	adrp	x8, 0x102625000 <__MergedGlobals.107+0x618>
100e8d544:     	ldr	x2, [x8, #0x670]
100e8d548:     	mov	x0, x20
100e8d54c:     	mov	x1, x19
100e8d550:     	mov	x3, x25
100e8d554:     	bl	0x102575514 <_CALL_METHOD_WITH_SINGLE_ARG>
100e8d558:     	cbz	x0, 0x100e8df90 <_impl_backend$services$subscription_gate_manifest$$$function__14_get_runninghub_subscription_workflow_ids+0x1220>
100e8d55c:     	ldr	x8, [x0]
100e8d560:     	subs	x8, x8, #0x1
100e8d564:     	str	x8, [x0]
100e8d568:     	b.ne	0x100e8d584 <_impl_backend$services$subscription_gate_manifest$$$function__14_get_runninghub_subscription_workflow_ids+0x814>
100e8d56c:     	ldr	x8, [x0, #0x8]
100e8d570:     	ldr	x8, [x8, #0x30]
100e8d574:     	blr	x8
100e8d578:     	b	0x100e8d584 <_impl_backend$services$subscription_gate_manifest$$$function__14_get_runninghub_subscription_workflow_ids+0x814>
100e8d57c:     	cbnz	x0, 0x100e8e110 <_impl_backend$services$subscription_gate_manifest$$$function__14_get_runninghub_subscription_workflow_ids+0x13a0>
100e8d580:     	cbz	x19, 0x100e8dfb0 <_impl_backend$services$subscription_gate_manifest$$$function__14_get_runninghub_subscription_workflow_ids+0x1240>
100e8d584:     	adrp	x8, 0x102625000 <__MergedGlobals.107+0x618>
100e8d588:     	ldr	x2, [x8, #0x678]
100e8d58c:     	mov	x0, x20
100e8d590:     	mov	x1, x19
100e8d594:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
100e8d598:     	cbz	x0, 0x100e8db70 <_impl_backend$services$subscription_gate_manifest$$$function__14_get_runninghub_subscription_workflow_ids+0xe00>
100e8d59c:     	mov	x24, x0
100e8d5a0:     	adrp	x8, 0x1025d0000 <_Nuitka_Loader_Type+0x30>
100e8d5a4:     	add	x8, x8, #0xf78
100e8d5a8:     	ldr	x2, [x8, #0x160]
100e8d5ac:     	mov	x0, x20
100e8d5b0:     	mov	x1, x22
100e8d5b4:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
100e8d5b8:     	cbz	x0, 0x100e8db90 <_impl_backend$services$subscription_gate_manifest$$$function__14_get_runninghub_subscription_workflow_ids+0xe20>
100e8d5bc:     	mov	x27, x0
100e8d5c0:     	mov	w8, #0x9f               ; =159
100e8d5c4:     	str	w8, [x21, #0x28]
100e8d5c8:     	adrp	x8, 0x102625000 <__MergedGlobals.107+0x618>
100e8d5cc:     	ldr	x2, [x8, #0x570]
100e8d5d0:     	mov	x0, x20
100e8d5d4:     	mov	x1, x27
100e8d5d8:     	bl	0x10257083c <_CALL_FUNCTION_WITH_POS_ARGS1>
100e8d5dc:     	mov	x26, x0
100e8d5e0:     	ldr	x8, [x27]
100e8d5e4:     	subs	x8, x8, #0x1
100e8d5e8:     	str	x8, [x27]
100e8d5ec:     	b.ne	0x100e8d600 <_impl_backend$services$subscription_gate_manifest$$$function__14_get_runninghub_subscription_workflow_ids+0x890>
100e8d5f0:     	ldr	x8, [x27, #0x8]
100e8d5f4:     	ldr	x8, [x8, #0x30]
100e8d5f8:     	mov	x0, x27
100e8d5fc:     	blr	x8
100e8d600:     	cbz	x26, 0x100e8dbd4 <_impl_backend$services$subscription_gate_manifest$$$function__14_get_runninghub_subscription_workflow_ids+0xe64>
100e8d604:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100e8d608:     	ldr	x8, [x8, #0x3a0]
100e8d60c:     	cmp	x26, x8
100e8d610:     	b.eq	0x100e8d658 <_impl_backend$services$subscription_gate_manifest$$$function__14_get_runninghub_subscription_workflow_ids+0x8e8>
100e8d614:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100e8d618:     	ldr	x8, [x8, #0x380]
100e8d61c:     	cmp	x26, x8
100e8d620:     	b.eq	0x100e8d6a0 <_impl_backend$services$subscription_gate_manifest$$$function__14_get_runninghub_subscription_workflow_ids+0x930>
100e8d624:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100e8d628:     	ldr	x8, [x8, #0x388]
100e8d62c:     	cmp	x26, x8
100e8d630:     	b.eq	0x100e8d6a0 <_impl_backend$services$subscription_gate_manifest$$$function__14_get_runninghub_subscription_workflow_ids+0x930>
100e8d634:     	ldr	x8, [x26, #0x8]
100e8d638:     	ldr	x9, [x8, #0x60]
100e8d63c:     	cbz	x9, 0x100e8d660 <_impl_backend$services$subscription_gate_manifest$$$function__14_get_runninghub_subscription_workflow_ids+0x8f0>
100e8d640:     	ldr	x9, [x9, #0x48]
100e8d644:     	cbz	x9, 0x100e8d660 <_impl_backend$services$subscription_gate_manifest$$$function__14_get_runninghub_subscription_workflow_ids+0x8f0>
100e8d648:     	mov	x0, x26
100e8d64c:     	blr	x9
100e8d650:     	sxtw	x0, w0
100e8d654:     	b	0x100e8d694 <_impl_backend$services$subscription_gate_manifest$$$function__14_get_runninghub_subscription_workflow_ids+0x924>
100e8d658:     	mov	x26, x8
100e8d65c:     	b	0x100e8d6d8 <_impl_backend$services$subscription_gate_manifest$$$function__14_get_runninghub_subscription_workflow_ids+0x968>
100e8d660:     	ldr	x9, [x8, #0x70]
100e8d664:     	cbz	x9, 0x100e8d67c <_impl_backend$services$subscription_gate_manifest$$$function__14_get_runninghub_subscription_workflow_ids+0x90c>
100e8d668:     	ldr	x9, [x9]
100e8d66c:     	cbz	x9, 0x100e8d67c <_impl_backend$services$subscription_gate_manifest$$$function__14_get_runninghub_subscription_workflow_ids+0x90c>
100e8d670:     	mov	x0, x26
100e8d674:     	blr	x9
100e8d678:     	b	0x100e8d694 <_impl_backend$services$subscription_gate_manifest$$$function__14_get_runninghub_subscription_workflow_ids+0x924>
100e8d67c:     	ldr	x8, [x8, #0x68]
100e8d680:     	cbz	x8, 0x100e8d6d8 <_impl_backend$services$subscription_gate_manifest$$$function__14_get_runninghub_subscription_workflow_ids+0x968>
100e8d684:     	ldr	x8, [x8]
100e8d688:     	cbz	x8, 0x100e8d6d8 <_impl_backend$services$subscription_gate_manifest$$$function__14_get_runninghub_subscription_workflow_ids+0x968>
100e8d68c:     	mov	x0, x26
100e8d690:     	blr	x8
100e8d694:     	cmp	x0, #0x0
100e8d698:     	b.gt	0x100e8d6d8 <_impl_backend$services$subscription_gate_manifest$$$function__14_get_runninghub_subscription_workflow_ids+0x968>
100e8d69c:     	cbnz	x0, 0x100e8e130 <_impl_backend$services$subscription_gate_manifest$$$function__14_get_runninghub_subscription_workflow_ids+0x13c0>
100e8d6a0:     	ldr	x8, [x26]
100e8d6a4:     	subs	x8, x8, #0x1
100e8d6a8:     	str	x8, [x26]
100e8d6ac:     	b.ne	0x100e8d6c0 <_impl_backend$services$subscription_gate_manifest$$$function__14_get_runninghub_subscription_workflow_ids+0x950>
100e8d6b0:     	ldr	x8, [x26, #0x8]
100e8d6b4:     	ldr	x8, [x8, #0x30]
100e8d6b8:     	mov	x0, x26
100e8d6bc:     	blr	x8
100e8d6c0:     	adrp	x8, 0x1025d0000 <_Nuitka_Loader_Type+0x30>
100e8d6c4:     	add	x8, x8, #0xf78
100e8d6c8:     	ldr	x26, [x8]
100e8d6cc:     	ldr	x8, [x26]
100e8d6d0:     	add	x8, x8, #0x1
100e8d6d4:     	str	x8, [x26]
100e8d6d8:     	mov	w8, #0x9f               ; =159
100e8d6dc:     	str	w8, [x21, #0x28]
100e8d6e0:     	mov	x0, x20
100e8d6e4:     	mov	x1, x24
100e8d6e8:     	mov	x2, x26
100e8d6ec:     	bl	0x10256a528 <_CALL_FUNCTION_WITH_SINGLE_ARG>
100e8d6f0:     	mov	x27, x0
100e8d6f4:     	ldr	x8, [x24]
100e8d6f8:     	subs	x8, x8, #0x1
100e8d6fc:     	str	x8, [x24]
100e8d700:     	b.eq	0x100e8d71c <_impl_backend$services$subscription_gate_manifest$$$function__14_get_runninghub_subscription_workflow_ids+0x9ac>
100e8d704:     	ldr	x8, [x26]
100e8d708:     	subs	x8, x8, #0x1
100e8d70c:     	str	x8, [x26]
100e8d710:     	b.eq	0x100e8d73c <_impl_backend$services$subscription_gate_manifest$$$function__14_get_runninghub_subscription_workflow_ids+0x9cc>
100e8d714:     	cbnz	x27, 0x100e8d750 <_impl_backend$services$subscription_gate_manifest$$$function__14_get_runninghub_subscription_workflow_ids+0x9e0>
100e8d718:     	b	0x100e8db70 <_impl_backend$services$subscription_gate_manifest$$$function__14_get_runninghub_subscription_workflow_ids+0xe00>
100e8d71c:     	ldr	x8, [x24, #0x8]
100e8d720:     	ldr	x8, [x8, #0x30]
100e8d724:     	mov	x0, x24
100e8d728:     	blr	x8
100e8d72c:     	ldr	x8, [x26]
100e8d730:     	subs	x8, x8, #0x1
100e8d734:     	str	x8, [x26]
100e8d738:     	b.ne	0x100e8d714 <_impl_backend$services$subscription_gate_manifest$$$function__14_get_runninghub_subscription_workflow_ids+0x9a4>
100e8d73c:     	ldr	x8, [x26, #0x8]
100e8d740:     	ldr	x8, [x8, #0x30]
100e8d744:     	mov	x0, x26
100e8d748:     	blr	x8
100e8d74c:     	cbz	x27, 0x100e8db70 <_impl_backend$services$subscription_gate_manifest$$$function__14_get_runninghub_subscription_workflow_ids+0xe00>
100e8d750:     	ldr	x8, [x27]
100e8d754:     	subs	x8, x8, #0x1
100e8d758:     	str	x8, [x27]
100e8d75c:     	b.ne	0x100e8d770 <_impl_backend$services$subscription_gate_manifest$$$function__14_get_runninghub_subscription_workflow_ids+0xa00>
100e8d760:     	ldr	x8, [x27, #0x8]
100e8d764:     	ldr	x8, [x8, #0x30]
100e8d768:     	mov	x0, x27
100e8d76c:     	blr	x8
100e8d770:     	ldr	x24, [x20, #0x10]
100e8d774:     	ldr	x8, [x24, #0x28]
100e8d778:     	add	x8, x8, #0x160
100e8d77c:     	ldar	w8, [x8]
100e8d780:     	cbnz	w8, 0x100e8d790 <_impl_backend$services$subscription_gate_manifest$$$function__14_get_runninghub_subscription_workflow_ids+0xa20>
100e8d784:     	add	x8, x24, #0x78
100e8d788:     	ldar	w8, [x8]
100e8d78c:     	cbz	w8, 0x100e8d7a0 <_impl_backend$services$subscription_gate_manifest$$$function__14_get_runninghub_subscription_workflow_ids+0xa30>
100e8d790:     	bl	0x102592f7c <dyld_stub_binder+0x102592f7c>
100e8d794:     	tbz	w0, #0x1f, 0x100e8d7a0 <_impl_backend$services$subscription_gate_manifest$$$function__14_get_runninghub_subscription_workflow_ids+0xa30>
100e8d798:     	ldur	x8, [x20, #0x60]
100e8d79c:     	cbnz	x8, 0x100e8d7d0 <_impl_backend$services$subscription_gate_manifest$$$function__14_get_runninghub_subscription_workflow_ids+0xa60>
100e8d7a0:     	add	x8, x24, #0x68
100e8d7a4:     	ldar	w8, [x8]
100e8d7a8:     	cbz	w8, 0x100e8d7b8 <_impl_backend$services$subscription_gate_manifest$$$function__14_get_runninghub_subscription_workflow_ids+0xa48>
100e8d7ac:     	bl	0x1025929b8 <dyld_stub_binder+0x1025929b8>
100e8d7b0:     	mov	x0, x20
100e8d7b4:     	bl	0x102592994 <dyld_stub_binder+0x102592994>
100e8d7b8:     	ldr	x1, [x20, #0x90]
100e8d7bc:     	cbz	x1, 0x100e8cea8 <_impl_backend$services$subscription_gate_manifest$$$function__14_get_runninghub_subscription_workflow_ids+0x138>
100e8d7c0:     	str	xzr, [x20, #0x90]
100e8d7c4:     	mov	x0, x20
100e8d7c8:     	bl	0x100e81f54 <_SET_CURRENT_EXCEPTION_TYPE0>
100e8d7cc:     	ldr	x8, [x20, #0x60]
100e8d7d0:     	str	x8, [sp, #0x60]
100e8d7d4:     	ldur	q0, [x20, #0x68]
100e8d7d8:     	stur	q0, [sp, #0x68]
100e8d7dc:     	stp	xzr, xzr, [x20, #0x60]
100e8d7e0:     	stur	xzr, [x20, #0x70]
100e8d7e4:     	mov	w26, #0x99              ; =153
100e8d7e8:     	b	0x100e8d80c <_impl_backend$services$subscription_gate_manifest$$$function__14_get_runninghub_subscription_workflow_ids+0xa9c>
100e8d7ec:     	ldr	q0, [x20, #0x60]
100e8d7f0:     	str	q0, [sp, #0x60]
100e8d7f4:     	ldr	x8, [x20, #0x70]
100e8d7f8:     	str	x8, [sp, #0x70]
100e8d7fc:     	stp	xzr, xzr, [x20, #0x68]
100e8d800:     	stur	xzr, [x20, #0x60]
100e8d804:     	mov	w26, #0x9a              ; =154
100e8d808:     	mov	x25, x24
100e8d80c:     	adrp	x28, 0x102625000 <__MergedGlobals.107+0x618>
100e8d810:     	ldr	q0, [sp, #0x60]
100e8d814:     	str	q0, [sp, #0x40]
100e8d818:     	ldr	x8, [sp, #0x70]
100e8d81c:     	str	x8, [sp, #0x50]
100e8d820:     	stp	xzr, xzr, [sp, #0x68]
100e8d824:     	str	xzr, [sp, #0x60]
100e8d828:     	mov	x24, x25
100e8d82c:     	ldr	x8, [x22]
100e8d830:     	subs	x8, x8, #0x1
100e8d834:     	str	x8, [x22]
100e8d838:     	b.ne	0x100e8d84c <_impl_backend$services$subscription_gate_manifest$$$function__14_get_runninghub_subscription_workflow_ids+0xadc>
100e8d83c:     	ldr	x8, [x22, #0x8]
100e8d840:     	ldr	x8, [x8, #0x30]
100e8d844:     	mov	x0, x22
100e8d848:     	blr	x8
100e8d84c:     	ldr	x8, [x23]
100e8d850:     	subs	x8, x8, #0x1
100e8d854:     	str	x8, [x23]
100e8d858:     	b.ne	0x100e8d86c <_impl_backend$services$subscription_gate_manifest$$$function__14_get_runninghub_subscription_workflow_ids+0xafc>
100e8d85c:     	ldr	x8, [x23, #0x8]
100e8d860:     	ldr	x8, [x8, #0x30]
100e8d864:     	mov	x0, x23
100e8d868:     	blr	x8
100e8d86c:     	ldr	q0, [sp, #0x40]
100e8d870:     	str	q0, [sp, #0x60]
100e8d874:     	ldr	x8, [sp, #0x50]
100e8d878:     	str	x8, [sp, #0x70]
100e8d87c:     	b	0x100e8d8a4 <_impl_backend$services$subscription_gate_manifest$$$function__14_get_runninghub_subscription_workflow_ids+0xb34>
100e8d880:     	mov	x24, #0x0               ; =0
100e8d884:     	mov	x22, #0x0               ; =0
100e8d888:     	ldr	q0, [x20, #0x60]
100e8d88c:     	str	q0, [sp, #0x60]
100e8d890:     	ldr	x8, [x20, #0x70]
100e8d894:     	str	x8, [sp, #0x70]
100e8d898:     	stp	xzr, xzr, [x20, #0x68]
100e8d89c:     	str	xzr, [x20, #0x60]
100e8d8a0:     	mov	w26, #0x99              ; =153
100e8d8a4:     	ldr	x23, [sp, #0x70]
100e8d8a8:     	cbz	x23, 0x100e8d8e0 <_impl_backend$services$subscription_gate_manifest$$$function__14_get_runninghub_subscription_workflow_ids+0xb70>
100e8d8ac:     	ldr	x8, [x23, #0x18]
100e8d8b0:     	cmp	x8, x21
100e8d8b4:     	b.eq	0x100e8d920 <_impl_backend$services$subscription_gate_manifest$$$function__14_get_runninghub_subscription_workflow_ids+0xbb0>
100e8d8b8:     	mov	x0, x21
100e8d8bc:     	mov	x1, x26
100e8d8c0:     	bl	0x102443930 <_MAKE_TRACEBACK>
100e8d8c4:     	str	x23, [x0, #0x10]
100e8d8c8:     	ldr	x8, [x23]
100e8d8cc:     	add	x8, x8, #0x1
100e8d8d0:     	str	x8, [x23]
100e8d8d4:     	ldr	x8, [sp, #0x70]
100e8d8d8:     	cbnz	x8, 0x100e8d8f4 <_impl_backend$services$subscription_gate_manifest$$$function__14_get_runninghub_subscription_workflow_ids+0xb84>
100e8d8dc:     	b	0x100e8d91c <_impl_backend$services$subscription_gate_manifest$$$function__14_get_runninghub_subscription_workflow_ids+0xbac>
100e8d8e0:     	mov	x0, x21
100e8d8e4:     	mov	x1, x26
100e8d8e8:     	bl	0x102443930 <_MAKE_TRACEBACK>
100e8d8ec:     	ldr	x8, [sp, #0x70]
100e8d8f0:     	cbz	x8, 0x100e8d91c <_impl_backend$services$subscription_gate_manifest$$$function__14_get_runninghub_subscription_workflow_ids+0xbac>
100e8d8f4:     	ldr	x9, [x8]
100e8d8f8:     	subs	x9, x9, #0x1
100e8d8fc:     	str	x9, [x8]
100e8d900:     	b.ne	0x100e8d91c <_impl_backend$services$subscription_gate_manifest$$$function__14_get_runninghub_subscription_workflow_ids+0xbac>
100e8d904:     	ldr	x9, [x8, #0x8]
100e8d908:     	ldr	x9, [x9, #0x30]
100e8d90c:     	mov	x23, x0
100e8d910:     	mov	x0, x8
100e8d914:     	blr	x9
100e8d918:     	mov	x0, x23
100e8d91c:     	str	x0, [sp, #0x70]
100e8d920:     	stp	x22, x24, [sp, #0x8]
100e8d924:     	str	x19, [sp]
100e8d928:     	adrp	x1, 0x102599000 <dyld_stub_binder+0x102599000>
100e8d92c:     	add	x1, x1, #0x97d
100e8d930:     	mov	x0, x21
100e8d934:     	bl	0x102408294 <_Nuitka_Frame_AttachLocals>
100e8d938:     	ldr	x0, [x28, #0x420]
100e8d93c:     	cmp	x21, x0
100e8d940:     	b.ne	0x100e8d964 <_impl_backend$services$subscription_gate_manifest$$$function__14_get_runninghub_subscription_workflow_ids+0xbf4>
100e8d944:     	ldr	x8, [x0]
100e8d948:     	subs	x8, x8, #0x1
100e8d94c:     	str	x8, [x0]
100e8d950:     	b.ne	0x100e8d960 <_impl_backend$services$subscription_gate_manifest$$$function__14_get_runninghub_subscription_workflow_ids+0xbf0>
100e8d954:     	ldr	x8, [x0, #0x8]
100e8d958:     	ldr	x8, [x8, #0x30]
100e8d95c:     	blr	x8
100e8d960:     	str	xzr, [x28, #0x420]
100e8d964:     	ldr	x8, [x20, #0x38]
100e8d968:     	ldr	x9, [x8, #0x8]
100e8d96c:     	ldp	x21, x9, [x9, #0x28]
100e8d970:     	str	x9, [x8, #0x8]
100e8d974:     	mov	w8, #-0x1               ; =-1
100e8d978:     	str	w8, [x21, #0x40]
100e8d97c:     	ldr	x0, [x21, #0x10]
100e8d980:     	cbz	x0, 0x100e8d998 <_impl_backend$services$subscription_gate_manifest$$$function__14_get_runninghub_subscription_workflow_ids+0xc28>
100e8d984:     	str	xzr, [x21, #0x10]
100e8d988:     	ldr	x8, [x0]
100e8d98c:     	subs	x8, x8, #0x1
100e8d990:     	str	x8, [x0]
100e8d994:     	b.eq	0x100e8daf4 <_impl_backend$services$subscription_gate_manifest$$$function__14_get_runninghub_subscription_workflow_ids+0xd84>
100e8d998:     	ldr	x8, [x21]
100e8d99c:     	subs	x8, x8, #0x1
100e8d9a0:     	str	x8, [x21]
100e8d9a4:     	b.ne	0x100e8d9b8 <_impl_backend$services$subscription_gate_manifest$$$function__14_get_runninghub_subscription_workflow_ids+0xc48>
100e8d9a8:     	ldr	x8, [x21, #0x8]
100e8d9ac:     	ldr	x8, [x8, #0x30]
100e8d9b0:     	mov	x0, x21
100e8d9b4:     	blr	x8
100e8d9b8:     	str	xzr, [x21, #0x88]
100e8d9bc:     	ldr	q0, [sp, #0x60]
100e8d9c0:     	str	q0, [sp, #0x20]
100e8d9c4:     	ldr	x8, [sp, #0x70]
100e8d9c8:     	str	x8, [sp, #0x30]
100e8d9cc:     	stp	xzr, xzr, [sp, #0x60]
100e8d9d0:     	str	xzr, [sp, #0x70]
100e8d9d4:     	cbz	x19, 0x100e8d9f8 <_impl_backend$services$subscription_gate_manifest$$$function__14_get_runninghub_subscription_workflow_ids+0xc88>
100e8d9d8:     	ldr	x8, [x19]
100e8d9dc:     	subs	x8, x8, #0x1
100e8d9e0:     	str	x8, [x19]
100e8d9e4:     	b.ne	0x100e8d9f8 <_impl_backend$services$subscription_gate_manifest$$$function__14_get_runninghub_subscription_workflow_ids+0xc88>
100e8d9e8:     	ldr	x8, [x19, #0x8]
100e8d9ec:     	ldr	x8, [x8, #0x30]
100e8d9f0:     	mov	x0, x19
100e8d9f4:     	blr	x8
100e8d9f8:     	cbz	x22, 0x100e8da1c <_impl_backend$services$subscription_gate_manifest$$$function__14_get_runninghub_subscription_workflow_ids+0xcac>
100e8d9fc:     	ldr	x8, [x22]
100e8da00:     	subs	x8, x8, #0x1
100e8da04:     	str	x8, [x22]
100e8da08:     	b.ne	0x100e8da1c <_impl_backend$services$subscription_gate_manifest$$$function__14_get_runninghub_subscription_workflow_ids+0xcac>
100e8da0c:     	ldr	x8, [x22, #0x8]
100e8da10:     	ldr	x8, [x8, #0x30]
100e8da14:     	mov	x0, x22
100e8da18:     	blr	x8
100e8da1c:     	cbz	x24, 0x100e8da40 <_impl_backend$services$subscription_gate_manifest$$$function__14_get_runninghub_subscription_workflow_ids+0xcd0>
100e8da20:     	ldr	x8, [x24]
100e8da24:     	subs	x8, x8, #0x1
100e8da28:     	str	x8, [x24]
100e8da2c:     	b.ne	0x100e8da40 <_impl_backend$services$subscription_gate_manifest$$$function__14_get_runninghub_subscription_workflow_ids+0xcd0>
100e8da30:     	ldr	x8, [x24, #0x8]
100e8da34:     	ldr	x8, [x8, #0x30]
100e8da38:     	mov	x0, x24
100e8da3c:     	blr	x8
100e8da40:     	ldr	q0, [sp, #0x20]
100e8da44:     	str	q0, [sp, #0x60]
100e8da48:     	ldr	x8, [sp, #0x30]
100e8da4c:     	str	x8, [sp, #0x70]
100e8da50:     	ldp	x0, x21, [x20, #0x60]
100e8da54:     	ldr	x19, [x20, #0x70]
100e8da58:     	ldr	q0, [sp, #0x60]
100e8da5c:     	str	q0, [x20, #0x60]
100e8da60:     	str	x8, [x20, #0x70]
100e8da64:     	cbz	x0, 0x100e8da84 <_impl_backend$services$subscription_gate_manifest$$$function__14_get_runninghub_subscription_workflow_ids+0xd14>
100e8da68:     	ldr	x8, [x0]
100e8da6c:     	subs	x8, x8, #0x1
100e8da70:     	str	x8, [x0]
100e8da74:     	b.ne	0x100e8da84 <_impl_backend$services$subscription_gate_manifest$$$function__14_get_runninghub_subscription_workflow_ids+0xd14>
100e8da78:     	ldr	x8, [x0, #0x8]
100e8da7c:     	ldr	x8, [x8, #0x30]
100e8da80:     	blr	x8
100e8da84:     	cbz	x21, 0x100e8daa8 <_impl_backend$services$subscription_gate_manifest$$$function__14_get_runninghub_subscription_workflow_ids+0xd38>
100e8da88:     	ldr	x8, [x21]
100e8da8c:     	subs	x8, x8, #0x1
100e8da90:     	str	x8, [x21]
100e8da94:     	b.ne	0x100e8daa8 <_impl_backend$services$subscription_gate_manifest$$$function__14_get_runninghub_subscription_workflow_ids+0xd38>
100e8da98:     	ldr	x8, [x21, #0x8]
100e8da9c:     	ldr	x8, [x8, #0x30]
100e8daa0:     	mov	x0, x21
100e8daa4:     	blr	x8
100e8daa8:     	cbz	x19, 0x100e8dad0 <_impl_backend$services$subscription_gate_manifest$$$function__14_get_runninghub_subscription_workflow_ids+0xd60>
100e8daac:     	ldr	x8, [x19]
100e8dab0:     	subs	x8, x8, #0x1
100e8dab4:     	str	x8, [x19]
100e8dab8:     	b.ne	0x100e8dacc <_impl_backend$services$subscription_gate_manifest$$$function__14_get_runninghub_subscription_workflow_ids+0xd5c>
100e8dabc:     	ldr	x8, [x19, #0x8]
100e8dac0:     	ldr	x8, [x8, #0x30]
100e8dac4:     	mov	x0, x19
100e8dac8:     	blr	x8
100e8dacc:     	mov	x19, #0x0               ; =0
100e8dad0:     	mov	x0, x19
100e8dad4:     	ldp	x29, x30, [sp, #0xd0]
100e8dad8:     	ldp	x20, x19, [sp, #0xc0]
100e8dadc:     	ldp	x22, x21, [sp, #0xb0]
100e8dae0:     	ldp	x24, x23, [sp, #0xa0]
100e8dae4:     	ldp	x26, x25, [sp, #0x90]
100e8dae8:     	ldp	x28, x27, [sp, #0x80]
100e8daec:     	add	sp, sp, #0xe0
100e8daf0:     	ret
100e8daf4:     	ldr	x8, [x0, #0x8]
100e8daf8:     	ldr	x8, [x8, #0x30]
100e8dafc:     	blr	x8
100e8db00:     	ldr	x8, [x21]
100e8db04:     	subs	x8, x8, #0x1
100e8db08:     	str	x8, [x21]
100e8db0c:     	b.ne	0x100e8d9b8 <_impl_backend$services$subscription_gate_manifest$$$function__14_get_runninghub_subscription_workflow_ids+0xc48>
100e8db10:     	b	0x100e8d9a8 <_impl_backend$services$subscription_gate_manifest$$$function__14_get_runninghub_subscription_workflow_ids+0xc38>
100e8db14:     	ldr	q0, [x20, #0x60]
100e8db18:     	str	q0, [sp, #0x60]
100e8db1c:     	ldr	x8, [x20, #0x70]
100e8db20:     	str	x8, [sp, #0x70]
100e8db24:     	stp	xzr, xzr, [x20, #0x68]
100e8db28:     	stur	xzr, [x20, #0x60]
100e8db2c:     	mov	w26, #0x9c              ; =156
100e8db30:     	b	0x100e8d808 <_impl_backend$services$subscription_gate_manifest$$$function__14_get_runninghub_subscription_workflow_ids+0xa98>
100e8db34:     	ldr	q0, [x20, #0x60]
100e8db38:     	str	q0, [sp, #0x60]
100e8db3c:     	ldr	x8, [x20, #0x70]
100e8db40:     	str	x8, [sp, #0x70]
100e8db44:     	stp	xzr, xzr, [x20, #0x68]
100e8db48:     	stur	xzr, [x20, #0x60]
100e8db4c:     	ldr	x8, [x25]
100e8db50:     	subs	x8, x8, #0x1
100e8db54:     	str	x8, [x25]
100e8db58:     	b.ne	0x100e8d804 <_impl_backend$services$subscription_gate_manifest$$$function__14_get_runninghub_subscription_workflow_ids+0xa94>
100e8db5c:     	ldr	x8, [x25, #0x8]
100e8db60:     	ldr	x8, [x8, #0x30]
100e8db64:     	mov	x0, x25
100e8db68:     	blr	x8
100e8db6c:     	b	0x100e8d804 <_impl_backend$services$subscription_gate_manifest$$$function__14_get_runninghub_subscription_workflow_ids+0xa94>
100e8db70:     	ldr	q0, [x20, #0x60]
100e8db74:     	str	q0, [sp, #0x60]
100e8db78:     	ldr	x8, [x20, #0x70]
100e8db7c:     	str	x8, [sp, #0x70]
100e8db80:     	stp	xzr, xzr, [x20, #0x68]
100e8db84:     	stur	xzr, [x20, #0x60]
100e8db88:     	mov	w26, #0x9f              ; =159
100e8db8c:     	b	0x100e8d80c <_impl_backend$services$subscription_gate_manifest$$$function__14_get_runninghub_subscription_workflow_ids+0xa9c>
100e8db90:     	ldr	q0, [x20, #0x60]
100e8db94:     	str	q0, [sp, #0x60]
100e8db98:     	ldr	x8, [x20, #0x70]
100e8db9c:     	str	x8, [sp, #0x70]
100e8dba0:     	stp	xzr, xzr, [x20, #0x68]
100e8dba4:     	stur	xzr, [x20, #0x60]
100e8dba8:     	ldr	x8, [x24]
100e8dbac:     	subs	x8, x8, #0x1
100e8dbb0:     	str	x8, [x24]
100e8dbb4:     	adrp	x28, 0x102625000 <__MergedGlobals.107+0x618>
100e8dbb8:     	b.ne	0x100e8dbcc <_impl_backend$services$subscription_gate_manifest$$$function__14_get_runninghub_subscription_workflow_ids+0xe5c>
100e8dbbc:     	ldr	x8, [x24, #0x8]
100e8dbc0:     	ldr	x8, [x8, #0x30]
100e8dbc4:     	mov	x0, x24
100e8dbc8:     	blr	x8
100e8dbcc:     	mov	w26, #0x9f              ; =159
100e8dbd0:     	b	0x100e8d810 <_impl_backend$services$subscription_gate_manifest$$$function__14_get_runninghub_subscription_workflow_ids+0xaa0>
100e8dbd4:     	ldr	q0, [x20, #0x60]
100e8dbd8:     	str	q0, [sp, #0x60]
100e8dbdc:     	ldr	x8, [x20, #0x70]
100e8dbe0:     	str	x8, [sp, #0x70]
100e8dbe4:     	stp	xzr, xzr, [x20, #0x68]
100e8dbe8:     	stur	xzr, [x20, #0x60]
100e8dbec:     	ldr	x8, [x24]
100e8dbf0:     	subs	x8, x8, #0x1
100e8dbf4:     	str	x8, [x24]
100e8dbf8:     	b.eq	0x100e8e09c <_impl_backend$services$subscription_gate_manifest$$$function__14_get_runninghub_subscription_workflow_ids+0x132c>
100e8dbfc:     	mov	w26, #0x9f              ; =159
100e8dc00:     	b	0x100e8d80c <_impl_backend$services$subscription_gate_manifest$$$function__14_get_runninghub_subscription_workflow_ids+0xa9c>
100e8dc04:     	adrp	x0, 0x102599000 <dyld_stub_binder+0x102599000>
100e8dc08:     	add	x0, x0, #0x9c7
100e8dc0c:     	mov	x1, x23
100e8dc10:     	bl	0x102406f00 <_SET_CURRENT_EXCEPTION_TYPE_COMPLAINT>
100e8dc14:     	mov	x0, x20
100e8dc18:     	bl	0x100e81c90 <_CHECK_AND_CLEAR_STOP_ITERATION_OCCURRED>
100e8dc1c:     	tbz	w0, #0x0, 0x100e8dce4 <_impl_backend$services$subscription_gate_manifest$$$function__14_get_runninghub_subscription_workflow_ids+0xf74>
100e8dc20:     	adrp	x28, 0x102625000 <__MergedGlobals.107+0x618>
100e8dc24:     	cbz	x27, 0x100e8dc48 <_impl_backend$services$subscription_gate_manifest$$$function__14_get_runninghub_subscription_workflow_ids+0xed8>
100e8dc28:     	ldr	x8, [x27]
100e8dc2c:     	subs	x8, x8, #0x1
100e8dc30:     	str	x8, [x27]
100e8dc34:     	b.ne	0x100e8dc48 <_impl_backend$services$subscription_gate_manifest$$$function__14_get_runninghub_subscription_workflow_ids+0xed8>
100e8dc38:     	ldr	x8, [x27, #0x8]
100e8dc3c:     	ldr	x8, [x8, #0x30]
100e8dc40:     	mov	x0, x27
100e8dc44:     	blr	x8
100e8dc48:     	ldr	x8, [x23]
100e8dc4c:     	subs	x8, x8, #0x1
100e8dc50:     	str	x8, [x23]
100e8dc54:     	b.ne	0x100e8dc68 <_impl_backend$services$subscription_gate_manifest$$$function__14_get_runninghub_subscription_workflow_ids+0xef8>
100e8dc58:     	ldr	x8, [x23, #0x8]
100e8dc5c:     	ldr	x8, [x8, #0x30]
100e8dc60:     	mov	x0, x23
100e8dc64:     	blr	x8
100e8dc68:     	cbz	x19, 0x100e8dd40 <_impl_backend$services$subscription_gate_manifest$$$function__14_get_runninghub_subscription_workflow_ids+0xfd0>
100e8dc6c:     	ldr	x8, [x19]
100e8dc70:     	add	x8, x8, #0x1
100e8dc74:     	str	x8, [x19]
100e8dc78:     	ldr	x8, [x20, #0x38]
100e8dc7c:     	ldr	x9, [x8, #0x8]
100e8dc80:     	ldp	x20, x9, [x9, #0x28]
100e8dc84:     	str	x9, [x8, #0x8]
100e8dc88:     	mov	w8, #-0x1               ; =-1
100e8dc8c:     	str	w8, [x20, #0x40]
100e8dc90:     	ldr	x0, [x20, #0x10]
100e8dc94:     	cbz	x0, 0x100e8dcb8 <_impl_backend$services$subscription_gate_manifest$$$function__14_get_runninghub_subscription_workflow_ids+0xf48>
100e8dc98:     	str	xzr, [x20, #0x10]
100e8dc9c:     	ldr	x8, [x0]
100e8dca0:     	subs	x8, x8, #0x1
100e8dca4:     	str	x8, [x0]
100e8dca8:     	b.ne	0x100e8dcb8 <_impl_backend$services$subscription_gate_manifest$$$function__14_get_runninghub_subscription_workflow_ids+0xf48>
100e8dcac:     	ldr	x8, [x0, #0x8]
100e8dcb0:     	ldr	x8, [x8, #0x30]
100e8dcb4:     	blr	x8
100e8dcb8:     	ldr	x8, [x20]
100e8dcbc:     	subs	x8, x8, #0x1
100e8dcc0:     	str	x8, [x20]
100e8dcc4:     	b.eq	0x100e8de24 <_impl_backend$services$subscription_gate_manifest$$$function__14_get_runninghub_subscription_workflow_ids+0x10b4>
100e8dcc8:     	str	xzr, [x20, #0x88]
100e8dccc:     	ldr	x8, [x19]
100e8dcd0:     	subs	x8, x8, #0x1
100e8dcd4:     	str	x8, [x19]
100e8dcd8:     	b.eq	0x100e8de48 <_impl_backend$services$subscription_gate_manifest$$$function__14_get_runninghub_subscription_workflow_ids+0x10d8>
100e8dcdc:     	cbnz	x27, 0x100e8de5c <_impl_backend$services$subscription_gate_manifest$$$function__14_get_runninghub_subscription_workflow_ids+0x10ec>
100e8dce0:     	b	0x100e8de7c <_impl_backend$services$subscription_gate_manifest$$$function__14_get_runninghub_subscription_workflow_ids+0x110c>
100e8dce4:     	ldr	q0, [x20, #0x60]
100e8dce8:     	str	q0, [sp, #0x60]
100e8dcec:     	ldr	x8, [x20, #0x70]
100e8dcf0:     	str	x8, [sp, #0x70]
100e8dcf4:     	stp	xzr, xzr, [x20, #0x68]
100e8dcf8:     	stur	xzr, [x20, #0x60]
100e8dcfc:     	mov	w26, #0x99              ; =153
100e8dd00:     	adrp	x28, 0x102625000 <__MergedGlobals.107+0x618>
100e8dd04:     	ldr	q0, [sp, #0x60]
100e8dd08:     	str	q0, [sp, #0x40]
100e8dd0c:     	ldr	x8, [sp, #0x70]
100e8dd10:     	str	x8, [sp, #0x50]
100e8dd14:     	stp	xzr, xzr, [sp, #0x68]
100e8dd18:     	str	xzr, [sp, #0x60]
100e8dd1c:     	cbz	x27, 0x100e8dd38 <_impl_backend$services$subscription_gate_manifest$$$function__14_get_runninghub_subscription_workflow_ids+0xfc8>
100e8dd20:     	mov	x22, x27
100e8dd24:     	ldr	x8, [x27]
100e8dd28:     	subs	x8, x8, #0x1
100e8dd2c:     	str	x8, [x27]
100e8dd30:     	b.ne	0x100e8d84c <_impl_backend$services$subscription_gate_manifest$$$function__14_get_runninghub_subscription_workflow_ids+0xadc>
100e8dd34:     	b	0x100e8d83c <_impl_backend$services$subscription_gate_manifest$$$function__14_get_runninghub_subscription_workflow_ids+0xacc>
100e8dd38:     	mov	x22, #0x0               ; =0
100e8dd3c:     	b	0x100e8d84c <_impl_backend$services$subscription_gate_manifest$$$function__14_get_runninghub_subscription_workflow_ids+0xadc>
100e8dd40:     	adrp	x8, 0x102625000 <__MergedGlobals.107+0x618>
100e8dd44:     	ldr	x2, [x8, #0x668]
100e8dd48:     	add	x1, sp, #0x60
100e8dd4c:     	mov	x0, x20
100e8dd50:     	bl	0x10240f32c <_FORMAT_UNBOUND_LOCAL_ERROR>
100e8dd54:     	ldr	x8, [sp, #0x60]
100e8dd58:     	adrp	x9, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100e8dd5c:     	ldr	x9, [x9, #0x388]
100e8dd60:     	cmp	x8, x9
100e8dd64:     	b.eq	0x100e8dd84 <_impl_backend$services$subscription_gate_manifest$$$function__14_get_runninghub_subscription_workflow_ids+0x1014>
100e8dd68:     	cbz	x8, 0x100e8dd84 <_impl_backend$services$subscription_gate_manifest$$$function__14_get_runninghub_subscription_workflow_ids+0x1014>
100e8dd6c:     	add	x8, sp, #0x60
100e8dd70:     	add	x1, sp, #0x60
100e8dd74:     	orr	x2, x8, #0x8
100e8dd78:     	add	x3, x8, #0x10
100e8dd7c:     	mov	x0, x20
100e8dd80:     	bl	0x10240f500 <_Nuitka_Err_NormalizeException>
100e8dd84:     	ldr	x22, [sp, #0x68]
100e8dd88:     	ldr	x23, [x20, #0x140]
100e8dd8c:     	mov	w26, #0xa0              ; =160
100e8dd90:     	cmp	x23, x22
100e8dd94:     	b.eq	0x100e8dea4 <_impl_backend$services$subscription_gate_manifest$$$function__14_get_runninghub_subscription_workflow_ids+0x1134>
100e8dd98:     	cbz	x23, 0x100e8dea4 <_impl_backend$services$subscription_gate_manifest$$$function__14_get_runninghub_subscription_workflow_ids+0x1134>
100e8dd9c:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100e8dda0:     	ldr	x8, [x8, #0x388]
100e8dda4:     	cmp	x23, x8
100e8dda8:     	b.eq	0x100e8dea4 <_impl_backend$services$subscription_gate_manifest$$$function__14_get_runninghub_subscription_workflow_ids+0x1134>
100e8ddac:     	mov	x0, x23
100e8ddb0:     	mov	x8, x0
100e8ddb4:     	ldr	x0, [x0, #0x30]
100e8ddb8:     	cbz	x0, 0x100e8dde4 <_impl_backend$services$subscription_gate_manifest$$$function__14_get_runninghub_subscription_workflow_ids+0x1074>
100e8ddbc:     	cmp	x0, x22
100e8ddc0:     	b.ne	0x100e8ddb0 <_impl_backend$services$subscription_gate_manifest$$$function__14_get_runninghub_subscription_workflow_ids+0x1040>
100e8ddc4:     	str	xzr, [x8, #0x30]
100e8ddc8:     	ldr	x8, [x0]
100e8ddcc:     	subs	x8, x8, #0x1
100e8ddd0:     	str	x8, [x0]
100e8ddd4:     	b.ne	0x100e8dde4 <_impl_backend$services$subscription_gate_manifest$$$function__14_get_runninghub_subscription_workflow_ids+0x1074>
100e8ddd8:     	ldr	x8, [x0, #0x8]
100e8dddc:     	ldr	x8, [x8, #0x30]
100e8dde0:     	blr	x8
100e8dde4:     	ldr	x8, [x23]
100e8dde8:     	add	x8, x8, #0x1
100e8ddec:     	str	x8, [x23]
100e8ddf0:     	ldr	x0, [x22, #0x30]
100e8ddf4:     	str	x23, [x22, #0x30]
100e8ddf8:     	cbz	x0, 0x100e8de18 <_impl_backend$services$subscription_gate_manifest$$$function__14_get_runninghub_subscription_workflow_ids+0x10a8>
100e8ddfc:     	ldr	x8, [x0]
100e8de00:     	subs	x8, x8, #0x1
100e8de04:     	str	x8, [x0]
100e8de08:     	b.ne	0x100e8de18 <_impl_backend$services$subscription_gate_manifest$$$function__14_get_runninghub_subscription_workflow_ids+0x10a8>
100e8de0c:     	ldr	x8, [x0, #0x8]
100e8de10:     	ldr	x8, [x8, #0x30]
100e8de14:     	blr	x8
100e8de18:     	mov	w26, #0xa0              ; =160
100e8de1c:     	mov	x22, x27
100e8de20:     	b	0x100e8d8a4 <_impl_backend$services$subscription_gate_manifest$$$function__14_get_runninghub_subscription_workflow_ids+0xb34>
100e8de24:     	ldr	x8, [x20, #0x8]
100e8de28:     	ldr	x8, [x8, #0x30]
100e8de2c:     	mov	x0, x20
100e8de30:     	blr	x8
100e8de34:     	str	xzr, [x20, #0x88]
100e8de38:     	ldr	x8, [x19]
100e8de3c:     	subs	x8, x8, #0x1
100e8de40:     	str	x8, [x19]
100e8de44:     	b.ne	0x100e8dcdc <_impl_backend$services$subscription_gate_manifest$$$function__14_get_runninghub_subscription_workflow_ids+0xf6c>
100e8de48:     	ldr	x8, [x19, #0x8]
100e8de4c:     	ldr	x8, [x8, #0x30]
100e8de50:     	mov	x0, x19
100e8de54:     	blr	x8
100e8de58:     	cbz	x27, 0x100e8de7c <_impl_backend$services$subscription_gate_manifest$$$function__14_get_runninghub_subscription_workflow_ids+0x110c>
100e8de5c:     	ldr	x8, [x27]
100e8de60:     	subs	x8, x8, #0x1
100e8de64:     	str	x8, [x27]
100e8de68:     	b.ne	0x100e8de7c <_impl_backend$services$subscription_gate_manifest$$$function__14_get_runninghub_subscription_workflow_ids+0x110c>
100e8de6c:     	ldr	x8, [x27, #0x8]
100e8de70:     	ldr	x8, [x8, #0x30]
100e8de74:     	mov	x0, x27
100e8de78:     	blr	x8
100e8de7c:     	cbz	x24, 0x100e8dad0 <_impl_backend$services$subscription_gate_manifest$$$function__14_get_runninghub_subscription_workflow_ids+0xd60>
100e8de80:     	ldr	x8, [x24]
100e8de84:     	subs	x8, x8, #0x1
100e8de88:     	str	x8, [x24]
100e8de8c:     	b.ne	0x100e8dad0 <_impl_backend$services$subscription_gate_manifest$$$function__14_get_runninghub_subscription_workflow_ids+0xd60>
100e8de90:     	ldr	x8, [x24, #0x8]
100e8de94:     	ldr	x8, [x8, #0x30]
100e8de98:     	mov	x0, x24
100e8de9c:     	blr	x8
100e8dea0:     	b	0x100e8dad0 <_impl_backend$services$subscription_gate_manifest$$$function__14_get_runninghub_subscription_workflow_ids+0xd60>
100e8dea4:     	mov	x22, x27
100e8dea8:     	b	0x100e8d8a4 <_impl_backend$services$subscription_gate_manifest$$$function__14_get_runninghub_subscription_workflow_ids+0xb34>
100e8deac:     	adrp	x8, 0x102625000 <__MergedGlobals.107+0x618>
100e8deb0:     	ldr	x2, [x8, #0x668]
100e8deb4:     	add	x1, sp, #0x60
100e8deb8:     	mov	x0, x20
100e8debc:     	bl	0x10240f32c <_FORMAT_UNBOUND_LOCAL_ERROR>
100e8dec0:     	ldr	x8, [sp, #0x60]
100e8dec4:     	adrp	x9, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100e8dec8:     	ldr	x9, [x9, #0x388]
100e8decc:     	cmp	x8, x9
100e8ded0:     	b.eq	0x100e8def0 <_impl_backend$services$subscription_gate_manifest$$$function__14_get_runninghub_subscription_workflow_ids+0x1180>
100e8ded4:     	cbz	x8, 0x100e8def0 <_impl_backend$services$subscription_gate_manifest$$$function__14_get_runninghub_subscription_workflow_ids+0x1180>
100e8ded8:     	add	x8, sp, #0x60
100e8dedc:     	add	x1, sp, #0x60
100e8dee0:     	orr	x2, x8, #0x8
100e8dee4:     	add	x3, x8, #0x10
100e8dee8:     	mov	x0, x20
100e8deec:     	bl	0x10240f500 <_Nuitka_Err_NormalizeException>
100e8def0:     	ldr	x24, [sp, #0x68]
100e8def4:     	ldr	x27, [x20, #0x140]
100e8def8:     	mov	w26, #0x9e              ; =158
100e8defc:     	cmp	x27, x24
100e8df00:     	adrp	x28, 0x102625000 <__MergedGlobals.107+0x618>
100e8df04:     	b.eq	0x100e8d810 <_impl_backend$services$subscription_gate_manifest$$$function__14_get_runninghub_subscription_workflow_ids+0xaa0>
100e8df08:     	cbz	x27, 0x100e8d810 <_impl_backend$services$subscription_gate_manifest$$$function__14_get_runninghub_subscription_workflow_ids+0xaa0>
100e8df0c:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100e8df10:     	ldr	x8, [x8, #0x388]
100e8df14:     	cmp	x27, x8
100e8df18:     	b.eq	0x100e8d810 <_impl_backend$services$subscription_gate_manifest$$$function__14_get_runninghub_subscription_workflow_ids+0xaa0>
100e8df1c:     	mov	x0, x27
100e8df20:     	mov	x8, x0
100e8df24:     	ldr	x0, [x0, #0x30]
100e8df28:     	cbz	x0, 0x100e8df54 <_impl_backend$services$subscription_gate_manifest$$$function__14_get_runninghub_subscription_workflow_ids+0x11e4>
100e8df2c:     	cmp	x0, x24
100e8df30:     	b.ne	0x100e8df20 <_impl_backend$services$subscription_gate_manifest$$$function__14_get_runninghub_subscription_workflow_ids+0x11b0>
100e8df34:     	str	xzr, [x8, #0x30]
100e8df38:     	ldr	x8, [x0]
100e8df3c:     	subs	x8, x8, #0x1
100e8df40:     	str	x8, [x0]
100e8df44:     	b.ne	0x100e8df54 <_impl_backend$services$subscription_gate_manifest$$$function__14_get_runninghub_subscription_workflow_ids+0x11e4>
100e8df48:     	ldr	x8, [x0, #0x8]
100e8df4c:     	ldr	x8, [x8, #0x30]
100e8df50:     	blr	x8
100e8df54:     	ldr	x8, [x27]
100e8df58:     	add	x8, x8, #0x1
100e8df5c:     	str	x8, [x27]
100e8df60:     	ldr	x0, [x24, #0x30]
100e8df64:     	str	x27, [x24, #0x30]
100e8df68:     	cbz	x0, 0x100e8df88 <_impl_backend$services$subscription_gate_manifest$$$function__14_get_runninghub_subscription_workflow_ids+0x1218>
100e8df6c:     	ldr	x8, [x0]
100e8df70:     	subs	x8, x8, #0x1
100e8df74:     	str	x8, [x0]
100e8df78:     	b.ne	0x100e8df88 <_impl_backend$services$subscription_gate_manifest$$$function__14_get_runninghub_subscription_workflow_ids+0x1218>
100e8df7c:     	ldr	x8, [x0, #0x8]
100e8df80:     	ldr	x8, [x8, #0x30]
100e8df84:     	blr	x8
100e8df88:     	mov	w26, #0x9e              ; =158
100e8df8c:     	b	0x100e8e090 <_impl_backend$services$subscription_gate_manifest$$$function__14_get_runninghub_subscription_workflow_ids+0x1320>
100e8df90:     	ldr	q0, [x20, #0x60]
100e8df94:     	str	q0, [sp, #0x60]
100e8df98:     	ldr	x8, [x20, #0x70]
100e8df9c:     	str	x8, [sp, #0x70]
100e8dfa0:     	stp	xzr, xzr, [x20, #0x68]
100e8dfa4:     	stur	xzr, [x20, #0x60]
100e8dfa8:     	mov	w26, #0x9e              ; =158
100e8dfac:     	b	0x100e8d80c <_impl_backend$services$subscription_gate_manifest$$$function__14_get_runninghub_subscription_workflow_ids+0xa9c>
100e8dfb0:     	adrp	x8, 0x102625000 <__MergedGlobals.107+0x618>
100e8dfb4:     	ldr	x2, [x8, #0x668]
100e8dfb8:     	add	x1, sp, #0x60
100e8dfbc:     	mov	x0, x20
100e8dfc0:     	bl	0x10240f32c <_FORMAT_UNBOUND_LOCAL_ERROR>
100e8dfc4:     	ldr	x8, [sp, #0x60]
100e8dfc8:     	adrp	x9, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100e8dfcc:     	ldr	x9, [x9, #0x388]
100e8dfd0:     	cmp	x8, x9
100e8dfd4:     	b.eq	0x100e8dff4 <_impl_backend$services$subscription_gate_manifest$$$function__14_get_runninghub_subscription_workflow_ids+0x1284>
100e8dfd8:     	cbz	x8, 0x100e8dff4 <_impl_backend$services$subscription_gate_manifest$$$function__14_get_runninghub_subscription_workflow_ids+0x1284>
100e8dfdc:     	add	x8, sp, #0x60
100e8dfe0:     	add	x1, sp, #0x60
100e8dfe4:     	orr	x2, x8, #0x8
100e8dfe8:     	add	x3, x8, #0x10
100e8dfec:     	mov	x0, x20
100e8dff0:     	bl	0x10240f500 <_Nuitka_Err_NormalizeException>
100e8dff4:     	ldr	x24, [sp, #0x68]
100e8dff8:     	ldr	x27, [x20, #0x140]
100e8dffc:     	mov	w26, #0x9f              ; =159
100e8e000:     	cmp	x27, x24
100e8e004:     	adrp	x28, 0x102625000 <__MergedGlobals.107+0x618>
100e8e008:     	b.eq	0x100e8d810 <_impl_backend$services$subscription_gate_manifest$$$function__14_get_runninghub_subscription_workflow_ids+0xaa0>
100e8e00c:     	cbz	x27, 0x100e8d810 <_impl_backend$services$subscription_gate_manifest$$$function__14_get_runninghub_subscription_workflow_ids+0xaa0>
100e8e010:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100e8e014:     	ldr	x8, [x8, #0x388]
100e8e018:     	cmp	x27, x8
100e8e01c:     	b.eq	0x100e8d810 <_impl_backend$services$subscription_gate_manifest$$$function__14_get_runninghub_subscription_workflow_ids+0xaa0>
100e8e020:     	mov	x0, x27
100e8e024:     	mov	x8, x0
100e8e028:     	ldr	x0, [x0, #0x30]
100e8e02c:     	cbz	x0, 0x100e8e058 <_impl_backend$services$subscription_gate_manifest$$$function__14_get_runninghub_subscription_workflow_ids+0x12e8>
100e8e030:     	cmp	x0, x24
100e8e034:     	b.ne	0x100e8e024 <_impl_backend$services$subscription_gate_manifest$$$function__14_get_runninghub_subscription_workflow_ids+0x12b4>
100e8e038:     	str	xzr, [x8, #0x30]
100e8e03c:     	ldr	x8, [x0]
100e8e040:     	subs	x8, x8, #0x1
100e8e044:     	str	x8, [x0]
100e8e048:     	b.ne	0x100e8e058 <_impl_backend$services$subscription_gate_manifest$$$function__14_get_runninghub_subscription_workflow_ids+0x12e8>
100e8e04c:     	ldr	x8, [x0, #0x8]
100e8e050:     	ldr	x8, [x8, #0x30]
100e8e054:     	blr	x8
100e8e058:     	ldr	x8, [x27]
100e8e05c:     	add	x8, x8, #0x1
100e8e060:     	str	x8, [x27]
100e8e064:     	ldr	x0, [x24, #0x30]
100e8e068:     	str	x27, [x24, #0x30]
100e8e06c:     	cbz	x0, 0x100e8e08c <_impl_backend$services$subscription_gate_manifest$$$function__14_get_runninghub_subscription_workflow_ids+0x131c>
100e8e070:     	ldr	x8, [x0]
100e8e074:     	subs	x8, x8, #0x1
100e8e078:     	str	x8, [x0]
100e8e07c:     	b.ne	0x100e8e08c <_impl_backend$services$subscription_gate_manifest$$$function__14_get_runninghub_subscription_workflow_ids+0x131c>
100e8e080:     	ldr	x8, [x0, #0x8]
100e8e084:     	ldr	x8, [x8, #0x30]
100e8e088:     	blr	x8
100e8e08c:     	mov	w26, #0x9f              ; =159
100e8e090:     	mov	x27, x22
100e8e094:     	mov	x24, x25
100e8e098:     	b	0x100e8dd04 <_impl_backend$services$subscription_gate_manifest$$$function__14_get_runninghub_subscription_workflow_ids+0xf94>
100e8e09c:     	ldr	x8, [x24, #0x8]
100e8e0a0:     	ldr	x8, [x8, #0x30]
100e8e0a4:     	mov	x0, x24
100e8e0a8:     	blr	x8
100e8e0ac:     	mov	w26, #0x9f              ; =159
100e8e0b0:     	b	0x100e8d80c <_impl_backend$services$subscription_gate_manifest$$$function__14_get_runninghub_subscription_workflow_ids+0xa9c>
100e8e0b4:     	adrp	x8, 0x102625000 <__MergedGlobals.107+0x618>
100e8e0b8:     	ldr	x2, [x8, #0x630]
100e8e0bc:     	add	x1, sp, #0x60
100e8e0c0:     	mov	x0, x20
100e8e0c4:     	bl	0x10256ea78 <_RAISE_CURRENT_EXCEPTION_NAME_ERROR>
100e8e0c8:     	mov	x24, #0x0               ; =0
100e8e0cc:     	mov	x22, #0x0               ; =0
100e8e0d0:     	b	0x100e8d8a0 <_impl_backend$services$subscription_gate_manifest$$$function__14_get_runninghub_subscription_workflow_ids+0xb30>
100e8e0d4:     	ldr	q0, [x20, #0x60]
100e8e0d8:     	str	q0, [sp, #0x60]
100e8e0dc:     	ldr	x8, [x20, #0x70]
100e8e0e0:     	str	x8, [sp, #0x70]
100e8e0e4:     	stp	xzr, xzr, [x20, #0x68]
100e8e0e8:     	stur	xzr, [x20, #0x60]
100e8e0ec:     	ldr	x8, [x25]
100e8e0f0:     	subs	x8, x8, #0x1
100e8e0f4:     	str	x8, [x25]
100e8e0f8:     	b.ne	0x100e8db2c <_impl_backend$services$subscription_gate_manifest$$$function__14_get_runninghub_subscription_workflow_ids+0xdbc>
100e8e0fc:     	ldr	x8, [x25, #0x8]
100e8e100:     	ldr	x8, [x8, #0x30]
100e8e104:     	mov	x0, x25
100e8e108:     	blr	x8
100e8e10c:     	b	0x100e8db2c <_impl_backend$services$subscription_gate_manifest$$$function__14_get_runninghub_subscription_workflow_ids+0xdbc>
100e8e110:     	ldr	q0, [x20, #0x60]
100e8e114:     	str	q0, [sp, #0x60]
100e8e118:     	ldr	x8, [x20, #0x70]
100e8e11c:     	str	x8, [sp, #0x70]
100e8e120:     	stp	xzr, xzr, [x20, #0x68]
100e8e124:     	stur	xzr, [x20, #0x60]
100e8e128:     	mov	w26, #0x9d              ; =157
100e8e12c:     	b	0x100e8d80c <_impl_backend$services$subscription_gate_manifest$$$function__14_get_runninghub_subscription_workflow_ids+0xa9c>
100e8e130:     	ldr	q0, [x20, #0x60]
100e8e134:     	str	q0, [sp, #0x60]
100e8e138:     	ldr	x8, [x20, #0x70]
100e8e13c:     	str	x8, [sp, #0x70]
100e8e140:     	stp	xzr, xzr, [x20, #0x68]
100e8e144:     	stur	xzr, [x20, #0x60]
100e8e148:     	ldr	x8, [x24]
100e8e14c:     	subs	x8, x8, #0x1
100e8e150:     	str	x8, [x24]
100e8e154:     	b.ne	0x100e8e168 <_impl_backend$services$subscription_gate_manifest$$$function__14_get_runninghub_subscription_workflow_ids+0x13f8>
100e8e158:     	ldr	x8, [x24, #0x8]
100e8e15c:     	ldr	x8, [x8, #0x30]
100e8e160:     	mov	x0, x24
100e8e164:     	blr	x8
100e8e168:     	ldr	x8, [x26]
100e8e16c:     	subs	x8, x8, #0x1
100e8e170:     	str	x8, [x26]
100e8e174:     	b.ne	0x100e8dbfc <_impl_backend$services$subscription_gate_manifest$$$function__14_get_runninghub_subscription_workflow_ids+0xe8c>
100e8e178:     	ldr	x8, [x26, #0x8]
100e8e17c:     	ldr	x8, [x8, #0x30]
100e8e180:     	mov	x0, x26
100e8e184:     	b	0x100e8e0a8 <_impl_backend$services$subscription_gate_manifest$$$function__14_get_runninghub_subscription_workflow_ids+0x1338>

0000000100e8e188 <_impl_backend$services$subscription_gate_manifest$$$function__15__build_alias_map>:
100e8e188:     	sub	sp, sp, #0x150
100e8e18c:     	stp	x28, x27, [sp, #0xf0]
100e8e190:     	stp	x26, x25, [sp, #0x100]
100e8e194:     	stp	x24, x23, [sp, #0x110]
100e8e198:     	stp	x22, x21, [sp, #0x120]
100e8e19c:     	stp	x20, x19, [sp, #0x130]
100e8e1a0:     	stp	x29, x30, [sp, #0x140]
100e8e1a4:     	add	x29, sp, #0x140
100e8e1a8:     	mov	x20, x0
100e8e1ac:     	stp	xzr, xzr, [x29, #-0x70]
100e8e1b0:     	stur	xzr, [x29, #-0x60]
100e8e1b4:     	bl	0x10240c230 <_MAKE_DICT_EMPTY>
100e8e1b8:     	mov	x24, x0
100e8e1bc:     	adrp	x8, 0x102625000 <__MergedGlobals.107+0x618>
100e8e1c0:     	ldr	x22, [x8, #0x428]
100e8e1c4:     	cbz	x22, 0x100e8e204 <_impl_backend$services$subscription_gate_manifest$$$function__15__build_alias_map+0x7c>
100e8e1c8:     	ldr	x8, [x22]
100e8e1cc:     	cmp	x8, #0x2
100e8e1d0:     	b.lt	0x100e8e1e0 <_impl_backend$services$subscription_gate_manifest$$$function__15__build_alias_map+0x58>
100e8e1d4:     	sub	x8, x8, #0x1
100e8e1d8:     	str	x8, [x22]
100e8e1dc:     	b	0x100e8e204 <_impl_backend$services$subscription_gate_manifest$$$function__15__build_alias_map+0x7c>
100e8e1e0:     	ldr	x9, [x22, #0x10]
100e8e1e4:     	cbz	x9, 0x100e8e22c <_impl_backend$services$subscription_gate_manifest$$$function__15__build_alias_map+0xa4>
100e8e1e8:     	subs	x8, x8, #0x1
100e8e1ec:     	str	x8, [x22]
100e8e1f0:     	b.ne	0x100e8e204 <_impl_backend$services$subscription_gate_manifest$$$function__15__build_alias_map+0x7c>
100e8e1f4:     	ldr	x8, [x22, #0x8]
100e8e1f8:     	ldr	x8, [x8, #0x30]
100e8e1fc:     	mov	x0, x22
100e8e200:     	blr	x8
100e8e204:     	adrp	x19, 0x102625000 <__MergedGlobals.107+0x618>
100e8e208:     	add	x19, x19, #0x2d8
100e8e20c:     	ldr	x1, [x19]
100e8e210:     	adrp	x8, 0x1025d1000 <_global_constants+0x88>
100e8e214:     	ldr	x2, [x8, #0xe20]
100e8e218:     	mov	x0, x20
100e8e21c:     	mov	w3, #0x38               ; =56
100e8e220:     	bl	0x102407d40 <_MAKE_FUNCTION_FRAME>
100e8e224:     	mov	x22, x0
100e8e228:     	str	x0, [x19, #0x150]
100e8e22c:     	ldr	x9, [x20, #0x38]
100e8e230:     	add	x10, x22, #0x58
100e8e234:     	ldr	x8, [x9, #0x8]
100e8e238:     	str	x8, [x22, #0x88]
100e8e23c:     	str	x10, [x9, #0x8]
100e8e240:     	cbz	x8, 0x100e8e28c <_impl_backend$services$subscription_gate_manifest$$$function__15__build_alias_map+0x104>
100e8e244:     	ldrb	w9, [x8, #0x45]
100e8e248:     	cmp	w9, #0x1
100e8e24c:     	b.eq	0x100e8e26c <_impl_backend$services$subscription_gate_manifest$$$function__15__build_alias_map+0xe4>
100e8e250:     	ldr	x9, [x8, #0x38]
100e8e254:     	ldr	x10, [x8, #0x20]
100e8e258:     	ldrsw	x11, [x10, #0xa8]
100e8e25c:     	add	x10, x10, x11, lsl #1
100e8e260:     	add	x10, x10, #0xb8
100e8e264:     	cmp	x9, x10
100e8e268:     	b.lo	0x100e8e28c <_impl_backend$services$subscription_gate_manifest$$$function__15__build_alias_map+0x104>
100e8e26c:     	ldr	x9, [x22, #0x80]
100e8e270:     	cbz	x9, 0x100e8e28c <_impl_backend$services$subscription_gate_manifest$$$function__15__build_alias_map+0x104>
100e8e274:     	ldr	x8, [x8, #0x28]
100e8e278:     	str	x8, [x9, #0x10]
100e8e27c:     	cbz	x8, 0x100e8e28c <_impl_backend$services$subscription_gate_manifest$$$function__15__build_alias_map+0x104>
100e8e280:     	ldr	x9, [x8]
100e8e284:     	add	x9, x9, #0x1
100e8e288:     	str	x9, [x8]
100e8e28c:     	str	wzr, [x22, #0x40]
100e8e290:     	ldr	x8, [x22]
100e8e294:     	add	x8, x8, #0x1
100e8e298:     	str	x8, [x22]
100e8e29c:     	bl	0x100e886bc <_module_var_accessor_backend$services$subscription_gate_manifest$SUBSCRIPTION_GATE_MANIFESTS>
100e8e2a0:     	cbz	x0, 0x100e8fe9c <_impl_backend$services$subscription_gate_manifest$$$function__15__build_alias_map+0x1d14>
100e8e2a4:     	str	x24, [sp, #0x58]
100e8e2a8:     	bl	0x1024c43b8 <_MAKE_ITERATOR>
100e8e2ac:     	cbz	x0, 0x100e8f434 <_impl_backend$services$subscription_gate_manifest$$$function__15__build_alias_map+0x12ac>
100e8e2b0:     	mov	x24, x0
100e8e2b4:     	stp	xzr, xzr, [sp, #0x60]
100e8e2b8:     	mov	x19, #0x0               ; =0
100e8e2bc:     	mov	x26, #0x0               ; =0
100e8e2c0:     	mov	x21, #0x0               ; =0
100e8e2c4:     	mov	x28, #0x0               ; =0
100e8e2c8:     	ldr	x8, [x24, #0x8]
100e8e2cc:     	ldr	x8, [x8, #0xe0]
100e8e2d0:     	cbz	x8, 0x100e8fbb0 <_impl_backend$services$subscription_gate_manifest$$$function__15__build_alias_map+0x1a28>
100e8e2d4:     	mov	x27, x26
100e8e2d8:     	mov	x23, x21
100e8e2dc:     	mov	x0, x24
100e8e2e0:     	blr	x8
100e8e2e4:     	cbz	x0, 0x100e8f808 <_impl_backend$services$subscription_gate_manifest$$$function__15__build_alias_map+0x1680>
100e8e2e8:     	mov	x21, x0
100e8e2ec:     	cbz	x23, 0x100e8e340 <_impl_backend$services$subscription_gate_manifest$$$function__15__build_alias_map+0x1b8>
100e8e2f0:     	ldr	x8, [x23]
100e8e2f4:     	subs	x8, x8, #0x1
100e8e2f8:     	str	x8, [x23]
100e8e2fc:     	b.ne	0x100e8e310 <_impl_backend$services$subscription_gate_manifest$$$function__15__build_alias_map+0x188>
100e8e300:     	ldr	x8, [x23, #0x8]
100e8e304:     	ldr	x8, [x8, #0x30]
100e8e308:     	mov	x0, x23
100e8e30c:     	blr	x8
100e8e310:     	ldr	x8, [x21]
100e8e314:     	add	x8, x8, #0x1
100e8e318:     	str	x8, [x21]
100e8e31c:     	ldr	x8, [x23]
100e8e320:     	subs	x8, x8, #0x1
100e8e324:     	str	x8, [x23]
100e8e328:     	b.ne	0x100e8e34c <_impl_backend$services$subscription_gate_manifest$$$function__15__build_alias_map+0x1c4>
100e8e32c:     	ldr	x8, [x23, #0x8]
100e8e330:     	ldr	x8, [x8, #0x30]
100e8e334:     	mov	x0, x23
100e8e338:     	blr	x8
100e8e33c:     	b	0x100e8e34c <_impl_backend$services$subscription_gate_manifest$$$function__15__build_alias_map+0x1c4>
100e8e340:     	ldr	x8, [x21]
100e8e344:     	add	x8, x8, #0x1
100e8e348:     	str	x8, [x21]
100e8e34c:     	adrp	x8, 0x1025d0000 <_Nuitka_Loader_Type+0x30>
100e8e350:     	add	x8, x8, #0xf78
100e8e354:     	ldr	x2, [x8, #0x160]
100e8e358:     	mov	x0, x20
100e8e35c:     	mov	x1, x21
100e8e360:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
100e8e364:     	cbz	x0, 0x100e8f468 <_impl_backend$services$subscription_gate_manifest$$$function__15__build_alias_map+0x12e0>
100e8e368:     	mov	x23, x0
100e8e36c:     	mov	w8, #0xa6               ; =166
100e8e370:     	str	w8, [x22, #0x28]
100e8e374:     	adrp	x8, 0x102625000 <__MergedGlobals.107+0x618>
100e8e378:     	ldr	x2, [x8, #0x528]
100e8e37c:     	mov	x0, x20
100e8e380:     	mov	x1, x23
100e8e384:     	bl	0x10257083c <_CALL_FUNCTION_WITH_POS_ARGS1>
100e8e388:     	mov	x25, x0
100e8e38c:     	ldr	x8, [x23]
100e8e390:     	subs	x8, x8, #0x1
100e8e394:     	str	x8, [x23]
100e8e398:     	b.ne	0x100e8e3ac <_impl_backend$services$subscription_gate_manifest$$$function__15__build_alias_map+0x224>
100e8e39c:     	ldr	x8, [x23, #0x8]
100e8e3a0:     	ldr	x8, [x8, #0x30]
100e8e3a4:     	mov	x0, x23
100e8e3a8:     	blr	x8
100e8e3ac:     	cbz	x25, 0x100e8f468 <_impl_backend$services$subscription_gate_manifest$$$function__15__build_alias_map+0x12e0>
100e8e3b0:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100e8e3b4:     	ldr	x8, [x8, #0x3a0]
100e8e3b8:     	cmp	x25, x8
100e8e3bc:     	b.eq	0x100e8e408 <_impl_backend$services$subscription_gate_manifest$$$function__15__build_alias_map+0x280>
100e8e3c0:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100e8e3c4:     	ldr	x8, [x8, #0x380]
100e8e3c8:     	cmp	x25, x8
100e8e3cc:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100e8e3d0:     	ldr	x8, [x8, #0x388]
100e8e3d4:     	ccmp	x25, x8, #0x4, ne
100e8e3d8:     	b.eq	0x100e8e458 <_impl_backend$services$subscription_gate_manifest$$$function__15__build_alias_map+0x2d0>
100e8e3dc:     	ldr	x8, [x25, #0x8]
100e8e3e0:     	ldr	x9, [x8, #0x60]
100e8e3e4:     	cbz	x9, 0x100e8e410 <_impl_backend$services$subscription_gate_manifest$$$function__15__build_alias_map+0x288>
100e8e3e8:     	ldr	x9, [x9, #0x48]
100e8e3ec:     	cbz	x9, 0x100e8e410 <_impl_backend$services$subscription_gate_manifest$$$function__15__build_alias_map+0x288>
100e8e3f0:     	mov	x0, x25
100e8e3f4:     	blr	x9
100e8e3f8:     	sxtw	x0, w0
100e8e3fc:     	cmp	x0, #0x0
100e8e400:     	b.gt	0x100e8e490 <_impl_backend$services$subscription_gate_manifest$$$function__15__build_alias_map+0x308>
100e8e404:     	b	0x100e8e454 <_impl_backend$services$subscription_gate_manifest$$$function__15__build_alias_map+0x2cc>
100e8e408:     	mov	x25, x8
100e8e40c:     	b	0x100e8e490 <_impl_backend$services$subscription_gate_manifest$$$function__15__build_alias_map+0x308>
100e8e410:     	ldr	x9, [x8, #0x70]
100e8e414:     	cbz	x9, 0x100e8e434 <_impl_backend$services$subscription_gate_manifest$$$function__15__build_alias_map+0x2ac>
100e8e418:     	ldr	x9, [x9]
100e8e41c:     	cbz	x9, 0x100e8e434 <_impl_backend$services$subscription_gate_manifest$$$function__15__build_alias_map+0x2ac>
100e8e420:     	mov	x0, x25
100e8e424:     	blr	x9
100e8e428:     	cmp	x0, #0x0
100e8e42c:     	b.gt	0x100e8e490 <_impl_backend$services$subscription_gate_manifest$$$function__15__build_alias_map+0x308>
100e8e430:     	b	0x100e8e454 <_impl_backend$services$subscription_gate_manifest$$$function__15__build_alias_map+0x2cc>
100e8e434:     	ldr	x8, [x8, #0x68]
100e8e438:     	cbz	x8, 0x100e8e490 <_impl_backend$services$subscription_gate_manifest$$$function__15__build_alias_map+0x308>
100e8e43c:     	ldr	x8, [x8]
100e8e440:     	cbz	x8, 0x100e8e490 <_impl_backend$services$subscription_gate_manifest$$$function__15__build_alias_map+0x308>
100e8e444:     	mov	x0, x25
100e8e448:     	blr	x8
100e8e44c:     	cmp	x0, #0x0
100e8e450:     	b.gt	0x100e8e490 <_impl_backend$services$subscription_gate_manifest$$$function__15__build_alias_map+0x308>
100e8e454:     	cbnz	x0, 0x100e8fb74 <_impl_backend$services$subscription_gate_manifest$$$function__15__build_alias_map+0x19ec>
100e8e458:     	ldr	x8, [x25]
100e8e45c:     	subs	x8, x8, #0x1
100e8e460:     	str	x8, [x25]
100e8e464:     	b.ne	0x100e8e478 <_impl_backend$services$subscription_gate_manifest$$$function__15__build_alias_map+0x2f0>
100e8e468:     	ldr	x8, [x25, #0x8]
100e8e46c:     	ldr	x8, [x8, #0x30]
100e8e470:     	mov	x0, x25
100e8e474:     	blr	x8
100e8e478:     	adrp	x8, 0x1025d0000 <_Nuitka_Loader_Type+0x30>
100e8e47c:     	add	x8, x8, #0xf78
100e8e480:     	ldr	x25, [x8, #0x48]
100e8e484:     	ldr	x8, [x25]
100e8e488:     	add	x8, x8, #0x1
100e8e48c:     	str	x8, [x25]
100e8e490:     	mov	x0, x25
100e8e494:     	bl	0x10256f3f4 <_BUILTIN_UNICODE1>
100e8e498:     	mov	x23, x0
100e8e49c:     	ldr	x8, [x25]
100e8e4a0:     	subs	x8, x8, #0x1
100e8e4a4:     	str	x8, [x25]
100e8e4a8:     	b.ne	0x100e8e4bc <_impl_backend$services$subscription_gate_manifest$$$function__15__build_alias_map+0x334>
100e8e4ac:     	ldr	x8, [x25, #0x8]
100e8e4b0:     	ldr	x8, [x8, #0x30]
100e8e4b4:     	mov	x0, x25
100e8e4b8:     	blr	x8
100e8e4bc:     	cbz	x23, 0x100e8f468 <_impl_backend$services$subscription_gate_manifest$$$function__15__build_alias_map+0x12e0>
100e8e4c0:     	adrp	x8, 0x102625000 <__MergedGlobals.107+0x618>
100e8e4c4:     	ldr	x2, [x8, #0x460]
100e8e4c8:     	mov	x0, x20
100e8e4cc:     	mov	x1, x23
100e8e4d0:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
100e8e4d4:     	mov	x25, x0
100e8e4d8:     	ldr	x8, [x23]
100e8e4dc:     	subs	x8, x8, #0x1
100e8e4e0:     	str	x8, [x23]
100e8e4e4:     	b.ne	0x100e8e4f8 <_impl_backend$services$subscription_gate_manifest$$$function__15__build_alias_map+0x370>
100e8e4e8:     	ldr	x8, [x23, #0x8]
100e8e4ec:     	ldr	x8, [x8, #0x30]
100e8e4f0:     	mov	x0, x23
100e8e4f4:     	blr	x8
100e8e4f8:     	cbz	x25, 0x100e8f468 <_impl_backend$services$subscription_gate_manifest$$$function__15__build_alias_map+0x12e0>
100e8e4fc:     	mov	w8, #0xa6               ; =166
100e8e500:     	str	w8, [x22, #0x28]
100e8e504:     	mov	x0, x20
100e8e508:     	mov	x1, x25
100e8e50c:     	bl	0x102569fa0 <_CALL_FUNCTION_NO_ARGS>
100e8e510:     	mov	x26, x0
100e8e514:     	ldr	x8, [x25]
100e8e518:     	subs	x8, x8, #0x1
100e8e51c:     	str	x8, [x25]
100e8e520:     	b.ne	0x100e8e534 <_impl_backend$services$subscription_gate_manifest$$$function__15__build_alias_map+0x3ac>
100e8e524:     	ldr	x8, [x25, #0x8]
100e8e528:     	ldr	x8, [x8, #0x30]
100e8e52c:     	mov	x0, x25
100e8e530:     	blr	x8
100e8e534:     	cbz	x26, 0x100e8f468 <_impl_backend$services$subscription_gate_manifest$$$function__15__build_alias_map+0x12e0>
100e8e538:     	cbz	x27, 0x100e8e55c <_impl_backend$services$subscription_gate_manifest$$$function__15__build_alias_map+0x3d4>
100e8e53c:     	ldr	x8, [x27]
100e8e540:     	subs	x8, x8, #0x1
100e8e544:     	str	x8, [x27]
100e8e548:     	b.ne	0x100e8e55c <_impl_backend$services$subscription_gate_manifest$$$function__15__build_alias_map+0x3d4>
100e8e54c:     	ldr	x8, [x27, #0x8]
100e8e550:     	ldr	x8, [x8, #0x30]
100e8e554:     	mov	x0, x27
100e8e558:     	blr	x8
100e8e55c:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100e8e560:     	ldr	x8, [x8, #0x3a0]
100e8e564:     	cmp	x26, x8
100e8e568:     	b.eq	0x100e8e5f4 <_impl_backend$services$subscription_gate_manifest$$$function__15__build_alias_map+0x46c>
100e8e56c:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100e8e570:     	ldr	x8, [x8, #0x380]
100e8e574:     	cmp	x26, x8
100e8e578:     	b.eq	0x100e8e2c8 <_impl_backend$services$subscription_gate_manifest$$$function__15__build_alias_map+0x140>
100e8e57c:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100e8e580:     	ldr	x8, [x8, #0x388]
100e8e584:     	cmp	x26, x8
100e8e588:     	b.eq	0x100e8e2c8 <_impl_backend$services$subscription_gate_manifest$$$function__15__build_alias_map+0x140>
100e8e58c:     	ldr	x8, [x26, #0x8]
100e8e590:     	ldr	x9, [x8, #0x60]
100e8e594:     	cbz	x9, 0x100e8e5b0 <_impl_backend$services$subscription_gate_manifest$$$function__15__build_alias_map+0x428>
100e8e598:     	ldr	x9, [x9, #0x48]
100e8e59c:     	cbz	x9, 0x100e8e5b0 <_impl_backend$services$subscription_gate_manifest$$$function__15__build_alias_map+0x428>
100e8e5a0:     	mov	x0, x26
100e8e5a4:     	blr	x9
100e8e5a8:     	sxtw	x0, w0
100e8e5ac:     	b	0x100e8e5e4 <_impl_backend$services$subscription_gate_manifest$$$function__15__build_alias_map+0x45c>
100e8e5b0:     	ldr	x9, [x8, #0x70]
100e8e5b4:     	cbz	x9, 0x100e8e5cc <_impl_backend$services$subscription_gate_manifest$$$function__15__build_alias_map+0x444>
100e8e5b8:     	ldr	x9, [x9]
100e8e5bc:     	cbz	x9, 0x100e8e5cc <_impl_backend$services$subscription_gate_manifest$$$function__15__build_alias_map+0x444>
100e8e5c0:     	mov	x0, x26
100e8e5c4:     	blr	x9
100e8e5c8:     	b	0x100e8e5e4 <_impl_backend$services$subscription_gate_manifest$$$function__15__build_alias_map+0x45c>
100e8e5cc:     	ldr	x8, [x8, #0x68]
100e8e5d0:     	cbz	x8, 0x100e8e5f4 <_impl_backend$services$subscription_gate_manifest$$$function__15__build_alias_map+0x46c>
100e8e5d4:     	ldr	x8, [x8]
100e8e5d8:     	cbz	x8, 0x100e8e5f4 <_impl_backend$services$subscription_gate_manifest$$$function__15__build_alias_map+0x46c>
100e8e5dc:     	mov	x0, x26
100e8e5e0:     	blr	x8
100e8e5e4:     	cmp	x0, #0x0
100e8e5e8:     	b.gt	0x100e8e5f4 <_impl_backend$services$subscription_gate_manifest$$$function__15__build_alias_map+0x46c>
100e8e5ec:     	cbz	x0, 0x100e8e2c8 <_impl_backend$services$subscription_gate_manifest$$$function__15__build_alias_map+0x140>
100e8e5f0:     	b	0x100e8fa0c <_impl_backend$services$subscription_gate_manifest$$$function__15__build_alias_map+0x1884>
100e8e5f4:     	ldr	x0, [sp, #0x58]
100e8e5f8:     	cbz	x0, 0x100e8fc34 <_impl_backend$services$subscription_gate_manifest$$$function__15__build_alias_map+0x1aac>
100e8e5fc:     	mov	x1, x26
100e8e600:     	mov	x2, x26
100e8e604:     	bl	0x102592904 <dyld_stub_binder+0x102592904>
100e8e608:     	cbnz	w0, 0x100e8fc98 <_impl_backend$services$subscription_gate_manifest$$$function__15__build_alias_map+0x1b10>
100e8e60c:     	adrp	x8, 0x1025d0000 <_Nuitka_Loader_Type+0x30>
100e8e610:     	add	x8, x8, #0xf78
100e8e614:     	ldr	x2, [x8, #0x160]
100e8e618:     	mov	x0, x20
100e8e61c:     	mov	x1, x21
100e8e620:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
100e8e624:     	cbz	x0, 0x100e8fa68 <_impl_backend$services$subscription_gate_manifest$$$function__15__build_alias_map+0x18e0>
100e8e628:     	mov	x23, x0
100e8e62c:     	mov	w8, #0xaa               ; =170
100e8e630:     	str	w8, [x22, #0x28]
100e8e634:     	adrp	x8, 0x102625000 <__MergedGlobals.107+0x618>
100e8e638:     	ldr	x2, [x8, #0x558]
100e8e63c:     	mov	x0, x20
100e8e640:     	mov	x1, x23
100e8e644:     	bl	0x10257083c <_CALL_FUNCTION_WITH_POS_ARGS1>
100e8e648:     	mov	x25, x0
100e8e64c:     	ldr	x8, [x23]
100e8e650:     	subs	x8, x8, #0x1
100e8e654:     	str	x8, [x23]
100e8e658:     	b.ne	0x100e8e66c <_impl_backend$services$subscription_gate_manifest$$$function__15__build_alias_map+0x4e4>
100e8e65c:     	ldr	x8, [x23, #0x8]
100e8e660:     	ldr	x8, [x8, #0x30]
100e8e664:     	mov	x0, x23
100e8e668:     	blr	x8
100e8e66c:     	cbz	x25, 0x100e8fa68 <_impl_backend$services$subscription_gate_manifest$$$function__15__build_alias_map+0x18e0>
100e8e670:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100e8e674:     	ldr	x8, [x8, #0x3a0]
100e8e678:     	cmp	x25, x8
100e8e67c:     	b.eq	0x100e8e6c4 <_impl_backend$services$subscription_gate_manifest$$$function__15__build_alias_map+0x53c>
100e8e680:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100e8e684:     	ldr	x8, [x8, #0x380]
100e8e688:     	cmp	x25, x8
100e8e68c:     	b.eq	0x100e8e70c <_impl_backend$services$subscription_gate_manifest$$$function__15__build_alias_map+0x584>
100e8e690:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100e8e694:     	ldr	x8, [x8, #0x388]
100e8e698:     	cmp	x25, x8
100e8e69c:     	b.eq	0x100e8e70c <_impl_backend$services$subscription_gate_manifest$$$function__15__build_alias_map+0x584>
100e8e6a0:     	ldr	x8, [x25, #0x8]
100e8e6a4:     	ldr	x9, [x8, #0x60]
100e8e6a8:     	cbz	x9, 0x100e8e6cc <_impl_backend$services$subscription_gate_manifest$$$function__15__build_alias_map+0x544>
100e8e6ac:     	ldr	x9, [x9, #0x48]
100e8e6b0:     	cbz	x9, 0x100e8e6cc <_impl_backend$services$subscription_gate_manifest$$$function__15__build_alias_map+0x544>
100e8e6b4:     	mov	x0, x25
100e8e6b8:     	blr	x9
100e8e6bc:     	sxtw	x0, w0
100e8e6c0:     	b	0x100e8e700 <_impl_backend$services$subscription_gate_manifest$$$function__15__build_alias_map+0x578>
100e8e6c4:     	mov	x25, x8
100e8e6c8:     	b	0x100e8e744 <_impl_backend$services$subscription_gate_manifest$$$function__15__build_alias_map+0x5bc>
100e8e6cc:     	ldr	x9, [x8, #0x70]
100e8e6d0:     	cbz	x9, 0x100e8e6e8 <_impl_backend$services$subscription_gate_manifest$$$function__15__build_alias_map+0x560>
100e8e6d4:     	ldr	x9, [x9]
100e8e6d8:     	cbz	x9, 0x100e8e6e8 <_impl_backend$services$subscription_gate_manifest$$$function__15__build_alias_map+0x560>
100e8e6dc:     	mov	x0, x25
100e8e6e0:     	blr	x9
100e8e6e4:     	b	0x100e8e700 <_impl_backend$services$subscription_gate_manifest$$$function__15__build_alias_map+0x578>
100e8e6e8:     	ldr	x8, [x8, #0x68]
100e8e6ec:     	cbz	x8, 0x100e8e744 <_impl_backend$services$subscription_gate_manifest$$$function__15__build_alias_map+0x5bc>
100e8e6f0:     	ldr	x8, [x8]
100e8e6f4:     	cbz	x8, 0x100e8e744 <_impl_backend$services$subscription_gate_manifest$$$function__15__build_alias_map+0x5bc>
100e8e6f8:     	mov	x0, x25
100e8e6fc:     	blr	x8
100e8e700:     	cmp	x0, #0x0
100e8e704:     	b.gt	0x100e8e744 <_impl_backend$services$subscription_gate_manifest$$$function__15__build_alias_map+0x5bc>
100e8e708:     	cbnz	x0, 0x100e8fecc <_impl_backend$services$subscription_gate_manifest$$$function__15__build_alias_map+0x1d44>
100e8e70c:     	ldr	x8, [x25]
100e8e710:     	subs	x8, x8, #0x1
100e8e714:     	str	x8, [x25]
100e8e718:     	b.ne	0x100e8e72c <_impl_backend$services$subscription_gate_manifest$$$function__15__build_alias_map+0x5a4>
100e8e71c:     	ldr	x8, [x25, #0x8]
100e8e720:     	ldr	x8, [x8, #0x30]
100e8e724:     	mov	x0, x25
100e8e728:     	blr	x8
100e8e72c:     	adrp	x8, 0x1025d0000 <_Nuitka_Loader_Type+0x30>
100e8e730:     	add	x8, x8, #0xf78
100e8e734:     	ldr	x25, [x8, #0x48]
100e8e738:     	ldr	x8, [x25]
100e8e73c:     	add	x8, x8, #0x1
100e8e740:     	str	x8, [x25]
100e8e744:     	mov	x0, x25
100e8e748:     	bl	0x10256f3f4 <_BUILTIN_UNICODE1>
100e8e74c:     	mov	x23, x0
100e8e750:     	ldr	x8, [x25]
100e8e754:     	subs	x8, x8, #0x1
100e8e758:     	str	x8, [x25]
100e8e75c:     	b.ne	0x100e8e770 <_impl_backend$services$subscription_gate_manifest$$$function__15__build_alias_map+0x5e8>
100e8e760:     	ldr	x8, [x25, #0x8]
100e8e764:     	ldr	x8, [x8, #0x30]
100e8e768:     	mov	x0, x25
100e8e76c:     	blr	x8
100e8e770:     	cbz	x23, 0x100e8fa68 <_impl_backend$services$subscription_gate_manifest$$$function__15__build_alias_map+0x18e0>
100e8e774:     	adrp	x8, 0x102625000 <__MergedGlobals.107+0x618>
100e8e778:     	ldr	x2, [x8, #0x460]
100e8e77c:     	mov	x0, x20
100e8e780:     	mov	x1, x23
100e8e784:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
100e8e788:     	mov	x25, x0
100e8e78c:     	ldr	x8, [x23]
100e8e790:     	subs	x8, x8, #0x1
100e8e794:     	str	x8, [x23]
100e8e798:     	b.ne	0x100e8e7ac <_impl_backend$services$subscription_gate_manifest$$$function__15__build_alias_map+0x624>
100e8e79c:     	ldr	x8, [x23, #0x8]
100e8e7a0:     	ldr	x8, [x8, #0x30]
100e8e7a4:     	mov	x0, x23
100e8e7a8:     	blr	x8
100e8e7ac:     	cbz	x25, 0x100e8fa68 <_impl_backend$services$subscription_gate_manifest$$$function__15__build_alias_map+0x18e0>
100e8e7b0:     	mov	w8, #0xaa               ; =170
100e8e7b4:     	str	w8, [x22, #0x28]
100e8e7b8:     	mov	x0, x20
100e8e7bc:     	mov	x1, x25
100e8e7c0:     	bl	0x102569fa0 <_CALL_FUNCTION_NO_ARGS>
100e8e7c4:     	mov	x27, x0
100e8e7c8:     	ldr	x8, [x25]
100e8e7cc:     	subs	x8, x8, #0x1
100e8e7d0:     	str	x8, [x25]
100e8e7d4:     	b.ne	0x100e8e7e8 <_impl_backend$services$subscription_gate_manifest$$$function__15__build_alias_map+0x660>
100e8e7d8:     	ldr	x8, [x25, #0x8]
100e8e7dc:     	ldr	x8, [x8, #0x30]
100e8e7e0:     	mov	x0, x25
100e8e7e4:     	blr	x8
100e8e7e8:     	cbz	x27, 0x100e8fa68 <_impl_backend$services$subscription_gate_manifest$$$function__15__build_alias_map+0x18e0>
100e8e7ec:     	cbz	x28, 0x100e8e810 <_impl_backend$services$subscription_gate_manifest$$$function__15__build_alias_map+0x688>
100e8e7f0:     	ldr	x8, [x28]
100e8e7f4:     	subs	x8, x8, #0x1
100e8e7f8:     	str	x8, [x28]
100e8e7fc:     	b.ne	0x100e8e810 <_impl_backend$services$subscription_gate_manifest$$$function__15__build_alias_map+0x688>
100e8e800:     	ldr	x8, [x28, #0x8]
100e8e804:     	ldr	x8, [x8, #0x30]
100e8e808:     	mov	x0, x28
100e8e80c:     	blr	x8
100e8e810:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100e8e814:     	ldr	x8, [x8, #0x3a0]
100e8e818:     	cmp	x27, x8
100e8e81c:     	b.eq	0x100e8e8a0 <_impl_backend$services$subscription_gate_manifest$$$function__15__build_alias_map+0x718>
100e8e820:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100e8e824:     	ldr	x8, [x8, #0x380]
100e8e828:     	cmp	x27, x8
100e8e82c:     	b.eq	0x100e8e904 <_impl_backend$services$subscription_gate_manifest$$$function__15__build_alias_map+0x77c>
100e8e830:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100e8e834:     	ldr	x8, [x8, #0x388]
100e8e838:     	cmp	x27, x8
100e8e83c:     	b.eq	0x100e8e904 <_impl_backend$services$subscription_gate_manifest$$$function__15__build_alias_map+0x77c>
100e8e840:     	ldr	x8, [x27, #0x8]
100e8e844:     	ldr	x9, [x8, #0x60]
100e8e848:     	cbz	x9, 0x100e8e864 <_impl_backend$services$subscription_gate_manifest$$$function__15__build_alias_map+0x6dc>
100e8e84c:     	ldr	x9, [x9, #0x48]
100e8e850:     	cbz	x9, 0x100e8e864 <_impl_backend$services$subscription_gate_manifest$$$function__15__build_alias_map+0x6dc>
100e8e854:     	mov	x0, x27
100e8e858:     	blr	x9
100e8e85c:     	sxtw	x0, w0
100e8e860:     	b	0x100e8e898 <_impl_backend$services$subscription_gate_manifest$$$function__15__build_alias_map+0x710>
100e8e864:     	ldr	x9, [x8, #0x70]
100e8e868:     	cbz	x9, 0x100e8e880 <_impl_backend$services$subscription_gate_manifest$$$function__15__build_alias_map+0x6f8>
100e8e86c:     	ldr	x9, [x9]
100e8e870:     	cbz	x9, 0x100e8e880 <_impl_backend$services$subscription_gate_manifest$$$function__15__build_alias_map+0x6f8>
100e8e874:     	mov	x0, x27
100e8e878:     	blr	x9
100e8e87c:     	b	0x100e8e898 <_impl_backend$services$subscription_gate_manifest$$$function__15__build_alias_map+0x710>
100e8e880:     	ldr	x8, [x8, #0x68]
100e8e884:     	cbz	x8, 0x100e8e8a0 <_impl_backend$services$subscription_gate_manifest$$$function__15__build_alias_map+0x718>
100e8e888:     	ldr	x8, [x8]
100e8e88c:     	cbz	x8, 0x100e8e8a0 <_impl_backend$services$subscription_gate_manifest$$$function__15__build_alias_map+0x718>
100e8e890:     	mov	x0, x27
100e8e894:     	blr	x8
100e8e898:     	cmp	x0, #0x0
100e8e89c:     	b.le	0x100e8eb7c <_impl_backend$services$subscription_gate_manifest$$$function__15__build_alias_map+0x9f4>
100e8e8a0:     	bl	0x100e9012c <_module_var_accessor_backend$services$subscription_gate_manifest$_runninghub_model_id>
100e8e8a4:     	cbz	x0, 0x100e90070 <_impl_backend$services$subscription_gate_manifest$$$function__15__build_alias_map+0x1ee8>
100e8e8a8:     	mov	x1, x0
100e8e8ac:     	mov	w8, #0xac               ; =172
100e8e8b0:     	str	w8, [x22, #0x28]
100e8e8b4:     	mov	x0, x20
100e8e8b8:     	mov	x2, x27
100e8e8bc:     	bl	0x10256a528 <_CALL_FUNCTION_WITH_SINGLE_ARG>
100e8e8c0:     	cbz	x0, 0x100e8fcf8 <_impl_backend$services$subscription_gate_manifest$$$function__15__build_alias_map+0x1b70>
100e8e8c4:     	mov	x23, x0
100e8e8c8:     	mov	x0, x20
100e8e8cc:     	ldr	x1, [sp, #0x58]
100e8e8d0:     	mov	x2, x23
100e8e8d4:     	mov	x3, x26
100e8e8d8:     	bl	0x100e90250 <_SET_SUBSCRIPT>
100e8e8dc:     	mov	x25, x0
100e8e8e0:     	ldr	x8, [x23]
100e8e8e4:     	subs	x8, x8, #0x1
100e8e8e8:     	str	x8, [x23]
100e8e8ec:     	b.ne	0x100e8e900 <_impl_backend$services$subscription_gate_manifest$$$function__15__build_alias_map+0x778>
100e8e8f0:     	ldr	x8, [x23, #0x8]
100e8e8f4:     	ldr	x8, [x8, #0x30]
100e8e8f8:     	mov	x0, x23
100e8e8fc:     	blr	x8
100e8e900:     	tbz	w25, #0x0, 0x100e8fcf8 <_impl_backend$services$subscription_gate_manifest$$$function__15__build_alias_map+0x1b70>
100e8e904:     	adrp	x8, 0x1025d0000 <_Nuitka_Loader_Type+0x30>
100e8e908:     	add	x8, x8, #0xf78
100e8e90c:     	ldr	x2, [x8, #0x160]
100e8e910:     	mov	x0, x20
100e8e914:     	mov	x1, x21
100e8e918:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
100e8e91c:     	cbz	x0, 0x100e8fc10 <_impl_backend$services$subscription_gate_manifest$$$function__15__build_alias_map+0x1a88>
100e8e920:     	mov	x23, x0
100e8e924:     	mov	w8, #0xad               ; =173
100e8e928:     	str	w8, [x22, #0x28]
100e8e92c:     	adrp	x8, 0x102625000 <__MergedGlobals.107+0x618>
100e8e930:     	ldr	x2, [x8, #0x570]
100e8e934:     	mov	x0, x20
100e8e938:     	mov	x1, x23
100e8e93c:     	bl	0x10257083c <_CALL_FUNCTION_WITH_POS_ARGS1>
100e8e940:     	mov	x25, x0
100e8e944:     	ldr	x8, [x23]
100e8e948:     	subs	x8, x8, #0x1
100e8e94c:     	str	x8, [x23]
100e8e950:     	b.ne	0x100e8e964 <_impl_backend$services$subscription_gate_manifest$$$function__15__build_alias_map+0x7dc>
100e8e954:     	ldr	x8, [x23, #0x8]
100e8e958:     	ldr	x8, [x8, #0x30]
100e8e95c:     	mov	x0, x23
100e8e960:     	blr	x8
100e8e964:     	cbz	x25, 0x100e8fc10 <_impl_backend$services$subscription_gate_manifest$$$function__15__build_alias_map+0x1a88>
100e8e968:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100e8e96c:     	ldr	x8, [x8, #0x3a0]
100e8e970:     	cmp	x25, x8
100e8e974:     	b.eq	0x100e8eb8c <_impl_backend$services$subscription_gate_manifest$$$function__15__build_alias_map+0xa04>
100e8e978:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100e8e97c:     	ldr	x8, [x8, #0x380]
100e8e980:     	cmp	x25, x8
100e8e984:     	b.eq	0x100e8e9fc <_impl_backend$services$subscription_gate_manifest$$$function__15__build_alias_map+0x874>
100e8e988:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100e8e98c:     	ldr	x8, [x8, #0x388]
100e8e990:     	cmp	x25, x8
100e8e994:     	b.eq	0x100e8e9fc <_impl_backend$services$subscription_gate_manifest$$$function__15__build_alias_map+0x874>
100e8e998:     	ldr	x8, [x25, #0x8]
100e8e99c:     	ldr	x9, [x8, #0x60]
100e8e9a0:     	cbz	x9, 0x100e8e9bc <_impl_backend$services$subscription_gate_manifest$$$function__15__build_alias_map+0x834>
100e8e9a4:     	ldr	x9, [x9, #0x48]
100e8e9a8:     	cbz	x9, 0x100e8e9bc <_impl_backend$services$subscription_gate_manifest$$$function__15__build_alias_map+0x834>
100e8e9ac:     	mov	x0, x25
100e8e9b0:     	blr	x9
100e8e9b4:     	sxtw	x0, w0
100e8e9b8:     	b	0x100e8e9f0 <_impl_backend$services$subscription_gate_manifest$$$function__15__build_alias_map+0x868>
100e8e9bc:     	ldr	x9, [x8, #0x70]
100e8e9c0:     	cbz	x9, 0x100e8e9d8 <_impl_backend$services$subscription_gate_manifest$$$function__15__build_alias_map+0x850>
100e8e9c4:     	ldr	x9, [x9]
100e8e9c8:     	cbz	x9, 0x100e8e9d8 <_impl_backend$services$subscription_gate_manifest$$$function__15__build_alias_map+0x850>
100e8e9cc:     	mov	x0, x25
100e8e9d0:     	blr	x9
100e8e9d4:     	b	0x100e8e9f0 <_impl_backend$services$subscription_gate_manifest$$$function__15__build_alias_map+0x868>
100e8e9d8:     	ldr	x8, [x8, #0x68]
100e8e9dc:     	cbz	x8, 0x100e8eb84 <_impl_backend$services$subscription_gate_manifest$$$function__15__build_alias_map+0x9fc>
100e8e9e0:     	ldr	x8, [x8]
100e8e9e4:     	cbz	x8, 0x100e8eb84 <_impl_backend$services$subscription_gate_manifest$$$function__15__build_alias_map+0x9fc>
100e8e9e8:     	mov	x0, x25
100e8e9ec:     	blr	x8
100e8e9f0:     	cmp	x0, #0x0
100e8e9f4:     	b.gt	0x100e8eb84 <_impl_backend$services$subscription_gate_manifest$$$function__15__build_alias_map+0x9fc>
100e8e9f8:     	cbnz	x0, 0x100e8fa2c <_impl_backend$services$subscription_gate_manifest$$$function__15__build_alias_map+0x18a4>
100e8e9fc:     	str	x27, [sp, #0x50]
100e8ea00:     	sub	x1, x29, #0x90
100e8ea04:     	mov	x0, x25
100e8ea08:     	bl	0x1024c4b48 <_impl_backend$services$subscription_gate_manifest$$$function__15__build_alias_map.cold.1>
100e8ea0c:     	ldur	x25, [x29, #-0x90]
100e8ea10:     	mov	x0, x25
100e8ea14:     	bl	0x1024c43b8 <_MAKE_ITERATOR>
100e8ea18:     	mov	x27, x0
100e8ea1c:     	ldr	x8, [x25]
100e8ea20:     	subs	x8, x8, #0x1
100e8ea24:     	str	x8, [x25]
100e8ea28:     	b.ne	0x100e8ea3c <_impl_backend$services$subscription_gate_manifest$$$function__15__build_alias_map+0x8b4>
100e8ea2c:     	ldr	x8, [x25, #0x8]
100e8ea30:     	ldr	x8, [x8, #0x30]
100e8ea34:     	mov	x0, x25
100e8ea38:     	blr	x8
100e8ea3c:     	cbz	x27, 0x100e8fd1c <_impl_backend$services$subscription_gate_manifest$$$function__15__build_alias_map+0x1b94>
100e8ea40:     	mov	x28, #0x0               ; =0
100e8ea44:     	b	0x100e8ea58 <_impl_backend$services$subscription_gate_manifest$$$function__15__build_alias_map+0x8d0>
100e8ea48:     	ldr	x1, [x20, #0x90]
100e8ea4c:     	mov	x28, x23
100e8ea50:     	mov	x19, x23
100e8ea54:     	cbnz	x1, 0x100e8ff6c <_impl_backend$services$subscription_gate_manifest$$$function__15__build_alias_map+0x1de4>
100e8ea58:     	ldr	x8, [x27, #0x8]
100e8ea5c:     	ldr	x8, [x8, #0xe0]
100e8ea60:     	cbz	x8, 0x100e8eb98 <_impl_backend$services$subscription_gate_manifest$$$function__15__build_alias_map+0xa10>
100e8ea64:     	mov	x0, x27
100e8ea68:     	blr	x8
100e8ea6c:     	cbz	x0, 0x100e8eba8 <_impl_backend$services$subscription_gate_manifest$$$function__15__build_alias_map+0xa20>
100e8ea70:     	mov	x23, x0
100e8ea74:     	cbz	x28, 0x100e8ea98 <_impl_backend$services$subscription_gate_manifest$$$function__15__build_alias_map+0x910>
100e8ea78:     	ldr	x8, [x28]
100e8ea7c:     	subs	x8, x8, #0x1
100e8ea80:     	str	x8, [x28]
100e8ea84:     	b.ne	0x100e8ea98 <_impl_backend$services$subscription_gate_manifest$$$function__15__build_alias_map+0x910>
100e8ea88:     	ldr	x8, [x28, #0x8]
100e8ea8c:     	ldr	x8, [x8, #0x30]
100e8ea90:     	mov	x0, x28
100e8ea94:     	blr	x8
100e8ea98:     	ldr	x8, [x23]
100e8ea9c:     	add	x8, x8, #0x1
100e8eaa0:     	str	x8, [x23]
100e8eaa4:     	cbz	x19, 0x100e8eac8 <_impl_backend$services$subscription_gate_manifest$$$function__15__build_alias_map+0x940>
100e8eaa8:     	ldr	x8, [x19]
100e8eaac:     	subs	x8, x8, #0x1
100e8eab0:     	str	x8, [x19]
100e8eab4:     	b.ne	0x100e8eac8 <_impl_backend$services$subscription_gate_manifest$$$function__15__build_alias_map+0x940>
100e8eab8:     	ldr	x8, [x19, #0x8]
100e8eabc:     	ldr	x8, [x8, #0x30]
100e8eac0:     	mov	x0, x19
100e8eac4:     	blr	x8
100e8eac8:     	bl	0x100e9012c <_module_var_accessor_backend$services$subscription_gate_manifest$_runninghub_model_id>
100e8eacc:     	cbz	x0, 0x100e8ff0c <_impl_backend$services$subscription_gate_manifest$$$function__15__build_alias_map+0x1d84>
100e8ead0:     	mov	x1, x0
100e8ead4:     	mov	w8, #0xae               ; =174
100e8ead8:     	str	w8, [x22, #0x28]
100e8eadc:     	mov	x0, x20
100e8eae0:     	mov	x2, x23
100e8eae4:     	bl	0x10256a528 <_CALL_FUNCTION_WITH_SINGLE_ARG>
100e8eae8:     	cbz	x0, 0x100e8f978 <_impl_backend$services$subscription_gate_manifest$$$function__15__build_alias_map+0x17f0>
100e8eaec:     	mov	x19, x0
100e8eaf0:     	mov	x0, x20
100e8eaf4:     	ldr	x1, [sp, #0x58]
100e8eaf8:     	mov	x2, x19
100e8eafc:     	mov	x3, x26
100e8eb00:     	bl	0x100e90250 <_SET_SUBSCRIPT>
100e8eb04:     	ldr	x8, [x19]
100e8eb08:     	subs	x8, x8, #0x1
100e8eb0c:     	str	x8, [x19]
100e8eb10:     	b.ne	0x100e8eb2c <_impl_backend$services$subscription_gate_manifest$$$function__15__build_alias_map+0x9a4>
100e8eb14:     	ldr	x8, [x19, #0x8]
100e8eb18:     	ldr	x8, [x8, #0x30]
100e8eb1c:     	mov	x25, x0
100e8eb20:     	mov	x0, x19
100e8eb24:     	blr	x8
100e8eb28:     	mov	x0, x25
100e8eb2c:     	tbz	w0, #0x0, 0x100e8f978 <_impl_backend$services$subscription_gate_manifest$$$function__15__build_alias_map+0x17f0>
100e8eb30:     	ldr	x19, [x20, #0x10]
100e8eb34:     	ldr	x8, [x19, #0x28]
100e8eb38:     	add	x8, x8, #0x160
100e8eb3c:     	ldar	w8, [x8]
100e8eb40:     	cbnz	w8, 0x100e8eb50 <_impl_backend$services$subscription_gate_manifest$$$function__15__build_alias_map+0x9c8>
100e8eb44:     	add	x8, x19, #0x78
100e8eb48:     	ldar	w8, [x8]
100e8eb4c:     	cbz	w8, 0x100e8eb60 <_impl_backend$services$subscription_gate_manifest$$$function__15__build_alias_map+0x9d8>
100e8eb50:     	bl	0x102592f7c <dyld_stub_binder+0x102592f7c>
100e8eb54:     	tbz	w0, #0x1f, 0x100e8eb60 <_impl_backend$services$subscription_gate_manifest$$$function__15__build_alias_map+0x9d8>
100e8eb58:     	ldur	x8, [x20, #0x60]
100e8eb5c:     	cbnz	x8, 0x100e8ff7c <_impl_backend$services$subscription_gate_manifest$$$function__15__build_alias_map+0x1df4>
100e8eb60:     	add	x8, x19, #0x68
100e8eb64:     	ldar	w8, [x8]
100e8eb68:     	cbz	w8, 0x100e8ea48 <_impl_backend$services$subscription_gate_manifest$$$function__15__build_alias_map+0x8c0>
100e8eb6c:     	bl	0x1025929b8 <dyld_stub_binder+0x1025929b8>
100e8eb70:     	mov	x0, x20
100e8eb74:     	bl	0x102592994 <dyld_stub_binder+0x102592994>
100e8eb78:     	b	0x100e8ea48 <_impl_backend$services$subscription_gate_manifest$$$function__15__build_alias_map+0x8c0>
100e8eb7c:     	cbz	x0, 0x100e8e904 <_impl_backend$services$subscription_gate_manifest$$$function__15__build_alias_map+0x77c>
100e8eb80:     	b	0x100e8ff48 <_impl_backend$services$subscription_gate_manifest$$$function__15__build_alias_map+0x1dc0>
100e8eb84:     	str	x27, [sp, #0x50]
100e8eb88:     	b	0x100e8ea10 <_impl_backend$services$subscription_gate_manifest$$$function__15__build_alias_map+0x888>
100e8eb8c:     	str	x27, [sp, #0x50]
100e8eb90:     	mov	x25, x8
100e8eb94:     	b	0x100e8ea10 <_impl_backend$services$subscription_gate_manifest$$$function__15__build_alias_map+0x888>
100e8eb98:     	adrp	x0, 0x102599000 <dyld_stub_binder+0x102599000>
100e8eb9c:     	add	x0, x0, #0x9c7
100e8eba0:     	mov	x1, x27
100e8eba4:     	bl	0x102406f00 <_SET_CURRENT_EXCEPTION_TYPE_COMPLAINT>
100e8eba8:     	mov	x0, x20
100e8ebac:     	bl	0x100e81c90 <_CHECK_AND_CLEAR_STOP_ITERATION_OCCURRED>
100e8ebb0:     	tbz	w0, #0x0, 0x100e8fe10 <_impl_backend$services$subscription_gate_manifest$$$function__15__build_alias_map+0x1c88>
100e8ebb4:     	cbz	x28, 0x100e8ebd8 <_impl_backend$services$subscription_gate_manifest$$$function__15__build_alias_map+0xa50>
100e8ebb8:     	ldr	x8, [x28]
100e8ebbc:     	subs	x8, x8, #0x1
100e8ebc0:     	str	x8, [x28]
100e8ebc4:     	b.ne	0x100e8ebd8 <_impl_backend$services$subscription_gate_manifest$$$function__15__build_alias_map+0xa50>
100e8ebc8:     	ldr	x8, [x28, #0x8]
100e8ebcc:     	ldr	x8, [x8, #0x30]
100e8ebd0:     	mov	x0, x28
100e8ebd4:     	blr	x8
100e8ebd8:     	ldr	x8, [x27]
100e8ebdc:     	subs	x8, x8, #0x1
100e8ebe0:     	str	x8, [x27]
100e8ebe4:     	b.ne	0x100e8ebf8 <_impl_backend$services$subscription_gate_manifest$$$function__15__build_alias_map+0xa70>
100e8ebe8:     	ldr	x8, [x27, #0x8]
100e8ebec:     	ldr	x8, [x8, #0x30]
100e8ebf0:     	mov	x0, x27
100e8ebf4:     	blr	x8
100e8ebf8:     	adrp	x8, 0x1025d0000 <_Nuitka_Loader_Type+0x30>
100e8ebfc:     	add	x8, x8, #0xf78
100e8ec00:     	ldr	x2, [x8, #0x160]
100e8ec04:     	mov	x0, x20
100e8ec08:     	mov	x1, x21
100e8ec0c:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
100e8ec10:     	cbz	x0, 0x100e8fe48 <_impl_backend$services$subscription_gate_manifest$$$function__15__build_alias_map+0x1cc0>
100e8ec14:     	mov	x25, x0
100e8ec18:     	mov	w8, #0xaf               ; =175
100e8ec1c:     	str	w8, [x22, #0x28]
100e8ec20:     	adrp	x8, 0x102625000 <__MergedGlobals.107+0x618>
100e8ec24:     	ldr	x2, [x8, #0x590]
100e8ec28:     	mov	x0, x20
100e8ec2c:     	mov	x1, x25
100e8ec30:     	bl	0x10257083c <_CALL_FUNCTION_WITH_POS_ARGS1>
100e8ec34:     	mov	x23, x0
100e8ec38:     	ldr	x8, [x25]
100e8ec3c:     	subs	x8, x8, #0x1
100e8ec40:     	str	x8, [x25]
100e8ec44:     	ldr	x27, [sp, #0x50]
100e8ec48:     	b.ne	0x100e8ec5c <_impl_backend$services$subscription_gate_manifest$$$function__15__build_alias_map+0xad4>
100e8ec4c:     	ldr	x8, [x25, #0x8]
100e8ec50:     	ldr	x8, [x8, #0x30]
100e8ec54:     	mov	x0, x25
100e8ec58:     	blr	x8
100e8ec5c:     	cbz	x23, 0x100e8fdf0 <_impl_backend$services$subscription_gate_manifest$$$function__15__build_alias_map+0x1c68>
100e8ec60:     	mov	x0, x23
100e8ec64:     	bl	0x100e7fa98 <_CHECK_IF_TRUE>
100e8ec68:     	cmp	w0, #0x1
100e8ec6c:     	b.eq	0x100e8ec88 <_impl_backend$services$subscription_gate_manifest$$$function__15__build_alias_map+0xb00>
100e8ec70:     	cmn	w0, #0x1
100e8ec74:     	b.eq	0x100e8fcb8 <_impl_backend$services$subscription_gate_manifest$$$function__15__build_alias_map+0x1b30>
100e8ec78:     	sub	x1, x29, #0x90
100e8ec7c:     	mov	x0, x23
100e8ec80:     	bl	0x1024c4b80 <_impl_backend$services$subscription_gate_manifest$$$function__15__build_alias_map.cold.2>
100e8ec84:     	ldur	x23, [x29, #-0x90]
100e8ec88:     	mov	x0, x23
100e8ec8c:     	bl	0x1024c43b8 <_MAKE_ITERATOR>
100e8ec90:     	ldr	x8, [x23]
100e8ec94:     	subs	x8, x8, #0x1
100e8ec98:     	str	x8, [x23]
100e8ec9c:     	str	x0, [sp, #0x48]
100e8eca0:     	b.ne	0x100e8ecb8 <_impl_backend$services$subscription_gate_manifest$$$function__15__build_alias_map+0xb30>
100e8eca4:     	ldr	x8, [x23, #0x8]
100e8eca8:     	ldr	x8, [x8, #0x30]
100e8ecac:     	mov	x0, x23
100e8ecb0:     	blr	x8
100e8ecb4:     	ldr	x0, [sp, #0x48]
100e8ecb8:     	cbz	x0, 0x100e8fdf0 <_impl_backend$services$subscription_gate_manifest$$$function__15__build_alias_map+0x1c68>
100e8ecbc:     	mov	x23, #0x0               ; =0
100e8ecc0:     	b	0x100e8ecd8 <_impl_backend$services$subscription_gate_manifest$$$function__15__build_alias_map+0xb50>
100e8ecc4:     	ldr	x1, [x20, #0x90]
100e8ecc8:     	mov	x23, x27
100e8eccc:     	stp	x28, x27, [sp, #0x60]
100e8ecd0:     	ldr	x0, [sp, #0x48]
100e8ecd4:     	cbnz	x1, 0x100e90054 <_impl_backend$services$subscription_gate_manifest$$$function__15__build_alias_map+0x1ecc>
100e8ecd8:     	ldr	x8, [x0, #0x8]
100e8ecdc:     	ldr	x8, [x8, #0xe0]
100e8ece0:     	cbz	x8, 0x100e8ef8c <_impl_backend$services$subscription_gate_manifest$$$function__15__build_alias_map+0xe04>
100e8ece4:     	blr	x8
100e8ece8:     	ldr	x25, [sp, #0x68]
100e8ecec:     	cbz	x0, 0x100e8ef9c <_impl_backend$services$subscription_gate_manifest$$$function__15__build_alias_map+0xe14>
100e8ecf0:     	mov	x27, x0
100e8ecf4:     	cbz	x23, 0x100e8ed18 <_impl_backend$services$subscription_gate_manifest$$$function__15__build_alias_map+0xb90>
100e8ecf8:     	ldr	x8, [x23]
100e8ecfc:     	subs	x8, x8, #0x1
100e8ed00:     	str	x8, [x23]
100e8ed04:     	b.ne	0x100e8ed18 <_impl_backend$services$subscription_gate_manifest$$$function__15__build_alias_map+0xb90>
100e8ed08:     	ldr	x8, [x23, #0x8]
100e8ed0c:     	ldr	x8, [x8, #0x30]
100e8ed10:     	mov	x0, x23
100e8ed14:     	blr	x8
100e8ed18:     	ldr	x8, [x27]
100e8ed1c:     	add	x8, x8, #0x1
100e8ed20:     	str	x8, [x27]
100e8ed24:     	cbz	x25, 0x100e8ed48 <_impl_backend$services$subscription_gate_manifest$$$function__15__build_alias_map+0xbc0>
100e8ed28:     	ldr	x8, [x25]
100e8ed2c:     	subs	x8, x8, #0x1
100e8ed30:     	str	x8, [x25]
100e8ed34:     	b.ne	0x100e8ed48 <_impl_backend$services$subscription_gate_manifest$$$function__15__build_alias_map+0xbc0>
100e8ed38:     	ldr	x8, [x25, #0x8]
100e8ed3c:     	ldr	x8, [x8, #0x30]
100e8ed40:     	mov	x0, x25
100e8ed44:     	blr	x8
100e8ed48:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100e8ed4c:     	ldr	x8, [x8, #0x3a0]
100e8ed50:     	cmp	x27, x8
100e8ed54:     	b.eq	0x100e8ede4 <_impl_backend$services$subscription_gate_manifest$$$function__15__build_alias_map+0xc5c>
100e8ed58:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100e8ed5c:     	ldr	x8, [x8, #0x380]
100e8ed60:     	cmp	x27, x8
100e8ed64:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100e8ed68:     	ldr	x8, [x8, #0x388]
100e8ed6c:     	ccmp	x27, x8, #0x4, ne
100e8ed70:     	b.eq	0x100e8edd8 <_impl_backend$services$subscription_gate_manifest$$$function__15__build_alias_map+0xc50>
100e8ed74:     	ldr	x8, [x27, #0x8]
100e8ed78:     	ldr	x9, [x8, #0x60]
100e8ed7c:     	cbz	x9, 0x100e8ed98 <_impl_backend$services$subscription_gate_manifest$$$function__15__build_alias_map+0xc10>
100e8ed80:     	ldr	x9, [x9, #0x48]
100e8ed84:     	cbz	x9, 0x100e8ed98 <_impl_backend$services$subscription_gate_manifest$$$function__15__build_alias_map+0xc10>
100e8ed88:     	mov	x0, x27
100e8ed8c:     	blr	x9
100e8ed90:     	sxtw	x0, w0
100e8ed94:     	b	0x100e8edc8 <_impl_backend$services$subscription_gate_manifest$$$function__15__build_alias_map+0xc40>
100e8ed98:     	ldr	x9, [x8, #0x70]
100e8ed9c:     	cbz	x9, 0x100e8eda8 <_impl_backend$services$subscription_gate_manifest$$$function__15__build_alias_map+0xc20>
100e8eda0:     	ldr	x9, [x9]
100e8eda4:     	cbnz	x9, 0x100e8edc0 <_impl_backend$services$subscription_gate_manifest$$$function__15__build_alias_map+0xc38>
100e8eda8:     	ldr	x9, [x8, #0x68]
100e8edac:     	mov	x8, x27
100e8edb0:     	cbz	x9, 0x100e8ede4 <_impl_backend$services$subscription_gate_manifest$$$function__15__build_alias_map+0xc5c>
100e8edb4:     	ldr	x9, [x9]
100e8edb8:     	mov	x8, x27
100e8edbc:     	cbz	x9, 0x100e8ede4 <_impl_backend$services$subscription_gate_manifest$$$function__15__build_alias_map+0xc5c>
100e8edc0:     	mov	x0, x27
100e8edc4:     	blr	x9
100e8edc8:     	mov	x8, x27
100e8edcc:     	cmp	x0, #0x0
100e8edd0:     	b.gt	0x100e8ede4 <_impl_backend$services$subscription_gate_manifest$$$function__15__build_alias_map+0xc5c>
100e8edd4:     	cbnz	x0, 0x100e8fae0 <_impl_backend$services$subscription_gate_manifest$$$function__15__build_alias_map+0x1958>
100e8edd8:     	adrp	x8, 0x1025d0000 <_Nuitka_Loader_Type+0x30>
100e8eddc:     	add	x8, x8, #0xf78
100e8ede0:     	ldr	x8, [x8, #0x48]
100e8ede4:     	mov	x0, x8
100e8ede8:     	bl	0x10256f3f4 <_BUILTIN_UNICODE1>
100e8edec:     	cbz	x0, 0x100e8fae0 <_impl_backend$services$subscription_gate_manifest$$$function__15__build_alias_map+0x1958>
100e8edf0:     	mov	x25, x0
100e8edf4:     	adrp	x8, 0x102625000 <__MergedGlobals.107+0x618>
100e8edf8:     	ldr	x2, [x8, #0x460]
100e8edfc:     	mov	x0, x20
100e8ee00:     	mov	x1, x25
100e8ee04:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
100e8ee08:     	mov	x23, x0
100e8ee0c:     	ldr	x8, [x25]
100e8ee10:     	subs	x8, x8, #0x1
100e8ee14:     	str	x8, [x25]
100e8ee18:     	b.ne	0x100e8ee2c <_impl_backend$services$subscription_gate_manifest$$$function__15__build_alias_map+0xca4>
100e8ee1c:     	ldr	x8, [x25, #0x8]
100e8ee20:     	ldr	x8, [x8, #0x30]
100e8ee24:     	mov	x0, x25
100e8ee28:     	blr	x8
100e8ee2c:     	cbz	x23, 0x100e8fae0 <_impl_backend$services$subscription_gate_manifest$$$function__15__build_alias_map+0x1958>
100e8ee30:     	mov	w8, #0xb0               ; =176
100e8ee34:     	str	w8, [x22, #0x28]
100e8ee38:     	mov	x0, x20
100e8ee3c:     	mov	x1, x23
100e8ee40:     	bl	0x102569fa0 <_CALL_FUNCTION_NO_ARGS>
100e8ee44:     	mov	x28, x0
100e8ee48:     	ldr	x8, [x23]
100e8ee4c:     	subs	x8, x8, #0x1
100e8ee50:     	str	x8, [x23]
100e8ee54:     	b.ne	0x100e8ee68 <_impl_backend$services$subscription_gate_manifest$$$function__15__build_alias_map+0xce0>
100e8ee58:     	ldr	x8, [x23, #0x8]
100e8ee5c:     	ldr	x8, [x8, #0x30]
100e8ee60:     	mov	x0, x23
100e8ee64:     	blr	x8
100e8ee68:     	cbz	x28, 0x100e8fae0 <_impl_backend$services$subscription_gate_manifest$$$function__15__build_alias_map+0x1958>
100e8ee6c:     	ldr	x0, [sp, #0x60]
100e8ee70:     	cbz	x0, 0x100e8ee90 <_impl_backend$services$subscription_gate_manifest$$$function__15__build_alias_map+0xd08>
100e8ee74:     	ldr	x8, [x0]
100e8ee78:     	subs	x8, x8, #0x1
100e8ee7c:     	str	x8, [x0]
100e8ee80:     	b.ne	0x100e8ee90 <_impl_backend$services$subscription_gate_manifest$$$function__15__build_alias_map+0xd08>
100e8ee84:     	ldr	x8, [x0, #0x8]
100e8ee88:     	ldr	x8, [x8, #0x30]
100e8ee8c:     	blr	x8
100e8ee90:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100e8ee94:     	ldr	x8, [x8, #0x3a0]
100e8ee98:     	cmp	x28, x8
100e8ee9c:     	b.eq	0x100e8ef20 <_impl_backend$services$subscription_gate_manifest$$$function__15__build_alias_map+0xd98>
100e8eea0:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100e8eea4:     	ldr	x8, [x8, #0x380]
100e8eea8:     	cmp	x28, x8
100e8eeac:     	b.eq	0x100e8ef38 <_impl_backend$services$subscription_gate_manifest$$$function__15__build_alias_map+0xdb0>
100e8eeb0:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100e8eeb4:     	ldr	x8, [x8, #0x388]
100e8eeb8:     	cmp	x28, x8
100e8eebc:     	b.eq	0x100e8ef38 <_impl_backend$services$subscription_gate_manifest$$$function__15__build_alias_map+0xdb0>
100e8eec0:     	ldr	x8, [x28, #0x8]
100e8eec4:     	ldr	x9, [x8, #0x60]
100e8eec8:     	cbz	x9, 0x100e8eee4 <_impl_backend$services$subscription_gate_manifest$$$function__15__build_alias_map+0xd5c>
100e8eecc:     	ldr	x9, [x9, #0x48]
100e8eed0:     	cbz	x9, 0x100e8eee4 <_impl_backend$services$subscription_gate_manifest$$$function__15__build_alias_map+0xd5c>
100e8eed4:     	mov	x0, x28
100e8eed8:     	blr	x9
100e8eedc:     	sxtw	x0, w0
100e8eee0:     	b	0x100e8ef18 <_impl_backend$services$subscription_gate_manifest$$$function__15__build_alias_map+0xd90>
100e8eee4:     	ldr	x9, [x8, #0x70]
100e8eee8:     	cbz	x9, 0x100e8ef00 <_impl_backend$services$subscription_gate_manifest$$$function__15__build_alias_map+0xd78>
100e8eeec:     	ldr	x9, [x9]
100e8eef0:     	cbz	x9, 0x100e8ef00 <_impl_backend$services$subscription_gate_manifest$$$function__15__build_alias_map+0xd78>
100e8eef4:     	mov	x0, x28
100e8eef8:     	blr	x9
100e8eefc:     	b	0x100e8ef18 <_impl_backend$services$subscription_gate_manifest$$$function__15__build_alias_map+0xd90>
100e8ef00:     	ldr	x8, [x8, #0x68]
100e8ef04:     	cbz	x8, 0x100e8ef20 <_impl_backend$services$subscription_gate_manifest$$$function__15__build_alias_map+0xd98>
100e8ef08:     	ldr	x8, [x8]
100e8ef0c:     	cbz	x8, 0x100e8ef20 <_impl_backend$services$subscription_gate_manifest$$$function__15__build_alias_map+0xd98>
100e8ef10:     	mov	x0, x28
100e8ef14:     	blr	x8
100e8ef18:     	cmp	x0, #0x0
100e8ef1c:     	b.le	0x100e8ef84 <_impl_backend$services$subscription_gate_manifest$$$function__15__build_alias_map+0xdfc>
100e8ef20:     	mov	x0, x20
100e8ef24:     	ldr	x1, [sp, #0x58]
100e8ef28:     	mov	x2, x28
100e8ef2c:     	mov	x3, x26
100e8ef30:     	bl	0x100e90250 <_SET_SUBSCRIPT>
100e8ef34:     	tbz	w0, #0x0, 0x100e8fd40 <_impl_backend$services$subscription_gate_manifest$$$function__15__build_alias_map+0x1bb8>
100e8ef38:     	ldr	x23, [x20, #0x10]
100e8ef3c:     	ldr	x8, [x23, #0x28]
100e8ef40:     	add	x8, x8, #0x160
100e8ef44:     	ldar	w8, [x8]
100e8ef48:     	cbnz	w8, 0x100e8ef58 <_impl_backend$services$subscription_gate_manifest$$$function__15__build_alias_map+0xdd0>
100e8ef4c:     	add	x8, x23, #0x78
100e8ef50:     	ldar	w8, [x8]
100e8ef54:     	cbz	w8, 0x100e8ef68 <_impl_backend$services$subscription_gate_manifest$$$function__15__build_alias_map+0xde0>
100e8ef58:     	bl	0x102592f7c <dyld_stub_binder+0x102592f7c>
100e8ef5c:     	tbz	w0, #0x1f, 0x100e8ef68 <_impl_backend$services$subscription_gate_manifest$$$function__15__build_alias_map+0xde0>
100e8ef60:     	ldur	x8, [x20, #0x60]
100e8ef64:     	cbnz	x8, 0x100e90064 <_impl_backend$services$subscription_gate_manifest$$$function__15__build_alias_map+0x1edc>
100e8ef68:     	add	x8, x23, #0x68
100e8ef6c:     	ldar	w8, [x8]
100e8ef70:     	cbz	w8, 0x100e8ecc4 <_impl_backend$services$subscription_gate_manifest$$$function__15__build_alias_map+0xb3c>
100e8ef74:     	bl	0x1025929b8 <dyld_stub_binder+0x1025929b8>
100e8ef78:     	mov	x0, x20
100e8ef7c:     	bl	0x102592994 <dyld_stub_binder+0x102592994>
100e8ef80:     	b	0x100e8ecc4 <_impl_backend$services$subscription_gate_manifest$$$function__15__build_alias_map+0xb3c>
100e8ef84:     	cbz	x0, 0x100e8ef38 <_impl_backend$services$subscription_gate_manifest$$$function__15__build_alias_map+0xdb0>
100e8ef88:     	b	0x100e8ffb8 <_impl_backend$services$subscription_gate_manifest$$$function__15__build_alias_map+0x1e30>
100e8ef8c:     	mov	x1, x0
100e8ef90:     	adrp	x0, 0x102599000 <dyld_stub_binder+0x102599000>
100e8ef94:     	add	x0, x0, #0x9c7
100e8ef98:     	bl	0x102406f00 <_SET_CURRENT_EXCEPTION_TYPE_COMPLAINT>
100e8ef9c:     	mov	x0, x20
100e8efa0:     	bl	0x100e81c90 <_CHECK_AND_CLEAR_STOP_ITERATION_OCCURRED>
100e8efa4:     	tbz	w0, #0x0, 0x100e9003c <_impl_backend$services$subscription_gate_manifest$$$function__15__build_alias_map+0x1eb4>
100e8efa8:     	cbz	x23, 0x100e8efcc <_impl_backend$services$subscription_gate_manifest$$$function__15__build_alias_map+0xe44>
100e8efac:     	ldr	x8, [x23]
100e8efb0:     	subs	x8, x8, #0x1
100e8efb4:     	str	x8, [x23]
100e8efb8:     	b.ne	0x100e8efcc <_impl_backend$services$subscription_gate_manifest$$$function__15__build_alias_map+0xe44>
100e8efbc:     	ldr	x8, [x23, #0x8]
100e8efc0:     	ldr	x8, [x8, #0x30]
100e8efc4:     	mov	x0, x23
100e8efc8:     	blr	x8
100e8efcc:     	ldp	x0, x27, [sp, #0x48]
100e8efd0:     	ldr	x8, [x0]
100e8efd4:     	subs	x8, x8, #0x1
100e8efd8:     	str	x8, [x0]
100e8efdc:     	b.ne	0x100e8efec <_impl_backend$services$subscription_gate_manifest$$$function__15__build_alias_map+0xe64>
100e8efe0:     	ldr	x8, [x0, #0x8]
100e8efe4:     	ldr	x8, [x8, #0x30]
100e8efe8:     	blr	x8
100e8efec:     	adrp	x8, 0x1025d0000 <_Nuitka_Loader_Type+0x30>
100e8eff0:     	add	x8, x8, #0xf78
100e8eff4:     	ldr	x2, [x8, #0x160]
100e8eff8:     	mov	x0, x20
100e8effc:     	mov	x1, x21
100e8f000:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
100e8f004:     	cbz	x0, 0x100e8ff98 <_impl_backend$services$subscription_gate_manifest$$$function__15__build_alias_map+0x1e10>
100e8f008:     	mov	x25, x0
100e8f00c:     	mov	w8, #0xb3               ; =179
100e8f010:     	str	w8, [x22, #0x28]
100e8f014:     	adrp	x8, 0x102625000 <__MergedGlobals.107+0x618>
100e8f018:     	ldr	x2, [x8, #0x5a8]
100e8f01c:     	mov	x0, x20
100e8f020:     	mov	x1, x25
100e8f024:     	bl	0x10257083c <_CALL_FUNCTION_WITH_POS_ARGS1>
100e8f028:     	mov	x23, x0
100e8f02c:     	ldr	x8, [x25]
100e8f030:     	subs	x8, x8, #0x1
100e8f034:     	str	x8, [x25]
100e8f038:     	b.ne	0x100e8f04c <_impl_backend$services$subscription_gate_manifest$$$function__15__build_alias_map+0xec4>
100e8f03c:     	ldr	x8, [x25, #0x8]
100e8f040:     	ldr	x8, [x8, #0x30]
100e8f044:     	mov	x0, x25
100e8f048:     	blr	x8
100e8f04c:     	cbz	x23, 0x100e8ff98 <_impl_backend$services$subscription_gate_manifest$$$function__15__build_alias_map+0x1e10>
100e8f050:     	mov	x0, x23
100e8f054:     	bl	0x100e7fa98 <_CHECK_IF_TRUE>
100e8f058:     	cmp	w0, #0x1
100e8f05c:     	b.eq	0x100e8f078 <_impl_backend$services$subscription_gate_manifest$$$function__15__build_alias_map+0xef0>
100e8f060:     	cmn	w0, #0x1
100e8f064:     	b.eq	0x100e8fe6c <_impl_backend$services$subscription_gate_manifest$$$function__15__build_alias_map+0x1ce4>
100e8f068:     	sub	x1, x29, #0x90
100e8f06c:     	mov	x0, x23
100e8f070:     	bl	0x1024c4bb8 <_impl_backend$services$subscription_gate_manifest$$$function__15__build_alias_map.cold.3>
100e8f074:     	ldur	x23, [x29, #-0x90]
100e8f078:     	mov	x0, x23
100e8f07c:     	bl	0x1024c43b8 <_MAKE_ITERATOR>
100e8f080:     	mov	x25, x0
100e8f084:     	ldr	x8, [x23]
100e8f088:     	subs	x8, x8, #0x1
100e8f08c:     	str	x8, [x23]
100e8f090:     	b.ne	0x100e8f0a4 <_impl_backend$services$subscription_gate_manifest$$$function__15__build_alias_map+0xf1c>
100e8f094:     	ldr	x8, [x23, #0x8]
100e8f098:     	ldr	x8, [x8, #0x30]
100e8f09c:     	mov	x0, x23
100e8f0a0:     	blr	x8
100e8f0a4:     	cbz	x25, 0x100e8ff98 <_impl_backend$services$subscription_gate_manifest$$$function__15__build_alias_map+0x1e10>
100e8f0a8:     	mov	x28, #0x0               ; =0
100e8f0ac:     	str	x25, [sp, #0x40]
100e8f0b0:     	b	0x100e8f0c8 <_impl_backend$services$subscription_gate_manifest$$$function__15__build_alias_map+0xf40>
100e8f0b4:     	ldr	x1, [x20, #0x90]
100e8f0b8:     	ldr	x8, [sp, #0x48]
100e8f0bc:     	mov	x28, x8
100e8f0c0:     	stp	x27, x8, [sp, #0x60]
100e8f0c4:     	cbnz	x1, 0x100e90100 <_impl_backend$services$subscription_gate_manifest$$$function__15__build_alias_map+0x1f78>
100e8f0c8:     	ldr	x8, [x25, #0x8]
100e8f0cc:     	ldr	x8, [x8, #0xe0]
100e8f0d0:     	cbz	x8, 0x100e8f3bc <_impl_backend$services$subscription_gate_manifest$$$function__15__build_alias_map+0x1234>
100e8f0d4:     	mov	x0, x25
100e8f0d8:     	blr	x8
100e8f0dc:     	ldr	x27, [sp, #0x50]
100e8f0e0:     	cbz	x0, 0x100e8f3d0 <_impl_backend$services$subscription_gate_manifest$$$function__15__build_alias_map+0x1248>
100e8f0e4:     	mov	x23, x0
100e8f0e8:     	cbz	x28, 0x100e8f10c <_impl_backend$services$subscription_gate_manifest$$$function__15__build_alias_map+0xf84>
100e8f0ec:     	ldr	x8, [x28]
100e8f0f0:     	subs	x8, x8, #0x1
100e8f0f4:     	str	x8, [x28]
100e8f0f8:     	b.ne	0x100e8f10c <_impl_backend$services$subscription_gate_manifest$$$function__15__build_alias_map+0xf84>
100e8f0fc:     	ldr	x8, [x28, #0x8]
100e8f100:     	ldr	x8, [x8, #0x30]
100e8f104:     	mov	x0, x28
100e8f108:     	blr	x8
100e8f10c:     	ldr	x8, [x23]
100e8f110:     	add	x8, x8, #0x1
100e8f114:     	str	x8, [x23]
100e8f118:     	ldr	x0, [sp, #0x68]
100e8f11c:     	cbz	x0, 0x100e8f13c <_impl_backend$services$subscription_gate_manifest$$$function__15__build_alias_map+0xfb4>
100e8f120:     	ldr	x8, [x0]
100e8f124:     	subs	x8, x8, #0x1
100e8f128:     	str	x8, [x0]
100e8f12c:     	b.ne	0x100e8f13c <_impl_backend$services$subscription_gate_manifest$$$function__15__build_alias_map+0xfb4>
100e8f130:     	ldr	x8, [x0, #0x8]
100e8f134:     	ldr	x8, [x8, #0x30]
100e8f138:     	blr	x8
100e8f13c:     	adrp	x8, 0x1025d0000 <_Nuitka_Loader_Type+0x30>
100e8f140:     	add	x8, x8, #0xf78
100e8f144:     	ldr	x2, [x8, #0x160]
100e8f148:     	mov	x0, x20
100e8f14c:     	mov	x1, x23
100e8f150:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
100e8f154:     	mov	w27, #0xb4              ; =180
100e8f158:     	cbz	x0, 0x100e8ff24 <_impl_backend$services$subscription_gate_manifest$$$function__15__build_alias_map+0x1d9c>
100e8f15c:     	mov	x25, x0
100e8f160:     	str	x23, [sp, #0x48]
100e8f164:     	str	w27, [x22, #0x28]
100e8f168:     	adrp	x8, 0x102625000 <__MergedGlobals.107+0x618>
100e8f16c:     	ldr	x2, [x8, #0x4a8]
100e8f170:     	mov	x0, x20
100e8f174:     	mov	x1, x25
100e8f178:     	bl	0x10257083c <_CALL_FUNCTION_WITH_POS_ARGS1>
100e8f17c:     	mov	x23, x0
100e8f180:     	ldr	x8, [x25]
100e8f184:     	subs	x8, x8, #0x1
100e8f188:     	str	x8, [x25]
100e8f18c:     	b.ne	0x100e8f1a0 <_impl_backend$services$subscription_gate_manifest$$$function__15__build_alias_map+0x1018>
100e8f190:     	ldr	x8, [x25, #0x8]
100e8f194:     	ldr	x8, [x8, #0x30]
100e8f198:     	mov	x0, x25
100e8f19c:     	blr	x8
100e8f1a0:     	cbz	x23, 0x100e8fd50 <_impl_backend$services$subscription_gate_manifest$$$function__15__build_alias_map+0x1bc8>
100e8f1a4:     	mov	x0, x23
100e8f1a8:     	bl	0x100e7fa98 <_CHECK_IF_TRUE>
100e8f1ac:     	cmp	w0, #0x1
100e8f1b0:     	b.eq	0x100e8f1f4 <_impl_backend$services$subscription_gate_manifest$$$function__15__build_alias_map+0x106c>
100e8f1b4:     	cmn	w0, #0x1
100e8f1b8:     	b.eq	0x100e90000 <_impl_backend$services$subscription_gate_manifest$$$function__15__build_alias_map+0x1e78>
100e8f1bc:     	ldr	x8, [x23]
100e8f1c0:     	subs	x8, x8, #0x1
100e8f1c4:     	str	x8, [x23]
100e8f1c8:     	b.ne	0x100e8f1dc <_impl_backend$services$subscription_gate_manifest$$$function__15__build_alias_map+0x1054>
100e8f1cc:     	ldr	x8, [x23, #0x8]
100e8f1d0:     	ldr	x8, [x8, #0x30]
100e8f1d4:     	mov	x0, x23
100e8f1d8:     	blr	x8
100e8f1dc:     	adrp	x8, 0x1025d0000 <_Nuitka_Loader_Type+0x30>
100e8f1e0:     	add	x8, x8, #0xf78
100e8f1e4:     	ldr	x23, [x8, #0x48]
100e8f1e8:     	ldr	x8, [x23]
100e8f1ec:     	add	x8, x8, #0x1
100e8f1f0:     	str	x8, [x23]
100e8f1f4:     	mov	x0, x23
100e8f1f8:     	bl	0x10256f3f4 <_BUILTIN_UNICODE1>
100e8f1fc:     	mov	x25, x0
100e8f200:     	ldr	x8, [x23]
100e8f204:     	subs	x8, x8, #0x1
100e8f208:     	str	x8, [x23]
100e8f20c:     	b.ne	0x100e8f220 <_impl_backend$services$subscription_gate_manifest$$$function__15__build_alias_map+0x1098>
100e8f210:     	ldr	x8, [x23, #0x8]
100e8f214:     	ldr	x8, [x8, #0x30]
100e8f218:     	mov	x0, x23
100e8f21c:     	blr	x8
100e8f220:     	cbz	x25, 0x100e8fd50 <_impl_backend$services$subscription_gate_manifest$$$function__15__build_alias_map+0x1bc8>
100e8f224:     	adrp	x8, 0x102625000 <__MergedGlobals.107+0x618>
100e8f228:     	ldr	x2, [x8, #0x460]
100e8f22c:     	mov	x0, x20
100e8f230:     	mov	x1, x25
100e8f234:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
100e8f238:     	mov	x23, x0
100e8f23c:     	ldr	x8, [x25]
100e8f240:     	subs	x8, x8, #0x1
100e8f244:     	str	x8, [x25]
100e8f248:     	b.ne	0x100e8f25c <_impl_backend$services$subscription_gate_manifest$$$function__15__build_alias_map+0x10d4>
100e8f24c:     	ldr	x8, [x25, #0x8]
100e8f250:     	ldr	x8, [x8, #0x30]
100e8f254:     	mov	x0, x25
100e8f258:     	blr	x8
100e8f25c:     	cbz	x23, 0x100e8fd50 <_impl_backend$services$subscription_gate_manifest$$$function__15__build_alias_map+0x1bc8>
100e8f260:     	str	w27, [x22, #0x28]
100e8f264:     	mov	x0, x20
100e8f268:     	mov	x1, x23
100e8f26c:     	bl	0x102569fa0 <_CALL_FUNCTION_NO_ARGS>
100e8f270:     	mov	x27, x0
100e8f274:     	ldr	x8, [x23]
100e8f278:     	subs	x8, x8, #0x1
100e8f27c:     	str	x8, [x23]
100e8f280:     	b.ne	0x100e8f294 <_impl_backend$services$subscription_gate_manifest$$$function__15__build_alias_map+0x110c>
100e8f284:     	ldr	x8, [x23, #0x8]
100e8f288:     	ldr	x8, [x8, #0x30]
100e8f28c:     	mov	x0, x23
100e8f290:     	blr	x8
100e8f294:     	ldr	x25, [sp, #0x40]
100e8f298:     	cbz	x27, 0x100e8fd50 <_impl_backend$services$subscription_gate_manifest$$$function__15__build_alias_map+0x1bc8>
100e8f29c:     	ldr	x0, [sp, #0x60]
100e8f2a0:     	cbz	x0, 0x100e8f2c0 <_impl_backend$services$subscription_gate_manifest$$$function__15__build_alias_map+0x1138>
100e8f2a4:     	ldr	x8, [x0]
100e8f2a8:     	subs	x8, x8, #0x1
100e8f2ac:     	str	x8, [x0]
100e8f2b0:     	b.ne	0x100e8f2c0 <_impl_backend$services$subscription_gate_manifest$$$function__15__build_alias_map+0x1138>
100e8f2b4:     	ldr	x8, [x0, #0x8]
100e8f2b8:     	ldr	x8, [x8, #0x30]
100e8f2bc:     	blr	x8
100e8f2c0:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100e8f2c4:     	ldr	x8, [x8, #0x3a0]
100e8f2c8:     	cmp	x27, x8
100e8f2cc:     	b.eq	0x100e8f350 <_impl_backend$services$subscription_gate_manifest$$$function__15__build_alias_map+0x11c8>
100e8f2d0:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100e8f2d4:     	ldr	x8, [x8, #0x380]
100e8f2d8:     	cmp	x27, x8
100e8f2dc:     	b.eq	0x100e8f368 <_impl_backend$services$subscription_gate_manifest$$$function__15__build_alias_map+0x11e0>
100e8f2e0:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100e8f2e4:     	ldr	x8, [x8, #0x388]
100e8f2e8:     	cmp	x27, x8
100e8f2ec:     	b.eq	0x100e8f368 <_impl_backend$services$subscription_gate_manifest$$$function__15__build_alias_map+0x11e0>
100e8f2f0:     	ldr	x8, [x27, #0x8]
100e8f2f4:     	ldr	x9, [x8, #0x60]
100e8f2f8:     	cbz	x9, 0x100e8f314 <_impl_backend$services$subscription_gate_manifest$$$function__15__build_alias_map+0x118c>
100e8f2fc:     	ldr	x9, [x9, #0x48]
100e8f300:     	cbz	x9, 0x100e8f314 <_impl_backend$services$subscription_gate_manifest$$$function__15__build_alias_map+0x118c>
100e8f304:     	mov	x0, x27
100e8f308:     	blr	x9
100e8f30c:     	sxtw	x0, w0
100e8f310:     	b	0x100e8f348 <_impl_backend$services$subscription_gate_manifest$$$function__15__build_alias_map+0x11c0>
100e8f314:     	ldr	x9, [x8, #0x70]
100e8f318:     	cbz	x9, 0x100e8f330 <_impl_backend$services$subscription_gate_manifest$$$function__15__build_alias_map+0x11a8>
100e8f31c:     	ldr	x9, [x9]
100e8f320:     	cbz	x9, 0x100e8f330 <_impl_backend$services$subscription_gate_manifest$$$function__15__build_alias_map+0x11a8>
100e8f324:     	mov	x0, x27
100e8f328:     	blr	x9
100e8f32c:     	b	0x100e8f348 <_impl_backend$services$subscription_gate_manifest$$$function__15__build_alias_map+0x11c0>
100e8f330:     	ldr	x8, [x8, #0x68]
100e8f334:     	cbz	x8, 0x100e8f350 <_impl_backend$services$subscription_gate_manifest$$$function__15__build_alias_map+0x11c8>
100e8f338:     	ldr	x8, [x8]
100e8f33c:     	cbz	x8, 0x100e8f350 <_impl_backend$services$subscription_gate_manifest$$$function__15__build_alias_map+0x11c8>
100e8f340:     	mov	x0, x27
100e8f344:     	blr	x8
100e8f348:     	cmp	x0, #0x0
100e8f34c:     	b.le	0x100e8f3b4 <_impl_backend$services$subscription_gate_manifest$$$function__15__build_alias_map+0x122c>
100e8f350:     	mov	x0, x20
100e8f354:     	ldr	x1, [sp, #0x58]
100e8f358:     	mov	x2, x27
100e8f35c:     	mov	x3, x26
100e8f360:     	bl	0x100e90250 <_SET_SUBSCRIPT>
100e8f364:     	tbz	w0, #0x0, 0x100e8ffe0 <_impl_backend$services$subscription_gate_manifest$$$function__15__build_alias_map+0x1e58>
100e8f368:     	ldr	x23, [x20, #0x10]
100e8f36c:     	ldr	x8, [x23, #0x28]
100e8f370:     	add	x8, x8, #0x160
100e8f374:     	ldar	w8, [x8]
100e8f378:     	cbnz	w8, 0x100e8f388 <_impl_backend$services$subscription_gate_manifest$$$function__15__build_alias_map+0x1200>
100e8f37c:     	add	x8, x23, #0x78
100e8f380:     	ldar	w8, [x8]
100e8f384:     	cbz	w8, 0x100e8f398 <_impl_backend$services$subscription_gate_manifest$$$function__15__build_alias_map+0x1210>
100e8f388:     	bl	0x102592f7c <dyld_stub_binder+0x102592f7c>
100e8f38c:     	tbz	w0, #0x1f, 0x100e8f398 <_impl_backend$services$subscription_gate_manifest$$$function__15__build_alias_map+0x1210>
100e8f390:     	ldur	x8, [x20, #0x60]
100e8f394:     	cbnz	x8, 0x100e90110 <_impl_backend$services$subscription_gate_manifest$$$function__15__build_alias_map+0x1f88>
100e8f398:     	add	x8, x23, #0x68
100e8f39c:     	ldar	w8, [x8]
100e8f3a0:     	cbz	w8, 0x100e8f0b4 <_impl_backend$services$subscription_gate_manifest$$$function__15__build_alias_map+0xf2c>
100e8f3a4:     	bl	0x1025929b8 <dyld_stub_binder+0x1025929b8>
100e8f3a8:     	mov	x0, x20
100e8f3ac:     	bl	0x102592994 <dyld_stub_binder+0x102592994>
100e8f3b0:     	b	0x100e8f0b4 <_impl_backend$services$subscription_gate_manifest$$$function__15__build_alias_map+0xf2c>
100e8f3b4:     	cbz	x0, 0x100e8f368 <_impl_backend$services$subscription_gate_manifest$$$function__15__build_alias_map+0x11e0>
100e8f3b8:     	b	0x100e90088 <_impl_backend$services$subscription_gate_manifest$$$function__15__build_alias_map+0x1f00>
100e8f3bc:     	adrp	x0, 0x102599000 <dyld_stub_binder+0x102599000>
100e8f3c0:     	add	x0, x0, #0x9c7
100e8f3c4:     	mov	x1, x25
100e8f3c8:     	bl	0x102406f00 <_SET_CURRENT_EXCEPTION_TYPE_COMPLAINT>
100e8f3cc:     	ldr	x27, [sp, #0x50]
100e8f3d0:     	mov	x0, x20
100e8f3d4:     	bl	0x100e81c90 <_CHECK_AND_CLEAR_STOP_ITERATION_OCCURRED>
100e8f3d8:     	tbz	w0, #0x0, 0x100e900a8 <_impl_backend$services$subscription_gate_manifest$$$function__15__build_alias_map+0x1f20>
100e8f3dc:     	cbz	x28, 0x100e8f400 <_impl_backend$services$subscription_gate_manifest$$$function__15__build_alias_map+0x1278>
100e8f3e0:     	ldr	x8, [x28]
100e8f3e4:     	subs	x8, x8, #0x1
100e8f3e8:     	str	x8, [x28]
100e8f3ec:     	b.ne	0x100e8f400 <_impl_backend$services$subscription_gate_manifest$$$function__15__build_alias_map+0x1278>
100e8f3f0:     	ldr	x8, [x28, #0x8]
100e8f3f4:     	ldr	x8, [x8, #0x30]
100e8f3f8:     	mov	x0, x28
100e8f3fc:     	blr	x8
100e8f400:     	ldr	x8, [x25]
100e8f404:     	subs	x8, x8, #0x1
100e8f408:     	str	x8, [x25]
100e8f40c:     	b.ne	0x100e8f420 <_impl_backend$services$subscription_gate_manifest$$$function__15__build_alias_map+0x1298>
100e8f410:     	ldr	x8, [x25, #0x8]
100e8f414:     	ldr	x8, [x8, #0x30]
100e8f418:     	mov	x0, x25
100e8f41c:     	blr	x8
100e8f420:     	mov	x0, x20
100e8f424:     	bl	0x100e81e78 <_CONSIDER_THREADING>
100e8f428:     	cbz	w0, 0x100e900e0 <_impl_backend$services$subscription_gate_manifest$$$function__15__build_alias_map+0x1f58>
100e8f42c:     	mov	x28, x27
100e8f430:     	b	0x100e8e2c8 <_impl_backend$services$subscription_gate_manifest$$$function__15__build_alias_map+0x140>
100e8f434:     	stp	xzr, xzr, [sp, #0x60]
100e8f438:     	mov	x19, #0x0               ; =0
100e8f43c:     	mov	x28, #0x0               ; =0
100e8f440:     	mov	x26, #0x0               ; =0
100e8f444:     	mov	x21, #0x0               ; =0
100e8f448:     	ldr	q0, [x20, #0x60]
100e8f44c:     	stur	q0, [x29, #-0x70]
100e8f450:     	ldr	x8, [x20, #0x70]
100e8f454:     	stur	x8, [x29, #-0x60]
100e8f458:     	stp	xzr, xzr, [x20, #0x68]
100e8f45c:     	str	xzr, [x20, #0x60]
100e8f460:     	mov	w25, #0xa5              ; =165
100e8f464:     	b	0x100e8f4f0 <_impl_backend$services$subscription_gate_manifest$$$function__15__build_alias_map+0x1368>
100e8f468:     	ldr	q0, [x20, #0x60]
100e8f46c:     	stur	q0, [x29, #-0x70]
100e8f470:     	ldr	x8, [x20, #0x70]
100e8f474:     	stur	x8, [x29, #-0x60]
100e8f478:     	stp	xzr, xzr, [x20, #0x68]
100e8f47c:     	stur	xzr, [x20, #0x60]
100e8f480:     	mov	w25, #0xa6              ; =166
100e8f484:     	mov	x26, x27
100e8f488:     	ldur	q0, [x29, #-0x70]
100e8f48c:     	str	q0, [sp, #0x90]
100e8f490:     	ldur	x8, [x29, #-0x60]
100e8f494:     	str	x8, [sp, #0xa0]
100e8f498:     	stp	xzr, xzr, [x29, #-0x68]
100e8f49c:     	stur	xzr, [x29, #-0x70]
100e8f4a0:     	ldr	x8, [x21]
100e8f4a4:     	subs	x8, x8, #0x1
100e8f4a8:     	str	x8, [x21]
100e8f4ac:     	b.ne	0x100e8f4c0 <_impl_backend$services$subscription_gate_manifest$$$function__15__build_alias_map+0x1338>
100e8f4b0:     	ldr	x8, [x21, #0x8]
100e8f4b4:     	ldr	x8, [x8, #0x30]
100e8f4b8:     	mov	x0, x21
100e8f4bc:     	blr	x8
100e8f4c0:     	ldr	x8, [x24]
100e8f4c4:     	subs	x8, x8, #0x1
100e8f4c8:     	str	x8, [x24]
100e8f4cc:     	b.ne	0x100e8f4e0 <_impl_backend$services$subscription_gate_manifest$$$function__15__build_alias_map+0x1358>
100e8f4d0:     	ldr	x8, [x24, #0x8]
100e8f4d4:     	ldr	x8, [x8, #0x30]
100e8f4d8:     	mov	x0, x24
100e8f4dc:     	blr	x8
100e8f4e0:     	ldr	q0, [sp, #0x90]
100e8f4e4:     	stur	q0, [x29, #-0x70]
100e8f4e8:     	ldr	x8, [sp, #0xa0]
100e8f4ec:     	stur	x8, [x29, #-0x60]
100e8f4f0:     	ldr	x24, [sp, #0x58]
100e8f4f4:     	ldur	x23, [x29, #-0x60]
100e8f4f8:     	cbz	x23, 0x100e8f530 <_impl_backend$services$subscription_gate_manifest$$$function__15__build_alias_map+0x13a8>
100e8f4fc:     	ldr	x8, [x23, #0x18]
100e8f500:     	cmp	x8, x22
100e8f504:     	b.eq	0x100e8f570 <_impl_backend$services$subscription_gate_manifest$$$function__15__build_alias_map+0x13e8>
100e8f508:     	mov	x0, x22
100e8f50c:     	mov	x1, x25
100e8f510:     	bl	0x102443930 <_MAKE_TRACEBACK>
100e8f514:     	str	x23, [x0, #0x10]
100e8f518:     	ldr	x8, [x23]
100e8f51c:     	add	x8, x8, #0x1
100e8f520:     	str	x8, [x23]
100e8f524:     	ldur	x8, [x29, #-0x60]
100e8f528:     	cbnz	x8, 0x100e8f544 <_impl_backend$services$subscription_gate_manifest$$$function__15__build_alias_map+0x13bc>
100e8f52c:     	b	0x100e8f56c <_impl_backend$services$subscription_gate_manifest$$$function__15__build_alias_map+0x13e4>
100e8f530:     	mov	x0, x22
100e8f534:     	mov	x1, x25
100e8f538:     	bl	0x102443930 <_MAKE_TRACEBACK>
100e8f53c:     	ldur	x8, [x29, #-0x60]
100e8f540:     	cbz	x8, 0x100e8f56c <_impl_backend$services$subscription_gate_manifest$$$function__15__build_alias_map+0x13e4>
100e8f544:     	ldr	x9, [x8]
100e8f548:     	subs	x9, x9, #0x1
100e8f54c:     	str	x9, [x8]
100e8f550:     	b.ne	0x100e8f56c <_impl_backend$services$subscription_gate_manifest$$$function__15__build_alias_map+0x13e4>
100e8f554:     	ldr	x9, [x8, #0x8]
100e8f558:     	ldr	x9, [x9, #0x30]
100e8f55c:     	mov	x23, x0
100e8f560:     	mov	x0, x8
100e8f564:     	blr	x9
100e8f568:     	mov	x0, x23
100e8f56c:     	stur	x0, [x29, #-0x60]
100e8f570:     	ldp	x9, x8, [sp, #0x60]
100e8f574:     	stp	x8, x9, [sp, #0x28]
100e8f578:     	stp	x28, x19, [sp, #0x18]
100e8f57c:     	stp	x21, x26, [sp, #0x8]
100e8f580:     	adrp	x1, 0x102599000 <dyld_stub_binder+0x102599000>
100e8f584:     	add	x1, x1, #0xbb8
100e8f588:     	str	x24, [sp]
100e8f58c:     	mov	x0, x22
100e8f590:     	bl	0x102408294 <_Nuitka_Frame_AttachLocals>
100e8f594:     	adrp	x9, 0x102625000 <__MergedGlobals.107+0x618>
100e8f598:     	ldr	x0, [x9, #0x428]
100e8f59c:     	cmp	x22, x0
100e8f5a0:     	b.ne	0x100e8f5c8 <_impl_backend$services$subscription_gate_manifest$$$function__15__build_alias_map+0x1440>
100e8f5a4:     	ldr	x8, [x0]
100e8f5a8:     	subs	x8, x8, #0x1
100e8f5ac:     	str	x8, [x0]
100e8f5b0:     	b.ne	0x100e8f5c4 <_impl_backend$services$subscription_gate_manifest$$$function__15__build_alias_map+0x143c>
100e8f5b4:     	ldr	x8, [x0, #0x8]
100e8f5b8:     	ldr	x8, [x8, #0x30]
100e8f5bc:     	blr	x8
100e8f5c0:     	adrp	x9, 0x102625000 <__MergedGlobals.107+0x618>
100e8f5c4:     	str	xzr, [x9, #0x428]
100e8f5c8:     	ldr	x8, [x20, #0x38]
100e8f5cc:     	ldr	x9, [x8, #0x8]
100e8f5d0:     	ldp	x22, x9, [x9, #0x28]
100e8f5d4:     	str	x9, [x8, #0x8]
100e8f5d8:     	mov	w8, #-0x1               ; =-1
100e8f5dc:     	str	w8, [x22, #0x40]
100e8f5e0:     	ldr	x0, [x22, #0x10]
100e8f5e4:     	cbz	x0, 0x100e8f5fc <_impl_backend$services$subscription_gate_manifest$$$function__15__build_alias_map+0x1474>
100e8f5e8:     	str	xzr, [x22, #0x10]
100e8f5ec:     	ldr	x8, [x0]
100e8f5f0:     	subs	x8, x8, #0x1
100e8f5f4:     	str	x8, [x0]
100e8f5f8:     	b.eq	0x100e8f7e8 <_impl_backend$services$subscription_gate_manifest$$$function__15__build_alias_map+0x1660>
100e8f5fc:     	ldr	x8, [x22]
100e8f600:     	subs	x8, x8, #0x1
100e8f604:     	str	x8, [x22]
100e8f608:     	b.ne	0x100e8f61c <_impl_backend$services$subscription_gate_manifest$$$function__15__build_alias_map+0x1494>
100e8f60c:     	ldr	x8, [x22, #0x8]
100e8f610:     	ldr	x8, [x8, #0x30]
100e8f614:     	mov	x0, x22
100e8f618:     	blr	x8
100e8f61c:     	str	xzr, [x22, #0x88]
100e8f620:     	ldur	q0, [x29, #-0x70]
100e8f624:     	str	q0, [sp, #0x70]
100e8f628:     	ldur	x8, [x29, #-0x60]
100e8f62c:     	str	x8, [sp, #0x80]
100e8f630:     	stp	xzr, xzr, [x29, #-0x70]
100e8f634:     	stur	xzr, [x29, #-0x60]
100e8f638:     	cbz	x24, 0x100e8f65c <_impl_backend$services$subscription_gate_manifest$$$function__15__build_alias_map+0x14d4>
100e8f63c:     	ldr	x8, [x24]
100e8f640:     	subs	x8, x8, #0x1
100e8f644:     	str	x8, [x24]
100e8f648:     	b.ne	0x100e8f65c <_impl_backend$services$subscription_gate_manifest$$$function__15__build_alias_map+0x14d4>
100e8f64c:     	ldr	x8, [x24, #0x8]
100e8f650:     	ldr	x8, [x8, #0x30]
100e8f654:     	mov	x0, x24
100e8f658:     	blr	x8
100e8f65c:     	cbz	x21, 0x100e8f680 <_impl_backend$services$subscription_gate_manifest$$$function__15__build_alias_map+0x14f8>
100e8f660:     	ldr	x8, [x21]
100e8f664:     	subs	x8, x8, #0x1
100e8f668:     	str	x8, [x21]
100e8f66c:     	b.ne	0x100e8f680 <_impl_backend$services$subscription_gate_manifest$$$function__15__build_alias_map+0x14f8>
100e8f670:     	ldr	x8, [x21, #0x8]
100e8f674:     	ldr	x8, [x8, #0x30]
100e8f678:     	mov	x0, x21
100e8f67c:     	blr	x8
100e8f680:     	cbz	x26, 0x100e8f6a4 <_impl_backend$services$subscription_gate_manifest$$$function__15__build_alias_map+0x151c>
100e8f684:     	ldr	x8, [x26]
100e8f688:     	subs	x8, x8, #0x1
100e8f68c:     	str	x8, [x26]
100e8f690:     	b.ne	0x100e8f6a4 <_impl_backend$services$subscription_gate_manifest$$$function__15__build_alias_map+0x151c>
100e8f694:     	ldr	x8, [x26, #0x8]
100e8f698:     	ldr	x8, [x8, #0x30]
100e8f69c:     	mov	x0, x26
100e8f6a0:     	blr	x8
100e8f6a4:     	cbz	x28, 0x100e8f6c8 <_impl_backend$services$subscription_gate_manifest$$$function__15__build_alias_map+0x1540>
100e8f6a8:     	ldr	x8, [x28]
100e8f6ac:     	subs	x8, x8, #0x1
100e8f6b0:     	str	x8, [x28]
100e8f6b4:     	b.ne	0x100e8f6c8 <_impl_backend$services$subscription_gate_manifest$$$function__15__build_alias_map+0x1540>
100e8f6b8:     	ldr	x8, [x28, #0x8]
100e8f6bc:     	ldr	x8, [x8, #0x30]
100e8f6c0:     	mov	x0, x28
100e8f6c4:     	blr	x8
100e8f6c8:     	cbz	x19, 0x100e8f6ec <_impl_backend$services$subscription_gate_manifest$$$function__15__build_alias_map+0x1564>
100e8f6cc:     	ldr	x8, [x19]
100e8f6d0:     	subs	x8, x8, #0x1
100e8f6d4:     	str	x8, [x19]
100e8f6d8:     	b.ne	0x100e8f6ec <_impl_backend$services$subscription_gate_manifest$$$function__15__build_alias_map+0x1564>
100e8f6dc:     	ldr	x8, [x19, #0x8]
100e8f6e0:     	ldr	x8, [x8, #0x30]
100e8f6e4:     	mov	x0, x19
100e8f6e8:     	blr	x8
100e8f6ec:     	ldr	x0, [sp, #0x68]
100e8f6f0:     	cbz	x0, 0x100e8f710 <_impl_backend$services$subscription_gate_manifest$$$function__15__build_alias_map+0x1588>
100e8f6f4:     	ldr	x8, [x0]
100e8f6f8:     	subs	x8, x8, #0x1
100e8f6fc:     	str	x8, [x0]
100e8f700:     	b.ne	0x100e8f710 <_impl_backend$services$subscription_gate_manifest$$$function__15__build_alias_map+0x1588>
100e8f704:     	ldr	x8, [x0, #0x8]
100e8f708:     	ldr	x8, [x8, #0x30]
100e8f70c:     	blr	x8
100e8f710:     	ldr	x0, [sp, #0x60]
100e8f714:     	cbz	x0, 0x100e8f734 <_impl_backend$services$subscription_gate_manifest$$$function__15__build_alias_map+0x15ac>
100e8f718:     	ldr	x8, [x0]
100e8f71c:     	subs	x8, x8, #0x1
100e8f720:     	str	x8, [x0]
100e8f724:     	b.ne	0x100e8f734 <_impl_backend$services$subscription_gate_manifest$$$function__15__build_alias_map+0x15ac>
100e8f728:     	ldr	x8, [x0, #0x8]
100e8f72c:     	ldr	x8, [x8, #0x30]
100e8f730:     	blr	x8
100e8f734:     	ldr	q0, [sp, #0x70]
100e8f738:     	stur	q0, [x29, #-0x70]
100e8f73c:     	ldr	x8, [sp, #0x80]
100e8f740:     	stur	x8, [x29, #-0x60]
100e8f744:     	ldp	x0, x21, [x20, #0x60]
100e8f748:     	ldr	x19, [x20, #0x70]
100e8f74c:     	ldur	q0, [x29, #-0x70]
100e8f750:     	str	q0, [x20, #0x60]
100e8f754:     	str	x8, [x20, #0x70]
100e8f758:     	cbz	x0, 0x100e8f778 <_impl_backend$services$subscription_gate_manifest$$$function__15__build_alias_map+0x15f0>
100e8f75c:     	ldr	x8, [x0]
100e8f760:     	subs	x8, x8, #0x1
100e8f764:     	str	x8, [x0]
100e8f768:     	b.ne	0x100e8f778 <_impl_backend$services$subscription_gate_manifest$$$function__15__build_alias_map+0x15f0>
100e8f76c:     	ldr	x8, [x0, #0x8]
100e8f770:     	ldr	x8, [x8, #0x30]
100e8f774:     	blr	x8
100e8f778:     	cbz	x21, 0x100e8f79c <_impl_backend$services$subscription_gate_manifest$$$function__15__build_alias_map+0x1614>
100e8f77c:     	ldr	x8, [x21]
100e8f780:     	subs	x8, x8, #0x1
100e8f784:     	str	x8, [x21]
100e8f788:     	b.ne	0x100e8f79c <_impl_backend$services$subscription_gate_manifest$$$function__15__build_alias_map+0x1614>
100e8f78c:     	ldr	x8, [x21, #0x8]
100e8f790:     	ldr	x8, [x8, #0x30]
100e8f794:     	mov	x0, x21
100e8f798:     	blr	x8
100e8f79c:     	cbz	x19, 0x100e8f7c0 <_impl_backend$services$subscription_gate_manifest$$$function__15__build_alias_map+0x1638>
100e8f7a0:     	ldr	x8, [x19]
100e8f7a4:     	subs	x8, x8, #0x1
100e8f7a8:     	str	x8, [x19]
100e8f7ac:     	b.ne	0x100e8f7c0 <_impl_backend$services$subscription_gate_manifest$$$function__15__build_alias_map+0x1638>
100e8f7b0:     	ldr	x8, [x19, #0x8]
100e8f7b4:     	ldr	x8, [x8, #0x30]
100e8f7b8:     	mov	x0, x19
100e8f7bc:     	blr	x8
100e8f7c0:     	mov	x24, #0x0               ; =0
100e8f7c4:     	mov	x0, x24
100e8f7c8:     	ldp	x29, x30, [sp, #0x140]
100e8f7cc:     	ldp	x20, x19, [sp, #0x130]
100e8f7d0:     	ldp	x22, x21, [sp, #0x120]
100e8f7d4:     	ldp	x24, x23, [sp, #0x110]
100e8f7d8:     	ldp	x26, x25, [sp, #0x100]
100e8f7dc:     	ldp	x28, x27, [sp, #0xf0]
100e8f7e0:     	add	sp, sp, #0x150
100e8f7e4:     	ret
100e8f7e8:     	ldr	x8, [x0, #0x8]
100e8f7ec:     	ldr	x8, [x8, #0x30]
100e8f7f0:     	blr	x8
100e8f7f4:     	ldr	x8, [x22]
100e8f7f8:     	subs	x8, x8, #0x1
100e8f7fc:     	str	x8, [x22]
100e8f800:     	b.ne	0x100e8f61c <_impl_backend$services$subscription_gate_manifest$$$function__15__build_alias_map+0x1494>
100e8f804:     	b	0x100e8f60c <_impl_backend$services$subscription_gate_manifest$$$function__15__build_alias_map+0x1484>
100e8f808:     	mov	x26, x27
100e8f80c:     	mov	x21, x23
100e8f810:     	mov	x0, x20
100e8f814:     	bl	0x100e81c90 <_CHECK_AND_CLEAR_STOP_ITERATION_OCCURRED>
100e8f818:     	tbz	w0, #0x0, 0x100e8fbcc <_impl_backend$services$subscription_gate_manifest$$$function__15__build_alias_map+0x1a44>
100e8f81c:     	cbz	x21, 0x100e8f840 <_impl_backend$services$subscription_gate_manifest$$$function__15__build_alias_map+0x16b8>
100e8f820:     	ldr	x8, [x21]
100e8f824:     	subs	x8, x8, #0x1
100e8f828:     	str	x8, [x21]
100e8f82c:     	b.ne	0x100e8f840 <_impl_backend$services$subscription_gate_manifest$$$function__15__build_alias_map+0x16b8>
100e8f830:     	ldr	x8, [x21, #0x8]
100e8f834:     	ldr	x8, [x8, #0x30]
100e8f838:     	mov	x0, x21
100e8f83c:     	blr	x8
100e8f840:     	ldr	x8, [x24]
100e8f844:     	subs	x8, x8, #0x1
100e8f848:     	str	x8, [x24]
100e8f84c:     	b.ne	0x100e8f860 <_impl_backend$services$subscription_gate_manifest$$$function__15__build_alias_map+0x16d8>
100e8f850:     	ldr	x8, [x24, #0x8]
100e8f854:     	ldr	x8, [x8, #0x30]
100e8f858:     	mov	x0, x24
100e8f85c:     	blr	x8
100e8f860:     	ldr	x24, [sp, #0x58]
100e8f864:     	cbz	x24, 0x100e8fa88 <_impl_backend$services$subscription_gate_manifest$$$function__15__build_alias_map+0x1900>
100e8f868:     	ldr	x8, [x24]
100e8f86c:     	add	x8, x8, #0x1
100e8f870:     	str	x8, [x24]
100e8f874:     	ldr	x0, [x20, #0x38]
100e8f878:     	bl	0x100e80718 <_popFrameStack>
100e8f87c:     	ldr	x8, [x24]
100e8f880:     	subs	x8, x8, #0x1
100e8f884:     	str	x8, [x24]
100e8f888:     	b.ne	0x100e8f89c <_impl_backend$services$subscription_gate_manifest$$$function__15__build_alias_map+0x1714>
100e8f88c:     	ldr	x8, [x24, #0x8]
100e8f890:     	ldr	x8, [x8, #0x30]
100e8f894:     	mov	x0, x24
100e8f898:     	blr	x8
100e8f89c:     	cbz	x21, 0x100e8f8c0 <_impl_backend$services$subscription_gate_manifest$$$function__15__build_alias_map+0x1738>
100e8f8a0:     	ldr	x8, [x21]
100e8f8a4:     	subs	x8, x8, #0x1
100e8f8a8:     	str	x8, [x21]
100e8f8ac:     	b.ne	0x100e8f8c0 <_impl_backend$services$subscription_gate_manifest$$$function__15__build_alias_map+0x1738>
100e8f8b0:     	ldr	x8, [x21, #0x8]
100e8f8b4:     	ldr	x8, [x8, #0x30]
100e8f8b8:     	mov	x0, x21
100e8f8bc:     	blr	x8
100e8f8c0:     	cbz	x26, 0x100e8f8e4 <_impl_backend$services$subscription_gate_manifest$$$function__15__build_alias_map+0x175c>
100e8f8c4:     	ldr	x8, [x26]
100e8f8c8:     	subs	x8, x8, #0x1
100e8f8cc:     	str	x8, [x26]
100e8f8d0:     	b.ne	0x100e8f8e4 <_impl_backend$services$subscription_gate_manifest$$$function__15__build_alias_map+0x175c>
100e8f8d4:     	ldr	x8, [x26, #0x8]
100e8f8d8:     	ldr	x8, [x8, #0x30]
100e8f8dc:     	mov	x0, x26
100e8f8e0:     	blr	x8
100e8f8e4:     	cbz	x28, 0x100e8f908 <_impl_backend$services$subscription_gate_manifest$$$function__15__build_alias_map+0x1780>
100e8f8e8:     	ldr	x8, [x28]
100e8f8ec:     	subs	x8, x8, #0x1
100e8f8f0:     	str	x8, [x28]
100e8f8f4:     	b.ne	0x100e8f908 <_impl_backend$services$subscription_gate_manifest$$$function__15__build_alias_map+0x1780>
100e8f8f8:     	ldr	x8, [x28, #0x8]
100e8f8fc:     	ldr	x8, [x8, #0x30]
100e8f900:     	mov	x0, x28
100e8f904:     	blr	x8
100e8f908:     	cbz	x19, 0x100e8f92c <_impl_backend$services$subscription_gate_manifest$$$function__15__build_alias_map+0x17a4>
100e8f90c:     	ldr	x8, [x19]
100e8f910:     	subs	x8, x8, #0x1
100e8f914:     	str	x8, [x19]
100e8f918:     	b.ne	0x100e8f92c <_impl_backend$services$subscription_gate_manifest$$$function__15__build_alias_map+0x17a4>
100e8f91c:     	ldr	x8, [x19, #0x8]
100e8f920:     	ldr	x8, [x8, #0x30]
100e8f924:     	mov	x0, x19
100e8f928:     	blr	x8
100e8f92c:     	ldr	x0, [sp, #0x68]
100e8f930:     	cbz	x0, 0x100e8f950 <_impl_backend$services$subscription_gate_manifest$$$function__15__build_alias_map+0x17c8>
100e8f934:     	ldr	x8, [x0]
100e8f938:     	subs	x8, x8, #0x1
100e8f93c:     	str	x8, [x0]
100e8f940:     	b.ne	0x100e8f950 <_impl_backend$services$subscription_gate_manifest$$$function__15__build_alias_map+0x17c8>
100e8f944:     	ldr	x8, [x0, #0x8]
100e8f948:     	ldr	x8, [x8, #0x30]
100e8f94c:     	blr	x8
100e8f950:     	ldr	x0, [sp, #0x60]
100e8f954:     	cbz	x0, 0x100e8f7c4 <_impl_backend$services$subscription_gate_manifest$$$function__15__build_alias_map+0x163c>
100e8f958:     	ldr	x8, [x0]
100e8f95c:     	subs	x8, x8, #0x1
100e8f960:     	str	x8, [x0]
100e8f964:     	b.ne	0x100e8f7c4 <_impl_backend$services$subscription_gate_manifest$$$function__15__build_alias_map+0x163c>
100e8f968:     	ldr	x8, [x0, #0x8]
100e8f96c:     	ldr	x8, [x8, #0x30]
100e8f970:     	blr	x8
100e8f974:     	b	0x100e8f7c4 <_impl_backend$services$subscription_gate_manifest$$$function__15__build_alias_map+0x163c>
100e8f978:     	ldr	q0, [x20, #0x60]
100e8f97c:     	stur	q0, [x29, #-0x70]
100e8f980:     	ldr	x8, [x20, #0x70]
100e8f984:     	stur	x8, [x29, #-0x60]
100e8f988:     	stp	xzr, xzr, [x20, #0x68]
100e8f98c:     	stur	xzr, [x20, #0x60]
100e8f990:     	mov	w25, #0xae              ; =174
100e8f994:     	ldur	q0, [x29, #-0x70]
100e8f998:     	stur	q0, [x29, #-0x90]
100e8f99c:     	ldur	x8, [x29, #-0x60]
100e8f9a0:     	stur	x8, [x29, #-0x80]
100e8f9a4:     	stp	xzr, xzr, [x29, #-0x68]
100e8f9a8:     	stur	xzr, [x29, #-0x70]
100e8f9ac:     	mov	x28, x23
100e8f9b0:     	ldr	x8, [x28]
100e8f9b4:     	subs	x8, x8, #0x1
100e8f9b8:     	str	x8, [x28]
100e8f9bc:     	b.ne	0x100e8f9d0 <_impl_backend$services$subscription_gate_manifest$$$function__15__build_alias_map+0x1848>
100e8f9c0:     	ldr	x8, [x28, #0x8]
100e8f9c4:     	ldr	x8, [x8, #0x30]
100e8f9c8:     	mov	x0, x28
100e8f9cc:     	blr	x8
100e8f9d0:     	mov	x19, x23
100e8f9d4:     	ldr	x8, [x27]
100e8f9d8:     	subs	x8, x8, #0x1
100e8f9dc:     	str	x8, [x27]
100e8f9e0:     	b.ne	0x100e8f9f4 <_impl_backend$services$subscription_gate_manifest$$$function__15__build_alias_map+0x186c>
100e8f9e4:     	ldr	x8, [x27, #0x8]
100e8f9e8:     	ldr	x8, [x8, #0x30]
100e8f9ec:     	mov	x0, x27
100e8f9f0:     	blr	x8
100e8f9f4:     	ldur	q0, [x29, #-0x90]
100e8f9f8:     	stur	q0, [x29, #-0x70]
100e8f9fc:     	ldur	x8, [x29, #-0x80]
100e8fa00:     	stur	x8, [x29, #-0x60]
100e8fa04:     	ldr	x27, [sp, #0x50]
100e8fa08:     	b	0x100e8fbec <_impl_backend$services$subscription_gate_manifest$$$function__15__build_alias_map+0x1a64>
100e8fa0c:     	ldr	q0, [x20, #0x60]
100e8fa10:     	stur	q0, [x29, #-0x70]
100e8fa14:     	ldr	x8, [x20, #0x70]
100e8fa18:     	stur	x8, [x29, #-0x60]
100e8fa1c:     	stp	xzr, xzr, [x20, #0x68]
100e8fa20:     	stur	xzr, [x20, #0x60]
100e8fa24:     	mov	w25, #0xa7              ; =167
100e8fa28:     	b	0x100e8f488 <_impl_backend$services$subscription_gate_manifest$$$function__15__build_alias_map+0x1300>
100e8fa2c:     	ldr	q0, [x20, #0x60]
100e8fa30:     	stur	q0, [x29, #-0x70]
100e8fa34:     	ldr	x8, [x20, #0x70]
100e8fa38:     	stur	x8, [x29, #-0x60]
100e8fa3c:     	stp	xzr, xzr, [x20, #0x68]
100e8fa40:     	stur	xzr, [x20, #0x60]
100e8fa44:     	ldr	x8, [x25]
100e8fa48:     	subs	x8, x8, #0x1
100e8fa4c:     	str	x8, [x25]
100e8fa50:     	b.ne	0x100e8fc28 <_impl_backend$services$subscription_gate_manifest$$$function__15__build_alias_map+0x1aa0>
100e8fa54:     	ldr	x8, [x25, #0x8]
100e8fa58:     	ldr	x8, [x8, #0x30]
100e8fa5c:     	mov	x0, x25
100e8fa60:     	blr	x8
100e8fa64:     	b	0x100e8fc28 <_impl_backend$services$subscription_gate_manifest$$$function__15__build_alias_map+0x1aa0>
100e8fa68:     	ldr	q0, [x20, #0x60]
100e8fa6c:     	stur	q0, [x29, #-0x70]
100e8fa70:     	ldr	x8, [x20, #0x70]
100e8fa74:     	stur	x8, [x29, #-0x60]
100e8fa78:     	stp	xzr, xzr, [x20, #0x68]
100e8fa7c:     	stur	xzr, [x20, #0x60]
100e8fa80:     	mov	w25, #0xaa              ; =170
100e8fa84:     	b	0x100e8f488 <_impl_backend$services$subscription_gate_manifest$$$function__15__build_alias_map+0x1300>
100e8fa88:     	adrp	x8, 0x102625000 <__MergedGlobals.107+0x618>
100e8fa8c:     	ldr	x2, [x8, #0x588]
100e8fa90:     	sub	x1, x29, #0x70
100e8fa94:     	mov	x0, x20
100e8fa98:     	bl	0x10240f32c <_FORMAT_UNBOUND_LOCAL_ERROR>
100e8fa9c:     	ldur	x8, [x29, #-0x70]
100e8faa0:     	adrp	x9, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100e8faa4:     	ldr	x9, [x9, #0x388]
100e8faa8:     	cmp	x8, x9
100e8faac:     	b.eq	0x100e8facc <_impl_backend$services$subscription_gate_manifest$$$function__15__build_alias_map+0x1944>
100e8fab0:     	cbz	x8, 0x100e8facc <_impl_backend$services$subscription_gate_manifest$$$function__15__build_alias_map+0x1944>
100e8fab4:     	sub	x8, x29, #0x70
100e8fab8:     	sub	x1, x29, #0x70
100e8fabc:     	orr	x2, x8, #0x8
100e8fac0:     	add	x3, x8, #0x10
100e8fac4:     	mov	x0, x20
100e8fac8:     	bl	0x10240f500 <_Nuitka_Err_NormalizeException>
100e8facc:     	ldur	x1, [x29, #-0x68]
100e8fad0:     	ldr	x0, [x20, #0x140]
100e8fad4:     	bl	0x100e81da8 <_CHAIN_EXCEPTION>
100e8fad8:     	mov	w25, #0xb7              ; =183
100e8fadc:     	b	0x100e8f4f4 <_impl_backend$services$subscription_gate_manifest$$$function__15__build_alias_map+0x136c>
100e8fae0:     	ldur	x8, [x20, #0x60]
100e8fae4:     	stur	x8, [x29, #-0x70]
100e8fae8:     	mov	w25, #0xb0              ; =176
100e8faec:     	ldr	x28, [sp, #0x60]
100e8faf0:     	str	x27, [sp, #0x68]
100e8faf4:     	ldp	x8, x9, [x20, #0x68]
100e8faf8:     	stp	xzr, xzr, [x20, #0x68]
100e8fafc:     	stur	xzr, [x20, #0x60]
100e8fb00:     	stur	x9, [x29, #-0x80]
100e8fb04:     	stp	x8, xzr, [x29, #-0x68]
100e8fb08:     	ldur	q0, [x29, #-0x70]
100e8fb0c:     	stur	q0, [x29, #-0x90]
100e8fb10:     	stp	xzr, xzr, [x29, #-0x70]
100e8fb14:     	cbz	x27, 0x100e8fb38 <_impl_backend$services$subscription_gate_manifest$$$function__15__build_alias_map+0x19b0>
100e8fb18:     	ldr	x8, [x27]
100e8fb1c:     	subs	x8, x8, #0x1
100e8fb20:     	str	x8, [x27]
100e8fb24:     	b.ne	0x100e8fb38 <_impl_backend$services$subscription_gate_manifest$$$function__15__build_alias_map+0x19b0>
100e8fb28:     	ldr	x8, [x27, #0x8]
100e8fb2c:     	ldr	x8, [x8, #0x30]
100e8fb30:     	mov	x0, x27
100e8fb34:     	blr	x8
100e8fb38:     	ldr	x0, [sp, #0x48]
100e8fb3c:     	ldr	x8, [x0]
100e8fb40:     	subs	x8, x8, #0x1
100e8fb44:     	str	x8, [x0]
100e8fb48:     	b.ne	0x100e8fb58 <_impl_backend$services$subscription_gate_manifest$$$function__15__build_alias_map+0x19d0>
100e8fb4c:     	ldr	x8, [x0, #0x8]
100e8fb50:     	ldr	x8, [x8, #0x30]
100e8fb54:     	blr	x8
100e8fb58:     	ldur	q0, [x29, #-0x90]
100e8fb5c:     	stur	q0, [x29, #-0x70]
100e8fb60:     	ldur	x8, [x29, #-0x80]
100e8fb64:     	stur	x8, [x29, #-0x60]
100e8fb68:     	str	x28, [sp, #0x60]
100e8fb6c:     	ldr	x27, [sp, #0x50]
100e8fb70:     	b	0x100e8fbec <_impl_backend$services$subscription_gate_manifest$$$function__15__build_alias_map+0x1a64>
100e8fb74:     	ldr	q0, [x20, #0x60]
100e8fb78:     	stur	q0, [x29, #-0x70]
100e8fb7c:     	ldr	x8, [x20, #0x70]
100e8fb80:     	stur	x8, [x29, #-0x60]
100e8fb84:     	stp	xzr, xzr, [x20, #0x68]
100e8fb88:     	stur	xzr, [x20, #0x60]
100e8fb8c:     	ldr	x8, [x25]
100e8fb90:     	subs	x8, x8, #0x1
100e8fb94:     	str	x8, [x25]
100e8fb98:     	b.ne	0x100e8f480 <_impl_backend$services$subscription_gate_manifest$$$function__15__build_alias_map+0x12f8>
100e8fb9c:     	ldr	x8, [x25, #0x8]
100e8fba0:     	ldr	x8, [x8, #0x30]
100e8fba4:     	mov	x0, x25
100e8fba8:     	blr	x8
100e8fbac:     	b	0x100e8f480 <_impl_backend$services$subscription_gate_manifest$$$function__15__build_alias_map+0x12f8>
100e8fbb0:     	adrp	x0, 0x102599000 <dyld_stub_binder+0x102599000>
100e8fbb4:     	add	x0, x0, #0x9c7
100e8fbb8:     	mov	x1, x24
100e8fbbc:     	bl	0x102406f00 <_SET_CURRENT_EXCEPTION_TYPE_COMPLAINT>
100e8fbc0:     	mov	x0, x20
100e8fbc4:     	bl	0x100e81c90 <_CHECK_AND_CLEAR_STOP_ITERATION_OCCURRED>
100e8fbc8:     	tbnz	w0, #0x0, 0x100e8f81c <_impl_backend$services$subscription_gate_manifest$$$function__15__build_alias_map+0x1694>
100e8fbcc:     	ldr	q0, [x20, #0x60]
100e8fbd0:     	stur	q0, [x29, #-0x70]
100e8fbd4:     	ldr	x8, [x20, #0x70]
100e8fbd8:     	stur	x8, [x29, #-0x60]
100e8fbdc:     	stp	xzr, xzr, [x20, #0x68]
100e8fbe0:     	stur	xzr, [x20, #0x60]
100e8fbe4:     	mov	w25, #0xa5              ; =165
100e8fbe8:     	mov	x27, x28
100e8fbec:     	ldur	q0, [x29, #-0x70]
100e8fbf0:     	str	q0, [sp, #0x90]
100e8fbf4:     	ldur	x8, [x29, #-0x60]
100e8fbf8:     	str	x8, [sp, #0xa0]
100e8fbfc:     	stp	xzr, xzr, [x29, #-0x68]
100e8fc00:     	stur	xzr, [x29, #-0x70]
100e8fc04:     	mov	x28, x27
100e8fc08:     	cbnz	x21, 0x100e8f4a0 <_impl_backend$services$subscription_gate_manifest$$$function__15__build_alias_map+0x1318>
100e8fc0c:     	b	0x100e8f4c0 <_impl_backend$services$subscription_gate_manifest$$$function__15__build_alias_map+0x1338>
100e8fc10:     	ldr	q0, [x20, #0x60]
100e8fc14:     	stur	q0, [x29, #-0x70]
100e8fc18:     	ldr	x8, [x20, #0x70]
100e8fc1c:     	stur	x8, [x29, #-0x60]
100e8fc20:     	stp	xzr, xzr, [x20, #0x68]
100e8fc24:     	stur	xzr, [x20, #0x60]
100e8fc28:     	mov	w25, #0xad              ; =173
100e8fc2c:     	mov	x28, x27
100e8fc30:     	b	0x100e8f488 <_impl_backend$services$subscription_gate_manifest$$$function__15__build_alias_map+0x1300>
100e8fc34:     	adrp	x8, 0x102625000 <__MergedGlobals.107+0x618>
100e8fc38:     	ldr	x2, [x8, #0x588]
100e8fc3c:     	sub	x1, x29, #0x70
100e8fc40:     	mov	x0, x20
100e8fc44:     	bl	0x10240f32c <_FORMAT_UNBOUND_LOCAL_ERROR>
100e8fc48:     	ldur	x8, [x29, #-0x70]
100e8fc4c:     	adrp	x9, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100e8fc50:     	ldr	x9, [x9, #0x388]
100e8fc54:     	cmp	x8, x9
100e8fc58:     	b.eq	0x100e8fc78 <_impl_backend$services$subscription_gate_manifest$$$function__15__build_alias_map+0x1af0>
100e8fc5c:     	cbz	x8, 0x100e8fc78 <_impl_backend$services$subscription_gate_manifest$$$function__15__build_alias_map+0x1af0>
100e8fc60:     	sub	x8, x29, #0x70
100e8fc64:     	sub	x1, x29, #0x70
100e8fc68:     	orr	x2, x8, #0x8
100e8fc6c:     	add	x3, x8, #0x10
100e8fc70:     	mov	x0, x20
100e8fc74:     	bl	0x10240f500 <_Nuitka_Err_NormalizeException>
100e8fc78:     	ldur	x1, [x29, #-0x68]
100e8fc7c:     	ldr	x0, [x20, #0x140]
100e8fc80:     	bl	0x100e81da8 <_CHAIN_EXCEPTION>
100e8fc84:     	stp	xzr, xzr, [sp, #0x60]
100e8fc88:     	mov	x19, #0x0               ; =0
100e8fc8c:     	mov	x28, #0x0               ; =0
100e8fc90:     	mov	w25, #0xa9              ; =169
100e8fc94:     	b	0x100e8f488 <_impl_backend$services$subscription_gate_manifest$$$function__15__build_alias_map+0x1300>
100e8fc98:     	ldr	q0, [x20, #0x60]
100e8fc9c:     	stur	q0, [x29, #-0x70]
100e8fca0:     	ldr	x8, [x20, #0x70]
100e8fca4:     	stur	x8, [x29, #-0x60]
100e8fca8:     	stp	xzr, xzr, [x20, #0x68]
100e8fcac:     	stur	xzr, [x20, #0x60]
100e8fcb0:     	mov	w25, #0xa9              ; =169
100e8fcb4:     	b	0x100e8f488 <_impl_backend$services$subscription_gate_manifest$$$function__15__build_alias_map+0x1300>
100e8fcb8:     	ldr	q0, [x20, #0x60]
100e8fcbc:     	stur	q0, [x29, #-0x70]
100e8fcc0:     	ldr	x8, [x20, #0x70]
100e8fcc4:     	stur	x8, [x29, #-0x60]
100e8fcc8:     	stp	xzr, xzr, [x20, #0x68]
100e8fccc:     	stur	xzr, [x20, #0x60]
100e8fcd0:     	ldr	x8, [x23]
100e8fcd4:     	subs	x8, x8, #0x1
100e8fcd8:     	str	x8, [x23]
100e8fcdc:     	b.ne	0x100e8fcf0 <_impl_backend$services$subscription_gate_manifest$$$function__15__build_alias_map+0x1b68>
100e8fce0:     	ldr	x8, [x23, #0x8]
100e8fce4:     	ldr	x8, [x8, #0x30]
100e8fce8:     	mov	x0, x23
100e8fcec:     	blr	x8
100e8fcf0:     	mov	w25, #0xaf              ; =175
100e8fcf4:     	b	0x100e8fbec <_impl_backend$services$subscription_gate_manifest$$$function__15__build_alias_map+0x1a64>
100e8fcf8:     	ldr	q0, [x20, #0x60]
100e8fcfc:     	stur	q0, [x29, #-0x70]
100e8fd00:     	ldr	x8, [x20, #0x70]
100e8fd04:     	stur	x8, [x29, #-0x60]
100e8fd08:     	stp	xzr, xzr, [x20, #0x68]
100e8fd0c:     	stur	xzr, [x20, #0x60]
100e8fd10:     	mov	w25, #0xac              ; =172
100e8fd14:     	mov	x28, x27
100e8fd18:     	b	0x100e8f488 <_impl_backend$services$subscription_gate_manifest$$$function__15__build_alias_map+0x1300>
100e8fd1c:     	ldr	q0, [x20, #0x60]
100e8fd20:     	stur	q0, [x29, #-0x70]
100e8fd24:     	ldr	x8, [x20, #0x70]
100e8fd28:     	stur	x8, [x29, #-0x60]
100e8fd2c:     	stp	xzr, xzr, [x20, #0x68]
100e8fd30:     	stur	xzr, [x20, #0x60]
100e8fd34:     	mov	w25, #0xad              ; =173
100e8fd38:     	ldr	x28, [sp, #0x50]
100e8fd3c:     	b	0x100e8f488 <_impl_backend$services$subscription_gate_manifest$$$function__15__build_alias_map+0x1300>
100e8fd40:     	ldur	x8, [x20, #0x60]
100e8fd44:     	stur	x8, [x29, #-0x70]
100e8fd48:     	mov	w25, #0xb2              ; =178
100e8fd4c:     	b	0x100e8faf0 <_impl_backend$services$subscription_gate_manifest$$$function__15__build_alias_map+0x1968>
100e8fd50:     	ldr	q0, [x20, #0x60]
100e8fd54:     	stur	q0, [x29, #-0x70]
100e8fd58:     	ldr	x8, [x20, #0x70]
100e8fd5c:     	stur	x8, [x29, #-0x60]
100e8fd60:     	stp	xzr, xzr, [x20, #0x68]
100e8fd64:     	stur	xzr, [x20, #0x60]
100e8fd68:     	mov	w25, #0xb4              ; =180
100e8fd6c:     	ldr	x27, [sp, #0x60]
100e8fd70:     	ldr	x23, [sp, #0x48]
100e8fd74:     	ldur	q0, [x29, #-0x70]
100e8fd78:     	stur	q0, [x29, #-0x90]
100e8fd7c:     	ldur	x8, [x29, #-0x60]
100e8fd80:     	stur	x8, [x29, #-0x80]
100e8fd84:     	stp	xzr, xzr, [x29, #-0x68]
100e8fd88:     	stur	xzr, [x29, #-0x70]
100e8fd8c:     	str	x27, [sp, #0x60]
100e8fd90:     	mov	x28, x23
100e8fd94:     	ldr	x27, [sp, #0x50]
100e8fd98:     	ldr	x8, [x28]
100e8fd9c:     	subs	x8, x8, #0x1
100e8fda0:     	str	x8, [x28]
100e8fda4:     	b.ne	0x100e8fdb8 <_impl_backend$services$subscription_gate_manifest$$$function__15__build_alias_map+0x1c30>
100e8fda8:     	ldr	x8, [x28, #0x8]
100e8fdac:     	ldr	x8, [x8, #0x30]
100e8fdb0:     	mov	x0, x28
100e8fdb4:     	blr	x8
100e8fdb8:     	str	x23, [sp, #0x68]
100e8fdbc:     	ldr	x0, [sp, #0x40]
100e8fdc0:     	ldr	x8, [x0]
100e8fdc4:     	subs	x8, x8, #0x1
100e8fdc8:     	str	x8, [x0]
100e8fdcc:     	b.ne	0x100e8fddc <_impl_backend$services$subscription_gate_manifest$$$function__15__build_alias_map+0x1c54>
100e8fdd0:     	ldr	x8, [x0, #0x8]
100e8fdd4:     	ldr	x8, [x8, #0x30]
100e8fdd8:     	blr	x8
100e8fddc:     	ldur	q0, [x29, #-0x90]
100e8fde0:     	stur	q0, [x29, #-0x70]
100e8fde4:     	ldur	x8, [x29, #-0x80]
100e8fde8:     	stur	x8, [x29, #-0x60]
100e8fdec:     	b	0x100e8fbec <_impl_backend$services$subscription_gate_manifest$$$function__15__build_alias_map+0x1a64>
100e8fdf0:     	ldr	q0, [x20, #0x60]
100e8fdf4:     	stur	q0, [x29, #-0x70]
100e8fdf8:     	ldr	x8, [x20, #0x70]
100e8fdfc:     	stur	x8, [x29, #-0x60]
100e8fe00:     	stp	xzr, xzr, [x20, #0x68]
100e8fe04:     	stur	xzr, [x20, #0x60]
100e8fe08:     	mov	w25, #0xaf              ; =175
100e8fe0c:     	b	0x100e8fbec <_impl_backend$services$subscription_gate_manifest$$$function__15__build_alias_map+0x1a64>
100e8fe10:     	ldr	q0, [x20, #0x60]
100e8fe14:     	stur	q0, [x29, #-0x70]
100e8fe18:     	ldr	x8, [x20, #0x70]
100e8fe1c:     	stp	xzr, xzr, [x20, #0x68]
100e8fe20:     	stur	xzr, [x20, #0x60]
100e8fe24:     	stur	x8, [x29, #-0x80]
100e8fe28:     	ldur	q0, [x29, #-0x70]
100e8fe2c:     	stur	q0, [x29, #-0x90]
100e8fe30:     	stp	xzr, xzr, [x29, #-0x68]
100e8fe34:     	stur	xzr, [x29, #-0x70]
100e8fe38:     	mov	w25, #0xad              ; =173
100e8fe3c:     	mov	x23, x19
100e8fe40:     	cbnz	x28, 0x100e8f9b0 <_impl_backend$services$subscription_gate_manifest$$$function__15__build_alias_map+0x1828>
100e8fe44:     	b	0x100e8f9d4 <_impl_backend$services$subscription_gate_manifest$$$function__15__build_alias_map+0x184c>
100e8fe48:     	ldr	q0, [x20, #0x60]
100e8fe4c:     	stur	q0, [x29, #-0x70]
100e8fe50:     	ldr	x8, [x20, #0x70]
100e8fe54:     	stur	x8, [x29, #-0x60]
100e8fe58:     	stp	xzr, xzr, [x20, #0x68]
100e8fe5c:     	stur	xzr, [x20, #0x60]
100e8fe60:     	mov	w25, #0xaf              ; =175
100e8fe64:     	ldr	x27, [sp, #0x50]
100e8fe68:     	b	0x100e8fbec <_impl_backend$services$subscription_gate_manifest$$$function__15__build_alias_map+0x1a64>
100e8fe6c:     	ldr	q0, [x20, #0x60]
100e8fe70:     	stur	q0, [x29, #-0x70]
100e8fe74:     	ldr	x8, [x20, #0x70]
100e8fe78:     	stur	x8, [x29, #-0x60]
100e8fe7c:     	stp	xzr, xzr, [x20, #0x68]
100e8fe80:     	stur	xzr, [x20, #0x60]
100e8fe84:     	ldr	x8, [x23]
100e8fe88:     	subs	x8, x8, #0x1
100e8fe8c:     	str	x8, [x23]
100e8fe90:     	b.eq	0x100e8ffc8 <_impl_backend$services$subscription_gate_manifest$$$function__15__build_alias_map+0x1e40>
100e8fe94:     	mov	w25, #0xb3              ; =179
100e8fe98:     	b	0x100e8fbec <_impl_backend$services$subscription_gate_manifest$$$function__15__build_alias_map+0x1a64>
100e8fe9c:     	adrp	x8, 0x102625000 <__MergedGlobals.107+0x618>
100e8fea0:     	ldr	x2, [x8, #0x630]
100e8fea4:     	sub	x1, x29, #0x70
100e8fea8:     	mov	x0, x20
100e8feac:     	bl	0x10256ea78 <_RAISE_CURRENT_EXCEPTION_NAME_ERROR>
100e8feb0:     	stp	xzr, xzr, [sp, #0x60]
100e8feb4:     	mov	x19, #0x0               ; =0
100e8feb8:     	mov	x28, #0x0               ; =0
100e8febc:     	mov	x26, #0x0               ; =0
100e8fec0:     	mov	x21, #0x0               ; =0
100e8fec4:     	mov	w25, #0xa5              ; =165
100e8fec8:     	b	0x100e8f4f4 <_impl_backend$services$subscription_gate_manifest$$$function__15__build_alias_map+0x136c>
100e8fecc:     	ldr	q0, [x20, #0x60]
100e8fed0:     	stur	q0, [x29, #-0x70]
100e8fed4:     	ldr	x8, [x20, #0x70]
100e8fed8:     	stur	x8, [x29, #-0x60]
100e8fedc:     	stp	xzr, xzr, [x20, #0x68]
100e8fee0:     	stur	xzr, [x20, #0x60]
100e8fee4:     	ldr	x8, [x25]
100e8fee8:     	subs	x8, x8, #0x1
100e8feec:     	str	x8, [x25]
100e8fef0:     	b.ne	0x100e8ff04 <_impl_backend$services$subscription_gate_manifest$$$function__15__build_alias_map+0x1d7c>
100e8fef4:     	ldr	x8, [x25, #0x8]
100e8fef8:     	ldr	x8, [x8, #0x30]
100e8fefc:     	mov	x0, x25
100e8ff00:     	blr	x8
100e8ff04:     	mov	w25, #0xaa              ; =170
100e8ff08:     	b	0x100e8f488 <_impl_backend$services$subscription_gate_manifest$$$function__15__build_alias_map+0x1300>
100e8ff0c:     	adrp	x8, 0x102625000 <__MergedGlobals.107+0x618>
100e8ff10:     	ldr	x2, [x8, #0x680]
100e8ff14:     	sub	x1, x29, #0x70
100e8ff18:     	mov	x0, x20
100e8ff1c:     	bl	0x10256ea78 <_RAISE_CURRENT_EXCEPTION_NAME_ERROR>
100e8ff20:     	b	0x100e8f990 <_impl_backend$services$subscription_gate_manifest$$$function__15__build_alias_map+0x1808>
100e8ff24:     	ldr	q0, [x20, #0x60]
100e8ff28:     	stur	q0, [x29, #-0x70]
100e8ff2c:     	ldr	x8, [x20, #0x70]
100e8ff30:     	stur	x8, [x29, #-0x60]
100e8ff34:     	stp	xzr, xzr, [x20, #0x68]
100e8ff38:     	stur	xzr, [x20, #0x60]
100e8ff3c:     	mov	w25, #0xb4              ; =180
100e8ff40:     	ldr	x27, [sp, #0x60]
100e8ff44:     	b	0x100e8fd74 <_impl_backend$services$subscription_gate_manifest$$$function__15__build_alias_map+0x1bec>
100e8ff48:     	ldr	q0, [x20, #0x60]
100e8ff4c:     	stur	q0, [x29, #-0x70]
100e8ff50:     	ldr	x8, [x20, #0x70]
100e8ff54:     	stur	x8, [x29, #-0x60]
100e8ff58:     	stp	xzr, xzr, [x20, #0x68]
100e8ff5c:     	stur	xzr, [x20, #0x60]
100e8ff60:     	mov	w25, #0xab              ; =171
100e8ff64:     	mov	x28, x27
100e8ff68:     	b	0x100e8f488 <_impl_backend$services$subscription_gate_manifest$$$function__15__build_alias_map+0x1300>
100e8ff6c:     	str	xzr, [x20, #0x90]
100e8ff70:     	mov	x0, x20
100e8ff74:     	bl	0x100e81f54 <_SET_CURRENT_EXCEPTION_TYPE0>
100e8ff78:     	ldr	x8, [x20, #0x60]
100e8ff7c:     	stur	x8, [x29, #-0x70]
100e8ff80:     	ldur	q0, [x20, #0x68]
100e8ff84:     	stur	q0, [x29, #-0x68]
100e8ff88:     	stp	xzr, xzr, [x20, #0x60]
100e8ff8c:     	stur	xzr, [x20, #0x70]
100e8ff90:     	mov	w25, #0xad              ; =173
100e8ff94:     	b	0x100e8f994 <_impl_backend$services$subscription_gate_manifest$$$function__15__build_alias_map+0x180c>
100e8ff98:     	ldr	q0, [x20, #0x60]
100e8ff9c:     	stur	q0, [x29, #-0x70]
100e8ffa0:     	ldr	x8, [x20, #0x70]
100e8ffa4:     	stur	x8, [x29, #-0x60]
100e8ffa8:     	stp	xzr, xzr, [x20, #0x68]
100e8ffac:     	stur	xzr, [x20, #0x60]
100e8ffb0:     	mov	w25, #0xb3              ; =179
100e8ffb4:     	b	0x100e8fbec <_impl_backend$services$subscription_gate_manifest$$$function__15__build_alias_map+0x1a64>
100e8ffb8:     	ldur	x8, [x20, #0x60]
100e8ffbc:     	stur	x8, [x29, #-0x70]
100e8ffc0:     	mov	w25, #0xb1              ; =177
100e8ffc4:     	b	0x100e8faf0 <_impl_backend$services$subscription_gate_manifest$$$function__15__build_alias_map+0x1968>
100e8ffc8:     	ldr	x8, [x23, #0x8]
100e8ffcc:     	ldr	x8, [x8, #0x30]
100e8ffd0:     	mov	x0, x23
100e8ffd4:     	blr	x8
100e8ffd8:     	mov	w25, #0xb3              ; =179
100e8ffdc:     	b	0x100e8fbec <_impl_backend$services$subscription_gate_manifest$$$function__15__build_alias_map+0x1a64>
100e8ffe0:     	ldr	q0, [x20, #0x60]
100e8ffe4:     	stur	q0, [x29, #-0x70]
100e8ffe8:     	ldr	x8, [x20, #0x70]
100e8ffec:     	stur	x8, [x29, #-0x60]
100e8fff0:     	stp	xzr, xzr, [x20, #0x68]
100e8fff4:     	stur	xzr, [x20, #0x60]
100e8fff8:     	mov	w25, #0xb6              ; =182
100e8fffc:     	b	0x100e8fd70 <_impl_backend$services$subscription_gate_manifest$$$function__15__build_alias_map+0x1be8>
100e90000:     	ldr	q0, [x20, #0x60]
100e90004:     	stur	q0, [x29, #-0x70]
100e90008:     	ldr	x8, [x20, #0x70]
100e9000c:     	stur	x8, [x29, #-0x60]
100e90010:     	stp	xzr, xzr, [x20, #0x68]
100e90014:     	stur	xzr, [x20, #0x60]
100e90018:     	ldr	x8, [x23]
100e9001c:     	subs	x8, x8, #0x1
100e90020:     	str	x8, [x23]
100e90024:     	b.ne	0x100e8fd68 <_impl_backend$services$subscription_gate_manifest$$$function__15__build_alias_map+0x1be0>
100e90028:     	ldr	x8, [x23, #0x8]
100e9002c:     	ldr	x8, [x8, #0x30]
100e90030:     	mov	x0, x23
100e90034:     	blr	x8
100e90038:     	b	0x100e8fd68 <_impl_backend$services$subscription_gate_manifest$$$function__15__build_alias_map+0x1be0>
100e9003c:     	ldur	x8, [x20, #0x60]
100e90040:     	stur	x8, [x29, #-0x70]
100e90044:     	mov	w25, #0xaf              ; =175
100e90048:     	mov	x27, x23
100e9004c:     	ldr	x28, [sp, #0x60]
100e90050:     	b	0x100e8faf4 <_impl_backend$services$subscription_gate_manifest$$$function__15__build_alias_map+0x196c>
100e90054:     	str	xzr, [x20, #0x90]
100e90058:     	mov	x0, x20
100e9005c:     	bl	0x100e81f54 <_SET_CURRENT_EXCEPTION_TYPE0>
100e90060:     	ldr	x8, [x20, #0x60]
100e90064:     	stur	x8, [x29, #-0x70]
100e90068:     	mov	w25, #0xaf              ; =175
100e9006c:     	b	0x100e8faf0 <_impl_backend$services$subscription_gate_manifest$$$function__15__build_alias_map+0x1968>
100e90070:     	adrp	x8, 0x102625000 <__MergedGlobals.107+0x618>
100e90074:     	ldr	x2, [x8, #0x680]
100e90078:     	sub	x1, x29, #0x70
100e9007c:     	mov	x0, x20
100e90080:     	bl	0x10256ea78 <_RAISE_CURRENT_EXCEPTION_NAME_ERROR>
100e90084:     	b	0x100e8fd10 <_impl_backend$services$subscription_gate_manifest$$$function__15__build_alias_map+0x1b88>
100e90088:     	ldr	q0, [x20, #0x60]
100e9008c:     	stur	q0, [x29, #-0x70]
100e90090:     	ldr	x8, [x20, #0x70]
100e90094:     	stur	x8, [x29, #-0x60]
100e90098:     	stp	xzr, xzr, [x20, #0x68]
100e9009c:     	stur	xzr, [x20, #0x60]
100e900a0:     	mov	w25, #0xb5              ; =181
100e900a4:     	b	0x100e8fd70 <_impl_backend$services$subscription_gate_manifest$$$function__15__build_alias_map+0x1be8>
100e900a8:     	ldr	q0, [x20, #0x60]
100e900ac:     	stur	q0, [x29, #-0x70]
100e900b0:     	ldr	x8, [x20, #0x70]
100e900b4:     	stp	xzr, xzr, [x20, #0x68]
100e900b8:     	stur	xzr, [x20, #0x60]
100e900bc:     	stur	x8, [x29, #-0x80]
100e900c0:     	ldur	q0, [x29, #-0x70]
100e900c4:     	stur	q0, [x29, #-0x90]
100e900c8:     	stp	xzr, xzr, [x29, #-0x68]
100e900cc:     	stur	xzr, [x29, #-0x70]
100e900d0:     	mov	w25, #0xb3              ; =179
100e900d4:     	ldr	x23, [sp, #0x68]
100e900d8:     	cbnz	x28, 0x100e8fd98 <_impl_backend$services$subscription_gate_manifest$$$function__15__build_alias_map+0x1c10>
100e900dc:     	b	0x100e8fdbc <_impl_backend$services$subscription_gate_manifest$$$function__15__build_alias_map+0x1c34>
100e900e0:     	ldr	q0, [x20, #0x60]
100e900e4:     	stur	q0, [x29, #-0x70]
100e900e8:     	ldr	x8, [x20, #0x70]
100e900ec:     	stur	x8, [x29, #-0x60]
100e900f0:     	stp	xzr, xzr, [x20, #0x68]
100e900f4:     	stur	xzr, [x20, #0x60]
100e900f8:     	mov	w25, #0xa5              ; =165
100e900fc:     	b	0x100e8fbec <_impl_backend$services$subscription_gate_manifest$$$function__15__build_alias_map+0x1a64>
100e90100:     	str	xzr, [x20, #0x90]
100e90104:     	mov	x0, x20
100e90108:     	bl	0x100e81f54 <_SET_CURRENT_EXCEPTION_TYPE0>
100e9010c:     	ldr	x8, [x20, #0x60]
100e90110:     	stur	x8, [x29, #-0x70]
100e90114:     	ldur	q0, [x20, #0x68]
100e90118:     	stur	q0, [x29, #-0x68]
100e9011c:     	stp	xzr, xzr, [x20, #0x60]
100e90120:     	stur	xzr, [x20, #0x70]
100e90124:     	mov	w25, #0xb3              ; =179
100e90128:     	b	0x100e8fd70 <_impl_backend$services$subscription_gate_manifest$$$function__15__build_alias_map+0x1be8>

0000000100e90374 <_impl_backend$services$subscription_gate_manifest$$$function__16__build_prefix_rules>:
100e90374:     	sub	sp, sp, #0x120
100e90378:     	stp	x28, x27, [sp, #0xc0]
100e9037c:     	stp	x26, x25, [sp, #0xd0]
100e90380:     	stp	x24, x23, [sp, #0xe0]
100e90384:     	stp	x22, x21, [sp, #0xf0]
100e90388:     	stp	x20, x19, [sp, #0x100]
100e9038c:     	stp	x29, x30, [sp, #0x110]
100e90390:     	add	x29, sp, #0x110
100e90394:     	mov	x19, x0
100e90398:     	stp	xzr, xzr, [x29, #-0x70]
100e9039c:     	stur	xzr, [x29, #-0x60]
100e903a0:     	mov	x1, #0x0                ; =0
100e903a4:     	bl	0x102411438 <_MAKE_LIST_EMPTY>
100e903a8:     	mov	x26, x0
100e903ac:     	adrp	x27, 0x102625000 <__MergedGlobals.107+0x618>
100e903b0:     	ldr	x22, [x27, #0x438]
100e903b4:     	cbz	x22, 0x100e903f4 <_impl_backend$services$subscription_gate_manifest$$$function__16__build_prefix_rules+0x80>
100e903b8:     	ldr	x8, [x22]
100e903bc:     	cmp	x8, #0x2
100e903c0:     	b.lt	0x100e903d0 <_impl_backend$services$subscription_gate_manifest$$$function__16__build_prefix_rules+0x5c>
100e903c4:     	sub	x8, x8, #0x1
100e903c8:     	str	x8, [x22]
100e903cc:     	b	0x100e903f4 <_impl_backend$services$subscription_gate_manifest$$$function__16__build_prefix_rules+0x80>
100e903d0:     	ldr	x9, [x22, #0x10]
100e903d4:     	cbz	x9, 0x100e9041c <_impl_backend$services$subscription_gate_manifest$$$function__16__build_prefix_rules+0xa8>
100e903d8:     	subs	x8, x8, #0x1
100e903dc:     	str	x8, [x22]
100e903e0:     	b.ne	0x100e903f4 <_impl_backend$services$subscription_gate_manifest$$$function__16__build_prefix_rules+0x80>
100e903e4:     	ldr	x8, [x22, #0x8]
100e903e8:     	ldr	x8, [x8, #0x30]
100e903ec:     	mov	x0, x22
100e903f0:     	blr	x8
100e903f4:     	adrp	x20, 0x102625000 <__MergedGlobals.107+0x618>
100e903f8:     	add	x20, x20, #0x2e0
100e903fc:     	ldr	x1, [x20]
100e90400:     	adrp	x8, 0x1025d1000 <_global_constants+0x88>
100e90404:     	ldr	x2, [x8, #0xe20]
100e90408:     	mov	x0, x19
100e9040c:     	mov	w3, #0x28               ; =40
100e90410:     	bl	0x102407d40 <_MAKE_FUNCTION_FRAME>
100e90414:     	mov	x22, x0
100e90418:     	str	x0, [x20, #0x158]
100e9041c:     	ldr	x9, [x19, #0x38]
100e90420:     	add	x10, x22, #0x58
100e90424:     	ldr	x8, [x9, #0x8]
100e90428:     	str	x8, [x22, #0x88]
100e9042c:     	str	x10, [x9, #0x8]
100e90430:     	cbz	x8, 0x100e9047c <_impl_backend$services$subscription_gate_manifest$$$function__16__build_prefix_rules+0x108>
100e90434:     	ldrb	w9, [x8, #0x45]
100e90438:     	cmp	w9, #0x1
100e9043c:     	b.eq	0x100e9045c <_impl_backend$services$subscription_gate_manifest$$$function__16__build_prefix_rules+0xe8>
100e90440:     	ldr	x9, [x8, #0x38]
100e90444:     	ldr	x10, [x8, #0x20]
100e90448:     	ldrsw	x11, [x10, #0xa8]
100e9044c:     	add	x10, x10, x11, lsl #1
100e90450:     	add	x10, x10, #0xb8
100e90454:     	cmp	x9, x10
100e90458:     	b.lo	0x100e9047c <_impl_backend$services$subscription_gate_manifest$$$function__16__build_prefix_rules+0x108>
100e9045c:     	ldr	x9, [x22, #0x80]
100e90460:     	cbz	x9, 0x100e9047c <_impl_backend$services$subscription_gate_manifest$$$function__16__build_prefix_rules+0x108>
100e90464:     	ldr	x8, [x8, #0x28]
100e90468:     	str	x8, [x9, #0x10]
100e9046c:     	cbz	x8, 0x100e9047c <_impl_backend$services$subscription_gate_manifest$$$function__16__build_prefix_rules+0x108>
100e90470:     	ldr	x9, [x8]
100e90474:     	add	x9, x9, #0x1
100e90478:     	str	x9, [x8]
100e9047c:     	str	wzr, [x22, #0x40]
100e90480:     	ldr	x8, [x22]
100e90484:     	add	x8, x8, #0x1
100e90488:     	str	x8, [x22]
100e9048c:     	bl	0x100e886bc <_module_var_accessor_backend$services$subscription_gate_manifest$SUBSCRIPTION_GATE_MANIFESTS>
100e90490:     	cbz	x0, 0x100e91570 <_impl_backend$services$subscription_gate_manifest$$$function__16__build_prefix_rules+0x11fc>
100e90494:     	bl	0x1024c43b8 <_MAKE_ITERATOR>
100e90498:     	cbz	x0, 0x100e90e88 <_impl_backend$services$subscription_gate_manifest$$$function__16__build_prefix_rules+0xb14>
100e9049c:     	mov	x23, x0
100e904a0:     	str	xzr, [sp, #0x38]
100e904a4:     	mov	x28, #0x0               ; =0
100e904a8:     	mov	x24, #0x0               ; =0
100e904ac:     	mov	x21, #0x0               ; =0
100e904b0:     	ldr	x8, [x23, #0x8]
100e904b4:     	ldr	x8, [x8, #0xe0]
100e904b8:     	cbz	x8, 0x100e914fc <_impl_backend$services$subscription_gate_manifest$$$function__16__build_prefix_rules+0x1188>
100e904bc:     	mov	x25, x24
100e904c0:     	mov	x20, x21
100e904c4:     	mov	x0, x23
100e904c8:     	blr	x8
100e904cc:     	cbz	x0, 0x100e91170 <_impl_backend$services$subscription_gate_manifest$$$function__16__build_prefix_rules+0xdfc>
100e904d0:     	mov	x21, x0
100e904d4:     	cbz	x20, 0x100e90528 <_impl_backend$services$subscription_gate_manifest$$$function__16__build_prefix_rules+0x1b4>
100e904d8:     	ldr	x8, [x20]
100e904dc:     	subs	x8, x8, #0x1
100e904e0:     	str	x8, [x20]
100e904e4:     	b.ne	0x100e904f8 <_impl_backend$services$subscription_gate_manifest$$$function__16__build_prefix_rules+0x184>
100e904e8:     	ldr	x8, [x20, #0x8]
100e904ec:     	ldr	x8, [x8, #0x30]
100e904f0:     	mov	x0, x20
100e904f4:     	blr	x8
100e904f8:     	ldr	x8, [x21]
100e904fc:     	add	x8, x8, #0x1
100e90500:     	str	x8, [x21]
100e90504:     	ldr	x8, [x20]
100e90508:     	subs	x8, x8, #0x1
100e9050c:     	str	x8, [x20]
100e90510:     	b.ne	0x100e90534 <_impl_backend$services$subscription_gate_manifest$$$function__16__build_prefix_rules+0x1c0>
100e90514:     	ldr	x8, [x20, #0x8]
100e90518:     	ldr	x8, [x8, #0x30]
100e9051c:     	mov	x0, x20
100e90520:     	blr	x8
100e90524:     	b	0x100e90534 <_impl_backend$services$subscription_gate_manifest$$$function__16__build_prefix_rules+0x1c0>
100e90528:     	ldr	x8, [x21]
100e9052c:     	add	x8, x8, #0x1
100e90530:     	str	x8, [x21]
100e90534:     	adrp	x8, 0x1025d0000 <_Nuitka_Loader_Type+0x30>
100e90538:     	add	x8, x8, #0xf78
100e9053c:     	ldr	x2, [x8, #0x160]
100e90540:     	mov	x0, x19
100e90544:     	mov	x1, x21
100e90548:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
100e9054c:     	cbz	x0, 0x100e90dfc <_impl_backend$services$subscription_gate_manifest$$$function__16__build_prefix_rules+0xa88>
100e90550:     	mov	x24, x0
100e90554:     	mov	w8, #0xbd               ; =189
100e90558:     	str	w8, [x22, #0x28]
100e9055c:     	adrp	x8, 0x102625000 <__MergedGlobals.107+0x618>
100e90560:     	ldr	x2, [x8, #0x528]
100e90564:     	mov	x0, x19
100e90568:     	mov	x1, x24
100e9056c:     	bl	0x10257083c <_CALL_FUNCTION_WITH_POS_ARGS1>
100e90570:     	mov	x20, x0
100e90574:     	ldr	x8, [x24]
100e90578:     	subs	x8, x8, #0x1
100e9057c:     	str	x8, [x24]
100e90580:     	b.ne	0x100e90594 <_impl_backend$services$subscription_gate_manifest$$$function__16__build_prefix_rules+0x220>
100e90584:     	ldr	x8, [x24, #0x8]
100e90588:     	ldr	x8, [x8, #0x30]
100e9058c:     	mov	x0, x24
100e90590:     	blr	x8
100e90594:     	cbz	x20, 0x100e90dfc <_impl_backend$services$subscription_gate_manifest$$$function__16__build_prefix_rules+0xa88>
100e90598:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100e9059c:     	ldr	x8, [x8, #0x3a0]
100e905a0:     	cmp	x20, x8
100e905a4:     	b.eq	0x100e905f0 <_impl_backend$services$subscription_gate_manifest$$$function__16__build_prefix_rules+0x27c>
100e905a8:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100e905ac:     	ldr	x8, [x8, #0x380]
100e905b0:     	cmp	x20, x8
100e905b4:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100e905b8:     	ldr	x8, [x8, #0x388]
100e905bc:     	ccmp	x20, x8, #0x4, ne
100e905c0:     	b.eq	0x100e90640 <_impl_backend$services$subscription_gate_manifest$$$function__16__build_prefix_rules+0x2cc>
100e905c4:     	ldr	x8, [x20, #0x8]
100e905c8:     	ldr	x9, [x8, #0x60]
100e905cc:     	cbz	x9, 0x100e905f8 <_impl_backend$services$subscription_gate_manifest$$$function__16__build_prefix_rules+0x284>
100e905d0:     	ldr	x9, [x9, #0x48]
100e905d4:     	cbz	x9, 0x100e905f8 <_impl_backend$services$subscription_gate_manifest$$$function__16__build_prefix_rules+0x284>
100e905d8:     	mov	x0, x20
100e905dc:     	blr	x9
100e905e0:     	sxtw	x0, w0
100e905e4:     	cmp	x0, #0x0
100e905e8:     	b.gt	0x100e90678 <_impl_backend$services$subscription_gate_manifest$$$function__16__build_prefix_rules+0x304>
100e905ec:     	b	0x100e9063c <_impl_backend$services$subscription_gate_manifest$$$function__16__build_prefix_rules+0x2c8>
100e905f0:     	mov	x20, x8
100e905f4:     	b	0x100e90678 <_impl_backend$services$subscription_gate_manifest$$$function__16__build_prefix_rules+0x304>
100e905f8:     	ldr	x9, [x8, #0x70]
100e905fc:     	cbz	x9, 0x100e9061c <_impl_backend$services$subscription_gate_manifest$$$function__16__build_prefix_rules+0x2a8>
100e90600:     	ldr	x9, [x9]
100e90604:     	cbz	x9, 0x100e9061c <_impl_backend$services$subscription_gate_manifest$$$function__16__build_prefix_rules+0x2a8>
100e90608:     	mov	x0, x20
100e9060c:     	blr	x9
100e90610:     	cmp	x0, #0x0
100e90614:     	b.gt	0x100e90678 <_impl_backend$services$subscription_gate_manifest$$$function__16__build_prefix_rules+0x304>
100e90618:     	b	0x100e9063c <_impl_backend$services$subscription_gate_manifest$$$function__16__build_prefix_rules+0x2c8>
100e9061c:     	ldr	x8, [x8, #0x68]
100e90620:     	cbz	x8, 0x100e90678 <_impl_backend$services$subscription_gate_manifest$$$function__16__build_prefix_rules+0x304>
100e90624:     	ldr	x8, [x8]
100e90628:     	cbz	x8, 0x100e90678 <_impl_backend$services$subscription_gate_manifest$$$function__16__build_prefix_rules+0x304>
100e9062c:     	mov	x0, x20
100e90630:     	blr	x8
100e90634:     	cmp	x0, #0x0
100e90638:     	b.gt	0x100e90678 <_impl_backend$services$subscription_gate_manifest$$$function__16__build_prefix_rules+0x304>
100e9063c:     	cbnz	x0, 0x100e914c0 <_impl_backend$services$subscription_gate_manifest$$$function__16__build_prefix_rules+0x114c>
100e90640:     	ldr	x8, [x20]
100e90644:     	subs	x8, x8, #0x1
100e90648:     	str	x8, [x20]
100e9064c:     	b.ne	0x100e90660 <_impl_backend$services$subscription_gate_manifest$$$function__16__build_prefix_rules+0x2ec>
100e90650:     	ldr	x8, [x20, #0x8]
100e90654:     	ldr	x8, [x8, #0x30]
100e90658:     	mov	x0, x20
100e9065c:     	blr	x8
100e90660:     	adrp	x8, 0x1025d0000 <_Nuitka_Loader_Type+0x30>
100e90664:     	add	x8, x8, #0xf78
100e90668:     	ldr	x20, [x8, #0x48]
100e9066c:     	ldr	x8, [x20]
100e90670:     	add	x8, x8, #0x1
100e90674:     	str	x8, [x20]
100e90678:     	mov	x0, x20
100e9067c:     	bl	0x10256f3f4 <_BUILTIN_UNICODE1>
100e90680:     	mov	x24, x0
100e90684:     	ldr	x8, [x20]
100e90688:     	subs	x8, x8, #0x1
100e9068c:     	str	x8, [x20]
100e90690:     	b.ne	0x100e906a4 <_impl_backend$services$subscription_gate_manifest$$$function__16__build_prefix_rules+0x330>
100e90694:     	ldr	x8, [x20, #0x8]
100e90698:     	ldr	x8, [x8, #0x30]
100e9069c:     	mov	x0, x20
100e906a0:     	blr	x8
100e906a4:     	cbz	x24, 0x100e90dfc <_impl_backend$services$subscription_gate_manifest$$$function__16__build_prefix_rules+0xa88>
100e906a8:     	adrp	x8, 0x102625000 <__MergedGlobals.107+0x618>
100e906ac:     	ldr	x2, [x8, #0x460]
100e906b0:     	mov	x0, x19
100e906b4:     	mov	x1, x24
100e906b8:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
100e906bc:     	mov	x20, x0
100e906c0:     	ldr	x8, [x24]
100e906c4:     	subs	x8, x8, #0x1
100e906c8:     	str	x8, [x24]
100e906cc:     	b.ne	0x100e906e0 <_impl_backend$services$subscription_gate_manifest$$$function__16__build_prefix_rules+0x36c>
100e906d0:     	ldr	x8, [x24, #0x8]
100e906d4:     	ldr	x8, [x8, #0x30]
100e906d8:     	mov	x0, x24
100e906dc:     	blr	x8
100e906e0:     	cbz	x20, 0x100e90dfc <_impl_backend$services$subscription_gate_manifest$$$function__16__build_prefix_rules+0xa88>
100e906e4:     	mov	w8, #0xbd               ; =189
100e906e8:     	str	w8, [x22, #0x28]
100e906ec:     	mov	x0, x19
100e906f0:     	mov	x1, x20
100e906f4:     	bl	0x102569fa0 <_CALL_FUNCTION_NO_ARGS>
100e906f8:     	mov	x24, x0
100e906fc:     	ldr	x8, [x20]
100e90700:     	subs	x8, x8, #0x1
100e90704:     	str	x8, [x20]
100e90708:     	b.ne	0x100e9071c <_impl_backend$services$subscription_gate_manifest$$$function__16__build_prefix_rules+0x3a8>
100e9070c:     	ldr	x8, [x20, #0x8]
100e90710:     	ldr	x8, [x8, #0x30]
100e90714:     	mov	x0, x20
100e90718:     	blr	x8
100e9071c:     	cbz	x24, 0x100e90dfc <_impl_backend$services$subscription_gate_manifest$$$function__16__build_prefix_rules+0xa88>
100e90720:     	cbz	x25, 0x100e90744 <_impl_backend$services$subscription_gate_manifest$$$function__16__build_prefix_rules+0x3d0>
100e90724:     	ldr	x8, [x25]
100e90728:     	subs	x8, x8, #0x1
100e9072c:     	str	x8, [x25]
100e90730:     	b.ne	0x100e90744 <_impl_backend$services$subscription_gate_manifest$$$function__16__build_prefix_rules+0x3d0>
100e90734:     	ldr	x8, [x25, #0x8]
100e90738:     	ldr	x8, [x8, #0x30]
100e9073c:     	mov	x0, x25
100e90740:     	blr	x8
100e90744:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100e90748:     	ldr	x8, [x8, #0x3a0]
100e9074c:     	cmp	x24, x8
100e90750:     	b.eq	0x100e907dc <_impl_backend$services$subscription_gate_manifest$$$function__16__build_prefix_rules+0x468>
100e90754:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100e90758:     	ldr	x8, [x8, #0x380]
100e9075c:     	cmp	x24, x8
100e90760:     	b.eq	0x100e904b0 <_impl_backend$services$subscription_gate_manifest$$$function__16__build_prefix_rules+0x13c>
100e90764:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100e90768:     	ldr	x8, [x8, #0x388]
100e9076c:     	cmp	x24, x8
100e90770:     	b.eq	0x100e904b0 <_impl_backend$services$subscription_gate_manifest$$$function__16__build_prefix_rules+0x13c>
100e90774:     	ldr	x8, [x24, #0x8]
100e90778:     	ldr	x9, [x8, #0x60]
100e9077c:     	cbz	x9, 0x100e90798 <_impl_backend$services$subscription_gate_manifest$$$function__16__build_prefix_rules+0x424>
100e90780:     	ldr	x9, [x9, #0x48]
100e90784:     	cbz	x9, 0x100e90798 <_impl_backend$services$subscription_gate_manifest$$$function__16__build_prefix_rules+0x424>
100e90788:     	mov	x0, x24
100e9078c:     	blr	x9
100e90790:     	sxtw	x0, w0
100e90794:     	b	0x100e907cc <_impl_backend$services$subscription_gate_manifest$$$function__16__build_prefix_rules+0x458>
100e90798:     	ldr	x9, [x8, #0x70]
100e9079c:     	cbz	x9, 0x100e907b4 <_impl_backend$services$subscription_gate_manifest$$$function__16__build_prefix_rules+0x440>
100e907a0:     	ldr	x9, [x9]
100e907a4:     	cbz	x9, 0x100e907b4 <_impl_backend$services$subscription_gate_manifest$$$function__16__build_prefix_rules+0x440>
100e907a8:     	mov	x0, x24
100e907ac:     	blr	x9
100e907b0:     	b	0x100e907cc <_impl_backend$services$subscription_gate_manifest$$$function__16__build_prefix_rules+0x458>
100e907b4:     	ldr	x8, [x8, #0x68]
100e907b8:     	cbz	x8, 0x100e907dc <_impl_backend$services$subscription_gate_manifest$$$function__16__build_prefix_rules+0x468>
100e907bc:     	ldr	x8, [x8]
100e907c0:     	cbz	x8, 0x100e907dc <_impl_backend$services$subscription_gate_manifest$$$function__16__build_prefix_rules+0x468>
100e907c4:     	mov	x0, x24
100e907c8:     	blr	x8
100e907cc:     	cmp	x0, #0x0
100e907d0:     	b.gt	0x100e907dc <_impl_backend$services$subscription_gate_manifest$$$function__16__build_prefix_rules+0x468>
100e907d4:     	cbz	x0, 0x100e904b0 <_impl_backend$services$subscription_gate_manifest$$$function__16__build_prefix_rules+0x13c>
100e907d8:     	b	0x100e91310 <_impl_backend$services$subscription_gate_manifest$$$function__16__build_prefix_rules+0xf9c>
100e907dc:     	adrp	x8, 0x1025d0000 <_Nuitka_Loader_Type+0x30>
100e907e0:     	add	x8, x8, #0xf78
100e907e4:     	ldr	x2, [x8, #0x160]
100e907e8:     	mov	x0, x19
100e907ec:     	mov	x1, x21
100e907f0:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
100e907f4:     	cbz	x0, 0x100e913c8 <_impl_backend$services$subscription_gate_manifest$$$function__16__build_prefix_rules+0x1054>
100e907f8:     	mov	x25, x0
100e907fc:     	mov	w8, #0xc0               ; =192
100e90800:     	str	w8, [x22, #0x28]
100e90804:     	adrp	x8, 0x102625000 <__MergedGlobals.107+0x618>
100e90808:     	ldr	x2, [x8, #0x5d8]
100e9080c:     	mov	x0, x19
100e90810:     	mov	x1, x25
100e90814:     	bl	0x10257083c <_CALL_FUNCTION_WITH_POS_ARGS1>
100e90818:     	mov	x20, x0
100e9081c:     	ldr	x8, [x25]
100e90820:     	subs	x8, x8, #0x1
100e90824:     	str	x8, [x25]
100e90828:     	b.ne	0x100e9083c <_impl_backend$services$subscription_gate_manifest$$$function__16__build_prefix_rules+0x4c8>
100e9082c:     	ldr	x8, [x25, #0x8]
100e90830:     	ldr	x8, [x8, #0x30]
100e90834:     	mov	x0, x25
100e90838:     	blr	x8
100e9083c:     	cbz	x20, 0x100e913c8 <_impl_backend$services$subscription_gate_manifest$$$function__16__build_prefix_rules+0x1054>
100e90840:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100e90844:     	ldr	x8, [x8, #0x3a0]
100e90848:     	cmp	x20, x8
100e9084c:     	b.eq	0x100e90d14 <_impl_backend$services$subscription_gate_manifest$$$function__16__build_prefix_rules+0x9a0>
100e90850:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100e90854:     	ldr	x8, [x8, #0x380]
100e90858:     	cmp	x20, x8
100e9085c:     	b.eq	0x100e908d4 <_impl_backend$services$subscription_gate_manifest$$$function__16__build_prefix_rules+0x560>
100e90860:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100e90864:     	ldr	x8, [x8, #0x388]
100e90868:     	cmp	x20, x8
100e9086c:     	b.eq	0x100e908d4 <_impl_backend$services$subscription_gate_manifest$$$function__16__build_prefix_rules+0x560>
100e90870:     	ldr	x8, [x20, #0x8]
100e90874:     	ldr	x9, [x8, #0x60]
100e90878:     	cbz	x9, 0x100e90894 <_impl_backend$services$subscription_gate_manifest$$$function__16__build_prefix_rules+0x520>
100e9087c:     	ldr	x9, [x9, #0x48]
100e90880:     	cbz	x9, 0x100e90894 <_impl_backend$services$subscription_gate_manifest$$$function__16__build_prefix_rules+0x520>
100e90884:     	mov	x0, x20
100e90888:     	blr	x9
100e9088c:     	sxtw	x0, w0
100e90890:     	b	0x100e908c8 <_impl_backend$services$subscription_gate_manifest$$$function__16__build_prefix_rules+0x554>
100e90894:     	ldr	x9, [x8, #0x70]
100e90898:     	cbz	x9, 0x100e908b0 <_impl_backend$services$subscription_gate_manifest$$$function__16__build_prefix_rules+0x53c>
100e9089c:     	ldr	x9, [x9]
100e908a0:     	cbz	x9, 0x100e908b0 <_impl_backend$services$subscription_gate_manifest$$$function__16__build_prefix_rules+0x53c>
100e908a4:     	mov	x0, x20
100e908a8:     	blr	x9
100e908ac:     	b	0x100e908c8 <_impl_backend$services$subscription_gate_manifest$$$function__16__build_prefix_rules+0x554>
100e908b0:     	ldr	x8, [x8, #0x68]
100e908b4:     	cbz	x8, 0x100e908e4 <_impl_backend$services$subscription_gate_manifest$$$function__16__build_prefix_rules+0x570>
100e908b8:     	ldr	x8, [x8]
100e908bc:     	cbz	x8, 0x100e908e4 <_impl_backend$services$subscription_gate_manifest$$$function__16__build_prefix_rules+0x570>
100e908c0:     	mov	x0, x20
100e908c4:     	blr	x8
100e908c8:     	cmp	x0, #0x0
100e908cc:     	b.gt	0x100e908e4 <_impl_backend$services$subscription_gate_manifest$$$function__16__build_prefix_rules+0x570>
100e908d0:     	cbnz	x0, 0x100e912d4 <_impl_backend$services$subscription_gate_manifest$$$function__16__build_prefix_rules+0xf60>
100e908d4:     	add	x1, sp, #0x80
100e908d8:     	mov	x0, x20
100e908dc:     	bl	0x1024c4bf0 <_impl_backend$services$subscription_gate_manifest$$$function__16__build_prefix_rules.cold.1>
100e908e0:     	ldr	x20, [sp, #0x80]
100e908e4:     	mov	x0, x20
100e908e8:     	bl	0x1024c43b8 <_MAKE_ITERATOR>
100e908ec:     	mov	x25, x0
100e908f0:     	ldr	x8, [x20]
100e908f4:     	subs	x8, x8, #0x1
100e908f8:     	str	x8, [x20]
100e908fc:     	b.ne	0x100e90910 <_impl_backend$services$subscription_gate_manifest$$$function__16__build_prefix_rules+0x59c>
100e90900:     	ldr	x8, [x20, #0x8]
100e90904:     	ldr	x8, [x8, #0x30]
100e90908:     	mov	x0, x20
100e9090c:     	blr	x8
100e90910:     	cbz	x25, 0x100e913c8 <_impl_backend$services$subscription_gate_manifest$$$function__16__build_prefix_rules+0x1054>
100e90914:     	stp	x26, x25, [sp, #0x28]
100e90918:     	mov	x26, #0x0               ; =0
100e9091c:     	b	0x100e90934 <_impl_backend$services$subscription_gate_manifest$$$function__16__build_prefix_rules+0x5c0>
100e90920:     	ldr	x1, [x19, #0x90]
100e90924:     	mov	x26, x27
100e90928:     	str	x25, [sp, #0x38]
100e9092c:     	mov	x28, x27
100e90930:     	cbnz	x1, 0x100e915c0 <_impl_backend$services$subscription_gate_manifest$$$function__16__build_prefix_rules+0x124c>
100e90934:     	ldr	x20, [sp, #0x30]
100e90938:     	ldr	x8, [x20, #0x8]
100e9093c:     	ldr	x8, [x8, #0xe0]
100e90940:     	cbz	x8, 0x100e90d1c <_impl_backend$services$subscription_gate_manifest$$$function__16__build_prefix_rules+0x9a8>
100e90944:     	mov	x0, x20
100e90948:     	blr	x8
100e9094c:     	cbz	x0, 0x100e90d2c <_impl_backend$services$subscription_gate_manifest$$$function__16__build_prefix_rules+0x9b8>
100e90950:     	mov	x27, x0
100e90954:     	cbz	x26, 0x100e90968 <_impl_backend$services$subscription_gate_manifest$$$function__16__build_prefix_rules+0x5f4>
100e90958:     	ldr	x8, [x26]
100e9095c:     	subs	x8, x8, #0x1
100e90960:     	str	x8, [x26]
100e90964:     	b.eq	0x100e909e4 <_impl_backend$services$subscription_gate_manifest$$$function__16__build_prefix_rules+0x670>
100e90968:     	ldr	x8, [x27]
100e9096c:     	add	x8, x8, #0x1
100e90970:     	str	x8, [x27]
100e90974:     	cbz	x28, 0x100e90988 <_impl_backend$services$subscription_gate_manifest$$$function__16__build_prefix_rules+0x614>
100e90978:     	ldr	x8, [x28]
100e9097c:     	subs	x8, x8, #0x1
100e90980:     	str	x8, [x28]
100e90984:     	b.eq	0x100e90a08 <_impl_backend$services$subscription_gate_manifest$$$function__16__build_prefix_rules+0x694>
100e90988:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100e9098c:     	ldr	x8, [x8, #0x3a0]
100e90990:     	cmp	x27, x8
100e90994:     	b.eq	0x100e90a78 <_impl_backend$services$subscription_gate_manifest$$$function__16__build_prefix_rules+0x704>
100e90998:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100e9099c:     	ldr	x8, [x8, #0x380]
100e909a0:     	cmp	x27, x8
100e909a4:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100e909a8:     	ldr	x8, [x8, #0x388]
100e909ac:     	ccmp	x27, x8, #0x4, ne
100e909b0:     	b.eq	0x100e90a6c <_impl_backend$services$subscription_gate_manifest$$$function__16__build_prefix_rules+0x6f8>
100e909b4:     	ldr	x8, [x27, #0x8]
100e909b8:     	ldr	x9, [x8, #0x60]
100e909bc:     	cbz	x9, 0x100e90a2c <_impl_backend$services$subscription_gate_manifest$$$function__16__build_prefix_rules+0x6b8>
100e909c0:     	ldr	x9, [x9, #0x48]
100e909c4:     	cbz	x9, 0x100e90a2c <_impl_backend$services$subscription_gate_manifest$$$function__16__build_prefix_rules+0x6b8>
100e909c8:     	mov	x0, x27
100e909cc:     	blr	x9
100e909d0:     	sxtw	x0, w0
100e909d4:     	mov	x8, x27
100e909d8:     	cmp	x0, #0x0
100e909dc:     	b.gt	0x100e90a78 <_impl_backend$services$subscription_gate_manifest$$$function__16__build_prefix_rules+0x704>
100e909e0:     	b	0x100e90a68 <_impl_backend$services$subscription_gate_manifest$$$function__16__build_prefix_rules+0x6f4>
100e909e4:     	ldr	x8, [x26, #0x8]
100e909e8:     	ldr	x8, [x8, #0x30]
100e909ec:     	mov	x0, x26
100e909f0:     	blr	x8
100e909f4:     	ldr	x8, [x27]
100e909f8:     	add	x8, x8, #0x1
100e909fc:     	str	x8, [x27]
100e90a00:     	cbnz	x28, 0x100e90978 <_impl_backend$services$subscription_gate_manifest$$$function__16__build_prefix_rules+0x604>
100e90a04:     	b	0x100e90988 <_impl_backend$services$subscription_gate_manifest$$$function__16__build_prefix_rules+0x614>
100e90a08:     	ldr	x8, [x28, #0x8]
100e90a0c:     	ldr	x8, [x8, #0x30]
100e90a10:     	mov	x0, x28
100e90a14:     	blr	x8
100e90a18:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100e90a1c:     	ldr	x8, [x8, #0x3a0]
100e90a20:     	cmp	x27, x8
100e90a24:     	b.ne	0x100e90998 <_impl_backend$services$subscription_gate_manifest$$$function__16__build_prefix_rules+0x624>
100e90a28:     	b	0x100e90a78 <_impl_backend$services$subscription_gate_manifest$$$function__16__build_prefix_rules+0x704>
100e90a2c:     	ldr	x9, [x8, #0x70]
100e90a30:     	cbz	x9, 0x100e90a3c <_impl_backend$services$subscription_gate_manifest$$$function__16__build_prefix_rules+0x6c8>
100e90a34:     	ldr	x9, [x9]
100e90a38:     	cbnz	x9, 0x100e90a54 <_impl_backend$services$subscription_gate_manifest$$$function__16__build_prefix_rules+0x6e0>
100e90a3c:     	ldr	x9, [x8, #0x68]
100e90a40:     	mov	x8, x27
100e90a44:     	cbz	x9, 0x100e90a78 <_impl_backend$services$subscription_gate_manifest$$$function__16__build_prefix_rules+0x704>
100e90a48:     	ldr	x9, [x9]
100e90a4c:     	mov	x8, x27
100e90a50:     	cbz	x9, 0x100e90a78 <_impl_backend$services$subscription_gate_manifest$$$function__16__build_prefix_rules+0x704>
100e90a54:     	mov	x0, x27
100e90a58:     	blr	x9
100e90a5c:     	mov	x8, x27
100e90a60:     	cmp	x0, #0x0
100e90a64:     	b.gt	0x100e90a78 <_impl_backend$services$subscription_gate_manifest$$$function__16__build_prefix_rules+0x704>
100e90a68:     	cbnz	x0, 0x100e912b0 <_impl_backend$services$subscription_gate_manifest$$$function__16__build_prefix_rules+0xf3c>
100e90a6c:     	adrp	x8, 0x1025d0000 <_Nuitka_Loader_Type+0x30>
100e90a70:     	add	x8, x8, #0xf78
100e90a74:     	ldr	x8, [x8, #0x48]
100e90a78:     	mov	x0, x8
100e90a7c:     	bl	0x10256f3f4 <_BUILTIN_UNICODE1>
100e90a80:     	cbz	x0, 0x100e912b0 <_impl_backend$services$subscription_gate_manifest$$$function__16__build_prefix_rules+0xf3c>
100e90a84:     	mov	x25, x0
100e90a88:     	adrp	x8, 0x102625000 <__MergedGlobals.107+0x618>
100e90a8c:     	ldr	x2, [x8, #0x460]
100e90a90:     	mov	x0, x19
100e90a94:     	mov	x1, x25
100e90a98:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
100e90a9c:     	mov	x20, x0
100e90aa0:     	ldr	x8, [x25]
100e90aa4:     	subs	x8, x8, #0x1
100e90aa8:     	str	x8, [x25]
100e90aac:     	b.ne	0x100e90ac0 <_impl_backend$services$subscription_gate_manifest$$$function__16__build_prefix_rules+0x74c>
100e90ab0:     	ldr	x8, [x25, #0x8]
100e90ab4:     	ldr	x8, [x8, #0x30]
100e90ab8:     	mov	x0, x25
100e90abc:     	blr	x8
100e90ac0:     	cbz	x20, 0x100e912b0 <_impl_backend$services$subscription_gate_manifest$$$function__16__build_prefix_rules+0xf3c>
100e90ac4:     	mov	w8, #0xc1               ; =193
100e90ac8:     	str	w8, [x22, #0x28]
100e90acc:     	mov	x0, x19
100e90ad0:     	mov	x1, x20
100e90ad4:     	bl	0x102569fa0 <_CALL_FUNCTION_NO_ARGS>
100e90ad8:     	mov	x25, x0
100e90adc:     	ldr	x8, [x20]
100e90ae0:     	subs	x8, x8, #0x1
100e90ae4:     	str	x8, [x20]
100e90ae8:     	b.ne	0x100e90afc <_impl_backend$services$subscription_gate_manifest$$$function__16__build_prefix_rules+0x788>
100e90aec:     	ldr	x8, [x20, #0x8]
100e90af0:     	ldr	x8, [x8, #0x30]
100e90af4:     	mov	x0, x20
100e90af8:     	blr	x8
100e90afc:     	cbz	x25, 0x100e912b0 <_impl_backend$services$subscription_gate_manifest$$$function__16__build_prefix_rules+0xf3c>
100e90b00:     	ldr	x0, [sp, #0x38]
100e90b04:     	cbz	x0, 0x100e90b18 <_impl_backend$services$subscription_gate_manifest$$$function__16__build_prefix_rules+0x7a4>
100e90b08:     	ldr	x8, [x0]
100e90b0c:     	subs	x8, x8, #0x1
100e90b10:     	str	x8, [x0]
100e90b14:     	b.eq	0x100e90b74 <_impl_backend$services$subscription_gate_manifest$$$function__16__build_prefix_rules+0x800>
100e90b18:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100e90b1c:     	ldr	x8, [x8, #0x3a0]
100e90b20:     	cmp	x25, x8
100e90b24:     	b.eq	0x100e90bd8 <_impl_backend$services$subscription_gate_manifest$$$function__16__build_prefix_rules+0x864>
100e90b28:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100e90b2c:     	ldr	x8, [x8, #0x380]
100e90b30:     	cmp	x25, x8
100e90b34:     	b.eq	0x100e90cc8 <_impl_backend$services$subscription_gate_manifest$$$function__16__build_prefix_rules+0x954>
100e90b38:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100e90b3c:     	ldr	x8, [x8, #0x388]
100e90b40:     	cmp	x25, x8
100e90b44:     	b.eq	0x100e90cc8 <_impl_backend$services$subscription_gate_manifest$$$function__16__build_prefix_rules+0x954>
100e90b48:     	ldr	x8, [x25, #0x8]
100e90b4c:     	ldr	x9, [x8, #0x60]
100e90b50:     	cbz	x9, 0x100e90b94 <_impl_backend$services$subscription_gate_manifest$$$function__16__build_prefix_rules+0x820>
100e90b54:     	ldr	x9, [x9, #0x48]
100e90b58:     	cbz	x9, 0x100e90b94 <_impl_backend$services$subscription_gate_manifest$$$function__16__build_prefix_rules+0x820>
100e90b5c:     	mov	x0, x25
100e90b60:     	blr	x9
100e90b64:     	sxtw	x0, w0
100e90b68:     	cmp	x0, #0x0
100e90b6c:     	b.gt	0x100e90bd8 <_impl_backend$services$subscription_gate_manifest$$$function__16__build_prefix_rules+0x864>
100e90b70:     	b	0x100e90cc4 <_impl_backend$services$subscription_gate_manifest$$$function__16__build_prefix_rules+0x950>
100e90b74:     	ldr	x8, [x0, #0x8]
100e90b78:     	ldr	x8, [x8, #0x30]
100e90b7c:     	blr	x8
100e90b80:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100e90b84:     	ldr	x8, [x8, #0x3a0]
100e90b88:     	cmp	x25, x8
100e90b8c:     	b.ne	0x100e90b28 <_impl_backend$services$subscription_gate_manifest$$$function__16__build_prefix_rules+0x7b4>
100e90b90:     	b	0x100e90bd8 <_impl_backend$services$subscription_gate_manifest$$$function__16__build_prefix_rules+0x864>
100e90b94:     	ldr	x9, [x8, #0x70]
100e90b98:     	cbz	x9, 0x100e90bb8 <_impl_backend$services$subscription_gate_manifest$$$function__16__build_prefix_rules+0x844>
100e90b9c:     	ldr	x9, [x9]
100e90ba0:     	cbz	x9, 0x100e90bb8 <_impl_backend$services$subscription_gate_manifest$$$function__16__build_prefix_rules+0x844>
100e90ba4:     	mov	x0, x25
100e90ba8:     	blr	x9
100e90bac:     	cmp	x0, #0x0
100e90bb0:     	b.gt	0x100e90bd8 <_impl_backend$services$subscription_gate_manifest$$$function__16__build_prefix_rules+0x864>
100e90bb4:     	b	0x100e90cc4 <_impl_backend$services$subscription_gate_manifest$$$function__16__build_prefix_rules+0x950>
100e90bb8:     	ldr	x8, [x8, #0x68]
100e90bbc:     	cbz	x8, 0x100e90bd8 <_impl_backend$services$subscription_gate_manifest$$$function__16__build_prefix_rules+0x864>
100e90bc0:     	ldr	x8, [x8]
100e90bc4:     	cbz	x8, 0x100e90bd8 <_impl_backend$services$subscription_gate_manifest$$$function__16__build_prefix_rules+0x864>
100e90bc8:     	mov	x0, x25
100e90bcc:     	blr	x8
100e90bd0:     	cmp	x0, #0x0
100e90bd4:     	b.le	0x100e90cc4 <_impl_backend$services$subscription_gate_manifest$$$function__16__build_prefix_rules+0x950>
100e90bd8:     	ldr	x1, [sp, #0x28]
100e90bdc:     	cbz	x1, 0x100e913ec <_impl_backend$services$subscription_gate_manifest$$$function__16__build_prefix_rules+0x1078>
100e90be0:     	adrp	x8, 0x102625000 <__MergedGlobals.107+0x618>
100e90be4:     	ldr	x2, [x8, #0x698]
100e90be8:     	mov	x0, x19
100e90bec:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
100e90bf0:     	cbz	x0, 0x100e91388 <_impl_backend$services$subscription_gate_manifest$$$function__16__build_prefix_rules+0x1014>
100e90bf4:     	mov	x28, x0
100e90bf8:     	mov	x0, x19
100e90bfc:     	mov	w1, #0x2                ; =2
100e90c00:     	bl	0x102416350 <_MAKE_TUPLE_EMPTY>
100e90c04:     	mov	x26, x0
100e90c08:     	ldr	x8, [x25]
100e90c0c:     	add	x8, x8, #0x1
100e90c10:     	str	x8, [x25]
100e90c14:     	str	x25, [x0, #0x18]
100e90c18:     	ldr	x8, [x24]
100e90c1c:     	add	x8, x8, #0x1
100e90c20:     	str	x8, [x24]
100e90c24:     	str	x24, [x0, #0x20]
100e90c28:     	mov	w8, #0xc3               ; =195
100e90c2c:     	str	w8, [x22, #0x28]
100e90c30:     	mov	x0, x19
100e90c34:     	mov	x1, x28
100e90c38:     	mov	x2, x26
100e90c3c:     	bl	0x10256a528 <_CALL_FUNCTION_WITH_SINGLE_ARG>
100e90c40:     	mov	x20, x0
100e90c44:     	ldr	x8, [x28]
100e90c48:     	subs	x8, x8, #0x1
100e90c4c:     	str	x8, [x28]
100e90c50:     	b.eq	0x100e90c6c <_impl_backend$services$subscription_gate_manifest$$$function__16__build_prefix_rules+0x8f8>
100e90c54:     	ldr	x8, [x26]
100e90c58:     	subs	x8, x8, #0x1
100e90c5c:     	str	x8, [x26]
100e90c60:     	b.eq	0x100e90c8c <_impl_backend$services$subscription_gate_manifest$$$function__16__build_prefix_rules+0x918>
100e90c64:     	cbnz	x20, 0x100e90ca0 <_impl_backend$services$subscription_gate_manifest$$$function__16__build_prefix_rules+0x92c>
100e90c68:     	b	0x100e91388 <_impl_backend$services$subscription_gate_manifest$$$function__16__build_prefix_rules+0x1014>
100e90c6c:     	ldr	x8, [x28, #0x8]
100e90c70:     	ldr	x8, [x8, #0x30]
100e90c74:     	mov	x0, x28
100e90c78:     	blr	x8
100e90c7c:     	ldr	x8, [x26]
100e90c80:     	subs	x8, x8, #0x1
100e90c84:     	str	x8, [x26]
100e90c88:     	b.ne	0x100e90c64 <_impl_backend$services$subscription_gate_manifest$$$function__16__build_prefix_rules+0x8f0>
100e90c8c:     	ldr	x8, [x26, #0x8]
100e90c90:     	ldr	x8, [x8, #0x30]
100e90c94:     	mov	x0, x26
100e90c98:     	blr	x8
100e90c9c:     	cbz	x20, 0x100e91388 <_impl_backend$services$subscription_gate_manifest$$$function__16__build_prefix_rules+0x1014>
100e90ca0:     	ldr	x8, [x20]
100e90ca4:     	subs	x8, x8, #0x1
100e90ca8:     	str	x8, [x20]
100e90cac:     	b.ne	0x100e90cc8 <_impl_backend$services$subscription_gate_manifest$$$function__16__build_prefix_rules+0x954>
100e90cb0:     	ldr	x8, [x20, #0x8]
100e90cb4:     	ldr	x8, [x8, #0x30]
100e90cb8:     	mov	x0, x20
100e90cbc:     	blr	x8
100e90cc0:     	b	0x100e90cc8 <_impl_backend$services$subscription_gate_manifest$$$function__16__build_prefix_rules+0x954>
100e90cc4:     	cbnz	x0, 0x100e9153c <_impl_backend$services$subscription_gate_manifest$$$function__16__build_prefix_rules+0x11c8>
100e90cc8:     	ldr	x20, [x19, #0x10]
100e90ccc:     	ldr	x8, [x20, #0x28]
100e90cd0:     	add	x8, x8, #0x160
100e90cd4:     	ldar	w8, [x8]
100e90cd8:     	cbnz	w8, 0x100e90ce8 <_impl_backend$services$subscription_gate_manifest$$$function__16__build_prefix_rules+0x974>
100e90cdc:     	add	x8, x20, #0x78
100e90ce0:     	ldar	w8, [x8]
100e90ce4:     	cbz	w8, 0x100e90cf8 <_impl_backend$services$subscription_gate_manifest$$$function__16__build_prefix_rules+0x984>
100e90ce8:     	bl	0x102592f7c <dyld_stub_binder+0x102592f7c>
100e90cec:     	tbz	w0, #0x1f, 0x100e90cf8 <_impl_backend$services$subscription_gate_manifest$$$function__16__build_prefix_rules+0x984>
100e90cf0:     	ldur	x8, [x19, #0x60]
100e90cf4:     	cbnz	x8, 0x100e915d0 <_impl_backend$services$subscription_gate_manifest$$$function__16__build_prefix_rules+0x125c>
100e90cf8:     	add	x8, x20, #0x68
100e90cfc:     	ldar	w8, [x8]
100e90d00:     	cbz	w8, 0x100e90920 <_impl_backend$services$subscription_gate_manifest$$$function__16__build_prefix_rules+0x5ac>
100e90d04:     	bl	0x1025929b8 <dyld_stub_binder+0x1025929b8>
100e90d08:     	mov	x0, x19
100e90d0c:     	bl	0x102592994 <dyld_stub_binder+0x102592994>
100e90d10:     	b	0x100e90920 <_impl_backend$services$subscription_gate_manifest$$$function__16__build_prefix_rules+0x5ac>
100e90d14:     	mov	x20, x8
100e90d18:     	b	0x100e908e4 <_impl_backend$services$subscription_gate_manifest$$$function__16__build_prefix_rules+0x570>
100e90d1c:     	adrp	x0, 0x102599000 <dyld_stub_binder+0x102599000>
100e90d20:     	add	x0, x0, #0x9c7
100e90d24:     	mov	x1, x20
100e90d28:     	bl	0x102406f00 <_SET_CURRENT_EXCEPTION_TYPE_COMPLAINT>
100e90d2c:     	mov	x0, x19
100e90d30:     	bl	0x100e81c90 <_CHECK_AND_CLEAR_STOP_ITERATION_OCCURRED>
100e90d34:     	tbz	w0, #0x0, 0x100e91598 <_impl_backend$services$subscription_gate_manifest$$$function__16__build_prefix_rules+0x1224>
100e90d38:     	cbz	x26, 0x100e90d5c <_impl_backend$services$subscription_gate_manifest$$$function__16__build_prefix_rules+0x9e8>
100e90d3c:     	ldr	x8, [x26]
100e90d40:     	subs	x8, x8, #0x1
100e90d44:     	str	x8, [x26]
100e90d48:     	b.ne	0x100e90d5c <_impl_backend$services$subscription_gate_manifest$$$function__16__build_prefix_rules+0x9e8>
100e90d4c:     	ldr	x8, [x26, #0x8]
100e90d50:     	ldr	x8, [x8, #0x30]
100e90d54:     	mov	x0, x26
100e90d58:     	blr	x8
100e90d5c:     	ldr	x8, [x20]
100e90d60:     	subs	x8, x8, #0x1
100e90d64:     	str	x8, [x20]
100e90d68:     	ldr	x26, [sp, #0x28]
100e90d6c:     	adrp	x27, 0x102625000 <__MergedGlobals.107+0x618>
100e90d70:     	b.ne	0x100e90d84 <_impl_backend$services$subscription_gate_manifest$$$function__16__build_prefix_rules+0xa10>
100e90d74:     	ldr	x8, [x20, #0x8]
100e90d78:     	ldr	x8, [x8, #0x30]
100e90d7c:     	mov	x0, x20
100e90d80:     	blr	x8
100e90d84:     	ldr	x20, [x19, #0x10]
100e90d88:     	ldr	x8, [x20, #0x28]
100e90d8c:     	add	x8, x8, #0x160
100e90d90:     	ldar	w8, [x8]
100e90d94:     	cbnz	w8, 0x100e90da4 <_impl_backend$services$subscription_gate_manifest$$$function__16__build_prefix_rules+0xa30>
100e90d98:     	add	x8, x20, #0x78
100e90d9c:     	ldar	w8, [x8]
100e90da0:     	cbz	w8, 0x100e90db4 <_impl_backend$services$subscription_gate_manifest$$$function__16__build_prefix_rules+0xa40>
100e90da4:     	bl	0x102592f7c <dyld_stub_binder+0x102592f7c>
100e90da8:     	tbz	w0, #0x1f, 0x100e90db4 <_impl_backend$services$subscription_gate_manifest$$$function__16__build_prefix_rules+0xa40>
100e90dac:     	ldur	x8, [x19, #0x60]
100e90db0:     	cbnz	x8, 0x100e90de4 <_impl_backend$services$subscription_gate_manifest$$$function__16__build_prefix_rules+0xa70>
100e90db4:     	add	x8, x20, #0x68
100e90db8:     	ldar	w8, [x8]
100e90dbc:     	cbz	w8, 0x100e90dcc <_impl_backend$services$subscription_gate_manifest$$$function__16__build_prefix_rules+0xa58>
100e90dc0:     	bl	0x1025929b8 <dyld_stub_binder+0x1025929b8>
100e90dc4:     	mov	x0, x19
100e90dc8:     	bl	0x102592994 <dyld_stub_binder+0x102592994>
100e90dcc:     	ldr	x1, [x19, #0x90]
100e90dd0:     	cbz	x1, 0x100e904b0 <_impl_backend$services$subscription_gate_manifest$$$function__16__build_prefix_rules+0x13c>
100e90dd4:     	str	xzr, [x19, #0x90]
100e90dd8:     	mov	x0, x19
100e90ddc:     	bl	0x100e81f54 <_SET_CURRENT_EXCEPTION_TYPE0>
100e90de0:     	ldr	x8, [x19, #0x60]
100e90de4:     	stur	x8, [x29, #-0x70]
100e90de8:     	ldur	q0, [x19, #0x68]
100e90dec:     	stur	q0, [x29, #-0x68]
100e90df0:     	stp	xzr, xzr, [x19, #0x60]
100e90df4:     	stur	xzr, [x19, #0x70]
100e90df8:     	b	0x100e91530 <_impl_backend$services$subscription_gate_manifest$$$function__16__build_prefix_rules+0x11bc>
100e90dfc:     	ldr	q0, [x19, #0x60]
100e90e00:     	stur	q0, [x29, #-0x70]
100e90e04:     	ldr	x8, [x19, #0x70]
100e90e08:     	stur	x8, [x29, #-0x60]
100e90e0c:     	stp	xzr, xzr, [x19, #0x68]
100e90e10:     	stur	xzr, [x19, #0x60]
100e90e14:     	mov	w20, #0xbd              ; =189
100e90e18:     	ldur	q0, [x29, #-0x70]
100e90e1c:     	str	q0, [sp, #0x60]
100e90e20:     	ldur	x8, [x29, #-0x60]
100e90e24:     	str	x8, [sp, #0x70]
100e90e28:     	stp	xzr, xzr, [x29, #-0x68]
100e90e2c:     	stur	xzr, [x29, #-0x70]
100e90e30:     	mov	x24, x25
100e90e34:     	ldr	x8, [x21]
100e90e38:     	subs	x8, x8, #0x1
100e90e3c:     	str	x8, [x21]
100e90e40:     	b.ne	0x100e90e54 <_impl_backend$services$subscription_gate_manifest$$$function__16__build_prefix_rules+0xae0>
100e90e44:     	ldr	x8, [x21, #0x8]
100e90e48:     	ldr	x8, [x8, #0x30]
100e90e4c:     	mov	x0, x21
100e90e50:     	blr	x8
100e90e54:     	ldr	x8, [x23]
100e90e58:     	subs	x8, x8, #0x1
100e90e5c:     	str	x8, [x23]
100e90e60:     	b.ne	0x100e90e74 <_impl_backend$services$subscription_gate_manifest$$$function__16__build_prefix_rules+0xb00>
100e90e64:     	ldr	x8, [x23, #0x8]
100e90e68:     	ldr	x8, [x8, #0x30]
100e90e6c:     	mov	x0, x23
100e90e70:     	blr	x8
100e90e74:     	ldr	q0, [sp, #0x60]
100e90e78:     	stur	q0, [x29, #-0x70]
100e90e7c:     	ldr	x8, [sp, #0x70]
100e90e80:     	stur	x8, [x29, #-0x60]
100e90e84:     	b	0x100e90eb4 <_impl_backend$services$subscription_gate_manifest$$$function__16__build_prefix_rules+0xb40>
100e90e88:     	str	xzr, [sp, #0x38]
100e90e8c:     	mov	x28, #0x0               ; =0
100e90e90:     	mov	x24, #0x0               ; =0
100e90e94:     	mov	x21, #0x0               ; =0
100e90e98:     	ldr	q0, [x19, #0x60]
100e90e9c:     	stur	q0, [x29, #-0x70]
100e90ea0:     	ldr	x8, [x19, #0x70]
100e90ea4:     	stur	x8, [x29, #-0x60]
100e90ea8:     	stp	xzr, xzr, [x19, #0x68]
100e90eac:     	str	xzr, [x19, #0x60]
100e90eb0:     	mov	w20, #0xbc              ; =188
100e90eb4:     	ldur	x23, [x29, #-0x60]
100e90eb8:     	cbz	x23, 0x100e90ef0 <_impl_backend$services$subscription_gate_manifest$$$function__16__build_prefix_rules+0xb7c>
100e90ebc:     	ldr	x8, [x23, #0x18]
100e90ec0:     	cmp	x8, x22
100e90ec4:     	b.eq	0x100e90f30 <_impl_backend$services$subscription_gate_manifest$$$function__16__build_prefix_rules+0xbbc>
100e90ec8:     	mov	x0, x22
100e90ecc:     	mov	x1, x20
100e90ed0:     	bl	0x102443930 <_MAKE_TRACEBACK>
100e90ed4:     	str	x23, [x0, #0x10]
100e90ed8:     	ldr	x8, [x23]
100e90edc:     	add	x8, x8, #0x1
100e90ee0:     	str	x8, [x23]
100e90ee4:     	ldur	x8, [x29, #-0x60]
100e90ee8:     	cbnz	x8, 0x100e90f04 <_impl_backend$services$subscription_gate_manifest$$$function__16__build_prefix_rules+0xb90>
100e90eec:     	b	0x100e90f2c <_impl_backend$services$subscription_gate_manifest$$$function__16__build_prefix_rules+0xbb8>
100e90ef0:     	mov	x0, x22
100e90ef4:     	mov	x1, x20
100e90ef8:     	bl	0x102443930 <_MAKE_TRACEBACK>
100e90efc:     	ldur	x8, [x29, #-0x60]
100e90f00:     	cbz	x8, 0x100e90f2c <_impl_backend$services$subscription_gate_manifest$$$function__16__build_prefix_rules+0xbb8>
100e90f04:     	ldr	x9, [x8]
100e90f08:     	subs	x9, x9, #0x1
100e90f0c:     	str	x9, [x8]
100e90f10:     	b.ne	0x100e90f2c <_impl_backend$services$subscription_gate_manifest$$$function__16__build_prefix_rules+0xbb8>
100e90f14:     	ldr	x9, [x8, #0x8]
100e90f18:     	ldr	x9, [x9, #0x30]
100e90f1c:     	mov	x20, x0
100e90f20:     	mov	x0, x8
100e90f24:     	blr	x9
100e90f28:     	mov	x0, x20
100e90f2c:     	stur	x0, [x29, #-0x60]
100e90f30:     	ldr	x23, [sp, #0x38]
100e90f34:     	stp	x28, x23, [sp, #0x18]
100e90f38:     	stp	x21, x24, [sp, #0x8]
100e90f3c:     	str	x26, [sp]
100e90f40:     	adrp	x1, 0x102599000 <dyld_stub_binder+0x102599000>
100e90f44:     	add	x1, x1, #0xbcc
100e90f48:     	mov	x0, x22
100e90f4c:     	bl	0x102408294 <_Nuitka_Frame_AttachLocals>
100e90f50:     	ldr	x0, [x27, #0x438]
100e90f54:     	cmp	x22, x0
100e90f58:     	b.ne	0x100e90f7c <_impl_backend$services$subscription_gate_manifest$$$function__16__build_prefix_rules+0xc08>
100e90f5c:     	ldr	x8, [x0]
100e90f60:     	subs	x8, x8, #0x1
100e90f64:     	str	x8, [x0]
100e90f68:     	b.ne	0x100e90f78 <_impl_backend$services$subscription_gate_manifest$$$function__16__build_prefix_rules+0xc04>
100e90f6c:     	ldr	x8, [x0, #0x8]
100e90f70:     	ldr	x8, [x8, #0x30]
100e90f74:     	blr	x8
100e90f78:     	str	xzr, [x27, #0x438]
100e90f7c:     	ldr	x8, [x19, #0x38]
100e90f80:     	ldr	x9, [x8, #0x8]
100e90f84:     	ldp	x20, x9, [x9, #0x28]
100e90f88:     	str	x9, [x8, #0x8]
100e90f8c:     	mov	w8, #-0x1               ; =-1
100e90f90:     	str	w8, [x20, #0x40]
100e90f94:     	ldr	x0, [x20, #0x10]
100e90f98:     	cbz	x0, 0x100e90fb0 <_impl_backend$services$subscription_gate_manifest$$$function__16__build_prefix_rules+0xc3c>
100e90f9c:     	str	xzr, [x20, #0x10]
100e90fa0:     	ldr	x8, [x0]
100e90fa4:     	subs	x8, x8, #0x1
100e90fa8:     	str	x8, [x0]
100e90fac:     	b.eq	0x100e91150 <_impl_backend$services$subscription_gate_manifest$$$function__16__build_prefix_rules+0xddc>
100e90fb0:     	ldr	x8, [x20]
100e90fb4:     	subs	x8, x8, #0x1
100e90fb8:     	str	x8, [x20]
100e90fbc:     	b.ne	0x100e90fd0 <_impl_backend$services$subscription_gate_manifest$$$function__16__build_prefix_rules+0xc5c>
100e90fc0:     	ldr	x8, [x20, #0x8]
100e90fc4:     	ldr	x8, [x8, #0x30]
100e90fc8:     	mov	x0, x20
100e90fcc:     	blr	x8
100e90fd0:     	str	xzr, [x20, #0x88]
100e90fd4:     	ldur	q0, [x29, #-0x70]
100e90fd8:     	str	q0, [sp, #0x40]
100e90fdc:     	ldur	x8, [x29, #-0x60]
100e90fe0:     	str	x8, [sp, #0x50]
100e90fe4:     	stp	xzr, xzr, [x29, #-0x70]
100e90fe8:     	stur	xzr, [x29, #-0x60]
100e90fec:     	cbz	x26, 0x100e91010 <_impl_backend$services$subscription_gate_manifest$$$function__16__build_prefix_rules+0xc9c>
100e90ff0:     	ldr	x8, [x26]
100e90ff4:     	subs	x8, x8, #0x1
100e90ff8:     	str	x8, [x26]
100e90ffc:     	b.ne	0x100e91010 <_impl_backend$services$subscription_gate_manifest$$$function__16__build_prefix_rules+0xc9c>
100e91000:     	ldr	x8, [x26, #0x8]
100e91004:     	ldr	x8, [x8, #0x30]
100e91008:     	mov	x0, x26
100e9100c:     	blr	x8
100e91010:     	cbz	x21, 0x100e91034 <_impl_backend$services$subscription_gate_manifest$$$function__16__build_prefix_rules+0xcc0>
100e91014:     	ldr	x8, [x21]
100e91018:     	subs	x8, x8, #0x1
100e9101c:     	str	x8, [x21]
100e91020:     	b.ne	0x100e91034 <_impl_backend$services$subscription_gate_manifest$$$function__16__build_prefix_rules+0xcc0>
100e91024:     	ldr	x8, [x21, #0x8]
100e91028:     	ldr	x8, [x8, #0x30]
100e9102c:     	mov	x0, x21
100e91030:     	blr	x8
100e91034:     	cbz	x24, 0x100e91058 <_impl_backend$services$subscription_gate_manifest$$$function__16__build_prefix_rules+0xce4>
100e91038:     	ldr	x8, [x24]
100e9103c:     	subs	x8, x8, #0x1
100e91040:     	str	x8, [x24]
100e91044:     	b.ne	0x100e91058 <_impl_backend$services$subscription_gate_manifest$$$function__16__build_prefix_rules+0xce4>
100e91048:     	ldr	x8, [x24, #0x8]
100e9104c:     	ldr	x8, [x8, #0x30]
100e91050:     	mov	x0, x24
100e91054:     	blr	x8
100e91058:     	cbz	x28, 0x100e9107c <_impl_backend$services$subscription_gate_manifest$$$function__16__build_prefix_rules+0xd08>
100e9105c:     	ldr	x8, [x28]
100e91060:     	subs	x8, x8, #0x1
100e91064:     	str	x8, [x28]
100e91068:     	b.ne	0x100e9107c <_impl_backend$services$subscription_gate_manifest$$$function__16__build_prefix_rules+0xd08>
100e9106c:     	ldr	x8, [x28, #0x8]
100e91070:     	ldr	x8, [x8, #0x30]
100e91074:     	mov	x0, x28
100e91078:     	blr	x8
100e9107c:     	cbz	x23, 0x100e910a0 <_impl_backend$services$subscription_gate_manifest$$$function__16__build_prefix_rules+0xd2c>
100e91080:     	ldr	x8, [x23]
100e91084:     	subs	x8, x8, #0x1
100e91088:     	str	x8, [x23]
100e9108c:     	b.ne	0x100e910a0 <_impl_backend$services$subscription_gate_manifest$$$function__16__build_prefix_rules+0xd2c>
100e91090:     	ldr	x8, [x23, #0x8]
100e91094:     	ldr	x8, [x8, #0x30]
100e91098:     	mov	x0, x23
100e9109c:     	blr	x8
100e910a0:     	ldr	q0, [sp, #0x40]
100e910a4:     	stur	q0, [x29, #-0x70]
100e910a8:     	ldr	x8, [sp, #0x50]
100e910ac:     	stur	x8, [x29, #-0x60]
100e910b0:     	ldp	x0, x21, [x19, #0x60]
100e910b4:     	ldr	x20, [x19, #0x70]
100e910b8:     	ldur	q0, [x29, #-0x70]
100e910bc:     	str	q0, [x19, #0x60]
100e910c0:     	str	x8, [x19, #0x70]
100e910c4:     	cbz	x0, 0x100e910e4 <_impl_backend$services$subscription_gate_manifest$$$function__16__build_prefix_rules+0xd70>
100e910c8:     	ldr	x8, [x0]
100e910cc:     	subs	x8, x8, #0x1
100e910d0:     	str	x8, [x0]
100e910d4:     	b.ne	0x100e910e4 <_impl_backend$services$subscription_gate_manifest$$$function__16__build_prefix_rules+0xd70>
100e910d8:     	ldr	x8, [x0, #0x8]
100e910dc:     	ldr	x8, [x8, #0x30]
100e910e0:     	blr	x8
100e910e4:     	cbz	x21, 0x100e91108 <_impl_backend$services$subscription_gate_manifest$$$function__16__build_prefix_rules+0xd94>
100e910e8:     	ldr	x8, [x21]
100e910ec:     	subs	x8, x8, #0x1
100e910f0:     	str	x8, [x21]
100e910f4:     	b.ne	0x100e91108 <_impl_backend$services$subscription_gate_manifest$$$function__16__build_prefix_rules+0xd94>
100e910f8:     	ldr	x8, [x21, #0x8]
100e910fc:     	ldr	x8, [x8, #0x30]
100e91100:     	mov	x0, x21
100e91104:     	blr	x8
100e91108:     	cbz	x20, 0x100e9112c <_impl_backend$services$subscription_gate_manifest$$$function__16__build_prefix_rules+0xdb8>
100e9110c:     	ldr	x8, [x20]
100e91110:     	subs	x8, x8, #0x1
100e91114:     	str	x8, [x20]
100e91118:     	b.ne	0x100e9112c <_impl_backend$services$subscription_gate_manifest$$$function__16__build_prefix_rules+0xdb8>
100e9111c:     	ldr	x8, [x20, #0x8]
100e91120:     	ldr	x8, [x8, #0x30]
100e91124:     	mov	x0, x20
100e91128:     	blr	x8
100e9112c:     	mov	x0, #0x0                ; =0
100e91130:     	ldp	x29, x30, [sp, #0x110]
100e91134:     	ldp	x20, x19, [sp, #0x100]
100e91138:     	ldp	x22, x21, [sp, #0xf0]
100e9113c:     	ldp	x24, x23, [sp, #0xe0]
100e91140:     	ldp	x26, x25, [sp, #0xd0]
100e91144:     	ldp	x28, x27, [sp, #0xc0]
100e91148:     	add	sp, sp, #0x120
100e9114c:     	ret
100e91150:     	ldr	x8, [x0, #0x8]
100e91154:     	ldr	x8, [x8, #0x30]
100e91158:     	blr	x8
100e9115c:     	ldr	x8, [x20]
100e91160:     	subs	x8, x8, #0x1
100e91164:     	str	x8, [x20]
100e91168:     	b.ne	0x100e90fd0 <_impl_backend$services$subscription_gate_manifest$$$function__16__build_prefix_rules+0xc5c>
100e9116c:     	b	0x100e90fc0 <_impl_backend$services$subscription_gate_manifest$$$function__16__build_prefix_rules+0xc4c>
100e91170:     	mov	x24, x25
100e91174:     	mov	x21, x20
100e91178:     	mov	x0, x19
100e9117c:     	bl	0x100e81c90 <_CHECK_AND_CLEAR_STOP_ITERATION_OCCURRED>
100e91180:     	tbz	w0, #0x0, 0x100e91518 <_impl_backend$services$subscription_gate_manifest$$$function__16__build_prefix_rules+0x11a4>
100e91184:     	cbz	x21, 0x100e911a8 <_impl_backend$services$subscription_gate_manifest$$$function__16__build_prefix_rules+0xe34>
100e91188:     	ldr	x8, [x21]
100e9118c:     	subs	x8, x8, #0x1
100e91190:     	str	x8, [x21]
100e91194:     	b.ne	0x100e911a8 <_impl_backend$services$subscription_gate_manifest$$$function__16__build_prefix_rules+0xe34>
100e91198:     	ldr	x8, [x21, #0x8]
100e9119c:     	ldr	x8, [x8, #0x30]
100e911a0:     	mov	x0, x21
100e911a4:     	blr	x8
100e911a8:     	ldr	x8, [x23]
100e911ac:     	subs	x8, x8, #0x1
100e911b0:     	str	x8, [x23]
100e911b4:     	b.ne	0x100e911c8 <_impl_backend$services$subscription_gate_manifest$$$function__16__build_prefix_rules+0xe54>
100e911b8:     	ldr	x8, [x23, #0x8]
100e911bc:     	ldr	x8, [x8, #0x30]
100e911c0:     	mov	x0, x23
100e911c4:     	blr	x8
100e911c8:     	cbz	x26, 0x100e91330 <_impl_backend$services$subscription_gate_manifest$$$function__16__build_prefix_rules+0xfbc>
100e911cc:     	mov	x0, x26
100e911d0:     	bl	0x102592d84 <dyld_stub_binder+0x102592d84>
100e911d4:     	cbz	x0, 0x100e913a8 <_impl_backend$services$subscription_gate_manifest$$$function__16__build_prefix_rules+0x1034>
100e911d8:     	mov	x20, x0
100e911dc:     	ldr	x0, [x19, #0x38]
100e911e0:     	bl	0x100e80718 <_popFrameStack>
100e911e4:     	ldr	x8, [x26]
100e911e8:     	subs	x8, x8, #0x1
100e911ec:     	str	x8, [x26]
100e911f0:     	b.ne	0x100e91204 <_impl_backend$services$subscription_gate_manifest$$$function__16__build_prefix_rules+0xe90>
100e911f4:     	ldr	x8, [x26, #0x8]
100e911f8:     	ldr	x8, [x8, #0x30]
100e911fc:     	mov	x0, x26
100e91200:     	blr	x8
100e91204:     	mov	x0, x20
100e91208:     	ldr	x19, [sp, #0x38]
100e9120c:     	cbz	x21, 0x100e91234 <_impl_backend$services$subscription_gate_manifest$$$function__16__build_prefix_rules+0xec0>
100e91210:     	ldr	x8, [x21]
100e91214:     	subs	x8, x8, #0x1
100e91218:     	str	x8, [x21]
100e9121c:     	b.ne	0x100e91234 <_impl_backend$services$subscription_gate_manifest$$$function__16__build_prefix_rules+0xec0>
100e91220:     	ldr	x8, [x21, #0x8]
100e91224:     	ldr	x8, [x8, #0x30]
100e91228:     	mov	x0, x21
100e9122c:     	blr	x8
100e91230:     	mov	x0, x20
100e91234:     	cbz	x24, 0x100e9125c <_impl_backend$services$subscription_gate_manifest$$$function__16__build_prefix_rules+0xee8>
100e91238:     	ldr	x8, [x24]
100e9123c:     	subs	x8, x8, #0x1
100e91240:     	str	x8, [x24]
100e91244:     	b.ne	0x100e9125c <_impl_backend$services$subscription_gate_manifest$$$function__16__build_prefix_rules+0xee8>
100e91248:     	ldr	x8, [x24, #0x8]
100e9124c:     	ldr	x8, [x8, #0x30]
100e91250:     	mov	x0, x24
100e91254:     	blr	x8
100e91258:     	mov	x0, x20
100e9125c:     	cbz	x28, 0x100e91284 <_impl_backend$services$subscription_gate_manifest$$$function__16__build_prefix_rules+0xf10>
100e91260:     	ldr	x8, [x28]
100e91264:     	subs	x8, x8, #0x1
100e91268:     	str	x8, [x28]
100e9126c:     	b.ne	0x100e91284 <_impl_backend$services$subscription_gate_manifest$$$function__16__build_prefix_rules+0xf10>
100e91270:     	ldr	x8, [x28, #0x8]
100e91274:     	ldr	x8, [x8, #0x30]
100e91278:     	mov	x0, x28
100e9127c:     	blr	x8
100e91280:     	mov	x0, x20
100e91284:     	cbz	x19, 0x100e91130 <_impl_backend$services$subscription_gate_manifest$$$function__16__build_prefix_rules+0xdbc>
100e91288:     	ldr	x8, [x19]
100e9128c:     	subs	x8, x8, #0x1
100e91290:     	str	x8, [x19]
100e91294:     	b.ne	0x100e91130 <_impl_backend$services$subscription_gate_manifest$$$function__16__build_prefix_rules+0xdbc>
100e91298:     	ldr	x8, [x19, #0x8]
100e9129c:     	ldr	x8, [x8, #0x30]
100e912a0:     	mov	x0, x19
100e912a4:     	blr	x8
100e912a8:     	mov	x0, x20
100e912ac:     	b	0x100e91130 <_impl_backend$services$subscription_gate_manifest$$$function__16__build_prefix_rules+0xdbc>
100e912b0:     	ldr	q0, [x19, #0x60]
100e912b4:     	stur	q0, [x29, #-0x70]
100e912b8:     	ldr	x8, [x19, #0x70]
100e912bc:     	stur	x8, [x29, #-0x60]
100e912c0:     	stp	xzr, xzr, [x19, #0x68]
100e912c4:     	stur	xzr, [x19, #0x60]
100e912c8:     	mov	w20, #0xc1              ; =193
100e912cc:     	ldr	x25, [sp, #0x38]
100e912d0:     	b	0x100e915e8 <_impl_backend$services$subscription_gate_manifest$$$function__16__build_prefix_rules+0x1274>
100e912d4:     	ldr	q0, [x19, #0x60]
100e912d8:     	stur	q0, [x29, #-0x70]
100e912dc:     	ldr	x8, [x19, #0x70]
100e912e0:     	stur	x8, [x29, #-0x60]
100e912e4:     	stp	xzr, xzr, [x19, #0x68]
100e912e8:     	stur	xzr, [x19, #0x60]
100e912ec:     	ldr	x8, [x20]
100e912f0:     	subs	x8, x8, #0x1
100e912f4:     	str	x8, [x20]
100e912f8:     	b.ne	0x100e913e0 <_impl_backend$services$subscription_gate_manifest$$$function__16__build_prefix_rules+0x106c>
100e912fc:     	ldr	x8, [x20, #0x8]
100e91300:     	ldr	x8, [x8, #0x30]
100e91304:     	mov	x0, x20
100e91308:     	blr	x8
100e9130c:     	b	0x100e913e0 <_impl_backend$services$subscription_gate_manifest$$$function__16__build_prefix_rules+0x106c>
100e91310:     	ldr	q0, [x19, #0x60]
100e91314:     	stur	q0, [x29, #-0x70]
100e91318:     	ldr	x8, [x19, #0x70]
100e9131c:     	stur	x8, [x29, #-0x60]
100e91320:     	stp	xzr, xzr, [x19, #0x68]
100e91324:     	stur	xzr, [x19, #0x60]
100e91328:     	mov	w20, #0xbe              ; =190
100e9132c:     	b	0x100e913e4 <_impl_backend$services$subscription_gate_manifest$$$function__16__build_prefix_rules+0x1070>
100e91330:     	adrp	x8, 0x102625000 <__MergedGlobals.107+0x618>
100e91334:     	ldr	x2, [x8, #0x690]
100e91338:     	sub	x1, x29, #0x70
100e9133c:     	mov	x0, x19
100e91340:     	bl	0x10240f32c <_FORMAT_UNBOUND_LOCAL_ERROR>
100e91344:     	ldur	x8, [x29, #-0x70]
100e91348:     	adrp	x9, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100e9134c:     	ldr	x9, [x9, #0x388]
100e91350:     	cmp	x8, x9
100e91354:     	b.eq	0x100e91374 <_impl_backend$services$subscription_gate_manifest$$$function__16__build_prefix_rules+0x1000>
100e91358:     	cbz	x8, 0x100e91374 <_impl_backend$services$subscription_gate_manifest$$$function__16__build_prefix_rules+0x1000>
100e9135c:     	sub	x8, x29, #0x70
100e91360:     	sub	x1, x29, #0x70
100e91364:     	orr	x2, x8, #0x8
100e91368:     	add	x3, x8, #0x10
100e9136c:     	mov	x0, x19
100e91370:     	bl	0x10240f500 <_Nuitka_Err_NormalizeException>
100e91374:     	ldur	x1, [x29, #-0x68]
100e91378:     	ldr	x0, [x19, #0x140]
100e9137c:     	bl	0x100e81da8 <_CHAIN_EXCEPTION>
100e91380:     	mov	w20, #0xc4              ; =196
100e91384:     	b	0x100e90eb4 <_impl_backend$services$subscription_gate_manifest$$$function__16__build_prefix_rules+0xb40>
100e91388:     	ldr	q0, [x19, #0x60]
100e9138c:     	stur	q0, [x29, #-0x70]
100e91390:     	ldr	x8, [x19, #0x70]
100e91394:     	stur	x8, [x29, #-0x60]
100e91398:     	stp	xzr, xzr, [x19, #0x68]
100e9139c:     	stur	xzr, [x19, #0x60]
100e913a0:     	mov	w20, #0xc3              ; =195
100e913a4:     	b	0x100e915e8 <_impl_backend$services$subscription_gate_manifest$$$function__16__build_prefix_rules+0x1274>
100e913a8:     	ldr	q0, [x19, #0x60]
100e913ac:     	stur	q0, [x29, #-0x70]
100e913b0:     	ldr	x8, [x19, #0x70]
100e913b4:     	stur	x8, [x29, #-0x60]
100e913b8:     	stp	xzr, xzr, [x19, #0x68]
100e913bc:     	stur	xzr, [x19, #0x60]
100e913c0:     	mov	w20, #0xc4              ; =196
100e913c4:     	b	0x100e90eb4 <_impl_backend$services$subscription_gate_manifest$$$function__16__build_prefix_rules+0xb40>
100e913c8:     	ldr	q0, [x19, #0x60]
100e913cc:     	stur	q0, [x29, #-0x70]
100e913d0:     	ldr	x8, [x19, #0x70]
100e913d4:     	stur	x8, [x29, #-0x60]
100e913d8:     	stp	xzr, xzr, [x19, #0x68]
100e913dc:     	stur	xzr, [x19, #0x60]
100e913e0:     	mov	w20, #0xc0              ; =192
100e913e4:     	mov	x25, x24
100e913e8:     	b	0x100e90e18 <_impl_backend$services$subscription_gate_manifest$$$function__16__build_prefix_rules+0xaa4>
100e913ec:     	adrp	x8, 0x102625000 <__MergedGlobals.107+0x618>
100e913f0:     	ldr	x2, [x8, #0x690]
100e913f4:     	sub	x1, x29, #0x70
100e913f8:     	mov	x0, x19
100e913fc:     	bl	0x10240f32c <_FORMAT_UNBOUND_LOCAL_ERROR>
100e91400:     	ldur	x8, [x29, #-0x70]
100e91404:     	adrp	x9, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100e91408:     	ldr	x9, [x9, #0x388]
100e9140c:     	cmp	x8, x9
100e91410:     	b.eq	0x100e91430 <_impl_backend$services$subscription_gate_manifest$$$function__16__build_prefix_rules+0x10bc>
100e91414:     	cbz	x8, 0x100e91430 <_impl_backend$services$subscription_gate_manifest$$$function__16__build_prefix_rules+0x10bc>
100e91418:     	sub	x8, x29, #0x70
100e9141c:     	sub	x1, x29, #0x70
100e91420:     	orr	x2, x8, #0x8
100e91424:     	add	x3, x8, #0x10
100e91428:     	mov	x0, x19
100e9142c:     	bl	0x10240f500 <_Nuitka_Err_NormalizeException>
100e91430:     	ldur	x26, [x29, #-0x68]
100e91434:     	ldr	x28, [x19, #0x140]
100e91438:     	mov	w20, #0xc3              ; =195
100e9143c:     	cmp	x28, x26
100e91440:     	b.eq	0x100e915e8 <_impl_backend$services$subscription_gate_manifest$$$function__16__build_prefix_rules+0x1274>
100e91444:     	cbz	x28, 0x100e915e8 <_impl_backend$services$subscription_gate_manifest$$$function__16__build_prefix_rules+0x1274>
100e91448:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100e9144c:     	ldr	x8, [x8, #0x388]
100e91450:     	cmp	x28, x8
100e91454:     	b.eq	0x100e915e8 <_impl_backend$services$subscription_gate_manifest$$$function__16__build_prefix_rules+0x1274>
100e91458:     	mov	x0, x28
100e9145c:     	mov	x8, x0
100e91460:     	ldr	x0, [x0, #0x30]
100e91464:     	cbz	x0, 0x100e91490 <_impl_backend$services$subscription_gate_manifest$$$function__16__build_prefix_rules+0x111c>
100e91468:     	cmp	x0, x26
100e9146c:     	b.ne	0x100e9145c <_impl_backend$services$subscription_gate_manifest$$$function__16__build_prefix_rules+0x10e8>
100e91470:     	str	xzr, [x8, #0x30]
100e91474:     	ldr	x8, [x0]
100e91478:     	subs	x8, x8, #0x1
100e9147c:     	str	x8, [x0]
100e91480:     	b.ne	0x100e91490 <_impl_backend$services$subscription_gate_manifest$$$function__16__build_prefix_rules+0x111c>
100e91484:     	ldr	x8, [x0, #0x8]
100e91488:     	ldr	x8, [x8, #0x30]
100e9148c:     	blr	x8
100e91490:     	ldr	x8, [x28]
100e91494:     	add	x8, x8, #0x1
100e91498:     	str	x8, [x28]
100e9149c:     	ldr	x0, [x26, #0x30]
100e914a0:     	str	x28, [x26, #0x30]
100e914a4:     	cbz	x0, 0x100e914b8 <_impl_backend$services$subscription_gate_manifest$$$function__16__build_prefix_rules+0x1144>
100e914a8:     	ldr	x8, [x0]
100e914ac:     	subs	x8, x8, #0x1
100e914b0:     	str	x8, [x0]
100e914b4:     	b.eq	0x100e9155c <_impl_backend$services$subscription_gate_manifest$$$function__16__build_prefix_rules+0x11e8>
100e914b8:     	mov	w20, #0xc3              ; =195
100e914bc:     	b	0x100e915e8 <_impl_backend$services$subscription_gate_manifest$$$function__16__build_prefix_rules+0x1274>
100e914c0:     	ldr	q0, [x19, #0x60]
100e914c4:     	stur	q0, [x29, #-0x70]
100e914c8:     	ldr	x8, [x19, #0x70]
100e914cc:     	stur	x8, [x29, #-0x60]
100e914d0:     	stp	xzr, xzr, [x19, #0x68]
100e914d4:     	stur	xzr, [x19, #0x60]
100e914d8:     	ldr	x8, [x20]
100e914dc:     	subs	x8, x8, #0x1
100e914e0:     	str	x8, [x20]
100e914e4:     	b.ne	0x100e90e14 <_impl_backend$services$subscription_gate_manifest$$$function__16__build_prefix_rules+0xaa0>
100e914e8:     	ldr	x8, [x20, #0x8]
100e914ec:     	ldr	x8, [x8, #0x30]
100e914f0:     	mov	x0, x20
100e914f4:     	blr	x8
100e914f8:     	b	0x100e90e14 <_impl_backend$services$subscription_gate_manifest$$$function__16__build_prefix_rules+0xaa0>
100e914fc:     	adrp	x0, 0x102599000 <dyld_stub_binder+0x102599000>
100e91500:     	add	x0, x0, #0x9c7
100e91504:     	mov	x1, x23
100e91508:     	bl	0x102406f00 <_SET_CURRENT_EXCEPTION_TYPE_COMPLAINT>
100e9150c:     	mov	x0, x19
100e91510:     	bl	0x100e81c90 <_CHECK_AND_CLEAR_STOP_ITERATION_OCCURRED>
100e91514:     	tbnz	w0, #0x0, 0x100e91184 <_impl_backend$services$subscription_gate_manifest$$$function__16__build_prefix_rules+0xe10>
100e91518:     	ldr	q0, [x19, #0x60]
100e9151c:     	stur	q0, [x29, #-0x70]
100e91520:     	ldr	x8, [x19, #0x70]
100e91524:     	stur	x8, [x29, #-0x60]
100e91528:     	stp	xzr, xzr, [x19, #0x68]
100e9152c:     	stur	xzr, [x19, #0x60]
100e91530:     	mov	w20, #0xbc              ; =188
100e91534:     	ldr	x25, [sp, #0x38]
100e91538:     	b	0x100e91660 <_impl_backend$services$subscription_gate_manifest$$$function__16__build_prefix_rules+0x12ec>
100e9153c:     	ldr	q0, [x19, #0x60]
100e91540:     	stur	q0, [x29, #-0x70]
100e91544:     	ldr	x8, [x19, #0x70]
100e91548:     	stur	x8, [x29, #-0x60]
100e9154c:     	stp	xzr, xzr, [x19, #0x68]
100e91550:     	stur	xzr, [x19, #0x60]
100e91554:     	mov	w20, #0xc2              ; =194
100e91558:     	b	0x100e915e8 <_impl_backend$services$subscription_gate_manifest$$$function__16__build_prefix_rules+0x1274>
100e9155c:     	ldr	x8, [x0, #0x8]
100e91560:     	ldr	x8, [x8, #0x30]
100e91564:     	blr	x8
100e91568:     	mov	w20, #0xc3              ; =195
100e9156c:     	b	0x100e915e8 <_impl_backend$services$subscription_gate_manifest$$$function__16__build_prefix_rules+0x1274>
100e91570:     	adrp	x8, 0x102625000 <__MergedGlobals.107+0x618>
100e91574:     	ldr	x2, [x8, #0x630]
100e91578:     	sub	x1, x29, #0x70
100e9157c:     	mov	x0, x19
100e91580:     	bl	0x10256ea78 <_RAISE_CURRENT_EXCEPTION_NAME_ERROR>
100e91584:     	str	xzr, [sp, #0x38]
100e91588:     	mov	x28, #0x0               ; =0
100e9158c:     	mov	x24, #0x0               ; =0
100e91590:     	mov	x21, #0x0               ; =0
100e91594:     	b	0x100e90eb0 <_impl_backend$services$subscription_gate_manifest$$$function__16__build_prefix_rules+0xb3c>
100e91598:     	ldr	q0, [x19, #0x60]
100e9159c:     	stur	q0, [x29, #-0x70]
100e915a0:     	ldr	x8, [x19, #0x70]
100e915a4:     	stur	x8, [x29, #-0x60]
100e915a8:     	stp	xzr, xzr, [x19, #0x68]
100e915ac:     	stur	xzr, [x19, #0x60]
100e915b0:     	mov	w20, #0xc0              ; =192
100e915b4:     	mov	x27, x26
100e915b8:     	ldr	x25, [sp, #0x38]
100e915bc:     	b	0x100e915ec <_impl_backend$services$subscription_gate_manifest$$$function__16__build_prefix_rules+0x1278>
100e915c0:     	str	xzr, [x19, #0x90]
100e915c4:     	mov	x0, x19
100e915c8:     	bl	0x100e81f54 <_SET_CURRENT_EXCEPTION_TYPE0>
100e915cc:     	ldr	x8, [x19, #0x60]
100e915d0:     	stur	x8, [x29, #-0x70]
100e915d4:     	ldur	q0, [x19, #0x68]
100e915d8:     	stur	q0, [x29, #-0x68]
100e915dc:     	stp	xzr, xzr, [x19, #0x60]
100e915e0:     	stur	xzr, [x19, #0x70]
100e915e4:     	mov	w20, #0xc0              ; =192
100e915e8:     	mov	x28, x27
100e915ec:     	ldur	q0, [x29, #-0x70]
100e915f0:     	str	q0, [sp, #0x80]
100e915f4:     	ldur	x8, [x29, #-0x60]
100e915f8:     	str	x8, [sp, #0x90]
100e915fc:     	stp	xzr, xzr, [x29, #-0x68]
100e91600:     	stur	xzr, [x29, #-0x70]
100e91604:     	cbz	x27, 0x100e91628 <_impl_backend$services$subscription_gate_manifest$$$function__16__build_prefix_rules+0x12b4>
100e91608:     	ldr	x8, [x27]
100e9160c:     	subs	x8, x8, #0x1
100e91610:     	str	x8, [x27]
100e91614:     	b.ne	0x100e91628 <_impl_backend$services$subscription_gate_manifest$$$function__16__build_prefix_rules+0x12b4>
100e91618:     	ldr	x8, [x27, #0x8]
100e9161c:     	ldr	x8, [x8, #0x30]
100e91620:     	mov	x0, x27
100e91624:     	blr	x8
100e91628:     	ldr	x0, [sp, #0x30]
100e9162c:     	ldr	x8, [x0]
100e91630:     	subs	x8, x8, #0x1
100e91634:     	str	x8, [x0]
100e91638:     	b.ne	0x100e91648 <_impl_backend$services$subscription_gate_manifest$$$function__16__build_prefix_rules+0x12d4>
100e9163c:     	ldr	x8, [x0, #0x8]
100e91640:     	ldr	x8, [x8, #0x30]
100e91644:     	blr	x8
100e91648:     	ldr	q0, [sp, #0x80]
100e9164c:     	stur	q0, [x29, #-0x70]
100e91650:     	ldr	x8, [sp, #0x90]
100e91654:     	stur	x8, [x29, #-0x60]
100e91658:     	ldr	x26, [sp, #0x28]
100e9165c:     	adrp	x27, 0x102625000 <__MergedGlobals.107+0x618>
100e91660:     	ldur	q0, [x29, #-0x70]
100e91664:     	str	q0, [sp, #0x60]
100e91668:     	ldur	x8, [x29, #-0x60]
100e9166c:     	str	x8, [sp, #0x70]
100e91670:     	stp	xzr, xzr, [x29, #-0x68]
100e91674:     	stur	xzr, [x29, #-0x70]
100e91678:     	cbz	x21, 0x100e91694 <_impl_backend$services$subscription_gate_manifest$$$function__16__build_prefix_rules+0x1320>
100e9167c:     	str	x25, [sp, #0x38]
100e91680:     	ldr	x8, [x21]
100e91684:     	subs	x8, x8, #0x1
100e91688:     	str	x8, [x21]
100e9168c:     	b.ne	0x100e90e54 <_impl_backend$services$subscription_gate_manifest$$$function__16__build_prefix_rules+0xae0>
100e91690:     	b	0x100e90e44 <_impl_backend$services$subscription_gate_manifest$$$function__16__build_prefix_rules+0xad0>
100e91694:     	str	x25, [sp, #0x38]
100e91698:     	b	0x100e90e54 <_impl_backend$services$subscription_gate_manifest$$$function__16__build_prefix_rules+0xae0>

0000000100e9169c <_impl_backend$services$subscription_gate_manifest$$$function__17_normalize_subscription_gate_model_id>:
100e9169c:     	sub	sp, sp, #0x140
100e916a0:     	stp	x28, x27, [sp, #0xe0]
100e916a4:     	stp	x26, x25, [sp, #0xf0]
100e916a8:     	stp	x24, x23, [sp, #0x100]
100e916ac:     	stp	x22, x21, [sp, #0x110]
100e916b0:     	stp	x20, x19, [sp, #0x120]
100e916b4:     	stp	x29, x30, [sp, #0x130]
100e916b8:     	add	x29, sp, #0x130
100e916bc:     	mov	x20, x0
100e916c0:     	ldr	x19, [x2]
100e916c4:     	stp	xzr, xzr, [x29, #-0x70]
100e916c8:     	stur	xzr, [x29, #-0x60]
100e916cc:     	adrp	x26, 0x102625000 <__MergedGlobals.107+0x618>
100e916d0:     	ldr	x22, [x26, #0x440]
100e916d4:     	cbz	x22, 0x100e91714 <_impl_backend$services$subscription_gate_manifest$$$function__17_normalize_subscription_gate_model_id+0x78>
100e916d8:     	ldr	x8, [x22]
100e916dc:     	cmp	x8, #0x2
100e916e0:     	b.lt	0x100e916f0 <_impl_backend$services$subscription_gate_manifest$$$function__17_normalize_subscription_gate_model_id+0x54>
100e916e4:     	sub	x8, x8, #0x1
100e916e8:     	str	x8, [x22]
100e916ec:     	b	0x100e91714 <_impl_backend$services$subscription_gate_manifest$$$function__17_normalize_subscription_gate_model_id+0x78>
100e916f0:     	ldr	x9, [x22, #0x10]
100e916f4:     	cbz	x9, 0x100e9173c <_impl_backend$services$subscription_gate_manifest$$$function__17_normalize_subscription_gate_model_id+0xa0>
100e916f8:     	subs	x8, x8, #0x1
100e916fc:     	str	x8, [x22]
100e91700:     	b.ne	0x100e91714 <_impl_backend$services$subscription_gate_manifest$$$function__17_normalize_subscription_gate_model_id+0x78>
100e91704:     	ldr	x8, [x22, #0x8]
100e91708:     	ldr	x8, [x8, #0x30]
100e9170c:     	mov	x0, x22
100e91710:     	blr	x8
100e91714:     	adrp	x21, 0x102625000 <__MergedGlobals.107+0x618>
100e91718:     	add	x21, x21, #0x358
100e9171c:     	ldr	x1, [x21]
100e91720:     	adrp	x8, 0x1025d1000 <_global_constants+0x88>
100e91724:     	ldr	x2, [x8, #0xe20]
100e91728:     	mov	x0, x20
100e9172c:     	mov	w3, #0x28               ; =40
100e91730:     	bl	0x102407d40 <_MAKE_FUNCTION_FRAME>
100e91734:     	mov	x22, x0
100e91738:     	str	x0, [x21, #0xe8]
100e9173c:     	ldr	x9, [x20, #0x38]
100e91740:     	add	x10, x22, #0x58
100e91744:     	ldr	x8, [x9, #0x8]
100e91748:     	str	x8, [x22, #0x88]
100e9174c:     	str	x10, [x9, #0x8]
100e91750:     	cbz	x8, 0x100e9179c <_impl_backend$services$subscription_gate_manifest$$$function__17_normalize_subscription_gate_model_id+0x100>
100e91754:     	ldrb	w9, [x8, #0x45]
100e91758:     	cmp	w9, #0x1
100e9175c:     	b.eq	0x100e9177c <_impl_backend$services$subscription_gate_manifest$$$function__17_normalize_subscription_gate_model_id+0xe0>
100e91760:     	ldr	x9, [x8, #0x38]
100e91764:     	ldr	x10, [x8, #0x20]
100e91768:     	ldrsw	x11, [x10, #0xa8]
100e9176c:     	add	x10, x10, x11, lsl #1
100e91770:     	add	x10, x10, #0xb8
100e91774:     	cmp	x9, x10
100e91778:     	b.lo	0x100e9179c <_impl_backend$services$subscription_gate_manifest$$$function__17_normalize_subscription_gate_model_id+0x100>
100e9177c:     	ldr	x9, [x22, #0x80]
100e91780:     	cbz	x9, 0x100e9179c <_impl_backend$services$subscription_gate_manifest$$$function__17_normalize_subscription_gate_model_id+0x100>
100e91784:     	ldr	x8, [x8, #0x28]
100e91788:     	str	x8, [x9, #0x10]
100e9178c:     	cbz	x8, 0x100e9179c <_impl_backend$services$subscription_gate_manifest$$$function__17_normalize_subscription_gate_model_id+0x100>
100e91790:     	ldr	x9, [x8]
100e91794:     	add	x9, x9, #0x1
100e91798:     	str	x9, [x8]
100e9179c:     	str	wzr, [x22, #0x40]
100e917a0:     	ldr	x8, [x22]
100e917a4:     	add	x8, x8, #0x1
100e917a8:     	str	x8, [x22]
100e917ac:     	adrp	x24, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100e917b0:     	ldr	x24, [x24, #0x3a0]
100e917b4:     	cmp	x19, x24
100e917b8:     	b.eq	0x100e9180c <_impl_backend$services$subscription_gate_manifest$$$function__17_normalize_subscription_gate_model_id+0x170>
100e917bc:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100e917c0:     	ldr	x8, [x8, #0x380]
100e917c4:     	cmp	x19, x8
100e917c8:     	b.eq	0x100e9185c <_impl_backend$services$subscription_gate_manifest$$$function__17_normalize_subscription_gate_model_id+0x1c0>
100e917cc:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100e917d0:     	ldr	x8, [x8, #0x388]
100e917d4:     	cmp	x19, x8
100e917d8:     	b.eq	0x100e9185c <_impl_backend$services$subscription_gate_manifest$$$function__17_normalize_subscription_gate_model_id+0x1c0>
100e917dc:     	ldr	x8, [x19, #0x8]
100e917e0:     	ldr	x9, [x8, #0x60]
100e917e4:     	cbz	x9, 0x100e91814 <_impl_backend$services$subscription_gate_manifest$$$function__17_normalize_subscription_gate_model_id+0x178>
100e917e8:     	ldr	x9, [x9, #0x48]
100e917ec:     	cbz	x9, 0x100e91814 <_impl_backend$services$subscription_gate_manifest$$$function__17_normalize_subscription_gate_model_id+0x178>
100e917f0:     	mov	x0, x19
100e917f4:     	blr	x9
100e917f8:     	sxtw	x0, w0
100e917fc:     	mov	x8, x19
100e91800:     	cmp	x0, #0x0
100e91804:     	b.gt	0x100e91868 <_impl_backend$services$subscription_gate_manifest$$$function__17_normalize_subscription_gate_model_id+0x1cc>
100e91808:     	b	0x100e91850 <_impl_backend$services$subscription_gate_manifest$$$function__17_normalize_subscription_gate_model_id+0x1b4>
100e9180c:     	mov	x8, x24
100e91810:     	b	0x100e91868 <_impl_backend$services$subscription_gate_manifest$$$function__17_normalize_subscription_gate_model_id+0x1cc>
100e91814:     	ldr	x9, [x8, #0x70]
100e91818:     	cbz	x9, 0x100e91824 <_impl_backend$services$subscription_gate_manifest$$$function__17_normalize_subscription_gate_model_id+0x188>
100e9181c:     	ldr	x9, [x9]
100e91820:     	cbnz	x9, 0x100e9183c <_impl_backend$services$subscription_gate_manifest$$$function__17_normalize_subscription_gate_model_id+0x1a0>
100e91824:     	ldr	x9, [x8, #0x68]
100e91828:     	mov	x8, x19
100e9182c:     	cbz	x9, 0x100e91868 <_impl_backend$services$subscription_gate_manifest$$$function__17_normalize_subscription_gate_model_id+0x1cc>
100e91830:     	ldr	x9, [x9]
100e91834:     	mov	x8, x19
100e91838:     	cbz	x9, 0x100e91868 <_impl_backend$services$subscription_gate_manifest$$$function__17_normalize_subscription_gate_model_id+0x1cc>
100e9183c:     	mov	x0, x19
100e91840:     	blr	x9
100e91844:     	mov	x8, x19
100e91848:     	cmp	x0, #0x0
100e9184c:     	b.gt	0x100e91868 <_impl_backend$services$subscription_gate_manifest$$$function__17_normalize_subscription_gate_model_id+0x1cc>
100e91850:     	cbz	x0, 0x100e9185c <_impl_backend$services$subscription_gate_manifest$$$function__17_normalize_subscription_gate_model_id+0x1c0>
100e91854:     	mov	x21, #0x0               ; =0
100e91858:     	b	0x100e91954 <_impl_backend$services$subscription_gate_manifest$$$function__17_normalize_subscription_gate_model_id+0x2b8>
100e9185c:     	adrp	x8, 0x1025d0000 <_Nuitka_Loader_Type+0x30>
100e91860:     	add	x8, x8, #0xf78
100e91864:     	ldr	x8, [x8, #0x48]
100e91868:     	mov	x0, x8
100e9186c:     	bl	0x10256f3f4 <_BUILTIN_UNICODE1>
100e91870:     	mov	x21, x0
100e91874:     	cbz	x0, 0x100e91954 <_impl_backend$services$subscription_gate_manifest$$$function__17_normalize_subscription_gate_model_id+0x2b8>
100e91878:     	adrp	x8, 0x102625000 <__MergedGlobals.107+0x618>
100e9187c:     	ldr	x2, [x8, #0x460]
100e91880:     	mov	x0, x20
100e91884:     	mov	x1, x21
100e91888:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
100e9188c:     	mov	x23, x0
100e91890:     	ldr	x8, [x21]
100e91894:     	subs	x8, x8, #0x1
100e91898:     	str	x8, [x21]
100e9189c:     	b.eq	0x100e9191c <_impl_backend$services$subscription_gate_manifest$$$function__17_normalize_subscription_gate_model_id+0x280>
100e918a0:     	cbz	x23, 0x100e91930 <_impl_backend$services$subscription_gate_manifest$$$function__17_normalize_subscription_gate_model_id+0x294>
100e918a4:     	mov	w8, #0xcc               ; =204
100e918a8:     	str	w8, [x22, #0x28]
100e918ac:     	mov	x0, x20
100e918b0:     	mov	x1, x23
100e918b4:     	bl	0x102569fa0 <_CALL_FUNCTION_NO_ARGS>
100e918b8:     	mov	x21, x0
100e918bc:     	ldr	x8, [x23]
100e918c0:     	subs	x8, x8, #0x1
100e918c4:     	str	x8, [x23]
100e918c8:     	b.eq	0x100e91940 <_impl_backend$services$subscription_gate_manifest$$$function__17_normalize_subscription_gate_model_id+0x2a4>
100e918cc:     	cbz	x21, 0x100e91954 <_impl_backend$services$subscription_gate_manifest$$$function__17_normalize_subscription_gate_model_id+0x2b8>
100e918d0:     	cmp	x21, x24
100e918d4:     	b.eq	0x100e91c74 <_impl_backend$services$subscription_gate_manifest$$$function__17_normalize_subscription_gate_model_id+0x5d8>
100e918d8:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100e918dc:     	ldr	x8, [x8, #0x380]
100e918e0:     	cmp	x21, x8
100e918e4:     	b.eq	0x100e91e60 <_impl_backend$services$subscription_gate_manifest$$$function__17_normalize_subscription_gate_model_id+0x7c4>
100e918e8:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
100e918ec:     	ldr	x8, [x8, #0x388]
100e918f0:     	cmp	x21, x8
100e918f4:     	b.eq	0x100e91e60 <_impl_backend$services$subscription_gate_manifest$$$function__17_normalize_subscription_gate_model_id+0x7c4>
100e918f8:     	ldr	x8, [x21, #0x8]
100e918fc:     	ldr	x9, [x8, #0x60]
100e91900:     	cbz	x9, 0x100e91c38 <_impl_backend$services$subscription_gate_manifest$$$function__17_normalize_subscription_gate_model_id+0x59c>
100e91904:     	ldr	x9, [x9, #0x48]
100e91908:     	cbz	x9, 0x100e91c38 <_impl_backend$services$subscription_gate_manifest$$$function__17_normalize_subscription_gate_model_id+0x59c>
100e9190c:     	mov	x0, x21
100e91910:     	blr	x9
100e91914:     	sxtw	x0, w0
100e91918:     	b	0x100e91c6c <_impl_backend$services$subscription_gate_manifest$$$function__17_normalize_subscription_gate_model_id+0x5d0>
100e9191c:     	ldr	x8, [x21, #0x8]
100e91920:     	ldr	x8, [x8, #0x30]
100e91924:     	mov	x0, x21
100e91928:     	blr	x8
100e9192c:     	cbnz	x23, 0x100e918a4 <_impl_backend$services$subscription_gate_manifest$$$function__17_normalize_subscription_gate_model_id+0x208>
100e91930:     	mov	x21, #0x0               ; =0
100e91934:     	mov	x24, #0x0               ; =0
100e91938:     	mov	x25, #0x0               ; =0
100e9193c:     	b	0x100e91960 <_impl_backend$services$subscription_gate_manifest$$$function__17_normalize_subscription_gate_model_id+0x2c4>
100e91940:     	ldr	x8, [x23, #0x8]
100e91944:     	ldr	x8, [x8, #0x30]
100e91948:     	mov	x0, x23
100e9194c:     	blr	x8
100e91950:     	cbnz	x21, 0x100e918d0 <_impl_backend$services$subscription_gate_manifest$$$function__17_normalize_subscription_gate_model_id+0x234>
100e91954:     	mov	x24, #0x0               ; =0
100e91958:     	mov	x25, #0x0               ; =0
100e9195c:     	mov	x23, #0x0               ; =0
100e91960:     	ldr	q0, [x20, #0x60]
100e91964:     	stur	q0, [x29, #-0x70]
100e91968:     	ldr	x8, [x20, #0x70]
100e9196c:     	stur	x8, [x29, #-0x60]
100e91970:     	stp	xzr, xzr, [x20, #0x68]
100e91974:     	str	xzr, [x20, #0x60]
100e91978:     	mov	w28, #0xcc              ; =204
100e9197c:     	ldur	x27, [x29, #-0x60]
100e91980:     	cbz	x27, 0x100e919b8 <_impl_backend$services$subscription_gate_manifest$$$function__17_normalize_subscription_gate_model_id+0x31c>
100e91984:     	ldr	x8, [x27, #0x18]
100e91988:     	cmp	x8, x22
100e9198c:     	b.eq	0x100e919f8 <_impl_backend$services$subscription_gate_manifest$$$function__17_normalize_subscription_gate_model_id+0x35c>
100e91990:     	mov	x0, x22
100e91994:     	mov	x1, x28
100e91998:     	bl	0x102443930 <_MAKE_TRACEBACK>
100e9199c:     	str	x27, [x0, #0x10]
100e919a0:     	ldr	x8, [x27]
100e919a4:     	add	x8, x8, #0x1
100e919a8:     	str	x8, [x27]
100e919ac:     	ldur	x8, [x29, #-0x60]
100e919b0:     	cbnz	x8, 0x100e919cc <_impl_backend$services$subscription_gate_manifest$$$function__17_normalize_subscription_gate_model_id+0x330>
100e919b4:     	b	0x100e919f4 <_impl_backend$services$subscription_gate_manifest$$$function__17_normalize_subscription_gate_model_id+0x358>
100e919b8:     	mov	x0, x22
100e919bc:     	mov	x1, x28
100e919c0:     	bl	0x102443930 <_MAKE_TRACEBACK>
100e919c4:     	ldur	x8, [x29, #-0x60]
100e919c8:     	cbz	x8, 0x100e919f4 <_impl_backend$services$subscription_gate_manifest$$$function__17_normalize_subscription_gate_model_id+0x358>
100e919cc:     	ldr	x9, [x8]
100e919d0:     	subs	x9, x9, #0x1
100e919d4:     	str	x9, [x8]
100e919d8:     	b.ne	0x100e919f4 <_impl_backend$services$subscription_gate_manifest$$$function__17_normalize_subscription_gate_model_id+0x358>
100e919dc:     	ldr	x9, [x8, #0x8]
100e919e0:     	ldr	x9, [x9, #0x30]
100e919e4:     	mov	x27, x0
100e919e8:     	mov	x0, x8
100e919ec:     	blr	x9
100e919f0:     	mov	x0, x27
100e919f4:     	stur	x0, [x29, #-0x60]
100e919f8:     	stp	x25, x24, [sp, #0x18]
100e919fc:     	stp	x21, x23, [sp, #0x8]
100e91a00:     	str	x19, [sp]
100e91a04:     	adrp	x1, 0x102599000 <dyld_stub_binder+0x102599000>
100e91a08:     	add	x1, x1, #0xbcc
100e91a0c:     	mov	x0, x22
100e91a10:     	bl	0x102408294 <_Nuitka_Frame_AttachLocals>
100e91a14:     	ldr	x0, [x26, #0x440]
100e91a18:     	cmp	x22, x0
100e91a1c:     	b.ne	0x100e91a40 <_impl_backend$services$subscription_gate_manifest$$$function__17_normalize_subscription_gate_model_id+0x3a4>
100e91a20:     	ldr	x8, [x0]
100e91a24:     	subs	x8, x8, #0x1
100e91a28:     	str	x8, [x0]
100e91a2c:     	b.ne	0x100e91a3c <_impl_backend$services$subscription_gate_manifest$$$function__17_normalize_subscription_gate_model_id+0x3a0>
100e91a30:     	ldr	x8, [x0, #0x8]
100e91a34:     	ldr	x8, [x8, #0x30]
100e91a38:     	blr	x8
100e91a3c:     	str	xzr, [x26, #0x440]
100e91a40:     	ldr	x8, [x20, #0x38]
100e91a44:     	ldr	x9, [x8, #0x8]
100e91a48:     	ldp	x22, x9, [x9, #0x28]
100e91a4c:     	str	x9, [x8, #0x8]
100e91a50:     	mov	w8, #-0x1               ; =-1
100e91a54:     	str	w8, [x22, #0x40]
100e91a58:     	ldr	x0, [x22, #0x10]
100e91a5c:     	cbz	x0, 0x100e91a74 <_impl_backend$services$subscription_gate_manifest$$$function__17_normalize_subscription_gate_model_id+0x3d8>
100e91a60:     	str	xzr, [x22, #0x10]
100e91a64:     	ldr	x8, [x0]
100e91a68:     	subs	x8, x8, #0x1
100e91a6c:     	str	x8, [x0]
100e91a70:     	b.eq	0x100e91c18 <_impl_backend$services$subscription_gate_manifest$$$function__17_normalize_subscription_gate_model_id+0x57c>
100e91a74:     	ldr	x8, [x22]
100e91a78:     	subs	x8, x8, #0x1
100e91a7c:     	str	x8, [x22]
100e91a80:     	b.ne	0x100e91a94 <_impl_backend$services$subscription_gate_manifest$$$function__17_normalize_subscription_gate_model_id+0x3f8>
100e91a84:     	ldr	x8, [x22, #0x8]
100e91a88:     	ldr	x8, [x8, #0x30]
100e91a8c:     	mov	x0, x22
100e91a90:     	blr	x8
100e91a94:     	str	xzr, [x22, #0x88]
100e91a98:     	ldur	q0, [x29, #-0x70]
100e91a9c:     	str	q0, [sp, #0x40]
100e91aa0:     	ldur	x8, [x29, #-0x60]
100e91aa4:     	str	x8, [sp, #0x50]
100e91aa8:     	stp	xzr, xzr, [x29, #-0x70]
100e91aac:     	stur	xzr, [x29, #-0x60]
100e91ab0:     	cbz	x21, 0x100e91ad4 <_impl_backend$services$subscription_gate_manifest$$$function__17_normalize_subscription_gate_model_id+0x438>
100e91ab4:     	ldr	x8, [x21]
100e91ab8:     	subs	x8, x8, #0x1
100e91abc:     	str	x8, [x21]
100e91ac0:     	b.ne	0x100e91ad4 <_impl_backend$services$subscription_gate_manifest$$$function__17_normalize_subscription_gate_model_id+0x438>
100e91ac4:     	ldr	x8, [x21, #0x8]
100e91ac8:     	ldr	x8, [x8, #0x30]
100e91acc:     	mov	x0, x21
100e91ad0:     	blr	x8
100e91ad4:     	cbz	x23, 0x100e91af8 <_impl_backend$services$subscription_gate_manifest$$$function__17_normalize_subscription_gate_model_id+0x45c>
100e91ad8:     	ldr	x8, [x23]
100e91adc:     	subs	x8, x8, #0x1
100e91ae0:     	str	x8, [x23]
100e91ae4:     	b.ne	0x100e91af8 <_impl_backend$services$subscription_gate_manifest$$$function__17_normalize_subscription_gate_model_id+0x45c>
100e91ae8:     	ldr	x8, [x23, #0x8]
100e91aec:     	ldr	x8, [x8, #0x30]
100e91af0:     	mov	x0, x23
100e91af4:     	blr	x8
100e91af8:     	cbz	x25, 0x100e91b1c <_impl_backend$services$subscription_gate_manifest$$$function__17_normalize_subscription_gate_model_id+0x480>
100e91afc:     	ldr	x8, [x25]
100e91b00:     	subs	x8, x8, #0x1
100e91b04:     	str	x8, [x25]
100e91b08:     	b.ne	0x100e91b1c <_impl_backend$services$subscription_gate_manifest$$$function__17_normalize_subscription_gate_model_id+0x480>
100e91b0c:     	ldr	x8, [x25, #0x8]
100e91b10:     	ldr	x8, [x8, #0x30]
100e91b14:     	mov	x0, x25
100e91b18:     	blr	x8
100e91b1c:     	cbz	x24, 0x100e91b40 <_impl_backend$services$subscription_gate_manifest$$$function__17_normalize_subscription_gate_model_id+0x4a4>
100e91b20:     	ldr	x8, [x24]
100e91b24:     	subs	x8, x8, #0x1
100e91b28:     	str	x8, [x24]
100e91b2c:     	b.ne	0x100e91b40 <_impl_backend$services$subscription_gate_manifest$$$function__17_normalize_subscription_gate_model_id+0x4a4>
100e91b30:     	ldr	x8, [x24, #0x8]
100e91b34:     	ldr	x8, [x8, #0x30]
100e91b38:     	mov	x0, x24
100e91b3c:     	blr	x8
100e91b40:     	ldr	q0, [sp, #0x40]
100e91b44:     	stur	q0, [x29, #-0x70]
100e91b48:     	ldr	x8, [sp, #0x50]
100e91b4c:     	stur	x8, [x29, #-0x60]
100e91b50:     	ldr	x8, [x19]
100e91b54:     	subs	x8, x8, #0x1
100e91b58:     	str	x8, [x19]
100e91b5c:     	b.ne	0x100e91b70 <_impl_backend$services$subscription_gate_manifest$$$function__17_normalize_subscription_gate_model_id+0x4d4>
100e91b60:     	ldr	x8, [x19, #0x8]
100e91b64:     	ldr	x8, [x8, #0x30]
100e91b68:     	mov	x0, x19
100e91b6c:     	blr	x8
100e91b70:     	ldur	x8, [x29, #-0x60]
100e91b74:     	ldp	x0, x21, [x20, #0x60]
100e91b78:     	ldr	x19, [x20, #0x70]
100e91b7c:     	ldur	q0, [x29, #-0x70]
100e91b80:     	str	q0, [x20, #0x60]
100e91b84:     	str	x8, [x20, #0x70]
100e91b88:     	cbz	x0, 0x100e91ba8 <_impl_backend$services$subscription_gate_manifest$$$function__17_normalize_subscription_gate_model_id+0x50c>
100e91b8c:     	ldr	x8, [x0]
100e91b90:     	subs	x8, x8, #0x1
100e91b94:     	str	x8, [x0]
100e91b98:     	b.ne	0x100e91ba8 <_impl_backend$services$subscription_gate_manifest$$$function__17_normalize_subscription_gate_model_id+0x50c>
100e91b9c:     	ldr	x8, [x0, #0x8]
100e91ba0:     	ldr	x8, [x8, #0x30]
100e91ba4:     	blr	x8
100e91ba8:     	cbz	x21, 0x100e91bcc <_impl_backend$services$subscription_gate_manifest$$$function__17_normalize_subscription_gate_model_id+0x530>
100e91bac:     	ldr	x8, [x21]
100e91bb0:     	subs	x8, x8, #0x1
100e91bb4:     	str	x8, [x21]
100e91bb8:     	b.ne	0x100e91bcc <_impl_backend$services$subscription_gate_manifest$$$function__17_normalize_subscription_gate_model_id+0x530>
100e91bbc:     	ldr	x8, [x21, #0x8]
100e91bc0:     	ldr	x8, [x8, #0x30]
100e91bc4:     	mov	x0, x21
100e91bc8:     	blr	x8
100e91bcc:     	mov	x27, #0x0               ; =0
100e91bd0:     	cbz	x19, 0x100e91bf4 <_impl_backend$services$subscription_gate_manifest$$$function__17_normalize_subscription_gate_model_id+0x558>
100e91bd4:     	ldr	x8, [x19]
100e91bd8:     	subs	x8, x8, #0x1
100e91bdc:     	str	x8, [x19]
100e91be0:     	b.ne	0x100e91bf4 <_impl_backend$services$subscription_gate_manifest$$$function__17_normalize_subscription_gate_model_id+0x558>
100e91be4:     	ldr	x8, [x19, #0x8]
100e91be8:     	ldr	x8, [x8, #0x30]
100e91bec:     	mov	x0, x19
100e91bf0:     	blr	x8
100e91bf4:     	mov	x0, x27
100e91bf8:     	ldp	x29, x30, [sp, #0x130]
100e91bfc:     	ldp	x20, x19, [sp, #0x120]
100e91c00:     	ldp	x22, x21, [sp, #0x110]
100e91c04:     	ldp	x24, x23, [sp, #0x100]
100e91c08:     	ldp	x26, x25, [sp, #0xf0]
100e91c0c:     	ldp	x28, x27, [sp, #0xe0]
100e91c10:     	add	sp, sp, #0x140
100e91c14:     	ret
100e91c18:     	ldr	x8, [x0, #0x8]
100e91c1c:     	ldr	x8, [x8, #0x30]
100e91c20:     	blr	x8
100e91c24:     	ldr	x8, [x22]
100e91c28:     	subs	x8, x8, #0x1
100e91c2c:     	str	x8, [x22]
100e91c30:     	b.ne	0x100e91a94 <_impl_backend$services$subscription_gate_manifest$$$function__17_normalize_subscription_gate_model_id+0x3f8>
100e91c34:     	b	0x100e91a84 <_impl_backend$services$subscription_gate_manifest$$$function__17_normalize_subscription_gate_model_id+0x3e8>
100e91c38:     	ldr	x9, [x8, #0x70]
100e91c3c:     	cbz	x9, 0x100e91c54 <_impl_backend$services$subscription_gate_manifest$$$function__17_normalize_subscription_gate_model_id+0x5b8>
100e91c40:     	ldr	x9, [x9]
100e91c44:     	cbz	x9, 0x100e91c54 <_impl_backend$services$subscription_gate_manifest$$$function__17_normalize_subscription_gate_model_id+0x5b8>
100e91c48:     	mov	x0, x21
100e91c4c:     	blr	x9
100e91c50:     	b	0x100e91c6c <_impl_backend$services$subscription_gate_manifest$$$function__17_normalize_subscription_gate_model_id+0x5d0>
100e91c54:     	ldr	x8, [x8, #0x68]
100e91c58:     	cbz	x8, 0x100e91c74 <_impl_backend$services$subscription_gate_manifest$$$function__17_normalize_subscription_gate_model_id+0x5d8>
100e91c5c:     	ldr	x8, [x8]
100e91c60:     	cbz	x8, 0x100e91c74 <_impl_backend$services$subscription_gate_manifest$$$function__17_normalize_subscription_gate_model_id+0x5d8>
100e91c64:     	mov	x0, x21
100e91c68:     	blr	x8
100e91c6c:     	cmp	x0, #0x0
100e91c70:     	b.le	0x100e91e30 <_impl_backend$services$subscription_gate_manifest$$$function__17_normalize_subscription_gate_model_id+0x794>
100e91c74:     	adrp	x24, 0x1025d1000 <_global_constants+0x88>
100e91c78:     	ldr	x0, [x24, #0xe28]
100e91c7c:     	ldr	x23, [x0, #0x20]
100e91c80:     	ldrb	w8, [x23, #0xa]
100e91c84:     	cbz	w8, 0x100e91f94 <_impl_backend$services$subscription_gate_manifest$$$function__17_normalize_subscription_gate_model_id+0x8f8>
100e91c88:     	ldr	w8, [x23, #0xc]
100e91c8c:     	cbz	w8, 0x100e91cac <_impl_backend$services$subscription_gate_manifest$$$function__17_normalize_subscription_gate_model_id+0x610>
100e91c90:     	adrp	x9, 0x1025ca000 <__MergedGlobals+0x18>
100e91c94:     	ldr	w10, [x9, #0x2f4]
100e91c98:     	cmp	w8, w10
100e91c9c:     	b.ne	0x100e91cd0 <_impl_backend$services$subscription_gate_manifest$$$function__17_normalize_subscription_gate_model_id+0x634>
100e91ca0:     	adrp	x8, 0x102625000 <__MergedGlobals.107+0x618>
100e91ca4:     	ldr	x0, [x8, #0x448]
100e91ca8:     	b	0x100e91cf0 <_impl_backend$services$subscription_gate_manifest$$$function__17_normalize_subscription_gate_model_id+0x654>
100e91cac:     	adrp	x9, 0x1025ca000 <__MergedGlobals+0x18>
100e91cb0:     	ldr	w8, [x9, #0x2d4]
100e91cb4:     	add	w10, w8, #0x1
100e91cb8:     	str	w10, [x9, #0x2d4]
100e91cbc:     	str	w8, [x23, #0xc]
100e91cc0:     	adrp	x9, 0x1025ca000 <__MergedGlobals+0x18>
100e91cc4:     	ldr	w10, [x9, #0x2f4]
100e91cc8:     	cmp	w8, w10
100e91ccc:     	b.eq	0x100e91ca0 <_impl_backend$services$subscription_gate_manifest$$$function__17_normalize_subscription_gate_model_id+0x604>
100e91cd0:     	str	w8, [x9, #0x2f4]
100e91cd4:     	adrp	x25, 0x102625000 <__MergedGlobals.107+0x618>
100e91cd8:     	add	x25, x25, #0x448
100e91cdc:     	ldr	x1, [x25, #0x258]
100e91ce0:     	ldr	x2, [x1, #0x18]
100e91ce4:     	mov	x0, x23
100e91ce8:     	bl	0x10240ecb4 <_Nuitka_Py_unicodekeys_lookup_unicode>
100e91cec:     	str	x0, [x25]
100e91cf0:     	tbnz	x0, #0x3f, 0x100e91fd0 <_impl_backend$services$subscription_gate_manifest$$$function__17_normalize_subscription_gate_model_id+0x934>
100e91cf4:     	ldrb	w8, [x23, #0x9]
100e91cf8:     	mov	w9, #0x1                ; =1
100e91cfc:     	lsl	x8, x9, x8
100e91d00:     	add	x8, x23, x8
100e91d04:     	add	x25, x8, #0x20
100e91d08:     	add	x8, x25, x0, lsl #4
100e91d0c:     	ldr	x0, [x8, #0x8]
100e91d10:     	cbz	x0, 0x100e91fa4 <_impl_backend$services$subscription_gate_manifest$$$function__17_normalize_subscription_gate_model_id+0x908>
100e91d14:     	mov	x1, x21
100e91d18:     	bl	0x102592d60 <dyld_stub_binder+0x102592d60>
100e91d1c:     	cmp	w0, #0x1
100e91d20:     	b.eq	0x100e91d58 <_impl_backend$services$subscription_gate_manifest$$$function__17_normalize_subscription_gate_model_id+0x6bc>
100e91d24:     	cmn	w0, #0x1
100e91d28:     	b.ne	0x100e91d78 <_impl_backend$services$subscription_gate_manifest$$$function__17_normalize_subscription_gate_model_id+0x6dc>
100e91d2c:     	mov	x24, #0x0               ; =0
100e91d30:     	mov	x25, #0x0               ; =0
100e91d34:     	mov	x23, #0x0               ; =0
100e91d38:     	ldr	q0, [x20, #0x60]
100e91d3c:     	stur	q0, [x29, #-0x70]
100e91d40:     	ldr	x8, [x20, #0x70]
100e91d44:     	stur	x8, [x29, #-0x60]
100e91d48:     	stp	xzr, xzr, [x20, #0x68]
100e91d4c:     	str	xzr, [x20, #0x60]
100e91d50:     	mov	w28, #0xcf              ; =207
100e91d54:     	b	0x100e9197c <_impl_backend$services$subscription_gate_manifest$$$function__17_normalize_subscription_gate_model_id+0x2e0>
100e91d58:     	mov	x24, #0x0               ; =0
100e91d5c:     	mov	x25, #0x0               ; =0
100e91d60:     	mov	x23, #0x0               ; =0
100e91d64:     	ldr	x8, [x21]
100e91d68:     	add	x8, x8, #0x1
100e91d6c:     	str	x8, [x21]
100e91d70:     	mov	x27, x21
100e91d74:     	b	0x100e91e84 <_impl_backend$services$subscription_gate_manifest$$$function__17_normalize_subscription_gate_model_id+0x7e8>
100e91d78:     	ldr	x0, [x24, #0xe28]
100e91d7c:     	ldr	x23, [x0, #0x20]
100e91d80:     	ldrb	w8, [x23, #0xa]
100e91d84:     	cbz	w8, 0x100e91ffc <_impl_backend$services$subscription_gate_manifest$$$function__17_normalize_subscription_gate_model_id+0x960>
100e91d88:     	ldr	w8, [x23, #0xc]
100e91d8c:     	cbnz	w8, 0x100e91da4 <_impl_backend$services$subscription_gate_manifest$$$function__17_normalize_subscription_gate_model_id+0x708>
100e91d90:     	adrp	x9, 0x1025ca000 <__MergedGlobals+0x18>
100e91d94:     	ldr	w8, [x9, #0x2d4]
100e91d98:     	add	w10, w8, #0x1
100e91d9c:     	str	w10, [x9, #0x2d4]
100e91da0:     	str	w8, [x23, #0xc]
100e91da4:     	adrp	x9, 0x1025ca000 <__MergedGlobals+0x18>
100e91da8:     	ldr	w10, [x9, #0x2f8]
100e91dac:     	cmp	w8, w10
100e91db0:     	b.ne	0x100e91dc0 <_impl_backend$services$subscription_gate_manifest$$$function__17_normalize_subscription_gate_model_id+0x724>
100e91db4:     	adrp	x8, 0x102625000 <__MergedGlobals.107+0x618>
100e91db8:     	ldr	x0, [x8, #0x450]
100e91dbc:     	b	0x100e91de0 <_impl_backend$services$subscription_gate_manifest$$$function__17_normalize_subscription_gate_model_id+0x744>
100e91dc0:     	str	w8, [x9, #0x2f8]
100e91dc4:     	adrp	x24, 0x102625000 <__MergedGlobals.107+0x618>
100e91dc8:     	add	x24, x24, #0x450
100e91dcc:     	ldr	x1, [x24, #0x258]
100e91dd0:     	ldr	x2, [x1, #0x18]
100e91dd4:     	mov	x0, x23
100e91dd8:     	bl	0x10240ecb4 <_Nuitka_Py_unicodekeys_lookup_unicode>
100e91ddc:     	str	x0, [x24]
100e91de0:     	tbnz	x0, #0x3f, 0x100e92010 <_impl_backend$services$subscription_gate_manifest$$$function__17_normalize_subscription_gate_model_id+0x974>
100e91de4:     	ldrb	w8, [x23, #0x9]
100e91de8:     	mov	w9, #0x1                ; =1
100e91dec:     	lsl	x8, x9, x8
100e91df0:     	add	x8, x23, x8
100e91df4:     	add	x24, x8, #0x20
100e91df8:     	add	x8, x24, x0, lsl #4
100e91dfc:     	ldr	x1, [x8, #0x8]
100e91e00:     	cbnz	x1, 0x100e92030 <_impl_backend$services$subscription_gate_manifest$$$function__17_normalize_subscription_gate_model_id+0x994>
100e91e04:     	adrp	x25, 0x102625000 <__MergedGlobals.107+0x618>
100e91e08:     	add	x25, x25, #0x450
100e91e0c:     	ldr	x1, [x25, #0x258]
100e91e10:     	ldr	x2, [x1, #0x18]
100e91e14:     	mov	x0, x23
100e91e18:     	bl	0x10240ecb4 <_Nuitka_Py_unicodekeys_lookup_unicode>
100e91e1c:     	str	x0, [x25]
100e91e20:     	tbnz	x0, #0x3f, 0x100e92010 <_impl_backend$services$subscription_gate_manifest$$$function__17_normalize_subscription_gate_model_id+0x974>
100e91e24:     	add	x8, x24, x0, lsl #4
100e91e28:     	ldr	x1, [x8, #0x8]
100e91e2c:     	b	0x100e9200c <_impl_backend$services$subscription_gate_manifest$$$function__17_normalize_subscription_gate_model_id+0x970>
100e91e30:     	cbz	x0, 0x100e91e60 <_impl_backend$services$subscription_gate_manifest$$$function__17_normalize_subscription_gate_model_id+0x7c4>
100e91e34:     	mov	x24, #0x0               ; =0
100e91e38:     	mov	x25, #0x0               ; =0
100e91e3c:     	mov	x23, #0x0               ; =0
100e91e40:     	ldr	q0, [x20, #0x60]
100e91e44:     	stur	q0, [x29, #-0x70]
100e91e48:     	ldr	x8, [x20, #0x70]
100e91e4c:     	stur	x8, [x29, #-0x60]
100e91e50:     	stp	xzr, xzr, [x20, #0x68]
100e91e54:     	str	xzr, [x20, #0x60]
100e91e58:     	mov	w28, #0xcd              ; =205
100e91e5c:     	b	0x100e9197c <_impl_backend$services$subscription_gate_manifest$$$function__17_normalize_subscription_gate_model_id+0x2e0>
100e91e60:     	mov	x24, #0x0               ; =0
100e91e64:     	mov	x25, #0x0               ; =0
100e91e68:     	mov	x23, #0x0               ; =0
100e91e6c:     	adrp	x8, 0x1025d0000 <_Nuitka_Loader_Type+0x30>
100e91e70:     	add	x8, x8, #0xf78
100e91e74:     	ldr	x27, [x8, #0x48]
100e91e78:     	ldr	x8, [x27]
100e91e7c:     	add	x8, x8, #0x1
100e91e80:     	str	x8, [x27]
100e91e84:     	ldr	x8, [x20, #0x38]
100e91e88:     	ldr	x9, [x8, #0x8]
100e91e8c:     	ldp	x20, x9, [x9, #0x28]
100e91e90:     	str	x9, [x8, #0x8]
100e91e94:     	mov	w8, #-0x1               ; =-1
100e91e98:     	str	w8, [x20, #0x40]
100e91e9c:     	ldr	x0, [x20, #0x10]
100e91ea0:     	cbz	x0, 0x100e91ec4 <_impl_backend$services$subscription_gate_manifest$$$function__17_normalize_subscription_gate_model_id+0x828>
100e91ea4:     	str	xzr, [x20, #0x10]
100e91ea8:     	ldr	x8, [x0]
100e91eac:     	subs	x8, x8, #0x1
100e91eb0:     	str	x8, [x0]
100e91eb4:     	b.ne	0x100e91ec4 <_impl_backend$services$subscription_gate_manifest$$$function__17_normalize_subscription_gate_model_id+0x828>
100e91eb8:     	ldr	x8, [x0, #0x8]
100e91ebc:     	ldr	x8, [x8, #0x30]
100e91ec0:     	blr	x8
100e91ec4:     	ldr	x8, [x20]
100e91ec8:     	subs	x8, x8, #0x1
100e91ecc:     	str	x8, [x20]
100e91ed0:     	b.eq	0x100e91ef0 <_impl_backend$services$subscription_gate_manifest$$$function__17_normalize_subscription_gate_model_id+0x854>
100e91ed4:     	str	xzr, [x20, #0x88]
100e91ed8:     	ldr	x8, [x21]
100e91edc:     	subs	x8, x8, #0x1
100e91ee0:     	str	x8, [x21]
100e91ee4:     	b.eq	0x100e91f14 <_impl_backend$services$subscription_gate_manifest$$$function__17_normalize_subscription_gate_model_id+0x878>
100e91ee8:     	cbnz	x23, 0x100e91f28 <_impl_backend$services$subscription_gate_manifest$$$function__17_normalize_subscription_gate_model_id+0x88c>
100e91eec:     	b	0x100e91f48 <_impl_backend$services$subscription_gate_manifest$$$function__17_normalize_subscription_gate_model_id+0x8ac>
100e91ef0:     	ldr	x8, [x20, #0x8]
100e91ef4:     	ldr	x8, [x8, #0x30]
100e91ef8:     	mov	x0, x20
100e91efc:     	blr	x8
100e91f00:     	str	xzr, [x20, #0x88]
100e91f04:     	ldr	x8, [x21]
100e91f08:     	subs	x8, x8, #0x1
100e91f0c:     	str	x8, [x21]
100e91f10:     	b.ne	0x100e91ee8 <_impl_backend$services$subscription_gate_manifest$$$function__17_normalize_subscription_gate_model_id+0x84c>
100e91f14:     	ldr	x8, [x21, #0x8]
100e91f18:     	ldr	x8, [x8, #0x30]
100e91f1c:     	mov	x0, x21
100e91f20:     	blr	x8
100e91f24:     	cbz	x23, 0x100e91f48 <_impl_backend$services$subscription_gate_manifest$$$function__17_normalize_subscription_gate_model_id+0x8ac>
100e91f28:     	ldr	x8, [x23]
100e91f2c:     	subs	x8, x8, #0x1
100e91f30:     	str	x8, [x23]
100e91f34:     	b.ne	0x100e91f48 <_impl_backend$services$subscription_gate_manifest$$$function__17_normalize_subscription_gate_model_id+0x8ac>
100e91f38:     	ldr	x8, [x23, #0x8]
100e91f3c:     	ldr	x8, [x8, #0x30]
100e91f40:     	mov	x0, x23
100e91f44:     	blr	x8
100e91f48:     	cbz	x25, 0x100e91f6c <_impl_backend$services$subscription_gate_manifest$$$function__17_normalize_subscription_gate_model_id+0x8d0>
100e91f4c:     	ldr	x8, [x25]
100e91f50:     	subs	x8, x8, #0x1
100e91f54:     	str	x8, [x25]
100e91f58:     	b.ne	0x100e91f6c <_impl_backend$services$subscription_gate_manifest$$$function__17_normalize_subscription_gate_model_id+0x8d0>
100e91f5c:     	ldr	x8, [x25, #0x8]
100e91f60:     	ldr	x8, [x8, #0x30]
100e91f64:     	mov	x0, x25
100e91f68:     	blr	x8
100e91f6c:     	cbz	x24, 0x100e91bd4 <_impl_backend$services$subscription_gate_manifest$$$function__17_normalize_subscription_gate_model_id+0x538>
100e91f70:     	ldr	x8, [x24]
100e91f74:     	subs	x8, x8, #0x1
100e91f78:     	str	x8, [x24]
100e91f7c:     	b.ne	0x100e91bd4 <_impl_backend$services$subscription_gate_manifest$$$function__17_normalize_subscription_gate_model_id+0x538>
100e91f80:     	ldr	x8, [x24, #0x8]
100e91f84:     	ldr	x8, [x8, #0x30]
100e91f88:     	mov	x0, x24
100e91f8c:     	blr	x8
100e91f90:     	b	0x100e91bd4 <_impl_backend$services$subscription_gate_manifest$$$function__17_normalize_subscription_gate_model_id+0x538>
100e91f94:     	adrp	x8, 0x102625000 <__MergedGlobals.107+0x618>
100e91f98:     	ldr	x1, [x8, #0x6a0]
100e91f9c:     	bl	0x100e7f81c <_GET_STRING_DICT_VALUE>
100e91fa0:     	b	0x100e91fcc <_impl_backend$services$subscription_gate_manifest$$$function__17_normalize_subscription_gate_model_id+0x930>
100e91fa4:     	adrp	x27, 0x102625000 <__MergedGlobals.107+0x618>
100e91fa8:     	add	x27, x27, #0x448
100e91fac:     	ldr	x1, [x27, #0x258]
100e91fb0:     	ldr	x2, [x1, #0x18]
100e91fb4:     	mov	x0, x23
100e91fb8:     	bl	0x10240ecb4 <_Nuitka_Py_unicodekeys_lookup_unicode>
100e91fbc:     	str	x0, [x27]
100e91fc0:     	tbnz	x0, #0x3f, 0x100e91fd0 <_impl_backend$services$subscription_gate_manifest$$$function__17_normalize_subscription_gate_model_id+0x934>
100e91fc4:     	add	x8, x25, x0, lsl #4
100e91fc8:     	ldr	x0, [x8, #0x8]
100e91fcc:     	cbnz	x0, 0x100e91d14 <_impl_backend$services$subscription_gate_manifest$$$function__17_normalize_subscription_gate_model_id+0x678>
100e91fd0:     	sub	x1, x29, #0x70
100e91fd4:     	sub	x2, x29, #0x90
100e91fd8:     	mov	x0, x20
100e91fdc:     	bl	0x1024c4c28 <_impl_backend$services$subscription_gate_manifest$$$function__17_normalize_subscription_gate_model_id.cold.1>
100e91fe0:     	tbz	w0, #0x0, 0x100e91ff4 <_impl_backend$services$subscription_gate_manifest$$$function__17_normalize_subscription_gate_model_id+0x958>
100e91fe4:     	mov	x24, #0x0               ; =0
100e91fe8:     	mov	x25, #0x0               ; =0
100e91fec:     	mov	x23, #0x0               ; =0
100e91ff0:     	b	0x100e91d50 <_impl_backend$services$subscription_gate_manifest$$$function__17_normalize_subscription_gate_model_id+0x6b4>
100e91ff4:     	ldur	x0, [x29, #-0x90]
100e91ff8:     	b	0x100e91d14 <_impl_backend$services$subscription_gate_manifest$$$function__17_normalize_subscription_gate_model_id+0x678>
100e91ffc:     	adrp	x8, 0x102625000 <__MergedGlobals.107+0x618>
100e92000:     	ldr	x1, [x8, #0x6a8]
100e92004:     	bl	0x100e7f81c <_GET_STRING_DICT_VALUE>
100e92008:     	mov	x1, x0
100e9200c:     	cbnz	x1, 0x100e92030 <_impl_backend$services$subscription_gate_manifest$$$function__17_normalize_subscription_gate_model_id+0x994>
100e92010:     	adrp	x8, 0x1025d1000 <_global_constants+0x88>
100e92014:     	add	x8, x8, #0x390
100e92018:     	ldr	x0, [x8]
100e9201c:     	adrp	x23, 0x102625000 <__MergedGlobals.107+0x618>
100e92020:     	ldr	x1, [x23, #0x6a8]
100e92024:     	bl	0x100e7f81c <_GET_STRING_DICT_VALUE>
100e92028:     	mov	x1, x0
100e9202c:     	cbz	x0, 0x100e92578 <_impl_backend$services$subscription_gate_manifest$$$function__17_normalize_subscription_gate_model_id+0xedc>
100e92030:     	adrp	x8, 0x1025d0000 <_Nuitka_Loader_Type+0x30>
100e92034:     	add	x8, x8, #0xf78
100e92038:     	ldr	x2, [x8, #0x160]
100e9203c:     	mov	x0, x20
100e92040:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
100e92044:     	mov	x24, x0
100e92048:     	cbz	x0, 0x100e920c8 <_impl_backend$services$subscription_gate_manifest$$$function__17_normalize_subscription_gate_model_id+0xa2c>
100e9204c:     	mov	w8, #0xd1               ; =209
100e92050:     	str	w8, [x22, #0x28]
100e92054:     	mov	x0, x20
100e92058:     	mov	x1, x24
100e9205c:     	mov	x2, x21
100e92060:     	bl	0x10256a528 <_CALL_FUNCTION_WITH_SINGLE_ARG>
100e92064:     	mov	x23, x0
100e92068:     	ldr	x8, [x24]
100e9206c:     	subs	x8, x8, #0x1
100e92070:     	str	x8, [x24]
100e92074:     	b.ne	0x100e92088 <_impl_backend$services$subscription_gate_manifest$$$function__17_normalize_subscription_gate_model_id+0x9ec>
100e92078:     	ldr	x8, [x24, #0x8]
100e9207c:     	ldr	x8, [x8, #0x30]
100e92080:     	mov	x0, x24
100e92084:     	blr	x8
100e92088:     	cbz	x23, 0x100e920d4 <_impl_backend$services$subscription_gate_manifest$$$function__17_normalize_subscription_gate_model_id+0xa38>
100e9208c:     	mov	x0, x23
100e92090:     	bl	0x100e7fa98 <_CHECK_IF_TRUE>
100e92094:     	cbz	w0, 0x100e920fc <_impl_backend$services$subscription_gate_manifest$$$function__17_normalize_subscription_gate_model_id+0xa60>
100e92098:     	cmn	w0, #0x1
100e9209c:     	b.ne	0x100e92370 <_impl_backend$services$subscription_gate_manifest$$$function__17_normalize_subscription_gate_model_id+0xcd4>
100e920a0:     	mov	x24, #0x0               ; =0
100e920a4:     	mov	x25, #0x0               ; =0
100e920a8:     	ldr	q0, [x20, #0x60]
100e920ac:     	stur	q0, [x29, #-0x70]
100e920b0:     	ldr	x8, [x20, #0x70]
100e920b4:     	stur	x8, [x29, #-0x60]
100e920b8:     	stp	xzr, xzr, [x20, #0x68]
100e920bc:     	str	xzr, [x20, #0x60]
100e920c0:     	mov	w28, #0xd2              ; =210
100e920c4:     	b	0x100e9197c <_impl_backend$services$subscription_gate_manifest$$$function__17_normalize_subscription_gate_model_id+0x2e0>
100e920c8:     	mov	x25, #0x0               ; =0
100e920cc:     	mov	x23, #0x0               ; =0
100e920d0:     	b	0x100e920dc <_impl_backend$services$subscription_gate_manifest$$$function__17_normalize_subscription_gate_model_id+0xa40>
100e920d4:     	mov	x24, #0x0               ; =0
100e920d8:     	mov	x25, #0x0               ; =0
100e920dc:     	ldr	q0, [x20, #0x60]
100e920e0:     	stur	q0, [x29, #-0x70]
100e920e4:     	ldr	x8, [x20, #0x70]
100e920e8:     	stur	x8, [x29, #-0x60]
100e920ec:     	stp	xzr, xzr, [x20, #0x68]
100e920f0:     	str	xzr, [x20, #0x60]
100e920f4:     	mov	w28, #0xd1              ; =209
100e920f8:     	b	0x100e9197c <_impl_backend$services$subscription_gate_manifest$$$function__17_normalize_subscription_gate_model_id+0x2e0>
100e920fc:     	bl	0x100e926ac <_module_var_accessor_backend$services$subscription_gate_manifest$_SUBSCRIPTION_GATE_PREFIX_RULES>
100e92100:     	cbz	x0, 0x100e92688 <_impl_backend$services$subscription_gate_manifest$$$function__17_normalize_subscription_gate_model_id+0xfec>
100e92104:     	bl	0x1024c43b8 <_MAKE_ITERATOR>
100e92108:     	cbz	x0, 0x100e9238c <_impl_backend$services$subscription_gate_manifest$$$function__17_normalize_subscription_gate_model_id+0xcf0>
100e9210c:     	mov	x28, x0
100e92110:     	mov	x8, #0x0                ; =0
100e92114:     	mov	x24, #0x0               ; =0
100e92118:     	mov	x25, #0x0               ; =0
100e9211c:     	str	x0, [sp, #0x30]
100e92120:     	mov	x27, x8
100e92124:     	ldr	x8, [x28, #0x8]
100e92128:     	ldr	x8, [x8, #0xe0]
100e9212c:     	cbz	x8, 0x100e9259c <_impl_backend$services$subscription_gate_manifest$$$function__17_normalize_subscription_gate_model_id+0xf00>
100e92130:     	mov	x0, x28
100e92134:     	blr	x8
100e92138:     	cbz	x0, 0x100e925ac <_impl_backend$services$subscription_gate_manifest$$$function__17_normalize_subscription_gate_model_id+0xf10>
100e9213c:     	cbz	x27, 0x100e9216c <_impl_backend$services$subscription_gate_manifest$$$function__17_normalize_subscription_gate_model_id+0xad0>
100e92140:     	mov	x9, x27
100e92144:     	ldr	x8, [x27]
100e92148:     	subs	x8, x8, #0x1
100e9214c:     	str	x8, [x27]
100e92150:     	b.ne	0x100e9216c <_impl_backend$services$subscription_gate_manifest$$$function__17_normalize_subscription_gate_model_id+0xad0>
100e92154:     	ldr	x8, [x9, #0x8]
100e92158:     	ldr	x8, [x8, #0x30]
100e9215c:     	mov	x27, x0
100e92160:     	mov	x0, x9
100e92164:     	blr	x8
100e92168:     	mov	x0, x27
100e9216c:     	str	x0, [sp, #0x28]
100e92170:     	bl	0x1024c44b8 <_MAKE_UNPACK_ITERATOR>
100e92174:     	cbz	x0, 0x100e923d0 <_impl_backend$services$subscription_gate_manifest$$$function__17_normalize_subscription_gate_model_id+0xd34>
100e92178:     	mov	x28, x0
100e9217c:     	sub	x1, x29, #0x70
100e92180:     	mov	x0, x20
100e92184:     	mov	x2, x28
100e92188:     	mov	w3, #0x0                ; =0
100e9218c:     	bl	0x100e836b0 <_UNPACK_NEXT>
100e92190:     	str	x0, [sp, #0x38]
100e92194:     	cbz	x0, 0x100e923f8 <_impl_backend$services$subscription_gate_manifest$$$function__17_normalize_subscription_gate_model_id+0xd5c>
100e92198:     	sub	x1, x29, #0x70
100e9219c:     	mov	x0, x20
100e921a0:     	mov	x2, x28
100e921a4:     	mov	w3, #0x1                ; =1
100e921a8:     	bl	0x100e836b0 <_UNPACK_NEXT>
100e921ac:     	mov	x27, x0
100e921b0:     	cbz	x0, 0x100e923fc <_impl_backend$services$subscription_gate_manifest$$$function__17_normalize_subscription_gate_model_id+0xd60>
100e921b4:     	sub	x1, x29, #0x70
100e921b8:     	mov	x0, x20
100e921bc:     	mov	x2, x28
100e921c0:     	bl	0x100e83718 <_UNPACK_ITERATOR_CHECK>
100e921c4:     	tbz	w0, #0x0, 0x100e923fc <_impl_backend$services$subscription_gate_manifest$$$function__17_normalize_subscription_gate_model_id+0xd60>
100e921c8:     	ldr	x8, [x28]
100e921cc:     	subs	x8, x8, #0x1
100e921d0:     	str	x8, [x28]
100e921d4:     	b.ne	0x100e921e8 <_impl_backend$services$subscription_gate_manifest$$$function__17_normalize_subscription_gate_model_id+0xb4c>
100e921d8:     	ldr	x8, [x28, #0x8]
100e921dc:     	ldr	x8, [x8, #0x30]
100e921e0:     	mov	x0, x28
100e921e4:     	blr	x8
100e921e8:     	ldr	x28, [sp, #0x38]
100e921ec:     	ldr	x8, [x28]
100e921f0:     	add	x8, x8, #0x1
100e921f4:     	str	x8, [x28]
100e921f8:     	cbz	x25, 0x100e9221c <_impl_backend$services$subscription_gate_manifest$$$function__17_normalize_subscription_gate_model_id+0xb80>
100e921fc:     	ldr	x8, [x25]
100e92200:     	subs	x8, x8, #0x1
100e92204:     	str	x8, [x25]
100e92208:     	b.ne	0x100e9221c <_impl_backend$services$subscription_gate_manifest$$$function__17_normalize_subscription_gate_model_id+0xb80>
100e9220c:     	ldr	x8, [x25, #0x8]
100e92210:     	ldr	x8, [x8, #0x30]
100e92214:     	mov	x0, x25
100e92218:     	blr	x8
100e9221c:     	ldr	x8, [x28]
100e92220:     	subs	x8, x8, #0x1
100e92224:     	str	x8, [x28]
100e92228:     	ldr	x28, [sp, #0x30]
100e9222c:     	b.ne	0x100e92240 <_impl_backend$services$subscription_gate_manifest$$$function__17_normalize_subscription_gate_model_id+0xba4>
100e92230:     	ldr	x0, [sp, #0x38]
100e92234:     	ldr	x8, [x0, #0x8]
100e92238:     	ldr	x8, [x8, #0x30]
100e9223c:     	blr	x8
100e92240:     	ldr	x8, [x27]
100e92244:     	add	x8, x8, #0x1
100e92248:     	str	x8, [x27]
100e9224c:     	cbz	x24, 0x100e92270 <_impl_backend$services$subscription_gate_manifest$$$function__17_normalize_subscription_gate_model_id+0xbd4>
100e92250:     	ldr	x8, [x24]
100e92254:     	subs	x8, x8, #0x1
100e92258:     	str	x8, [x24]
100e9225c:     	b.ne	0x100e92270 <_impl_backend$services$subscription_gate_manifest$$$function__17_normalize_subscription_gate_model_id+0xbd4>
100e92260:     	ldr	x8, [x24, #0x8]
100e92264:     	ldr	x8, [x8, #0x30]
100e92268:     	mov	x0, x24
100e9226c:     	blr	x8
100e92270:     	ldr	x8, [x27]
100e92274:     	subs	x8, x8, #0x1
100e92278:     	str	x8, [x27]
100e9227c:     	b.ne	0x100e92290 <_impl_backend$services$subscription_gate_manifest$$$function__17_normalize_subscription_gate_model_id+0xbf4>
100e92280:     	ldr	x8, [x27, #0x8]
100e92284:     	ldr	x8, [x8, #0x30]
100e92288:     	mov	x0, x27
100e9228c:     	blr	x8
100e92290:     	adrp	x8, 0x102625000 <__MergedGlobals.107+0x618>
100e92294:     	ldr	x2, [x8, #0x658]
100e92298:     	mov	x0, x20
100e9229c:     	mov	x1, x21
100e922a0:     	bl	0x10240fec4 <_LOOKUP_ATTRIBUTE>
100e922a4:     	cbz	x0, 0x100e923b4 <_impl_backend$services$subscription_gate_manifest$$$function__17_normalize_subscription_gate_model_id+0xd18>
100e922a8:     	mov	x25, x0
100e922ac:     	mov	w8, #0xd5               ; =213
100e922b0:     	str	w8, [x22, #0x28]
100e922b4:     	mov	x0, x20
100e922b8:     	mov	x1, x25
100e922bc:     	ldr	x2, [sp, #0x38]
100e922c0:     	bl	0x10256a528 <_CALL_FUNCTION_WITH_SINGLE_ARG>
100e922c4:     	mov	x24, x0
100e922c8:     	ldr	x8, [x25]
100e922cc:     	subs	x8, x8, #0x1
100e922d0:     	str	x8, [x25]
100e922d4:     	b.ne	0x100e922e8 <_impl_backend$services$subscription_gate_manifest$$$function__17_normalize_subscription_gate_model_id+0xc4c>
100e922d8:     	ldr	x8, [x25, #0x8]
100e922dc:     	ldr	x8, [x8, #0x30]
100e922e0:     	mov	x0, x25
100e922e4:     	blr	x8
100e922e8:     	cbz	x24, 0x100e923b4 <_impl_backend$services$subscription_gate_manifest$$$function__17_normalize_subscription_gate_model_id+0xd18>
100e922ec:     	mov	x0, x24
100e922f0:     	bl	0x100e7fa98 <_CHECK_IF_TRUE>
100e922f4:     	cmn	w0, #0x1
100e922f8:     	b.eq	0x100e924bc <_impl_backend$services$subscription_gate_manifest$$$function__17_normalize_subscription_gate_model_id+0xe20>
100e922fc:     	ldr	x8, [x24]
100e92300:     	subs	x8, x8, #0x1
100e92304:     	str	x8, [x24]
100e92308:     	b.ne	0x100e92324 <_impl_backend$services$subscription_gate_manifest$$$function__17_normalize_subscription_gate_model_id+0xc88>
100e9230c:     	ldr	x8, [x24, #0x8]
100e92310:     	ldr	x8, [x8, #0x30]
100e92314:     	mov	x25, x0
100e92318:     	mov	x0, x24
100e9231c:     	blr	x8
100e92320:     	mov	x0, x25
100e92324:     	cbnz	w0, 0x100e92520 <_impl_backend$services$subscription_gate_manifest$$$function__17_normalize_subscription_gate_model_id+0xe84>
100e92328:     	mov	x0, x20
100e9232c:     	bl	0x100e81e78 <_CONSIDER_THREADING>
100e92330:     	ldr	x9, [sp, #0x28]
100e92334:     	mov	x8, x9
100e92338:     	mov	x24, x27
100e9233c:     	ldr	x10, [sp, #0x38]
100e92340:     	mov	x25, x10
100e92344:     	tbnz	w0, #0x0, 0x100e92120 <_impl_backend$services$subscription_gate_manifest$$$function__17_normalize_subscription_gate_model_id+0xa84>
100e92348:     	ldr	q0, [x20, #0x60]
100e9234c:     	stur	q0, [x29, #-0x70]
100e92350:     	ldr	x8, [x20, #0x70]
100e92354:     	stur	x8, [x29, #-0x60]
100e92358:     	stp	xzr, xzr, [x20, #0x68]
100e9235c:     	str	xzr, [x20, #0x60]
100e92360:     	mov	w28, #0xd4              ; =212
100e92364:     	mov	x24, x27
100e92368:     	mov	x25, x10
100e9236c:     	b	0x100e92504 <_impl_backend$services$subscription_gate_manifest$$$function__17_normalize_subscription_gate_model_id+0xe68>
100e92370:     	mov	x24, #0x0               ; =0
100e92374:     	mov	x25, #0x0               ; =0
100e92378:     	ldr	x8, [x23]
100e9237c:     	add	x8, x8, #0x1
100e92380:     	str	x8, [x23]
100e92384:     	mov	x27, x23
100e92388:     	b	0x100e91e84 <_impl_backend$services$subscription_gate_manifest$$$function__17_normalize_subscription_gate_model_id+0x7e8>
100e9238c:     	mov	x24, #0x0               ; =0
100e92390:     	mov	x25, #0x0               ; =0
100e92394:     	ldr	q0, [x20, #0x60]
100e92398:     	stur	q0, [x29, #-0x70]
100e9239c:     	ldr	x8, [x20, #0x70]
100e923a0:     	stur	x8, [x29, #-0x60]
100e923a4:     	stp	xzr, xzr, [x20, #0x68]
100e923a8:     	str	xzr, [x20, #0x60]
100e923ac:     	mov	w28, #0xd4              ; =212
100e923b0:     	b	0x100e9197c <_impl_backend$services$subscription_gate_manifest$$$function__17_normalize_subscription_gate_model_id+0x2e0>
100e923b4:     	ldr	q0, [x20, #0x60]
100e923b8:     	stur	q0, [x29, #-0x70]
100e923bc:     	ldr	x8, [x20, #0x70]
100e923c0:     	stur	x8, [x29, #-0x60]
100e923c4:     	stp	xzr, xzr, [x20, #0x68]
100e923c8:     	str	xzr, [x20, #0x60]
100e923cc:     	b	0x100e924f4 <_impl_backend$services$subscription_gate_manifest$$$function__17_normalize_subscription_gate_model_id+0xe58>
100e923d0:     	ldr	q0, [x20, #0x60]
100e923d4:     	stur	q0, [x29, #-0x70]
100e923d8:     	ldr	x8, [x20, #0x70]
100e923dc:     	stur	x8, [x29, #-0x60]
100e923e0:     	stp	xzr, xzr, [x20, #0x68]
100e923e4:     	str	xzr, [x20, #0x60]
100e923e8:     	str	x8, [sp, #0x90]
100e923ec:     	ldur	q0, [x29, #-0x70]
100e923f0:     	str	q0, [sp, #0x80]
100e923f4:     	b	0x100e924a0 <_impl_backend$services$subscription_gate_manifest$$$function__17_normalize_subscription_gate_model_id+0xe04>
100e923f8:     	mov	x27, #0x0               ; =0
100e923fc:     	ldr	x9, [sp, #0x28]
100e92400:     	ldur	q0, [x29, #-0x70]
100e92404:     	stur	q0, [x29, #-0x90]
100e92408:     	ldur	x8, [x29, #-0x60]
100e9240c:     	stur	x8, [x29, #-0x80]
100e92410:     	stp	xzr, xzr, [x29, #-0x68]
100e92414:     	stur	xzr, [x29, #-0x70]
100e92418:     	ldr	x8, [x28]
100e9241c:     	subs	x8, x8, #0x1
100e92420:     	str	x8, [x28]
100e92424:     	b.ne	0x100e9243c <_impl_backend$services$subscription_gate_manifest$$$function__17_normalize_subscription_gate_model_id+0xda0>
100e92428:     	ldr	x8, [x28, #0x8]
100e9242c:     	ldr	x8, [x8, #0x30]
100e92430:     	mov	x0, x28
100e92434:     	blr	x8
100e92438:     	ldr	x9, [sp, #0x28]
100e9243c:     	ldur	q0, [x29, #-0x90]
100e92440:     	str	q0, [sp, #0x80]
100e92444:     	ldur	x8, [x29, #-0x80]
100e92448:     	str	x8, [sp, #0x90]
100e9244c:     	stp	xzr, xzr, [x29, #-0x68]
100e92450:     	stur	xzr, [x29, #-0x70]
100e92454:     	ldr	x0, [sp, #0x38]
100e92458:     	cbz	x0, 0x100e9247c <_impl_backend$services$subscription_gate_manifest$$$function__17_normalize_subscription_gate_model_id+0xde0>
100e9245c:     	ldr	x8, [x0]
100e92460:     	subs	x8, x8, #0x1
100e92464:     	str	x8, [x0]
100e92468:     	b.ne	0x100e9247c <_impl_backend$services$subscription_gate_manifest$$$function__17_normalize_subscription_gate_model_id+0xde0>
100e9246c:     	ldr	x8, [x0, #0x8]
100e92470:     	ldr	x8, [x8, #0x30]
100e92474:     	blr	x8
100e92478:     	ldr	x9, [sp, #0x28]
100e9247c:     	cbz	x27, 0x100e924a4 <_impl_backend$services$subscription_gate_manifest$$$function__17_normalize_subscription_gate_model_id+0xe08>
100e92480:     	ldr	x8, [x27]
100e92484:     	subs	x8, x8, #0x1
100e92488:     	str	x8, [x27]
100e9248c:     	b.ne	0x100e924a4 <_impl_backend$services$subscription_gate_manifest$$$function__17_normalize_subscription_gate_model_id+0xe08>
100e92490:     	ldr	x8, [x27, #0x8]
100e92494:     	ldr	x8, [x8, #0x30]
100e92498:     	mov	x0, x27
100e9249c:     	blr	x8
100e924a0:     	ldr	x9, [sp, #0x28]
100e924a4:     	ldr	q0, [sp, #0x80]
100e924a8:     	stur	q0, [x29, #-0x70]
100e924ac:     	ldr	x8, [sp, #0x90]
100e924b0:     	stur	x8, [x29, #-0x60]
100e924b4:     	mov	w28, #0xd4              ; =212
100e924b8:     	b	0x100e92504 <_impl_backend$services$subscription_gate_manifest$$$function__17_normalize_subscription_gate_model_id+0xe68>
100e924bc:     	ldr	q0, [x20, #0x60]
100e924c0:     	stur	q0, [x29, #-0x70]
100e924c4:     	ldr	x8, [x20, #0x70]
100e924c8:     	stur	x8, [x29, #-0x60]
100e924cc:     	stp	xzr, xzr, [x20, #0x68]
100e924d0:     	str	xzr, [x20, #0x60]
100e924d4:     	ldr	x8, [x24]
100e924d8:     	subs	x8, x8, #0x1
100e924dc:     	str	x8, [x24]
100e924e0:     	b.ne	0x100e924f4 <_impl_backend$services$subscription_gate_manifest$$$function__17_normalize_subscription_gate_model_id+0xe58>
100e924e4:     	ldr	x8, [x24, #0x8]
100e924e8:     	ldr	x8, [x8, #0x30]
100e924ec:     	mov	x0, x24
100e924f0:     	blr	x8
100e924f4:     	mov	w28, #0xd5              ; =213
100e924f8:     	mov	x24, x27
100e924fc:     	ldr	x25, [sp, #0x38]
100e92500:     	ldr	x9, [sp, #0x28]
100e92504:     	ldur	q0, [x29, #-0x70]
100e92508:     	str	q0, [sp, #0x60]
100e9250c:     	ldur	x8, [x29, #-0x60]
100e92510:     	str	x8, [sp, #0x70]
100e92514:     	stp	xzr, xzr, [x29, #-0x68]
100e92518:     	stur	xzr, [x29, #-0x70]
100e9251c:     	b	0x100e92634 <_impl_backend$services$subscription_gate_manifest$$$function__17_normalize_subscription_gate_model_id+0xf98>
100e92520:     	ldr	x8, [x27]
100e92524:     	add	x8, x8, #0x1
100e92528:     	str	x8, [x27]
100e9252c:     	ldr	x0, [sp, #0x28]
100e92530:     	ldr	x8, [x0]
100e92534:     	subs	x8, x8, #0x1
100e92538:     	str	x8, [x0]
100e9253c:     	b.ne	0x100e9254c <_impl_backend$services$subscription_gate_manifest$$$function__17_normalize_subscription_gate_model_id+0xeb0>
100e92540:     	ldr	x8, [x0, #0x8]
100e92544:     	ldr	x8, [x8, #0x30]
100e92548:     	blr	x8
100e9254c:     	ldr	x8, [x28]
100e92550:     	subs	x8, x8, #0x1
100e92554:     	str	x8, [x28]
100e92558:     	b.ne	0x100e9256c <_impl_backend$services$subscription_gate_manifest$$$function__17_normalize_subscription_gate_model_id+0xed0>
100e9255c:     	ldr	x8, [x28, #0x8]
100e92560:     	ldr	x8, [x8, #0x30]
100e92564:     	mov	x0, x28
100e92568:     	blr	x8
100e9256c:     	mov	x24, x27
100e92570:     	ldr	x25, [sp, #0x38]
100e92574:     	b	0x100e91e84 <_impl_backend$services$subscription_gate_manifest$$$function__17_normalize_subscription_gate_model_id+0x7e8>
100e92578:     	ldr	x2, [x23, #0x6a8]
100e9257c:     	sub	x1, x29, #0x70
100e92580:     	mov	x0, x20
100e92584:     	bl	0x10256ea78 <_RAISE_CURRENT_EXCEPTION_NAME_ERROR>
100e92588:     	mov	x24, #0x0               ; =0
100e9258c:     	mov	x25, #0x0               ; =0
100e92590:     	mov	x23, #0x0               ; =0
100e92594:     	mov	w28, #0xd1              ; =209
100e92598:     	b	0x100e9197c <_impl_backend$services$subscription_gate_manifest$$$function__17_normalize_subscription_gate_model_id+0x2e0>
100e9259c:     	adrp	x0, 0x102599000 <dyld_stub_binder+0x102599000>
100e925a0:     	add	x0, x0, #0x9c7
100e925a4:     	mov	x1, x28
100e925a8:     	bl	0x102406f00 <_SET_CURRENT_EXCEPTION_TYPE_COMPLAINT>
100e925ac:     	mov	x0, x20
100e925b0:     	bl	0x100e81c90 <_CHECK_AND_CLEAR_STOP_ITERATION_OCCURRED>
100e925b4:     	tbz	w0, #0x0, 0x100e92600 <_impl_backend$services$subscription_gate_manifest$$$function__17_normalize_subscription_gate_model_id+0xf64>
100e925b8:     	cbz	x27, 0x100e925dc <_impl_backend$services$subscription_gate_manifest$$$function__17_normalize_subscription_gate_model_id+0xf40>
100e925bc:     	mov	x0, x27
100e925c0:     	ldr	x8, [x27]
100e925c4:     	subs	x8, x8, #0x1
100e925c8:     	str	x8, [x27]
100e925cc:     	b.ne	0x100e925dc <_impl_backend$services$subscription_gate_manifest$$$function__17_normalize_subscription_gate_model_id+0xf40>
100e925d0:     	ldr	x8, [x0, #0x8]
100e925d4:     	ldr	x8, [x8, #0x30]
100e925d8:     	blr	x8
100e925dc:     	ldr	x8, [x28]
100e925e0:     	subs	x8, x8, #0x1
100e925e4:     	str	x8, [x28]
100e925e8:     	b.ne	0x100e91d64 <_impl_backend$services$subscription_gate_manifest$$$function__17_normalize_subscription_gate_model_id+0x6c8>
100e925ec:     	ldr	x8, [x28, #0x8]
100e925f0:     	ldr	x8, [x8, #0x30]
100e925f4:     	mov	x0, x28
100e925f8:     	blr	x8
100e925fc:     	b	0x100e91d64 <_impl_backend$services$subscription_gate_manifest$$$function__17_normalize_subscription_gate_model_id+0x6c8>
100e92600:     	ldr	q0, [x20, #0x60]
100e92604:     	stur	q0, [x29, #-0x70]
100e92608:     	ldr	x8, [x20, #0x70]
100e9260c:     	stp	xzr, xzr, [x20, #0x68]
100e92610:     	str	xzr, [x20, #0x60]
100e92614:     	str	x8, [sp, #0x70]
100e92618:     	ldur	q0, [x29, #-0x70]
100e9261c:     	str	q0, [sp, #0x60]
100e92620:     	stp	xzr, xzr, [x29, #-0x68]
100e92624:     	stur	xzr, [x29, #-0x70]
100e92628:     	mov	w28, #0xd4              ; =212
100e9262c:     	mov	x9, x27
100e92630:     	cbz	x27, 0x100e92654 <_impl_backend$services$subscription_gate_manifest$$$function__17_normalize_subscription_gate_model_id+0xfb8>
100e92634:     	ldr	x8, [x9]
100e92638:     	subs	x8, x8, #0x1
100e9263c:     	str	x8, [x9]
100e92640:     	b.ne	0x100e92654 <_impl_backend$services$subscription_gate_manifest$$$function__17_normalize_subscription_gate_model_id+0xfb8>
100e92644:     	ldr	x8, [x9, #0x8]
100e92648:     	ldr	x8, [x8, #0x30]
100e9264c:     	mov	x0, x9
100e92650:     	blr	x8
100e92654:     	ldr	x0, [sp, #0x30]
100e92658:     	ldr	x8, [x0]
100e9265c:     	subs	x8, x8, #0x1
100e92660:     	str	x8, [x0]
100e92664:     	b.ne	0x100e92674 <_impl_backend$services$subscription_gate_manifest$$$function__17_normalize_subscription_gate_model_id+0xfd8>
100e92668:     	ldr	x8, [x0, #0x8]
100e9266c:     	ldr	x8, [x8, #0x30]
100e92670:     	blr	x8
100e92674:     	ldr	q0, [sp, #0x60]
100e92678:     	stur	q0, [x29, #-0x70]
100e9267c:     	ldr	x8, [sp, #0x70]
100e92680:     	stur	x8, [x29, #-0x60]
100e92684:     	b	0x100e9197c <_impl_backend$services$subscription_gate_manifest$$$function__17_normalize_subscription_gate_model_id+0x2e0>
100e92688:     	adrp	x8, 0x102625000 <__MergedGlobals.107+0x618>
100e9268c:     	ldr	x2, [x8, #0x6b0]
100e92690:     	sub	x1, x29, #0x70
100e92694:     	mov	x0, x20
100e92698:     	bl	0x10256ea78 <_RAISE_CURRENT_EXCEPTION_NAME_ERROR>
100e9269c:     	mov	x24, #0x0               ; =0
100e926a0:     	mov	x25, #0x0               ; =0
100e926a4:     	mov	w28, #0xd4              ; =212
100e926a8:     	b	0x100e9197c <_impl_backend$services$subscription_gate_manifest$$$function__17_normalize_subscription_gate_model_id+0x2e0>

00000001024c478c <_impl_backend$services$subscription_gate_manifest$$$function__3__legacy_alias_tuple.cold.1>:
1024c478c:     	sub	sp, sp, #0x40
1024c4790:     	stp	x22, x21, [sp, #0x10]
1024c4794:     	stp	x20, x19, [sp, #0x20]
1024c4798:     	stp	x29, x30, [sp, #0x30]
1024c479c:     	add	x29, sp, #0x30
1024c47a0:     	bl	0x100e92940 <_OUTLINED_FUNCTION_20>
1024c47a4:     	cbz	x0, 0x1024c47c8 <_impl_backend$services$subscription_gate_manifest$$$function__3__legacy_alias_tuple.cold.1+0x3c>
1024c47a8:     	mov	x22, x2
1024c47ac:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
1024c47b0:     	ldr	x8, [x8, #0x198]
1024c47b4:     	ldr	x1, [x8]
1024c47b8:     	bl	0x100e81f14 <_EXCEPTION_MATCH_BOOL_SINGLE>
1024c47bc:     	cbz	w0, 0x1024c47fc <_impl_backend$services$subscription_gate_manifest$$$function__3__legacy_alias_tuple.cold.1+0x70>
1024c47c0:     	mov	x0, x22
1024c47c4:     	bl	0x100e838a4 <_CLEAR_ERROR_OCCURRED>
1024c47c8:     	mov	w8, #0x1                ; =1
1024c47cc:     	mov	w9, #0x2                ; =2
1024c47d0:     	stp	x9, x8, [sp]
1024c47d4:     	adrp	x0, 0x102599000 <dyld_stub_binder+0x102599000>
1024c47d8:     	add	x0, x0, #0xa98
1024c47dc:     	bl	0x102592e8c <dyld_stub_binder+0x102592e8c>
1024c47e0:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
1024c47e4:     	ldr	x8, [x8, #0x1e8]
1024c47e8:     	ldr	x8, [x8]
1024c47ec:     	bl	0x100e927e0 <_OUTLINED_FUNCTION_1>
1024c47f0:     	stp	x8, x0, [x20]
1024c47f4:     	str	xzr, [x20, #0x10]
1024c47f8:     	b	0x1024c4800 <_impl_backend$services$subscription_gate_manifest$$$function__3__legacy_alias_tuple.cold.1+0x74>
1024c47fc:     	bl	0x100e928b0 <_OUTLINED_FUNCTION_11>
1024c4800:     	str	xzr, [x19]
1024c4804:     	ldp	x29, x30, [sp, #0x30]
1024c4808:     	b	0x100e927d0 <_OUTLINED_FUNCTION_0>

00000001024c480c <_impl_backend$services$subscription_gate_manifest$$$function__3__legacy_alias_tuple.cold.2>:
1024c480c:     	sub	sp, sp, #0x40
1024c4810:     	stp	x22, x21, [sp, #0x10]
1024c4814:     	stp	x20, x19, [sp, #0x20]
1024c4818:     	stp	x29, x30, [sp, #0x30]
1024c481c:     	add	x29, sp, #0x30
1024c4820:     	bl	0x100e92940 <_OUTLINED_FUNCTION_20>
1024c4824:     	cbz	x0, 0x1024c4848 <_impl_backend$services$subscription_gate_manifest$$$function__3__legacy_alias_tuple.cold.2+0x3c>
1024c4828:     	mov	x22, x2
1024c482c:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
1024c4830:     	ldr	x8, [x8, #0x198]
1024c4834:     	ldr	x1, [x8]
1024c4838:     	bl	0x100e81f14 <_EXCEPTION_MATCH_BOOL_SINGLE>
1024c483c:     	cbz	w0, 0x1024c4878 <_impl_backend$services$subscription_gate_manifest$$$function__3__legacy_alias_tuple.cold.2+0x6c>
1024c4840:     	mov	x0, x22
1024c4844:     	bl	0x100e838a4 <_CLEAR_ERROR_OCCURRED>
1024c4848:     	mov	w8, #0x2                ; =2
1024c484c:     	stp	x8, xzr, [sp]
1024c4850:     	adrp	x0, 0x102599000 <dyld_stub_binder+0x102599000>
1024c4854:     	add	x0, x0, #0xa98
1024c4858:     	bl	0x102592e8c <dyld_stub_binder+0x102592e8c>
1024c485c:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
1024c4860:     	ldr	x8, [x8, #0x1e8]
1024c4864:     	ldr	x8, [x8]
1024c4868:     	bl	0x100e927e0 <_OUTLINED_FUNCTION_1>
1024c486c:     	stp	x8, x0, [x20]
1024c4870:     	str	xzr, [x20, #0x10]
1024c4874:     	b	0x1024c487c <_impl_backend$services$subscription_gate_manifest$$$function__3__legacy_alias_tuple.cold.2+0x70>
1024c4878:     	bl	0x100e928b0 <_OUTLINED_FUNCTION_11>
1024c487c:     	str	xzr, [x19]
1024c4880:     	ldp	x29, x30, [sp, #0x30]
1024c4884:     	b	0x100e927d0 <_OUTLINED_FUNCTION_0>

00000001024c4978 <_impl_backend$services$subscription_gate_manifest$$$function__4__load_subscription_gate_document.cold.1>:
1024c4978:     	sub	sp, sp, #0x50
1024c497c:     	stp	x24, x23, [sp, #0x10]
1024c4980:     	stp	x22, x21, [sp, #0x20]
1024c4984:     	stp	x20, x19, [sp, #0x30]
1024c4988:     	stp	x29, x30, [sp, #0x40]
1024c498c:     	add	x29, sp, #0x40
1024c4990:     	mov	x21, x2
1024c4994:     	mov	x19, x1
1024c4998:     	mov	x20, x0
1024c499c:     	adrp	x8, 0x1025d1000 <_global_constants+0x88>
1024c49a0:     	add	x8, x8, #0x390
1024c49a4:     	ldr	x22, [x8]
1024c49a8:     	adrp	x24, 0x102625000 <__MergedGlobals.107+0x618>
1024c49ac:     	ldr	x23, [x24, #0x4e8]
1024c49b0:     	ldr	x2, [x23, #0x18]
1024c49b4:     	cmn	x2, #0x1
1024c49b8:     	b.ne	0x1024c49d4 <_impl_backend$services$subscription_gate_manifest$$$function__4__load_subscription_gate_document.cold.1+0x5c>
1024c49bc:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
1024c49c0:     	ldr	x8, [x8, #0x2c0]
1024c49c4:     	ldr	x8, [x8, #0x78]
1024c49c8:     	mov	x0, x23
1024c49cc:     	blr	x8
1024c49d0:     	mov	x2, x0
1024c49d4:     	ldr	x8, [x22, #0x20]
1024c49d8:     	ldrb	w8, [x8, #0xa]
1024c49dc:     	cbz	w8, 0x1024c4a18 <_impl_backend$services$subscription_gate_manifest$$$function__4__load_subscription_gate_document.cold.1+0xa0>
1024c49e0:     	bl	0x100e9281c <_OUTLINED_FUNCTION_5>
1024c49e4:     	bl	0x10240ee48 <_Nuitka_PyDictLookupStr>
1024c49e8:     	ldr	x8, [sp, #0x8]
1024c49ec:     	cbz	x8, 0x1024c4a04 <_impl_backend$services$subscription_gate_manifest$$$function__4__load_subscription_gate_document.cold.1+0x8c>
1024c49f0:     	ldr	x8, [x8]
1024c49f4:     	str	x8, [x21]
1024c49f8:     	cbz	x8, 0x1024c4a04 <_impl_backend$services$subscription_gate_manifest$$$function__4__load_subscription_gate_document.cold.1+0x8c>
1024c49fc:     	mov	w0, #0x0                ; =0
1024c4a00:     	b	0x1024c4a10 <_impl_backend$services$subscription_gate_manifest$$$function__4__load_subscription_gate_document.cold.1+0x98>
1024c4a04:     	ldr	x2, [x24, #0x4e8]
1024c4a08:     	bl	0x100e92918 <_OUTLINED_FUNCTION_16>
1024c4a0c:     	mov	w0, #0x1                ; =1
1024c4a10:     	ldp	x29, x30, [sp, #0x40]
1024c4a14:     	b	0x100e92878 <_OUTLINED_FUNCTION_8>
1024c4a18:     	bl	0x100e9281c <_OUTLINED_FUNCTION_5>
1024c4a1c:     	bl	0x10256bc04 <_Nuitka_PyDictLookup>
1024c4a20:     	b	0x1024c49e8 <_impl_backend$services$subscription_gate_manifest$$$function__4__load_subscription_gate_document.cold.1+0x70>

00000001024c4b48 <_impl_backend$services$subscription_gate_manifest$$$function__15__build_alias_map.cold.1>:
1024c4b48:     	stp	x20, x19, [sp, #-0x20]!
1024c4b4c:     	stp	x29, x30, [sp, #0x10]
1024c4b50:     	add	x29, sp, #0x10
1024c4b54:     	bl	0x100e9280c <_OUTLINED_FUNCTION_4>
1024c4b58:     	str	x8, [x0]
1024c4b5c:     	b.ne	0x1024c4b64 <_impl_backend$services$subscription_gate_manifest$$$function__15__build_alias_map.cold.1+0x1c>
1024c4b60:     	bl	0x100e927f0 <_OUTLINED_FUNCTION_2>
1024c4b64:     	adrp	x8, 0x1025d0000 <_Nuitka_Loader_Type+0x30>
1024c4b68:     	add	x8, x8, #0xf78
1024c4b6c:     	ldr	x8, [x8]
1024c4b70:     	str	x8, [x19]
1024c4b74:     	bl	0x100e927e0 <_OUTLINED_FUNCTION_1>
1024c4b78:     	ldp	x29, x30, [sp, #0x10]
1024c4b7c:     	b	0x100e928a8 <_OUTLINED_FUNCTION_10>

00000001024c4b80 <_impl_backend$services$subscription_gate_manifest$$$function__15__build_alias_map.cold.2>:
1024c4b80:     	stp	x20, x19, [sp, #-0x20]!
1024c4b84:     	stp	x29, x30, [sp, #0x10]
1024c4b88:     	add	x29, sp, #0x10
1024c4b8c:     	bl	0x100e9280c <_OUTLINED_FUNCTION_4>
1024c4b90:     	str	x8, [x0]
1024c4b94:     	b.ne	0x1024c4b9c <_impl_backend$services$subscription_gate_manifest$$$function__15__build_alias_map.cold.2+0x1c>
1024c4b98:     	bl	0x100e927f0 <_OUTLINED_FUNCTION_2>
1024c4b9c:     	adrp	x8, 0x1025d0000 <_Nuitka_Loader_Type+0x30>
1024c4ba0:     	add	x8, x8, #0xf78
1024c4ba4:     	ldr	x8, [x8]
1024c4ba8:     	str	x8, [x19]
1024c4bac:     	bl	0x100e927e0 <_OUTLINED_FUNCTION_1>
1024c4bb0:     	ldp	x29, x30, [sp, #0x10]
1024c4bb4:     	b	0x100e928a8 <_OUTLINED_FUNCTION_10>

00000001024c4bb8 <_impl_backend$services$subscription_gate_manifest$$$function__15__build_alias_map.cold.3>:
1024c4bb8:     	stp	x20, x19, [sp, #-0x20]!
1024c4bbc:     	stp	x29, x30, [sp, #0x10]
1024c4bc0:     	add	x29, sp, #0x10
1024c4bc4:     	bl	0x100e9280c <_OUTLINED_FUNCTION_4>
1024c4bc8:     	str	x8, [x0]
1024c4bcc:     	b.ne	0x1024c4bd4 <_impl_backend$services$subscription_gate_manifest$$$function__15__build_alias_map.cold.3+0x1c>
1024c4bd0:     	bl	0x100e927f0 <_OUTLINED_FUNCTION_2>
1024c4bd4:     	adrp	x8, 0x1025d0000 <_Nuitka_Loader_Type+0x30>
1024c4bd8:     	add	x8, x8, #0xf78
1024c4bdc:     	ldr	x8, [x8]
1024c4be0:     	str	x8, [x19]
1024c4be4:     	bl	0x100e927e0 <_OUTLINED_FUNCTION_1>
1024c4be8:     	ldp	x29, x30, [sp, #0x10]
1024c4bec:     	b	0x100e928a8 <_OUTLINED_FUNCTION_10>

00000001024c4bf0 <_impl_backend$services$subscription_gate_manifest$$$function__16__build_prefix_rules.cold.1>:
1024c4bf0:     	stp	x20, x19, [sp, #-0x20]!
1024c4bf4:     	stp	x29, x30, [sp, #0x10]
1024c4bf8:     	add	x29, sp, #0x10
1024c4bfc:     	bl	0x100e9280c <_OUTLINED_FUNCTION_4>
1024c4c00:     	str	x8, [x0]
1024c4c04:     	b.ne	0x1024c4c0c <_impl_backend$services$subscription_gate_manifest$$$function__16__build_prefix_rules.cold.1+0x1c>
1024c4c08:     	bl	0x100e927f0 <_OUTLINED_FUNCTION_2>
1024c4c0c:     	adrp	x8, 0x1025d0000 <_Nuitka_Loader_Type+0x30>
1024c4c10:     	add	x8, x8, #0xf78
1024c4c14:     	ldr	x8, [x8]
1024c4c18:     	str	x8, [x19]
1024c4c1c:     	bl	0x100e927e0 <_OUTLINED_FUNCTION_1>
1024c4c20:     	ldp	x29, x30, [sp, #0x10]
1024c4c24:     	b	0x100e928a8 <_OUTLINED_FUNCTION_10>

00000001024c4c28 <_impl_backend$services$subscription_gate_manifest$$$function__17_normalize_subscription_gate_model_id.cold.1>:
1024c4c28:     	sub	sp, sp, #0x50
1024c4c2c:     	stp	x24, x23, [sp, #0x10]
1024c4c30:     	stp	x22, x21, [sp, #0x20]
1024c4c34:     	stp	x20, x19, [sp, #0x30]
1024c4c38:     	stp	x29, x30, [sp, #0x40]
1024c4c3c:     	add	x29, sp, #0x40
1024c4c40:     	mov	x21, x2
1024c4c44:     	mov	x19, x1
1024c4c48:     	mov	x20, x0
1024c4c4c:     	adrp	x8, 0x1025d1000 <_global_constants+0x88>
1024c4c50:     	add	x8, x8, #0x390
1024c4c54:     	ldr	x22, [x8]
1024c4c58:     	adrp	x24, 0x102625000 <__MergedGlobals.107+0x618>
1024c4c5c:     	ldr	x23, [x24, #0x6a0]
1024c4c60:     	ldr	x2, [x23, #0x18]
1024c4c64:     	cmn	x2, #0x1
1024c4c68:     	b.ne	0x1024c4c84 <_impl_backend$services$subscription_gate_manifest$$$function__17_normalize_subscription_gate_model_id.cold.1+0x5c>
1024c4c6c:     	adrp	x8, 0x1025bc000 <dyld_stub_binder+0x1025bc000>
1024c4c70:     	ldr	x8, [x8, #0x2c0]
1024c4c74:     	ldr	x8, [x8, #0x78]
1024c4c78:     	mov	x0, x23
1024c4c7c:     	blr	x8
1024c4c80:     	mov	x2, x0
1024c4c84:     	ldr	x8, [x22, #0x20]
1024c4c88:     	ldrb	w8, [x8, #0xa]
1024c4c8c:     	cbz	w8, 0x1024c4cc8 <_impl_backend$services$subscription_gate_manifest$$$function__17_normalize_subscription_gate_model_id.cold.1+0xa0>
1024c4c90:     	bl	0x100e9281c <_OUTLINED_FUNCTION_5>
1024c4c94:     	bl	0x10240ee48 <_Nuitka_PyDictLookupStr>
1024c4c98:     	ldr	x8, [sp, #0x8]
1024c4c9c:     	cbz	x8, 0x1024c4cb4 <_impl_backend$services$subscription_gate_manifest$$$function__17_normalize_subscription_gate_model_id.cold.1+0x8c>
1024c4ca0:     	ldr	x8, [x8]
1024c4ca4:     	str	x8, [x21]
1024c4ca8:     	cbz	x8, 0x1024c4cb4 <_impl_backend$services$subscription_gate_manifest$$$function__17_normalize_subscription_gate_model_id.cold.1+0x8c>
1024c4cac:     	mov	w0, #0x0                ; =0
1024c4cb0:     	b	0x1024c4cc0 <_impl_backend$services$subscription_gate_manifest$$$function__17_normalize_subscription_gate_model_id.cold.1+0x98>
1024c4cb4:     	ldr	x2, [x24, #0x6a0]
1024c4cb8:     	bl	0x100e92918 <_OUTLINED_FUNCTION_16>
1024c4cbc:     	mov	w0, #0x1                ; =1
1024c4cc0:     	ldp	x29, x30, [sp, #0x40]
1024c4cc4:     	b	0x100e92878 <_OUTLINED_FUNCTION_8>
1024c4cc8:     	bl	0x100e9281c <_OUTLINED_FUNCTION_5>
1024c4ccc:     	bl	0x10256bc04 <_Nuitka_PyDictLookup>
1024c4cd0:     	b	0x1024c4c98 <_impl_backend$services$subscription_gate_manifest$$$function__17_normalize_subscription_gate_model_id.cold.1+0x70>

